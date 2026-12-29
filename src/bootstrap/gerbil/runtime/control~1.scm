(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g190180_|
    (gx#core-deserialize-mark
     '(0
       ($%arg189096 . _%$%arg189096189445%_)
       ($%arg189100 . _%$%arg189100189325%_)
       ($%arg189098 . _%$%arg189098189402%_)
       ($%arg189102 . _%$%arg189102189321%_)
       (actuals . _%actuals189217%_)
       ($%arg189097 . _%$%arg189097189404%_)
       (extra . _%extra189319%_)
       ($%extra189159 . _%$%extra189159189280%_)
       ($%extra189160 . _%$%extra189160189294%_)
       ($%arg189101 . _%$%arg189101189323%_)
       (ref . _%ref189188%_)
       ($%arg189099 . _%$%arg189099189400%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g190181_|
    (##structure
     gx#syntax-quote::t
     'call-case-procedure
     #f
     (gx#current-expander-context)
     (##list |[1]#_g190180_|)
     #f))
  (define |[1]#_g190183_|
    (##structure
     gx#syntax-quote::t
     'call-case-procedure
     #f
     (gx#current-expander-context)
     (##list |[1]#_g190180_|)
     #f))
  (begin
    (define |[:0:]#@make-promise|
      (let ((__tmp190167 (gx#datum->syntax '#f 'make-promise))
            (__tmp190166 (gx#datum->syntax '#f '__make-promise))
            (__tmp190165
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   '()))
            (__tmp190164 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp190167
         __tmp190166
         __tmp190165
         __tmp190164)))
    (define |[:0:]#@make-atomic-promise|
      (let ((__tmp190171 (gx#datum->syntax '#f 'make-atomic-promise))
            (__tmp190170 (gx#datum->syntax '#f '__make-atomic-promise))
            (__tmp190169
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   '()))
            (__tmp190168 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp190171
         __tmp190170
         __tmp190169
         __tmp190168)))
    (define |[:0:]#@call-with-parameters__case0|
      (let ((__tmp190175 (gx#datum->syntax '#f 'call-with-parameters__case0))
            (__tmp190174 (gx#datum->syntax '#f '__call-with-parameters__case0))
            (__tmp190173
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   '()))
            (__tmp190172 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp190175
         __tmp190174
         __tmp190173
         __tmp190172)))
    (define |[:0:]#@call-with-parameters__case1|
      (let ((__tmp190179 (gx#datum->syntax '#f 'call-with-parameters__case1))
            (__tmp190178 (gx#datum->syntax '#f '__call-with-parameters__case1))
            (__tmp190177
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   (cons (gx#datum->syntax '#f 'param)
                         (cons (gx#datum->syntax '#f 'val) '()))))
            (__tmp190176 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp190179
         __tmp190178
         __tmp190177
         __tmp190176)))
    (define |[:0:]#@call-with-parameters|
      (lambda (_%$stx189104%_)
        (let* ((_%__stx190065190067%_ _%$stx189104%_)
               (_%$%g189112189171%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx190065190067%_))))
          (let ((_%__kont190068190069%_
                 (lambda (_%$%g189114189433%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters__case0)
                         (cons _%$%g189114189433%_ '()))))
                (_%__kont190070190071%_
                 (lambda (_%$%g189121189382%_
                          _%$%g189122189384%_
                          _%$%g189123189385%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters__case1)
                         (cons _%$%g189123189385%_
                               (cons _%$%g189122189384%_
                                     (cons _%$%g189121189382%_ '()))))))
                (_%__kont190072190073%_
                 (lambda (_%$%g189136189296%_
                          _%$%g189137189298%_
                          _%$%g189138189299%_
                          _%$%g189139189300%_)
                   (cons (gx#datum->syntax
                          |[1]#_g190181_|
                          'call-case-procedure
                          '#f
                          '#f)
                         (cons (gx#datum->syntax '#f 'call-with-parameters)
                               (cons _%$%g189139189300%_
                                     (cons _%$%g189138189299%_
                                           (cons _%$%g189137189298%_
                                                 (let ((__tmp190182
                                                        (lambda (_%$%g189326189329%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g189327189332%_)
                  (cons _%$%g189326189329%_ _%$%g189327189332%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (foldr__0
                                                    __tmp190182
                                                    '()
                                                    _%$%g189136189296%_)))))))))
                (_%__kont190076190077%_
                 (lambda (_%$%g189161189207%_)
                   (cons (gx#datum->syntax
                          |[1]#_g190183_|
                          'call-case-procedure
                          '#f
                          '#f)
                         (cons (gx#datum->syntax '#f 'call-with-parameters)
                               _%$%g189161189207%_))))
                (_%__kont190078190079%_
                 (lambda (_%$%g189165189178%_)
                   (gx#datum->syntax '#f 'call-with-parameters))))
            (let* ((_%$%g189111189190%_
                    (lambda ()
                      (let ((_%$%g189165189178%_ _%__stx190065190067%_))
                        (if (gx#identifier? _%$%g189165189178%_)
                            (_%__kont190078190079%_ _%$%g189165189178%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g189112189171%_))))))
                   (_%__match190152190153%_
                    (lambda (_%$%e189140189226%_
                             _%$%hd189141189230%_
                             _%$%tl189142189233%_
                             _%$%e189143189236%_
                             _%$%hd189144189240%_
                             _%$%tl189145189243%_
                             _%$%e189146189246%_
                             _%$%hd189147189250%_
                             _%$%tl189148189253%_
                             _%$%e189149189256%_
                             _%$%hd189150189260%_
                             _%$%tl189151189263%_
                             _%__splice190074190075%_
                             _%$%target189152189266%_
                             _%$%tl189154189269%_)
                      (letrec ((_%$%loop189155189272%_
                                (lambda (_%$%hd189153189276%_
                                         _%$%extra189159189279%_)
                                  (if (gx#stx-pair? _%$%hd189153189276%_)
                                      (let ((_%$%e189156189282%_
                                             (gx#syntax-e
                                              _%$%hd189153189276%_)))
                                        (let ((_%$%lp-tl189158189289%_
                                               (##cdr _%$%e189156189282%_))
                                              (_%$%lp-hd189157189286%_
                                               (##car _%$%e189156189282%_)))
                                          (let ((__tmp190184
                                                 (cons _%$%lp-hd189157189286%_
                                                       _%$%extra189159189279%_)))
                                            (declare (not safe))
                                            (_%$%loop189155189272%_
                                             _%$%lp-tl189158189289%_
                                             __tmp190184))))
                                      (let ((_%$%extra189160189292%_
                                             (reverse _%$%extra189159189279%_)))
                                        (_%__kont190072190073%_
                                         _%$%extra189160189292%_
                                         _%$%hd189150189260%_
                                         _%$%hd189147189250%_
                                         _%$%hd189144189240%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop189155189272%_
                           _%$%target189152189266%_
                           '())))))
                   (_%__match190144190145%_
                    (lambda (_%$%e189140189226%_
                             _%$%hd189141189230%_
                             _%$%tl189142189233%_
                             _%$%e189143189236%_
                             _%$%hd189144189240%_
                             _%$%tl189145189243%_
                             _%$%e189146189246%_
                             _%$%hd189147189250%_
                             _%$%tl189148189253%_
                             _%$%e189149189256%_
                             _%$%hd189150189260%_
                             _%$%tl189151189263%_)
                      (if (gx#stx-pair/null? _%$%tl189151189263%_)
                          (let ((_%__splice190074190075%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl189151189263%_
                                  '0)))
                            (let ((_%$%tl189154189269%_
                                   (##vector-ref _%__splice190074190075%_ '1))
                                  (_%$%target189152189266%_
                                   (##vector-ref _%__splice190074190075%_ '0)))
                              (if (gx#stx-null? _%$%tl189154189269%_)
                                  (_%__match190152190153%_
                                   _%$%e189140189226%_
                                   _%$%hd189141189230%_
                                   _%$%tl189142189233%_
                                   _%$%e189143189236%_
                                   _%$%hd189144189240%_
                                   _%$%tl189145189243%_
                                   _%$%e189146189246%_
                                   _%$%hd189147189250%_
                                   _%$%tl189148189253%_
                                   _%$%e189149189256%_
                                   _%$%hd189150189260%_
                                   _%$%tl189151189263%_
                                   _%__splice190074190075%_
                                   _%$%target189152189266%_
                                   _%$%tl189154189269%_)
                                  (_%__kont190076190077%_
                                   _%$%tl189142189233%_))))
                          (_%__kont190076190077%_ _%$%tl189142189233%_))))
                   (_%__match190106190107%_
                    (lambda (_%$%e189124189342%_
                             _%$%hd189125189346%_
                             _%$%tl189126189349%_
                             _%$%e189127189352%_
                             _%$%hd189128189356%_
                             _%$%tl189129189359%_)
                      (if (gx#stx-pair? _%$%tl189129189359%_)
                          (let ((_%$%e189130189362%_
                                 (gx#syntax-e _%$%tl189129189359%_)))
                            (let ((_%$%tl189132189369%_
                                   (##cdr _%$%e189130189362%_))
                                  (_%$%hd189131189366%_
                                   (##car _%$%e189130189362%_)))
                              (if (gx#stx-pair? _%$%tl189132189369%_)
                                  (let ((_%$%e189133189372%_
                                         (gx#syntax-e _%$%tl189132189369%_)))
                                    (let ((_%$%tl189135189379%_
                                           (##cdr _%$%e189133189372%_))
                                          (_%$%hd189134189376%_
                                           (##car _%$%e189133189372%_)))
                                      (if (gx#stx-null? _%$%tl189135189379%_)
                                          (_%__kont190070190071%_
                                           _%$%hd189134189376%_
                                           _%$%hd189131189366%_
                                           _%$%hd189128189356%_)
                                          (_%__match190144190145%_
                                           _%$%e189124189342%_
                                           _%$%hd189125189346%_
                                           _%$%tl189126189349%_
                                           _%$%e189127189352%_
                                           _%$%hd189128189356%_
                                           _%$%tl189129189359%_
                                           _%$%e189130189362%_
                                           _%$%hd189131189366%_
                                           _%$%tl189132189369%_
                                           _%$%e189133189372%_
                                           _%$%hd189134189376%_
                                           _%$%tl189135189379%_))))
                                  (_%__kont190076190077%_
                                   _%$%tl189126189349%_))))
                          (_%__kont190076190077%_ _%$%tl189126189349%_)))))
              (if (gx#stx-pair? _%__stx190065190067%_)
                  (let ((_%$%e189115189413%_
                         (gx#syntax-e _%__stx190065190067%_)))
                    (let ((_%$%tl189117189420%_ (##cdr _%$%e189115189413%_))
                          (_%$%hd189116189417%_ (##car _%$%e189115189413%_)))
                      (if (gx#stx-pair? _%$%tl189117189420%_)
                          (let ((_%$%e189118189423%_
                                 (gx#syntax-e _%$%tl189117189420%_)))
                            (let ((_%$%tl189120189430%_
                                   (##cdr _%$%e189118189423%_))
                                  (_%$%hd189119189427%_
                                   (##car _%$%e189118189423%_)))
                              (if (gx#stx-null? _%$%tl189120189430%_)
                                  (_%__kont190068190069%_ _%$%hd189119189427%_)
                                  (_%__match190106190107%_
                                   _%$%e189115189413%_
                                   _%$%hd189116189417%_
                                   _%$%tl189117189420%_
                                   _%$%e189118189423%_
                                   _%$%hd189119189427%_
                                   _%$%tl189120189430%_))))
                          (_%__kont190076190077%_ _%$%tl189117189420%_))))
                  (let () (declare (not safe)) (_%$%g189111189190%_))))))))
    (define |[:0:]#@with-unwind-protect|
      (let ((__tmp190188 (gx#datum->syntax '#f 'with-unwind-protect))
            (__tmp190187 (gx#datum->syntax '#f '__with-unwind-protect))
            (__tmp190186
             (cons (cons (gx#datum->syntax '#f 'K)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   (cons (cons (gx#datum->syntax '#f 'fini)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (cons (gx#datum->syntax '#f 'Fn)
                                                 (cons '()
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':t)
                                                             '())))
                                           '())))
                         '())))
            (__tmp190185 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp190188
         __tmp190187
         __tmp190186
         __tmp190185)))
    (define |[:0:]#@with-unwind-protect!|
      (let ((__tmp190192 (gx#datum->syntax '#f 'with-unwind-protect!))
            (__tmp190191 (gx#datum->syntax '#f '__with-unwind-protect!))
            (__tmp190190
             (cons (cons (gx#datum->syntax '#f 'K)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   (cons (cons (gx#datum->syntax '#f 'fini)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (cons (gx#datum->syntax '#f 'Fn)
                                                 (cons '()
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':t)
                                                             '())))
                                           '())))
                         '())))
            (__tmp190189 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp190192
         __tmp190191
         __tmp190190
         __tmp190189)))))
