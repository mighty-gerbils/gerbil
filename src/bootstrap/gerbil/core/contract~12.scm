(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163065_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163068_|
    (##structure
     gx#syntax-quote::t
     'quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163069_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163072_|
    (##structure
     gx#syntax-quote::t
     'unchecked-quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163073_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163077_|
    (##structure
     gx#syntax-quote::t
     '@method
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163080_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163088_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163103_|
    (##structure
     gx#syntax-quote::t
     'quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163107_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163113_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163114_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163144_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163149_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g163150_|
    (##structure
     gx#syntax-quote::t
     'lambda/c
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/contract~TypedDefinitions[:0:]#with-procedure-signature|
      |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-signature|)
    (define |gerbil/core/contract~TypedDefinitions[:0:]#with-quantified-call-contract|
      |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-quantified-call-contract|)
    (define |gerbil/core/contract~TypedDefinitions[:0:]#with-procedure-contract|
      |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-contract|)
    (define |gerbil/core/contract~TypedDefinitions[:0:]#with-procedure-unchecked-contract|
      |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-unchecked-contract|)
    (define |gerbil/core/contract~TypedDefinitions[:0:]#lambda/c|
      (lambda (_%stx124264%_)
        (letrec* ((_%make-lambda__148047148049%_
                   (lambda (_%signature125058%_
                            _%return125060%_
                            _%body125061%_
                            _%options125062%_)
                     (let ()
                       (declare (not safe))
                       (|gerbil/core/contract~Interface[1]#check-signature!__%|
                        '#f
                        absent-value
                        absent-value
                        _%stx124264%_
                        _%signature125058%_
                        _%return125060%_))
                     (let* ((_%$%g125064125109%_
                             (lambda (_%$%g125065125105%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g125065125105%_)))
                            (_%$%g125063125276%_
                             (lambda (_%$%g125065125113%_)
                               (if (gx#stx-pair? _%$%g125065125113%_)
                                   (let ((_%$%e125071125116%_
                                          (gx#syntax-e _%$%g125065125113%_)))
                                     (let ((_%$%hd125072125120%_
                                            (##car _%$%e125071125116%_))
                                           (_%$%tl125073125123%_
                                            (##cdr _%$%e125071125116%_)))
                                       (if (gx#stx-pair? _%$%tl125073125123%_)
                                           (let ((_%$%e125074125126%_
                                                  (gx#syntax-e
                                                   _%$%tl125073125123%_)))
                                             (let ((_%$%hd125075125130%_
                                                    (##car _%$%e125074125126%_))
                                                   (_%$%tl125076125133%_
                                                    (##cdr _%$%e125074125126%_)))
                                               (if (gx#stx-pair?
                                                    _%$%tl125076125133%_)
                                                   (let ((_%$%e125077125136%_
                                                          (gx#syntax-e
                                                           _%$%tl125076125133%_)))
                                                     (let ((_%$%hd125078125140%_
                                                            (##car _%$%e125077125136%_))
                                                           (_%$%tl125079125143%_
                                                            (##cdr _%$%e125077125136%_)))
                                                       (if (gx#stx-pair?
                                                            _%$%tl125079125143%_)
                                                           (let ((_%$%e125080125146%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl125079125143%_)))
                     (let ((_%$%hd125081125150%_ (##car _%$%e125080125146%_))
                           (_%$%tl125082125153%_ (##cdr _%$%e125080125146%_)))
                       (if (gx#stx-pair/null? _%$%hd125081125150%_)
                           (let ((_g163042_
                                  (gx#syntax-split-splice
                                   _%$%hd125081125150%_
                                   '0)))
                             (begin
                               (let ((_g163043_
                                      (if (##values? _g163042_)
                                          (##values-length _g163042_)
                                          1)))
                                 (if (not (##fx= _g163043_ 2))
                                     (error "Context expects 2 values"
                                            _g163043_)))
                               (let ((_%$%target125083125156%_
                                      (##values-ref _g163042_ 0))
                                     (_%$%tl125085125159%_
                                      (##values-ref _g163042_ 1)))
                                 (if (gx#stx-null? _%$%tl125085125159%_)
                                     (letrec ((_%$%loop125086125162%_
                                               (lambda (_%$%hd125084125166%_
                                                        _%$%option125090125169%_)
                                                 (if (gx#stx-pair?
                                                      _%$%hd125084125166%_)
                                                     (let ((_%$%e125087125171%_
                                                            (gx#syntax-e
                                                             _%$%hd125084125166%_)))
                                                       (let ((_%$%lp-hd125088125175%_
                                                              (##car _%$%e125087125171%_))
                                                             (_%$%lp-tl125089125178%_
                                                              (##cdr _%$%e125087125171%_)))
                                                         (let ((__tmp163044
                                                                (cons _%$%lp-hd125088125175%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%option125090125169%_)))
                   (declare (not safe))
                   (_%$%loop125086125162%_
                    _%$%lp-tl125089125178%_
                    __tmp163044))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%option125091125181%_
                                                            (reverse _%$%option125090125169%_)))
                                                       (if (gx#stx-pair?
                                                            _%$%tl125082125153%_)
                                                           (let ((_%$%e125092125184%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl125082125153%_)))
                     (let ((_%$%hd125093125188%_ (##car _%$%e125092125184%_))
                           (_%$%tl125094125191%_ (##cdr _%$%e125092125184%_)))
                       (if (gx#stx-pair/null? _%$%hd125093125188%_)
                           (let ((_g163045_
                                  (gx#syntax-split-splice
                                   _%$%hd125093125188%_
                                   '0)))
                             (begin
                               (let ((_g163046_
                                      (if (##values? _g163045_)
                                          (##values-length _g163045_)
                                          1)))
                                 (if (not (##fx= _g163046_ 2))
                                     (error "Context expects 2 values"
                                            _g163046_)))
                               (let ((_%$%target125095125194%_
                                      (##values-ref _g163045_ 0))
                                     (_%$%tl125097125197%_
                                      (##values-ref _g163045_ 1)))
                                 (if (gx#stx-null? _%$%tl125097125197%_)
                                     (letrec ((_%$%loop125098125200%_
                                               (lambda (_%$%hd125096125204%_
                                                        _%$%body125102125207%_)
                                                 (if (gx#stx-pair?
                                                      _%$%hd125096125204%_)
                                                     (let ((_%$%e125099125209%_
                                                            (gx#syntax-e
                                                             _%$%hd125096125204%_)))
                                                       (let ((_%$%lp-hd125100125213%_
                                                              (##car _%$%e125099125209%_))
                                                             (_%$%lp-tl125101125216%_
                                                              (##cdr _%$%e125099125209%_)))
                                                         (let ((__tmp163047
                                                                (cons _%$%lp-hd125100125213%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%body125102125207%_)))
                   (declare (not safe))
                   (_%$%loop125098125200%_
                    _%$%lp-tl125101125216%_
                    __tmp163047))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%body125103125219%_
                                                            (reverse _%$%body125102125207%_)))
                                                       (if (gx#stx-null?
                                                            _%$%tl125094125191%_)
                                                           (gx#stx-wrap-source
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'lambda)
                          (cons _%$%hd125072125120%_
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             'with-procedure-signature)
                                            (cons (cons _%$%hd125075125130%_
                                                        (cons _%$%hd125078125140%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'with-procedure-contract)
                                                              (foldr (lambda (_%$%g125259125264%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g125260125267%_)
                               (cons _%$%g125259125264%_ _%$%g125260125267%_))
                             (cons _%$%hd125075125130%_
                                   (foldr (lambda (_%$%g125261125270%_
                                                   _%$%g125262125273%_)
                                            (cons _%$%g125261125270%_
                                                  _%$%g125262125273%_))
                                          '()
                                          _%$%body125103125219%_))
                             _%$%option125091125181%_))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    (gx#stx-source _%stx124264%_))
                   (let ()
                     (declare (not safe))
                     (_%$%g125064125109%_ _%$%g125065125113%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop125098125200%_
                                          _%$%target125095125194%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g125064125109%_
                                        _%$%g125065125113%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g125064125109%_ _%$%g125065125113%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g125064125109%_ _%$%g125065125113%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop125086125162%_
                                          _%$%target125083125156%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g125064125109%_
                                        _%$%g125065125113%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g125064125109%_ _%$%g125065125113%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g125064125109%_ _%$%g125065125113%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g125064125109%_
                                                      _%$%g125065125113%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g125064125109%_
                                              _%$%g125065125113%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g125064125109%_
                                      _%$%g125065125113%_)))))
                            (__tmp163048
                             (list (let ((__tmp163049
                                          (gx#stx-pair? _%options125062%_)))
                                     (declare (not safe))
                                     (|gerbil/core/contract~Interface[1]#signature-arguments-in__%|
                                      _%signature125058%_
                                      __tmp163049))
                                   _%signature125058%_
                                   _%return125060%_
                                   _%options125062%_
                                   _%body125061%_)))
                       (declare (not safe))
                       (_%$%g125063125276%_ __tmp163048))))
                  (_%make-lambda__0__148050148051%_
                   (lambda (_%signature125284%_
                            _%return125286%_
                            _%body125287%_)
                     (let ((_%options125289%_ '()))
                       (declare (not safe))
                       (_%make-lambda__148047148049%_
                        _%signature125284%_
                        _%return125286%_
                        _%body125287%_
                        _%options125289%_))))
                  (_%make-lambda124267%_
                   (lambda (_g163050_
                            _g163051_
                            _g163052_
                            #!optional
                            (_g163053_ '#!missing-argument))
                     (cond ((##eq? _g163053_ '#!missing-argument)
                            ((lambda (_%signature125284%_
                                      _%return125286%_
                                      _%body125287%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-lambda__0__148050148051%_
                                  _%signature125284%_
                                  _%return125286%_
                                  _%body125287%_)))
                             _g163050_
                             _g163051_
                             _g163052_))
                           (else
                            ((lambda (_%signature125292%_
                                      _%return125294%_
                                      _%body125295%_
                                      _%options125296%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-lambda__148047148049%_
                                  _%signature125292%_
                                  _%return125294%_
                                  _%body125295%_
                                  _%options125296%_)))
                             _g163050_
                             _g163051_
                             _g163052_
                             _g163053_))))))
          (let* ((_%__stx157773157775%_ _%stx124264%_)
                 (_%$%g124275124417%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx157773157775%_))))
            (let ((_%__kont157776157777%_
                   (lambda (_%$%g124277125018%_
                            _%$%g124278125020%_
                            _%$%g124279125021%_)
                     (let ((__tmp163055
                            (foldr (lambda (_%$%g125044125047%_
                                            _%$%g125045125050%_)
                                     (cons _%$%g125044125047%_
                                           _%$%g125045125050%_))
                                   '()
                                   _%$%g124277125018%_))
                           (__tmp163054
                            (cons (gx#datum->syntax
                                   '#f
                                   'unchecked-quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__148047148049%_
                        _%$%g124279125021%_
                        _%$%g124278125020%_
                        __tmp163055
                        __tmp163054))))
                  (_%__kont157780157781%_
                   (lambda (_%$%g124304124904%_ _%$%g124305124906%_)
                     (let ((__tmp163057
                            (foldr (lambda (_%$%g124924124927%_
                                            _%$%g124925124930%_)
                                     (cons _%$%g124924124927%_
                                           _%$%g124925124930%_))
                                   '()
                                   _%$%g124304124904%_))
                           (__tmp163056
                            (cons (gx#datum->syntax
                                   '#f
                                   'unchecked-quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__148047148049%_
                        _%$%g124305124906%_
                        '#f
                        __tmp163057
                        __tmp163056))))
                  (_%__kont157784157785%_
                   (lambda (_%$%g124324124804%_
                            _%$%g124325124806%_
                            _%$%g124326124807%_)
                     (let ((__tmp163059
                            (foldr (lambda (_%$%g124830124833%_
                                            _%$%g124831124836%_)
                                     (cons _%$%g124830124833%_
                                           _%$%g124831124836%_))
                                   '()
                                   _%$%g124324124804%_))
                           (__tmp163058
                            (cons (gx#datum->syntax '#f 'quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__148047148049%_
                        _%$%g124326124807%_
                        _%$%g124325124806%_
                        __tmp163059
                        __tmp163058))))
                  (_%__kont157788157789%_
                   (lambda (_%$%g124351124690%_ _%$%g124352124692%_)
                     (let ((__tmp163061
                            (foldr (lambda (_%$%g124710124713%_
                                            _%$%g124711124716%_)
                                     (cons _%$%g124710124713%_
                                           _%$%g124711124716%_))
                                   '()
                                   _%$%g124351124690%_))
                           (__tmp163060
                            (cons (gx#datum->syntax '#f 'quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__148047148049%_
                        _%$%g124352124692%_
                        '#f
                        __tmp163061
                        __tmp163060))))
                  (_%__kont157792157793%_
                   (lambda (_%$%g124371124584%_
                            _%$%g124372124586%_
                            _%$%g124373124587%_)
                     (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                          _%$%g124373124587%_)
                         (let ((__tmp163062
                                (foldr (lambda (_%$%g124608124611%_
                                                _%$%g124609124614%_)
                                         (cons _%$%g124608124611%_
                                               _%$%g124609124614%_))
                                       '()
                                       _%$%g124371124584%_)))
                           (declare (not safe))
                           (_%make-lambda__0__148050148051%_
                            _%$%g124373124587%_
                            _%$%g124372124586%_
                            __tmp163062))
                         (cons (gx#datum->syntax '#f 'lambda)
                               (cons _%$%g124373124587%_
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'with-procedure-signature)
                                                 (cons (cons '#f
                                                             (cons _%$%g124372124586%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (foldr (lambda (_%$%g124616124619%_ _%$%g124617124622%_)
                        (cons _%$%g124616124619%_ _%$%g124617124622%_))
                      '()
                      _%$%g124371124584%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))))))
                  (_%__kont157796157797%_
                   (lambda (_%$%g124395124472%_ _%$%g124396124474%_)
                     (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                          _%$%g124396124474%_)
                         (cons (gx#datum->syntax '#f 'lambda/c)
                               (cons _%$%g124396124474%_
                                     (cons (gx#datum->syntax '#f '=>)
                                           (cons '#f
                                                 (foldr (lambda (_%$%g124492124495%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g124493124498%_)
                  (cons _%$%g124492124495%_ _%$%g124493124498%_))
                '()
                _%$%g124395124472%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (cons (gx#datum->syntax '#f 'lambda)
                               (cons _%$%g124396124474%_
                                     (foldr (lambda (_%$%g124500124503%_
                                                     _%$%g124501124506%_)
                                              (cons _%$%g124500124503%_
                                                    _%$%g124501124506%_))
                                            '()
                                            _%$%g124395124472%_)))))))
              (let* ((_%__match158008158009%_
                      (lambda (_%$%e124397124424%_
                               _%$%hd124398124428%_
                               _%$%tl124399124431%_
                               _%$%e124400124434%_
                               _%$%hd124401124438%_
                               _%$%tl124402124441%_
                               _%__splice157798157799%_
                               _%$%target124403124444%_
                               _%$%tl124405124447%_)
                        (letrec ((_%$%loop124406124450%_
                                  (lambda (_%$%hd124404124454%_
                                           _%$%body124410124457%_)
                                    (if (gx#stx-pair? _%$%hd124404124454%_)
                                        (let ((_%$%e124407124459%_
                                               (gx#syntax-e
                                                _%$%hd124404124454%_)))
                                          (let ((_%$%lp-tl124409124466%_
                                                 (##cdr _%$%e124407124459%_))
                                                (_%$%lp-hd124408124463%_
                                                 (##car _%$%e124407124459%_)))
                                            (let ((__tmp163063
                                                   (cons _%$%lp-hd124408124463%_
                                                         _%$%body124410124457%_)))
                                              (declare (not safe))
                                              (_%$%loop124406124450%_
                                               _%$%lp-tl124409124466%_
                                               __tmp163063))))
                                        (let ((_%$%body124411124469%_
                                               (reverse _%$%body124410124457%_)))
                                          (_%__kont157796157797%_
                                           _%$%body124411124469%_
                                           _%$%hd124401124438%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop124406124450%_
                             _%$%target124403124444%_
                             '())))))
                     (_%__match158000158001%_
                      (lambda (_%$%e124397124424%_
                               _%$%hd124398124428%_
                               _%$%tl124399124431%_
                               _%$%e124400124434%_
                               _%$%hd124401124438%_
                               _%$%tl124402124441%_)
                        (if (gx#stx-pair/null? _%$%tl124402124441%_)
                            (let ((_%__splice157798157799%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl124402124441%_
                                    '0)))
                              (let ((_%$%tl124405124447%_
                                     (##vector-ref
                                      _%__splice157798157799%_
                                      '1))
                                    (_%$%target124403124444%_
                                     (##vector-ref
                                      _%__splice157798157799%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl124405124447%_)
                                    (_%__match158008158009%_
                                     _%$%e124397124424%_
                                     _%$%hd124398124428%_
                                     _%$%tl124399124431%_
                                     _%$%e124400124434%_
                                     _%$%hd124401124438%_
                                     _%$%tl124402124441%_
                                     _%__splice157798157799%_
                                     _%$%target124403124444%_
                                     _%$%tl124405124447%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g124275124417%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g124275124417%_)))))
                     (_%__match157988157989%_
                      (lambda (_%$%e124374124516%_
                               _%$%hd124375124520%_
                               _%$%tl124376124523%_
                               _%$%e124377124526%_
                               _%$%hd124378124530%_
                               _%$%tl124379124533%_
                               _%$%e124380124536%_
                               _%$%hd124381124540%_
                               _%$%tl124382124543%_
                               _%$%e124383124546%_
                               _%$%hd124384124550%_
                               _%$%tl124385124553%_
                               _%__splice157794157795%_
                               _%$%target124386124556%_
                               _%$%tl124388124559%_)
                        (letrec ((_%$%loop124389124562%_
                                  (lambda (_%$%hd124387124566%_
                                           _%$%body124393124569%_)
                                    (if (gx#stx-pair? _%$%hd124387124566%_)
                                        (let ((_%$%e124390124571%_
                                               (gx#syntax-e
                                                _%$%hd124387124566%_)))
                                          (let ((_%$%lp-tl124392124578%_
                                                 (##cdr _%$%e124390124571%_))
                                                (_%$%lp-hd124391124575%_
                                                 (##car _%$%e124390124571%_)))
                                            (let ((__tmp163064
                                                   (cons _%$%lp-hd124391124575%_
                                                         _%$%body124393124569%_)))
                                              (declare (not safe))
                                              (_%$%loop124389124562%_
                                               _%$%lp-tl124392124578%_
                                               __tmp163064))))
                                        (let ((_%$%body124394124581%_
                                               (reverse _%$%body124393124569%_)))
                                          (_%__kont157792157793%_
                                           _%$%body124394124581%_
                                           _%$%hd124384124550%_
                                           _%$%hd124378124530%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop124389124562%_
                             _%$%target124386124556%_
                             '())))))
                     (_%__match157970157971%_
                      (lambda (_%$%e124374124516%_
                               _%$%hd124375124520%_
                               _%$%tl124376124523%_
                               _%$%e124377124526%_
                               _%$%hd124378124530%_
                               _%$%tl124379124533%_
                               _%$%e124380124536%_
                               _%$%hd124381124540%_
                               _%$%tl124382124543%_)
                        (if (gx#identifier? _%$%hd124381124540%_)
                            (if (gx#free-identifier=?
                                 |gerbil/core/contract~TypedDefinitions[1]#_g163065_|
                                 _%$%hd124381124540%_)
                                (if (gx#stx-pair? _%$%tl124382124543%_)
                                    (let ((_%$%e124383124546%_
                                           (gx#syntax-e _%$%tl124382124543%_)))
                                      (let ((_%$%tl124385124553%_
                                             (##cdr _%$%e124383124546%_))
                                            (_%$%hd124384124550%_
                                             (##car _%$%e124383124546%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl124385124553%_)
                                            (let ((_%__splice157794157795%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl124385124553%_
                                                    '0)))
                                              (let ((_%$%tl124388124559%_
                                                     (##vector-ref
                                                      _%__splice157794157795%_
                                                      '1))
                                                    (_%$%target124386124556%_
                                                     (##vector-ref
                                                      _%__splice157794157795%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl124388124559%_)
                                                    (_%__match157988157989%_
                                                     _%$%e124374124516%_
                                                     _%$%hd124375124520%_
                                                     _%$%tl124376124523%_
                                                     _%$%e124377124526%_
                                                     _%$%hd124378124530%_
                                                     _%$%tl124379124533%_
                                                     _%$%e124380124536%_
                                                     _%$%hd124381124540%_
                                                     _%$%tl124382124543%_
                                                     _%$%e124383124546%_
                                                     _%$%hd124384124550%_
                                                     _%$%tl124385124553%_
                                                     _%__splice157794157795%_
                                                     _%$%target124386124556%_
                                                     _%$%tl124388124559%_)
                                                    (_%__match158000158001%_
                                                     _%$%e124374124516%_
                                                     _%$%hd124375124520%_
                                                     _%$%tl124376124523%_
                                                     _%$%e124377124526%_
                                                     _%$%hd124378124530%_
                                                     _%$%tl124379124533%_))))
                                            (_%__match158000158001%_
                                             _%$%e124374124516%_
                                             _%$%hd124375124520%_
                                             _%$%tl124376124523%_
                                             _%$%e124377124526%_
                                             _%$%hd124378124530%_
                                             _%$%tl124379124533%_))))
                                    (_%__match158000158001%_
                                     _%$%e124374124516%_
                                     _%$%hd124375124520%_
                                     _%$%tl124376124523%_
                                     _%$%e124377124526%_
                                     _%$%hd124378124530%_
                                     _%$%tl124379124533%_))
                                (_%__match158000158001%_
                                 _%$%e124374124516%_
                                 _%$%hd124375124520%_
                                 _%$%tl124376124523%_
                                 _%$%e124377124526%_
                                 _%$%hd124378124530%_
                                 _%$%tl124379124533%_))
                            (_%__match158000158001%_
                             _%$%e124374124516%_
                             _%$%hd124375124520%_
                             _%$%tl124376124523%_
                             _%$%e124377124526%_
                             _%$%hd124378124530%_
                             _%$%tl124379124533%_))))
                     (_%__match157964157965%_
                      (lambda (_%$%e124374124516%_
                               _%$%hd124375124520%_
                               _%$%tl124376124523%_
                               _%$%e124377124526%_
                               _%$%hd124378124530%_
                               _%$%tl124379124533%_)
                        (if (gx#stx-pair? _%$%tl124379124533%_)
                            (let ((_%$%e124380124536%_
                                   (gx#syntax-e _%$%tl124379124533%_)))
                              (let ((_%$%tl124382124543%_
                                     (##cdr _%$%e124380124536%_))
                                    (_%$%hd124381124540%_
                                     (##car _%$%e124380124536%_)))
                                (if (gx#identifier? _%$%hd124381124540%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g163065_|
                                         _%$%hd124381124540%_)
                                        (if (gx#stx-pair? _%$%tl124382124543%_)
                                            (let ((_%$%e124383124546%_
                                                   (gx#syntax-e
                                                    _%$%tl124382124543%_)))
                                              (let ((_%$%tl124385124553%_
                                                     (##cdr _%$%e124383124546%_))
                                                    (_%$%hd124384124550%_
                                                     (##car _%$%e124383124546%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl124385124553%_)
                                                    (let ((_%__splice157794157795%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl124385124553%_
                                                            '0)))
                                                      (let ((_%$%tl124388124559%_
                                                             (##vector-ref
                                                              _%__splice157794157795%_
                                                              '1))
                                                            (_%$%target124386124556%_
                                                             (##vector-ref
                                                              _%__splice157794157795%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl124388124559%_)
                                                            (_%__match157988157989%_
                                                             _%$%e124374124516%_
                                                             _%$%hd124375124520%_
                                                             _%$%tl124376124523%_
                                                             _%$%e124377124526%_
                                                             _%$%hd124378124530%_
                                                             _%$%tl124379124533%_
                                                             _%$%e124380124536%_
                                                             _%$%hd124381124540%_
                                                             _%$%tl124382124543%_
                                                             _%$%e124383124546%_
                                                             _%$%hd124384124550%_
                                                             _%$%tl124385124553%_
                                                             _%__splice157794157795%_
                                                             _%$%target124386124556%_
                                                             _%$%tl124388124559%_)
                                                            (_%__match158000158001%_
                                                             _%$%e124374124516%_
                                                             _%$%hd124375124520%_
                                                             _%$%tl124376124523%_
                                                             _%$%e124377124526%_
                                                             _%$%hd124378124530%_
                                                             _%$%tl124379124533%_))))
                                                    (_%__match158000158001%_
                                                     _%$%e124374124516%_
                                                     _%$%hd124375124520%_
                                                     _%$%tl124376124523%_
                                                     _%$%e124377124526%_
                                                     _%$%hd124378124530%_
                                                     _%$%tl124379124533%_))))
                                            (_%__match158000158001%_
                                             _%$%e124374124516%_
                                             _%$%hd124375124520%_
                                             _%$%tl124376124523%_
                                             _%$%e124377124526%_
                                             _%$%hd124378124530%_
                                             _%$%tl124379124533%_))
                                        (_%__match158000158001%_
                                         _%$%e124374124516%_
                                         _%$%hd124375124520%_
                                         _%$%tl124376124523%_
                                         _%$%e124377124526%_
                                         _%$%hd124378124530%_
                                         _%$%tl124379124533%_))
                                    (_%__match158000158001%_
                                     _%$%e124374124516%_
                                     _%$%hd124375124520%_
                                     _%$%tl124376124523%_
                                     _%$%e124377124526%_
                                     _%$%hd124378124530%_
                                     _%$%tl124379124533%_))))
                            (_%__match158000158001%_
                             _%$%e124374124516%_
                             _%$%hd124375124520%_
                             _%$%tl124376124523%_
                             _%$%e124377124526%_
                             _%$%hd124378124530%_
                             _%$%tl124379124533%_))))
                     (_%__match157952157953%_
                      (lambda (_%$%e124353124632%_
                               _%$%hd124354124636%_
                               _%$%tl124355124639%_
                               _%$%e124356124642%_
                               _%$%hd124357124646%_
                               _%$%tl124358124649%_
                               _%$%e124359124652%_
                               _%$%hd124360124656%_
                               _%$%tl124361124659%_
                               _%__splice157790157791%_
                               _%$%target124362124662%_
                               _%$%tl124364124665%_)
                        (letrec ((_%$%loop124365124668%_
                                  (lambda (_%$%hd124363124672%_
                                           _%$%body124369124675%_)
                                    (if (gx#stx-pair? _%$%hd124363124672%_)
                                        (let ((_%$%e124366124677%_
                                               (gx#syntax-e
                                                _%$%hd124363124672%_)))
                                          (let ((_%$%lp-tl124368124684%_
                                                 (##cdr _%$%e124366124677%_))
                                                (_%$%lp-hd124367124681%_
                                                 (##car _%$%e124366124677%_)))
                                            (let ((__tmp163066
                                                   (cons _%$%lp-hd124367124681%_
                                                         _%$%body124369124675%_)))
                                              (declare (not safe))
                                              (_%$%loop124365124668%_
                                               _%$%lp-tl124368124684%_
                                               __tmp163066))))
                                        (let ((_%$%body124370124687%_
                                               (reverse _%$%body124369124675%_)))
                                          (_%__kont157788157789%_
                                           _%$%body124370124687%_
                                           _%$%hd124360124656%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop124365124668%_
                             _%$%target124362124662%_
                             '())))))
                     (_%__match157944157945%_
                      (lambda (_%$%e124353124632%_
                               _%$%hd124354124636%_
                               _%$%tl124355124639%_
                               _%$%e124356124642%_
                               _%$%hd124357124646%_
                               _%$%tl124358124649%_
                               _%$%e124359124652%_
                               _%$%hd124360124656%_
                               _%$%tl124361124659%_)
                        (if (gx#stx-pair/null? _%$%tl124361124659%_)
                            (let ((_%__splice157790157791%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl124361124659%_
                                    '0)))
                              (let ((_%$%tl124364124665%_
                                     (##vector-ref
                                      _%__splice157790157791%_
                                      '1))
                                    (_%$%target124362124662%_
                                     (##vector-ref
                                      _%__splice157790157791%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl124364124665%_)
                                    (_%__match157952157953%_
                                     _%$%e124353124632%_
                                     _%$%hd124354124636%_
                                     _%$%tl124355124639%_
                                     _%$%e124356124642%_
                                     _%$%hd124357124646%_
                                     _%$%tl124358124649%_
                                     _%$%e124359124652%_
                                     _%$%hd124360124656%_
                                     _%$%tl124361124659%_
                                     _%__splice157790157791%_
                                     _%$%target124362124662%_
                                     _%$%tl124364124665%_)
                                    (_%__match157970157971%_
                                     _%$%e124353124632%_
                                     _%$%hd124354124636%_
                                     _%$%tl124355124639%_
                                     _%$%e124356124642%_
                                     _%$%hd124357124646%_
                                     _%$%tl124358124649%_
                                     _%$%e124359124652%_
                                     _%$%hd124360124656%_
                                     _%$%tl124361124659%_))))
                            (_%__match157970157971%_
                             _%$%e124353124632%_
                             _%$%hd124354124636%_
                             _%$%tl124355124639%_
                             _%$%e124356124642%_
                             _%$%hd124357124646%_
                             _%$%tl124358124649%_
                             _%$%e124359124652%_
                             _%$%hd124360124656%_
                             _%$%tl124361124659%_))))
                     (_%__match157922157923%_
                      (lambda (_%$%e124327124726%_
                               _%$%hd124328124730%_
                               _%$%tl124329124733%_
                               _%$%e124330124736%_
                               _%$%hd124331124740%_
                               _%$%tl124332124743%_
                               _%$%e124333124746%_
                               _%$%hd124334124750%_
                               _%$%tl124335124753%_
                               _%$%e124336124756%_
                               _%$%hd124337124760%_
                               _%$%tl124338124763%_
                               _%$%e124339124766%_
                               _%$%hd124340124770%_
                               _%$%tl124341124773%_
                               _%__splice157786157787%_
                               _%$%target124342124776%_
                               _%$%tl124344124779%_)
                        (letrec ((_%$%loop124345124782%_
                                  (lambda (_%$%hd124343124786%_
                                           _%$%body124349124789%_)
                                    (if (gx#stx-pair? _%$%hd124343124786%_)
                                        (let ((_%$%e124346124791%_
                                               (gx#syntax-e
                                                _%$%hd124343124786%_)))
                                          (let ((_%$%lp-tl124348124798%_
                                                 (##cdr _%$%e124346124791%_))
                                                (_%$%lp-hd124347124795%_
                                                 (##car _%$%e124346124791%_)))
                                            (let ((__tmp163067
                                                   (cons _%$%lp-hd124347124795%_
                                                         _%$%body124349124789%_)))
                                              (declare (not safe))
                                              (_%$%loop124345124782%_
                                               _%$%lp-tl124348124798%_
                                               __tmp163067))))
                                        (let ((_%$%body124350124801%_
                                               (reverse _%$%body124349124789%_)))
                                          (_%__kont157784157785%_
                                           _%$%body124350124801%_
                                           _%$%hd124340124770%_
                                           _%$%hd124334124750%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop124345124782%_
                             _%$%target124342124776%_
                             '())))))
                     (_%__match157890157891%_
                      (lambda (_%$%e124327124726%_
                               _%$%hd124328124730%_
                               _%$%tl124329124733%_
                               _%$%e124330124736%_
                               _%$%hd124331124740%_
                               _%$%tl124332124743%_)
                        (if (gx#free-identifier=?
                             |gerbil/core/contract~TypedDefinitions[1]#_g163068_|
                             _%$%hd124331124740%_)
                            (if (gx#stx-pair? _%$%tl124332124743%_)
                                (let ((_%$%e124333124746%_
                                       (gx#syntax-e _%$%tl124332124743%_)))
                                  (let ((_%$%tl124335124753%_
                                         (##cdr _%$%e124333124746%_))
                                        (_%$%hd124334124750%_
                                         (##car _%$%e124333124746%_)))
                                    (if (gx#stx-pair? _%$%tl124335124753%_)
                                        (let ((_%$%e124336124756%_
                                               (gx#syntax-e
                                                _%$%tl124335124753%_)))
                                          (let ((_%$%tl124338124763%_
                                                 (##cdr _%$%e124336124756%_))
                                                (_%$%hd124337124760%_
                                                 (##car _%$%e124336124756%_)))
                                            (if (gx#identifier?
                                                 _%$%hd124337124760%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/contract~TypedDefinitions[1]#_g163069_|
                                                     _%$%hd124337124760%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl124338124763%_)
                                                        (let ((_%$%e124339124766%_
                                                               (gx#syntax-e
                                                                _%$%tl124338124763%_)))
                                                          (let ((_%$%tl124341124773%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e124339124766%_))
                        (_%$%hd124340124770%_ (##car _%$%e124339124766%_)))
                    (if (gx#stx-pair/null? _%$%tl124341124773%_)
                        (let ((_%__splice157786157787%_
                               (gx#syntax-split-splice->vector
                                _%$%tl124341124773%_
                                '0)))
                          (let ((_%$%tl124344124779%_
                                 (##vector-ref _%__splice157786157787%_ '1))
                                (_%$%target124342124776%_
                                 (##vector-ref _%__splice157786157787%_ '0)))
                            (if (gx#stx-null? _%$%tl124344124779%_)
                                (_%__match157922157923%_
                                 _%$%e124327124726%_
                                 _%$%hd124328124730%_
                                 _%$%tl124329124733%_
                                 _%$%e124330124736%_
                                 _%$%hd124331124740%_
                                 _%$%tl124332124743%_
                                 _%$%e124333124746%_
                                 _%$%hd124334124750%_
                                 _%$%tl124335124753%_
                                 _%$%e124336124756%_
                                 _%$%hd124337124760%_
                                 _%$%tl124338124763%_
                                 _%$%e124339124766%_
                                 _%$%hd124340124770%_
                                 _%$%tl124341124773%_
                                 _%__splice157786157787%_
                                 _%$%target124342124776%_
                                 _%$%tl124344124779%_)
                                (_%__match157944157945%_
                                 _%$%e124327124726%_
                                 _%$%hd124328124730%_
                                 _%$%tl124329124733%_
                                 _%$%e124330124736%_
                                 _%$%hd124331124740%_
                                 _%$%tl124332124743%_
                                 _%$%e124333124746%_
                                 _%$%hd124334124750%_
                                 _%$%tl124335124753%_))))
                        (_%__match157944157945%_
                         _%$%e124327124726%_
                         _%$%hd124328124730%_
                         _%$%tl124329124733%_
                         _%$%e124330124736%_
                         _%$%hd124331124740%_
                         _%$%tl124332124743%_
                         _%$%e124333124746%_
                         _%$%hd124334124750%_
                         _%$%tl124335124753%_))))
                (_%__match157944157945%_
                 _%$%e124327124726%_
                 _%$%hd124328124730%_
                 _%$%tl124329124733%_
                 _%$%e124330124736%_
                 _%$%hd124331124740%_
                 _%$%tl124332124743%_
                 _%$%e124333124746%_
                 _%$%hd124334124750%_
                 _%$%tl124335124753%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match157944157945%_
                                                     _%$%e124327124726%_
                                                     _%$%hd124328124730%_
                                                     _%$%tl124329124733%_
                                                     _%$%e124330124736%_
                                                     _%$%hd124331124740%_
                                                     _%$%tl124332124743%_
                                                     _%$%e124333124746%_
                                                     _%$%hd124334124750%_
                                                     _%$%tl124335124753%_))
                                                (_%__match157944157945%_
                                                 _%$%e124327124726%_
                                                 _%$%hd124328124730%_
                                                 _%$%tl124329124733%_
                                                 _%$%e124330124736%_
                                                 _%$%hd124331124740%_
                                                 _%$%tl124332124743%_
                                                 _%$%e124333124746%_
                                                 _%$%hd124334124750%_
                                                 _%$%tl124335124753%_))))
                                        (_%__match157944157945%_
                                         _%$%e124327124726%_
                                         _%$%hd124328124730%_
                                         _%$%tl124329124733%_
                                         _%$%e124330124736%_
                                         _%$%hd124331124740%_
                                         _%$%tl124332124743%_
                                         _%$%e124333124746%_
                                         _%$%hd124334124750%_
                                         _%$%tl124335124753%_))))
                                (_%__match158000158001%_
                                 _%$%e124327124726%_
                                 _%$%hd124328124730%_
                                 _%$%tl124329124733%_
                                 _%$%e124330124736%_
                                 _%$%hd124331124740%_
                                 _%$%tl124332124743%_))
                            (_%__match157964157965%_
                             _%$%e124327124726%_
                             _%$%hd124328124730%_
                             _%$%tl124329124733%_
                             _%$%e124330124736%_
                             _%$%hd124331124740%_
                             _%$%tl124332124743%_))))
                     (_%__match157876157877%_
                      (lambda (_%$%e124306124846%_
                               _%$%hd124307124850%_
                               _%$%tl124308124853%_
                               _%$%e124309124856%_
                               _%$%hd124310124860%_
                               _%$%tl124311124863%_
                               _%$%e124312124866%_
                               _%$%hd124313124870%_
                               _%$%tl124314124873%_
                               _%__splice157782157783%_
                               _%$%target124315124876%_
                               _%$%tl124317124879%_)
                        (letrec ((_%$%loop124318124882%_
                                  (lambda (_%$%hd124316124886%_
                                           _%$%body124322124889%_)
                                    (if (gx#stx-pair? _%$%hd124316124886%_)
                                        (let ((_%$%e124319124891%_
                                               (gx#syntax-e
                                                _%$%hd124316124886%_)))
                                          (let ((_%$%lp-tl124321124898%_
                                                 (##cdr _%$%e124319124891%_))
                                                (_%$%lp-hd124320124895%_
                                                 (##car _%$%e124319124891%_)))
                                            (let ((__tmp163070
                                                   (cons _%$%lp-hd124320124895%_
                                                         _%$%body124322124889%_)))
                                              (declare (not safe))
                                              (_%$%loop124318124882%_
                                               _%$%lp-tl124321124898%_
                                               __tmp163070))))
                                        (let ((_%$%body124323124901%_
                                               (reverse _%$%body124322124889%_)))
                                          (_%__kont157780157781%_
                                           _%$%body124323124901%_
                                           _%$%hd124313124870%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop124318124882%_
                             _%$%target124315124876%_
                             '())))))
                     (_%__match157868157869%_
                      (lambda (_%$%e124306124846%_
                               _%$%hd124307124850%_
                               _%$%tl124308124853%_
                               _%$%e124309124856%_
                               _%$%hd124310124860%_
                               _%$%tl124311124863%_
                               _%$%e124312124866%_
                               _%$%hd124313124870%_
                               _%$%tl124314124873%_)
                        (if (gx#stx-pair/null? _%$%tl124314124873%_)
                            (let ((_%__splice157782157783%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl124314124873%_
                                    '0)))
                              (let ((_%$%tl124317124879%_
                                     (##vector-ref
                                      _%__splice157782157783%_
                                      '1))
                                    (_%$%target124315124876%_
                                     (##vector-ref
                                      _%__splice157782157783%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl124317124879%_)
                                    (_%__match157876157877%_
                                     _%$%e124306124846%_
                                     _%$%hd124307124850%_
                                     _%$%tl124308124853%_
                                     _%$%e124309124856%_
                                     _%$%hd124310124860%_
                                     _%$%tl124311124863%_
                                     _%$%e124312124866%_
                                     _%$%hd124313124870%_
                                     _%$%tl124314124873%_
                                     _%__splice157782157783%_
                                     _%$%target124315124876%_
                                     _%$%tl124317124879%_)
                                    (_%__match157970157971%_
                                     _%$%e124306124846%_
                                     _%$%hd124307124850%_
                                     _%$%tl124308124853%_
                                     _%$%e124309124856%_
                                     _%$%hd124310124860%_
                                     _%$%tl124311124863%_
                                     _%$%e124312124866%_
                                     _%$%hd124313124870%_
                                     _%$%tl124314124873%_))))
                            (_%__match157970157971%_
                             _%$%e124306124846%_
                             _%$%hd124307124850%_
                             _%$%tl124308124853%_
                             _%$%e124309124856%_
                             _%$%hd124310124860%_
                             _%$%tl124311124863%_
                             _%$%e124312124866%_
                             _%$%hd124313124870%_
                             _%$%tl124314124873%_))))
                     (_%__match157846157847%_
                      (lambda (_%$%e124280124940%_
                               _%$%hd124281124944%_
                               _%$%tl124282124947%_
                               _%$%e124283124950%_
                               _%$%hd124284124954%_
                               _%$%tl124285124957%_
                               _%$%e124286124960%_
                               _%$%hd124287124964%_
                               _%$%tl124288124967%_
                               _%$%e124289124970%_
                               _%$%hd124290124974%_
                               _%$%tl124291124977%_
                               _%$%e124292124980%_
                               _%$%hd124293124984%_
                               _%$%tl124294124987%_
                               _%__splice157778157779%_
                               _%$%target124295124990%_
                               _%$%tl124297124993%_)
                        (letrec ((_%$%loop124298124996%_
                                  (lambda (_%$%hd124296125000%_
                                           _%$%body124302125003%_)
                                    (if (gx#stx-pair? _%$%hd124296125000%_)
                                        (let ((_%$%e124299125005%_
                                               (gx#syntax-e
                                                _%$%hd124296125000%_)))
                                          (let ((_%$%lp-tl124301125012%_
                                                 (##cdr _%$%e124299125005%_))
                                                (_%$%lp-hd124300125009%_
                                                 (##car _%$%e124299125005%_)))
                                            (let ((__tmp163071
                                                   (cons _%$%lp-hd124300125009%_
                                                         _%$%body124302125003%_)))
                                              (declare (not safe))
                                              (_%$%loop124298124996%_
                                               _%$%lp-tl124301125012%_
                                               __tmp163071))))
                                        (let ((_%$%body124303125015%_
                                               (reverse _%$%body124302125003%_)))
                                          (_%__kont157776157777%_
                                           _%$%body124303125015%_
                                           _%$%hd124293124984%_
                                           _%$%hd124287124964%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop124298124996%_
                             _%$%target124295124990%_
                             '()))))))
                (if (gx#stx-pair? _%__stx157773157775%_)
                    (let ((_%$%e124280124940%_
                           (gx#syntax-e _%__stx157773157775%_)))
                      (let ((_%$%tl124282124947%_ (##cdr _%$%e124280124940%_))
                            (_%$%hd124281124944%_ (##car _%$%e124280124940%_)))
                        (if (gx#stx-pair? _%$%tl124282124947%_)
                            (let ((_%$%e124283124950%_
                                   (gx#syntax-e _%$%tl124282124947%_)))
                              (let ((_%$%tl124285124957%_
                                     (##cdr _%$%e124283124950%_))
                                    (_%$%hd124284124954%_
                                     (##car _%$%e124283124950%_)))
                                (if (gx#identifier? _%$%hd124284124954%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g163072_|
                                         _%$%hd124284124954%_)
                                        (if (gx#stx-pair? _%$%tl124285124957%_)
                                            (let ((_%$%e124286124960%_
                                                   (gx#syntax-e
                                                    _%$%tl124285124957%_)))
                                              (let ((_%$%tl124288124967%_
                                                     (##cdr _%$%e124286124960%_))
                                                    (_%$%hd124287124964%_
                                                     (##car _%$%e124286124960%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl124288124967%_)
                                                    (let ((_%$%e124289124970%_
                                                           (gx#syntax-e
                                                            _%$%tl124288124967%_)))
                                                      (let ((_%$%tl124291124977%_
                                                             (##cdr _%$%e124289124970%_))
                                                            (_%$%hd124290124974%_
                                                             (##car _%$%e124289124970%_)))
                                                        (if (gx#identifier?
                                                             _%$%hd124290124974%_)
                                                            (if (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         |gerbil/core/contract~TypedDefinitions[1]#_g163073_|
                         _%$%hd124290124974%_)
                        (if (gx#stx-pair? _%$%tl124291124977%_)
                            (let ((_%$%e124292124980%_
                                   (gx#syntax-e _%$%tl124291124977%_)))
                              (let ((_%$%tl124294124987%_
                                     (##cdr _%$%e124292124980%_))
                                    (_%$%hd124293124984%_
                                     (##car _%$%e124292124980%_)))
                                (if (gx#stx-pair/null? _%$%tl124294124987%_)
                                    (let ((_%__splice157778157779%_
                                           (gx#syntax-split-splice->vector
                                            _%$%tl124294124987%_
                                            '0)))
                                      (let ((_%$%tl124297124993%_
                                             (##vector-ref
                                              _%__splice157778157779%_
                                              '1))
                                            (_%$%target124295124990%_
                                             (##vector-ref
                                              _%__splice157778157779%_
                                              '0)))
                                        (if (gx#stx-null? _%$%tl124297124993%_)
                                            (_%__match157846157847%_
                                             _%$%e124280124940%_
                                             _%$%hd124281124944%_
                                             _%$%tl124282124947%_
                                             _%$%e124283124950%_
                                             _%$%hd124284124954%_
                                             _%$%tl124285124957%_
                                             _%$%e124286124960%_
                                             _%$%hd124287124964%_
                                             _%$%tl124288124967%_
                                             _%$%e124289124970%_
                                             _%$%hd124290124974%_
                                             _%$%tl124291124977%_
                                             _%$%e124292124980%_
                                             _%$%hd124293124984%_
                                             _%$%tl124294124987%_
                                             _%__splice157778157779%_
                                             _%$%target124295124990%_
                                             _%$%tl124297124993%_)
                                            (_%__match157868157869%_
                                             _%$%e124280124940%_
                                             _%$%hd124281124944%_
                                             _%$%tl124282124947%_
                                             _%$%e124283124950%_
                                             _%$%hd124284124954%_
                                             _%$%tl124285124957%_
                                             _%$%e124286124960%_
                                             _%$%hd124287124964%_
                                             _%$%tl124288124967%_))))
                                    (_%__match157868157869%_
                                     _%$%e124280124940%_
                                     _%$%hd124281124944%_
                                     _%$%tl124282124947%_
                                     _%$%e124283124950%_
                                     _%$%hd124284124954%_
                                     _%$%tl124285124957%_
                                     _%$%e124286124960%_
                                     _%$%hd124287124964%_
                                     _%$%tl124288124967%_))))
                            (_%__match157868157869%_
                             _%$%e124280124940%_
                             _%$%hd124281124944%_
                             _%$%tl124282124947%_
                             _%$%e124283124950%_
                             _%$%hd124284124954%_
                             _%$%tl124285124957%_
                             _%$%e124286124960%_
                             _%$%hd124287124964%_
                             _%$%tl124288124967%_))
                        (_%__match157868157869%_
                         _%$%e124280124940%_
                         _%$%hd124281124944%_
                         _%$%tl124282124947%_
                         _%$%e124283124950%_
                         _%$%hd124284124954%_
                         _%$%tl124285124957%_
                         _%$%e124286124960%_
                         _%$%hd124287124964%_
                         _%$%tl124288124967%_))
                    (_%__match157868157869%_
                     _%$%e124280124940%_
                     _%$%hd124281124944%_
                     _%$%tl124282124947%_
                     _%$%e124283124950%_
                     _%$%hd124284124954%_
                     _%$%tl124285124957%_
                     _%$%e124286124960%_
                     _%$%hd124287124964%_
                     _%$%tl124288124967%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match157868157869%_
                                                     _%$%e124280124940%_
                                                     _%$%hd124281124944%_
                                                     _%$%tl124282124947%_
                                                     _%$%e124283124950%_
                                                     _%$%hd124284124954%_
                                                     _%$%tl124285124957%_
                                                     _%$%e124286124960%_
                                                     _%$%hd124287124964%_
                                                     _%$%tl124288124967%_))))
                                            (_%__match158000158001%_
                                             _%$%e124280124940%_
                                             _%$%hd124281124944%_
                                             _%$%tl124282124947%_
                                             _%$%e124283124950%_
                                             _%$%hd124284124954%_
                                             _%$%tl124285124957%_))
                                        (_%__match157890157891%_
                                         _%$%e124280124940%_
                                         _%$%hd124281124944%_
                                         _%$%tl124282124947%_
                                         _%$%e124283124950%_
                                         _%$%hd124284124954%_
                                         _%$%tl124285124957%_))
                                    (_%__match157964157965%_
                                     _%$%e124280124940%_
                                     _%$%hd124281124944%_
                                     _%$%tl124282124947%_
                                     _%$%e124283124950%_
                                     _%$%hd124284124954%_
                                     _%$%tl124285124957%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g124275124417%_)))))
                    (let () (declare (not safe)) (_%$%g124275124417%_)))))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#def*/c|
      (lambda (_%$stx125308%_)
        (let* ((_%__stx158011158013%_ _%$stx125308%_)
               (_%$%g125313125370%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx158011158013%_))))
          (let ((_%__kont158014158015%_
                 (lambda (_%$%g125315125556%_
                          _%$%g125316125558%_
                          _%$%g125317125559%_)
                   (cons (gx#datum->syntax '#f 'def/c)
                         (cons (cons (gx#datum->syntax '#f '@method)
                                     (foldr (lambda (_%$%g125584125589%_
                                                     _%$%g125585125592%_)
                                              (cons _%$%g125584125589%_
                                                    _%$%g125585125592%_))
                                            '()
                                            _%$%g125317125559%_))
                               (cons _%$%g125316125558%_
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'case-lambda/c)
                                                 (foldr (lambda (_%$%g125586125595%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g125587125598%_)
                  (cons _%$%g125586125595%_ _%$%g125587125598%_))
                '()
                _%$%g125315125556%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))))))
                (_%__kont158020158021%_
                 (lambda (_%$%g125348125425%_ _%$%g125349125427%_)
                   (cons (gx#datum->syntax '#f 'def/c)
                         (cons _%$%g125349125427%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'case-lambda/c)
                                           (foldr (lambda (_%$%g125444125447%_
                                                           _%$%g125445125450%_)
                                                    (cons _%$%g125444125447%_
                                                          _%$%g125445125450%_))
                                                  '()
                                                  _%$%g125348125425%_))
                                     '()))))))
            (let* ((_%__match158074158075%_
                    (lambda (_%$%e125350125377%_
                             _%$%hd125351125381%_
                             _%$%tl125352125384%_
                             _%$%e125353125387%_
                             _%$%hd125354125391%_
                             _%$%tl125355125394%_
                             _%__splice158022158023%_
                             _%$%target125356125397%_
                             _%$%tl125358125400%_)
                      (letrec ((_%$%loop125359125403%_
                                (lambda (_%$%hd125357125407%_
                                         _%$%clause125363125410%_)
                                  (if (gx#stx-pair? _%$%hd125357125407%_)
                                      (let ((_%$%e125360125412%_
                                             (gx#syntax-e
                                              _%$%hd125357125407%_)))
                                        (let ((_%$%lp-tl125362125419%_
                                               (##cdr _%$%e125360125412%_))
                                              (_%$%lp-hd125361125416%_
                                               (##car _%$%e125360125412%_)))
                                          (let ((__tmp163074
                                                 (cons _%$%lp-hd125361125416%_
                                                       _%$%clause125363125410%_)))
                                            (declare (not safe))
                                            (_%$%loop125359125403%_
                                             _%$%lp-tl125362125419%_
                                             __tmp163074))))
                                      (let ((_%$%clause125364125422%_
                                             (reverse _%$%clause125363125410%_)))
                                        (_%__kont158020158021%_
                                         _%$%clause125364125422%_
                                         _%$%hd125354125391%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop125359125403%_
                           _%$%target125356125397%_
                           '())))))
                   (_%__match158066158067%_
                    (lambda (_%$%e125350125377%_
                             _%$%hd125351125381%_
                             _%$%tl125352125384%_
                             _%$%e125353125387%_
                             _%$%hd125354125391%_
                             _%$%tl125355125394%_)
                      (if (gx#stx-pair/null? _%$%tl125355125394%_)
                          (let ((_%__splice158022158023%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl125355125394%_
                                  '0)))
                            (let ((_%$%tl125358125400%_
                                   (##vector-ref _%__splice158022158023%_ '1))
                                  (_%$%target125356125397%_
                                   (##vector-ref _%__splice158022158023%_ '0)))
                              (if (gx#stx-null? _%$%tl125358125400%_)
                                  (_%__match158074158075%_
                                   _%$%e125350125377%_
                                   _%$%hd125351125381%_
                                   _%$%tl125352125384%_
                                   _%$%e125353125387%_
                                   _%$%hd125354125391%_
                                   _%$%tl125355125394%_
                                   _%__splice158022158023%_
                                   _%$%target125356125397%_
                                   _%$%tl125358125400%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g125313125370%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g125313125370%_)))))
                   (_%__match158054158055%_
                    (lambda (_%$%e125318125460%_
                             _%$%hd125319125464%_
                             _%$%tl125320125467%_
                             _%$%e125321125470%_
                             _%$%hd125322125474%_
                             _%$%tl125323125477%_
                             _%$%e125324125480%_
                             _%$%hd125325125484%_
                             _%$%tl125326125487%_
                             _%__splice158016158017%_
                             _%$%target125327125490%_
                             _%$%tl125329125493%_)
                      (letrec ((_%$%loop125330125496%_
                                (lambda (_%$%hd125328125500%_
                                         _%$%param125334125503%_)
                                  (if (gx#stx-pair? _%$%hd125328125500%_)
                                      (let ((_%$%e125331125505%_
                                             (gx#syntax-e
                                              _%$%hd125328125500%_)))
                                        (let ((_%$%lp-tl125333125512%_
                                               (##cdr _%$%e125331125505%_))
                                              (_%$%lp-hd125332125509%_
                                               (##car _%$%e125331125505%_)))
                                          (let ((__tmp163075
                                                 (cons _%$%lp-hd125332125509%_
                                                       _%$%param125334125503%_)))
                                            (declare (not safe))
                                            (_%$%loop125330125496%_
                                             _%$%lp-tl125333125512%_
                                             __tmp163075))))
                                      (let ((_%$%param125335125515%_
                                             (reverse _%$%param125334125503%_)))
                                        (if (gx#stx-pair? _%$%tl125323125477%_)
                                            (let ((_%$%e125336125518%_
                                                   (gx#syntax-e
                                                    _%$%tl125323125477%_)))
                                              (let ((_%$%tl125338125525%_
                                                     (##cdr _%$%e125336125518%_))
                                                    (_%$%hd125337125522%_
                                                     (##car _%$%e125336125518%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl125338125525%_)
                                                    (let ((_%__splice158018158019%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl125338125525%_
                                                            '0)))
                                                      (let ((_%$%tl125341125531%_
                                                             (##vector-ref
                                                              _%__splice158018158019%_
                                                              '1))
                                                            (_%$%target125339125528%_
                                                             (##vector-ref
                                                              _%__splice158018158019%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl125341125531%_)
                                                            (letrec ((_%$%loop125342125534%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda (_%$%hd125340125538%_
                                       _%$%clause125346125541%_)
                                (if (gx#stx-pair? _%$%hd125340125538%_)
                                    (let ((_%$%e125343125543%_
                                           (gx#syntax-e _%$%hd125340125538%_)))
                                      (let ((_%$%lp-tl125345125550%_
                                             (##cdr _%$%e125343125543%_))
                                            (_%$%lp-hd125344125547%_
                                             (##car _%$%e125343125543%_)))
                                        (let ((__tmp163076
                                               (cons _%$%lp-hd125344125547%_
                                                     _%$%clause125346125541%_)))
                                          (declare (not safe))
                                          (_%$%loop125342125534%_
                                           _%$%lp-tl125345125550%_
                                           __tmp163076))))
                                    (let ((_%$%clause125347125553%_
                                           (reverse _%$%clause125346125541%_)))
                                      (_%__kont158014158015%_
                                       _%$%clause125347125553%_
                                       _%$%hd125337125522%_
                                       _%$%param125335125515%_))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop125342125534%_ _%$%target125339125528%_ '())))
                    (_%__match158066158067%_
                     _%$%e125318125460%_
                     _%$%hd125319125464%_
                     _%$%tl125320125467%_
                     _%$%e125321125470%_
                     _%$%hd125322125474%_
                     _%$%tl125323125477%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match158066158067%_
                                                     _%$%e125318125460%_
                                                     _%$%hd125319125464%_
                                                     _%$%tl125320125467%_
                                                     _%$%e125321125470%_
                                                     _%$%hd125322125474%_
                                                     _%$%tl125323125477%_))))
                                            (_%__match158066158067%_
                                             _%$%e125318125460%_
                                             _%$%hd125319125464%_
                                             _%$%tl125320125467%_
                                             _%$%e125321125470%_
                                             _%$%hd125322125474%_
                                             _%$%tl125323125477%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop125330125496%_
                           _%$%target125327125490%_
                           '()))))))
              (if (gx#stx-pair? _%__stx158011158013%_)
                  (let ((_%$%e125318125460%_
                         (gx#syntax-e _%__stx158011158013%_)))
                    (let ((_%$%tl125320125467%_ (##cdr _%$%e125318125460%_))
                          (_%$%hd125319125464%_ (##car _%$%e125318125460%_)))
                      (if (gx#stx-pair? _%$%tl125320125467%_)
                          (let ((_%$%e125321125470%_
                                 (gx#syntax-e _%$%tl125320125467%_)))
                            (let ((_%$%tl125323125477%_
                                   (##cdr _%$%e125321125470%_))
                                  (_%$%hd125322125474%_
                                   (##car _%$%e125321125470%_)))
                              (if (gx#stx-pair? _%$%hd125322125474%_)
                                  (let ((_%$%e125324125480%_
                                         (gx#syntax-e _%$%hd125322125474%_)))
                                    (let ((_%$%tl125326125487%_
                                           (##cdr _%$%e125324125480%_))
                                          (_%$%hd125325125484%_
                                           (##car _%$%e125324125480%_)))
                                      (if (gx#identifier? _%$%hd125325125484%_)
                                          (if (gx#free-identifier=?
                                               |gerbil/core/contract~TypedDefinitions[1]#_g163077_|
                                               _%$%hd125325125484%_)
                                              (if (gx#stx-pair/null?
                                                   _%$%tl125326125487%_)
                                                  (let ((_%__splice158016158017%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%tl125326125487%_
                                                          '0)))
                                                    (let ((_%$%tl125329125493%_
                                                           (##vector-ref
                                                            _%__splice158016158017%_
                                                            '1))
                                                          (_%$%target125327125490%_
                                                           (##vector-ref
                                                            _%__splice158016158017%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl125329125493%_)
                                                          (_%__match158054158055%_
                                                           _%$%e125318125460%_
                                                           _%$%hd125319125464%_
                                                           _%$%tl125320125467%_
                                                           _%$%e125321125470%_
                                                           _%$%hd125322125474%_
                                                           _%$%tl125323125477%_
                                                           _%$%e125324125480%_
                                                           _%$%hd125325125484%_
                                                           _%$%tl125326125487%_
                                                           _%__splice158016158017%_
                                                           _%$%target125327125490%_
                                                           _%$%tl125329125493%_)
                                                          (_%__match158066158067%_
                                                           _%$%e125318125460%_
                                                           _%$%hd125319125464%_
                                                           _%$%tl125320125467%_
                                                           _%$%e125321125470%_
                                                           _%$%hd125322125474%_
                                                           _%$%tl125323125477%_))))
                                                  (_%__match158066158067%_
                                                   _%$%e125318125460%_
                                                   _%$%hd125319125464%_
                                                   _%$%tl125320125467%_
                                                   _%$%e125321125470%_
                                                   _%$%hd125322125474%_
                                                   _%$%tl125323125477%_))
                                              (_%__match158066158067%_
                                               _%$%e125318125460%_
                                               _%$%hd125319125464%_
                                               _%$%tl125320125467%_
                                               _%$%e125321125470%_
                                               _%$%hd125322125474%_
                                               _%$%tl125323125477%_))
                                          (_%__match158066158067%_
                                           _%$%e125318125460%_
                                           _%$%hd125319125464%_
                                           _%$%tl125320125467%_
                                           _%$%e125321125470%_
                                           _%$%hd125322125474%_
                                           _%$%tl125323125477%_))))
                                  (_%__match158066158067%_
                                   _%$%e125318125460%_
                                   _%$%hd125319125464%_
                                   _%$%tl125320125467%_
                                   _%$%e125321125470%_
                                   _%$%hd125322125474%_
                                   _%$%tl125323125477%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g125313125370%_)))))
                  (let () (declare (not safe)) (_%$%g125313125370%_))))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#case-lambda/c|
      (lambda (_%stx125608%_)
        (letrec* ((_%is-clause-signature?125611%_
                   (lambda (_%clause126415%_)
                     (let* ((_%__stx158077158079%_ _%clause126415%_)
                            (_%$%g126419126461%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx158077158079%_))))
                       (let ((_%__kont158080158081%_
                              (lambda (_%$%g126421126589%_
                                       _%$%g126422126591%_
                                       _%$%g126423126592%_)
                                '#t))
                             (_%__kont158084158085%_
                              (lambda (_%$%g126442126506%_ _%$%g126443126508%_)
                                (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                 _%$%g126443126508%_))))
                         (let* ((_%__match158132158133%_
                                 (lambda (_%$%e126444126468%_
                                          _%$%hd126445126472%_
                                          _%$%tl126446126475%_
                                          _%__splice158086158087%_
                                          _%$%target126447126478%_
                                          _%$%tl126449126481%_)
                                   (letrec ((_%$%loop126450126484%_
                                             (lambda (_%$%hd126448126488%_
                                                      _%$%body126454126491%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd126448126488%_)
                                                   (let ((_%$%e126451126493%_
                                                          (gx#syntax-e
                                                           _%$%hd126448126488%_)))
                                                     (let ((_%$%lp-tl126453126500%_
                                                            (##cdr _%$%e126451126493%_))
                                                           (_%$%lp-hd126452126497%_
                                                            (##car _%$%e126451126493%_)))
                                                       (let ((__tmp163078
                                                              (cons _%$%lp-hd126452126497%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body126454126491%_)))
                 (declare (not safe))
                 (_%$%loop126450126484%_
                  _%$%lp-tl126453126500%_
                  __tmp163078))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body126455126503%_
                                                          (reverse _%$%body126454126491%_)))
                                                     (_%__kont158084158085%_
                                                      _%$%body126455126503%_
                                                      _%$%hd126445126472%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop126450126484%_
                                        _%$%target126447126478%_
                                        '())))))
                                (_%__match158124158125%_
                                 (lambda (_%$%e126444126468%_
                                          _%$%hd126445126472%_
                                          _%$%tl126446126475%_)
                                   (if (gx#stx-pair/null? _%$%tl126446126475%_)
                                       (let ((_%__splice158086158087%_
                                              (gx#syntax-split-splice->vector
                                               _%$%tl126446126475%_
                                               '0)))
                                         (let ((_%$%tl126449126481%_
                                                (##vector-ref
                                                 _%__splice158086158087%_
                                                 '1))
                                               (_%$%target126447126478%_
                                                (##vector-ref
                                                 _%__splice158086158087%_
                                                 '0)))
                                           (if (gx#stx-null?
                                                _%$%tl126449126481%_)
                                               (_%__match158132158133%_
                                                _%$%e126444126468%_
                                                _%$%hd126445126472%_
                                                _%$%tl126446126475%_
                                                _%__splice158086158087%_
                                                _%$%target126447126478%_
                                                _%$%tl126449126481%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g126419126461%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g126419126461%_)))))
                                (_%__match158118158119%_
                                 (lambda (_%$%e126424126531%_
                                          _%$%hd126425126535%_
                                          _%$%tl126426126538%_
                                          _%$%e126427126541%_
                                          _%$%hd126428126545%_
                                          _%$%tl126429126548%_
                                          _%$%e126430126551%_
                                          _%$%hd126431126555%_
                                          _%$%tl126432126558%_
                                          _%__splice158082158083%_
                                          _%$%target126433126561%_
                                          _%$%tl126435126564%_)
                                   (letrec ((_%$%loop126436126567%_
                                             (lambda (_%$%hd126434126571%_
                                                      _%$%body126440126574%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd126434126571%_)
                                                   (let ((_%$%e126437126576%_
                                                          (gx#syntax-e
                                                           _%$%hd126434126571%_)))
                                                     (let ((_%$%lp-tl126439126583%_
                                                            (##cdr _%$%e126437126576%_))
                                                           (_%$%lp-hd126438126580%_
                                                            (##car _%$%e126437126576%_)))
                                                       (let ((__tmp163079
                                                              (cons _%$%lp-hd126438126580%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body126440126574%_)))
                 (declare (not safe))
                 (_%$%loop126436126567%_
                  _%$%lp-tl126439126583%_
                  __tmp163079))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body126441126586%_
                                                          (reverse _%$%body126440126574%_)))
                                                     (_%__kont158080158081%_
                                                      _%$%body126441126586%_
                                                      _%$%hd126431126555%_
                                                      _%$%hd126425126535%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop126436126567%_
                                        _%$%target126433126561%_
                                        '()))))))
                           (if (gx#stx-pair? _%__stx158077158079%_)
                               (let ((_%$%e126424126531%_
                                      (gx#syntax-e _%__stx158077158079%_)))
                                 (let ((_%$%tl126426126538%_
                                        (##cdr _%$%e126424126531%_))
                                       (_%$%hd126425126535%_
                                        (##car _%$%e126424126531%_)))
                                   (if (gx#stx-pair? _%$%tl126426126538%_)
                                       (let ((_%$%e126427126541%_
                                              (gx#syntax-e
                                               _%$%tl126426126538%_)))
                                         (let ((_%$%tl126429126548%_
                                                (##cdr _%$%e126427126541%_))
                                               (_%$%hd126428126545%_
                                                (##car _%$%e126427126541%_)))
                                           (if (gx#identifier?
                                                _%$%hd126428126545%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/contract~TypedDefinitions[1]#_g163080_|
                                                    _%$%hd126428126545%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl126429126548%_)
                                                       (let ((_%$%e126430126551%_
                                                              (gx#syntax-e
                                                               _%$%tl126429126548%_)))
                                                         (let ((_%$%tl126432126558%_
                                                                (##cdr _%$%e126430126551%_))
                                                               (_%$%hd126431126555%_
                                                                (##car _%$%e126430126551%_)))
                                                           (if (gx#stx-pair/null?
                                                                _%$%tl126432126558%_)
                                                               (let ((_%__splice158082158083%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-split-splice->vector
                               _%$%tl126432126558%_
                               '0)))
                         (let ((_%$%tl126435126564%_
                                (##vector-ref _%__splice158082158083%_ '1))
                               (_%$%target126433126561%_
                                (##vector-ref _%__splice158082158083%_ '0)))
                           (if (gx#stx-null? _%$%tl126435126564%_)
                               (_%__match158118158119%_
                                _%$%e126424126531%_
                                _%$%hd126425126535%_
                                _%$%tl126426126538%_
                                _%$%e126427126541%_
                                _%$%hd126428126545%_
                                _%$%tl126429126548%_
                                _%$%e126430126551%_
                                _%$%hd126431126555%_
                                _%$%tl126432126558%_
                                _%__splice158082158083%_
                                _%$%target126433126561%_
                                _%$%tl126435126564%_)
                               (_%__match158124158125%_
                                _%$%e126424126531%_
                                _%$%hd126425126535%_
                                _%$%tl126426126538%_))))
                       (_%__match158124158125%_
                        _%$%e126424126531%_
                        _%$%hd126425126535%_
                        _%$%tl126426126538%_))))
               (_%__match158124158125%_
                _%$%e126424126531%_
                _%$%hd126425126535%_
                _%$%tl126426126538%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__match158124158125%_
                                                    _%$%e126424126531%_
                                                    _%$%hd126425126535%_
                                                    _%$%tl126426126538%_))
                                               (_%__match158124158125%_
                                                _%$%e126424126531%_
                                                _%$%hd126425126535%_
                                                _%$%tl126426126538%_))))
                                       (_%__match158124158125%_
                                        _%$%e126424126531%_
                                        _%$%hd126425126535%_
                                        _%$%tl126426126538%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g126419126461%_))))))))
                  (_%clause-e__148053148055%_
                   (lambda (_%clause126062%_ _%options126064%_)
                     (let* ((_%__stx158135158137%_ _%clause126062%_)
                            (_%$%g126067126109%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx158135158137%_))))
                       (let ((_%__kont158138158139%_
                              (lambda (_%$%g126069126245%_
                                       _%$%g126070126247%_
                                       _%$%g126071126248%_)
                                (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                     _%$%g126071126248%_)
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (|gerbil/core/contract~Interface[1]#check-signature!__%|
                                         '#f
                                         '#f
                                         '#f
                                         _%stx125608%_
                                         _%$%g126071126248%_
                                         _%$%g126070126247%_))
                                      (let* ((_%$%g126268126292%_
                                              (lambda (_%$%g126269126288%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g126269126288%_)))
                                             (_%$%g126267126385%_
                                              (lambda (_%$%g126269126296%_)
                                                (if (gx#stx-pair?
                                                     _%$%g126269126296%_)
                                                    (let ((_%$%e126272126299%_
                                                           (gx#syntax-e
                                                            _%$%g126269126296%_)))
                                                      (let ((_%$%hd126273126303%_
                                                             (##car _%$%e126272126299%_))
                                                            (_%$%tl126274126306%_
                                                             (##cdr _%$%e126272126299%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl126274126306%_)
                                                            (let ((_%$%e126275126309%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl126274126306%_)))
                      (let ((_%$%hd126276126313%_ (##car _%$%e126275126309%_))
                            (_%$%tl126277126316%_ (##cdr _%$%e126275126309%_)))
                        (if (gx#stx-pair/null? _%$%hd126276126313%_)
                            (let ((_g163081_
                                   (gx#syntax-split-splice
                                    _%$%hd126276126313%_
                                    '0)))
                              (begin
                                (let ((_g163082_
                                       (if (##values? _g163081_)
                                           (##values-length _g163081_)
                                           1)))
                                  (if (not (##fx= _g163082_ 2))
                                      (error "Context expects 2 values"
                                             _g163082_)))
                                (let ((_%$%target126278126319%_
                                       (##values-ref _g163081_ 0))
                                      (_%$%tl126280126322%_
                                       (##values-ref _g163081_ 1)))
                                  (if (gx#stx-null? _%$%tl126280126322%_)
                                      (letrec ((_%$%loop126281126325%_
                                                (lambda (_%$%hd126279126329%_
                                                         _%$%option126285126332%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd126279126329%_)
                                                      (let ((_%$%e126282126334%_
                                                             (gx#syntax-e
                                                              _%$%hd126279126329%_)))
                                                        (let ((_%$%lp-hd126283126338%_
                                                               (##car _%$%e126282126334%_))
                                                              (_%$%lp-tl126284126341%_
                                                               (##cdr _%$%e126282126334%_)))
                                                          (let ((__tmp163083
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd126283126338%_
                               _%$%option126285126332%_)))
                    (declare (not safe))
                    (_%$%loop126281126325%_
                     _%$%lp-tl126284126341%_
                     __tmp163083))))
              (let ((_%$%option126286126344%_
                     (reverse _%$%option126285126332%_)))
                (if (gx#stx-null? _%$%tl126277126316%_)
                    (cons _%$%hd126273126303%_
                          (cons (cons (gx#datum->syntax
                                       '#f
                                       'with-procedure-signature)
                                      (cons (cons _%$%g126071126248%_
                                                  (cons _%$%g126070126247%_
                                                        '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'with-procedure-contract)
                                                        (foldr (lambda (_%$%g126368126373%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g126369126376%_)
                         (cons _%$%g126368126373%_ _%$%g126369126376%_))
                       (cons _%$%g126071126248%_
                             (foldr (lambda (_%$%g126370126379%_
                                             _%$%g126371126382%_)
                                      (cons _%$%g126370126379%_
                                            _%$%g126371126382%_))
                                    '()
                                    _%$%g126069126245%_))
                       _%$%option126286126344%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '()))
                    (let ()
                      (declare (not safe))
                      (_%$%g126268126292%_ _%$%g126269126296%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop126281126325%_
                                           _%$%target126278126319%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g126268126292%_
                                         _%$%g126269126296%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g126268126292%_ _%$%g126269126296%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g126268126292%_ _%$%g126269126296%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g126268126292%_
                                                       _%$%g126269126296%_)))))
                                             (__tmp163084
                                              (list (let ()
                                                      (declare (not safe))
                                                      (|gerbil/core/contract~Interface[1]#signature-arguments-in__0|
                                                       _%$%g126071126248%_))
                                                    _%options126064%_)))
                                        (declare (not safe))
                                        (_%$%g126267126385%_ __tmp163084)))
                                    (cons _%$%g126071126248%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'with-procedure-signature)
                                                      (cons (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g126070126247%_ '()))
                    (foldr (lambda (_%$%g126388126391%_ _%$%g126389126394%_)
                             (cons _%$%g126388126391%_ _%$%g126389126394%_))
                           '()
                           _%$%g126069126245%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))))
                             (_%__kont158142158143%_
                              (lambda (_%$%g126090126154%_ _%$%g126091126156%_)
                                (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                     _%$%g126091126156%_)
                                    (let ((__tmp163085
                                           (cons _%$%g126091126156%_
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        '=>)
                                                       (cons '#f
                                                             (foldr (lambda (_%$%g126171126174%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g126172126177%_)
                              (cons _%$%g126171126174%_ _%$%g126172126177%_))
                            '()
                            _%$%g126090126154%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (declare (not safe))
                                      (_%clause-e__148053148055%_
                                       __tmp163085
                                       _%options126064%_))
                                    _%clause126062%_))))
                         (let* ((_%__match158190158191%_
                                 (lambda (_%$%e126092126116%_
                                          _%$%hd126093126120%_
                                          _%$%tl126094126123%_
                                          _%__splice158144158145%_
                                          _%$%target126095126126%_
                                          _%$%tl126097126129%_)
                                   (letrec ((_%$%loop126098126132%_
                                             (lambda (_%$%hd126096126136%_
                                                      _%$%body126102126139%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd126096126136%_)
                                                   (let ((_%$%e126099126141%_
                                                          (gx#syntax-e
                                                           _%$%hd126096126136%_)))
                                                     (let ((_%$%lp-tl126101126148%_
                                                            (##cdr _%$%e126099126141%_))
                                                           (_%$%lp-hd126100126145%_
                                                            (##car _%$%e126099126141%_)))
                                                       (let ((__tmp163086
                                                              (cons _%$%lp-hd126100126145%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body126102126139%_)))
                 (declare (not safe))
                 (_%$%loop126098126132%_
                  _%$%lp-tl126101126148%_
                  __tmp163086))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body126103126151%_
                                                          (reverse _%$%body126102126139%_)))
                                                     (_%__kont158142158143%_
                                                      _%$%body126103126151%_
                                                      _%$%hd126093126120%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop126098126132%_
                                        _%$%target126095126126%_
                                        '())))))
                                (_%__match158182158183%_
                                 (lambda (_%$%e126092126116%_
                                          _%$%hd126093126120%_
                                          _%$%tl126094126123%_)
                                   (if (gx#stx-pair/null? _%$%tl126094126123%_)
                                       (let ((_%__splice158144158145%_
                                              (gx#syntax-split-splice->vector
                                               _%$%tl126094126123%_
                                               '0)))
                                         (let ((_%$%tl126097126129%_
                                                (##vector-ref
                                                 _%__splice158144158145%_
                                                 '1))
                                               (_%$%target126095126126%_
                                                (##vector-ref
                                                 _%__splice158144158145%_
                                                 '0)))
                                           (if (gx#stx-null?
                                                _%$%tl126097126129%_)
                                               (_%__match158190158191%_
                                                _%$%e126092126116%_
                                                _%$%hd126093126120%_
                                                _%$%tl126094126123%_
                                                _%__splice158144158145%_
                                                _%$%target126095126126%_
                                                _%$%tl126097126129%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g126067126109%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g126067126109%_)))))
                                (_%__match158176158177%_
                                 (lambda (_%$%e126072126187%_
                                          _%$%hd126073126191%_
                                          _%$%tl126074126194%_
                                          _%$%e126075126197%_
                                          _%$%hd126076126201%_
                                          _%$%tl126077126204%_
                                          _%$%e126078126207%_
                                          _%$%hd126079126211%_
                                          _%$%tl126080126214%_
                                          _%__splice158140158141%_
                                          _%$%target126081126217%_
                                          _%$%tl126083126220%_)
                                   (letrec ((_%$%loop126084126223%_
                                             (lambda (_%$%hd126082126227%_
                                                      _%$%body126088126230%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd126082126227%_)
                                                   (let ((_%$%e126085126232%_
                                                          (gx#syntax-e
                                                           _%$%hd126082126227%_)))
                                                     (let ((_%$%lp-tl126087126239%_
                                                            (##cdr _%$%e126085126232%_))
                                                           (_%$%lp-hd126086126236%_
                                                            (##car _%$%e126085126232%_)))
                                                       (let ((__tmp163087
                                                              (cons _%$%lp-hd126086126236%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body126088126230%_)))
                 (declare (not safe))
                 (_%$%loop126084126223%_
                  _%$%lp-tl126087126239%_
                  __tmp163087))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body126089126242%_
                                                          (reverse _%$%body126088126230%_)))
                                                     (_%__kont158138158139%_
                                                      _%$%body126089126242%_
                                                      _%$%hd126079126211%_
                                                      _%$%hd126073126191%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop126084126223%_
                                        _%$%target126081126217%_
                                        '()))))))
                           (if (gx#stx-pair? _%__stx158135158137%_)
                               (let ((_%$%e126072126187%_
                                      (gx#syntax-e _%__stx158135158137%_)))
                                 (let ((_%$%tl126074126194%_
                                        (##cdr _%$%e126072126187%_))
                                       (_%$%hd126073126191%_
                                        (##car _%$%e126072126187%_)))
                                   (if (gx#stx-pair? _%$%tl126074126194%_)
                                       (let ((_%$%e126075126197%_
                                              (gx#syntax-e
                                               _%$%tl126074126194%_)))
                                         (let ((_%$%tl126077126204%_
                                                (##cdr _%$%e126075126197%_))
                                               (_%$%hd126076126201%_
                                                (##car _%$%e126075126197%_)))
                                           (if (gx#identifier?
                                                _%$%hd126076126201%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/contract~TypedDefinitions[1]#_g163088_|
                                                    _%$%hd126076126201%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl126077126204%_)
                                                       (let ((_%$%e126078126207%_
                                                              (gx#syntax-e
                                                               _%$%tl126077126204%_)))
                                                         (let ((_%$%tl126080126214%_
                                                                (##cdr _%$%e126078126207%_))
                                                               (_%$%hd126079126211%_
                                                                (##car _%$%e126078126207%_)))
                                                           (if (gx#stx-pair/null?
                                                                _%$%tl126080126214%_)
                                                               (let ((_%__splice158140158141%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-split-splice->vector
                               _%$%tl126080126214%_
                               '0)))
                         (let ((_%$%tl126083126220%_
                                (##vector-ref _%__splice158140158141%_ '1))
                               (_%$%target126081126217%_
                                (##vector-ref _%__splice158140158141%_ '0)))
                           (if (gx#stx-null? _%$%tl126083126220%_)
                               (_%__match158176158177%_
                                _%$%e126072126187%_
                                _%$%hd126073126191%_
                                _%$%tl126074126194%_
                                _%$%e126075126197%_
                                _%$%hd126076126201%_
                                _%$%tl126077126204%_
                                _%$%e126078126207%_
                                _%$%hd126079126211%_
                                _%$%tl126080126214%_
                                _%__splice158140158141%_
                                _%$%target126081126217%_
                                _%$%tl126083126220%_)
                               (_%__match158182158183%_
                                _%$%e126072126187%_
                                _%$%hd126073126191%_
                                _%$%tl126074126194%_))))
                       (_%__match158182158183%_
                        _%$%e126072126187%_
                        _%$%hd126073126191%_
                        _%$%tl126074126194%_))))
               (_%__match158182158183%_
                _%$%e126072126187%_
                _%$%hd126073126191%_
                _%$%tl126074126194%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__match158182158183%_
                                                    _%$%e126072126187%_
                                                    _%$%hd126073126191%_
                                                    _%$%tl126074126194%_))
                                               (_%__match158182158183%_
                                                _%$%e126072126187%_
                                                _%$%hd126073126191%_
                                                _%$%tl126074126194%_))))
                                       (_%__match158182158183%_
                                        _%$%e126072126187%_
                                        _%$%hd126073126191%_
                                        _%$%tl126074126194%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g126067126109%_))))))))
                  (_%clause-e__0__148056148057%_
                   (lambda (_%clause126405%_)
                     (let ((_%options126408%_ '()))
                       (declare (not safe))
                       (_%clause-e__148053148055%_
                        _%clause126405%_
                        _%options126408%_))))
                  (_%clause-e125613%_
                   (lambda (_g163089_
                            #!optional
                            (_g163090_ '#!missing-argument))
                     (cond ((##eq? _g163090_ '#!missing-argument)
                            ((lambda (_%clause126405%_)
                               (let ()
                                 (declare (not safe))
                                 (_%clause-e__0__148056148057%_
                                  _%clause126405%_)))
                             _g163089_))
                           (else
                            ((lambda (_%clause126411%_ _%options126413%_)
                               (let ()
                                 (declare (not safe))
                                 (_%clause-e__148053148055%_
                                  _%clause126411%_
                                  _%options126413%_)))
                             _g163089_
                             _g163090_))))))
          (let* ((_%__stx158193158195%_ _%stx125608%_)
                 (_%$%g125617125666%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx158193158195%_))))
            (let ((_%__kont158196158197%_
                   (lambda (_%$%g125619125947%_)
                     (let* ((_%$%g125964125981%_
                             (lambda (_%$%g125965125977%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g125965125977%_)))
                            (_%$%g125963126040%_
                             (lambda (_%$%g125965125985%_)
                               (if (gx#stx-pair/null? _%$%g125965125985%_)
                                   (let ((_g163091_
                                          (gx#syntax-split-splice
                                           _%$%g125965125985%_
                                           '0)))
                                     (begin
                                       (let ((_g163092_
                                              (if (##values? _g163091_)
                                                  (##values-length _g163091_)
                                                  1)))
                                         (if (not (##fx= _g163092_ 2))
                                             (error "Context expects 2 values"
                                                    _g163092_)))
                                       (let ((_%$%target125967125988%_
                                              (##values-ref _g163091_ 0))
                                             (_%$%tl125969125991%_
                                              (##values-ref _g163091_ 1)))
                                         (if (gx#stx-null?
                                              _%$%tl125969125991%_)
                                             (letrec ((_%$%loop125970125994%_
                                                       (lambda (_%$%hd125968125998%_
                                                                _%$%clause125974126001%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd125968125998%_)
                                                             (let ((_%$%e125971126003%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd125968125998%_)))
                       (let ((_%$%lp-hd125972126007%_
                              (##car _%$%e125971126003%_))
                             (_%$%lp-tl125973126010%_
                              (##cdr _%$%e125971126003%_)))
                         (let ((__tmp163093
                                (cons _%$%lp-hd125972126007%_
                                      _%$%clause125974126001%_)))
                           (declare (not safe))
                           (_%$%loop125970125994%_
                            _%$%lp-tl125973126010%_
                            __tmp163093))))
                     (let ((_%$%clause125975126013%_
                            (reverse _%$%clause125974126001%_)))
                       (cons (gx#datum->syntax '#f 'case-lambda)
                             (foldr (lambda (_%$%g126031126034%_
                                             _%$%g126032126037%_)
                                      (cons _%$%g126031126034%_
                                            _%$%g126032126037%_))
                                    '()
                                    _%$%clause125975126013%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop125970125994%_
                                                  _%$%target125967125988%_
                                                  '())))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g125964125981%_
                                                _%$%g125965125985%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g125964125981%_
                                      _%$%g125965125985%_)))))
                            (__tmp163094
                             (gx#stx-map
                              (lambda (_%$%g126043126045%_)
                                (let ((__tmp163095
                                       (cons (gx#datum->syntax
                                              '#f
                                              'quantified-entry)
                                             '())))
                                  (declare (not safe))
                                  (_%clause-e__148053148055%_
                                   _%$%g126043126045%_
                                   __tmp163095)))
                              (foldr (lambda (_%$%g126048126051%_
                                              _%$%g126049126054%_)
                                       (cons _%$%g126048126051%_
                                             _%$%g126049126054%_))
                                     '()
                                     _%$%g125619125947%_))))
                       (declare (not safe))
                       (_%$%g125963126040%_ __tmp163094))))
                  (_%__kont158200158201%_
                   (lambda (_%$%g125635125781%_)
                     (let* ((_%$%g125804125821%_
                             (lambda (_%$%g125805125817%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g125805125817%_)))
                            (_%$%g125803125880%_
                             (lambda (_%$%g125805125825%_)
                               (if (gx#stx-pair/null? _%$%g125805125825%_)
                                   (let ((_g163096_
                                          (gx#syntax-split-splice
                                           _%$%g125805125825%_
                                           '0)))
                                     (begin
                                       (let ((_g163097_
                                              (if (##values? _g163096_)
                                                  (##values-length _g163096_)
                                                  1)))
                                         (if (not (##fx= _g163097_ 2))
                                             (error "Context expects 2 values"
                                                    _g163097_)))
                                       (let ((_%$%target125807125828%_
                                              (##values-ref _g163096_ 0))
                                             (_%$%tl125809125831%_
                                              (##values-ref _g163096_ 1)))
                                         (if (gx#stx-null?
                                              _%$%tl125809125831%_)
                                             (letrec ((_%$%loop125810125834%_
                                                       (lambda (_%$%hd125808125838%_
                                                                _%$%clause125814125841%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd125808125838%_)
                                                             (let ((_%$%e125811125843%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd125808125838%_)))
                       (let ((_%$%lp-hd125812125847%_
                              (##car _%$%e125811125843%_))
                             (_%$%lp-tl125813125850%_
                              (##cdr _%$%e125811125843%_)))
                         (let ((__tmp163098
                                (cons _%$%lp-hd125812125847%_
                                      _%$%clause125814125841%_)))
                           (declare (not safe))
                           (_%$%loop125810125834%_
                            _%$%lp-tl125813125850%_
                            __tmp163098))))
                     (let ((_%$%clause125815125853%_
                            (reverse _%$%clause125814125841%_)))
                       (cons (gx#datum->syntax '#f 'case-lambda)
                             (foldr (lambda (_%$%g125871125874%_
                                             _%$%g125872125877%_)
                                      (cons _%$%g125871125874%_
                                            _%$%g125872125877%_))
                                    '()
                                    _%$%clause125815125853%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop125810125834%_
                                                  _%$%target125807125828%_
                                                  '())))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g125804125821%_
                                                _%$%g125805125825%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g125804125821%_
                                      _%$%g125805125825%_)))))
                            (__tmp163099
                             (map _%clause-e125613%_
                                  (foldr (lambda (_%$%g125883125886%_
                                                  _%$%g125884125889%_)
                                           (cons _%$%g125883125886%_
                                                 _%$%g125884125889%_))
                                         '()
                                         _%$%g125635125781%_))))
                       (declare (not safe))
                       (_%$%g125803125880%_ __tmp163099))))
                  (_%__kont158204158205%_
                   (lambda (_%$%g125648125711%_)
                     (cons (gx#datum->syntax '#f 'case-lambda)
                           (foldr (lambda (_%$%g125727125730%_
                                           _%$%g125728125733%_)
                                    (cons _%$%g125727125730%_
                                          _%$%g125728125733%_))
                                  '()
                                  _%$%g125648125711%_)))))
              (let* ((_%__match158260158261%_
                      (lambda (_%$%e125649125673%_
                               _%$%hd125650125677%_
                               _%$%tl125651125680%_
                               _%__splice158206158207%_
                               _%$%target125652125683%_
                               _%$%tl125654125686%_)
                        (letrec ((_%$%loop125655125689%_
                                  (lambda (_%$%hd125653125693%_
                                           _%$%clause125659125696%_)
                                    (if (gx#stx-pair? _%$%hd125653125693%_)
                                        (let ((_%$%e125656125698%_
                                               (gx#syntax-e
                                                _%$%hd125653125693%_)))
                                          (let ((_%$%lp-tl125658125705%_
                                                 (##cdr _%$%e125656125698%_))
                                                (_%$%lp-hd125657125702%_
                                                 (##car _%$%e125656125698%_)))
                                            (let ((__tmp163100
                                                   (cons _%$%lp-hd125657125702%_
                                                         _%$%clause125659125696%_)))
                                              (declare (not safe))
                                              (_%$%loop125655125689%_
                                               _%$%lp-tl125658125705%_
                                               __tmp163100))))
                                        (let ((_%$%clause125660125708%_
                                               (reverse _%$%clause125659125696%_)))
                                          (_%__kont158204158205%_
                                           _%$%clause125660125708%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop125655125689%_
                             _%$%target125652125683%_
                             '())))))
                     (_%__match158246158247%_
                      (lambda (_%$%e125636125743%_
                               _%$%hd125637125747%_
                               _%$%tl125638125750%_
                               _%__splice158202158203%_
                               _%$%target125639125753%_
                               _%$%tl125641125756%_)
                        (letrec ((_%$%loop125642125759%_
                                  (lambda (_%$%hd125640125763%_
                                           _%$%clause125646125766%_)
                                    (if (gx#stx-pair? _%$%hd125640125763%_)
                                        (let ((_%$%e125643125768%_
                                               (gx#syntax-e
                                                _%$%hd125640125763%_)))
                                          (let ((_%$%lp-tl125645125775%_
                                                 (##cdr _%$%e125643125768%_))
                                                (_%$%lp-hd125644125772%_
                                                 (##car _%$%e125643125768%_)))
                                            (let ((__tmp163101
                                                   (cons _%$%lp-hd125644125772%_
                                                         _%$%clause125646125766%_)))
                                              (declare (not safe))
                                              (_%$%loop125642125759%_
                                               _%$%lp-tl125645125775%_
                                               __tmp163101))))
                                        (let* ((_%$%clause125647125778%_
                                                (reverse _%$%clause125646125766%_))
                                               (_%$%g125635125781%_
                                                _%$%clause125647125778%_))
                                          (if (ormap _%is-clause-signature?125611%_
                                                     (foldr (lambda (_%$%g125795125798%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g125796125801%_)
                      (cons _%$%g125795125798%_ _%$%g125796125801%_))
                    '()
                    _%$%g125635125781%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont158200158201%_
                                               _%$%g125635125781%_)
                                              (_%__match158260158261%_
                                               _%$%e125636125743%_
                                               _%$%hd125637125747%_
                                               _%$%tl125638125750%_
                                               _%__splice158202158203%_
                                               _%$%target125639125753%_
                                               _%$%tl125641125756%_)))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop125642125759%_
                             _%$%target125639125753%_
                             '())))))
                     (_%__match158238158239%_
                      (lambda (_%$%e125636125743%_
                               _%$%hd125637125747%_
                               _%$%tl125638125750%_)
                        (if (gx#stx-pair/null? _%$%tl125638125750%_)
                            (let ((_%__splice158202158203%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl125638125750%_
                                    '0)))
                              (let ((_%$%tl125641125756%_
                                     (##vector-ref
                                      _%__splice158202158203%_
                                      '1))
                                    (_%$%target125639125753%_
                                     (##vector-ref
                                      _%__splice158202158203%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl125641125756%_)
                                    (_%__match158246158247%_
                                     _%$%e125636125743%_
                                     _%$%hd125637125747%_
                                     _%$%tl125638125750%_
                                     _%__splice158202158203%_
                                     _%$%target125639125753%_
                                     _%$%tl125641125756%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g125617125666%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g125617125666%_)))))
                     (_%__match158232158233%_
                      (lambda (_%$%e125620125899%_
                               _%$%hd125621125903%_
                               _%$%tl125622125906%_
                               _%$%e125623125909%_
                               _%$%hd125624125913%_
                               _%$%tl125625125916%_
                               _%__splice158198158199%_
                               _%$%target125626125919%_
                               _%$%tl125628125922%_)
                        (letrec ((_%$%loop125629125925%_
                                  (lambda (_%$%hd125627125929%_
                                           _%$%clause125633125932%_)
                                    (if (gx#stx-pair? _%$%hd125627125929%_)
                                        (let ((_%$%e125630125934%_
                                               (gx#syntax-e
                                                _%$%hd125627125929%_)))
                                          (let ((_%$%lp-tl125632125941%_
                                                 (##cdr _%$%e125630125934%_))
                                                (_%$%lp-hd125631125938%_
                                                 (##car _%$%e125630125934%_)))
                                            (let ((__tmp163102
                                                   (cons _%$%lp-hd125631125938%_
                                                         _%$%clause125633125932%_)))
                                              (declare (not safe))
                                              (_%$%loop125629125925%_
                                               _%$%lp-tl125632125941%_
                                               __tmp163102))))
                                        (let ((_%$%clause125634125944%_
                                               (reverse _%$%clause125633125932%_)))
                                          (_%__kont158196158197%_
                                           _%$%clause125634125944%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop125629125925%_
                             _%$%target125626125919%_
                             '()))))))
                (if (gx#stx-pair? _%__stx158193158195%_)
                    (let ((_%$%e125620125899%_
                           (gx#syntax-e _%__stx158193158195%_)))
                      (let ((_%$%tl125622125906%_ (##cdr _%$%e125620125899%_))
                            (_%$%hd125621125903%_ (##car _%$%e125620125899%_)))
                        (if (gx#stx-pair? _%$%tl125622125906%_)
                            (let ((_%$%e125623125909%_
                                   (gx#syntax-e _%$%tl125622125906%_)))
                              (let ((_%$%tl125625125916%_
                                     (##cdr _%$%e125623125909%_))
                                    (_%$%hd125624125913%_
                                     (##car _%$%e125623125909%_)))
                                (if (gx#identifier? _%$%hd125624125913%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g163103_|
                                         _%$%hd125624125913%_)
                                        (if (gx#stx-pair/null?
                                             _%$%tl125625125916%_)
                                            (let ((_%__splice158198158199%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl125625125916%_
                                                    '0)))
                                              (let ((_%$%tl125628125922%_
                                                     (##vector-ref
                                                      _%__splice158198158199%_
                                                      '1))
                                                    (_%$%target125626125919%_
                                                     (##vector-ref
                                                      _%__splice158198158199%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl125628125922%_)
                                                    (_%__match158232158233%_
                                                     _%$%e125620125899%_
                                                     _%$%hd125621125903%_
                                                     _%$%tl125622125906%_
                                                     _%$%e125623125909%_
                                                     _%$%hd125624125913%_
                                                     _%$%tl125625125916%_
                                                     _%__splice158198158199%_
                                                     _%$%target125626125919%_
                                                     _%$%tl125628125922%_)
                                                    (_%__match158238158239%_
                                                     _%$%e125620125899%_
                                                     _%$%hd125621125903%_
                                                     _%$%tl125622125906%_))))
                                            (_%__match158238158239%_
                                             _%$%e125620125899%_
                                             _%$%hd125621125903%_
                                             _%$%tl125622125906%_))
                                        (_%__match158238158239%_
                                         _%$%e125620125899%_
                                         _%$%hd125621125903%_
                                         _%$%tl125622125906%_))
                                    (_%__match158238158239%_
                                     _%$%e125620125899%_
                                     _%$%hd125621125903%_
                                     _%$%tl125622125906%_))))
                            (_%__match158238158239%_
                             _%$%e125620125899%_
                             _%$%hd125621125903%_
                             _%$%tl125622125906%_))))
                    (let () (declare (not safe)) (_%$%g125617125666%_)))))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#@method|
      (lambda (_%stx126628%_)
        (let* ((_%__stx158263158265%_ _%stx126628%_)
               (_%$%g126632126677%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx158263158265%_))))
          (let ((_%__kont158266158267%_
                 (lambda (_%$%g126634126829%_ _%$%g126635126831%_)
                   (let* ((_%str126848%_
                           (symbol->string (gx#stx-e _%$%g126635126831%_)))
                          (_%ix126851%_ (string-rindex _%str126848%_ '#\.))
                          (_%$%g126856126871%_
                           (lambda (_%$%g126857126867%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g126857126867%_)))
                          (_%$%g126855126927%_
                           (lambda (_%$%g126857126875%_)
                             (if (gx#stx-pair? _%$%g126857126875%_)
                                 (let ((_%$%e126860126878%_
                                        (gx#syntax-e _%$%g126857126875%_)))
                                   (let ((_%$%hd126861126882%_
                                          (##car _%$%e126860126878%_))
                                         (_%$%tl126862126885%_
                                          (##cdr _%$%e126860126878%_)))
                                     (if (gx#stx-pair? _%$%tl126862126885%_)
                                         (let ((_%$%e126863126888%_
                                                (gx#syntax-e
                                                 _%$%tl126862126885%_)))
                                           (let ((_%$%hd126864126892%_
                                                  (##car _%$%e126863126888%_))
                                                 (_%$%tl126865126895%_
                                                  (##cdr _%$%e126863126888%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl126865126895%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'call-method)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '%%ref-dotted)
                           (cons _%$%hd126861126882%_ '()))
                     (cons (cons (gx#datum->syntax '#f 'quote)
                                 (cons _%$%hd126864126892%_ '()))
                           (foldr (lambda (_%$%g126918126921%_
                                           _%$%g126919126924%_)
                                    (cons _%$%g126918126921%_
                                          _%$%g126919126924%_))
                                  '()
                                  _%$%g126634126829%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g126856126871%_
                                                    _%$%g126857126875%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g126856126871%_
                                            _%$%g126857126875%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g126856126871%_
                                    _%$%g126857126875%_)))))
                          (__tmp163104
                           (list (gx#stx-identifier
                                  _%$%g126635126831%_
                                  (substring _%str126848%_ '0 _%ix126851%_))
                                 (##string->symbol
                                  (substring
                                   _%str126848%_
                                   (fx1+ _%ix126851%_)
                                   (##string-length _%str126848%_))))))
                     (declare (not safe))
                     (_%$%g126855126927%_ __tmp163104))))
                (_%__kont158270158271%_
                 (lambda (_%$%g126651126742%_
                          _%$%g126652126744%_
                          _%$%g126653126745%_)
                   (cons (gx#datum->syntax '#f 'call-method)
                         (cons _%$%g126652126744%_
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g126653126745%_ '()))
                                     (foldr (lambda (_%$%g126765126768%_
                                                     _%$%g126766126771%_)
                                              (cons _%$%g126765126768%_
                                                    _%$%g126766126771%_))
                                            '()
                                            _%$%g126651126742%_)))))))
            (let* ((_%__match158320158321%_
                    (lambda (_%$%e126654126684%_
                             _%$%hd126655126688%_
                             _%$%tl126656126691%_
                             _%$%e126657126694%_
                             _%$%hd126658126698%_
                             _%$%tl126659126701%_
                             _%$%e126660126704%_
                             _%$%hd126661126708%_
                             _%$%tl126662126711%_
                             _%__splice158272158273%_
                             _%$%target126663126714%_
                             _%$%tl126665126717%_)
                      (letrec ((_%$%loop126666126720%_
                                (lambda (_%$%hd126664126724%_
                                         _%$%arg126670126727%_)
                                  (if (gx#stx-pair? _%$%hd126664126724%_)
                                      (let ((_%$%e126667126729%_
                                             (gx#syntax-e
                                              _%$%hd126664126724%_)))
                                        (let ((_%$%lp-tl126669126736%_
                                               (##cdr _%$%e126667126729%_))
                                              (_%$%lp-hd126668126733%_
                                               (##car _%$%e126667126729%_)))
                                          (let ((__tmp163105
                                                 (cons _%$%lp-hd126668126733%_
                                                       _%$%arg126670126727%_)))
                                            (declare (not safe))
                                            (_%$%loop126666126720%_
                                             _%$%lp-tl126669126736%_
                                             __tmp163105))))
                                      (let ((_%$%arg126671126739%_
                                             (reverse _%$%arg126670126727%_)))
                                        (let ((_%$%g126651126742%_
                                               _%$%arg126671126739%_)
                                              (_%$%g126652126744%_
                                               _%$%hd126661126708%_)
                                              (_%$%g126653126745%_
                                               _%$%hd126658126698%_))
                                          (if (gx#identifier?
                                               _%$%g126653126745%_)
                                              (_%__kont158270158271%_
                                               _%$%g126651126742%_
                                               _%$%g126652126744%_
                                               _%$%g126653126745%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g126632126677%_)))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop126666126720%_
                           _%$%target126663126714%_
                           '())))))
                   (_%__match158306158307%_
                    (lambda (_%$%e126654126684%_
                             _%$%hd126655126688%_
                             _%$%tl126656126691%_
                             _%$%e126657126694%_
                             _%$%hd126658126698%_
                             _%$%tl126659126701%_)
                      (if (gx#stx-pair? _%$%tl126659126701%_)
                          (let ((_%$%e126660126704%_
                                 (gx#syntax-e _%$%tl126659126701%_)))
                            (let ((_%$%tl126662126711%_
                                   (##cdr _%$%e126660126704%_))
                                  (_%$%hd126661126708%_
                                   (##car _%$%e126660126704%_)))
                              (if (gx#stx-pair/null? _%$%tl126662126711%_)
                                  (let ((_%__splice158272158273%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl126662126711%_
                                          '0)))
                                    (let ((_%$%tl126665126717%_
                                           (##vector-ref
                                            _%__splice158272158273%_
                                            '1))
                                          (_%$%target126663126714%_
                                           (##vector-ref
                                            _%__splice158272158273%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl126665126717%_)
                                          (_%__match158320158321%_
                                           _%$%e126654126684%_
                                           _%$%hd126655126688%_
                                           _%$%tl126656126691%_
                                           _%$%e126657126694%_
                                           _%$%hd126658126698%_
                                           _%$%tl126659126701%_
                                           _%$%e126660126704%_
                                           _%$%hd126661126708%_
                                           _%$%tl126662126711%_
                                           _%__splice158272158273%_
                                           _%$%target126663126714%_
                                           _%$%tl126665126717%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g126632126677%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g126632126677%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g126632126677%_)))))
                   (_%__match158294158295%_
                    (lambda (_%$%e126636126781%_
                             _%$%hd126637126785%_
                             _%$%tl126638126788%_
                             _%$%e126639126791%_
                             _%$%hd126640126795%_
                             _%$%tl126641126798%_
                             _%__splice158268158269%_
                             _%$%target126642126801%_
                             _%$%tl126644126804%_)
                      (letrec ((_%$%loop126645126807%_
                                (lambda (_%$%hd126643126811%_
                                         _%$%arg126649126814%_)
                                  (if (gx#stx-pair? _%$%hd126643126811%_)
                                      (let ((_%$%e126646126816%_
                                             (gx#syntax-e
                                              _%$%hd126643126811%_)))
                                        (let ((_%$%lp-tl126648126823%_
                                               (##cdr _%$%e126646126816%_))
                                              (_%$%lp-hd126647126820%_
                                               (##car _%$%e126646126816%_)))
                                          (let ((__tmp163106
                                                 (cons _%$%lp-hd126647126820%_
                                                       _%$%arg126649126814%_)))
                                            (declare (not safe))
                                            (_%$%loop126645126807%_
                                             _%$%lp-tl126648126823%_
                                             __tmp163106))))
                                      (let ((_%$%arg126650126826%_
                                             (reverse _%$%arg126649126814%_)))
                                        (let ((_%$%g126634126829%_
                                               _%$%arg126650126826%_)
                                              (_%$%g126635126831%_
                                               _%$%hd126640126795%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (|gerbil/core/contract~Using[1]#dotted-identifier?|
                                                 _%$%g126635126831%_))
                                              (_%__kont158266158267%_
                                               _%$%g126634126829%_
                                               _%$%g126635126831%_)
                                              (_%__match158306158307%_
                                               _%$%e126636126781%_
                                               _%$%hd126637126785%_
                                               _%$%tl126638126788%_
                                               _%$%e126639126791%_
                                               _%$%hd126640126795%_
                                               _%$%tl126641126798%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop126645126807%_
                           _%$%target126642126801%_
                           '()))))))
              (if (gx#stx-pair? _%__stx158263158265%_)
                  (let ((_%$%e126636126781%_
                         (gx#syntax-e _%__stx158263158265%_)))
                    (let ((_%$%tl126638126788%_ (##cdr _%$%e126636126781%_))
                          (_%$%hd126637126785%_ (##car _%$%e126636126781%_)))
                      (if (gx#stx-pair? _%$%tl126638126788%_)
                          (let ((_%$%e126639126791%_
                                 (gx#syntax-e _%$%tl126638126788%_)))
                            (let ((_%$%tl126641126798%_
                                   (##cdr _%$%e126639126791%_))
                                  (_%$%hd126640126795%_
                                   (##car _%$%e126639126791%_)))
                              (if (gx#stx-pair/null? _%$%tl126641126798%_)
                                  (let ((_%__splice158268158269%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl126641126798%_
                                          '0)))
                                    (let ((_%$%tl126644126804%_
                                           (##vector-ref
                                            _%__splice158268158269%_
                                            '1))
                                          (_%$%target126642126801%_
                                           (##vector-ref
                                            _%__splice158268158269%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl126644126804%_)
                                          (_%__match158294158295%_
                                           _%$%e126636126781%_
                                           _%$%hd126637126785%_
                                           _%$%tl126638126788%_
                                           _%$%e126639126791%_
                                           _%$%hd126640126795%_
                                           _%$%tl126641126798%_
                                           _%__splice158268158269%_
                                           _%$%target126642126801%_
                                           _%$%tl126644126804%_)
                                          (_%__match158306158307%_
                                           _%$%e126636126781%_
                                           _%$%hd126637126785%_
                                           _%$%tl126638126788%_
                                           _%$%e126639126791%_
                                           _%$%hd126640126795%_
                                           _%$%tl126641126798%_))))
                                  (_%__match158306158307%_
                                   _%$%e126636126781%_
                                   _%$%hd126637126785%_
                                   _%$%tl126638126788%_
                                   _%$%e126639126791%_
                                   _%$%hd126640126795%_
                                   _%$%tl126641126798%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g126632126677%_)))))
                  (let () (declare (not safe)) (_%$%g126632126677%_))))))))
    (define |gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
      (lambda (_%stx126937%_ _%form126939%_)
        (letrec ((_%head?126941%_
                  (lambda (_%hd127832%_)
                    (let* ((_%__stx158323158325%_ _%hd127832%_)
                           (_%$%g127836127847%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx158323158325%_))))
                      (let ((_%__kont158326158327%_
                             (lambda (_%$%g127838127875%_)
                               (gx#stx-andmap
                                gx#identifier?
                                _%$%g127838127875%_)))
                            (_%__kont158328158329%_
                             (lambda () (gx#identifier? _%hd127832%_))))
                        (if (gx#stx-pair? _%__stx158323158325%_)
                            (let ((_%$%e127839127865%_
                                   (gx#syntax-e _%__stx158323158325%_)))
                              (let ((_%$%tl127841127872%_
                                     (##cdr _%$%e127839127865%_))
                                    (_%$%hd127840127869%_
                                     (##car _%$%e127839127865%_)))
                                (if (gx#identifier? _%$%hd127840127869%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g163107_|
                                         _%$%hd127840127869%_)
                                        (_%__kont158326158327%_
                                         _%$%tl127841127872%_)
                                        (_%__kont158328158329%_))
                                    (_%__kont158328158329%_))))
                            (_%__kont158328158329%_))))))
                 (_%declared-binding126943%_
                  (lambda (_%clause127624%_
                           _%id127626%_
                           _%expr127627%_
                           _%contract127628%_
                           _%properties127629%_)
                    (let* ((_%$%g127631127650%_
                            (lambda (_%$%g127632127646%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g127632127646%_)))
                           (_%$%g127630127828%_
                            (lambda (_%$%g127632127654%_)
                              (if (gx#stx-pair? _%$%g127632127654%_)
                                  (let ((_%$%e127636127657%_
                                         (gx#syntax-e _%$%g127632127654%_)))
                                    (let ((_%$%hd127637127661%_
                                           (##car _%$%e127636127657%_))
                                          (_%$%tl127638127664%_
                                           (##cdr _%$%e127636127657%_)))
                                      (if (gx#stx-pair? _%$%tl127638127664%_)
                                          (let ((_%$%e127639127667%_
                                                 (gx#syntax-e
                                                  _%$%tl127638127664%_)))
                                            (let ((_%$%hd127640127671%_
                                                   (##car _%$%e127639127667%_))
                                                  (_%$%tl127641127674%_
                                                   (##cdr _%$%e127639127667%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl127641127674%_)
                                                  (let ((_%$%e127642127677%_
                                                         (gx#syntax-e
                                                          _%$%tl127641127674%_)))
                                                    (let ((_%$%hd127643127681%_
                                                           (##car _%$%e127642127677%_))
                                                          (_%$%tl127644127684%_
                                                           (##cdr _%$%e127642127677%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl127644127684%_)
                                                          (let* ((_%__stx158343158345%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (|gerbil/core/contract~TypeCast[1]#normalized-formal-contract|
                             _%contract127628%_)))
                         (_%$%g127711127726%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx158343158345%_))))
                    (let ((_%__kont158346158347%_
                           (lambda ()
                             (cons (cons _%$%hd127637127661%_ '())
                                   (cons _%$%hd127640127671%_
                                         _%$%hd127643127681%_))))
                          (_%__kont158348158349%_
                           (lambda (_%$%g127713127764%_ _%$%g127714127766%_)
                             (let* ((_%$%g127782127790%_
                                     (lambda (_%$%g127783127786%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g127783127786%_)))
                                    (_%$%g127781127809%_
                                     (lambda (_%$%g127783127794%_)
                                       (cons (cons _%$%hd127637127661%_ '())
                                             (cons (cons _%$%g127714127766%_
                                                         (cons _%$%hd127640127671%_
                                                               (cons _%$%g127783127794%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons 'type:
                                                         (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'quote)
                             (cons _%$%g127783127794%_ '()))
                       _%$%hd127643127681%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (__tmp163108
                                     (let ()
                                       (declare (not safe))
                                       (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                        _%stx126937%_
                                        _%$%g127713127764%_))))
                               (declare (not safe))
                               (_%$%g127781127809%_ __tmp163108))))
                          (_%__kont158350158351%_
                           (lambda ()
                             (gx#raise-syntax-error
                              '#f
                              '"Expected : Type or :- Type after the binding expression or predicate"
                              _%stx126937%_
                              _%clause127624%_))))
                      (let* ((_%__match158368158369%_
                              (lambda (_%$%e127715127744%_
                                       _%$%hd127716127748%_
                                       _%$%tl127717127751%_
                                       _%$%e127718127754%_
                                       _%$%hd127719127758%_
                                       _%$%tl127720127761%_)
                                (let ((_%$%g127713127764%_
                                       _%$%hd127719127758%_)
                                      (_%$%g127714127766%_
                                       _%$%hd127716127748%_))
                                  (if (and (gx#identifier? _%$%g127714127766%_)
                                           (member _%$%g127714127766%_
                                                   '(: :-)
                                                   gx#free-identifier=?))
                                      (let ()
                                        (declare (not safe))
                                        (_%__kont158348158349%_
                                         _%$%g127713127764%_
                                         _%$%g127714127766%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%__kont158350158351%_))))))
                             (_%$%g127709127813%_
                              (lambda ()
                                (if (gx#stx-pair? _%__stx158343158345%_)
                                    (let ((_%$%e127715127744%_
                                           (gx#syntax-e
                                            _%__stx158343158345%_)))
                                      (let ((_%$%tl127717127751%_
                                             (##cdr _%$%e127715127744%_))
                                            (_%$%hd127716127748%_
                                             (##car _%$%e127715127744%_)))
                                        (if (gx#stx-pair? _%$%tl127717127751%_)
                                            (let ((_%$%e127718127754%_
                                                   (gx#syntax-e
                                                    _%$%tl127717127751%_)))
                                              (let ((_%$%tl127720127761%_
                                                     (##cdr _%$%e127718127754%_))
                                                    (_%$%hd127719127758%_
                                                     (##car _%$%e127718127754%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl127720127761%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%__match158368158369%_
                                                       _%$%e127715127744%_
                                                       _%$%hd127716127748%_
                                                       _%$%tl127717127751%_
                                                       _%$%e127718127754%_
                                                       _%$%hd127719127758%_
                                                       _%$%tl127720127761%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%__kont158350158351%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont158350158351%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont158350158351%_))))))
                        (if (gx#stx-null? _%__stx158343158345%_)
                            (let ()
                              (declare (not safe))
                              (_%__kont158346158347%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g127709127813%_))))))
                  (let ()
                    (declare (not safe))
                    (_%$%g127631127650%_ _%$%g127632127654%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g127631127650%_
                                                     _%$%g127632127654%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g127631127650%_
                                             _%$%g127632127654%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g127631127650%_
                                     _%$%g127632127654%_)))))
                           (__tmp163109
                            (list _%id127626%_
                                  _%expr127627%_
                                  _%properties127629%_)))
                      (declare (not safe))
                      (_%$%g127630127828%_ __tmp163109))))
                 (_%add-binding126944%_
                  (lambda (_%clause127272%_ _%rest127274%_)
                    (let* ((_%__stx158371158373%_ _%clause127272%_)
                           (_%$%g127280127331%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx158371158373%_))))
                      (let ((_%__kont158374158375%_
                             (lambda (_%$%g127282127566%_
                                      _%$%g127283127568%_
                                      _%$%g127284127569%_
                                      _%$%g127285127570%_)
                               (let* ((_%$%g127589127597%_
                                       (lambda (_%$%g127590127593%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g127590127593%_)))
                                      (_%$%g127588127616%_
                                       (lambda (_%$%g127590127601%_)
                                         (cons (cons (cons _%$%g127590127601%_
                                                           '())
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'lambda)
                         (cons (cons (gx#datum->syntax '#f 'value) '())
                               (cons (cons (gx#datum->syntax '#f ':~)
                                           (cons (gx#datum->syntax '#f 'value)
                                                 (cons _%$%g127283127568%_
                                                       '())))
                                     '())))
                   '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (cons (let ((__tmp163111
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           ':~)
                          (cons _%$%g127284127569%_
                                (cons _%$%g127283127568%_ '()))))
                   (__tmp163110
                    (cons 'check-assignment:
                          (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                      (cons _%$%g127590127601%_ '()))
                                '()))))
               (declare (not safe))
               (_%declared-binding126943%_
                _%clause127272%_
                _%$%g127285127570%_
                __tmp163111
                _%$%g127282127566%_
                __tmp163110))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%rest127274%_))))
                                      (__tmp163112
                                       (gx#genident _%$%g127285127570%_)))
                                 (declare (not safe))
                                 (_%$%g127588127616%_ __tmp163112))))
                            (_%__kont158376158377%_
                             (lambda (_%$%g127298127502%_ _%$%g127299127504%_)
                               (cons (cons _%$%g127299127504%_
                                           (cons _%$%g127298127502%_ '()))
                                     _%rest127274%_)))
                            (_%__kont158378158379%_
                             (lambda (_%$%g127309127415%_ _%$%g127310127417%_)
                               (let ((_%type127430%_
                                      (if (memq (gx#stx-e _%form126939%_)
                                                '(letrec-values letrec*-values))
                                          '#f
                                          (let ()
                                            (declare (not safe))
                                            (|gerbil/core/contract~Using[1]#shallow-type|
                                             _%$%g127309127415%_)))))
                                 (if _%type127430%_
                                     (let* ((_%$%g127433127441%_
                                             (lambda (_%$%g127434127437%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g127434127437%_)))
                                            (_%$%g127432127461%_
                                             (lambda (_%$%g127434127445%_)
                                               (cons (cons (cons _%$%g127310127417%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())
                   (cons _%$%g127309127415%_
                         (cons 'inferred-type:
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g127434127445%_ '()))
                                     '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%rest127274%_))))
                                       (declare (not safe))
                                       (_%$%g127432127461%_ _%type127430%_))
                                     (cons (cons (cons _%$%g127310127417%_ '())
                                                 (cons _%$%g127309127415%_
                                                       '()))
                                           _%rest127274%_)))))
                            (_%__kont158380158381%_
                             (lambda (_%$%g127317127369%_
                                      _%$%g127318127371%_
                                      _%$%g127319127372%_)
                               (cons (let ()
                                       (declare (not safe))
                                       (_%declared-binding126943%_
                                        _%clause127272%_
                                        _%$%g127319127372%_
                                        _%$%g127318127371%_
                                        _%$%g127317127369%_
                                        '()))
                                     _%rest127274%_)))
                            (_%__kont158382158383%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Expected a name and initializer, optionally followed by a contract, or a values binding"
                                _%stx126937%_
                                _%clause127272%_))))
                        (let* ((_%__match158462158463%_
                                (lambda (_%$%e127320127349%_
                                         _%$%hd127321127353%_
                                         _%$%tl127322127356%_
                                         _%$%e127323127359%_
                                         _%$%hd127324127363%_
                                         _%$%tl127325127366%_)
                                  (let ((_%$%g127317127369%_
                                         _%$%tl127325127366%_)
                                        (_%$%g127318127371%_
                                         _%$%hd127324127363%_)
                                        (_%$%g127319127372%_
                                         _%$%hd127321127353%_))
                                    (if (gx#identifier? _%$%g127319127372%_)
                                        (_%__kont158380158381%_
                                         _%$%g127317127369%_
                                         _%$%g127318127371%_
                                         _%$%g127319127372%_)
                                        (_%__kont158382158383%_)))))
                               (_%__match158450158451%_
                                (lambda (_%$%e127311127395%_
                                         _%$%hd127312127399%_
                                         _%$%tl127313127402%_
                                         _%$%e127314127405%_
                                         _%$%hd127315127409%_
                                         _%$%tl127316127412%_)
                                  (let ((_%$%g127309127415%_
                                         _%$%hd127315127409%_)
                                        (_%$%g127310127417%_
                                         _%$%hd127312127399%_))
                                    (if (gx#identifier? _%$%g127310127417%_)
                                        (_%__kont158378158379%_
                                         _%$%g127309127415%_
                                         _%$%g127310127417%_)
                                        (_%__match158462158463%_
                                         _%$%e127311127395%_
                                         _%$%hd127312127399%_
                                         _%$%tl127313127402%_
                                         _%$%e127314127405%_
                                         _%$%hd127315127409%_
                                         _%$%tl127316127412%_)))))
                               (_%__match158442158443%_
                                (lambda (_%$%e127311127395%_
                                         _%$%hd127312127399%_
                                         _%$%tl127313127402%_)
                                  (if (gx#stx-pair? _%$%tl127313127402%_)
                                      (let ((_%$%e127314127405%_
                                             (gx#syntax-e
                                              _%$%tl127313127402%_)))
                                        (let ((_%$%tl127316127412%_
                                               (##cdr _%$%e127314127405%_))
                                              (_%$%hd127315127409%_
                                               (##car _%$%e127314127405%_)))
                                          (if (gx#stx-null?
                                               _%$%tl127316127412%_)
                                              (_%__match158450158451%_
                                               _%$%e127311127395%_
                                               _%$%hd127312127399%_
                                               _%$%tl127313127402%_
                                               _%$%e127314127405%_
                                               _%$%hd127315127409%_
                                               _%$%tl127316127412%_)
                                              (_%__match158462158463%_
                                               _%$%e127311127395%_
                                               _%$%hd127312127399%_
                                               _%$%tl127313127402%_
                                               _%$%e127314127405%_
                                               _%$%hd127315127409%_
                                               _%$%tl127316127412%_))))
                                      (_%__kont158382158383%_))))
                               (_%__match158436158437%_
                                (lambda (_%$%e127300127472%_
                                         _%$%hd127301127476%_
                                         _%$%tl127302127479%_
                                         _%$%e127303127482%_
                                         _%$%hd127304127486%_
                                         _%$%tl127305127489%_
                                         _%$%e127306127492%_
                                         _%$%hd127307127496%_
                                         _%$%tl127308127499%_)
                                  (let ((_%$%g127298127502%_
                                         _%$%hd127307127496%_)
                                        (_%$%g127299127504%_
                                         _%$%tl127305127489%_))
                                    (if (gx#stx-andmap
                                         gx#identifier?
                                         _%$%g127299127504%_)
                                        (_%__kont158376158377%_
                                         _%$%g127298127502%_
                                         _%$%g127299127504%_)
                                        (_%__match158450158451%_
                                         _%$%e127300127472%_
                                         _%$%hd127301127476%_
                                         _%$%tl127302127479%_
                                         _%$%e127306127492%_
                                         _%$%hd127307127496%_
                                         _%$%tl127308127499%_)))))
                               (_%__match158418158419%_
                                (lambda (_%$%e127300127472%_
                                         _%$%hd127301127476%_
                                         _%$%tl127302127479%_)
                                  (if (gx#stx-pair? _%$%hd127301127476%_)
                                      (let ((_%$%e127303127482%_
                                             (gx#syntax-e
                                              _%$%hd127301127476%_)))
                                        (let ((_%$%tl127305127489%_
                                               (##cdr _%$%e127303127482%_))
                                              (_%$%hd127304127486%_
                                               (##car _%$%e127303127482%_)))
                                          (if (gx#identifier?
                                               _%$%hd127304127486%_)
                                              (if (gx#free-identifier=?
                                                   |gerbil/core/contract~TypedDefinitions[1]#_g163113_|
                                                   _%$%hd127304127486%_)
                                                  (if (gx#stx-pair?
                                                       _%$%tl127302127479%_)
                                                      (let ((_%$%e127306127492%_
                                                             (gx#syntax-e
                                                              _%$%tl127302127479%_)))
                                                        (let ((_%$%tl127308127499%_
                                                               (##cdr _%$%e127306127492%_))
                                                              (_%$%hd127307127496%_
                                                               (##car _%$%e127306127492%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl127308127499%_)
                                                              (_%__match158436158437%_
                                                               _%$%e127300127472%_
                                                               _%$%hd127301127476%_
                                                               _%$%tl127302127479%_
                                                               _%$%e127303127482%_
                                                               _%$%hd127304127486%_
                                                               _%$%tl127305127489%_
                                                               _%$%e127306127492%_
                                                               _%$%hd127307127496%_
                                                               _%$%tl127308127499%_)
                                                              (_%__match158462158463%_
                                                               _%$%e127300127472%_
                                                               _%$%hd127301127476%_
                                                               _%$%tl127302127479%_
                                                               _%$%e127306127492%_
                                                               _%$%hd127307127496%_
                                                               _%$%tl127308127499%_))))
                                                      (_%__kont158382158383%_))
                                                  (_%__match158442158443%_
                                                   _%$%e127300127472%_
                                                   _%$%hd127301127476%_
                                                   _%$%tl127302127479%_))
                                              (_%__match158442158443%_
                                               _%$%e127300127472%_
                                               _%$%hd127301127476%_
                                               _%$%tl127302127479%_))))
                                      (_%__match158442158443%_
                                       _%$%e127300127472%_
                                       _%$%hd127301127476%_
                                       _%$%tl127302127479%_))))
                               (_%__match158412158413%_
                                (lambda (_%$%e127286127526%_
                                         _%$%hd127287127530%_
                                         _%$%tl127288127533%_
                                         _%$%e127289127536%_
                                         _%$%hd127290127540%_
                                         _%$%tl127291127543%_
                                         _%$%e127292127546%_
                                         _%$%hd127293127550%_
                                         _%$%tl127294127553%_
                                         _%$%e127295127556%_
                                         _%$%hd127296127560%_
                                         _%$%tl127297127563%_)
                                  (let ((_%$%g127282127566%_
                                         _%$%tl127297127563%_)
                                        (_%$%g127283127568%_
                                         _%$%hd127296127560%_)
                                        (_%$%g127284127569%_
                                         _%$%hd127290127540%_)
                                        (_%$%g127285127570%_
                                         _%$%hd127287127530%_))
                                    (if (gx#identifier? _%$%g127285127570%_)
                                        (_%__kont158374158375%_
                                         _%$%g127282127566%_
                                         _%$%g127283127568%_
                                         _%$%g127284127569%_
                                         _%$%g127285127570%_)
                                        (_%__match158418158419%_
                                         _%$%e127286127526%_
                                         _%$%hd127287127530%_
                                         _%$%tl127288127533%_))))))
                          (if (gx#stx-pair? _%__stx158371158373%_)
                              (let ((_%$%e127286127526%_
                                     (gx#syntax-e _%__stx158371158373%_)))
                                (let ((_%$%tl127288127533%_
                                       (##cdr _%$%e127286127526%_))
                                      (_%$%hd127287127530%_
                                       (##car _%$%e127286127526%_)))
                                  (if (gx#stx-pair? _%$%tl127288127533%_)
                                      (let ((_%$%e127289127536%_
                                             (gx#syntax-e
                                              _%$%tl127288127533%_)))
                                        (let ((_%$%tl127291127543%_
                                               (##cdr _%$%e127289127536%_))
                                              (_%$%hd127290127540%_
                                               (##car _%$%e127289127536%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl127291127543%_)
                                              (let ((_%$%e127292127546%_
                                                     (gx#syntax-e
                                                      _%$%tl127291127543%_)))
                                                (let ((_%$%tl127294127553%_
                                                       (##cdr _%$%e127292127546%_))
                                                      (_%$%hd127293127550%_
                                                       (##car _%$%e127292127546%_)))
                                                  (if (gx#identifier?
                                                       _%$%hd127293127550%_)
                                                      (if (gx#free-identifier=?
                                                           |gerbil/core/contract~TypedDefinitions[1]#_g163114_|
                                                           _%$%hd127293127550%_)
                                                          (if (gx#stx-pair?
                                                               _%$%tl127294127553%_)
                                                              (let ((_%$%e127295127556%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl127294127553%_)))
                        (let ((_%$%tl127297127563%_
                               (##cdr _%$%e127295127556%_))
                              (_%$%hd127296127560%_
                               (##car _%$%e127295127556%_)))
                          (_%__match158412158413%_
                           _%$%e127286127526%_
                           _%$%hd127287127530%_
                           _%$%tl127288127533%_
                           _%$%e127289127536%_
                           _%$%hd127290127540%_
                           _%$%tl127291127543%_
                           _%$%e127292127546%_
                           _%$%hd127293127550%_
                           _%$%tl127294127553%_
                           _%$%e127295127556%_
                           _%$%hd127296127560%_
                           _%$%tl127297127563%_)))
                      (_%__match158418158419%_
                       _%$%e127286127526%_
                       _%$%hd127287127530%_
                       _%$%tl127288127533%_))
                  (_%__match158418158419%_
                   _%$%e127286127526%_
                   _%$%hd127287127530%_
                   _%$%tl127288127533%_))
              (_%__match158418158419%_
               _%$%e127286127526%_
               _%$%hd127287127530%_
               _%$%tl127288127533%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match158418158419%_
                                               _%$%e127286127526%_
                                               _%$%hd127287127530%_
                                               _%$%tl127288127533%_))))
                                      (_%__match158418158419%_
                                       _%$%e127286127526%_
                                       _%$%hd127287127530%_
                                       _%$%tl127288127533%_))))
                              (_%__kont158382158383%_))))))))
          (let* ((_%$%g126946126974%_
                  (lambda (_%$%g126947126970%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g126947126970%_)))
                 (_%$%g126945127268%_
                  (lambda (_%$%g126947126978%_)
                    (if (gx#stx-pair? _%$%g126947126978%_)
                        (let ((_%$%e126951126981%_
                               (gx#syntax-e _%$%g126947126978%_)))
                          (let ((_%$%hd126952126985%_
                                 (##car _%$%e126951126981%_))
                                (_%$%tl126953126988%_
                                 (##cdr _%$%e126951126981%_)))
                            (if (gx#stx-pair? _%$%tl126953126988%_)
                                (let ((_%$%e126954126991%_
                                       (gx#syntax-e _%$%tl126953126988%_)))
                                  (let ((_%$%hd126955126995%_
                                         (##car _%$%e126954126991%_))
                                        (_%$%tl126956126998%_
                                         (##cdr _%$%e126954126991%_)))
                                    (if (gx#stx-pair? _%$%tl126956126998%_)
                                        (let ((_%$%e126957127001%_
                                               (gx#syntax-e
                                                _%$%tl126956126998%_)))
                                          (let ((_%$%hd126958127005%_
                                                 (##car _%$%e126957127001%_))
                                                (_%$%tl126959127008%_
                                                 (##cdr _%$%e126957127001%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl126959127008%_)
                                                (let ((_g163115_
                                                       (gx#syntax-split-splice
                                                        _%$%tl126959127008%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g163116_
                                                           (if (##values?
                                                                _g163115_)
                                                               (##values-length
                                                                _g163115_)
                                                               1)))
                                                      (if (not (##fx= _g163116_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g163116_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target126960127011%_
                                                           (##values-ref
                                                            _g163115_
                                                            0))
                                                          (_%$%tl126962127014%_
                                                           (##values-ref
                                                            _g163115_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl126962127014%_)
                                                          (letrec ((_%$%loop126963127017%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd126961127021%_
                                     _%$%rest126967127024%_)
                              (if (gx#stx-pair? _%$%hd126961127021%_)
                                  (let ((_%$%e126964127026%_
                                         (gx#syntax-e _%$%hd126961127021%_)))
                                    (let ((_%$%lp-hd126965127030%_
                                           (##car _%$%e126964127026%_))
                                          (_%$%lp-tl126966127033%_
                                           (##cdr _%$%e126964127026%_)))
                                      (let ((__tmp163117
                                             (cons _%$%lp-hd126965127030%_
                                                   _%$%rest126967127024%_)))
                                        (declare (not safe))
                                        (_%$%loop126963127017%_
                                         _%$%lp-tl126966127033%_
                                         __tmp163117))))
                                  (let* ((_%$%rest126968127036%_
                                          (reverse _%$%rest126967127024%_))
                                         (_%$%g127064127088%_
                                          (lambda (_%$%g127065127084%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g127065127084%_)))
                                         (_%$%g127063127181%_
                                          (lambda (_%$%g127065127092%_)
                                            (if (gx#stx-pair?
                                                 _%$%g127065127092%_)
                                                (let ((_%$%e127068127095%_
                                                       (gx#syntax-e
                                                        _%$%g127065127092%_)))
                                                  (let ((_%$%hd127069127099%_
                                                         (##car _%$%e127068127095%_))
                                                        (_%$%tl127070127102%_
                                                         (##cdr _%$%e127068127095%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl127070127102%_)
                                                        (let ((_%$%e127071127105%_
                                                               (gx#syntax-e
                                                                _%$%tl127070127102%_)))
                                                          (let ((_%$%hd127072127109%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e127071127105%_))
                        (_%$%tl127073127112%_ (##cdr _%$%e127071127105%_)))
                    (if (gx#stx-pair/null? _%$%hd127072127109%_)
                        (let ((_g163118_
                               (gx#syntax-split-splice
                                _%$%hd127072127109%_
                                '0)))
                          (begin
                            (let ((_g163119_
                                   (if (##values? _g163118_)
                                       (##values-length _g163118_)
                                       1)))
                              (if (not (##fx= _g163119_ 2))
                                  (error "Context expects 2 values"
                                         _g163119_)))
                            (let ((_%$%target127074127115%_
                                   (##values-ref _g163118_ 0))
                                  (_%$%tl127076127118%_
                                   (##values-ref _g163118_ 1)))
                              (if (gx#stx-null? _%$%tl127076127118%_)
                                  (letrec ((_%$%loop127077127121%_
                                            (lambda (_%$%hd127075127125%_
                                                     _%$%clause127081127128%_)
                                              (if (gx#stx-pair?
                                                   _%$%hd127075127125%_)
                                                  (let ((_%$%e127078127130%_
                                                         (gx#syntax-e
                                                          _%$%hd127075127125%_)))
                                                    (let ((_%$%lp-hd127079127134%_
                                                           (##car _%$%e127078127130%_))
                                                          (_%$%lp-tl127080127137%_
                                                           (##cdr _%$%e127078127130%_)))
                                                      (let ((__tmp163120
                                                             (cons _%$%lp-hd127079127134%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause127081127128%_)))
                (declare (not safe))
                (_%$%loop127077127121%_ _%$%lp-tl127080127137%_ __tmp163120))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%clause127082127140%_
                                                         (reverse _%$%clause127081127128%_)))
                                                    (if (gx#stx-null?
                                                         _%$%tl127073127112%_)
                                                        (cons _%$%hd127069127099%_
                                                              (cons (foldr (lambda (_%$%g127164127169%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                            _%$%g127165127172%_)
                                     (cons _%$%g127164127169%_
                                           _%$%g127165127172%_))
                                   '()
                                   _%$%clause127082127140%_)
                            (cons _%$%hd126958127005%_
                                  (foldr (lambda (_%$%g127166127175%_
                                                  _%$%g127167127178%_)
                                           (cons _%$%g127166127175%_
                                                 _%$%g127167127178%_))
                                         '()
                                         _%$%rest126968127036%_))))
                (let ()
                  (declare (not safe))
                  (_%$%g127064127088%_ _%$%g127065127092%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop127077127121%_
                                       _%$%target127074127115%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g127064127088%_
                                     _%$%g127065127092%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%g127064127088%_ _%$%g127065127092%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g127064127088%_ _%$%g127065127092%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g127064127088%_
                                                   _%$%g127065127092%_)))))
                                         (__tmp163121
                                          (list _%form126939%_
                                                (let* ((_%__stx158465158467%_
                                                        _%$%hd126955126995%_)
                                                       (_%$%g127186127203%_
                                                        (lambda ()
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%__stx158465158467%_))))
                                                  (let ((_%__kont158468158469%_
                                                         (lambda (_%$%g127188127247%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g127189127249%_
                          _%$%g127190127250%_)
                   (let ()
                     (declare (not safe))
                     (_%add-binding126944%_ _%$%hd126955126995%_ '()))))
                (_%__kont158470158471%_
                 (lambda (_%$%g127197127210%_)
                   (gx#stx-foldr
                    _%add-binding126944%_
                    '()
                    _%$%g127197127210%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let* ((_%$%g127185127220%_
                                                            (lambda ()
                                                              (let ((_%$%g127197127210%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%__stx158465158467%_))
                        (if (gx#stx-list? _%$%g127197127210%_)
                            (let ()
                              (declare (not safe))
                              (_%__kont158470158471%_ _%$%g127197127210%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g127186127203%_))))))
                   (_%__match158484158485%_
                    (lambda (_%$%e127191127227%_
                             _%$%hd127192127231%_
                             _%$%tl127193127234%_
                             _%$%e127194127237%_
                             _%$%hd127195127241%_
                             _%$%tl127196127244%_)
                      (let ((_%$%g127188127247%_ _%$%tl127196127244%_)
                            (_%$%g127189127249%_ _%$%hd127195127241%_)
                            (_%$%g127190127250%_ _%$%hd127192127231%_))
                        (if (let ()
                              (declare (not safe))
                              (_%head?126941%_ _%$%g127190127250%_))
                            (let ()
                              (declare (not safe))
                              (_%__kont158468158469%_
                               _%$%g127188127247%_
                               _%$%g127189127249%_
                               _%$%g127190127250%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g127185127220%_)))))))
              (if (gx#stx-pair? _%__stx158465158467%_)
                  (let ((_%$%e127191127227%_
                         (gx#syntax-e _%__stx158465158467%_)))
                    (let ((_%$%tl127193127234%_ (##cdr _%$%e127191127227%_))
                          (_%$%hd127192127231%_ (##car _%$%e127191127227%_)))
                      (if (gx#stx-pair? _%$%tl127193127234%_)
                          (let ((_%$%e127194127237%_
                                 (gx#syntax-e _%$%tl127193127234%_)))
                            (let ((_%$%tl127196127244%_
                                   (##cdr _%$%e127194127237%_))
                                  (_%$%hd127195127241%_
                                   (##car _%$%e127194127237%_)))
                              (let ()
                                (declare (not safe))
                                (_%__match158484158485%_
                                 _%$%e127191127227%_
                                 _%$%hd127192127231%_
                                 _%$%tl127193127234%_
                                 _%$%e127194127237%_
                                 _%$%hd127195127241%_
                                 _%$%tl127196127244%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g127185127220%_)))))
                  (let () (declare (not safe)) (_%$%g127185127220%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (declare (not safe))
                                    (_%$%g127063127181%_ __tmp163121))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop126963127017%_ _%$%target126960127011%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g126946126974%_ _%$%g126947126978%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g126946126974%_
                                                   _%$%g126947126978%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g126946126974%_
                                           _%$%g126947126978%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g126946126974%_ _%$%g126947126978%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g126946126974%_ _%$%g126947126978%_))))))
            (declare (not safe))
            (_%$%g126945127268%_ _%stx126937%_)))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#let/c|
      (lambda (_%stx127894%_)
        (let* ((_%__stx158535158537%_ _%stx127894%_)
               (_%$%g127900128037%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx158535158537%_))))
          (let ((_%__kont158538158539%_
                 (lambda (_%$%g127902128539%_
                          _%$%g127903128541%_
                          _%$%g127904128542%_
                          _%$%g127905128543%_
                          _%$%g127906128544%_
                          _%$%g127907128545%_)
                   (let* ((_%$%g128576128584%_
                           (lambda (_%$%g128577128580%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g128577128580%_)))
                          (_%$%g128575128611%_
                           (lambda (_%$%g128577128588%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (gx#datum->syntax '#f '@loop)
                                         (cons (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'letrec)
                                                           (cons (cons (cons _%$%g127907128545%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     (cons _%$%g128577128588%_ '()))
                               '())
                         (cons _%$%g127907128545%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (foldr (lambda (_%$%g128602128605%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g128603128608%_)
                      (cons _%$%g128602128605%_ _%$%g128603128608%_))
                    '()
                    _%$%g127905128543%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp163122
                           (let _%loop128615%_ ((_%rest128618%_
                                                 (begin
                                                   (gx#syntax-check-splice-targets
                                                    _%$%g127904128542%_
                                                    _%$%g127906128544%_)
                                                   (foldr (lambda (_%$%g128894128900%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g128895128903%_
                           _%$%g128896128905%_)
                    (cons (cons _%$%g128895128903%_
                                (foldr (lambda (_%$%g128897128908%_
                                                _%$%g128898128911%_)
                                         (cons _%$%g128897128908%_
                                               _%$%g128898128911%_))
                                       '()
                                       _%$%g128894128900%_))
                          _%$%g128896128905%_))
                  '()
                  _%$%g127904128542%_
                  _%$%g127906128544%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%formals128620%_ '()))
                             (let* ((_%__stx158487158489%_ _%rest128618%_)
                                    (_%$%g128624128658%_
                                     (lambda ()
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%__stx158487158489%_))))
                               (let ((_%__kont158490158491%_
                                      (lambda (_%$%g128626128876%_
                                               _%$%g128627128878%_)
                                        (let ((__tmp163123
                                               (cons _%$%g128627128878%_
                                                     _%formals128620%_)))
                                          (declare (not safe))
                                          (_%loop128615%_
                                           _%$%g128626128876%_
                                           __tmp163123))))
                                     (_%__kont158492158493%_
                                      (lambda (_%$%g128634128820%_
                                               _%$%g128635128822%_
                                               _%$%g128636128823%_)
                                        (let ((__tmp163124
                                               (cons (cons _%$%g128636128823%_
                                                           (foldr (lambda (_%$%g128840128843%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g128841128846%_)
                            (cons _%$%g128840128843%_ _%$%g128841128846%_))
                          '()
                          _%$%g128635128822%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%formals128620%_)))
                                          (declare (not safe))
                                          (_%loop128615%_
                                           _%$%g128634128820%_
                                           __tmp163124))))
                                     (_%__kont158496158497%_
                                      (lambda (_%$%g128652128665%_)
                                        (let* ((_%$%g128677128694%_
                                                (lambda (_%$%g128678128690%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g128678128690%_)))
                                               (_%$%g128676128761%_
                                                (lambda (_%$%g128678128698%_)
                                                  (if (gx#stx-pair/null?
                                                       _%$%g128678128698%_)
                                                      (let ((_g163125_
                                                             (gx#syntax-split-splice
                                                              _%$%g128678128698%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g163126_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g163125_)
                             (##values-length _g163125_)
                             1)))
                    (if (not (##fx= _g163126_ 2))
                        (error "Context expects 2 values" _g163126_)))
                  (let ((_%$%target128680128701%_ (##values-ref _g163125_ 0))
                        (_%$%tl128682128704%_ (##values-ref _g163125_ 1)))
                    (if (gx#stx-null? _%$%tl128682128704%_)
                        (letrec ((_%$%loop128683128707%_
                                  (lambda (_%$%hd128681128711%_
                                           _%$%formal128687128714%_)
                                    (if (gx#stx-pair? _%$%hd128681128711%_)
                                        (let ((_%$%e128684128716%_
                                               (gx#syntax-e
                                                _%$%hd128681128711%_)))
                                          (let ((_%$%lp-hd128685128720%_
                                                 (##car _%$%e128684128716%_))
                                                (_%$%lp-tl128686128723%_
                                                 (##cdr _%$%e128684128716%_)))
                                            (let ((__tmp163127
                                                   (cons _%$%lp-hd128685128720%_
                                                         _%$%formal128687128714%_)))
                                              (declare (not safe))
                                              (_%$%loop128683128707%_
                                               _%$%lp-tl128686128723%_
                                               __tmp163127))))
                                        (let ((_%$%formal128688128726%_
                                               (reverse _%$%formal128687128714%_)))
                                          (gx#stx-wrap-source
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  'lambda/c)
                                                 (cons (foldr (lambda (_%$%g128744128749%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g128745128752%_)
                        (cons _%$%g128744128749%_ _%$%g128745128752%_))
                      _%$%g128652128665%_
                      _%$%formal128688128726%_)
               (cons (gx#datum->syntax '#f '=>)
                     (cons _%$%g127903128541%_
                           (foldr (lambda (_%$%g128746128755%_
                                           _%$%g128747128758%_)
                                    (cons _%$%g128746128755%_
                                          _%$%g128747128758%_))
                                  '()
                                  _%$%g127902128539%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (gx#stx-source _%stx127894%_)))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop128683128707%_
                             _%$%target128680128701%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g128677128694%_ _%$%g128678128698%_))))))
              (let ()
                (declare (not safe))
                (_%$%g128677128694%_ _%$%g128678128698%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp163128
                                                (reverse! _%formals128620%_)))
                                          (declare (not safe))
                                          (_%$%g128676128761%_ __tmp163128)))))
                                 (let* ((_%__match158532158533%_
                                         (lambda (_%$%e128637128772%_
                                                  _%$%hd128638128776%_
                                                  _%$%tl128639128779%_
                                                  _%$%e128640128782%_
                                                  _%$%hd128641128786%_
                                                  _%$%tl128642128789%_
                                                  _%__splice158494158495%_
                                                  _%$%target128643128792%_
                                                  _%$%tl128645128795%_)
                                           (letrec ((_%$%loop128646128798%_
                                                     (lambda (_%$%hd128644128802%_
                                                              _%$%contract128650128805%_)
                                                       (if (gx#stx-pair?
                                                            _%$%hd128644128802%_)
                                                           (let ((_%$%e128647128807%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%hd128644128802%_)))
                     (let ((_%$%lp-tl128649128814%_
                            (##cdr _%$%e128647128807%_))
                           (_%$%lp-hd128648128811%_
                            (##car _%$%e128647128807%_)))
                       (let ((__tmp163129
                              (cons _%$%lp-hd128648128811%_
                                    _%$%contract128650128805%_)))
                         (declare (not safe))
                         (_%$%loop128646128798%_
                          _%$%lp-tl128649128814%_
                          __tmp163129))))
                   (let ((_%$%contract128651128817%_
                          (reverse _%$%contract128650128805%_)))
                     (_%__kont158492158493%_
                      _%$%tl128639128779%_
                      _%$%contract128651128817%_
                      _%$%hd128641128786%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%loop128646128798%_
                                                _%$%target128643128792%_
                                                '())))))
                                        (_%__match158524158525%_
                                         (lambda (_%$%e128637128772%_
                                                  _%$%hd128638128776%_
                                                  _%$%tl128639128779%_
                                                  _%$%e128640128782%_
                                                  _%$%hd128641128786%_
                                                  _%$%tl128642128789%_)
                                           (if (gx#stx-pair/null?
                                                _%$%tl128642128789%_)
                                               (let ((_%__splice158494158495%_
                                                      (gx#syntax-split-splice->vector
                                                       _%$%tl128642128789%_
                                                       '0)))
                                                 (let ((_%$%tl128645128795%_
                                                        (##vector-ref
                                                         _%__splice158494158495%_
                                                         '1))
                                                       (_%$%target128643128792%_
                                                        (##vector-ref
                                                         _%__splice158494158495%_
                                                         '0)))
                                                   (if (gx#stx-null?
                                                        _%$%tl128645128795%_)
                                                       (_%__match158532158533%_
                                                        _%$%e128637128772%_
                                                        _%$%hd128638128776%_
                                                        _%$%tl128639128779%_
                                                        _%$%e128640128782%_
                                                        _%$%hd128641128786%_
                                                        _%$%tl128642128789%_
                                                        _%__splice158494158495%_
                                                        _%$%target128643128792%_
                                                        _%$%tl128645128795%_)
                                                       (_%__kont158496158497%_
                                                        _%__stx158487158489%_))))
                                               (_%__kont158496158497%_
                                                _%__stx158487158489%_))))
                                        (_%__match158512158513%_
                                         (lambda (_%$%e128628128856%_
                                                  _%$%hd128629128860%_
                                                  _%$%tl128630128863%_
                                                  _%$%e128631128866%_
                                                  _%$%hd128632128870%_
                                                  _%$%tl128633128873%_)
                                           (let ((_%$%g128626128876%_
                                                  _%$%tl128630128863%_)
                                                 (_%$%g128627128878%_
                                                  _%$%hd128632128870%_))
                                             (if (gx#identifier?
                                                  _%$%g128627128878%_)
                                                 (_%__kont158490158491%_
                                                  _%$%g128626128876%_
                                                  _%$%g128627128878%_)
                                                 (_%__match158524158525%_
                                                  _%$%e128628128856%_
                                                  _%$%hd128629128860%_
                                                  _%$%tl128630128863%_
                                                  _%$%e128631128866%_
                                                  _%$%hd128632128870%_
                                                  _%$%tl128633128873%_))))))
                                   (if (gx#stx-pair? _%__stx158487158489%_)
                                       (let ((_%$%e128628128856%_
                                              (gx#syntax-e
                                               _%__stx158487158489%_)))
                                         (let ((_%$%tl128630128863%_
                                                (##cdr _%$%e128628128856%_))
                                               (_%$%hd128629128860%_
                                                (##car _%$%e128628128856%_)))
                                           (if (gx#stx-pair?
                                                _%$%hd128629128860%_)
                                               (let ((_%$%e128631128866%_
                                                      (gx#syntax-e
                                                       _%$%hd128629128860%_)))
                                                 (let ((_%$%tl128633128873%_
                                                        (##cdr _%$%e128631128866%_))
                                                       (_%$%hd128632128870%_
                                                        (##car _%$%e128631128866%_)))
                                                   (if (gx#stx-null?
                                                        _%$%tl128633128873%_)
                                                       (_%__match158512158513%_
                                                        _%$%e128628128856%_
                                                        _%$%hd128629128860%_
                                                        _%$%tl128630128863%_
                                                        _%$%e128631128866%_
                                                        _%$%hd128632128870%_
                                                        _%$%tl128633128873%_)
                                                       (_%__match158524158525%_
                                                        _%$%e128628128856%_
                                                        _%$%hd128629128860%_
                                                        _%$%tl128630128863%_
                                                        _%$%e128631128866%_
                                                        _%$%hd128632128870%_
                                                        _%$%tl128633128873%_))))
                                               (_%__kont158496158497%_
                                                _%__stx158487158489%_))))
                                       (_%__kont158496158497%_
                                        _%__stx158487158489%_))))))))
                     (declare (not safe))
                     (_%$%g128575128611%_ __tmp163122))))
                (_%__kont158544158545%_
                 (lambda (_%$%g127960128291%_
                          _%$%g127961128293%_
                          _%$%g127962128294%_
                          _%$%g127963128295%_
                          _%$%g127964128296%_)
                   (cons (gx#datum->syntax '#f 'let/c)
                         (cons _%$%g127964128296%_
                               (cons (begin
                                       (gx#syntax-check-splice-targets
                                        _%$%g127961128293%_
                                        _%$%g127962128294%_
                                        _%$%g127963128295%_)
                                       (foldr (lambda (_%$%g128343128352%_
                                                       _%$%g128344128355%_
                                                       _%$%g128345128357%_
                                                       _%$%g128346128359%_)
                                                (cons (cons _%$%g128345128357%_
                                                            (cons _%$%g128344128355%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (foldr (lambda (_%$%g128347128362%_
                                          _%$%g128348128365%_)
                                   (cons _%$%g128347128362%_
                                         _%$%g128348128365%_))
                                 '()
                                 _%$%g128343128352%_)))
              _%$%g128346128359%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()
                                              _%$%g127961128293%_
                                              _%$%g127962128294%_
                                              _%$%g127963128295%_))
                                     (cons (gx#datum->syntax '#f '=>)
                                           (cons '#f
                                                 (foldr (lambda (_%$%g128349128368%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g128350128371%_)
                  (cons _%$%g128349128368%_ _%$%g128350128371%_))
                '()
                _%$%g127960128291%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (_%__kont158550158551%_
                 (lambda (_%$%g128011128113%_
                          _%$%g128012128115%_
                          _%$%g128013128116%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons _%$%g128013128116%_
                               (cons _%$%g128012128115%_
                                     (foldr (lambda (_%$%g128137128140%_
                                                     _%$%g128138128143%_)
                                              (cons _%$%g128137128140%_
                                                    _%$%g128138128143%_))
                                            '()
                                            _%$%g128011128113%_))))))
                (_%__kont158554158555%_
                 (lambda ()
                   (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
                    _%stx127894%_
                    (gx#datum->syntax '#f 'let-values)))))
            (let* ((_%__match158634158635%_
                    (lambda (_%$%e128014128055%_
                             _%$%hd128015128059%_
                             _%$%tl128016128062%_
                             _%$%e128017128065%_
                             _%$%hd128018128069%_
                             _%$%tl128019128072%_
                             _%$%e128020128075%_
                             _%$%hd128021128079%_
                             _%$%tl128022128082%_
                             _%__splice158552158553%_
                             _%$%target128023128085%_
                             _%$%tl128025128088%_)
                      (letrec ((_%$%loop128026128091%_
                                (lambda (_%$%hd128024128095%_
                                         _%$%body128030128098%_)
                                  (if (gx#stx-pair? _%$%hd128024128095%_)
                                      (let ((_%$%e128027128100%_
                                             (gx#syntax-e
                                              _%$%hd128024128095%_)))
                                        (let ((_%$%lp-tl128029128107%_
                                               (##cdr _%$%e128027128100%_))
                                              (_%$%lp-hd128028128104%_
                                               (##car _%$%e128027128100%_)))
                                          (let ((__tmp163130
                                                 (cons _%$%lp-hd128028128104%_
                                                       _%$%body128030128098%_)))
                                            (declare (not safe))
                                            (_%$%loop128026128091%_
                                             _%$%lp-tl128029128107%_
                                             __tmp163130))))
                                      (let ((_%$%body128031128110%_
                                             (reverse _%$%body128030128098%_)))
                                        (let ((_%$%g128011128113%_
                                               _%$%body128031128110%_)
                                              (_%$%g128012128115%_
                                               _%$%hd128021128079%_)
                                              (_%$%g128013128116%_
                                               _%$%hd128018128069%_))
                                          (if (gx#identifier?
                                               _%$%g128013128116%_)
                                              (_%__kont158550158551%_
                                               _%$%g128011128113%_
                                               _%$%g128012128115%_
                                               _%$%g128013128116%_)
                                              (_%__kont158554158555%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop128026128091%_
                           _%$%target128023128085%_
                           '())))))
                   (_%__match158626158627%_
                    (lambda (_%$%e128014128055%_
                             _%$%hd128015128059%_
                             _%$%tl128016128062%_
                             _%$%e128017128065%_
                             _%$%hd128018128069%_
                             _%$%tl128019128072%_
                             _%$%e128020128075%_
                             _%$%hd128021128079%_
                             _%$%tl128022128082%_)
                      (if (gx#stx-pair/null? _%$%tl128022128082%_)
                          (let ((_%__splice158552158553%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl128022128082%_
                                  '0)))
                            (let ((_%$%tl128025128088%_
                                   (##vector-ref _%__splice158552158553%_ '1))
                                  (_%$%target128023128085%_
                                   (##vector-ref _%__splice158552158553%_ '0)))
                              (if (gx#stx-null? _%$%tl128025128088%_)
                                  (_%__match158634158635%_
                                   _%$%e128014128055%_
                                   _%$%hd128015128059%_
                                   _%$%tl128016128062%_
                                   _%$%e128017128065%_
                                   _%$%hd128018128069%_
                                   _%$%tl128019128072%_
                                   _%$%e128020128075%_
                                   _%$%hd128021128079%_
                                   _%$%tl128022128082%_
                                   _%__splice158552158553%_
                                   _%$%target128023128085%_
                                   _%$%tl128025128088%_)
                                  (_%__kont158554158555%_))))
                          (_%__kont158554158555%_))))
                   (_%$%g127898128146%_
                    (lambda ()
                      (let ((_%$%e128014128055%_
                             (gx#syntax-e _%__stx158535158537%_)))
                        (let ((_%$%tl128016128062%_
                               (##cdr _%$%e128014128055%_))
                              (_%$%hd128015128059%_
                               (##car _%$%e128014128055%_)))
                          (if (gx#stx-pair? _%$%tl128016128062%_)
                              (let ((_%$%e128017128065%_
                                     (gx#syntax-e _%$%tl128016128062%_)))
                                (let ((_%$%tl128019128072%_
                                       (##cdr _%$%e128017128065%_))
                                      (_%$%hd128018128069%_
                                       (##car _%$%e128017128065%_)))
                                  (if (gx#stx-pair? _%$%tl128019128072%_)
                                      (let ((_%$%e128020128075%_
                                             (gx#syntax-e
                                              _%$%tl128019128072%_)))
                                        (let ((_%$%tl128022128082%_
                                               (##cdr _%$%e128020128075%_))
                                              (_%$%hd128021128079%_
                                               (##car _%$%e128020128075%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl128022128082%_)
                                              (let ((_%__splice158552158553%_
                                                     (gx#syntax-split-splice->vector
                                                      _%$%tl128022128082%_
                                                      '0)))
                                                (let ((_%$%tl128025128088%_
                                                       (##vector-ref
                                                        _%__splice158552158553%_
                                                        '1))
                                                      (_%$%target128023128085%_
                                                       (##vector-ref
                                                        _%__splice158552158553%_
                                                        '0)))
                                                  (if (gx#stx-null?
                                                       _%$%tl128025128088%_)
                                                      (_%__match158634158635%_
                                                       _%$%e128014128055%_
                                                       _%$%hd128015128059%_
                                                       _%$%tl128016128062%_
                                                       _%$%e128017128065%_
                                                       _%$%hd128018128069%_
                                                       _%$%tl128019128072%_
                                                       _%$%e128020128075%_
                                                       _%$%hd128021128079%_
                                                       _%$%tl128022128082%_
                                                       _%__splice158552158553%_
                                                       _%$%target128023128085%_
                                                       _%$%tl128025128088%_)
                                                      (_%__kont158554158555%_))))
                                              (_%__kont158554158555%_))))
                                      (_%__kont158554158555%_))))
                              (_%__kont158554158555%_))))))
                   (_%__match158608158609%_
                    (lambda (_%$%e127965128153%_
                             _%$%hd127966128157%_
                             _%$%tl127967128160%_
                             _%$%e127968128163%_
                             _%$%hd127969128167%_
                             _%$%tl127970128170%_
                             _%$%e127971128173%_
                             _%$%hd127972128177%_
                             _%$%tl127973128180%_
                             _%__splice158546158547%_
                             _%$%target127974128183%_
                             _%$%tl127976128186%_)
                      (letrec ((_%$%loop127977128189%_
                                (lambda (_%$%hd127975128193%_
                                         _%$%contract127981128196%_
                                         _%$%init127982128197%_
                                         _%$%var127983128198%_)
                                  (if (gx#stx-pair? _%$%hd127975128193%_)
                                      (let ((_%$%e127978128200%_
                                             (gx#syntax-e
                                              _%$%hd127975128193%_)))
                                        (let ((_%$%lp-tl127980128207%_
                                               (##cdr _%$%e127978128200%_))
                                              (_%$%lp-hd127979128204%_
                                               (##car _%$%e127978128200%_)))
                                          (if (gx#stx-pair?
                                               _%$%lp-hd127979128204%_)
                                              (let ((_%$%e127987128210%_
                                                     (gx#syntax-e
                                                      _%$%lp-hd127979128204%_)))
                                                (let ((_%$%tl127989128217%_
                                                       (##cdr _%$%e127987128210%_))
                                                      (_%$%hd127988128214%_
                                                       (##car _%$%e127987128210%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl127989128217%_)
                                                      (let ((_%$%e127990128220%_
                                                             (gx#syntax-e
                                                              _%$%tl127989128217%_)))
                                                        (let ((_%$%tl127992128227%_
                                                               (##cdr _%$%e127990128220%_))
                                                              (_%$%hd127991128224%_
                                                               (##car _%$%e127990128220%_)))
                                                          (if (gx#stx-pair/null?
                                                               _%$%tl127992128227%_)
                                                              (let ((_g163131_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-split-splice _%$%tl127992128227%_ '0)))
                        (begin
                          (let ((_g163132_
                                 (if (##values? _g163131_)
                                     (##values-length _g163131_)
                                     1)))
                            (if (not (##fx= _g163132_ 2))
                                (error "Context expects 2 values" _g163132_)))
                          (let ((_%$%target127993128230%_
                                 (##values-ref _g163131_ 0))
                                (_%$%tl127995128233%_
                                 (##values-ref _g163131_ 1)))
                            (if (gx#stx-null? _%$%tl127995128233%_)
                                (letrec ((_%$%loop127996128236%_
                                          (lambda (_%$%hd127994128240%_
                                                   _%$%contract128000128243%_)
                                            (if (gx#stx-pair?
                                                 _%$%hd127994128240%_)
                                                (let ((_%$%e127997128245%_
                                                       (gx#syntax-e
                                                        _%$%hd127994128240%_)))
                                                  (let ((_%$%lp-hd127998128249%_
                                                         (##car _%$%e127997128245%_))
                                                        (_%$%lp-tl127999128252%_
                                                         (##cdr _%$%e127997128245%_)))
                                                    (let ((__tmp163133
                                                           (cons _%$%lp-hd127998128249%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%contract128000128243%_)))
              (declare (not safe))
              (_%$%loop127996128236%_ _%$%lp-tl127999128252%_ __tmp163133))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%contract128001128255%_
                                                       (reverse _%$%contract128000128243%_)))
                                                  (let ((__tmp163136
                                                         (cons _%$%contract128001128255%_
                                                               _%$%contract127981128196%_))
                                                        (__tmp163135
                                                         (cons _%$%hd127991128224%_
                                                               _%$%init127982128197%_))
                                                        (__tmp163134
                                                         (cons _%$%hd127988128214%_
                                                               _%$%var127983128198%_)))
                                                    (declare (not safe))
                                                    (_%$%loop127977128189%_
                                                     _%$%lp-tl127980128207%_
                                                     __tmp163136
                                                     __tmp163135
                                                     __tmp163134)))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop127996128236%_
                                     _%$%target127993128230%_
                                     '())))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g127898128146%_))))))
                      (_%__match158626158627%_
                       _%$%e127965128153%_
                       _%$%hd127966128157%_
                       _%$%tl127967128160%_
                       _%$%e127968128163%_
                       _%$%hd127969128167%_
                       _%$%tl127970128170%_
                       _%$%e127971128173%_
                       _%$%hd127972128177%_
                       _%$%tl127973128180%_))))
              (_%__match158626158627%_
               _%$%e127965128153%_
               _%$%hd127966128157%_
               _%$%tl127967128160%_
               _%$%e127968128163%_
               _%$%hd127969128167%_
               _%$%tl127970128170%_
               _%$%e127971128173%_
               _%$%hd127972128177%_
               _%$%tl127973128180%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match158626158627%_
                                               _%$%e127965128153%_
                                               _%$%hd127966128157%_
                                               _%$%tl127967128160%_
                                               _%$%e127968128163%_
                                               _%$%hd127969128167%_
                                               _%$%tl127970128170%_
                                               _%$%e127971128173%_
                                               _%$%hd127972128177%_
                                               _%$%tl127973128180%_))))
                                      (let ((_%$%var127986128261%_
                                             (reverse _%$%var127983128198%_))
                                            (_%$%init127985128260%_
                                             (reverse _%$%init127982128197%_))
                                            (_%$%contract127984128258%_
                                             (reverse _%$%contract127981128196%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl127973128180%_)
                                            (let ((_%__splice158548158549%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl127973128180%_
                                                    '0)))
                                              (let ((_%$%tl128004128266%_
                                                     (##vector-ref
                                                      _%__splice158548158549%_
                                                      '1))
                                                    (_%$%target128002128263%_
                                                     (##vector-ref
                                                      _%__splice158548158549%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl128004128266%_)
                                                    (letrec ((_%$%loop128005128269%_
                                                              (lambda (_%$%hd128003128273%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body128009128276%_)
                        (if (gx#stx-pair? _%$%hd128003128273%_)
                            (let ((_%$%e128006128278%_
                                   (gx#syntax-e _%$%hd128003128273%_)))
                              (let ((_%$%lp-tl128008128285%_
                                     (##cdr _%$%e128006128278%_))
                                    (_%$%lp-hd128007128282%_
                                     (##car _%$%e128006128278%_)))
                                (let ((__tmp163137
                                       (cons _%$%lp-hd128007128282%_
                                             _%$%body128009128276%_)))
                                  (declare (not safe))
                                  (_%$%loop128005128269%_
                                   _%$%lp-tl128008128285%_
                                   __tmp163137))))
                            (let ((_%$%body128010128288%_
                                   (reverse _%$%body128009128276%_)))
                              (let ((_%$%g127960128291%_
                                     _%$%body128010128288%_)
                                    (_%$%g127961128293%_
                                     _%$%contract127984128258%_)
                                    (_%$%g127962128294%_
                                     _%$%init127985128260%_)
                                    (_%$%g127963128295%_ _%$%var127986128261%_)
                                    (_%$%g127964128296%_ _%$%hd127969128167%_))
                                (if (and (gx#identifier? _%$%g127964128296%_)
                                         (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                          (begin
                                            (gx#syntax-check-splice-targets
                                             _%$%g127961128293%_
                                             _%$%g127962128294%_
                                             _%$%g127963128295%_)
                                            (foldr (lambda (_%$%g128321128328%_
                                                            _%$%g128322128331%_
                                                            _%$%g128323128333%_
                                                            _%$%g128324128335%_)
                                                     (cons (cons _%$%g128323128333%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g128322128331%_
                               (foldr (lambda (_%$%g128325128338%_
                                               _%$%g128326128341%_)
                                        (cons _%$%g128325128338%_
                                              _%$%g128326128341%_))
                                      '()
                                      _%$%g128321128328%_)))
                   _%$%g128324128335%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()
                                                   _%$%g127961128293%_
                                                   _%$%g127962128294%_
                                                   _%$%g127963128295%_))))
                                    (_%__kont158544158545%_
                                     _%$%g127960128291%_
                                     _%$%g127961128293%_
                                     _%$%g127962128294%_
                                     _%$%g127963128295%_
                                     _%$%g127964128296%_)
                                    (_%__match158634158635%_
                                     _%$%e127965128153%_
                                     _%$%hd127966128157%_
                                     _%$%tl127967128160%_
                                     _%$%e127968128163%_
                                     _%$%hd127969128167%_
                                     _%$%tl127970128170%_
                                     _%$%e127971128173%_
                                     _%$%hd127972128177%_
                                     _%$%tl127973128180%_
                                     _%__splice158548158549%_
                                     _%$%target128002128263%_
                                     _%$%tl128004128266%_))))))))
              (let ()
                (declare (not safe))
                (_%$%loop128005128269%_ _%$%target128002128263%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont158554158555%_))))
                                            (_%__kont158554158555%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop127977128189%_
                           _%$%target127974128183%_
                           '()
                           '()
                           '())))))
                   (_%$%g127897128374%_
                    (lambda ()
                      (let ((_%$%e127965128153%_
                             (gx#syntax-e _%__stx158535158537%_)))
                        (let ((_%$%tl127967128160%_
                               (##cdr _%$%e127965128153%_))
                              (_%$%hd127966128157%_
                               (##car _%$%e127965128153%_)))
                          (if (gx#stx-pair? _%$%tl127967128160%_)
                              (let ((_%$%e127968128163%_
                                     (gx#syntax-e _%$%tl127967128160%_)))
                                (let ((_%$%tl127970128170%_
                                       (##cdr _%$%e127968128163%_))
                                      (_%$%hd127969128167%_
                                       (##car _%$%e127968128163%_)))
                                  (if (gx#stx-pair? _%$%tl127970128170%_)
                                      (let ((_%$%e127971128173%_
                                             (gx#syntax-e
                                              _%$%tl127970128170%_)))
                                        (let ((_%$%tl127973128180%_
                                               (##cdr _%$%e127971128173%_))
                                              (_%$%hd127972128177%_
                                               (##car _%$%e127971128173%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%hd127972128177%_)
                                              (let ((_%__splice158546158547%_
                                                     (gx#syntax-split-splice->vector
                                                      _%$%hd127972128177%_
                                                      '0)))
                                                (let ((_%$%tl127976128186%_
                                                       (##vector-ref
                                                        _%__splice158546158547%_
                                                        '1))
                                                      (_%$%target127974128183%_
                                                       (##vector-ref
                                                        _%__splice158546158547%_
                                                        '0)))
                                                  (if (gx#stx-null?
                                                       _%$%tl127976128186%_)
                                                      (_%__match158608158609%_
                                                       _%$%e127965128153%_
                                                       _%$%hd127966128157%_
                                                       _%$%tl127967128160%_
                                                       _%$%e127968128163%_
                                                       _%$%hd127969128167%_
                                                       _%$%tl127970128170%_
                                                       _%$%e127971128173%_
                                                       _%$%hd127972128177%_
                                                       _%$%tl127973128180%_
                                                       _%__splice158546158547%_
                                                       _%$%target127974128183%_
                                                       _%$%tl127976128186%_)
                                                      (_%__match158626158627%_
                                                       _%$%e127965128153%_
                                                       _%$%hd127966128157%_
                                                       _%$%tl127967128160%_
                                                       _%$%e127968128163%_
                                                       _%$%hd127969128167%_
                                                       _%$%tl127970128170%_
                                                       _%$%e127971128173%_
                                                       _%$%hd127972128177%_
                                                       _%$%tl127973128180%_))))
                                              (_%__match158626158627%_
                                               _%$%e127965128153%_
                                               _%$%hd127966128157%_
                                               _%$%tl127967128160%_
                                               _%$%e127968128163%_
                                               _%$%hd127969128167%_
                                               _%$%tl127970128170%_
                                               _%$%e127971128173%_
                                               _%$%hd127972128177%_
                                               _%$%tl127973128180%_))))
                                      (_%__kont158554158555%_))))
                              (_%__kont158554158555%_))))))
                   (_%__match158582158583%_
                    (lambda (_%$%e127908128381%_
                             _%$%hd127909128385%_
                             _%$%tl127910128388%_
                             _%$%e127911128391%_
                             _%$%hd127912128395%_
                             _%$%tl127913128398%_
                             _%$%e127914128401%_
                             _%$%hd127915128405%_
                             _%$%tl127916128408%_
                             _%__splice158540158541%_
                             _%$%target127917128411%_
                             _%$%tl127919128414%_)
                      (letrec ((_%$%loop127920128417%_
                                (lambda (_%$%hd127918128421%_
                                         _%$%contract127924128424%_
                                         _%$%init127925128425%_
                                         _%$%var127926128426%_)
                                  (if (gx#stx-pair? _%$%hd127918128421%_)
                                      (let ((_%$%e127921128428%_
                                             (gx#syntax-e
                                              _%$%hd127918128421%_)))
                                        (let ((_%$%lp-tl127923128435%_
                                               (##cdr _%$%e127921128428%_))
                                              (_%$%lp-hd127922128432%_
                                               (##car _%$%e127921128428%_)))
                                          (if (gx#stx-pair?
                                               _%$%lp-hd127922128432%_)
                                              (let ((_%$%e127930128438%_
                                                     (gx#syntax-e
                                                      _%$%lp-hd127922128432%_)))
                                                (let ((_%$%tl127932128445%_
                                                       (##cdr _%$%e127930128438%_))
                                                      (_%$%hd127931128442%_
                                                       (##car _%$%e127930128438%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl127932128445%_)
                                                      (let ((_%$%e127933128448%_
                                                             (gx#syntax-e
                                                              _%$%tl127932128445%_)))
                                                        (let ((_%$%tl127935128455%_
                                                               (##cdr _%$%e127933128448%_))
                                                              (_%$%hd127934128452%_
                                                               (##car _%$%e127933128448%_)))
                                                          (if (gx#stx-pair/null?
                                                               _%$%tl127935128455%_)
                                                              (let ((_g163138_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-split-splice _%$%tl127935128455%_ '0)))
                        (begin
                          (let ((_g163139_
                                 (if (##values? _g163138_)
                                     (##values-length _g163138_)
                                     1)))
                            (if (not (##fx= _g163139_ 2))
                                (error "Context expects 2 values" _g163139_)))
                          (let ((_%$%target127936128458%_
                                 (##values-ref _g163138_ 0))
                                (_%$%tl127938128461%_
                                 (##values-ref _g163138_ 1)))
                            (if (gx#stx-null? _%$%tl127938128461%_)
                                (letrec ((_%$%loop127939128464%_
                                          (lambda (_%$%hd127937128468%_
                                                   _%$%contract127943128471%_)
                                            (if (gx#stx-pair?
                                                 _%$%hd127937128468%_)
                                                (let ((_%$%e127940128473%_
                                                       (gx#syntax-e
                                                        _%$%hd127937128468%_)))
                                                  (let ((_%$%lp-hd127941128477%_
                                                         (##car _%$%e127940128473%_))
                                                        (_%$%lp-tl127942128480%_
                                                         (##cdr _%$%e127940128473%_)))
                                                    (let ((__tmp163140
                                                           (cons _%$%lp-hd127941128477%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%contract127943128471%_)))
              (declare (not safe))
              (_%$%loop127939128464%_ _%$%lp-tl127942128480%_ __tmp163140))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%contract127944128483%_
                                                       (reverse _%$%contract127943128471%_)))
                                                  (let ((__tmp163143
                                                         (cons _%$%contract127944128483%_
                                                               _%$%contract127924128424%_))
                                                        (__tmp163142
                                                         (cons _%$%hd127934128452%_
                                                               _%$%init127925128425%_))
                                                        (__tmp163141
                                                         (cons _%$%hd127931128442%_
                                                               _%$%var127926128426%_)))
                                                    (declare (not safe))
                                                    (_%$%loop127920128417%_
                                                     _%$%lp-tl127923128435%_
                                                     __tmp163143
                                                     __tmp163142
                                                     __tmp163141)))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop127939128464%_
                                     _%$%target127936128458%_
                                     '())))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g127897128374%_))))))
                      (_%__match158608158609%_
                       _%$%e127908128381%_
                       _%$%hd127909128385%_
                       _%$%tl127910128388%_
                       _%$%e127911128391%_
                       _%$%hd127912128395%_
                       _%$%tl127913128398%_
                       _%$%e127914128401%_
                       _%$%hd127915128405%_
                       _%$%tl127916128408%_
                       _%__splice158540158541%_
                       _%$%target127917128411%_
                       _%$%tl127919128414%_))))
              (_%__match158608158609%_
               _%$%e127908128381%_
               _%$%hd127909128385%_
               _%$%tl127910128388%_
               _%$%e127911128391%_
               _%$%hd127912128395%_
               _%$%tl127913128398%_
               _%$%e127914128401%_
               _%$%hd127915128405%_
               _%$%tl127916128408%_
               _%__splice158540158541%_
               _%$%target127917128411%_
               _%$%tl127919128414%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match158608158609%_
                                               _%$%e127908128381%_
                                               _%$%hd127909128385%_
                                               _%$%tl127910128388%_
                                               _%$%e127911128391%_
                                               _%$%hd127912128395%_
                                               _%$%tl127913128398%_
                                               _%$%e127914128401%_
                                               _%$%hd127915128405%_
                                               _%$%tl127916128408%_
                                               _%__splice158540158541%_
                                               _%$%target127917128411%_
                                               _%$%tl127919128414%_))))
                                      (let ((_%$%var127929128489%_
                                             (reverse _%$%var127926128426%_))
                                            (_%$%init127928128488%_
                                             (reverse _%$%init127925128425%_))
                                            (_%$%contract127927128486%_
                                             (reverse _%$%contract127924128424%_)))
                                        (if (gx#stx-pair? _%$%tl127916128408%_)
                                            (let ((_%$%e127945128491%_
                                                   (gx#syntax-e
                                                    _%$%tl127916128408%_)))
                                              (let ((_%$%tl127947128498%_
                                                     (##cdr _%$%e127945128491%_))
                                                    (_%$%hd127946128495%_
                                                     (##car _%$%e127945128491%_)))
                                                (if (gx#identifier?
                                                     _%$%hd127946128495%_)
                                                    (if (gx#free-identifier=?
                                                         |gerbil/core/contract~TypedDefinitions[1]#_g163144_|
                                                         _%$%hd127946128495%_)
                                                        (if (gx#stx-pair?
                                                             _%$%tl127947128498%_)
                                                            (let ((_%$%e127948128501%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl127947128498%_)))
                      (let ((_%$%tl127950128508%_ (##cdr _%$%e127948128501%_))
                            (_%$%hd127949128505%_ (##car _%$%e127948128501%_)))
                        (if (gx#stx-pair/null? _%$%tl127950128508%_)
                            (let ((_%__splice158542158543%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl127950128508%_
                                    '0)))
                              (let ((_%$%tl127953128514%_
                                     (##vector-ref
                                      _%__splice158542158543%_
                                      '1))
                                    (_%$%target127951128511%_
                                     (##vector-ref
                                      _%__splice158542158543%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl127953128514%_)
                                    (letrec ((_%$%loop127954128517%_
                                              (lambda (_%$%hd127952128521%_
                                                       _%$%body127958128524%_)
                                                (if (gx#stx-pair?
                                                     _%$%hd127952128521%_)
                                                    (let ((_%$%e127955128526%_
                                                           (gx#syntax-e
                                                            _%$%hd127952128521%_)))
                                                      (let ((_%$%lp-tl127957128533%_
                                                             (##cdr _%$%e127955128526%_))
                                                            (_%$%lp-hd127956128530%_
                                                             (##car _%$%e127955128526%_)))
                                                        (let ((__tmp163145
                                                               (cons _%$%lp-hd127956128530%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%body127958128524%_)))
                  (declare (not safe))
                  (_%$%loop127954128517%_
                   _%$%lp-tl127957128533%_
                   __tmp163145))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%body127959128536%_
                                                           (reverse _%$%body127958128524%_)))
                                                      (let ((_%$%g127902128539%_
                                                             _%$%body127959128536%_)
                                                            (_%$%g127903128541%_
                                                             _%$%hd127949128505%_)
                                                            (_%$%g127904128542%_
                                                             _%$%contract127927128486%_)
                                                            (_%$%g127905128543%_
                                                             _%$%init127928128488%_)
                                                            (_%$%g127906128544%_
                                                             _%$%var127929128489%_)
                                                            (_%$%g127907128545%_
                                                             _%$%hd127912128395%_))
                                                        (if (gx#identifier?
                                                             _%$%g127907128545%_)
                                                            (_%__kont158538158539%_
                                                             _%$%g127902128539%_
                                                             _%$%g127903128541%_
                                                             _%$%g127904128542%_
                                                             _%$%g127905128543%_
                                                             _%$%g127906128544%_
                                                             _%$%g127907128545%_)
                                                            (_%__match158608158609%_
                                                             _%$%e127908128381%_
                                                             _%$%hd127909128385%_
                                                             _%$%tl127910128388%_
                                                             _%$%e127911128391%_
                                                             _%$%hd127912128395%_
                                                             _%$%tl127913128398%_
                                                             _%$%e127914128401%_
                                                             _%$%hd127915128405%_
                                                             _%$%tl127916128408%_
                                                             _%__splice158540158541%_
                                                             _%$%target127917128411%_
                                                             _%$%tl127919128414%_))))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%loop127954128517%_
                                         _%$%target127951128511%_
                                         '())))
                                    (_%__match158608158609%_
                                     _%$%e127908128381%_
                                     _%$%hd127909128385%_
                                     _%$%tl127910128388%_
                                     _%$%e127911128391%_
                                     _%$%hd127912128395%_
                                     _%$%tl127913128398%_
                                     _%$%e127914128401%_
                                     _%$%hd127915128405%_
                                     _%$%tl127916128408%_
                                     _%__splice158540158541%_
                                     _%$%target127917128411%_
                                     _%$%tl127919128414%_))))
                            (_%__match158608158609%_
                             _%$%e127908128381%_
                             _%$%hd127909128385%_
                             _%$%tl127910128388%_
                             _%$%e127911128391%_
                             _%$%hd127912128395%_
                             _%$%tl127913128398%_
                             _%$%e127914128401%_
                             _%$%hd127915128405%_
                             _%$%tl127916128408%_
                             _%__splice158540158541%_
                             _%$%target127917128411%_
                             _%$%tl127919128414%_))))
                    (_%__match158608158609%_
                     _%$%e127908128381%_
                     _%$%hd127909128385%_
                     _%$%tl127910128388%_
                     _%$%e127911128391%_
                     _%$%hd127912128395%_
                     _%$%tl127913128398%_
                     _%$%e127914128401%_
                     _%$%hd127915128405%_
                     _%$%tl127916128408%_
                     _%__splice158540158541%_
                     _%$%target127917128411%_
                     _%$%tl127919128414%_))
                (_%__match158608158609%_
                 _%$%e127908128381%_
                 _%$%hd127909128385%_
                 _%$%tl127910128388%_
                 _%$%e127911128391%_
                 _%$%hd127912128395%_
                 _%$%tl127913128398%_
                 _%$%e127914128401%_
                 _%$%hd127915128405%_
                 _%$%tl127916128408%_
                 _%__splice158540158541%_
                 _%$%target127917128411%_
                 _%$%tl127919128414%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match158608158609%_
                                                     _%$%e127908128381%_
                                                     _%$%hd127909128385%_
                                                     _%$%tl127910128388%_
                                                     _%$%e127911128391%_
                                                     _%$%hd127912128395%_
                                                     _%$%tl127913128398%_
                                                     _%$%e127914128401%_
                                                     _%$%hd127915128405%_
                                                     _%$%tl127916128408%_
                                                     _%__splice158540158541%_
                                                     _%$%target127917128411%_
                                                     _%$%tl127919128414%_))))
                                            (_%__match158608158609%_
                                             _%$%e127908128381%_
                                             _%$%hd127909128385%_
                                             _%$%tl127910128388%_
                                             _%$%e127911128391%_
                                             _%$%hd127912128395%_
                                             _%$%tl127913128398%_
                                             _%$%e127914128401%_
                                             _%$%hd127915128405%_
                                             _%$%tl127916128408%_
                                             _%__splice158540158541%_
                                             _%$%target127917128411%_
                                             _%$%tl127919128414%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop127920128417%_
                           _%$%target127917128411%_
                           '()
                           '()
                           '()))))))
              (if (gx#stx-pair? _%__stx158535158537%_)
                  (let ((_%$%e127908128381%_
                         (gx#syntax-e _%__stx158535158537%_)))
                    (let ((_%$%tl127910128388%_ (##cdr _%$%e127908128381%_))
                          (_%$%hd127909128385%_ (##car _%$%e127908128381%_)))
                      (if (gx#stx-pair? _%$%tl127910128388%_)
                          (let ((_%$%e127911128391%_
                                 (gx#syntax-e _%$%tl127910128388%_)))
                            (let ((_%$%tl127913128398%_
                                   (##cdr _%$%e127911128391%_))
                                  (_%$%hd127912128395%_
                                   (##car _%$%e127911128391%_)))
                              (if (gx#stx-pair? _%$%tl127913128398%_)
                                  (let ((_%$%e127914128401%_
                                         (gx#syntax-e _%$%tl127913128398%_)))
                                    (let ((_%$%tl127916128408%_
                                           (##cdr _%$%e127914128401%_))
                                          (_%$%hd127915128405%_
                                           (##car _%$%e127914128401%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%hd127915128405%_)
                                          (let ((_%__splice158540158541%_
                                                 (gx#syntax-split-splice->vector
                                                  _%$%hd127915128405%_
                                                  '0)))
                                            (let ((_%$%tl127919128414%_
                                                   (##vector-ref
                                                    _%__splice158540158541%_
                                                    '1))
                                                  (_%$%target127917128411%_
                                                   (##vector-ref
                                                    _%__splice158540158541%_
                                                    '0)))
                                              (if (gx#stx-null?
                                                   _%$%tl127919128414%_)
                                                  (_%__match158582158583%_
                                                   _%$%e127908128381%_
                                                   _%$%hd127909128385%_
                                                   _%$%tl127910128388%_
                                                   _%$%e127911128391%_
                                                   _%$%hd127912128395%_
                                                   _%$%tl127913128398%_
                                                   _%$%e127914128401%_
                                                   _%$%hd127915128405%_
                                                   _%$%tl127916128408%_
                                                   _%__splice158540158541%_
                                                   _%$%target127917128411%_
                                                   _%$%tl127919128414%_)
                                                  (_%__match158626158627%_
                                                   _%$%e127908128381%_
                                                   _%$%hd127909128385%_
                                                   _%$%tl127910128388%_
                                                   _%$%e127911128391%_
                                                   _%$%hd127912128395%_
                                                   _%$%tl127913128398%_
                                                   _%$%e127914128401%_
                                                   _%$%hd127915128405%_
                                                   _%$%tl127916128408%_))))
                                          (_%__match158626158627%_
                                           _%$%e127908128381%_
                                           _%$%hd127909128385%_
                                           _%$%tl127910128388%_
                                           _%$%e127911128391%_
                                           _%$%hd127912128395%_
                                           _%$%tl127913128398%_
                                           _%$%e127914128401%_
                                           _%$%hd127915128405%_
                                           _%$%tl127916128408%_))))
                                  (_%__kont158554158555%_))))
                          (_%__kont158554158555%_))))
                  (_%__kont158554158555%_)))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#let*/c|
      (lambda (_%stx128927%_)
        (let* ((_%__stx158653158655%_ _%stx128927%_)
               (_%$%g128932129000%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx158653158655%_))))
          (let ((_%__kont158656158657%_
                 (lambda (_%$%g128934129248%_
                          _%$%g128935129250%_
                          _%$%g128936129251%_)
                   (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
                    _%stx128927%_
                    (gx#datum->syntax '#f 'let-values))))
                (_%__kont158660158661%_
                 (lambda (_%$%g128961129114%_
                          _%$%g128962129116%_
                          _%$%g128963129117%_
                          _%$%g128964129118%_)
                   (cons (gx#datum->syntax '#f 'let/c)
                         (cons (cons (cons _%$%g128964129118%_
                                           _%$%g128963129117%_)
                                     '())
                               (cons (cons (gx#datum->syntax '#f 'let*/c)
                                           (cons (foldr (lambda (_%$%g129146129151%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g129147129154%_)
                  (cons _%$%g129146129151%_ _%$%g129147129154%_))
                '()
                _%$%g128962129116%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (foldr (lambda (_%$%g129148129157%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g129149129160%_)
                  (cons _%$%g129148129157%_ _%$%g129149129160%_))
                '()
                _%$%g128961129114%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont158666158667%_
                 (lambda ()
                   (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
                    _%stx128927%_
                    (gx#datum->syntax '#f 'let-values)))))
            (let* ((_%__match158744158745%_
                    (lambda (_%$%e128965129018%_
                             _%$%hd128966129022%_
                             _%$%tl128967129025%_
                             _%$%e128968129028%_
                             _%$%hd128969129032%_
                             _%$%tl128970129035%_
                             _%$%e128971129038%_
                             _%$%hd128972129042%_
                             _%$%tl128973129045%_
                             _%$%e128974129048%_
                             _%$%hd128975129052%_
                             _%$%tl128976129055%_
                             _%__splice158662158663%_
                             _%$%target128977129058%_
                             _%$%tl128979129061%_)
                      (letrec ((_%$%loop128980129064%_
                                (lambda (_%$%hd128978129068%_
                                         _%$%more128984129071%_)
                                  (if (gx#stx-pair? _%$%hd128978129068%_)
                                      (let ((_%$%e128981129073%_
                                             (gx#syntax-e
                                              _%$%hd128978129068%_)))
                                        (let ((_%$%lp-tl128983129080%_
                                               (##cdr _%$%e128981129073%_))
                                              (_%$%lp-hd128982129077%_
                                               (##car _%$%e128981129073%_)))
                                          (let ((__tmp163146
                                                 (cons _%$%lp-hd128982129077%_
                                                       _%$%more128984129071%_)))
                                            (declare (not safe))
                                            (_%$%loop128980129064%_
                                             _%$%lp-tl128983129080%_
                                             __tmp163146))))
                                      (let ((_%$%more128985129083%_
                                             (reverse _%$%more128984129071%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl128970129035%_)
                                            (let ((_%__splice158664158665%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl128970129035%_
                                                    '0)))
                                              (let ((_%$%tl128988129089%_
                                                     (##vector-ref
                                                      _%__splice158664158665%_
                                                      '1))
                                                    (_%$%target128986129086%_
                                                     (##vector-ref
                                                      _%__splice158664158665%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl128988129089%_)
                                                    (letrec ((_%$%loop128989129092%_
                                                              (lambda (_%$%hd128987129096%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body128993129099%_)
                        (if (gx#stx-pair? _%$%hd128987129096%_)
                            (let ((_%$%e128990129101%_
                                   (gx#syntax-e _%$%hd128987129096%_)))
                              (let ((_%$%lp-tl128992129108%_
                                     (##cdr _%$%e128990129101%_))
                                    (_%$%lp-hd128991129105%_
                                     (##car _%$%e128990129101%_)))
                                (let ((__tmp163147
                                       (cons _%$%lp-hd128991129105%_
                                             _%$%body128993129099%_)))
                                  (declare (not safe))
                                  (_%$%loop128989129092%_
                                   _%$%lp-tl128992129108%_
                                   __tmp163147))))
                            (let ((_%$%body128994129111%_
                                   (reverse _%$%body128993129099%_)))
                              (_%__kont158660158661%_
                               _%$%body128994129111%_
                               _%$%more128985129083%_
                               _%$%tl128976129055%_
                               _%$%hd128975129052%_))))))
              (let ()
                (declare (not safe))
                (_%$%loop128989129092%_ _%$%target128986129086%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont158666158667%_))))
                                            (_%__kont158666158667%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop128980129064%_
                           _%$%target128977129058%_
                           '())))))
                   (_%__match158736158737%_
                    (lambda (_%$%e128965129018%_
                             _%$%hd128966129022%_
                             _%$%tl128967129025%_
                             _%$%e128968129028%_
                             _%$%hd128969129032%_
                             _%$%tl128970129035%_
                             _%$%e128971129038%_
                             _%$%hd128972129042%_
                             _%$%tl128973129045%_
                             _%$%e128974129048%_
                             _%$%hd128975129052%_
                             _%$%tl128976129055%_)
                      (if (gx#stx-pair/null? _%$%tl128973129045%_)
                          (let ((_%__splice158662158663%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl128973129045%_
                                  '0)))
                            (let ((_%$%tl128979129061%_
                                   (##vector-ref _%__splice158662158663%_ '1))
                                  (_%$%target128977129058%_
                                   (##vector-ref _%__splice158662158663%_ '0)))
                              (if (gx#stx-null? _%$%tl128979129061%_)
                                  (_%__match158744158745%_
                                   _%$%e128965129018%_
                                   _%$%hd128966129022%_
                                   _%$%tl128967129025%_
                                   _%$%e128968129028%_
                                   _%$%hd128969129032%_
                                   _%$%tl128970129035%_
                                   _%$%e128971129038%_
                                   _%$%hd128972129042%_
                                   _%$%tl128973129045%_
                                   _%$%e128974129048%_
                                   _%$%hd128975129052%_
                                   _%$%tl128976129055%_
                                   _%__splice158662158663%_
                                   _%$%target128977129058%_
                                   _%$%tl128979129061%_)
                                  (_%__kont158666158667%_))))
                          (_%__kont158666158667%_))))
                   (_%__match158712158713%_
                    (lambda (_%$%e128937129170%_
                             _%$%hd128938129174%_
                             _%$%tl128939129177%_
                             _%$%e128940129180%_
                             _%$%hd128941129184%_
                             _%$%tl128942129187%_
                             _%$%e128943129190%_
                             _%$%hd128944129194%_
                             _%$%tl128945129197%_
                             _%$%e128946129200%_
                             _%$%hd128947129204%_
                             _%$%tl128948129207%_
                             _%$%e128949129210%_
                             _%$%hd128950129214%_
                             _%$%tl128951129217%_
                             _%__splice158658158659%_
                             _%$%target128952129220%_
                             _%$%tl128954129223%_)
                      (letrec ((_%$%loop128955129226%_
                                (lambda (_%$%hd128953129230%_
                                         _%$%body128959129233%_)
                                  (if (gx#stx-pair? _%$%hd128953129230%_)
                                      (let ((_%$%e128956129235%_
                                             (gx#syntax-e
                                              _%$%hd128953129230%_)))
                                        (let ((_%$%lp-tl128958129242%_
                                               (##cdr _%$%e128956129235%_))
                                              (_%$%lp-hd128957129239%_
                                               (##car _%$%e128956129235%_)))
                                          (let ((__tmp163148
                                                 (cons _%$%lp-hd128957129239%_
                                                       _%$%body128959129233%_)))
                                            (declare (not safe))
                                            (_%$%loop128955129226%_
                                             _%$%lp-tl128958129242%_
                                             __tmp163148))))
                                      (let ((_%$%body128960129245%_
                                             (reverse _%$%body128959129233%_)))
                                        (let ((_%$%g128934129248%_
                                               _%$%body128960129245%_)
                                              (_%$%g128935129250%_
                                               _%$%hd128950129214%_)
                                              (_%$%g128936129251%_
                                               _%$%tl128948129207%_))
                                          (if (gx#stx-andmap
                                               gx#identifier?
                                               _%$%g128936129251%_)
                                              (_%__kont158656158657%_
                                               _%$%g128934129248%_
                                               _%$%g128935129250%_
                                               _%$%g128936129251%_)
                                              (_%__match158736158737%_
                                               _%$%e128937129170%_
                                               _%$%hd128938129174%_
                                               _%$%tl128939129177%_
                                               _%$%e128940129180%_
                                               _%$%hd128941129184%_
                                               _%$%tl128942129187%_
                                               _%$%e128943129190%_
                                               _%$%hd128944129194%_
                                               _%$%tl128945129197%_
                                               _%$%e128946129200%_
                                               _%$%hd128947129204%_
                                               _%$%tl128948129207%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop128955129226%_
                           _%$%target128952129220%_
                           '()))))))
              (if (gx#stx-pair? _%__stx158653158655%_)
                  (let ((_%$%e128937129170%_
                         (gx#syntax-e _%__stx158653158655%_)))
                    (let ((_%$%tl128939129177%_ (##cdr _%$%e128937129170%_))
                          (_%$%hd128938129174%_ (##car _%$%e128937129170%_)))
                      (if (gx#stx-pair? _%$%tl128939129177%_)
                          (let ((_%$%e128940129180%_
                                 (gx#syntax-e _%$%tl128939129177%_)))
                            (let ((_%$%tl128942129187%_
                                   (##cdr _%$%e128940129180%_))
                                  (_%$%hd128941129184%_
                                   (##car _%$%e128940129180%_)))
                              (if (gx#stx-pair? _%$%hd128941129184%_)
                                  (let ((_%$%e128943129190%_
                                         (gx#syntax-e _%$%hd128941129184%_)))
                                    (let ((_%$%tl128945129197%_
                                           (##cdr _%$%e128943129190%_))
                                          (_%$%hd128944129194%_
                                           (##car _%$%e128943129190%_)))
                                      (if (gx#stx-pair? _%$%hd128944129194%_)
                                          (let ((_%$%e128946129200%_
                                                 (gx#syntax-e
                                                  _%$%hd128944129194%_)))
                                            (let ((_%$%tl128948129207%_
                                                   (##cdr _%$%e128946129200%_))
                                                  (_%$%hd128947129204%_
                                                   (##car _%$%e128946129200%_)))
                                              (if (gx#identifier?
                                                   _%$%hd128947129204%_)
                                                  (if (gx#free-identifier=?
                                                       |gerbil/core/contract~TypedDefinitions[1]#_g163149_|
                                                       _%$%hd128947129204%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl128945129197%_)
                                                          (let ((_%$%e128949129210%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl128945129197%_)))
                    (let ((_%$%tl128951129217%_ (##cdr _%$%e128949129210%_))
                          (_%$%hd128950129214%_ (##car _%$%e128949129210%_)))
                      (if (gx#stx-null? _%$%tl128951129217%_)
                          (if (gx#stx-pair/null? _%$%tl128942129187%_)
                              (let ((_%__splice158658158659%_
                                     (gx#syntax-split-splice->vector
                                      _%$%tl128942129187%_
                                      '0)))
                                (let ((_%$%tl128954129223%_
                                       (##vector-ref
                                        _%__splice158658158659%_
                                        '1))
                                      (_%$%target128952129220%_
                                       (##vector-ref
                                        _%__splice158658158659%_
                                        '0)))
                                  (if (gx#stx-null? _%$%tl128954129223%_)
                                      (_%__match158712158713%_
                                       _%$%e128937129170%_
                                       _%$%hd128938129174%_
                                       _%$%tl128939129177%_
                                       _%$%e128940129180%_
                                       _%$%hd128941129184%_
                                       _%$%tl128942129187%_
                                       _%$%e128943129190%_
                                       _%$%hd128944129194%_
                                       _%$%tl128945129197%_
                                       _%$%e128946129200%_
                                       _%$%hd128947129204%_
                                       _%$%tl128948129207%_
                                       _%$%e128949129210%_
                                       _%$%hd128950129214%_
                                       _%$%tl128951129217%_
                                       _%__splice158658158659%_
                                       _%$%target128952129220%_
                                       _%$%tl128954129223%_)
                                      (_%__match158736158737%_
                                       _%$%e128937129170%_
                                       _%$%hd128938129174%_
                                       _%$%tl128939129177%_
                                       _%$%e128940129180%_
                                       _%$%hd128941129184%_
                                       _%$%tl128942129187%_
                                       _%$%e128943129190%_
                                       _%$%hd128944129194%_
                                       _%$%tl128945129197%_
                                       _%$%e128946129200%_
                                       _%$%hd128947129204%_
                                       _%$%tl128948129207%_))))
                              (_%__match158736158737%_
                               _%$%e128937129170%_
                               _%$%hd128938129174%_
                               _%$%tl128939129177%_
                               _%$%e128940129180%_
                               _%$%hd128941129184%_
                               _%$%tl128942129187%_
                               _%$%e128943129190%_
                               _%$%hd128944129194%_
                               _%$%tl128945129197%_
                               _%$%e128946129200%_
                               _%$%hd128947129204%_
                               _%$%tl128948129207%_))
                          (_%__match158736158737%_
                           _%$%e128937129170%_
                           _%$%hd128938129174%_
                           _%$%tl128939129177%_
                           _%$%e128940129180%_
                           _%$%hd128941129184%_
                           _%$%tl128942129187%_
                           _%$%e128943129190%_
                           _%$%hd128944129194%_
                           _%$%tl128945129197%_
                           _%$%e128946129200%_
                           _%$%hd128947129204%_
                           _%$%tl128948129207%_))))
                  (_%__match158736158737%_
                   _%$%e128937129170%_
                   _%$%hd128938129174%_
                   _%$%tl128939129177%_
                   _%$%e128940129180%_
                   _%$%hd128941129184%_
                   _%$%tl128942129187%_
                   _%$%e128943129190%_
                   _%$%hd128944129194%_
                   _%$%tl128945129197%_
                   _%$%e128946129200%_
                   _%$%hd128947129204%_
                   _%$%tl128948129207%_))
              (_%__match158736158737%_
               _%$%e128937129170%_
               _%$%hd128938129174%_
               _%$%tl128939129177%_
               _%$%e128940129180%_
               _%$%hd128941129184%_
               _%$%tl128942129187%_
               _%$%e128943129190%_
               _%$%hd128944129194%_
               _%$%tl128945129197%_
               _%$%e128946129200%_
               _%$%hd128947129204%_
               _%$%tl128948129207%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match158736158737%_
                                                   _%$%e128937129170%_
                                                   _%$%hd128938129174%_
                                                   _%$%tl128939129177%_
                                                   _%$%e128940129180%_
                                                   _%$%hd128941129184%_
                                                   _%$%tl128942129187%_
                                                   _%$%e128943129190%_
                                                   _%$%hd128944129194%_
                                                   _%$%tl128945129197%_
                                                   _%$%e128946129200%_
                                                   _%$%hd128947129204%_
                                                   _%$%tl128948129207%_))))
                                          (_%__kont158666158667%_))))
                                  (_%__kont158666158667%_))))
                          (_%__kont158666158667%_))))
                  (_%__kont158666158667%_)))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#letrec/c|
      (lambda (_%stx129282%_)
        (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
         _%stx129282%_
         (gx#datum->syntax '#f 'letrec-values))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#letrec*/c|
      (lambda (_%stx129285%_)
        (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
         _%stx129285%_
         (gx#datum->syntax '#f 'letrec*-values))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#cond/c|
      (lambda (_%$stx129288%_)
        (let* ((_%$%g129292129303%_
                (lambda (_%$%g129293129299%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g129293129299%_)))
               (_%$%g129291129332%_
                (lambda (_%$%g129293129307%_)
                  (if (gx#stx-pair? _%$%g129293129307%_)
                      (let ((_%$%e129295129310%_
                             (gx#syntax-e _%$%g129293129307%_)))
                        (let ((_%$%hd129296129314%_
                               (##car _%$%e129295129310%_))
                              (_%$%tl129297129317%_
                               (##cdr _%$%e129295129310%_)))
                          (cons (gx#datum->syntax '#f '~cond)
                                (cons (gx#datum->syntax '#f '~cond-receive/c)
                                      _%$%tl129297129317%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g129292129303%_ _%$%g129293129307%_))))))
          (declare (not safe))
          (_%$%g129291129332%_ _%$stx129288%_))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#alet/c|
      (lambda (_%$stx129336%_)
        (let* ((_%$%g129340129351%_
                (lambda (_%$%g129341129347%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g129341129347%_)))
               (_%$%g129339129380%_
                (lambda (_%$%g129341129355%_)
                  (if (gx#stx-pair? _%$%g129341129355%_)
                      (let ((_%$%e129343129358%_
                             (gx#syntax-e _%$%g129341129355%_)))
                        (let ((_%$%hd129344129362%_
                               (##car _%$%e129343129358%_))
                              (_%$%tl129345129365%_
                               (##cdr _%$%e129343129358%_)))
                          (cons (gx#datum->syntax '#f '~alet)
                                (cons (gx#datum->syntax '#f 'let/c)
                                      _%$%tl129345129365%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g129340129351%_ _%$%g129341129355%_))))))
          (declare (not safe))
          (_%$%g129339129380%_ _%$stx129336%_))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#alet*/c|
      (lambda (_%$stx129384%_)
        (let* ((_%$%g129388129399%_
                (lambda (_%$%g129389129395%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g129389129395%_)))
               (_%$%g129387129428%_
                (lambda (_%$%g129389129403%_)
                  (if (gx#stx-pair? _%$%g129389129403%_)
                      (let ((_%$%e129391129406%_
                             (gx#syntax-e _%$%g129389129403%_)))
                        (let ((_%$%hd129392129410%_
                               (##car _%$%e129391129406%_))
                              (_%$%tl129393129413%_
                               (##cdr _%$%e129391129406%_)))
                          (cons (gx#datum->syntax '#f '~alet*)
                                (cons (gx#datum->syntax '#f 'alet/c)
                                      _%$%tl129393129413%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g129388129399%_ _%$%g129389129403%_))))))
          (declare (not safe))
          (_%$%g129387129428%_ _%$stx129384%_))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#~cond-receive/c|
      (lambda (_%$stx129432%_)
        (let* ((_%__stx158747158749%_ _%$stx129432%_)
               (_%$%g129437129488%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx158747158749%_))))
          (let ((_%__kont158750158751%_
                 (lambda (_%$%g129439129644%_
                          _%$%g129440129646%_
                          _%$%g129441129647%_
                          _%$%g129442129648%_
                          _%$%g129443129649%_)
                   (cons (gx#datum->syntax '#f 'let/c)
                         (cons (cons (gx#datum->syntax '#f '$e)
                                     (cons _%$%g129443129649%_ '()))
                               (cons (cons (gx#datum->syntax '#f 'if)
                                           (cons (gx#datum->syntax '#f '$e)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'let/c)
                                                             (cons (cons _%$%g129442129648%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 (cons (gx#datum->syntax '#f '$e) '()))
                           (cons _%$%g129441129647%_ _%$%g129440129646%_)))
               (cons _%$%g129439129644%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont158752158753%_
                 (lambda (_%$%g129468129535%_
                          _%$%g129469129537%_
                          _%$%g129470129538%_)
                   (cons (gx#datum->syntax '#f '~cond-receive)
                         (cons _%$%g129470129538%_
                               (cons _%$%g129469129537%_
                                     (cons _%$%g129468129535%_ '())))))))
            (let* ((_%__match158828158829%_
                    (lambda (_%$%e129471129495%_
                             _%$%hd129472129499%_
                             _%$%tl129473129502%_
                             _%$%e129474129505%_
                             _%$%hd129475129509%_
                             _%$%tl129476129512%_
                             _%$%e129477129515%_
                             _%$%hd129478129519%_
                             _%$%tl129479129522%_)
                      (if (gx#stx-pair? _%$%tl129479129522%_)
                          (let ((_%$%e129480129525%_
                                 (gx#syntax-e _%$%tl129479129522%_)))
                            (let ((_%$%tl129482129532%_
                                   (##cdr _%$%e129480129525%_))
                                  (_%$%hd129481129529%_
                                   (##car _%$%e129480129525%_)))
                              (if (gx#stx-null? _%$%tl129482129532%_)
                                  (_%__kont158752158753%_
                                   _%$%hd129481129529%_
                                   _%$%hd129478129519%_
                                   _%$%hd129475129509%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g129437129488%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g129437129488%_)))))
                   (_%__match158810158811%_
                    (lambda (_%$%e129444129564%_
                             _%$%hd129445129568%_
                             _%$%tl129446129571%_
                             _%$%e129447129574%_
                             _%$%hd129448129578%_
                             _%$%tl129449129581%_
                             _%$%e129450129584%_
                             _%$%hd129451129588%_
                             _%$%tl129452129591%_
                             _%$%e129453129594%_
                             _%$%hd129454129598%_
                             _%$%tl129455129601%_
                             _%$%e129456129604%_
                             _%$%hd129457129608%_
                             _%$%tl129458129611%_
                             _%$%e129459129614%_
                             _%$%hd129460129618%_
                             _%$%tl129461129621%_
                             _%$%e129462129624%_
                             _%$%hd129463129628%_
                             _%$%tl129464129631%_
                             _%$%e129465129634%_
                             _%$%hd129466129638%_
                             _%$%tl129467129641%_)
                      (let ((_%$%g129439129644%_ _%$%hd129466129638%_)
                            (_%$%g129440129646%_ _%$%tl129464129631%_)
                            (_%$%g129441129647%_ _%$%hd129463129628%_)
                            (_%$%g129442129648%_ _%$%hd129460129618%_)
                            (_%$%g129443129649%_ _%$%hd129448129578%_))
                        (if (and (gx#identifier? _%$%g129442129648%_)
                                 (not (and (gx#identifier? _%$%g129441129647%_)
                                           (gx#free-identifier=?
                                            _%$%g129441129647%_
                                            (gx#datum->syntax '#f '=>)))))
                            (_%__kont158750158751%_
                             _%$%g129439129644%_
                             _%$%g129440129646%_
                             _%$%g129441129647%_
                             _%$%g129442129648%_
                             _%$%g129443129649%_)
                            (_%__kont158752158753%_
                             _%$%hd129466129638%_
                             _%$%hd129451129588%_
                             _%$%hd129448129578%_))))))
              (if (gx#stx-pair? _%__stx158747158749%_)
                  (let ((_%$%e129444129564%_
                         (gx#syntax-e _%__stx158747158749%_)))
                    (let ((_%$%tl129446129571%_ (##cdr _%$%e129444129564%_))
                          (_%$%hd129445129568%_ (##car _%$%e129444129564%_)))
                      (if (gx#stx-pair? _%$%tl129446129571%_)
                          (let ((_%$%e129447129574%_
                                 (gx#syntax-e _%$%tl129446129571%_)))
                            (let ((_%$%tl129449129581%_
                                   (##cdr _%$%e129447129574%_))
                                  (_%$%hd129448129578%_
                                   (##car _%$%e129447129574%_)))
                              (if (gx#stx-pair? _%$%tl129449129581%_)
                                  (let ((_%$%e129450129584%_
                                         (gx#syntax-e _%$%tl129449129581%_)))
                                    (let ((_%$%tl129452129591%_
                                           (##cdr _%$%e129450129584%_))
                                          (_%$%hd129451129588%_
                                           (##car _%$%e129450129584%_)))
                                      (if (gx#stx-pair? _%$%hd129451129588%_)
                                          (let ((_%$%e129453129594%_
                                                 (gx#syntax-e
                                                  _%$%hd129451129588%_)))
                                            (let ((_%$%tl129455129601%_
                                                   (##cdr _%$%e129453129594%_))
                                                  (_%$%hd129454129598%_
                                                   (##car _%$%e129453129594%_)))
                                              (if (gx#identifier?
                                                   _%$%hd129454129598%_)
                                                  (if (gx#free-identifier=?
                                                       |gerbil/core/contract~TypedDefinitions[1]#_g163150_|
                                                       _%$%hd129454129598%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl129455129601%_)
                                                          (let ((_%$%e129456129604%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl129455129601%_)))
                    (let ((_%$%tl129458129611%_ (##cdr _%$%e129456129604%_))
                          (_%$%hd129457129608%_ (##car _%$%e129456129604%_)))
                      (if (gx#stx-pair? _%$%hd129457129608%_)
                          (let ((_%$%e129459129614%_
                                 (gx#syntax-e _%$%hd129457129608%_)))
                            (let ((_%$%tl129461129621%_
                                   (##cdr _%$%e129459129614%_))
                                  (_%$%hd129460129618%_
                                   (##car _%$%e129459129614%_)))
                              (if (gx#stx-null? _%$%tl129461129621%_)
                                  (if (gx#stx-pair? _%$%tl129458129611%_)
                                      (let ((_%$%e129462129624%_
                                             (gx#syntax-e
                                              _%$%tl129458129611%_)))
                                        (let ((_%$%tl129464129631%_
                                               (##cdr _%$%e129462129624%_))
                                              (_%$%hd129463129628%_
                                               (##car _%$%e129462129624%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl129452129591%_)
                                              (let ((_%$%e129465129634%_
                                                     (gx#syntax-e
                                                      _%$%tl129452129591%_)))
                                                (let ((_%$%tl129467129641%_
                                                       (##cdr _%$%e129465129634%_))
                                                      (_%$%hd129466129638%_
                                                       (##car _%$%e129465129634%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl129467129641%_)
                                                      (_%__match158810158811%_
                                                       _%$%e129444129564%_
                                                       _%$%hd129445129568%_
                                                       _%$%tl129446129571%_
                                                       _%$%e129447129574%_
                                                       _%$%hd129448129578%_
                                                       _%$%tl129449129581%_
                                                       _%$%e129450129584%_
                                                       _%$%hd129451129588%_
                                                       _%$%tl129452129591%_
                                                       _%$%e129453129594%_
                                                       _%$%hd129454129598%_
                                                       _%$%tl129455129601%_
                                                       _%$%e129456129604%_
                                                       _%$%hd129457129608%_
                                                       _%$%tl129458129611%_
                                                       _%$%e129459129614%_
                                                       _%$%hd129460129618%_
                                                       _%$%tl129461129621%_
                                                       _%$%e129462129624%_
                                                       _%$%hd129463129628%_
                                                       _%$%tl129464129631%_
                                                       _%$%e129465129634%_
                                                       _%$%hd129466129638%_
                                                       _%$%tl129467129641%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g129437129488%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g129437129488%_)))))
                                      (_%__match158828158829%_
                                       _%$%e129444129564%_
                                       _%$%hd129445129568%_
                                       _%$%tl129446129571%_
                                       _%$%e129447129574%_
                                       _%$%hd129448129578%_
                                       _%$%tl129449129581%_
                                       _%$%e129450129584%_
                                       _%$%hd129451129588%_
                                       _%$%tl129452129591%_))
                                  (_%__match158828158829%_
                                   _%$%e129444129564%_
                                   _%$%hd129445129568%_
                                   _%$%tl129446129571%_
                                   _%$%e129447129574%_
                                   _%$%hd129448129578%_
                                   _%$%tl129449129581%_
                                   _%$%e129450129584%_
                                   _%$%hd129451129588%_
                                   _%$%tl129452129591%_))))
                          (_%__match158828158829%_
                           _%$%e129444129564%_
                           _%$%hd129445129568%_
                           _%$%tl129446129571%_
                           _%$%e129447129574%_
                           _%$%hd129448129578%_
                           _%$%tl129449129581%_
                           _%$%e129450129584%_
                           _%$%hd129451129588%_
                           _%$%tl129452129591%_))))
                  (_%__match158828158829%_
                   _%$%e129444129564%_
                   _%$%hd129445129568%_
                   _%$%tl129446129571%_
                   _%$%e129447129574%_
                   _%$%hd129448129578%_
                   _%$%tl129449129581%_
                   _%$%e129450129584%_
                   _%$%hd129451129588%_
                   _%$%tl129452129591%_))
              (_%__match158828158829%_
               _%$%e129444129564%_
               _%$%hd129445129568%_
               _%$%tl129446129571%_
               _%$%e129447129574%_
               _%$%hd129448129578%_
               _%$%tl129449129581%_
               _%$%e129450129584%_
               _%$%hd129451129588%_
               _%$%tl129452129591%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match158828158829%_
                                                   _%$%e129444129564%_
                                                   _%$%hd129445129568%_
                                                   _%$%tl129446129571%_
                                                   _%$%e129447129574%_
                                                   _%$%hd129448129578%_
                                                   _%$%tl129449129581%_
                                                   _%$%e129450129584%_
                                                   _%$%hd129451129588%_
                                                   _%$%tl129452129591%_))))
                                          (_%__match158828158829%_
                                           _%$%e129444129564%_
                                           _%$%hd129445129568%_
                                           _%$%tl129446129571%_
                                           _%$%e129447129574%_
                                           _%$%hd129448129578%_
                                           _%$%tl129449129581%_
                                           _%$%e129450129584%_
                                           _%$%hd129451129588%_
                                           _%$%tl129452129591%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g129437129488%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g129437129488%_)))))
                  (let () (declare (not safe)) (_%$%g129437129488%_))))))))))
