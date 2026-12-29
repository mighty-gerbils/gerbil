(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/mop~MOP-1[1]#_g30836_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/mop~MOP-1[1]#module-type-id|
      (lambda (_%type-t25689%_)
        (let* ((_%ctx25692%_ (gx#current-expander-context))
               (_%ns25695%_ (gx#module-context-ns _%ctx25692%_))
               (_%phi25698%_ (gx#current-expander-phi))
               (_%name25701%_
                (|gerbil/core/mop~MOP-1[1]#module-type-name|
                 (gx#stx-e _%type-t25689%_)
                 _%ctx25692%_)))
          (if (fxzero? _%phi25698%_)
              (if _%ns25695%_
                  (gx#stx-identifier
                   _%type-t25689%_
                   _%ns25695%_
                   '"#"
                   _%name25701%_
                   '"::t")
                  (gx#stx-identifier _%type-t25689%_ _%name25701%_ '"::t"))
              (gx#stx-identifier
               _%type-t25689%_
               (let ((_%$e25708%_ _%ns25695%_))
                 (if _%$e25708%_ _%$e25708%_ '""))
               '"["
               (number->string _%phi25698%_)
               '"]#"
               _%name25701%_
               '"::t")))))
    (define |gerbil/core/mop~MOP-1[1]#generated-type-names|
      (make-hash-table-eq 'weak-keys: '#t))
    (define |gerbil/core/mop~MOP-1[1]#module-type-name|
      (lambda (_%name25668%_ _%ctx25670%_)
        (if (gx#generated-name? _%name25668%_)
            (let ((_%numbers25679%_
                   (let ((_%$e25672%_
                          (hash-get
                           |gerbil/core/mop~MOP-1[1]#generated-type-names|
                           _%ctx25670%_)))
                     (if _%$e25672%_
                         _%$e25672%_
                         (let ((_%numbers25676%_ (make-hash-table-eq)))
                           (hash-put!
                            |gerbil/core/mop~MOP-1[1]#generated-type-names|
                            _%ctx25670%_
                            _%numbers25676%_)
                           _%numbers25676%_)))))
              (make-symbol
               '"$%"
               (gx#expander-context-id _%ctx25670%_)
               '":"
               (let ((_%$e25682%_ (hash-get _%numbers25679%_ _%name25668%_)))
                 (if _%$e25682%_
                     _%$e25682%_
                     (let ((_%number25686%_
                            (fx1+ (hash-length _%numbers25679%_))))
                       (hash-put!
                        _%numbers25679%_
                        _%name25668%_
                        _%number25686%_)
                       _%number25686%_)))))
            _%name25668%_)))
    (define |gerbil/core/mop~MOP-1[1]#make-class-type-id|
      (lambda (_%type-t25665%_)
        (if (gx#module-context? (gx#current-expander-context))
            (|gerbil/core/mop~MOP-1[1]#module-type-id| _%type-t25665%_)
            (make-symbol '"__" (gensym (gx#stx-e _%type-t25665%_)) '"::t"))))
    (define |gerbil/core/mop~MOP-1[1]#generate-typedef|
      (lambda (_%stx24100%_ _%struct?24102%_)
        (letrec ((_%wrap24104%_
                  (lambda (_%e-stx25662%_)
                    (gx#stx-wrap-source
                     _%e-stx25662%_
                     (gx#stx-source _%stx24100%_))))
                 (_%slot-name24106%_
                  (lambda (_%slot-spec25579%_)
                    (let* ((_%$%g2558225601%_
                            (lambda (_%$%g2558325597%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2558325597%_)))
                           (_%$%g2558125658%_
                            (lambda (_%$%g2558325605%_)
                              (if (gx#stx-pair? _%$%g2558325605%_)
                                  (let ((_%$%e2558725608%_
                                         (gx#syntax-e _%$%g2558325605%_)))
                                    (let ((_%$%hd2558825612%_
                                           (##car _%$%e2558725608%_))
                                          (_%$%tl2558925615%_
                                           (##cdr _%$%e2558725608%_)))
                                      (if (gx#stx-pair? _%$%tl2558925615%_)
                                          (let ((_%$%e2559025618%_
                                                 (gx#syntax-e
                                                  _%$%tl2558925615%_)))
                                            (let ((_%$%hd2559125622%_
                                                   (##car _%$%e2559025618%_))
                                                  (_%$%tl2559225625%_
                                                   (##cdr _%$%e2559025618%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl2559225625%_)
                                                  (let ((_%$%e2559325628%_
                                                         (gx#syntax-e
                                                          _%$%tl2559225625%_)))
                                                    (let ((_%$%hd2559425632%_
                                                           (##car _%$%e2559325628%_))
                                                          (_%$%tl2559525635%_
                                                           (##cdr _%$%e2559325628%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl2559525635%_)
                                                          _%$%hd2558825612%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%g2558225601%_
                                                             _%$%g2558325605%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g2558225601%_
                                                     _%$%g2558325605%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g2558225601%_
                                             _%$%g2558325605%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2558225601%_ _%$%g2558325605%_))))))
                      (declare (not safe))
                      (_%$%g2558125658%_ _%slot-spec25579%_))))
                 (_%class-opt?24107%_
                  (lambda (_%key25576%_)
                    (memq (gx#stx-e _%key25576%_)
                          '(struct:
                            slots:
                            id:
                            name:
                            properties:
                            constructor:
                            final:
                            mixin:
                            metaclass:))))
                 (_%abstract-class?24108%_
                  (lambda (_%props25494%_)
                    (if _%props25494%_
                        (let* ((_%__stx3041630418%_ _%props25494%_)
                               (_%$%g2549825512%_
                                (lambda ()
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%__stx3041630418%_))))
                          (let ((_%__kont3041930420%_
                                 (lambda (_%$%g2550025550%_)
                                   (let ((_%properties25565%_
                                          (gx#syntax->datum
                                           _%$%g2550025550%_)))
                                     (if (or (agetq 'abstract:
                                                    _%properties25565%_)
                                             (agetq 'system:
                                                    _%properties25565%_))
                                         '#t
                                         '#f))))
                                (_%__kont3042130422%_ (lambda () 'unknown)))
                            (if (gx#stx-pair? _%__stx3041630418%_)
                                (let ((_%$%e2550125530%_
                                       (gx#syntax-e _%__stx3041630418%_)))
                                  (let ((_%$%tl2550325537%_
                                         (##cdr _%$%e2550125530%_))
                                        (_%$%hd2550225534%_
                                         (##car _%$%e2550125530%_)))
                                    (if (gx#identifier? _%$%hd2550225534%_)
                                        (if (gx#free-identifier=?
                                             |gerbil/core/mop~MOP-1[1]#_g30836_|
                                             _%$%hd2550225534%_)
                                            (if (gx#stx-pair?
                                                 _%$%tl2550325537%_)
                                                (let ((_%$%e2550425540%_
                                                       (gx#syntax-e
                                                        _%$%tl2550325537%_)))
                                                  (let ((_%$%tl2550625547%_
                                                         (##cdr _%$%e2550425540%_))
                                                        (_%$%hd2550525544%_
                                                         (##car _%$%e2550425540%_)))
                                                    (if (gx#stx-null?
                                                         _%$%tl2550625547%_)
                                                        (_%__kont3041930420%_
                                                         _%$%hd2550525544%_)
                                                        (_%__kont3042130422%_))))
                                                (_%__kont3042130422%_))
                                            (_%__kont3042130422%_))
                                        (_%__kont3042130422%_))))
                                (_%__kont3042130422%_))))
                        '#f))))
          (let* ((_%$%g2411024137%_
                  (lambda (_%$%g2411124133%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2411124133%_)))
                 (_%$%g2410925490%_
                  (lambda (_%$%g2411124141%_)
                    (if (gx#stx-pair? _%$%g2411124141%_)
                        (let ((_%$%e2411724144%_
                               (gx#syntax-e _%$%g2411124141%_)))
                          (let ((_%$%hd2411824148%_ (##car _%$%e2411724144%_))
                                (_%$%tl2411924151%_ (##cdr _%$%e2411724144%_)))
                            (if (gx#stx-pair? _%$%tl2411924151%_)
                                (let ((_%$%e2412024154%_
                                       (gx#syntax-e _%$%tl2411924151%_)))
                                  (let ((_%$%hd2412124158%_
                                         (##car _%$%e2412024154%_))
                                        (_%$%tl2412224161%_
                                         (##cdr _%$%e2412024154%_)))
                                    (if (gx#stx-pair? _%$%tl2412224161%_)
                                        (let ((_%$%e2412324164%_
                                               (gx#syntax-e
                                                _%$%tl2412224161%_)))
                                          (let ((_%$%hd2412424168%_
                                                 (##car _%$%e2412324164%_))
                                                (_%$%tl2412524171%_
                                                 (##cdr _%$%e2412324164%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl2412524171%_)
                                                (let ((_%$%e2412624174%_
                                                       (gx#syntax-e
                                                        _%$%tl2412524171%_)))
                                                  (let ((_%$%hd2412724178%_
                                                         (##car _%$%e2412624174%_))
                                                        (_%$%tl2412824181%_
                                                         (##cdr _%$%e2412624174%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl2412824181%_)
                                                        (let ((_%$%e2412924184%_
                                                               (gx#syntax-e
                                                                _%$%tl2412824181%_)))
                                                          (let ((_%$%hd2413024188%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2412924184%_))
                        (_%$%tl2413124191%_ (##cdr _%$%e2412924184%_)))
                    (if (and (gx#identifier? _%$%hd2412124158%_)
                             (gx#identifier-list? _%$%hd2412424168%_)
                             (or (gx#identifier? _%$%hd2412724178%_)
                                 (gx#stx-false? _%$%hd2412724178%_))
                             (gx#identifier? _%$%hd2413024188%_)
                             (gx#stx-plist?
                              _%$%tl2413124191%_
                              _%class-opt?24107%_))
                        (let* ((_%struct?24239%_
                                (let ((_%$e24229%_ _%struct?24102%_))
                                  (if _%$e24229%_
                                      _%$e24229%_
                                      (let ((_%$e24233%_
                                             (gx#stx-getq
                                              'struct:
                                              _%$%tl2413124191%_)))
                                        (if _%$e24233%_
                                            (gx#stx-e _%$e24233%_)
                                            '#f)))))
                               (_%slots24246%_
                                (let ((_%$e24242%_
                                       (gx#stx-getq
                                        'slots:
                                        _%$%tl2413124191%_)))
                                  (if _%$e24242%_ _%$e24242%_ '())))
                               (_%mixin-slots24253%_
                                (let ((_%$e24249%_
                                       (gx#stx-getq
                                        'mixin:
                                        _%$%tl2413124191%_)))
                                  (if _%$e24249%_ _%$e24249%_ '())))
                               (_%accessible-slots24256%_
                                (append (gx#syntax->list _%slots24246%_)
                                        (gx#syntax->list
                                         _%mixin-slots24253%_)))
                               (_%metaclass24259%_
                                (gx#stx-getq 'metaclass: _%$%tl2413124191%_))
                               (_%$%g2426224279%_
                                (lambda (_%$%g2426324275%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2426324275%_)))
                               (_%$%g2426125486%_
                                (lambda (_%$%g2426324283%_)
                                  (if (gx#stx-pair/null? _%$%g2426324283%_)
                                      (let ((_g30837_
                                             (gx#syntax-split-splice
                                              _%$%g2426324283%_
                                              '0)))
                                        (begin
                                          (let ((_g30838_
                                                 (if (##values? _g30837_)
                                                     (##values-length _g30837_)
                                                     1)))
                                            (if (not (##fx= _g30838_ 2))
                                                (error "Context expects 2 values"
                                                       _g30838_)))
                                          (let ((_%$%target2426524286%_
                                                 (##values-ref _g30837_ 0))
                                                (_%$%tl2426724289%_
                                                 (##values-ref _g30837_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl2426724289%_)
                                                (letrec ((_%$%loop2426824292%_
                                                          (lambda (_%$%hd2426624296%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%slot2427224299%_)
                    (if (gx#stx-pair? _%$%hd2426624296%_)
                        (let ((_%$%e2426924301%_
                               (gx#syntax-e _%$%hd2426624296%_)))
                          (let ((_%$%lp-hd2427024305%_
                                 (##car _%$%e2426924301%_))
                                (_%$%lp-tl2427124308%_
                                 (##cdr _%$%e2426924301%_)))
                            (let ((__tmp30839
                                   (cons _%$%lp-hd2427024305%_
                                         _%$%slot2427224299%_)))
                              (declare (not safe))
                              (_%$%loop2426824292%_
                               _%$%lp-tl2427124308%_
                               __tmp30839))))
                        (let* ((_%$%slot2427324311%_
                                (reverse _%$%slot2427224299%_))
                               (_%$%g2433524343%_
                                (lambda (_%$%g2433624339%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2433624339%_)))
                               (_%$%g2433425482%_
                                (lambda (_%$%g2433624347%_)
                                  (let* ((_%$%g2436324371%_
                                          (lambda (_%$%g2436424367%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2436424367%_)))
                                         (_%$%g2436225478%_
                                          (lambda (_%$%g2436424375%_)
                                            (let* ((_%$%g2439124399%_
                                                    (lambda (_%$%g2439224395%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2439224395%_)))
                                                   (_%$%g2439025470%_
                                                    (lambda (_%$%g2439224403%_)
                                                      (let* ((_%$%g2441924427%_
                                                              (lambda (_%$%g2442024423%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2442024423%_)))
                     (_%$%g2441825462%_
                      (lambda (_%$%g2442024431%_)
                        (let* ((_%$%g2444724455%_
                                (lambda (_%$%g2444824451%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2444824451%_)))
                               (_%$%g2444625458%_
                                (lambda (_%$%g2444824459%_)
                                  (let* ((_%$%g2447524483%_
                                          (lambda (_%$%g2447624479%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2447624479%_)))
                                         (_%$%g2447425454%_
                                          (lambda (_%$%g2447624487%_)
                                            (let* ((_%$%g2450324511%_
                                                    (lambda (_%$%g2450424507%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2450424507%_)))
                                                   (_%$%g2450225450%_
                                                    (lambda (_%$%g2450424515%_)
                                                      (let* ((_%$%g2453124539%_
                                                              (lambda (_%$%g2453224535%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2453224535%_)))
                     (_%$%g2453025446%_
                      (lambda (_%$%g2453224543%_)
                        (let* ((_%$%g2455924567%_
                                (lambda (_%$%g2456024563%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2456024563%_)))
                               (_%$%g2455825442%_
                                (lambda (_%$%g2456024571%_)
                                  (let* ((_%$%g2458724595%_
                                          (lambda (_%$%g2458824591%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2458824591%_)))
                                         (_%$%g2458625438%_
                                          (lambda (_%$%g2458824599%_)
                                            (let* ((_%$%g2461524623%_
                                                    (lambda (_%$%g2461624619%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2461624619%_)))
                                                   (_%$%g2461425430%_
                                                    (lambda (_%$%g2461624627%_)
                                                      (let* ((_%$%g2464324651%_
                                                              (lambda (_%$%g2464424647%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2464424647%_)))
                     (_%$%g2464225426%_
                      (lambda (_%$%g2464424655%_)
                        (let* ((_%$%g2467124679%_
                                (lambda (_%$%g2467224675%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2467224675%_)))
                               (_%$%g2467025422%_
                                (lambda (_%$%g2467224683%_)
                                  (let* ((_%$%g2469924707%_
                                          (lambda (_%$%g2470024703%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2470024703%_)))
                                         (_%$%g2469825387%_
                                          (lambda (_%$%g2470024711%_)
                                            (let* ((_%$%g2472724735%_
                                                    (lambda (_%$%g2472824731%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2472824731%_)))
                                                   (_%$%g2472625383%_
                                                    (lambda (_%$%g2472824739%_)
                                                      (let* ((_%$%g2475524763%_
                                                              (lambda (_%$%g2475624759%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2475624759%_)))
                     (_%$%g2475425371%_
                      (lambda (_%$%g2475624767%_)
                        (let* ((_%$%g2478324791%_
                                (lambda (_%$%g2478424787%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2478424787%_)))
                               (_%$%g2478225359%_
                                (lambda (_%$%g2478424795%_)
                                  (let* ((_%$%g2481124819%_
                                          (lambda (_%$%g2481224815%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2481224815%_)))
                                         (_%$%g2481025349%_
                                          (lambda (_%$%g2481224823%_)
                                            (let* ((_%$%g2483924847%_
                                                    (lambda (_%$%g2484024843%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2484024843%_)))
                                                   (_%$%g2483825345%_
                                                    (lambda (_%$%g2484024851%_)
                                                      (let* ((_%$%g2486724893%_
                                                              (lambda (_%$%g2486824889%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2486824889%_)))
                     (_%$%g2486625257%_
                      (lambda (_%$%g2486824897%_)
                        (if (gx#stx-pair/null? _%$%g2486824897%_)
                            (let ((_g30840_
                                   (gx#syntax-split-splice
                                    _%$%g2486824897%_
                                    '0)))
                              (begin
                                (let ((_g30841_
                                       (if (##values? _g30840_)
                                           (##values-length _g30840_)
                                           1)))
                                  (if (not (##fx= _g30841_ 2))
                                      (error "Context expects 2 values"
                                             _g30841_)))
                                (let ((_%$%target2487124900%_
                                       (##values-ref _g30840_ 0))
                                      (_%$%tl2487324903%_
                                       (##values-ref _g30840_ 1)))
                                  (if (gx#stx-null? _%$%tl2487324903%_)
                                      (letrec ((_%$%loop2487424906%_
                                                (lambda (_%$%hd2487224910%_
                                                         _%$%def-setf2487824913%_
                                                         _%$%def-getf2487924914%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd2487224910%_)
                                                      (let ((_%$%e2487524916%_
                                                             (gx#syntax-e
                                                              _%$%hd2487224910%_)))
                                                        (let ((_%$%lp-hd2487624920%_
                                                               (##car _%$%e2487524916%_))
                                                              (_%$%lp-tl2487724923%_
                                                               (##cdr _%$%e2487524916%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%lp-hd2487624920%_)
                                                              (let ((_%$%e2488224926%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%lp-hd2487624920%_)))
                        (let ((_%$%hd2488324930%_ (##car _%$%e2488224926%_))
                              (_%$%tl2488424933%_ (##cdr _%$%e2488224926%_)))
                          (if (gx#stx-pair? _%$%tl2488424933%_)
                              (let ((_%$%e2488524936%_
                                     (gx#syntax-e _%$%tl2488424933%_)))
                                (let ((_%$%hd2488624940%_
                                       (##car _%$%e2488524936%_))
                                      (_%$%tl2488724943%_
                                       (##cdr _%$%e2488524936%_)))
                                  (if (gx#stx-null? _%$%tl2488724943%_)
                                      (let ((__tmp30843
                                             (cons _%$%hd2488624940%_
                                                   _%$%def-setf2487824913%_))
                                            (__tmp30842
                                             (cons _%$%hd2488324930%_
                                                   _%$%def-getf2487924914%_)))
                                        (declare (not safe))
                                        (_%$%loop2487424906%_
                                         _%$%lp-tl2487724923%_
                                         __tmp30843
                                         __tmp30842))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2486724893%_
                                         _%$%g2486824897%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2486724893%_ _%$%g2486824897%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g2486724893%_ _%$%g2486824897%_)))))
              (let ((_%$%def-setf2488024946%_
                     (reverse _%$%def-setf2487824913%_))
                    (_%$%def-getf2488124948%_
                     (reverse _%$%def-getf2487924914%_)))
                (let* ((_%$%g2496924995%_
                        (lambda (_%$%g2497024991%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g2497024991%_)))
                       (_%$%g2496825105%_
                        (lambda (_%$%g2497024999%_)
                          (if (gx#stx-pair/null? _%$%g2497024999%_)
                              (let ((_g30844_
                                     (gx#syntax-split-splice
                                      _%$%g2497024999%_
                                      '0)))
                                (begin
                                  (let ((_g30845_
                                         (if (##values? _g30844_)
                                             (##values-length _g30844_)
                                             1)))
                                    (if (not (##fx= _g30845_ 2))
                                        (error "Context expects 2 values"
                                               _g30845_)))
                                  (let ((_%$%target2497325002%_
                                         (##values-ref _g30844_ 0))
                                        (_%$%tl2497525005%_
                                         (##values-ref _g30844_ 1)))
                                    (if (gx#stx-null? _%$%tl2497525005%_)
                                        (letrec ((_%$%loop2497625008%_
                                                  (lambda (_%$%hd2497425012%_
                                                           _%$%def-usetf2498025015%_
                                                           _%$%def-ugetf2498125016%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd2497425012%_)
                                                        (let ((_%$%e2497725018%_
                                                               (gx#syntax-e
                                                                _%$%hd2497425012%_)))
                                                          (let ((_%$%lp-hd2497825022%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2497725018%_))
                        (_%$%lp-tl2497925025%_ (##cdr _%$%e2497725018%_)))
                    (if (gx#stx-pair? _%$%lp-hd2497825022%_)
                        (let ((_%$%e2498425028%_
                               (gx#syntax-e _%$%lp-hd2497825022%_)))
                          (let ((_%$%hd2498525032%_ (##car _%$%e2498425028%_))
                                (_%$%tl2498625035%_ (##cdr _%$%e2498425028%_)))
                            (if (gx#stx-pair? _%$%tl2498625035%_)
                                (let ((_%$%e2498725038%_
                                       (gx#syntax-e _%$%tl2498625035%_)))
                                  (let ((_%$%hd2498825042%_
                                         (##car _%$%e2498725038%_))
                                        (_%$%tl2498925045%_
                                         (##cdr _%$%e2498725038%_)))
                                    (if (gx#stx-null? _%$%tl2498925045%_)
                                        (let ((__tmp30847
                                               (cons _%$%hd2498825042%_
                                                     _%$%def-usetf2498025015%_))
                                              (__tmp30846
                                               (cons _%$%hd2498525032%_
                                                     _%$%def-ugetf2498125016%_)))
                                          (declare (not safe))
                                          (_%$%loop2497625008%_
                                           _%$%lp-tl2497925025%_
                                           __tmp30847
                                           __tmp30846))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2496924995%_
                                           _%$%g2497024999%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2496924995%_ _%$%g2497024999%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2496924995%_ _%$%g2497024999%_)))))
                (let ((_%$%def-usetf2498225048%_
                       (reverse _%$%def-usetf2498025015%_))
                      (_%$%def-ugetf2498325050%_
                       (reverse _%$%def-ugetf2498125016%_)))
                  (let ((__tmp30848
                         (cons (gx#datum->syntax '#f 'begin)
                               (cons _%$%g2478424795%_
                                     (cons _%$%g2436424375%_
                                           (cons _%$%g2484024851%_
                                                 (cons _%$%g2481224823%_
                                                       (foldr (lambda (_%$%g2507225081%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g2507325084%_)
                        (cons _%$%g2507225081%_ _%$%g2507325084%_))
                      (foldr (lambda (_%$%g2507425087%_ _%$%g2507525090%_)
                               (cons _%$%g2507425087%_ _%$%g2507525090%_))
                             (foldr (lambda (_%$%g2507625093%_
                                             _%$%g2507725096%_)
                                      (cons _%$%g2507625093%_
                                            _%$%g2507725096%_))
                                    (foldr (lambda (_%$%g2507825099%_
                                                    _%$%g2507925102%_)
                                             (cons _%$%g2507825099%_
                                                   _%$%g2507925102%_))
                                           '()
                                           _%$%def-usetf2498225048%_)
                                    _%$%def-ugetf2498325050%_)
                             _%$%def-setf2488024946%_)
                      _%$%def-getf2488124948%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    (declare (not safe))
                    (_%wrap24104%_ __tmp30848)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop2497625008%_
                                             _%$%target2497325002%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2496924995%_
                                           _%$%g2497024999%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2496924995%_ _%$%g2497024999%_)))))
                       (__tmp30849
                        (gx#stx-map
                         (lambda (_%ref25109%_)
                           (let* ((_%$%g2511225131%_
                                   (lambda (_%$%g2511325127%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g2511325127%_)))
                                  (_%$%g2511125253%_
                                   (lambda (_%$%g2511325135%_)
                                     (if (gx#stx-pair? _%$%g2511325135%_)
                                         (let ((_%$%e2511725138%_
                                                (gx#syntax-e
                                                 _%$%g2511325135%_)))
                                           (let ((_%$%hd2511825142%_
                                                  (##car _%$%e2511725138%_))
                                                 (_%$%tl2511925145%_
                                                  (##cdr _%$%e2511725138%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl2511925145%_)
                                                 (let ((_%$%e2512025148%_
                                                        (gx#syntax-e
                                                         _%$%tl2511925145%_)))
                                                   (let ((_%$%hd2512125152%_
                                                          (##car _%$%e2512025148%_))
                                                         (_%$%tl2512225155%_
                                                          (##cdr _%$%e2512025148%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl2512225155%_)
                                                         (let ((_%$%e2512325158%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl2512225155%_)))
                   (let ((_%$%hd2512425162%_ (##car _%$%e2512325158%_))
                         (_%$%tl2512525165%_ (##cdr _%$%e2512325158%_)))
                     (if (gx#stx-null? _%$%tl2512525165%_)
                         (let* ((_%$%g2518925204%_
                                 (lambda (_%$%g2519025200%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g2519025200%_)))
                                (_%$%g2518825249%_
                                 (lambda (_%$%g2519025208%_)
                                   (if (gx#stx-pair? _%$%g2519025208%_)
                                       (let ((_%$%e2519325211%_
                                              (gx#syntax-e _%$%g2519025208%_)))
                                         (let ((_%$%hd2519425215%_
                                                (##car _%$%e2519325211%_))
                                               (_%$%tl2519525218%_
                                                (##cdr _%$%e2519325211%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl2519525218%_)
                                               (let ((_%$%e2519625221%_
                                                      (gx#syntax-e
                                                       _%$%tl2519525218%_)))
                                                 (let ((_%$%hd2519725225%_
                                                        (##car _%$%e2519625221%_))
                                                       (_%$%tl2519825228%_
                                                        (##cdr _%$%e2519625221%_)))
                                                   (if (gx#stx-null?
                                                        _%$%tl2519825228%_)
                                                       (cons (let ((__tmp30850
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (gx#datum->syntax '#f 'def)
                                  (cons _%$%hd2519425215%_
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'begin-annotation)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '@mop.accessor)
                        (cons _%$%g2447624487%_
                              (cons _%$%hd2511825142%_ (cons '#f '()))))
                  (cons (cons (gx#datum->syntax
                               '#f
                               'make-class-slot-unchecked-accessor)
                              (cons _%$%hd2412124158%_
                                    (cons (cons (gx#datum->syntax '#f 'quote)
                                                (cons _%$%hd2511825142%_ '()))
                                          '())))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))))
                       (declare (not safe))
                       (_%wrap24104%_ __tmp30850))
                     (cons (let ((__tmp30851
                                  (cons (gx#datum->syntax '#f 'def)
                                        (cons _%$%hd2519725225%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'begin-annotation)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '@mop.mutator)
                              (cons _%$%g2447624487%_
                                    (cons _%$%hd2511825142%_ (cons '#f '()))))
                        (cons (cons (gx#datum->syntax
                                     '#f
                                     'make-class-slot-unchecked-mutator)
                                    (cons _%$%hd2412124158%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'quote)
                                                      (cons _%$%hd2511825142%_
                                                            '()))
                                                '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))))
                             (declare (not safe))
                             (_%wrap24104%_ __tmp30851))
                           '()))
               (let ()
                 (declare (not safe))
                 (_%$%g2518925204%_ _%$%g2519025208%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g2518925204%_
                                                  _%$%g2519025208%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g2518925204%_
                                          _%$%g2519025208%_)))))
                                (__tmp30852
                                 (list (gx#stx-identifier
                                        _%$%hd2512125152%_
                                        '"&"
                                        _%$%hd2512125152%_)
                                       (gx#stx-identifier
                                        _%$%hd2512425162%_
                                        '"&"
                                        _%$%hd2512425162%_))))
                           (declare (not safe))
                           (_%$%g2518825249%_ __tmp30852))
                         (let ()
                           (declare (not safe))
                           (_%$%g2511225131%_ _%$%g2511325135%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g2511225131%_ _%$%g2511325135%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g2511225131%_
                                                    _%$%g2511325135%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g2511225131%_
                                            _%$%g2511325135%_))))))
                             (declare (not safe))
                             (_%$%g2511125253%_ _%ref25109%_)))
                         _%accessible-slots24256%_)))
                  (declare (not safe))
                  (_%$%g2496825105%_ __tmp30849)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop2487424906%_
                                           _%$%target2487124900%_
                                           '()
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2486724893%_
                                         _%$%g2486824897%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2486724893%_ _%$%g2486824897%_)))))
                     (__tmp30853
                      (gx#stx-map
                       (lambda (_%ref25261%_)
                         (let* ((_%$%g2526425283%_
                                 (lambda (_%$%g2526525279%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g2526525279%_)))
                                (_%$%g2526325341%_
                                 (lambda (_%$%g2526525287%_)
                                   (if (gx#stx-pair? _%$%g2526525287%_)
                                       (let ((_%$%e2526925290%_
                                              (gx#syntax-e _%$%g2526525287%_)))
                                         (let ((_%$%hd2527025294%_
                                                (##car _%$%e2526925290%_))
                                               (_%$%tl2527125297%_
                                                (##cdr _%$%e2526925290%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl2527125297%_)
                                               (let ((_%$%e2527225300%_
                                                      (gx#syntax-e
                                                       _%$%tl2527125297%_)))
                                                 (let ((_%$%hd2527325304%_
                                                        (##car _%$%e2527225300%_))
                                                       (_%$%tl2527425307%_
                                                        (##cdr _%$%e2527225300%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl2527425307%_)
                                                       (let ((_%$%e2527525310%_
                                                              (gx#syntax-e
                                                               _%$%tl2527425307%_)))
                                                         (let ((_%$%hd2527625314%_
                                                                (##car _%$%e2527525310%_))
                                                               (_%$%tl2527725317%_
                                                                (##cdr _%$%e2527525310%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl2527725317%_)
                                                               (cons (let ((__tmp30854
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons (gx#datum->syntax '#f 'def)
                                          (cons _%$%hd2527325304%_
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'begin-annotation)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 '@mop.accessor)
                                (cons _%$%g2447624487%_
                                      (cons _%$%hd2527025294%_
                                            (cons '#t '()))))
                          (cons (cons (gx#datum->syntax
                                       '#f
                                       'make-class-slot-accessor)
                                      (cons _%$%hd2412124158%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'quote)
                                                        (cons _%$%hd2527025294%_
                                                              '()))
                                                  '())))
                                '())))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (declare (not safe))
                               (_%wrap24104%_ __tmp30854))
                             (cons (let ((__tmp30855
                                          (cons (gx#datum->syntax '#f 'def)
                                                (cons _%$%hd2527625314%_
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'begin-annotation)
                          (cons (cons (gx#datum->syntax '#f '@mop.mutator)
                                      (cons _%$%g2447624487%_
                                            (cons _%$%hd2527025294%_
                                                  (cons '#t '()))))
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             'make-class-slot-mutator)
                                            (cons _%$%hd2412124158%_
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'quote)
                                                              (cons _%$%hd2527025294%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (declare (not safe))
                                     (_%wrap24104%_ __tmp30855))
                                   '()))
                       (let ()
                         (declare (not safe))
                         (_%$%g2526425283%_ _%$%g2526525287%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g2526425283%_ _%$%g2526525287%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g2526425283%_
                                                  _%$%g2526525287%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g2526425283%_
                                          _%$%g2526525287%_))))))
                           (declare (not safe))
                           (_%$%g2526325341%_ _%ref25261%_)))
                       _%accessible-slots24256%_)))
                (declare (not safe))
                (_%$%g2486625257%_ __tmp30853))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30856
                                                    (let ((__tmp30857
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'def)
                         (cons _%$%hd2413024188%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'begin-annotation)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@mop.predicate)
                                                       (cons _%$%g2447624487%_
                                                             '()))
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'make-class-predicate)
                                                             (cons _%$%hd2412124158%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
              (declare (not safe))
              (_%wrap24104%_ __tmp30857))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g2483825345%_ __tmp30856))))
                                         (__tmp30858
                                          (if (gx#stx-false?
                                               _%$%hd2412724178%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'begin)
                                                    '())
                                              (if (gx#stx-e _%$%g2433624347%_)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'def)
                                                        (cons (cons _%$%hd2412724178%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#datum->syntax '#f 'args))
                      (cons (cons (gx#datum->syntax '#f 'apply)
                                  (cons (gx#datum->syntax '#f 'make-instance)
                                        (cons _%$%hd2412124158%_
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'args)
                                                    '()))))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((__tmp30859
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'def)
                                                               (cons _%$%hd2412724178%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (gx#datum->syntax
                                          '#f
                                          'begin-annotation)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      '@mop.constructor)
                                                     (cons _%$%g2447624487%_
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'lambda)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          '$args)
                         (cons (cons (gx#datum->syntax '#f 'apply)
                                     (cons (gx#datum->syntax
                                            '#f
                                            'make-instance)
                                           (cons _%$%hd2412124158%_
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        '$args)
                                                       '()))))
                               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%wrap24104%_
                                                     __tmp30859))))))
                                    (declare (not safe))
                                    (_%$%g2481025349%_ __tmp30858))))
                               (__tmp30860
                                (let ((__tmp30861
                                       (cons (gx#datum->syntax '#f 'def)
                                             (cons _%$%hd2412124158%_
                                                   (cons (cons (gx#datum->syntax
                                                                '#f
                                                                'begin-annotation)
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    '@mop.class)
                                   (cons _%$%g2439224403%_
                                         (cons _%$%g2450424515%_
                                               (cons (foldr (lambda (_%$%g2536225365%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g2536325368%_)
                      (cons _%$%g2536225365%_ _%$%g2536325368%_))
                    '()
                    _%$%slot2427324311%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g2444824459%_
                                                           (cons _%$%g2453224543%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g2456024571%_
                               (cons _%$%g2458824599%_ '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (cons _%$%g2475624767%_ '())))
                 '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (declare (not safe))
                                  (_%wrap24104%_ __tmp30861))))
                          (declare (not safe))
                          (_%$%g2478225359%_ __tmp30860))))
                     (__tmp30862
                      (cons (gx#datum->syntax '#f 'make-class-type)
                            (cons (cons (gx#datum->syntax '#f 'quote)
                                        (cons _%$%g2439224403%_ '()))
                                  (cons (cons (gx#datum->syntax '#f 'quote)
                                              (cons _%$%g2442024431%_ '()))
                                        (cons _%$%g2472824739%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons (foldr (lambda (_%$%g2537425377%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        _%$%g2537525380%_)
                                 (cons _%$%g2537425377%_ _%$%g2537525380%_))
                               '()
                               _%$%slot2427324311%_)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%g2470024711%_
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote)
                              (cons _%$%g2444824459%_ '()))
                        '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (declare (not safe))
                (_%$%g2475425371%_ __tmp30862))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30863
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'list)
                                                          _%$%hd2412424168%_)))
                                              (declare (not safe))
                                              (_%$%g2472625383%_ __tmp30863))))
                                         (__tmp30864
                                          (if (gx#stx-e _%metaclass24259%_)
                                              (let* ((_%$%g2539125399%_
                                                      (lambda (_%$%g2539225395%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g2539225395%_)))
                                                     (_%$%g2539025418%_
                                                      (lambda (_%$%g2539225403%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               '@list)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '@list)
                                  (cons 'metaclass:
                                        (cons '::
                                              (cons _%$%g2539225403%_ '()))))
                            (cons ':: (cons _%$%g2467224683%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g2539025418%_
                                                 _%metaclass24259%_))
                                              _%$%g2467224683%_)))
                                    (declare (not safe))
                                    (_%$%g2469825387%_ __tmp30864))))
                               (__tmp30865
                                (if _%struct?24239%_
                                    (cons (gx#datum->syntax '#f '@list)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '@list)
                                                      (cons 'struct: '#t))
                                                (cons '::
                                                      (cons _%$%g2464424655%_
                                                            '()))))
                                    _%$%g2464424655%_)))
                          (declare (not safe))
                          (_%$%g2467025422%_ __tmp30865))))
                     (__tmp30866
                      (if (gx#stx-e _%$%g2456024571%_)
                          (cons (gx#datum->syntax '#f '@list)
                                (cons (cons (gx#datum->syntax '#f '@list)
                                            (cons 'final: '#t))
                                      (cons ':: (cons _%$%g2461624627%_ '()))))
                          _%$%g2461624627%_)))
                (declare (not safe))
                (_%$%g2464225426%_ __tmp30866))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30867
                                                    (let ((_%$e25434%_
                                                           (gx#stx-getq
                                                            'properties:
                                                            _%$%tl2413124191%_)))
                                                      (if _%$e25434%_
                                                          _%$e25434%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '@list)
                        '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g2461425430%_ __tmp30867))))
                                         (__tmp30868
                                          (if (gx#stx-e _%metaclass24259%_)
                                              (gx#core-quote-syntax
                                               _%metaclass24259%_)
                                              '#f)))
                                    (declare (not safe))
                                    (_%$%g2458625438%_ __tmp30868))))
                               (__tmp30869
                                (gx#stx-getq 'final: _%$%tl2413124191%_)))
                          (declare (not safe))
                          (_%$%g2455825442%_ __tmp30869)))))
                (declare (not safe))
                (_%$%g2453025446%_ _%struct?24239%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30870
                                                    (gx#stx-map
                                                     gx#core-quote-syntax
                                                     _%$%hd2412424168%_)))
                                              (declare (not safe))
                                              (_%$%g2450225450%_ __tmp30870))))
                                         (__tmp30871
                                          (gx#core-quote-syntax
                                           _%$%hd2412124158%_)))
                                    (declare (not safe))
                                    (_%$%g2447425454%_ __tmp30871))))
                               (__tmp30872
                                (gx#stx-getq
                                 'constructor:
                                 _%$%tl2413124191%_)))
                          (declare (not safe))
                          (_%$%g2444625458%_ __tmp30872))))
                     (__tmp30873
                      (let ((_%$e25466%_
                             (gx#stx-getq 'name: _%$%tl2413124191%_)))
                        (if _%$e25466%_ _%$e25466%_ _%$%hd2412124158%_))))
                (declare (not safe))
                (_%$%g2441825462%_ __tmp30873))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30874
                                                    (let ((_%$e25474%_
                                                           (gx#stx-getq
                                                            'id:
                                                            _%$%tl2413124191%_)))
                                                      (if _%$e25474%_
                                                          _%$e25474%_
                                                          (|gerbil/core/mop~MOP-1[1]#make-class-type-id|
                                                           _%$%hd2412124158%_)))))
                                              (declare (not safe))
                                              (_%$%g2439025470%_ __tmp30874))))
                                         (__tmp30875
                                          (if (gx#stx-e _%$%g2433624347%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     '%#bind-runtime-properties!)
                                                    (cons (cons _%$%hd2412124158%_
                                                                '())
                                                          (cons (cons 'abstract:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (cons (gx#datum->syntax '#f 'quote)
                                          (cons _%$%g2433624347%_ '()))
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'begin)
                                                    '()))))
                                    (declare (not safe))
                                    (_%$%g2436225478%_ __tmp30875))))
                               (__tmp30876
                                (let ((__tmp30877
                                       (gx#stx-getq
                                        'properties:
                                        _%$%tl2413124191%_)))
                                  (declare (not safe))
                                  (_%abstract-class?24108%_ __tmp30877))))
                          (declare (not safe))
                          (_%$%g2433425482%_ __tmp30876))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop2426824292%_
                                                     _%$%target2426524286%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2426224279%_
                                                   _%$%g2426324283%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2426224279%_
                                         _%$%g2426324283%_)))))
                               (__tmp30878
                                (gx#stx-map
                                 _%slot-name24106%_
                                 _%slots24246%_)))
                          (declare (not safe))
                          (_%$%g2426125486%_ __tmp30878))
                        (let ()
                          (declare (not safe))
                          (_%$%g2411024137%_ _%$%g2411124141%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g2411024137%_ _%$%g2411124141%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2411024137%_
                                                   _%$%g2411124141%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2411024137%_
                                           _%$%g2411124141%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2411024137%_ _%$%g2411124141%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2411024137%_ _%$%g2411124141%_))))))
            (declare (not safe))
            (_%$%g2410925490%_ _%stx24100%_)))))
    (define |gerbil/core/mop~MOP-1[:0:]#defstruct-type|
      (lambda (_%stx25719%_)
        (|gerbil/core/mop~MOP-1[1]#generate-typedef| _%stx25719%_ '#t)))
    (define |gerbil/core/mop~MOP-1[:0:]#defclass-type|
      (lambda (_%stx25722%_)
        (|gerbil/core/mop~MOP-1[1]#generate-typedef| _%stx25722%_ '#f)))))
