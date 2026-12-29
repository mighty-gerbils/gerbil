(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/sugar~Sugar-2[1]#_g23974_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g23976_|
    (##structure
     gx#syntax-quote::t
     'else
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g23977_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24047_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24048_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24063_|
    (##structure
     gx#syntax-quote::t
     'quasiquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24064_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24070_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24071_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24075_|
    (##structure
     gx#syntax-quote::t
     '<...>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24076_|
    (##structure
     gx#syntax-quote::t
     '<>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/sugar~Sugar-2[:0:]#lambda|
      (lambda (_%stx6028%_)
        (letrec ((_%simple-lambda?6031%_
                  (lambda (_%hd9528%_)
                    (gx#stx-andmap gx#identifier? _%hd9528%_)))
                 (_%opt-lambda?6033%_
                  (lambda (_%hd9380%_)
                    (let _%lp9383%_ ((_%rest9386%_ _%hd9380%_)
                                     (_%opt?9388%_ '#f))
                      (let* ((_%__stx2149821500%_ _%rest9386%_)
                             (_%$%g93919403%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2149821500%_))))
                        (let ((_%__kont2150121502%_
                               (lambda (_%$%g93939435%_ _%$%g93949437%_)
                                 (let* ((_%__stx2147421476%_ _%$%g93949437%_)
                                        (_%$%g94539467%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2147421476%_))))
                                   (let ((_%__kont2147721478%_
                                          (lambda (_%$%g94559505%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%lp9383%_
                                               _%$%g93939435%_
                                               '#t))))
                                         (_%__kont2147921480%_
                                          (lambda ()
                                            (if (gx#identifier?
                                                 _%$%g93949437%_)
                                                (if _%opt?9388%_
                                                    '#f
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%lp9383%_
                                                       _%$%g93939435%_
                                                       '#f)))
                                                '#f))))
                                     (let ((_%__match2149521496%_
                                            (lambda (_%$%e94569485%_
                                                     _%$%hd94579489%_
                                                     _%$%tl94589492%_
                                                     _%$%e94599495%_
                                                     _%$%hd94609499%_
                                                     _%$%tl94619502%_)
                                              (let ((_%$%g94559505%_
                                                     _%$%hd94579489%_))
                                                (if (gx#identifier?
                                                     _%$%g94559505%_)
                                                    (_%__kont2147721478%_
                                                     _%$%g94559505%_)
                                                    (_%__kont2147921480%_))))))
                                       (if (gx#stx-pair? _%__stx2147421476%_)
                                           (let ((_%$%e94569485%_
                                                  (gx#syntax-e
                                                   _%__stx2147421476%_)))
                                             (let ((_%$%tl94589492%_
                                                    (##cdr _%$%e94569485%_))
                                                   (_%$%hd94579489%_
                                                    (##car _%$%e94569485%_)))
                                               (if (gx#stx-pair?
                                                    _%$%tl94589492%_)
                                                   (let ((_%$%e94599495%_
                                                          (gx#syntax-e
                                                           _%$%tl94589492%_)))
                                                     (let ((_%$%tl94619502%_
                                                            (##cdr _%$%e94599495%_))
                                                           (_%$%hd94609499%_
                                                            (##car _%$%e94599495%_)))
                                                       (if (gx#stx-null?
                                                            _%$%tl94619502%_)
                                                           (_%__match2149521496%_
                                                            _%$%e94569485%_
                                                            _%$%hd94579489%_
                                                            _%$%tl94589492%_
                                                            _%$%e94599495%_
                                                            _%$%hd94609499%_
                                                            _%$%tl94619502%_)
                                                           (_%__kont2147921480%_))))
                                                   (_%__kont2147921480%_))))
                                           (_%__kont2147921480%_)))))))
                              (_%__kont2150321504%_
                               (lambda ()
                                 (if _%opt?9388%_
                                     (let ((_%$e9414%_
                                            (gx#stx-null? _%rest9386%_)))
                                       (if _%$e9414%_
                                           _%$e9414%_
                                           (gx#identifier? _%rest9386%_)))
                                     '#f))))
                          (if (gx#stx-pair? _%__stx2149821500%_)
                              (let ((_%$%e93959425%_
                                     (gx#syntax-e _%__stx2149821500%_)))
                                (let ((_%$%tl93979432%_
                                       (##cdr _%$%e93959425%_))
                                      (_%$%hd93969429%_
                                       (##car _%$%e93959425%_)))
                                  (_%__kont2150121502%_
                                   _%$%tl93979432%_
                                   _%$%hd93969429%_)))
                              (_%__kont2150321504%_)))))))
                 (_%opt-lambda-split6034%_
                  (lambda (_%hd9232%_)
                    (let _%lp9235%_ ((_%rest9238%_ _%hd9232%_)
                                     (_%pre9240%_ '())
                                     (_%opt9241%_ '()))
                      (let* ((_%__stx2153821540%_ _%rest9238%_)
                             (_%$%g92449256%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2153821540%_))))
                        (let ((_%__kont2154121542%_
                               (lambda (_%$%g92469284%_ _%$%g92479286%_)
                                 (let* ((_%__stx2151421516%_ _%$%g92479286%_)
                                        (_%$%g93029317%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2151421516%_))))
                                   (let ((_%__kont2151721518%_
                                          (lambda (_%$%g93049355%_
                                                   _%$%g93059357%_)
                                            (let ((__tmp23872
                                                   (cons (cons _%$%g93059357%_
                                                               _%$%g93049355%_)
                                                         _%opt9241%_)))
                                              (declare (not safe))
                                              (_%lp9235%_
                                               _%$%g92469284%_
                                               _%pre9240%_
                                               __tmp23872))))
                                         (_%__kont2151921520%_
                                          (lambda ()
                                            (let ((__tmp23873
                                                   (cons _%$%g92479286%_
                                                         _%pre9240%_)))
                                              (declare (not safe))
                                              (_%lp9235%_
                                               _%$%g92469284%_
                                               __tmp23873
                                               _%opt9241%_)))))
                                     (if (gx#stx-pair? _%__stx2151421516%_)
                                         (let ((_%$%e93069335%_
                                                (gx#syntax-e
                                                 _%__stx2151421516%_)))
                                           (let ((_%$%tl93089342%_
                                                  (##cdr _%$%e93069335%_))
                                                 (_%$%hd93079339%_
                                                  (##car _%$%e93069335%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl93089342%_)
                                                 (let ((_%$%e93099345%_
                                                        (gx#syntax-e
                                                         _%$%tl93089342%_)))
                                                   (let ((_%$%tl93119352%_
                                                          (##cdr _%$%e93099345%_))
                                                         (_%$%hd93109349%_
                                                          (##car _%$%e93099345%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl93119352%_)
                                                         (_%__kont2151721518%_
                                                          _%$%hd93109349%_
                                                          _%$%hd93079339%_)
                                                         (_%__kont2151921520%_))))
                                                 (_%__kont2151921520%_))))
                                         (_%__kont2151921520%_))))))
                              (_%__kont2154321544%_
                               (lambda ()
                                 (values (reverse _%pre9240%_)
                                         (reverse _%opt9241%_)
                                         _%rest9238%_))))
                          (if (gx#stx-pair? _%__stx2153821540%_)
                              (let ((_%$%e92489274%_
                                     (gx#syntax-e _%__stx2153821540%_)))
                                (let ((_%$%tl92509281%_
                                       (##cdr _%$%e92489274%_))
                                      (_%$%hd92499278%_
                                       (##car _%$%e92489274%_)))
                                  (_%__kont2154121542%_
                                   _%$%tl92509281%_
                                   _%$%hd92499278%_)))
                              (_%__kont2154321544%_)))))))
                 (_%kw-lambda?6035%_
                  (lambda (_%hd8900%_)
                    (let _%lp8903%_ ((_%rest8906%_ _%hd8900%_)
                                     (_%opt?8908%_ '#f)
                                     (_%key?8909%_ '#f))
                      (let* ((_%__stx2160221604%_ _%rest8906%_)
                             (_%$%g89148944%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2160221604%_))))
                        (let ((_%__kont2160521606%_
                               (lambda (_%$%g89169139%_
                                        _%$%g89179141%_
                                        _%$%g89189142%_)
                                 (let* ((_%__stx2157821580%_ _%$%g89179141%_)
                                        (_%$%g91579171%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2157821580%_))))
                                   (let ((_%__kont2158121582%_
                                          (lambda (_%$%g91599209%_)
                                            (if (gx#identifier?
                                                 _%$%g91599209%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp8903%_
                                                   _%$%g89169139%_
                                                   _%opt?8908%_
                                                   '#t))
                                                '#f)))
                                         (_%__kont2158321584%_
                                          (lambda ()
                                            (if (gx#identifier?
                                                 _%$%g89179141%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp8903%_
                                                   _%$%g89169139%_
                                                   _%opt?8908%_
                                                   '#t))
                                                '#f))))
                                     (if (gx#stx-pair? _%__stx2157821580%_)
                                         (let ((_%$%e91609189%_
                                                (gx#syntax-e
                                                 _%__stx2157821580%_)))
                                           (let ((_%$%tl91629196%_
                                                  (##cdr _%$%e91609189%_))
                                                 (_%$%hd91619193%_
                                                  (##car _%$%e91609189%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl91629196%_)
                                                 (let ((_%$%e91639199%_
                                                        (gx#syntax-e
                                                         _%$%tl91629196%_)))
                                                   (let ((_%$%tl91659206%_
                                                          (##cdr _%$%e91639199%_))
                                                         (_%$%hd91649203%_
                                                          (##car _%$%e91639199%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl91659206%_)
                                                         (_%__kont2158121582%_
                                                          _%$%hd91619193%_)
                                                         (_%__kont2158321584%_))))
                                                 (_%__kont2158321584%_))))
                                         (_%__kont2158321584%_))))))
                              (_%__kont2160721608%_
                               (lambda (_%$%g89259096%_ _%$%g89269098%_)
                                 (if (gx#identifier? _%$%g89269098%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%lp8903%_
                                        _%$%g89259096%_
                                        _%opt?8908%_
                                        '#t))
                                     '#f)))
                              (_%__kont2160921610%_
                               (lambda (_%$%g89348976%_ _%$%g89358978%_)
                                 (let* ((_%__stx2155421556%_ _%$%g89358978%_)
                                        (_%$%g89949008%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2155421556%_))))
                                   (let ((_%__kont2155721558%_
                                          (lambda (_%$%g89969046%_)
                                            (if (gx#identifier?
                                                 _%$%g89969046%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp8903%_
                                                   _%$%g89348976%_
                                                   '#t
                                                   _%key?8909%_))
                                                '#f)))
                                         (_%__kont2155921560%_
                                          (lambda ()
                                            (if (gx#identifier?
                                                 _%$%g89358978%_)
                                                (if _%opt?8908%_
                                                    '#f
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%lp8903%_
                                                       _%$%g89348976%_
                                                       '#f
                                                       _%key?8909%_)))
                                                '#f))))
                                     (if (gx#stx-pair? _%__stx2155421556%_)
                                         (let ((_%$%e89979026%_
                                                (gx#syntax-e
                                                 _%__stx2155421556%_)))
                                           (let ((_%$%tl89999033%_
                                                  (##cdr _%$%e89979026%_))
                                                 (_%$%hd89989030%_
                                                  (##car _%$%e89979026%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl89999033%_)
                                                 (let ((_%$%e90009036%_
                                                        (gx#syntax-e
                                                         _%$%tl89999033%_)))
                                                   (let ((_%$%tl90029043%_
                                                          (##cdr _%$%e90009036%_))
                                                         (_%$%hd90019040%_
                                                          (##car _%$%e90009036%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl90029043%_)
                                                         (_%__kont2155721558%_
                                                          _%$%hd89989030%_)
                                                         (_%__kont2155921560%_))))
                                                 (_%__kont2155921560%_))))
                                         (_%__kont2155921560%_))))))
                              (_%__kont2161121612%_
                               (lambda ()
                                 (if _%key?8909%_
                                     (let ((_%$e8955%_
                                            (gx#stx-null? _%rest8906%_)))
                                       (if _%$e8955%_
                                           _%$e8955%_
                                           (gx#identifier? _%rest8906%_)))
                                     '#f))))
                          (let* ((_%__match2163121632%_
                                  (lambda (_%$%e89279072%_
                                           _%$%hd89289076%_
                                           _%$%tl89299079%_)
                                    (if (gx#stx-datum? _%$%hd89289076%_)
                                        (let ((_%$%e89309082%_
                                               (gx#stx-e _%$%hd89289076%_)))
                                          (if (equal? _%$%e89309082%_ '#!key)
                                              (if (gx#stx-pair?
                                                   _%$%tl89299079%_)
                                                  (let ((_%$%e89319086%_
                                                         (gx#syntax-e
                                                          _%$%tl89299079%_)))
                                                    (let ((_%$%tl89339093%_
                                                           (##cdr _%$%e89319086%_))
                                                          (_%$%hd89329090%_
                                                           (##car _%$%e89319086%_)))
                                                      (_%__kont2160721608%_
                                                       _%$%tl89339093%_
                                                       _%$%hd89329090%_)))
                                                  (_%__kont2160921610%_
                                                   _%$%tl89299079%_
                                                   _%$%hd89289076%_))
                                              (_%__kont2160921610%_
                                               _%$%tl89299079%_
                                               _%$%hd89289076%_)))
                                        (_%__kont2160921610%_
                                         _%$%tl89299079%_
                                         _%$%hd89289076%_))))
                                 (_%__match2162521626%_
                                  (lambda (_%$%e89199119%_
                                           _%$%hd89209123%_
                                           _%$%tl89219126%_
                                           _%$%e89229129%_
                                           _%$%hd89239133%_
                                           _%$%tl89249136%_)
                                    (let ((_%$%g89169139%_ _%$%tl89249136%_)
                                          (_%$%g89179141%_ _%$%hd89239133%_)
                                          (_%$%g89189142%_ _%$%hd89209123%_))
                                      (if (gx#stx-keyword? _%$%g89189142%_)
                                          (_%__kont2160521606%_
                                           _%$%g89169139%_
                                           _%$%g89179141%_
                                           _%$%g89189142%_)
                                          (_%__match2163121632%_
                                           _%$%e89199119%_
                                           _%$%hd89209123%_
                                           _%$%tl89219126%_))))))
                            (if (gx#stx-pair? _%__stx2160221604%_)
                                (let ((_%$%e89199119%_
                                       (gx#syntax-e _%__stx2160221604%_)))
                                  (let ((_%$%tl89219126%_
                                         (##cdr _%$%e89199119%_))
                                        (_%$%hd89209123%_
                                         (##car _%$%e89199119%_)))
                                    (if (gx#stx-pair? _%$%tl89219126%_)
                                        (let ((_%$%e89229129%_
                                               (gx#syntax-e _%$%tl89219126%_)))
                                          (let ((_%$%tl89249136%_
                                                 (##cdr _%$%e89229129%_))
                                                (_%$%hd89239133%_
                                                 (##car _%$%e89229129%_)))
                                            (_%__match2162521626%_
                                             _%$%e89199119%_
                                             _%$%hd89209123%_
                                             _%$%tl89219126%_
                                             _%$%e89229129%_
                                             _%$%hd89239133%_
                                             _%$%tl89249136%_)))
                                        (_%__match2163121632%_
                                         _%$%e89199119%_
                                         _%$%hd89209123%_
                                         _%$%tl89219126%_))))
                                (_%__kont2161121612%_))))))))
                 (_%kw-lambda-split6036%_
                  (lambda (_%hd8633%_)
                    (let _%lp8636%_ ((_%rest8639%_ _%hd8633%_)
                                     (_%kwvar8641%_ '#f)
                                     (_%kwargs8642%_ '())
                                     (_%args8643%_ '()))
                      (let* ((_%__stx2167621678%_ _%rest8639%_)
                             (_%$%g86488678%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2167621678%_))))
                        (let ((_%__kont2167921680%_
                               (lambda (_%$%g86508797%_
                                        _%$%g86518799%_
                                        _%$%g86528800%_)
                                 (let ((_%key8814%_
                                        (gx#stx-e _%$%g86528800%_)))
                                   (if (find (lambda (_%kwarg8817%_)
                                               (eq? _%key8814%_
                                                    (car _%kwarg8817%_)))
                                             _%kwargs8642%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"bad syntax; duplicate keyword argument"
                                        _%stx6028%_
                                        _%hd8633%_
                                        _%key8814%_)
                                       (let* ((_%__stx2165221654%_
                                               _%$%g86518799%_)
                                              (_%$%g88218836%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%__stx2165221654%_))))
                                         (let ((_%__kont2165521656%_
                                                (lambda (_%$%g88238874%_
                                                         _%$%g88248876%_)
                                                  (let ((__tmp23874
                                                         (cons (list _%key8814%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g88248876%_
                             _%$%g88238874%_)
                       _%kwargs8642%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%lp8636%_
                                                     _%$%g86508797%_
                                                     _%kwvar8641%_
                                                     __tmp23874
                                                     _%args8643%_))))
                                               (_%__kont2165721658%_
                                                (lambda ()
                                                  (let ((__tmp23875
                                                         (cons (list _%key8814%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g86518799%_
                             (cons (gx#datum->syntax '#f 'error)
                                   (cons '"Missing required keyword argument"
                                         (cons _%$%g86528800%_ '()))))
                       _%kwargs8642%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%lp8636%_
                                                     _%$%g86508797%_
                                                     _%kwvar8641%_
                                                     __tmp23875
                                                     _%args8643%_)))))
                                           (if (gx#stx-pair?
                                                _%__stx2165221654%_)
                                               (let ((_%$%e88258854%_
                                                      (gx#syntax-e
                                                       _%__stx2165221654%_)))
                                                 (let ((_%$%tl88278861%_
                                                        (##cdr _%$%e88258854%_))
                                                       (_%$%hd88268858%_
                                                        (##car _%$%e88258854%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl88278861%_)
                                                       (let ((_%$%e88288864%_
                                                              (gx#syntax-e
                                                               _%$%tl88278861%_)))
                                                         (let ((_%$%tl88308871%_
                                                                (##cdr _%$%e88288864%_))
                                                               (_%$%hd88298868%_
                                                                (##car _%$%e88288864%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl88308871%_)
                                                               (_%__kont2165521656%_
                                                                _%$%hd88298868%_
                                                                _%$%hd88268858%_)
                                                               (_%__kont2165721658%_))))
                                                       (_%__kont2165721658%_))))
                                               (_%__kont2165721658%_))))))))
                              (_%__kont2168121682%_
                               (lambda (_%$%g86598754%_ _%$%g86608756%_)
                                 (if _%kwvar8641%_
                                     (gx#raise-syntax-error
                                      '#f
                                      '"bad syntax; duplicate #!key argument"
                                      _%stx6028%_
                                      _%hd8633%_
                                      _%$%g86608756%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%lp8636%_
                                        _%$%g86598754%_
                                        _%$%g86608756%_
                                        _%kwargs8642%_
                                        _%args8643%_)))))
                              (_%__kont2168321684%_
                               (lambda (_%$%g86688706%_ _%$%g86698708%_)
                                 (let ((__tmp23876
                                        (cons _%$%g86698708%_ _%args8643%_)))
                                   (declare (not safe))
                                   (_%lp8636%_
                                    _%$%g86688706%_
                                    _%kwvar8641%_
                                    _%kwargs8642%_
                                    __tmp23876))))
                              (_%__kont2168521686%_
                               (lambda ()
                                 (values _%kwvar8641%_
                                         (reverse _%kwargs8642%_)
                                         (foldl cons
                                                _%rest8639%_
                                                _%args8643%_)))))
                          (let* ((_%__match2170521706%_
                                  (lambda (_%$%e86618730%_
                                           _%$%hd86628734%_
                                           _%$%tl86638737%_)
                                    (if (gx#stx-datum? _%$%hd86628734%_)
                                        (let ((_%$%e86648740%_
                                               (gx#stx-e _%$%hd86628734%_)))
                                          (if (equal? _%$%e86648740%_ '#!key)
                                              (if (gx#stx-pair?
                                                   _%$%tl86638737%_)
                                                  (let ((_%$%e86658744%_
                                                         (gx#syntax-e
                                                          _%$%tl86638737%_)))
                                                    (let ((_%$%tl86678751%_
                                                           (##cdr _%$%e86658744%_))
                                                          (_%$%hd86668748%_
                                                           (##car _%$%e86658744%_)))
                                                      (_%__kont2168121682%_
                                                       _%$%tl86678751%_
                                                       _%$%hd86668748%_)))
                                                  (_%__kont2168321684%_
                                                   _%$%tl86638737%_
                                                   _%$%hd86628734%_))
                                              (_%__kont2168321684%_
                                               _%$%tl86638737%_
                                               _%$%hd86628734%_)))
                                        (_%__kont2168321684%_
                                         _%$%tl86638737%_
                                         _%$%hd86628734%_))))
                                 (_%__match2169921700%_
                                  (lambda (_%$%e86538777%_
                                           _%$%hd86548781%_
                                           _%$%tl86558784%_
                                           _%$%e86568787%_
                                           _%$%hd86578791%_
                                           _%$%tl86588794%_)
                                    (let ((_%$%g86508797%_ _%$%tl86588794%_)
                                          (_%$%g86518799%_ _%$%hd86578791%_)
                                          (_%$%g86528800%_ _%$%hd86548781%_))
                                      (if (gx#stx-keyword? _%$%g86528800%_)
                                          (_%__kont2167921680%_
                                           _%$%g86508797%_
                                           _%$%g86518799%_
                                           _%$%g86528800%_)
                                          (_%__match2170521706%_
                                           _%$%e86538777%_
                                           _%$%hd86548781%_
                                           _%$%tl86558784%_))))))
                            (if (gx#stx-pair? _%__stx2167621678%_)
                                (let ((_%$%e86538777%_
                                       (gx#syntax-e _%__stx2167621678%_)))
                                  (let ((_%$%tl86558784%_
                                         (##cdr _%$%e86538777%_))
                                        (_%$%hd86548781%_
                                         (##car _%$%e86538777%_)))
                                    (if (gx#stx-pair? _%$%tl86558784%_)
                                        (let ((_%$%e86568787%_
                                               (gx#syntax-e _%$%tl86558784%_)))
                                          (let ((_%$%tl86588794%_
                                                 (##cdr _%$%e86568787%_))
                                                (_%$%hd86578791%_
                                                 (##car _%$%e86568787%_)))
                                            (_%__match2169921700%_
                                             _%$%e86538777%_
                                             _%$%hd86548781%_
                                             _%$%tl86558784%_
                                             _%$%e86568787%_
                                             _%$%hd86578791%_
                                             _%$%tl86588794%_)))
                                        (_%__match2170521706%_
                                         _%$%e86538777%_
                                         _%$%hd86548781%_
                                         _%$%tl86558784%_))))
                                (_%__kont2168521686%_))))))))
                 (_%check-duplicate-bindings6037%_
                  (lambda (_%hd8325%_)
                    (let _%lp8328%_ ((_%rest8331%_ _%hd8325%_)
                                     (_%ids8333%_ '()))
                      (let* ((_%__stx2175021752%_ _%rest8331%_)
                             (_%$%g83368348%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2175021752%_))))
                        (let ((_%__kont2175321754%_
                               (lambda (_%$%g83388376%_ _%$%g83398378%_)
                                 (if (gx#identifier? _%$%g83398378%_)
                                     (let ((__tmp23877
                                            (cons _%$%g83398378%_
                                                  _%ids8333%_)))
                                       (declare (not safe))
                                       (_%lp8328%_ _%$%g83388376%_ __tmp23877))
                                     (if (gx#stx-pair? _%$%g83398378%_)
                                         (let* ((_%$%g83978411%_
                                                 (lambda (_%$%g83988407%_)
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g83988407%_)))
                                                (_%$%g83968453%_
                                                 (lambda (_%$%g83988415%_)
                                                   (if (gx#stx-pair?
                                                        _%$%g83988415%_)
                                                       (let ((_%$%e84008418%_
                                                              (gx#syntax-e
                                                               _%$%g83988415%_)))
                                                         (let ((_%$%hd84018422%_
                                                                (##car _%$%e84008418%_))
                                                               (_%$%tl84028425%_
                                                                (##cdr _%$%e84008418%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl84028425%_)
                                                               (let ((_%$%e84038428%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl84028425%_)))
                         (let ((_%$%hd84048432%_ (##car _%$%e84038428%_))
                               (_%$%tl84058435%_ (##cdr _%$%e84038428%_)))
                           (if (gx#stx-null? _%$%tl84058435%_)
                               (let ((__tmp23878
                                      (cons _%$%hd84018422%_ _%ids8333%_)))
                                 (declare (not safe))
                                 (_%lp8328%_ _%$%g83388376%_ __tmp23878))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g83978411%_ _%$%g83988415%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g83978411%_ _%$%g83988415%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g83978411%_ _%$%g83988415%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%$%g83968453%_ _%$%g83398378%_))
                                         (if (gx#stx-keyword? _%$%g83398378%_)
                                             (let* ((_%$%g84598471%_
                                                     (lambda (_%$%g84608467%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g84608467%_)))
                                                    (_%$%g84588574%_
                                                     (lambda (_%$%g84608475%_)
                                                       (if (gx#stx-pair?
                                                            _%$%g84608475%_)
                                                           (let ((_%$%e84638478%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%g84608475%_)))
                     (let ((_%$%hd84648482%_ (##car _%$%e84638478%_))
                           (_%$%tl84658485%_ (##cdr _%$%e84638478%_)))
                       (let* ((_%__stx2172621728%_ _%$%hd84648482%_)
                              (_%$%g85038517%_
                               (lambda ()
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%__stx2172621728%_))))
                         (let ((_%__kont2172921730%_
                                (lambda (_%$%g85058555%_)
                                  (let ((__tmp23879
                                         (cons _%$%g85058555%_ _%ids8333%_)))
                                    (declare (not safe))
                                    (_%lp8328%_ _%$%tl84658485%_ __tmp23879))))
                               (_%__kont2173121732%_
                                (lambda ()
                                  (let ((__tmp23880
                                         (cons _%$%hd84648482%_ _%ids8333%_)))
                                    (declare (not safe))
                                    (_%lp8328%_
                                     _%$%tl84658485%_
                                     __tmp23880)))))
                           (if (gx#stx-pair? _%__stx2172621728%_)
                               (let ((_%$%e85068535%_
                                      (gx#syntax-e _%__stx2172621728%_)))
                                 (let ((_%$%tl85088542%_
                                        (##cdr _%$%e85068535%_))
                                       (_%$%hd85078539%_
                                        (##car _%$%e85068535%_)))
                                   (if (gx#stx-pair? _%$%tl85088542%_)
                                       (let ((_%$%e85098545%_
                                              (gx#syntax-e _%$%tl85088542%_)))
                                         (let ((_%$%tl85118552%_
                                                (##cdr _%$%e85098545%_))
                                               (_%$%hd85108549%_
                                                (##car _%$%e85098545%_)))
                                           (if (gx#stx-null? _%$%tl85118552%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%__kont2172921730%_
                                                  _%$%hd85078539%_))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%__kont2173121732%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%__kont2173121732%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%__kont2173121732%_)))))))
                   (let ()
                     (declare (not safe))
                     (_%$%g84598471%_ _%$%g84608475%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (_%$%g84588574%_
                                                _%$%g83388376%_))
                                             (if (eq? (gx#stx-e
                                                       _%$%g83398378%_)
                                                      '#!key)
                                                 (let* ((_%$%g85808592%_
                                                         (lambda (_%$%g85818588%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g85818588%_)))
                                                        (_%$%g85798623%_
                                                         (lambda (_%$%g85818596%_)
                                                           (if (gx#stx-pair?
                                                                _%$%g85818596%_)
                                                               (let ((_%$%e85848599%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%g85818596%_)))
                         (let ((_%$%hd85858603%_ (##car _%$%e85848599%_))
                               (_%$%tl85868606%_ (##cdr _%$%e85848599%_)))
                           (let ((__tmp23881
                                  (cons _%$%hd85858603%_ _%ids8333%_)))
                             (declare (not safe))
                             (_%lp8328%_ _%$%tl85868606%_ __tmp23881))))
                       (let ()
                         (declare (not safe))
                         (_%$%g85808592%_ _%$%g85818596%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g85798623%_
                                                    _%$%g83388376%_))
                                                 (error '"BUG: check-duplicate-bindings"
                                                        _%stx6028%_
                                                        _%rest8331%_)))))))
                              (_%__kont2175521756%_
                               (lambda ()
                                 (gx#check-duplicate-identifiers
                                  (if (gx#stx-null? _%rest8331%_)
                                      _%ids8333%_
                                      (cons _%rest8331%_ _%ids8333%_))
                                  _%stx6028%_))))
                          (if (gx#stx-pair? _%__stx2175021752%_)
                              (let ((_%$%e83408366%_
                                     (gx#syntax-e _%__stx2175021752%_)))
                                (let ((_%$%tl83428373%_
                                       (##cdr _%$%e83408366%_))
                                      (_%$%hd83418370%_
                                       (##car _%$%e83408366%_)))
                                  (_%__kont2175321754%_
                                   _%$%tl83428373%_
                                   _%$%hd83418370%_)))
                              (_%__kont2175521756%_)))))))
                 (_%generate-opt-primary6038%_
                  (lambda (_%pre8121%_ _%opt8123%_ _%tail8124%_ _%body8125%_)
                    (let* ((_%$%g81278168%_
                            (lambda (_%$%g81288164%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g81288164%_)))
                           (_%$%g81268321%_
                            (lambda (_%$%g81288172%_)
                              (if (gx#stx-pair? _%$%g81288172%_)
                                  (let ((_%$%e81338175%_
                                         (gx#syntax-e _%$%g81288172%_)))
                                    (let ((_%$%hd81348179%_
                                           (##car _%$%e81338175%_))
                                          (_%$%tl81358182%_
                                           (##cdr _%$%e81338175%_)))
                                      (if (gx#stx-pair/null? _%$%hd81348179%_)
                                          (let ((_g23882_
                                                 (gx#syntax-split-splice
                                                  _%$%hd81348179%_
                                                  '0)))
                                            (begin
                                              (let ((_g23883_
                                                     (if (##values? _g23882_)
                                                         (##values-length
                                                          _g23882_)
                                                         1)))
                                                (if (not (##fx= _g23883_ 2))
                                                    (error "Context expects 2 values"
                                                           _g23883_)))
                                              (let ((_%$%target81368185%_
                                                     (##values-ref _g23882_ 0))
                                                    (_%$%tl81388188%_
                                                     (##values-ref
                                                      _g23882_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl81388188%_)
                                                    (letrec ((_%$%loop81398191%_
                                                              (lambda (_%$%hd81378195%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%pre81438198%_)
                        (if (gx#stx-pair? _%$%hd81378195%_)
                            (let ((_%$%e81408200%_
                                   (gx#syntax-e _%$%hd81378195%_)))
                              (let ((_%$%lp-hd81418204%_
                                     (##car _%$%e81408200%_))
                                    (_%$%lp-tl81428207%_
                                     (##cdr _%$%e81408200%_)))
                                (let ((__tmp23884
                                       (cons _%$%lp-hd81418204%_
                                             _%$%pre81438198%_)))
                                  (declare (not safe))
                                  (_%$%loop81398191%_
                                   _%$%lp-tl81428207%_
                                   __tmp23884))))
                            (let ((_%$%pre81448210%_
                                   (reverse _%$%pre81438198%_)))
                              (if (gx#stx-pair? _%$%tl81358182%_)
                                  (let ((_%$%e81458213%_
                                         (gx#syntax-e _%$%tl81358182%_)))
                                    (let ((_%$%hd81468217%_
                                           (##car _%$%e81458213%_))
                                          (_%$%tl81478220%_
                                           (##cdr _%$%e81458213%_)))
                                      (if (gx#stx-pair/null? _%$%hd81468217%_)
                                          (let ((_g23885_
                                                 (gx#syntax-split-splice
                                                  _%$%hd81468217%_
                                                  '0)))
                                            (begin
                                              (let ((_g23886_
                                                     (if (##values? _g23885_)
                                                         (##values-length
                                                          _g23885_)
                                                         1)))
                                                (if (not (##fx= _g23886_ 2))
                                                    (error "Context expects 2 values"
                                                           _g23886_)))
                                              (let ((_%$%target81488223%_
                                                     (##values-ref _g23885_ 0))
                                                    (_%$%tl81508226%_
                                                     (##values-ref
                                                      _g23885_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl81508226%_)
                                                    (letrec ((_%$%loop81518229%_
                                                              (lambda (_%$%hd81498233%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%opt81558236%_)
                        (if (gx#stx-pair? _%$%hd81498233%_)
                            (let ((_%$%e81528238%_
                                   (gx#syntax-e _%$%hd81498233%_)))
                              (let ((_%$%lp-hd81538242%_
                                     (##car _%$%e81528238%_))
                                    (_%$%lp-tl81548245%_
                                     (##cdr _%$%e81528238%_)))
                                (let ((__tmp23887
                                       (cons _%$%lp-hd81538242%_
                                             _%$%opt81558236%_)))
                                  (declare (not safe))
                                  (_%$%loop81518229%_
                                   _%$%lp-tl81548245%_
                                   __tmp23887))))
                            (let ((_%$%opt81568248%_
                                   (reverse _%$%opt81558236%_)))
                              (if (gx#stx-pair? _%$%tl81478220%_)
                                  (let ((_%$%e81578251%_
                                         (gx#syntax-e _%$%tl81478220%_)))
                                    (let ((_%$%hd81588255%_
                                           (##car _%$%e81578251%_))
                                          (_%$%tl81598258%_
                                           (##cdr _%$%e81578251%_)))
                                      (if (gx#stx-pair? _%$%tl81598258%_)
                                          (let ((_%$%e81608261%_
                                                 (gx#syntax-e
                                                  _%$%tl81598258%_)))
                                            (let ((_%$%hd81618265%_
                                                   (##car _%$%e81608261%_))
                                                  (_%$%tl81628268%_
                                                   (##cdr _%$%e81608261%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl81628268%_)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'lambda%)
                                                        (cons (foldr (lambda (_%$%g83048309%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g83058312%_)
                               (cons _%$%g83048309%_ _%$%g83058312%_))
                             (foldr (lambda (_%$%g83068315%_ _%$%g83078318%_)
                                      (cons _%$%g83068315%_ _%$%g83078318%_))
                                    _%$%hd81588255%_
                                    _%$%opt81568248%_)
                             _%$%pre81448210%_)
                      _%$%hd81618265%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g81278168%_
                                                     _%$%g81288172%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g81278168%_
                                             _%$%g81288172%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g81278168%_ _%$%g81288172%_))))))))
              (let ()
                (declare (not safe))
                (_%$%loop81518229%_ _%$%target81488223%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g81278168%_
                                                       _%$%g81288172%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g81278168%_
                                             _%$%g81288172%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g81278168%_ _%$%g81288172%_))))))))
              (let ()
                (declare (not safe))
                (_%$%loop81398191%_ _%$%target81368185%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g81278168%_
                                                       _%$%g81288172%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g81278168%_
                                             _%$%g81288172%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g81278168%_ _%$%g81288172%_)))))
                           (__tmp23888
                            (list _%pre8121%_
                                  (map car _%opt8123%_)
                                  _%tail8124%_
                                  _%body8125%_)))
                      (declare (not safe))
                      (_%$%g81268321%_ __tmp23888))))
                 (_%generate-opt-dispatch6039%_
                  (lambda (_%primary8115%_
                           _%pre8117%_
                           _%opt8118%_
                           _%tail8119%_)
                    (cons (list _%pre8117%_
                                (let ()
                                  (declare (not safe))
                                  (_%generate-opt-clause6041%_
                                   _%primary8115%_
                                   _%pre8117%_
                                   _%opt8118%_)))
                          (let ()
                            (declare (not safe))
                            (_%generate-opt-dispatch*6040%_
                             _%primary8115%_
                             _%pre8117%_
                             _%opt8118%_
                             _%tail8119%_)))))
                 (_%generate-opt-dispatch*6040%_
                  (lambda (_%primary7672%_
                           _%pre7674%_
                           _%opt7675%_
                           _%tail7676%_)
                    (let _%recur7678%_ ((_%opt-rest7681%_ _%opt7675%_)
                                        (_%right7683%_ '()))
                      (if (pair? _%opt-rest7681%_)
                          (let* ((_%hd7687%_ (caar _%opt-rest7681%_))
                                 (_%rest7690%_ (##cdr _%opt-rest7681%_))
                                 (_%right*7693%_
                                  (cons _%hd7687%_ _%right7683%_))
                                 (_%$%g76967713%_
                                  (lambda (_%$%g76977709%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g76977709%_)))
                                 (_%$%g76957893%_
                                  (lambda (_%$%g76977717%_)
                                    (if (gx#stx-pair/null? _%$%g76977717%_)
                                        (let ((_g23889_
                                               (gx#syntax-split-splice
                                                _%$%g76977717%_
                                                '0)))
                                          (begin
                                            (let ((_g23890_
                                                   (if (##values? _g23889_)
                                                       (##values-length
                                                        _g23889_)
                                                       1)))
                                              (if (not (##fx= _g23890_ 2))
                                                  (error "Context expects 2 values"
                                                         _g23890_)))
                                            (let ((_%$%target76997720%_
                                                   (##values-ref _g23889_ 0))
                                                  (_%$%tl77017723%_
                                                   (##values-ref _g23889_ 1)))
                                              (if (gx#stx-null?
                                                   _%$%tl77017723%_)
                                                  (letrec ((_%$%loop77027726%_
                                                            (lambda (_%$%hd77007730%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%pre-bind77067733%_)
                      (if (gx#stx-pair? _%$%hd77007730%_)
                          (let ((_%$%e77037735%_
                                 (gx#syntax-e _%$%hd77007730%_)))
                            (let ((_%$%lp-hd77047739%_ (##car _%$%e77037735%_))
                                  (_%$%lp-tl77057742%_
                                   (##cdr _%$%e77037735%_)))
                              (let ((__tmp23891
                                     (cons _%$%lp-hd77047739%_
                                           _%$%pre-bind77067733%_)))
                                (declare (not safe))
                                (_%$%loop77027726%_
                                 _%$%lp-tl77057742%_
                                 __tmp23891))))
                          (let* ((_%$%pre-bind77077745%_
                                  (reverse _%$%pre-bind77067733%_))
                                 (_%$%g77707787%_
                                  (lambda (_%$%g77717783%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g77717783%_)))
                                 (_%$%g77697889%_
                                  (lambda (_%$%g77717791%_)
                                    (if (gx#stx-pair/null? _%$%g77717791%_)
                                        (let ((_g23892_
                                               (gx#syntax-split-splice
                                                _%$%g77717791%_
                                                '0)))
                                          (begin
                                            (let ((_g23893_
                                                   (if (##values? _g23892_)
                                                       (##values-length
                                                        _g23892_)
                                                       1)))
                                              (if (not (##fx= _g23893_ 2))
                                                  (error "Context expects 2 values"
                                                         _g23893_)))
                                            (let ((_%$%target77737794%_
                                                   (##values-ref _g23892_ 0))
                                                  (_%$%tl77757797%_
                                                   (##values-ref _g23892_ 1)))
                                              (if (gx#stx-null?
                                                   _%$%tl77757797%_)
                                                  (letrec ((_%$%loop77767800%_
                                                            (lambda (_%$%hd77747804%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%opt-bind77807807%_)
                      (if (gx#stx-pair? _%$%hd77747804%_)
                          (let ((_%$%e77777809%_
                                 (gx#syntax-e _%$%hd77747804%_)))
                            (let ((_%$%lp-hd77787813%_ (##car _%$%e77777809%_))
                                  (_%$%lp-tl77797816%_
                                   (##cdr _%$%e77777809%_)))
                              (let ((__tmp23894
                                     (cons _%$%lp-hd77787813%_
                                           _%$%opt-bind77807807%_)))
                                (declare (not safe))
                                (_%$%loop77767800%_
                                 _%$%lp-tl77797816%_
                                 __tmp23894))))
                          (let* ((_%$%opt-bind77817819%_
                                  (reverse _%$%opt-bind77807807%_))
                                 (_%$%g78397847%_
                                  (lambda (_%$%g78407843%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g78407843%_)))
                                 (_%$%g78387885%_
                                  (lambda (_%$%g78407851%_)
                                    (cons (list (foldr (lambda (_%$%g78687873%_
                                                                _%$%g78697876%_)
                                                         (cons _%$%g78687873%_
                                                               _%$%g78697876%_))
                                                       (foldr (lambda (_%$%g78707879%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g78717882%_)
                        (cons _%$%g78707879%_ _%$%g78717882%_))
                      (cons _%$%g78407851%_ '())
                      _%$%opt-bind77817819%_)
               _%$%pre-bind77077745%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((__tmp23895
                                                       (append _%pre7674%_
                                                               (reverse _%right*7693%_))))
                                                  (declare (not safe))
                                                  (_%generate-opt-clause6041%_
                                                   _%primary7672%_
                                                   __tmp23895
                                                   _%rest7690%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%recur7678%_
                                             _%rest7690%_
                                             _%right*7693%_))))))
                            (declare (not safe))
                            (_%$%g78387885%_ _%hd7687%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop77767800%_
                                                       _%$%target77737794%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g77707787%_
                                                     _%$%g77717791%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g77707787%_ _%$%g77717791%_)))))
                                 (__tmp23896 (reverse _%right7683%_)))
                            (declare (not safe))
                            (_%$%g77697889%_ __tmp23896))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop77027726%_
                                                       _%$%target76997720%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g76967713%_
                                                     _%$%g76977717%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g76967713%_
                                           _%$%g76977717%_))))))
                            (declare (not safe))
                            (_%$%g76957893%_ _%pre7674%_))
                          (if (gx#stx-null? _%tail7676%_)
                              '()
                              (let* ((_%$%g79017942%_
                                      (lambda (_%$%g79027938%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g79027938%_)))
                                     (_%$%g79008111%_
                                      (lambda (_%$%g79027946%_)
                                        (if (gx#stx-pair? _%$%g79027946%_)
                                            (let ((_%$%e79077949%_
                                                   (gx#syntax-e
                                                    _%$%g79027946%_)))
                                              (let ((_%$%hd79087953%_
                                                     (##car _%$%e79077949%_))
                                                    (_%$%tl79097956%_
                                                     (##cdr _%$%e79077949%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%hd79087953%_)
                                                    (let ((_g23897_
                                                           (gx#syntax-split-splice
                                                            _%$%hd79087953%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g23898_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g23897_)
                           (##values-length _g23897_)
                           1)))
                  (if (not (##fx= _g23898_ 2))
                      (error "Context expects 2 values" _g23898_)))
                (let ((_%$%target79107959%_ (##values-ref _g23897_ 0))
                      (_%$%tl79127962%_ (##values-ref _g23897_ 1)))
                  (if (gx#stx-null? _%$%tl79127962%_)
                      (letrec ((_%$%loop79137965%_
                                (lambda (_%$%hd79117969%_ _%$%pre79177972%_)
                                  (if (gx#stx-pair? _%$%hd79117969%_)
                                      (let ((_%$%e79147974%_
                                             (gx#syntax-e _%$%hd79117969%_)))
                                        (let ((_%$%lp-hd79157978%_
                                               (##car _%$%e79147974%_))
                                              (_%$%lp-tl79167981%_
                                               (##cdr _%$%e79147974%_)))
                                          (let ((__tmp23899
                                                 (cons _%$%lp-hd79157978%_
                                                       _%$%pre79177972%_)))
                                            (declare (not safe))
                                            (_%$%loop79137965%_
                                             _%$%lp-tl79167981%_
                                             __tmp23899))))
                                      (let ((_%$%pre79187984%_
                                             (reverse _%$%pre79177972%_)))
                                        (if (gx#stx-pair? _%$%tl79097956%_)
                                            (let ((_%$%e79197987%_
                                                   (gx#syntax-e
                                                    _%$%tl79097956%_)))
                                              (let ((_%$%hd79207991%_
                                                     (##car _%$%e79197987%_))
                                                    (_%$%tl79217994%_
                                                     (##cdr _%$%e79197987%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%hd79207991%_)
                                                    (let ((_g23900_
                                                           (gx#syntax-split-splice
                                                            _%$%hd79207991%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g23901_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g23900_)
                           (##values-length _g23900_)
                           1)))
                  (if (not (##fx= _g23901_ 2))
                      (error "Context expects 2 values" _g23901_)))
                (let ((_%$%target79227997%_ (##values-ref _g23900_ 0))
                      (_%$%tl79248000%_ (##values-ref _g23900_ 1)))
                  (if (gx#stx-null? _%$%tl79248000%_)
                      (letrec ((_%$%loop79258003%_
                                (lambda (_%$%hd79238007%_ _%$%opt79298010%_)
                                  (if (gx#stx-pair? _%$%hd79238007%_)
                                      (let ((_%$%e79268012%_
                                             (gx#syntax-e _%$%hd79238007%_)))
                                        (let ((_%$%lp-hd79278016%_
                                               (##car _%$%e79268012%_))
                                              (_%$%lp-tl79288019%_
                                               (##cdr _%$%e79268012%_)))
                                          (let ((__tmp23902
                                                 (cons _%$%lp-hd79278016%_
                                                       _%$%opt79298010%_)))
                                            (declare (not safe))
                                            (_%$%loop79258003%_
                                             _%$%lp-tl79288019%_
                                             __tmp23902))))
                                      (let ((_%$%opt79308022%_
                                             (reverse _%$%opt79298010%_)))
                                        (if (gx#stx-pair? _%$%tl79217994%_)
                                            (let ((_%$%e79318025%_
                                                   (gx#syntax-e
                                                    _%$%tl79217994%_)))
                                              (let ((_%$%hd79328029%_
                                                     (##car _%$%e79318025%_))
                                                    (_%$%tl79338032%_
                                                     (##cdr _%$%e79318025%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl79338032%_)
                                                    (let ((_%$%e79348035%_
                                                           (gx#syntax-e
                                                            _%$%tl79338032%_)))
                                                      (let ((_%$%hd79358039%_
                                                             (##car _%$%e79348035%_))
                                                            (_%$%tl79368042%_
                                                             (##cdr _%$%e79348035%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl79368042%_)
                                                            (list (list (foldr (lambda (_%$%g80788083%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                                _%$%g80798086%_)
                                         (cons _%$%g80788083%_
                                               _%$%g80798086%_))
                                       (foldr (lambda (_%$%g80808089%_
                                                       _%$%g80818092%_)
                                                (cons _%$%g80808089%_
                                                      _%$%g80818092%_))
                                              _%$%hd79328029%_
                                              _%$%opt79308022%_)
                                       _%$%pre79187984%_)
                                (gx#stx-wrap-source
                                 (cons (gx#datum->syntax '#f 'apply)
                                       (cons _%$%hd79358039%_
                                             (foldr (lambda (_%$%g80948099%_
                                                             _%$%g80958102%_)
                                                      (cons _%$%g80948099%_
                                                            _%$%g80958102%_))
                                                    (foldr (lambda (_%$%g80968105%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g80978108%_)
                     (cons _%$%g80968105%_ _%$%g80978108%_))
                   (cons _%$%hd79328029%_ '())
                   _%$%opt79308022%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%$%pre79187984%_)))
                                 (gx#stx-source _%stx6028%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g79017942%_ _%$%g79027946%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g79017942%_
                                                       _%$%g79027946%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g79017942%_
                                               _%$%g79027946%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop79258003%_ _%$%target79227997%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g79017942%_ _%$%g79027946%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g79017942%_
                                                       _%$%g79027946%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g79017942%_
                                               _%$%g79027946%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop79137965%_ _%$%target79107959%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g79017942%_ _%$%g79027946%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g79017942%_
                                                       _%$%g79027946%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g79017942%_
                                               _%$%g79027946%_)))))
                                     (__tmp23903
                                      (list _%pre7674%_
                                            (reverse _%right7683%_)
                                            _%tail7676%_
                                            _%primary7672%_)))
                                (declare (not safe))
                                (_%$%g79008111%_ __tmp23903)))))))
                 (_%generate-opt-clause6041%_
                  (lambda (_%primary7374%_ _%pre7376%_ _%opt7377%_)
                    (let _%recur7379%_ ((_%opt-rest7382%_ _%opt7377%_)
                                        (_%right7384%_ '()))
                      (if (pair? _%opt-rest7382%_)
                          (let* ((_%hd7386%_ (##car _%opt-rest7382%_))
                                 (_%rest7389%_ (##cdr _%opt-rest7382%_))
                                 (_%$%g73927400%_
                                  (lambda (_%$%g73937396%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g73937396%_)))
                                 (_%$%g73917489%_
                                  (lambda (_%$%g73937404%_)
                                    (let* ((_%$%g74237431%_
                                            (lambda (_%$%g74247427%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g74247427%_)))
                                           (_%$%g74227485%_
                                            (lambda (_%$%g74247435%_)
                                              (let* ((_%$%g74517459%_
                                                      (lambda (_%$%g74527455%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g74527455%_)))
                                                     (_%$%g74507481%_
                                                      (lambda (_%$%g74527463%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'let-values)
                                                              (cons (cons (cons (cons _%$%g73937404%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              '())
                                        (cons _%$%g74247435%_ '()))
                                  '())
                            (cons _%$%g74527463%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp23904
                                                      (let ((__tmp23905
                                                             (cons _%$%g73937404%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%right7384%_)))
                (declare (not safe))
                (_%recur7379%_ _%rest7389%_ __tmp23905))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g74507481%_ __tmp23904))))
                                           (__tmp23906 (cdr _%hd7386%_)))
                                      (declare (not safe))
                                      (_%$%g74227485%_ __tmp23906))))
                                 (__tmp23907 (car _%hd7386%_)))
                            (declare (not safe))
                            (_%$%g73917489%_ __tmp23907))
                          (let* ((_%$%g74937530%_
                                  (lambda (_%$%g74947526%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g74947526%_)))
                                 (_%$%g74927668%_
                                  (lambda (_%$%g74947534%_)
                                    (if (gx#stx-pair? _%$%g74947534%_)
                                        (let ((_%$%e74987537%_
                                               (gx#syntax-e _%$%g74947534%_)))
                                          (let ((_%$%hd74997541%_
                                                 (##car _%$%e74987537%_))
                                                (_%$%tl75007544%_
                                                 (##cdr _%$%e74987537%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%hd74997541%_)
                                                (let ((_g23908_
                                                       (gx#syntax-split-splice
                                                        _%$%hd74997541%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g23909_
                                                           (if (##values?
                                                                _g23908_)
                                                               (##values-length
                                                                _g23908_)
                                                               1)))
                                                      (if (not (##fx= _g23909_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g23909_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target75017547%_
                                                           (##values-ref
                                                            _g23908_
                                                            0))
                                                          (_%$%tl75037550%_
                                                           (##values-ref
                                                            _g23908_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl75037550%_)
                                                          (letrec ((_%$%loop75047553%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd75027557%_ _%$%pre75087560%_)
                              (if (gx#stx-pair? _%$%hd75027557%_)
                                  (let ((_%$%e75057562%_
                                         (gx#syntax-e _%$%hd75027557%_)))
                                    (let ((_%$%lp-hd75067566%_
                                           (##car _%$%e75057562%_))
                                          (_%$%lp-tl75077569%_
                                           (##cdr _%$%e75057562%_)))
                                      (let ((__tmp23910
                                             (cons _%$%lp-hd75067566%_
                                                   _%$%pre75087560%_)))
                                        (declare (not safe))
                                        (_%$%loop75047553%_
                                         _%$%lp-tl75077569%_
                                         __tmp23910))))
                                  (let ((_%$%pre75097572%_
                                         (reverse _%$%pre75087560%_)))
                                    (if (gx#stx-pair? _%$%tl75007544%_)
                                        (let ((_%$%e75107575%_
                                               (gx#syntax-e _%$%tl75007544%_)))
                                          (let ((_%$%hd75117579%_
                                                 (##car _%$%e75107575%_))
                                                (_%$%tl75127582%_
                                                 (##cdr _%$%e75107575%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%hd75117579%_)
                                                (let ((_g23911_
                                                       (gx#syntax-split-splice
                                                        _%$%hd75117579%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g23912_
                                                           (if (##values?
                                                                _g23911_)
                                                               (##values-length
                                                                _g23911_)
                                                               1)))
                                                      (if (not (##fx= _g23912_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g23912_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target75137585%_
                                                           (##values-ref
                                                            _g23911_
                                                            0))
                                                          (_%$%tl75157588%_
                                                           (##values-ref
                                                            _g23911_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl75157588%_)
                                                          (letrec ((_%$%loop75167591%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd75147595%_ _%$%opt75207598%_)
                              (if (gx#stx-pair? _%$%hd75147595%_)
                                  (let ((_%$%e75177600%_
                                         (gx#syntax-e _%$%hd75147595%_)))
                                    (let ((_%$%lp-hd75187604%_
                                           (##car _%$%e75177600%_))
                                          (_%$%lp-tl75197607%_
                                           (##cdr _%$%e75177600%_)))
                                      (let ((__tmp23913
                                             (cons _%$%lp-hd75187604%_
                                                   _%$%opt75207598%_)))
                                        (declare (not safe))
                                        (_%$%loop75167591%_
                                         _%$%lp-tl75197607%_
                                         __tmp23913))))
                                  (let ((_%$%opt75217610%_
                                         (reverse _%$%opt75207598%_)))
                                    (if (gx#stx-pair? _%$%tl75127582%_)
                                        (let ((_%$%e75227613%_
                                               (gx#syntax-e _%$%tl75127582%_)))
                                          (let ((_%$%hd75237617%_
                                                 (##car _%$%e75227613%_))
                                                (_%$%tl75247620%_
                                                 (##cdr _%$%e75227613%_)))
                                            (if (gx#stx-null? _%$%tl75247620%_)
                                                (gx#stx-wrap-source
                                                 (cons _%$%hd75237617%_
                                                       (foldr (lambda (_%$%g76517656%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g76527659%_)
                        (cons _%$%g76517656%_ _%$%g76527659%_))
                      (foldr (lambda (_%$%g76537662%_ _%$%g76547665%_)
                               (cons _%$%g76537662%_ _%$%g76547665%_))
                             '()
                             _%$%opt75217610%_)
                      _%$%pre75097572%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (gx#stx-source _%stx6028%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g74937530%_
                                                   _%$%g74947534%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g74937530%_
                                           _%$%g74947534%_))))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop75167591%_ _%$%target75137585%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g74937530%_ _%$%g74947534%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g74937530%_
                                                   _%$%g74947534%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g74937530%_
                                           _%$%g74947534%_))))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop75047553%_ _%$%target75017547%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g74937530%_ _%$%g74947534%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g74937530%_
                                                   _%$%g74947534%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g74937530%_ _%$%g74947534%_)))))
                                 (__tmp23914
                                  (list _%pre7376%_
                                        (reverse _%right7384%_)
                                        _%primary7374%_)))
                            (declare (not safe))
                            (_%$%g74927668%_ __tmp23914))))))
                 (_%generate-kw-primary6042%_
                  (lambda (_%key6641%_
                           _%kwargs6643%_
                           _%args6644%_
                           _%body6645%_)
                    (letrec ((_%make-body6647%_
                              (lambda (_%kwargs7243%_ _%kwvals7245%_)
                                (if (pair? _%kwargs7243%_)
                                    (let* ((_%kwarg7247%_
                                            (##car _%kwargs7243%_))
                                           (_%var7250%_ (cadr _%kwarg7247%_))
                                           (_%default7253%_
                                            (caddr _%kwarg7247%_))
                                           (_%kwval7256%_ (car _%kwvals7245%_))
                                           (_%rest-kwargs7259%_
                                            (##cdr _%kwargs7243%_))
                                           (_%rest-kwvals7262%_
                                            (cdr _%kwvals7245%_))
                                           (_%$%g72677290%_
                                            (lambda (_%$%g72687286%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g72687286%_)))
                                           (_%$%g72667370%_
                                            (lambda (_%$%g72687294%_)
                                              (if (gx#stx-pair?
                                                   _%$%g72687294%_)
                                                  (let ((_%$%e72737297%_
                                                         (gx#syntax-e
                                                          _%$%g72687294%_)))
                                                    (let ((_%$%hd72747301%_
                                                           (##car _%$%e72737297%_))
                                                          (_%$%tl72757304%_
                                                           (##cdr _%$%e72737297%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl72757304%_)
                                                          (let ((_%$%e72767307%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl72757304%_)))
                    (let ((_%$%hd72777311%_ (##car _%$%e72767307%_))
                          (_%$%tl72787314%_ (##cdr _%$%e72767307%_)))
                      (if (gx#stx-pair? _%$%tl72787314%_)
                          (let ((_%$%e72797317%_
                                 (gx#syntax-e _%$%tl72787314%_)))
                            (let ((_%$%hd72807321%_ (##car _%$%e72797317%_))
                                  (_%$%tl72817324%_ (##cdr _%$%e72797317%_)))
                              (if (gx#stx-pair? _%$%tl72817324%_)
                                  (let ((_%$%e72827327%_
                                         (gx#syntax-e _%$%tl72817324%_)))
                                    (let ((_%$%hd72837331%_
                                           (##car _%$%e72827327%_))
                                          (_%$%tl72847334%_
                                           (##cdr _%$%e72827327%_)))
                                      (if (gx#stx-null? _%$%tl72847334%_)
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'let-values)
                                                (cons (cons (cons (cons _%$%hd72747301%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax '#f 'eq?)
                                                  (cons _%$%hd72777311%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'absent-value)
                                                              '())))
                                            (cons _%$%hd72807321%_
                                                  (cons _%$%hd72777311%_
                                                        '()))))
                                '()))
                    '())
              (cons _%$%hd72837331%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g72677290%_
                                             _%$%g72687294%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g72677290%_ _%$%g72687294%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g72677290%_ _%$%g72687294%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g72677290%_ _%$%g72687294%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g72677290%_
                                                     _%$%g72687294%_)))))
                                           (__tmp23915
                                            (list _%var7250%_
                                                  _%kwval7256%_
                                                  _%default7253%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-body6647%_
                                                     _%rest-kwargs7259%_
                                                     _%rest-kwvals7262%_)))))
                                      (declare (not safe))
                                      (_%$%g72667370%_ __tmp23915))
                                    (cons 'begin _%body6645%_))))
                             (_%make-main6649%_
                              (lambda ()
                                (let* ((_%$%g70537061%_
                                        (lambda (_%$%g70547057%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g70547057%_)))
                                       (_%$%g70527235%_
                                        (lambda (_%$%g70547065%_)
                                          (let* ((_%$%g70807097%_
                                                  (lambda (_%$%g70817093%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g70817093%_)))
                                                 (_%$%g70797231%_
                                                  (lambda (_%$%g70817101%_)
                                                    (if (gx#stx-pair/null?
                                                         _%$%g70817101%_)
                                                        (let ((_g23916_
                                                               (gx#syntax-split-splice
                                                                _%$%g70817101%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g23917_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g23916_)
                               (##values-length _g23916_)
                               1)))
                      (if (not (##fx= _g23917_ 2))
                          (error "Context expects 2 values" _g23917_)))
                    (let ((_%$%target70837104%_ (##values-ref _g23916_ 0))
                          (_%$%tl70857107%_ (##values-ref _g23916_ 1)))
                      (if (gx#stx-null? _%$%tl70857107%_)
                          (letrec ((_%$%loop70867110%_
                                    (lambda (_%$%hd70847114%_
                                             _%$%kwval70907117%_)
                                      (if (gx#stx-pair? _%$%hd70847114%_)
                                          (let ((_%$%e70877119%_
                                                 (gx#syntax-e
                                                  _%$%hd70847114%_)))
                                            (let ((_%$%lp-hd70887123%_
                                                   (##car _%$%e70877119%_))
                                                  (_%$%lp-tl70897126%_
                                                   (##cdr _%$%e70877119%_)))
                                              (let ((__tmp23918
                                                     (cons _%$%lp-hd70887123%_
                                                           _%$%kwval70907117%_)))
                                                (declare (not safe))
                                                (_%$%loop70867110%_
                                                 _%$%lp-tl70897126%_
                                                 __tmp23918))))
                                          (let* ((_%$%kwval70917129%_
                                                  (reverse _%$%kwval70907117%_))
                                                 (_%$%g71497157%_
                                                  (lambda (_%$%g71507153%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g71507153%_)))
                                                 (_%$%g71487227%_
                                                  (lambda (_%$%g71507161%_)
                                                    (let* ((_%$%g71777185%_
                                                            (lambda (_%$%g71787181%_)
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g71787181%_)))
                                                           (_%$%g71767215%_
                                                            (lambda (_%$%g71787189%_)
                                                              (gx#stx-wrap-source
                                                               (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'lambda)
                             (cons (cons _%$%g70547065%_
                                         (foldr (lambda (_%$%g72067209%_
                                                         _%$%g72077212%_)
                                                  (cons _%$%g72067209%_
                                                        _%$%g72077212%_))
                                                _%$%g71507161%_
                                                _%$%kwval70917129%_))
                                   (cons _%$%g71787189%_ '())))
                       (gx#stx-source _%stx6028%_))))
                   (__tmp23919
                    (let ((__tmp23920
                           (foldr (lambda (_%$%g72187221%_ _%$%g72197224%_)
                                    (cons _%$%g72187221%_ _%$%g72197224%_))
                                  '()
                                  _%$%kwval70917129%_)))
                      (declare (not safe))
                      (_%make-body6647%_ _%kwargs6643%_ __tmp23920))))
              (declare (not safe))
              (_%$%g71767215%_ __tmp23919)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g71487227%_ _%args6644%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop70867110%_ _%$%target70837104%_ '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g70807097%_ _%$%g70817101%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g70807097%_ _%$%g70817101%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp23921
                                                  (gx#gentemps
                                                   (map cadr _%kwargs6643%_))))
                                            (declare (not safe))
                                            (_%$%g70797231%_ __tmp23921))))
                                       (__tmp23922
                                        (let ((_%$e7239%_ _%key6641%_))
                                          (if _%$e7239%_
                                              _%$e7239%_
                                              (gx#syntax-local-introduce
                                               '@@keywords)))))
                                  (declare (not safe))
                                  (_%$%g70527235%_ __tmp23922))))
                             (_%make-dispatch6650%_
                              (lambda (_%main6750%_)
                                (let* ((_%$%g67536761%_
                                        (lambda (_%$%g67546757%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g67546757%_)))
                                       (_%$%g67527043%_
                                        (lambda (_%$%g67546765%_)
                                          (let* ((_%$%g67806797%_
                                                  (lambda (_%$%g67816793%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g67816793%_)))
                                                 (_%$%g67797039%_
                                                  (lambda (_%$%g67816801%_)
                                                    (if (gx#stx-pair/null?
                                                         _%$%g67816801%_)
                                                        (let ((_g23923_
                                                               (gx#syntax-split-splice
                                                                _%$%g67816801%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g23924_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g23923_)
                               (##values-length _g23923_)
                               1)))
                      (if (not (##fx= _g23924_ 2))
                          (error "Context expects 2 values" _g23924_)))
                    (let ((_%$%target67836804%_ (##values-ref _g23923_ 0))
                          (_%$%tl67856807%_ (##values-ref _g23923_ 1)))
                      (if (gx#stx-null? _%$%tl67856807%_)
                          (letrec ((_%$%loop67866810%_
                                    (lambda (_%$%hd67846814%_ _%$%kw67906817%_)
                                      (if (gx#stx-pair? _%$%hd67846814%_)
                                          (let ((_%$%e67876819%_
                                                 (gx#syntax-e
                                                  _%$%hd67846814%_)))
                                            (let ((_%$%lp-hd67886823%_
                                                   (##car _%$%e67876819%_))
                                                  (_%$%lp-tl67896826%_
                                                   (##cdr _%$%e67876819%_)))
                                              (let ((__tmp23925
                                                     (cons _%$%lp-hd67886823%_
                                                           _%$%kw67906817%_)))
                                                (declare (not safe))
                                                (_%$%loop67866810%_
                                                 _%$%lp-tl67896826%_
                                                 __tmp23925))))
                                          (let* ((_%$%kw67916829%_
                                                  (reverse _%$%kw67906817%_))
                                                 (_%$%g68496866%_
                                                  (lambda (_%$%g68506862%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g68506862%_)))
                                                 (_%$%g68487000%_
                                                  (lambda (_%$%g68506870%_)
                                                    (if (gx#stx-pair/null?
                                                         _%$%g68506870%_)
                                                        (let ((_g23926_
                                                               (gx#syntax-split-splice
                                                                _%$%g68506870%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g23927_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g23926_)
                               (##values-length _g23926_)
                               1)))
                      (if (not (##fx= _g23927_ 2))
                          (error "Context expects 2 values" _g23927_)))
                    (let ((_%$%target68526873%_ (##values-ref _g23926_ 0))
                          (_%$%tl68546876%_ (##values-ref _g23926_ 1)))
                      (if (gx#stx-null? _%$%tl68546876%_)
                          (letrec ((_%$%loop68556879%_
                                    (lambda (_%$%hd68536883%_
                                             _%$%get-kw68596886%_)
                                      (if (gx#stx-pair? _%$%hd68536883%_)
                                          (let ((_%$%e68566888%_
                                                 (gx#syntax-e
                                                  _%$%hd68536883%_)))
                                            (let ((_%$%lp-hd68576892%_
                                                   (##car _%$%e68566888%_))
                                                  (_%$%lp-tl68586895%_
                                                   (##cdr _%$%e68566888%_)))
                                              (let ((__tmp23928
                                                     (cons _%$%lp-hd68576892%_
                                                           _%$%get-kw68596886%_)))
                                                (declare (not safe))
                                                (_%$%loop68556879%_
                                                 _%$%lp-tl68586895%_
                                                 __tmp23928))))
                                          (let* ((_%$%get-kw68606898%_
                                                  (reverse _%$%get-kw68596886%_))
                                                 (_%$%g69186926%_
                                                  (lambda (_%$%g69196922%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g69196922%_)))
                                                 (_%$%g69176996%_
                                                  (lambda (_%$%g69196930%_)
                                                    (let* ((_%$%g69466954%_
                                                            (lambda (_%$%g69476950%_)
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g69476950%_)))
                                                           (_%$%g69456984%_
                                                            (lambda (_%$%g69476958%_)
                                                              (if _%key6641%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g69476958%_
                          (cons (gx#datum->syntax '#f 'begin-annotation)
                                (cons (cons (gx#datum->syntax '#f '@kw-entry)
                                            (foldr (lambda (_%$%g69756978%_
                                                            _%$%g69766981%_)
                                                     (cons _%$%g69756978%_
                                                           _%$%g69766981%_))
                                                   '()
                                                   _%$%kw67916829%_))
                                      (cons _%$%g69476958%_ '()))))))
                   (__tmp23929
                    (gx#stx-wrap-source
                     (cons (gx#datum->syntax '#f 'lambda)
                           (cons (cons _%$%g67546765%_
                                       (gx#datum->syntax '#f 'args))
                                 (cons (cons (gx#datum->syntax '#f 'apply)
                                             (cons _%$%g69196930%_
                                                   (cons _%$%g67546765%_
                                                         (foldr (lambda (_%$%g69876990%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g69886993%_)
                          (cons _%$%g69876990%_ _%$%g69886993%_))
                        (cons (gx#datum->syntax '#f 'args) '())
                        _%$%get-kw68606898%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       '())))
                     (gx#stx-source _%stx6028%_))))
              (declare (not safe))
              (_%$%g69456984%_ __tmp23929)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g69176996%_ _%main6750%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop68556879%_ _%$%target68526873%_ '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g68496866%_ _%$%g68506870%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g68496866%_ _%$%g68506870%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp23930
                                                  (map (lambda (_%kwarg7004%_)
                                                         (let* ((_%$%g70077015%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%g70087011%_)
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%$%g70087011%_)))
                        (_%$%g70067035%_
                         (lambda (_%$%g70087019%_)
                           (cons (gx#datum->syntax '#f 'symbolic-table-ref)
                                 (cons _%$%g67546765%_
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'quote)
                                                   (cons _%$%g70087019%_ '()))
                                             (cons (gx#datum->syntax
                                                    '#f
                                                    'absent-value)
                                                   '()))))))
                        (__tmp23931 (car _%kwarg7004%_)))
                   (declare (not safe))
                   (_%$%g70067035%_ __tmp23931)))
               _%kwargs6643%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g68487000%_ __tmp23930))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop67866810%_ _%$%target67836804%_ '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g67806797%_ _%$%g67816801%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g67806797%_ _%$%g67816801%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp23932
                                                  (map car _%kwargs6643%_)))
                                            (declare (not safe))
                                            (_%$%g67797039%_ __tmp23932))))
                                       (__tmp23933
                                        (let ((_%$e7047%_ _%key6641%_))
                                          (if _%$e7047%_
                                              _%$e7047%_
                                              (gx#syntax-local-introduce
                                               '@@keywords)))))
                                  (declare (not safe))
                                  (_%$%g67527043%_ __tmp23933)))))
                      (let* ((_%$%g66526660%_
                              (lambda (_%$%g66536656%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g66536656%_)))
                             (_%$%g66516746%_
                              (lambda (_%$%g66536664%_)
                                (let* ((_%$%g66806688%_
                                        (lambda (_%$%g66816684%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g66816684%_)))
                                       (_%$%g66796742%_
                                        (lambda (_%$%g66816692%_)
                                          (let* ((_%$%g67086716%_
                                                  (lambda (_%$%g67096712%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g67096712%_)))
                                                 (_%$%g67076738%_
                                                  (lambda (_%$%g67096720%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let-values)
                                                          (cons (cons (cons (cons _%$%g66536664%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                          '())
                                    (cons _%$%g67096720%_ '()))
                              '())
                        (cons _%$%g66816692%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp23934
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-main6649%_))))
                                            (declare (not safe))
                                            (_%$%g67076738%_ __tmp23934))))
                                       (__tmp23935
                                        (let ()
                                          (declare (not safe))
                                          (_%make-dispatch6650%_
                                           _%$%g66536664%_))))
                                  (declare (not safe))
                                  (_%$%g66796742%_ __tmp23935))))
                             (__tmp23936 (gx#genident 'kw-lambda-main)))
                        (declare (not safe))
                        (_%$%g66516746%_ __tmp23936)))))
                 (_%generate-kw-dispatch6043%_
                  (lambda (_%primary6554%_ _%kwargs6556%_ _%strict?6557%_)
                    (let* ((_%$%g65596578%_
                            (lambda (_%$%g65606574%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g65606574%_)))
                           (_%$%g65586637%_
                            (lambda (_%$%g65606582%_)
                              (if (gx#stx-pair? _%$%g65606582%_)
                                  (let ((_%$%e65646585%_
                                         (gx#syntax-e _%$%g65606582%_)))
                                    (let ((_%$%hd65656589%_
                                           (##car _%$%e65646585%_))
                                          (_%$%tl65666592%_
                                           (##cdr _%$%e65646585%_)))
                                      (if (gx#stx-pair? _%$%tl65666592%_)
                                          (let ((_%$%e65676595%_
                                                 (gx#syntax-e
                                                  _%$%tl65666592%_)))
                                            (let ((_%$%hd65686599%_
                                                   (##car _%$%e65676595%_))
                                                  (_%$%tl65696602%_
                                                   (##cdr _%$%e65676595%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl65696602%_)
                                                  (let ((_%$%e65706605%_
                                                         (gx#syntax-e
                                                          _%$%tl65696602%_)))
                                                    (let ((_%$%hd65716609%_
                                                           (##car _%$%e65706605%_))
                                                          (_%$%tl65726612%_
                                                           (##cdr _%$%e65706605%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl65726612%_)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'lambda%)
                        (cons _%$%hd65716609%_
                              (cons (cons (gx#datum->syntax '#f 'apply)
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'keyword-dispatch)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%hd65656589%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons _%$%hd65686599%_ (cons _%$%hd65716609%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g65596578%_ _%$%g65606582%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g65596578%_
                                                     _%$%g65606582%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g65596578%_
                                             _%$%g65606582%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g65596578%_ _%$%g65606582%_)))))
                           (__tmp23937
                            (list (if _%strict?6557%_
                                      (let ((__tmp23938
                                             (map car _%kwargs6556%_)))
                                        (declare (not safe))
                                        (_%generate-kw-table6044%_ __tmp23938))
                                      '#f)
                                  _%primary6554%_
                                  (gx#genident 'args))))
                      (declare (not safe))
                      (_%$%g65586637%_ __tmp23937))))
                 (_%generate-kw-table6044%_
                  (lambda (_%kws6528%_)
                    (let _%rehash6531%_ ((_%pht6534%_
                                          (##make-vector
                                           (length _%kws6528%_)
                                           '#f)))
                      (let _%lp6537%_ ((_%rest6540%_ _%kws6528%_))
                        (if (pair? _%rest6540%_)
                            (let* ((_%key6543%_ (##car _%rest6540%_))
                                   (_%rest6546%_ (##cdr _%rest6540%_))
                                   (_%pos6549%_
                                    (fxmodulo
                                     (keyword-hash _%key6543%_)
                                     (vector-length _%pht6534%_))))
                              (if (vector-ref _%pht6534%_ _%pos6549%_)
                                  (if (##fx< (vector-length _%pht6534%_) '8192)
                                      (let ((__tmp23939
                                             (make-vector
                                              (quotient
                                               (let ((_g20755_ '3)
                                                     (_g20756_
                                                      (vector-length
                                                       _%pht6534%_)))
                                                 (let ((_g20757_
                                                        (##fx*? _g20755_
                                                                _g20756_)))
                                                   (if _g20757_
                                                       _g20757_
                                                       (fx* _g20755_
                                                            _g20756_))))
                                               '2)
                                              '#f)))
                                        (declare (not safe))
                                        (_%rehash6531%_ __tmp23939))
                                      (error '"Unresolvable keyword collision"
                                             _%kws6528%_))
                                  (begin
                                    (vector-set!
                                     _%pht6534%_
                                     _%pos6549%_
                                     _%key6543%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%lp6537%_ _%rest6546%_)))))
                            _%pht6534%_))))))
          (let* ((_%__stx2176621768%_ _%stx6028%_)
                 (_%$%g60486079%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx2176621768%_))))
            (let ((_%__kont2176921770%_
                   (lambda (_%$%g60506509%_ _%$%g60516511%_)
                     (cons (gx#datum->syntax '#f 'lambda%)
                           (cons _%$%g60516511%_ _%$%g60506509%_))))
                  (_%__kont2177121772%_
                   (lambda (_%$%g60586283%_ _%$%g60596285%_)
                     (let ((_g23940_
                            (let ()
                              (declare (not safe))
                              (_%opt-lambda-split6034%_ _%$%g60596285%_))))
                       (begin
                         (let ((_g23941_
                                (if (##values? _g23940_)
                                    (##values-length _g23940_)
                                    1)))
                           (if (not (##fx= _g23941_ 3))
                               (error "Context expects 3 values" _g23941_)))
                         (let ((_%pre6298%_ (##values-ref _g23940_ 0))
                               (_%opt6300%_ (##values-ref _g23940_ 1))
                               (_%tail6301%_ (##values-ref _g23940_ 2)))
                           (let* ((_%$%g63036311%_
                                   (lambda (_%$%g63046307%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g63046307%_)))
                                  (_%$%g63026478%_
                                   (lambda (_%$%g63046315%_)
                                     (let* ((_%$%g63316339%_
                                             (lambda (_%$%g63326335%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g63326335%_)))
                                            (_%$%g63306474%_
                                             (lambda (_%$%g63326343%_)
                                               (let* ((_%$%g63596376%_
                                                       (lambda (_%$%g63606372%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g63606372%_)))
                                                      (_%$%g63586470%_
                                                       (lambda (_%$%g63606380%_)
                                                         (if (gx#stx-pair/null?
                                                              _%$%g63606380%_)
                                                             (let ((_g23942_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%g63606380%_ '0)))
                       (begin
                         (let ((_g23943_
                                (if (##values? _g23942_)
                                    (##values-length _g23942_)
                                    1)))
                           (if (not (##fx= _g23943_ 2))
                               (error "Context expects 2 values" _g23943_)))
                         (let ((_%$%target63626383%_ (##values-ref _g23942_ 0))
                               (_%$%tl63646386%_ (##values-ref _g23942_ 1)))
                           (if (gx#stx-null? _%$%tl63646386%_)
                               (letrec ((_%$%loop63656389%_
                                         (lambda (_%$%hd63636393%_
                                                  _%$%clause63696396%_)
                                           (if (gx#stx-pair? _%$%hd63636393%_)
                                               (let ((_%$%e63666398%_
                                                      (gx#syntax-e
                                                       _%$%hd63636393%_)))
                                                 (let ((_%$%lp-hd63676402%_
                                                        (##car _%$%e63666398%_))
                                                       (_%$%lp-tl63686405%_
                                                        (##cdr _%$%e63666398%_)))
                                                   (let ((__tmp23944
                                                          (cons _%$%lp-hd63676402%_
                                                                _%$%clause63696396%_)))
                                                     (declare (not safe))
                                                     (_%$%loop63656389%_
                                                      _%$%lp-tl63686405%_
                                                      __tmp23944))))
                                               (let* ((_%$%clause63706408%_
                                                       (reverse _%$%clause63696396%_))
                                                      (_%$%g64286436%_
                                                       (lambda (_%$%g64296432%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g64296432%_)))
                                                      (_%$%g64276458%_
                                                       (lambda (_%$%g64296440%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'begin-annotation)
                                                               (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              '@rich-lambda)
                             (cons (cons (gx#datum->syntax '#f 'let-values)
                                         (cons (cons (cons (cons _%$%g63046315%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())
                   (cons _%$%g63326343%_ '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())
                                               (cons _%$%g64296440%_ '())))
                                   '())))))
              (__tmp23945
               (gx#stx-wrap-source
                (cons (gx#datum->syntax '#f 'case-lambda)
                      (foldr (lambda (_%$%g64616464%_ _%$%g64626467%_)
                               (cons _%$%g64616464%_ _%$%g64626467%_))
                             '()
                             _%$%clause63706408%_))
                (gx#stx-source _%stx6028%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g64276458%_
                                                  __tmp23945))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop63656389%_
                                    _%$%target63626383%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g63596376%_ _%$%g63606380%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g63596376%_ _%$%g63606380%_)))))
              (__tmp23946
               (let ()
                 (declare (not safe))
                 (_%generate-opt-dispatch6039%_
                  _%$%g63046315%_
                  _%pre6298%_
                  _%opt6300%_
                  _%tail6301%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g63586470%_
                                                  __tmp23946))))
                                            (__tmp23947
                                             (gx#stx-wrap-source
                                              (let ()
                                                (declare (not safe))
                                                (_%generate-opt-primary6038%_
                                                 _%pre6298%_
                                                 _%opt6300%_
                                                 _%tail6301%_
                                                 _%$%g60586283%_))
                                              (gx#stx-source _%stx6028%_))))
                                       (declare (not safe))
                                       (_%$%g63306474%_ __tmp23947))))
                                  (__tmp23948 (gx#genident 'opt-lambda)))
                             (declare (not safe))
                             (_%$%g63026478%_ __tmp23948)))))))
                  (_%__kont2177321774%_
                   (lambda (_%$%g60666106%_ _%$%g60676108%_)
                     (let* ((_%$%g61246131%_
                             (lambda (_%$%g61256127%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g61256127%_)))
                            (_%$%g61236252%_
                             (lambda (_%$%g61256135%_)
                               (let ((_g23949_
                                      (let ()
                                        (declare (not safe))
                                        (_%kw-lambda-split6036%_
                                         _%$%g60676108%_))))
                                 (begin
                                   (let ((_g23950_
                                          (if (##values? _g23949_)
                                              (##values-length _g23949_)
                                              1)))
                                     (if (not (##fx= _g23950_ 3))
                                         (error "Context expects 3 values"
                                                _g23950_)))
                                   (let ((_%key6144%_
                                          (##values-ref _g23949_ 0))
                                         (_%kwargs6146%_
                                          (##values-ref _g23949_ 1))
                                         (_%args6147%_
                                          (##values-ref _g23949_ 2)))
                                     (let* ((_%$%g61496157%_
                                             (lambda (_%$%g61506153%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g61506153%_)))
                                            (_%$%g61486248%_
                                             (lambda (_%$%g61506161%_)
                                               (let* ((_%$%g61826190%_
                                                       (lambda (_%$%g61836186%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g61836186%_)))
                                                      (_%$%g61816244%_
                                                       (lambda (_%$%g61836194%_)
                                                         (let* ((_%$%g62106218%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%g62116214%_)
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%$%g62116214%_)))
                        (_%$%g62096240%_
                         (lambda (_%$%g62116222%_)
                           (cons (gx#datum->syntax '#f 'begin-annotation)
                                 (cons (gx#datum->syntax '#f '@rich-lambda)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'let-values)
                                                   (cons (cons (cons (cons _%$%g61506161%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '())
                             (cons _%$%g61836194%_ '()))
                       '())
                 (cons _%$%g62116222%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())))))
                        (__tmp23951
                         (gx#stx-wrap-source
                          (let ((__tmp23952 (not _%key6144%_)))
                            (declare (not safe))
                            (_%generate-kw-dispatch6043%_
                             _%$%g61506161%_
                             _%kwargs6146%_
                             __tmp23952))
                          (gx#stx-source _%stx6028%_))))
                   (declare (not safe))
                   (_%$%g62096240%_ __tmp23951))))
              (__tmp23953
               (gx#stx-wrap-source
                (let ()
                  (declare (not safe))
                  (_%generate-kw-primary6042%_
                   _%key6144%_
                   _%kwargs6146%_
                   _%args6147%_
                   _%$%g60666106%_))
                (gx#stx-source _%stx6028%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g61816244%_
                                                  __tmp23953))))
                                            (__tmp23954
                                             (gx#genident 'kw-lambda)))
                                       (declare (not safe))
                                       (_%$%g61486248%_ __tmp23954)))))))
                            (__tmp23955
                             (let ()
                               (declare (not safe))
                               (_%check-duplicate-bindings6037%_
                                _%$%g60676108%_))))
                       (declare (not safe))
                       (_%$%g61236252%_ __tmp23955)))))
              (let* ((_%__match2181121812%_
                      (lambda (_%$%e60686086%_
                               _%$%hd60696090%_
                               _%$%tl60706093%_
                               _%$%e60716096%_
                               _%$%hd60726100%_
                               _%$%tl60736103%_)
                        (let ((_%$%g60666106%_ _%$%tl60736103%_)
                              (_%$%g60676108%_ _%$%hd60726100%_))
                          (if (let ()
                                (declare (not safe))
                                (_%kw-lambda?6035%_ _%$%g60676108%_))
                              (_%__kont2177321774%_
                               _%$%g60666106%_
                               _%$%g60676108%_)
                              (let ()
                                (declare (not safe))
                                (_%$%g60486079%_))))))
                     (_%__match2179921800%_
                      (lambda (_%$%e60606263%_
                               _%$%hd60616267%_
                               _%$%tl60626270%_
                               _%$%e60636273%_
                               _%$%hd60646277%_
                               _%$%tl60656280%_)
                        (let ((_%$%g60586283%_ _%$%tl60656280%_)
                              (_%$%g60596285%_ _%$%hd60646277%_))
                          (if (let ()
                                (declare (not safe))
                                (_%opt-lambda?6033%_ _%$%g60596285%_))
                              (_%__kont2177121772%_
                               _%$%g60586283%_
                               _%$%g60596285%_)
                              (_%__match2181121812%_
                               _%$%e60606263%_
                               _%$%hd60616267%_
                               _%$%tl60626270%_
                               _%$%e60636273%_
                               _%$%hd60646277%_
                               _%$%tl60656280%_)))))
                     (_%__match2178721788%_
                      (lambda (_%$%e60526489%_
                               _%$%hd60536493%_
                               _%$%tl60546496%_
                               _%$%e60556499%_
                               _%$%hd60566503%_
                               _%$%tl60576506%_)
                        (let ((_%$%g60506509%_ _%$%tl60576506%_)
                              (_%$%g60516511%_ _%$%hd60566503%_))
                          (if (let ()
                                (declare (not safe))
                                (_%simple-lambda?6031%_ _%$%g60516511%_))
                              (_%__kont2176921770%_
                               _%$%g60506509%_
                               _%$%g60516511%_)
                              (_%__match2179921800%_
                               _%$%e60526489%_
                               _%$%hd60536493%_
                               _%$%tl60546496%_
                               _%$%e60556499%_
                               _%$%hd60566503%_
                               _%$%tl60576506%_))))))
                (if (gx#stx-pair? _%__stx2176621768%_)
                    (let ((_%$%e60526489%_ (gx#syntax-e _%__stx2176621768%_)))
                      (let ((_%$%tl60546496%_ (##cdr _%$%e60526489%_))
                            (_%$%hd60536493%_ (##car _%$%e60526489%_)))
                        (if (gx#stx-pair? _%$%tl60546496%_)
                            (let ((_%$%e60556499%_
                                   (gx#syntax-e _%$%tl60546496%_)))
                              (let ((_%$%tl60576506%_ (##cdr _%$%e60556499%_))
                                    (_%$%hd60566503%_ (##car _%$%e60556499%_)))
                                (_%__match2178721788%_
                                 _%$%e60526489%_
                                 _%$%hd60536493%_
                                 _%$%tl60546496%_
                                 _%$%e60556499%_
                                 _%$%hd60566503%_
                                 _%$%tl60576506%_)))
                            (let () (declare (not safe)) (_%$%g60486079%_)))))
                    (let () (declare (not safe)) (_%$%g60486079%_)))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#def|
      (lambda (_%$stx9545%_)
        (let* ((_%__stx2181421816%_ _%$stx9545%_)
               (_%$%g95539665%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2181421816%_))))
          (let ((_%__kont2181721818%_
                 (lambda (_%$%g955510103%_
                          _%$%g955610105%_
                          _%$%g955710106%_
                          _%$%g955810107%_)
                   (cons (gx#datum->syntax '#f 'def)
                         (cons (cons _%$%g955810107%_ _%$%g955710106%_)
                               (cons (cons (gx#datum->syntax '#f 'lambda)
                                           (cons _%$%g955610105%_
                                                 (foldr (lambda (_%$%g1012910132%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1013010135%_)
                  (cons _%$%g1012910132%_ _%$%g1013010135%_))
                '()
                _%$%g955510103%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont2182121822%_
                 (lambda (_%$%g95809990%_
                          _%$%g95819992%_
                          _%$%g95829993%_
                          _%$%g95839994%_)
                   (cons (gx#datum->syntax '#f 'define-values)
                         (cons (cons _%$%g95839994%_ '())
                               (cons (cons (gx#datum->syntax '#f 'lambda)
                                           (cons _%$%g95829993%_
                                                 (foldr (lambda (_%$%g1001910022%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1002010025%_)
                  (cons _%$%g1001910022%_ _%$%g1002010025%_))
                '()
                _%$%g95809990%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons 'macro:
                                           (cons _%$%g95819992%_ '())))))))
                (_%__kont2182521826%_
                 (lambda (_%$%g96099870%_ _%$%g96109872%_ _%$%g96119873%_)
                   (cons (gx#datum->syntax '#f 'define-values)
                         (cons (cons _%$%g96119873%_ '())
                               (cons (cons (gx#datum->syntax '#f 'lambda)
                                           (cons _%$%g96109872%_
                                                 (foldr (lambda (_%$%g98929895%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g98939898%_)
                  (cons _%$%g98929895%_ _%$%g98939898%_))
                '()
                _%$%g96099870%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont2182921830%_
                 (lambda (_%$%g96309788%_ _%$%g96319790%_)
                   (cons (gx#datum->syntax '#f 'define-values)
                         (cons (cons _%$%g96319790%_ '())
                               (cons _%$%g96309788%_ '())))))
                (_%__kont2183121832%_
                 (lambda (_%$%g96419726%_ _%$%g96429728%_ _%$%g96439729%_)
                   (cons (gx#datum->syntax '#f 'define-values)
                         (cons (cons _%$%g96439729%_ '())
                               (cons _%$%g96429728%_
                                     (cons 'macro:
                                           (cons _%$%g96419726%_ '()))))))))
            (let* ((_%__match2199321994%_
                    (lambda (_%$%e96449672%_
                             _%$%hd96459676%_
                             _%$%tl96469679%_
                             _%$%e96479682%_
                             _%$%hd96489686%_
                             _%$%tl96499689%_
                             _%$%e96509692%_
                             _%$%hd96519696%_
                             _%$%tl96529699%_
                             _%$%e96539702%_
                             _%$%hd96549706%_
                             _%$%tl96559709%_
                             _%$%e96569712%_
                             _%$%e96579716%_
                             _%$%hd96589720%_
                             _%$%tl96599723%_)
                      (let ((_%$%g96419726%_ _%$%hd96589720%_)
                            (_%$%g96429728%_ _%$%hd96519696%_)
                            (_%$%g96439729%_ _%$%hd96489686%_))
                        (if (and (gx#identifier? _%$%g96439729%_)
                                 (gx#identifier? _%$%g96419726%_))
                            (_%__kont2183121832%_
                             _%$%g96419726%_
                             _%$%g96429728%_
                             _%$%g96439729%_)
                            (let () (declare (not safe)) (_%$%g95539665%_))))))
                   (_%__match2197321974%_
                    (lambda (_%$%e96449672%_
                             _%$%hd96459676%_
                             _%$%tl96469679%_
                             _%$%e96479682%_
                             _%$%hd96489686%_
                             _%$%tl96499689%_
                             _%$%e96509692%_
                             _%$%hd96519696%_
                             _%$%tl96529699%_)
                      (if (gx#stx-pair? _%$%tl96529699%_)
                          (let ((_%$%e96539702%_
                                 (gx#syntax-e _%$%tl96529699%_)))
                            (let ((_%$%tl96559709%_ (##cdr _%$%e96539702%_))
                                  (_%$%hd96549706%_ (##car _%$%e96539702%_)))
                              (if (gx#stx-datum? _%$%hd96549706%_)
                                  (let ((_%$%e96569712%_
                                         (gx#stx-e _%$%hd96549706%_)))
                                    (if (equal? _%$%e96569712%_ 'macro:)
                                        (if (gx#stx-pair? _%$%tl96559709%_)
                                            (let ((_%$%e96579716%_
                                                   (gx#syntax-e
                                                    _%$%tl96559709%_)))
                                              (let ((_%$%tl96599723%_
                                                     (##cdr _%$%e96579716%_))
                                                    (_%$%hd96589720%_
                                                     (##car _%$%e96579716%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl96599723%_)
                                                    (_%__match2199321994%_
                                                     _%$%e96449672%_
                                                     _%$%hd96459676%_
                                                     _%$%tl96469679%_
                                                     _%$%e96479682%_
                                                     _%$%hd96489686%_
                                                     _%$%tl96499689%_
                                                     _%$%e96509692%_
                                                     _%$%hd96519696%_
                                                     _%$%tl96529699%_
                                                     _%$%e96539702%_
                                                     _%$%hd96549706%_
                                                     _%$%tl96559709%_
                                                     _%$%e96569712%_
                                                     _%$%e96579716%_
                                                     _%$%hd96589720%_
                                                     _%$%tl96599723%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g95539665%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g95539665%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g95539665%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g95539665%_)))))
                          (let () (declare (not safe)) (_%$%g95539665%_)))))
                   (_%__match2195521956%_
                    (lambda (_%$%e96329758%_
                             _%$%hd96339762%_
                             _%$%tl96349765%_
                             _%$%e96359768%_
                             _%$%hd96369772%_
                             _%$%tl96379775%_
                             _%$%e96389778%_
                             _%$%hd96399782%_
                             _%$%tl96409785%_)
                      (let ((_%$%g96309788%_ _%$%hd96399782%_)
                            (_%$%g96319790%_ _%$%hd96369772%_))
                        (if (gx#identifier? _%$%g96319790%_)
                            (_%__kont2182921830%_
                             _%$%g96309788%_
                             _%$%g96319790%_)
                            (let () (declare (not safe)) (_%$%g95539665%_))))))
                   (_%__match2194721948%_
                    (lambda (_%$%e96329758%_
                             _%$%hd96339762%_
                             _%$%tl96349765%_
                             _%$%e96359768%_
                             _%$%hd96369772%_
                             _%$%tl96379775%_)
                      (if (gx#stx-pair? _%$%tl96379775%_)
                          (let ((_%$%e96389778%_
                                 (gx#syntax-e _%$%tl96379775%_)))
                            (let ((_%$%tl96409785%_ (##cdr _%$%e96389778%_))
                                  (_%$%hd96399782%_ (##car _%$%e96389778%_)))
                              (if (gx#stx-null? _%$%tl96409785%_)
                                  (_%__match2195521956%_
                                   _%$%e96329758%_
                                   _%$%hd96339762%_
                                   _%$%tl96349765%_
                                   _%$%e96359768%_
                                   _%$%hd96369772%_
                                   _%$%tl96379775%_
                                   _%$%e96389778%_
                                   _%$%hd96399782%_
                                   _%$%tl96409785%_)
                                  (_%__match2197321974%_
                                   _%$%e96329758%_
                                   _%$%hd96339762%_
                                   _%$%tl96349765%_
                                   _%$%e96359768%_
                                   _%$%hd96369772%_
                                   _%$%tl96379775%_
                                   _%$%e96389778%_
                                   _%$%hd96399782%_
                                   _%$%tl96409785%_))))
                          (let () (declare (not safe)) (_%$%g95539665%_)))))
                   (_%__match2193521936%_
                    (lambda (_%$%e96129812%_
                             _%$%hd96139816%_
                             _%$%tl96149819%_
                             _%$%e96159822%_
                             _%$%hd96169826%_
                             _%$%tl96179829%_
                             _%$%e96189832%_
                             _%$%hd96199836%_
                             _%$%tl96209839%_
                             _%__splice2182721828%_
                             _%$%target96219842%_
                             _%$%tl96239845%_)
                      (letrec ((_%$%loop96249848%_
                                (lambda (_%$%hd96229852%_ _%$%body96289855%_)
                                  (if (gx#stx-pair? _%$%hd96229852%_)
                                      (let ((_%$%e96259857%_
                                             (gx#syntax-e _%$%hd96229852%_)))
                                        (let ((_%$%lp-tl96279864%_
                                               (##cdr _%$%e96259857%_))
                                              (_%$%lp-hd96269861%_
                                               (##car _%$%e96259857%_)))
                                          (let ((__tmp23956
                                                 (cons _%$%lp-hd96269861%_
                                                       _%$%body96289855%_)))
                                            (declare (not safe))
                                            (_%$%loop96249848%_
                                             _%$%lp-tl96279864%_
                                             __tmp23956))))
                                      (let ((_%$%body96299867%_
                                             (reverse _%$%body96289855%_)))
                                        (let ((_%$%g96099870%_
                                               _%$%body96299867%_)
                                              (_%$%g96109872%_
                                               _%$%tl96209839%_)
                                              (_%$%g96119873%_
                                               _%$%hd96199836%_))
                                          (if (gx#identifier? _%$%g96119873%_)
                                              (_%__kont2182521826%_
                                               _%$%g96099870%_
                                               _%$%g96109872%_
                                               _%$%g96119873%_)
                                              (_%__match2194721948%_
                                               _%$%e96129812%_
                                               _%$%hd96139816%_
                                               _%$%tl96149819%_
                                               _%$%e96159822%_
                                               _%$%hd96169826%_
                                               _%$%tl96179829%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop96249848%_ _%$%target96219842%_ '())))))
                   (_%__match2192721928%_
                    (lambda (_%$%e96129812%_
                             _%$%hd96139816%_
                             _%$%tl96149819%_
                             _%$%e96159822%_
                             _%$%hd96169826%_
                             _%$%tl96179829%_
                             _%$%e96189832%_
                             _%$%hd96199836%_
                             _%$%tl96209839%_)
                      (if (gx#stx-pair/null? _%$%tl96179829%_)
                          (let ((_%__splice2182721828%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl96179829%_
                                  '0)))
                            (let ((_%$%tl96239845%_
                                   (##vector-ref _%__splice2182721828%_ '1))
                                  (_%$%target96219842%_
                                   (##vector-ref _%__splice2182721828%_ '0)))
                              (if (gx#stx-null? _%$%tl96239845%_)
                                  (_%__match2193521936%_
                                   _%$%e96129812%_
                                   _%$%hd96139816%_
                                   _%$%tl96149819%_
                                   _%$%e96159822%_
                                   _%$%hd96169826%_
                                   _%$%tl96179829%_
                                   _%$%e96189832%_
                                   _%$%hd96199836%_
                                   _%$%tl96209839%_
                                   _%__splice2182721828%_
                                   _%$%target96219842%_
                                   _%$%tl96239845%_)
                                  (_%__match2194721948%_
                                   _%$%e96129812%_
                                   _%$%hd96139816%_
                                   _%$%tl96149819%_
                                   _%$%e96159822%_
                                   _%$%hd96169826%_
                                   _%$%tl96179829%_))))
                          (_%__match2194721948%_
                           _%$%e96129812%_
                           _%$%hd96139816%_
                           _%$%tl96149819%_
                           _%$%e96159822%_
                           _%$%hd96169826%_
                           _%$%tl96179829%_))))
                   (_%__match2190921910%_
                    (lambda (_%$%e95849908%_
                             _%$%hd95859912%_
                             _%$%tl95869915%_
                             _%$%e95879918%_
                             _%$%hd95889922%_
                             _%$%tl95899925%_
                             _%$%e95909928%_
                             _%$%hd95919932%_
                             _%$%tl95929935%_
                             _%$%e95939938%_
                             _%$%hd95949942%_
                             _%$%tl95959945%_
                             _%$%e95969948%_
                             _%$%e95979952%_
                             _%$%hd95989956%_
                             _%$%tl95999959%_
                             _%__splice2182321824%_
                             _%$%target96009962%_
                             _%$%tl96029965%_)
                      (letrec ((_%$%loop96039968%_
                                (lambda (_%$%hd96019972%_ _%$%body96079975%_)
                                  (if (gx#stx-pair? _%$%hd96019972%_)
                                      (let ((_%$%e96049977%_
                                             (gx#syntax-e _%$%hd96019972%_)))
                                        (let ((_%$%lp-tl96069984%_
                                               (##cdr _%$%e96049977%_))
                                              (_%$%lp-hd96059981%_
                                               (##car _%$%e96049977%_)))
                                          (let ((__tmp23957
                                                 (cons _%$%lp-hd96059981%_
                                                       _%$%body96079975%_)))
                                            (declare (not safe))
                                            (_%$%loop96039968%_
                                             _%$%lp-tl96069984%_
                                             __tmp23957))))
                                      (let ((_%$%body96089987%_
                                             (reverse _%$%body96079975%_)))
                                        (let ((_%$%g95809990%_
                                               _%$%body96089987%_)
                                              (_%$%g95819992%_
                                               _%$%hd95989956%_)
                                              (_%$%g95829993%_
                                               _%$%tl95929935%_)
                                              (_%$%g95839994%_
                                               _%$%hd95919932%_))
                                          (if (and (gx#identifier?
                                                    _%$%g95839994%_)
                                                   (gx#identifier?
                                                    _%$%g95819992%_))
                                              (_%__kont2182121822%_
                                               _%$%g95809990%_
                                               _%$%g95819992%_
                                               _%$%g95829993%_
                                               _%$%g95839994%_)
                                              (_%__match2192721928%_
                                               _%$%e95849908%_
                                               _%$%hd95859912%_
                                               _%$%tl95869915%_
                                               _%$%e95879918%_
                                               _%$%hd95889922%_
                                               _%$%tl95899925%_
                                               _%$%e95909928%_
                                               _%$%hd95919932%_
                                               _%$%tl95929935%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop96039968%_ _%$%target96009962%_ '())))))
                   (_%__match2188321884%_
                    (lambda (_%$%e95849908%_
                             _%$%hd95859912%_
                             _%$%tl95869915%_
                             _%$%e95879918%_
                             _%$%hd95889922%_
                             _%$%tl95899925%_
                             _%$%e95909928%_
                             _%$%hd95919932%_
                             _%$%tl95929935%_)
                      (if (gx#stx-pair? _%$%tl95899925%_)
                          (let ((_%$%e95939938%_
                                 (gx#syntax-e _%$%tl95899925%_)))
                            (let ((_%$%tl95959945%_ (##cdr _%$%e95939938%_))
                                  (_%$%hd95949942%_ (##car _%$%e95939938%_)))
                              (if (gx#stx-datum? _%$%hd95949942%_)
                                  (let ((_%$%e95969948%_
                                         (gx#stx-e _%$%hd95949942%_)))
                                    (if (equal? _%$%e95969948%_ 'macro:)
                                        (if (gx#stx-pair? _%$%tl95959945%_)
                                            (let ((_%$%e95979952%_
                                                   (gx#syntax-e
                                                    _%$%tl95959945%_)))
                                              (let ((_%$%tl95999959%_
                                                     (##cdr _%$%e95979952%_))
                                                    (_%$%hd95989956%_
                                                     (##car _%$%e95979952%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl95999959%_)
                                                    (let ((_%__splice2182321824%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl95999959%_
                                                            '0)))
                                                      (let ((_%$%tl96029965%_
                                                             (##vector-ref
                                                              _%__splice2182321824%_
                                                              '1))
                                                            (_%$%target96009962%_
                                                             (##vector-ref
                                                              _%__splice2182321824%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl96029965%_)
                                                            (_%__match2190921910%_
                                                             _%$%e95849908%_
                                                             _%$%hd95859912%_
                                                             _%$%tl95869915%_
                                                             _%$%e95879918%_
                                                             _%$%hd95889922%_
                                                             _%$%tl95899925%_
                                                             _%$%e95909928%_
                                                             _%$%hd95919932%_
                                                             _%$%tl95929935%_
                                                             _%$%e95939938%_
                                                             _%$%hd95949942%_
                                                             _%$%tl95959945%_
                                                             _%$%e95969948%_
                                                             _%$%e95979952%_
                                                             _%$%hd95989956%_
                                                             _%$%tl95999959%_
                                                             _%__splice2182321824%_
                                                             _%$%target96009962%_
                                                             _%$%tl96029965%_)
                                                            (_%__match2192721928%_
                                                             _%$%e95849908%_
                                                             _%$%hd95859912%_
                                                             _%$%tl95869915%_
                                                             _%$%e95879918%_
                                                             _%$%hd95889922%_
                                                             _%$%tl95899925%_
                                                             _%$%e95909928%_
                                                             _%$%hd95919932%_
                                                             _%$%tl95929935%_))))
                                                    (_%__match2192721928%_
                                                     _%$%e95849908%_
                                                     _%$%hd95859912%_
                                                     _%$%tl95869915%_
                                                     _%$%e95879918%_
                                                     _%$%hd95889922%_
                                                     _%$%tl95899925%_
                                                     _%$%e95909928%_
                                                     _%$%hd95919932%_
                                                     _%$%tl95929935%_))))
                                            (_%__match2192721928%_
                                             _%$%e95849908%_
                                             _%$%hd95859912%_
                                             _%$%tl95869915%_
                                             _%$%e95879918%_
                                             _%$%hd95889922%_
                                             _%$%tl95899925%_
                                             _%$%e95909928%_
                                             _%$%hd95919932%_
                                             _%$%tl95929935%_))
                                        (_%__match2192721928%_
                                         _%$%e95849908%_
                                         _%$%hd95859912%_
                                         _%$%tl95869915%_
                                         _%$%e95879918%_
                                         _%$%hd95889922%_
                                         _%$%tl95899925%_
                                         _%$%e95909928%_
                                         _%$%hd95919932%_
                                         _%$%tl95929935%_)))
                                  (_%__match2192721928%_
                                   _%$%e95849908%_
                                   _%$%hd95859912%_
                                   _%$%tl95869915%_
                                   _%$%e95879918%_
                                   _%$%hd95889922%_
                                   _%$%tl95899925%_
                                   _%$%e95909928%_
                                   _%$%hd95919932%_
                                   _%$%tl95929935%_))))
                          (_%__match2192721928%_
                           _%$%e95849908%_
                           _%$%hd95859912%_
                           _%$%tl95869915%_
                           _%$%e95879918%_
                           _%$%hd95889922%_
                           _%$%tl95899925%_
                           _%$%e95909928%_
                           _%$%hd95919932%_
                           _%$%tl95929935%_))))
                   (_%__match2186521866%_
                    (lambda (_%$%e955910035%_
                             _%$%hd956010039%_
                             _%$%tl956110042%_
                             _%$%e956210045%_
                             _%$%hd956310049%_
                             _%$%tl956410052%_
                             _%$%e956510055%_
                             _%$%hd956610059%_
                             _%$%tl956710062%_
                             _%$%e956810065%_
                             _%$%hd956910069%_
                             _%$%tl957010072%_
                             _%__splice2181921820%_
                             _%$%target957110075%_
                             _%$%tl957310078%_)
                      (letrec ((_%$%loop957410081%_
                                (lambda (_%$%hd957210085%_ _%$%body957810088%_)
                                  (if (gx#stx-pair? _%$%hd957210085%_)
                                      (let ((_%$%e957510090%_
                                             (gx#syntax-e _%$%hd957210085%_)))
                                        (let ((_%$%lp-tl957710097%_
                                               (##cdr _%$%e957510090%_))
                                              (_%$%lp-hd957610094%_
                                               (##car _%$%e957510090%_)))
                                          (let ((__tmp23958
                                                 (cons _%$%lp-hd957610094%_
                                                       _%$%body957810088%_)))
                                            (declare (not safe))
                                            (_%$%loop957410081%_
                                             _%$%lp-tl957710097%_
                                             __tmp23958))))
                                      (let ((_%$%body957910100%_
                                             (reverse _%$%body957810088%_)))
                                        (_%__kont2181721818%_
                                         _%$%body957910100%_
                                         _%$%tl956710062%_
                                         _%$%tl957010072%_
                                         _%$%hd956910069%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop957410081%_ _%$%target957110075%_ '()))))))
              (if (gx#stx-pair? _%__stx2181421816%_)
                  (let ((_%$%e955910035%_ (gx#syntax-e _%__stx2181421816%_)))
                    (let ((_%$%tl956110042%_ (##cdr _%$%e955910035%_))
                          (_%$%hd956010039%_ (##car _%$%e955910035%_)))
                      (if (gx#stx-pair? _%$%tl956110042%_)
                          (let ((_%$%e956210045%_
                                 (gx#syntax-e _%$%tl956110042%_)))
                            (let ((_%$%tl956410052%_ (##cdr _%$%e956210045%_))
                                  (_%$%hd956310049%_ (##car _%$%e956210045%_)))
                              (if (gx#stx-pair? _%$%hd956310049%_)
                                  (let ((_%$%e956510055%_
                                         (gx#syntax-e _%$%hd956310049%_)))
                                    (let ((_%$%tl956710062%_
                                           (##cdr _%$%e956510055%_))
                                          (_%$%hd956610059%_
                                           (##car _%$%e956510055%_)))
                                      (if (gx#stx-pair? _%$%hd956610059%_)
                                          (let ((_%$%e956810065%_
                                                 (gx#syntax-e
                                                  _%$%hd956610059%_)))
                                            (let ((_%$%tl957010072%_
                                                   (##cdr _%$%e956810065%_))
                                                  (_%$%hd956910069%_
                                                   (##car _%$%e956810065%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%tl956410052%_)
                                                  (let ((_%__splice2181921820%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%tl956410052%_
                                                          '0)))
                                                    (let ((_%$%tl957310078%_
                                                           (##vector-ref
                                                            _%__splice2181921820%_
                                                            '1))
                                                          (_%$%target957110075%_
                                                           (##vector-ref
                                                            _%__splice2181921820%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl957310078%_)
                                                          (_%__match2186521866%_
                                                           _%$%e955910035%_
                                                           _%$%hd956010039%_
                                                           _%$%tl956110042%_
                                                           _%$%e956210045%_
                                                           _%$%hd956310049%_
                                                           _%$%tl956410052%_
                                                           _%$%e956510055%_
                                                           _%$%hd956610059%_
                                                           _%$%tl956710062%_
                                                           _%$%e956810065%_
                                                           _%$%hd956910069%_
                                                           _%$%tl957010072%_
                                                           _%__splice2181921820%_
                                                           _%$%target957110075%_
                                                           _%$%tl957310078%_)
                                                          (_%__match2188321884%_
                                                           _%$%e955910035%_
                                                           _%$%hd956010039%_
                                                           _%$%tl956110042%_
                                                           _%$%e956210045%_
                                                           _%$%hd956310049%_
                                                           _%$%tl956410052%_
                                                           _%$%e956510055%_
                                                           _%$%hd956610059%_
                                                           _%$%tl956710062%_))))
                                                  (_%__match2188321884%_
                                                   _%$%e955910035%_
                                                   _%$%hd956010039%_
                                                   _%$%tl956110042%_
                                                   _%$%e956210045%_
                                                   _%$%hd956310049%_
                                                   _%$%tl956410052%_
                                                   _%$%e956510055%_
                                                   _%$%hd956610059%_
                                                   _%$%tl956710062%_))))
                                          (_%__match2188321884%_
                                           _%$%e955910035%_
                                           _%$%hd956010039%_
                                           _%$%tl956110042%_
                                           _%$%e956210045%_
                                           _%$%hd956310049%_
                                           _%$%tl956410052%_
                                           _%$%e956510055%_
                                           _%$%hd956610059%_
                                           _%$%tl956710062%_))))
                                  (_%__match2194721948%_
                                   _%$%e955910035%_
                                   _%$%hd956010039%_
                                   _%$%tl956110042%_
                                   _%$%e956210045%_
                                   _%$%hd956310049%_
                                   _%$%tl956410052%_))))
                          (let () (declare (not safe)) (_%$%g95539665%_)))))
                  (let () (declare (not safe)) (_%$%g95539665%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#def*|
      (lambda (_%$stx10145%_)
        (let* ((_%$%g1014910173%_
                (lambda (_%$%g1015010169%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1015010169%_)))
               (_%$%g1014810256%_
                (lambda (_%$%g1015010177%_)
                  (if (gx#stx-pair? _%$%g1015010177%_)
                      (let ((_%$%e1015310180%_
                             (gx#syntax-e _%$%g1015010177%_)))
                        (let ((_%$%hd1015410184%_ (##car _%$%e1015310180%_))
                              (_%$%tl1015510187%_ (##cdr _%$%e1015310180%_)))
                          (if (gx#stx-pair? _%$%tl1015510187%_)
                              (let ((_%$%e1015610190%_
                                     (gx#syntax-e _%$%tl1015510187%_)))
                                (let ((_%$%hd1015710194%_
                                       (##car _%$%e1015610190%_))
                                      (_%$%tl1015810197%_
                                       (##cdr _%$%e1015610190%_)))
                                  (if (gx#stx-pair/null? _%$%tl1015810197%_)
                                      (let ((_g23959_
                                             (gx#syntax-split-splice
                                              _%$%tl1015810197%_
                                              '0)))
                                        (begin
                                          (let ((_g23960_
                                                 (if (##values? _g23959_)
                                                     (##values-length _g23959_)
                                                     1)))
                                            (if (not (##fx= _g23960_ 2))
                                                (error "Context expects 2 values"
                                                       _g23960_)))
                                          (let ((_%$%target1015910200%_
                                                 (##values-ref _g23959_ 0))
                                                (_%$%tl1016110203%_
                                                 (##values-ref _g23959_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1016110203%_)
                                                (letrec ((_%$%loop1016210206%_
                                                          (lambda (_%$%hd1016010210%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clauses1016610213%_)
                    (if (gx#stx-pair? _%$%hd1016010210%_)
                        (let ((_%$%e1016310215%_
                               (gx#syntax-e _%$%hd1016010210%_)))
                          (let ((_%$%lp-hd1016410219%_
                                 (##car _%$%e1016310215%_))
                                (_%$%lp-tl1016510222%_
                                 (##cdr _%$%e1016310215%_)))
                            (let ((__tmp23961
                                   (cons _%$%lp-hd1016410219%_
                                         _%$%clauses1016610213%_)))
                              (declare (not safe))
                              (_%$%loop1016210206%_
                               _%$%lp-tl1016510222%_
                               __tmp23961))))
                        (let ((_%$%clauses1016710225%_
                               (reverse _%$%clauses1016610213%_)))
                          (if (gx#identifier? _%$%hd1015710194%_)
                              (cons (gx#datum->syntax '#f 'define-values)
                                    (cons (cons _%$%hd1015710194%_ '())
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'case-lambda)
                                                      (foldr (lambda (_%$%g1024710250%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g1024810253%_)
                       (cons _%$%g1024710250%_ _%$%g1024810253%_))
                     '()
                     _%$%clauses1016710225%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))
                              (let ()
                                (declare (not safe))
                                (_%$%g1014910173%_ _%$%g1015010177%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1016210206%_
                                                     _%$%target1015910200%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1014910173%_
                                                   _%$%g1015010177%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1014910173%_
                                         _%$%g1015010177%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1014910173%_ _%$%g1015010177%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1014910173%_ _%$%g1015010177%_))))))
          (declare (not safe))
          (_%$%g1014810256%_ _%$stx10145%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#defvalues|
      (lambda (_%$stx10261%_)
        (let* ((_%$%g1026510283%_
                (lambda (_%$%g1026610279%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1026610279%_)))
               (_%$%g1026410338%_
                (lambda (_%$%g1026610287%_)
                  (if (gx#stx-pair? _%$%g1026610287%_)
                      (let ((_%$%e1026910290%_
                             (gx#syntax-e _%$%g1026610287%_)))
                        (let ((_%$%hd1027010294%_ (##car _%$%e1026910290%_))
                              (_%$%tl1027110297%_ (##cdr _%$%e1026910290%_)))
                          (if (gx#stx-pair? _%$%tl1027110297%_)
                              (let ((_%$%e1027210300%_
                                     (gx#syntax-e _%$%tl1027110297%_)))
                                (let ((_%$%hd1027310304%_
                                       (##car _%$%e1027210300%_))
                                      (_%$%tl1027410307%_
                                       (##cdr _%$%e1027210300%_)))
                                  (if (gx#stx-pair? _%$%tl1027410307%_)
                                      (let ((_%$%e1027510310%_
                                             (gx#syntax-e _%$%tl1027410307%_)))
                                        (let ((_%$%hd1027610314%_
                                               (##car _%$%e1027510310%_))
                                              (_%$%tl1027710317%_
                                               (##cdr _%$%e1027510310%_)))
                                          (if (gx#stx-null? _%$%tl1027710317%_)
                                              (if (gx#identifier-list?
                                                   _%$%hd1027310304%_)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'define-values)
                                                        (cons _%$%hd1027310304%_
                                                              (cons _%$%hd1027610314%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1026510283%_
                                                     _%$%g1026610287%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1026510283%_
                                                 _%$%g1026610287%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1026510283%_
                                         _%$%g1026610287%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1026510283%_ _%$%g1026610287%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1026510283%_ _%$%g1026610287%_))))))
          (declare (not safe))
          (_%$%g1026410338%_ _%$stx10261%_))))
    (define |gerbil/core/sugar~Sugar-2[1]#target-fixnum?|
      (lambda (_%x10353%_)
        (if (or (eq? (gx#current-compilation-target) 'js)
                (gx#current-portable-fixnums?))
            (gx#portable-fixnum? _%x10353%_)
            (fixnum? _%x10353%_))))
    (define |gerbil/core/sugar~Sugar-2[1]#case-eq-datum?|
      (lambda (_%x10342%_)
        (let ((_%$e10345%_ (symbol? _%x10342%_)))
          (if _%$e10345%_
              _%$e10345%_
              (let ((_%$e10349%_ (keyword? _%x10342%_)))
                (if _%$e10349%_
                    _%$e10349%_
                    (if (number? _%x10342%_)
                        (|gerbil/core/sugar~Sugar-2[1]#target-fixnum?|
                         _%x10342%_)
                        (immediate? _%x10342%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#case|
      (lambda (_%$stx10360%_)
        (let* ((_%$%g1036410388%_
                (lambda (_%$%g1036510384%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1036510384%_)))
               (_%$%g1036310471%_
                (lambda (_%$%g1036510392%_)
                  (if (gx#stx-pair? _%$%g1036510392%_)
                      (let ((_%$%e1036810395%_
                             (gx#syntax-e _%$%g1036510392%_)))
                        (let ((_%$%hd1036910399%_ (##car _%$%e1036810395%_))
                              (_%$%tl1037010402%_ (##cdr _%$%e1036810395%_)))
                          (if (gx#stx-pair? _%$%tl1037010402%_)
                              (let ((_%$%e1037110405%_
                                     (gx#syntax-e _%$%tl1037010402%_)))
                                (let ((_%$%hd1037210409%_
                                       (##car _%$%e1037110405%_))
                                      (_%$%tl1037310412%_
                                       (##cdr _%$%e1037110405%_)))
                                  (if (gx#stx-pair/null? _%$%tl1037310412%_)
                                      (let ((_g23962_
                                             (gx#syntax-split-splice
                                              _%$%tl1037310412%_
                                              '0)))
                                        (begin
                                          (let ((_g23963_
                                                 (if (##values? _g23962_)
                                                     (##values-length _g23962_)
                                                     1)))
                                            (if (not (##fx= _g23963_ 2))
                                                (error "Context expects 2 values"
                                                       _g23963_)))
                                          (let ((_%$%target1037410415%_
                                                 (##values-ref _g23962_ 0))
                                                (_%$%tl1037610418%_
                                                 (##values-ref _g23962_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1037610418%_)
                                                (letrec ((_%$%loop1037710421%_
                                                          (lambda (_%$%hd1037510425%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause1038110428%_)
                    (if (gx#stx-pair? _%$%hd1037510425%_)
                        (let ((_%$%e1037810430%_
                               (gx#syntax-e _%$%hd1037510425%_)))
                          (let ((_%$%lp-hd1037910434%_
                                 (##car _%$%e1037810430%_))
                                (_%$%lp-tl1038010437%_
                                 (##cdr _%$%e1037810430%_)))
                            (let ((__tmp23964
                                   (cons _%$%lp-hd1037910434%_
                                         _%$%clause1038110428%_)))
                              (declare (not safe))
                              (_%$%loop1037710421%_
                               _%$%lp-tl1038010437%_
                               __tmp23964))))
                        (let ((_%$%clause1038210440%_
                               (reverse _%$%clause1038110428%_)))
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (cons (gx#datum->syntax '#f '$e)
                                            (cons _%$%hd1037210409%_ '()))
                                      (cons (cons (gx#datum->syntax '#f '~case)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         '$e)
                                                        (foldr (lambda (_%$%g1046210465%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g1046310468%_)
                         (cons _%$%g1046210465%_ _%$%g1046310468%_))
                       '()
                       _%$%clause1038210440%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1037710421%_
                                                     _%$%target1037410415%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1036410388%_
                                                   _%$%g1036510392%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1036410388%_
                                         _%$%g1036510392%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1036410388%_ _%$%g1036510392%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1036410388%_ _%$%g1036510392%_))))))
          (declare (not safe))
          (_%$%g1036310471%_ _%$stx10360%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case|
      (lambda (_%stx10476%_)
        (letrec ((_%parse-clauses10479%_
                  (lambda (_%e12924%_ _%clauses12926%_)
                    (let _%lp12928%_ ((_%rest12931%_ _%clauses12926%_)
                                      (_%datums12933%_ '())
                                      (_%dispatch12934%_ '())
                                      (_%default12935%_ '#f))
                      (let* ((_%__stx2209222094%_ _%rest12931%_)
                             (_%$%g1293812950%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2209222094%_))))
                        (let ((_%__kont2209522096%_
                               (lambda (_%$%g1294012982%_ _%$%g1294112984%_)
                                 (let* ((_%__stx2199621998%_ _%$%g1294112984%_)
                                        (_%$%g1300213075%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2199621998%_))))
                                   (let ((_%__kont2199922000%_
                                          (lambda (_%$%g1300413432%_)
                                            (if (gx#stx-null?
                                                 _%$%g1294012982%_)
                                                (let* ((_%$%g1344713455%_
                                                        (lambda (_%$%g1344813451%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g1344813451%_)))
                                                       (_%$%g1344613474%_
                                                        (lambda (_%$%g1344813459%_)
                                                          (let ((__tmp23965
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g1300413432%_
                               (cons _%$%g1344813459%_ '()))))
                    (declare (not safe))
                    (_%lp12928%_
                     '()
                     _%datums12933%_
                     _%dispatch12934%_
                     __tmp23965)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g1344613474%_
                                                   _%e12924%_))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Misplaced else clause"
                                                 _%stx10476%_
                                                 _%$%g1294112984%_))))
                                         (_%__kont2200122002%_
                                          (lambda (_%$%g1301413372%_)
                                            (if (gx#stx-null?
                                                 _%$%g1294012982%_)
                                                (let ((__tmp23966
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              'begin)
                                                             (foldr (lambda (_%$%g1338613389%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g1338713392%_)
                              (cons _%$%g1338613389%_ _%$%g1338713392%_))
                            '()
                            _%$%g1301413372%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%lp12928%_
                                                   '()
                                                   _%datums12933%_
                                                   _%dispatch12934%_
                                                   __tmp23966))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Misplaced else clause"
                                                 _%stx10476%_
                                                 _%$%g1294112984%_))))
                                         (_%__kont2200522006%_
                                          (lambda (_%$%g1302713259%_
                                                   _%$%g1302813261%_)
                                            (if (null? (foldr (lambda (_%$%g1327913282%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1328013285%_)
                        (cons _%$%g1327913282%_ _%$%g1328013285%_))
                      '()
                      _%$%g1302813261%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp12928%_
                                                   _%$%g1294012982%_
                                                   _%datums12933%_
                                                   _%dispatch12934%_
                                                   _%default12935%_))
                                                (let* ((_%$%g1328813296%_
                                                        (lambda (_%$%g1328913292%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g1328913292%_)))
                                                       (_%$%g1328713323%_
                                                        (lambda (_%$%g1328913300%_)
                                                          (let ((__tmp23968
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (map gx#stx-e
                                    (foldr (lambda (_%$%g1331413317%_
                                                    _%$%g1331513320%_)
                                             (cons _%$%g1331413317%_
                                                   _%$%g1331513320%_))
                                           '()
                                           _%$%g1302813261%_))
                               _%datums12933%_))
                        (__tmp23967
                         (cons (cons _%$%g1302713259%_
                                     (cons _%$%g1328913300%_ '()))
                               _%dispatch12934%_)))
                    (declare (not safe))
                    (_%lp12928%_
                     _%$%g1294012982%_
                     __tmp23968
                     __tmp23967
                     _%default12935%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g1328713323%_
                                                   _%e12924%_)))))
                                         (_%__kont2200922010%_
                                          (lambda (_%$%g1304713148%_
                                                   _%$%g1304813150%_)
                                            (if (null? (foldr (lambda (_%$%g1316913172%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1317013175%_)
                        (cons _%$%g1316913172%_ _%$%g1317013175%_))
                      '()
                      _%$%g1304813150%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp12928%_
                                                   _%$%g1294012982%_
                                                   _%datums12933%_
                                                   _%dispatch12934%_
                                                   _%default12935%_))
                                                (let ((__tmp23970
                                                       (cons (map gx#stx-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (foldr (lambda (_%$%g1317713180%_ _%$%g1317813183%_)
                                   (cons _%$%g1317713180%_ _%$%g1317813183%_))
                                 '()
                                 _%$%g1304813150%_))
                     _%datums12933%_))
              (__tmp23969
               (cons (cons (gx#datum->syntax '#f 'begin)
                           (foldr (lambda (_%$%g1318513188%_ _%$%g1318613191%_)
                                    (cons _%$%g1318513188%_ _%$%g1318613191%_))
                                  '()
                                  _%$%g1304713148%_))
                     _%dispatch12934%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%lp12928%_
                                                   _%$%g1294012982%_
                                                   __tmp23970
                                                   __tmp23969
                                                   _%default12935%_))))))
                                     (let* ((_%__match2208922090%_
                                             (lambda (_%$%e1304913082%_
                                                      _%$%hd1305013086%_
                                                      _%$%tl1305113089%_
                                                      _%__splice2201122012%_
                                                      _%$%target1305213092%_
                                                      _%$%tl1305413095%_)
                                               (letrec ((_%$%loop1305513098%_
                                                         (lambda (_%$%hd1305313102%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%datum1305913105%_)
                   (if (gx#stx-pair? _%$%hd1305313102%_)
                       (let ((_%$%e1305613107%_
                              (gx#syntax-e _%$%hd1305313102%_)))
                         (let ((_%$%lp-tl1305813114%_
                                (##cdr _%$%e1305613107%_))
                               (_%$%lp-hd1305713111%_
                                (##car _%$%e1305613107%_)))
                           (let ((__tmp23971
                                  (cons _%$%lp-hd1305713111%_
                                        _%$%datum1305913105%_)))
                             (declare (not safe))
                             (_%$%loop1305513098%_
                              _%$%lp-tl1305813114%_
                              __tmp23971))))
                       (let ((_%$%datum1306013117%_
                              (reverse _%$%datum1305913105%_)))
                         (if (gx#stx-pair/null? _%$%tl1305113089%_)
                             (let ((_%__splice2201322014%_
                                    (gx#syntax-split-splice->vector
                                     _%$%tl1305113089%_
                                     '0)))
                               (let ((_%$%tl1306313123%_
                                      (##vector-ref _%__splice2201322014%_ '1))
                                     (_%$%target1306113120%_
                                      (##vector-ref
                                       _%__splice2201322014%_
                                       '0)))
                                 (if (gx#stx-null? _%$%tl1306313123%_)
                                     (letrec ((_%$%loop1306413126%_
                                               (lambda (_%$%hd1306213130%_
                                                        _%$%body1306813133%_)
                                                 (if (gx#stx-pair?
                                                      _%$%hd1306213130%_)
                                                     (let ((_%$%e1306513135%_
                                                            (gx#syntax-e
                                                             _%$%hd1306213130%_)))
                                                       (let ((_%$%lp-tl1306713142%_
                                                              (##cdr _%$%e1306513135%_))
                                                             (_%$%lp-hd1306613139%_
                                                              (##car _%$%e1306513135%_)))
                                                         (let ((__tmp23972
                                                                (cons _%$%lp-hd1306613139%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%body1306813133%_)))
                   (declare (not safe))
                   (_%$%loop1306413126%_ _%$%lp-tl1306713142%_ __tmp23972))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%body1306913145%_
                                                            (reverse _%$%body1306813133%_)))
                                                       (_%__kont2200922010%_
                                                        _%$%body1306913145%_
                                                        _%$%datum1306013117%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop1306413126%_
                                          _%$%target1306113120%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1300213075%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g1300213075%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1305513098%_
                                                    _%$%target1305213092%_
                                                    '())))))
                                            (_%__match2207522076%_
                                             (lambda (_%$%e1302913201%_
                                                      _%$%hd1303013205%_
                                                      _%$%tl1303113208%_
                                                      _%__splice2200722008%_
                                                      _%$%target1303213211%_
                                                      _%$%tl1303413214%_)
                                               (letrec ((_%$%loop1303513217%_
                                                         (lambda (_%$%hd1303313221%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%datum1303913224%_)
                   (if (gx#stx-pair? _%$%hd1303313221%_)
                       (let ((_%$%e1303613226%_
                              (gx#syntax-e _%$%hd1303313221%_)))
                         (let ((_%$%lp-tl1303813233%_
                                (##cdr _%$%e1303613226%_))
                               (_%$%lp-hd1303713230%_
                                (##car _%$%e1303613226%_)))
                           (let ((__tmp23973
                                  (cons _%$%lp-hd1303713230%_
                                        _%$%datum1303913224%_)))
                             (declare (not safe))
                             (_%$%loop1303513217%_
                              _%$%lp-tl1303813233%_
                              __tmp23973))))
                       (let ((_%$%datum1304013236%_
                              (reverse _%$%datum1303913224%_)))
                         (if (gx#stx-pair? _%$%tl1303113208%_)
                             (let ((_%$%e1304113239%_
                                    (gx#syntax-e _%$%tl1303113208%_)))
                               (let ((_%$%tl1304313246%_
                                      (##cdr _%$%e1304113239%_))
                                     (_%$%hd1304213243%_
                                      (##car _%$%e1304113239%_)))
                                 (if (gx#identifier? _%$%hd1304213243%_)
                                     (if (gx#free-identifier=?
                                          |gerbil/core/sugar~Sugar-2[1]#_g23974_|
                                          _%$%hd1304213243%_)
                                         (if (gx#stx-pair? _%$%tl1304313246%_)
                                             (let ((_%$%e1304413249%_
                                                    (gx#syntax-e
                                                     _%$%tl1304313246%_)))
                                               (let ((_%$%tl1304613256%_
                                                      (##cdr _%$%e1304413249%_))
                                                     (_%$%hd1304513253%_
                                                      (##car _%$%e1304413249%_)))
                                                 (if (gx#stx-null?
                                                      _%$%tl1304613256%_)
                                                     (_%__kont2200522006%_
                                                      _%$%hd1304513253%_
                                                      _%$%datum1304013236%_)
                                                     (_%__match2208922090%_
                                                      _%$%e1302913201%_
                                                      _%$%hd1303013205%_
                                                      _%$%tl1303113208%_
                                                      _%__splice2200722008%_
                                                      _%$%target1303213211%_
                                                      _%$%tl1303413214%_))))
                                             (_%__match2208922090%_
                                              _%$%e1302913201%_
                                              _%$%hd1303013205%_
                                              _%$%tl1303113208%_
                                              _%__splice2200722008%_
                                              _%$%target1303213211%_
                                              _%$%tl1303413214%_))
                                         (_%__match2208922090%_
                                          _%$%e1302913201%_
                                          _%$%hd1303013205%_
                                          _%$%tl1303113208%_
                                          _%__splice2200722008%_
                                          _%$%target1303213211%_
                                          _%$%tl1303413214%_))
                                     (_%__match2208922090%_
                                      _%$%e1302913201%_
                                      _%$%hd1303013205%_
                                      _%$%tl1303113208%_
                                      _%__splice2200722008%_
                                      _%$%target1303213211%_
                                      _%$%tl1303413214%_))))
                             (_%__match2208922090%_
                              _%$%e1302913201%_
                              _%$%hd1303013205%_
                              _%$%tl1303113208%_
                              _%__splice2200722008%_
                              _%$%target1303213211%_
                              _%$%tl1303413214%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1303513217%_
                                                    _%$%target1303213211%_
                                                    '())))))
                                            (_%__match2206722068%_
                                             (lambda (_%$%e1302913201%_
                                                      _%$%hd1303013205%_
                                                      _%$%tl1303113208%_)
                                               (if (gx#stx-pair/null?
                                                    _%$%hd1303013205%_)
                                                   (let ((_%__splice2200722008%_
                                                          (gx#syntax-split-splice->vector
                                                           _%$%hd1303013205%_
                                                           '0)))
                                                     (let ((_%$%tl1303413214%_
                                                            (##vector-ref
                                                             _%__splice2200722008%_
                                                             '1))
                                                           (_%$%target1303213211%_
                                                            (##vector-ref
                                                             _%__splice2200722008%_
                                                             '0)))
                                                       (if (gx#stx-null?
                                                            _%$%tl1303413214%_)
                                                           (_%__match2207522076%_
                                                            _%$%e1302913201%_
                                                            _%$%hd1303013205%_
                                                            _%$%tl1303113208%_
                                                            _%__splice2200722008%_
                                                            _%$%target1303213211%_
                                                            _%$%tl1303413214%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%g1300213075%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g1300213075%_)))))
                                            (_%__match2206122062%_
                                             (lambda (_%$%e1301513334%_
                                                      _%$%hd1301613338%_
                                                      _%$%tl1301713341%_
                                                      _%__splice2200322004%_
                                                      _%$%target1301813344%_
                                                      _%$%tl1302013347%_)
                                               (letrec ((_%$%loop1302113350%_
                                                         (lambda (_%$%hd1301913354%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%body1302513357%_)
                   (if (gx#stx-pair? _%$%hd1301913354%_)
                       (let ((_%$%e1302213359%_
                              (gx#syntax-e _%$%hd1301913354%_)))
                         (let ((_%$%lp-tl1302413366%_
                                (##cdr _%$%e1302213359%_))
                               (_%$%lp-hd1302313363%_
                                (##car _%$%e1302213359%_)))
                           (let ((__tmp23975
                                  (cons _%$%lp-hd1302313363%_
                                        _%$%body1302513357%_)))
                             (declare (not safe))
                             (_%$%loop1302113350%_
                              _%$%lp-tl1302413366%_
                              __tmp23975))))
                       (let ((_%$%body1302613369%_
                              (reverse _%$%body1302513357%_)))
                         (_%__kont2200122002%_ _%$%body1302613369%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1302113350%_
                                                    _%$%target1301813344%_
                                                    '())))))
                                            (_%__match2205322054%_
                                             (lambda (_%$%e1301513334%_
                                                      _%$%hd1301613338%_
                                                      _%$%tl1301713341%_)
                                               (if (gx#stx-pair/null?
                                                    _%$%tl1301713341%_)
                                                   (let ((_%__splice2200322004%_
                                                          (gx#syntax-split-splice->vector
                                                           _%$%tl1301713341%_
                                                           '0)))
                                                     (let ((_%$%tl1302013347%_
                                                            (##vector-ref
                                                             _%__splice2200322004%_
                                                             '1))
                                                           (_%$%target1301813344%_
                                                            (##vector-ref
                                                             _%__splice2200322004%_
                                                             '0)))
                                                       (if (gx#stx-null?
                                                            _%$%tl1302013347%_)
                                                           (_%__match2206122062%_
                                                            _%$%e1301513334%_
                                                            _%$%hd1301613338%_
                                                            _%$%tl1301713341%_
                                                            _%__splice2200322004%_
                                                            _%$%target1301813344%_
                                                            _%$%tl1302013347%_)
                                                           (_%__match2206722068%_
                                                            _%$%e1301513334%_
                                                            _%$%hd1301613338%_
                                                            _%$%tl1301713341%_))))
                                                   (_%__match2206722068%_
                                                    _%$%e1301513334%_
                                                    _%$%hd1301613338%_
                                                    _%$%tl1301713341%_)))))
                                       (if (gx#stx-pair? _%__stx2199621998%_)
                                           (let ((_%$%e1300513402%_
                                                  (gx#syntax-e
                                                   _%__stx2199621998%_)))
                                             (let ((_%$%tl1300713409%_
                                                    (##cdr _%$%e1300513402%_))
                                                   (_%$%hd1300613406%_
                                                    (##car _%$%e1300513402%_)))
                                               (if (gx#identifier?
                                                    _%$%hd1300613406%_)
                                                   (if (gx#free-identifier=?
                                                        |gerbil/core/sugar~Sugar-2[1]#_g23976_|
                                                        _%$%hd1300613406%_)
                                                       (if (gx#stx-pair?
                                                            _%$%tl1300713409%_)
                                                           (let ((_%$%e1300813412%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl1300713409%_)))
                     (let ((_%$%tl1301013419%_ (##cdr _%$%e1300813412%_))
                           (_%$%hd1300913416%_ (##car _%$%e1300813412%_)))
                       (if (gx#identifier? _%$%hd1300913416%_)
                           (if (gx#free-identifier=?
                                |gerbil/core/sugar~Sugar-2[1]#_g23977_|
                                _%$%hd1300913416%_)
                               (if (gx#stx-pair? _%$%tl1301013419%_)
                                   (let ((_%$%e1301113422%_
                                          (gx#syntax-e _%$%tl1301013419%_)))
                                     (let ((_%$%tl1301313429%_
                                            (##cdr _%$%e1301113422%_))
                                           (_%$%hd1301213426%_
                                            (##car _%$%e1301113422%_)))
                                       (if (gx#stx-null? _%$%tl1301313429%_)
                                           (_%__kont2199922000%_
                                            _%$%hd1301213426%_)
                                           (_%__match2205322054%_
                                            _%$%e1300513402%_
                                            _%$%hd1300613406%_
                                            _%$%tl1300713409%_))))
                                   (_%__match2205322054%_
                                    _%$%e1300513402%_
                                    _%$%hd1300613406%_
                                    _%$%tl1300713409%_))
                               (_%__match2205322054%_
                                _%$%e1300513402%_
                                _%$%hd1300613406%_
                                _%$%tl1300713409%_))
                           (_%__match2205322054%_
                            _%$%e1300513402%_
                            _%$%hd1300613406%_
                            _%$%tl1300713409%_))))
                   (_%__match2205322054%_
                    _%$%e1300513402%_
                    _%$%hd1300613406%_
                    _%$%tl1300713409%_))
               (_%__match2206722068%_
                _%$%e1300513402%_
                _%$%hd1300613406%_
                _%$%tl1300713409%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__match2206722068%_
                                                    _%$%e1300513402%_
                                                    _%$%hd1300613406%_
                                                    _%$%tl1300713409%_))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g1300213075%_))))))))
                              (_%__kont2209722098%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (_%check-duplicate-datums10481%_
                                    _%datums12933%_))
                                 (values (reverse _%datums12933%_)
                                         (reverse _%dispatch12934%_)
                                         (let ((_%$e12961%_ _%default12935%_))
                                           (if _%$e12961%_
                                               _%$e12961%_
                                               '#!void))))))
                          (let ((_%$%g1293712965%_
                                 (lambda ()
                                   (if (gx#stx-null? _%__stx2209222094%_)
                                       (_%__kont2209722098%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g1293812950%_))))))
                            (if (gx#stx-pair? _%__stx2209222094%_)
                                (let ((_%$%e1294212972%_
                                       (gx#syntax-e _%__stx2209222094%_)))
                                  (let ((_%$%tl1294412979%_
                                         (##cdr _%$%e1294212972%_))
                                        (_%$%hd1294312976%_
                                         (##car _%$%e1294212972%_)))
                                    (_%__kont2209522096%_
                                     _%$%tl1294412979%_
                                     _%$%hd1294312976%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1293712965%_)))))))))
                 (_%check-duplicate-datums10481%_
                  (lambda (_%datums12912%_)
                    (let ((_%ht12915%_ (make-hash-table)))
                      (for-each
                       (lambda (_%lst12918%_)
                         (for-each
                          (lambda (_%datum12921%_)
                            (if (hash-get _%ht12915%_ _%datum12921%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Duplicate datum"
                                 _%stx10476%_
                                 _%datum12921%_)
                                (hash-put! _%ht12915%_ _%datum12921%_ '#t)))
                          _%lst12918%_))
                       _%datums12912%_))))
                 (_%count-datums10482%_
                  (lambda (_%datums12905%_)
                    (foldl (lambda (_%lst12908%_ _%r12910%_)
                             (+ (length _%lst12908%_) _%r12910%_))
                           '0
                           _%datums12905%_)))
                 (_%symbolic-datums?10483%_
                  (lambda (_%datums12899%_)
                    (andmap (lambda (_%lst12902%_)
                              (andmap symbol? _%lst12902%_))
                            _%datums12899%_)))
                 (_%char-datums?10484%_
                  (lambda (_%datums12893%_)
                    (andmap (lambda (_%lst12896%_) (andmap char? _%lst12896%_))
                            _%datums12893%_)))
                 (_%fixnum-datums?10485%_
                  (lambda (_%datums12887%_)
                    (andmap (lambda (_%lst12890%_)
                              (andmap |gerbil/core/sugar~Sugar-2[1]#target-fixnum?|
                                      _%lst12890%_))
                            _%datums12887%_)))
                 (_%eq-datums?10486%_
                  (lambda (_%datums12881%_)
                    (andmap (lambda (_%lst12884%_)
                              (andmap |gerbil/core/sugar~Sugar-2[1]#case-eq-datum?|
                                      _%lst12884%_))
                            _%datums12881%_)))
                 (_%generate-simple-case10487%_
                  (lambda (_%e12647%_
                           _%datums12649%_
                           _%dispatch12650%_
                           _%default12651%_)
                    (let* ((_%$%g1265312661%_
                            (lambda (_%$%g1265412657%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g1265412657%_)))
                           (_%$%g1265212877%_
                            (lambda (_%$%g1265412665%_)
                              (let _%recur12680%_ ((_%datums12683%_
                                                    _%datums12649%_)
                                                   (_%dispatch12685%_
                                                    _%dispatch12650%_))
                                (let* ((_%__stx2211022112%_ _%datums12683%_)
                                       (_%$%g1268812709%_
                                        (lambda ()
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%__stx2211022112%_))))
                                  (let ((_%__kont2211322114%_
                                         (lambda (_%$%g1269012765%_
                                                  _%$%g1269112767%_)
                                           (let* ((_%$%g1278712799%_
                                                   (lambda (_%$%g1278812795%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g1278812795%_)))
                                                  (_%$%g1278612869%_
                                                   (lambda (_%$%g1278812803%_)
                                                     (if (gx#stx-pair?
                                                          _%$%g1278812803%_)
                                                         (let ((_%$%e1279112806%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1278812803%_)))
                   (let ((_%$%hd1279212810%_ (##car _%$%e1279112806%_))
                         (_%$%tl1279312813%_ (##cdr _%$%e1279112806%_)))
                     (let* ((_%$%g1283012838%_
                             (lambda (_%$%g1283112834%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g1283112834%_)))
                            (_%$%g1282912865%_
                             (lambda (_%$%g1283112842%_)
                               (cons (gx#datum->syntax '#f 'if)
                                     (cons (cons (gx#datum->syntax '#f 'or)
                                                 (foldr (lambda (_%$%g1285612859%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1285712862%_)
                  (cons (cons (gx#datum->syntax '#f '~case-test)
                              (cons _%$%g1285612859%_
                                    (cons _%$%g1265412665%_ '())))
                        _%$%g1285712862%_))
                '()
                _%$%g1269112767%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons _%$%hd1279212810%_
                                                 (cons _%$%g1283112842%_
                                                       '()))))))
                            (__tmp23978
                             (let ()
                               (declare (not safe))
                               (_%recur12680%_
                                _%$%g1269012765%_
                                _%$%tl1279312813%_))))
                       (declare (not safe))
                       (_%$%g1282912865%_ __tmp23978))))
                 (let ()
                   (declare (not safe))
                   (_%$%g1278712799%_ _%$%g1278812803%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (declare (not safe))
                                             (_%$%g1278612869%_
                                              _%dispatch12685%_))))
                                        (_%__kont2211722118%_
                                         (lambda () _%default12651%_)))
                                    (let ((_%__match2213322134%_
                                           (lambda (_%$%e1269212727%_
                                                    _%$%hd1269312731%_
                                                    _%$%tl1269412734%_
                                                    _%__splice2211522116%_
                                                    _%$%target1269512737%_
                                                    _%$%tl1269712740%_)
                                             (letrec ((_%$%loop1269812743%_
                                                       (lambda (_%$%hd1269612747%_
                                                                _%$%datum1270212750%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd1269612747%_)
                                                             (let ((_%$%e1269912752%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd1269612747%_)))
                       (let ((_%$%lp-tl1270112759%_ (##cdr _%$%e1269912752%_))
                             (_%$%lp-hd1270012756%_ (##car _%$%e1269912752%_)))
                         (let ((__tmp23979
                                (cons _%$%lp-hd1270012756%_
                                      _%$%datum1270212750%_)))
                           (declare (not safe))
                           (_%$%loop1269812743%_
                            _%$%lp-tl1270112759%_
                            __tmp23979))))
                     (let ((_%$%datum1270312762%_
                            (reverse _%$%datum1270212750%_)))
                       (declare (not safe))
                       (_%__kont2211322114%_
                        _%$%tl1269412734%_
                        _%$%datum1270312762%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop1269812743%_
                                                  _%$%target1269512737%_
                                                  '()))))))
                                      (if (gx#stx-pair? _%__stx2211022112%_)
                                          (let ((_%$%e1269212727%_
                                                 (gx#syntax-e
                                                  _%__stx2211022112%_)))
                                            (let ((_%$%tl1269412734%_
                                                   (##cdr _%$%e1269212727%_))
                                                  (_%$%hd1269312731%_
                                                   (##car _%$%e1269212727%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%hd1269312731%_)
                                                  (let ((_%__splice2211522116%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%hd1269312731%_
                                                          '0)))
                                                    (let ((_%$%tl1269712740%_
                                                           (##vector-ref
                                                            _%__splice2211522116%_
                                                            '1))
                                                          (_%$%target1269512737%_
                                                           (##vector-ref
                                                            _%__splice2211522116%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl1269712740%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__match2213322134%_
                                                             _%$%e1269212727%_
                                                             _%$%hd1269312731%_
                                                             _%$%tl1269412734%_
                                                             _%__splice2211522116%_
                                                             _%$%target1269512737%_
                                                             _%$%tl1269712740%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont2211722118%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont2211722118%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont2211722118%_))))))))))
                      (declare (not safe))
                      (_%$%g1265212877%_ _%e12647%_))))
                 (_%datum-dispatch-index10488%_
                  (lambda (_%datums12521%_)
                    (let _%lp12524%_ ((_%rest12527%_ _%datums12521%_)
                                      (_%ix12529%_ '0)
                                      (_%r12530%_ '()))
                      (let* ((_%__stx2213622138%_ _%rest12527%_)
                             (_%$%g1253312554%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2213622138%_))))
                        (let ((_%__kont2213922140%_
                               (lambda (_%$%g1253512610%_ _%$%g1253612612%_)
                                 (let ((__tmp23981 (fx1+ _%ix12529%_))
                                       (__tmp23980
                                        (foldl (lambda (_%x12631%_ _%r12633%_)
                                                 (cons (cons _%x12631%_
                                                             _%ix12529%_)
                                                       _%r12633%_))
                                               _%r12530%_
                                               (foldr (lambda (_%$%g1263412637%_
                                                               _%$%g1263512640%_)
                                                        (cons _%$%g1263412637%_
                                                              _%$%g1263512640%_))
                                                      '()
                                                      _%$%g1253612612%_))))
                                   (declare (not safe))
                                   (_%lp12524%_
                                    _%$%g1253512610%_
                                    __tmp23981
                                    __tmp23980))))
                              (_%__kont2214322144%_ (lambda () _%r12530%_)))
                          (let ((_%__match2215922160%_
                                 (lambda (_%$%e1253712572%_
                                          _%$%hd1253812576%_
                                          _%$%tl1253912579%_
                                          _%__splice2214122142%_
                                          _%$%target1254012582%_
                                          _%$%tl1254212585%_)
                                   (letrec ((_%$%loop1254312588%_
                                             (lambda (_%$%hd1254112592%_
                                                      _%$%datum1254712595%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd1254112592%_)
                                                   (let ((_%$%e1254412597%_
                                                          (gx#syntax-e
                                                           _%$%hd1254112592%_)))
                                                     (let ((_%$%lp-tl1254612604%_
                                                            (##cdr _%$%e1254412597%_))
                                                           (_%$%lp-hd1254512601%_
                                                            (##car _%$%e1254412597%_)))
                                                       (let ((__tmp23982
                                                              (cons _%$%lp-hd1254512601%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%datum1254712595%_)))
                 (declare (not safe))
                 (_%$%loop1254312588%_ _%$%lp-tl1254612604%_ __tmp23982))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%datum1254812607%_
                                                          (reverse _%$%datum1254712595%_)))
                                                     (_%__kont2213922140%_
                                                      _%$%tl1253912579%_
                                                      _%$%datum1254812607%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop1254312588%_
                                        _%$%target1254012582%_
                                        '()))))))
                            (if (gx#stx-pair? _%__stx2213622138%_)
                                (let ((_%$%e1253712572%_
                                       (gx#syntax-e _%__stx2213622138%_)))
                                  (let ((_%$%tl1253912579%_
                                         (##cdr _%$%e1253712572%_))
                                        (_%$%hd1253812576%_
                                         (##car _%$%e1253712572%_)))
                                    (if (gx#stx-pair/null? _%$%hd1253812576%_)
                                        (let ((_%__splice2214122142%_
                                               (gx#syntax-split-splice->vector
                                                _%$%hd1253812576%_
                                                '0)))
                                          (let ((_%$%tl1254212585%_
                                                 (##vector-ref
                                                  _%__splice2214122142%_
                                                  '1))
                                                (_%$%target1254012582%_
                                                 (##vector-ref
                                                  _%__splice2214122142%_
                                                  '0)))
                                            (if (gx#stx-null?
                                                 _%$%tl1254212585%_)
                                                (_%__match2215922160%_
                                                 _%$%e1253712572%_
                                                 _%$%hd1253812576%_
                                                 _%$%tl1253912579%_
                                                 _%__splice2214122142%_
                                                 _%$%target1254012582%_
                                                 _%$%tl1254212585%_)
                                                (_%__kont2214322144%_))))
                                        (_%__kont2214322144%_))))
                                (_%__kont2214322144%_))))))))
                 (_%duplicate-indexes?10489%_
                  (lambda (_%xs12502%_)
                    (let ((_%ht12505%_ (make-hash-table-eq)))
                      (let _%lp12508%_ ((_%rest12511%_ _%xs12502%_))
                        (if (pair? _%rest12511%_)
                            (let* ((_%ix12514%_ (##car _%rest12511%_))
                                   (_%$e12517%_
                                    (hash-get _%ht12505%_ _%ix12514%_)))
                              (if _%$e12517%_
                                  _%$e12517%_
                                  (begin
                                    (hash-put! _%ht12505%_ _%ix12514%_ '#t)
                                    (let ((__tmp23983 (##cdr _%rest12511%_)))
                                      (declare (not safe))
                                      (_%lp12508%_ __tmp23983)))))
                            '#f)))))
                 (_%generate-hash-dispatch-table10490%_
                  (lambda (_%indexes12473%_ _%hash-e12475%_)
                    (let ((_%hs12480%_
                           (map (lambda (_%x12477%_)
                                  (_%hash-e12475%_ (car _%x12477%_)))
                                _%indexes12473%_)))
                      (if (let ()
                            (declare (not safe))
                            (_%duplicate-indexes?10489%_ _%hs12480%_))
                          '#f
                          (let _%lp12483%_ ((_%len12486%_
                                             (let ((_g20759_ '2)
                                                   (_g20760_
                                                    (length _%indexes12473%_)))
                                               (let ((_g20761_
                                                      (##fx*? _g20759_
                                                              _g20760_)))
                                                 (if _g20761_
                                                     _g20761_
                                                     (* _g20759_ _g20760_))))))
                            (if (<= _%len12486%_ '131072)
                                (let ((_%xs12492%_
                                       (map (lambda (_%h12489%_)
                                              (fxmodulo
                                               _%h12489%_
                                               _%len12486%_))
                                            _%hs12480%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (_%duplicate-indexes?10489%_
                                         _%xs12492%_))
                                      (let ((__tmp23984
                                             (##fxquotient
                                              (fx* _%len12486%_ '3)
                                              '2)))
                                        (declare (not safe))
                                        (_%lp12483%_ __tmp23984))
                                      (let ((_%tab12495%_
                                             (make-vector _%len12486%_ '#f)))
                                        (for-each
                                         (lambda (_%entry12498%_ _%x12500%_)
                                           (vector-set!
                                            _%tab12495%_
                                            _%x12500%_
                                            _%entry12498%_))
                                         _%indexes12473%_
                                         _%xs12492%_)
                                        _%tab12495%_)))
                                '#f))))))
                 (_%generate-hash-dispatch10491%_
                  (lambda (_%e12462%_
                           _%datums12464%_
                           _%dispatch12465%_
                           _%default12466%_
                           _%hash-e12467%_
                           _%generate12468%_)
                    (let ((_%tab12470%_
                           (let ((__tmp23985
                                  (let ()
                                    (declare (not safe))
                                    (_%datum-dispatch-index10488%_
                                     _%datums12464%_))))
                             (declare (not safe))
                             (_%generate-hash-dispatch-table10490%_
                              __tmp23985
                              _%hash-e12467%_))))
                      (if _%tab12470%_
                          (_%generate12468%_ _%tab12470%_)
                          (let ()
                            (declare (not safe))
                            (_%generate-simple-case10487%_
                             _%e12462%_
                             _%datums12464%_
                             _%dispatch12465%_
                             _%default12466%_))))))
                 (_%generate-symbolic-dispatch10492%_
                  (lambda (_%e12070%_
                           _%datums12072%_
                           _%dispatch12073%_
                           _%default12074%_)
                    (letrec ((_%generate12076%_
                              (lambda (_%tab12079%_)
                                (if (##fx= (length _%dispatch12073%_) '1)
                                    (let* ((_%tab12085%_
                                            (vector-map
                                             (lambda (_%x12082%_)
                                               (if _%x12082%_
                                                   (car _%x12082%_)
                                                   '#f))
                                             _%tab12079%_))
                                           (_%$%g1208812126%_
                                            (lambda (_%$%g1208912122%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g1208912122%_)))
                                           (_%$%g1208712256%_
                                            (lambda (_%$%g1208912130%_)
                                              (if (gx#stx-pair?
                                                   _%$%g1208912130%_)
                                                  (let ((_%$%e1209712133%_
                                                         (gx#syntax-e
                                                          _%$%g1208912130%_)))
                                                    (let ((_%$%hd1209812137%_
                                                           (##car _%$%e1209712133%_))
                                                          (_%$%tl1209912140%_
                                                           (##cdr _%$%e1209712133%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1209912140%_)
                                                          (let ((_%$%e1210012143%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1209912140%_)))
                    (let ((_%$%hd1210112147%_ (##car _%$%e1210012143%_))
                          (_%$%tl1210212150%_ (##cdr _%$%e1210012143%_)))
                      (if (gx#stx-pair? _%$%tl1210212150%_)
                          (let ((_%$%e1210312153%_
                                 (gx#syntax-e _%$%tl1210212150%_)))
                            (let ((_%$%hd1210412157%_
                                   (##car _%$%e1210312153%_))
                                  (_%$%tl1210512160%_
                                   (##cdr _%$%e1210312153%_)))
                              (if (gx#stx-pair? _%$%tl1210512160%_)
                                  (let ((_%$%e1210612163%_
                                         (gx#syntax-e _%$%tl1210512160%_)))
                                    (let ((_%$%hd1210712167%_
                                           (##car _%$%e1210612163%_))
                                          (_%$%tl1210812170%_
                                           (##cdr _%$%e1210612163%_)))
                                      (if (gx#stx-pair? _%$%hd1210712167%_)
                                          (let ((_%$%e1210912173%_
                                                 (gx#syntax-e
                                                  _%$%hd1210712167%_)))
                                            (let ((_%$%hd1211012177%_
                                                   (##car _%$%e1210912173%_))
                                                  (_%$%tl1211112180%_
                                                   (##cdr _%$%e1210912173%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1211112180%_)
                                                  (if (gx#stx-pair?
                                                       _%$%tl1210812170%_)
                                                      (let ((_%$%e1211212183%_
                                                             (gx#syntax-e
                                                              _%$%tl1210812170%_)))
                                                        (let ((_%$%hd1211312187%_
                                                               (##car _%$%e1211212183%_))
                                                              (_%$%tl1211412190%_
                                                               (##cdr _%$%e1211212183%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1211412190%_)
                                                              (let ((_%$%e1211512193%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1211412190%_)))
                        (let ((_%$%hd1211612197%_ (##car _%$%e1211512193%_))
                              (_%$%tl1211712200%_ (##cdr _%$%e1211512193%_)))
                          (if (gx#stx-pair? _%$%tl1211712200%_)
                              (let ((_%$%e1211812203%_
                                     (gx#syntax-e _%$%tl1211712200%_)))
                                (let ((_%$%hd1211912207%_
                                       (##car _%$%e1211812203%_))
                                      (_%$%tl1212012210%_
                                       (##cdr _%$%e1211812203%_)))
                                  (if (gx#stx-null? _%$%tl1212012210%_)
                                      (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (cons _%$%hd1210112147%_
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'lambda)
                                  (cons '() (cons _%$%hd1211312187%_ '())))
                            '()))
                (cons (cons _%$%hd1210412157%_
                            (cons (cons (gx#datum->syntax '#f 'quote)
                                        (cons _%$%hd1211612197%_ '()))
                                  '()))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'if)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'symbol?)
                                  (cons _%$%hd1209812137%_ '()))
                            (cons (cons (gx#datum->syntax '#f 'let*)
                                        (cons (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'h)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##symbol-hash)
                              (cons _%$%hd1209812137%_ '()))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'ix)
                        (cons (cons (gx#datum->syntax '#f '##fxmodulo)
                                    (cons (gx#datum->syntax '#f 'h)
                                          (cons _%$%hd1211912207%_ '())))
                              '()))
                  (cons (cons (gx#datum->syntax '#f 'q)
                              (cons (cons (gx#datum->syntax '#f '##vector-ref)
                                          (cons _%$%hd1210412157%_
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'ix)
                                                      '())))
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'if)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'eq?)
                              (cons (gx#datum->syntax '#f 'q)
                                    (cons _%$%hd1209812137%_ '())))
                        (cons _%$%hd1211012177%_
                              (cons (cons _%$%hd1210112147%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  (cons (cons _%$%hd1210112147%_ '()) '()))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1208812126%_
                                         _%$%g1208912130%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1208812126%_ _%$%g1208912130%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1208812126%_ _%$%g1208912130%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1208812126%_ _%$%g1208912130%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1208812126%_
                                                     _%$%g1208912130%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1208812126%_
                                             _%$%g1208912130%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1208812126%_ _%$%g1208912130%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g1208812126%_ _%$%g1208912130%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g1208812126%_ _%$%g1208912130%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1208812126%_
                                                     _%$%g1208912130%_)))))
                                           (__tmp23986
                                            (list _%e12070%_
                                                  (gx#genident 'default)
                                                  (gx#genident 'table)
                                                  _%dispatch12073%_
                                                  _%default12074%_
                                                  _%tab12085%_
                                                  (##vector-length
                                                   _%tab12085%_))))
                                      (declare (not safe))
                                      (_%$%g1208712256%_ __tmp23986))
                                    (let* ((_%$%g1226012304%_
                                            (lambda (_%$%g1226112300%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g1226112300%_)))
                                           (_%$%g1225912458%_
                                            (lambda (_%$%g1226112308%_)
                                              (if (gx#stx-pair?
                                                   _%$%g1226112308%_)
                                                  (let ((_%$%e1226912311%_
                                                         (gx#syntax-e
                                                          _%$%g1226112308%_)))
                                                    (let ((_%$%hd1227012315%_
                                                           (##car _%$%e1226912311%_))
                                                          (_%$%tl1227112318%_
                                                           (##cdr _%$%e1226912311%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1227112318%_)
                                                          (let ((_%$%e1227212321%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1227112318%_)))
                    (let ((_%$%hd1227312325%_ (##car _%$%e1227212321%_))
                          (_%$%tl1227412328%_ (##cdr _%$%e1227212321%_)))
                      (if (gx#stx-pair? _%$%tl1227412328%_)
                          (let ((_%$%e1227512331%_
                                 (gx#syntax-e _%$%tl1227412328%_)))
                            (let ((_%$%hd1227612335%_
                                   (##car _%$%e1227512331%_))
                                  (_%$%tl1227712338%_
                                   (##cdr _%$%e1227512331%_)))
                              (if (gx#stx-pair? _%$%tl1227712338%_)
                                  (let ((_%$%e1227812341%_
                                         (gx#syntax-e _%$%tl1227712338%_)))
                                    (let ((_%$%hd1227912345%_
                                           (##car _%$%e1227812341%_))
                                          (_%$%tl1228012348%_
                                           (##cdr _%$%e1227812341%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%hd1227912345%_)
                                          (let ((_g23987_
                                                 (gx#syntax-split-splice
                                                  _%$%hd1227912345%_
                                                  '0)))
                                            (begin
                                              (let ((_g23988_
                                                     (if (##values? _g23987_)
                                                         (##values-length
                                                          _g23987_)
                                                         1)))
                                                (if (not (##fx= _g23988_ 2))
                                                    (error "Context expects 2 values"
                                                           _g23988_)))
                                              (let ((_%$%target1228112351%_
                                                     (##values-ref _g23987_ 0))
                                                    (_%$%tl1228312354%_
                                                     (##values-ref
                                                      _g23987_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl1228312354%_)
                                                    (letrec ((_%$%loop1228412357%_
                                                              (lambda (_%$%hd1228212361%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%dispatch1228812364%_)
                        (if (gx#stx-pair? _%$%hd1228212361%_)
                            (let ((_%$%e1228512366%_
                                   (gx#syntax-e _%$%hd1228212361%_)))
                              (let ((_%$%lp-hd1228612370%_
                                     (##car _%$%e1228512366%_))
                                    (_%$%lp-tl1228712373%_
                                     (##cdr _%$%e1228512366%_)))
                                (let ((__tmp23989
                                       (cons _%$%lp-hd1228612370%_
                                             _%$%dispatch1228812364%_)))
                                  (declare (not safe))
                                  (_%$%loop1228412357%_
                                   _%$%lp-tl1228712373%_
                                   __tmp23989))))
                            (let ((_%$%dispatch1228912376%_
                                   (reverse _%$%dispatch1228812364%_)))
                              (if (gx#stx-pair? _%$%tl1228012348%_)
                                  (let ((_%$%e1229012379%_
                                         (gx#syntax-e _%$%tl1228012348%_)))
                                    (let ((_%$%hd1229112383%_
                                           (##car _%$%e1229012379%_))
                                          (_%$%tl1229212386%_
                                           (##cdr _%$%e1229012379%_)))
                                      (if (gx#stx-pair? _%$%tl1229212386%_)
                                          (let ((_%$%e1229312389%_
                                                 (gx#syntax-e
                                                  _%$%tl1229212386%_)))
                                            (let ((_%$%hd1229412393%_
                                                   (##car _%$%e1229312389%_))
                                                  (_%$%tl1229512396%_
                                                   (##cdr _%$%e1229312389%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl1229512396%_)
                                                  (let ((_%$%e1229612399%_
                                                         (gx#syntax-e
                                                          _%$%tl1229512396%_)))
                                                    (let ((_%$%hd1229712403%_
                                                           (##car _%$%e1229612399%_))
                                                          (_%$%tl1229812406%_
                                                           (##cdr _%$%e1229612399%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl1229812406%_)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'let)
                        (cons (cons (cons _%$%hd1227312325%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'lambda)
                                                      (cons '()
                                                            (cons _%$%hd1229112383%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))
                                    (cons (cons _%$%hd1227612335%_
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%hd1229412393%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (cons (cons (gx#datum->syntax '#f 'if)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'symbol?)
                                                      (cons _%$%hd1227012315%_
                                                            '()))
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'let*)
                                                            (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       '#f
                                       'h)
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   '##symbol-hash)
                                                  (cons _%$%hd1227012315%_
                                                        '()))
                                            '()))
                                (cons (cons (gx#datum->syntax '#f 'ix)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '##fxmodulo)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'h)
                                                              (cons _%$%hd1229712403%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'q)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '##vector-ref)
                                                              (cons _%$%hd1227612335%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (gx#datum->syntax '#f 'ix) '())))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (gx#datum->syntax '#f 'q)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'if)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'eq?)
                            (cons (cons (gx#datum->syntax '#f '##car)
                                        (cons (gx#datum->syntax '#f 'q) '()))
                                  (cons _%$%hd1227012315%_ '())))
                      (cons (cons (gx#datum->syntax '#f 'let)
                                  (cons (cons (gx#datum->syntax '#f 'x)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '##cdr)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'q)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '~case-dispatch)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'x)
                                                          (foldr (lambda (_%$%g1244912452%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g1245012455%_)
                           (cons _%$%g1244912452%_ _%$%g1245012455%_))
                         '()
                         _%$%dispatch1228912376%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))
                            (cons (cons _%$%hd1227312325%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons _%$%hd1227312325%_
                                                              '())
                                                        '()))))
                                '())))
              (cons (cons _%$%hd1227312325%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g1226012304%_ _%$%g1226112308%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1226012304%_
                                                     _%$%g1226112308%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1226012304%_
                                             _%$%g1226112308%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1226012304%_
                                     _%$%g1226112308%_))))))))
              (let ()
                (declare (not safe))
                (_%$%loop1228412357%_ _%$%target1228112351%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1226012304%_
                                                       _%$%g1226112308%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1226012304%_
                                             _%$%g1226112308%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1226012304%_ _%$%g1226112308%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g1226012304%_ _%$%g1226112308%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g1226012304%_ _%$%g1226112308%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1226012304%_
                                                     _%$%g1226112308%_)))))
                                           (__tmp23990
                                            (list _%e12070%_
                                                  (gx#genident 'default)
                                                  (gx#genident 'table)
                                                  _%dispatch12073%_
                                                  _%default12074%_
                                                  _%tab12079%_
                                                  (vector-length
                                                   _%tab12079%_))))
                                      (declare (not safe))
                                      (_%$%g1225912458%_ __tmp23990))))))
                      (let ()
                        (declare (not safe))
                        (_%generate-hash-dispatch10491%_
                         _%e12070%_
                         _%datums12072%_
                         _%dispatch12073%_
                         _%default12074%_
                         symbol-hash
                         _%generate12076%_)))))
                 (_%max-char10493%_
                  (lambda (_%datums12059%_)
                    (foldl (lambda (_%lst12062%_ _%r12064%_)
                             (foldl (lambda (_%char12066%_ _%r12068%_)
                                      (max (char->integer _%char12066%_)
                                           _%r12068%_))
                                    _%r12064%_
                                    _%lst12062%_))
                           '0
                           _%datums12059%_)))
                 (_%generate-char-dispatch-table10494%_
                  (lambda (_%indexes12038%_)
                    (let* ((_%ixs12044%_
                            (map (lambda (_%x12041%_)
                                   (char->integer (car _%x12041%_)))
                                 _%indexes12038%_))
                           (_%len12047%_ (fx1+ (foldl max '0 _%ixs12044%_)))
                           (_%vec12050%_ (make-vector _%len12047%_ '#f)))
                      (for-each
                       (lambda (_%entry12055%_ _%x12057%_)
                         (vector-set!
                          _%vec12050%_
                          _%x12057%_
                          (cdr _%entry12055%_)))
                       _%indexes12038%_
                       _%ixs12044%_)
                      _%vec12050%_)))
                 (_%simple-char-range?10495%_
                  (lambda (_%tab12014%_)
                    (let ((_%end12017%_ (vector-length _%tab12014%_)))
                      (let _%lp12020%_ ((_%i12023%_ '0))
                        (let ((_%ix12026%_
                               (vector-ref _%tab12014%_ _%i12023%_)))
                          (if _%ix12026%_
                              (let _%lp212029%_ ((_%i12032%_
                                                  (fx1+ _%i12023%_)))
                                (if (fx< _%i12032%_ _%end12017%_)
                                    (let ((_%ix*12035%_
                                           (vector-ref
                                            _%tab12014%_
                                            _%i12032%_)))
                                      (if (eq? _%ix12026%_ _%ix*12035%_)
                                          (let ((__tmp23991 (fx1+ _%i12032%_)))
                                            (declare (not safe))
                                            (_%lp212029%_ __tmp23991))
                                          '#f))
                                    '#t))
                              (let ((__tmp23992 (fx1+ _%i12023%_)))
                                (declare (not safe))
                                (_%lp12020%_ __tmp23992))))))))
                 (_%char-range-start10496%_
                  (lambda (_%tab12005%_)
                    (let _%lp12008%_ ((_%i12011%_ '0))
                      (if (vector-ref _%tab12005%_ _%i12011%_)
                          _%i12011%_
                          (let ((__tmp23993 (fx1+ _%i12011%_)))
                            (declare (not safe))
                            (_%lp12008%_ __tmp23993))))))
                 (_%generate-char-dispatch10497%_
                  (lambda (_%e11630%_
                           _%datums11632%_
                           _%dispatch11633%_
                           _%default11634%_)
                    (if (< (let ()
                             (declare (not safe))
                             (_%max-char10493%_ _%datums11632%_))
                           '128)
                        (let* ((_%indexes11636%_
                                (let ()
                                  (declare (not safe))
                                  (_%datum-dispatch-index10488%_
                                   _%datums11632%_)))
                               (_%tab11639%_
                                (let ()
                                  (declare (not safe))
                                  (_%generate-char-dispatch-table10494%_
                                   _%indexes11636%_))))
                          (if (let ()
                                (declare (not safe))
                                (_%simple-char-range?10495%_ _%tab11639%_))
                              (let ((_%start11644%_
                                     (let ()
                                       (declare (not safe))
                                       (_%char-range-start10496%_
                                        _%tab11639%_)))
                                    (_%end11646%_
                                     (##vector-length _%tab11639%_)))
                                (let* ((_%$%g1164811682%_
                                        (lambda (_%$%g1164911678%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g1164911678%_)))
                                       (_%$%g1164711799%_
                                        (lambda (_%$%g1164911686%_)
                                          (if (gx#stx-pair? _%$%g1164911686%_)
                                              (let ((_%$%e1165611689%_
                                                     (gx#syntax-e
                                                      _%$%g1164911686%_)))
                                                (let ((_%$%hd1165711693%_
                                                       (##car _%$%e1165611689%_))
                                                      (_%$%tl1165811696%_
                                                       (##cdr _%$%e1165611689%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl1165811696%_)
                                                      (let ((_%$%e1165911699%_
                                                             (gx#syntax-e
                                                              _%$%tl1165811696%_)))
                                                        (let ((_%$%hd1166011703%_
                                                               (##car _%$%e1165911699%_))
                                                              (_%$%tl1166111706%_
                                                               (##cdr _%$%e1165911699%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1166111706%_)
                                                              (let ((_%$%e1166211709%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1166111706%_)))
                        (let ((_%$%hd1166311713%_ (##car _%$%e1166211709%_))
                              (_%$%tl1166411716%_ (##cdr _%$%e1166211709%_)))
                          (if (gx#stx-pair? _%$%hd1166311713%_)
                              (let ((_%$%e1166511719%_
                                     (gx#syntax-e _%$%hd1166311713%_)))
                                (let ((_%$%hd1166611723%_
                                       (##car _%$%e1166511719%_))
                                      (_%$%tl1166711726%_
                                       (##cdr _%$%e1166511719%_)))
                                  (if (gx#stx-null? _%$%tl1166711726%_)
                                      (if (gx#stx-pair? _%$%tl1166411716%_)
                                          (let ((_%$%e1166811729%_
                                                 (gx#syntax-e
                                                  _%$%tl1166411716%_)))
                                            (let ((_%$%hd1166911733%_
                                                   (##car _%$%e1166811729%_))
                                                  (_%$%tl1167011736%_
                                                   (##cdr _%$%e1166811729%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl1167011736%_)
                                                  (let ((_%$%e1167111739%_
                                                         (gx#syntax-e
                                                          _%$%tl1167011736%_)))
                                                    (let ((_%$%hd1167211743%_
                                                           (##car _%$%e1167111739%_))
                                                          (_%$%tl1167311746%_
                                                           (##cdr _%$%e1167111739%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1167311746%_)
                                                          (let ((_%$%e1167411749%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1167311746%_)))
                    (let ((_%$%hd1167511753%_ (##car _%$%e1167411749%_))
                          (_%$%tl1167611756%_ (##cdr _%$%e1167411749%_)))
                      (if (gx#stx-null? _%$%tl1167611756%_)
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (cons _%$%hd1166011703%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'lambda)
                                                        (cons '()
                                                              (cons _%$%hd1166911733%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'if)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'char?)
                                                              (cons _%$%hd1165711693%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (cons (cons (gx#datum->syntax '#f 'let)
                            (cons (cons (gx#datum->syntax '#f 'ix)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##char->integer)
                                                    (cons _%$%hd1165711693%_
                                                          '()))
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'if)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'and)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##fx>=)
                              (cons (gx#datum->syntax '#f 'ix)
                                    (cons _%$%hd1167211743%_ '())))
                        (cons (cons (gx#datum->syntax '#f '##fx<)
                                    (cons (gx#datum->syntax '#f 'ix)
                                          (cons _%$%hd1167511753%_ '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd1166611723%_
                                                          (cons (cons _%$%hd1166011703%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      (cons (cons _%$%hd1166011703%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g1164811682%_ _%$%g1164911686%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g1164811682%_ _%$%g1164911686%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1164811682%_
                                                     _%$%g1164911686%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1164811682%_
                                             _%$%g1164911686%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1164811682%_
                                         _%$%g1164911686%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1164811682%_ _%$%g1164911686%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1164811682%_ _%$%g1164911686%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1164811682%_ _%$%g1164911686%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1164811682%_
                                                 _%$%g1164911686%_)))))
                                       (__tmp23994
                                        (list _%e11630%_
                                              (gx#genident 'default)
                                              _%dispatch11633%_
                                              _%default11634%_
                                              _%start11644%_
                                              _%end11646%_)))
                                  (declare (not safe))
                                  (_%$%g1164711799%_ __tmp23994)))
                              (let* ((_%$%g1180311847%_
                                      (lambda (_%$%g1180411843%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g1180411843%_)))
                                     (_%$%g1180212001%_
                                      (lambda (_%$%g1180411851%_)
                                        (if (gx#stx-pair? _%$%g1180411851%_)
                                            (let ((_%$%e1181211854%_
                                                   (gx#syntax-e
                                                    _%$%g1180411851%_)))
                                              (let ((_%$%hd1181311858%_
                                                     (##car _%$%e1181211854%_))
                                                    (_%$%tl1181411861%_
                                                     (##cdr _%$%e1181211854%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl1181411861%_)
                                                    (let ((_%$%e1181511864%_
                                                           (gx#syntax-e
                                                            _%$%tl1181411861%_)))
                                                      (let ((_%$%hd1181611868%_
                                                             (##car _%$%e1181511864%_))
                                                            (_%$%tl1181711871%_
                                                             (##cdr _%$%e1181511864%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl1181711871%_)
                                                            (let ((_%$%e1181811874%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl1181711871%_)))
                      (let ((_%$%hd1181911878%_ (##car _%$%e1181811874%_))
                            (_%$%tl1182011881%_ (##cdr _%$%e1181811874%_)))
                        (if (gx#stx-pair? _%$%tl1182011881%_)
                            (let ((_%$%e1182111884%_
                                   (gx#syntax-e _%$%tl1182011881%_)))
                              (let ((_%$%hd1182211888%_
                                     (##car _%$%e1182111884%_))
                                    (_%$%tl1182311891%_
                                     (##cdr _%$%e1182111884%_)))
                                (if (gx#stx-pair/null? _%$%hd1182211888%_)
                                    (let ((_g23995_
                                           (gx#syntax-split-splice
                                            _%$%hd1182211888%_
                                            '0)))
                                      (begin
                                        (let ((_g23996_
                                               (if (##values? _g23995_)
                                                   (##values-length _g23995_)
                                                   1)))
                                          (if (not (##fx= _g23996_ 2))
                                              (error "Context expects 2 values"
                                                     _g23996_)))
                                        (let ((_%$%target1182411894%_
                                               (##values-ref _g23995_ 0))
                                              (_%$%tl1182611897%_
                                               (##values-ref _g23995_ 1)))
                                          (if (gx#stx-null? _%$%tl1182611897%_)
                                              (letrec ((_%$%loop1182711900%_
                                                        (lambda (_%$%hd1182511904%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%dispatch1183111907%_)
                  (if (gx#stx-pair? _%$%hd1182511904%_)
                      (let ((_%$%e1182811909%_
                             (gx#syntax-e _%$%hd1182511904%_)))
                        (let ((_%$%lp-hd1182911913%_ (##car _%$%e1182811909%_))
                              (_%$%lp-tl1183011916%_
                               (##cdr _%$%e1182811909%_)))
                          (let ((__tmp23997
                                 (cons _%$%lp-hd1182911913%_
                                       _%$%dispatch1183111907%_)))
                            (declare (not safe))
                            (_%$%loop1182711900%_
                             _%$%lp-tl1183011916%_
                             __tmp23997))))
                      (let ((_%$%dispatch1183211919%_
                             (reverse _%$%dispatch1183111907%_)))
                        (if (gx#stx-pair? _%$%tl1182311891%_)
                            (let ((_%$%e1183311922%_
                                   (gx#syntax-e _%$%tl1182311891%_)))
                              (let ((_%$%hd1183411926%_
                                     (##car _%$%e1183311922%_))
                                    (_%$%tl1183511929%_
                                     (##cdr _%$%e1183311922%_)))
                                (if (gx#stx-pair? _%$%tl1183511929%_)
                                    (let ((_%$%e1183611932%_
                                           (gx#syntax-e _%$%tl1183511929%_)))
                                      (let ((_%$%hd1183711936%_
                                             (##car _%$%e1183611932%_))
                                            (_%$%tl1183811939%_
                                             (##cdr _%$%e1183611932%_)))
                                        (if (gx#stx-pair? _%$%tl1183811939%_)
                                            (let ((_%$%e1183911942%_
                                                   (gx#syntax-e
                                                    _%$%tl1183811939%_)))
                                              (let ((_%$%hd1184011946%_
                                                     (##car _%$%e1183911942%_))
                                                    (_%$%tl1184111949%_
                                                     (##cdr _%$%e1183911942%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl1184111949%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (cons _%$%hd1181611868%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons '()
                                                      (cons _%$%hd1183411926%_
                                                            '())))
                                          '()))
                              (cons (cons _%$%hd1181911878%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'quote)
                                                      (cons _%$%hd1183711936%_
                                                            '()))
                                                '()))
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'if)
                                    (cons (cons (gx#datum->syntax '#f 'char?)
                                                (cons _%$%hd1181311858%_ '()))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'let)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'ix)
                          (cons (cons (gx#datum->syntax '#f '##char->integer)
                                      (cons _%$%hd1181311858%_ '()))
                                '()))
                    (cons (cons (gx#datum->syntax '#f 'if)
                                (cons (cons (gx#datum->syntax '#f '##fx<)
                                            (cons (gx#datum->syntax '#f 'ix)
                                                  (cons _%$%hd1184011946%_
                                                        '())))
                                      (cons (cons (gx#datum->syntax '#f 'let)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'x)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '##vector-ref)
                                  (cons _%$%hd1181911878%_
                                        (cons (gx#datum->syntax '#f 'ix) '())))
                            '()))
                (cons (cons (gx#datum->syntax '#f 'if)
                            (cons (gx#datum->syntax '#f 'x)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '~case-dispatch)
                                              (cons (gx#datum->syntax '#f 'x)
                                                    (foldr (lambda (_%$%g1199211995%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g1199311998%_)
                     (cons _%$%g1199211995%_ _%$%g1199311998%_))
                   '()
                   _%$%dispatch1183211919%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons _%$%hd1181611868%_ '())
                                              '()))))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons _%$%hd1181611868%_ '())
                                                  '()))))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons _%$%hd1181611868%_
                                                            '())
                                                      '()))))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1180311847%_
                                                       _%$%g1180411851%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1180311847%_
                                               _%$%g1180411851%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1180311847%_ _%$%g1180411851%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1180311847%_ _%$%g1180411851%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop1182711900%_
                                                   _%$%target1182411894%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1180311847%_
                                                 _%$%g1180411851%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1180311847%_ _%$%g1180411851%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1180311847%_ _%$%g1180411851%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1180311847%_ _%$%g1180411851%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1180311847%_
                                                       _%$%g1180411851%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1180311847%_
                                               _%$%g1180411851%_)))))
                                     (__tmp23998
                                      (list _%e11630%_
                                            (gx#genident 'default)
                                            (gx#genident 'table)
                                            _%dispatch11633%_
                                            _%default11634%_
                                            _%tab11639%_
                                            (##vector-length _%tab11639%_))))
                                (declare (not safe))
                                (_%$%g1180212001%_ __tmp23998))))
                        (let ()
                          (declare (not safe))
                          (_%generate-char-dispatch/hash10498%_
                           _%e11630%_
                           _%datums11632%_
                           _%dispatch11633%_
                           _%default11634%_)))))
                 (_%generate-char-dispatch/hash10498%_
                  (lambda (_%e11413%_
                           _%datums11415%_
                           _%dispatch11416%_
                           _%default11417%_)
                    (letrec ((_%generate11419%_
                              (lambda (_%tab11422%_)
                                (let* ((_%$%g1142511469%_
                                        (lambda (_%$%g1142611465%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g1142611465%_)))
                                       (_%$%g1142411626%_
                                        (lambda (_%$%g1142611473%_)
                                          (if (gx#stx-pair? _%$%g1142611473%_)
                                              (let ((_%$%e1143411476%_
                                                     (gx#syntax-e
                                                      _%$%g1142611473%_)))
                                                (let ((_%$%hd1143511480%_
                                                       (##car _%$%e1143411476%_))
                                                      (_%$%tl1143611483%_
                                                       (##cdr _%$%e1143411476%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl1143611483%_)
                                                      (let ((_%$%e1143711486%_
                                                             (gx#syntax-e
                                                              _%$%tl1143611483%_)))
                                                        (let ((_%$%hd1143811490%_
                                                               (##car _%$%e1143711486%_))
                                                              (_%$%tl1143911493%_
                                                               (##cdr _%$%e1143711486%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1143911493%_)
                                                              (let ((_%$%e1144011496%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1143911493%_)))
                        (let ((_%$%hd1144111500%_ (##car _%$%e1144011496%_))
                              (_%$%tl1144211503%_ (##cdr _%$%e1144011496%_)))
                          (if (gx#stx-pair? _%$%tl1144211503%_)
                              (let ((_%$%e1144311506%_
                                     (gx#syntax-e _%$%tl1144211503%_)))
                                (let ((_%$%hd1144411510%_
                                       (##car _%$%e1144311506%_))
                                      (_%$%tl1144511513%_
                                       (##cdr _%$%e1144311506%_)))
                                  (if (gx#stx-pair/null? _%$%hd1144411510%_)
                                      (let ((_g23999_
                                             (gx#syntax-split-splice
                                              _%$%hd1144411510%_
                                              '0)))
                                        (begin
                                          (let ((_g24000_
                                                 (if (##values? _g23999_)
                                                     (##values-length _g23999_)
                                                     1)))
                                            (if (not (##fx= _g24000_ 2))
                                                (error "Context expects 2 values"
                                                       _g24000_)))
                                          (let ((_%$%target1144611516%_
                                                 (##values-ref _g23999_ 0))
                                                (_%$%tl1144811519%_
                                                 (##values-ref _g23999_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1144811519%_)
                                                (letrec ((_%$%loop1144911522%_
                                                          (lambda (_%$%hd1144711526%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%dispatch1145311529%_)
                    (if (gx#stx-pair? _%$%hd1144711526%_)
                        (let ((_%$%e1145011531%_
                               (gx#syntax-e _%$%hd1144711526%_)))
                          (let ((_%$%lp-hd1145111535%_
                                 (##car _%$%e1145011531%_))
                                (_%$%lp-tl1145211538%_
                                 (##cdr _%$%e1145011531%_)))
                            (let ((__tmp24001
                                   (cons _%$%lp-hd1145111535%_
                                         _%$%dispatch1145311529%_)))
                              (declare (not safe))
                              (_%$%loop1144911522%_
                               _%$%lp-tl1145211538%_
                               __tmp24001))))
                        (let ((_%$%dispatch1145411541%_
                               (reverse _%$%dispatch1145311529%_)))
                          (if (gx#stx-pair? _%$%tl1144511513%_)
                              (let ((_%$%e1145511544%_
                                     (gx#syntax-e _%$%tl1144511513%_)))
                                (let ((_%$%hd1145611548%_
                                       (##car _%$%e1145511544%_))
                                      (_%$%tl1145711551%_
                                       (##cdr _%$%e1145511544%_)))
                                  (if (gx#stx-pair? _%$%tl1145711551%_)
                                      (let ((_%$%e1145811554%_
                                             (gx#syntax-e _%$%tl1145711551%_)))
                                        (let ((_%$%hd1145911558%_
                                               (##car _%$%e1145811554%_))
                                              (_%$%tl1146011561%_
                                               (##cdr _%$%e1145811554%_)))
                                          (if (gx#stx-pair? _%$%tl1146011561%_)
                                              (let ((_%$%e1146111564%_
                                                     (gx#syntax-e
                                                      _%$%tl1146011561%_)))
                                                (let ((_%$%hd1146211568%_
                                                       (##car _%$%e1146111564%_))
                                                      (_%$%tl1146311571%_
                                                       (##cdr _%$%e1146111564%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl1146311571%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (cons _%$%hd1143811490%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'lambda)
                                                  (cons '()
                                                        (cons _%$%hd1145611548%_
                                                              '())))
                                            '()))
                                (cons (cons _%$%hd1144111500%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'quote)
                                                        (cons _%$%hd1145911558%_
                                                              '()))
                                                  '()))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax '#f 'char?)
                                                  (cons _%$%hd1143511480%_
                                                        '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'let*)
                                                        (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'h)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##char->integer)
                                              (cons _%$%hd1143511480%_ '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'ix)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##fxmodulo)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'h)
                                                          (cons _%$%hd1146211568%_
                                                                '())))
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'q)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '##vector-ref)
                                                          (cons _%$%hd1144111500%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'ix)
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        '())))
                      (cons (cons (gx#datum->syntax '#f 'if)
                                  (cons (gx#datum->syntax '#f 'q)
                                        (cons (cons (gx#datum->syntax '#f 'if)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'eq?)
                        (cons (cons (gx#datum->syntax '#f '##car)
                                    (cons (gx#datum->syntax '#f 'q) '()))
                              (cons _%$%hd1143511480%_ '())))
                  (cons (cons (gx#datum->syntax '#f 'let)
                              (cons (cons (gx#datum->syntax '#f 'x)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '##cdr)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'q)
                                                            '()))
                                                '()))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '~case-dispatch)
                                                (cons (gx#datum->syntax '#f 'x)
                                                      (foldr (lambda (_%$%g1161711620%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g1161811623%_)
                       (cons _%$%g1161711620%_ _%$%g1161811623%_))
                     '()
                     _%$%dispatch1145411541%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))
                        (cons (cons _%$%hd1143811490%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons _%$%hd1143811490%_
                                                          '())
                                                    '()))))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons _%$%hd1143811490%_
                                                              '())
                                                        '()))))
                                '())))
              (let ()
                (declare (not safe))
                (_%$%g1142511469%_ _%$%g1142611473%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1142511469%_
                                                 _%$%g1142611473%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1142511469%_
                                         _%$%g1142611473%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1142511469%_ _%$%g1142611473%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1144911522%_
                                                     _%$%target1144611516%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1142511469%_
                                                   _%$%g1142611473%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1142511469%_
                                         _%$%g1142611473%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1142511469%_ _%$%g1142611473%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1142511469%_ _%$%g1142611473%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1142511469%_ _%$%g1142611473%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1142511469%_
                                                 _%$%g1142611473%_)))))
                                       (__tmp24002
                                        (list _%e11413%_
                                              (gx#genident 'default)
                                              (gx#genident 'table)
                                              _%dispatch11416%_
                                              _%default11417%_
                                              _%tab11422%_
                                              (vector-length _%tab11422%_))))
                                  (declare (not safe))
                                  (_%$%g1142411626%_ __tmp24002)))))
                      (let ()
                        (declare (not safe))
                        (_%generate-hash-dispatch10491%_
                         _%e11413%_
                         _%datums11415%_
                         _%dispatch11416%_
                         _%default11417%_
                         char->integer
                         _%generate11419%_)))))
                 (_%min-fixnum10499%_
                  (lambda (_%datums11406%_)
                    (foldl (lambda (_%lst11409%_ _%r11411%_)
                             (foldl min _%r11411%_ _%lst11409%_))
                           (##greatest-fixnum)
                           _%datums11406%_)))
                 (_%max-fixnum10500%_
                  (lambda (_%datums11399%_)
                    (foldl (lambda (_%lst11402%_ _%r11404%_)
                             (foldl max _%r11404%_ _%lst11402%_))
                           (##least-fixnum)
                           _%datums11399%_)))
                 (_%generate-fixnum-dispatch-table10501%_
                  (lambda (_%indexes11381%_)
                    (let* ((_%ixs11384%_ (map car _%indexes11381%_))
                           (_%len11387%_ (fx1+ (foldl max '0 _%ixs11384%_)))
                           (_%vec11390%_ (make-vector _%len11387%_ '#f)))
                      (for-each
                       (lambda (_%entry11395%_ _%x11397%_)
                         (vector-set!
                          _%vec11390%_
                          _%x11397%_
                          (cdr _%entry11395%_)))
                       _%indexes11381%_
                       _%ixs11384%_)
                      _%vec11390%_)))
                 (_%generate-fixnum-dispatch10502%_
                  (lambda (_%e11117%_
                           _%datums11119%_
                           _%dispatch11120%_
                           _%default11121%_)
                    (if (and (>= (let ()
                                   (declare (not safe))
                                   (_%min-fixnum10499%_ _%datums11119%_))
                                 '0)
                             (< (let ()
                                  (declare (not safe))
                                  (_%max-fixnum10500%_ _%datums11119%_))
                                '1024))
                        (let* ((_%indexes11123%_
                                (let ()
                                  (declare (not safe))
                                  (_%datum-dispatch-index10488%_
                                   _%datums11119%_)))
                               (_%tab11126%_
                                (let ()
                                  (declare (not safe))
                                  (_%generate-fixnum-dispatch-table10501%_
                                   _%indexes11123%_)))
                               (_%dense?11129%_
                                (andmap values (##vector->list _%tab11126%_)))
                               (_%$%g1113411178%_
                                (lambda (_%$%g1113511174%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g1113511174%_)))
                               (_%$%g1113311377%_
                                (lambda (_%$%g1113511182%_)
                                  (if (gx#stx-pair? _%$%g1113511182%_)
                                      (let ((_%$%e1114311185%_
                                             (gx#syntax-e _%$%g1113511182%_)))
                                        (let ((_%$%hd1114411189%_
                                               (##car _%$%e1114311185%_))
                                              (_%$%tl1114511192%_
                                               (##cdr _%$%e1114311185%_)))
                                          (if (gx#stx-pair? _%$%tl1114511192%_)
                                              (let ((_%$%e1114611195%_
                                                     (gx#syntax-e
                                                      _%$%tl1114511192%_)))
                                                (let ((_%$%hd1114711199%_
                                                       (##car _%$%e1114611195%_))
                                                      (_%$%tl1114811202%_
                                                       (##cdr _%$%e1114611195%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl1114811202%_)
                                                      (let ((_%$%e1114911205%_
                                                             (gx#syntax-e
                                                              _%$%tl1114811202%_)))
                                                        (let ((_%$%hd1115011209%_
                                                               (##car _%$%e1114911205%_))
                                                              (_%$%tl1115111212%_
                                                               (##cdr _%$%e1114911205%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1115111212%_)
                                                              (let ((_%$%e1115211215%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1115111212%_)))
                        (let ((_%$%hd1115311219%_ (##car _%$%e1115211215%_))
                              (_%$%tl1115411222%_ (##cdr _%$%e1115211215%_)))
                          (if (gx#stx-pair/null? _%$%hd1115311219%_)
                              (let ((_g24003_
                                     (gx#syntax-split-splice
                                      _%$%hd1115311219%_
                                      '0)))
                                (begin
                                  (let ((_g24004_
                                         (if (##values? _g24003_)
                                             (##values-length _g24003_)
                                             1)))
                                    (if (not (##fx= _g24004_ 2))
                                        (error "Context expects 2 values"
                                               _g24004_)))
                                  (let ((_%$%target1115511225%_
                                         (##values-ref _g24003_ 0))
                                        (_%$%tl1115711228%_
                                         (##values-ref _g24003_ 1)))
                                    (if (gx#stx-null? _%$%tl1115711228%_)
                                        (letrec ((_%$%loop1115811231%_
                                                  (lambda (_%$%hd1115611235%_
                                                           _%$%dispatch1116211238%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd1115611235%_)
                                                        (let ((_%$%e1115911240%_
                                                               (gx#syntax-e
                                                                _%$%hd1115611235%_)))
                                                          (let ((_%$%lp-hd1116011244%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1115911240%_))
                        (_%$%lp-tl1116111247%_ (##cdr _%$%e1115911240%_)))
                    (let ((__tmp24005
                           (cons _%$%lp-hd1116011244%_
                                 _%$%dispatch1116211238%_)))
                      (declare (not safe))
                      (_%$%loop1115811231%_
                       _%$%lp-tl1116111247%_
                       __tmp24005))))
                (let ((_%$%dispatch1116311250%_
                       (reverse _%$%dispatch1116211238%_)))
                  (if (gx#stx-pair? _%$%tl1115411222%_)
                      (let ((_%$%e1116411253%_
                             (gx#syntax-e _%$%tl1115411222%_)))
                        (let ((_%$%hd1116511257%_ (##car _%$%e1116411253%_))
                              (_%$%tl1116611260%_ (##cdr _%$%e1116411253%_)))
                          (if (gx#stx-pair? _%$%tl1116611260%_)
                              (let ((_%$%e1116711263%_
                                     (gx#syntax-e _%$%tl1116611260%_)))
                                (let ((_%$%hd1116811267%_
                                       (##car _%$%e1116711263%_))
                                      (_%$%tl1116911270%_
                                       (##cdr _%$%e1116711263%_)))
                                  (if (gx#stx-pair? _%$%tl1116911270%_)
                                      (let ((_%$%e1117011273%_
                                             (gx#syntax-e _%$%tl1116911270%_)))
                                        (let ((_%$%hd1117111277%_
                                               (##car _%$%e1117011273%_))
                                              (_%$%tl1117211280%_
                                               (##cdr _%$%e1117011273%_)))
                                          (if (gx#stx-null? _%$%tl1117211280%_)
                                              (let* ((_%$%g1132911337%_
                                                      (lambda (_%$%g1133011333%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g1133011333%_)))
                                                     (_%$%g1132811357%_
                                                      (lambda (_%$%g1133011341%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'let)
                                                              (cons (cons (cons _%$%hd1114711199%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'lambda)
                                                    (cons '()
                                                          (cons _%$%hd1116511257%_
                                                                '())))
                                              '()))
                                  (cons (cons _%$%hd1115011209%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%hd1116811267%_
                                                                '()))
                                                    '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'if)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'fixnum?)
                                                    (cons _%$%hd1114411189%_
                                                          '()))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'if)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'and)
                              (cons (cons (gx#datum->syntax '#f '##fx>=)
                                          (cons _%$%hd1114411189%_
                                                (cons '0 '())))
                                    (cons (cons (gx#datum->syntax '#f '##fx<)
                                                (cons _%$%hd1114411189%_
                                                      (cons _%$%hd1117111277%_
                                                            '())))
                                          '())))
                        (cons (cons (gx#datum->syntax '#f 'let)
                                    (cons (cons (gx#datum->syntax '#f 'x)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##vector-ref)
                                                            (cons _%$%hd1115011209%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd1114411189%_ '())))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons _%$%g1133011341%_ '())))
                              (cons (cons _%$%hd1114711199%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons _%$%hd1114711199%_
                                                                '())
                                                          '()))))
                                  '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp24006
                                                      (if _%dense?11129%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '~case-dispatch)
                        (cons (gx#datum->syntax '#f 'x)
                              (foldr (lambda (_%$%g1136011363%_
                                              _%$%g1136111366%_)
                                       (cons _%$%g1136011363%_
                                             _%$%g1136111366%_))
                                     '()
                                     _%$%dispatch1116311250%_)))
                  (cons (gx#datum->syntax '#f 'if)
                        (cons (gx#datum->syntax '#f 'x)
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           '~case-dispatch)
                                          (cons (gx#datum->syntax '#f 'x)
                                                (foldr (lambda (_%$%g1136811371%_
                                                                _%$%g1136911374%_)
                                                         (cons _%$%g1136811371%_
                                                               _%$%g1136911374%_))
                                                       '()
                                                       _%$%dispatch1116311250%_)))
                                    (cons (cons _%$%hd1114711199%_ '())
                                          '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g1132811357%_ __tmp24006))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1113411178%_
                                                 _%$%g1113511182%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1113411178%_
                                         _%$%g1113511182%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1113411178%_ _%$%g1113511182%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1113411178%_ _%$%g1113511182%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop1115811231%_
                                             _%$%target1115511225%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1113411178%_
                                           _%$%g1113511182%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1113411178%_ _%$%g1113511182%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1113411178%_ _%$%g1113511182%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1113411178%_ _%$%g1113511182%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1113411178%_
                                                 _%$%g1113511182%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1113411178%_
                                         _%$%g1113511182%_)))))
                               (__tmp24007
                                (list _%e11117%_
                                      (gx#genident 'default)
                                      (gx#genident 'table)
                                      _%dispatch11120%_
                                      _%default11121%_
                                      _%tab11126%_
                                      (##vector-length _%tab11126%_))))
                          (declare (not safe))
                          (_%$%g1113311377%_ __tmp24007))
                        (let ()
                          (declare (not safe))
                          (_%generate-fixnum-dispatch/hash10503%_
                           _%e11117%_
                           _%datums11119%_
                           _%dispatch11120%_
                           _%default11121%_)))))
                 (_%generate-fixnum-dispatch/hash10503%_
                  (lambda (_%e10900%_
                           _%datums10902%_
                           _%dispatch10903%_
                           _%default10904%_)
                    (letrec ((_%generate10906%_
                              (lambda (_%tab10909%_)
                                (let* ((_%$%g1091210956%_
                                        (lambda (_%$%g1091310952%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g1091310952%_)))
                                       (_%$%g1091111113%_
                                        (lambda (_%$%g1091310960%_)
                                          (if (gx#stx-pair? _%$%g1091310960%_)
                                              (let ((_%$%e1092110963%_
                                                     (gx#syntax-e
                                                      _%$%g1091310960%_)))
                                                (let ((_%$%hd1092210967%_
                                                       (##car _%$%e1092110963%_))
                                                      (_%$%tl1092310970%_
                                                       (##cdr _%$%e1092110963%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl1092310970%_)
                                                      (let ((_%$%e1092410973%_
                                                             (gx#syntax-e
                                                              _%$%tl1092310970%_)))
                                                        (let ((_%$%hd1092510977%_
                                                               (##car _%$%e1092410973%_))
                                                              (_%$%tl1092610980%_
                                                               (##cdr _%$%e1092410973%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1092610980%_)
                                                              (let ((_%$%e1092710983%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1092610980%_)))
                        (let ((_%$%hd1092810987%_ (##car _%$%e1092710983%_))
                              (_%$%tl1092910990%_ (##cdr _%$%e1092710983%_)))
                          (if (gx#stx-pair? _%$%tl1092910990%_)
                              (let ((_%$%e1093010993%_
                                     (gx#syntax-e _%$%tl1092910990%_)))
                                (let ((_%$%hd1093110997%_
                                       (##car _%$%e1093010993%_))
                                      (_%$%tl1093211000%_
                                       (##cdr _%$%e1093010993%_)))
                                  (if (gx#stx-pair/null? _%$%hd1093110997%_)
                                      (let ((_g24008_
                                             (gx#syntax-split-splice
                                              _%$%hd1093110997%_
                                              '0)))
                                        (begin
                                          (let ((_g24009_
                                                 (if (##values? _g24008_)
                                                     (##values-length _g24008_)
                                                     1)))
                                            (if (not (##fx= _g24009_ 2))
                                                (error "Context expects 2 values"
                                                       _g24009_)))
                                          (let ((_%$%target1093311003%_
                                                 (##values-ref _g24008_ 0))
                                                (_%$%tl1093511006%_
                                                 (##values-ref _g24008_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1093511006%_)
                                                (letrec ((_%$%loop1093611009%_
                                                          (lambda (_%$%hd1093411013%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%dispatch1094011016%_)
                    (if (gx#stx-pair? _%$%hd1093411013%_)
                        (let ((_%$%e1093711018%_
                               (gx#syntax-e _%$%hd1093411013%_)))
                          (let ((_%$%lp-hd1093811022%_
                                 (##car _%$%e1093711018%_))
                                (_%$%lp-tl1093911025%_
                                 (##cdr _%$%e1093711018%_)))
                            (let ((__tmp24010
                                   (cons _%$%lp-hd1093811022%_
                                         _%$%dispatch1094011016%_)))
                              (declare (not safe))
                              (_%$%loop1093611009%_
                               _%$%lp-tl1093911025%_
                               __tmp24010))))
                        (let ((_%$%dispatch1094111028%_
                               (reverse _%$%dispatch1094011016%_)))
                          (if (gx#stx-pair? _%$%tl1093211000%_)
                              (let ((_%$%e1094211031%_
                                     (gx#syntax-e _%$%tl1093211000%_)))
                                (let ((_%$%hd1094311035%_
                                       (##car _%$%e1094211031%_))
                                      (_%$%tl1094411038%_
                                       (##cdr _%$%e1094211031%_)))
                                  (if (gx#stx-pair? _%$%tl1094411038%_)
                                      (let ((_%$%e1094511041%_
                                             (gx#syntax-e _%$%tl1094411038%_)))
                                        (let ((_%$%hd1094611045%_
                                               (##car _%$%e1094511041%_))
                                              (_%$%tl1094711048%_
                                               (##cdr _%$%e1094511041%_)))
                                          (if (gx#stx-pair? _%$%tl1094711048%_)
                                              (let ((_%$%e1094811051%_
                                                     (gx#syntax-e
                                                      _%$%tl1094711048%_)))
                                                (let ((_%$%hd1094911055%_
                                                       (##car _%$%e1094811051%_))
                                                      (_%$%tl1095011058%_
                                                       (##cdr _%$%e1094811051%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl1095011058%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (cons _%$%hd1092510977%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'lambda)
                                                  (cons '()
                                                        (cons _%$%hd1094311035%_
                                                              '())))
                                            '()))
                                (cons (cons _%$%hd1092810987%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'quote)
                                                        (cons _%$%hd1094611045%_
                                                              '()))
                                                  '()))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'fixnum?)
                                                  (cons _%$%hd1092210967%_
                                                        '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'let*)
                                                        (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'ix)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##fxmodulo)
                                              (cons _%$%hd1092210967%_
                                                    (cons _%$%hd1094911055%_
                                                          '())))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'q)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##vector-ref)
                                                    (cons _%$%hd1092810987%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'ix)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  '()))
                      (cons (cons (gx#datum->syntax '#f 'if)
                                  (cons (gx#datum->syntax '#f 'q)
                                        (cons (cons (gx#datum->syntax '#f 'if)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'eq?)
                        (cons (cons (gx#datum->syntax '#f '##car)
                                    (cons (gx#datum->syntax '#f 'q) '()))
                              (cons _%$%hd1092210967%_ '())))
                  (cons (cons (gx#datum->syntax '#f 'let)
                              (cons (cons (gx#datum->syntax '#f 'x)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '##cdr)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'q)
                                                            '()))
                                                '()))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '~case-dispatch)
                                                (cons (gx#datum->syntax '#f 'x)
                                                      (foldr (lambda (_%$%g1110411107%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g1110511110%_)
                       (cons _%$%g1110411107%_ _%$%g1110511110%_))
                     '()
                     _%$%dispatch1094111028%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))
                        (cons (cons _%$%hd1092510977%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons _%$%hd1092510977%_
                                                          '())
                                                    '()))))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons _%$%hd1092510977%_
                                                              '())
                                                        '()))))
                                '())))
              (let ()
                (declare (not safe))
                (_%$%g1091210956%_ _%$%g1091310960%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1091210956%_
                                                 _%$%g1091310960%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1091210956%_
                                         _%$%g1091310960%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1091210956%_ _%$%g1091310960%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1093611009%_
                                                     _%$%target1093311003%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1091210956%_
                                                   _%$%g1091310960%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1091210956%_
                                         _%$%g1091310960%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1091210956%_ _%$%g1091310960%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1091210956%_ _%$%g1091310960%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1091210956%_ _%$%g1091310960%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1091210956%_
                                                 _%$%g1091310960%_)))))
                                       (__tmp24011
                                        (list _%e10900%_
                                              (gx#genident 'default)
                                              (gx#genident 'table)
                                              _%dispatch10903%_
                                              _%default10904%_
                                              _%tab10909%_
                                              (vector-length _%tab10909%_))))
                                  (declare (not safe))
                                  (_%$%g1091111113%_ __tmp24011)))))
                      (let ()
                        (declare (not safe))
                        (_%generate-hash-dispatch10491%_
                         _%e10900%_
                         _%datums10902%_
                         _%dispatch10903%_
                         _%default10904%_
                         values
                         _%generate10906%_)))))
                 (_%generate-generic-dispatch10504%_
                  (lambda (_%e10646%_
                           _%datums10648%_
                           _%dispatch10649%_
                           _%default10650%_)
                    (letrec* ((_%eq-only?10652%_
                               (let ()
                                 (declare (not safe))
                                 (_%eq-datums?10486%_ _%datums10648%_)))
                              (_%generate10654%_
                               (lambda (_%tab10656%_)
                                 (let* ((_%$%g1065910711%_
                                         (lambda (_%$%g1066010707%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g1066010707%_)))
                                        (_%$%g1065810896%_
                                         (lambda (_%$%g1066010715%_)
                                           (if (gx#stx-pair? _%$%g1066010715%_)
                                               (let ((_%$%e1067010718%_
                                                      (gx#syntax-e
                                                       _%$%g1066010715%_)))
                                                 (let ((_%$%hd1067110722%_
                                                        (##car _%$%e1067010718%_))
                                                       (_%$%tl1067210725%_
                                                        (##cdr _%$%e1067010718%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl1067210725%_)
                                                       (let ((_%$%e1067310728%_
                                                              (gx#syntax-e
                                                               _%$%tl1067210725%_)))
                                                         (let ((_%$%hd1067410732%_
                                                                (##car _%$%e1067310728%_))
                                                               (_%$%tl1067510735%_
                                                                (##cdr _%$%e1067310728%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl1067510735%_)
                                                               (let ((_%$%e1067610738%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl1067510735%_)))
                         (let ((_%$%hd1067710742%_ (##car _%$%e1067610738%_))
                               (_%$%tl1067810745%_ (##cdr _%$%e1067610738%_)))
                           (if (gx#stx-pair? _%$%tl1067810745%_)
                               (let ((_%$%e1067910748%_
                                      (gx#syntax-e _%$%tl1067810745%_)))
                                 (let ((_%$%hd1068010752%_
                                        (##car _%$%e1067910748%_))
                                       (_%$%tl1068110755%_
                                        (##cdr _%$%e1067910748%_)))
                                   (if (gx#stx-pair/null? _%$%hd1068010752%_)
                                       (let ((_g24012_
                                              (gx#syntax-split-splice
                                               _%$%hd1068010752%_
                                               '0)))
                                         (begin
                                           (let ((_g24013_
                                                  (if (##values? _g24012_)
                                                      (##values-length
                                                       _g24012_)
                                                      1)))
                                             (if (not (##fx= _g24013_ 2))
                                                 (error "Context expects 2 values"
                                                        _g24013_)))
                                           (let ((_%$%target1068210758%_
                                                  (##values-ref _g24012_ 0))
                                                 (_%$%tl1068410761%_
                                                  (##values-ref _g24012_ 1)))
                                             (if (gx#stx-null?
                                                  _%$%tl1068410761%_)
                                                 (letrec ((_%$%loop1068510764%_
                                                           (lambda (_%$%hd1068310768%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%dispatch1068910771%_)
                     (if (gx#stx-pair? _%$%hd1068310768%_)
                         (let ((_%$%e1068610773%_
                                (gx#syntax-e _%$%hd1068310768%_)))
                           (let ((_%$%lp-hd1068710777%_
                                  (##car _%$%e1068610773%_))
                                 (_%$%lp-tl1068810780%_
                                  (##cdr _%$%e1068610773%_)))
                             (let ((__tmp24014
                                    (cons _%$%lp-hd1068710777%_
                                          _%$%dispatch1068910771%_)))
                               (declare (not safe))
                               (_%$%loop1068510764%_
                                _%$%lp-tl1068810780%_
                                __tmp24014))))
                         (let ((_%$%dispatch1069010783%_
                                (reverse _%$%dispatch1068910771%_)))
                           (if (gx#stx-pair? _%$%tl1068110755%_)
                               (let ((_%$%e1069110786%_
                                      (gx#syntax-e _%$%tl1068110755%_)))
                                 (let ((_%$%hd1069210790%_
                                        (##car _%$%e1069110786%_))
                                       (_%$%tl1069310793%_
                                        (##cdr _%$%e1069110786%_)))
                                   (if (gx#stx-pair? _%$%tl1069310793%_)
                                       (let ((_%$%e1069410796%_
                                              (gx#syntax-e
                                               _%$%tl1069310793%_)))
                                         (let ((_%$%hd1069510800%_
                                                (##car _%$%e1069410796%_))
                                               (_%$%tl1069610803%_
                                                (##cdr _%$%e1069410796%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl1069610803%_)
                                               (let ((_%$%e1069710806%_
                                                      (gx#syntax-e
                                                       _%$%tl1069610803%_)))
                                                 (let ((_%$%hd1069810810%_
                                                        (##car _%$%e1069710806%_))
                                                       (_%$%tl1069910813%_
                                                        (##cdr _%$%e1069710806%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl1069910813%_)
                                                       (let ((_%$%e1070010816%_
                                                              (gx#syntax-e
                                                               _%$%tl1069910813%_)))
                                                         (let ((_%$%hd1070110820%_
                                                                (##car _%$%e1070010816%_))
                                                               (_%$%tl1070210823%_
                                                                (##cdr _%$%e1070010816%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl1070210823%_)
                                                               (let ((_%$%e1070310826%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl1070210823%_)))
                         (let ((_%$%hd1070410830%_ (##car _%$%e1070310826%_))
                               (_%$%tl1070510833%_ (##cdr _%$%e1070310826%_)))
                           (if (gx#stx-null? _%$%tl1070510833%_)
                               (cons (gx#datum->syntax '#f 'let)
                                     (cons (cons (cons _%$%hd1067410732%_
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'lambda)
                           (cons '() (cons _%$%hd1069210790%_ '())))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons _%$%hd1067710742%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'quote)
                                 (cons _%$%hd1069510800%_ '()))
                           '()))
               '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'let*)
                                                       (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'h)
                                 (cons (cons _%$%hd1070110820%_
                                             (cons _%$%hd1067110722%_ '()))
                                       '()))
                           (cons (cons (gx#datum->syntax '#f 'ix)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    '##fxmodulo)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'h)
                                                         (cons _%$%hd1069810810%_
                                                               '())))
                                             '()))
                                 (cons (cons (gx#datum->syntax '#f 'q)
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          '##vector-ref)
                                                         (cons _%$%hd1067710742%_
                                                               (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'ix)
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()))
                                       '())))
                     (cons (cons (gx#datum->syntax '#f 'if)
                                 (cons (gx#datum->syntax '#f 'q)
                                       (cons (cons (gx#datum->syntax '#f 'if)
                                                   (cons (cons _%$%hd1070410830%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    '##car)
                                   (cons (gx#datum->syntax '#f 'q) '()))
                             (cons _%$%hd1067110722%_ '())))
                 (cons (cons (gx#datum->syntax '#f 'let)
                             (cons (cons (gx#datum->syntax '#f 'x)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      '##cdr)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'q)
                                                           '()))
                                               '()))
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                '~case-dispatch)
                                               (cons (gx#datum->syntax '#f 'x)
                                                     (foldr (lambda (_%$%g1088710890%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g1088810893%_)
                      (cons _%$%g1088710890%_ _%$%g1088810893%_))
                    '()
                    _%$%dispatch1069010783%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         '())))
                       (cons (cons _%$%hd1067410732%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (cons (cons _%$%hd1067410732%_
                                                         '())
                                                   '()))))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g1065910711%_ _%$%g1066010715%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g1065910711%_ _%$%g1066010715%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g1065910711%_ _%$%g1066010715%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g1065910711%_
                                                  _%$%g1066010715%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g1065910711%_
                                          _%$%g1066010715%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g1065910711%_ _%$%g1066010715%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%loop1068510764%_
                                                      _%$%target1068210758%_
                                                      '())))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g1065910711%_
                                                    _%$%g1066010715%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g1065910711%_
                                          _%$%g1066010715%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g1065910711%_ _%$%g1066010715%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g1065910711%_ _%$%g1066010715%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g1065910711%_ _%$%g1066010715%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g1065910711%_
                                                  _%$%g1066010715%_)))))
                                        (__tmp24015
                                         (list _%e10646%_
                                               (gx#genident 'default)
                                               (gx#genident 'table)
                                               _%dispatch10649%_
                                               _%default10650%_
                                               _%tab10656%_
                                               (vector-length _%tab10656%_)
                                               (if _%eq-only?10652%_
                                                   'eq?-hash
                                                   'equal?-hash)
                                               (if _%eq-only?10652%_
                                                   'eq?
                                                   'equal?))))
                                   (declare (not safe))
                                   (_%$%g1065810896%_ __tmp24015)))))
                      (let ((__tmp24016
                             (if _%eq-only?10652%_ eq?-hash equal?-hash)))
                        (declare (not safe))
                        (_%generate-hash-dispatch10491%_
                         _%e10646%_
                         _%datums10648%_
                         _%dispatch10649%_
                         _%default10650%_
                         __tmp24016
                         _%generate10654%_))))))
          (let* ((_%$%g1050610530%_
                  (lambda (_%$%g1050710526%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g1050710526%_)))
                 (_%$%g1050510642%_
                  (lambda (_%$%g1050710534%_)
                    (if (gx#stx-pair? _%$%g1050710534%_)
                        (let ((_%$%e1051010537%_
                               (gx#syntax-e _%$%g1050710534%_)))
                          (let ((_%$%hd1051110541%_ (##car _%$%e1051010537%_))
                                (_%$%tl1051210544%_ (##cdr _%$%e1051010537%_)))
                            (if (gx#stx-pair? _%$%tl1051210544%_)
                                (let ((_%$%e1051310547%_
                                       (gx#syntax-e _%$%tl1051210544%_)))
                                  (let ((_%$%hd1051410551%_
                                         (##car _%$%e1051310547%_))
                                        (_%$%tl1051510554%_
                                         (##cdr _%$%e1051310547%_)))
                                    (if (gx#stx-pair/null? _%$%tl1051510554%_)
                                        (let ((_g24017_
                                               (gx#syntax-split-splice
                                                _%$%tl1051510554%_
                                                '0)))
                                          (begin
                                            (let ((_g24018_
                                                   (if (##values? _g24017_)
                                                       (##values-length
                                                        _g24017_)
                                                       1)))
                                              (if (not (##fx= _g24018_ 2))
                                                  (error "Context expects 2 values"
                                                         _g24018_)))
                                            (let ((_%$%target1051610557%_
                                                   (##values-ref _g24017_ 0))
                                                  (_%$%tl1051810560%_
                                                   (##values-ref _g24017_ 1)))
                                              (if (gx#stx-null?
                                                   _%$%tl1051810560%_)
                                                  (letrec ((_%$%loop1051910563%_
                                                            (lambda (_%$%hd1051710567%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%clause1052310570%_)
                      (if (gx#stx-pair? _%$%hd1051710567%_)
                          (let ((_%$%e1052010572%_
                                 (gx#syntax-e _%$%hd1051710567%_)))
                            (let ((_%$%lp-hd1052110576%_
                                   (##car _%$%e1052010572%_))
                                  (_%$%lp-tl1052210579%_
                                   (##cdr _%$%e1052010572%_)))
                              (let ((__tmp24019
                                     (cons _%$%lp-hd1052110576%_
                                           _%$%clause1052310570%_)))
                                (declare (not safe))
                                (_%$%loop1051910563%_
                                 _%$%lp-tl1052210579%_
                                 __tmp24019))))
                          (let* ((_%$%clause1052410582%_
                                  (reverse _%$%clause1052310570%_))
                                 (_g24020_
                                  (let ((__tmp24022
                                         (foldr (lambda (_%$%g1060510608%_
                                                         _%$%g1060610611%_)
                                                  (cons _%$%g1060510608%_
                                                        _%$%g1060610611%_))
                                                '()
                                                _%$%clause1052410582%_)))
                                    (declare (not safe))
                                    (_%parse-clauses10479%_
                                     _%$%hd1051410551%_
                                     __tmp24022))))
                            (begin
                              (let ((_g24021_
                                     (if (##values? _g24020_)
                                         (##values-length _g24020_)
                                         1)))
                                (if (not (##fx= _g24021_ 3))
                                    (error "Context expects 3 values"
                                           _g24021_)))
                              (let ((_%datums10614%_ (##values-ref _g24020_ 0))
                                    (_%dispatch10616%_
                                     (##values-ref _g24020_ 1))
                                    (_%default10617%_
                                     (##values-ref _g24020_ 2)))
                                (let ((_%datum-count10619%_
                                       (let ()
                                         (declare (not safe))
                                         (_%count-datums10482%_
                                          _%datums10614%_))))
                                  (if (< _%datum-count10619%_ '6)
                                      (let ()
                                        (declare (not safe))
                                        (_%generate-simple-case10487%_
                                         _%$%hd1051410551%_
                                         _%datums10614%_
                                         _%dispatch10616%_
                                         _%default10617%_))
                                      (if (let ()
                                            (declare (not safe))
                                            (_%char-datums?10484%_
                                             _%datums10614%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%generate-char-dispatch10497%_
                                             _%$%hd1051410551%_
                                             _%datums10614%_
                                             _%dispatch10616%_
                                             _%default10617%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (_%fixnum-datums?10485%_
                                                 _%datums10614%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%generate-fixnum-dispatch10502%_
                                                 _%$%hd1051410551%_
                                                 _%datums10614%_
                                                 _%dispatch10616%_
                                                 _%default10617%_))
                                              (if (< _%datum-count10619%_ '12)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%generate-simple-case10487%_
                                                     _%$%hd1051410551%_
                                                     _%datums10614%_
                                                     _%dispatch10616%_
                                                     _%default10617%_))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (_%symbolic-datums?10483%_
                                                         _%datums10614%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%generate-symbolic-dispatch10492%_
                                                         _%$%hd1051410551%_
                                                         _%datums10614%_
                                                         _%dispatch10616%_
                                                         _%default10617%_))
                                                      (if (or (not (eq? (gx#current-compilation-target)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                'C))
                      (gx#current-portable-fixnums?))
                  (let ()
                    (declare (not safe))
                    (_%generate-simple-case10487%_
                     _%$%hd1051410551%_
                     _%datums10614%_
                     _%dispatch10616%_
                     _%default10617%_))
                  (let ()
                    (declare (not safe))
                    (_%generate-generic-dispatch10504%_
                     _%$%hd1051410551%_
                     _%datums10614%_
                     _%dispatch10616%_
                     _%default10617%_))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop1051910563%_
                                                       _%$%target1051610557%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1050610530%_
                                                     _%$%g1050710534%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1050610530%_
                                           _%$%g1050710534%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1050610530%_ _%$%g1050710534%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1050610530%_ _%$%g1050710534%_))))))
            (declare (not safe))
            (_%$%g1050510642%_ _%stx10476%_)))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-test|
      (lambda (_%stx13500%_)
        (let* ((_%$%g1350313521%_
                (lambda (_%$%g1350413517%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1350413517%_)))
               (_%$%g1350213585%_
                (lambda (_%$%g1350413525%_)
                  (if (gx#stx-pair? _%$%g1350413525%_)
                      (let ((_%$%e1350713528%_
                             (gx#syntax-e _%$%g1350413525%_)))
                        (let ((_%$%hd1350813532%_ (##car _%$%e1350713528%_))
                              (_%$%tl1350913535%_ (##cdr _%$%e1350713528%_)))
                          (if (gx#stx-pair? _%$%tl1350913535%_)
                              (let ((_%$%e1351013538%_
                                     (gx#syntax-e _%$%tl1350913535%_)))
                                (let ((_%$%hd1351113542%_
                                       (##car _%$%e1351013538%_))
                                      (_%$%tl1351213545%_
                                       (##cdr _%$%e1351013538%_)))
                                  (if (gx#stx-pair? _%$%tl1351213545%_)
                                      (let ((_%$%e1351313548%_
                                             (gx#syntax-e _%$%tl1351213545%_)))
                                        (let ((_%$%hd1351413552%_
                                               (##car _%$%e1351313548%_))
                                              (_%$%tl1351513555%_
                                               (##cdr _%$%e1351313548%_)))
                                          (if (gx#stx-null? _%$%tl1351513555%_)
                                              (let ((_%datum-e13576%_
                                                     (gx#stx-e
                                                      _%$%hd1351113542%_)))
                                                (if (|gerbil/core/sugar~Sugar-2[1]#case-eq-datum?|
                                                     _%datum-e13576%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'eq?)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote)
                              (cons _%$%hd1351113542%_ '()))
                        (cons _%$%hd1351413552%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (number? _%datum-e13576%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'eqv?)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'quote)
                                  (cons _%$%hd1351113542%_ '()))
                            (cons _%$%hd1351413552%_ '())))
                (cons (gx#datum->syntax '#f 'equal?)
                      (cons (cons (gx#datum->syntax '#f 'quote)
                                  (cons _%$%hd1351113542%_ '()))
                            (cons _%$%hd1351413552%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1350313521%_
                                                 _%$%g1350413525%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1350313521%_
                                         _%$%g1350413525%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1350313521%_ _%$%g1350413525%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1350313521%_ _%$%g1350413525%_))))))
          (declare (not safe))
          (_%$%g1350213585%_ _%stx13500%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-dispatch|
      (lambda (_%$stx13589%_)
        (let* ((_%$%g1359313617%_
                (lambda (_%$%g1359413613%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1359413613%_)))
               (_%$%g1359213700%_
                (lambda (_%$%g1359413621%_)
                  (if (gx#stx-pair? _%$%g1359413621%_)
                      (let ((_%$%e1359713624%_
                             (gx#syntax-e _%$%g1359413621%_)))
                        (let ((_%$%hd1359813628%_ (##car _%$%e1359713624%_))
                              (_%$%tl1359913631%_ (##cdr _%$%e1359713624%_)))
                          (if (gx#stx-pair? _%$%tl1359913631%_)
                              (let ((_%$%e1360013634%_
                                     (gx#syntax-e _%$%tl1359913631%_)))
                                (let ((_%$%hd1360113638%_
                                       (##car _%$%e1360013634%_))
                                      (_%$%tl1360213641%_
                                       (##cdr _%$%e1360013634%_)))
                                  (if (gx#stx-pair/null? _%$%tl1360213641%_)
                                      (let ((_g24023_
                                             (gx#syntax-split-splice
                                              _%$%tl1360213641%_
                                              '0)))
                                        (begin
                                          (let ((_g24024_
                                                 (if (##values? _g24023_)
                                                     (##values-length _g24023_)
                                                     1)))
                                            (if (not (##fx= _g24024_ 2))
                                                (error "Context expects 2 values"
                                                       _g24024_)))
                                          (let ((_%$%target1360313644%_
                                                 (##values-ref _g24023_ 0))
                                                (_%$%tl1360513647%_
                                                 (##values-ref _g24023_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1360513647%_)
                                                (letrec ((_%$%loop1360613650%_
                                                          (lambda (_%$%hd1360413654%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%K1361013657%_)
                    (if (gx#stx-pair? _%$%hd1360413654%_)
                        (let ((_%$%e1360713659%_
                               (gx#syntax-e _%$%hd1360413654%_)))
                          (let ((_%$%lp-hd1360813663%_
                                 (##car _%$%e1360713659%_))
                                (_%$%lp-tl1360913666%_
                                 (##cdr _%$%e1360713659%_)))
                            (let ((__tmp24025
                                   (cons _%$%lp-hd1360813663%_
                                         _%$%K1361013657%_)))
                              (declare (not safe))
                              (_%$%loop1360613650%_
                               _%$%lp-tl1360913666%_
                               __tmp24025))))
                        (let ((_%$%K1361113669%_ (reverse _%$%K1361013657%_)))
                          (cons (gx#datum->syntax '#f '~case-dispatch*)
                                (cons '0
                                      (cons _%$%hd1360113638%_
                                            (foldr (lambda (_%$%g1369113694%_
                                                            _%$%g1369213697%_)
                                                     (cons _%$%g1369113694%_
                                                           _%$%g1369213697%_))
                                                   '()
                                                   _%$%K1361113669%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1360613650%_
                                                     _%$%target1360313644%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1359313617%_
                                                   _%$%g1359413621%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1359313617%_
                                         _%$%g1359413621%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1359313617%_ _%$%g1359413621%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1359313617%_ _%$%g1359413621%_))))))
          (declare (not safe))
          (_%$%g1359213700%_ _%$stx13589%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-dispatch*|
      (lambda (_%stx13705%_)
        (let* ((_%__stx2216222164%_ _%stx13705%_)
               (_%$%g1371213808%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2216222164%_))))
          (let ((_%__kont2216522166%_
                 (lambda (_%$%g1371414283%_ _%$%g1371514285%_)
                   (cons (gx#datum->syntax '#f 'quote) (cons '#!void '()))))
                (_%__kont2216722168%_
                 (lambda (_%$%g1372514225%_
                          _%$%g1372614227%_
                          _%$%g1372714228%_)
                   _%$%g1372514225%_))
                (_%__kont2216922170%_
                 (lambda (_%$%g1374014122%_
                          _%$%g1374114124%_
                          _%$%g1374214125%_
                          _%$%g1374314126%_)
                   (let* ((_%$%g1414714155%_
                           (lambda (_%$%g1414814151%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g1414814151%_)))
                          (_%$%g1414614174%_
                           (lambda (_%$%g1414814159%_)
                             (cons (gx#datum->syntax '#f 'if)
                                   (cons (cons (gx#datum->syntax '#f '##fx=)
                                               (cons _%$%g1374214125%_
                                                     (cons _%$%g1414814159%_
                                                           '())))
                                         (cons _%$%g1374114124%_
                                               (cons _%$%g1374014122%_
                                                     '()))))))
                          (__tmp24026 (gx#stx-e _%$%g1374314126%_)))
                     (declare (not safe))
                     (_%$%g1414614174%_ __tmp24026))))
                (_%__kont2217122172%_
                 (lambda (_%$%g1375913972%_
                          _%$%g1376013974%_
                          _%$%g1376113975%_
                          _%$%g1376213976%_
                          _%$%g1376313977%_)
                   (let* ((_%$%g1400114016%_
                           (lambda (_%$%g1400214012%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g1400214012%_)))
                          (_%$%g1400014061%_
                           (lambda (_%$%g1400214020%_)
                             (if (gx#stx-pair? _%$%g1400214020%_)
                                 (let ((_%$%e1400514023%_
                                        (gx#syntax-e _%$%g1400214020%_)))
                                   (let ((_%$%hd1400614027%_
                                          (##car _%$%e1400514023%_))
                                         (_%$%tl1400714030%_
                                          (##cdr _%$%e1400514023%_)))
                                     (if (gx#stx-pair? _%$%tl1400714030%_)
                                         (let ((_%$%e1400814033%_
                                                (gx#syntax-e
                                                 _%$%tl1400714030%_)))
                                           (let ((_%$%hd1400914037%_
                                                  (##car _%$%e1400814033%_))
                                                 (_%$%tl1401014040%_
                                                  (##cdr _%$%e1400814033%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl1401014040%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'if)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '##fx=)
                           (cons _%$%g1376213976%_
                                 (cons _%$%hd1400614027%_ '())))
                     (cons _%$%g1376113975%_
                           (cons (cons (gx#datum->syntax '#f 'if)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    '##fx=)
                                                   (cons _%$%g1376213976%_
                                                         (cons _%$%hd1400914037%_
                                                               '())))
                                             (cons _%$%g1376013974%_
                                                   (cons _%$%g1375913972%_
                                                         '()))))
                                 '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g1400114016%_
                                                    _%$%g1400214020%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g1400114016%_
                                            _%$%g1400214020%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g1400114016%_ _%$%g1400214020%_)))))
                          (__tmp24027
                           (list (gx#stx-e _%$%g1376313977%_)
                                 (fx1+ (gx#stx-e _%$%g1376313977%_)))))
                     (declare (not safe))
                     (_%$%g1400014061%_ __tmp24027))))
                (_%__kont2217322174%_
                 (lambda (_%$%g1378213873%_
                          _%$%g1378313875%_
                          _%$%g1378413876%_)
                   (cons (gx#datum->syntax '#f '~case-dispatch-bsearch)
                         (cons _%$%g1378413876%_
                               (cons _%$%g1378313875%_
                                     (foldr (lambda (_%$%g1389613899%_
                                                     _%$%g1389713902%_)
                                              (cons _%$%g1389613899%_
                                                    _%$%g1389713902%_))
                                            '()
                                            _%$%g1378213873%_)))))))
            (let* ((_%__match2231922320%_
                    (lambda (_%$%e1378513815%_
                             _%$%hd1378613819%_
                             _%$%tl1378713822%_
                             _%$%e1378813825%_
                             _%$%hd1378913829%_
                             _%$%tl1379013832%_
                             _%$%e1379113835%_
                             _%$%hd1379213839%_
                             _%$%tl1379313842%_
                             _%__splice2217522176%_
                             _%$%target1379413845%_
                             _%$%tl1379613848%_)
                      (letrec ((_%$%loop1379713851%_
                                (lambda (_%$%hd1379513855%_ _%$%K1380113858%_)
                                  (if (gx#stx-pair? _%$%hd1379513855%_)
                                      (let ((_%$%e1379813860%_
                                             (gx#syntax-e _%$%hd1379513855%_)))
                                        (let ((_%$%lp-tl1380013867%_
                                               (##cdr _%$%e1379813860%_))
                                              (_%$%lp-hd1379913864%_
                                               (##car _%$%e1379813860%_)))
                                          (let ((__tmp24028
                                                 (cons _%$%lp-hd1379913864%_
                                                       _%$%K1380113858%_)))
                                            (declare (not safe))
                                            (_%$%loop1379713851%_
                                             _%$%lp-tl1380013867%_
                                             __tmp24028))))
                                      (let ((_%$%K1380213870%_
                                             (reverse _%$%K1380113858%_)))
                                        (_%__kont2217322174%_
                                         _%$%K1380213870%_
                                         _%$%hd1379213839%_
                                         _%$%hd1378913829%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1379713851%_ _%$%target1379413845%_ '())))))
                   (_%__match2231122312%_
                    (lambda (_%$%e1378513815%_
                             _%$%hd1378613819%_
                             _%$%tl1378713822%_
                             _%$%e1378813825%_
                             _%$%hd1378913829%_
                             _%$%tl1379013832%_
                             _%$%e1379113835%_
                             _%$%hd1379213839%_
                             _%$%tl1379313842%_)
                      (if (gx#stx-pair/null? _%$%tl1379313842%_)
                          (let ((_%__splice2217522176%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1379313842%_
                                  '0)))
                            (let ((_%$%tl1379613848%_
                                   (##vector-ref _%__splice2217522176%_ '1))
                                  (_%$%target1379413845%_
                                   (##vector-ref _%__splice2217522176%_ '0)))
                              (if (gx#stx-null? _%$%tl1379613848%_)
                                  (_%__match2231922320%_
                                   _%$%e1378513815%_
                                   _%$%hd1378613819%_
                                   _%$%tl1378713822%_
                                   _%$%e1378813825%_
                                   _%$%hd1378913829%_
                                   _%$%tl1379013832%_
                                   _%$%e1379113835%_
                                   _%$%hd1379213839%_
                                   _%$%tl1379313842%_
                                   _%__splice2217522176%_
                                   _%$%target1379413845%_
                                   _%$%tl1379613848%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1371213808%_)))))
                          (let () (declare (not safe)) (_%$%g1371213808%_)))))
                   (_%__match2228522286%_
                    (lambda (_%$%e1376413912%_
                             _%$%hd1376513916%_
                             _%$%tl1376613919%_
                             _%$%e1376713922%_
                             _%$%hd1376813926%_
                             _%$%tl1376913929%_
                             _%$%e1377013932%_
                             _%$%hd1377113936%_
                             _%$%tl1377213939%_
                             _%$%e1377313942%_
                             _%$%hd1377413946%_
                             _%$%tl1377513949%_
                             _%$%e1377613952%_
                             _%$%hd1377713956%_
                             _%$%tl1377813959%_)
                      (if (gx#stx-pair? _%$%tl1377813959%_)
                          (let ((_%$%e1377913962%_
                                 (gx#syntax-e _%$%tl1377813959%_)))
                            (let ((_%$%tl1378113969%_
                                   (##cdr _%$%e1377913962%_))
                                  (_%$%hd1378013966%_
                                   (##car _%$%e1377913962%_)))
                              (if (gx#stx-null? _%$%tl1378113969%_)
                                  (_%__kont2217122172%_
                                   _%$%hd1378013966%_
                                   _%$%hd1377713956%_
                                   _%$%hd1377413946%_
                                   _%$%hd1377113936%_
                                   _%$%hd1376813926%_)
                                  (_%__match2231122312%_
                                   _%$%e1376413912%_
                                   _%$%hd1376513916%_
                                   _%$%tl1376613919%_
                                   _%$%e1376713922%_
                                   _%$%hd1376813926%_
                                   _%$%tl1376913929%_
                                   _%$%e1377013932%_
                                   _%$%hd1377113936%_
                                   _%$%tl1377213939%_))))
                          (_%__match2231122312%_
                           _%$%e1376413912%_
                           _%$%hd1376513916%_
                           _%$%tl1376613919%_
                           _%$%e1376713922%_
                           _%$%hd1376813926%_
                           _%$%tl1376913929%_
                           _%$%e1377013932%_
                           _%$%hd1377113936%_
                           _%$%tl1377213939%_))))
                   (_%__match2224722248%_
                    (lambda (_%$%e1374414072%_
                             _%$%hd1374514076%_
                             _%$%tl1374614079%_
                             _%$%e1374714082%_
                             _%$%hd1374814086%_
                             _%$%tl1374914089%_
                             _%$%e1375014092%_
                             _%$%hd1375114096%_
                             _%$%tl1375214099%_
                             _%$%e1375314102%_
                             _%$%hd1375414106%_
                             _%$%tl1375514109%_)
                      (if (gx#stx-pair? _%$%tl1375514109%_)
                          (let ((_%$%e1375614112%_
                                 (gx#syntax-e _%$%tl1375514109%_)))
                            (let ((_%$%tl1375814119%_
                                   (##cdr _%$%e1375614112%_))
                                  (_%$%hd1375714116%_
                                   (##car _%$%e1375614112%_)))
                              (if (gx#stx-null? _%$%tl1375814119%_)
                                  (_%__kont2216922170%_
                                   _%$%hd1375714116%_
                                   _%$%hd1375414106%_
                                   _%$%hd1375114096%_
                                   _%$%hd1374814086%_)
                                  (_%__match2228522286%_
                                   _%$%e1374414072%_
                                   _%$%hd1374514076%_
                                   _%$%tl1374614079%_
                                   _%$%e1374714082%_
                                   _%$%hd1374814086%_
                                   _%$%tl1374914089%_
                                   _%$%e1375014092%_
                                   _%$%hd1375114096%_
                                   _%$%tl1375214099%_
                                   _%$%e1375314102%_
                                   _%$%hd1375414106%_
                                   _%$%tl1375514109%_
                                   _%$%e1375614112%_
                                   _%$%hd1375714116%_
                                   _%$%tl1375814119%_))))
                          (_%__match2231122312%_
                           _%$%e1374414072%_
                           _%$%hd1374514076%_
                           _%$%tl1374614079%_
                           _%$%e1374714082%_
                           _%$%hd1374814086%_
                           _%$%tl1374914089%_
                           _%$%e1375014092%_
                           _%$%hd1375114096%_
                           _%$%tl1375214099%_))))
                   (_%__match2221522216%_
                    (lambda (_%$%e1372814185%_
                             _%$%hd1372914189%_
                             _%$%tl1373014192%_
                             _%$%e1373114195%_
                             _%$%hd1373214199%_
                             _%$%tl1373314202%_
                             _%$%e1373414205%_
                             _%$%hd1373514209%_
                             _%$%tl1373614212%_)
                      (if (gx#stx-pair? _%$%tl1373614212%_)
                          (let ((_%$%e1373714215%_
                                 (gx#syntax-e _%$%tl1373614212%_)))
                            (let ((_%$%tl1373914222%_
                                   (##cdr _%$%e1373714215%_))
                                  (_%$%hd1373814219%_
                                   (##car _%$%e1373714215%_)))
                              (if (gx#stx-null? _%$%tl1373914222%_)
                                  (_%__kont2216722168%_
                                   _%$%hd1373814219%_
                                   _%$%hd1373514209%_
                                   _%$%hd1373214199%_)
                                  (_%__match2224722248%_
                                   _%$%e1372814185%_
                                   _%$%hd1372914189%_
                                   _%$%tl1373014192%_
                                   _%$%e1373114195%_
                                   _%$%hd1373214199%_
                                   _%$%tl1373314202%_
                                   _%$%e1373414205%_
                                   _%$%hd1373514209%_
                                   _%$%tl1373614212%_
                                   _%$%e1373714215%_
                                   _%$%hd1373814219%_
                                   _%$%tl1373914222%_))))
                          (_%__match2231122312%_
                           _%$%e1372814185%_
                           _%$%hd1372914189%_
                           _%$%tl1373014192%_
                           _%$%e1373114195%_
                           _%$%hd1373214199%_
                           _%$%tl1373314202%_
                           _%$%e1373414205%_
                           _%$%hd1373514209%_
                           _%$%tl1373614212%_)))))
              (if (gx#stx-pair? _%__stx2216222164%_)
                  (let ((_%$%e1371614253%_ (gx#syntax-e _%__stx2216222164%_)))
                    (let ((_%$%tl1371814260%_ (##cdr _%$%e1371614253%_))
                          (_%$%hd1371714257%_ (##car _%$%e1371614253%_)))
                      (if (gx#stx-pair? _%$%tl1371814260%_)
                          (let ((_%$%e1371914263%_
                                 (gx#syntax-e _%$%tl1371814260%_)))
                            (let ((_%$%tl1372114270%_
                                   (##cdr _%$%e1371914263%_))
                                  (_%$%hd1372014267%_
                                   (##car _%$%e1371914263%_)))
                              (if (gx#stx-pair? _%$%tl1372114270%_)
                                  (let ((_%$%e1372214273%_
                                         (gx#syntax-e _%$%tl1372114270%_)))
                                    (let ((_%$%tl1372414280%_
                                           (##cdr _%$%e1372214273%_))
                                          (_%$%hd1372314277%_
                                           (##car _%$%e1372214273%_)))
                                      (if (gx#stx-null? _%$%tl1372414280%_)
                                          (_%__kont2216522166%_
                                           _%$%hd1372314277%_
                                           _%$%hd1372014267%_)
                                          (_%__match2221522216%_
                                           _%$%e1371614253%_
                                           _%$%hd1371714257%_
                                           _%$%tl1371814260%_
                                           _%$%e1371914263%_
                                           _%$%hd1372014267%_
                                           _%$%tl1372114270%_
                                           _%$%e1372214273%_
                                           _%$%hd1372314277%_
                                           _%$%tl1372414280%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1371213808%_)))))
                          (let () (declare (not safe)) (_%$%g1371213808%_)))))
                  (let () (declare (not safe)) (_%$%g1371213808%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-dispatch-bsearch|
      (lambda (_%stx14305%_)
        (letrec ((_%split14308%_
                  (lambda (_%lst14663%_ _%mid14665%_)
                    (let _%lp14667%_ ((_%i14670%_ '0)
                                      (_%rest14672%_ _%lst14663%_)
                                      (_%left14673%_ '()))
                      (if (fx< _%i14670%_ _%mid14665%_)
                          (let ((__tmp24031 (fx1+ _%i14670%_))
                                (__tmp24030 (cdr _%rest14672%_))
                                (__tmp24029
                                 (cons (car _%rest14672%_) _%left14673%_)))
                            (declare (not safe))
                            (_%lp14667%_ __tmp24031 __tmp24030 __tmp24029))
                          (values (reverse _%left14673%_) _%rest14672%_))))))
          (let* ((_%$%g1431114339%_
                  (lambda (_%$%g1431214335%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g1431214335%_)))
                 (_%$%g1431014659%_
                  (lambda (_%$%g1431214343%_)
                    (if (gx#stx-pair? _%$%g1431214343%_)
                        (let ((_%$%e1431614346%_
                               (gx#syntax-e _%$%g1431214343%_)))
                          (let ((_%$%hd1431714350%_ (##car _%$%e1431614346%_))
                                (_%$%tl1431814353%_ (##cdr _%$%e1431614346%_)))
                            (if (gx#stx-pair? _%$%tl1431814353%_)
                                (let ((_%$%e1431914356%_
                                       (gx#syntax-e _%$%tl1431814353%_)))
                                  (let ((_%$%hd1432014360%_
                                         (##car _%$%e1431914356%_))
                                        (_%$%tl1432114363%_
                                         (##cdr _%$%e1431914356%_)))
                                    (if (gx#stx-pair? _%$%tl1432114363%_)
                                        (let ((_%$%e1432214366%_
                                               (gx#syntax-e
                                                _%$%tl1432114363%_)))
                                          (let ((_%$%hd1432314370%_
                                                 (##car _%$%e1432214366%_))
                                                (_%$%tl1432414373%_
                                                 (##cdr _%$%e1432214366%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl1432414373%_)
                                                (let ((_g24032_
                                                       (gx#syntax-split-splice
                                                        _%$%tl1432414373%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g24033_
                                                           (if (##values?
                                                                _g24032_)
                                                               (##values-length
                                                                _g24032_)
                                                               1)))
                                                      (if (not (##fx= _g24033_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g24033_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target1432514376%_
                                                           (##values-ref
                                                            _g24032_
                                                            0))
                                                          (_%$%tl1432714379%_
                                                           (##values-ref
                                                            _g24032_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl1432714379%_)
                                                          (letrec ((_%$%loop1432814382%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd1432614386%_ _%$%K1433214389%_)
                              (if (gx#stx-pair? _%$%hd1432614386%_)
                                  (let ((_%$%e1432914391%_
                                         (gx#syntax-e _%$%hd1432614386%_)))
                                    (let ((_%$%lp-hd1433014395%_
                                           (##car _%$%e1432914391%_))
                                          (_%$%lp-tl1433114398%_
                                           (##cdr _%$%e1432914391%_)))
                                      (let ((__tmp24034
                                             (cons _%$%lp-hd1433014395%_
                                                   _%$%K1433214389%_)))
                                        (declare (not safe))
                                        (_%$%loop1432814382%_
                                         _%$%lp-tl1433114398%_
                                         __tmp24034))))
                                  (let* ((_%$%K1433314401%_
                                          (reverse _%$%K1433214389%_))
                                         (_%len14437%_
                                          (length (foldr (lambda (_%$%g1442814431%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g1442914434%_)
                   (cons _%$%g1442814431%_ _%$%g1442914434%_))
                 '()
                 _%$%K1433314401%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (_%mid14440%_
                                          (##fxquotient _%len14437%_ '2))
                                         (_g24035_
                                          (let ((__tmp24037
                                                 (foldr (lambda (_%$%g1444214445%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1444314448%_)
                  (cons _%$%g1444214445%_ _%$%g1444314448%_))
                '()
                _%$%K1433314401%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%split14308%_
                                             __tmp24037
                                             _%mid14440%_))))
                                    (begin
                                      (let ((_g24036_
                                             (if (##values? _g24035_)
                                                 (##values-length _g24035_)
                                                 1)))
                                        (if (not (##fx= _g24036_ 2))
                                            (error "Context expects 2 values"
                                                   _g24036_)))
                                      (let ((_%left14451%_
                                             (##values-ref _g24035_ 0))
                                            (_%right14453%_
                                             (##values-ref _g24035_ 1)))
                                        (let* ((_%$%g1445714498%_
                                                (lambda (_%$%g1445814494%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g1445814494%_)))
                                               (_%$%g1445614655%_
                                                (lambda (_%$%g1445814502%_)
                                                  (if (gx#stx-pair?
                                                       _%$%g1445814502%_)
                                                      (let ((_%$%e1446314505%_
                                                             (gx#syntax-e
                                                              _%$%g1445814502%_)))
                                                        (let ((_%$%hd1446414509%_
                                                               (##car _%$%e1446314505%_))
                                                              (_%$%tl1446514512%_
                                                               (##cdr _%$%e1446314505%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1446514512%_)
                                                              (let ((_%$%e1446614515%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1446514512%_)))
                        (let ((_%$%hd1446714519%_ (##car _%$%e1446614515%_))
                              (_%$%tl1446814522%_ (##cdr _%$%e1446614515%_)))
                          (if (gx#stx-pair/null? _%$%hd1446714519%_)
                              (let ((_g24038_
                                     (gx#syntax-split-splice
                                      _%$%hd1446714519%_
                                      '0)))
                                (begin
                                  (let ((_g24039_
                                         (if (##values? _g24038_)
                                             (##values-length _g24038_)
                                             1)))
                                    (if (not (##fx= _g24039_ 2))
                                        (error "Context expects 2 values"
                                               _g24039_)))
                                  (let ((_%$%target1446914525%_
                                         (##values-ref _g24038_ 0))
                                        (_%$%tl1447114528%_
                                         (##values-ref _g24038_ 1)))
                                    (if (gx#stx-null? _%$%tl1447114528%_)
                                        (letrec ((_%$%loop1447214531%_
                                                  (lambda (_%$%hd1447014535%_
                                                           _%$%K-left1447614538%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd1447014535%_)
                                                        (let ((_%$%e1447314540%_
                                                               (gx#syntax-e
                                                                _%$%hd1447014535%_)))
                                                          (let ((_%$%lp-hd1447414544%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1447314540%_))
                        (_%$%lp-tl1447514547%_ (##cdr _%$%e1447314540%_)))
                    (let ((__tmp24040
                           (cons _%$%lp-hd1447414544%_
                                 _%$%K-left1447614538%_)))
                      (declare (not safe))
                      (_%$%loop1447214531%_
                       _%$%lp-tl1447514547%_
                       __tmp24040))))
                (let ((_%$%K-left1447714550%_
                       (reverse _%$%K-left1447614538%_)))
                  (if (gx#stx-pair? _%$%tl1446814522%_)
                      (let ((_%$%e1447814553%_
                             (gx#syntax-e _%$%tl1446814522%_)))
                        (let ((_%$%hd1447914557%_ (##car _%$%e1447814553%_))
                              (_%$%tl1448014560%_ (##cdr _%$%e1447814553%_)))
                          (if (gx#stx-pair/null? _%$%hd1447914557%_)
                              (let ((_g24041_
                                     (gx#syntax-split-splice
                                      _%$%hd1447914557%_
                                      '0)))
                                (begin
                                  (let ((_g24042_
                                         (if (##values? _g24041_)
                                             (##values-length _g24041_)
                                             1)))
                                    (if (not (##fx= _g24042_ 2))
                                        (error "Context expects 2 values"
                                               _g24042_)))
                                  (let ((_%$%target1448114563%_
                                         (##values-ref _g24041_ 0))
                                        (_%$%tl1448314566%_
                                         (##values-ref _g24041_ 1)))
                                    (if (gx#stx-null? _%$%tl1448314566%_)
                                        (letrec ((_%$%loop1448414569%_
                                                  (lambda (_%$%hd1448214573%_
                                                           _%$%K-right1448814576%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd1448214573%_)
                                                        (let ((_%$%e1448514578%_
                                                               (gx#syntax-e
                                                                _%$%hd1448214573%_)))
                                                          (let ((_%$%lp-hd1448614582%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1448514578%_))
                        (_%$%lp-tl1448714585%_ (##cdr _%$%e1448514578%_)))
                    (let ((__tmp24043
                           (cons _%$%lp-hd1448614582%_
                                 _%$%K-right1448814576%_)))
                      (declare (not safe))
                      (_%$%loop1448414569%_
                       _%$%lp-tl1448714585%_
                       __tmp24043))))
                (let ((_%$%K-right1448914588%_
                       (reverse _%$%K-right1448814576%_)))
                  (if (gx#stx-pair? _%$%tl1448014560%_)
                      (let ((_%$%e1449014591%_
                             (gx#syntax-e _%$%tl1448014560%_)))
                        (let ((_%$%hd1449114595%_ (##car _%$%e1449014591%_))
                              (_%$%tl1449214598%_ (##cdr _%$%e1449014591%_)))
                          (if (gx#stx-null? _%$%tl1449214598%_)
                              (cons (gx#datum->syntax '#f 'if)
                                    (cons (cons (gx#datum->syntax '#f '##fx<)
                                                (cons _%$%hd1432314370%_
                                                      (cons _%$%hd1449114595%_
                                                            '())))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '~case-dispatch*)
                                                      (cons _%$%hd1432014360%_
                                                            (cons _%$%hd1432314370%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (foldr (lambda (_%$%g1463814643%_ _%$%g1463914646%_)
                                   (cons _%$%g1463814643%_ _%$%g1463914646%_))
                                 '()
                                 _%$%K-left1447714550%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '~case-dispatch*)
                                                            (cons _%$%hd1449114595%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd1432314370%_
                                (foldr (lambda (_%$%g1464014649%_
                                                _%$%g1464114652%_)
                                         (cons _%$%g1464014649%_
                                               _%$%g1464114652%_))
                                       '()
                                       _%$%K-right1448914588%_))))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%g1445714498%_ _%$%g1445814502%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1445714498%_ _%$%g1445814502%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop1448414569%_
                                             _%$%target1448114563%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1445714498%_
                                           _%$%g1445814502%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1445714498%_ _%$%g1445814502%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1445714498%_ _%$%g1445814502%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop1447214531%_
                                             _%$%target1446914525%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1445714498%_
                                           _%$%g1445814502%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1445714498%_ _%$%g1445814502%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1445714498%_ _%$%g1445814502%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1445714498%_ _%$%g1445814502%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp24044
                                                (list _%mid14440%_
                                                      _%left14451%_
                                                      _%right14453%_
                                                      (fx+ _%mid14440%_
                                                           (gx#stx-e
                                                            _%$%hd1432014360%_)))))
                                          (declare (not safe))
                                          (_%$%g1445614655%_
                                           __tmp24044)))))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop1432814382%_ _%$%target1432514376%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g1431114339%_ _%$%g1431214343%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1431114339%_
                                                   _%$%g1431214343%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1431114339%_
                                           _%$%g1431214343%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1431114339%_ _%$%g1431214343%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1431114339%_ _%$%g1431214343%_))))))
            (declare (not safe))
            (_%$%g1431014659%_ _%stx14305%_)))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#begin0|
      (lambda (_%$stx14679%_)
        (let* ((_%__stx2232222324%_ _%$stx14679%_)
               (_%$%g1468414715%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2232222324%_))))
          (let ((_%__kont2232522326%_
                 (lambda (_%$%g1468614825%_) _%$%g1468614825%_))
                (_%__kont2232722328%_
                 (lambda (_%$%g1469314770%_ _%$%g1469414772%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons (cons (gx#datum->syntax '#f '$r)
                                     (cons _%$%g1469414772%_ '()))
                               (cons (cons (gx#datum->syntax '#f '%#expression)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'begin)
                                                       (foldr (lambda (_%$%g1478914792%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1479014795%_)
                        (cons _%$%g1478914792%_ _%$%g1479014795%_))
                      '()
                      _%$%g1469314770%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))
                                     (cons (gx#datum->syntax '#f '$r)
                                           '())))))))
            (let* ((_%__match2236522366%_
                    (lambda (_%$%e1469514722%_
                             _%$%hd1469614726%_
                             _%$%tl1469714729%_
                             _%$%e1469814732%_
                             _%$%hd1469914736%_
                             _%$%tl1470014739%_
                             _%__splice2232922330%_
                             _%$%target1470114742%_
                             _%$%tl1470314745%_)
                      (letrec ((_%$%loop1470414748%_
                                (lambda (_%$%hd1470214752%_
                                         _%$%rest1470814755%_)
                                  (if (gx#stx-pair? _%$%hd1470214752%_)
                                      (let ((_%$%e1470514757%_
                                             (gx#syntax-e _%$%hd1470214752%_)))
                                        (let ((_%$%lp-tl1470714764%_
                                               (##cdr _%$%e1470514757%_))
                                              (_%$%lp-hd1470614761%_
                                               (##car _%$%e1470514757%_)))
                                          (let ((__tmp24045
                                                 (cons _%$%lp-hd1470614761%_
                                                       _%$%rest1470814755%_)))
                                            (declare (not safe))
                                            (_%$%loop1470414748%_
                                             _%$%lp-tl1470714764%_
                                             __tmp24045))))
                                      (let ((_%$%rest1470914767%_
                                             (reverse _%$%rest1470814755%_)))
                                        (_%__kont2232722328%_
                                         _%$%rest1470914767%_
                                         _%$%hd1469914736%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1470414748%_ _%$%target1470114742%_ '())))))
                   (_%__match2235722358%_
                    (lambda (_%$%e1469514722%_
                             _%$%hd1469614726%_
                             _%$%tl1469714729%_
                             _%$%e1469814732%_
                             _%$%hd1469914736%_
                             _%$%tl1470014739%_)
                      (if (gx#stx-pair/null? _%$%tl1470014739%_)
                          (let ((_%__splice2232922330%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1470014739%_
                                  '0)))
                            (let ((_%$%tl1470314745%_
                                   (##vector-ref _%__splice2232922330%_ '1))
                                  (_%$%target1470114742%_
                                   (##vector-ref _%__splice2232922330%_ '0)))
                              (if (gx#stx-null? _%$%tl1470314745%_)
                                  (_%__match2236522366%_
                                   _%$%e1469514722%_
                                   _%$%hd1469614726%_
                                   _%$%tl1469714729%_
                                   _%$%e1469814732%_
                                   _%$%hd1469914736%_
                                   _%$%tl1470014739%_
                                   _%__splice2232922330%_
                                   _%$%target1470114742%_
                                   _%$%tl1470314745%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1468414715%_)))))
                          (let () (declare (not safe)) (_%$%g1468414715%_))))))
              (if (gx#stx-pair? _%__stx2232222324%_)
                  (let ((_%$%e1468714805%_ (gx#syntax-e _%__stx2232222324%_)))
                    (let ((_%$%tl1468914812%_ (##cdr _%$%e1468714805%_))
                          (_%$%hd1468814809%_ (##car _%$%e1468714805%_)))
                      (if (gx#stx-pair? _%$%tl1468914812%_)
                          (let ((_%$%e1469014815%_
                                 (gx#syntax-e _%$%tl1468914812%_)))
                            (let ((_%$%tl1469214822%_
                                   (##cdr _%$%e1469014815%_))
                                  (_%$%hd1469114819%_
                                   (##car _%$%e1469014815%_)))
                              (if (gx#stx-null? _%$%tl1469214822%_)
                                  (_%__kont2232522326%_ _%$%hd1469114819%_)
                                  (_%__match2235722358%_
                                   _%$%e1468714805%_
                                   _%$%hd1468814809%_
                                   _%$%tl1468914812%_
                                   _%$%e1469014815%_
                                   _%$%hd1469114819%_
                                   _%$%tl1469214822%_))))
                          (let () (declare (not safe)) (_%$%g1468414715%_)))))
                  (let () (declare (not safe)) (_%$%g1468414715%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#rec|
      (lambda (_%$stx14843%_)
        (let* ((_%__stx2236822370%_ _%$stx14843%_)
               (_%$%g1484914902%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2236822370%_))))
          (let ((_%__kont2237122372%_
                 (lambda (_%$%g1485115102%_ _%$%g1485215104%_)
                   (cons (gx#datum->syntax '#f 'letrec)
                         (cons (cons (cons _%$%g1485215104%_
                                           (cons _%$%g1485115102%_ '()))
                                     '())
                               (cons _%$%g1485215104%_ '())))))
                (_%__kont2237322374%_
                 (lambda (_%$%g1486215046%_ _%$%g1486315048%_)
                   (cons (gx#datum->syntax '#f 'letrec-values)
                         (cons (cons (cons _%$%g1486315048%_
                                           (cons _%$%g1486215046%_ '()))
                                     '())
                               (cons (cons (gx#datum->syntax '#f 'values)
                                           _%$%g1486315048%_)
                                     '())))))
                (_%__kont2237522376%_
                 (lambda (_%$%g1487614967%_
                          _%$%g1487714969%_
                          _%$%g1487814970%_)
                   (cons (gx#datum->syntax '#f 'letrec)
                         (cons (cons (cons _%$%g1487814970%_
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'lambda)
                                                       (cons _%$%g1487714969%_
                                                             (foldr (lambda (_%$%g1499014993%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g1499114996%_)
                              (cons _%$%g1499014993%_ _%$%g1499114996%_))
                            '()
                            _%$%g1487614967%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))
                                     '())
                               (cons _%$%g1487814970%_ '()))))))
            (let* ((_%__match2245522456%_
                    (lambda (_%$%e1487914909%_
                             _%$%hd1488014913%_
                             _%$%tl1488114916%_
                             _%$%e1488214919%_
                             _%$%hd1488314923%_
                             _%$%tl1488414926%_
                             _%$%e1488514929%_
                             _%$%hd1488614933%_
                             _%$%tl1488714936%_
                             _%__splice2237722378%_
                             _%$%target1488814939%_
                             _%$%tl1489014942%_)
                      (letrec ((_%$%loop1489114945%_
                                (lambda (_%$%hd1488914949%_
                                         _%$%body1489514952%_)
                                  (if (gx#stx-pair? _%$%hd1488914949%_)
                                      (let ((_%$%e1489214954%_
                                             (gx#syntax-e _%$%hd1488914949%_)))
                                        (let ((_%$%lp-tl1489414961%_
                                               (##cdr _%$%e1489214954%_))
                                              (_%$%lp-hd1489314958%_
                                               (##car _%$%e1489214954%_)))
                                          (let ((__tmp24046
                                                 (cons _%$%lp-hd1489314958%_
                                                       _%$%body1489514952%_)))
                                            (declare (not safe))
                                            (_%$%loop1489114945%_
                                             _%$%lp-tl1489414961%_
                                             __tmp24046))))
                                      (let ((_%$%body1489614964%_
                                             (reverse _%$%body1489514952%_)))
                                        (let ((_%$%g1487614967%_
                                               _%$%body1489614964%_)
                                              (_%$%g1487714969%_
                                               _%$%tl1488714936%_)
                                              (_%$%g1487814970%_
                                               _%$%hd1488614933%_))
                                          (if (gx#identifier?
                                               _%$%g1487814970%_)
                                              (_%__kont2237522376%_
                                               _%$%g1487614967%_
                                               _%$%g1487714969%_
                                               _%$%g1487814970%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1484914902%_)))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1489114945%_ _%$%target1488814939%_ '())))))
                   (_%__match2244722448%_
                    (lambda (_%$%e1487914909%_
                             _%$%hd1488014913%_
                             _%$%tl1488114916%_
                             _%$%e1488214919%_
                             _%$%hd1488314923%_
                             _%$%tl1488414926%_
                             _%$%e1488514929%_
                             _%$%hd1488614933%_
                             _%$%tl1488714936%_)
                      (if (gx#stx-pair/null? _%$%tl1488414926%_)
                          (let ((_%__splice2237722378%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1488414926%_
                                  '0)))
                            (let ((_%$%tl1489014942%_
                                   (##vector-ref _%__splice2237722378%_ '1))
                                  (_%$%target1488814939%_
                                   (##vector-ref _%__splice2237722378%_ '0)))
                              (if (gx#stx-null? _%$%tl1489014942%_)
                                  (_%__match2245522456%_
                                   _%$%e1487914909%_
                                   _%$%hd1488014913%_
                                   _%$%tl1488114916%_
                                   _%$%e1488214919%_
                                   _%$%hd1488314923%_
                                   _%$%tl1488414926%_
                                   _%$%e1488514929%_
                                   _%$%hd1488614933%_
                                   _%$%tl1488714936%_
                                   _%__splice2237722378%_
                                   _%$%target1488814939%_
                                   _%$%tl1489014942%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1484914902%_)))))
                          (let () (declare (not safe)) (_%$%g1484914902%_)))))
                   (_%__match2242922430%_
                    (lambda (_%$%e1486415006%_
                             _%$%hd1486515010%_
                             _%$%tl1486615013%_
                             _%$%e1486715016%_
                             _%$%hd1486815020%_
                             _%$%tl1486915023%_
                             _%$%e1487015026%_
                             _%$%hd1487115030%_
                             _%$%tl1487215033%_
                             _%$%e1487315036%_
                             _%$%hd1487415040%_
                             _%$%tl1487515043%_)
                      (let ((_%$%g1486215046%_ _%$%hd1487415040%_)
                            (_%$%g1486315048%_ _%$%tl1487215033%_))
                        (if (gx#identifier-list? _%$%g1486315048%_)
                            (_%__kont2237322374%_
                             _%$%g1486215046%_
                             _%$%g1486315048%_)
                            (_%__match2244722448%_
                             _%$%e1486415006%_
                             _%$%hd1486515010%_
                             _%$%tl1486615013%_
                             _%$%e1486715016%_
                             _%$%hd1486815020%_
                             _%$%tl1486915023%_
                             _%$%e1487015026%_
                             _%$%hd1487115030%_
                             _%$%tl1487215033%_)))))
                   (_%__match2241122412%_
                    (lambda (_%$%e1486415006%_
                             _%$%hd1486515010%_
                             _%$%tl1486615013%_
                             _%$%e1486715016%_
                             _%$%hd1486815020%_
                             _%$%tl1486915023%_)
                      (if (gx#stx-pair? _%$%hd1486815020%_)
                          (let ((_%$%e1487015026%_
                                 (gx#syntax-e _%$%hd1486815020%_)))
                            (let ((_%$%tl1487215033%_
                                   (##cdr _%$%e1487015026%_))
                                  (_%$%hd1487115030%_
                                   (##car _%$%e1487015026%_)))
                              (if (gx#identifier? _%$%hd1487115030%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24047_|
                                       _%$%hd1487115030%_)
                                      (if (gx#stx-pair? _%$%tl1486915023%_)
                                          (let ((_%$%e1487315036%_
                                                 (gx#syntax-e
                                                  _%$%tl1486915023%_)))
                                            (let ((_%$%tl1487515043%_
                                                   (##cdr _%$%e1487315036%_))
                                                  (_%$%hd1487415040%_
                                                   (##car _%$%e1487315036%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1487515043%_)
                                                  (_%__match2242922430%_
                                                   _%$%e1486415006%_
                                                   _%$%hd1486515010%_
                                                   _%$%tl1486615013%_
                                                   _%$%e1486715016%_
                                                   _%$%hd1486815020%_
                                                   _%$%tl1486915023%_
                                                   _%$%e1487015026%_
                                                   _%$%hd1487115030%_
                                                   _%$%tl1487215033%_
                                                   _%$%e1487315036%_
                                                   _%$%hd1487415040%_
                                                   _%$%tl1487515043%_)
                                                  (_%__match2244722448%_
                                                   _%$%e1486415006%_
                                                   _%$%hd1486515010%_
                                                   _%$%tl1486615013%_
                                                   _%$%e1486715016%_
                                                   _%$%hd1486815020%_
                                                   _%$%tl1486915023%_
                                                   _%$%e1487015026%_
                                                   _%$%hd1487115030%_
                                                   _%$%tl1487215033%_))))
                                          (_%__match2244722448%_
                                           _%$%e1486415006%_
                                           _%$%hd1486515010%_
                                           _%$%tl1486615013%_
                                           _%$%e1486715016%_
                                           _%$%hd1486815020%_
                                           _%$%tl1486915023%_
                                           _%$%e1487015026%_
                                           _%$%hd1487115030%_
                                           _%$%tl1487215033%_))
                                      (_%__match2244722448%_
                                       _%$%e1486415006%_
                                       _%$%hd1486515010%_
                                       _%$%tl1486615013%_
                                       _%$%e1486715016%_
                                       _%$%hd1486815020%_
                                       _%$%tl1486915023%_
                                       _%$%e1487015026%_
                                       _%$%hd1487115030%_
                                       _%$%tl1487215033%_))
                                  (_%__match2244722448%_
                                   _%$%e1486415006%_
                                   _%$%hd1486515010%_
                                   _%$%tl1486615013%_
                                   _%$%e1486715016%_
                                   _%$%hd1486815020%_
                                   _%$%tl1486915023%_
                                   _%$%e1487015026%_
                                   _%$%hd1487115030%_
                                   _%$%tl1487215033%_))))
                          (let () (declare (not safe)) (_%$%g1484914902%_)))))
                   (_%__match2239922400%_
                    (lambda (_%$%e1485315072%_
                             _%$%hd1485415076%_
                             _%$%tl1485515079%_
                             _%$%e1485615082%_
                             _%$%hd1485715086%_
                             _%$%tl1485815089%_
                             _%$%e1485915092%_
                             _%$%hd1486015096%_
                             _%$%tl1486115099%_)
                      (let ((_%$%g1485115102%_ _%$%hd1486015096%_)
                            (_%$%g1485215104%_ _%$%hd1485715086%_))
                        (if (gx#identifier? _%$%g1485215104%_)
                            (_%__kont2237122372%_
                             _%$%g1485115102%_
                             _%$%g1485215104%_)
                            (_%__match2241122412%_
                             _%$%e1485315072%_
                             _%$%hd1485415076%_
                             _%$%tl1485515079%_
                             _%$%e1485615082%_
                             _%$%hd1485715086%_
                             _%$%tl1485815089%_))))))
              (if (gx#stx-pair? _%__stx2236822370%_)
                  (let ((_%$%e1485315072%_ (gx#syntax-e _%__stx2236822370%_)))
                    (let ((_%$%tl1485515079%_ (##cdr _%$%e1485315072%_))
                          (_%$%hd1485415076%_ (##car _%$%e1485315072%_)))
                      (if (gx#stx-pair? _%$%tl1485515079%_)
                          (let ((_%$%e1485615082%_
                                 (gx#syntax-e _%$%tl1485515079%_)))
                            (let ((_%$%tl1485815089%_
                                   (##cdr _%$%e1485615082%_))
                                  (_%$%hd1485715086%_
                                   (##car _%$%e1485615082%_)))
                              (if (gx#stx-pair? _%$%tl1485815089%_)
                                  (let ((_%$%e1485915092%_
                                         (gx#syntax-e _%$%tl1485815089%_)))
                                    (let ((_%$%tl1486115099%_
                                           (##cdr _%$%e1485915092%_))
                                          (_%$%hd1486015096%_
                                           (##car _%$%e1485915092%_)))
                                      (if (gx#stx-null? _%$%tl1486115099%_)
                                          (_%__match2239922400%_
                                           _%$%e1485315072%_
                                           _%$%hd1485415076%_
                                           _%$%tl1485515079%_
                                           _%$%e1485615082%_
                                           _%$%hd1485715086%_
                                           _%$%tl1485815089%_
                                           _%$%e1485915092%_
                                           _%$%hd1486015096%_
                                           _%$%tl1486115099%_)
                                          (_%__match2241122412%_
                                           _%$%e1485315072%_
                                           _%$%hd1485415076%_
                                           _%$%tl1485515079%_
                                           _%$%e1485615082%_
                                           _%$%hd1485715086%_
                                           _%$%tl1485815089%_))))
                                  (_%__match2241122412%_
                                   _%$%e1485315072%_
                                   _%$%hd1485415076%_
                                   _%$%tl1485515079%_
                                   _%$%e1485615082%_
                                   _%$%hd1485715086%_
                                   _%$%tl1485815089%_))))
                          (let () (declare (not safe)) (_%$%g1484914902%_)))))
                  (let () (declare (not safe)) (_%$%g1484914902%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#alet|
      (lambda (_%$stx15124%_)
        (let* ((_%$%g1512815139%_
                (lambda (_%$%g1512915135%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1512915135%_)))
               (_%$%g1512715168%_
                (lambda (_%$%g1512915143%_)
                  (if (gx#stx-pair? _%$%g1512915143%_)
                      (let ((_%$%e1513115146%_
                             (gx#syntax-e _%$%g1512915143%_)))
                        (let ((_%$%hd1513215150%_ (##car _%$%e1513115146%_))
                              (_%$%tl1513315153%_ (##cdr _%$%e1513115146%_)))
                          (cons (gx#datum->syntax '#f '~alet)
                                (cons (gx#datum->syntax '#f 'let)
                                      _%$%tl1513315153%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1512815139%_ _%$%g1512915143%_))))))
          (declare (not safe))
          (_%$%g1512715168%_ _%$stx15124%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~alet|
      (lambda (_%stx15172%_)
        (letrec ((_%let-bind?15175%_
                  (lambda (_%x15996%_)
                    (let* ((_%__stx2245822460%_ _%x15996%_)
                           (_%$%g1600116020%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx2245822460%_))))
                      (let ((_%__kont2246122462%_
                             (lambda (_%$%g1600316088%_ _%$%g1600416090%_)
                               (let ()
                                 (declare (not safe))
                                 (_%let-head?15178%_ _%$%g1600416090%_))))
                            (_%__kont2246322464%_
                             (lambda (_%$%g1601116048%_) '#t))
                            (_%__kont2246522466%_ (lambda () '#f)))
                        (let ((_%__match2248722488%_
                               (lambda (_%$%e1601216038%_
                                        _%$%hd1601316042%_
                                        _%$%tl1601416045%_)
                                 (if (gx#stx-null? _%$%tl1601416045%_)
                                     (_%__kont2246322464%_ _%$%hd1601316042%_)
                                     (_%__kont2246522466%_)))))
                          (if (gx#stx-pair? _%__stx2245822460%_)
                              (let ((_%$%e1600516068%_
                                     (gx#syntax-e _%__stx2245822460%_)))
                                (let ((_%$%tl1600716075%_
                                       (##cdr _%$%e1600516068%_))
                                      (_%$%hd1600616072%_
                                       (##car _%$%e1600516068%_)))
                                  (if (gx#stx-pair? _%$%tl1600716075%_)
                                      (let ((_%$%e1600816078%_
                                             (gx#syntax-e _%$%tl1600716075%_)))
                                        (let ((_%$%tl1601016085%_
                                               (##cdr _%$%e1600816078%_))
                                              (_%$%hd1600916082%_
                                               (##car _%$%e1600816078%_)))
                                          (if (gx#stx-null? _%$%tl1601016085%_)
                                              (_%__kont2246122462%_
                                               _%$%hd1600916082%_
                                               _%$%hd1600616072%_)
                                              (_%__kont2246522466%_))))
                                      (_%__match2248722488%_
                                       _%$%e1600516068%_
                                       _%$%hd1600616072%_
                                       _%$%tl1600716075%_))))
                              (_%__kont2246522466%_)))))))
                 (_%let-bind15177%_
                  (lambda (_%x15898%_)
                    (let* ((_%__stx2249222494%_ _%x15898%_)
                           (_%$%g1590215921%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx2249222494%_))))
                      (let ((_%__kont2249522496%_
                             (lambda (_%$%g1590415977%_ _%$%g1590515979%_)
                               _%x15898%_))
                            (_%__kont2249722498%_
                             (lambda (_%$%g1591215938%_)
                               (cons (gx#datum->syntax '#f '_)
                                     (cons _%$%g1591215938%_ '())))))
                        (let ((_%__match2251922520%_
                               (lambda (_%$%e1591315928%_
                                        _%$%hd1591415932%_
                                        _%$%tl1591515935%_)
                                 (if (gx#stx-null? _%$%tl1591515935%_)
                                     (_%__kont2249722498%_ _%$%hd1591415932%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1590215921%_))))))
                          (if (gx#stx-pair? _%__stx2249222494%_)
                              (let ((_%$%e1590615957%_
                                     (gx#syntax-e _%__stx2249222494%_)))
                                (let ((_%$%tl1590815964%_
                                       (##cdr _%$%e1590615957%_))
                                      (_%$%hd1590715961%_
                                       (##car _%$%e1590615957%_)))
                                  (if (gx#stx-pair? _%$%tl1590815964%_)
                                      (let ((_%$%e1590915967%_
                                             (gx#syntax-e _%$%tl1590815964%_)))
                                        (let ((_%$%tl1591115974%_
                                               (##cdr _%$%e1590915967%_))
                                              (_%$%hd1591015971%_
                                               (##car _%$%e1590915967%_)))
                                          (if (gx#stx-null? _%$%tl1591115974%_)
                                              (_%__kont2249522496%_
                                               _%$%hd1591015971%_
                                               _%$%hd1590715961%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1590215921%_)))))
                                      (_%__match2251922520%_
                                       _%$%e1590615957%_
                                       _%$%hd1590715961%_
                                       _%$%tl1590815964%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1590215921%_))))))))
                 (_%let-head?15178%_
                  (lambda (_%x15838%_)
                    (let* ((_%__stx2252422526%_ _%x15838%_)
                           (_%$%g1584215853%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx2252422526%_))))
                      (let ((_%__kont2252722528%_
                             (lambda (_%$%g1584415881%_)
                               (gx#stx-andmap
                                gx#identifier?
                                _%$%g1584415881%_)))
                            (_%__kont2252922530%_
                             (lambda () (gx#identifier? _%x15838%_))))
                        (if (gx#stx-pair? _%__stx2252422526%_)
                            (let ((_%$%e1584515871%_
                                   (gx#syntax-e _%__stx2252422526%_)))
                              (let ((_%$%tl1584715878%_
                                     (##cdr _%$%e1584515871%_))
                                    (_%$%hd1584615875%_
                                     (##car _%$%e1584515871%_)))
                                (if (gx#identifier? _%$%hd1584615875%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/sugar~Sugar-2[1]#_g24048_|
                                         _%$%hd1584615875%_)
                                        (_%__kont2252722528%_
                                         _%$%tl1584715878%_)
                                        (_%__kont2252922530%_))
                                    (_%__kont2252922530%_))))
                            (_%__kont2252922530%_)))))))
          (let* ((_%__stx2254422546%_ _%stx15172%_)
                 (_%$%g1518215266%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx2254422546%_))))
            (let ((_%__kont2254722548%_
                   (lambda (_%$%g1518415807%_
                            _%$%g1518515809%_
                            _%$%g1518615810%_
                            _%$%g1518715811%_
                            _%$%g1518815812%_)
                     (cons _%$%g1518815812%_
                           (cons _%$%g1518715811%_
                                 (cons (cons (cons _%$%g1518615810%_
                                                   (cons _%$%g1518515809%_
                                                         '()))
                                             '())
                                       _%$%g1518415807%_)))))
                  (_%__kont2254922550%_
                   (lambda (_%$%g1520415715%_
                            _%$%g1520515717%_
                            _%$%g1520615718%_)
                     (cons (gx#datum->syntax '#f 'and)
                           (cons _%$%g1520515717%_
                                 (cons (cons (gx#datum->syntax '#f 'let)
                                             (cons '()
                                                   (foldr (lambda (_%$%g1574115744%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g1574215747%_)
                    (cons _%$%g1574115744%_ _%$%g1574215747%_))
                  '()
                  _%$%g1520415715%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       '())))))
                  (_%__kont2255322554%_
                   (lambda (_%$%g1523115359%_
                            _%$%g1523215361%_
                            _%$%g1523315362%_)
                     (let* ((_%$%g1539615422%_
                             (lambda (_%$%g1539715418%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g1539715418%_)))
                            (_%$%g1539515618%_
                             (lambda (_%$%g1539715426%_)
                               (if (gx#stx-pair/null? _%$%g1539715426%_)
                                   (let ((_g24049_
                                          (gx#syntax-split-splice
                                           _%$%g1539715426%_
                                           '0)))
                                     (begin
                                       (let ((_g24050_
                                              (if (##values? _g24049_)
                                                  (##values-length _g24049_)
                                                  1)))
                                         (if (not (##fx= _g24050_ 2))
                                             (error "Context expects 2 values"
                                                    _g24050_)))
                                       (let ((_%$%target1540015429%_
                                              (##values-ref _g24049_ 0))
                                             (_%$%tl1540215432%_
                                              (##values-ref _g24049_ 1)))
                                         (if (gx#stx-null? _%$%tl1540215432%_)
                                             (letrec ((_%$%loop1540315435%_
                                                       (lambda (_%$%hd1540115439%_
                                                                _%$%e1540715442%_
                                                                _%$%hd1540815443%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd1540115439%_)
                                                             (let ((_%$%e1540415445%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd1540115439%_)))
                       (let ((_%$%lp-hd1540515449%_ (##car _%$%e1540415445%_))
                             (_%$%lp-tl1540615452%_ (##cdr _%$%e1540415445%_)))
                         (if (gx#stx-pair? _%$%lp-hd1540515449%_)
                             (let ((_%$%e1541115455%_
                                    (gx#syntax-e _%$%lp-hd1540515449%_)))
                               (let ((_%$%hd1541215459%_
                                      (##car _%$%e1541115455%_))
                                     (_%$%tl1541315462%_
                                      (##cdr _%$%e1541115455%_)))
                                 (if (gx#stx-pair? _%$%tl1541315462%_)
                                     (let ((_%$%e1541415465%_
                                            (gx#syntax-e _%$%tl1541315462%_)))
                                       (let ((_%$%hd1541515469%_
                                              (##car _%$%e1541415465%_))
                                             (_%$%tl1541615472%_
                                              (##cdr _%$%e1541415465%_)))
                                         (if (gx#stx-null? _%$%tl1541615472%_)
                                             (let ((__tmp24052
                                                    (cons _%$%hd1541515469%_
                                                          _%$%e1540715442%_))
                                                   (__tmp24051
                                                    (cons _%$%hd1541215459%_
                                                          _%$%hd1540815443%_)))
                                               (declare (not safe))
                                               (_%$%loop1540315435%_
                                                _%$%lp-tl1540615452%_
                                                __tmp24052
                                                __tmp24051))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g1539615422%_
                                                _%$%g1539715426%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1539615422%_
                                        _%$%g1539715426%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g1539615422%_ _%$%g1539715426%_)))))
                     (let ((_%$%e1540915475%_ (reverse _%$%e1540715442%_))
                           (_%$%hd1541015477%_ (reverse _%$%hd1540815443%_)))
                       (let* ((_%$%g1549715514%_
                               (lambda (_%$%g1549815510%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g1549815510%_)))
                              (_%$%g1549615606%_
                               (lambda (_%$%g1549815518%_)
                                 (if (gx#stx-pair/null? _%$%g1549815518%_)
                                     (let ((_g24053_
                                            (gx#syntax-split-splice
                                             _%$%g1549815518%_
                                             '0)))
                                       (begin
                                         (let ((_g24054_
                                                (if (##values? _g24053_)
                                                    (##values-length _g24053_)
                                                    1)))
                                           (if (not (##fx= _g24054_ 2))
                                               (error "Context expects 2 values"
                                                      _g24054_)))
                                         (let ((_%$%target1550015521%_
                                                (##values-ref _g24053_ 0))
                                               (_%$%tl1550215524%_
                                                (##values-ref _g24053_ 1)))
                                           (if (gx#stx-null?
                                                _%$%tl1550215524%_)
                                               (letrec ((_%$%loop1550315527%_
                                                         (lambda (_%$%hd1550115531%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%$e1550715534%_)
                   (if (gx#stx-pair? _%$%hd1550115531%_)
                       (let ((_%$%e1550415536%_
                              (gx#syntax-e _%$%hd1550115531%_)))
                         (let ((_%$%lp-hd1550515540%_
                                (##car _%$%e1550415536%_))
                               (_%$%lp-tl1550615543%_
                                (##cdr _%$%e1550415536%_)))
                           (let ((__tmp24055
                                  (cons _%$%lp-hd1550515540%_
                                        _%$%$e1550715534%_)))
                             (declare (not safe))
                             (_%$%loop1550315527%_
                              _%$%lp-tl1550615543%_
                              __tmp24055))))
                       (let ((_%$%$e1550815546%_ (reverse _%$%$e1550715534%_)))
                         (cons _%$%g1523315362%_
                               (cons (begin
                                       (gx#syntax-check-splice-targets
                                        _%$%e1540915475%_
                                        _%$%$e1550815546%_)
                                       (foldr (lambda (_%$%g1556715578%_
                                                       _%$%g1556815581%_
                                                       _%$%g1556915583%_)
                                                (cons (cons _%$%g1556815581%_
                                                            (cons _%$%g1556715578%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              _%$%g1556915583%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()
                                              _%$%e1540915475%_
                                              _%$%$e1550815546%_))
                                     (cons (cons (gx#datum->syntax '#f 'and)
                                                 (foldr (lambda (_%$%g1557015586%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1557115589%_)
                  (cons _%$%g1557015586%_ _%$%g1557115589%_))
                (cons (cons _%$%g1523315362%_
                            (cons (begin
                                    (gx#syntax-check-splice-targets
                                     _%$%$e1550815546%_
                                     _%$%hd1541015477%_)
                                    (foldr (lambda (_%$%g1557215592%_
                                                    _%$%g1557315595%_
                                                    _%$%g1557415597%_)
                                             (cons (cons _%$%g1557315595%_
                                                         (cons _%$%g1557215592%_
                                                               '()))
                                                   _%$%g1557415597%_))
                                           '()
                                           _%$%$e1550815546%_
                                           _%$%hd1541015477%_))
                                  (foldr (lambda (_%$%g1557515600%_
                                                  _%$%g1557615603%_)
                                           (cons _%$%g1557515600%_
                                                 _%$%g1557615603%_))
                                         '()
                                         _%$%g1523115359%_)))
                      '())
                _%$%$e1550815546%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1550315527%_
                                                    _%$%target1550015521%_
                                                    '())))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g1549715514%_
                                                  _%$%g1549815518%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1549715514%_
                                        _%$%g1549815518%_)))))
                              (__tmp24056
                               (gx#gentemps
                                (foldr (lambda (_%$%g1560915612%_
                                                _%$%g1561015615%_)
                                         (cons _%$%g1560915612%_
                                               _%$%g1561015615%_))
                                       '()
                                       _%$%hd1541015477%_))))
                         (declare (not safe))
                         (_%$%g1549615606%_ __tmp24056)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop1540315435%_
                                                  _%$%target1540015429%_
                                                  '()
                                                  '())))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g1539615422%_
                                                _%$%g1539715426%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g1539615422%_ _%$%g1539715426%_)))))
                            (__tmp24057
                             (gx#stx-map
                              _%let-bind15177%_
                              (foldr (lambda (_%$%g1562115624%_
                                              _%$%g1562215627%_)
                                       (cons _%$%g1562115624%_
                                             _%$%g1562215627%_))
                                     '()
                                     _%$%g1523215361%_))))
                       (declare (not safe))
                       (_%$%g1539515618%_ __tmp24057)))))
              (let* ((_%__match2265922660%_
                      (lambda (_%$%e1523415273%_
                               _%$%hd1523515277%_
                               _%$%tl1523615280%_
                               _%$%e1523715283%_
                               _%$%hd1523815287%_
                               _%$%tl1523915290%_
                               _%$%e1524015293%_
                               _%$%hd1524115297%_
                               _%$%tl1524215300%_
                               _%__splice2255522556%_
                               _%$%target1524315303%_
                               _%$%tl1524515306%_)
                        (letrec ((_%$%loop1524615309%_
                                  (lambda (_%$%hd1524415313%_
                                           _%$%clause1525015316%_)
                                    (if (gx#stx-pair? _%$%hd1524415313%_)
                                        (let ((_%$%e1524715318%_
                                               (gx#syntax-e
                                                _%$%hd1524415313%_)))
                                          (let ((_%$%lp-tl1524915325%_
                                                 (##cdr _%$%e1524715318%_))
                                                (_%$%lp-hd1524815322%_
                                                 (##car _%$%e1524715318%_)))
                                            (let ((__tmp24058
                                                   (cons _%$%lp-hd1524815322%_
                                                         _%$%clause1525015316%_)))
                                              (declare (not safe))
                                              (_%$%loop1524615309%_
                                               _%$%lp-tl1524915325%_
                                               __tmp24058))))
                                        (let ((_%$%clause1525115328%_
                                               (reverse _%$%clause1525015316%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl1524215300%_)
                                              (let ((_%__splice2255722558%_
                                                     (gx#syntax-split-splice->vector
                                                      _%$%tl1524215300%_
                                                      '0)))
                                                (let ((_%$%tl1525415334%_
                                                       (##vector-ref
                                                        _%__splice2255722558%_
                                                        '1))
                                                      (_%$%target1525215331%_
                                                       (##vector-ref
                                                        _%__splice2255722558%_
                                                        '0)))
                                                  (if (gx#stx-null?
                                                       _%$%tl1525415334%_)
                                                      (letrec ((_%$%loop1525515337%_
                                                                (lambda (_%$%hd1525315341%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%body1525915344%_)
                          (if (gx#stx-pair? _%$%hd1525315341%_)
                              (let ((_%$%e1525615346%_
                                     (gx#syntax-e _%$%hd1525315341%_)))
                                (let ((_%$%lp-tl1525815353%_
                                       (##cdr _%$%e1525615346%_))
                                      (_%$%lp-hd1525715350%_
                                       (##car _%$%e1525615346%_)))
                                  (let ((__tmp24059
                                         (cons _%$%lp-hd1525715350%_
                                               _%$%body1525915344%_)))
                                    (declare (not safe))
                                    (_%$%loop1525515337%_
                                     _%$%lp-tl1525815353%_
                                     __tmp24059))))
                              (let ((_%$%body1526015356%_
                                     (reverse _%$%body1525915344%_)))
                                (let ((_%$%g1523115359%_ _%$%body1526015356%_)
                                      (_%$%g1523215361%_
                                       _%$%clause1525115328%_)
                                      (_%$%g1523315362%_ _%$%hd1523815287%_))
                                  (if (gx#stx-andmap
                                       _%let-bind?15175%_
                                       (foldr (lambda (_%$%g1538715390%_
                                                       _%$%g1538815393%_)
                                                (cons _%$%g1538715390%_
                                                      _%$%g1538815393%_))
                                              '()
                                              _%$%g1523215361%_))
                                      (_%__kont2255322554%_
                                       _%$%g1523115359%_
                                       _%$%g1523215361%_
                                       _%$%g1523315362%_)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1518215266%_)))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop1525515337%_ _%$%target1525215331%_ '())))
              (let () (declare (not safe)) (_%$%g1518215266%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1518215266%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop1524615309%_
                             _%$%target1524315303%_
                             '())))))
                     (_%__match2265122652%_
                      (lambda (_%$%e1523415273%_
                               _%$%hd1523515277%_
                               _%$%tl1523615280%_
                               _%$%e1523715283%_
                               _%$%hd1523815287%_
                               _%$%tl1523915290%_
                               _%$%e1524015293%_
                               _%$%hd1524115297%_
                               _%$%tl1524215300%_)
                        (if (gx#stx-pair/null? _%$%hd1524115297%_)
                            (let ((_%__splice2255522556%_
                                   (gx#syntax-split-splice->vector
                                    _%$%hd1524115297%_
                                    '0)))
                              (let ((_%$%tl1524515306%_
                                     (##vector-ref _%__splice2255522556%_ '1))
                                    (_%$%target1524315303%_
                                     (##vector-ref _%__splice2255522556%_ '0)))
                                (if (gx#stx-null? _%$%tl1524515306%_)
                                    (_%__match2265922660%_
                                     _%$%e1523415273%_
                                     _%$%hd1523515277%_
                                     _%$%tl1523615280%_
                                     _%$%e1523715283%_
                                     _%$%hd1523815287%_
                                     _%$%tl1523915290%_
                                     _%$%e1524015293%_
                                     _%$%hd1524115297%_
                                     _%$%tl1524215300%_
                                     _%__splice2255522556%_
                                     _%$%target1524315303%_
                                     _%$%tl1524515306%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1518215266%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1518215266%_)))))
                     (_%__match2263322634%_
                      (lambda (_%$%e1520715637%_
                               _%$%hd1520815641%_
                               _%$%tl1520915644%_
                               _%$%e1521015647%_
                               _%$%hd1521115651%_
                               _%$%tl1521215654%_
                               _%$%e1521315657%_
                               _%$%hd1521415661%_
                               _%$%tl1521515664%_
                               _%$%e1521615667%_
                               _%$%hd1521715671%_
                               _%$%tl1521815674%_
                               _%$%e1521915677%_
                               _%$%hd1522015681%_
                               _%$%tl1522115684%_
                               _%__splice2255122552%_
                               _%$%target1522215687%_
                               _%$%tl1522415690%_)
                        (letrec ((_%$%loop1522515693%_
                                  (lambda (_%$%hd1522315697%_
                                           _%$%body1522915700%_)
                                    (if (gx#stx-pair? _%$%hd1522315697%_)
                                        (let ((_%$%e1522615702%_
                                               (gx#syntax-e
                                                _%$%hd1522315697%_)))
                                          (let ((_%$%lp-tl1522815709%_
                                                 (##cdr _%$%e1522615702%_))
                                                (_%$%lp-hd1522715706%_
                                                 (##car _%$%e1522615702%_)))
                                            (let ((__tmp24060
                                                   (cons _%$%lp-hd1522715706%_
                                                         _%$%body1522915700%_)))
                                              (declare (not safe))
                                              (_%$%loop1522515693%_
                                               _%$%lp-tl1522815709%_
                                               __tmp24060))))
                                        (let ((_%$%body1523015712%_
                                               (reverse _%$%body1522915700%_)))
                                          (_%__kont2254922550%_
                                           _%$%body1523015712%_
                                           _%$%hd1522015681%_
                                           _%$%hd1521115651%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop1522515693%_
                             _%$%target1522215687%_
                             '())))))
                     (_%__match2261522616%_
                      (lambda (_%$%e1520715637%_
                               _%$%hd1520815641%_
                               _%$%tl1520915644%_
                               _%$%e1521015647%_
                               _%$%hd1521115651%_
                               _%$%tl1521215654%_
                               _%$%e1521315657%_
                               _%$%hd1521415661%_
                               _%$%tl1521515664%_
                               _%$%e1521615667%_
                               _%$%hd1521715671%_
                               _%$%tl1521815674%_)
                        (if (gx#stx-pair? _%$%hd1521715671%_)
                            (let ((_%$%e1521915677%_
                                   (gx#syntax-e _%$%hd1521715671%_)))
                              (let ((_%$%tl1522115684%_
                                     (##cdr _%$%e1521915677%_))
                                    (_%$%hd1522015681%_
                                     (##car _%$%e1521915677%_)))
                                (if (gx#stx-null? _%$%tl1522115684%_)
                                    (if (gx#stx-null? _%$%tl1521815674%_)
                                        (if (gx#stx-pair/null?
                                             _%$%tl1521515664%_)
                                            (let ((_%__splice2255122552%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl1521515664%_
                                                    '0)))
                                              (let ((_%$%tl1522415690%_
                                                     (##vector-ref
                                                      _%__splice2255122552%_
                                                      '1))
                                                    (_%$%target1522215687%_
                                                     (##vector-ref
                                                      _%__splice2255122552%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl1522415690%_)
                                                    (_%__match2263322634%_
                                                     _%$%e1520715637%_
                                                     _%$%hd1520815641%_
                                                     _%$%tl1520915644%_
                                                     _%$%e1521015647%_
                                                     _%$%hd1521115651%_
                                                     _%$%tl1521215654%_
                                                     _%$%e1521315657%_
                                                     _%$%hd1521415661%_
                                                     _%$%tl1521515664%_
                                                     _%$%e1521615667%_
                                                     _%$%hd1521715671%_
                                                     _%$%tl1521815674%_
                                                     _%$%e1521915677%_
                                                     _%$%hd1522015681%_
                                                     _%$%tl1522115684%_
                                                     _%__splice2255122552%_
                                                     _%$%target1522215687%_
                                                     _%$%tl1522415690%_)
                                                    (_%__match2265122652%_
                                                     _%$%e1520715637%_
                                                     _%$%hd1520815641%_
                                                     _%$%tl1520915644%_
                                                     _%$%e1521015647%_
                                                     _%$%hd1521115651%_
                                                     _%$%tl1521215654%_
                                                     _%$%e1521315657%_
                                                     _%$%hd1521415661%_
                                                     _%$%tl1521515664%_))))
                                            (_%__match2265122652%_
                                             _%$%e1520715637%_
                                             _%$%hd1520815641%_
                                             _%$%tl1520915644%_
                                             _%$%e1521015647%_
                                             _%$%hd1521115651%_
                                             _%$%tl1521215654%_
                                             _%$%e1521315657%_
                                             _%$%hd1521415661%_
                                             _%$%tl1521515664%_))
                                        (_%__match2265122652%_
                                         _%$%e1520715637%_
                                         _%$%hd1520815641%_
                                         _%$%tl1520915644%_
                                         _%$%e1521015647%_
                                         _%$%hd1521115651%_
                                         _%$%tl1521215654%_
                                         _%$%e1521315657%_
                                         _%$%hd1521415661%_
                                         _%$%tl1521515664%_))
                                    (_%__match2265122652%_
                                     _%$%e1520715637%_
                                     _%$%hd1520815641%_
                                     _%$%tl1520915644%_
                                     _%$%e1521015647%_
                                     _%$%hd1521115651%_
                                     _%$%tl1521215654%_
                                     _%$%e1521315657%_
                                     _%$%hd1521415661%_
                                     _%$%tl1521515664%_))))
                            (_%__match2265122652%_
                             _%$%e1520715637%_
                             _%$%hd1520815641%_
                             _%$%tl1520915644%_
                             _%$%e1521015647%_
                             _%$%hd1521115651%_
                             _%$%tl1521215654%_
                             _%$%e1521315657%_
                             _%$%hd1521415661%_
                             _%$%tl1521515664%_))))
                     (_%__match2259122592%_
                      (lambda (_%$%e1518915757%_
                               _%$%hd1519015761%_
                               _%$%tl1519115764%_
                               _%$%e1519215767%_
                               _%$%hd1519315771%_
                               _%$%tl1519415774%_
                               _%$%e1519515777%_
                               _%$%hd1519615781%_
                               _%$%tl1519715784%_
                               _%$%e1519815787%_
                               _%$%hd1519915791%_
                               _%$%tl1520015794%_
                               _%$%e1520115797%_
                               _%$%hd1520215801%_
                               _%$%tl1520315804%_)
                        (let ((_%$%g1518415807%_ _%$%tl1519715784%_)
                              (_%$%g1518515809%_ _%$%hd1520215801%_)
                              (_%$%g1518615810%_ _%$%hd1519915791%_)
                              (_%$%g1518715811%_ _%$%hd1519315771%_)
                              (_%$%g1518815812%_ _%$%hd1519015761%_))
                          (if (let ()
                                (declare (not safe))
                                (_%let-head?15178%_ _%$%g1518615810%_))
                              (_%__kont2254722548%_
                               _%$%g1518415807%_
                               _%$%g1518515809%_
                               _%$%g1518615810%_
                               _%$%g1518715811%_
                               _%$%g1518815812%_)
                              (_%__match2261522616%_
                               _%$%e1518915757%_
                               _%$%hd1519015761%_
                               _%$%tl1519115764%_
                               _%$%e1519215767%_
                               _%$%hd1519315771%_
                               _%$%tl1519415774%_
                               _%$%e1519515777%_
                               _%$%hd1519615781%_
                               _%$%tl1519715784%_
                               _%$%e1519815787%_
                               _%$%hd1519915791%_
                               _%$%tl1520015794%_))))))
                (if (gx#stx-pair? _%__stx2254422546%_)
                    (let ((_%$%e1518915757%_
                           (gx#syntax-e _%__stx2254422546%_)))
                      (let ((_%$%tl1519115764%_ (##cdr _%$%e1518915757%_))
                            (_%$%hd1519015761%_ (##car _%$%e1518915757%_)))
                        (if (gx#stx-pair? _%$%tl1519115764%_)
                            (let ((_%$%e1519215767%_
                                   (gx#syntax-e _%$%tl1519115764%_)))
                              (let ((_%$%tl1519415774%_
                                     (##cdr _%$%e1519215767%_))
                                    (_%$%hd1519315771%_
                                     (##car _%$%e1519215767%_)))
                                (if (gx#stx-pair? _%$%tl1519415774%_)
                                    (let ((_%$%e1519515777%_
                                           (gx#syntax-e _%$%tl1519415774%_)))
                                      (let ((_%$%tl1519715784%_
                                             (##cdr _%$%e1519515777%_))
                                            (_%$%hd1519615781%_
                                             (##car _%$%e1519515777%_)))
                                        (if (gx#stx-pair? _%$%hd1519615781%_)
                                            (let ((_%$%e1519815787%_
                                                   (gx#syntax-e
                                                    _%$%hd1519615781%_)))
                                              (let ((_%$%tl1520015794%_
                                                     (##cdr _%$%e1519815787%_))
                                                    (_%$%hd1519915791%_
                                                     (##car _%$%e1519815787%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl1520015794%_)
                                                    (let ((_%$%e1520115797%_
                                                           (gx#syntax-e
                                                            _%$%tl1520015794%_)))
                                                      (let ((_%$%tl1520315804%_
                                                             (##cdr _%$%e1520115797%_))
                                                            (_%$%hd1520215801%_
                                                             (##car _%$%e1520115797%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl1520315804%_)
                                                            (_%__match2259122592%_
                                                             _%$%e1518915757%_
                                                             _%$%hd1519015761%_
                                                             _%$%tl1519115764%_
                                                             _%$%e1519215767%_
                                                             _%$%hd1519315771%_
                                                             _%$%tl1519415774%_
                                                             _%$%e1519515777%_
                                                             _%$%hd1519615781%_
                                                             _%$%tl1519715784%_
                                                             _%$%e1519815787%_
                                                             _%$%hd1519915791%_
                                                             _%$%tl1520015794%_
                                                             _%$%e1520115797%_
                                                             _%$%hd1520215801%_
                                                             _%$%tl1520315804%_)
                                                            (_%__match2261522616%_
                                                             _%$%e1518915757%_
                                                             _%$%hd1519015761%_
                                                             _%$%tl1519115764%_
                                                             _%$%e1519215767%_
                                                             _%$%hd1519315771%_
                                                             _%$%tl1519415774%_
                                                             _%$%e1519515777%_
                                                             _%$%hd1519615781%_
                                                             _%$%tl1519715784%_
                                                             _%$%e1519815787%_
                                                             _%$%hd1519915791%_
                                                             _%$%tl1520015794%_))))
                                                    (_%__match2261522616%_
                                                     _%$%e1518915757%_
                                                     _%$%hd1519015761%_
                                                     _%$%tl1519115764%_
                                                     _%$%e1519215767%_
                                                     _%$%hd1519315771%_
                                                     _%$%tl1519415774%_
                                                     _%$%e1519515777%_
                                                     _%$%hd1519615781%_
                                                     _%$%tl1519715784%_
                                                     _%$%e1519815787%_
                                                     _%$%hd1519915791%_
                                                     _%$%tl1520015794%_))))
                                            (_%__match2265122652%_
                                             _%$%e1518915757%_
                                             _%$%hd1519015761%_
                                             _%$%tl1519115764%_
                                             _%$%e1519215767%_
                                             _%$%hd1519315771%_
                                             _%$%tl1519415774%_
                                             _%$%e1519515777%_
                                             _%$%hd1519615781%_
                                             _%$%tl1519715784%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1518215266%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1518215266%_)))))
                    (let () (declare (not safe)) (_%$%g1518215266%_)))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#alet*|
      (lambda (_%$stx16112%_)
        (let* ((_%$%g1611616127%_
                (lambda (_%$%g1611716123%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1611716123%_)))
               (_%$%g1611516156%_
                (lambda (_%$%g1611716131%_)
                  (if (gx#stx-pair? _%$%g1611716131%_)
                      (let ((_%$%e1611916134%_
                             (gx#syntax-e _%$%g1611716131%_)))
                        (let ((_%$%hd1612016138%_ (##car _%$%e1611916134%_))
                              (_%$%tl1612116141%_ (##cdr _%$%e1611916134%_)))
                          (cons (gx#datum->syntax '#f '~alet*)
                                (cons (gx#datum->syntax '#f 'alet)
                                      _%$%tl1612116141%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1611616127%_ _%$%g1611716131%_))))))
          (declare (not safe))
          (_%$%g1611516156%_ _%$stx16112%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~alet*|
      (lambda (_%$stx16160%_)
        (let* ((_%__stx2266222664%_ _%$stx16160%_)
               (_%$%g1616616229%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2266222664%_))))
          (let ((_%__kont2266522666%_ (lambda (_%$%g1616816473%_) '#t))
                (_%__kont2266722668%_
                 (lambda (_%$%g1617816407%_ _%$%g1617916409%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons '()
                               (foldr (lambda (_%$%g1642716430%_
                                               _%$%g1642816433%_)
                                        (cons _%$%g1642716430%_
                                              _%$%g1642816433%_))
                                      '()
                                      _%$%g1617816407%_)))))
                (_%__kont2267122672%_
                 (lambda (_%$%g1619816304%_
                          _%$%g1619916306%_
                          _%$%g1620016307%_
                          _%$%g1620116308%_
                          _%$%g1620216309%_)
                   (cons _%$%g1620116308%_
                         (cons (cons _%$%g1620016307%_ '())
                               (cons (cons _%$%g1620216309%_
                                           (cons _%$%g1620116308%_
                                                 (cons _%$%g1619916306%_
                                                       (foldr (lambda (_%$%g1633316336%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1633416339%_)
                        (cons _%$%g1633316336%_ _%$%g1633416339%_))
                      '()
                      _%$%g1619816304%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
            (let* ((_%__match2275722758%_
                    (lambda (_%$%e1620316236%_
                             _%$%hd1620416240%_
                             _%$%tl1620516243%_
                             _%$%e1620616246%_
                             _%$%hd1620716250%_
                             _%$%tl1620816253%_
                             _%$%e1620916256%_
                             _%$%hd1621016260%_
                             _%$%tl1621116263%_
                             _%$%e1621216266%_
                             _%$%hd1621316270%_
                             _%$%tl1621416273%_
                             _%__splice2267322674%_
                             _%$%target1621516276%_
                             _%$%tl1621716279%_)
                      (letrec ((_%$%loop1621816282%_
                                (lambda (_%$%hd1621616286%_
                                         _%$%body1622216289%_)
                                  (if (gx#stx-pair? _%$%hd1621616286%_)
                                      (let ((_%$%e1621916291%_
                                             (gx#syntax-e _%$%hd1621616286%_)))
                                        (let ((_%$%lp-tl1622116298%_
                                               (##cdr _%$%e1621916291%_))
                                              (_%$%lp-hd1622016295%_
                                               (##car _%$%e1621916291%_)))
                                          (let ((__tmp24061
                                                 (cons _%$%lp-hd1622016295%_
                                                       _%$%body1622216289%_)))
                                            (declare (not safe))
                                            (_%$%loop1621816282%_
                                             _%$%lp-tl1622116298%_
                                             __tmp24061))))
                                      (let ((_%$%body1622316301%_
                                             (reverse _%$%body1622216289%_)))
                                        (_%__kont2267122672%_
                                         _%$%body1622316301%_
                                         _%$%tl1621416273%_
                                         _%$%hd1621316270%_
                                         _%$%hd1620716250%_
                                         _%$%hd1620416240%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1621816282%_ _%$%target1621516276%_ '())))))
                   (_%__match2274322744%_
                    (lambda (_%$%e1620316236%_
                             _%$%hd1620416240%_
                             _%$%tl1620516243%_
                             _%$%e1620616246%_
                             _%$%hd1620716250%_
                             _%$%tl1620816253%_
                             _%$%e1620916256%_
                             _%$%hd1621016260%_
                             _%$%tl1621116263%_)
                      (if (gx#stx-pair? _%$%hd1621016260%_)
                          (let ((_%$%e1621216266%_
                                 (gx#syntax-e _%$%hd1621016260%_)))
                            (let ((_%$%tl1621416273%_
                                   (##cdr _%$%e1621216266%_))
                                  (_%$%hd1621316270%_
                                   (##car _%$%e1621216266%_)))
                              (if (gx#stx-pair/null? _%$%tl1621116263%_)
                                  (let ((_%__splice2267322674%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl1621116263%_
                                          '0)))
                                    (let ((_%$%tl1621716279%_
                                           (##vector-ref
                                            _%__splice2267322674%_
                                            '1))
                                          (_%$%target1621516276%_
                                           (##vector-ref
                                            _%__splice2267322674%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl1621716279%_)
                                          (_%__match2275722758%_
                                           _%$%e1620316236%_
                                           _%$%hd1620416240%_
                                           _%$%tl1620516243%_
                                           _%$%e1620616246%_
                                           _%$%hd1620716250%_
                                           _%$%tl1620816253%_
                                           _%$%e1620916256%_
                                           _%$%hd1621016260%_
                                           _%$%tl1621116263%_
                                           _%$%e1621216266%_
                                           _%$%hd1621316270%_
                                           _%$%tl1621416273%_
                                           _%__splice2267322674%_
                                           _%$%target1621516276%_
                                           _%$%tl1621716279%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1616616229%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1616616229%_)))))
                          (let () (declare (not safe)) (_%$%g1616616229%_)))))
                   (_%__match2272522726%_
                    (lambda (_%$%e1618016349%_
                             _%$%hd1618116353%_
                             _%$%tl1618216356%_
                             _%$%e1618316359%_
                             _%$%hd1618416363%_
                             _%$%tl1618516366%_
                             _%$%e1618616369%_
                             _%$%hd1618716373%_
                             _%$%tl1618816376%_
                             _%__splice2266922670%_
                             _%$%target1618916379%_
                             _%$%tl1619116382%_)
                      (letrec ((_%$%loop1619216385%_
                                (lambda (_%$%hd1619016389%_
                                         _%$%body1619616392%_)
                                  (if (gx#stx-pair? _%$%hd1619016389%_)
                                      (let ((_%$%e1619316394%_
                                             (gx#syntax-e _%$%hd1619016389%_)))
                                        (let ((_%$%lp-tl1619516401%_
                                               (##cdr _%$%e1619316394%_))
                                              (_%$%lp-hd1619416398%_
                                               (##car _%$%e1619316394%_)))
                                          (let ((__tmp24062
                                                 (cons _%$%lp-hd1619416398%_
                                                       _%$%body1619616392%_)))
                                            (declare (not safe))
                                            (_%$%loop1619216385%_
                                             _%$%lp-tl1619516401%_
                                             __tmp24062))))
                                      (let ((_%$%body1619716404%_
                                             (reverse _%$%body1619616392%_)))
                                        (_%__kont2266722668%_
                                         _%$%body1619716404%_
                                         _%$%hd1618416363%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1619216385%_ _%$%target1618916379%_ '())))))
                   (_%__match2271722718%_
                    (lambda (_%$%e1618016349%_
                             _%$%hd1618116353%_
                             _%$%tl1618216356%_
                             _%$%e1618316359%_
                             _%$%hd1618416363%_
                             _%$%tl1618516366%_
                             _%$%e1618616369%_
                             _%$%hd1618716373%_
                             _%$%tl1618816376%_)
                      (if (gx#stx-pair/null? _%$%tl1618816376%_)
                          (let ((_%__splice2266922670%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1618816376%_
                                  '0)))
                            (let ((_%$%tl1619116382%_
                                   (##vector-ref _%__splice2266922670%_ '1))
                                  (_%$%target1618916379%_
                                   (##vector-ref _%__splice2266922670%_ '0)))
                              (if (gx#stx-null? _%$%tl1619116382%_)
                                  (_%__match2272522726%_
                                   _%$%e1618016349%_
                                   _%$%hd1618116353%_
                                   _%$%tl1618216356%_
                                   _%$%e1618316359%_
                                   _%$%hd1618416363%_
                                   _%$%tl1618516366%_
                                   _%$%e1618616369%_
                                   _%$%hd1618716373%_
                                   _%$%tl1618816376%_
                                   _%__splice2266922670%_
                                   _%$%target1618916379%_
                                   _%$%tl1619116382%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1616616229%_)))))
                          (let () (declare (not safe)) (_%$%g1616616229%_))))))
              (if (gx#stx-pair? _%__stx2266222664%_)
                  (let ((_%$%e1616916443%_ (gx#syntax-e _%__stx2266222664%_)))
                    (let ((_%$%tl1617116450%_ (##cdr _%$%e1616916443%_))
                          (_%$%hd1617016447%_ (##car _%$%e1616916443%_)))
                      (if (gx#stx-pair? _%$%tl1617116450%_)
                          (let ((_%$%e1617216453%_
                                 (gx#syntax-e _%$%tl1617116450%_)))
                            (let ((_%$%tl1617416460%_
                                   (##cdr _%$%e1617216453%_))
                                  (_%$%hd1617316457%_
                                   (##car _%$%e1617216453%_)))
                              (if (gx#stx-pair? _%$%tl1617416460%_)
                                  (let ((_%$%e1617516463%_
                                         (gx#syntax-e _%$%tl1617416460%_)))
                                    (let ((_%$%tl1617716470%_
                                           (##cdr _%$%e1617516463%_))
                                          (_%$%hd1617616467%_
                                           (##car _%$%e1617516463%_)))
                                      (if (gx#stx-null? _%$%hd1617616467%_)
                                          (if (gx#stx-null? _%$%tl1617716470%_)
                                              (_%__kont2266522666%_
                                               _%$%hd1617316457%_)
                                              (_%__match2271722718%_
                                               _%$%e1616916443%_
                                               _%$%hd1617016447%_
                                               _%$%tl1617116450%_
                                               _%$%e1617216453%_
                                               _%$%hd1617316457%_
                                               _%$%tl1617416460%_
                                               _%$%e1617516463%_
                                               _%$%hd1617616467%_
                                               _%$%tl1617716470%_))
                                          (_%__match2274322744%_
                                           _%$%e1616916443%_
                                           _%$%hd1617016447%_
                                           _%$%tl1617116450%_
                                           _%$%e1617216453%_
                                           _%$%hd1617316457%_
                                           _%$%tl1617416460%_
                                           _%$%e1617516463%_
                                           _%$%hd1617616467%_
                                           _%$%tl1617716470%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1616616229%_)))))
                          (let () (declare (not safe)) (_%$%g1616616229%_)))))
                  (let () (declare (not safe)) (_%$%g1616616229%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#@list|
      (lambda (_%$stx16494%_)
        (let* ((_%__stx2276022762%_ _%$stx16494%_)
               (_%$%g1650516583%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2276022762%_))))
          (let ((_%__kont2276322764%_
                 (lambda ()
                   (cons (gx#datum->syntax '#f 'quote) (cons '() '()))))
                (_%__kont2276522766%_
                 (lambda (_%$%g1651016914%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1651016914%_ '()))))
                (_%__kont2276722768%_
                 (lambda (_%$%g1652016862%_)
                   (cons (gx#datum->syntax '#f 'quasiquote)
                         (cons _%$%g1652016862%_ '()))))
                (_%__kont2276922770%_
                 (lambda (_%$%g1653016809%_) _%$%g1653016809%_))
                (_%__kont2277122772%_
                 (lambda (_%$%g1654116751%_ _%$%g1654216753%_)
                   _%$%g1654216753%_))
                (_%__kont2277322774%_
                 (lambda (_%$%g1655216693%_
                          _%$%g1655316695%_
                          _%$%g1655416696%_
                          _%$%g1655516697%_)
                   (cons (gx#datum->syntax '#f 'append)
                         (cons _%$%g1655416696%_
                               (cons (cons _%$%g1655516697%_ _%$%g1655216693%_)
                                     '())))))
                (_%__kont2277522776%_
                 (lambda (_%$%g1656516639%_
                          _%$%g1656616641%_
                          _%$%g1656716642%_)
                   (cons (gx#datum->syntax '#f 'cons)
                         (cons _%$%g1656616641%_
                               (cons (cons _%$%g1656716642%_ _%$%g1656516639%_)
                                     '())))))
                (_%__kont2277722778%_
                 (lambda (_%$%g1657416600%_) _%$%g1657416600%_)))
            (let* ((_%__match2289922900%_
                    (lambda (_%$%e1655616663%_
                             _%$%hd1655716667%_
                             _%$%tl1655816670%_
                             _%$%e1655916673%_
                             _%$%hd1656016677%_
                             _%$%tl1656116680%_
                             _%$%e1656216683%_
                             _%$%hd1656316687%_
                             _%$%tl1656416690%_)
                      (let ((_%$%g1655216693%_ _%$%tl1656416690%_)
                            (_%$%g1655316695%_ _%$%hd1656316687%_)
                            (_%$%g1655416696%_ _%$%hd1656016677%_)
                            (_%$%g1655516697%_ _%$%hd1655716667%_))
                        (if (gx#ellipsis? _%$%g1655316695%_)
                            (_%__kont2277322774%_
                             _%$%g1655216693%_
                             _%$%g1655316695%_
                             _%$%g1655416696%_
                             _%$%g1655516697%_)
                            (_%__kont2277522776%_
                             _%$%tl1656116680%_
                             _%$%hd1656016677%_
                             _%$%hd1655716667%_)))))
                   (_%__match2288122882%_
                    (lambda (_%$%e1654316721%_
                             _%$%hd1654416725%_
                             _%$%tl1654516728%_
                             _%$%e1654616731%_
                             _%$%hd1654716735%_
                             _%$%tl1654816738%_
                             _%$%e1654916741%_
                             _%$%hd1655016745%_
                             _%$%tl1655116748%_)
                      (let ((_%$%g1654116751%_ _%$%hd1655016745%_)
                            (_%$%g1654216753%_ _%$%hd1654716735%_))
                        (if (gx#ellipsis? _%$%g1654116751%_)
                            (_%__kont2277122772%_
                             _%$%g1654116751%_
                             _%$%g1654216753%_)
                            (_%__match2289922900%_
                             _%$%e1654316721%_
                             _%$%hd1654416725%_
                             _%$%tl1654516728%_
                             _%$%e1654616731%_
                             _%$%hd1654716735%_
                             _%$%tl1654816738%_
                             _%$%e1654916741%_
                             _%$%hd1655016745%_
                             _%$%tl1655116748%_)))))
                   (_%__match2287322874%_
                    (lambda (_%$%e1654316721%_
                             _%$%hd1654416725%_
                             _%$%tl1654516728%_
                             _%$%e1654616731%_
                             _%$%hd1654716735%_
                             _%$%tl1654816738%_)
                      (if (gx#stx-pair? _%$%tl1654816738%_)
                          (let ((_%$%e1654916741%_
                                 (gx#syntax-e _%$%tl1654816738%_)))
                            (let ((_%$%tl1655116748%_
                                   (##cdr _%$%e1654916741%_))
                                  (_%$%hd1655016745%_
                                   (##car _%$%e1654916741%_)))
                              (if (gx#stx-null? _%$%tl1655116748%_)
                                  (_%__match2288122882%_
                                   _%$%e1654316721%_
                                   _%$%hd1654416725%_
                                   _%$%tl1654516728%_
                                   _%$%e1654616731%_
                                   _%$%hd1654716735%_
                                   _%$%tl1654816738%_
                                   _%$%e1654916741%_
                                   _%$%hd1655016745%_
                                   _%$%tl1655116748%_)
                                  (_%__match2289922900%_
                                   _%$%e1654316721%_
                                   _%$%hd1654416725%_
                                   _%$%tl1654516728%_
                                   _%$%e1654616731%_
                                   _%$%hd1654716735%_
                                   _%$%tl1654816738%_
                                   _%$%e1654916741%_
                                   _%$%hd1655016745%_
                                   _%$%tl1655116748%_))))
                          (_%__kont2277522776%_
                           _%$%tl1654816738%_
                           _%$%hd1654716735%_
                           _%$%hd1654416725%_))))
                   (_%__match2284722848%_
                    (lambda (_%$%e1653116775%_
                             _%$%hd1653216779%_
                             _%$%tl1653316782%_
                             _%$%e1653416785%_
                             _%$%hd1653516789%_
                             _%$%tl1653616792%_)
                      (if (gx#stx-datum? _%$%hd1653516789%_)
                          (let ((_%$%e1653716795%_
                                 (gx#stx-e _%$%hd1653516789%_)))
                            (if (equal? _%$%e1653716795%_ '::)
                                (if (gx#stx-pair? _%$%tl1653616792%_)
                                    (let ((_%$%e1653816799%_
                                           (gx#syntax-e _%$%tl1653616792%_)))
                                      (let ((_%$%tl1654016806%_
                                             (##cdr _%$%e1653816799%_))
                                            (_%$%hd1653916803%_
                                             (##car _%$%e1653816799%_)))
                                        (if (gx#stx-null? _%$%tl1654016806%_)
                                            (_%__kont2276922770%_
                                             _%$%hd1653916803%_)
                                            (_%__match2289922900%_
                                             _%$%e1653116775%_
                                             _%$%hd1653216779%_
                                             _%$%tl1653316782%_
                                             _%$%e1653416785%_
                                             _%$%hd1653516789%_
                                             _%$%tl1653616792%_
                                             _%$%e1653816799%_
                                             _%$%hd1653916803%_
                                             _%$%tl1654016806%_))))
                                    (_%__kont2277522776%_
                                     _%$%tl1653616792%_
                                     _%$%hd1653516789%_
                                     _%$%hd1653216779%_))
                                (_%__match2287322874%_
                                 _%$%e1653116775%_
                                 _%$%hd1653216779%_
                                 _%$%tl1653316782%_
                                 _%$%e1653416785%_
                                 _%$%hd1653516789%_
                                 _%$%tl1653616792%_)))
                          (_%__match2287322874%_
                           _%$%e1653116775%_
                           _%$%hd1653216779%_
                           _%$%tl1653316782%_
                           _%$%e1653416785%_
                           _%$%hd1653516789%_
                           _%$%tl1653616792%_))))
                   (_%__match2282522826%_
                    (lambda (_%$%e1652116832%_
                             _%$%hd1652216836%_
                             _%$%tl1652316839%_
                             _%$%e1652416842%_
                             _%$%hd1652516846%_
                             _%$%tl1652616849%_)
                      (if (gx#free-identifier=?
                           |gerbil/core/sugar~Sugar-2[1]#_g24063_|
                           _%$%hd1652516846%_)
                          (if (gx#stx-pair? _%$%tl1652616849%_)
                              (let ((_%$%e1652716852%_
                                     (gx#syntax-e _%$%tl1652616849%_)))
                                (let ((_%$%tl1652916859%_
                                       (##cdr _%$%e1652716852%_))
                                      (_%$%hd1652816856%_
                                       (##car _%$%e1652716852%_)))
                                  (if (gx#stx-null? _%$%tl1652916859%_)
                                      (_%__kont2276722768%_ _%$%hd1652816856%_)
                                      (_%__match2284722848%_
                                       _%$%e1652116832%_
                                       _%$%hd1652216836%_
                                       _%$%tl1652316839%_
                                       _%$%e1652416842%_
                                       _%$%hd1652516846%_
                                       _%$%tl1652616849%_))))
                              (_%__match2284722848%_
                               _%$%e1652116832%_
                               _%$%hd1652216836%_
                               _%$%tl1652316839%_
                               _%$%e1652416842%_
                               _%$%hd1652516846%_
                               _%$%tl1652616849%_))
                          (_%__match2284722848%_
                           _%$%e1652116832%_
                           _%$%hd1652216836%_
                           _%$%tl1652316839%_
                           _%$%e1652416842%_
                           _%$%hd1652516846%_
                           _%$%tl1652616849%_))))
                   (_%__match2279322794%_
                    (lambda (_%$%e1651116884%_
                             _%$%hd1651216888%_
                             _%$%tl1651316891%_)
                      (if (gx#stx-pair? _%$%tl1651316891%_)
                          (let ((_%$%e1651416894%_
                                 (gx#syntax-e _%$%tl1651316891%_)))
                            (let ((_%$%tl1651616901%_
                                   (##cdr _%$%e1651416894%_))
                                  (_%$%hd1651516898%_
                                   (##car _%$%e1651416894%_)))
                              (if (gx#identifier? _%$%hd1651516898%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24064_|
                                       _%$%hd1651516898%_)
                                      (if (gx#stx-pair? _%$%tl1651616901%_)
                                          (let ((_%$%e1651716904%_
                                                 (gx#syntax-e
                                                  _%$%tl1651616901%_)))
                                            (let ((_%$%tl1651916911%_
                                                   (##cdr _%$%e1651716904%_))
                                                  (_%$%hd1651816908%_
                                                   (##car _%$%e1651716904%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1651916911%_)
                                                  (_%__kont2276522766%_
                                                   _%$%hd1651816908%_)
                                                  (_%__match2284722848%_
                                                   _%$%e1651116884%_
                                                   _%$%hd1651216888%_
                                                   _%$%tl1651316891%_
                                                   _%$%e1651416894%_
                                                   _%$%hd1651516898%_
                                                   _%$%tl1651616901%_))))
                                          (_%__match2284722848%_
                                           _%$%e1651116884%_
                                           _%$%hd1651216888%_
                                           _%$%tl1651316891%_
                                           _%$%e1651416894%_
                                           _%$%hd1651516898%_
                                           _%$%tl1651616901%_))
                                      (_%__match2282522826%_
                                       _%$%e1651116884%_
                                       _%$%hd1651216888%_
                                       _%$%tl1651316891%_
                                       _%$%e1651416894%_
                                       _%$%hd1651516898%_
                                       _%$%tl1651616901%_))
                                  (_%__match2284722848%_
                                   _%$%e1651116884%_
                                   _%$%hd1651216888%_
                                   _%$%tl1651316891%_
                                   _%$%e1651416894%_
                                   _%$%hd1651516898%_
                                   _%$%tl1651616901%_))))
                          (_%__kont2277722778%_ _%$%tl1651316891%_)))))
              (if (gx#stx-pair? _%__stx2276022762%_)
                  (let ((_%$%e1650716936%_ (gx#syntax-e _%__stx2276022762%_)))
                    (let ((_%$%tl1650916943%_ (##cdr _%$%e1650716936%_))
                          (_%$%hd1650816940%_ (##car _%$%e1650716936%_)))
                      (if (gx#stx-null? _%$%tl1650916943%_)
                          (_%__kont2276322764%_)
                          (_%__match2279322794%_
                           _%$%e1650716936%_
                           _%$%hd1650816940%_
                           _%$%tl1650916943%_))))
                  (let () (declare (not safe)) (_%$%g1650516583%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#@template|
      (lambda (_%$stx16954%_)
        (let* ((_%__stx2292022922%_ _%$stx16954%_)
               (_%$%g1695917008%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2292022922%_))))
          (let ((_%__kont2292322924%_
                 (lambda (_%$%g1696117174%_ _%$%g1696217176%_)
                   (cons (gx#datum->syntax '#f '~template)
                         (cons '()
                               (cons _%$%g1696217176%_
                                     (foldr (lambda (_%$%g1719517198%_
                                                     _%$%g1719617201%_)
                                              (cons _%$%g1719517198%_
                                                    _%$%g1719617201%_))
                                            '()
                                            _%$%g1696117174%_))))))
                (_%__kont2292722928%_
                 (lambda (_%$%g1698217073%_
                          _%$%g1698317075%_
                          _%$%g1698417076%_)
                   (cons _%$%g1698417076%_
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%g1698317075%_ '()))
                               (foldr (lambda (_%$%g1709617099%_
                                               _%$%g1709717102%_)
                                        (cons _%$%g1709617099%_
                                              _%$%g1709717102%_))
                                      '()
                                      _%$%g1698217073%_))))))
            (let* ((_%__match2298922990%_
                    (lambda (_%$%e1698517015%_
                             _%$%hd1698617019%_
                             _%$%tl1698717022%_
                             _%$%e1698817025%_
                             _%$%hd1698917029%_
                             _%$%tl1699017032%_
                             _%$%e1699117035%_
                             _%$%hd1699217039%_
                             _%$%tl1699317042%_
                             _%__splice2292922930%_
                             _%$%target1699417045%_
                             _%$%tl1699617048%_)
                      (letrec ((_%$%loop1699717051%_
                                (lambda (_%$%hd1699517055%_
                                         _%$%datum1700117058%_)
                                  (if (gx#stx-pair? _%$%hd1699517055%_)
                                      (let ((_%$%e1699817060%_
                                             (gx#syntax-e _%$%hd1699517055%_)))
                                        (let ((_%$%lp-tl1700017067%_
                                               (##cdr _%$%e1699817060%_))
                                              (_%$%lp-hd1699917064%_
                                               (##car _%$%e1699817060%_)))
                                          (let ((__tmp24065
                                                 (cons _%$%lp-hd1699917064%_
                                                       _%$%datum1700117058%_)))
                                            (declare (not safe))
                                            (_%$%loop1699717051%_
                                             _%$%lp-tl1700017067%_
                                             __tmp24065))))
                                      (let ((_%$%datum1700217070%_
                                             (reverse _%$%datum1700117058%_)))
                                        (_%__kont2292722928%_
                                         _%$%datum1700217070%_
                                         _%$%hd1699217039%_
                                         _%$%hd1698917029%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1699717051%_ _%$%target1699417045%_ '())))))
                   (_%__match2297522976%_
                    (lambda (_%$%e1698517015%_
                             _%$%hd1698617019%_
                             _%$%tl1698717022%_
                             _%$%e1698817025%_
                             _%$%hd1698917029%_
                             _%$%tl1699017032%_)
                      (if (gx#stx-pair? _%$%tl1699017032%_)
                          (let ((_%$%e1699117035%_
                                 (gx#syntax-e _%$%tl1699017032%_)))
                            (let ((_%$%tl1699317042%_
                                   (##cdr _%$%e1699117035%_))
                                  (_%$%hd1699217039%_
                                   (##car _%$%e1699117035%_)))
                              (if (gx#stx-pair/null? _%$%tl1699317042%_)
                                  (let ((_%__splice2292922930%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl1699317042%_
                                          '0)))
                                    (let ((_%$%tl1699617048%_
                                           (##vector-ref
                                            _%__splice2292922930%_
                                            '1))
                                          (_%$%target1699417045%_
                                           (##vector-ref
                                            _%__splice2292922930%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl1699617048%_)
                                          (_%__match2298922990%_
                                           _%$%e1698517015%_
                                           _%$%hd1698617019%_
                                           _%$%tl1698717022%_
                                           _%$%e1698817025%_
                                           _%$%hd1698917029%_
                                           _%$%tl1699017032%_
                                           _%$%e1699117035%_
                                           _%$%hd1699217039%_
                                           _%$%tl1699317042%_
                                           _%__splice2292922930%_
                                           _%$%target1699417045%_
                                           _%$%tl1699617048%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1695917008%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1695917008%_)))))
                          (let () (declare (not safe)) (_%$%g1695917008%_)))))
                   (_%__match2296322964%_
                    (lambda (_%$%e1696317112%_
                             _%$%hd1696417116%_
                             _%$%tl1696517119%_
                             _%$%e1696617122%_
                             _%$%hd1696717126%_
                             _%$%tl1696817129%_
                             _%$%e1696917132%_
                             _%$%e1697017136%_
                             _%$%hd1697117140%_
                             _%$%tl1697217143%_
                             _%__splice2292522926%_
                             _%$%target1697317146%_
                             _%$%tl1697517149%_)
                      (letrec ((_%$%loop1697617152%_
                                (lambda (_%$%hd1697417156%_
                                         _%$%datum1698017159%_)
                                  (if (gx#stx-pair? _%$%hd1697417156%_)
                                      (let ((_%$%e1697717161%_
                                             (gx#syntax-e _%$%hd1697417156%_)))
                                        (let ((_%$%lp-tl1697917168%_
                                               (##cdr _%$%e1697717161%_))
                                              (_%$%lp-hd1697817165%_
                                               (##car _%$%e1697717161%_)))
                                          (let ((__tmp24066
                                                 (cons _%$%lp-hd1697817165%_
                                                       _%$%datum1698017159%_)))
                                            (declare (not safe))
                                            (_%$%loop1697617152%_
                                             _%$%lp-tl1697917168%_
                                             __tmp24066))))
                                      (let ((_%$%datum1698117171%_
                                             (reverse _%$%datum1698017159%_)))
                                        (_%__kont2292322924%_
                                         _%$%datum1698117171%_
                                         _%$%hd1697117140%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1697617152%_
                           _%$%target1697317146%_
                           '()))))))
              (if (gx#stx-pair? _%__stx2292022922%_)
                  (let ((_%$%e1696317112%_ (gx#syntax-e _%__stx2292022922%_)))
                    (let ((_%$%tl1696517119%_ (##cdr _%$%e1696317112%_))
                          (_%$%hd1696417116%_ (##car _%$%e1696317112%_)))
                      (if (gx#stx-pair? _%$%tl1696517119%_)
                          (let ((_%$%e1696617122%_
                                 (gx#syntax-e _%$%tl1696517119%_)))
                            (let ((_%$%tl1696817129%_
                                   (##cdr _%$%e1696617122%_))
                                  (_%$%hd1696717126%_
                                   (##car _%$%e1696617122%_)))
                              (if (gx#stx-datum? _%$%hd1696717126%_)
                                  (let ((_%$%e1696917132%_
                                         (gx#stx-e _%$%hd1696717126%_)))
                                    (if (equal? _%$%e1696917132%_ '#f)
                                        (if (gx#stx-pair? _%$%tl1696817129%_)
                                            (let ((_%$%e1697017136%_
                                                   (gx#syntax-e
                                                    _%$%tl1696817129%_)))
                                              (let ((_%$%tl1697217143%_
                                                     (##cdr _%$%e1697017136%_))
                                                    (_%$%hd1697117140%_
                                                     (##car _%$%e1697017136%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl1697217143%_)
                                                    (let ((_%__splice2292522926%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl1697217143%_
                                                            '0)))
                                                      (let ((_%$%tl1697517149%_
                                                             (##vector-ref
                                                              _%__splice2292522926%_
                                                              '1))
                                                            (_%$%target1697317146%_
                                                             (##vector-ref
                                                              _%__splice2292522926%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl1697517149%_)
                                                            (_%__match2296322964%_
                                                             _%$%e1696317112%_
                                                             _%$%hd1696417116%_
                                                             _%$%tl1696517119%_
                                                             _%$%e1696617122%_
                                                             _%$%hd1696717126%_
                                                             _%$%tl1696817129%_
                                                             _%$%e1696917132%_
                                                             _%$%e1697017136%_
                                                             _%$%hd1697117140%_
                                                             _%$%tl1697217143%_
                                                             _%__splice2292522926%_
                                                             _%$%target1697317146%_
                                                             _%$%tl1697517149%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g1695917008%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1695917008%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1695917008%_)))
                                        (_%__match2297522976%_
                                         _%$%e1696317112%_
                                         _%$%hd1696417116%_
                                         _%$%tl1696517119%_
                                         _%$%e1696617122%_
                                         _%$%hd1696717126%_
                                         _%$%tl1696817129%_)))
                                  (_%__match2297522976%_
                                   _%$%e1696317112%_
                                   _%$%hd1696417116%_
                                   _%$%tl1696517119%_
                                   _%$%e1696617122%_
                                   _%$%hd1696717126%_
                                   _%$%tl1696817129%_))))
                          (let () (declare (not safe)) (_%$%g1695917008%_)))))
                  (let () (declare (not safe)) (_%$%g1695917008%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~template|
      (lambda (_%$stx17210%_)
        (let* ((_%__stx2299222994%_ _%$stx17210%_)
               (_%$%g1721817335%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2299222994%_))))
          (let ((_%__kont2299522996%_
                 (lambda (_%$%g1722017813%_) _%$%g1722017813%_))
                (_%__kont2299722998%_
                 (lambda (_%$%g1723317748%_)
                   (cons (gx#datum->syntax '#f 'string-template)
                         _%$%g1723317748%_)))
                (_%__kont2299923000%_
                 (lambda (_%$%g1724717666%_ _%$%g1724817668%_)
                   (cons (gx#datum->syntax '#f 'string-template)
                         (foldr (lambda (_%$%g1768817691%_ _%$%g1768917694%_)
                                  (cons _%$%g1768817691%_ _%$%g1768917694%_))
                                (cons _%$%g1724717666%_ '())
                                _%$%g1724817668%_))))
                (_%__kont2300323004%_
                 (lambda (_%$%g1727017551%_
                          _%$%g1727117553%_
                          _%$%g1727217554%_
                          _%$%g1727317555%_
                          _%$%g1727417556%_)
                   (cons _%$%g1727417556%_
                         (cons (foldr (lambda (_%$%g1758217585%_
                                               _%$%g1758317588%_)
                                        (cons _%$%g1758217585%_
                                              _%$%g1758317588%_))
                                      (cons _%$%g1727117553%_ '())
                                      _%$%g1727317555%_)
                               (cons _%$%g1727217554%_ _%$%g1727017551%_)))))
                (_%__kont2300723008%_
                 (lambda (_%$%g1730017420%_
                          _%$%g1730117422%_
                          _%$%g1730217423%_
                          _%$%g1730317424%_
                          _%$%g1730417425%_
                          _%$%g1730517426%_)
                   (cons _%$%g1730517426%_
                         (cons (foldr (lambda (_%$%g1745317456%_
                                               _%$%g1745417459%_)
                                        (cons _%$%g1745317456%_
                                              _%$%g1745417459%_))
                                      (cons _%$%g1730317424%_
                                            (cons _%$%g1730117422%_ '()))
                                      _%$%g1730417425%_)
                               (cons _%$%g1730217423%_ _%$%g1730017420%_))))))
            (let* ((_%__match2313523136%_
                    (lambda (_%$%e1730617342%_
                             _%$%hd1730717346%_
                             _%$%tl1730817349%_
                             _%$%e1730917352%_
                             _%$%hd1731017356%_
                             _%$%tl1731117359%_
                             _%__splice2300923010%_
                             _%$%target1731217362%_
                             _%$%tl1731417365%_)
                      (letrec ((_%$%loop1731517368%_
                                (lambda (_%$%hd1731317372%_
                                         _%$%part1731917375%_)
                                  (if (gx#stx-pair? _%$%hd1731317372%_)
                                      (let ((_%$%e1731617377%_
                                             (gx#syntax-e _%$%hd1731317372%_)))
                                        (let ((_%$%lp-tl1731817384%_
                                               (##cdr _%$%e1731617377%_))
                                              (_%$%lp-hd1731717381%_
                                               (##car _%$%e1731617377%_)))
                                          (let ((__tmp24067
                                                 (cons _%$%lp-hd1731717381%_
                                                       _%$%part1731917375%_)))
                                            (declare (not safe))
                                            (_%$%loop1731517368%_
                                             _%$%lp-tl1731817384%_
                                             __tmp24067))))
                                      (let ((_%$%part1732017387%_
                                             (reverse _%$%part1731917375%_)))
                                        (if (gx#stx-pair? _%$%tl1731117359%_)
                                            (let ((_%$%e1732117390%_
                                                   (gx#syntax-e
                                                    _%$%tl1731117359%_)))
                                              (let ((_%$%tl1732317397%_
                                                     (##cdr _%$%e1732117390%_))
                                                    (_%$%hd1732217394%_
                                                     (##car _%$%e1732117390%_)))
                                                (if (gx#stx-pair?
                                                     _%$%hd1732217394%_)
                                                    (let ((_%$%e1732417400%_
                                                           (gx#syntax-e
                                                            _%$%hd1732217394%_)))
                                                      (let ((_%$%tl1732617407%_
                                                             (##cdr _%$%e1732417400%_))
                                                            (_%$%hd1732517404%_
                                                             (##car _%$%e1732417400%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl1732317397%_)
                                                            (let ((_%$%e1732717410%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl1732317397%_)))
                      (let ((_%$%tl1732917417%_ (##cdr _%$%e1732717410%_))
                            (_%$%hd1732817414%_ (##car _%$%e1732717410%_)))
                        (_%__kont2300723008%_
                         _%$%tl1732917417%_
                         _%$%hd1732817414%_
                         _%$%tl1732617407%_
                         _%$%hd1732517404%_
                         _%$%part1732017387%_
                         _%$%hd1730717346%_)))
                    (let () (declare (not safe)) (_%$%g1721817335%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1721817335%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1721817335%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1731517368%_ _%$%target1731217362%_ '())))))
                   (_%__match2311523116%_
                    (lambda (_%$%e1727517469%_
                             _%$%hd1727617473%_
                             _%$%tl1727717476%_
                             _%$%e1727817479%_
                             _%$%hd1727917483%_
                             _%$%tl1728017486%_
                             _%__splice2300523006%_
                             _%$%target1728117489%_
                             _%$%tl1728317492%_)
                      (letrec ((_%$%loop1728417495%_
                                (lambda (_%$%hd1728217499%_
                                         _%$%part1728817502%_)
                                  (if (gx#stx-pair? _%$%hd1728217499%_)
                                      (let ((_%$%e1728517504%_
                                             (gx#syntax-e _%$%hd1728217499%_)))
                                        (let ((_%$%lp-tl1728717511%_
                                               (##cdr _%$%e1728517504%_))
                                              (_%$%lp-hd1728617508%_
                                               (##car _%$%e1728517504%_)))
                                          (let ((__tmp24068
                                                 (cons _%$%lp-hd1728617508%_
                                                       _%$%part1728817502%_)))
                                            (declare (not safe))
                                            (_%$%loop1728417495%_
                                             _%$%lp-tl1728717511%_
                                             __tmp24068))))
                                      (let ((_%$%part1728917514%_
                                             (reverse _%$%part1728817502%_)))
                                        (if (gx#stx-pair? _%$%tl1728017486%_)
                                            (let ((_%$%e1729017517%_
                                                   (gx#syntax-e
                                                    _%$%tl1728017486%_)))
                                              (let ((_%$%tl1729217524%_
                                                     (##cdr _%$%e1729017517%_))
                                                    (_%$%hd1729117521%_
                                                     (##car _%$%e1729017517%_)))
                                                (if (gx#stx-pair?
                                                     _%$%hd1729117521%_)
                                                    (let ((_%$%e1729317527%_
                                                           (gx#syntax-e
                                                            _%$%hd1729117521%_)))
                                                      (let ((_%$%tl1729517534%_
                                                             (##cdr _%$%e1729317527%_))
                                                            (_%$%hd1729417531%_
                                                             (##car _%$%e1729317527%_)))
                                                        (if (gx#stx-datum?
                                                             _%$%hd1729417531%_)
                                                            (let ((_%$%e1729617537%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#stx-e _%$%hd1729417531%_)))
                      (if (equal? _%$%e1729617537%_ '"")
                          (if (gx#stx-pair? _%$%tl1729217524%_)
                              (let ((_%$%e1729717541%_
                                     (gx#syntax-e _%$%tl1729217524%_)))
                                (let ((_%$%tl1729917548%_
                                       (##cdr _%$%e1729717541%_))
                                      (_%$%hd1729817545%_
                                       (##car _%$%e1729717541%_)))
                                  (_%__kont2300323004%_
                                   _%$%tl1729917548%_
                                   _%$%hd1729817545%_
                                   _%$%tl1729517534%_
                                   _%$%part1728917514%_
                                   _%$%hd1727617473%_)))
                              (_%__match2313523136%_
                               _%$%e1727517469%_
                               _%$%hd1727617473%_
                               _%$%tl1727717476%_
                               _%$%e1727817479%_
                               _%$%hd1727917483%_
                               _%$%tl1728017486%_
                               _%__splice2300523006%_
                               _%$%target1728117489%_
                               _%$%tl1728317492%_))
                          (_%__match2313523136%_
                           _%$%e1727517469%_
                           _%$%hd1727617473%_
                           _%$%tl1727717476%_
                           _%$%e1727817479%_
                           _%$%hd1727917483%_
                           _%$%tl1728017486%_
                           _%__splice2300523006%_
                           _%$%target1728117489%_
                           _%$%tl1728317492%_)))
                    (_%__match2313523136%_
                     _%$%e1727517469%_
                     _%$%hd1727617473%_
                     _%$%tl1727717476%_
                     _%$%e1727817479%_
                     _%$%hd1727917483%_
                     _%$%tl1728017486%_
                     _%__splice2300523006%_
                     _%$%target1728117489%_
                     _%$%tl1728317492%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match2313523136%_
                                                     _%$%e1727517469%_
                                                     _%$%hd1727617473%_
                                                     _%$%tl1727717476%_
                                                     _%$%e1727817479%_
                                                     _%$%hd1727917483%_
                                                     _%$%tl1728017486%_
                                                     _%__splice2300523006%_
                                                     _%$%target1728117489%_
                                                     _%$%tl1728317492%_))))
                                            (_%__match2313523136%_
                                             _%$%e1727517469%_
                                             _%$%hd1727617473%_
                                             _%$%tl1727717476%_
                                             _%$%e1727817479%_
                                             _%$%hd1727917483%_
                                             _%$%tl1728017486%_
                                             _%__splice2300523006%_
                                             _%$%target1728117489%_
                                             _%$%tl1728317492%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1728417495%_ _%$%target1728117489%_ '())))))
                   (_%__match2309523096%_
                    (lambda (_%$%e1724917598%_
                             _%$%hd1725017602%_
                             _%$%tl1725117605%_
                             _%$%e1725217608%_
                             _%$%hd1725317612%_
                             _%$%tl1725417615%_
                             _%__splice2300123002%_
                             _%$%target1725517618%_
                             _%$%tl1725717621%_)
                      (letrec ((_%$%loop1725817624%_
                                (lambda (_%$%hd1725617628%_
                                         _%$%part1726217631%_)
                                  (if (gx#stx-pair? _%$%hd1725617628%_)
                                      (let ((_%$%e1725917633%_
                                             (gx#syntax-e _%$%hd1725617628%_)))
                                        (let ((_%$%lp-tl1726117640%_
                                               (##cdr _%$%e1725917633%_))
                                              (_%$%lp-hd1726017637%_
                                               (##car _%$%e1725917633%_)))
                                          (let ((__tmp24069
                                                 (cons _%$%lp-hd1726017637%_
                                                       _%$%part1726217631%_)))
                                            (declare (not safe))
                                            (_%$%loop1725817624%_
                                             _%$%lp-tl1726117640%_
                                             __tmp24069))))
                                      (let ((_%$%part1726317643%_
                                             (reverse _%$%part1726217631%_)))
                                        (if (gx#stx-pair? _%$%tl1725417615%_)
                                            (let ((_%$%e1726417646%_
                                                   (gx#syntax-e
                                                    _%$%tl1725417615%_)))
                                              (let ((_%$%tl1726617653%_
                                                     (##cdr _%$%e1726417646%_))
                                                    (_%$%hd1726517650%_
                                                     (##car _%$%e1726417646%_)))
                                                (if (gx#stx-pair?
                                                     _%$%hd1726517650%_)
                                                    (let ((_%$%e1726717656%_
                                                           (gx#syntax-e
                                                            _%$%hd1726517650%_)))
                                                      (let ((_%$%tl1726917663%_
                                                             (##cdr _%$%e1726717656%_))
                                                            (_%$%hd1726817660%_
                                                             (##car _%$%e1726717656%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl1726917663%_)
                                                            (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl1726617653%_)
                        (_%__kont2299923000%_
                         _%$%hd1726817660%_
                         _%$%part1726317643%_)
                        (_%__match2311523116%_
                         _%$%e1724917598%_
                         _%$%hd1725017602%_
                         _%$%tl1725117605%_
                         _%$%e1725217608%_
                         _%$%hd1725317612%_
                         _%$%tl1725417615%_
                         _%__splice2300123002%_
                         _%$%target1725517618%_
                         _%$%tl1725717621%_))
                    (_%__match2311523116%_
                     _%$%e1724917598%_
                     _%$%hd1725017602%_
                     _%$%tl1725117605%_
                     _%$%e1725217608%_
                     _%$%hd1725317612%_
                     _%$%tl1725417615%_
                     _%__splice2300123002%_
                     _%$%target1725517618%_
                     _%$%tl1725717621%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match2311523116%_
                                                     _%$%e1724917598%_
                                                     _%$%hd1725017602%_
                                                     _%$%tl1725117605%_
                                                     _%$%e1725217608%_
                                                     _%$%hd1725317612%_
                                                     _%$%tl1725417615%_
                                                     _%__splice2300123002%_
                                                     _%$%target1725517618%_
                                                     _%$%tl1725717621%_))))
                                            (_%__match2311523116%_
                                             _%$%e1724917598%_
                                             _%$%hd1725017602%_
                                             _%$%tl1725117605%_
                                             _%$%e1725217608%_
                                             _%$%hd1725317612%_
                                             _%$%tl1725417615%_
                                             _%__splice2300123002%_
                                             _%$%target1725517618%_
                                             _%$%tl1725717621%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1725817624%_ _%$%target1725517618%_ '())))))
                   (_%__match2308723088%_
                    (lambda (_%$%e1724917598%_
                             _%$%hd1725017602%_
                             _%$%tl1725117605%_
                             _%$%e1725217608%_
                             _%$%hd1725317612%_
                             _%$%tl1725417615%_)
                      (if (gx#stx-pair/null? _%$%hd1725317612%_)
                          (let ((_%__splice2300123002%_
                                 (gx#syntax-split-splice->vector
                                  _%$%hd1725317612%_
                                  '0)))
                            (let ((_%$%tl1725717621%_
                                   (##vector-ref _%__splice2300123002%_ '1))
                                  (_%$%target1725517618%_
                                   (##vector-ref _%__splice2300123002%_ '0)))
                              (if (gx#stx-null? _%$%tl1725717621%_)
                                  (_%__match2309523096%_
                                   _%$%e1724917598%_
                                   _%$%hd1725017602%_
                                   _%$%tl1725117605%_
                                   _%$%e1725217608%_
                                   _%$%hd1725317612%_
                                   _%$%tl1725417615%_
                                   _%__splice2300123002%_
                                   _%$%target1725517618%_
                                   _%$%tl1725717621%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1721817335%_)))))
                          (let () (declare (not safe)) (_%$%g1721817335%_)))))
                   (_%__match2306523066%_
                    (lambda (_%$%e1723417704%_
                             _%$%hd1723517708%_
                             _%$%tl1723617711%_
                             _%$%e1723717714%_
                             _%$%hd1723817718%_
                             _%$%tl1723917721%_
                             _%$%e1724017724%_
                             _%$%hd1724117728%_
                             _%$%tl1724217731%_
                             _%$%e1724317734%_
                             _%$%hd1724417738%_
                             _%$%tl1724517741%_)
                      (if (gx#stx-datum? _%$%hd1724417738%_)
                          (let ((_%$%e1724617744%_
                                 (gx#stx-e _%$%hd1724417738%_)))
                            (if (equal? _%$%e1724617744%_ '"")
                                (if (gx#stx-null? _%$%tl1724517741%_)
                                    (if (gx#stx-null? _%$%tl1724217731%_)
                                        (_%__kont2299722998%_
                                         _%$%hd1723817718%_)
                                        (_%__match2308723088%_
                                         _%$%e1723417704%_
                                         _%$%hd1723517708%_
                                         _%$%tl1723617711%_
                                         _%$%e1723717714%_
                                         _%$%hd1723817718%_
                                         _%$%tl1723917721%_))
                                    (_%__match2308723088%_
                                     _%$%e1723417704%_
                                     _%$%hd1723517708%_
                                     _%$%tl1723617711%_
                                     _%$%e1723717714%_
                                     _%$%hd1723817718%_
                                     _%$%tl1723917721%_))
                                (_%__match2308723088%_
                                 _%$%e1723417704%_
                                 _%$%hd1723517708%_
                                 _%$%tl1723617711%_
                                 _%$%e1723717714%_
                                 _%$%hd1723817718%_
                                 _%$%tl1723917721%_)))
                          (_%__match2308723088%_
                           _%$%e1723417704%_
                           _%$%hd1723517708%_
                           _%$%tl1723617711%_
                           _%$%e1723717714%_
                           _%$%hd1723817718%_
                           _%$%tl1723917721%_))))
                   (_%__match2305323054%_
                    (lambda (_%$%e1723417704%_
                             _%$%hd1723517708%_
                             _%$%tl1723617711%_
                             _%$%e1723717714%_
                             _%$%hd1723817718%_
                             _%$%tl1723917721%_)
                      (if (gx#stx-pair? _%$%tl1723917721%_)
                          (let ((_%$%e1724017724%_
                                 (gx#syntax-e _%$%tl1723917721%_)))
                            (let ((_%$%tl1724217731%_
                                   (##cdr _%$%e1724017724%_))
                                  (_%$%hd1724117728%_
                                   (##car _%$%e1724017724%_)))
                              (if (gx#stx-pair? _%$%hd1724117728%_)
                                  (let ((_%$%e1724317734%_
                                         (gx#syntax-e _%$%hd1724117728%_)))
                                    (let ((_%$%tl1724517741%_
                                           (##cdr _%$%e1724317734%_))
                                          (_%$%hd1724417738%_
                                           (##car _%$%e1724317734%_)))
                                      (if (gx#stx-datum? _%$%hd1724417738%_)
                                          (let ((_%$%e1724617744%_
                                                 (gx#stx-e
                                                  _%$%hd1724417738%_)))
                                            (if (equal? _%$%e1724617744%_ '"")
                                                (if (gx#stx-null?
                                                     _%$%tl1724517741%_)
                                                    (if (gx#stx-null?
                                                         _%$%tl1724217731%_)
                                                        (_%__kont2299722998%_
                                                         _%$%hd1723817718%_)
                                                        (_%__match2308723088%_
                                                         _%$%e1723417704%_
                                                         _%$%hd1723517708%_
                                                         _%$%tl1723617711%_
                                                         _%$%e1723717714%_
                                                         _%$%hd1723817718%_
                                                         _%$%tl1723917721%_))
                                                    (_%__match2308723088%_
                                                     _%$%e1723417704%_
                                                     _%$%hd1723517708%_
                                                     _%$%tl1723617711%_
                                                     _%$%e1723717714%_
                                                     _%$%hd1723817718%_
                                                     _%$%tl1723917721%_))
                                                (_%__match2308723088%_
                                                 _%$%e1723417704%_
                                                 _%$%hd1723517708%_
                                                 _%$%tl1723617711%_
                                                 _%$%e1723717714%_
                                                 _%$%hd1723817718%_
                                                 _%$%tl1723917721%_)))
                                          (_%__match2308723088%_
                                           _%$%e1723417704%_
                                           _%$%hd1723517708%_
                                           _%$%tl1723617711%_
                                           _%$%e1723717714%_
                                           _%$%hd1723817718%_
                                           _%$%tl1723917721%_))))
                                  (_%__match2308723088%_
                                   _%$%e1723417704%_
                                   _%$%hd1723517708%_
                                   _%$%tl1723617711%_
                                   _%$%e1723717714%_
                                   _%$%hd1723817718%_
                                   _%$%tl1723917721%_))))
                          (_%__match2308723088%_
                           _%$%e1723417704%_
                           _%$%hd1723517708%_
                           _%$%tl1723617711%_
                           _%$%e1723717714%_
                           _%$%hd1723817718%_
                           _%$%tl1723917721%_)))))
              (if (gx#stx-pair? _%__stx2299222994%_)
                  (let ((_%$%e1722117773%_ (gx#syntax-e _%__stx2299222994%_)))
                    (let ((_%$%tl1722317780%_ (##cdr _%$%e1722117773%_))
                          (_%$%hd1722217777%_ (##car _%$%e1722117773%_)))
                      (if (gx#stx-pair? _%$%tl1722317780%_)
                          (let ((_%$%e1722417783%_
                                 (gx#syntax-e _%$%tl1722317780%_)))
                            (let ((_%$%tl1722617790%_
                                   (##cdr _%$%e1722417783%_))
                                  (_%$%hd1722517787%_
                                   (##car _%$%e1722417783%_)))
                              (if (gx#stx-null? _%$%hd1722517787%_)
                                  (if (gx#stx-pair? _%$%tl1722617790%_)
                                      (let ((_%$%e1722717793%_
                                             (gx#syntax-e _%$%tl1722617790%_)))
                                        (let ((_%$%tl1722917800%_
                                               (##cdr _%$%e1722717793%_))
                                              (_%$%hd1722817797%_
                                               (##car _%$%e1722717793%_)))
                                          (if (gx#stx-pair? _%$%hd1722817797%_)
                                              (let ((_%$%e1723017803%_
                                                     (gx#syntax-e
                                                      _%$%hd1722817797%_)))
                                                (let ((_%$%tl1723217810%_
                                                       (##cdr _%$%e1723017803%_))
                                                      (_%$%hd1723117807%_
                                                       (##car _%$%e1723017803%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl1723217810%_)
                                                      (if (gx#stx-null?
                                                           _%$%tl1722917800%_)
                                                          (_%__kont2299522996%_
                                                           _%$%hd1723117807%_)
                                                          (_%__match2306523066%_
                                                           _%$%e1722117773%_
                                                           _%$%hd1722217777%_
                                                           _%$%tl1722317780%_
                                                           _%$%e1722417783%_
                                                           _%$%hd1722517787%_
                                                           _%$%tl1722617790%_
                                                           _%$%e1722717793%_
                                                           _%$%hd1722817797%_
                                                           _%$%tl1722917800%_
                                                           _%$%e1723017803%_
                                                           _%$%hd1723117807%_
                                                           _%$%tl1723217810%_))
                                                      (_%__match2306523066%_
                                                       _%$%e1722117773%_
                                                       _%$%hd1722217777%_
                                                       _%$%tl1722317780%_
                                                       _%$%e1722417783%_
                                                       _%$%hd1722517787%_
                                                       _%$%tl1722617790%_
                                                       _%$%e1722717793%_
                                                       _%$%hd1722817797%_
                                                       _%$%tl1722917800%_
                                                       _%$%e1723017803%_
                                                       _%$%hd1723117807%_
                                                       _%$%tl1723217810%_))))
                                              (_%__match2308723088%_
                                               _%$%e1722117773%_
                                               _%$%hd1722217777%_
                                               _%$%tl1722317780%_
                                               _%$%e1722417783%_
                                               _%$%hd1722517787%_
                                               _%$%tl1722617790%_))))
                                      (_%__match2308723088%_
                                       _%$%e1722117773%_
                                       _%$%hd1722217777%_
                                       _%$%tl1722317780%_
                                       _%$%e1722417783%_
                                       _%$%hd1722517787%_
                                       _%$%tl1722617790%_))
                                  (_%__match2305323054%_
                                   _%$%e1722117773%_
                                   _%$%hd1722217777%_
                                   _%$%tl1722317780%_
                                   _%$%e1722417783%_
                                   _%$%hd1722517787%_
                                   _%$%tl1722617790%_))))
                          (let () (declare (not safe)) (_%$%g1721817335%_)))))
                  (let () (declare (not safe)) (_%$%g1721817335%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#delay|
      (lambda (_%$stx17837%_)
        (let* ((_%__stx2313823140%_ _%$stx17837%_)
               (_%$%g1784317877%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2313823140%_))))
          (let ((_%__kont2314123142%_
                 (lambda (_%$%g1784518009%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1784518009%_ '()))))
                (_%__kont2314323144%_
                 (lambda (_%$%g1785217965%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1785217965%_ '()))))
                (_%__kont2314523146%_
                 (lambda (_%$%g1786517904%_)
                   (cons (gx#datum->syntax '#f 'make-promise)
                         (cons (cons (gx#datum->syntax '#f 'lambda%)
                                     (cons '() (cons _%$%g1786517904%_ '())))
                               '())))))
            (let* ((_%__match2320523206%_
                    (lambda (_%$%e1786617884%_
                             _%$%hd1786717888%_
                             _%$%tl1786817891%_
                             _%$%e1786917894%_
                             _%$%hd1787017898%_
                             _%$%tl1787117901%_)
                      (if (gx#stx-null? _%$%tl1787117901%_)
                          (_%__kont2314523146%_ _%$%hd1787017898%_)
                          (let () (declare (not safe)) (_%$%g1784317877%_)))))
                   (_%__match2317323174%_
                    (lambda (_%$%e1785317925%_
                             _%$%hd1785417929%_
                             _%$%tl1785517932%_
                             _%$%e1785617935%_
                             _%$%hd1785717939%_
                             _%$%tl1785817942%_)
                      (if (gx#stx-pair? _%$%hd1785717939%_)
                          (let ((_%$%e1785917945%_
                                 (gx#syntax-e _%$%hd1785717939%_)))
                            (let ((_%$%tl1786117952%_
                                   (##cdr _%$%e1785917945%_))
                                  (_%$%hd1786017949%_
                                   (##car _%$%e1785917945%_)))
                              (if (gx#identifier? _%$%hd1786017949%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24070_|
                                       _%$%hd1786017949%_)
                                      (if (gx#stx-pair? _%$%tl1786117952%_)
                                          (let ((_%$%e1786217955%_
                                                 (gx#syntax-e
                                                  _%$%tl1786117952%_)))
                                            (let ((_%$%tl1786417962%_
                                                   (##cdr _%$%e1786217955%_))
                                                  (_%$%hd1786317959%_
                                                   (##car _%$%e1786217955%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1786417962%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl1785817942%_)
                                                      (_%__kont2314323144%_
                                                       _%$%hd1786317959%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g1784317877%_)))
                                                  (_%__match2320523206%_
                                                   _%$%e1785317925%_
                                                   _%$%hd1785417929%_
                                                   _%$%tl1785517932%_
                                                   _%$%e1785617935%_
                                                   _%$%hd1785717939%_
                                                   _%$%tl1785817942%_))))
                                          (_%__match2320523206%_
                                           _%$%e1785317925%_
                                           _%$%hd1785417929%_
                                           _%$%tl1785517932%_
                                           _%$%e1785617935%_
                                           _%$%hd1785717939%_
                                           _%$%tl1785817942%_))
                                      (_%__match2320523206%_
                                       _%$%e1785317925%_
                                       _%$%hd1785417929%_
                                       _%$%tl1785517932%_
                                       _%$%e1785617935%_
                                       _%$%hd1785717939%_
                                       _%$%tl1785817942%_))
                                  (_%__match2320523206%_
                                   _%$%e1785317925%_
                                   _%$%hd1785417929%_
                                   _%$%tl1785517932%_
                                   _%$%e1785617935%_
                                   _%$%hd1785717939%_
                                   _%$%tl1785817942%_))))
                          (_%__match2320523206%_
                           _%$%e1785317925%_
                           _%$%hd1785417929%_
                           _%$%tl1785517932%_
                           _%$%e1785617935%_
                           _%$%hd1785717939%_
                           _%$%tl1785817942%_))))
                   (_%__match2316123162%_
                    (lambda (_%$%e1784617989%_
                             _%$%hd1784717993%_
                             _%$%tl1784817996%_
                             _%$%e1784917999%_
                             _%$%hd1785018003%_
                             _%$%tl1785118006%_)
                      (let ((_%$%g1784518009%_ _%$%hd1785018003%_))
                        (if (gx#stx-datum? _%$%g1784518009%_)
                            (_%__kont2314123142%_ _%$%g1784518009%_)
                            (_%__match2317323174%_
                             _%$%e1784617989%_
                             _%$%hd1784717993%_
                             _%$%tl1784817996%_
                             _%$%e1784917999%_
                             _%$%hd1785018003%_
                             _%$%tl1785118006%_))))))
              (if (gx#stx-pair? _%__stx2313823140%_)
                  (let ((_%$%e1784617989%_ (gx#syntax-e _%__stx2313823140%_)))
                    (let ((_%$%tl1784817996%_ (##cdr _%$%e1784617989%_))
                          (_%$%hd1784717993%_ (##car _%$%e1784617989%_)))
                      (if (gx#stx-pair? _%$%tl1784817996%_)
                          (let ((_%$%e1784917999%_
                                 (gx#syntax-e _%$%tl1784817996%_)))
                            (let ((_%$%tl1785118006%_
                                   (##cdr _%$%e1784917999%_))
                                  (_%$%hd1785018003%_
                                   (##car _%$%e1784917999%_)))
                              (if (gx#stx-null? _%$%tl1785118006%_)
                                  (_%__match2316123162%_
                                   _%$%e1784617989%_
                                   _%$%hd1784717993%_
                                   _%$%tl1784817996%_
                                   _%$%e1784917999%_
                                   _%$%hd1785018003%_
                                   _%$%tl1785118006%_)
                                  (_%__match2317323174%_
                                   _%$%e1784617989%_
                                   _%$%hd1784717993%_
                                   _%$%tl1784817996%_
                                   _%$%e1784917999%_
                                   _%$%hd1785018003%_
                                   _%$%tl1785118006%_))))
                          (let () (declare (not safe)) (_%$%g1784317877%_)))))
                  (let () (declare (not safe)) (_%$%g1784317877%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#delay-atomic|
      (lambda (_%$stx18026%_)
        (let* ((_%__stx2321023212%_ _%$stx18026%_)
               (_%$%g1803218066%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2321023212%_))))
          (let ((_%__kont2321323214%_
                 (lambda (_%$%g1803418198%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1803418198%_ '()))))
                (_%__kont2321523216%_
                 (lambda (_%$%g1804118154%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1804118154%_ '()))))
                (_%__kont2321723218%_
                 (lambda (_%$%g1805418093%_)
                   (cons (gx#datum->syntax '#f 'make-atomic-promise)
                         (cons (cons (gx#datum->syntax '#f 'lambda%)
                                     (cons '() (cons _%$%g1805418093%_ '())))
                               '())))))
            (let* ((_%__match2327723278%_
                    (lambda (_%$%e1805518073%_
                             _%$%hd1805618077%_
                             _%$%tl1805718080%_
                             _%$%e1805818083%_
                             _%$%hd1805918087%_
                             _%$%tl1806018090%_)
                      (if (gx#stx-null? _%$%tl1806018090%_)
                          (_%__kont2321723218%_ _%$%hd1805918087%_)
                          (let () (declare (not safe)) (_%$%g1803218066%_)))))
                   (_%__match2324523246%_
                    (lambda (_%$%e1804218114%_
                             _%$%hd1804318118%_
                             _%$%tl1804418121%_
                             _%$%e1804518124%_
                             _%$%hd1804618128%_
                             _%$%tl1804718131%_)
                      (if (gx#stx-pair? _%$%hd1804618128%_)
                          (let ((_%$%e1804818134%_
                                 (gx#syntax-e _%$%hd1804618128%_)))
                            (let ((_%$%tl1805018141%_
                                   (##cdr _%$%e1804818134%_))
                                  (_%$%hd1804918138%_
                                   (##car _%$%e1804818134%_)))
                              (if (gx#identifier? _%$%hd1804918138%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24071_|
                                       _%$%hd1804918138%_)
                                      (if (gx#stx-pair? _%$%tl1805018141%_)
                                          (let ((_%$%e1805118144%_
                                                 (gx#syntax-e
                                                  _%$%tl1805018141%_)))
                                            (let ((_%$%tl1805318151%_
                                                   (##cdr _%$%e1805118144%_))
                                                  (_%$%hd1805218148%_
                                                   (##car _%$%e1805118144%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1805318151%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl1804718131%_)
                                                      (_%__kont2321523216%_
                                                       _%$%hd1805218148%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g1803218066%_)))
                                                  (_%__match2327723278%_
                                                   _%$%e1804218114%_
                                                   _%$%hd1804318118%_
                                                   _%$%tl1804418121%_
                                                   _%$%e1804518124%_
                                                   _%$%hd1804618128%_
                                                   _%$%tl1804718131%_))))
                                          (_%__match2327723278%_
                                           _%$%e1804218114%_
                                           _%$%hd1804318118%_
                                           _%$%tl1804418121%_
                                           _%$%e1804518124%_
                                           _%$%hd1804618128%_
                                           _%$%tl1804718131%_))
                                      (_%__match2327723278%_
                                       _%$%e1804218114%_
                                       _%$%hd1804318118%_
                                       _%$%tl1804418121%_
                                       _%$%e1804518124%_
                                       _%$%hd1804618128%_
                                       _%$%tl1804718131%_))
                                  (_%__match2327723278%_
                                   _%$%e1804218114%_
                                   _%$%hd1804318118%_
                                   _%$%tl1804418121%_
                                   _%$%e1804518124%_
                                   _%$%hd1804618128%_
                                   _%$%tl1804718131%_))))
                          (_%__match2327723278%_
                           _%$%e1804218114%_
                           _%$%hd1804318118%_
                           _%$%tl1804418121%_
                           _%$%e1804518124%_
                           _%$%hd1804618128%_
                           _%$%tl1804718131%_))))
                   (_%__match2323323234%_
                    (lambda (_%$%e1803518178%_
                             _%$%hd1803618182%_
                             _%$%tl1803718185%_
                             _%$%e1803818188%_
                             _%$%hd1803918192%_
                             _%$%tl1804018195%_)
                      (let ((_%$%g1803418198%_ _%$%hd1803918192%_))
                        (if (gx#stx-datum? _%$%g1803418198%_)
                            (_%__kont2321323214%_ _%$%g1803418198%_)
                            (_%__match2324523246%_
                             _%$%e1803518178%_
                             _%$%hd1803618182%_
                             _%$%tl1803718185%_
                             _%$%e1803818188%_
                             _%$%hd1803918192%_
                             _%$%tl1804018195%_))))))
              (if (gx#stx-pair? _%__stx2321023212%_)
                  (let ((_%$%e1803518178%_ (gx#syntax-e _%__stx2321023212%_)))
                    (let ((_%$%tl1803718185%_ (##cdr _%$%e1803518178%_))
                          (_%$%hd1803618182%_ (##car _%$%e1803518178%_)))
                      (if (gx#stx-pair? _%$%tl1803718185%_)
                          (let ((_%$%e1803818188%_
                                 (gx#syntax-e _%$%tl1803718185%_)))
                            (let ((_%$%tl1804018195%_
                                   (##cdr _%$%e1803818188%_))
                                  (_%$%hd1803918192%_
                                   (##car _%$%e1803818188%_)))
                              (if (gx#stx-null? _%$%tl1804018195%_)
                                  (_%__match2323323234%_
                                   _%$%e1803518178%_
                                   _%$%hd1803618182%_
                                   _%$%tl1803718185%_
                                   _%$%e1803818188%_
                                   _%$%hd1803918192%_
                                   _%$%tl1804018195%_)
                                  (_%__match2324523246%_
                                   _%$%e1803518178%_
                                   _%$%hd1803618182%_
                                   _%$%tl1803718185%_
                                   _%$%e1803818188%_
                                   _%$%hd1803918192%_
                                   _%$%tl1804018195%_))))
                          (let () (declare (not safe)) (_%$%g1803218066%_)))))
                  (let () (declare (not safe)) (_%$%g1803218066%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#cut|
      (lambda (_%stx18215%_)
        (letrec ((_%generate18218%_
                  (lambda (_%rest18337%_)
                    (let _%lp18340%_ ((_%rest18343%_ _%rest18337%_)
                                      (_%hd18345%_ '())
                                      (_%body18346%_ '()))
                      (let* ((_%__stx2330223304%_ _%rest18343%_)
                             (_%$%g1834918361%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2330223304%_))))
                        (let ((_%__kont2330523306%_
                               (lambda (_%$%g1835118389%_ _%$%g1835218391%_)
                                 (let* ((_%__stx2328223284%_ _%$%g1835218391%_)
                                        (_%$%g1840818415%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2328223284%_))))
                                   (let ((_%__kont2328523286%_
                                          (lambda ()
                                            (let ((_%arg18451%_ (gx#genident)))
                                              (let ((__tmp24073
                                                     (cons _%arg18451%_
                                                           _%hd18345%_))
                                                    (__tmp24072
                                                     (cons _%arg18451%_
                                                           _%body18346%_)))
                                                (declare (not safe))
                                                (_%lp18340%_
                                                 _%$%g1835118389%_
                                                 __tmp24073
                                                 __tmp24072)))))
                                         (_%__kont2328723288%_
                                          (lambda ()
                                            (if (gx#stx-null?
                                                 _%$%g1835118389%_)
                                                (let ((_%tail18437%_
                                                       (gx#genident)))
                                                  (values (foldl cons
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%tail18437%_
                         _%hd18345%_)
                  (foldl cons (list _%tail18437%_) _%body18346%_)
                  '#t))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"bad syntax; cut ellipsis <...> not in tail position"
                                                 _%stx18215%_
                                                 _%$%g1835218391%_))))
                                         (_%__kont2328923290%_
                                          (lambda ()
                                            (let ((__tmp24074
                                                   (cons _%$%g1835218391%_
                                                         _%body18346%_)))
                                              (declare (not safe))
                                              (_%lp18340%_
                                               _%$%g1835118389%_
                                               _%hd18345%_
                                               __tmp24074)))))
                                     (let ((_%__match2329723298%_
                                            (lambda ()
                                              (if (gx#free-identifier=?
                                                   |gerbil/core/sugar~Sugar-2[1]#_g24075_|
                                                   _%__stx2328223284%_)
                                                  (_%__kont2328723288%_)
                                                  (_%__kont2328923290%_)))))
                                       (if (gx#identifier? _%__stx2328223284%_)
                                           (if (gx#free-identifier=?
                                                |gerbil/core/sugar~Sugar-2[1]#_g24076_|
                                                _%__stx2328223284%_)
                                               (_%__kont2328523286%_)
                                               (_%__match2329723298%_))
                                           (_%__kont2328923290%_)))))))
                              (_%__kont2330723308%_
                               (lambda ()
                                 (values (reverse _%hd18345%_)
                                         (reverse _%body18346%_)
                                         '#f))))
                          (if (gx#stx-pair? _%__stx2330223304%_)
                              (let ((_%$%e1835318379%_
                                     (gx#syntax-e _%__stx2330223304%_)))
                                (let ((_%$%tl1835518386%_
                                       (##cdr _%$%e1835318379%_))
                                      (_%$%hd1835418383%_
                                       (##car _%$%e1835318379%_)))
                                  (_%__kont2330523306%_
                                   _%$%tl1835518386%_
                                   _%$%hd1835418383%_)))
                              (_%__kont2330723308%_))))))))
          (let* ((_%$%g1822118232%_
                  (lambda (_%$%g1822218228%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g1822218228%_)))
                 (_%$%g1822018333%_
                  (lambda (_%$%g1822218236%_)
                    (if (gx#stx-pair? _%$%g1822218236%_)
                        (let ((_%$%e1822418239%_
                               (gx#syntax-e _%$%g1822218236%_)))
                          (let ((_%$%hd1822518243%_ (##car _%$%e1822418239%_))
                                (_%$%tl1822618246%_ (##cdr _%$%e1822418239%_)))
                            (if (and (gx#stx-list? _%$%tl1822618246%_)
                                     (not (gx#stx-null? _%$%tl1822618246%_)))
                                (let ((_g24077_
                                       (let ()
                                         (declare (not safe))
                                         (_%generate18218%_
                                          _%$%tl1822618246%_))))
                                  (begin
                                    (let ((_g24078_
                                           (if (##values? _g24077_)
                                               (##values-length _g24077_)
                                               1)))
                                      (if (not (##fx= _g24078_ 3))
                                          (error "Context expects 3 values"
                                                 _g24078_)))
                                    (let ((_%hd18262%_
                                           (##values-ref _g24077_ 0))
                                          (_%body18264%_
                                           (##values-ref _g24077_ 1))
                                          (_%tail?18265%_
                                           (##values-ref _g24077_ 2)))
                                      (let* ((_%$%g1826718275%_
                                              (lambda (_%$%g1826818271%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g1826818271%_)))
                                             (_%$%g1826618329%_
                                              (lambda (_%$%g1826818279%_)
                                                (let* ((_%$%g1829518303%_
                                                        (lambda (_%$%g1829618299%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g1829618299%_)))
                                                       (_%$%g1829418325%_
                                                        (lambda (_%$%g1829618307%_)
                                                          (if _%tail?18265%_
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'lambda%)
                            (cons _%$%g1826818279%_
                                  (cons (cons (gx#datum->syntax '#f 'apply)
                                              _%$%g1829618307%_)
                                        '())))
                      (cons (gx#datum->syntax '#f 'lambda%)
                            (cons _%$%g1826818279%_
                                  (cons _%$%g1829618307%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g1829418325%_
                                                   _%body18264%_)))))
                                        (declare (not safe))
                                        (_%$%g1826618329%_ _%hd18262%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1822118232%_ _%$%g1822218236%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1822118232%_ _%$%g1822218236%_))))))
            (declare (not safe))
            (_%$%g1822018333%_ _%stx18215%_)))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#<>|
      (lambda (_%$stx18463%_)
        (let ((_%$%g1846618473%_
               (lambda (_%$%g1846718469%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g1846718469%_))))
          (declare (not safe))
          (_%$%g1846618473%_ _%$stx18463%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#<...>|
      (lambda (_%$stx18477%_)
        (let ((_%$%g1848018487%_
               (lambda (_%$%g1848118483%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g1848118483%_))))
          (declare (not safe))
          (_%$%g1848018487%_ _%$stx18477%_))))))
