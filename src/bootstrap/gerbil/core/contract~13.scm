(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163181_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163195_|
    (##structure
     gx#syntax-quote::t
     ':-
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163246_|
    (##structure
     gx#syntax-quote::t
     '@method
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163259_|
    (##structure
     gx#syntax-quote::t
     'declare
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163263_|
    (##structure
     gx#syntax-quote::t
     ':-
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163265_|
    (##structure
     gx#syntax-quote::t
     ':=
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163266_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163267_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163269_|
    (##structure
     gx#syntax-quote::t
     ':=
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163270_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163284_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#with-method-result|
      (lambda (_%stx129682%_)
        (let* ((_%$%g129685129703%_
                (lambda (_%$%g129686129699%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g129686129699%_)))
               (_%$%g129684129805%_
                (lambda (_%$%g129686129707%_)
                  (if (gx#stx-pair? _%$%g129686129707%_)
                      (let ((_%$%e129689129710%_
                             (gx#syntax-e _%$%g129686129707%_)))
                        (let ((_%$%hd129690129714%_
                               (##car _%$%e129689129710%_))
                              (_%$%tl129691129717%_
                               (##cdr _%$%e129689129710%_)))
                          (if (gx#stx-pair? _%$%tl129691129717%_)
                              (let ((_%$%e129692129720%_
                                     (gx#syntax-e _%$%tl129691129717%_)))
                                (let ((_%$%hd129693129724%_
                                       (##car _%$%e129692129720%_))
                                      (_%$%tl129694129727%_
                                       (##cdr _%$%e129692129720%_)))
                                  (if (gx#stx-pair? _%$%tl129694129727%_)
                                      (let ((_%$%e129695129730%_
                                             (gx#syntax-e
                                              _%$%tl129694129727%_)))
                                        (let ((_%$%hd129696129734%_
                                               (##car _%$%e129695129730%_))
                                              (_%$%tl129697129737%_
                                               (##cdr _%$%e129695129730%_)))
                                          (if (gx#stx-null?
                                               _%$%tl129697129737%_)
                                              (let* ((_%type129759%_
                                                      (gx#runtime-binding-type
                                                       (gx#resolve-identifier
                                                        _%$%hd129693129724%_)))
                                                     (_%signature129762%_
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (class-instance?
                                                             gerbil/core/contract~TypeInfo#quantified-type-info::t
                                                             _%type129759%_))
                                                          (let ((__obj160871
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%type129759%_))
                    (if (##structure-direct-instance-of?
                         __obj160871
                         'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                        (##unchecked-structure-ref __obj160871 '2 '#f '#f)
                        (unchecked-slot-ref __obj160871 'signature)))
                  _%type129759%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%result129765%_
                                                      (##structure-ref
                                                       (car (let ((__obj160872
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%signature129762%_))
                      (if (##structure-direct-instance-of?
                           __obj160872
                           'gerbil/core/contract~TypeInfo#lambda-type-info::t)
                          (##unchecked-structure-ref __obj160872 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#lambda-type-info::t
                           __obj160872
                           'arms))))
               '2
               gerbil/core/contract~TypeInfo#procedure-arm-info::t
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%g129770129778%_
                                                      (lambda (_%$%g129771129774%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g129771129774%_)))
                                                     (_%$%g129769129801%_
                                                      (lambda (_%$%g129771129782%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'return-contract)
                                                              (cons _%$%hd129696129734%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%g129771129782%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g129769129801%_
                                                 _%result129765%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g129685129703%_
                                                 _%$%g129686129707%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g129685129703%_
                                         _%$%g129686129707%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g129685129703%_ _%$%g129686129707%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g129685129703%_ _%$%g129686129707%_))))))
          (declare (not safe))
          (_%$%g129684129805%_ _%stx129682%_))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#defmethod/c|
      (lambda (_%stx129809%_)
        (letrec ((_%interface-declaration?129812%_
                  (lambda (_%body134033%_)
                    (let* ((_%__stx158839158841%_ _%body134033%_)
                           (_%$%g134039134062%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx158839158841%_))))
                      (let ((_%__kont158842158843%_
                             (lambda (_%$%g134041134160%_) '#t))
                            (_%__kont158844158845%_
                             (lambda (_%$%g134049134111%_ _%$%g134050134113%_)
                               (let ()
                                 (declare (not safe))
                                 (_%interface-declaration?129812%_
                                  _%$%g134049134111%_))))
                            (_%__kont158846158847%_ (lambda () '#f))
                            (_%__kont158848158849%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"illegal method definition attributes"
                                _%stx129809%_
                                _%body134033%_))))
                        (let* ((_%$%g134037134084%_
                                (lambda ()
                                  (if (gx#stx-null? _%__stx158839158841%_)
                                      (_%__kont158846158847%_)
                                      (_%__kont158848158849%_))))
                               (_%__match158880158881%_
                                (lambda (_%$%e134051134091%_
                                         _%$%hd134052134095%_
                                         _%$%tl134053134098%_
                                         _%$%e134054134101%_
                                         _%$%hd134055134105%_
                                         _%$%tl134056134108%_)
                                  (let ((_%$%g134049134111%_
                                         _%$%tl134056134108%_)
                                        (_%$%g134050134113%_
                                         _%$%hd134052134095%_))
                                    (if (gx#stx-keyword? _%$%g134050134113%_)
                                        (_%__kont158844158845%_
                                         _%$%g134049134111%_
                                         _%$%g134050134113%_)
                                        (_%__kont158848158849%_)))))
                               (_%__match158874158875%_
                                (lambda (_%$%e134051134091%_
                                         _%$%hd134052134095%_
                                         _%$%tl134053134098%_)
                                  (if (gx#stx-pair? _%$%tl134053134098%_)
                                      (let ((_%$%e134054134101%_
                                             (gx#syntax-e
                                              _%$%tl134053134098%_)))
                                        (let ((_%$%tl134056134108%_
                                               (##cdr _%$%e134054134101%_))
                                              (_%$%hd134055134105%_
                                               (##car _%$%e134054134101%_)))
                                          (_%__match158880158881%_
                                           _%$%e134051134091%_
                                           _%$%hd134052134095%_
                                           _%$%tl134053134098%_
                                           _%$%e134054134101%_
                                           _%$%hd134055134105%_
                                           _%$%tl134056134108%_)))
                                      (_%__kont158848158849%_)))))
                          (if (gx#stx-pair? _%__stx158839158841%_)
                              (let ((_%$%e134042134136%_
                                     (gx#syntax-e _%__stx158839158841%_)))
                                (let ((_%$%tl134044134143%_
                                       (##cdr _%$%e134042134136%_))
                                      (_%$%hd134043134140%_
                                       (##car _%$%e134042134136%_)))
                                  (if (gx#stx-datum? _%$%hd134043134140%_)
                                      (let ((_%$%e134045134146%_
                                             (gx#stx-e _%$%hd134043134140%_)))
                                        (if (equal? _%$%e134045134146%_
                                                    'interface:)
                                            (if (gx#stx-pair?
                                                 _%$%tl134044134143%_)
                                                (let ((_%$%e134046134150%_
                                                       (gx#syntax-e
                                                        _%$%tl134044134143%_)))
                                                  (let ((_%$%tl134048134157%_
                                                         (##cdr _%$%e134046134150%_))
                                                        (_%$%hd134047134154%_
                                                         (##car _%$%e134046134150%_)))
                                                    (_%__kont158842158843%_
                                                     _%$%tl134048134157%_)))
                                                (_%__kont158848158849%_))
                                            (_%__match158874158875%_
                                             _%$%e134042134136%_
                                             _%$%hd134043134140%_
                                             _%$%tl134044134143%_)))
                                      (_%__match158874158875%_
                                       _%$%e134042134136%_
                                       _%$%hd134043134140%_
                                       _%$%tl134044134143%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%g134037134084%_))))))))
                 (_%interface-declaration129814%_
                  (lambda (_%body133891%_)
                    (let _%loop133894%_ ((_%rest133897%_ _%body133891%_)
                                         (_%pre133899%_ '()))
                      (let* ((_%__stx158885158887%_ _%rest133897%_)
                             (_%$%g133902133927%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx158885158887%_))))
                        (let ((_%__kont158888158889%_
                               (lambda (_%$%g133904134005%_
                                        _%$%g133905134007%_)
                                 (if (gx#identifier? _%$%g133905134007%_)
                                     '#!void
                                     (gx#raise-syntax-error
                                      '#f
                                      '"bad interface specification"
                                      _%stx129809%_
                                      _%$%g133905134007%_))
                                 (if (let ()
                                       (declare (not safe))
                                       (_%interface-declaration?129812%_
                                        _%$%g133904134005%_))
                                     (gx#raise-syntax-error
                                      '#f
                                      '"duplicate interface declaration"
                                      _%stx129809%_)
                                     '#!void)
                                 (let* ((_%meta134021%_
                                         (gx#syntax-local-value
                                          _%$%g133905134007%_
                                          false))
                                        (_%id134024%_
                                         (if (##structure-instance-of?
                                              _%meta134021%_
                                              'gerbil/core/contract~TypeInfo#template-info::t)
                                             (##unchecked-structure-ref
                                              _%meta134021%_
                                              '8
                                              '#f
                                              '#f)
                                             _%$%g133905134007%_)))
                                   (if (let ()
                                         (declare (not safe))
                                         (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__0
                                          _%id134024%_))
                                       '#!void
                                       (gx#raise-syntax-error
                                        '#f
                                        '"not defined as an interface"
                                        _%stx129809%_
                                        _%$%g133905134007%_))
                                   (cons _%id134024%_
                                         (append (reverse! _%pre133899%_)
                                                 (gx#syntax->list
                                                  _%$%g133904134005%_))))))
                              (_%__kont158890158891%_
                               (lambda (_%$%g133913133954%_
                                        _%$%g133914133956%_
                                        _%$%g133915133957%_)
                                 (let ((__tmp163151
                                        (cons _%$%g133914133956%_
                                              (cons _%$%g133915133957%_
                                                    _%pre133899%_))))
                                   (declare (not safe))
                                   (_%loop133894%_
                                    _%$%g133913133954%_
                                    __tmp163151)))))
                          (let* ((_%__match158922158923%_
                                  (lambda (_%$%e133916133934%_
                                           _%$%hd133917133938%_
                                           _%$%tl133918133941%_
                                           _%$%e133919133944%_
                                           _%$%hd133920133948%_
                                           _%$%tl133921133951%_)
                                    (let ((_%$%g133913133954%_
                                           _%$%tl133921133951%_)
                                          (_%$%g133914133956%_
                                           _%$%hd133920133948%_)
                                          (_%$%g133915133957%_
                                           _%$%hd133917133938%_))
                                      (if (gx#stx-keyword? _%$%g133915133957%_)
                                          (_%__kont158890158891%_
                                           _%$%g133913133954%_
                                           _%$%g133914133956%_
                                           _%$%g133915133957%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g133902133927%_))))))
                                 (_%__match158916158917%_
                                  (lambda (_%$%e133916133934%_
                                           _%$%hd133917133938%_
                                           _%$%tl133918133941%_)
                                    (if (gx#stx-pair? _%$%tl133918133941%_)
                                        (let ((_%$%e133919133944%_
                                               (gx#syntax-e
                                                _%$%tl133918133941%_)))
                                          (let ((_%$%tl133921133951%_
                                                 (##cdr _%$%e133919133944%_))
                                                (_%$%hd133920133948%_
                                                 (##car _%$%e133919133944%_)))
                                            (_%__match158922158923%_
                                             _%$%e133916133934%_
                                             _%$%hd133917133938%_
                                             _%$%tl133918133941%_
                                             _%$%e133919133944%_
                                             _%$%hd133920133948%_
                                             _%$%tl133921133951%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g133902133927%_))))))
                            (if (gx#stx-pair? _%__stx158885158887%_)
                                (let ((_%$%e133906133981%_
                                       (gx#syntax-e _%__stx158885158887%_)))
                                  (let ((_%$%tl133908133988%_
                                         (##cdr _%$%e133906133981%_))
                                        (_%$%hd133907133985%_
                                         (##car _%$%e133906133981%_)))
                                    (if (gx#stx-datum? _%$%hd133907133985%_)
                                        (let ((_%$%e133909133991%_
                                               (gx#stx-e
                                                _%$%hd133907133985%_)))
                                          (if (equal? _%$%e133909133991%_
                                                      'interface:)
                                              (if (gx#stx-pair?
                                                   _%$%tl133908133988%_)
                                                  (let ((_%$%e133910133995%_
                                                         (gx#syntax-e
                                                          _%$%tl133908133988%_)))
                                                    (let ((_%$%tl133912134002%_
                                                           (##cdr _%$%e133910133995%_))
                                                          (_%$%hd133911133999%_
                                                           (##car _%$%e133910133995%_)))
                                                      (_%__kont158888158889%_
                                                       _%$%tl133912134002%_
                                                       _%$%hd133911133999%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g133902133927%_)))
                                              (_%__match158916158917%_
                                               _%$%e133906133981%_
                                               _%$%hd133907133985%_
                                               _%$%tl133908133988%_)))
                                        (_%__match158916158917%_
                                         _%$%e133906133981%_
                                         _%$%hd133907133985%_
                                         _%$%tl133908133988%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g133902133927%_)))))))))
                 (_%generate-interface-method129815%_
                  (lambda (_%method-id133670%_
                           _%type-id133672%_
                           _%impl133673%_
                           _%rest133674%_)
                    (let* ((_%$%g133676133704%_
                            (lambda (_%$%g133677133700%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g133677133700%_)))
                           (_%$%g133675133887%_
                            (lambda (_%$%g133677133708%_)
                              (if (gx#stx-pair? _%$%g133677133708%_)
                                  (let ((_%$%e133681133711%_
                                         (gx#syntax-e _%$%g133677133708%_)))
                                    (let ((_%$%hd133682133715%_
                                           (##car _%$%e133681133711%_))
                                          (_%$%tl133683133718%_
                                           (##cdr _%$%e133681133711%_)))
                                      (if (gx#stx-pair? _%$%hd133682133715%_)
                                          (let ((_%$%e133684133721%_
                                                 (gx#syntax-e
                                                  _%$%hd133682133715%_)))
                                            (let ((_%$%hd133685133725%_
                                                   (##car _%$%e133684133721%_))
                                                  (_%$%tl133686133728%_
                                                   (##cdr _%$%e133684133721%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%tl133686133728%_)
                                                  (let ((_g163152_
                                                         (gx#syntax-split-splice
                                                          _%$%tl133686133728%_
                                                          '0)))
                                                    (begin
                                                      (let ((_g163153_
                                                             (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _g163152_)
                         (##values-length _g163152_)
                         1)))
                (if (not (##fx= _g163153_ 2))
                    (error "Context expects 2 values" _g163153_)))
              (let ((_%$%target133687133731%_ (##values-ref _g163152_ 0))
                    (_%$%tl133689133734%_ (##values-ref _g163152_ 1)))
                (if (gx#stx-null? _%$%tl133689133734%_)
                    (letrec ((_%$%loop133690133737%_
                              (lambda (_%$%hd133688133741%_
                                       _%$%rest133694133744%_)
                                (if (gx#stx-pair? _%$%hd133688133741%_)
                                    (let ((_%$%e133691133746%_
                                           (gx#syntax-e _%$%hd133688133741%_)))
                                      (let ((_%$%lp-hd133692133750%_
                                             (##car _%$%e133691133746%_))
                                            (_%$%lp-tl133693133753%_
                                             (##cdr _%$%e133691133746%_)))
                                        (let ((__tmp163154
                                               (cons _%$%lp-hd133692133750%_
                                                     _%$%rest133694133744%_)))
                                          (declare (not safe))
                                          (_%$%loop133690133737%_
                                           _%$%lp-tl133693133753%_
                                           __tmp163154))))
                                    (let ((_%$%rest133695133756%_
                                           (reverse _%$%rest133694133744%_)))
                                      (if (gx#stx-pair? _%$%tl133683133718%_)
                                          (let ((_%$%e133696133759%_
                                                 (gx#syntax-e
                                                  _%$%tl133683133718%_)))
                                            (let ((_%$%hd133697133763%_
                                                   (##car _%$%e133696133759%_))
                                                  (_%$%tl133698133766%_
                                                   (##cdr _%$%e133696133759%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl133698133766%_)
                                                  (let* ((_%info133795%_
                                                          (gx#syntax-local-value
                                                           _%$%hd133685133725%_))
                                                         (_%method-name133798%_
                                                          (gx#stx-e
                                                           _%method-id133670%_))
                                                         (_%template?133801%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (class-instance?
                                                             gerbil/core/contract~TypeInfo#template-interface-info::t
                                                             _%info133795%_)))
                                                         (_%method-sig133804%_
                                                          (if _%template?133801%_
                                                              (agetq _%method-name133798%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (let ((__obj160873 _%info133795%_))
                               (if (##structure-direct-instance-of?
                                    __obj160873
                                    'gerbil/core/contract~TypeInfo#template-interface-info::t)
                                   (##unchecked-structure-ref
                                    __obj160873
                                    '20
                                    '#f
                                    '#f)
                                   (class-slot-ref
                                    gerbil/core/contract~TypeInfo#template-interface-info::t
                                    __obj160873
                                    'method-signatures))))
                      (let ()
                        (declare (not safe))
                        (gerbil/core/contract~TypeInfo#interface-info-method-signature
                         _%info133795%_
                         _%method-name133798%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%method-sig133804%_
                                                        '#!void
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"unknown interface method"
                                                         _%stx129809%_
                                                         _%$%hd133685133725%_
                                                         _%method-id133670%_))
                                                    (let* ((_%$%g133809133824%_
                                                            (lambda (_%$%g133810133820%_)
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g133810133820%_)))
                                                           (_%$%g133808133883%_
                                                            (lambda (_%$%g133810133828%_)
                                                              (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g133810133828%_)
                          (let ((_%$%e133813133831%_
                                 (gx#syntax-e _%$%g133810133828%_)))
                            (let ((_%$%hd133814133835%_
                                   (##car _%$%e133813133831%_))
                                  (_%$%tl133815133838%_
                                   (##cdr _%$%e133813133831%_)))
                              (if (gx#stx-pair? _%$%tl133815133838%_)
                                  (let ((_%$%e133816133841%_
                                         (gx#syntax-e _%$%tl133815133838%_)))
                                    (let ((_%$%hd133817133845%_
                                           (##car _%$%e133816133841%_))
                                          (_%$%tl133818133848%_
                                           (##cdr _%$%e133816133841%_)))
                                      (if (gx#stx-null? _%$%tl133818133848%_)
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'defmethod)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '@method~)
                                                            (cons _%$%hd133814133835%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd133697133763%_ '())))
              (cons _%$%hd133817133845%_
                    (foldr (lambda (_%$%g133874133877%_ _%$%g133875133880%_)
                             (cons _%$%g133874133877%_ _%$%g133875133880%_))
                           '()
                           _%$%rest133695133756%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g133809133824%_
                                             _%$%g133810133828%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g133809133824%_
                                     _%$%g133810133828%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g133809133824%_ _%$%g133810133828%_)))))
                   (__tmp163155
                    (list (let ()
                            (declare (not safe))
                            (_%generate-interface-method-name129816%_
                             _%info133795%_
                             _%method-id133670%_))
                          (let ()
                            (declare (not safe))
                            (_%generate-interface-method-implementation129817%_
                             _%type-id133672%_
                             _%method-id133670%_
                             _%impl133673%_
                             _%method-sig133804%_
                             _%info133795%_
                             _%template?133801%_)))))
              (declare (not safe))
              (_%$%g133808133883%_ __tmp163155)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g133676133704%_
                                                     _%$%g133677133708%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g133676133704%_
                                             _%$%g133677133708%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop133690133737%_ _%$%target133687133731%_ '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g133676133704%_ _%$%g133677133708%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g133676133704%_
                                                     _%$%g133677133708%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g133676133704%_
                                             _%$%g133677133708%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g133676133704%_
                                     _%$%g133677133708%_)))))
                           (__tmp163156
                            (list (let ()
                                    (declare (not safe))
                                    (_%interface-declaration129814%_
                                     _%rest133674%_))
                                  _%type-id133672%_)))
                      (declare (not safe))
                      (_%$%g133675133887%_ __tmp163156))))
                 (_%generate-interface-method-name129816%_
                  (lambda (_%info133666%_ _%method-id133668%_)
                    (gx#stx-identifier
                     _%method-id133668%_
                     (let ((__obj160874 _%info133666%_))
                       (if (##structure-direct-instance-of?
                            __obj160874
                            'gerbil/core/contract~TypeInfo#interface-info::t)
                           (##unchecked-structure-ref __obj160874 '5 '#f '#f)
                           (class-slot-ref
                            gerbil/core/contract~TypeInfo#interface-info::t
                            __obj160874
                            'namespace)))
                     '"::"
                     _%method-id133668%_)))
                 (_%generate-interface-method-implementation129817%_
                  (lambda (_%type-id133082%_
                           _%method-id133084%_
                           _%impl133085%_
                           _%method-sig133086%_
                           _%info133087%_
                           _%template?133088%_)
                    (let* ((_%__stx158925158927%_ _%impl133085%_)
                           (_%$%g133091133120%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx158925158927%_))))
                      (let ((_%__kont158928158929%_
                             (lambda (_%$%g133093133357%_
                                      _%$%g133094133359%_
                                      _%$%g133095133360%_
                                      _%$%g133096133361%_)
                               (let* ((_%$%g133386133398%_
                                       (lambda (_%$%g133387133394%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g133387133394%_)))
                                      (_%$%g133385133658%_
                                       (lambda (_%$%g133387133402%_)
                                         (if (gx#stx-pair? _%$%g133387133402%_)
                                             (let ((_%$%e133390133405%_
                                                    (gx#syntax-e
                                                     _%$%g133387133402%_)))
                                               (let ((_%$%hd133391133409%_
                                                      (##car _%$%e133390133405%_))
                                                     (_%$%tl133392133412%_
                                                      (##cdr _%$%e133390133405%_)))
                                                 (let* ((_%$%g133431133439%_
                                                         (lambda (_%$%g133432133435%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g133432133435%_)))
                                                        (_%$%g133430133654%_
                                                         (lambda (_%$%g133432133443%_)
                                                           (let* ((_%$%g133459133467%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g133460133463%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g133460133463%_)))
                          (_%$%g133458133650%_
                           (lambda (_%$%g133460133471%_)
                             (let* ((_%$%g133487133495%_
                                     (lambda (_%$%g133488133491%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g133488133491%_)))
                                    (_%$%g133486133646%_
                                     (lambda (_%$%g133488133499%_)
                                       (let* ((_%$%g133515133532%_
                                               (lambda (_%$%g133516133528%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133516133528%_)))
                                              (_%$%g133514133634%_
                                               (lambda (_%$%g133516133536%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133516133536%_)
                                                     (let ((_g163157_
                                                            (gx#syntax-split-splice
                                                             _%$%g133516133536%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163158_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163157_)
                            (##values-length _g163157_)
                            1)))
                   (if (not (##fx= _g163158_ 2))
                       (error "Context expects 2 values" _g163158_)))
                 (let ((_%$%target133518133539%_ (##values-ref _g163157_ 0))
                       (_%$%tl133520133542%_ (##values-ref _g163157_ 1)))
                   (if (gx#stx-null? _%$%tl133520133542%_)
                       (letrec ((_%$%loop133521133545%_
                                 (lambda (_%$%hd133519133549%_
                                          _%$%body133525133552%_)
                                   (if (gx#stx-pair? _%$%hd133519133549%_)
                                       (let ((_%$%e133522133554%_
                                              (gx#syntax-e
                                               _%$%hd133519133549%_)))
                                         (let ((_%$%lp-hd133523133558%_
                                                (##car _%$%e133522133554%_))
                                               (_%$%lp-tl133524133561%_
                                                (##cdr _%$%e133522133554%_)))
                                           (let ((__tmp163159
                                                  (cons _%$%lp-hd133523133558%_
                                                        _%$%body133525133552%_)))
                                             (declare (not safe))
                                             (_%$%loop133521133545%_
                                              _%$%lp-tl133524133561%_
                                              __tmp163159))))
                                       (let* ((_%$%body133526133564%_
                                               (reverse _%$%body133525133552%_))
                                              (_%$%g133584133592%_
                                               (lambda (_%$%g133585133588%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133585133588%_)))
                                              (_%$%g133583133614%_
                                               (lambda (_%$%g133585133596%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'lambda/c)
                                                       (cons _%$%tl133392133412%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'begin-annotation)
                                 (cons (cons (gx#datum->syntax '#f '@return)
                                             (cons _%$%g133488133499%_ '()))
                                       (cons _%$%g133585133596%_ '())))
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (__tmp163160
                                               (if (let ()
                                                     (declare (not safe))
                                                     (|gerbil/core/contract~TypeCast[1]#result-predicate|
                                                      _%$%g133460133471%_))
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'with-method-result)
                                                         (cons _%$%g133432133443%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'with-entry-preconditions)
                                   (cons _%$%g133432133443%_
                                         (cons _%$%tl133392133412%_
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'let)
                                                           (cons '()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (foldr (lambda (_%$%g133617133620%_
                                         _%$%g133618133623%_)
                                  (cons _%$%g133617133620%_
                                        _%$%g133618133623%_))
                                '()
                                _%$%body133526133564%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))))
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'with-entry-preconditions)
                                                         (cons _%$%g133432133443%_
                                                               (cons _%$%tl133392133412%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (gx#datum->syntax '#f 'let)
                                         (cons '()
                                               (foldr (lambda (_%$%g133625133628%_
                                                               _%$%g133626133631%_)
                                                        (cons _%$%g133625133628%_
                                                              _%$%g133626133631%_))
                                                      '()
                                                      _%$%body133526133564%_)))
                                   '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%$%g133583133614%_ __tmp163160))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133521133545%_
                            _%$%target133518133539%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133515133532%_ _%$%g133516133536%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133515133532%_
                                                        _%$%g133516133536%_)))))
                                              (__tmp163161
                                               (let ((__tmp163162
                                                      (foldr (lambda (_%$%g133637133640%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g133638133643%_)
                       (cons _%$%g133637133640%_ _%$%g133638133643%_))
                     '()
                     _%$%g133093133357%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%method-body129821%_
                                                  _%$%hd133391133409%_
                                                  __tmp163162
                                                  '#t))))
                                         (declare (not safe))
                                         (_%$%g133514133634%_ __tmp163161))))
                                    (__tmp163163
                                     (let ()
                                       (declare (not safe))
                                       (|gerbil/core/contract~TypeCast[1]#resolve-return-type->type-descriptor|
                                        _%stx129809%_
                                        _%$%g133460133471%_))))
                               (declare (not safe))
                               (_%$%g133486133646%_ __tmp163163))))
                          (__tmp163164
                           (gx#syntax-local-introduce
                            (cadr _%method-sig133086%_))))
                     (declare (not safe))
                     (_%$%g133458133650%_ __tmp163164))))
                (__tmp163165
                 (list-ref
                  (let ((__obj160875 _%info133087%_))
                    (if (##structure-direct-instance-of?
                         __obj160875
                         'gerbil/core/contract~TypeInfo#interface-info::t)
                        (##unchecked-structure-ref __obj160875 '14 '#f '#f)
                        (class-slot-ref
                         gerbil/core/contract~TypeInfo#interface-info::t
                         __obj160875
                         'implementation-methods)))
                  (fx- (let ((__tmp163166 (gx#stx-e _%method-id133084%_)))
                         (declare (not safe))
                         (gerbil/core/contract~TypeInfo#interface-info-method-offset
                          _%info133087%_
                          __tmp163166))
                       '2))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g133430133654%_
                                                    __tmp163165))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g133386133398%_
                                                _%$%g133387133402%_)))))
                                      (__tmp163167
                                       (let ((__tmp163168
                                              (car _%method-sig133086%_)))
                                         (declare (not safe))
                                         (_%generate-interface-lambda-head129818%_
                                          _%$%g133095133360%_
                                          _%$%g133094133359%_
                                          _%type-id133082%_
                                          _%method-id133084%_
                                          __tmp163168))))
                                 (declare (not safe))
                                 (_%$%g133385133658%_ __tmp163167))))
                            (_%__kont158932158933%_
                             (lambda ()
                               (let* ((_%index133131%_
                                       (fx- (let ((__tmp163169
                                                   (gx#stx-e
                                                    _%method-id133084%_)))
                                              (declare (not safe))
                                              (gerbil/core/contract~TypeInfo#interface-info-method-offset
                                               _%info133087%_
                                               __tmp163169))
                                            '2))
                                      (_%$%g133134133166%_
                                       (lambda (_%$%g133135133162%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g133135133162%_)))
                                      (_%$%g133133133284%_
                                       (lambda (_%$%g133135133170%_)
                                         (if (gx#stx-pair? _%$%g133135133170%_)
                                             (let ((_%$%e133140133173%_
                                                    (gx#syntax-e
                                                     _%$%g133135133170%_)))
                                               (let ((_%$%hd133141133177%_
                                                      (##car _%$%e133140133173%_))
                                                     (_%$%tl133142133180%_
                                                      (##cdr _%$%e133140133173%_)))
                                                 (if (gx#stx-pair?
                                                      _%$%tl133142133180%_)
                                                     (let ((_%$%e133143133183%_
                                                            (gx#syntax-e
                                                             _%$%tl133142133180%_)))
                                                       (let ((_%$%hd133144133187%_
                                                              (##car _%$%e133143133183%_))
                                                             (_%$%tl133145133190%_
                                                              (##cdr _%$%e133143133183%_)))
                                                         (if (gx#stx-pair/null?
                                                              _%$%hd133144133187%_)
                                                             (let ((_g163170_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%hd133144133187%_ '0)))
                       (begin
                         (let ((_g163171_
                                (if (##values? _g163170_)
                                    (##values-length _g163170_)
                                    1)))
                           (if (not (##fx= _g163171_ 2))
                               (error "Context expects 2 values" _g163171_)))
                         (let ((_%$%target133146133193%_
                                (##values-ref _g163170_ 0))
                               (_%$%tl133148133196%_
                                (##values-ref _g163170_ 1)))
                           (if (gx#stx-null? _%$%tl133148133196%_)
                               (letrec ((_%$%loop133149133199%_
                                         (lambda (_%$%hd133147133203%_
                                                  _%$%signature133153133206%_)
                                           (if (gx#stx-pair?
                                                _%$%hd133147133203%_)
                                               (let ((_%$%e133150133208%_
                                                      (gx#syntax-e
                                                       _%$%hd133147133203%_)))
                                                 (let ((_%$%lp-hd133151133212%_
                                                        (##car _%$%e133150133208%_))
                                                       (_%$%lp-tl133152133215%_
                                                        (##cdr _%$%e133150133208%_)))
                                                   (let ((__tmp163172
                                                          (cons _%$%lp-hd133151133212%_
                                                                _%$%signature133153133206%_)))
                                                     (declare (not safe))
                                                     (_%$%loop133149133199%_
                                                      _%$%lp-tl133152133215%_
                                                      __tmp163172))))
                                               (let ((_%$%signature133154133218%_
                                                      (reverse _%$%signature133153133206%_)))
                                                 (if (gx#stx-pair?
                                                      _%$%tl133145133190%_)
                                                     (let ((_%$%e133155133221%_
                                                            (gx#syntax-e
                                                             _%$%tl133145133190%_)))
                                                       (let ((_%$%hd133156133225%_
                                                              (##car _%$%e133155133221%_))
                                                             (_%$%tl133157133228%_
                                                              (##cdr _%$%e133155133221%_)))
                                                         (if (gx#stx-pair?
                                                              _%$%tl133157133228%_)
                                                             (let ((_%$%e133158133231%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%tl133157133228%_)))
                       (let ((_%$%hd133159133235%_ (##car _%$%e133158133231%_))
                             (_%$%tl133160133238%_
                              (##cdr _%$%e133158133231%_)))
                         (if (gx#stx-null? _%$%tl133160133238%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                '@interface-implementation)
                                               (cons _%$%hd133141133177%_
                                                     (cons _%$%hd133156133225%_
                                                           (foldr (lambda (_%$%g133275133278%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g133276133281%_)
                            (cons _%$%g133275133278%_ _%$%g133276133281%_))
                          '()
                          _%$%signature133154133218%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (cons _%$%hd133159133235%_ '())))
                             (let ()
                               (declare (not safe))
                               (_%$%g133134133166%_ _%$%g133135133170%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g133134133166%_ _%$%g133135133170%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133134133166%_
                                                        _%$%g133135133170%_))))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop133149133199%_
                                    _%$%target133146133193%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g133134133166%_ _%$%g133135133170%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g133134133166%_ _%$%g133135133170%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133134133166%_
                                                        _%$%g133135133170%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g133134133166%_
                                                _%$%g133135133170%_)))))
                                      (__tmp163173
                                       (list (gx#core-quote-syntax
                                              (list-ref
                                               (let ((__obj160876
                                                      _%info133087%_))
                                                 (if (##structure-direct-instance-of?
                                                      __obj160876
                                                      'gerbil/core/contract~TypeInfo#interface-info::t)
                                                     (##unchecked-structure-ref
                                                      __obj160876
                                                      '14
                                                      '#f
                                                      '#f)
                                                     (class-slot-ref
                                                      gerbil/core/contract~TypeInfo#interface-info::t
                                                      __obj160876
                                                      'implementation-methods)))
                                               _%index133131%_))
                                             (if (or _%template?133088%_
                                                     (pair? (cddr _%method-sig133086%_)))
                                                 (cons (let ((__obj160877
                                                              (##structure
                                                               gerbil/core/contract~TypeInfo#lambda-type-info::t
                                                               '#f)))
                                                         (##unchecked-structure-set!
                                                          __obj160877
                                                          (cons (let ((__tmp163175
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons (gx#genident 'self)
                                     (car _%method-sig133086%_)))
                              (__tmp163174 (cadr _%method-sig133086%_)))
                          (declare (not safe))
                          (|gerbil/core/contract~Interface[1]#procedure-arm__0|
                           __tmp163175
                           __tmp163174))
                        '())
                  '1
                  '#f
                  '#f)
                 __obj160877)
               '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())
                                             (let ()
                                               (declare (not safe))
                                               (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                                _%stx129809%_
                                                _%type-id133082%_))
                                             _%impl133085%_)))
                                 (declare (not safe))
                                 (_%$%g133133133284%_ __tmp163173)))))
                        (let ((_%__match158960158961%_
                               (lambda (_%$%e133097133299%_
                                        _%$%hd133098133303%_
                                        _%$%tl133099133306%_
                                        _%$%e133100133309%_
                                        _%$%hd133101133313%_
                                        _%$%tl133102133316%_
                                        _%$%e133103133319%_
                                        _%$%hd133104133323%_
                                        _%$%tl133105133326%_
                                        _%__splice158930158931%_
                                        _%$%target133106133329%_
                                        _%$%tl133108133332%_)
                                 (letrec ((_%$%loop133109133335%_
                                           (lambda (_%$%hd133107133339%_
                                                    _%$%body133113133342%_)
                                             (if (gx#stx-pair?
                                                  _%$%hd133107133339%_)
                                                 (let ((_%$%e133110133344%_
                                                        (gx#syntax-e
                                                         _%$%hd133107133339%_)))
                                                   (let ((_%$%lp-tl133112133351%_
                                                          (##cdr _%$%e133110133344%_))
                                                         (_%$%lp-hd133111133348%_
                                                          (##car _%$%e133110133344%_)))
                                                     (let ((__tmp163176
                                                            (cons _%$%lp-hd133111133348%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%body133113133342%_)))
               (declare (not safe))
               (_%$%loop133109133335%_ _%$%lp-tl133112133351%_ __tmp163176))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%body133114133354%_
                                                        (reverse _%$%body133113133342%_)))
                                                   (let ((_%$%g133093133357%_
                                                          _%$%body133114133354%_)
                                                         (_%$%g133094133359%_
                                                          _%$%tl133105133326%_)
                                                         (_%$%g133095133360%_
                                                          _%$%hd133104133323%_)
                                                         (_%$%g133096133361%_
                                                          _%$%hd133098133303%_))
                                                     (if (and (gx#identifier?
                                                               _%$%g133096133361%_)
                                                              (or (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g133096133361%_
                           (gx#datum->syntax '#f 'lambda/c))
                          (gx#free-identifier=?
                           _%$%g133096133361%_
                           (gx#datum->syntax '#f 'lambda)))
                      (let ()
                        (declare (not safe))
                        (_%method-receiver?129819%_ _%$%g133095133360%_)))
                 (_%__kont158928158929%_
                  _%$%g133093133357%_
                  _%$%g133094133359%_
                  _%$%g133095133360%_
                  _%$%g133096133361%_)
                 (_%__kont158932158933%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop133109133335%_
                                      _%$%target133106133329%_
                                      '()))))))
                          (if (gx#stx-pair? _%__stx158925158927%_)
                              (let ((_%$%e133097133299%_
                                     (gx#syntax-e _%__stx158925158927%_)))
                                (let ((_%$%tl133099133306%_
                                       (##cdr _%$%e133097133299%_))
                                      (_%$%hd133098133303%_
                                       (##car _%$%e133097133299%_)))
                                  (if (gx#stx-pair? _%$%tl133099133306%_)
                                      (let ((_%$%e133100133309%_
                                             (gx#syntax-e
                                              _%$%tl133099133306%_)))
                                        (let ((_%$%tl133102133316%_
                                               (##cdr _%$%e133100133309%_))
                                              (_%$%hd133101133313%_
                                               (##car _%$%e133100133309%_)))
                                          (if (gx#stx-pair?
                                               _%$%hd133101133313%_)
                                              (let ((_%$%e133103133319%_
                                                     (gx#syntax-e
                                                      _%$%hd133101133313%_)))
                                                (let ((_%$%tl133105133326%_
                                                       (##cdr _%$%e133103133319%_))
                                                      (_%$%hd133104133323%_
                                                       (##car _%$%e133103133319%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%tl133102133316%_)
                                                      (let ((_%__splice158930158931%_
                                                             (gx#syntax-split-splice->vector
                                                              _%$%tl133102133316%_
                                                              '0)))
                                                        (let ((_%$%tl133108133332%_
                                                               (##vector-ref
                                                                _%__splice158930158931%_
                                                                '1))
                                                              (_%$%target133106133329%_
                                                               (##vector-ref
                                                                _%__splice158930158931%_
                                                                '0)))
                                                          (if (gx#stx-null?
                                                               _%$%tl133108133332%_)
                                                              (_%__match158960158961%_
                                                               _%$%e133097133299%_
                                                               _%$%hd133098133303%_
                                                               _%$%tl133099133306%_
                                                               _%$%e133100133309%_
                                                               _%$%hd133101133313%_
                                                               _%$%tl133102133316%_
                                                               _%$%e133103133319%_
                                                               _%$%hd133104133323%_
                                                               _%$%tl133105133326%_
                                                               _%__splice158930158931%_
                                                               _%$%target133106133329%_
                                                               _%$%tl133108133332%_)
                                                              (_%__kont158932158933%_))))
                                                      (_%__kont158932158933%_))))
                                              (_%__kont158932158933%_))))
                                      (_%__kont158932158933%_))))
                              (_%__kont158932158933%_)))))))
                 (_%generate-interface-lambda-head129818%_
                  (lambda (_%self133062%_
                           _%args133064%_
                           _%type-id133065%_
                           _%method-id133066%_
                           _%sig133067%_)
                    (let* ((_%receiver133069%_
                            (let ()
                              (declare (not safe))
                              (_%lambda-receiver129822%_ _%self133062%_)))
                           (_g163177_
                            (let ()
                              (declare (not safe))
                              (_%lambda-signature-explode129823%_
                               _%sig133067%_))))
                      (begin
                        (let ((_g163178_
                               (if (##values? _g163177_)
                                   (##values-length _g163177_)
                                   1)))
                          (if (not (##fx= _g163178_ 3))
                              (error "Context expects 3 values" _g163178_)))
                        (let ((_%positionals133072%_
                               (##values-ref _g163177_ 0))
                              (_%keywords133074%_ (##values-ref _g163177_ 1))
                              (_%tail133075%_ (##values-ref _g163177_ 2)))
                          (let ((_%head133077%_
                                 (let ()
                                   (declare (not safe))
                                   (_%lambda-head129828%_
                                    _%self133062%_
                                    _%args133064%_
                                    _%positionals133072%_
                                    _%keywords133074%_
                                    _%tail133075%_
                                    _%type-id133065%_))))
                            (cons _%receiver133069%_ _%head133077%_)))))))
                 (_%method-receiver?129819%_
                  (lambda (_%self132958%_)
                    (let* ((_%__stx158963158965%_ _%self132958%_)
                           (_%$%g132962132981%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx158963158965%_))))
                      (let ((_%__kont158966158967%_
                             (lambda (_%$%g132964133029%_
                                      _%$%g132965133031%_
                                      _%$%g132966133032%_)
                               (if (gx#identifier? _%$%g132966133032%_)
                                   (if (gx#identifier? _%$%g132965133031%_)
                                       (let ((_%$e133050%_
                                              (gx#free-identifier=?
                                               _%$%g132965133031%_
                                               (gx#datum->syntax '#f ':))))
                                         (if _%$e133050%_
                                             _%$e133050%_
                                             (let ((_%$e133054%_
                                                    (gx#free-identifier=?
                                                     _%$%g132965133031%_
                                                     (gx#datum->syntax
                                                      '#f
                                                      ':-))))
                                               (if _%$e133054%_
                                                   _%$e133054%_
                                                   (gx#free-identifier=?
                                                    _%$%g132965133031%_
                                                    (gx#datum->syntax
                                                     '#f
                                                     '::-))))))
                                       '#f)
                                   '#f)))
                            (_%__kont158968158969%_
                             (lambda () (gx#identifier? _%self132958%_))))
                        (if (gx#stx-pair? _%__stx158963158965%_)
                            (let ((_%$%e132967132999%_
                                   (gx#syntax-e _%__stx158963158965%_)))
                              (let ((_%$%tl132969133006%_
                                     (##cdr _%$%e132967132999%_))
                                    (_%$%hd132968133003%_
                                     (##car _%$%e132967132999%_)))
                                (if (gx#stx-pair? _%$%tl132969133006%_)
                                    (let ((_%$%e132970133009%_
                                           (gx#syntax-e _%$%tl132969133006%_)))
                                      (let ((_%$%tl132972133016%_
                                             (##cdr _%$%e132970133009%_))
                                            (_%$%hd132971133013%_
                                             (##car _%$%e132970133009%_)))
                                        (if (gx#stx-pair? _%$%tl132972133016%_)
                                            (let ((_%$%e132973133019%_
                                                   (gx#syntax-e
                                                    _%$%tl132972133016%_)))
                                              (let ((_%$%tl132975133026%_
                                                     (##cdr _%$%e132973133019%_))
                                                    (_%$%hd132974133023%_
                                                     (##car _%$%e132973133019%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl132975133026%_)
                                                    (_%__kont158966158967%_
                                                     _%$%hd132974133023%_
                                                     _%$%hd132971133013%_
                                                     _%$%hd132968133003%_)
                                                    (_%__kont158968158969%_))))
                                            (_%__kont158968158969%_))))
                                    (_%__kont158968158969%_))))
                            (_%__kont158968158969%_))))))
                 (_%method-receiver129820%_
                  (lambda (_%self132870%_ _%type-id132872%_)
                    (if (gx#identifier? _%self132870%_)
                        (cons _%self132870%_
                              (cons '::- (cons _%type-id132872%_ '())))
                        (let* ((_%$%g132874132893%_
                                (lambda (_%$%g132875132889%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g132875132889%_)))
                               (_%$%g132873132954%_
                                (lambda (_%$%g132875132897%_)
                                  (if (gx#stx-pair? _%$%g132875132897%_)
                                      (let ((_%$%e132879132900%_
                                             (gx#syntax-e
                                              _%$%g132875132897%_)))
                                        (let ((_%$%hd132880132904%_
                                               (##car _%$%e132879132900%_))
                                              (_%$%tl132881132907%_
                                               (##cdr _%$%e132879132900%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl132881132907%_)
                                              (let ((_%$%e132882132910%_
                                                     (gx#syntax-e
                                                      _%$%tl132881132907%_)))
                                                (let ((_%$%hd132883132914%_
                                                       (##car _%$%e132882132910%_))
                                                      (_%$%tl132884132917%_
                                                       (##cdr _%$%e132882132910%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl132884132917%_)
                                                      (let ((_%$%e132885132920%_
                                                             (gx#syntax-e
                                                              _%$%tl132884132917%_)))
                                                        (let ((_%$%hd132886132924%_
                                                               (##car _%$%e132885132920%_))
                                                              (_%$%tl132887132927%_
                                                               (##cdr _%$%e132885132920%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl132887132927%_)
                                                              (if (eq? (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 (declare (not safe))
                                 (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                  _%stx129809%_
                                  _%$%hd132886132924%_))
                               (let ()
                                 (declare (not safe))
                                 (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                  _%stx129809%_
                                  _%type-id132872%_)))
                          (if (or (gx#free-identifier=?
                                   _%$%hd132883132914%_
                                   (gx#datum->syntax '#f ':))
                                  (gx#free-identifier=?
                                   _%$%hd132883132914%_
                                   (gx#datum->syntax '#f '::-)))
                              (cons _%$%hd132880132904%_
                                    (cons '::- (cons _%type-id132872%_ '())))
                              (cons _%$%hd132880132904%_
                                    (cons ':- (cons _%type-id132872%_ '()))))
                          (gx#raise-syntax-error
                           '#f
                           '"unexpected self type"
                           _%stx129809%_
                           _%self132870%_
                           _%type-id132872%_))
                      (let ()
                        (declare (not safe))
                        (_%$%g132874132893%_ _%$%g132875132897%_)))))
              (let ()
                (declare (not safe))
                (_%$%g132874132893%_ _%$%g132875132897%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g132874132893%_
                                                 _%$%g132875132897%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g132874132893%_
                                         _%$%g132875132897%_))))))
                          (declare (not safe))
                          (_%$%g132873132954%_ _%self132870%_)))))
                 (_%method-body129821%_
                  (lambda (_%receiver132655%_
                           _%body132657%_
                           _%interface?132658%_)
                    (let* ((_%$%g132660132668%_
                            (lambda (_%$%g132661132664%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g132661132664%_)))
                           (_%$%g132659132866%_
                            (lambda (_%$%g132661132672%_)
                              (let* ((_%__stx158993158995%_ _%body132657%_)
                                     (_%$%g132688132722%_
                                      (lambda ()
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx158993158995%_))))
                                (let ((_%__kont158996158997%_
                                       (lambda (_%$%g132690132835%_
                                                _%$%g132691132837%_)
                                         (if _%interface?132658%_
                                             (gx#raise-syntax-error
                                              '#f
                                              '"unexpected return type"
                                              _%stx129809%_
                                              _%$%g132691132837%_)
                                             (cons (gx#datum->syntax '#f '=>)
                                                   (cons _%$%g132691132837%_
                                                         (cons (gx#stx-wrap-source
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'with-receiver)
                              (cons _%$%g132661132672%_
                                    (foldr (lambda (_%$%g132853132856%_
                                                    _%$%g132854132859%_)
                                             (cons _%$%g132853132856%_
                                                   _%$%g132854132859%_))
                                           '()
                                           _%$%g132690132835%_)))
                        (gx#stx-source _%stx129809%_))
                       '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (_%__kont159000159001%_
                                       (lambda (_%$%g132707132757%_)
                                         (cons (gx#stx-wrap-source
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'with-receiver)
                                                      (cons _%$%g132661132672%_
                                                            (foldr (lambda (_%$%g132771132774%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%g132772132777%_)
                             (cons _%$%g132771132774%_ _%$%g132772132777%_))
                           '()
                           _%$%g132707132757%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (gx#stx-source _%stx129809%_))
                                               '()))))
                                  (let* ((_%__match159036159037%_
                                          (lambda (_%__splice159002159003%_
                                                   _%$%target132708132729%_
                                                   _%$%tl132710132732%_)
                                            (letrec ((_%$%loop132711132735%_
                                                      (lambda (_%$%hd132709132739%_
                                                               _%$%body132715132742%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd132709132739%_)
                                                            (let ((_%$%e132712132744%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd132709132739%_)))
                      (let ((_%$%lp-tl132714132751%_
                             (##cdr _%$%e132712132744%_))
                            (_%$%lp-hd132713132748%_
                             (##car _%$%e132712132744%_)))
                        (let ((__tmp163179
                               (cons _%$%lp-hd132713132748%_
                                     _%$%body132715132742%_)))
                          (declare (not safe))
                          (_%$%loop132711132735%_
                           _%$%lp-tl132714132751%_
                           __tmp163179))))
                    (let ((_%$%body132716132754%_
                           (reverse _%$%body132715132742%_)))
                      (declare (not safe))
                      (_%__kont159000159001%_ _%$%body132716132754%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop132711132735%_
                                                 _%$%target132708132729%_
                                                 '())))))
                                         (_%$%g132687132780%_
                                          (lambda ()
                                            (if (gx#stx-pair/null?
                                                 _%__stx158993158995%_)
                                                (let ((_%__splice159002159003%_
                                                       (gx#syntax-split-splice->vector
                                                        _%__stx158993158995%_
                                                        '0)))
                                                  (let ((_%$%tl132710132732%_
                                                         (##vector-ref
                                                          _%__splice159002159003%_
                                                          '1))
                                                        (_%$%target132708132729%_
                                                         (##vector-ref
                                                          _%__splice159002159003%_
                                                          '0)))
                                                    (if (gx#stx-null?
                                                         _%$%tl132710132732%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%__match159036159037%_
                                                           _%__splice159002159003%_
                                                           _%$%target132708132729%_
                                                           _%$%tl132710132732%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g132688132722%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g132688132722%_)))))
                                         (_%__match159028159029%_
                                          (lambda (_%$%e132692132787%_
                                                   _%$%hd132693132791%_
                                                   _%$%tl132694132794%_
                                                   _%$%e132695132797%_
                                                   _%$%hd132696132801%_
                                                   _%$%tl132697132804%_
                                                   _%__splice158998158999%_
                                                   _%$%target132698132807%_
                                                   _%$%tl132700132810%_)
                                            (letrec ((_%$%loop132701132813%_
                                                      (lambda (_%$%hd132699132817%_
                                                               _%$%body132705132820%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd132699132817%_)
                                                            (let ((_%$%e132702132822%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd132699132817%_)))
                      (let ((_%$%lp-tl132704132829%_
                             (##cdr _%$%e132702132822%_))
                            (_%$%lp-hd132703132826%_
                             (##car _%$%e132702132822%_)))
                        (let ((__tmp163180
                               (cons _%$%lp-hd132703132826%_
                                     _%$%body132705132820%_)))
                          (declare (not safe))
                          (_%$%loop132701132813%_
                           _%$%lp-tl132704132829%_
                           __tmp163180))))
                    (let ((_%$%body132706132832%_
                           (reverse _%$%body132705132820%_)))
                      (declare (not safe))
                      (_%__kont158996158997%_
                       _%$%body132706132832%_
                       _%$%hd132696132801%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop132701132813%_
                                                 _%$%target132698132807%_
                                                 '()))))))
                                    (if (gx#stx-pair? _%__stx158993158995%_)
                                        (let ((_%$%e132692132787%_
                                               (gx#syntax-e
                                                _%__stx158993158995%_)))
                                          (let ((_%$%tl132694132794%_
                                                 (##cdr _%$%e132692132787%_))
                                                (_%$%hd132693132791%_
                                                 (##car _%$%e132692132787%_)))
                                            (if (gx#identifier?
                                                 _%$%hd132693132791%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163181_|
                                                     _%$%hd132693132791%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl132694132794%_)
                                                        (let ((_%$%e132695132797%_
                                                               (gx#syntax-e
                                                                _%$%tl132694132794%_)))
                                                          (let ((_%$%tl132697132804%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e132695132797%_))
                        (_%$%hd132696132801%_ (##car _%$%e132695132797%_)))
                    (if (gx#stx-pair/null? _%$%tl132697132804%_)
                        (let ((_%__splice158998158999%_
                               (gx#syntax-split-splice->vector
                                _%$%tl132697132804%_
                                '0)))
                          (let ((_%$%tl132700132810%_
                                 (##vector-ref _%__splice158998158999%_ '1))
                                (_%$%target132698132807%_
                                 (##vector-ref _%__splice158998158999%_ '0)))
                            (if (gx#stx-null? _%$%tl132700132810%_)
                                (let ()
                                  (declare (not safe))
                                  (_%__match159028159029%_
                                   _%$%e132692132787%_
                                   _%$%hd132693132791%_
                                   _%$%tl132694132794%_
                                   _%$%e132695132797%_
                                   _%$%hd132696132801%_
                                   _%$%tl132697132804%_
                                   _%__splice158998158999%_
                                   _%$%target132698132807%_
                                   _%$%tl132700132810%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g132687132780%_)))))
                        (let () (declare (not safe)) (_%$%g132687132780%_)))))
                (let () (declare (not safe)) (_%$%g132687132780%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g132687132780%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g132687132780%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g132687132780%_)))))))))
                      (declare (not safe))
                      (_%$%g132659132866%_ _%receiver132655%_))))
                 (_%lambda-receiver129822%_
                  (lambda (_%self132652%_)
                    (if (gx#identifier? _%self132652%_)
                        _%self132652%_
                        (gx#stx-car _%self132652%_))))
                 (_%lambda-signature-explode129823%_
                  (lambda (_%sig132545%_)
                    (let _%loop132548%_ ((_%rest132551%_ _%sig132545%_)
                                         (_%args132553%_ '())
                                         (_%kws132554%_ '()))
                      (let* ((_%$%rest132555132570%_ _%rest132551%_)
                             (_%$%E132559132576%_
                              (lambda ()
                                (error '"No clause matching"
                                       _%$%rest132555132570%_
                                       '([(? keyword? key) hd . rest])
                                       '([hd . rest])
                                       '(tail))
                                (void))))
                        (let ((_%$%K132564132627%_
                               (lambda (_%rest132622%_
                                        _%hd132624%_
                                        _%key132625%_)
                                 (let ((__tmp163182
                                        (cons (let ()
                                                (declare (not safe))
                                                (_%argument-type129824%_
                                                 _%hd132624%_))
                                              (cons _%key132625%_
                                                    _%kws132554%_))))
                                   (declare (not safe))
                                   (_%loop132548%_
                                    _%rest132622%_
                                    _%args132553%_
                                    __tmp163182))))
                              (_%$%K132561132602%_
                               (lambda (_%rest132598%_ _%hd132600%_)
                                 (let ((__tmp163183
                                        (cons (let ()
                                                (declare (not safe))
                                                (_%argument-type129824%_
                                                 _%hd132600%_))
                                              _%args132553%_)))
                                   (declare (not safe))
                                   (_%loop132548%_
                                    _%rest132598%_
                                    __tmp163183
                                    _%kws132554%_))))
                              (_%$%K132560132585%_
                               (lambda (_%tail132582%_)
                                 (values (reverse! _%args132553%_)
                                         (reverse! _%kws132554%_)
                                         (gx#stx-e _%tail132582%_)))))
                          (if (pair? _%$%rest132555132570%_)
                              (let ((_%$%tl132566132634%_
                                     (##cdr _%$%rest132555132570%_))
                                    (_%$%hd132565132631%_
                                     (##car _%$%rest132555132570%_)))
                                (if (keyword? _%$%hd132565132631%_)
                                    (if (pair? _%$%tl132566132634%_)
                                        (let ((_%$%tl132568132643%_
                                               (##cdr _%$%tl132566132634%_))
                                              (_%$%hd132567132640%_
                                               (##car _%$%tl132566132634%_)))
                                          (let ((_%key132637%_
                                                 _%$%hd132565132631%_)
                                                (_%hd132646%_
                                                 _%$%hd132567132640%_)
                                                (_%rest132649%_
                                                 _%$%tl132568132643%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K132564132627%_
                                               _%rest132649%_
                                               _%hd132646%_
                                               _%key132637%_))))
                                        (let ((_%hd132612%_
                                               _%$%hd132565132631%_)
                                              (_%rest132615%_
                                               _%$%tl132566132634%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K132561132602%_
                                             _%rest132615%_
                                             _%hd132612%_))))
                                    (let ((_%hd132612%_ _%$%hd132565132631%_)
                                          (_%rest132615%_
                                           _%$%tl132566132634%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K132561132602%_
                                         _%rest132615%_
                                         _%hd132612%_)))))
                              (let ((_%tail132589%_ _%$%rest132555132570%_))
                                (declare (not safe))
                                (_%$%K132560132585%_ _%tail132589%_))))))))
                 (_%argument-type129824%_
                  (lambda (_%arg132441%_)
                    (let* ((_%$%arg132443132459%_ _%arg132441%_)
                           (_%$%else132447132471%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"BUG: unexpected argument in signature"
                               _%stx129809%_
                               _%arg132441%_))))
                      (let ((_%$%K132457132541%_ (lambda () '(:- :t)))
                            (_%$%K132452132513%_
                             (lambda (_%default132509%_ _%id132511%_)
                               '(:- :t)))
                            (_%$%K132449132487%_
                             (lambda (_%contract132477%_ _%id132479%_)
                               (if (let ()
                                     (declare (not safe))
                                     (|gerbil/core/contract~Interface[1]#signature-contract?|
                                      _%contract132477%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%extract-type129825%_
                                      _%contract132477%_))
                                   (if (and (pair? _%contract132477%_)
                                            (let ((__tmp163184
                                                   (##cdr _%contract132477%_)))
                                              (declare (not safe))
                                              (|gerbil/core/contract~Interface[1]#signature-contract?|
                                               __tmp163184)))
                                       (let ((__tmp163185
                                              (##cdr _%contract132477%_)))
                                         (declare (not safe))
                                         (_%extract-type129825%_ __tmp163185))
                                       (gx#raise-syntax-error
                                        '#f
                                        '"BUG: unexpected argument contract in signature"
                                        _%stx129809%_
                                        _%arg132441%_))))))
                        (let ((_%$%try-match132445132535%_
                               (lambda ()
                                 (if (pair? _%$%arg132443132459%_)
                                     (let ((_%$%tl132454132520%_
                                            (##cdr _%$%arg132443132459%_))
                                           (_%$%hd132453132517%_
                                            (##car _%$%arg132443132459%_)))
                                       (if (pair? _%$%tl132454132520%_)
                                           (let ((_%$%tl132456132529%_
                                                  (##cdr _%$%tl132454132520%_))
                                                 (_%$%hd132455132526%_
                                                  (##car _%$%tl132454132520%_)))
                                             (if (null? _%$%tl132456132529%_)
                                                 (let ((_%id132523%_
                                                        _%$%hd132453132517%_)
                                                       (_%default132532%_
                                                        _%$%hd132455132526%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K132452132513%_
                                                      _%default132532%_
                                                      _%id132523%_)))
                                                 (let ((_%id132497%_
                                                        _%$%hd132453132517%_)
                                                       (_%contract132500%_
                                                        _%$%tl132454132520%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K132449132487%_
                                                      _%contract132500%_
                                                      _%id132497%_)))))
                                           (let ((_%id132497%_
                                                  _%$%hd132453132517%_)
                                                 (_%contract132500%_
                                                  _%$%tl132454132520%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%K132449132487%_
                                                _%contract132500%_
                                                _%id132497%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else132447132471%_))))))
                          (if (gx#identifier? _%$%arg132443132459%_)
                              (let ()
                                (declare (not safe))
                                (_%$%K132457132541%_))
                              (let ()
                                (declare (not safe))
                                (_%$%try-match132445132535%_))))))))
                 (_%extract-type129825%_
                  (lambda (_%contract132320%_)
                    (let* ((_%$%contract132322132333%_ _%contract132320%_)
                           (_%$%E132325132339%_
                            (lambda ()
                              (error '"No clause matching"
                                     _%$%contract132322132333%_
                                     '([sigil detail . rest])
                                     '([]))
                              (void))))
                      (let ((_%$%K132327132416%_
                             (lambda (_%rest132355%_
                                      _%detail132357%_
                                      _%sigil132358%_)
                               (if (or (gx#free-identifier=?
                                        _%sigil132358%_
                                        (gx#datum->syntax '#f ':))
                                       (gx#free-identifier=?
                                        _%sigil132358%_
                                        (gx#datum->syntax '#f '::-)))
                                   (cons '::-
                                         (cons (gx#syntax-local-introduce
                                                _%detail132357%_)
                                               '()))
                                   (if (gx#free-identifier=?
                                        _%sigil132358%_
                                        (gx#datum->syntax '#f ':-))
                                       (cons ':-
                                             (cons (gx#syntax-local-introduce
                                                    _%detail132357%_)
                                                   '()))
                                       (if (gx#free-identifier=?
                                            _%sigil132358%_
                                            (gx#datum->syntax '#f ':^))
                                           (cons ':^
                                                 (cons (gx#syntax-local-introduce
                                                        _%detail132357%_)
                                                       '()))
                                           (if (gx#free-identifier=?
                                                _%sigil132358%_
                                                (gx#datum->syntax '#f ':?))
                                               (let* ((_%$%g132372132380%_
                                                       (lambda (_%$%g132373132376%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g132373132376%_)))
                                                      (_%$%g132371132404%_
                                                       (lambda (_%$%g132373132384%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                '::-)
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'Maybe)
                                   (cons _%$%g132373132384%_ '()))
                             '()))))
              (__tmp163186 (gx#syntax-local-introduce _%detail132357%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g132371132404%_
                                                  __tmp163186))
                                               (if (or (gx#free-identifier=?
                                                        _%sigil132358%_
                                                        (gx#datum->syntax
                                                         '#f
                                                         ':~))
                                                       (gx#free-identifier=?
                                                        _%sigil132358%_
                                                        (gx#datum->syntax
                                                         '#f
                                                         ':=)))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%extract-type129825%_
                                                      _%rest132355%_))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"BUG: unexpected contract sigil in signature"
                                                    _%stx129809%_
                                                    _%sigil132358%_))))))))
                            (_%$%K132326132347%_ (lambda () '(:- :t))))
                        (let ((_%$%try-match132324132351%_
                               (lambda ()
                                 (if (null? _%$%contract132322132333%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%K132326132347%_))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E132325132339%_))))))
                          (if (pair? _%$%contract132322132333%_)
                              (let ((_%$%tl132329132423%_
                                     (##cdr _%$%contract132322132333%_))
                                    (_%$%hd132328132420%_
                                     (##car _%$%contract132322132333%_)))
                                (if (pair? _%$%tl132329132423%_)
                                    (let ((_%$%tl132331132432%_
                                           (##cdr _%$%tl132329132423%_))
                                          (_%$%hd132330132429%_
                                           (##car _%$%tl132329132423%_)))
                                      (let ((_%sigil132426%_
                                             _%$%hd132328132420%_)
                                            (_%detail132435%_
                                             _%$%hd132330132429%_)
                                            (_%rest132438%_
                                             _%$%tl132331132432%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K132327132416%_
                                           _%rest132438%_
                                           _%detail132435%_
                                           _%sigil132426%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E132325132339%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%try-match132324132351%_))))))))
                 (_%lambda-argument?129826%_
                  (lambda (_%arg132211%_)
                    (let ((_%$e132214%_ (gx#identifier? _%arg132211%_)))
                      (if _%$e132214%_
                          _%$e132214%_
                          (let* ((_%__stx159087159089%_ _%arg132211%_)
                                 (_%$%g132219132240%_
                                  (lambda ()
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%__stx159087159089%_))))
                            (let ((_%__kont159090159091%_
                                   (lambda (_%$%g132221132296%_
                                            _%$%g132222132298%_)
                                     (gx#identifier? _%$%g132222132298%_)))
                                  (_%__kont159094159095%_ (lambda () '#f)))
                              (let ((_%__match159110159111%_
                                     (lambda (_%$%e132223132258%_
                                              _%$%hd132224132262%_
                                              _%$%tl132225132265%_
                                              _%__splice159092159093%_
                                              _%$%target132226132268%_
                                              _%$%tl132228132271%_)
                                       (letrec ((_%$%loop132229132274%_
                                                 (lambda (_%$%hd132227132278%_
                                                          _%$%contract132233132281%_)
                                                   (if (gx#stx-pair?
                                                        _%$%hd132227132278%_)
                                                       (let ((_%$%e132230132283%_
                                                              (gx#syntax-e
                                                               _%$%hd132227132278%_)))
                                                         (let ((_%$%lp-tl132232132290%_
                                                                (##cdr _%$%e132230132283%_))
                                                               (_%$%lp-hd132231132287%_
                                                                (##car _%$%e132230132283%_)))
                                                           (let ((__tmp163187
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%lp-hd132231132287%_
                                _%$%contract132233132281%_)))
                     (declare (not safe))
                     (_%$%loop132229132274%_
                      _%$%lp-tl132232132290%_
                      __tmp163187))))
               (let ((_%$%contract132234132293%_
                      (reverse _%$%contract132233132281%_)))
                 (_%__kont159090159091%_
                  _%$%contract132234132293%_
                  _%$%hd132224132262%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop132229132274%_
                                            _%$%target132226132268%_
                                            '()))))))
                                (if (gx#stx-pair? _%__stx159087159089%_)
                                    (let ((_%$%e132223132258%_
                                           (gx#syntax-e
                                            _%__stx159087159089%_)))
                                      (let ((_%$%tl132225132265%_
                                             (##cdr _%$%e132223132258%_))
                                            (_%$%hd132224132262%_
                                             (##car _%$%e132223132258%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl132225132265%_)
                                            (let ((_%__splice159092159093%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl132225132265%_
                                                    '0)))
                                              (let ((_%$%tl132228132271%_
                                                     (##vector-ref
                                                      _%__splice159092159093%_
                                                      '1))
                                                    (_%$%target132226132268%_
                                                     (##vector-ref
                                                      _%__splice159092159093%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl132228132271%_)
                                                    (_%__match159110159111%_
                                                     _%$%e132223132258%_
                                                     _%$%hd132224132262%_
                                                     _%$%tl132225132265%_
                                                     _%__splice159092159093%_
                                                     _%$%target132226132268%_
                                                     _%$%tl132228132271%_)
                                                    (_%__kont159094159095%_))))
                                            (_%__kont159094159095%_))))
                                    (_%__kont159094159095%_)))))))))
                 (_%lambda-argument-contract129827%_
                  (lambda (_%arg131910%_ _%sig-contract131912%_)
                    (letrec ((_%verify-type131914%_
                              (lambda (_%type132207%_ _%sig-type132209%_)
                                (if (let ((__tmp163189
                                           (let ()
                                             (declare (not safe))
                                             (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                              _%stx129809%_
                                              _%type132207%_)))
                                          (__tmp163188
                                           (let ()
                                             (declare (not safe))
                                             (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                              _%stx129809%_
                                              _%sig-type132209%_))))
                                      (declare (not safe))
                                      (gerbil/core/contract~TypeInfo#same-type?
                                       __tmp163189
                                       __tmp163188))
                                    '#!void
                                    (gx#raise-syntax-error
                                     '#f
                                     '"invalid interface method implementation; unexpected argument type"
                                     _%stx129809%_
                                     _%arg131910%_
                                     _%type132207%_
                                     _%sig-type132209%_)))))
                      (if (gx#identifier? _%arg131910%_)
                          (cons _%arg131910%_ _%sig-contract131912%_)
                          (let* ((_%$%g131917131938%_
                                  (lambda (_%$%g131918131934%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g131918131934%_)))
                                 (_%$%g131916132203%_
                                  (lambda (_%$%g131918131942%_)
                                    (if (gx#stx-pair? _%$%g131918131942%_)
                                        (let ((_%$%e131921131945%_
                                               (gx#syntax-e
                                                _%$%g131918131942%_)))
                                          (let ((_%$%hd131922131949%_
                                                 (##car _%$%e131921131945%_))
                                                (_%$%tl131923131952%_
                                                 (##cdr _%$%e131921131945%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl131923131952%_)
                                                (let ((_g163190_
                                                       (gx#syntax-split-splice
                                                        _%$%tl131923131952%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g163191_
                                                           (if (##values?
                                                                _g163190_)
                                                               (##values-length
                                                                _g163190_)
                                                               1)))
                                                      (if (not (##fx= _g163191_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g163191_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target131924131955%_
                                                           (##values-ref
                                                            _g163190_
                                                            0))
                                                          (_%$%tl131926131958%_
                                                           (##values-ref
                                                            _g163190_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl131926131958%_)
                                                          (letrec ((_%$%loop131927131961%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd131925131965%_
                                     _%$%contract131931131968%_)
                              (if (gx#stx-pair? _%$%hd131925131965%_)
                                  (let ((_%$%e131928131970%_
                                         (gx#syntax-e _%$%hd131925131965%_)))
                                    (let ((_%$%lp-hd131929131974%_
                                           (##car _%$%e131928131970%_))
                                          (_%$%lp-tl131930131977%_
                                           (##cdr _%$%e131928131970%_)))
                                      (let ((__tmp163192
                                             (cons _%$%lp-hd131929131974%_
                                                   _%$%contract131931131968%_)))
                                        (declare (not safe))
                                        (_%$%loop131927131961%_
                                         _%$%lp-tl131930131977%_
                                         __tmp163192))))
                                  (let ((_%$%contract131932131980%_
                                         (reverse _%$%contract131931131968%_)))
                                    (let _%loop132002%_ ((_%rest132005%_
                                                          (foldr (lambda (_%$%g132194132197%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g132195132200%_)
                           (cons _%$%g132194132197%_ _%$%g132195132200%_))
                         '()
                         _%$%contract131932131980%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let* ((_%__stx159113159115%_
                                              _%rest132005%_)
                                             (_%$%g132011132042%_
                                              (lambda ()
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%__stx159113159115%_))))
                                        (let ((_%__kont159116159117%_
                                               (lambda (_%$%g132013132178%_)
                                                 (let ((__tmp163193
                                                        (cadr _%sig-contract131912%_)))
                                                   (declare (not safe))
                                                   (_%verify-type131914%_
                                                    _%$%g132013132178%_
                                                    __tmp163193))
                                                 (cons _%$%hd131922131949%_
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':-)
                                                             (cons _%$%g132013132178%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont159118159119%_
                                               (lambda (_%$%g132020132128%_
                                                        _%$%g132021132130%_)
                                                 (let ((__tmp163194
                                                        (cadr _%sig-contract131912%_)))
                                                   (declare (not safe))
                                                   (_%verify-type131914%_
                                                    _%$%g132020132128%_
                                                    __tmp163194))
                                                 (cons _%$%hd131922131949%_
                                                       _%sig-contract131912%_)))
                                              (_%__kont159120159121%_
                                               (lambda (_%$%g132028132080%_
                                                        _%$%g132029132082%_
                                                        _%$%g132030132083%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%loop132002%_
                                                    _%$%g132028132080%_))))
                                              (_%__kont159122159123%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  _%stx129809%_
                                                  '"invalid interface method implementation; unexpected argument contract"
                                                  _%stx129809%_
                                                  _%arg131910%_))))
                                          (let* ((_%__match159152159153%_
                                                  (lambda (_%$%e132022132108%_
                                                           _%$%hd132023132112%_
                                                           _%$%tl132024132115%_
                                                           _%$%e132025132118%_
                                                           _%$%hd132026132122%_
                                                           _%$%tl132027132125%_)
                                                    (let ((_%$%g132020132128%_
                                                           _%$%hd132026132122%_)
                                                          (_%$%g132021132130%_
                                                           _%$%hd132023132112%_))
                                                      (if (or (gx#free-identifier=?
                                                               _%$%g132021132130%_
                                                               (gx#datum->syntax
                                                                '#f
                                                                ':))
                                                              (gx#free-identifier=?
                                                               _%$%g132021132130%_
                                                               (gx#datum->syntax
                                                                '#f
                                                                '::-))
                                                              (gx#free-identifier=?
                                                               _%$%g132021132130%_
                                                               (gx#datum->syntax
                                                                '#f
                                                                ':?)))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont159118159119%_
                                                             _%$%g132020132128%_
                                                             _%$%g132021132130%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont159120159121%_
                                                             _%$%tl132027132125%_
                                                             _%$%hd132026132122%_
                                                             _%$%hd132023132112%_))))))
                                                 (_%__match159146159147%_
                                                  (lambda (_%$%e132022132108%_
                                                           _%$%hd132023132112%_
                                                           _%$%tl132024132115%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl132024132115%_)
                                                        (let ((_%$%e132025132118%_
                                                               (gx#syntax-e
                                                                _%$%tl132024132115%_)))
                                                          (let ((_%$%tl132027132125%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e132025132118%_))
                        (_%$%hd132026132122%_ (##car _%$%e132025132118%_)))
                    (let ()
                      (declare (not safe))
                      (_%__match159152159153%_
                       _%$%e132022132108%_
                       _%$%hd132023132112%_
                       _%$%tl132024132115%_
                       _%$%e132025132118%_
                       _%$%hd132026132122%_
                       _%$%tl132027132125%_))))
                (let () (declare (not safe)) (_%__kont159122159123%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (gx#stx-pair?
                                                 _%__stx159113159115%_)
                                                (let ((_%$%e132014132158%_
                                                       (gx#syntax-e
                                                        _%__stx159113159115%_)))
                                                  (let ((_%$%tl132016132165%_
                                                         (##cdr _%$%e132014132158%_))
                                                        (_%$%hd132015132162%_
                                                         (##car _%$%e132014132158%_)))
                                                    (if (gx#identifier?
                                                         _%$%hd132015132162%_)
                                                        (if (gx#free-identifier=?
                                                             |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163195_|
                                                             _%$%hd132015132162%_)
                                                            (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl132016132165%_)
                        (let ((_%$%e132017132168%_
                               (gx#syntax-e _%$%tl132016132165%_)))
                          (let ((_%$%tl132019132175%_
                                 (##cdr _%$%e132017132168%_))
                                (_%$%hd132018132172%_
                                 (##car _%$%e132017132168%_)))
                            (let ()
                              (declare (not safe))
                              (_%__kont159116159117%_ _%$%hd132018132172%_))))
                        (let () (declare (not safe)) (_%__kont159122159123%_)))
                    (let ()
                      (declare (not safe))
                      (_%__match159146159147%_
                       _%$%e132014132158%_
                       _%$%hd132015132162%_
                       _%$%tl132016132165%_)))
                (let ()
                  (declare (not safe))
                  (_%__match159146159147%_
                   _%$%e132014132158%_
                   _%$%hd132015132162%_
                   _%$%tl132016132165%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__kont159122159123%_))))))))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop131927131961%_ _%$%target131924131955%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g131917131938%_ _%$%g131918131942%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g131917131938%_
                                                   _%$%g131918131942%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g131917131938%_
                                           _%$%g131918131942%_))))))
                            (declare (not safe))
                            (_%$%g131916132203%_ _%arg131910%_))))))
                 (_%lambda-head129828%_
                  (lambda (_%self131589%_
                           _%args131591%_
                           _%positionals131592%_
                           _%keywords131593%_
                           _%tail131594%_
                           _%type-id131595%_)
                    (letrec ((_%syntax-error!131597%_
                              (lambda (_%what131906%_ _%detail131908%_)
                                (gx#raise-syntax-error
                                 '#f
                                 (string-append
                                  '"invalid interface method implementation; "
                                  _%what131906%_)
                                 _%stx129809%_
                                 _%args131591%_
                                 _%detail131908%_)))
                             (_%finish131599%_
                              (lambda (_%pos131846%_
                                       _%kws131848%_
                                       _%tail131849%_)
                                (let _%loop131851%_ ((_%rest131854%_
                                                      _%keywords131593%_))
                                  (let* ((_%$%rest131856131866%_
                                          _%rest131854%_)
                                         (_%$%else131858131878%_
                                          (lambda ()
                                            (cons (let ()
                                                    (declare (not safe))
                                                    (_%method-receiver129820%_
                                                     _%self131589%_
                                                     _%type-id131595%_))
                                                  (append (reverse!
                                                           _%pos131846%_)
                                                          (##append
                                                           (reverse!
                                                            _%kws131848%_)
                                                           _%tail131849%_)))))
                                         (_%$%K131860131886%_
                                          (lambda (_%rest131882%_
                                                   _%key131884%_)
                                            (if (memq _%key131884%_
                                                      _%kws131848%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%loop131851%_
                                                   _%rest131882%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%syntax-error!131597%_
                                                   '"missing keyword argument"
                                                   _%key131884%_))))))
                                    (if (pair? _%$%rest131856131866%_)
                                        (let ((_%$%hd131861131890%_
                                               (##car _%$%rest131856131866%_))
                                              (_%$%tl131862131893%_
                                               (##cdr _%$%rest131856131866%_)))
                                          (let ((_%key131896%_
                                                 _%$%hd131861131890%_))
                                            (if (pair? _%$%tl131862131893%_)
                                                (let* ((_%$%tl131864131899%_
                                                        (##cdr _%$%tl131862131893%_))
                                                       (_%rest131903%_
                                                        _%$%tl131864131899%_))
                                                  (declare (not safe))
                                                  (_%$%K131860131886%_
                                                   _%rest131903%_
                                                   _%key131896%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else131858131878%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else131858131878%_))))))))
                      (let _%loop131601%_ ((_%rest-args131604%_ _%args131591%_)
                                           (_%rest-pos131606%_
                                            _%positionals131592%_)
                                           (_%pos131607%_ '())
                                           (_%kws131608%_ '()))
                        (let* ((_%__stx159167159169%_ _%rest-args131604%_)
                               (_%$%g131616131639%_
                                (lambda ()
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%__stx159167159169%_))))
                          (let ((_%__kont159170159171%_
                                 (lambda (_%$%g131618131786%_
                                          _%$%g131619131788%_)
                                   (let* ((_%$%rest-pos131798131806%_
                                           _%rest-pos131606%_)
                                          (_%$%else131800131818%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (_%syntax-error!131597%_
                                                '"unexpected positional argument"
                                                _%$%g131619131788%_))))
                                          (_%$%K131802131826%_
                                           (lambda (_%rest-pos131822%_
                                                    _%contract131824%_)
                                             (let ((__tmp163196
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%lambda-argument-contract129827%_
                                                             _%$%g131619131788%_
                                                             _%contract131824%_))
                                                          _%pos131607%_)))
                                               (declare (not safe))
                                               (_%loop131601%_
                                                _%$%g131618131786%_
                                                _%rest-pos131822%_
                                                __tmp163196
                                                _%kws131608%_)))))
                                     (if (pair? _%$%rest-pos131798131806%_)
                                         (let ((_%$%hd131803131830%_
                                                (##car _%$%rest-pos131798131806%_))
                                               (_%$%tl131804131833%_
                                                (##cdr _%$%rest-pos131798131806%_)))
                                           (let* ((_%contract131836%_
                                                   _%$%hd131803131830%_)
                                                  (_%rest-pos131839%_
                                                   _%$%tl131804131833%_))
                                             (declare (not safe))
                                             (_%$%K131802131826%_
                                              _%rest-pos131839%_
                                              _%contract131836%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else131800131818%_))))))
                                (_%__kont159172159173%_
                                 (lambda (_%$%g131623131738%_
                                          _%$%g131624131740%_
                                          _%$%g131625131741%_)
                                   (let ((_%key131755%_
                                          (gx#stx-e _%$%g131625131741%_)))
                                     (if (memq _%key131755%_ _%kws131608%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%syntax-error!131597%_
                                            '"duplicate keyword argument"
                                            _%key131755%_))
                                         (let ((_%$e131760%_
                                                (pgetq _%key131755%_
                                                       _%keywords131593%_)))
                                           (if _%$e131760%_
                                               (let ((__tmp163197
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%lambda-argument-contract129827%_
                                                               _%$%g131624131740%_
                                                               _%$e131760%_))
                                                            (cons _%key131755%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%kws131608%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%loop131601%_
                                                  _%$%g131623131738%_
                                                  _%rest-pos131606%_
                                                  _%pos131607%_
                                                  __tmp163197))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%syntax-error!131597%_
                                                  '"unexpected keyword argument"
                                                  _%key131755%_))))))))
                                (_%__kont159174159175%_
                                 (lambda (_%$%g131632131702%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%syntax-error!131597%_
                                      '"missing positional arguments"
                                      _%$%g131632131702%_))))
                                (_%__kont159176159177%_
                                 (lambda (_%$%g131633131679%_)
                                   (if (symbol? _%tail131594%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%finish131599%_
                                          _%pos131607%_
                                          _%kws131608%_
                                          _%$%g131633131679%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%syntax-error!131597%_
                                          '"unexpected tail argument"
                                          _%$%g131633131679%_)))))
                                (_%__kont159178159179%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (_%syntax-error!131597%_
                                      '"missing positional arguments"
                                      _%rest-pos131606%_))))
                                (_%__kont159180159181%_
                                 (lambda ()
                                   (if (null? _%tail131594%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%finish131599%_
                                          _%pos131607%_
                                          _%kws131608%_
                                          '()))
                                       (let ()
                                         (declare (not safe))
                                         (_%syntax-error!131597%_
                                          '"missing tail argument"
                                          _%tail131594%_)))))
                                (_%__kont159182159183%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (_%syntax-error!131597%_
                                      '"unexpected formal in lambda"
                                      _%rest-args131604%_)))))
                            (let* ((_%$%g131613131672%_
                                    (lambda ()
                                      (if (gx#stx-null? _%__stx159167159169%_)
                                          (if (pair? _%rest-pos131606%_)
                                              (_%__kont159178159179%_)
                                              (_%__kont159180159181%_))
                                          (_%__kont159182159183%_))))
                                   (_%$%g131612131695%_
                                    (lambda ()
                                      (let ((_%$%g131633131679%_
                                             _%__stx159167159169%_))
                                        (if (gx#identifier?
                                             _%$%g131633131679%_)
                                            (_%__kont159176159177%_
                                             _%$%g131633131679%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g131613131672%_))))))
                                   (_%$%g131611131711%_
                                    (lambda ()
                                      (let ((_%$%g131632131702%_
                                             _%__stx159167159169%_))
                                        (if (and (gx#identifier?
                                                  _%$%g131632131702%_)
                                                 (pair? _%rest-pos131606%_))
                                            (_%__kont159174159175%_
                                             _%$%g131632131702%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g131612131695%_))))))
                                   (_%__match159202159203%_
                                    (lambda (_%$%e131626131718%_
                                             _%$%hd131627131722%_
                                             _%$%tl131628131725%_
                                             _%$%e131629131728%_
                                             _%$%hd131630131732%_
                                             _%$%tl131631131735%_)
                                      (let ((_%$%g131623131738%_
                                             _%$%tl131631131735%_)
                                            (_%$%g131624131740%_
                                             _%$%hd131630131732%_)
                                            (_%$%g131625131741%_
                                             _%$%hd131627131722%_))
                                        (if (and (gx#stx-keyword?
                                                  _%$%g131625131741%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%lambda-argument?129826%_
                                                    _%$%g131624131740%_)))
                                            (_%__kont159172159173%_
                                             _%$%g131623131738%_
                                             _%$%g131624131740%_
                                             _%$%g131625131741%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g131611131711%_))))))
                                   (_%__match159196159197%_
                                    (lambda (_%$%e131626131718%_
                                             _%$%hd131627131722%_
                                             _%$%tl131628131725%_)
                                      (if (gx#stx-pair? _%$%tl131628131725%_)
                                          (let ((_%$%e131629131728%_
                                                 (gx#syntax-e
                                                  _%$%tl131628131725%_)))
                                            (let ((_%$%tl131631131735%_
                                                   (##cdr _%$%e131629131728%_))
                                                  (_%$%hd131630131732%_
                                                   (##car _%$%e131629131728%_)))
                                              (_%__match159202159203%_
                                               _%$%e131626131718%_
                                               _%$%hd131627131722%_
                                               _%$%tl131628131725%_
                                               _%$%e131629131728%_
                                               _%$%hd131630131732%_
                                               _%$%tl131631131735%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g131611131711%_)))))
                                   (_%__match159190159191%_
                                    (lambda (_%$%e131620131776%_
                                             _%$%hd131621131780%_
                                             _%$%tl131622131783%_)
                                      (let ((_%$%g131618131786%_
                                             _%$%tl131622131783%_)
                                            (_%$%g131619131788%_
                                             _%$%hd131621131780%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (_%lambda-argument?129826%_
                                               _%$%g131619131788%_))
                                            (_%__kont159170159171%_
                                             _%$%g131618131786%_
                                             _%$%g131619131788%_)
                                            (_%__match159196159197%_
                                             _%$%e131620131776%_
                                             _%$%hd131621131780%_
                                             _%$%tl131622131783%_))))))
                              (if (gx#stx-pair? _%__stx159167159169%_)
                                  (let ((_%$%e131620131776%_
                                         (gx#syntax-e _%__stx159167159169%_)))
                                    (let ((_%$%tl131622131783%_
                                           (##cdr _%$%e131620131776%_))
                                          (_%$%hd131621131780%_
                                           (##car _%$%e131620131776%_)))
                                      (_%__match159190159191%_
                                       _%$%e131620131776%_
                                       _%$%hd131621131780%_
                                       _%$%tl131622131783%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g131611131711%_))))))))))
                 (_%constructor-declaration129829%_
                  (lambda (_%method-id131516%_
                           _%type-id131518%_
                           _%args131519%_)
                    (let ((_%klass131521%_
                           (gx#syntax-local-value _%type-id131518%_ false)))
                      (if (and (let ()
                                 (declare (not safe))
                                 (class-instance?
                                  gerbil/core/mop~MOP-2#class-type-info::t
                                  _%klass131521%_))
                               (eq? (gx#stx-e _%method-id131516%_)
                                    (let ((__obj160878 _%klass131521%_))
                                      (if (##structure-direct-instance-of?
                                           __obj160878
                                           'gerbil/core#class-type-info::t)
                                          (##unchecked-structure-ref
                                           __obj160878
                                           '14
                                           '#f
                                           '#f)
                                          (unchecked-slot-ref
                                           __obj160878
                                           'constructor-method))))
                               (let ((__obj160879 _%klass131521%_))
                                 (if (##structure-direct-instance-of?
                                      __obj160879
                                      'gerbil/core#class-type-info::t)
                                     (##unchecked-structure-ref
                                      __obj160879
                                      '15
                                      '#f
                                      '#f)
                                     (unchecked-slot-ref
                                      __obj160879
                                      'constructor)))
                               (not (gx#import-binding?
                                     (gx#core-resolve-identifier
                                      _%type-id131518%_))))
                          (let* ((_%$%g131524131539%_
                                  (lambda (_%$%g131525131535%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g131525131535%_)))
                                 (_%$%g131523131585%_
                                  (lambda (_%$%g131525131543%_)
                                    (if (gx#stx-pair? _%$%g131525131543%_)
                                        (let ((_%$%e131528131546%_
                                               (gx#syntax-e
                                                _%$%g131525131543%_)))
                                          (let ((_%$%hd131529131550%_
                                                 (##car _%$%e131528131546%_))
                                                (_%$%tl131530131553%_
                                                 (##cdr _%$%e131528131546%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl131530131553%_)
                                                (let ((_%$%e131531131556%_
                                                       (gx#syntax-e
                                                        _%$%tl131530131553%_)))
                                                  (let ((_%$%hd131532131560%_
                                                         (##car _%$%e131531131556%_))
                                                        (_%$%tl131533131563%_
                                                         (##cdr _%$%e131531131556%_)))
                                                    (if (gx#stx-null?
                                                         _%$%tl131533131563%_)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '%#bind-runtime-properties!)
                            (cons (cons _%$%hd131529131550%_ '())
                                  (cons (cons 'type:
                                              (cons _%$%hd131532131560%_ '()))
                                        '())))
                      '())
                (let ()
                  (declare (not safe))
                  (_%$%g131524131539%_ _%$%g131525131543%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g131524131539%_
                                                   _%$%g131525131543%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g131524131539%_
                                           _%$%g131525131543%_)))))
                                 (__tmp163198
                                  (list (let ((__obj160880 _%klass131521%_))
                                          (if (##structure-direct-instance-of?
                                               __obj160880
                                               'gerbil/core#class-type-info::t)
                                              (##unchecked-structure-ref
                                               __obj160880
                                               '15
                                               '#f
                                               '#f)
                                              (unchecked-slot-ref
                                               __obj160880
                                               'constructor)))
                                        (let ()
                                          (declare (not safe))
                                          (|gerbil/core/contract~Interface[1]#procedure-type-repr|
                                           _%args131519%_
                                           _%type-id131518%_
                                           '#f)))))
                            (declare (not safe))
                            (_%$%g131523131585%_ __tmp163198))
                          '()))))
                 (_%generate-class-method129830%_
                  (lambda (_%method-id130029%_
                           _%type-id130031%_
                           _%impl130032%_
                           _%rest130033%_)
                    (letrec* ((_%info130035%_
                               (let ((_%$%_131478131480%_
                                      (gx#current-expander-compiling?)))
                                 (if _%$%_131478131480%_
                                     (let* ((_%_131483%_ _%$%_131478131480%_)
                                            (_%$%klass131485131487%_
                                             (gx#syntax-local-value
                                              _%type-id130031%_
                                              false)))
                                       (if _%$%klass131485131487%_
                                           (let* ((_%klass131490%_
                                                   _%$%klass131485131487%_)
                                                  (_%$%_131492131494%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (class-instance?
                                                      gerbil/core/mop~MOP-2#class-type-info::t
                                                      _%klass131490%_))))
                                             (if _%$%_131492131494%_
                                                 (let* ((_%_131497%_
                                                         _%$%_131492131494%_)
                                                        (_%$%_131499131501%_
                                                         (eq? (gx#stx-e
                                                               _%method-id130029%_)
                                                              (let ((__obj160881
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%klass131490%_))
                        (if (##structure-direct-instance-of?
                             __obj160881
                             'gerbil/core#class-type-info::t)
                            (##unchecked-structure-ref __obj160881 '14 '#f '#f)
                            (class-slot-ref
                             gerbil/core/mop~MOP-2#class-type-info::t
                             __obj160881
                             'constructor-method))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if _%$%_131499131501%_
                                                       (let* ((_%_131504%_
                                                               _%$%_131499131501%_)
                                                              (_%$%_131506131508%_
                                                               (pair? (let ((__obj160882
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%klass131490%_))
                                (if (##structure-direct-instance-of?
                                     __obj160882
                                     'gerbil/core#class-type-info::t)
                                    (##unchecked-structure-ref
                                     __obj160882
                                     '23
                                     '#f
                                     '#f)
                                    (class-slot-ref
                                     gerbil/core/mop~MOP-2#class-type-info::t
                                     __obj160882
                                     'slot-contracts))))))
                 (if _%$%_131506131508%_
                     (let ((_%_131511%_ _%$%_131506131508%_)) _%klass131490%_)
                     '#f))
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#f))
                                           '#f))
                                     '#f)))
                              (_%class-body130037%_
                               (lambda (_%receiver131475%_ _%body131477%_)
                                 (let ((__tmp163199
                                        (if _%info130035%_
                                            (cons _%receiver131475%_
                                                  (cons _%info130035%_ '()))
                                            _%receiver131475%_)))
                                   (declare (not safe))
                                   (_%method-body129821%_
                                    __tmp163199
                                    _%body131477%_
                                    '#f)))))
                      (let* ((_%__stx159211159213%_ _%impl130032%_)
                             (_%$%g130041130105%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx159211159213%_))))
                        (let ((_%__kont159214159215%_
                               (lambda (_%$%g130043131030%_
                                        _%$%g130044131032%_
                                        _%$%g130045131033%_
                                        _%$%g130046131034%_)
                                 (let* ((_%$%g131059131067%_
                                         (lambda (_%$%g131060131063%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g131060131063%_)))
                                        (_%$%g131058131467%_
                                         (lambda (_%$%g131060131071%_)
                                           (let* ((_%$%g131086131094%_
                                                   (lambda (_%$%g131087131090%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g131087131090%_)))
                                                  (_%$%g131085131463%_
                                                   (lambda (_%$%g131087131098%_)
                                                     (let* ((_%$%g131114131131%_
                                                             (lambda (_%$%g131115131127%_)
                                                               (gx#raise-syntax-error
                                                                '#f
                                                                '"Bad syntax; invalid match target"
                                                                _%$%g131115131127%_)))
                                                            (_%$%g131113131451%_
                                                             (lambda (_%$%g131115131135%_)
                                                               (if (gx#stx-pair/null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g131115131135%_)
                           (let ((_g163200_
                                  (gx#syntax-split-splice
                                   _%$%g131115131135%_
                                   '0)))
                             (begin
                               (let ((_g163201_
                                      (if (##values? _g163200_)
                                          (##values-length _g163200_)
                                          1)))
                                 (if (not (##fx= _g163201_ 2))
                                     (error "Context expects 2 values"
                                            _g163201_)))
                               (let ((_%$%target131117131138%_
                                      (##values-ref _g163200_ 0))
                                     (_%$%tl131119131141%_
                                      (##values-ref _g163200_ 1)))
                                 (if (gx#stx-null? _%$%tl131119131141%_)
                                     (letrec ((_%$%loop131120131144%_
                                               (lambda (_%$%hd131118131148%_
                                                        _%$%body131124131151%_)
                                                 (if (gx#stx-pair?
                                                      _%$%hd131118131148%_)
                                                     (let ((_%$%e131121131153%_
                                                            (gx#syntax-e
                                                             _%$%hd131118131148%_)))
                                                       (let ((_%$%lp-hd131122131157%_
                                                              (##car _%$%e131121131153%_))
                                                             (_%$%lp-tl131123131160%_
                                                              (##cdr _%$%e131121131153%_)))
                                                         (let ((__tmp163202
                                                                (cons _%$%lp-hd131122131157%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%body131124131151%_)))
                   (declare (not safe))
                   (_%$%loop131120131144%_
                    _%$%lp-tl131123131160%_
                    __tmp163202))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let* ((_%$%body131125131163%_
                                                             (reverse _%$%body131124131151%_))
                                                            (_%$%g131183131191%_
                                                             (lambda (_%$%g131184131187%_)
                                                               (gx#raise-syntax-error
                                                                '#f
                                                                '"Bad syntax; invalid match target"
                                                                _%$%g131184131187%_)))
                                                            (_%$%g131182131439%_
                                                             (lambda (_%$%g131184131195%_)
                                                               (let* ((_%$%g131211131228%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (lambda (_%$%g131212131224%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g131212131224%_)))
                              (_%$%g131210131435%_
                               (lambda (_%$%g131212131232%_)
                                 (if (gx#stx-pair/null? _%$%g131212131232%_)
                                     (let ((_g163203_
                                            (gx#syntax-split-splice
                                             _%$%g131212131232%_
                                             '0)))
                                       (begin
                                         (let ((_g163204_
                                                (if (##values? _g163203_)
                                                    (##values-length _g163203_)
                                                    1)))
                                           (if (not (##fx= _g163204_ 2))
                                               (error "Context expects 2 values"
                                                      _g163204_)))
                                         (let ((_%$%target131214131235%_
                                                (##values-ref _g163203_ 0))
                                               (_%$%tl131216131238%_
                                                (##values-ref _g163203_ 1)))
                                           (if (gx#stx-null?
                                                _%$%tl131216131238%_)
                                               (letrec ((_%$%loop131217131241%_
                                                         (lambda (_%$%hd131215131245%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%rest131221131248%_)
                   (if (gx#stx-pair? _%$%hd131215131245%_)
                       (let ((_%$%e131218131250%_
                              (gx#syntax-e _%$%hd131215131245%_)))
                         (let ((_%$%lp-hd131219131254%_
                                (##car _%$%e131218131250%_))
                               (_%$%lp-tl131220131257%_
                                (##cdr _%$%e131218131250%_)))
                           (let ((__tmp163205
                                  (cons _%$%lp-hd131219131254%_
                                        _%$%rest131221131248%_)))
                             (declare (not safe))
                             (_%$%loop131217131241%_
                              _%$%lp-tl131220131257%_
                              __tmp163205))))
                       (let* ((_%$%rest131222131260%_
                               (reverse _%$%rest131221131248%_))
                              (_%$%g131280131288%_
                               (lambda (_%$%g131281131284%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g131281131284%_)))
                              (_%$%g131279131431%_
                               (lambda (_%$%g131281131292%_)
                                 (let* ((_%$%g131308131316%_
                                         (lambda (_%$%g131309131312%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g131309131312%_)))
                                        (_%$%g131307131427%_
                                         (lambda (_%$%g131309131320%_)
                                           (let* ((_%$%g131336131353%_
                                                   (lambda (_%$%g131337131349%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g131337131349%_)))
                                                  (_%$%g131335131423%_
                                                   (lambda (_%$%g131337131357%_)
                                                     (if (gx#stx-pair/null?
                                                          _%$%g131337131357%_)
                                                         (let ((_g163206_
                                                                (gx#syntax-split-splice
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g131337131357%_
                         '0)))
                   (begin
                     (let ((_g163207_
                            (if (##values? _g163206_)
                                (##values-length _g163206_)
                                1)))
                       (if (not (##fx= _g163207_ 2))
                           (error "Context expects 2 values" _g163207_)))
                     (let ((_%$%target131339131360%_
                            (##values-ref _g163206_ 0))
                           (_%$%tl131341131363%_ (##values-ref _g163206_ 1)))
                       (if (gx#stx-null? _%$%tl131341131363%_)
                           (letrec ((_%$%loop131342131366%_
                                     (lambda (_%$%hd131340131370%_
                                              _%$%constructor-decl131346131373%_)
                                       (if (gx#stx-pair? _%$%hd131340131370%_)
                                           (let ((_%$%e131343131375%_
                                                  (gx#syntax-e
                                                   _%$%hd131340131370%_)))
                                             (let ((_%$%lp-hd131344131379%_
                                                    (##car _%$%e131343131375%_))
                                                   (_%$%lp-tl131345131382%_
                                                    (##cdr _%$%e131343131375%_)))
                                               (let ((__tmp163208
                                                      (cons _%$%lp-hd131344131379%_
                                                            _%$%constructor-decl131346131373%_)))
                                                 (declare (not safe))
                                                 (_%$%loop131342131366%_
                                                  _%$%lp-tl131345131382%_
                                                  __tmp163208))))
                                           (let ((_%$%constructor-decl131347131385%_
                                                  (reverse _%$%constructor-decl131346131373%_)))
                                             (cons (gx#datum->syntax
                                                    '#f
                                                    'begin)
                                                   (cons (cons (gx#datum->syntax
                                                                '#f
                                                                'defmethod)
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    '@method~)
                                   (cons _%$%g131281131292%_
                                         (cons _%$%g131309131320%_ '())))
                             (cons _%$%g131184131195%_
                                   (foldr (lambda (_%$%g131406131411%_
                                                   _%$%g131407131414%_)
                                            (cons _%$%g131406131411%_
                                                  _%$%g131407131414%_))
                                          '()
                                          _%$%rest131222131260%_))))
                 (foldr (lambda (_%$%g131408131417%_ _%$%g131409131420%_)
                          (cons _%$%g131408131417%_ _%$%g131409131420%_))
                        '()
                        _%$%constructor-decl131347131385%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (let ()
                               (declare (not safe))
                               (_%$%loop131342131366%_
                                _%$%target131339131360%_
                                '())))
                           (let ()
                             (declare (not safe))
                             (_%$%g131336131353%_ _%$%g131337131357%_))))))
                 (let ()
                   (declare (not safe))
                   (_%$%g131336131353%_ _%$%g131337131357%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp163209
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%constructor-declaration129829%_
                                                      _%method-id130029%_
                                                      _%type-id130031%_
                                                      _%$%g130044131032%_))))
                                             (declare (not safe))
                                             (_%$%g131335131423%_
                                              __tmp163209)))))
                                   (declare (not safe))
                                   (_%$%g131307131427%_ _%type-id130031%_)))))
                         (declare (not safe))
                         (_%$%g131279131431%_ _%method-id130029%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop131217131241%_
                                                    _%$%target131214131235%_
                                                    '())))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g131211131228%_
                                                  _%$%g131212131232%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g131211131228%_
                                        _%$%g131212131232%_))))))
                         (declare (not safe))
                         (_%$%g131210131435%_ _%rest130033%_))))
                    (__tmp163210
                     (gx#stx-wrap-source
                      (cons (gx#datum->syntax '#f 'lambda/c)
                            (cons (cons _%$%g131087131098%_
                                        _%$%g130044131032%_)
                                  (foldr (lambda (_%$%g131442131445%_
                                                  _%$%g131443131448%_)
                                           (cons _%$%g131442131445%_
                                                 _%$%g131443131448%_))
                                         '()
                                         _%$%body131125131163%_)))
                      (gx#stx-source _%stx129809%_))))
               (declare (not safe))
               (_%$%g131182131439%_ __tmp163210))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop131120131144%_
                                          _%$%target131117131138%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g131114131131%_
                                        _%$%g131115131135%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g131114131131%_ _%$%g131115131135%_)))))
                    (__tmp163211
                     (let ((__tmp163212
                            (foldr (lambda (_%$%g131454131457%_
                                            _%$%g131455131460%_)
                                     (cons _%$%g131454131457%_
                                           _%$%g131455131460%_))
                                   '()
                                   _%$%g130043131030%_)))
                       (declare (not safe))
                       (_%class-body130037%_
                        _%$%g131060131071%_
                        __tmp163212))))
               (declare (not safe))
               (_%$%g131113131451%_ __tmp163211))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp163213
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%method-receiver129820%_
                                                      _%$%g130045131033%_
                                                      _%type-id130031%_))))
                                             (declare (not safe))
                                             (_%$%g131085131463%_
                                              __tmp163213))))
                                        (__tmp163214
                                         (let ()
                                           (declare (not safe))
                                           (_%lambda-receiver129822%_
                                            _%$%g130045131033%_))))
                                   (declare (not safe))
                                   (_%$%g131058131467%_ __tmp163214))))
                              (_%__kont159218159219%_
                               (lambda (_%$%g130065130431%_
                                        _%$%g130066130433%_
                                        _%$%g130067130434%_
                                        _%$%g130068130435%_)
                                 (let* ((_%$%g130464130481%_
                                         (lambda (_%$%g130465130477%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g130465130477%_)))
                                        (_%$%g130463130953%_
                                         (lambda (_%$%g130465130485%_)
                                           (if (gx#stx-pair/null?
                                                _%$%g130465130485%_)
                                               (let ((_g163215_
                                                      (gx#syntax-split-splice
                                                       _%$%g130465130485%_
                                                       '0)))
                                                 (begin
                                                   (let ((_g163216_
                                                          (if (##values?
                                                               _g163215_)
                                                              (##values-length
                                                               _g163215_)
                                                              1)))
                                                     (if (not (##fx= _g163216_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             2))
                 (error "Context expects 2 values" _g163216_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%target130467130488%_
                                                          (##values-ref
                                                           _g163215_
                                                           0))
                                                         (_%$%tl130469130491%_
                                                          (##values-ref
                                                           _g163215_
                                                           1)))
                                                     (if (gx#stx-null?
                                                          _%$%tl130469130491%_)
                                                         (letrec ((_%$%loop130470130494%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%hd130468130498%_
                                    _%$%receiver130474130501%_)
                             (if (gx#stx-pair? _%$%hd130468130498%_)
                                 (let ((_%$%e130471130503%_
                                        (gx#syntax-e _%$%hd130468130498%_)))
                                   (let ((_%$%lp-hd130472130507%_
                                          (##car _%$%e130471130503%_))
                                         (_%$%lp-tl130473130510%_
                                          (##cdr _%$%e130471130503%_)))
                                     (let ((__tmp163217
                                            (cons _%$%lp-hd130472130507%_
                                                  _%$%receiver130474130501%_)))
                                       (declare (not safe))
                                       (_%$%loop130470130494%_
                                        _%$%lp-tl130473130510%_
                                        __tmp163217))))
                                 (let* ((_%$%receiver130475130513%_
                                         (reverse _%$%receiver130474130501%_))
                                        (_%$%g130532130558%_
                                         (lambda (_%$%g130533130554%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g130533130554%_)))
                                        (_%$%g130531130925%_
                                         (lambda (_%$%g130533130562%_)
                                           (if (gx#stx-pair/null?
                                                _%$%g130533130562%_)
                                               (let ((_g163218_
                                                      (gx#syntax-split-splice
                                                       _%$%g130533130562%_
                                                       '0)))
                                                 (begin
                                                   (let ((_g163219_
                                                          (if (##values?
                                                               _g163218_)
                                                              (##values-length
                                                               _g163218_)
                                                              1)))
                                                     (if (not (##fx= _g163219_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             2))
                 (error "Context expects 2 values" _g163219_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%target130535130565%_
                                                          (##values-ref
                                                           _g163218_
                                                           0))
                                                         (_%$%tl130537130568%_
                                                          (##values-ref
                                                           _g163218_
                                                           1)))
                                                     (if (gx#stx-null?
                                                          _%$%tl130537130568%_)
                                                         (letrec ((_%$%loop130538130571%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%hd130536130575%_
                                    _%$%body130542130578%_)
                             (if (gx#stx-pair? _%$%hd130536130575%_)
                                 (let ((_%$%e130539130580%_
                                        (gx#syntax-e _%$%hd130536130575%_)))
                                   (let ((_%$%lp-hd130540130584%_
                                          (##car _%$%e130539130580%_))
                                         (_%$%lp-tl130541130587%_
                                          (##cdr _%$%e130539130580%_)))
                                     (if (gx#stx-pair/null?
                                          _%$%lp-hd130540130584%_)
                                         (let ((_g163220_
                                                (gx#syntax-split-splice
                                                 _%$%lp-hd130540130584%_
                                                 '0)))
                                           (begin
                                             (let ((_g163221_
                                                    (if (##values? _g163220_)
                                                        (##values-length
                                                         _g163220_)
                                                        1)))
                                               (if (not (##fx= _g163221_ 2))
                                                   (error "Context expects 2 values"
                                                          _g163221_)))
                                             (let ((_%$%target130544130590%_
                                                    (##values-ref _g163220_ 0))
                                                   (_%$%tl130546130593%_
                                                    (##values-ref
                                                     _g163220_
                                                     1)))
                                               (if (gx#stx-null?
                                                    _%$%tl130546130593%_)
                                                   (letrec ((_%$%loop130547130596%_
                                                             (lambda (_%$%hd130545130600%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%body130551130603%_)
                       (if (gx#stx-pair? _%$%hd130545130600%_)
                           (let ((_%$%e130548130605%_
                                  (gx#syntax-e _%$%hd130545130600%_)))
                             (let ((_%$%lp-hd130549130609%_
                                    (##car _%$%e130548130605%_))
                                   (_%$%lp-tl130550130612%_
                                    (##cdr _%$%e130548130605%_)))
                               (let ((__tmp163222
                                      (cons _%$%lp-hd130549130609%_
                                            _%$%body130551130603%_)))
                                 (declare (not safe))
                                 (_%$%loop130547130596%_
                                  _%$%lp-tl130550130612%_
                                  __tmp163222))))
                           (let* ((_%$%body130552130615%_
                                   (reverse _%$%body130551130603%_))
                                  (__tmp163223
                                   (cons _%$%body130552130615%_
                                         _%$%body130542130578%_)))
                             (declare (not safe))
                             (_%$%loop130538130571%_
                              _%$%lp-tl130541130587%_
                              __tmp163223))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%loop130547130596%_
                                                        _%$%target130544130590%_
                                                        '())))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g130532130558%_
                                                      _%$%g130533130562%_))))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g130532130558%_
                                            _%$%g130533130562%_)))))
                                 (let* ((_%$%body130543130618%_
                                         (reverse _%$%body130542130578%_))
                                        (_%$%g130638130655%_
                                         (lambda (_%$%g130639130651%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g130639130651%_)))
                                        (_%$%g130637130908%_
                                         (lambda (_%$%g130639130659%_)
                                           (if (gx#stx-pair/null?
                                                _%$%g130639130659%_)
                                               (let ((_g163224_
                                                      (gx#syntax-split-splice
                                                       _%$%g130639130659%_
                                                       '0)))
                                                 (begin
                                                   (let ((_g163225_
                                                          (if (##values?
                                                               _g163224_)
                                                              (##values-length
                                                               _g163224_)
                                                              1)))
                                                     (if (not (##fx= _g163225_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             2))
                 (error "Context expects 2 values" _g163225_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%target130641130662%_
                                                          (##values-ref
                                                           _g163224_
                                                           0))
                                                         (_%$%tl130643130665%_
                                                          (##values-ref
                                                           _g163224_
                                                           1)))
                                                     (if (gx#stx-null?
                                                          _%$%tl130643130665%_)
                                                         (letrec ((_%$%loop130644130668%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%hd130642130672%_
                                    _%$%self130648130675%_)
                             (if (gx#stx-pair? _%$%hd130642130672%_)
                                 (let ((_%$%e130645130677%_
                                        (gx#syntax-e _%$%hd130642130672%_)))
                                   (let ((_%$%lp-hd130646130681%_
                                          (##car _%$%e130645130677%_))
                                         (_%$%lp-tl130647130684%_
                                          (##cdr _%$%e130645130677%_)))
                                     (let ((__tmp163226
                                            (cons _%$%lp-hd130646130681%_
                                                  _%$%self130648130675%_)))
                                       (declare (not safe))
                                       (_%$%loop130644130668%_
                                        _%$%lp-tl130647130684%_
                                        __tmp163226))))
                                 (let* ((_%$%self130649130687%_
                                         (reverse _%$%self130648130675%_))
                                        (_%$%g130707130715%_
                                         (lambda (_%$%g130708130711%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g130708130711%_)))
                                        (_%$%g130706130882%_
                                         (lambda (_%$%g130708130719%_)
                                           (let* ((_%$%g130735130752%_
                                                   (lambda (_%$%g130736130748%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g130736130748%_)))
                                                  (_%$%g130734130878%_
                                                   (lambda (_%$%g130736130756%_)
                                                     (if (gx#stx-pair/null?
                                                          _%$%g130736130756%_)
                                                         (let ((_g163227_
                                                                (gx#syntax-split-splice
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g130736130756%_
                         '0)))
                   (begin
                     (let ((_g163228_
                            (if (##values? _g163227_)
                                (##values-length _g163227_)
                                1)))
                       (if (not (##fx= _g163228_ 2))
                           (error "Context expects 2 values" _g163228_)))
                     (let ((_%$%target130738130759%_
                            (##values-ref _g163227_ 0))
                           (_%$%tl130740130762%_ (##values-ref _g163227_ 1)))
                       (if (gx#stx-null? _%$%tl130740130762%_)
                           (letrec ((_%$%loop130741130765%_
                                     (lambda (_%$%hd130739130769%_
                                              _%$%rest130745130772%_)
                                       (if (gx#stx-pair? _%$%hd130739130769%_)
                                           (let ((_%$%e130742130774%_
                                                  (gx#syntax-e
                                                   _%$%hd130739130769%_)))
                                             (let ((_%$%lp-hd130743130778%_
                                                    (##car _%$%e130742130774%_))
                                                   (_%$%lp-tl130744130781%_
                                                    (##cdr _%$%e130742130774%_)))
                                               (let ((__tmp163229
                                                      (cons _%$%lp-hd130743130778%_
                                                            _%$%rest130745130772%_)))
                                                 (declare (not safe))
                                                 (_%$%loop130741130765%_
                                                  _%$%lp-tl130744130781%_
                                                  __tmp163229))))
                                           (let* ((_%$%rest130746130784%_
                                                   (reverse _%$%rest130745130772%_))
                                                  (_%$%g130804130812%_
                                                   (lambda (_%$%g130805130808%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g130805130808%_)))
                                                  (_%$%g130803130874%_
                                                   (lambda (_%$%g130805130816%_)
                                                     (let* ((_%$%g130832130840%_
                                                             (lambda (_%$%g130833130836%_)
                                                               (gx#raise-syntax-error
                                                                '#f
                                                                '"Bad syntax; invalid match target"
                                                                _%$%g130833130836%_)))
                                                            (_%$%g130831130870%_
                                                             (lambda (_%$%g130833130844%_)
                                                               (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'defmethod)
                             (cons (cons (gx#datum->syntax '#f '@method~)
                                         (cons _%$%g130805130816%_
                                               (cons _%$%g130833130844%_ '())))
                                   (cons _%$%g130708130719%_
                                         (foldr (lambda (_%$%g130861130864%_
                                                         _%$%g130862130867%_)
                                                  (cons _%$%g130861130864%_
                                                        _%$%g130862130867%_))
                                                '()
                                                _%$%rest130746130784%_)))))))
               (declare (not safe))
               (_%$%g130831130870%_ _%type-id130031%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (declare (not safe))
                                             (_%$%g130803130874%_
                                              _%method-id130029%_))))))
                             (let ()
                               (declare (not safe))
                               (_%$%loop130741130765%_
                                _%$%target130738130759%_
                                '())))
                           (let ()
                             (declare (not safe))
                             (_%$%g130735130752%_ _%$%g130736130756%_))))))
                 (let ()
                   (declare (not safe))
                   (_%$%g130735130752%_ _%$%g130736130756%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (declare (not safe))
                                             (_%$%g130734130878%_
                                              _%rest130033%_))))
                                        (__tmp163230
                                         (gx#stx-wrap-source
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'case-lambda/c)
                                                (begin
                                                  (gx#syntax-check-splice-targets
                                                   _%$%body130543130618%_
                                                   _%$%g130066130433%_
                                                   _%$%self130649130687%_)
                                                  (foldr (lambda (_%$%g130885130892%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g130886130895%_
                          _%$%g130887130897%_
                          _%$%g130888130899%_)
                   (cons (cons (cons _%$%g130887130897%_ _%$%g130886130895%_)
                               (foldr (lambda (_%$%g130889130902%_
                                               _%$%g130890130905%_)
                                        (cons _%$%g130889130902%_
                                              _%$%g130890130905%_))
                                      '()
                                      _%$%g130885130892%_))
                         _%$%g130888130899%_))
                 '()
                 _%$%body130543130618%_
                 _%$%g130066130433%_
                 _%$%self130649130687%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (gx#stx-source _%stx129809%_))))
                                   (declare (not safe))
                                   (_%$%g130706130882%_ __tmp163230))))))
                   (let ()
                     (declare (not safe))
                     (_%$%loop130644130668%_ _%$%target130641130662%_ '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g130638130655%_ _%$%g130639130659%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g130638130655%_
                                                  _%$%g130639130659%_)))))
                                        (__tmp163231
                                         (gx#stx-map
                                          (lambda (_%$%g130911130913%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%method-receiver129820%_
                                               _%$%g130911130913%_
                                               _%type-id130031%_)))
                                          (foldr (lambda (_%$%g130916130919%_
                                                          _%$%g130917130922%_)
                                                   (cons _%$%g130916130919%_
                                                         _%$%g130917130922%_))
                                                 '()
                                                 _%$%g130067130434%_))))
                                   (declare (not safe))
                                   (_%$%g130637130908%_ __tmp163231))))))
                   (let ()
                     (declare (not safe))
                     (_%$%loop130538130571%_ _%$%target130535130565%_ '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g130532130558%_ _%$%g130533130562%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g130532130558%_
                                                  _%$%g130533130562%_)))))
                                        (__tmp163232
                                         (gx#stx-map
                                          _%class-body130037%_
                                          (foldr (lambda (_%$%g130928130931%_
                                                          _%$%g130929130934%_)
                                                   (cons _%$%g130928130931%_
                                                         _%$%g130929130934%_))
                                                 '()
                                                 _%$%receiver130475130513%_)
                                          (foldr (lambda (_%$%g130936130941%_
                                                          _%$%g130937130944%_)
                                                   (cons (foldr (lambda (_%$%g130938130947%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g130939130950%_)
                          (cons _%$%g130938130947%_ _%$%g130939130950%_))
                        '()
                        _%$%g130936130941%_)
                 _%$%g130937130944%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()
                                                 _%$%g130065130431%_))))
                                   (declare (not safe))
                                   (_%$%g130531130925%_ __tmp163232))))))
                   (let ()
                     (declare (not safe))
                     (_%$%loop130470130494%_ _%$%target130467130488%_ '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g130464130481%_ _%$%g130465130485%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g130464130481%_
                                                  _%$%g130465130485%_)))))
                                        (__tmp163233
                                         (gx#stx-map
                                          _%lambda-receiver129822%_
                                          (foldr (lambda (_%$%g130956130959%_
                                                          _%$%g130957130962%_)
                                                   (cons _%$%g130956130959%_
                                                         _%$%g130957130962%_))
                                                 '()
                                                 _%$%g130067130434%_))))
                                   (declare (not safe))
                                   (_%$%g130463130953%_ __tmp163233))))
                              (_%__kont159222159223%_
                               (lambda ()
                                 (let* ((_%$%g130116130148%_
                                         (lambda (_%$%g130117130144%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g130117130144%_)))
                                        (_%$%g130115130266%_
                                         (lambda (_%$%g130117130152%_)
                                           (if (gx#stx-pair?
                                                _%$%g130117130152%_)
                                               (let ((_%$%e130122130155%_
                                                      (gx#syntax-e
                                                       _%$%g130117130152%_)))
                                                 (let ((_%$%hd130123130159%_
                                                        (##car _%$%e130122130155%_))
                                                       (_%$%tl130124130162%_
                                                        (##cdr _%$%e130122130155%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl130124130162%_)
                                                       (let ((_%$%e130125130165%_
                                                              (gx#syntax-e
                                                               _%$%tl130124130162%_)))
                                                         (let ((_%$%hd130126130169%_
                                                                (##car _%$%e130125130165%_))
                                                               (_%$%tl130127130172%_
                                                                (##cdr _%$%e130125130165%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl130127130172%_)
                                                               (let ((_%$%e130128130175%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl130127130172%_)))
                         (let ((_%$%hd130129130179%_
                                (##car _%$%e130128130175%_))
                               (_%$%tl130130130182%_
                                (##cdr _%$%e130128130175%_)))
                           (if (gx#stx-pair? _%$%tl130130130182%_)
                               (let ((_%$%e130131130185%_
                                      (gx#syntax-e _%$%tl130130130182%_)))
                                 (let ((_%$%hd130132130189%_
                                        (##car _%$%e130131130185%_))
                                       (_%$%tl130133130192%_
                                        (##cdr _%$%e130131130185%_)))
                                   (if (gx#stx-pair/null? _%$%hd130132130189%_)
                                       (let ((_g163234_
                                              (gx#syntax-split-splice
                                               _%$%hd130132130189%_
                                               '0)))
                                         (begin
                                           (let ((_g163235_
                                                  (if (##values? _g163234_)
                                                      (##values-length
                                                       _g163234_)
                                                      1)))
                                             (if (not (##fx= _g163235_ 2))
                                                 (error "Context expects 2 values"
                                                        _g163235_)))
                                           (let ((_%$%target130134130195%_
                                                  (##values-ref _g163234_ 0))
                                                 (_%$%tl130136130198%_
                                                  (##values-ref _g163234_ 1)))
                                             (if (gx#stx-null?
                                                  _%$%tl130136130198%_)
                                                 (letrec ((_%$%loop130137130201%_
                                                           (lambda (_%$%hd130135130205%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%rest130141130208%_)
                     (if (gx#stx-pair? _%$%hd130135130205%_)
                         (let ((_%$%e130138130210%_
                                (gx#syntax-e _%$%hd130135130205%_)))
                           (let ((_%$%lp-hd130139130214%_
                                  (##car _%$%e130138130210%_))
                                 (_%$%lp-tl130140130217%_
                                  (##cdr _%$%e130138130210%_)))
                             (let ((__tmp163236
                                    (cons _%$%lp-hd130139130214%_
                                          _%$%rest130141130208%_)))
                               (declare (not safe))
                               (_%$%loop130137130201%_
                                _%$%lp-tl130140130217%_
                                __tmp163236))))
                         (let ((_%$%rest130142130220%_
                                (reverse _%$%rest130141130208%_)))
                           (if (gx#stx-null? _%$%tl130133130192%_)
                               (cons (gx#datum->syntax '#f 'defmethod)
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  '@method~)
                                                 (cons _%$%hd130123130159%_
                                                       (cons _%$%hd130126130169%_
                                                             '())))
                                           (cons _%$%hd130129130179%_
                                                 (foldr (lambda (_%$%g130257130260%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g130258130263%_)
                  (cons _%$%g130257130260%_ _%$%g130258130263%_))
                '()
                _%$%rest130142130220%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (let ()
                                 (declare (not safe))
                                 (_%$%g130116130148%_
                                  _%$%g130117130152%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%loop130137130201%_
                                                      _%$%target130134130195%_
                                                      '())))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g130116130148%_
                                                    _%$%g130117130152%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g130116130148%_
                                          _%$%g130117130152%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g130116130148%_ _%$%g130117130152%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g130116130148%_ _%$%g130117130152%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g130116130148%_ _%$%g130117130152%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g130116130148%_
                                                  _%$%g130117130152%_)))))
                                        (__tmp163237
                                         (list _%method-id130029%_
                                               _%type-id130031%_
                                               (if _%info130035%_
                                                   (let* ((_%$%g130270130285%_
                                                           (lambda (_%$%g130271130281%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g130271130281%_)))
                                                          (_%$%g130269130330%_
                                                           (lambda (_%$%g130271130289%_)
                                                             (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g130271130289%_)
                         (let ((_%$%e130274130292%_
                                (gx#syntax-e _%$%g130271130289%_)))
                           (let ((_%$%hd130275130296%_
                                  (##car _%$%e130274130292%_))
                                 (_%$%tl130276130299%_
                                  (##cdr _%$%e130274130292%_)))
                             (if (gx#stx-pair? _%$%tl130276130299%_)
                                 (let ((_%$%e130277130302%_
                                        (gx#syntax-e _%$%tl130276130299%_)))
                                   (let ((_%$%hd130278130306%_
                                          (##car _%$%e130277130302%_))
                                         (_%$%tl130279130309%_
                                          (##cdr _%$%e130277130302%_)))
                                     (if (gx#stx-null? _%$%tl130279130309%_)
                                         (gx#stx-wrap-source
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'begin-annotation)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '@initializer)
                                                            (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd130278130306%_ '())))
              (cons _%$%hd130275130296%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (gx#stx-source _%stx129809%_))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g130270130285%_
                                            _%$%g130271130289%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g130270130285%_
                                    _%$%g130271130289%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g130270130285%_ _%$%g130271130289%_)))))
                  (__tmp163238 (list _%impl130032%_ _%info130035%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g130269130330%_
                                                      __tmp163238))
                                                   _%impl130032%_)
                                               _%rest130033%_)))
                                   (declare (not safe))
                                   (_%$%g130115130266%_ __tmp163237)))))
                          (let* ((_%$%g130040130334%_
                                  (lambda () (_%__kont159222159223%_)))
                                 (_%__match159264159265%_
                                  (lambda (_%$%e130069130341%_
                                           _%$%hd130070130345%_
                                           _%$%tl130071130348%_
                                           _%__splice159220159221%_
                                           _%$%target130072130351%_
                                           _%$%tl130074130354%_)
                                    (letrec ((_%$%loop130075130357%_
                                              (lambda (_%$%hd130073130361%_
                                                       _%$%body130079130364%_
                                                       _%$%args130080130365%_
                                                       _%$%self130081130366%_)
                                                (if (gx#stx-pair?
                                                     _%$%hd130073130361%_)
                                                    (let ((_%$%e130076130368%_
                                                           (gx#syntax-e
                                                            _%$%hd130073130361%_)))
                                                      (let ((_%$%lp-tl130078130375%_
                                                             (##cdr _%$%e130076130368%_))
                                                            (_%$%lp-hd130077130372%_
                                                             (##car _%$%e130076130368%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%lp-hd130077130372%_)
                                                            (let ((_%$%e130085130378%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%lp-hd130077130372%_)))
                      (let ((_%$%tl130087130385%_ (##cdr _%$%e130085130378%_))
                            (_%$%hd130086130382%_ (##car _%$%e130085130378%_)))
                        (if (gx#stx-pair? _%$%hd130086130382%_)
                            (let ((_%$%e130088130388%_
                                   (gx#syntax-e _%$%hd130086130382%_)))
                              (let ((_%$%tl130090130395%_
                                     (##cdr _%$%e130088130388%_))
                                    (_%$%hd130089130392%_
                                     (##car _%$%e130088130388%_)))
                                (if (gx#stx-pair/null? _%$%tl130087130385%_)
                                    (let ((_g163239_
                                           (gx#syntax-split-splice
                                            _%$%tl130087130385%_
                                            '0)))
                                      (begin
                                        (let ((_g163240_
                                               (if (##values? _g163239_)
                                                   (##values-length _g163239_)
                                                   1)))
                                          (if (not (##fx= _g163240_ 2))
                                              (error "Context expects 2 values"
                                                     _g163240_)))
                                        (let ((_%$%target130091130398%_
                                               (##values-ref _g163239_ 0))
                                              (_%$%tl130093130401%_
                                               (##values-ref _g163239_ 1)))
                                          (if (gx#stx-null?
                                               _%$%tl130093130401%_)
                                              (letrec ((_%$%loop130094130404%_
                                                        (lambda (_%$%hd130092130408%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%body130098130411%_)
                  (if (gx#stx-pair? _%$%hd130092130408%_)
                      (let ((_%$%e130095130413%_
                             (gx#syntax-e _%$%hd130092130408%_)))
                        (let ((_%$%lp-hd130096130417%_
                               (##car _%$%e130095130413%_))
                              (_%$%lp-tl130097130420%_
                               (##cdr _%$%e130095130413%_)))
                          (let ((__tmp163241
                                 (cons _%$%lp-hd130096130417%_
                                       _%$%body130098130411%_)))
                            (declare (not safe))
                            (_%$%loop130094130404%_
                             _%$%lp-tl130097130420%_
                             __tmp163241))))
                      (let ((_%$%body130099130423%_
                             (reverse _%$%body130098130411%_)))
                        (let ((__tmp163244
                               (cons _%$%body130099130423%_
                                     _%$%body130079130364%_))
                              (__tmp163243
                               (cons _%$%tl130090130395%_
                                     _%$%args130080130365%_))
                              (__tmp163242
                               (cons _%$%hd130089130392%_
                                     _%$%self130081130366%_)))
                          (declare (not safe))
                          (_%$%loop130075130357%_
                           _%$%lp-tl130078130375%_
                           __tmp163244
                           __tmp163243
                           __tmp163242)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop130094130404%_
                                                   _%$%target130091130398%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g130040130334%_))))))
                                    (_%__kont159222159223%_))))
                            (_%__kont159222159223%_))))
                    (_%__kont159222159223%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%self130084130429%_
                                                           (reverse _%$%self130081130366%_))
                                                          (_%$%args130083130428%_
                                                           (reverse _%$%args130080130365%_))
                                                          (_%$%body130082130426%_
                                                           (reverse _%$%body130079130364%_)))
                                                      (let ((_%$%g130065130431%_
                                                             _%$%body130082130426%_)
                                                            (_%$%g130066130433%_
                                                             _%$%args130083130428%_)
                                                            (_%$%g130067130434%_
                                                             _%$%self130084130429%_)
                                                            (_%$%g130068130435%_
                                                             _%$%hd130070130345%_))
                                                        (if (and (gx#identifier?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g130068130435%_)
                         (or (gx#free-identifier=?
                              _%$%g130068130435%_
                              (gx#datum->syntax '#f 'case-lambda/c))
                             (gx#free-identifier=?
                              _%$%g130068130435%_
                              (gx#datum->syntax '#f 'case-lambda)))
                         (gx#stx-map
                          _%method-receiver?129819%_
                          (foldr (lambda (_%$%g130455130458%_
                                          _%$%g130456130461%_)
                                   (cons _%$%g130455130458%_
                                         _%$%g130456130461%_))
                                 '()
                                 _%$%g130067130434%_)))
                    (_%__kont159218159219%_
                     _%$%g130065130431%_
                     _%$%g130066130433%_
                     _%$%g130067130434%_
                     _%$%g130068130435%_)
                    (_%__kont159222159223%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%loop130075130357%_
                                         _%$%target130072130351%_
                                         '()
                                         '()
                                         '())))))
                                 (_%__match159256159257%_
                                  (lambda (_%$%e130069130341%_
                                           _%$%hd130070130345%_
                                           _%$%tl130071130348%_)
                                    (if (gx#stx-pair/null?
                                         _%$%tl130071130348%_)
                                        (let ((_%__splice159220159221%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl130071130348%_
                                                '0)))
                                          (let ((_%$%tl130074130354%_
                                                 (##vector-ref
                                                  _%__splice159220159221%_
                                                  '1))
                                                (_%$%target130072130351%_
                                                 (##vector-ref
                                                  _%__splice159220159221%_
                                                  '0)))
                                            (if (gx#stx-null?
                                                 _%$%tl130074130354%_)
                                                (_%__match159264159265%_
                                                 _%$%e130069130341%_
                                                 _%$%hd130070130345%_
                                                 _%$%tl130071130348%_
                                                 _%__splice159220159221%_
                                                 _%$%target130072130351%_
                                                 _%$%tl130074130354%_)
                                                (_%__kont159222159223%_))))
                                        (_%__kont159222159223%_))))
                                 (_%__match159250159251%_
                                  (lambda (_%$%e130047130972%_
                                           _%$%hd130048130976%_
                                           _%$%tl130049130979%_
                                           _%$%e130050130982%_
                                           _%$%hd130051130986%_
                                           _%$%tl130052130989%_
                                           _%$%e130053130992%_
                                           _%$%hd130054130996%_
                                           _%$%tl130055130999%_
                                           _%__splice159216159217%_
                                           _%$%target130056131002%_
                                           _%$%tl130058131005%_)
                                    (letrec ((_%$%loop130059131008%_
                                              (lambda (_%$%hd130057131012%_
                                                       _%$%body130063131015%_)
                                                (if (gx#stx-pair?
                                                     _%$%hd130057131012%_)
                                                    (let ((_%$%e130060131017%_
                                                           (gx#syntax-e
                                                            _%$%hd130057131012%_)))
                                                      (let ((_%$%lp-tl130062131024%_
                                                             (##cdr _%$%e130060131017%_))
                                                            (_%$%lp-hd130061131021%_
                                                             (##car _%$%e130060131017%_)))
                                                        (let ((__tmp163245
                                                               (cons _%$%lp-hd130061131021%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%body130063131015%_)))
                  (declare (not safe))
                  (_%$%loop130059131008%_
                   _%$%lp-tl130062131024%_
                   __tmp163245))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%body130064131027%_
                                                           (reverse _%$%body130063131015%_)))
                                                      (let ((_%$%g130043131030%_
                                                             _%$%body130064131027%_)
                                                            (_%$%g130044131032%_
                                                             _%$%tl130055130999%_)
                                                            (_%$%g130045131033%_
                                                             _%$%hd130054130996%_)
                                                            (_%$%g130046131034%_
                                                             _%$%hd130048130976%_))
                                                        (if (and (gx#identifier?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g130046131034%_)
                         (or (gx#free-identifier=?
                              _%$%g130046131034%_
                              (gx#datum->syntax '#f 'lambda/c))
                             (gx#free-identifier=?
                              _%$%g130046131034%_
                              (gx#datum->syntax '#f 'lambda)))
                         (let ()
                           (declare (not safe))
                           (_%method-receiver?129819%_ _%$%g130045131033%_)))
                    (_%__kont159214159215%_
                     _%$%g130043131030%_
                     _%$%g130044131032%_
                     _%$%g130045131033%_
                     _%$%g130046131034%_)
                    (_%__match159256159257%_
                     _%$%e130047130972%_
                     _%$%hd130048130976%_
                     _%$%tl130049130979%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%loop130059131008%_
                                         _%$%target130056131002%_
                                         '()))))))
                            (if (gx#stx-pair? _%__stx159211159213%_)
                                (let ((_%$%e130047130972%_
                                       (gx#syntax-e _%__stx159211159213%_)))
                                  (let ((_%$%tl130049130979%_
                                         (##cdr _%$%e130047130972%_))
                                        (_%$%hd130048130976%_
                                         (##car _%$%e130047130972%_)))
                                    (if (gx#stx-pair? _%$%tl130049130979%_)
                                        (let ((_%$%e130050130982%_
                                               (gx#syntax-e
                                                _%$%tl130049130979%_)))
                                          (let ((_%$%tl130052130989%_
                                                 (##cdr _%$%e130050130982%_))
                                                (_%$%hd130051130986%_
                                                 (##car _%$%e130050130982%_)))
                                            (if (gx#stx-pair?
                                                 _%$%hd130051130986%_)
                                                (let ((_%$%e130053130992%_
                                                       (gx#syntax-e
                                                        _%$%hd130051130986%_)))
                                                  (let ((_%$%tl130055130999%_
                                                         (##cdr _%$%e130053130992%_))
                                                        (_%$%hd130054130996%_
                                                         (##car _%$%e130053130992%_)))
                                                    (if (gx#stx-pair/null?
                                                         _%$%tl130052130989%_)
                                                        (let ((_%__splice159216159217%_
                                                               (gx#syntax-split-splice->vector
                                                                _%$%tl130052130989%_
                                                                '0)))
                                                          (let ((_%$%tl130058131005%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##vector-ref _%__splice159216159217%_ '1))
                        (_%$%target130056131002%_
                         (##vector-ref _%__splice159216159217%_ '0)))
                    (if (gx#stx-null? _%$%tl130058131005%_)
                        (_%__match159250159251%_
                         _%$%e130047130972%_
                         _%$%hd130048130976%_
                         _%$%tl130049130979%_
                         _%$%e130050130982%_
                         _%$%hd130051130986%_
                         _%$%tl130052130989%_
                         _%$%e130053130992%_
                         _%$%hd130054130996%_
                         _%$%tl130055130999%_
                         _%__splice159216159217%_
                         _%$%target130056131002%_
                         _%$%tl130058131005%_)
                        (_%__match159256159257%_
                         _%$%e130047130972%_
                         _%$%hd130048130976%_
                         _%$%tl130049130979%_))))
                (_%__match159256159257%_
                 _%$%e130047130972%_
                 _%$%hd130048130976%_
                 _%$%tl130049130979%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match159256159257%_
                                                 _%$%e130047130972%_
                                                 _%$%hd130048130976%_
                                                 _%$%tl130049130979%_))))
                                        (_%__match159256159257%_
                                         _%$%e130047130972%_
                                         _%$%hd130048130976%_
                                         _%$%tl130049130979%_))))
                                (_%__kont159222159223%_)))))))))
          (let* ((_%$%g129832129870%_
                  (lambda (_%$%g129833129866%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g129833129866%_)))
                 (_%$%g129831130025%_
                  (lambda (_%$%g129833129874%_)
                    (if (gx#stx-pair? _%$%g129833129874%_)
                        (let ((_%$%e129838129877%_
                               (gx#syntax-e _%$%g129833129874%_)))
                          (let ((_%$%hd129839129881%_
                                 (##car _%$%e129838129877%_))
                                (_%$%tl129840129884%_
                                 (##cdr _%$%e129838129877%_)))
                            (if (gx#stx-pair? _%$%tl129840129884%_)
                                (let ((_%$%e129841129887%_
                                       (gx#syntax-e _%$%tl129840129884%_)))
                                  (let ((_%$%hd129842129891%_
                                         (##car _%$%e129841129887%_))
                                        (_%$%tl129843129894%_
                                         (##cdr _%$%e129841129887%_)))
                                    (if (gx#stx-pair? _%$%hd129842129891%_)
                                        (let ((_%$%e129844129897%_
                                               (gx#syntax-e
                                                _%$%hd129842129891%_)))
                                          (let ((_%$%hd129845129901%_
                                                 (##car _%$%e129844129897%_))
                                                (_%$%tl129846129904%_
                                                 (##cdr _%$%e129844129897%_)))
                                            (if (gx#identifier?
                                                 _%$%hd129845129901%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163246_|
                                                     _%$%hd129845129901%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl129846129904%_)
                                                        (let ((_%$%e129847129907%_
                                                               (gx#syntax-e
                                                                _%$%tl129846129904%_)))
                                                          (let ((_%$%hd129848129911%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e129847129907%_))
                        (_%$%tl129849129914%_ (##cdr _%$%e129847129907%_)))
                    (if (gx#stx-pair? _%$%tl129849129914%_)
                        (let ((_%$%e129850129917%_
                               (gx#syntax-e _%$%tl129849129914%_)))
                          (let ((_%$%hd129851129921%_
                                 (##car _%$%e129850129917%_))
                                (_%$%tl129852129924%_
                                 (##cdr _%$%e129850129917%_)))
                            (if (gx#stx-null? _%$%tl129852129924%_)
                                (if (gx#stx-pair? _%$%tl129843129894%_)
                                    (let ((_%$%e129853129927%_
                                           (gx#syntax-e _%$%tl129843129894%_)))
                                      (let ((_%$%hd129854129931%_
                                             (##car _%$%e129853129927%_))
                                            (_%$%tl129855129934%_
                                             (##cdr _%$%e129853129927%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl129855129934%_)
                                            (let ((_g163247_
                                                   (gx#syntax-split-splice
                                                    _%$%tl129855129934%_
                                                    '0)))
                                              (begin
                                                (let ((_g163248_
                                                       (if (##values?
                                                            _g163247_)
                                                           (##values-length
                                                            _g163247_)
                                                           1)))
                                                  (if (not (##fx= _g163248_ 2))
                                                      (error "Context expects 2 values"
                                                             _g163248_)))
                                                (let ((_%$%target129856129937%_
                                                       (##values-ref
                                                        _g163247_
                                                        0))
                                                      (_%$%tl129858129940%_
                                                       (##values-ref
                                                        _g163247_
                                                        1)))
                                                  (if (gx#stx-null?
                                                       _%$%tl129858129940%_)
                                                      (letrec ((_%$%loop129859129943%_
                                                                (lambda (_%$%hd129857129947%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%rest129863129950%_)
                          (if (gx#stx-pair? _%$%hd129857129947%_)
                              (let ((_%$%e129860129952%_
                                     (gx#syntax-e _%$%hd129857129947%_)))
                                (let ((_%$%lp-hd129861129956%_
                                       (##car _%$%e129860129952%_))
                                      (_%$%lp-tl129862129959%_
                                       (##cdr _%$%e129860129952%_)))
                                  (let ((__tmp163249
                                         (cons _%$%lp-hd129861129956%_
                                               _%$%rest129863129950%_)))
                                    (declare (not safe))
                                    (_%$%loop129859129943%_
                                     _%$%lp-tl129862129959%_
                                     __tmp163249))))
                              (let ((_%$%rest129864129962%_
                                     (reverse _%$%rest129863129950%_)))
                                (if (and (gx#identifier? _%$%hd129848129911%_)
                                         (gx#identifier? _%$%hd129851129921%_))
                                    (let ((_%klass129998%_
                                           (gx#syntax-local-value
                                            _%$%hd129851129921%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (class-instance?
                                             gerbil/core/mop~MOP-2#runtime-type-info::t
                                             _%klass129998%_))
                                          (if (let ((__tmp163250
                                                     (foldr (lambda (_%$%g130000130003%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g130001130006%_)
                      (cons _%$%g130000130003%_ _%$%g130001130006%_))
                    '()
                    _%$%rest129864129962%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%interface-declaration?129812%_
                                                 __tmp163250))
                                              (let ((__tmp163251
                                                     (foldr (lambda (_%$%g130008130011%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g130009130014%_)
                      (cons _%$%g130008130011%_ _%$%g130009130014%_))
                    '()
                    _%$%rest129864129962%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%generate-interface-method129815%_
                                                 _%$%hd129848129911%_
                                                 _%$%hd129851129921%_
                                                 _%$%hd129854129931%_
                                                 __tmp163251))
                                              (let ((__tmp163252
                                                     (foldr (lambda (_%$%g130016130019%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g130017130022%_)
                      (cons _%$%g130016130019%_ _%$%g130017130022%_))
                    '()
                    _%$%rest129864129962%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%generate-class-method129830%_
                                                 _%$%hd129848129911%_
                                                 _%$%hd129851129921%_
                                                 _%$%hd129854129931%_
                                                 __tmp163252)))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"not a valid class type"
                                           _%stx129809%_
                                           _%$%hd129851129921%_
                                           _%klass129998%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g129832129870%_
                                       _%$%g129833129874%_))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop129859129943%_ _%$%target129856129937%_ '())))
              (let ()
                (declare (not safe))
                (_%$%g129832129870%_ _%$%g129833129874%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g129832129870%_
                                               _%$%g129833129874%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g129832129870%_
                                       _%$%g129833129874%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g129832129870%_ _%$%g129833129874%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g129832129870%_ _%$%g129833129874%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g129832129870%_ _%$%g129833129874%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g129832129870%_
                                                       _%$%g129833129874%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g129832129870%_
                                                   _%$%g129833129874%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g129832129870%_
                                           _%$%g129833129874%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g129832129870%_ _%$%g129833129874%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g129832129870%_ _%$%g129833129874%_))))))
            (declare (not safe))
            (_%$%g129831130025%_ _%stx129809%_)))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#with-receiver|
      (lambda (_%stx134200%_)
        (let* ((_%__stx159275159277%_ _%stx134200%_)
               (_%$%g134206134298%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx159275159277%_))))
          (let ((_%__kont159278159279%_
                 (lambda (_%$%g134208134730%_
                          _%$%g134209134732%_
                          _%$%g134210134733%_
                          _%$%g134211134734%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons '()
                               (cons (cons (gx#datum->syntax '#f 'declare)
                                           (foldr (lambda (_%$%g134760134765%_
                                                           _%$%g134761134768%_)
                                                    (cons _%$%g134760134765%_
                                                          _%$%g134761134768%_))
                                                  '()
                                                  _%$%g134209134732%_))
                                     (cons (cons _%$%g134211134734%_
                                                 (cons _%$%g134210134733%_
                                                       (foldr (lambda (_%$%g134762134771%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g134763134774%_)
                        (cons _%$%g134762134771%_ _%$%g134763134774%_))
                      '()
                      _%$%g134208134730%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))))))
                (_%__kont159284159285%_
                 (lambda (_%$%g134242134539%_
                          _%$%g134243134541%_
                          _%$%g134244134542%_)
                   (let* ((_%$%g134562134570%_
                           (lambda (_%$%g134563134566%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134563134566%_)))
                          (_%$%g134561134623%_
                           (lambda (_%$%g134563134574%_)
                             (let* ((_%$%g134589134597%_
                                     (lambda (_%$%g134590134593%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134590134593%_)))
                                    (_%$%g134588134619%_
                                     (lambda (_%$%g134590134601%_)
                                       (cons (gx#datum->syntax
                                              '#f
                                              'begin-annotation)
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          '@receiver)
                                                         (cons _%$%g134563134574%_
                                                               '()))
                                                   (cons _%$%g134590134601%_
                                                         '())))))
                                    (__tmp163253
                                     (gx#stx-wrap-source
                                      (cons (gx#datum->syntax
                                             '#f
                                             'begin-annotation)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '@initializer)
                                                        (cons _%$%g134563134574%_
                                                              (cons _%$%g134243134541%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons _%$%g134242134539%_
                                                        '())))
                                      (gx#stx-source _%stx134200%_))))
                               (declare (not safe))
                               (_%$%g134588134619%_ __tmp163253))))
                          (__tmp163254
                           (gx#core-quote-syntax _%$%g134244134542%_)))
                     (declare (not safe))
                     (_%$%g134561134623%_ __tmp163254))))
                (_%__kont159286159287%_
                 (lambda (_%$%g134260134434%_ _%$%g134261134436%_)
                   (let* ((_%$%g134451134459%_
                           (lambda (_%$%g134452134455%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134452134455%_)))
                          (_%$%g134450134478%_
                           (lambda (_%$%g134452134463%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                '@receiver)
                                               (cons _%$%g134452134463%_ '()))
                                         (cons _%$%g134260134434%_ '())))))
                          (__tmp163255
                           (gx#core-quote-syntax _%$%g134261134436%_)))
                     (declare (not safe))
                     (_%$%g134450134478%_ __tmp163255))))
                (_%__kont159288159289%_
                 (lambda (_%$%g134271134363%_
                          _%$%g134272134365%_
                          _%$%g134273134366%_
                          _%$%g134274134367%_)
                   (cons _%$%g134274134367%_
                         (cons _%$%g134273134366%_
                               (cons (cons (gx#datum->syntax '#f 'let)
                                           (cons '()
                                                 (cons _%$%g134272134365%_
                                                       (foldr (lambda (_%$%g134388134391%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g134389134394%_)
                        (cons _%$%g134388134391%_ _%$%g134389134394%_))
                      '()
                      _%$%g134271134363%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
            (let* ((_%__match159408159409%_
                    (lambda (_%$%e134275134305%_
                             _%$%hd134276134309%_
                             _%$%tl134277134312%_
                             _%$%e134278134315%_
                             _%$%hd134279134319%_
                             _%$%tl134280134322%_
                             _%$%e134281134325%_
                             _%$%hd134282134329%_
                             _%$%tl134283134332%_
                             _%__splice159290159291%_
                             _%$%target134284134335%_
                             _%$%tl134286134338%_)
                      (letrec ((_%$%loop134287134341%_
                                (lambda (_%$%hd134285134345%_
                                         _%$%rest134291134348%_)
                                  (if (gx#stx-pair? _%$%hd134285134345%_)
                                      (let ((_%$%e134288134350%_
                                             (gx#syntax-e
                                              _%$%hd134285134345%_)))
                                        (let ((_%$%lp-tl134290134357%_
                                               (##cdr _%$%e134288134350%_))
                                              (_%$%lp-hd134289134354%_
                                               (##car _%$%e134288134350%_)))
                                          (let ((__tmp163256
                                                 (cons _%$%lp-hd134289134354%_
                                                       _%$%rest134291134348%_)))
                                            (declare (not safe))
                                            (_%$%loop134287134341%_
                                             _%$%lp-tl134290134357%_
                                             __tmp163256))))
                                      (let ((_%$%rest134292134360%_
                                             (reverse _%$%rest134291134348%_)))
                                        (_%__kont159288159289%_
                                         _%$%rest134292134360%_
                                         _%$%hd134282134329%_
                                         _%$%hd134279134319%_
                                         _%$%hd134276134309%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop134287134341%_
                           _%$%target134284134335%_
                           '())))))
                   (_%__match159400159401%_
                    (lambda (_%$%e134275134305%_
                             _%$%hd134276134309%_
                             _%$%tl134277134312%_
                             _%$%e134278134315%_
                             _%$%hd134279134319%_
                             _%$%tl134280134322%_
                             _%$%e134281134325%_
                             _%$%hd134282134329%_
                             _%$%tl134283134332%_)
                      (if (gx#stx-pair/null? _%$%tl134283134332%_)
                          (let ((_%__splice159290159291%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl134283134332%_
                                  '0)))
                            (let ((_%$%tl134286134338%_
                                   (##vector-ref _%__splice159290159291%_ '1))
                                  (_%$%target134284134335%_
                                   (##vector-ref _%__splice159290159291%_ '0)))
                              (if (gx#stx-null? _%$%tl134286134338%_)
                                  (_%__match159408159409%_
                                   _%$%e134275134305%_
                                   _%$%hd134276134309%_
                                   _%$%tl134277134312%_
                                   _%$%e134278134315%_
                                   _%$%hd134279134319%_
                                   _%$%tl134280134322%_
                                   _%$%e134281134325%_
                                   _%$%hd134282134329%_
                                   _%$%tl134283134332%_
                                   _%__splice159290159291%_
                                   _%$%target134284134335%_
                                   _%$%tl134286134338%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g134206134298%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g134206134298%_)))))
                   (_%__match159374159375%_
                    (lambda (_%$%e134262134404%_
                             _%$%hd134263134408%_
                             _%$%tl134264134411%_
                             _%$%e134265134414%_
                             _%$%hd134266134418%_
                             _%$%tl134267134421%_)
                      (if (gx#stx-pair? _%$%tl134267134421%_)
                          (let ((_%$%e134268134424%_
                                 (gx#syntax-e _%$%tl134267134421%_)))
                            (let ((_%$%tl134270134431%_
                                   (##cdr _%$%e134268134424%_))
                                  (_%$%hd134269134428%_
                                   (##car _%$%e134268134424%_)))
                              (if (gx#stx-null? _%$%tl134270134431%_)
                                  (_%__kont159286159287%_
                                   _%$%hd134269134428%_
                                   _%$%hd134266134418%_)
                                  (_%__match159400159401%_
                                   _%$%e134262134404%_
                                   _%$%hd134263134408%_
                                   _%$%tl134264134411%_
                                   _%$%e134265134414%_
                                   _%$%hd134266134418%_
                                   _%$%tl134267134421%_
                                   _%$%e134268134424%_
                                   _%$%hd134269134428%_
                                   _%$%tl134270134431%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g134206134298%_)))))
                   (_%__match159340159341%_
                    (lambda (_%$%e134245134489%_
                             _%$%hd134246134493%_
                             _%$%tl134247134496%_
                             _%$%e134248134499%_
                             _%$%hd134249134503%_
                             _%$%tl134250134506%_)
                      (if (gx#stx-pair? _%$%hd134249134503%_)
                          (let ((_%$%e134251134509%_
                                 (gx#syntax-e _%$%hd134249134503%_)))
                            (let ((_%$%tl134253134516%_
                                   (##cdr _%$%e134251134509%_))
                                  (_%$%hd134252134513%_
                                   (##car _%$%e134251134509%_)))
                              (if (gx#stx-pair? _%$%tl134253134516%_)
                                  (let ((_%$%e134254134519%_
                                         (gx#syntax-e _%$%tl134253134516%_)))
                                    (let ((_%$%tl134256134526%_
                                           (##cdr _%$%e134254134519%_))
                                          (_%$%hd134255134523%_
                                           (##car _%$%e134254134519%_)))
                                      (if (gx#stx-null? _%$%tl134256134526%_)
                                          (if (gx#stx-pair?
                                               _%$%tl134250134506%_)
                                              (let ((_%$%e134257134529%_
                                                     (gx#syntax-e
                                                      _%$%tl134250134506%_)))
                                                (let ((_%$%tl134259134536%_
                                                       (##cdr _%$%e134257134529%_))
                                                      (_%$%hd134258134533%_
                                                       (##car _%$%e134257134529%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl134259134536%_)
                                                      (_%__kont159284159285%_
                                                       _%$%hd134258134533%_
                                                       _%$%hd134255134523%_
                                                       _%$%hd134252134513%_)
                                                      (_%__match159400159401%_
                                                       _%$%e134245134489%_
                                                       _%$%hd134246134493%_
                                                       _%$%tl134247134496%_
                                                       _%$%e134248134499%_
                                                       _%$%hd134249134503%_
                                                       _%$%tl134250134506%_
                                                       _%$%e134257134529%_
                                                       _%$%hd134258134533%_
                                                       _%$%tl134259134536%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g134206134298%_)))
                                          (_%__match159374159375%_
                                           _%$%e134245134489%_
                                           _%$%hd134246134493%_
                                           _%$%tl134247134496%_
                                           _%$%e134248134499%_
                                           _%$%hd134249134503%_
                                           _%$%tl134250134506%_))))
                                  (_%__match159374159375%_
                                   _%$%e134245134489%_
                                   _%$%hd134246134493%_
                                   _%$%tl134247134496%_
                                   _%$%e134248134499%_
                                   _%$%hd134249134503%_
                                   _%$%tl134250134506%_))))
                          (_%__match159374159375%_
                           _%$%e134245134489%_
                           _%$%hd134246134493%_
                           _%$%tl134247134496%_
                           _%$%e134248134499%_
                           _%$%hd134249134503%_
                           _%$%tl134250134506%_))))
                   (_%__match159328159329%_
                    (lambda (_%$%e134212134634%_
                             _%$%hd134213134638%_
                             _%$%tl134214134641%_
                             _%$%e134215134644%_
                             _%$%hd134216134648%_
                             _%$%tl134217134651%_
                             _%$%e134218134654%_
                             _%$%hd134219134658%_
                             _%$%tl134220134661%_
                             _%$%e134221134664%_
                             _%$%hd134222134668%_
                             _%$%tl134223134671%_
                             _%__splice159280159281%_
                             _%$%target134224134674%_
                             _%$%tl134226134677%_)
                      (letrec ((_%$%loop134227134680%_
                                (lambda (_%$%hd134225134684%_
                                         _%$%clause134231134687%_)
                                  (if (gx#stx-pair? _%$%hd134225134684%_)
                                      (let ((_%$%e134228134689%_
                                             (gx#syntax-e
                                              _%$%hd134225134684%_)))
                                        (let ((_%$%lp-tl134230134696%_
                                               (##cdr _%$%e134228134689%_))
                                              (_%$%lp-hd134229134693%_
                                               (##car _%$%e134228134689%_)))
                                          (let ((__tmp163257
                                                 (cons _%$%lp-hd134229134693%_
                                                       _%$%clause134231134687%_)))
                                            (declare (not safe))
                                            (_%$%loop134227134680%_
                                             _%$%lp-tl134230134696%_
                                             __tmp163257))))
                                      (let ((_%$%clause134232134699%_
                                             (reverse _%$%clause134231134687%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl134220134661%_)
                                            (let ((_%__splice159282159283%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl134220134661%_
                                                    '0)))
                                              (let ((_%$%tl134235134705%_
                                                     (##vector-ref
                                                      _%__splice159282159283%_
                                                      '1))
                                                    (_%$%target134233134702%_
                                                     (##vector-ref
                                                      _%__splice159282159283%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl134235134705%_)
                                                    (letrec ((_%$%loop134236134708%_
                                                              (lambda (_%$%hd134234134712%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body134240134715%_)
                        (if (gx#stx-pair? _%$%hd134234134712%_)
                            (let ((_%$%e134237134717%_
                                   (gx#syntax-e _%$%hd134234134712%_)))
                              (let ((_%$%lp-tl134239134724%_
                                     (##cdr _%$%e134237134717%_))
                                    (_%$%lp-hd134238134721%_
                                     (##car _%$%e134237134717%_)))
                                (let ((__tmp163258
                                       (cons _%$%lp-hd134238134721%_
                                             _%$%body134240134715%_)))
                                  (declare (not safe))
                                  (_%$%loop134236134708%_
                                   _%$%lp-tl134239134724%_
                                   __tmp163258))))
                            (let ((_%$%body134241134727%_
                                   (reverse _%$%body134240134715%_)))
                              (_%__kont159278159279%_
                               _%$%body134241134727%_
                               _%$%clause134232134699%_
                               _%$%hd134216134648%_
                               _%$%hd134213134638%_))))))
              (let ()
                (declare (not safe))
                (_%$%loop134236134708%_ _%$%target134233134702%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match159340159341%_
                                                     _%$%e134212134634%_
                                                     _%$%hd134213134638%_
                                                     _%$%tl134214134641%_
                                                     _%$%e134215134644%_
                                                     _%$%hd134216134648%_
                                                     _%$%tl134217134651%_))))
                                            (_%__match159340159341%_
                                             _%$%e134212134634%_
                                             _%$%hd134213134638%_
                                             _%$%tl134214134641%_
                                             _%$%e134215134644%_
                                             _%$%hd134216134648%_
                                             _%$%tl134217134651%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop134227134680%_
                           _%$%target134224134674%_
                           '()))))))
              (if (gx#stx-pair? _%__stx159275159277%_)
                  (let ((_%$%e134212134634%_
                         (gx#syntax-e _%__stx159275159277%_)))
                    (let ((_%$%tl134214134641%_ (##cdr _%$%e134212134634%_))
                          (_%$%hd134213134638%_ (##car _%$%e134212134634%_)))
                      (if (gx#stx-pair? _%$%tl134214134641%_)
                          (let ((_%$%e134215134644%_
                                 (gx#syntax-e _%$%tl134214134641%_)))
                            (let ((_%$%tl134217134651%_
                                   (##cdr _%$%e134215134644%_))
                                  (_%$%hd134216134648%_
                                   (##car _%$%e134215134644%_)))
                              (if (gx#stx-pair? _%$%tl134217134651%_)
                                  (let ((_%$%e134218134654%_
                                         (gx#syntax-e _%$%tl134217134651%_)))
                                    (let ((_%$%tl134220134661%_
                                           (##cdr _%$%e134218134654%_))
                                          (_%$%hd134219134658%_
                                           (##car _%$%e134218134654%_)))
                                      (if (gx#stx-pair? _%$%hd134219134658%_)
                                          (let ((_%$%e134221134664%_
                                                 (gx#syntax-e
                                                  _%$%hd134219134658%_)))
                                            (let ((_%$%tl134223134671%_
                                                   (##cdr _%$%e134221134664%_))
                                                  (_%$%hd134222134668%_
                                                   (##car _%$%e134221134664%_)))
                                              (if (gx#identifier?
                                                   _%$%hd134222134668%_)
                                                  (if (gx#free-identifier=?
                                                       |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163259_|
                                                       _%$%hd134222134668%_)
                                                      (if (gx#stx-pair/null?
                                                           _%$%tl134223134671%_)
                                                          (let ((_%__splice159280159281%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-split-splice->vector
                          _%$%tl134223134671%_
                          '0)))
                    (let ((_%$%tl134226134677%_
                           (##vector-ref _%__splice159280159281%_ '1))
                          (_%$%target134224134674%_
                           (##vector-ref _%__splice159280159281%_ '0)))
                      (if (gx#stx-null? _%$%tl134226134677%_)
                          (_%__match159328159329%_
                           _%$%e134212134634%_
                           _%$%hd134213134638%_
                           _%$%tl134214134641%_
                           _%$%e134215134644%_
                           _%$%hd134216134648%_
                           _%$%tl134217134651%_
                           _%$%e134218134654%_
                           _%$%hd134219134658%_
                           _%$%tl134220134661%_
                           _%$%e134221134664%_
                           _%$%hd134222134668%_
                           _%$%tl134223134671%_
                           _%__splice159280159281%_
                           _%$%target134224134674%_
                           _%$%tl134226134677%_)
                          (_%__match159340159341%_
                           _%$%e134212134634%_
                           _%$%hd134213134638%_
                           _%$%tl134214134641%_
                           _%$%e134215134644%_
                           _%$%hd134216134648%_
                           _%$%tl134217134651%_))))
                  (_%__match159340159341%_
                   _%$%e134212134634%_
                   _%$%hd134213134638%_
                   _%$%tl134214134641%_
                   _%$%e134215134644%_
                   _%$%hd134216134648%_
                   _%$%tl134217134651%_))
              (_%__match159340159341%_
               _%$%e134212134634%_
               _%$%hd134213134638%_
               _%$%tl134214134641%_
               _%$%e134215134644%_
               _%$%hd134216134648%_
               _%$%tl134217134651%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match159340159341%_
                                                   _%$%e134212134634%_
                                                   _%$%hd134213134638%_
                                                   _%$%tl134214134641%_
                                                   _%$%e134215134644%_
                                                   _%$%hd134216134648%_
                                                   _%$%tl134217134651%_))))
                                          (_%__match159340159341%_
                                           _%$%e134212134634%_
                                           _%$%hd134213134638%_
                                           _%$%tl134214134641%_
                                           _%$%e134215134644%_
                                           _%$%hd134216134648%_
                                           _%$%tl134217134651%_))))
                                  (_%__match159340159341%_
                                   _%$%e134212134634%_
                                   _%$%hd134213134638%_
                                   _%$%tl134214134641%_
                                   _%$%e134215134644%_
                                   _%$%hd134216134648%_
                                   _%$%tl134217134651%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g134206134298%_)))))
                  (let () (declare (not safe)) (_%$%g134206134298%_))))))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#declare-class/c|
      (lambda (_%stx134784%_)
        (letrec* ((_%mode134787%_ (gx#stx-car (gx#stx-cdr _%stx134784%_)))
                  (_%generate134789%_
                   (lambda (_%hd141193%_ _%slots141195%_ _%body141196%_)
                     (let* ((_%__stx159411159413%_ _%hd141193%_)
                            (_%$%g141200141222%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx159411159413%_))))
                       (let ((_%__kont159414159415%_
                              (lambda (_%$%g141202141296%_ _%$%g141203141298%_)
                                (let ((__tmp163260
                                       (foldr (lambda (_%$%g141320141323%_
                                                       _%$%g141321141326%_)
                                                (cons _%$%g141320141323%_
                                                      _%$%g141321141326%_))
                                              '()
                                              _%$%g141202141296%_)))
                                  (declare (not safe))
                                  (_%generate-defclass134805%_
                                   _%$%g141203141298%_
                                   __tmp163260
                                   _%slots141195%_
                                   _%body141196%_))))
                             (_%__kont159418159419%_
                              (lambda (_%$%g141216141240%_)
                                (let ()
                                  (declare (not safe))
                                  (_%generate-defclass134805%_
                                   _%$%g141216141240%_
                                   '()
                                   _%slots141195%_
                                   _%body141196%_))))
                             (_%__kont159420159421%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"bad class head"
                                 _%stx134784%_
                                 _%hd141193%_))))
                         (let* ((_%$%g141198141251%_
                                 (lambda ()
                                   (let ((_%$%g141216141240%_
                                          _%__stx159411159413%_))
                                     (if (gx#identifier? _%$%g141216141240%_)
                                         (_%__kont159418159419%_
                                          _%$%g141216141240%_)
                                         (_%__kont159420159421%_)))))
                                (_%__match159436159437%_
                                 (lambda (_%$%e141204141258%_
                                          _%$%hd141205141262%_
                                          _%$%tl141206141265%_
                                          _%__splice159416159417%_
                                          _%$%target141207141268%_
                                          _%$%tl141209141271%_)
                                   (letrec ((_%$%loop141210141274%_
                                             (lambda (_%$%hd141208141278%_
                                                      _%$%super141214141281%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd141208141278%_)
                                                   (let ((_%$%e141211141283%_
                                                          (gx#syntax-e
                                                           _%$%hd141208141278%_)))
                                                     (let ((_%$%lp-tl141213141290%_
                                                            (##cdr _%$%e141211141283%_))
                                                           (_%$%lp-hd141212141287%_
                                                            (##car _%$%e141211141283%_)))
                                                       (let ((__tmp163261
                                                              (cons _%$%lp-hd141212141287%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%super141214141281%_)))
                 (declare (not safe))
                 (_%$%loop141210141274%_
                  _%$%lp-tl141213141290%_
                  __tmp163261))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%super141215141293%_
                                                          (reverse _%$%super141214141281%_)))
                                                     (let ((_%$%g141202141296%_
                                                            _%$%super141215141293%_)
                                                           (_%$%g141203141298%_
                                                            _%$%hd141205141262%_))
                                                       (if (and (gx#identifier?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g141203141298%_)
                        (andmap gerbil/core/mop~MOP-2#syntax-local-class-type-info?
                                (foldr (lambda (_%$%g141312141315%_
                                                _%$%g141313141318%_)
                                         (cons _%$%g141312141315%_
                                               _%$%g141313141318%_))
                                       '()
                                       _%$%g141202141296%_)))
                   (_%__kont159414159415%_
                    _%$%g141202141296%_
                    _%$%g141203141298%_)
                   (let () (declare (not safe)) (_%$%g141198141251%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop141210141274%_
                                        _%$%target141207141268%_
                                        '()))))))
                           (if (gx#stx-pair? _%__stx159411159413%_)
                               (let ((_%$%e141204141258%_
                                      (gx#syntax-e _%__stx159411159413%_)))
                                 (let ((_%$%tl141206141265%_
                                        (##cdr _%$%e141204141258%_))
                                       (_%$%hd141205141262%_
                                        (##car _%$%e141204141258%_)))
                                   (if (gx#stx-pair/null? _%$%tl141206141265%_)
                                       (let ((_%__splice159416159417%_
                                              (gx#syntax-split-splice->vector
                                               _%$%tl141206141265%_
                                               '0)))
                                         (let ((_%$%tl141209141271%_
                                                (##vector-ref
                                                 _%__splice159416159417%_
                                                 '1))
                                               (_%$%target141207141268%_
                                                (##vector-ref
                                                 _%__splice159416159417%_
                                                 '0)))
                                           (if (gx#stx-null?
                                                _%$%tl141209141271%_)
                                               (_%__match159436159437%_
                                                _%$%e141204141258%_
                                                _%$%hd141205141262%_
                                                _%$%tl141206141265%_
                                                _%__splice159416159417%_
                                                _%$%target141207141268%_
                                                _%$%tl141209141271%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g141198141251%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g141198141251%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g141198141251%_))))))))
                  (_%check-typedef-body!134790%_
                   (lambda (_%body141184%_)
                     (letrec ((_%body-opt?141187%_
                               (lambda (_%key141190%_)
                                 (memq (gx#stx-e _%key141190%_)
                                       '(id:
                                         struct:
                                         name:
                                         constructor:
                                         transparent:
                                         final:
                                         print:
                                         equal:
                                         metaclass:
                                         acyclic:
                                         abstract:)))))
                       (if (gx#stx-plist? _%body141184%_ _%body-opt?141187%_)
                           '#!void
                           (gx#raise-syntax-error
                            '#f
                            '"invalid defclass body"
                            _%stx134784%_
                            _%body141184%_)))))
                  (_%slot-name134791%_
                   (lambda (_%slot-spec141181%_)
                     (gx#stx-e
                      (if (gx#identifier? _%slot-spec141181%_)
                          _%slot-spec141181%_
                          (gx#stx-car _%slot-spec141181%_)))))
                  (_%slot-contract134792%_
                   (lambda (_%slot-spec141062%_)
                     (let* ((_%__stx159439159441%_ _%slot-spec141062%_)
                            (_%$%g141067141088%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx159439159441%_))))
                       (let ((_%__kont159442159443%_
                              (lambda (_%$%g141069141168%_) '#f))
                             (_%__kont159444159445%_
                              (lambda (_%$%g141070141146%_ _%$%g141071141148%_)
                                '#f))
                             (_%__kont159446159447%_
                              (lambda (_%$%g141078141105%_ _%$%g141079141107%_)
                                _%$%g141078141105%_)))
                         (let* ((_%$%g141065141161%_
                                 (lambda ()
                                   (if (gx#stx-pair? _%__stx159439159441%_)
                                       (let ((_%$%e141072141126%_
                                              (gx#syntax-e
                                               _%__stx159439159441%_)))
                                         (let ((_%$%tl141074141133%_
                                                (##cdr _%$%e141072141126%_))
                                               (_%$%hd141073141130%_
                                                (##car _%$%e141072141126%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl141074141133%_)
                                               (let ((_%$%e141075141136%_
                                                      (gx#syntax-e
                                                       _%$%tl141074141133%_)))
                                                 (let ((_%$%tl141077141143%_
                                                        (##cdr _%$%e141075141136%_))
                                                       (_%$%hd141076141140%_
                                                        (##car _%$%e141075141136%_)))
                                                   (if (gx#stx-null?
                                                        _%$%tl141077141143%_)
                                                       (_%__kont159444159445%_
                                                        _%$%hd141076141140%_
                                                        _%$%hd141073141130%_)
                                                       (_%__kont159446159447%_
                                                        _%$%tl141074141133%_
                                                        _%$%hd141073141130%_))))
                                               (_%__kont159446159447%_
                                                _%$%tl141074141133%_
                                                _%$%hd141073141130%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g141067141088%_)))))
                                (_%$%g141069141168%_ _%__stx159439159441%_))
                           (if (gx#identifier? _%$%g141069141168%_)
                               (_%__kont159442159443%_ _%$%g141069141168%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g141065141161%_))))))))
                  (_%contract-normalize134793%_
                   (lambda (_%contract140890%_)
                     (let* ((_%__stx159471159473%_ _%contract140890%_)
                            (_%$%g140895140925%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx159471159473%_))))
                       (let ((_%__kont159474159475%_
                              (lambda (_%$%g140897141033%_)
                                (let ((__tmp163262
                                       (foldr (lambda (_%$%g141049141052%_
                                                       _%$%g141050141055%_)
                                                (cons _%$%g141049141052%_
                                                      _%$%g141050141055%_))
                                              '()
                                              _%$%g140897141033%_)))
                                  (declare (not safe))
                                  (_%contract-normalize134793%_ __tmp163262))))
                             (_%__kont159478159479%_
                              (lambda (_%$%g140913140963%_) '#f))
                             (_%__kont159480159481%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (|gerbil/core/contract~TypeCast[1]#normalized-formal-contract|
                                   _%contract140890%_)))))
                         (let* ((_%$%g140893140978%_
                                 (lambda ()
                                   (if (gx#stx-pair? _%__stx159471159473%_)
                                       (let ((_%$%e140914140943%_
                                              (gx#syntax-e
                                               _%__stx159471159473%_)))
                                         (let ((_%$%tl140916140950%_
                                                (##cdr _%$%e140914140943%_))
                                               (_%$%hd140915140947%_
                                                (##car _%$%e140914140943%_)))
                                           (if (gx#identifier?
                                                _%$%hd140915140947%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163263_|
                                                    _%$%hd140915140947%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl140916140950%_)
                                                       (let ((_%$%e140917140953%_
                                                              (gx#syntax-e
                                                               _%$%tl140916140950%_)))
                                                         (let ((_%$%tl140919140960%_
                                                                (##cdr _%$%e140917140953%_))
                                                               (_%$%hd140918140957%_
                                                                (##car _%$%e140917140953%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl140919140960%_)
                                                               (_%__kont159478159479%_
                                                                _%$%hd140918140957%_)
                                                               (_%__kont159480159481%_))))
                                                       (_%__kont159480159481%_))
                                                   (_%__kont159480159481%_))
                                               (_%__kont159480159481%_))))
                                       (_%__kont159480159481%_))))
                                (_%__match159508159509%_
                                 (lambda (_%__splice159476159477%_
                                          _%$%target140898140985%_
                                          _%$%tl140900140988%_
                                          _%$%e140907140991%_
                                          _%$%hd140908140995%_
                                          _%$%tl140909140998%_
                                          _%$%e140910141001%_
                                          _%$%hd140911141005%_
                                          _%$%tl140912141008%_)
                                   (letrec ((_%$%loop140901141011%_
                                             (lambda (_%$%hd140899141015%_
                                                      _%$%pre140905141018%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd140899141015%_)
                                                   (let ((_%$%e140902141020%_
                                                          (gx#syntax-e
                                                           _%$%hd140899141015%_)))
                                                     (let ((_%$%lp-tl140904141027%_
                                                            (##cdr _%$%e140902141020%_))
                                                           (_%$%lp-hd140903141024%_
                                                            (##car _%$%e140902141020%_)))
                                                       (let ((__tmp163264
                                                              (cons _%$%lp-hd140903141024%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%pre140905141018%_)))
                 (declare (not safe))
                 (_%$%loop140901141011%_
                  _%$%lp-tl140904141027%_
                  __tmp163264))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%pre140906141030%_
                                                          (reverse _%$%pre140905141018%_)))
                                                     (_%__kont159474159475%_
                                                      _%$%pre140906141030%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop140901141011%_
                                        _%$%target140898140985%_
                                        '()))))))
                           (if (gx#stx-pair/null? _%__stx159471159473%_)
                               (if (fx>= (gx#stx-length _%__stx159471159473%_)
                                         '2)
                                   (let ((_%__splice159476159477%_
                                          (gx#syntax-split-splice->vector
                                           _%__stx159471159473%_
                                           '2)))
                                     (let ((_%$%tl140900140988%_
                                            (##vector-ref
                                             _%__splice159476159477%_
                                             '1))
                                           (_%$%target140898140985%_
                                            (##vector-ref
                                             _%__splice159476159477%_
                                             '0)))
                                       (if (gx#stx-pair? _%$%tl140900140988%_)
                                           (let ((_%$%e140907140991%_
                                                  (gx#syntax-e
                                                   _%$%tl140900140988%_)))
                                             (let ((_%$%tl140909140998%_
                                                    (##cdr _%$%e140907140991%_))
                                                   (_%$%hd140908140995%_
                                                    (##car _%$%e140907140991%_)))
                                               (if (gx#identifier?
                                                    _%$%hd140908140995%_)
                                                   (if (gx#free-identifier=?
                                                        |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163265_|
                                                        _%$%hd140908140995%_)
                                                       (if (gx#stx-pair?
                                                            _%$%tl140909140998%_)
                                                           (let ((_%$%e140910141001%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl140909140998%_)))
                     (let ((_%$%tl140912141008%_ (##cdr _%$%e140910141001%_))
                           (_%$%hd140911141005%_ (##car _%$%e140910141001%_)))
                       (if (gx#stx-null? _%$%tl140912141008%_)
                           (_%__match159508159509%_
                            _%__splice159476159477%_
                            _%$%target140898140985%_
                            _%$%tl140900140988%_
                            _%$%e140907140991%_
                            _%$%hd140908140995%_
                            _%$%tl140909140998%_
                            _%$%e140910141001%_
                            _%$%hd140911141005%_
                            _%$%tl140912141008%_)
                           (let ()
                             (declare (not safe))
                             (_%$%g140893140978%_)))))
                   (let () (declare (not safe)) (_%$%g140893140978%_)))
               (let () (declare (not safe)) (_%$%g140893140978%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g140893140978%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g140893140978%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g140893140978%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g140893140978%_))))))))
                  (_%slot-contract-type134794%_
                   (lambda (_%slot-spec140880%_)
                     (let ((_%$%contract140882140884%_
                            (let ()
                              (declare (not safe))
                              (_%slot-contract134792%_ _%slot-spec140880%_))))
                       (if _%$%contract140882140884%_
                           (let ((_%contract140887%_
                                  _%$%contract140882140884%_))
                             (declare (not safe))
                             (_%contract-type134795%_ _%contract140887%_))
                           '#f))))
                  (_%contract-type134795%_
                   (lambda (_%contract140688%_)
                     (let* ((_%__stx159529159531%_
                             (let ()
                               (declare (not safe))
                               (|gerbil/core/contract~TypeCast[1]#normalized-formal-contract|
                                _%contract140688%_)))
                            (_%$%g140693140725%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx159529159531%_))))
                       (let ((_%__kont159532159533%_
                              (lambda (_%$%g140695140847%_
                                       _%$%g140696140849%_
                                       _%$%g140697140850%_)
                                _%$%g140696140849%_))
                             (_%__kont159534159535%_
                              (lambda (_%$%g140704140783%_
                                       _%$%g140705140785%_
                                       _%$%g140706140786%_
                                       _%$%g140707140787%_)
                                _%$%g140705140785%_))
                             (_%__kont159536159537%_ (lambda () '#f)))
                         (let* ((_%__match159578159579%_
                                 (lambda (_%$%e140708140743%_
                                          _%$%hd140709140747%_
                                          _%$%tl140710140750%_
                                          _%$%e140711140753%_
                                          _%$%hd140712140757%_
                                          _%$%tl140713140760%_
                                          _%$%e140714140763%_
                                          _%$%hd140715140767%_
                                          _%$%tl140716140770%_
                                          _%$%e140717140773%_
                                          _%$%hd140718140777%_
                                          _%$%tl140719140780%_)
                                   (let ((_%$%g140704140783%_
                                          _%$%tl140719140780%_)
                                         (_%$%g140705140785%_
                                          _%$%hd140718140777%_)
                                         (_%$%g140706140786%_
                                          _%$%hd140715140767%_)
                                         (_%$%g140707140787%_
                                          _%$%hd140712140757%_))
                                     (if (and (gx#identifier?
                                               _%$%g140706140786%_)
                                              (or (gx#free-identifier=?
                                                   _%$%g140706140786%_
                                                   (gx#datum->syntax '#f ':))
                                                  (gx#free-identifier=?
                                                   _%$%g140706140786%_
                                                   (gx#datum->syntax '#f ':?))
                                                  (gx#free-identifier=?
                                                   _%$%g140706140786%_
                                                   (gx#datum->syntax '#f ':-))
                                                  (gx#free-identifier=?
                                                   _%$%g140706140786%_
                                                   (gx#datum->syntax
                                                    '#f
                                                    '::-))))
                                         (_%__kont159534159535%_
                                          _%$%g140704140783%_
                                          _%$%g140705140785%_
                                          _%$%g140706140786%_
                                          _%$%g140707140787%_)
                                         (_%__kont159536159537%_)))))
                                (_%__match159556159557%_
                                 (lambda (_%$%e140708140743%_
                                          _%$%hd140709140747%_
                                          _%$%tl140710140750%_)
                                   (if (gx#identifier? _%$%hd140709140747%_)
                                       (if (gx#free-identifier=?
                                            |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163266_|
                                            _%$%hd140709140747%_)
                                           (if (gx#stx-pair?
                                                _%$%tl140710140750%_)
                                               (let ((_%$%e140711140753%_
                                                      (gx#syntax-e
                                                       _%$%tl140710140750%_)))
                                                 (let ((_%$%tl140713140760%_
                                                        (##cdr _%$%e140711140753%_))
                                                       (_%$%hd140712140757%_
                                                        (##car _%$%e140711140753%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl140713140760%_)
                                                       (let ((_%$%e140714140763%_
                                                              (gx#syntax-e
                                                               _%$%tl140713140760%_)))
                                                         (let ((_%$%tl140716140770%_
                                                                (##cdr _%$%e140714140763%_))
                                                               (_%$%hd140715140767%_
                                                                (##car _%$%e140714140763%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl140716140770%_)
                                                               (let ((_%$%e140717140773%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl140716140770%_)))
                         (let ((_%$%tl140719140780%_
                                (##cdr _%$%e140717140773%_))
                               (_%$%hd140718140777%_
                                (##car _%$%e140717140773%_)))
                           (_%__match159578159579%_
                            _%$%e140708140743%_
                            _%$%hd140709140747%_
                            _%$%tl140710140750%_
                            _%$%e140711140753%_
                            _%$%hd140712140757%_
                            _%$%tl140713140760%_
                            _%$%e140714140763%_
                            _%$%hd140715140767%_
                            _%$%tl140716140770%_
                            _%$%e140717140773%_
                            _%$%hd140718140777%_
                            _%$%tl140719140780%_)))
                       (_%__kont159536159537%_))))
               (_%__kont159536159537%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont159536159537%_))
                                           (_%__kont159536159537%_))
                                       (_%__kont159536159537%_))))
                                (_%__match159550159551%_
                                 (lambda (_%$%e140698140827%_
                                          _%$%hd140699140831%_
                                          _%$%tl140700140834%_
                                          _%$%e140701140837%_
                                          _%$%hd140702140841%_
                                          _%$%tl140703140844%_)
                                   (let ((_%$%g140695140847%_
                                          _%$%tl140703140844%_)
                                         (_%$%g140696140849%_
                                          _%$%hd140702140841%_)
                                         (_%$%g140697140850%_
                                          _%$%hd140699140831%_))
                                     (if (and (gx#identifier?
                                               _%$%g140697140850%_)
                                              (or (gx#free-identifier=?
                                                   _%$%g140697140850%_
                                                   (gx#datum->syntax '#f ':))
                                                  (gx#free-identifier=?
                                                   _%$%g140697140850%_
                                                   (gx#datum->syntax '#f ':?))
                                                  (gx#free-identifier=?
                                                   _%$%g140697140850%_
                                                   (gx#datum->syntax '#f ':-))
                                                  (gx#free-identifier=?
                                                   _%$%g140697140850%_
                                                   (gx#datum->syntax
                                                    '#f
                                                    '::-))))
                                         (_%__kont159532159533%_
                                          _%$%g140695140847%_
                                          _%$%g140696140849%_
                                          _%$%g140697140850%_)
                                         (_%__match159556159557%_
                                          _%$%e140698140827%_
                                          _%$%hd140699140831%_
                                          _%$%tl140700140834%_))))))
                           (if (gx#stx-pair? _%__stx159529159531%_)
                               (let ((_%$%e140698140827%_
                                      (gx#syntax-e _%__stx159529159531%_)))
                                 (let ((_%$%tl140700140834%_
                                        (##cdr _%$%e140698140827%_))
                                       (_%$%hd140699140831%_
                                        (##car _%$%e140698140827%_)))
                                   (if (gx#stx-pair? _%$%tl140700140834%_)
                                       (let ((_%$%e140701140837%_
                                              (gx#syntax-e
                                               _%$%tl140700140834%_)))
                                         (let ((_%$%tl140703140844%_
                                                (##cdr _%$%e140701140837%_))
                                               (_%$%hd140702140841%_
                                                (##car _%$%e140701140837%_)))
                                           (_%__match159550159551%_
                                            _%$%e140698140827%_
                                            _%$%hd140699140831%_
                                            _%$%tl140700140834%_
                                            _%$%e140701140837%_
                                            _%$%hd140702140841%_
                                            _%$%tl140703140844%_)))
                                       (_%__match159556159557%_
                                        _%$%e140698140827%_
                                        _%$%hd140699140831%_
                                        _%$%tl140700140834%_))))
                               (_%__kont159536159537%_)))))))
                  (_%contract-predicate134796%_
                   (lambda (_%contract140610%_)
                     (let* ((_%__stx159581159583%_ _%contract140610%_)
                            (_%$%g140614140629%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx159581159583%_))))
                       (let ((_%__kont159584159585%_
                              (lambda (_%$%g140616140667%_ _%$%g140617140669%_)
                                _%$%g140617140669%_))
                             (_%__kont159586159587%_ (lambda () '#f)))
                         (if (gx#stx-pair? _%__stx159581159583%_)
                             (let ((_%$%e140618140647%_
                                    (gx#syntax-e _%__stx159581159583%_)))
                               (let ((_%$%tl140620140654%_
                                      (##cdr _%$%e140618140647%_))
                                     (_%$%hd140619140651%_
                                      (##car _%$%e140618140647%_)))
                                 (if (gx#identifier? _%$%hd140619140651%_)
                                     (if (gx#free-identifier=?
                                          |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163267_|
                                          _%$%hd140619140651%_)
                                         (if (gx#stx-pair?
                                              _%$%tl140620140654%_)
                                             (let ((_%$%e140621140657%_
                                                    (gx#syntax-e
                                                     _%$%tl140620140654%_)))
                                               (let ((_%$%tl140623140664%_
                                                      (##cdr _%$%e140621140657%_))
                                                     (_%$%hd140622140661%_
                                                      (##car _%$%e140621140657%_)))
                                                 (_%__kont159584159585%_
                                                  _%$%tl140623140664%_
                                                  _%$%hd140622140661%_)))
                                             (_%__kont159586159587%_))
                                         (_%__kont159586159587%_))
                                     (_%__kont159586159587%_))))
                             (_%__kont159586159587%_))))))
                  (_%slot-default134797%_
                   (lambda (_%slot-spec140440%_)
                     (let* ((_%__stx159607159609%_ _%slot-spec140440%_)
                            (_%$%g140445140477%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx159607159609%_))))
                       (let ((_%__kont159610159611%_
                              (lambda (_%$%g140447140591%_ _%$%g140448140593%_)
                                _%$%g140447140591%_))
                             (_%__kont159612159613%_
                              (lambda (_%$%g140455140543%_ _%$%g140456140545%_)
                                _%$%g140455140543%_))
                             (_%__kont159616159617%_ (lambda () '#f)))
                         (let* ((_%__match159658159659%_
                                 (lambda (_%__splice159614159615%_
                                          _%$%target140457140495%_
                                          _%$%tl140459140498%_
                                          _%$%e140466140501%_
                                          _%$%hd140467140505%_
                                          _%$%tl140468140508%_
                                          _%$%e140469140511%_
                                          _%$%hd140470140515%_
                                          _%$%tl140471140518%_)
                                   (letrec ((_%$%loop140460140521%_
                                             (lambda (_%$%hd140458140525%_
                                                      _%$%id140464140528%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd140458140525%_)
                                                   (let ((_%$%e140461140530%_
                                                          (gx#syntax-e
                                                           _%$%hd140458140525%_)))
                                                     (let ((_%$%lp-tl140463140537%_
                                                            (##cdr _%$%e140461140530%_))
                                                           (_%$%lp-hd140462140534%_
                                                            (##car _%$%e140461140530%_)))
                                                       (let ((__tmp163268
                                                              (cons _%$%lp-hd140462140534%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%id140464140528%_)))
                 (declare (not safe))
                 (_%$%loop140460140521%_
                  _%$%lp-tl140463140537%_
                  __tmp163268))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%id140465140540%_
                                                          (reverse _%$%id140464140528%_)))
                                                     (_%__kont159612159613%_
                                                      _%$%hd140470140515%_
                                                      _%$%id140465140540%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop140460140521%_
                                        _%$%target140457140495%_
                                        '())))))
                                (_%$%g140443140564%_
                                 (lambda ()
                                   (if (gx#stx-pair/null?
                                        _%__stx159607159609%_)
                                       (if (fx>= (gx#stx-length
                                                  _%__stx159607159609%_)
                                                 '2)
                                           (let ((_%__splice159614159615%_
                                                  (gx#syntax-split-splice->vector
                                                   _%__stx159607159609%_
                                                   '2)))
                                             (let ((_%$%tl140459140498%_
                                                    (##vector-ref
                                                     _%__splice159614159615%_
                                                     '1))
                                                   (_%$%target140457140495%_
                                                    (##vector-ref
                                                     _%__splice159614159615%_
                                                     '0)))
                                               (if (gx#stx-pair?
                                                    _%$%tl140459140498%_)
                                                   (let ((_%$%e140466140501%_
                                                          (gx#syntax-e
                                                           _%$%tl140459140498%_)))
                                                     (let ((_%$%tl140468140508%_
                                                            (##cdr _%$%e140466140501%_))
                                                           (_%$%hd140467140505%_
                                                            (##car _%$%e140466140501%_)))
                                                       (if (gx#identifier?
                                                            _%$%hd140467140505%_)
                                                           (if (gx#free-identifier=?
                                                                |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163269_|
                                                                _%$%hd140467140505%_)
                                                               (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%tl140468140508%_)
                           (let ((_%$%e140469140511%_
                                  (gx#syntax-e _%$%tl140468140508%_)))
                             (let ((_%$%tl140471140518%_
                                    (##cdr _%$%e140469140511%_))
                                   (_%$%hd140470140515%_
                                    (##car _%$%e140469140511%_)))
                               (if (gx#stx-null? _%$%tl140471140518%_)
                                   (_%__match159658159659%_
                                    _%__splice159614159615%_
                                    _%$%target140457140495%_
                                    _%$%tl140459140498%_
                                    _%$%e140466140501%_
                                    _%$%hd140467140505%_
                                    _%$%tl140468140508%_
                                    _%$%e140469140511%_
                                    _%$%hd140470140515%_
                                    _%$%tl140471140518%_)
                                   (_%__kont159616159617%_))))
                           (_%__kont159616159617%_))
                       (_%__kont159616159617%_))
                   (_%__kont159616159617%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont159616159617%_))))
                                           (_%__kont159616159617%_))
                                       (_%__kont159616159617%_)))))
                           (if (gx#stx-pair? _%__stx159607159609%_)
                               (let ((_%$%e140449140571%_
                                      (gx#syntax-e _%__stx159607159609%_)))
                                 (let ((_%$%tl140451140578%_
                                        (##cdr _%$%e140449140571%_))
                                       (_%$%hd140450140575%_
                                        (##car _%$%e140449140571%_)))
                                   (if (gx#stx-pair? _%$%tl140451140578%_)
                                       (let ((_%$%e140452140581%_
                                              (gx#syntax-e
                                               _%$%tl140451140578%_)))
                                         (let ((_%$%tl140454140588%_
                                                (##cdr _%$%e140452140581%_))
                                               (_%$%hd140453140585%_
                                                (##car _%$%e140452140581%_)))
                                           (if (gx#stx-null?
                                                _%$%tl140454140588%_)
                                               (_%__kont159610159611%_
                                                _%$%hd140453140585%_
                                                _%$%hd140450140575%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g140443140564%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g140443140564%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g140443140564%_))))))))
                  (_%check-slot-declarations!134798%_
                   (lambda (_%slot140204%_
                            _%a140206%_
                            _%ac140207%_
                            _%b140208%_
                            _%bc140209%_)
                     (letrec ((_%sigil140211%_
                               (lambda (_%contract140247%_)
                                 (if _%contract140247%_
                                     (let* ((_%__stx159661159663%_
                                             _%contract140247%_)
                                            (_%$%g140252140287%_
                                             (lambda ()
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%__stx159661159663%_))))
                                       (let ((_%__kont159664159665%_
                                              (lambda (_%$%g140254140417%_
                                                       _%$%g140255140419%_)
                                                _%$%g140254140417%_))
                                             (_%__kont159666159667%_
                                              (lambda (_%$%g140268140357%_)
                                                '#f))
                                             (_%__kont159668159669%_
                                              (lambda (_%$%g140275140314%_)
                                                _%$%g140275140314%_)))
                                         (let* ((_%__match159724159725%_
                                                 (lambda (_%$%e140276140294%_
                                                          _%$%hd140277140298%_
                                                          _%$%tl140278140301%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl140278140301%_)
                                                       (let ((_%$%e140279140304%_
                                                              (gx#syntax-e
                                                               _%$%tl140278140301%_)))
                                                         (let ((_%$%tl140281140311%_
                                                                (##cdr _%$%e140279140304%_))
                                                               (_%$%hd140280140308%_
                                                                (##car _%$%e140279140304%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl140281140311%_)
                                                               (_%__kont159668159669%_
                                                                _%$%hd140277140298%_)
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%$%g140252140287%_)))))
               (let () (declare (not safe)) (_%$%g140252140287%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match159716159717%_
                                                 (lambda (_%$%e140269140337%_
                                                          _%$%hd140270140341%_
                                                          _%$%tl140271140344%_
                                                          _%$%e140272140347%_
                                                          _%$%hd140273140351%_
                                                          _%$%tl140274140354%_)
                                                   (if (gx#stx-null?
                                                        _%$%tl140274140354%_)
                                                       (_%__kont159666159667%_
                                                        _%$%hd140273140351%_)
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%$%g140252140287%_))))))
                                           (if (gx#stx-pair?
                                                _%__stx159661159663%_)
                                               (let ((_%$%e140256140377%_
                                                      (gx#syntax-e
                                                       _%__stx159661159663%_)))
                                                 (let ((_%$%tl140258140384%_
                                                        (##cdr _%$%e140256140377%_))
                                                       (_%$%hd140257140381%_
                                                        (##car _%$%e140256140377%_)))
                                                   (if (gx#identifier?
                                                        _%$%hd140257140381%_)
                                                       (if (gx#free-identifier=?
                                                            |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163270_|
                                                            _%$%hd140257140381%_)
                                                           (if (gx#stx-pair?
                                                                _%$%tl140258140384%_)
                                                               (let ((_%$%e140259140387%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl140258140384%_)))
                         (let ((_%$%tl140261140394%_
                                (##cdr _%$%e140259140387%_))
                               (_%$%hd140260140391%_
                                (##car _%$%e140259140387%_)))
                           (if (gx#stx-pair? _%$%tl140261140394%_)
                               (let ((_%$%e140262140397%_
                                      (gx#syntax-e _%$%tl140261140394%_)))
                                 (let ((_%$%tl140264140404%_
                                        (##cdr _%$%e140262140397%_))
                                       (_%$%hd140263140401%_
                                        (##car _%$%e140262140397%_)))
                                   (if (gx#stx-pair? _%$%tl140264140404%_)
                                       (let ((_%$%e140265140407%_
                                              (gx#syntax-e
                                               _%$%tl140264140404%_)))
                                         (let ((_%$%tl140267140414%_
                                                (##cdr _%$%e140265140407%_))
                                               (_%$%hd140266140411%_
                                                (##car _%$%e140265140407%_)))
                                           (if (gx#stx-null?
                                                _%$%tl140267140414%_)
                                               (_%__kont159664159665%_
                                                _%$%hd140263140401%_
                                                _%$%hd140260140391%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g140252140287%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g140252140287%_)))))
                               (_%__match159716159717%_
                                _%$%e140256140377%_
                                _%$%hd140257140381%_
                                _%$%tl140258140384%_
                                _%$%e140259140387%_
                                _%$%hd140260140391%_
                                _%$%tl140261140394%_))))
                       (let () (declare (not safe)) (_%$%g140252140287%_)))
                   (_%__match159724159725%_
                    _%$%e140256140377%_
                    _%$%hd140257140381%_
                    _%$%tl140258140384%_))
               (_%__match159724159725%_
                _%$%e140256140377%_
                _%$%hd140257140381%_
                _%$%tl140258140384%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g140252140287%_))))))
                                     '#f)))
                              (_%same-id?140213%_
                               (lambda (_%a140243%_ _%b140245%_)
                                 (if _%a140243%_
                                     (if (gx#identifier? _%a140243%_)
                                         (if (gx#identifier? _%b140245%_)
                                             (gx#free-identifier=?
                                              _%a140243%_
                                              _%b140245%_)
                                             '#f)
                                         '#f)
                                     (not _%b140245%_)))))
                       (let ((_%a-mode140215%_
                              (let ()
                                (declare (not safe))
                                (_%sigil140211%_ _%ac140207%_)))
                             (_%b-mode140217%_
                              (let ()
                                (declare (not safe))
                                (_%sigil140211%_ _%bc140209%_))))
                         (if (and (let ()
                                    (declare (not safe))
                                    (_%same-id?140213%_
                                     _%a-mode140215%_
                                     _%b-mode140217%_))
                                  (let ((__tmp163272
                                         (and _%ac140207%_
                                              (let ()
                                                (declare (not safe))
                                                (_%contract-predicate134796%_
                                                 _%ac140207%_))))
                                        (__tmp163271
                                         (and _%bc140209%_
                                              (let ()
                                                (declare (not safe))
                                                (_%contract-predicate134796%_
                                                 _%bc140209%_)))))
                                    (declare (not safe))
                                    (_%same-id?140213%_
                                     __tmp163272
                                     __tmp163271))
                                  (let ((__tmp163274
                                         (or _%a140206%_
                                             (gx#datum->syntax '#f ':t)))
                                        (__tmp163273
                                         (or _%b140208%_
                                             (gx#datum->syntax '#f ':t))))
                                    (declare (not safe))
                                    (|gerbil/core/contract~Interface[1]#contract-type-subtype?|
                                     __tmp163274
                                     __tmp163273))
                                  (let ((__tmp163276
                                         (or _%b140208%_
                                             (gx#datum->syntax '#f ':t)))
                                        (__tmp163275
                                         (or _%a140206%_
                                             (gx#datum->syntax '#f ':t))))
                                    (declare (not safe))
                                    (|gerbil/core/contract~Interface[1]#contract-type-subtype?|
                                     __tmp163276
                                     __tmp163275)))
                             '#!void
                             (gx#raise-syntax-error
                              '#f
                              '"Writable slot must keep its inherited type and contract"
                              _%stx134784%_
                              _%slot140204%_
                              (let ((_%$e140235%_ _%ac140207%_))
                                (if _%$e140235%_ _%$e140235%_ _%a140206%_))
                              (let ((_%$e140239%_ _%bc140209%_))
                                (if _%$e140239%_
                                    _%$e140239%_
                                    _%b140208%_))))))))
                  (_%collect-slots134799%_
                   (lambda (_%id140034%_ _%slots140036%_ _%super140037%_)
                     (letrec* ((_%types140039%_ (make-hash-table-eq 'seed: '0))
                               (_%contracts140041%_
                                (make-hash-table-eq 'seed: '0))
                               (_%inherited140042%_ '())
                               (_%guards140043%_ '())
                               (_%record!140044%_
                                (lambda (_%slot140195%_
                                         _%type140197%_
                                         _%contract140198%_)
                                  (if (hash-key?
                                       _%types140039%_
                                       _%slot140195%_)
                                      (let ((__tmp163278
                                             (hash-get
                                              _%types140039%_
                                              _%slot140195%_))
                                            (__tmp163277
                                             (hash-get
                                              _%contracts140041%_
                                              _%slot140195%_)))
                                        (declare (not safe))
                                        (_%check-slot-declarations!134798%_
                                         _%slot140195%_
                                         __tmp163278
                                         __tmp163277
                                         _%type140197%_
                                         _%contract140198%_))
                                      (let ()
                                        (hash-put!
                                         _%types140039%_
                                         _%slot140195%_
                                         _%type140197%_)
                                        (if _%contract140198%_
                                            (hash-put!
                                             _%contracts140041%_
                                             _%slot140195%_
                                             _%contract140198%_)
                                            '#!void)))))
                               (_%visit140045%_
                                (lambda (_%super140182%_)
                                  (let ((_%klass140185%_
                                         (let ()
                                           (declare (not safe))
                                           (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                            _%stx134784%_
                                            _%super140182%_))))
                                    (for-each
                                     (lambda (_%slot140188%_)
                                       (if (hash-key?
                                            _%types140039%_
                                            _%slot140188%_)
                                           '#!void
                                           (set! _%inherited140042%_
                                                 (cons _%slot140188%_
                                                       _%inherited140042%_)))
                                       (let ((__tmp163280
                                              (let ()
                                                (declare (not safe))
                                                (|gerbil/core/contract~Using[1]#!class-slot-type|
                                                 _%klass140185%_
                                                 _%slot140188%_)))
                                             (__tmp163279
                                              (let ()
                                                (declare (not safe))
                                                (|gerbil/core/contract~Using[1]#!class-slot-contract|
                                                 _%klass140185%_
                                                 _%slot140188%_))))
                                         (declare (not safe))
                                         (_%record!140044%_
                                          _%slot140188%_
                                          __tmp163280
                                          __tmp163279)))
                                     (let ((_%$e140191%_
                                            (let ((__obj160883
                                                   _%klass140185%_))
                                              (if (##structure-direct-instance-of?
                                                   __obj160883
                                                   'gerbil/core#class-type-info::t)
                                                  (##unchecked-structure-ref
                                                   __obj160883
                                                   '9
                                                   '#f
                                                   '#f)
                                                  (class-slot-ref
                                                   gerbil/core/mop~MOP-2#class-type-info::t
                                                   __obj160883
                                                   'ordered-slots)))))
                                       (if _%$e140191%_
                                           _%$e140191%_
                                           (let ((__tmp163282
                                                  (let ((__obj160884
                                                         _%klass140185%_))
                                                    (if (##structure-direct-instance-of?
                                                         __obj160884
                                                         'gerbil/core#class-type-info::t)
                                                        (##unchecked-structure-ref
                                                         __obj160884
                                                         '7
                                                         '#f
                                                         '#f)
                                                        (class-slot-ref
                                                         gerbil/core/mop~MOP-2#class-type-info::t
                                                         __obj160884
                                                         'slots))))
                                                 (__tmp163281
                                                  (let ((__obj160885
                                                         _%klass140185%_))
                                                    (if (##structure-direct-instance-of?
                                                         __obj160885
                                                         'gerbil/core#class-type-info::t)
                                                        (##unchecked-structure-ref
                                                         __obj160885
                                                         '6
                                                         '#f
                                                         '#f)
                                                        (class-slot-ref
                                                         gerbil/core/mop~MOP-2#class-type-info::t
                                                         __obj160885
                                                         'super)))))
                                             (declare (not safe))
                                             (_%order-slots134803%_
                                              __tmp163282
                                              __tmp163281))))))))
                               (_%name-predicate140046%_
                                (lambda (_%slot140070%_ _%contract140072%_)
                                  (let* ((_%__stx159735159737%_
                                          _%contract140072%_)
                                         (_%$%g140075140090%_
                                          (lambda ()
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%__stx159735159737%_))))
                                    (let ((_%__kont159738159739%_
                                           (lambda (_%$%g140077140128%_
                                                    _%$%g140078140130%_)
                                             (let* ((_%$%g140147140155%_
                                                     (lambda (_%$%g140148140151%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g140148140151%_)))
                                                    (_%$%g140146140174%_
                                                     (lambda (_%$%g140148140159%_)
                                                       (let ()
                                                         (set! _%guards140043%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'defrule)
                                   (cons (cons _%$%g140148140159%_
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'value)
                                                     '()))
                                         (cons (cons _%$%g140078140130%_
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'value)
                                                           '()))
                                               '())))
                             _%guards140043%_))
                 (cons (gx#datum->syntax '#f ':~)
                       (cons _%$%g140148140159%_ _%$%g140077140128%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp163283
                                                     (gx#stx-identifier
                                                      (gx#datum->syntax
                                                       '#f
                                                       'defclass/c)
                                                      '"@slot-"
                                                      _%id140034%_
                                                      '"-"
                                                      _%slot140070%_)))
                                               (declare (not safe))
                                               (_%$%g140146140174%_
                                                __tmp163283))))
                                          (_%__kont159740159741%_
                                           (lambda () _%contract140072%_)))
                                      (let ((_%__match159758159759%_
                                             (lambda (_%$%e140079140108%_
                                                      _%$%hd140080140112%_
                                                      _%$%tl140081140115%_
                                                      _%$%e140082140118%_
                                                      _%$%hd140083140122%_
                                                      _%$%tl140084140125%_)
                                               (let ((_%$%g140077140128%_
                                                      _%$%tl140084140125%_)
                                                     (_%$%g140078140130%_
                                                      _%$%hd140083140122%_))
                                                 (if (gx#identifier?
                                                      _%$%g140078140130%_)
                                                     (_%__kont159740159741%_)
                                                     (_%__kont159738159739%_
                                                      _%$%g140077140128%_
                                                      _%$%g140078140130%_))))))
                                        (if (gx#stx-pair?
                                             _%__stx159735159737%_)
                                            (let ((_%$%e140079140108%_
                                                   (gx#syntax-e
                                                    _%__stx159735159737%_)))
                                              (let ((_%$%tl140081140115%_
                                                     (##cdr _%$%e140079140108%_))
                                                    (_%$%hd140080140112%_
                                                     (##car _%$%e140079140108%_)))
                                                (if (gx#identifier?
                                                     _%$%hd140080140112%_)
                                                    (if (gx#free-identifier=?
                                                         |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163284_|
                                                         _%$%hd140080140112%_)
                                                        (if (gx#stx-pair?
                                                             _%$%tl140081140115%_)
                                                            (let ((_%$%e140082140118%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl140081140115%_)))
                      (let ((_%$%tl140084140125%_ (##cdr _%$%e140082140118%_))
                            (_%$%hd140083140122%_ (##car _%$%e140082140118%_)))
                        (_%__match159758159759%_
                         _%$%e140079140108%_
                         _%$%hd140080140112%_
                         _%$%tl140081140115%_
                         _%$%e140082140118%_
                         _%$%hd140083140122%_
                         _%$%tl140084140125%_)))
                    (_%__kont159740159741%_))
                (_%__kont159740159741%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont159740159741%_))))
                                            (_%__kont159740159741%_))))))))
                       (for-each _%visit140045%_ _%super140037%_)
                       (for-each
                        (lambda (_%spec140048%_)
                          (let* ((_%slot140051%_
                                  (let ()
                                    (declare (not safe))
                                    (_%slot-name134791%_ _%spec140048%_)))
                                 (_%type140054%_
                                  (let ()
                                    (declare (not safe))
                                    (_%slot-contract-type134794%_
                                     _%spec140048%_)))
                                 (_%contract140057%_
                                  (if (let ()
                                        (declare (not safe))
                                        (_%slot-contract134792%_
                                         _%spec140048%_))
                                      (let ((__tmp163285
                                             (let ()
                                               (declare (not safe))
                                               (_%slot-contract134792%_
                                                _%spec140048%_))))
                                        (declare (not safe))
                                        (_%contract-normalize134793%_
                                         __tmp163285))
                                      '#f)))
                            (if (or _%type140054%_
                                    _%contract140057%_
                                    (not (hash-key?
                                          _%types140039%_
                                          _%slot140051%_)))
                                (let ((__tmp163286
                                       (if _%contract140057%_
                                           (let ()
                                             (declare (not safe))
                                             (_%name-predicate140046%_
                                              _%slot140051%_
                                              _%contract140057%_))
                                           '#f)))
                                  (declare (not safe))
                                  (_%record!140044%_
                                   _%slot140051%_
                                   _%type140054%_
                                   __tmp163286))
                                '#!void)))
                        _%slots140036%_)
                       (values (reverse! _%inherited140042%_)
                               _%types140039%_
                               _%contracts140041%_
                               (reverse! _%guards140043%_)))))
                  (_%get-slot-table134800%_
                   (lambda (_%slots139977%_
                            _%mixin-slots139979%_
                            _%super139980%_
                            _%contract-e139981%_
                            _%getf139982%_
                            _%mixf139983%_)
                     (letrec* ((_%tab139985%_ (make-hash-table-eq 'seed: '0)))
                       (for-each
                        (lambda (_%slot139988%_)
                          (for-each
                           (lambda (_%super-type139991%_)
                             (let* ((_%klass139994%_
                                     (gx#syntax-local-value
                                      _%super-type139991%_))
                                    (_%$e139997%_
                                     (hash-get _%tab139985%_ _%slot139988%_)))
                               (if _%$e139997%_
                                   (let ((_%$e140004%_
                                          (_%getf139982%_
                                           _%klass139994%_
                                           _%slot139988%_)))
                                     (if _%$e140004%_
                                         (hash-put!
                                          _%tab139985%_
                                          _%slot139988%_
                                          (_%mixf139983%_
                                           _%slot139988%_
                                           _%$e139997%_
                                           _%$e140004%_))
                                         '#!void))
                                   (let ((_%$e140011%_
                                          (_%getf139982%_
                                           _%klass139994%_
                                           _%slot139988%_)))
                                     (if _%$e140011%_
                                         (hash-put!
                                          _%tab139985%_
                                          _%slot139988%_
                                          _%$e140011%_)
                                         '#!void)))))
                           _%super139980%_))
                        _%mixin-slots139979%_)
                       (for-each
                        (lambda (_%slot-spec140018%_)
                          (let ((_%slot140021%_
                                 (let ()
                                   (declare (not safe))
                                   (_%slot-name134791%_ _%slot-spec140018%_)))
                                (_%a140023%_
                                 (_%contract-e139981%_ _%slot-spec140018%_)))
                            (if _%a140023%_
                                (let ((_%$e140025%_
                                       (hash-get
                                        _%tab139985%_
                                        _%slot140021%_)))
                                  (if _%$e140025%_
                                      (hash-put!
                                       _%tab139985%_
                                       _%slot140021%_
                                       (_%mixf139983%_
                                        _%slot140021%_
                                        _%a140023%_
                                        _%$e140025%_))
                                      (hash-put!
                                       _%tab139985%_
                                       _%slot140021%_
                                       _%a140023%_)))
                                '#!void)))
                        _%slots139977%_)
                       _%tab139985%_)))
                  (_%get-slot-defaults134801%_
                   (lambda (_%slots139967%_
                            _%mixin-slots139969%_
                            _%super139970%_)
                     (let ((__tmp163287
                            (lambda (_%slot139972%_ _%a139974%_ _%b139975%_)
                              _%a139974%_)))
                       (declare (not safe))
                       (_%get-slot-table134800%_
                        _%slots139967%_
                        _%mixin-slots139969%_
                        _%super139970%_
                        _%slot-default134797%_
                        |gerbil/core/contract~Using[1]#!class-slot-default|
                        __tmp163287))))
                  (_%syntax-local-value/context134802%_
                   (lambda (_%id139961%_)
                     (gx#syntax-local-value
                      _%id139961%_
                      (lambda (_%id139964%_)
                        (gx#raise-syntax-error
                         '#f
                         '"not a class meta type binding"
                         _%stx134784%_
                         _%id139964%_)))))
                  (_%order-slots134803%_
                   (lambda (_%slots139940%_ _%super139942%_)
                     (let ((_g163288_
                            (c4-linearize
                             '()
                             _%super139942%_
                             'get-precedence-list:
                             (lambda (_%id139944%_)
                               (cons _%id139944%_
                                     (let ((__tmp163290
                                            (let ()
                                              (declare (not safe))
                                              (_%syntax-local-value/context134802%_
                                               _%id139944%_))))
                                       (declare (not safe))
                                       (gerbil/core/contract~ClassMeta#!class-precedence-list
                                        __tmp163290))))
                             'struct:
                             (lambda (_%id139947%_)
                               (let ((__obj160886
                                      (let ()
                                        (declare (not safe))
                                        (_%syntax-local-value/context134802%_
                                         _%id139947%_))))
                                 (if (##structure-direct-instance-of?
                                      __obj160886
                                      'gerbil/core#class-type-info::t)
                                     (##unchecked-structure-ref
                                      __obj160886
                                      '10
                                      '#f
                                      '#f)
                                     (class-slot-ref
                                      gerbil/core/mop~MOP-2#class-type-info::t
                                      __obj160886
                                      'struct?))))
                             'eq:
                             gx#free-identifier=?
                             'get-name:
                             gx#stx-e)))
                       (begin
                         (let ((_g163289_
                                (if (##values? _g163288_)
                                    (##values-length _g163288_)
                                    1)))
                           (if (not (##fx= _g163289_ 2))
                               (error "Context expects 2 values" _g163289_)))
                         (let ((_%precedence139950%_
                                (##values-ref _g163288_ 0))
                               (_%base-struct139952%_
                                (##values-ref _g163288_ 1)))
                           (c4-compute-class-slots
                            _%precedence139950%_
                            _%slots139940%_
                            (lambda (_%id139954%_)
                              (let ((__obj160887
                                     (let ()
                                       (declare (not safe))
                                       (_%syntax-local-value/context134802%_
                                        _%id139954%_))))
                                (if (##structure-direct-instance-of?
                                     __obj160887
                                     'gerbil/core#class-type-info::t)
                                    (##unchecked-structure-ref
                                     __obj160887
                                     '7
                                     '#f
                                     '#f)
                                    (class-slot-ref
                                     gerbil/core/mop~MOP-2#class-type-info::t
                                     __obj160887
                                     'slots))))
                            (lambda (_%layout139957%_ _%offsets139959%_)
                              (cdr _%layout139957%_))))))))
                  (_%wrap134804%_
                   (lambda (_%e-stx139937%_)
                     (gx#stx-wrap-source
                      _%e-stx139937%_
                      (gx#stx-source _%stx134784%_))))
                  (_%generate-defclass134805%_
                   (lambda (_%id134955%_
                            _%declared-supers134957%_
                            _%slots134958%_
                            _%body134959%_)
                     (letrec ((_%make-id134961%_
                               (lambda _%args139934%_
                                 (apply gx#stx-identifier
                                        _%id134955%_
                                        _%args139934%_))))
                       (gx#check-duplicate-identifiers
                        (map _%slot-name134791%_ _%slots134958%_)
                        _%stx134784%_)
                       (let ()
                         (declare (not safe))
                         (|gerbil/core/contract~Interface[1]#check-signature-spec!__%|
                          '#f
                          absent-value
                          '#f
                          _%stx134784%_
                          _%slots134958%_))
                       (let ()
                         (declare (not safe))
                         (_%check-typedef-body!134790%_ _%body134959%_))
                       (let* ((_%super-ref135043%_
                               (let* ((_%__stx159761159763%_ _%mode134787%_)
                                      (_%$%g134965134980%_
                                       (lambda ()
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx159761159763%_))))
                                 (let ((_%__kont159764159765%_
                                        (lambda (_%$%g134967135022%_)
                                          (cons _%$%g134967135022%_ '())))
                                       (_%__kont159766159767%_
                                        (lambda () _%declared-supers134957%_)))
                                   (if (gx#stx-pair? _%__stx159761159763%_)
                                       (let ((_%$%e134968134998%_
                                              (gx#syntax-e
                                               _%__stx159761159763%_)))
                                         (let ((_%$%tl134970135005%_
                                                (##cdr _%$%e134968134998%_))
                                               (_%$%hd134969135002%_
                                                (##car _%$%e134968134998%_)))
                                           (if (gx#stx-datum?
                                                _%$%hd134969135002%_)
                                               (let ((_%$%e134971135008%_
                                                      (gx#stx-e
                                                       _%$%hd134969135002%_)))
                                                 (if (equal? _%$%e134971135008%_
                                                             'instance:)
                                                     (if (gx#stx-pair?
                                                          _%$%tl134970135005%_)
                                                         (let ((_%$%e134972135012%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl134970135005%_)))
                   (let ((_%$%tl134974135019%_ (##cdr _%$%e134972135012%_))
                         (_%$%hd134973135016%_ (##car _%$%e134972135012%_)))
                     (if (gx#stx-null? _%$%tl134974135019%_)
                         (_%__kont159764159765%_ _%$%hd134973135016%_)
                         (_%__kont159766159767%_))))
                 (_%__kont159766159767%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont159766159767%_)))
                                               (_%__kont159766159767%_))))
                                       (_%__kont159766159767%_)))))
                              (_g163291_
                               (let ()
                                 (declare (not safe))
                                 (_%collect-slots134799%_
                                  _%id134955%_
                                  _%slots134958%_
                                  _%declared-supers134957%_))))
                         (begin
                           #!void
                           (let ((_%mixin-slots135046%_
                                  (##values-ref _g163291_ 0))
                                 (_%slot-type-table135048%_
                                  (##values-ref _g163291_ 1))
                                 (_%slot-contract-table135049%_
                                  (##values-ref _g163291_ 2))
                                 (_%guards135050%_ (##values-ref _g163291_ 3)))
                             (let* ((_%slot-default-table135052%_
                                     (let ()
                                       (declare (not safe))
                                       (_%get-slot-defaults134801%_
                                        _%slots134958%_
                                        _%mixin-slots135046%_
                                        _%declared-supers134957%_)))
                                    (_%ordered-slots135055%_
                                     (let ((__tmp163292
                                            (map _%slot-name134791%_
                                                 _%slots134958%_)))
                                       (declare (not safe))
                                       (_%order-slots134803%_
                                        __tmp163292
                                        _%super-ref135043%_)))
                                    (_%slots135060%_
                                     (map _%slot-name134791%_ _%slots134958%_))
                                    (_%mixin-slots135066%_
                                     (filter (lambda (_%slot135063%_)
                                               (not (memq _%slot135063%_
                                                          _%slots135060%_)))
                                             _%mixin-slots135046%_))
                                    (_%name135069%_ (gx#stx-e _%id134955%_))
                                    (_%super135072%_
                                     (map gx#syntax-local-value
                                          _%super-ref135043%_))
                                    (_%struct?135075%_
                                     (gx#stx-e
                                      (gx#stx-getq 'struct: _%body134959%_)))
                                    (_%$%g135078135086%_
                                     (lambda (_%$%g135079135082%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g135079135082%_)))
                                    (_%$%g135077139930%_
                                     (lambda (_%$%g135079135090%_)
                                       (let* ((_%$%g135114135122%_
                                               (lambda (_%$%g135115135118%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135115135118%_)))
                                              (_%$%g135113139926%_
                                               (lambda (_%$%g135115135126%_)
                                                 (let* ((_%$%g135142135150%_
                                                         (lambda (_%$%g135143135146%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g135143135146%_)))
                                                        (_%$%g135141139922%_
                                                         (lambda (_%$%g135143135154%_)
                                                           (let* ((_%$%g135170135178%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g135171135174%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g135171135174%_)))
                          (_%$%g135169139918%_
                           (lambda (_%$%g135171135182%_)
                             (let* ((_%$%g135198135206%_
                                     (lambda (_%$%g135199135202%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g135199135202%_)))
                                    (_%$%g135197139914%_
                                     (lambda (_%$%g135199135210%_)
                                       (let* ((_%$%g135226135243%_
                                               (lambda (_%$%g135227135239%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135227135239%_)))
                                              (_%$%g135225139910%_
                                               (lambda (_%$%g135227135247%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135227135247%_)
                                                     (let ((_g163293_
                                                            (gx#syntax-split-splice
                                                             _%$%g135227135247%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163294_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163293_)
                            (##values-length _g163293_)
                            1)))
                   (if (not (##fx= _g163294_ 2))
                       (error "Context expects 2 values" _g163294_)))
                 (let ((_%$%target135229135250%_ (##values-ref _g163293_ 0))
                       (_%$%tl135231135253%_ (##values-ref _g163293_ 1)))
                   (if (gx#stx-null? _%$%tl135231135253%_)
                       (letrec ((_%$%loop135232135256%_
                                 (lambda (_%$%hd135230135260%_
                                          _%$%slot135236135263%_)
                                   (if (gx#stx-pair? _%$%hd135230135260%_)
                                       (let ((_%$%e135233135265%_
                                              (gx#syntax-e
                                               _%$%hd135230135260%_)))
                                         (let ((_%$%lp-hd135234135269%_
                                                (##car _%$%e135233135265%_))
                                               (_%$%lp-tl135235135272%_
                                                (##cdr _%$%e135233135265%_)))
                                           (let ((__tmp163295
                                                  (cons _%$%lp-hd135234135269%_
                                                        _%$%slot135236135263%_)))
                                             (declare (not safe))
                                             (_%$%loop135232135256%_
                                              _%$%lp-tl135235135272%_
                                              __tmp163295))))
                                       (let* ((_%$%slot135237135275%_
                                               (reverse _%$%slot135236135263%_))
                                              (_%$%g135295135312%_
                                               (lambda (_%$%g135296135308%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135296135308%_)))
                                              (_%$%g135294139906%_
                                               (lambda (_%$%g135296135316%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135296135316%_)
                                                     (let ((_g163296_
                                                            (gx#syntax-split-splice
                                                             _%$%g135296135316%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163297_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163296_)
                            (##values-length _g163296_)
                            1)))
                   (if (not (##fx= _g163297_ 2))
                       (error "Context expects 2 values" _g163297_)))
                 (let ((_%$%target135298135319%_ (##values-ref _g163296_ 0))
                       (_%$%tl135300135322%_ (##values-ref _g163296_ 1)))
                   (if (gx#stx-null? _%$%tl135300135322%_)
                       (letrec ((_%$%loop135301135325%_
                                 (lambda (_%$%hd135299135329%_
                                          _%$%ordered-slot135305135332%_)
                                   (if (gx#stx-pair? _%$%hd135299135329%_)
                                       (let ((_%$%e135302135334%_
                                              (gx#syntax-e
                                               _%$%hd135299135329%_)))
                                         (let ((_%$%lp-hd135303135338%_
                                                (##car _%$%e135302135334%_))
                                               (_%$%lp-tl135304135341%_
                                                (##cdr _%$%e135302135334%_)))
                                           (let ((__tmp163298
                                                  (cons _%$%lp-hd135303135338%_
                                                        _%$%ordered-slot135305135332%_)))
                                             (declare (not safe))
                                             (_%$%loop135301135325%_
                                              _%$%lp-tl135304135341%_
                                              __tmp163298))))
                                       (let* ((_%$%ordered-slot135306135344%_
                                               (reverse _%$%ordered-slot135305135332%_))
                                              (_%$%g135364135381%_
                                               (lambda (_%$%g135365135377%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135365135377%_)))
                                              (_%$%g135363139897%_
                                               (lambda (_%$%g135365135385%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135365135385%_)
                                                     (let ((_g163299_
                                                            (gx#syntax-split-splice
                                                             _%$%g135365135385%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163300_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163299_)
                            (##values-length _g163299_)
                            1)))
                   (if (not (##fx= _g163300_ 2))
                       (error "Context expects 2 values" _g163300_)))
                 (let ((_%$%target135367135388%_ (##values-ref _g163299_ 0))
                       (_%$%tl135369135391%_ (##values-ref _g163299_ 1)))
                   (if (gx#stx-null? _%$%tl135369135391%_)
                       (letrec ((_%$%loop135370135394%_
                                 (lambda (_%$%hd135368135398%_
                                          _%$%getf135374135401%_)
                                   (if (gx#stx-pair? _%$%hd135368135398%_)
                                       (let ((_%$%e135371135403%_
                                              (gx#syntax-e
                                               _%$%hd135368135398%_)))
                                         (let ((_%$%lp-hd135372135407%_
                                                (##car _%$%e135371135403%_))
                                               (_%$%lp-tl135373135410%_
                                                (##cdr _%$%e135371135403%_)))
                                           (let ((__tmp163301
                                                  (cons _%$%lp-hd135372135407%_
                                                        _%$%getf135374135401%_)))
                                             (declare (not safe))
                                             (_%$%loop135370135394%_
                                              _%$%lp-tl135373135410%_
                                              __tmp163301))))
                                       (let* ((_%$%getf135375135413%_
                                               (reverse _%$%getf135374135401%_))
                                              (_%$%g135433135450%_
                                               (lambda (_%$%g135434135446%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135434135446%_)))
                                              (_%$%g135432139888%_
                                               (lambda (_%$%g135434135454%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135434135454%_)
                                                     (let ((_g163302_
                                                            (gx#syntax-split-splice
                                                             _%$%g135434135454%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163303_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163302_)
                            (##values-length _g163302_)
                            1)))
                   (if (not (##fx= _g163303_ 2))
                       (error "Context expects 2 values" _g163303_)))
                 (let ((_%$%target135436135457%_ (##values-ref _g163302_ 0))
                       (_%$%tl135438135460%_ (##values-ref _g163302_ 1)))
                   (if (gx#stx-null? _%$%tl135438135460%_)
                       (letrec ((_%$%loop135439135463%_
                                 (lambda (_%$%hd135437135467%_
                                          _%$%setf135443135470%_)
                                   (if (gx#stx-pair? _%$%hd135437135467%_)
                                       (let ((_%$%e135440135472%_
                                              (gx#syntax-e
                                               _%$%hd135437135467%_)))
                                         (let ((_%$%lp-hd135441135476%_
                                                (##car _%$%e135440135472%_))
                                               (_%$%lp-tl135442135479%_
                                                (##cdr _%$%e135440135472%_)))
                                           (let ((__tmp163304
                                                  (cons _%$%lp-hd135441135476%_
                                                        _%$%setf135443135470%_)))
                                             (declare (not safe))
                                             (_%$%loop135439135463%_
                                              _%$%lp-tl135442135479%_
                                              __tmp163304))))
                                       (let* ((_%$%setf135444135482%_
                                               (reverse _%$%setf135443135470%_))
                                              (_%$%g135502135519%_
                                               (lambda (_%$%g135503135515%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135503135515%_)))
                                              (_%$%g135501139879%_
                                               (lambda (_%$%g135503135523%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135503135523%_)
                                                     (let ((_g163305_
                                                            (gx#syntax-split-splice
                                                             _%$%g135503135523%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163306_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163305_)
                            (##values-length _g163305_)
                            1)))
                   (if (not (##fx= _g163306_ 2))
                       (error "Context expects 2 values" _g163306_)))
                 (let ((_%$%target135505135526%_ (##values-ref _g163305_ 0))
                       (_%$%tl135507135529%_ (##values-ref _g163305_ 1)))
                   (if (gx#stx-null? _%$%tl135507135529%_)
                       (letrec ((_%$%loop135508135532%_
                                 (lambda (_%$%hd135506135536%_
                                          _%$%rawsetf135512135539%_)
                                   (if (gx#stx-pair? _%$%hd135506135536%_)
                                       (let ((_%$%e135509135541%_
                                              (gx#syntax-e
                                               _%$%hd135506135536%_)))
                                         (let ((_%$%lp-hd135510135545%_
                                                (##car _%$%e135509135541%_))
                                               (_%$%lp-tl135511135548%_
                                                (##cdr _%$%e135509135541%_)))
                                           (let ((__tmp163307
                                                  (cons _%$%lp-hd135510135545%_
                                                        _%$%rawsetf135512135539%_)))
                                             (declare (not safe))
                                             (_%$%loop135508135532%_
                                              _%$%lp-tl135511135548%_
                                              __tmp163307))))
                                       (let* ((_%$%rawsetf135513135551%_
                                               (reverse _%$%rawsetf135512135539%_))
                                              (_%$%g135571135588%_
                                               (lambda (_%$%g135572135584%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135572135584%_)))
                                              (_%$%g135570139875%_
                                               (lambda (_%$%g135572135592%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135572135592%_)
                                                     (let ((_g163308_
                                                            (gx#syntax-split-splice
                                                             _%$%g135572135592%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163309_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163308_)
                            (##values-length _g163308_)
                            1)))
                   (if (not (##fx= _g163309_ 2))
                       (error "Context expects 2 values" _g163309_)))
                 (let ((_%$%target135574135595%_ (##values-ref _g163308_ 0))
                       (_%$%tl135576135598%_ (##values-ref _g163308_ 1)))
                   (if (gx#stx-null? _%$%tl135576135598%_)
                       (letrec ((_%$%loop135577135601%_
                                 (lambda (_%$%hd135575135605%_
                                          _%$%mixin-slot135581135608%_)
                                   (if (gx#stx-pair? _%$%hd135575135605%_)
                                       (let ((_%$%e135578135610%_
                                              (gx#syntax-e
                                               _%$%hd135575135605%_)))
                                         (let ((_%$%lp-hd135579135614%_
                                                (##car _%$%e135578135610%_))
                                               (_%$%lp-tl135580135617%_
                                                (##cdr _%$%e135578135610%_)))
                                           (let ((__tmp163310
                                                  (cons _%$%lp-hd135579135614%_
                                                        _%$%mixin-slot135581135608%_)))
                                             (declare (not safe))
                                             (_%$%loop135577135601%_
                                              _%$%lp-tl135580135617%_
                                              __tmp163310))))
                                       (let* ((_%$%mixin-slot135582135620%_
                                               (reverse _%$%mixin-slot135581135608%_))
                                              (_%$%g135640135657%_
                                               (lambda (_%$%g135641135653%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135641135653%_)))
                                              (_%$%g135639139866%_
                                               (lambda (_%$%g135641135661%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135641135661%_)
                                                     (let ((_g163311_
                                                            (gx#syntax-split-splice
                                                             _%$%g135641135661%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163312_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163311_)
                            (##values-length _g163311_)
                            1)))
                   (if (not (##fx= _g163312_ 2))
                       (error "Context expects 2 values" _g163312_)))
                 (let ((_%$%target135643135664%_ (##values-ref _g163311_ 0))
                       (_%$%tl135645135667%_ (##values-ref _g163311_ 1)))
                   (if (gx#stx-null? _%$%tl135645135667%_)
                       (letrec ((_%$%loop135646135670%_
                                 (lambda (_%$%hd135644135674%_
                                          _%$%mixin-getf135650135677%_)
                                   (if (gx#stx-pair? _%$%hd135644135674%_)
                                       (let ((_%$%e135647135679%_
                                              (gx#syntax-e
                                               _%$%hd135644135674%_)))
                                         (let ((_%$%lp-hd135648135683%_
                                                (##car _%$%e135647135679%_))
                                               (_%$%lp-tl135649135686%_
                                                (##cdr _%$%e135647135679%_)))
                                           (let ((__tmp163313
                                                  (cons _%$%lp-hd135648135683%_
                                                        _%$%mixin-getf135650135677%_)))
                                             (declare (not safe))
                                             (_%$%loop135646135670%_
                                              _%$%lp-tl135649135686%_
                                              __tmp163313))))
                                       (let* ((_%$%mixin-getf135651135689%_
                                               (reverse _%$%mixin-getf135650135677%_))
                                              (_%$%g135709135726%_
                                               (lambda (_%$%g135710135722%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135710135722%_)))
                                              (_%$%g135708139857%_
                                               (lambda (_%$%g135710135730%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135710135730%_)
                                                     (let ((_g163314_
                                                            (gx#syntax-split-splice
                                                             _%$%g135710135730%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163315_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163314_)
                            (##values-length _g163314_)
                            1)))
                   (if (not (##fx= _g163315_ 2))
                       (error "Context expects 2 values" _g163315_)))
                 (let ((_%$%target135712135733%_ (##values-ref _g163314_ 0))
                       (_%$%tl135714135736%_ (##values-ref _g163314_ 1)))
                   (if (gx#stx-null? _%$%tl135714135736%_)
                       (letrec ((_%$%loop135715135739%_
                                 (lambda (_%$%hd135713135743%_
                                          _%$%mixin-setf135719135746%_)
                                   (if (gx#stx-pair? _%$%hd135713135743%_)
                                       (let ((_%$%e135716135748%_
                                              (gx#syntax-e
                                               _%$%hd135713135743%_)))
                                         (let ((_%$%lp-hd135717135752%_
                                                (##car _%$%e135716135748%_))
                                               (_%$%lp-tl135718135755%_
                                                (##cdr _%$%e135716135748%_)))
                                           (let ((__tmp163316
                                                  (cons _%$%lp-hd135717135752%_
                                                        _%$%mixin-setf135719135746%_)))
                                             (declare (not safe))
                                             (_%$%loop135715135739%_
                                              _%$%lp-tl135718135755%_
                                              __tmp163316))))
                                       (let* ((_%$%mixin-setf135720135758%_
                                               (reverse _%$%mixin-setf135719135746%_))
                                              (_%$%g135778135795%_
                                               (lambda (_%$%g135779135791%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135779135791%_)))
                                              (_%$%g135777139848%_
                                               (lambda (_%$%g135779135799%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135779135799%_)
                                                     (let ((_g163317_
                                                            (gx#syntax-split-splice
                                                             _%$%g135779135799%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163318_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163317_)
                            (##values-length _g163317_)
                            1)))
                   (if (not (##fx= _g163318_ 2))
                       (error "Context expects 2 values" _g163318_)))
                 (let ((_%$%target135781135802%_ (##values-ref _g163317_ 0))
                       (_%$%tl135783135805%_ (##values-ref _g163317_ 1)))
                   (if (gx#stx-null? _%$%tl135783135805%_)
                       (letrec ((_%$%loop135784135808%_
                                 (lambda (_%$%hd135782135812%_
                                          _%$%mixin-rawsetf135788135815%_)
                                   (if (gx#stx-pair? _%$%hd135782135812%_)
                                       (let ((_%$%e135785135817%_
                                              (gx#syntax-e
                                               _%$%hd135782135812%_)))
                                         (let ((_%$%lp-hd135786135821%_
                                                (##car _%$%e135785135817%_))
                                               (_%$%lp-tl135787135824%_
                                                (##cdr _%$%e135785135817%_)))
                                           (let ((__tmp163319
                                                  (cons _%$%lp-hd135786135821%_
                                                        _%$%mixin-rawsetf135788135815%_)))
                                             (declare (not safe))
                                             (_%$%loop135784135808%_
                                              _%$%lp-tl135787135824%_
                                              __tmp163319))))
                                       (let* ((_%$%mixin-rawsetf135789135827%_
                                               (reverse _%$%mixin-rawsetf135788135815%_))
                                              (_%$%g135847135864%_
                                               (lambda (_%$%g135848135860%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135848135860%_)))
                                              (_%$%g135846139831%_
                                               (lambda (_%$%g135848135868%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135848135868%_)
                                                     (let ((_g163320_
                                                            (gx#syntax-split-splice
                                                             _%$%g135848135868%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163321_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163320_)
                            (##values-length _g163320_)
                            1)))
                   (if (not (##fx= _g163321_ 2))
                       (error "Context expects 2 values" _g163321_)))
                 (let ((_%$%target135850135871%_ (##values-ref _g163320_ 0))
                       (_%$%tl135852135874%_ (##values-ref _g163320_ 1)))
                   (if (gx#stx-null? _%$%tl135852135874%_)
                       (letrec ((_%$%loop135853135877%_
                                 (lambda (_%$%hd135851135881%_
                                          _%$%ugetf135857135884%_)
                                   (if (gx#stx-pair? _%$%hd135851135881%_)
                                       (let ((_%$%e135854135886%_
                                              (gx#syntax-e
                                               _%$%hd135851135881%_)))
                                         (let ((_%$%lp-hd135855135890%_
                                                (##car _%$%e135854135886%_))
                                               (_%$%lp-tl135856135893%_
                                                (##cdr _%$%e135854135886%_)))
                                           (let ((__tmp163322
                                                  (cons _%$%lp-hd135855135890%_
                                                        _%$%ugetf135857135884%_)))
                                             (declare (not safe))
                                             (_%$%loop135853135877%_
                                              _%$%lp-tl135856135893%_
                                              __tmp163322))))
                                       (let* ((_%$%ugetf135858135896%_
                                               (reverse _%$%ugetf135857135884%_))
                                              (_%$%g135916135933%_
                                               (lambda (_%$%g135917135929%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135917135929%_)))
                                              (_%$%g135915139814%_
                                               (lambda (_%$%g135917135937%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135917135937%_)
                                                     (let ((_g163323_
                                                            (gx#syntax-split-splice
                                                             _%$%g135917135937%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163324_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163323_)
                            (##values-length _g163323_)
                            1)))
                   (if (not (##fx= _g163324_ 2))
                       (error "Context expects 2 values" _g163324_)))
                 (let ((_%$%target135919135940%_ (##values-ref _g163323_ 0))
                       (_%$%tl135921135943%_ (##values-ref _g163323_ 1)))
                   (if (gx#stx-null? _%$%tl135921135943%_)
                       (letrec ((_%$%loop135922135946%_
                                 (lambda (_%$%hd135920135950%_
                                          _%$%usetf135926135953%_)
                                   (if (gx#stx-pair? _%$%hd135920135950%_)
                                       (let ((_%$%e135923135955%_
                                              (gx#syntax-e
                                               _%$%hd135920135950%_)))
                                         (let ((_%$%lp-hd135924135959%_
                                                (##car _%$%e135923135955%_))
                                               (_%$%lp-tl135925135962%_
                                                (##cdr _%$%e135923135955%_)))
                                           (let ((__tmp163325
                                                  (cons _%$%lp-hd135924135959%_
                                                        _%$%usetf135926135953%_)))
                                             (declare (not safe))
                                             (_%$%loop135922135946%_
                                              _%$%lp-tl135925135962%_
                                              __tmp163325))))
                                       (let* ((_%$%usetf135927135965%_
                                               (reverse _%$%usetf135926135953%_))
                                              (_%$%g135985136002%_
                                               (lambda (_%$%g135986135998%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135986135998%_)))
                                              (_%$%g135984139797%_
                                               (lambda (_%$%g135986136006%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135986136006%_)
                                                     (let ((_g163326_
                                                            (gx#syntax-split-splice
                                                             _%$%g135986136006%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163327_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163326_)
                            (##values-length _g163326_)
                            1)))
                   (if (not (##fx= _g163327_ 2))
                       (error "Context expects 2 values" _g163327_)))
                 (let ((_%$%target135988136009%_ (##values-ref _g163326_ 0))
                       (_%$%tl135990136012%_ (##values-ref _g163326_ 1)))
                   (if (gx#stx-null? _%$%tl135990136012%_)
                       (letrec ((_%$%loop135991136015%_
                                 (lambda (_%$%hd135989136019%_
                                          _%$%mixin-ugetf135995136022%_)
                                   (if (gx#stx-pair? _%$%hd135989136019%_)
                                       (let ((_%$%e135992136024%_
                                              (gx#syntax-e
                                               _%$%hd135989136019%_)))
                                         (let ((_%$%lp-hd135993136028%_
                                                (##car _%$%e135992136024%_))
                                               (_%$%lp-tl135994136031%_
                                                (##cdr _%$%e135992136024%_)))
                                           (let ((__tmp163328
                                                  (cons _%$%lp-hd135993136028%_
                                                        _%$%mixin-ugetf135995136022%_)))
                                             (declare (not safe))
                                             (_%$%loop135991136015%_
                                              _%$%lp-tl135994136031%_
                                              __tmp163328))))
                                       (let* ((_%$%mixin-ugetf135996136034%_
                                               (reverse _%$%mixin-ugetf135995136022%_))
                                              (_%$%g136054136071%_
                                               (lambda (_%$%g136055136067%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g136055136067%_)))
                                              (_%$%g136053139780%_
                                               (lambda (_%$%g136055136075%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g136055136075%_)
                                                     (let ((_g163329_
                                                            (gx#syntax-split-splice
                                                             _%$%g136055136075%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163330_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163329_)
                            (##values-length _g163329_)
                            1)))
                   (if (not (##fx= _g163330_ 2))
                       (error "Context expects 2 values" _g163330_)))
                 (let ((_%$%target136057136078%_ (##values-ref _g163329_ 0))
                       (_%$%tl136059136081%_ (##values-ref _g163329_ 1)))
                   (if (gx#stx-null? _%$%tl136059136081%_)
                       (letrec ((_%$%loop136060136084%_
                                 (lambda (_%$%hd136058136088%_
                                          _%$%mixin-usetf136064136091%_)
                                   (if (gx#stx-pair? _%$%hd136058136088%_)
                                       (let ((_%$%e136061136093%_
                                              (gx#syntax-e
                                               _%$%hd136058136088%_)))
                                         (let ((_%$%lp-hd136062136097%_
                                                (##car _%$%e136061136093%_))
                                               (_%$%lp-tl136063136100%_
                                                (##cdr _%$%e136061136093%_)))
                                           (let ((__tmp163331
                                                  (cons _%$%lp-hd136062136097%_
                                                        _%$%mixin-usetf136064136091%_)))
                                             (declare (not safe))
                                             (_%$%loop136060136084%_
                                              _%$%lp-tl136063136100%_
                                              __tmp163331))))
                                       (let* ((_%$%mixin-usetf136065136103%_
                                               (reverse _%$%mixin-usetf136064136091%_))
                                              (_%type-slots136268%_
                                               (if (gx#stx-null?
                                                    _%slots135060%_)
                                                   '()
                                                   (cons 'slots:
                                                         (cons (map (lambda (_%slot136127%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%getf136129%_
                                     _%setf136130%_
                                     _%rawsetf136131%_)
                              (let* ((_%$%g136133136156%_
                                      (lambda (_%$%g136134136152%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g136134136152%_)))
                                     (_%$%g136132136232%_
                                      (lambda (_%$%g136134136160%_)
                                        (if (gx#stx-pair? _%$%g136134136160%_)
                                            (let ((_%$%e136139136163%_
                                                   (gx#syntax-e
                                                    _%$%g136134136160%_)))
                                              (let ((_%$%hd136140136167%_
                                                     (##car _%$%e136139136163%_))
                                                    (_%$%tl136141136170%_
                                                     (##cdr _%$%e136139136163%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl136141136170%_)
                                                    (let ((_%$%e136142136173%_
                                                           (gx#syntax-e
                                                            _%$%tl136141136170%_)))
                                                      (let ((_%$%hd136143136177%_
                                                             (##car _%$%e136142136173%_))
                                                            (_%$%tl136144136180%_
                                                             (##cdr _%$%e136142136173%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl136144136180%_)
                                                            (let ((_%$%e136145136183%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl136144136180%_)))
                      (let ((_%$%hd136146136187%_ (##car _%$%e136145136183%_))
                            (_%$%tl136147136190%_ (##cdr _%$%e136145136183%_)))
                        (if (gx#stx-pair? _%$%tl136147136190%_)
                            (let ((_%$%e136148136193%_
                                   (gx#syntax-e _%$%tl136147136190%_)))
                              (let ((_%$%hd136149136197%_
                                     (##car _%$%e136148136193%_))
                                    (_%$%tl136150136200%_
                                     (##cdr _%$%e136148136193%_)))
                                (if (gx#stx-null? _%$%tl136150136200%_)
                                    (if (hash-get
                                         _%slot-contract-table135049%_
                                         (gx#stx-e _%$%hd136140136167%_))
                                        (cons _%$%hd136140136167%_
                                              (cons _%$%hd136143136177%_
                                                    (cons _%$%hd136149136197%_
                                                          '())))
                                        (cons _%$%hd136140136167%_
                                              (cons _%$%hd136143136177%_
                                                    (cons _%$%hd136146136187%_
                                                          '()))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g136133136156%_
                                       _%$%g136134136160%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g136133136156%_ _%$%g136134136160%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g136133136156%_ _%$%g136134136160%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g136133136156%_
                                                       _%$%g136134136160%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g136133136156%_
                                               _%$%g136134136160%_)))))
                                     (__tmp163332
                                      (list _%slot136127%_
                                            _%getf136129%_
                                            _%setf136130%_
                                            _%rawsetf136131%_)))
                                (declare (not safe))
                                (_%$%g136132136232%_ __tmp163332)))
                            (foldr (lambda (_%$%g136235136238%_
                                            _%$%g136236136241%_)
                                     (cons _%$%g136235136238%_
                                           _%$%g136236136241%_))
                                   '()
                                   _%$%slot135237135275%_)
                            (foldr (lambda (_%$%g136243136246%_
                                            _%$%g136244136249%_)
                                     (cons _%$%g136243136246%_
                                           _%$%g136244136249%_))
                                   '()
                                   _%$%getf135375135413%_)
                            (foldr (lambda (_%$%g136251136254%_
                                            _%$%g136252136257%_)
                                     (cons _%$%g136251136254%_
                                           _%$%g136252136257%_))
                                   '()
                                   _%$%setf135444135482%_)
                            (foldr (lambda (_%$%g136259136262%_
                                            _%$%g136260136265%_)
                                     (cons _%$%g136259136262%_
                                           _%$%g136260136265%_))
                                   '()
                                   _%$%rawsetf135513135551%_))
                       '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-mixin-slots136415%_
                                               (if (gx#stx-null?
                                                    _%mixin-slots135066%_)
                                                   '()
                                                   (cons 'mixin:
                                                         (cons (map (lambda (_%slot136275%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%getf136277%_
                                     _%setf136278%_
                                     _%rawsetf136279%_)
                              (let* ((_%$%g136281136304%_
                                      (lambda (_%$%g136282136300%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g136282136300%_)))
                                     (_%$%g136280136379%_
                                      (lambda (_%$%g136282136308%_)
                                        (if (gx#stx-pair? _%$%g136282136308%_)
                                            (let ((_%$%e136287136311%_
                                                   (gx#syntax-e
                                                    _%$%g136282136308%_)))
                                              (let ((_%$%hd136288136315%_
                                                     (##car _%$%e136287136311%_))
                                                    (_%$%tl136289136318%_
                                                     (##cdr _%$%e136287136311%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl136289136318%_)
                                                    (let ((_%$%e136290136321%_
                                                           (gx#syntax-e
                                                            _%$%tl136289136318%_)))
                                                      (let ((_%$%hd136291136325%_
                                                             (##car _%$%e136290136321%_))
                                                            (_%$%tl136292136328%_
                                                             (##cdr _%$%e136290136321%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl136292136328%_)
                                                            (let ((_%$%e136293136331%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl136292136328%_)))
                      (let ((_%$%hd136294136335%_ (##car _%$%e136293136331%_))
                            (_%$%tl136295136338%_ (##cdr _%$%e136293136331%_)))
                        (if (gx#stx-pair? _%$%tl136295136338%_)
                            (let ((_%$%e136296136341%_
                                   (gx#syntax-e _%$%tl136295136338%_)))
                              (let ((_%$%hd136297136345%_
                                     (##car _%$%e136296136341%_))
                                    (_%$%tl136298136348%_
                                     (##cdr _%$%e136296136341%_)))
                                (if (gx#stx-null? _%$%tl136298136348%_)
                                    (if (hash-get
                                         _%slot-contract-table135049%_
                                         (gx#stx-e _%$%hd136288136315%_))
                                        (cons _%$%hd136288136315%_
                                              (cons _%$%hd136291136325%_
                                                    (cons _%$%hd136297136345%_
                                                          '())))
                                        (cons _%$%hd136288136315%_
                                              (cons _%$%hd136291136325%_
                                                    (cons _%$%hd136294136335%_
                                                          '()))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g136281136304%_
                                       _%$%g136282136308%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g136281136304%_ _%$%g136282136308%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g136281136304%_ _%$%g136282136308%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g136281136304%_
                                                       _%$%g136282136308%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g136281136304%_
                                               _%$%g136282136308%_)))))
                                     (__tmp163333
                                      (list _%slot136275%_
                                            _%getf136277%_
                                            _%setf136278%_
                                            _%rawsetf136279%_)))
                                (declare (not safe))
                                (_%$%g136280136379%_ __tmp163333)))
                            (foldr (lambda (_%$%g136382136385%_
                                            _%$%g136383136388%_)
                                     (cons _%$%g136382136385%_
                                           _%$%g136383136388%_))
                                   '()
                                   _%$%mixin-slot135582135620%_)
                            (foldr (lambda (_%$%g136390136393%_
                                            _%$%g136391136396%_)
                                     (cons _%$%g136390136393%_
                                           _%$%g136391136396%_))
                                   '()
                                   _%$%mixin-getf135651135689%_)
                            (foldr (lambda (_%$%g136398136401%_
                                            _%$%g136399136404%_)
                                     (cons _%$%g136398136401%_
                                           _%$%g136399136404%_))
                                   '()
                                   _%$%mixin-setf135720135758%_)
                            (foldr (lambda (_%$%g136406136409%_
                                            _%$%g136407136412%_)
                                     (cons _%$%g136406136409%_
                                           _%$%g136407136412%_))
                                   '()
                                   _%$%mixin-rawsetf135789135827%_))
                       '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-name136422%_
                                               (cons 'name:
                                                     (cons (let ((_%$e136418%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#stx-getq 'name: _%body134959%_)))
                     (if _%$e136418%_ _%$e136418%_ _%id134955%_))
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-id136429%_
                                               (cons 'id:
                                                     (cons (let ((_%$e136425%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#stx-getq 'id: _%body134959%_)))
                     (if _%$e136425%_
                         _%$e136425%_
                         (let ()
                           (declare (not safe))
                           (|gerbil/core/mop~MOP-1[1]#make-class-type-id|
                            _%$%g135079135090%_))))
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-constructor136447%_
                                               (let ((_%$e136443%_
                                                      (let ((_%$%e136431136437%_
                                                             (let ((_%$e136433%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#stx-getq 'constructor: _%body134959%_)))
                       (if _%$e136433%_
                           _%$e136433%_
                           (ormap gerbil/core/mop~MOP-2#!class-type-constructor-method
                                  _%super135072%_)))))
                (if _%$%e136431136437%_
                    (let ((_%e136440%_ _%$%e136431136437%_))
                      (cons 'constructor: (cons _%e136440%_ '())))
                    '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if _%$e136443%_
                                                     _%$e136443%_
                                                     '())))
                                              (_%abstract?136450%_
                                               (gx#stx-e
                                                (gx#stx-getq
                                                 'abstract:
                                                 _%body134959%_)))
                                              (_%properties136503%_
                                               (let* ((_%properties136462%_
                                                       (let ((_%$e136453%_
                                                              (gx#stx-plist-assq
                                                               'transparent:
                                                               _%body134959%_)))
                                                         (if _%$e136453%_
                                                             (cons _%$e136453%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())
                     '())))
              (_%properties136474%_
               (let ((_%$e136465%_ (gx#stx-plist-assq 'print: _%body134959%_)))
                 (if _%$e136465%_
                     (cons _%$e136465%_ _%properties136462%_)
                     _%properties136462%_)))
              (_%properties136486%_
               (let ((_%$e136477%_ (gx#stx-plist-assq 'equal: _%body134959%_)))
                 (if _%$e136477%_
                     (cons _%$e136477%_ _%properties136474%_)
                     _%properties136474%_)))
              (_%properties136498%_
               (let ((_%$e136489%_
                      (gx#stx-plist-assq 'acyclic: _%body134959%_)))
                 (if _%$e136489%_
                     (cons _%$e136489%_ _%properties136486%_)
                     _%properties136486%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if _%abstract?136450%_
                                                     (cons '(abstract: . #t)
                                                           _%properties136498%_)
                                                     _%properties136498%_)))
                                              (_%type-properties136542%_
                                               (if (null? _%properties136503%_)
                                                   '()
                                                   (let* ((_%$%g136506136514%_
                                                           (lambda (_%$%g136507136510%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g136507136510%_)))
                                                          (_%$%g136505136538%_
                                                           (lambda (_%$%g136507136518%_)
                                                             (cons 'properties:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cons (gx#datum->syntax '#f 'quote)
                                       (cons _%$%g136507136518%_ '()))
                                 '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g136505136538%_
                                                      _%properties136503%_))))
                                              (_%metaclass136554%_
                                               (let ((_%$e136545%_
                                                      (gx#stx-getq
                                                       'metaclass:
                                                       _%body134959%_)))
                                                 (if _%$e136545%_
                                                     (if (gx#identifier?
                                                          _%$e136545%_)
                                                         _%$e136545%_
                                                         '#f)
                                                     '#f)))
                                              (_%final?136557%_
                                               (gx#stx-e
                                                (gx#stx-getq
                                                 'final:
                                                 _%body134959%_)))
                                              (_%type-struct136560%_
                                               (cons 'struct:
                                                     (cons _%struct?135075%_
                                                           '())))
                                              (_%type-final136563%_
                                               (cons 'final:
                                                     (cons _%final?136557%_
                                                           '())))
                                              (_%type-metaclass136566%_
                                               (if _%metaclass136554%_
                                                   (cons 'metaclass:
                                                         (cons _%metaclass136554%_
                                                               '()))
                                                   '()))
                                              (_%$%g136569136586%_
                                               (lambda (_%$%g136570136582%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g136570136582%_)))
                                              (_%$%g136568139776%_
                                               (lambda (_%$%g136570136590%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g136570136590%_)
                                                     (let ((_g163334_
                                                            (gx#syntax-split-splice
                                                             _%$%g136570136590%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163335_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163334_)
                            (##values-length _g163334_)
                            1)))
                   (if (not (##fx= _g163335_ 2))
                       (error "Context expects 2 values" _g163335_)))
                 (let ((_%$%target136572136593%_ (##values-ref _g163334_ 0))
                       (_%$%tl136574136596%_ (##values-ref _g163334_ 1)))
                   (if (gx#stx-null? _%$%tl136574136596%_)
                       (letrec ((_%$%loop136575136599%_
                                 (lambda (_%$%hd136573136603%_
                                          _%$%type-body136579136606%_)
                                   (if (gx#stx-pair? _%$%hd136573136603%_)
                                       (let ((_%$%e136576136608%_
                                              (gx#syntax-e
                                               _%$%hd136573136603%_)))
                                         (let ((_%$%lp-hd136577136612%_
                                                (##car _%$%e136576136608%_))
                                               (_%$%lp-tl136578136615%_
                                                (##cdr _%$%e136576136608%_)))
                                           (let ((__tmp163336
                                                  (cons _%$%lp-hd136577136612%_
                                                        _%$%type-body136579136606%_)))
                                             (declare (not safe))
                                             (_%$%loop136575136599%_
                                              _%$%lp-tl136578136615%_
                                              __tmp163336))))
                                       (let* ((_%$%type-body136580136618%_
                                               (reverse _%$%type-body136579136606%_))
                                              (_%$%g136642136650%_
                                               (lambda (_%$%g136643136646%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g136643136646%_)))
                                              (_%$%g136641139764%_
                                               (lambda (_%$%g136643136654%_)
                                                 (let* ((_%$%g136670136678%_
                                                         (lambda (_%$%g136671136674%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g136671136674%_)))
                                                        (_%$%g136669139752%_
                                                         (lambda (_%$%g136671136682%_)
                                                           (let* ((_%$%g136698136706%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g136699136702%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g136699136702%_)))
                          (_%$%g136697139681%_
                           (lambda (_%$%g136699136710%_)
                             (let* ((_%$%g136726136734%_
                                     (lambda (_%$%g136727136730%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g136727136730%_)))
                                    (_%$%g136725139646%_
                                     (lambda (_%$%g136727136738%_)
                                       (let* ((_%$%g136754136762%_
                                               (lambda (_%$%g136755136758%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g136755136758%_)))
                                              (_%$%g136753139562%_
                                               (lambda (_%$%g136755136766%_)
                                                 (let* ((_%$%g136782136790%_
                                                         (lambda (_%$%g136783136786%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g136783136786%_)))
                                                        (_%$%g136781139550%_
                                                         (lambda (_%$%g136783136794%_)
                                                           (let* ((_%$%g136810136818%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g136811136814%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g136811136814%_)))
                          (_%$%g136809139538%_
                           (lambda (_%$%g136811136822%_)
                             (let* ((_%$%g136838136846%_
                                     (lambda (_%$%g136839136842%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g136839136842%_)))
                                    (_%$%g136837139342%_
                                     (lambda (_%$%g136839136850%_)
                                       (let* ((_%$%g136866136874%_
                                               (lambda (_%$%g136867136870%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g136867136870%_)))
                                              (_%$%g136865139149%_
                                               (lambda (_%$%g136867136878%_)
                                                 (let* ((_%$%g136894136902%_
                                                         (lambda (_%$%g136895136898%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g136895136898%_)))
                                                        (_%$%g136893139042%_
                                                         (lambda (_%$%g136895136906%_)
                                                           (let* ((_%$%g136922136930%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g136923136926%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g136923136926%_)))
                          (_%$%g136921139038%_
                           (lambda (_%$%g136923136934%_)
                             (let* ((_%$%g136950136958%_
                                     (lambda (_%$%g136951136954%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g136951136954%_)))
                                    (_%$%g136949139034%_
                                     (lambda (_%$%g136951136962%_)
                                       (let* ((_%$%g136978136986%_
                                               (lambda (_%$%g136979136982%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g136979136982%_)))
                                              (_%$%g136977138999%_
                                               (lambda (_%$%g136979136990%_)
                                                 (let* ((_%$%g137006137014%_
                                                         (lambda (_%$%g137007137010%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g137007137010%_)))
                                                        (_%$%g137005138928%_
                                                         (lambda (_%$%g137007137018%_)
                                                           (let* ((_%$%g137034137042%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g137035137038%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g137035137038%_)))
                          (_%$%g137033138924%_
                           (lambda (_%$%g137035137046%_)
                             (let* ((_%$%g137062137070%_
                                     (lambda (_%$%g137063137066%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g137063137066%_)))
                                    (_%$%g137061138920%_
                                     (lambda (_%$%g137063137074%_)
                                       (let* ((_%$%g137090137098%_
                                               (lambda (_%$%g137091137094%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g137091137094%_)))
                                              (_%$%g137089138916%_
                                               (lambda (_%$%g137091137102%_)
                                                 (let* ((_%$%g137118137126%_
                                                         (lambda (_%$%g137119137122%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g137119137122%_)))
                                                        (_%$%g137117138890%_
                                                         (lambda (_%$%g137119137130%_)
                                                           (let* ((_%$%g137146137154%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g137147137150%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g137147137150%_)))
                          (_%$%g137145138864%_
                           (lambda (_%$%g137147137158%_)
                             (let* ((_%$%g137174137182%_
                                     (lambda (_%$%g137175137178%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g137175137178%_)))
                                    (_%$%g137173138838%_
                                     (lambda (_%$%g137175137186%_)
                                       (let* ((_%map-slot-usetf137212%_
                                               (lambda (_%slot137202%_
                                                        _%setf137204%_
                                                        _%rawsetf137205%_)
                                                 (cons 'cons
                                                       (cons (list 'quote
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%slot137202%_)
                     (cons (if (hash-get
                                _%slot-contract-table135049%_
                                (gx#stx-e _%slot137202%_))
                               (list 'quote-syntax
                                     (gx#stx-identifier
                                      _%rawsetf137205%_
                                      '"&"
                                      _%rawsetf137205%_))
                               (list 'quote-syntax _%setf137204%_))
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%g137215137223%_
                                               (lambda (_%$%g137216137219%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g137216137219%_)))
                                              (_%$%g137214138624%_
                                               (lambda (_%$%g137216137227%_)
                                                 (let* ((_%$%g137244137252%_
                                                         (lambda (_%$%g137245137248%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g137245137248%_)))
                                                        (_%$%g137243138620%_
                                                         (lambda (_%$%g137245137256%_)
                                                           (let* ((_%$%g137272137280%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g137273137276%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g137273137276%_)))
                          (_%$%g137271138116%_
                           (lambda (_%$%g137273137284%_)
                             (let* ((_%$%g137300137317%_
                                     (lambda (_%$%g137301137313%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g137301137313%_)))
                                    (_%$%g137299137824%_
                                     (lambda (_%$%g137301137321%_)
                                       (if (gx#stx-pair/null?
                                            _%$%g137301137321%_)
                                           (let ((_g163337_
                                                  (gx#syntax-split-splice
                                                   _%$%g137301137321%_
                                                   '0)))
                                             (begin
                                               (let ((_g163338_
                                                      (if (##values? _g163337_)
                                                          (##values-length
                                                           _g163337_)
                                                          1)))
                                                 (if (not (##fx= _g163338_ 2))
                                                     (error "Context expects 2 values"
                                                            _g163338_)))
                                               (let ((_%$%target137303137324%_
                                                      (##values-ref
                                                       _g163337_
                                                       0))
                                                     (_%$%tl137305137327%_
                                                      (##values-ref
                                                       _g163337_
                                                       1)))
                                                 (if (gx#stx-null?
                                                      _%$%tl137305137327%_)
                                                     (letrec ((_%$%loop137306137330%_
                                                               (lambda (_%$%hd137304137334%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%defsetf137310137337%_)
                         (if (gx#stx-pair? _%$%hd137304137334%_)
                             (let ((_%$%e137307137339%_
                                    (gx#syntax-e _%$%hd137304137334%_)))
                               (let ((_%$%lp-hd137308137343%_
                                      (##car _%$%e137307137339%_))
                                     (_%$%lp-tl137309137346%_
                                      (##cdr _%$%e137307137339%_)))
                                 (let ((__tmp163339
                                        (cons _%$%lp-hd137308137343%_
                                              _%$%defsetf137310137337%_)))
                                   (declare (not safe))
                                   (_%$%loop137306137330%_
                                    _%$%lp-tl137309137346%_
                                    __tmp163339))))
                             (let ((_%$%defsetf137311137349%_
                                    (reverse _%$%defsetf137310137337%_)))
                               (letrec ((_%operation137371%_
                                         (lambda (_%id137699%_
                                                  _%kind137701%_
                                                  _%slot137702%_
                                                  _%checked?137703%_
                                                  _%contract?137704%_)
                                           (let* ((_%$%g137706137733%_
                                                   (lambda (_%$%g137707137729%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g137707137729%_)))
                                                  (_%$%g137705137820%_
                                                   (lambda (_%$%g137707137737%_)
                                                     (if (gx#stx-pair?
                                                          _%$%g137707137737%_)
                                                         (let ((_%$%e137713137740%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g137707137737%_)))
                   (let ((_%$%hd137714137744%_ (##car _%$%e137713137740%_))
                         (_%$%tl137715137747%_ (##cdr _%$%e137713137740%_)))
                     (if (gx#stx-pair? _%$%tl137715137747%_)
                         (let ((_%$%e137716137750%_
                                (gx#syntax-e _%$%tl137715137747%_)))
                           (let ((_%$%hd137717137754%_
                                  (##car _%$%e137716137750%_))
                                 (_%$%tl137718137757%_
                                  (##cdr _%$%e137716137750%_)))
                             (if (gx#stx-pair? _%$%tl137718137757%_)
                                 (let ((_%$%e137719137760%_
                                        (gx#syntax-e _%$%tl137718137757%_)))
                                   (let ((_%$%hd137720137764%_
                                          (##car _%$%e137719137760%_))
                                         (_%$%tl137721137767%_
                                          (##cdr _%$%e137719137760%_)))
                                     (if (gx#stx-pair? _%$%tl137721137767%_)
                                         (let ((_%$%e137722137770%_
                                                (gx#syntax-e
                                                 _%$%tl137721137767%_)))
                                           (let ((_%$%hd137723137774%_
                                                  (##car _%$%e137722137770%_))
                                                 (_%$%tl137724137777%_
                                                  (##cdr _%$%e137722137770%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl137724137777%_)
                                                 (let ((_%$%e137725137780%_
                                                        (gx#syntax-e
                                                         _%$%tl137724137777%_)))
                                                   (let ((_%$%hd137726137784%_
                                                          (##car _%$%e137725137780%_))
                                                         (_%$%tl137727137787%_
                                                          (##cdr _%$%e137725137780%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl137727137787%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                '%#bind-runtime-properties!)
                                                               (cons (cons _%$%hd137714137744%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '())
                             (cons (cons 'type:
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'make-slot-operation)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'quote)
                         (cons _%$%hd137717137754%_ '()))
                   (cons (cons (gx#datum->syntax '#f 'declaration-type-value)
                               (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                           (cons _%$%g135079135090%_ '()))
                                     '()))
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%hd137720137764%_ '()))
                               (cons _%$%hd137723137774%_
                                     (cons _%$%hd137726137784%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '()))
                                   '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g137706137733%_ _%$%g137707137737%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g137706137733%_
                                                    _%$%g137707137737%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g137706137733%_
                                            _%$%g137707137737%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g137706137733%_
                                    _%$%g137707137737%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g137706137733%_ _%$%g137707137737%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g137706137733%_ _%$%g137707137737%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp163340
                                                   (list _%id137699%_
                                                         _%kind137701%_
                                                         _%slot137702%_
                                                         _%checked?137703%_
                                                         _%contract?137704%_)))
                                             (declare (not safe))
                                             (_%$%g137705137820%_
                                              __tmp163340))))
                                        (_%slot-operations137373%_
                                         (lambda (_%slot137680%_
                                                  _%get137682%_
                                                  _%set137683%_
                                                  _%raw137684%_
                                                  _%uget137685%_
                                                  _%uset137686%_)
                                           (let* ((_%contract?137688%_
                                                   (if (hash-get
                                                        _%slot-contract-table135049%_
                                                        (gx#stx-e
                                                         _%slot137680%_))
                                                       '#t
                                                       '#f))
                                                  (_%actual137691%_
                                                   (if _%contract?137688%_
                                                       _%raw137684%_
                                                       _%set137683%_))
                                                  (_%uactual137694%_
                                                   (if _%contract?137688%_
                                                       (gx#stx-identifier
                                                        _%raw137684%_
                                                        '"&"
                                                        _%raw137684%_)
                                                       _%uset137686%_)))
                                             (cons (let ()
                                                     (declare (not safe))
                                                     (_%operation137371%_
                                                      _%get137682%_
                                                      'accessor
                                                      _%slot137680%_
                                                      '#t
                                                      '#f))
                                                   (cons (let ()
                                                           (declare (not safe))
                                                           (_%operation137371%_
                                                            _%uget137685%_
                                                            'accessor
                                                            _%slot137680%_
                                                            '#f
                                                            '#f))
                                                         (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%operation137371%_
                          _%actual137691%_
                          'mutator
                          _%slot137680%_
                          '#t
                          '#f))
                       (cons (let ()
                               (declare (not safe))
                               (_%operation137371%_
                                _%uactual137694%_
                                'mutator
                                _%slot137680%_
                                '#f
                                '#f))
                             (if _%contract?137688%_
                                 (cons (let ()
                                         (declare (not safe))
                                         (_%operation137371%_
                                          _%set137683%_
                                          'mutator
                                          _%slot137680%_
                                          '#t
                                          '#t))
                                       '())
                                 '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let* ((_%$%g137375137416%_
                                         (lambda (_%$%g137376137412%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g137376137412%_)))
                                        (_%$%g137374137580%_
                                         (lambda (_%$%g137376137420%_)
                                           (if (gx#stx-pair?
                                                _%$%g137376137420%_)
                                               (let ((_%$%e137381137423%_
                                                      (gx#syntax-e
                                                       _%$%g137376137420%_)))
                                                 (let ((_%$%hd137382137427%_
                                                        (##car _%$%e137381137423%_))
                                                       (_%$%tl137383137430%_
                                                        (##cdr _%$%e137381137423%_)))
                                                   (if (gx#stx-pair/null?
                                                        _%$%hd137382137427%_)
                                                       (let ((_g163341_
                                                              (gx#syntax-split-splice
                                                               _%$%hd137382137427%_
                                                               '0)))
                                                         (begin
                                                           (let ((_g163342_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (if (##values? _g163341_)
                              (##values-length _g163341_)
                              1)))
                     (if (not (##fx= _g163342_ 2))
                         (error "Context expects 2 values" _g163342_)))
                   (let ((_%$%target137384137433%_ (##values-ref _g163341_ 0))
                         (_%$%tl137386137436%_ (##values-ref _g163341_ 1)))
                     (if (gx#stx-null? _%$%tl137386137436%_)
                         (letrec ((_%$%loop137387137439%_
                                   (lambda (_%$%hd137385137443%_
                                            _%$%guard137391137446%_)
                                     (if (gx#stx-pair? _%$%hd137385137443%_)
                                         (let ((_%$%e137388137448%_
                                                (gx#syntax-e
                                                 _%$%hd137385137443%_)))
                                           (let ((_%$%lp-hd137389137452%_
                                                  (##car _%$%e137388137448%_))
                                                 (_%$%lp-tl137390137455%_
                                                  (##cdr _%$%e137388137448%_)))
                                             (let ((__tmp163343
                                                    (cons _%$%lp-hd137389137452%_
                                                          _%$%guard137391137446%_)))
                                               (declare (not safe))
                                               (_%$%loop137387137439%_
                                                _%$%lp-tl137390137455%_
                                                __tmp163343))))
                                         (let ((_%$%guard137392137458%_
                                                (reverse _%$%guard137391137446%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl137383137430%_)
                                               (let ((_%$%e137393137461%_
                                                      (gx#syntax-e
                                                       _%$%tl137383137430%_)))
                                                 (let ((_%$%hd137394137465%_
                                                        (##car _%$%e137393137461%_))
                                                       (_%$%tl137395137468%_
                                                        (##cdr _%$%e137393137461%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl137395137468%_)
                                                       (let ((_%$%e137396137471%_
                                                              (gx#syntax-e
                                                               _%$%tl137395137468%_)))
                                                         (let ((_%$%hd137397137475%_
                                                                (##car _%$%e137396137471%_))
                                                               (_%$%tl137398137478%_
                                                                (##cdr _%$%e137396137471%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl137398137478%_)
                                                               (let ((_%$%e137399137481%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl137398137478%_)))
                         (let ((_%$%hd137400137485%_
                                (##car _%$%e137399137481%_))
                               (_%$%tl137401137488%_
                                (##cdr _%$%e137399137481%_)))
                           (if (gx#stx-pair/null? _%$%hd137400137485%_)
                               (let ((_g163344_
                                      (gx#syntax-split-splice
                                       _%$%hd137400137485%_
                                       '0)))
                                 (begin
                                   (let ((_g163345_
                                          (if (##values? _g163344_)
                                              (##values-length _g163344_)
                                              1)))
                                     (if (not (##fx= _g163345_ 2))
                                         (error "Context expects 2 values"
                                                _g163345_)))
                                   (let ((_%$%target137402137491%_
                                          (##values-ref _g163344_ 0))
                                         (_%$%tl137404137494%_
                                          (##values-ref _g163344_ 1)))
                                     (if (gx#stx-null? _%$%tl137404137494%_)
                                         (letrec ((_%$%loop137405137497%_
                                                   (lambda (_%$%hd137403137501%_
                                                            _%$%slot-decl137409137504%_)
                                                     (if (gx#stx-pair?
                                                          _%$%hd137403137501%_)
                                                         (let ((_%$%e137406137506%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd137403137501%_)))
                   (let ((_%$%lp-hd137407137510%_ (##car _%$%e137406137506%_))
                         (_%$%lp-tl137408137513%_ (##cdr _%$%e137406137506%_)))
                     (let ((__tmp163346
                            (cons _%$%lp-hd137407137510%_
                                  _%$%slot-decl137409137504%_)))
                       (declare (not safe))
                       (_%$%loop137405137497%_
                        _%$%lp-tl137408137513%_
                        __tmp163346))))
                 (let ((_%$%slot-decl137410137516%_
                        (reverse _%$%slot-decl137409137504%_)))
                   (if (gx#stx-null? _%$%tl137401137488%_)
                       (cons (gx#datum->syntax '#f 'begin)
                             (foldr (lambda (_%$%g137555137562%_
                                             _%$%g137556137565%_)
                                      (cons _%$%g137555137562%_
                                            _%$%g137556137565%_))
                                    (cons _%$%g136671136682%_
                                          (cons _%$%g137245137256%_
                                                (cons _%$%g137273137284%_
                                                      (foldr (lambda (_%$%g137557137568%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g137558137571%_)
                       (cons _%$%g137557137568%_ _%$%g137558137571%_))
                     (cons _%$%hd137394137465%_
                           (cons _%$%hd137397137475%_
                                 (foldr (lambda (_%$%g137559137574%_
                                                 _%$%g137560137577%_)
                                          (cons _%$%g137559137574%_
                                                _%$%g137560137577%_))
                                        '()
                                        _%$%slot-decl137410137516%_)))
                     _%$%defsetf137311137349%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    _%$%guard137392137458%_))
                       (let ()
                         (declare (not safe))
                         (_%$%g137375137416%_ _%$%g137376137420%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop137405137497%_
                                              _%$%target137402137491%_
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g137375137416%_
                                            _%$%g137376137420%_))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g137375137416%_ _%$%g137376137420%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g137375137416%_ _%$%g137376137420%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g137375137416%_ _%$%g137376137420%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g137375137416%_
                                                  _%$%g137376137420%_))))))))
                           (let ()
                             (declare (not safe))
                             (_%$%loop137387137439%_
                              _%$%target137384137433%_
                              '())))
                         (let ()
                           (declare (not safe))
                           (_%$%g137375137416%_ _%$%g137376137420%_))))))
               (let ()
                 (declare (not safe))
                 (_%$%g137375137416%_ _%$%g137376137420%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g137375137416%_
                                                  _%$%g137376137420%_)))))
                                        (__tmp163347
                                         (list _%guards135050%_
                                               (if (gx#stx-e
                                                    _%$%g136643136654%_)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          '%#bind-runtime-properties!)
                                                         (cons (cons _%$%g135143135154%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())
                       (cons (cons 'constructor-result:
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'declaration-type-value)
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'quote-syntax)
                                                           (cons _%$%g135079135090%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))
                                         '()))
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'begin)
                                                         '()))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%operation137371%_
                                                  _%$%g135171135182%_
                                                  'predicate
                                                  '#f
                                                  '#f
                                                  '#f))
                                               (let ((_g160888_ append)
                                                     (_g160889_
                                                      (map _%slot-operations137373%_
                                                           (foldr (lambda (_%$%g137583137588%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g137584137591%_)
                            (cons _%$%g137583137588%_ _%$%g137584137591%_))
                          (foldr (lambda (_%$%g137585137594%_
                                          _%$%g137586137597%_)
                                   (cons _%$%g137585137594%_
                                         _%$%g137586137597%_))
                                 '()
                                 _%$%mixin-slot135582135620%_)
                          _%$%slot135237135275%_)
                   (foldr (lambda (_%$%g137599137604%_ _%$%g137600137607%_)
                            (cons _%$%g137599137604%_ _%$%g137600137607%_))
                          (foldr (lambda (_%$%g137601137610%_
                                          _%$%g137602137613%_)
                                   (cons _%$%g137601137610%_
                                         _%$%g137602137613%_))
                                 '()
                                 _%$%mixin-getf135651135689%_)
                          _%$%getf135375135413%_)
                   (foldr (lambda (_%$%g137615137620%_ _%$%g137616137623%_)
                            (cons _%$%g137615137620%_ _%$%g137616137623%_))
                          (foldr (lambda (_%$%g137617137626%_
                                          _%$%g137618137629%_)
                                   (cons _%$%g137617137626%_
                                         _%$%g137618137629%_))
                                 '()
                                 _%$%mixin-setf135720135758%_)
                          _%$%setf135444135482%_)
                   (foldr (lambda (_%$%g137631137636%_ _%$%g137632137639%_)
                            (cons _%$%g137631137636%_ _%$%g137632137639%_))
                          (foldr (lambda (_%$%g137633137642%_
                                          _%$%g137634137645%_)
                                   (cons _%$%g137633137642%_
                                         _%$%g137634137645%_))
                                 '()
                                 _%$%mixin-rawsetf135789135827%_)
                          _%$%rawsetf135513135551%_)
                   (foldr (lambda (_%$%g137647137652%_ _%$%g137648137655%_)
                            (cons _%$%g137647137652%_ _%$%g137648137655%_))
                          (foldr (lambda (_%$%g137649137658%_
                                          _%$%g137650137661%_)
                                   (cons _%$%g137649137658%_
                                         _%$%g137650137661%_))
                                 '()
                                 _%$%mixin-ugetf135996136034%_)
                          _%$%ugetf135858135896%_)
                   (foldr (lambda (_%$%g137663137668%_ _%$%g137664137671%_)
                            (cons _%$%g137663137668%_ _%$%g137664137671%_))
                          (foldr (lambda (_%$%g137665137674%_
                                          _%$%g137666137677%_)
                                   (cons _%$%g137665137674%_
                                         _%$%g137666137677%_))
                                 '()
                                 _%$%mixin-usetf136065136103%_)
                          _%$%usetf135927135965%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (list? _g160889_)
                                                     (##apply _g160888_
                                                              _g160889_)
                                                     (apply _g160888_
                                                            _g160889_))))))
                                   (declare (not safe))
                                   (_%$%g137374137580%_ __tmp163347))))))))
               (let ()
                 (declare (not safe))
                 (_%$%loop137306137330%_ _%$%target137303137324%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g137300137317%_
                                                        _%$%g137301137321%_))))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g137300137317%_
                                              _%$%g137301137321%_)))))
                                    (__tmp163348
                                     (filter identity
                                             (map (lambda (_%slot137828%_
                                                           _%setf137830%_
                                                           _%rawsetf137831%_)
                                                    (let ((_%$%contract137832137834%_
                                                           (hash-get
                                                            _%slot-contract-table135049%_
                                                            (gx#stx-e
                                                             _%slot137828%_))))
                                                      (if _%$%contract137832137834%_
                                                          (let* ((_%contract137837%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%contract137832137834%_)
                         (_%$%g137840137867%_
                          (lambda (_%$%g137841137863%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g137841137863%_)))
                         (_%$%g137839138064%_
                          (lambda (_%$%g137841137871%_)
                            (if (gx#stx-pair? _%$%g137841137871%_)
                                (let ((_%$%e137847137874%_
                                       (gx#syntax-e _%$%g137841137871%_)))
                                  (let ((_%$%hd137848137878%_
                                         (##car _%$%e137847137874%_))
                                        (_%$%tl137849137881%_
                                         (##cdr _%$%e137847137874%_)))
                                    (if (gx#stx-pair? _%$%tl137849137881%_)
                                        (let ((_%$%e137850137884%_
                                               (gx#syntax-e
                                                _%$%tl137849137881%_)))
                                          (let ((_%$%hd137851137888%_
                                                 (##car _%$%e137850137884%_))
                                                (_%$%tl137852137891%_
                                                 (##cdr _%$%e137850137884%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl137852137891%_)
                                                (let ((_%$%e137853137894%_
                                                       (gx#syntax-e
                                                        _%$%tl137852137891%_)))
                                                  (let ((_%$%hd137854137898%_
                                                         (##car _%$%e137853137894%_))
                                                        (_%$%tl137855137901%_
                                                         (##cdr _%$%e137853137894%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl137855137901%_)
                                                        (let ((_%$%e137856137904%_
                                                               (gx#syntax-e
                                                                _%$%tl137855137901%_)))
                                                          (let ((_%$%hd137857137908%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e137856137904%_))
                        (_%$%tl137858137911%_ (##cdr _%$%e137856137904%_)))
                    (if (gx#stx-pair? _%$%tl137858137911%_)
                        (let ((_%$%e137859137914%_
                               (gx#syntax-e _%$%tl137858137911%_)))
                          (let ((_%$%hd137860137918%_
                                 (##car _%$%e137859137914%_))
                                (_%$%tl137861137921%_
                                 (##cdr _%$%e137859137914%_)))
                            (if (gx#stx-null? _%$%tl137861137921%_)
                                (let ((__tmp163349
                                       (let* ((_%__stx159791159793%_
                                               _%mode134787%_)
                                              (_%$%g137958137972%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%__stx159791159793%_))))
                                         (let ((_%__kont159794159795%_
                                                (lambda ()
                                                  (let* ((_%$%g138018138026%_
                                                          (lambda (_%$%g138019138022%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g138019138022%_)))
                                                         (_%$%g138017138056%_
                                                          (lambda (_%$%g138019138030%_)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'def/c)
                          (cons (cons _%$%hd137854137898%_
                                      (cons (cons (gx#datum->syntax '#f '$obj)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         ':)
                                                        (cons _%$%g135079135090%_
                                                              '())))
                                            (cons _%$%hd137851137888%_ '())))
                                (cons (gx#datum->syntax '#f '=>)
                                      (cons (gx#datum->syntax '#f ':void)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'call-method)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               '$obj)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'quote)
                                  (cons _%$%g138019138030%_ '()))
                            (cons _%$%hd137851137888%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'void)
                                                              '())
                                                        '()))))))))
                 (__tmp163350
                  (let ((__tmp163351 (gx#stx-e _%$%hd137851137888%_)))
                    (declare (not safe))
                    (gerbil/core/contract~TypeInfo#slot-set-selector
                     __tmp163351))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g138017138056%_
                                                     __tmp163350))))
                                               (_%__kont159796159797%_
                                                (lambda ()
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'begin)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'defsyntax)
                            (cons _%$%hd137857137908%_
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               'make-typed-call-expander)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'syntax)
                                                          (cons _%$%hd137854137898%_
                                                                '()))
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'syntax)
                        (cons _%$%hd137860137918%_ '()))
                  (cons (cons (gx#datum->syntax '#f 'syntax)
                              (cons (cons (cons (gx#datum->syntax '#f '$obj)
                                                (cons (gx#datum->syntax '#f ':)
                                                      (cons _%$%g135079135090%_
                                                            '())))
                                          (cons _%$%hd137848137878%_ '()))
                                    '()))
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      (cons (cons (gx#datum->syntax '#f 'def/c)
                                  (cons (cons _%$%hd137854137898%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '$obj)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         ':)
                        (cons _%$%g135079135090%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd137848137878%_
                                                          '())))
                                        (cons (gx#datum->syntax '#f '=>)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     ':void)
                                                    (cons 'macro:
                                                          (cons _%$%hd137857137908%_
                                                                (cons (cons _%$%hd137860137918%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons (gx#datum->syntax '#f '$obj)
                                          (cons _%$%hd137851137888%_ '())))
                              '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                            '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (if (gx#stx-pair?
                                                _%__stx159791159793%_)
                                               (let ((_%$%e137960137990%_
                                                      (gx#syntax-e
                                                       _%__stx159791159793%_)))
                                                 (let ((_%$%tl137962137997%_
                                                        (##cdr _%$%e137960137990%_))
                                                       (_%$%hd137961137994%_
                                                        (##car _%$%e137960137990%_)))
                                                   (if (gx#stx-datum?
                                                        _%$%hd137961137994%_)
                                                       (let ((_%$%e137963138000%_
                                                              (gx#stx-e
                                                               _%$%hd137961137994%_)))
                                                         (if (equal? _%$%e137963138000%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             'template:)
                     (if (gx#stx-pair? _%$%tl137962137997%_)
                         (let ((_%$%e137964138004%_
                                (gx#syntax-e _%$%tl137962137997%_)))
                           (let ((_%$%tl137966138011%_
                                  (##cdr _%$%e137964138004%_))
                                 (_%$%hd137965138008%_
                                  (##car _%$%e137964138004%_)))
                             (if (gx#stx-null? _%$%tl137966138011%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%__kont159794159795%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%__kont159796159797%_)))))
                         (let ()
                           (declare (not safe))
                           (_%__kont159796159797%_)))
                     (let () (declare (not safe)) (_%__kont159796159797%_))))
               (let () (declare (not safe)) (_%__kont159796159797%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%__kont159796159797%_)))))))
                                  (declare (not safe))
                                  (_%wrap134804%_ __tmp163349))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g137840137867%_ _%$%g137841137871%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g137840137867%_ _%$%g137841137871%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g137840137867%_ _%$%g137841137871%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g137840137867%_
                                                   _%$%g137841137871%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g137840137867%_
                                           _%$%g137841137871%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g137840137867%_ _%$%g137841137871%_)))))
                         (__tmp163352
                          (list (cons _%slot137828%_ _%contract137837%_)
                                _%slot137828%_
                                _%setf137830%_
                                (gx#stx-identifier
                                 _%setf137830%_
                                 '"@"
                                 _%setf137830%_)
                                (gx#stx-identifier
                                 _%rawsetf137831%_
                                 '"&"
                                 _%rawsetf137831%_))))
                    (declare (not safe))
                    (_%$%g137839138064%_ __tmp163352))
                  '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g138067138072%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g138068138075%_)
                   (cons _%$%g138067138072%_ _%$%g138068138075%_))
                 (foldr (lambda (_%$%g138069138078%_ _%$%g138070138081%_)
                          (cons _%$%g138069138078%_ _%$%g138070138081%_))
                        '()
                        _%$%mixin-slot135582135620%_)
                 _%$%slot135237135275%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g138083138088%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g138084138091%_)
                   (cons _%$%g138083138088%_ _%$%g138084138091%_))
                 (foldr (lambda (_%$%g138085138094%_ _%$%g138086138097%_)
                          (cons _%$%g138085138094%_ _%$%g138086138097%_))
                        '()
                        _%$%mixin-setf135720135758%_)
                 _%$%setf135444135482%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g138099138104%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g138100138107%_)
                   (cons _%$%g138099138104%_ _%$%g138100138107%_))
                 (foldr (lambda (_%$%g138101138110%_ _%$%g138102138113%_)
                          (cons _%$%g138101138110%_ _%$%g138102138113%_))
                        '()
                        _%$%mixin-rawsetf135789135827%_)
                 _%$%rawsetf135513135551%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (declare (not safe))
                               (_%$%g137299137824%_ __tmp163348))))
                          (__tmp163353
                           (if (or _%abstract?136450%_
                                   (gx#stx-e _%$%g136643136654%_))
                               (cons (gx#datum->syntax '#f 'begin) '())
                               (if (and _%struct?135075%_
                                        (zero? (hash-length
                                                _%slot-default-table135052%_)))
                                   (let* ((_%$%g138128138143%_
                                           (lambda (_%$%g138129138139%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g138129138139%_)))
                                          (_%$%g138127138197%_
                                           (lambda (_%$%g138129138147%_)
                                             (if (gx#stx-pair?
                                                  _%$%g138129138147%_)
                                                 (let ((_%$%e138132138150%_
                                                        (gx#syntax-e
                                                         _%$%g138129138147%_)))
                                                   (let ((_%$%hd138133138154%_
                                                          (##car _%$%e138132138150%_))
                                                         (_%$%tl138134138157%_
                                                          (##cdr _%$%e138132138150%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl138134138157%_)
                                                         (let ((_%$%e138135138160%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl138134138157%_)))
                   (let ((_%$%hd138136138164%_ (##car _%$%e138135138160%_))
                         (_%$%tl138137138167%_ (##cdr _%$%e138135138160%_)))
                     (if (gx#stx-null? _%$%tl138137138167%_)
                         (let ((__tmp163354
                                (cons (gx#datum->syntax '#f 'def/c)
                                      (cons (cons _%$%g135143135154%_
                                                  _%$%hd138133138154%_)
                                            (cons (gx#datum->syntax '#f '=>)
                                                  (cons _%$%g135079135090%_
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'begin-annotation)
                            (cons (cons (gx#datum->syntax '#f '@type)
                                        (cons _%$%hd138136138164%_ '()))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##structure)
                                              (cons _%$%hd138136138164%_
                                                    (foldr (lambda (_%$%g138188138191%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g138189138194%_)
                     (cons _%$%g138188138191%_ _%$%g138189138194%_))
                   '()
                   _%$%ordered-slot135306135344%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (declare (not safe))
                           (_%wrap134804%_ __tmp163354))
                         (let ()
                           (declare (not safe))
                           (_%$%g138128138143%_ _%$%g138129138147%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g138128138143%_ _%$%g138129138147%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g138128138143%_
                                                    _%$%g138129138147%_)))))
                                          (__tmp163355
                                           (list (foldr (lambda (_%slot138201%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%r138203%_)
                  (let ((_%$e138205%_
                         (hash-get
                          _%slot-contract-table135049%_
                          (gx#stx-e _%slot138201%_))))
                    (if _%$e138205%_
                        (let* ((_%$%g138212138236%_
                                (lambda (_%$%g138213138232%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g138213138232%_)))
                               (_%$%g138211138324%_
                                (lambda (_%$%g138213138240%_)
                                  (if (gx#stx-pair? _%$%g138213138240%_)
                                      (let ((_%$%e138216138243%_
                                             (gx#syntax-e
                                              _%$%g138213138240%_)))
                                        (let ((_%$%hd138217138247%_
                                               (##car _%$%e138216138243%_))
                                              (_%$%tl138218138250%_
                                               (##cdr _%$%e138216138243%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl138218138250%_)
                                              (let ((_%$%e138219138253%_
                                                     (gx#syntax-e
                                                      _%$%tl138218138250%_)))
                                                (let ((_%$%hd138220138257%_
                                                       (##car _%$%e138219138253%_))
                                                      (_%$%tl138221138260%_
                                                       (##cdr _%$%e138219138253%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%hd138220138257%_)
                                                      (let ((_g163356_
                                                             (gx#syntax-split-splice
                                                              _%$%hd138220138257%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g163357_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g163356_)
                             (##values-length _g163356_)
                             1)))
                    (if (not (##fx= _g163357_ 2))
                        (error "Context expects 2 values" _g163357_)))
                  (let ((_%$%target138222138263%_ (##values-ref _g163356_ 0))
                        (_%$%tl138224138266%_ (##values-ref _g163356_ 1)))
                    (if (gx#stx-null? _%$%tl138224138266%_)
                        (letrec ((_%$%loop138225138269%_
                                  (lambda (_%$%hd138223138273%_
                                           _%$%contract138229138276%_)
                                    (if (gx#stx-pair? _%$%hd138223138273%_)
                                        (let ((_%$%e138226138278%_
                                               (gx#syntax-e
                                                _%$%hd138223138273%_)))
                                          (let ((_%$%lp-hd138227138282%_
                                                 (##car _%$%e138226138278%_))
                                                (_%$%lp-tl138228138285%_
                                                 (##cdr _%$%e138226138278%_)))
                                            (let ((__tmp163358
                                                   (cons _%$%lp-hd138227138282%_
                                                         _%$%contract138229138276%_)))
                                              (declare (not safe))
                                              (_%$%loop138225138269%_
                                               _%$%lp-tl138228138285%_
                                               __tmp163358))))
                                        (let ((_%$%contract138230138288%_
                                               (reverse _%$%contract138229138276%_)))
                                          (if (gx#stx-null?
                                               _%$%tl138221138260%_)
                                              (cons (cons _%$%hd138217138247%_
                                                          (foldr (lambda (_%$%g138315138318%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g138316138321%_)
                           (cons _%$%g138315138318%_ _%$%g138316138321%_))
                         '()
                         _%$%contract138230138288%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%r138203%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g138212138236%_
                                                 _%$%g138213138240%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop138225138269%_
                             _%$%target138222138263%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g138212138236%_ _%$%g138213138240%_))))))
              (let ()
                (declare (not safe))
                (_%$%g138212138236%_ _%$%g138213138240%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g138212138236%_
                                                 _%$%g138213138240%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g138212138236%_
                                         _%$%g138213138240%_)))))
                               (__tmp163359
                                (list _%slot138201%_ _%$e138205%_)))
                          (declare (not safe))
                          (_%$%g138211138324%_ __tmp163359))
                        (cons _%slot138201%_ _%r138203%_))))
                '()
                (foldr (lambda (_%$%g138329138332%_ _%$%g138330138335%_)
                         (cons _%$%g138329138332%_ _%$%g138330138335%_))
                       '()
                       _%$%ordered-slot135306135344%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (gx#core-quote-syntax
                                                  _%$%g135115135126%_))))
                                     (declare (not safe))
                                     (_%$%g138127138197%_ __tmp163355))
                                   (let* ((_%$%g138340138355%_
                                           (lambda (_%$%g138341138351%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g138341138351%_)))
                                          (_%$%g138339138408%_
                                           (lambda (_%$%g138341138359%_)
                                             (if (gx#stx-pair?
                                                  _%$%g138341138359%_)
                                                 (let ((_%$%e138344138362%_
                                                        (gx#syntax-e
                                                         _%$%g138341138359%_)))
                                                   (let ((_%$%hd138345138366%_
                                                          (##car _%$%e138344138362%_))
                                                         (_%$%tl138346138369%_
                                                          (##cdr _%$%e138344138362%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl138346138369%_)
                                                         (let ((_%$%e138347138372%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl138346138369%_)))
                   (let ((_%$%hd138348138376%_ (##car _%$%e138347138372%_))
                         (_%$%tl138349138379%_ (##cdr _%$%e138347138372%_)))
                     (if (gx#stx-null? _%$%tl138349138379%_)
                         (let ((__tmp163360
                                (cons (gx#datum->syntax '#f 'def/c)
                                      (cons (cons _%$%g135143135154%_
                                                  _%$%hd138345138366%_)
                                            (cons (gx#datum->syntax '#f '=>)
                                                  (cons _%$%g135079135090%_
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'begin-annotation)
                            (cons (cons (gx#datum->syntax '#f '@type)
                                        (cons _%$%hd138348138376%_ '()))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##structure)
                                              (cons _%$%hd138348138376%_
                                                    (foldr (lambda (_%$%g138399138402%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g138400138405%_)
                     (cons _%$%g138399138402%_ _%$%g138400138405%_))
                   '()
                   _%$%ordered-slot135306135344%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (declare (not safe))
                           (_%wrap134804%_ __tmp163360))
                         (let ()
                           (declare (not safe))
                           (_%$%g138340138355%_ _%$%g138341138359%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g138340138355%_ _%$%g138341138359%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g138340138355%_
                                                    _%$%g138341138359%_)))))
                                          (__tmp163361
                                           (list (foldr (lambda (_%slot138412%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%r138414%_)
                  (let* ((_%default138416%_
                          (hash-get
                           _%slot-default-table135052%_
                           (gx#stx-e _%slot138412%_)))
                         (_%$e138419%_
                          (hash-get
                           _%slot-contract-table135049%_
                           (gx#stx-e _%slot138412%_))))
                    (if _%$e138419%_
                        (let* ((_%$%g138426138463%_
                                (lambda (_%$%g138427138459%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g138427138459%_)))
                               (_%$%g138425138606%_
                                (lambda (_%$%g138427138467%_)
                                  (if (gx#stx-pair? _%$%g138427138467%_)
                                      (let ((_%$%e138431138470%_
                                             (gx#syntax-e
                                              _%$%g138427138467%_)))
                                        (let ((_%$%hd138432138474%_
                                               (##car _%$%e138431138470%_))
                                              (_%$%tl138433138477%_
                                               (##cdr _%$%e138431138470%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl138433138477%_)
                                              (let ((_%$%e138434138480%_
                                                     (gx#syntax-e
                                                      _%$%tl138433138477%_)))
                                                (let ((_%$%hd138435138484%_
                                                       (##car _%$%e138434138480%_))
                                                      (_%$%tl138436138487%_
                                                       (##cdr _%$%e138434138480%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%hd138435138484%_)
                                                      (let ((_g163362_
                                                             (gx#syntax-split-splice
                                                              _%$%hd138435138484%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g163363_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g163362_)
                             (##values-length _g163362_)
                             1)))
                    (if (not (##fx= _g163363_ 2))
                        (error "Context expects 2 values" _g163363_)))
                  (let ((_%$%target138437138490%_ (##values-ref _g163362_ 0))
                        (_%$%tl138439138493%_ (##values-ref _g163362_ 1)))
                    (if (gx#stx-null? _%$%tl138439138493%_)
                        (letrec ((_%$%loop138440138496%_
                                  (lambda (_%$%hd138438138500%_
                                           _%$%contract138444138503%_)
                                    (if (gx#stx-pair? _%$%hd138438138500%_)
                                        (let ((_%$%e138441138505%_
                                               (gx#syntax-e
                                                _%$%hd138438138500%_)))
                                          (let ((_%$%lp-hd138442138509%_
                                                 (##car _%$%e138441138505%_))
                                                (_%$%lp-tl138443138512%_
                                                 (##cdr _%$%e138441138505%_)))
                                            (let ((__tmp163364
                                                   (cons _%$%lp-hd138442138509%_
                                                         _%$%contract138444138503%_)))
                                              (declare (not safe))
                                              (_%$%loop138440138496%_
                                               _%$%lp-tl138443138512%_
                                               __tmp163364))))
                                        (let ((_%$%contract138445138515%_
                                               (reverse _%$%contract138444138503%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl138436138487%_)
                                              (let ((_%$%e138446138518%_
                                                     (gx#syntax-e
                                                      _%$%tl138436138487%_)))
                                                (let ((_%$%hd138447138522%_
                                                       (##car _%$%e138446138518%_))
                                                      (_%$%tl138448138525%_
                                                       (##cdr _%$%e138446138518%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%hd138447138522%_)
                                                      (let ((_g163365_
                                                             (gx#syntax-split-splice
                                                              _%$%hd138447138522%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g163366_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g163365_)
                             (##values-length _g163365_)
                             1)))
                    (if (not (##fx= _g163366_ 2))
                        (error "Context expects 2 values" _g163366_)))
                  (let ((_%$%target138449138528%_ (##values-ref _g163365_ 0))
                        (_%$%tl138451138531%_ (##values-ref _g163365_ 1)))
                    (if (gx#stx-null? _%$%tl138451138531%_)
                        (letrec ((_%$%loop138452138534%_
                                  (lambda (_%$%hd138450138538%_
                                           _%$%default138456138541%_)
                                    (if (gx#stx-pair? _%$%hd138450138538%_)
                                        (let ((_%$%e138453138543%_
                                               (gx#syntax-e
                                                _%$%hd138450138538%_)))
                                          (let ((_%$%lp-hd138454138547%_
                                                 (##car _%$%e138453138543%_))
                                                (_%$%lp-tl138455138550%_
                                                 (##cdr _%$%e138453138543%_)))
                                            (let ((__tmp163367
                                                   (cons _%$%lp-hd138454138547%_
                                                         _%$%default138456138541%_)))
                                              (declare (not safe))
                                              (_%$%loop138452138534%_
                                               _%$%lp-tl138455138550%_
                                               __tmp163367))))
                                        (let ((_%$%default138457138553%_
                                               (reverse _%$%default138456138541%_)))
                                          (if (gx#stx-null?
                                               _%$%tl138448138525%_)
                                              (cons (symbol->keyword
                                                     (gx#stx-e
                                                      _%$%hd138432138474%_))
                                                    (cons (cons _%$%hd138432138474%_
                                                                (foldr (lambda (_%$%g138589138594%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        _%$%g138590138597%_)
                                 (cons _%$%g138589138594%_
                                       _%$%g138590138597%_))
                               (foldr (lambda (_%$%g138591138600%_
                                               _%$%g138592138603%_)
                                        (cons _%$%g138591138600%_
                                              _%$%g138592138603%_))
                                      '()
                                      _%$%default138457138553%_)
                               _%$%contract138445138515%_))
                  _%r138414%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g138426138463%_
                                                 _%$%g138427138467%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop138452138534%_
                             _%$%target138449138528%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g138426138463%_ _%$%g138427138467%_))))))
              (let ()
                (declare (not safe))
                (_%$%g138426138463%_ _%$%g138427138467%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g138426138463%_
                                                 _%$%g138427138467%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop138440138496%_
                             _%$%target138437138490%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g138426138463%_ _%$%g138427138467%_))))))
              (let ()
                (declare (not safe))
                (_%$%g138426138463%_ _%$%g138427138467%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g138426138463%_
                                                 _%$%g138427138467%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g138426138463%_
                                         _%$%g138427138467%_)))))
                               (__tmp163368
                                (list _%slot138412%_
                                      _%$e138419%_
                                      (if _%default138416%_
                                          (cons ':=
                                                (cons _%default138416%_ '()))
                                          '()))))
                          (declare (not safe))
                          (_%$%g138425138606%_ __tmp163368))
                        (cons (symbol->keyword (gx#stx-e _%slot138412%_))
                              (cons (cons _%slot138412%_
                                          (cons _%default138416%_ '()))
                                    _%r138414%_)))))
                '()
                (foldr (lambda (_%$%g138611138614%_ _%$%g138612138617%_)
                         (cons _%$%g138611138614%_ _%$%g138612138617%_))
                       '()
                       _%$%ordered-slot135306135344%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (gx#core-quote-syntax
                                                  _%$%g135115135126%_))))
                                     (declare (not safe))
                                     (_%$%g138339138408%_ __tmp163361))))))
                     (declare (not safe))
                     (_%$%g137271138116%_ __tmp163353))))
                (__tmp163369
                 (let ((__tmp163370
                        (cons (gx#datum->syntax '#f 'defsyntax)
                              (cons _%$%g135079135090%_
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'make-class-type-info)
                                                (cons 'id:
                                                      (cons _%$%g136699136710%_
                                                            (cons 'name:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g136727136738%_
                                (cons 'type-identifier:
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'quote-syntax)
                                                  (cons _%$%g135079135090%_
                                                        '()))
                                            (cons 'slots:
                                                  (cons _%$%g136783136794%_
                                                        (cons 'ordered-slots:
                                                              (cons _%$%g136811136822%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons 'super:
                                  (cons _%$%g136755136766%_
                                        (cons 'struct?:
                                              (cons _%$%g136923136934%_
                                                    (cons 'final?:
                                                          (cons _%$%g136951136962%_
                                                                (cons 'metaclass:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%g136979136990%_
                                    (cons 'constructor-method:
                                          (cons _%$%g137007137018%_
                                                (cons 'type-descriptor:
                                                      (cons _%$%g137035137046%_
                                                            (cons 'constructor:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g137063137074%_
                                (cons 'predicate:
                                      (cons _%$%g137091137102%_
                                            (cons 'accessors:
                                                  (cons _%$%g137119137130%_
                                                        (cons 'mutators:
                                                              (cons _%$%g137175137186%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons 'unchecked-accessors:
                                  (cons _%$%g137147137158%_
                                        (cons 'unchecked-mutators:
                                              (cons _%$%g137216137227%_
                                                    (cons 'slot-types:
                                                          (cons _%$%g136839136850%_
                                                                (cons 'slot-contracts:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%g136867136878%_
                                    (cons 'slot-defaults:
                                          (cons _%$%g136895136906%_
                                                '())))))))))))))))))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))))
                   (declare (not safe))
                   (_%wrap134804%_ __tmp163370))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g137243138620%_
                                                    __tmp163369))))
                                              (__tmp163371
                                               (let* ((_%$%g138628138661%_
                                                       (lambda (_%$%g138629138657%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g138629138657%_)))
                                                      (_%$%g138627138786%_
                                                       (lambda (_%$%g138629138665%_)
                                                         (if (gx#stx-pair?
                                                              _%$%g138629138665%_)
                                                             (let ((_%$%e138632138668%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%g138629138665%_)))
                       (let ((_%$%hd138633138672%_ (##car _%$%e138632138668%_))
                             (_%$%tl138634138675%_
                              (##cdr _%$%e138632138668%_)))
                         (if (gx#stx-pair/null? _%$%hd138633138672%_)
                             (let ((_g163372_
                                    (gx#syntax-split-splice
                                     _%$%hd138633138672%_
                                     '0)))
                               (begin
                                 (let ((_g163373_
                                        (if (##values? _g163372_)
                                            (##values-length _g163372_)
                                            1)))
                                   (if (not (##fx= _g163373_ 2))
                                       (error "Context expects 2 values"
                                              _g163373_)))
                                 (let ((_%$%target138635138678%_
                                        (##values-ref _g163372_ 0))
                                       (_%$%tl138637138681%_
                                        (##values-ref _g163372_ 1)))
                                   (if (gx#stx-null? _%$%tl138637138681%_)
                                       (letrec ((_%$%loop138638138684%_
                                                 (lambda (_%$%hd138636138688%_
                                                          _%$%slot-usetf138642138691%_)
                                                   (if (gx#stx-pair?
                                                        _%$%hd138636138688%_)
                                                       (let ((_%$%e138639138693%_
                                                              (gx#syntax-e
                                                               _%$%hd138636138688%_)))
                                                         (let ((_%$%lp-hd138640138697%_
                                                                (##car _%$%e138639138693%_))
                                                               (_%$%lp-tl138641138700%_
                                                                (##cdr _%$%e138639138693%_)))
                                                           (let ((__tmp163374
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%lp-hd138640138697%_
                                _%$%slot-usetf138642138691%_)))
                     (declare (not safe))
                     (_%$%loop138638138684%_
                      _%$%lp-tl138641138700%_
                      __tmp163374))))
               (let ((_%$%slot-usetf138643138703%_
                      (reverse _%$%slot-usetf138642138691%_)))
                 (if (gx#stx-pair? _%$%tl138634138675%_)
                     (let ((_%$%e138644138706%_
                            (gx#syntax-e _%$%tl138634138675%_)))
                       (let ((_%$%hd138645138710%_ (##car _%$%e138644138706%_))
                             (_%$%tl138646138713%_
                              (##cdr _%$%e138644138706%_)))
                         (if (gx#stx-pair/null? _%$%hd138645138710%_)
                             (let ((_g163375_
                                    (gx#syntax-split-splice
                                     _%$%hd138645138710%_
                                     '0)))
                               (begin
                                 (let ((_g163376_
                                        (if (##values? _g163375_)
                                            (##values-length _g163375_)
                                            1)))
                                   (if (not (##fx= _g163376_ 2))
                                       (error "Context expects 2 values"
                                              _g163376_)))
                                 (let ((_%$%target138647138716%_
                                        (##values-ref _g163375_ 0))
                                       (_%$%tl138649138719%_
                                        (##values-ref _g163375_ 1)))
                                   (if (gx#stx-null? _%$%tl138649138719%_)
                                       (letrec ((_%$%loop138650138722%_
                                                 (lambda (_%$%hd138648138726%_
                                                          _%$%mixin-slot-usetf138654138729%_)
                                                   (if (gx#stx-pair?
                                                        _%$%hd138648138726%_)
                                                       (let ((_%$%e138651138731%_
                                                              (gx#syntax-e
                                                               _%$%hd138648138726%_)))
                                                         (let ((_%$%lp-hd138652138735%_
                                                                (##car _%$%e138651138731%_))
                                                               (_%$%lp-tl138653138738%_
                                                                (##cdr _%$%e138651138731%_)))
                                                           (let ((__tmp163377
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%lp-hd138652138735%_
                                _%$%mixin-slot-usetf138654138729%_)))
                     (declare (not safe))
                     (_%$%loop138650138722%_
                      _%$%lp-tl138653138738%_
                      __tmp163377))))
               (let ((_%$%mixin-slot-usetf138655138741%_
                      (reverse _%$%mixin-slot-usetf138654138729%_)))
                 (if (gx#stx-null? _%$%tl138646138713%_)
                     (cons (gx#datum->syntax '#f '@list)
                           (foldr (lambda (_%$%g138769138774%_
                                           _%$%g138770138777%_)
                                    (cons _%$%g138769138774%_
                                          _%$%g138770138777%_))
                                  (foldr (lambda (_%$%g138771138780%_
                                                  _%$%g138772138783%_)
                                           (cons _%$%g138771138780%_
                                                 _%$%g138772138783%_))
                                         '()
                                         _%$%mixin-slot-usetf138655138741%_)
                                  _%$%slot-usetf138643138703%_))
                     (let ()
                       (declare (not safe))
                       (_%$%g138628138661%_ _%$%g138629138665%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop138650138722%_
                                            _%$%target138647138716%_
                                            '())))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g138628138661%_
                                          _%$%g138629138665%_))))))
                             (let ()
                               (declare (not safe))
                               (_%$%g138628138661%_ _%$%g138629138665%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g138628138661%_ _%$%g138629138665%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop138638138684%_
                                            _%$%target138635138678%_
                                            '())))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g138628138661%_
                                          _%$%g138629138665%_))))))
                             (let ()
                               (declare (not safe))
                               (_%$%g138628138661%_ _%$%g138629138665%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g138628138661%_ _%$%g138629138665%_)))))
              (__tmp163378
               (list (map _%map-slot-usetf137212%_
                          (foldr (lambda (_%$%g138789138792%_
                                          _%$%g138790138795%_)
                                   (cons _%$%g138789138792%_
                                         _%$%g138790138795%_))
                                 '()
                                 _%$%slot135237135275%_)
                          (foldr (lambda (_%$%g138797138800%_
                                          _%$%g138798138803%_)
                                   (cons _%$%g138797138800%_
                                         _%$%g138798138803%_))
                                 '()
                                 _%$%usetf135927135965%_)
                          (foldr (lambda (_%$%g138805138808%_
                                          _%$%g138806138811%_)
                                   (cons _%$%g138805138808%_
                                         _%$%g138806138811%_))
                                 '()
                                 _%$%rawsetf135513135551%_))
                     (map _%map-slot-usetf137212%_
                          (foldr (lambda (_%$%g138813138816%_
                                          _%$%g138814138819%_)
                                   (cons _%$%g138813138816%_
                                         _%$%g138814138819%_))
                                 '()
                                 _%$%mixin-slot135582135620%_)
                          (foldr (lambda (_%$%g138821138824%_
                                          _%$%g138822138827%_)
                                   (cons _%$%g138821138824%_
                                         _%$%g138822138827%_))
                                 '()
                                 _%$%mixin-usetf136065136103%_)
                          (foldr (lambda (_%$%g138829138832%_
                                          _%$%g138830138835%_)
                                   (cons _%$%g138829138832%_
                                         _%$%g138830138835%_))
                                 '()
                                 _%$%mixin-rawsetf135789135827%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g138627138786%_
                                                  __tmp163378))))
                                         (declare (not safe))
                                         (_%$%g137214138624%_ __tmp163371))))
                                    (__tmp163379
                                     (cons (gx#datum->syntax '#f '@list)
                                           (begin
                                             (gx#syntax-check-splice-targets
                                              _%$%setf135444135482%_
                                              _%$%slot135237135275%_)
                                             (foldr (lambda (_%$%g138841138848%_
                                                             _%$%g138842138851%_
                                                             _%$%g138843138853%_)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '@list)
                          (cons (cons (gx#datum->syntax '#f 'quote)
                                      (cons _%$%g138842138851%_ '()))
                                (cons '::
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'quote-syntax)
                                                  (cons _%$%g138841138848%_
                                                        '()))
                                            '()))))
                    _%$%g138843138853%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (begin
                                                      (gx#syntax-check-splice-targets
                                                       _%$%mixin-setf135720135758%_
                                                       _%$%mixin-slot135582135620%_)
                                                      (foldr (lambda (_%$%g138844138856%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g138845138859%_
                              _%$%g138846138861%_)
                       (cons (cons (gx#datum->syntax '#f '@list)
                                   (cons (cons (gx#datum->syntax '#f 'quote)
                                               (cons _%$%g138845138859%_ '()))
                                         (cons '::
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'quote-syntax)
                                                           (cons _%$%g138844138856%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))))
                             _%$%g138846138861%_))
                     '()
                     _%$%mixin-setf135720135758%_
                     _%$%mixin-slot135582135620%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%$%setf135444135482%_
                                                    _%$%slot135237135275%_)))))
                               (declare (not safe))
                               (_%$%g137173138838%_ __tmp163379))))
                          (__tmp163380
                           (cons (gx#datum->syntax '#f '@list)
                                 (begin
                                   (gx#syntax-check-splice-targets
                                    _%$%ugetf135858135896%_
                                    _%$%slot135237135275%_)
                                   (foldr (lambda (_%$%g138867138874%_
                                                   _%$%g138868138877%_
                                                   _%$%g138869138879%_)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '@list)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'quote)
                            (cons _%$%g138868138877%_ '()))
                      (cons '::
                            (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                        (cons _%$%g138867138874%_ '()))
                                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%$%g138869138879%_))
                                          (begin
                                            (gx#syntax-check-splice-targets
                                             _%$%mixin-ugetf135996136034%_
                                             _%$%mixin-slot135582135620%_)
                                            (foldr (lambda (_%$%g138870138882%_
                                                            _%$%g138871138885%_
                                                            _%$%g138872138887%_)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          '@list)
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%g138871138885%_ '()))
                               (cons '::
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'quote-syntax)
                                                 (cons _%$%g138870138882%_
                                                       '()))
                                           '()))))
                   _%$%g138872138887%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()
                                                   _%$%mixin-ugetf135996136034%_
                                                   _%$%mixin-slot135582135620%_))
                                          _%$%ugetf135858135896%_
                                          _%$%slot135237135275%_)))))
                     (declare (not safe))
                     (_%$%g137145138864%_ __tmp163380))))
                (__tmp163381
                 (cons (gx#datum->syntax '#f '@list)
                       (begin
                         (gx#syntax-check-splice-targets
                          _%$%getf135375135413%_
                          _%$%slot135237135275%_)
                         (foldr (lambda (_%$%g138893138900%_
                                         _%$%g138894138903%_
                                         _%$%g138895138905%_)
                                  (cons (cons (gx#datum->syntax '#f '@list)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%g138894138903%_
                                                                '()))
                                                    (cons '::
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote-syntax)
                              (cons _%$%g138893138900%_ '()))
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        _%$%g138895138905%_))
                                (begin
                                  (gx#syntax-check-splice-targets
                                   _%$%mixin-getf135651135689%_
                                   _%$%mixin-slot135582135620%_)
                                  (foldr (lambda (_%$%g138896138908%_
                                                  _%$%g138897138911%_
                                                  _%$%g138898138913%_)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@list)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote)
                           (cons _%$%g138897138911%_ '()))
                     (cons '::
                           (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                       (cons _%$%g138896138908%_ '()))
                                 '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%$%g138898138913%_))
                                         '()
                                         _%$%mixin-getf135651135689%_
                                         _%$%mixin-slot135582135620%_))
                                _%$%getf135375135413%_
                                _%$%slot135237135275%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g137117138890%_
                                                    __tmp163381))))
                                              (__tmp163382
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'quote-syntax)
                                                     (cons _%$%g135171135182%_
                                                           '()))))
                                         (declare (not safe))
                                         (_%$%g137089138916%_ __tmp163382))))
                                    (__tmp163383
                                     (if _%abstract?136450%_
                                         '#f
                                         (cons (gx#datum->syntax
                                                '#f
                                                'quote-syntax)
                                               (cons _%$%g135143135154%_
                                                     '())))))
                               (declare (not safe))
                               (_%$%g137061138920%_ __tmp163383))))
                          (__tmp163384
                           (cons (gx#datum->syntax '#f 'quote-syntax)
                                 (cons _%$%g135115135126%_ '()))))
                     (declare (not safe))
                     (_%$%g137033138924%_ __tmp163384))))
                (__tmp163385
                 (if (null? _%type-constructor136447%_)
                     '#f
                     (let* ((_%$%g138932138947%_
                             (lambda (_%$%g138933138943%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g138933138943%_)))
                            (_%$%g138931138995%_
                             (lambda (_%$%g138933138951%_)
                               (if (gx#stx-pair? _%$%g138933138951%_)
                                   (let ((_%$%e138935138954%_
                                          (gx#syntax-e _%$%g138933138951%_)))
                                     (let ((_%$%hd138936138958%_
                                            (##car _%$%e138935138954%_))
                                           (_%$%tl138937138961%_
                                            (##cdr _%$%e138935138954%_)))
                                       (if (gx#stx-datum? _%$%hd138936138958%_)
                                           (let ((_%$%e138938138964%_
                                                  (gx#stx-e
                                                   _%$%hd138936138958%_)))
                                             (if (equal? _%$%e138938138964%_
                                                         'constructor:)
                                                 (if (gx#stx-pair?
                                                      _%$%tl138937138961%_)
                                                     (let ((_%$%e138939138968%_
                                                            (gx#syntax-e
                                                             _%$%tl138937138961%_)))
                                                       (let ((_%$%hd138940138972%_
                                                              (##car _%$%e138939138968%_))
                                                             (_%$%tl138941138975%_
                                                              (##cdr _%$%e138939138968%_)))
                                                         (if (gx#stx-null?
                                                              _%$%tl138941138975%_)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote)
                           (cons _%$%hd138940138972%_ '()))
                     (let ()
                       (declare (not safe))
                       (_%$%g138932138947%_ _%$%g138933138951%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g138932138947%_
                                                        _%$%g138933138951%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g138932138947%_
                                                    _%$%g138933138951%_))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g138932138947%_
                                              _%$%g138933138951%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g138932138947%_
                                      _%$%g138933138951%_))))))
                       (declare (not safe))
                       (_%$%g138931138995%_ _%type-constructor136447%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g137005138928%_
                                                    __tmp163385))))
                                              (__tmp163386
                                               (if _%metaclass136554%_
                                                   (let* ((_%$%g139003139011%_
                                                           (lambda (_%$%g139004139007%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g139004139007%_)))
                                                          (_%$%g139002139030%_
                                                           (lambda (_%$%g139004139015%_)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote-syntax)
                           (cons _%$%g139004139015%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g139002139030%_
                                                      _%metaclass136554%_))
                                                   '#f)))
                                         (declare (not safe))
                                         (_%$%g136977138999%_ __tmp163386)))))
                               (declare (not safe))
                               (_%$%g136949139034%_ _%final?136557%_)))))
                     (declare (not safe))
                     (_%$%g136921139038%_ _%struct?135075%_))))
                (__tmp163387
                 (let* ((_%$%g139046139069%_
                         (lambda (_%$%g139047139065%_)
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%$%g139047139065%_)))
                        (_%$%g139045139145%_
                         (lambda (_%$%g139047139073%_)
                           (if (gx#stx-pair/null? _%$%g139047139073%_)
                               (let ((_g163388_
                                      (gx#syntax-split-splice
                                       _%$%g139047139073%_
                                       '0)))
                                 (begin
                                   (let ((_g163389_
                                          (if (##values? _g163388_)
                                              (##values-length _g163388_)
                                              1)))
                                     (if (not (##fx= _g163389_ 2))
                                         (error "Context expects 2 values"
                                                _g163389_)))
                                   (let ((_%$%target139050139076%_
                                          (##values-ref _g163388_ 0))
                                         (_%$%tl139052139079%_
                                          (##values-ref _g163388_ 1)))
                                     (if (gx#stx-null? _%$%tl139052139079%_)
                                         (letrec ((_%$%loop139053139082%_
                                                   (lambda (_%$%hd139051139086%_
                                                            _%$%default139057139089%_
                                                            _%$%slot139058139090%_)
                                                     (if (gx#stx-pair?
                                                          _%$%hd139051139086%_)
                                                         (let ((_%$%e139054139092%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd139051139086%_)))
                   (let ((_%$%lp-hd139055139096%_ (##car _%$%e139054139092%_))
                         (_%$%lp-tl139056139099%_ (##cdr _%$%e139054139092%_)))
                     (if (gx#stx-pair? _%$%lp-hd139055139096%_)
                         (let ((_%$%e139061139102%_
                                (gx#syntax-e _%$%lp-hd139055139096%_)))
                           (let ((_%$%hd139062139106%_
                                  (##car _%$%e139061139102%_))
                                 (_%$%tl139063139109%_
                                  (##cdr _%$%e139061139102%_)))
                             (let ((__tmp163391
                                    (cons _%$%tl139063139109%_
                                          _%$%default139057139089%_))
                                   (__tmp163390
                                    (cons _%$%hd139062139106%_
                                          _%$%slot139058139090%_)))
                               (declare (not safe))
                               (_%$%loop139053139082%_
                                _%$%lp-tl139056139099%_
                                __tmp163391
                                __tmp163390))))
                         (let ()
                           (declare (not safe))
                           (_%$%g139046139069%_ _%$%g139047139073%_)))))
                 (let ((_%$%default139059139112%_
                        (reverse _%$%default139057139089%_))
                       (_%$%slot139060139114%_
                        (reverse _%$%slot139058139090%_)))
                   (cons (gx#datum->syntax '#f '@list)
                         (begin
                           (gx#syntax-check-splice-targets
                            _%$%default139059139112%_
                            _%$%slot139060139114%_)
                           (foldr (lambda (_%$%g139133139137%_
                                           _%$%g139134139140%_
                                           _%$%g139135139142%_)
                                    (cons (cons (gx#datum->syntax '#f '@list)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%g139134139140%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons '::
                    (cons (cons (gx#datum->syntax '#f 'quote)
                                (cons _%$%g139133139137%_ '()))
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          _%$%g139135139142%_))
                                  '()
                                  _%$%default139059139112%_
                                  _%$%slot139060139114%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop139053139082%_
                                              _%$%target139050139076%_
                                              '()
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g139046139069%_
                                            _%$%g139047139073%_))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g139046139069%_ _%$%g139047139073%_)))))
                        (__tmp163392
                         (hash->list _%slot-default-table135052%_)))
                   (declare (not safe))
                   (_%$%g139045139145%_ __tmp163392))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g136893139042%_
                                                    __tmp163387))))
                                              (__tmp163393
                                               (let* ((_%$%g139153139176%_
                                                       (lambda (_%$%g139154139172%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g139154139172%_)))
                                                      (_%$%g139152139338%_
                                                       (lambda (_%$%g139154139180%_)
                                                         (if (gx#stx-pair/null?
                                                              _%$%g139154139180%_)
                                                             (let ((_g163394_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%g139154139180%_ '0)))
                       (begin
                         (let ((_g163395_
                                (if (##values? _g163394_)
                                    (##values-length _g163394_)
                                    1)))
                           (if (not (##fx= _g163395_ 2))
                               (error "Context expects 2 values" _g163395_)))
                         (let ((_%$%target139157139183%_
                                (##values-ref _g163394_ 0))
                               (_%$%tl139159139186%_
                                (##values-ref _g163394_ 1)))
                           (if (gx#stx-null? _%$%tl139159139186%_)
                               (letrec ((_%$%loop139160139189%_
                                         (lambda (_%$%hd139158139193%_
                                                  _%$%contract139164139196%_
                                                  _%$%slot139165139197%_)
                                           (if (gx#stx-pair?
                                                _%$%hd139158139193%_)
                                               (let ((_%$%e139161139199%_
                                                      (gx#syntax-e
                                                       _%$%hd139158139193%_)))
                                                 (let ((_%$%lp-hd139162139203%_
                                                        (##car _%$%e139161139199%_))
                                                       (_%$%lp-tl139163139206%_
                                                        (##cdr _%$%e139161139199%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%lp-hd139162139203%_)
                                                       (let ((_%$%e139168139209%_
                                                              (gx#syntax-e
                                                               _%$%lp-hd139162139203%_)))
                                                         (let ((_%$%hd139169139213%_
                                                                (##car _%$%e139168139209%_))
                                                               (_%$%tl139170139216%_
                                                                (##cdr _%$%e139168139209%_)))
                                                           (let ((__tmp163397
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%tl139170139216%_
                                _%$%contract139164139196%_))
                         (__tmp163396
                          (cons _%$%hd139169139213%_ _%$%slot139165139197%_)))
                     (declare (not safe))
                     (_%$%loop139160139189%_
                      _%$%lp-tl139163139206%_
                      __tmp163397
                      __tmp163396))))
               (let ()
                 (declare (not safe))
                 (_%$%g139153139176%_ _%$%g139154139180%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ((_%$%contract139166139219%_
                                                      (reverse _%$%contract139164139196%_))
                                                     (_%$%slot139167139221%_
                                                      (reverse _%$%slot139165139197%_)))
                                                 (let* ((_%$%g139241139258%_
                                                         (lambda (_%$%g139242139254%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g139242139254%_)))
                                                        (_%$%g139240139323%_
                                                         (lambda (_%$%g139242139262%_)
                                                           (if (gx#stx-pair/null?
                                                                _%$%g139242139262%_)
                                                               (let ((_g163398_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-split-splice _%$%g139242139262%_ '0)))
                         (begin
                           (let ((_g163399_
                                  (if (##values? _g163398_)
                                      (##values-length _g163398_)
                                      1)))
                             (if (not (##fx= _g163399_ 2))
                                 (error "Context expects 2 values" _g163399_)))
                           (let ((_%$%target139244139265%_
                                  (##values-ref _g163398_ 0))
                                 (_%$%tl139246139268%_
                                  (##values-ref _g163398_ 1)))
                             (if (gx#stx-null? _%$%tl139246139268%_)
                                 (letrec ((_%$%loop139247139271%_
                                           (lambda (_%$%hd139245139275%_
                                                    _%$%repr139251139278%_)
                                             (if (gx#stx-pair?
                                                  _%$%hd139245139275%_)
                                                 (let ((_%$%e139248139280%_
                                                        (gx#syntax-e
                                                         _%$%hd139245139275%_)))
                                                   (let ((_%$%lp-hd139249139284%_
                                                          (##car _%$%e139248139280%_))
                                                         (_%$%lp-tl139250139287%_
                                                          (##cdr _%$%e139248139280%_)))
                                                     (let ((__tmp163400
                                                            (cons _%$%lp-hd139249139284%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%repr139251139278%_)))
               (declare (not safe))
               (_%$%loop139247139271%_ _%$%lp-tl139250139287%_ __tmp163400))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%repr139252139290%_
                                                        (reverse _%$%repr139251139278%_)))
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          '@list)
                                                         (begin
                                                           (gx#syntax-check-splice-targets
                                                            _%$%repr139252139290%_
                                                            _%$%slot139167139221%_)
                                                           (foldr (lambda (_%$%g139311139315%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g139312139318%_
                                   _%$%g139313139320%_)
                            (cons (cons (gx#datum->syntax '#f '@list)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'quote)
                                                    (cons _%$%g139312139318%_
                                                          '()))
                                              (cons '::
                                                    (cons _%$%g139311139315%_
                                                          '()))))
                                  _%$%g139313139320%_))
                          '()
                          _%$%repr139252139290%_
                          _%$%slot139167139221%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop139247139271%_
                                      _%$%target139244139265%_
                                      '())))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g139241139258%_
                                    _%$%g139242139262%_))))))
                       (let ()
                         (declare (not safe))
                         (_%$%g139241139258%_ _%$%g139242139262%_)))))
                (__tmp163401
                 (gx#stx-map
                  (lambda (_%contract139327%_)
                    (let ()
                      (declare (not safe))
                      (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                       _%contract139327%_
                       '#f)))
                  (foldr (lambda (_%$%g139329139332%_ _%$%g139330139335%_)
                           (cons _%$%g139329139332%_ _%$%g139330139335%_))
                         '()
                         _%$%contract139166139219%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g139240139323%_
                                                    __tmp163401)))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop139160139189%_
                                    _%$%target139157139183%_
                                    '()
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g139153139176%_ _%$%g139154139180%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g139153139176%_ _%$%g139154139180%_)))))
              (__tmp163402 (hash->list _%slot-contract-table135049%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g139152139338%_
                                                  __tmp163402))))
                                         (declare (not safe))
                                         (_%$%g136865139149%_ __tmp163393))))
                                    (__tmp163403
                                     (let* ((_%$%g139346139369%_
                                             (lambda (_%$%g139347139365%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g139347139365%_)))
                                            (_%$%g139345139531%_
                                             (lambda (_%$%g139347139373%_)
                                               (if (gx#stx-pair/null?
                                                    _%$%g139347139373%_)
                                                   (let ((_g163404_
                                                          (gx#syntax-split-splice
                                                           _%$%g139347139373%_
                                                           '0)))
                                                     (begin
                                                       (let ((_g163405_
                                                              (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _g163404_)
                          (##values-length _g163404_)
                          1)))
                 (if (not (##fx= _g163405_ 2))
                     (error "Context expects 2 values" _g163405_)))
               (let ((_%$%target139350139376%_ (##values-ref _g163404_ 0))
                     (_%$%tl139352139379%_ (##values-ref _g163404_ 1)))
                 (if (gx#stx-null? _%$%tl139352139379%_)
                     (letrec ((_%$%loop139353139382%_
                               (lambda (_%$%hd139351139386%_
                                        _%$%type139357139389%_
                                        _%$%slot139358139390%_)
                                 (if (gx#stx-pair? _%$%hd139351139386%_)
                                     (let ((_%$%e139354139392%_
                                            (gx#syntax-e
                                             _%$%hd139351139386%_)))
                                       (let ((_%$%lp-hd139355139396%_
                                              (##car _%$%e139354139392%_))
                                             (_%$%lp-tl139356139399%_
                                              (##cdr _%$%e139354139392%_)))
                                         (if (gx#stx-pair?
                                              _%$%lp-hd139355139396%_)
                                             (let ((_%$%e139361139402%_
                                                    (gx#syntax-e
                                                     _%$%lp-hd139355139396%_)))
                                               (let ((_%$%hd139362139406%_
                                                      (##car _%$%e139361139402%_))
                                                     (_%$%tl139363139409%_
                                                      (##cdr _%$%e139361139402%_)))
                                                 (let ((__tmp163407
                                                        (cons _%$%tl139363139409%_
                                                              _%$%type139357139389%_))
                                                       (__tmp163406
                                                        (cons _%$%hd139362139406%_
                                                              _%$%slot139358139390%_)))
                                                   (declare (not safe))
                                                   (_%$%loop139353139382%_
                                                    _%$%lp-tl139356139399%_
                                                    __tmp163407
                                                    __tmp163406))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g139346139369%_
                                                _%$%g139347139373%_)))))
                                     (let ((_%$%type139359139412%_
                                            (reverse _%$%type139357139389%_))
                                           (_%$%slot139360139414%_
                                            (reverse _%$%slot139358139390%_)))
                                       (let* ((_%$%g139434139451%_
                                               (lambda (_%$%g139435139447%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g139435139447%_)))
                                              (_%$%g139433139516%_
                                               (lambda (_%$%g139435139455%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g139435139455%_)
                                                     (let ((_g163408_
                                                            (gx#syntax-split-splice
                                                             _%$%g139435139455%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163409_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163408_)
                            (##values-length _g163408_)
                            1)))
                   (if (not (##fx= _g163409_ 2))
                       (error "Context expects 2 values" _g163409_)))
                 (let ((_%$%target139437139458%_ (##values-ref _g163408_ 0))
                       (_%$%tl139439139461%_ (##values-ref _g163408_ 1)))
                   (if (gx#stx-null? _%$%tl139439139461%_)
                       (letrec ((_%$%loop139440139464%_
                                 (lambda (_%$%hd139438139468%_
                                          _%$%repr139444139471%_)
                                   (if (gx#stx-pair? _%$%hd139438139468%_)
                                       (let ((_%$%e139441139473%_
                                              (gx#syntax-e
                                               _%$%hd139438139468%_)))
                                         (let ((_%$%lp-hd139442139477%_
                                                (##car _%$%e139441139473%_))
                                               (_%$%lp-tl139443139480%_
                                                (##cdr _%$%e139441139473%_)))
                                           (let ((__tmp163410
                                                  (cons _%$%lp-hd139442139477%_
                                                        _%$%repr139444139471%_)))
                                             (declare (not safe))
                                             (_%$%loop139440139464%_
                                              _%$%lp-tl139443139480%_
                                              __tmp163410))))
                                       (let ((_%$%repr139445139483%_
                                              (reverse _%$%repr139444139471%_)))
                                         (cons (gx#datum->syntax '#f '@list)
                                               (begin
                                                 (gx#syntax-check-splice-targets
                                                  _%$%repr139445139483%_
                                                  _%$%slot139360139414%_)
                                                 (foldr (lambda (_%$%g139504139508%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g139505139511%_
                         _%$%g139506139513%_)
                  (cons (cons (gx#datum->syntax '#f '@list)
                              (cons (cons (gx#datum->syntax '#f 'quote)
                                          (cons _%$%g139505139511%_ '()))
                                    (cons ':: (cons _%$%g139504139508%_ '()))))
                        _%$%g139506139513%_))
                '()
                _%$%repr139445139483%_
                _%$%slot139360139414%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (let ()
                           (declare (not safe))
                           (_%$%loop139440139464%_
                            _%$%target139437139458%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g139434139451%_ _%$%g139435139455%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g139434139451%_
                                                        _%$%g139435139455%_)))))
                                              (__tmp163411
                                               (gx#stx-map
                                                (lambda (_%type139520%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                                     _%type139520%_
                                                     '#f)))
                                                (foldr (lambda (_%$%g139522139525%_
                                                                _%$%g139523139528%_)
                                                         (cons _%$%g139522139525%_
                                                               _%$%g139523139528%_))
                                                       '()
                                                       _%$%type139359139412%_))))
                                         (declare (not safe))
                                         (_%$%g139433139516%_
                                          __tmp163411)))))))
                       (let ()
                         (declare (not safe))
                         (_%$%loop139353139382%_
                          _%$%target139350139376%_
                          '()
                          '())))
                     (let ()
                       (declare (not safe))
                       (_%$%g139346139369%_ _%$%g139347139373%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g139346139369%_
                                                      _%$%g139347139373%_)))))
                                            (__tmp163412
                                             (filter (lambda (_%st139535%_)
                                                       (cdr _%st139535%_))
                                                     (hash->list
                                                      _%slot-type-table135048%_))))
                                       (declare (not safe))
                                       (_%$%g139345139531%_ __tmp163412))))
                               (declare (not safe))
                               (_%$%g136837139342%_ __tmp163403))))
                          (__tmp163413
                           (cons (gx#datum->syntax '#f 'quote)
                                 (cons (foldr (lambda (_%$%g139541139544%_
                                                       _%$%g139542139547%_)
                                                (cons _%$%g139541139544%_
                                                      _%$%g139542139547%_))
                                              '()
                                              _%$%ordered-slot135306135344%_)
                                       '()))))
                     (declare (not safe))
                     (_%$%g136809139538%_ __tmp163413))))
                (__tmp163414
                 (cons (gx#datum->syntax '#f 'quote)
                       (cons (foldr (lambda (_%$%g139553139556%_
                                             _%$%g139554139559%_)
                                      (cons _%$%g139553139556%_
                                            _%$%g139554139559%_))
                                    '()
                                    _%$%slot135237135275%_)
                             '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g136781139550%_
                                                    __tmp163414))))
                                              (__tmp163415
                                               (let* ((_%$%g139566139583%_
                                                       (lambda (_%$%g139567139579%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g139567139579%_)))
                                                      (_%$%g139565139642%_
                                                       (lambda (_%$%g139567139587%_)
                                                         (if (gx#stx-pair/null?
                                                              _%$%g139567139587%_)
                                                             (let ((_g163416_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%g139567139587%_ '0)))
                       (begin
                         (let ((_g163417_
                                (if (##values? _g163416_)
                                    (##values-length _g163416_)
                                    1)))
                           (if (not (##fx= _g163417_ 2))
                               (error "Context expects 2 values" _g163417_)))
                         (let ((_%$%target139569139590%_
                                (##values-ref _g163416_ 0))
                               (_%$%tl139571139593%_
                                (##values-ref _g163416_ 1)))
                           (if (gx#stx-null? _%$%tl139571139593%_)
                               (letrec ((_%$%loop139572139596%_
                                         (lambda (_%$%hd139570139600%_
                                                  _%$%super-id139576139603%_)
                                           (if (gx#stx-pair?
                                                _%$%hd139570139600%_)
                                               (let ((_%$%e139573139605%_
                                                      (gx#syntax-e
                                                       _%$%hd139570139600%_)))
                                                 (let ((_%$%lp-hd139574139609%_
                                                        (##car _%$%e139573139605%_))
                                                       (_%$%lp-tl139575139612%_
                                                        (##cdr _%$%e139573139605%_)))
                                                   (let ((__tmp163418
                                                          (cons _%$%lp-hd139574139609%_
                                                                _%$%super-id139576139603%_)))
                                                     (declare (not safe))
                                                     (_%$%loop139572139596%_
                                                      _%$%lp-tl139575139612%_
                                                      __tmp163418))))
                                               (let ((_%$%super-id139577139615%_
                                                      (reverse _%$%super-id139576139603%_)))
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        '@list)
                                                       (foldr (lambda (_%$%g139633139636%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g139634139639%_)
                        (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                    (cons _%$%g139633139636%_ '()))
                              _%$%g139634139639%_))
                      '()
                      _%$%super-id139577139615%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop139572139596%_
                                    _%$%target139569139590%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g139566139583%_ _%$%g139567139587%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g139566139583%_ _%$%g139567139587%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g139565139642%_
                                                  _%super-ref135043%_))))
                                         (declare (not safe))
                                         (_%$%g136753139562%_ __tmp163415))))
                                    (__tmp163419
                                     (let* ((_%$%g139650139658%_
                                             (lambda (_%$%g139651139654%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g139651139654%_)))
                                            (_%$%g139649139677%_
                                             (lambda (_%$%g139651139662%_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'quote)
                                                     (cons _%$%g139651139662%_
                                                           '()))))
                                            (__tmp163420
                                             (gx#stx-car
                                              (gx#stx-cdr
                                               _%type-name136422%_))))
                                       (declare (not safe))
                                       (_%$%g139649139677%_ __tmp163420))))
                               (declare (not safe))
                               (_%$%g136725139646%_ __tmp163419))))
                          (__tmp163421
                           (let* ((_%$%g139685139700%_
                                   (lambda (_%$%g139686139696%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g139686139696%_)))
                                  (_%$%g139684139748%_
                                   (lambda (_%$%g139686139704%_)
                                     (if (gx#stx-pair? _%$%g139686139704%_)
                                         (let ((_%$%e139688139707%_
                                                (gx#syntax-e
                                                 _%$%g139686139704%_)))
                                           (let ((_%$%hd139689139711%_
                                                  (##car _%$%e139688139707%_))
                                                 (_%$%tl139690139714%_
                                                  (##cdr _%$%e139688139707%_)))
                                             (if (gx#stx-datum?
                                                  _%$%hd139689139711%_)
                                                 (let ((_%$%e139691139717%_
                                                        (gx#stx-e
                                                         _%$%hd139689139711%_)))
                                                   (if (equal? _%$%e139691139717%_
                                                               'id:)
                                                       (if (gx#stx-pair?
                                                            _%$%tl139690139714%_)
                                                           (let ((_%$%e139692139721%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl139690139714%_)))
                     (let ((_%$%hd139693139725%_ (##car _%$%e139692139721%_))
                           (_%$%tl139694139728%_ (##cdr _%$%e139692139721%_)))
                       (if (gx#stx-null? _%$%tl139694139728%_)
                           (cons (gx#datum->syntax '#f 'quote)
                                 (cons _%$%hd139693139725%_ '()))
                           (let ()
                             (declare (not safe))
                             (_%$%g139685139700%_ _%$%g139686139704%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g139685139700%_ _%$%g139686139704%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g139685139700%_ _%$%g139686139704%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g139685139700%_
                                                    _%$%g139686139704%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g139685139700%_
                                            _%$%g139686139704%_))))))
                             (declare (not safe))
                             (_%$%g139684139748%_ _%type-id136429%_))))
                     (declare (not safe))
                     (_%$%g136697139681%_ __tmp163421))))
                (__tmp163422
                 (let ((__tmp163423
                        (cons (gx#datum->syntax '#f 'defclass-type)
                              (cons _%$%g135115135126%_
                                    (cons _%$%g135199135210%_
                                          (cons _%$%g136643136654%_
                                                (cons _%$%g135171135182%_
                                                      (foldr (lambda (_%$%g139755139758%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g139756139761%_)
                       (cons _%$%g139755139758%_ _%$%g139756139761%_))
                     '()
                     _%$%type-body136580136618%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                   (declare (not safe))
                   (_%wrap134804%_ __tmp163423))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g136669139752%_
                                                    __tmp163422))))
                                              (__tmp163424
                                               (if (if _%abstract?136450%_
                                                       '#f
                                                       (or (not (null? _%type-constructor136447%_))
                                                           (and (zero? (hash-length
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%slot-contract-table135049%_))
                        (zero? (hash-length _%slot-default-table135052%_)))
                   _%metaclass136554%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%$%g135143135154%_
                                                   '#f)))
                                         (declare (not safe))
                                         (_%$%g136641139764%_ __tmp163424))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop136575136599%_
                            _%$%target136572136593%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g136569136586%_ _%$%g136570136590%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g136569136586%_
                                                        _%$%g136570136590%_)))))
                                              (__tmp163425
                                               (append _%type-id136429%_
                                                       (append _%type-name136422%_
                                                               (append _%type-constructor136447%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (append _%type-struct136560%_
                                       (append _%type-final136563%_
                                               (append _%type-metaclass136566%_
                                                       (append _%type-properties136542%_
                                                               (append _%type-slots136268%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%type-mixin-slots136415%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%$%g136568139776%_ __tmp163425))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop136060136084%_
                            _%$%target136057136078%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g136054136071%_ _%$%g136055136075%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g136054136071%_
                                                        _%$%g136055136075%_)))))
                                              (__tmp163426
                                               (gx#stx-map
                                                (lambda (_%$%g139783139785%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134961%_
                                                     '"&"
                                                     _%$%g139783139785%_)))
                                                (foldr (lambda (_%$%g139788139791%_
                                                                _%$%g139789139794%_)
                                                         (cons _%$%g139788139791%_
                                                               _%$%g139789139794%_))
                                                       '()
                                                       _%$%mixin-setf135720135758%_))))
                                         (declare (not safe))
                                         (_%$%g136053139780%_ __tmp163426))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135991136015%_
                            _%$%target135988136009%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135985136002%_ _%$%g135986136006%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135985136002%_
                                                        _%$%g135986136006%_)))))
                                              (__tmp163427
                                               (gx#stx-map
                                                (lambda (_%$%g139800139802%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134961%_
                                                     '"&"
                                                     _%$%g139800139802%_)))
                                                (foldr (lambda (_%$%g139805139808%_
                                                                _%$%g139806139811%_)
                                                         (cons _%$%g139805139808%_
                                                               _%$%g139806139811%_))
                                                       '()
                                                       _%$%mixin-getf135651135689%_))))
                                         (declare (not safe))
                                         (_%$%g135984139797%_ __tmp163427))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135922135946%_
                            _%$%target135919135940%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135916135933%_ _%$%g135917135937%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135916135933%_
                                                        _%$%g135917135937%_)))))
                                              (__tmp163428
                                               (gx#stx-map
                                                (lambda (_%$%g139817139819%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134961%_
                                                     '"&"
                                                     _%$%g139817139819%_)))
                                                (foldr (lambda (_%$%g139822139825%_
                                                                _%$%g139823139828%_)
                                                         (cons _%$%g139822139825%_
                                                               _%$%g139823139828%_))
                                                       '()
                                                       _%$%setf135444135482%_))))
                                         (declare (not safe))
                                         (_%$%g135915139814%_ __tmp163428))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135853135877%_
                            _%$%target135850135871%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135847135864%_ _%$%g135848135868%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135847135864%_
                                                        _%$%g135848135868%_)))))
                                              (__tmp163429
                                               (gx#stx-map
                                                (lambda (_%$%g139834139836%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134961%_
                                                     '"&"
                                                     _%$%g139834139836%_)))
                                                (foldr (lambda (_%$%g139839139842%_
                                                                _%$%g139840139845%_)
                                                         (cons _%$%g139839139842%_
                                                               _%$%g139840139845%_))
                                                       '()
                                                       _%$%getf135375135413%_))))
                                         (declare (not safe))
                                         (_%$%g135846139831%_ __tmp163429))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135784135808%_
                            _%$%target135781135802%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135778135795%_ _%$%g135779135799%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135778135795%_
                                                        _%$%g135779135799%_)))))
                                              (__tmp163430
                                               (gx#stx-map
                                                (lambda (_%$%g139851139853%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134961%_
                                                     _%name135069%_
                                                     '"-unchecked-"
                                                     _%$%g139851139853%_
                                                     '"-set!")))
                                                _%mixin-slots135066%_)))
                                         (declare (not safe))
                                         (_%$%g135777139848%_ __tmp163430))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135715135739%_
                            _%$%target135712135733%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135709135726%_ _%$%g135710135730%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135709135726%_
                                                        _%$%g135710135730%_)))))
                                              (__tmp163431
                                               (gx#stx-map
                                                (lambda (_%$%g139860139862%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134961%_
                                                     _%name135069%_
                                                     '"-"
                                                     _%$%g139860139862%_
                                                     '"-set!")))
                                                _%mixin-slots135066%_)))
                                         (declare (not safe))
                                         (_%$%g135708139857%_ __tmp163431))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135646135670%_
                            _%$%target135643135664%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135640135657%_ _%$%g135641135661%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135640135657%_
                                                        _%$%g135641135661%_)))))
                                              (__tmp163432
                                               (gx#stx-map
                                                (lambda (_%$%g139869139871%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134961%_
                                                     _%name135069%_
                                                     '"-"
                                                     _%$%g139869139871%_)))
                                                _%mixin-slots135066%_)))
                                         (declare (not safe))
                                         (_%$%g135639139866%_ __tmp163432))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135577135601%_
                            _%$%target135574135595%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135571135588%_ _%$%g135572135592%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135571135588%_
                                                        _%$%g135572135592%_))))))
                                         (declare (not safe))
                                         (_%$%g135570139875%_
                                          _%mixin-slots135066%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135508135532%_
                            _%$%target135505135526%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135502135519%_ _%$%g135503135523%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135502135519%_
                                                        _%$%g135503135523%_)))))
                                              (__tmp163433
                                               (gx#stx-map
                                                (lambda (_%$%g139882139884%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134961%_
                                                     _%name135069%_
                                                     '"-unchecked-"
                                                     _%$%g139882139884%_
                                                     '"-set!")))
                                                _%slots135060%_)))
                                         (declare (not safe))
                                         (_%$%g135501139879%_ __tmp163433))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135439135463%_
                            _%$%target135436135457%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135433135450%_ _%$%g135434135454%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135433135450%_
                                                        _%$%g135434135454%_)))))
                                              (__tmp163434
                                               (gx#stx-map
                                                (lambda (_%$%g139891139893%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134961%_
                                                     _%name135069%_
                                                     '"-"
                                                     _%$%g139891139893%_
                                                     '"-set!")))
                                                _%slots135060%_)))
                                         (declare (not safe))
                                         (_%$%g135432139888%_ __tmp163434))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135370135394%_
                            _%$%target135367135388%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135364135381%_ _%$%g135365135385%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135364135381%_
                                                        _%$%g135365135385%_)))))
                                              (__tmp163435
                                               (gx#stx-map
                                                (lambda (_%$%g139900139902%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134961%_
                                                     _%name135069%_
                                                     '"-"
                                                     _%$%g139900139902%_)))
                                                _%slots135060%_)))
                                         (declare (not safe))
                                         (_%$%g135363139897%_ __tmp163435))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135301135325%_
                            _%$%target135298135319%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135295135312%_ _%$%g135296135316%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135295135312%_
                                                        _%$%g135296135316%_))))))
                                         (declare (not safe))
                                         (_%$%g135294139906%_
                                          _%ordered-slots135055%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135232135256%_
                            _%$%target135229135250%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135226135243%_ _%$%g135227135247%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135226135243%_
                                                        _%$%g135227135247%_))))))
                                         (declare (not safe))
                                         (_%$%g135225139910%_
                                          _%slots135060%_))))
                                    (__tmp163436
                                     (map gerbil/core/mop~MOP-2#!class-type-descriptor
                                          _%super135072%_)))
                               (declare (not safe))
                               (_%$%g135197139914%_ __tmp163436))))
                          (__tmp163437
                           (let ()
                             (declare (not safe))
                             (_%make-id134961%_ _%name135069%_ '"?"))))
                     (declare (not safe))
                     (_%$%g135169139918%_ __tmp163437))))
                (__tmp163438
                 (let ()
                   (declare (not safe))
                   (_%make-id134961%_ '"make-" _%name135069%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g135141139922%_
                                                    __tmp163438))))
                                              (__tmp163439
                                               (let ()
                                                 (declare (not safe))
                                                 (_%make-id134961%_
                                                  _%name135069%_
                                                  '"::t"))))
                                         (declare (not safe))
                                         (_%$%g135113139926%_ __tmp163439)))))
                               (declare (not safe))
                               (_%$%g135077139930%_ _%id134955%_)))))))))
          (let* ((_%$%g134807134839%_
                  (lambda (_%$%g134808134835%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g134808134835%_)))
                 (_%$%g134806134951%_
                  (lambda (_%$%g134808134843%_)
                    (if (gx#stx-pair? _%$%g134808134843%_)
                        (let ((_%$%e134813134846%_
                               (gx#syntax-e _%$%g134808134843%_)))
                          (let ((_%$%hd134814134850%_
                                 (##car _%$%e134813134846%_))
                                (_%$%tl134815134853%_
                                 (##cdr _%$%e134813134846%_)))
                            (if (gx#stx-pair? _%$%tl134815134853%_)
                                (let ((_%$%e134816134856%_
                                       (gx#syntax-e _%$%tl134815134853%_)))
                                  (let ((_%$%hd134817134860%_
                                         (##car _%$%e134816134856%_))
                                        (_%$%tl134818134863%_
                                         (##cdr _%$%e134816134856%_)))
                                    (if (gx#stx-pair? _%$%tl134818134863%_)
                                        (let ((_%$%e134819134866%_
                                               (gx#syntax-e
                                                _%$%tl134818134863%_)))
                                          (let ((_%$%hd134820134870%_
                                                 (##car _%$%e134819134866%_))
                                                (_%$%tl134821134873%_
                                                 (##cdr _%$%e134819134866%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl134821134873%_)
                                                (let ((_%$%e134822134876%_
                                                       (gx#syntax-e
                                                        _%$%tl134821134873%_)))
                                                  (let ((_%$%hd134823134880%_
                                                         (##car _%$%e134822134876%_))
                                                        (_%$%tl134824134883%_
                                                         (##cdr _%$%e134822134876%_)))
                                                    (if (gx#stx-pair/null?
                                                         _%$%hd134823134880%_)
                                                        (let ((_g163440_
                                                               (gx#syntax-split-splice
                                                                _%$%hd134823134880%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g163441_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g163440_)
                               (##values-length _g163440_)
                               1)))
                      (if (not (##fx= _g163441_ 2))
                          (error "Context expects 2 values" _g163441_)))
                    (let ((_%$%target134825134886%_ (##values-ref _g163440_ 0))
                          (_%$%tl134827134889%_ (##values-ref _g163440_ 1)))
                      (if (gx#stx-null? _%$%tl134827134889%_)
                          (letrec ((_%$%loop134828134892%_
                                    (lambda (_%$%hd134826134896%_
                                             _%$%slot134832134899%_)
                                      (if (gx#stx-pair? _%$%hd134826134896%_)
                                          (let ((_%$%e134829134901%_
                                                 (gx#syntax-e
                                                  _%$%hd134826134896%_)))
                                            (let ((_%$%lp-hd134830134905%_
                                                   (##car _%$%e134829134901%_))
                                                  (_%$%lp-tl134831134908%_
                                                   (##cdr _%$%e134829134901%_)))
                                              (let ((__tmp163442
                                                     (cons _%$%lp-hd134830134905%_
                                                           _%$%slot134832134899%_)))
                                                (declare (not safe))
                                                (_%$%loop134828134892%_
                                                 _%$%lp-tl134831134908%_
                                                 __tmp163442))))
                                          (let* ((_%$%slot134833134911%_
                                                  (reverse _%$%slot134832134899%_))
                                                 (__tmp163443
                                                  (foldr (lambda (_%$%g134942134945%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g134943134948%_)
                   (cons _%$%g134942134945%_ _%$%g134943134948%_))
                 '()
                 _%$%slot134833134911%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%generate134789%_
                                             _%$%hd134820134870%_
                                             __tmp163443
                                             _%$%tl134824134883%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop134828134892%_
                               _%$%target134825134886%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g134807134839%_ _%$%g134808134843%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g134807134839%_ _%$%g134808134843%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g134807134839%_
                                                   _%$%g134808134843%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g134807134839%_
                                           _%$%g134808134843%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g134807134839%_ _%$%g134808134843%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g134807134839%_ _%$%g134808134843%_))))))
            (declare (not safe))
            (_%$%g134806134951%_ _%stx134784%_)))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#defclass/c|
      (lambda (_%$stx141367%_)
        (let* ((_%$%g141371141390%_
                (lambda (_%$%g141372141386%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g141372141386%_)))
               (_%$%g141370141447%_
                (lambda (_%$%g141372141394%_)
                  (if (gx#stx-pair? _%$%g141372141394%_)
                      (let ((_%$%e141376141397%_
                             (gx#syntax-e _%$%g141372141394%_)))
                        (let ((_%$%hd141377141401%_
                               (##car _%$%e141376141397%_))
                              (_%$%tl141378141404%_
                               (##cdr _%$%e141376141397%_)))
                          (if (gx#stx-pair? _%$%tl141378141404%_)
                              (let ((_%$%e141379141407%_
                                     (gx#syntax-e _%$%tl141378141404%_)))
                                (let ((_%$%hd141380141411%_
                                       (##car _%$%e141379141407%_))
                                      (_%$%tl141381141414%_
                                       (##cdr _%$%e141379141407%_)))
                                  (if (gx#stx-pair? _%$%tl141381141414%_)
                                      (let ((_%$%e141382141417%_
                                             (gx#syntax-e
                                              _%$%tl141381141414%_)))
                                        (let ((_%$%hd141383141421%_
                                               (##car _%$%e141382141417%_))
                                              (_%$%tl141384141424%_
                                               (##cdr _%$%e141382141417%_)))
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'declare-class/c)
                                                (cons '#f
                                                      (cons _%$%hd141380141411%_
                                                            (cons _%$%hd141383141421%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%tl141384141424%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g141371141390%_
                                         _%$%g141372141394%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g141371141390%_ _%$%g141372141394%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g141371141390%_ _%$%g141372141394%_))))))
          (declare (not safe))
          (_%$%g141370141447%_ _%$stx141367%_))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#defstruct/c|
      (lambda (_%$stx141451%_)
        (let* ((_%$%g141455141474%_
                (lambda (_%$%g141456141470%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g141456141470%_)))
               (_%$%g141454141531%_
                (lambda (_%$%g141456141478%_)
                  (if (gx#stx-pair? _%$%g141456141478%_)
                      (let ((_%$%e141460141481%_
                             (gx#syntax-e _%$%g141456141478%_)))
                        (let ((_%$%hd141461141485%_
                               (##car _%$%e141460141481%_))
                              (_%$%tl141462141488%_
                               (##cdr _%$%e141460141481%_)))
                          (if (gx#stx-pair? _%$%tl141462141488%_)
                              (let ((_%$%e141463141491%_
                                     (gx#syntax-e _%$%tl141462141488%_)))
                                (let ((_%$%hd141464141495%_
                                       (##car _%$%e141463141491%_))
                                      (_%$%tl141465141498%_
                                       (##cdr _%$%e141463141491%_)))
                                  (if (gx#stx-pair? _%$%tl141465141498%_)
                                      (let ((_%$%e141466141501%_
                                             (gx#syntax-e
                                              _%$%tl141465141498%_)))
                                        (let ((_%$%hd141467141505%_
                                               (##car _%$%e141466141501%_))
                                              (_%$%tl141468141508%_
                                               (##cdr _%$%e141466141501%_)))
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'defclass/c)
                                                (cons _%$%hd141464141495%_
                                                      (cons _%$%hd141467141505%_
                                                            (cons 'struct:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons '#t _%$%tl141468141508%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g141455141474%_
                                         _%$%g141456141478%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g141455141474%_ _%$%g141456141478%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g141455141474%_ _%$%g141456141478%_))))))
          (declare (not safe))
          (_%$%g141454141531%_ _%$stx141451%_))))))
