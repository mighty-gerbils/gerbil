(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/mop~MOP-4[1]#_g31075_|
    (##structure
     gx#syntax-quote::t
     '@method
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/mop~MOP-4[1]#typedef-body?|
      (lambda (_%stx28113%_)
        (letrec ((_%body-opt?28116%_
                  (lambda (_%key28119%_)
                    (memq (gx#stx-e _%key28119%_)
                          '(id:
                            struct:
                            name:
                            constructor:
                            transparent:
                            final:
                            print:
                            equal:
                            metaclass:
                            acyclic:)))))
          (gx#stx-plist? _%stx28113%_ _%body-opt?28116%_))))
    (define |gerbil/core/mop~MOP-4[1]#generate-defclass|
      (lambda (_%stx25889%_
               _%id25891%_
               _%super-ref25892%_
               _%slots25893%_
               _%body25894%_)
        (letrec ((_%wrap25896%_
                  (lambda (_%e-stx28110%_)
                    (gx#stx-wrap-source
                     _%e-stx28110%_
                     (gx#stx-source _%stx25889%_))))
                 (_%make-id25898%_
                  (lambda _%args28107%_
                    (apply gx#stx-identifier _%id25891%_ _%args28107%_)))
                 (_%get-mixin-slots25899%_
                  (lambda (_%super28077%_ _%slots28079%_)
                    (letrec* ((_%tab28081%_ (make-hash-table-eq))
                              (_%dedup28083%_
                               (lambda (_%mixins28094%_)
                                 (let _%lp28097%_ ((_%rest28100%_
                                                    _%mixins28094%_)
                                                   (_%r28102%_ '()))
                                   (if (pair? _%rest28100%_)
                                       (let ((_%slot28104%_
                                              (##car _%rest28100%_)))
                                         (if (hash-get
                                              _%tab28081%_
                                              _%slot28104%_)
                                             (let ((__tmp31002
                                                    (##cdr _%rest28100%_)))
                                               (declare (not safe))
                                               (_%lp28097%_
                                                __tmp31002
                                                _%r28102%_))
                                             (begin
                                               (hash-put!
                                                _%tab28081%_
                                                _%slot28104%_
                                                '#t)
                                               (let ((__tmp31004
                                                      (##cdr _%rest28100%_))
                                                     (__tmp31003
                                                      (cons _%slot28104%_
                                                            _%r28102%_)))
                                                 (declare (not safe))
                                                 (_%lp28097%_
                                                  __tmp31004
                                                  __tmp31003)))))
                                       (reverse _%r28102%_))))))
                      (gx#stx-for-each
                       (lambda (_%slot28085%_)
                         (hash-put! _%tab28081%_ (gx#stx-e _%slot28085%_) '#t))
                       _%slots28079%_)
                      (if _%super28077%_
                          (if (gx#identifier? _%super28077%_)
                              (let ((__tmp31005
                                     (let ()
                                       (declare (not safe))
                                       (_%get-mixin-slots-r25900%_
                                        _%super28077%_))))
                                (declare (not safe))
                                (_%dedup28083%_ __tmp31005))
                              (let ((__tmp31006
                                     (concatenate
                                      (map _%get-mixin-slots-r25900%_
                                           _%super28077%_))))
                                (declare (not safe))
                                (_%dedup28083%_ __tmp31006)))
                          '()))))
                 (_%get-mixin-slots-r25900%_
                  (lambda (_%type-id28071%_)
                    (let ((_%info28074%_
                           (gx#syntax-local-value _%type-id28071%_)))
                      (append (let ((__obj30731 _%info28074%_))
                                (if (##structure-direct-instance-of?
                                     __obj30731
                                     'gerbil/core#class-type-info::t)
                                    (##unchecked-structure-ref
                                     __obj30731
                                     '7
                                     '#f
                                     '#f)
                                    (class-slot-ref
                                     gerbil/core/mop~MOP-2#class-type-info::t
                                     __obj30731
                                     'slots)))
                              (concatenate
                               (map _%get-mixin-slots-r25900%_
                                    (let ((__obj30732 _%info28074%_))
                                      (if (##structure-direct-instance-of?
                                           __obj30732
                                           'gerbil/core#class-type-info::t)
                                          (##unchecked-structure-ref
                                           __obj30732
                                           '6
                                           '#f
                                           '#f)
                                          (class-slot-ref
                                           gerbil/core/mop~MOP-2#class-type-info::t
                                           __obj30732
                                           'super))))))))))
          (gx#check-duplicate-identifiers _%slots25893%_ _%stx25889%_)
          (let* ((_%name25902%_ (gx#stx-e _%id25891%_))
                 (_%super25905%_
                  (map gx#syntax-local-value _%super-ref25892%_))
                 (_%struct?25908%_ (gx#stx-getq 'struct: _%body25894%_))
                 (_%$%g2591125919%_
                  (lambda (_%$%g2591225915%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2591225915%_)))
                 (_%$%g2591028067%_
                  (lambda (_%$%g2591225923%_)
                    (let* ((_%$%g2594225950%_
                            (lambda (_%$%g2594325946%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2594325946%_)))
                           (_%$%g2594128063%_
                            (lambda (_%$%g2594325954%_)
                              (let* ((_%$%g2597025978%_
                                      (lambda (_%$%g2597125974%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2597125974%_)))
                                     (_%$%g2596928059%_
                                      (lambda (_%$%g2597125982%_)
                                        (let* ((_%$%g2599826006%_
                                                (lambda (_%$%g2599926002%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2599926002%_)))
                                               (_%$%g2599728055%_
                                                (lambda (_%$%g2599926010%_)
                                                  (let* ((_%$%g2602626034%_
                                                          (lambda (_%$%g2602726030%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2602726030%_)))
                                                         (_%$%g2602528051%_
                                                          (lambda (_%$%g2602726038%_)
                                                            (let* ((_%$%g2605426071%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2605526067%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2605526067%_)))
                           (_%$%g2605328047%_
                            (lambda (_%$%g2605526075%_)
                              (if (gx#stx-pair/null? _%$%g2605526075%_)
                                  (let ((_g31007_
                                         (gx#syntax-split-splice
                                          _%$%g2605526075%_
                                          '0)))
                                    (begin
                                      (let ((_g31008_
                                             (if (##values? _g31007_)
                                                 (##values-length _g31007_)
                                                 1)))
                                        (if (not (##fx= _g31008_ 2))
                                            (error "Context expects 2 values"
                                                   _g31008_)))
                                      (let ((_%$%target2605726078%_
                                             (##values-ref _g31007_ 0))
                                            (_%$%tl2605926081%_
                                             (##values-ref _g31007_ 1)))
                                        (if (gx#stx-null? _%$%tl2605926081%_)
                                            (letrec ((_%$%loop2606026084%_
                                                      (lambda (_%$%hd2605826088%_
                                                               _%$%slot2606426091%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2605826088%_)
                                                            (let ((_%$%e2606126093%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2605826088%_)))
                      (let ((_%$%lp-hd2606226097%_ (##car _%$%e2606126093%_))
                            (_%$%lp-tl2606326100%_ (##cdr _%$%e2606126093%_)))
                        (let ((__tmp31009
                               (cons _%$%lp-hd2606226097%_
                                     _%$%slot2606426091%_)))
                          (declare (not safe))
                          (_%$%loop2606026084%_
                           _%$%lp-tl2606326100%_
                           __tmp31009))))
                    (let* ((_%$%slot2606526103%_
                            (reverse _%$%slot2606426091%_))
                           (_%$%g2612326140%_
                            (lambda (_%$%g2612426136%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2612426136%_)))
                           (_%$%g2612228038%_
                            (lambda (_%$%g2612426144%_)
                              (if (gx#stx-pair/null? _%$%g2612426144%_)
                                  (let ((_g31010_
                                         (gx#syntax-split-splice
                                          _%$%g2612426144%_
                                          '0)))
                                    (begin
                                      (let ((_g31011_
                                             (if (##values? _g31010_)
                                                 (##values-length _g31010_)
                                                 1)))
                                        (if (not (##fx= _g31011_ 2))
                                            (error "Context expects 2 values"
                                                   _g31011_)))
                                      (let ((_%$%target2612626147%_
                                             (##values-ref _g31010_ 0))
                                            (_%$%tl2612826150%_
                                             (##values-ref _g31010_ 1)))
                                        (if (gx#stx-null? _%$%tl2612826150%_)
                                            (letrec ((_%$%loop2612926153%_
                                                      (lambda (_%$%hd2612726157%_
                                                               _%$%getf2613326160%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2612726157%_)
                                                            (let ((_%$%e2613026162%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2612726157%_)))
                      (let ((_%$%lp-hd2613126166%_ (##car _%$%e2613026162%_))
                            (_%$%lp-tl2613226169%_ (##cdr _%$%e2613026162%_)))
                        (let ((__tmp31012
                               (cons _%$%lp-hd2613126166%_
                                     _%$%getf2613326160%_)))
                          (declare (not safe))
                          (_%$%loop2612926153%_
                           _%$%lp-tl2613226169%_
                           __tmp31012))))
                    (let* ((_%$%getf2613426172%_
                            (reverse _%$%getf2613326160%_))
                           (_%$%g2619226209%_
                            (lambda (_%$%g2619326205%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2619326205%_)))
                           (_%$%g2619128029%_
                            (lambda (_%$%g2619326213%_)
                              (if (gx#stx-pair/null? _%$%g2619326213%_)
                                  (let ((_g31013_
                                         (gx#syntax-split-splice
                                          _%$%g2619326213%_
                                          '0)))
                                    (begin
                                      (let ((_g31014_
                                             (if (##values? _g31013_)
                                                 (##values-length _g31013_)
                                                 1)))
                                        (if (not (##fx= _g31014_ 2))
                                            (error "Context expects 2 values"
                                                   _g31014_)))
                                      (let ((_%$%target2619526216%_
                                             (##values-ref _g31013_ 0))
                                            (_%$%tl2619726219%_
                                             (##values-ref _g31013_ 1)))
                                        (if (gx#stx-null? _%$%tl2619726219%_)
                                            (letrec ((_%$%loop2619826222%_
                                                      (lambda (_%$%hd2619626226%_
                                                               _%$%setf2620226229%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2619626226%_)
                                                            (let ((_%$%e2619926231%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2619626226%_)))
                      (let ((_%$%lp-hd2620026235%_ (##car _%$%e2619926231%_))
                            (_%$%lp-tl2620126238%_ (##cdr _%$%e2619926231%_)))
                        (let ((__tmp31015
                               (cons _%$%lp-hd2620026235%_
                                     _%$%setf2620226229%_)))
                          (declare (not safe))
                          (_%$%loop2619826222%_
                           _%$%lp-tl2620126238%_
                           __tmp31015))))
                    (let* ((_%$%setf2620326241%_
                            (reverse _%$%setf2620226229%_))
                           (_%mixin-slots26261%_
                            (let ()
                              (declare (not safe))
                              (_%get-mixin-slots25899%_
                               _%super-ref25892%_
                               _%slots25893%_)))
                           (_%$%g2626426281%_
                            (lambda (_%$%g2626526277%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2626526277%_)))
                           (_%$%g2626328025%_
                            (lambda (_%$%g2626526285%_)
                              (if (gx#stx-pair/null? _%$%g2626526285%_)
                                  (let ((_g31016_
                                         (gx#syntax-split-splice
                                          _%$%g2626526285%_
                                          '0)))
                                    (begin
                                      (let ((_g31017_
                                             (if (##values? _g31016_)
                                                 (##values-length _g31016_)
                                                 1)))
                                        (if (not (##fx= _g31017_ 2))
                                            (error "Context expects 2 values"
                                                   _g31017_)))
                                      (let ((_%$%target2626726288%_
                                             (##values-ref _g31016_ 0))
                                            (_%$%tl2626926291%_
                                             (##values-ref _g31016_ 1)))
                                        (if (gx#stx-null? _%$%tl2626926291%_)
                                            (letrec ((_%$%loop2627026294%_
                                                      (lambda (_%$%hd2626826298%_
                                                               _%$%mixin-slot2627426301%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2626826298%_)
                                                            (let ((_%$%e2627126303%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2626826298%_)))
                      (let ((_%$%lp-hd2627226307%_ (##car _%$%e2627126303%_))
                            (_%$%lp-tl2627326310%_ (##cdr _%$%e2627126303%_)))
                        (let ((__tmp31018
                               (cons _%$%lp-hd2627226307%_
                                     _%$%mixin-slot2627426301%_)))
                          (declare (not safe))
                          (_%$%loop2627026294%_
                           _%$%lp-tl2627326310%_
                           __tmp31018))))
                    (let* ((_%$%mixin-slot2627526313%_
                            (reverse _%$%mixin-slot2627426301%_))
                           (_%$%g2633426351%_
                            (lambda (_%$%g2633526347%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2633526347%_)))
                           (_%$%g2633328016%_
                            (lambda (_%$%g2633526355%_)
                              (if (gx#stx-pair/null? _%$%g2633526355%_)
                                  (let ((_g31019_
                                         (gx#syntax-split-splice
                                          _%$%g2633526355%_
                                          '0)))
                                    (begin
                                      (let ((_g31020_
                                             (if (##values? _g31019_)
                                                 (##values-length _g31019_)
                                                 1)))
                                        (if (not (##fx= _g31020_ 2))
                                            (error "Context expects 2 values"
                                                   _g31020_)))
                                      (let ((_%$%target2633726358%_
                                             (##values-ref _g31019_ 0))
                                            (_%$%tl2633926361%_
                                             (##values-ref _g31019_ 1)))
                                        (if (gx#stx-null? _%$%tl2633926361%_)
                                            (letrec ((_%$%loop2634026364%_
                                                      (lambda (_%$%hd2633826368%_
                                                               _%$%mixin-getf2634426371%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2633826368%_)
                                                            (let ((_%$%e2634126373%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2633826368%_)))
                      (let ((_%$%lp-hd2634226377%_ (##car _%$%e2634126373%_))
                            (_%$%lp-tl2634326380%_ (##cdr _%$%e2634126373%_)))
                        (let ((__tmp31021
                               (cons _%$%lp-hd2634226377%_
                                     _%$%mixin-getf2634426371%_)))
                          (declare (not safe))
                          (_%$%loop2634026364%_
                           _%$%lp-tl2634326380%_
                           __tmp31021))))
                    (let* ((_%$%mixin-getf2634526383%_
                            (reverse _%$%mixin-getf2634426371%_))
                           (_%$%g2640326420%_
                            (lambda (_%$%g2640426416%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2640426416%_)))
                           (_%$%g2640228007%_
                            (lambda (_%$%g2640426424%_)
                              (if (gx#stx-pair/null? _%$%g2640426424%_)
                                  (let ((_g31022_
                                         (gx#syntax-split-splice
                                          _%$%g2640426424%_
                                          '0)))
                                    (begin
                                      (let ((_g31023_
                                             (if (##values? _g31022_)
                                                 (##values-length _g31022_)
                                                 1)))
                                        (if (not (##fx= _g31023_ 2))
                                            (error "Context expects 2 values"
                                                   _g31023_)))
                                      (let ((_%$%target2640626427%_
                                             (##values-ref _g31022_ 0))
                                            (_%$%tl2640826430%_
                                             (##values-ref _g31022_ 1)))
                                        (if (gx#stx-null? _%$%tl2640826430%_)
                                            (letrec ((_%$%loop2640926433%_
                                                      (lambda (_%$%hd2640726437%_
                                                               _%$%mixin-setf2641326440%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2640726437%_)
                                                            (let ((_%$%e2641026442%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2640726437%_)))
                      (let ((_%$%lp-hd2641126446%_ (##car _%$%e2641026442%_))
                            (_%$%lp-tl2641226449%_ (##cdr _%$%e2641026442%_)))
                        (let ((__tmp31024
                               (cons _%$%lp-hd2641126446%_
                                     _%$%mixin-setf2641326440%_)))
                          (declare (not safe))
                          (_%$%loop2640926433%_
                           _%$%lp-tl2641226449%_
                           __tmp31024))))
                    (let* ((_%$%mixin-setf2641426452%_
                            (reverse _%$%mixin-setf2641326440%_))
                           (_%$%g2647226489%_
                            (lambda (_%$%g2647326485%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2647326485%_)))
                           (_%$%g2647127990%_
                            (lambda (_%$%g2647326493%_)
                              (if (gx#stx-pair/null? _%$%g2647326493%_)
                                  (let ((_g31025_
                                         (gx#syntax-split-splice
                                          _%$%g2647326493%_
                                          '0)))
                                    (begin
                                      (let ((_g31026_
                                             (if (##values? _g31025_)
                                                 (##values-length _g31025_)
                                                 1)))
                                        (if (not (##fx= _g31026_ 2))
                                            (error "Context expects 2 values"
                                                   _g31026_)))
                                      (let ((_%$%target2647526496%_
                                             (##values-ref _g31025_ 0))
                                            (_%$%tl2647726499%_
                                             (##values-ref _g31025_ 1)))
                                        (if (gx#stx-null? _%$%tl2647726499%_)
                                            (letrec ((_%$%loop2647826502%_
                                                      (lambda (_%$%hd2647626506%_
                                                               _%$%ugetf2648226509%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2647626506%_)
                                                            (let ((_%$%e2647926511%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2647626506%_)))
                      (let ((_%$%lp-hd2648026515%_ (##car _%$%e2647926511%_))
                            (_%$%lp-tl2648126518%_ (##cdr _%$%e2647926511%_)))
                        (let ((__tmp31027
                               (cons _%$%lp-hd2648026515%_
                                     _%$%ugetf2648226509%_)))
                          (declare (not safe))
                          (_%$%loop2647826502%_
                           _%$%lp-tl2648126518%_
                           __tmp31027))))
                    (let* ((_%$%ugetf2648326521%_
                            (reverse _%$%ugetf2648226509%_))
                           (_%$%g2654126558%_
                            (lambda (_%$%g2654226554%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2654226554%_)))
                           (_%$%g2654027973%_
                            (lambda (_%$%g2654226562%_)
                              (if (gx#stx-pair/null? _%$%g2654226562%_)
                                  (let ((_g31028_
                                         (gx#syntax-split-splice
                                          _%$%g2654226562%_
                                          '0)))
                                    (begin
                                      (let ((_g31029_
                                             (if (##values? _g31028_)
                                                 (##values-length _g31028_)
                                                 1)))
                                        (if (not (##fx= _g31029_ 2))
                                            (error "Context expects 2 values"
                                                   _g31029_)))
                                      (let ((_%$%target2654426565%_
                                             (##values-ref _g31028_ 0))
                                            (_%$%tl2654626568%_
                                             (##values-ref _g31028_ 1)))
                                        (if (gx#stx-null? _%$%tl2654626568%_)
                                            (letrec ((_%$%loop2654726571%_
                                                      (lambda (_%$%hd2654526575%_
                                                               _%$%usetf2655126578%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2654526575%_)
                                                            (let ((_%$%e2654826580%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2654526575%_)))
                      (let ((_%$%lp-hd2654926584%_ (##car _%$%e2654826580%_))
                            (_%$%lp-tl2655026587%_ (##cdr _%$%e2654826580%_)))
                        (let ((__tmp31030
                               (cons _%$%lp-hd2654926584%_
                                     _%$%usetf2655126578%_)))
                          (declare (not safe))
                          (_%$%loop2654726571%_
                           _%$%lp-tl2655026587%_
                           __tmp31030))))
                    (let* ((_%$%usetf2655226590%_
                            (reverse _%$%usetf2655126578%_))
                           (_%$%g2661026627%_
                            (lambda (_%$%g2661126623%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2661126623%_)))
                           (_%$%g2660927956%_
                            (lambda (_%$%g2661126631%_)
                              (if (gx#stx-pair/null? _%$%g2661126631%_)
                                  (let ((_g31031_
                                         (gx#syntax-split-splice
                                          _%$%g2661126631%_
                                          '0)))
                                    (begin
                                      (let ((_g31032_
                                             (if (##values? _g31031_)
                                                 (##values-length _g31031_)
                                                 1)))
                                        (if (not (##fx= _g31032_ 2))
                                            (error "Context expects 2 values"
                                                   _g31032_)))
                                      (let ((_%$%target2661326634%_
                                             (##values-ref _g31031_ 0))
                                            (_%$%tl2661526637%_
                                             (##values-ref _g31031_ 1)))
                                        (if (gx#stx-null? _%$%tl2661526637%_)
                                            (letrec ((_%$%loop2661626640%_
                                                      (lambda (_%$%hd2661426644%_
                                                               _%$%mixin-ugetf2662026647%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2661426644%_)
                                                            (let ((_%$%e2661726649%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2661426644%_)))
                      (let ((_%$%lp-hd2661826653%_ (##car _%$%e2661726649%_))
                            (_%$%lp-tl2661926656%_ (##cdr _%$%e2661726649%_)))
                        (let ((__tmp31033
                               (cons _%$%lp-hd2661826653%_
                                     _%$%mixin-ugetf2662026647%_)))
                          (declare (not safe))
                          (_%$%loop2661626640%_
                           _%$%lp-tl2661926656%_
                           __tmp31033))))
                    (let* ((_%$%mixin-ugetf2662126659%_
                            (reverse _%$%mixin-ugetf2662026647%_))
                           (_%$%g2667926696%_
                            (lambda (_%$%g2668026692%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2668026692%_)))
                           (_%$%g2667827939%_
                            (lambda (_%$%g2668026700%_)
                              (if (gx#stx-pair/null? _%$%g2668026700%_)
                                  (let ((_g31034_
                                         (gx#syntax-split-splice
                                          _%$%g2668026700%_
                                          '0)))
                                    (begin
                                      (let ((_g31035_
                                             (if (##values? _g31034_)
                                                 (##values-length _g31034_)
                                                 1)))
                                        (if (not (##fx= _g31035_ 2))
                                            (error "Context expects 2 values"
                                                   _g31035_)))
                                      (let ((_%$%target2668226703%_
                                             (##values-ref _g31034_ 0))
                                            (_%$%tl2668426706%_
                                             (##values-ref _g31034_ 1)))
                                        (if (gx#stx-null? _%$%tl2668426706%_)
                                            (letrec ((_%$%loop2668526709%_
                                                      (lambda (_%$%hd2668326713%_
                                                               _%$%mixin-usetf2668926716%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2668326713%_)
                                                            (let ((_%$%e2668626718%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2668326713%_)))
                      (let ((_%$%lp-hd2668726722%_ (##car _%$%e2668626718%_))
                            (_%$%lp-tl2668826725%_ (##cdr _%$%e2668626718%_)))
                        (let ((__tmp31036
                               (cons _%$%lp-hd2668726722%_
                                     _%$%mixin-usetf2668926716%_)))
                          (declare (not safe))
                          (_%$%loop2668526709%_
                           _%$%lp-tl2668826725%_
                           __tmp31036))))
                    (let* ((_%$%mixin-usetf2669026728%_
                            (reverse _%$%mixin-usetf2668926716%_))
                           (_%type-slots26766%_
                            (if (gx#stx-null? _%slots25893%_)
                                '()
                                (cons 'slots:
                                      (cons (begin
                                              (gx#syntax-check-splice-targets
                                               _%$%setf2620326241%_
                                               _%$%getf2613426172%_
                                               _%$%slot2606526103%_)
                                              (foldr (lambda (_%$%g2675126756%_
                                                              _%$%g2675226759%_
                                                              _%$%g2675326761%_
                                                              _%$%g2675426763%_)
                                                       (cons (cons _%$%g2675326761%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%g2675226759%_
                                 (cons _%$%g2675126756%_ '())))
                     _%$%g2675426763%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()
                                                     _%$%setf2620326241%_
                                                     _%$%getf2613426172%_
                                                     _%$%slot2606526103%_))
                                            '()))))
                           (_%type-mixin-slots26787%_
                            (if (gx#stx-null? _%mixin-slots26261%_)
                                '()
                                (cons 'mixin:
                                      (cons (begin
                                              (gx#syntax-check-splice-targets
                                               _%$%mixin-setf2641426452%_
                                               _%$%mixin-getf2634526383%_
                                               _%$%mixin-slot2627526313%_)
                                              (foldr (lambda (_%$%g2677226777%_
                                                              _%$%g2677326780%_
                                                              _%$%g2677426782%_
                                                              _%$%g2677526784%_)
                                                       (cons (cons _%$%g2677426782%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%g2677326780%_
                                 (cons _%$%g2677226777%_ '())))
                     _%$%g2677526784%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()
                                                     _%$%mixin-setf2641426452%_
                                                     _%$%mixin-getf2634526383%_
                                                     _%$%mixin-slot2627526313%_))
                                            '()))))
                           (_%type-name26794%_
                            (cons 'name:
                                  (cons (let ((_%$e26790%_
                                               (gx#stx-getq
                                                'name:
                                                _%body25894%_)))
                                          (if _%$e26790%_
                                              _%$e26790%_
                                              _%id25891%_))
                                        '())))
                           (_%type-id26801%_
                            (cons 'id:
                                  (cons (let ((_%$e26797%_
                                               (gx#stx-getq
                                                'id:
                                                _%body25894%_)))
                                          (if _%$e26797%_
                                              _%$e26797%_
                                              (let ()
                                                (declare (not safe))
                                                (|gerbil/core/mop~MOP-1[1]#make-class-type-id|
                                                 _%$%g2591225923%_))))
                                        '())))
                           (_%type-constructor26815%_
                            (let ((_%$e26811%_
                                   (let ((_%$%e2680326805%_
                                          (gx#stx-getq
                                           'constructor:
                                           _%body25894%_)))
                                     (if _%$%e2680326805%_
                                         (let ((_%e26808%_ _%$%e2680326805%_))
                                           (cons 'constructor:
                                                 (cons _%e26808%_ '())))
                                         '#f))))
                              (if _%$e26811%_ _%$e26811%_ '())))
                           (_%properties26868%_
                            (let* ((_%properties26827%_
                                    (let ((_%$e26818%_
                                           (gx#stx-plist-assq
                                            'transparent:
                                            _%body25894%_)))
                                      (if _%$e26818%_
                                          (cons _%$e26818%_ '())
                                          '())))
                                   (_%properties26839%_
                                    (let ((_%$e26830%_
                                           (gx#stx-plist-assq
                                            'print:
                                            _%body25894%_)))
                                      (if _%$e26830%_
                                          (cons _%$e26830%_
                                                _%properties26827%_)
                                          _%properties26827%_)))
                                   (_%properties26851%_
                                    (let ((_%$e26842%_
                                           (gx#stx-plist-assq
                                            'equal:
                                            _%body25894%_)))
                                      (if _%$e26842%_
                                          (cons _%$e26842%_
                                                _%properties26839%_)
                                          _%properties26839%_)))
                                   (_%properties26863%_
                                    (let ((_%$e26854%_
                                           (gx#stx-plist-assq
                                            'acyclic:
                                            _%body25894%_)))
                                      (if _%$e26854%_
                                          (cons _%$e26854%_
                                                _%properties26851%_)
                                          _%properties26851%_))))
                              _%properties26863%_))
                           (_%type-properties26909%_
                            (if (null? _%properties26868%_)
                                '()
                                (let* ((_%$%g2687126879%_
                                        (lambda (_%$%g2687226875%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g2687226875%_)))
                                       (_%$%g2687026905%_
                                        (lambda (_%$%g2687226883%_)
                                          (cons 'properties:
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%g2687226883%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (declare (not safe))
                                  (_%$%g2687026905%_ _%properties26868%_))))
                           (_%metaclass26921%_
                            (let ((_%$e26912%_
                                   (gx#stx-getq 'metaclass: _%body25894%_)))
                              (if _%$e26912%_
                                  (if (gx#identifier? _%$e26912%_)
                                      _%$e26912%_
                                      '#f)
                                  '#f)))
                           (_%type-metaclass26924%_
                            (if _%metaclass26921%_
                                (cons 'metaclass:
                                      (cons _%metaclass26921%_ '()))
                                '()))
                           (_%final?26927%_
                            (gx#stx-e (gx#stx-getq 'final: _%body25894%_)))
                           (_%type-struct26930%_
                            (cons 'struct: (cons _%struct?25908%_ '())))
                           (_%type-final26933%_
                            (cons 'final: (cons _%final?26927%_ '())))
                           (_%$%g2693626953%_
                            (lambda (_%$%g2693726949%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2693726949%_)))
                           (_%$%g2693527935%_
                            (lambda (_%$%g2693726957%_)
                              (if (gx#stx-pair/null? _%$%g2693726957%_)
                                  (let ((_g31037_
                                         (gx#syntax-split-splice
                                          _%$%g2693726957%_
                                          '0)))
                                    (begin
                                      (let ((_g31038_
                                             (if (##values? _g31037_)
                                                 (##values-length _g31037_)
                                                 1)))
                                        (if (not (##fx= _g31038_ 2))
                                            (error "Context expects 2 values"
                                                   _g31038_)))
                                      (let ((_%$%target2693926960%_
                                             (##values-ref _g31037_ 0))
                                            (_%$%tl2694126963%_
                                             (##values-ref _g31037_ 1)))
                                        (if (gx#stx-null? _%$%tl2694126963%_)
                                            (letrec ((_%$%loop2694226966%_
                                                      (lambda (_%$%hd2694026970%_
                                                               _%$%type-body2694626973%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2694026970%_)
                                                            (let ((_%$%e2694326975%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2694026970%_)))
                      (let ((_%$%lp-hd2694426979%_ (##car _%$%e2694326975%_))
                            (_%$%lp-tl2694526982%_ (##cdr _%$%e2694326975%_)))
                        (let ((__tmp31039
                               (cons _%$%lp-hd2694426979%_
                                     _%$%type-body2694626973%_)))
                          (declare (not safe))
                          (_%$%loop2694226966%_
                           _%$%lp-tl2694526982%_
                           __tmp31039))))
                    (let* ((_%$%type-body2694726985%_
                            (reverse _%$%type-body2694626973%_))
                           (_%$%g2700927017%_
                            (lambda (_%$%g2701027013%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2701027013%_)))
                           (_%$%g2700827923%_
                            (lambda (_%$%g2701027021%_)
                              (let* ((_%$%g2703727045%_
                                      (lambda (_%$%g2703827041%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2703827041%_)))
                                     (_%$%g2703627852%_
                                      (lambda (_%$%g2703827049%_)
                                        (let* ((_%$%g2706527073%_
                                                (lambda (_%$%g2706627069%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2706627069%_)))
                                               (_%$%g2706427817%_
                                                (lambda (_%$%g2706627077%_)
                                                  (let* ((_%$%g2709327101%_
                                                          (lambda (_%$%g2709427097%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2709427097%_)))
                                                         (_%$%g2709227733%_
                                                          (lambda (_%$%g2709427105%_)
                                                            (let* ((_%$%g2712127129%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2712227125%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2712227125%_)))
                           (_%$%g2712027721%_
                            (lambda (_%$%g2712227133%_)
                              (let* ((_%$%g2714927157%_
                                      (lambda (_%$%g2715027153%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2715027153%_)))
                                     (_%$%g2714827717%_
                                      (lambda (_%$%g2715027161%_)
                                        (let* ((_%$%g2717727185%_
                                                (lambda (_%$%g2717827181%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2717827181%_)))
                                               (_%$%g2717627713%_
                                                (lambda (_%$%g2717827189%_)
                                                  (let* ((_%$%g2720527213%_
                                                          (lambda (_%$%g2720627209%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2720627209%_)))
                                                         (_%$%g2720427678%_
                                                          (lambda (_%$%g2720627217%_)
                                                            (let* ((_%$%g2723327241%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2723427237%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2723427237%_)))
                           (_%$%g2723227607%_
                            (lambda (_%$%g2723427245%_)
                              (let* ((_%$%g2726127269%_
                                      (lambda (_%$%g2726227265%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2726227265%_)))
                                     (_%$%g2726027603%_
                                      (lambda (_%$%g2726227273%_)
                                        (let* ((_%$%g2728927297%_
                                                (lambda (_%$%g2729027293%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2729027293%_)))
                                               (_%$%g2728827599%_
                                                (lambda (_%$%g2729027301%_)
                                                  (let* ((_%$%g2731727325%_
                                                          (lambda (_%$%g2731827321%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2731827321%_)))
                                                         (_%$%g2731627595%_
                                                          (lambda (_%$%g2731827329%_)
                                                            (let* ((_%$%g2734527353%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2734627349%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2734627349%_)))
                           (_%$%g2734427569%_
                            (lambda (_%$%g2734627357%_)
                              (let* ((_%$%g2737327381%_
                                      (lambda (_%$%g2737427377%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2737427377%_)))
                                     (_%$%g2737227543%_
                                      (lambda (_%$%g2737427385%_)
                                        (let* ((_%$%g2740127409%_
                                                (lambda (_%$%g2740227405%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2740227405%_)))
                                               (_%$%g2740027517%_
                                                (lambda (_%$%g2740227413%_)
                                                  (let* ((_%$%g2742927437%_
                                                          (lambda (_%$%g2743027433%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2743027433%_)))
                                                         (_%$%g2742827491%_
                                                          (lambda (_%$%g2743027441%_)
                                                            (let* ((_%$%g2745727465%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2745827461%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2745827461%_)))
                           (_%$%g2745627487%_
                            (lambda (_%$%g2745827469%_)
                              (let ((__tmp31040
                                     (cons (gx#datum->syntax '#f 'begin)
                                           (cons _%$%g2701027021%_
                                                 (cons _%$%g2745827469%_
                                                       '())))))
                                (declare (not safe))
                                (_%wrap25896%_ __tmp31040))))
                           (__tmp31041
                            (let ((__tmp31042
                                   (cons (gx#datum->syntax '#f 'defsyntax)
                                         (cons _%$%g2591225923%_
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'make-class-type-info)
                                                           (cons 'id:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g2703827049%_
                               (cons 'name:
                                     (cons _%$%g2706627077%_
                                           (cons 'type-identifier:
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'quote-syntax)
                                                             (cons _%$%g2591225923%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (cons 'slots:
                     (cons _%$%g2712227133%_
                           (cons 'super:
                                 (cons _%$%g2709427105%_
                                       (cons 'struct?:
                                             (cons _%$%g2715027161%_
                                                   (cons 'final?:
                                                         (cons _%$%g2717827189%_
                                                               (cons 'metaclass:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%$%g2720627217%_
                                   (cons 'constructor-method:
                                         (cons _%$%g2723427245%_
                                               (cons 'type-descriptor:
                                                     (cons _%$%g2726227273%_
                                                           (cons 'constructor:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g2729027301%_
                               (cons 'predicate:
                                     (cons _%$%g2731827329%_
                                           (cons 'accessors:
                                                 (cons _%$%g2734627357%_
                                                       (cons 'mutators:
                                                             (cons _%$%g2737427385%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons 'unchecked-accessors:
                                 (cons _%$%g2740227413%_
                                       (cons 'unchecked-mutators:
                                             (cons _%$%g2743027441%_
                                                   '())))))))))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))))
                              (declare (not safe))
                              (_%wrap25896%_ __tmp31042))))
                      (declare (not safe))
                      (_%$%g2745627487%_ __tmp31041))))
                 (__tmp31043
                  (cons (gx#datum->syntax '#f '@list)
                        (begin
                          (gx#syntax-check-splice-targets
                           _%$%usetf2655226590%_
                           _%$%slot2606526103%_)
                          (foldr (lambda (_%$%g2749427501%_
                                          _%$%g2749527504%_
                                          _%$%g2749627506%_)
                                   (cons (cons (gx#datum->syntax '#f '@list)
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'quote)
                                                           (cons _%$%g2749527504%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons '::
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'quote-syntax)
                               (cons _%$%g2749427501%_ '()))
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%$%g2749627506%_))
                                 (begin
                                   (gx#syntax-check-splice-targets
                                    _%$%mixin-usetf2669026728%_
                                    _%$%mixin-slot2627526313%_)
                                   (foldr (lambda (_%$%g2749727509%_
                                                   _%$%g2749827512%_
                                                   _%$%g2749927514%_)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '@list)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'quote)
                            (cons _%$%g2749827512%_ '()))
                      (cons '::
                            (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                        (cons _%$%g2749727509%_ '()))
                                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%$%g2749927514%_))
                                          '()
                                          _%$%mixin-usetf2669026728%_
                                          _%$%mixin-slot2627526313%_))
                                 _%$%usetf2655226590%_
                                 _%$%slot2606526103%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2742827491%_
                                                     __tmp31043))))
                                               (__tmp31044
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       '@list)
                                                      (begin
                                                        (gx#syntax-check-splice-targets
                                                         _%$%ugetf2648326521%_
                                                         _%$%slot2606526103%_)
                                                        (foldr (lambda (_%$%g2752027527%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g2752127530%_
                                _%$%g2752227532%_)
                         (cons (cons (gx#datum->syntax '#f '@list)
                                     (cons (cons (gx#datum->syntax '#f 'quote)
                                                 (cons _%$%g2752127530%_ '()))
                                           (cons '::
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'quote-syntax)
                                                             (cons _%$%g2752027527%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               _%$%g2752227532%_))
                       (begin
                         (gx#syntax-check-splice-targets
                          _%$%mixin-ugetf2662126659%_
                          _%$%mixin-slot2627526313%_)
                         (foldr (lambda (_%$%g2752327535%_
                                         _%$%g2752427538%_
                                         _%$%g2752527540%_)
                                  (cons (cons (gx#datum->syntax '#f '@list)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%g2752427538%_
                                                                '()))
                                                    (cons '::
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote-syntax)
                              (cons _%$%g2752327535%_ '()))
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        _%$%g2752527540%_))
                                '()
                                _%$%mixin-ugetf2662126659%_
                                _%$%mixin-slot2627526313%_))
                       _%$%ugetf2648326521%_
                       _%$%slot2606526103%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (declare (not safe))
                                          (_%$%g2740027517%_ __tmp31044))))
                                     (__tmp31045
                                      (cons (gx#datum->syntax '#f '@list)
                                            (begin
                                              (gx#syntax-check-splice-targets
                                               _%$%setf2620326241%_
                                               _%$%slot2606526103%_)
                                              (foldr (lambda (_%$%g2754627553%_
                                                              _%$%g2754727556%_
                                                              _%$%g2754827558%_)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '@list)
                           (cons (cons (gx#datum->syntax '#f 'quote)
                                       (cons _%$%g2754727556%_ '()))
                                 (cons '::
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'quote-syntax)
                                                   (cons _%$%g2754627553%_
                                                         '()))
                                             '()))))
                     _%$%g2754827558%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (begin
                                                       (gx#syntax-check-splice-targets
                                                        _%$%mixin-setf2641426452%_
                                                        _%$%mixin-slot2627526313%_)
                                                       (foldr (lambda (_%$%g2754927561%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g2755027564%_
                               _%$%g2755127566%_)
                        (cons (cons (gx#datum->syntax '#f '@list)
                                    (cons (cons (gx#datum->syntax '#f 'quote)
                                                (cons _%$%g2755027564%_ '()))
                                          (cons '::
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote-syntax)
                                                            (cons _%$%g2754927561%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              _%$%g2755127566%_))
                      '()
                      _%$%mixin-setf2641426452%_
                      _%$%mixin-slot2627526313%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%$%setf2620326241%_
                                                     _%$%slot2606526103%_)))))
                                (declare (not safe))
                                (_%$%g2737227543%_ __tmp31045))))
                           (__tmp31046
                            (cons (gx#datum->syntax '#f '@list)
                                  (begin
                                    (gx#syntax-check-splice-targets
                                     _%$%getf2613426172%_
                                     _%$%slot2606526103%_)
                                    (foldr (lambda (_%$%g2757227579%_
                                                    _%$%g2757327582%_
                                                    _%$%g2757427584%_)
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          '@list)
                                                         (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'quote)
                             (cons _%$%g2757327582%_ '()))
                       (cons '::
                             (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                         (cons _%$%g2757227579%_ '()))
                                   '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%$%g2757427584%_))
                                           (begin
                                             (gx#syntax-check-splice-targets
                                              _%$%mixin-getf2634526383%_
                                              _%$%mixin-slot2627526313%_)
                                             (foldr (lambda (_%$%g2757527587%_
                                                             _%$%g2757627590%_
                                                             _%$%g2757727592%_)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '@list)
                          (cons (cons (gx#datum->syntax '#f 'quote)
                                      (cons _%$%g2757627590%_ '()))
                                (cons '::
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'quote-syntax)
                                                  (cons _%$%g2757527587%_ '()))
                                            '()))))
                    _%$%g2757727592%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()
                                                    _%$%mixin-getf2634526383%_
                                                    _%$%mixin-slot2627526313%_))
                                           _%$%getf2613426172%_
                                           _%$%slot2606526103%_)))))
                      (declare (not safe))
                      (_%$%g2734427569%_ __tmp31046))))
                 (__tmp31047
                  (cons (gx#datum->syntax '#f 'quote-syntax)
                        (cons _%$%g2599926010%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2731627595%_
                                                     __tmp31047))))
                                               (__tmp31048
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'quote-syntax)
                                                      (cons _%$%g2597125982%_
                                                            '()))))
                                          (declare (not safe))
                                          (_%$%g2728827599%_ __tmp31048))))
                                     (__tmp31049
                                      (cons (gx#datum->syntax
                                             '#f
                                             'quote-syntax)
                                            (cons _%$%g2594325954%_ '()))))
                                (declare (not safe))
                                (_%$%g2726027603%_ __tmp31049))))
                           (__tmp31050
                            (if (null? _%type-constructor26815%_)
                                '#f
                                (let* ((_%$%g2761127626%_
                                        (lambda (_%$%g2761227622%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g2761227622%_)))
                                       (_%$%g2761027674%_
                                        (lambda (_%$%g2761227630%_)
                                          (if (gx#stx-pair? _%$%g2761227630%_)
                                              (let ((_%$%e2761427633%_
                                                     (gx#syntax-e
                                                      _%$%g2761227630%_)))
                                                (let ((_%$%hd2761527637%_
                                                       (##car _%$%e2761427633%_))
                                                      (_%$%tl2761627640%_
                                                       (##cdr _%$%e2761427633%_)))
                                                  (if (gx#stx-datum?
                                                       _%$%hd2761527637%_)
                                                      (let ((_%$%e2761727643%_
                                                             (gx#stx-e
                                                              _%$%hd2761527637%_)))
                                                        (if (equal? _%$%e2761727643%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            'constructor:)
                    (if (gx#stx-pair? _%$%tl2761627640%_)
                        (let ((_%$%e2761827647%_
                               (gx#syntax-e _%$%tl2761627640%_)))
                          (let ((_%$%hd2761927651%_ (##car _%$%e2761827647%_))
                                (_%$%tl2762027654%_ (##cdr _%$%e2761827647%_)))
                            (if (gx#stx-null? _%$%tl2762027654%_)
                                (cons (gx#datum->syntax '#f 'quote)
                                      (cons _%$%hd2761927651%_ '()))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2761127626%_ _%$%g2761227630%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2761127626%_ _%$%g2761227630%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%g2761127626%_ _%$%g2761227630%_))))
              (let ()
                (declare (not safe))
                (_%$%g2761127626%_ _%$%g2761227630%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g2761127626%_
                                                 _%$%g2761227630%_))))))
                                  (declare (not safe))
                                  (_%$%g2761027674%_
                                   _%type-constructor26815%_)))))
                      (declare (not safe))
                      (_%$%g2723227607%_ __tmp31050))))
                 (__tmp31051
                  (if _%metaclass26921%_
                      (let* ((_%$%g2768227690%_
                              (lambda (_%$%g2768327686%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g2768327686%_)))
                             (_%$%g2768127709%_
                              (lambda (_%$%g2768327694%_)
                                (cons (gx#datum->syntax '#f 'quote-syntax)
                                      (cons _%$%g2768327694%_ '())))))
                        (declare (not safe))
                        (_%$%g2768127709%_ _%metaclass26921%_))
                      '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2720427678%_
                                                     __tmp31051)))))
                                          (declare (not safe))
                                          (_%$%g2717627713%_
                                           _%final?26927%_)))))
                                (declare (not safe))
                                (_%$%g2714827717%_ _%struct?25908%_))))
                           (__tmp31052
                            (cons (gx#datum->syntax '#f 'quote)
                                  (cons (foldr (lambda (_%$%g2772427727%_
                                                        _%$%g2772527730%_)
                                                 (cons _%$%g2772427727%_
                                                       _%$%g2772527730%_))
                                               '()
                                               _%$%slot2606526103%_)
                                        '()))))
                      (declare (not safe))
                      (_%$%g2712027721%_ __tmp31052))))
                 (__tmp31053
                  (let* ((_%$%g2773727754%_
                          (lambda (_%$%g2773827750%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g2773827750%_)))
                         (_%$%g2773627813%_
                          (lambda (_%$%g2773827758%_)
                            (if (gx#stx-pair/null? _%$%g2773827758%_)
                                (let ((_g31054_
                                       (gx#syntax-split-splice
                                        _%$%g2773827758%_
                                        '0)))
                                  (begin
                                    (let ((_g31055_
                                           (if (##values? _g31054_)
                                               (##values-length _g31054_)
                                               1)))
                                      (if (not (##fx= _g31055_ 2))
                                          (error "Context expects 2 values"
                                                 _g31055_)))
                                    (let ((_%$%target2774027761%_
                                           (##values-ref _g31054_ 0))
                                          (_%$%tl2774227764%_
                                           (##values-ref _g31054_ 1)))
                                      (if (gx#stx-null? _%$%tl2774227764%_)
                                          (letrec ((_%$%loop2774327767%_
                                                    (lambda (_%$%hd2774127771%_
                                                             _%$%super-id2774727774%_)
                                                      (if (gx#stx-pair?
                                                           _%$%hd2774127771%_)
                                                          (let ((_%$%e2774427776%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%hd2774127771%_)))
                    (let ((_%$%lp-hd2774527780%_ (##car _%$%e2774427776%_))
                          (_%$%lp-tl2774627783%_ (##cdr _%$%e2774427776%_)))
                      (let ((__tmp31056
                             (cons _%$%lp-hd2774527780%_
                                   _%$%super-id2774727774%_)))
                        (declare (not safe))
                        (_%$%loop2774327767%_
                         _%$%lp-tl2774627783%_
                         __tmp31056))))
                  (let ((_%$%super-id2774827786%_
                         (reverse _%$%super-id2774727774%_)))
                    (cons (gx#datum->syntax '#f '@list)
                          (foldr (lambda (_%$%g2780427807%_ _%$%g2780527810%_)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'quote-syntax)
                                               (cons _%$%g2780427807%_ '()))
                                         _%$%g2780527810%_))
                                 '()
                                 _%$%super-id2774827786%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop2774327767%_
                                               _%$%target2774027761%_
                                               '())))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g2773727754%_
                                             _%$%g2773827758%_))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2773727754%_ _%$%g2773827758%_))))))
                    (declare (not safe))
                    (_%$%g2773627813%_ _%super-ref25892%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2709227733%_
                                                     __tmp31053))))
                                               (__tmp31057
                                                (let* ((_%$%g2782127829%_
                                                        (lambda (_%$%g2782227825%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g2782227825%_)))
                                                       (_%$%g2782027848%_
                                                        (lambda (_%$%g2782227833%_)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'quote)
                        (cons _%$%g2782227833%_ '()))))
               (__tmp31058 (cadr _%type-name26794%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g2782027848%_
                                                   __tmp31058))))
                                          (declare (not safe))
                                          (_%$%g2706427817%_ __tmp31057))))
                                     (__tmp31059
                                      (let* ((_%$%g2785627871%_
                                              (lambda (_%$%g2785727867%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g2785727867%_)))
                                             (_%$%g2785527919%_
                                              (lambda (_%$%g2785727875%_)
                                                (if (gx#stx-pair?
                                                     _%$%g2785727875%_)
                                                    (let ((_%$%e2785927878%_
                                                           (gx#syntax-e
                                                            _%$%g2785727875%_)))
                                                      (let ((_%$%hd2786027882%_
                                                             (##car _%$%e2785927878%_))
                                                            (_%$%tl2786127885%_
                                                             (##cdr _%$%e2785927878%_)))
                                                        (if (gx#stx-datum?
                                                             _%$%hd2786027882%_)
                                                            (let ((_%$%e2786227888%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#stx-e _%$%hd2786027882%_)))
                      (if (equal? _%$%e2786227888%_ 'id:)
                          (if (gx#stx-pair? _%$%tl2786127885%_)
                              (let ((_%$%e2786327892%_
                                     (gx#syntax-e _%$%tl2786127885%_)))
                                (let ((_%$%hd2786427896%_
                                       (##car _%$%e2786327892%_))
                                      (_%$%tl2786527899%_
                                       (##cdr _%$%e2786327892%_)))
                                  (if (gx#stx-null? _%$%tl2786527899%_)
                                      (cons (gx#datum->syntax '#f 'quote)
                                            (cons _%$%hd2786427896%_ '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2785627871%_
                                         _%$%g2785727875%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2785627871%_ _%$%g2785727875%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g2785627871%_ _%$%g2785727875%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g2785627871%_ _%$%g2785727875%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g2785627871%_
                                                       _%$%g2785727875%_))))))
                                        (declare (not safe))
                                        (_%$%g2785527919%_ _%type-id26801%_))))
                                (declare (not safe))
                                (_%$%g2703627852%_ __tmp31059))))
                           (__tmp31060
                            (let ((__tmp31061
                                   (cons (gx#datum->syntax '#f 'defclass-type)
                                         (cons _%$%g2594325954%_
                                               (cons _%$%g2602726038%_
                                                     (cons _%$%g2597125982%_
                                                           (cons _%$%g2599926010%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (foldr (lambda (_%$%g2792627929%_ _%$%g2792727932%_)
                                  (cons _%$%g2792627929%_ _%$%g2792727932%_))
                                '()
                                _%$%type-body2694726985%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (declare (not safe))
                              (_%wrap25896%_ __tmp31061))))
                      (declare (not safe))
                      (_%$%g2700827923%_ __tmp31060))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2694226966%_
                                                 _%$%target2693926960%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2693626953%_
                                               _%$%g2693726957%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2693626953%_ _%$%g2693726957%_)))))
                           (__tmp31062
                            (append _%type-id26801%_
                                    (append _%type-name26794%_
                                            (append _%type-constructor26815%_
                                                    (append _%type-struct26930%_
                                                            (append _%type-final26933%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (append _%type-metaclass26924%_
                                    (append _%type-properties26909%_
                                            (append _%type-slots26766%_
                                                    _%type-mixin-slots26787%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                      (declare (not safe))
                      (_%$%g2693527935%_ __tmp31062))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2668526709%_
                                                 _%$%target2668226703%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2667926696%_
                                               _%$%g2668026700%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2667926696%_ _%$%g2668026700%_)))))
                           (__tmp31063
                            (gx#stx-map
                             (lambda (_%$%g2794227944%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25898%_ '"&" _%$%g2794227944%_)))
                             (foldr (lambda (_%$%g2794727950%_
                                             _%$%g2794827953%_)
                                      (cons _%$%g2794727950%_
                                            _%$%g2794827953%_))
                                    '()
                                    _%$%mixin-setf2641426452%_))))
                      (declare (not safe))
                      (_%$%g2667827939%_ __tmp31063))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2661626640%_
                                                 _%$%target2661326634%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2661026627%_
                                               _%$%g2661126631%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2661026627%_ _%$%g2661126631%_)))))
                           (__tmp31064
                            (gx#stx-map
                             (lambda (_%$%g2795927961%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25898%_ '"&" _%$%g2795927961%_)))
                             (foldr (lambda (_%$%g2796427967%_
                                             _%$%g2796527970%_)
                                      (cons _%$%g2796427967%_
                                            _%$%g2796527970%_))
                                    '()
                                    _%$%mixin-getf2634526383%_))))
                      (declare (not safe))
                      (_%$%g2660927956%_ __tmp31064))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2654726571%_
                                                 _%$%target2654426565%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2654126558%_
                                               _%$%g2654226562%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2654126558%_ _%$%g2654226562%_)))))
                           (__tmp31065
                            (gx#stx-map
                             (lambda (_%$%g2797627978%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25898%_ '"&" _%$%g2797627978%_)))
                             (foldr (lambda (_%$%g2798127984%_
                                             _%$%g2798227987%_)
                                      (cons _%$%g2798127984%_
                                            _%$%g2798227987%_))
                                    '()
                                    _%$%setf2620326241%_))))
                      (declare (not safe))
                      (_%$%g2654027973%_ __tmp31065))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2647826502%_
                                                 _%$%target2647526496%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2647226489%_
                                               _%$%g2647326493%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2647226489%_ _%$%g2647326493%_)))))
                           (__tmp31066
                            (gx#stx-map
                             (lambda (_%$%g2799327995%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25898%_ '"&" _%$%g2799327995%_)))
                             (foldr (lambda (_%$%g2799828001%_
                                             _%$%g2799928004%_)
                                      (cons _%$%g2799828001%_
                                            _%$%g2799928004%_))
                                    '()
                                    _%$%getf2613426172%_))))
                      (declare (not safe))
                      (_%$%g2647127990%_ __tmp31066))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2640926433%_
                                                 _%$%target2640626427%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2640326420%_
                                               _%$%g2640426424%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2640326420%_ _%$%g2640426424%_)))))
                           (__tmp31067
                            (gx#stx-map
                             (lambda (_%$%g2801028012%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25898%_
                                  _%name25902%_
                                  '"-"
                                  _%$%g2801028012%_
                                  '"-set!")))
                             _%mixin-slots26261%_)))
                      (declare (not safe))
                      (_%$%g2640228007%_ __tmp31067))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2634026364%_
                                                 _%$%target2633726358%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2633426351%_
                                               _%$%g2633526355%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2633426351%_ _%$%g2633526355%_)))))
                           (__tmp31068
                            (gx#stx-map
                             (lambda (_%$%g2801928021%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25898%_
                                  _%name25902%_
                                  '"-"
                                  _%$%g2801928021%_)))
                             _%mixin-slots26261%_)))
                      (declare (not safe))
                      (_%$%g2633328016%_ __tmp31068))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2627026294%_
                                                 _%$%target2626726288%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2626426281%_
                                               _%$%g2626526285%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2626426281%_ _%$%g2626526285%_))))))
                      (declare (not safe))
                      (_%$%g2626328025%_ _%mixin-slots26261%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2619826222%_
                                                 _%$%target2619526216%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2619226209%_
                                               _%$%g2619326213%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2619226209%_ _%$%g2619326213%_)))))
                           (__tmp31069
                            (gx#stx-map
                             (lambda (_%$%g2803228034%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25898%_
                                  _%name25902%_
                                  '"-"
                                  _%$%g2803228034%_
                                  '"-set!")))
                             _%slots25893%_)))
                      (declare (not safe))
                      (_%$%g2619128029%_ __tmp31069))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2612926153%_
                                                 _%$%target2612626147%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2612326140%_
                                               _%$%g2612426144%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2612326140%_ _%$%g2612426144%_)))))
                           (__tmp31070
                            (gx#stx-map
                             (lambda (_%$%g2804128043%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25898%_
                                  _%name25902%_
                                  '"-"
                                  _%$%g2804128043%_)))
                             _%slots25893%_)))
                      (declare (not safe))
                      (_%$%g2612228038%_ __tmp31070))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2606026084%_
                                                 _%$%target2605726078%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2605426071%_
                                               _%$%g2605526075%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2605426071%_ _%$%g2605526075%_))))))
                      (declare (not safe))
                      (_%$%g2605328047%_ _%slots25893%_))))
                 (__tmp31071
                  (map gerbil/core/mop~MOP-2#!class-type-descriptor
                       _%super25905%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2602528051%_
                                                     __tmp31071))))
                                               (__tmp31072
                                                (let ()
                                                  (declare (not safe))
                                                  (_%make-id25898%_
                                                   _%name25902%_
                                                   '"?"))))
                                          (declare (not safe))
                                          (_%$%g2599728055%_ __tmp31072))))
                                     (__tmp31073
                                      (let ()
                                        (declare (not safe))
                                        (_%make-id25898%_
                                         '"make-"
                                         _%name25902%_))))
                                (declare (not safe))
                                (_%$%g2596928059%_ __tmp31073))))
                           (__tmp31074
                            (let ()
                              (declare (not safe))
                              (_%make-id25898%_ _%name25902%_ '"::t"))))
                      (declare (not safe))
                      (_%$%g2594128063%_ __tmp31074)))))
            (declare (not safe))
            (_%$%g2591028067%_ _%id25891%_)))))
    (define |gerbil/core/mop~MOP-4[:0:]#defstruct|
      (lambda (_%$stx28134%_)
        (let* ((_%$%g2813828157%_
                (lambda (_%$%g2813928153%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g2813928153%_)))
               (_%$%g2813728214%_
                (lambda (_%$%g2813928161%_)
                  (if (gx#stx-pair? _%$%g2813928161%_)
                      (let ((_%$%e2814328164%_
                             (gx#syntax-e _%$%g2813928161%_)))
                        (let ((_%$%hd2814428168%_ (##car _%$%e2814328164%_))
                              (_%$%tl2814528171%_ (##cdr _%$%e2814328164%_)))
                          (if (gx#stx-pair? _%$%tl2814528171%_)
                              (let ((_%$%e2814628174%_
                                     (gx#syntax-e _%$%tl2814528171%_)))
                                (let ((_%$%hd2814728178%_
                                       (##car _%$%e2814628174%_))
                                      (_%$%tl2814828181%_
                                       (##cdr _%$%e2814628174%_)))
                                  (if (gx#stx-pair? _%$%tl2814828181%_)
                                      (let ((_%$%e2814928184%_
                                             (gx#syntax-e _%$%tl2814828181%_)))
                                        (let ((_%$%hd2815028188%_
                                               (##car _%$%e2814928184%_))
                                              (_%$%tl2815128191%_
                                               (##cdr _%$%e2814928184%_)))
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'defclass)
                                                (cons _%$%hd2814728178%_
                                                      (cons _%$%hd2815028188%_
                                                            (cons 'struct:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons '#t _%$%tl2815128191%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2813828157%_
                                         _%$%g2813928161%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2813828157%_ _%$%g2813928161%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g2813828157%_ _%$%g2813928161%_))))))
          (declare (not safe))
          (_%$%g2813728214%_ _%$stx28134%_))))
    (define |gerbil/core/mop~MOP-4[:0:]#defclass|
      (lambda (_%stx28218%_)
        (letrec ((_%generate28221%_
                  (lambda (_%hd28305%_ _%slots28307%_ _%body28308%_)
                    (let* ((_%__stx3044430446%_ _%hd28305%_)
                           (_%$%g2831128323%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx3044430446%_))))
                      (let ((_%__kont3044730448%_
                             (lambda (_%$%g2831328351%_ _%$%g2831428353%_)
                               (|gerbil/core/mop~MOP-4[1]#generate-defclass|
                                _%stx28218%_
                                _%$%g2831428353%_
                                (gx#syntax->list _%$%g2831328351%_)
                                _%slots28307%_
                                _%body28308%_)))
                            (_%__kont3044930450%_
                             (lambda ()
                               (if (gx#identifier? _%hd28305%_)
                                   (|gerbil/core/mop~MOP-4[1]#generate-defclass|
                                    _%stx28218%_
                                    _%hd28305%_
                                    '()
                                    _%slots28307%_
                                    _%body28308%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"bad syntax; head should be class name or list of class names"
                                    _%stx28218%_
                                    _%hd28305%_)))))
                        (let ((_%__match3045730458%_
                               (lambda (_%$%e2831528341%_
                                        _%$%hd2831628345%_
                                        _%$%tl2831728348%_)
                                 (let ((_%$%g2831328351%_ _%$%tl2831728348%_)
                                       (_%$%g2831428353%_ _%$%hd2831628345%_))
                                   (if (and (gx#stx-list? _%$%g2831328351%_)
                                            (gx#stx-andmap
                                             gerbil/core/mop~MOP-2#syntax-local-class-type-info?
                                             _%$%g2831328351%_))
                                       (_%__kont3044730448%_
                                        _%$%g2831328351%_
                                        _%$%g2831428353%_)
                                       (_%__kont3044930450%_))))))
                          (if (gx#stx-pair? _%__stx3044430446%_)
                              (let ((_%$%e2831528341%_
                                     (gx#syntax-e _%__stx3044430446%_)))
                                (let ((_%$%tl2831728348%_
                                       (##cdr _%$%e2831528341%_))
                                      (_%$%hd2831628345%_
                                       (##car _%$%e2831528341%_)))
                                  (_%__match3045730458%_
                                   _%$%e2831528341%_
                                   _%$%hd2831628345%_
                                   _%$%tl2831728348%_)))
                              (_%__kont3044930450%_))))))))
          (let* ((_%$%g2822428243%_
                  (lambda (_%$%g2822528239%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2822528239%_)))
                 (_%$%g2822328301%_
                  (lambda (_%$%g2822528247%_)
                    (if (gx#stx-pair? _%$%g2822528247%_)
                        (let ((_%$%e2822928250%_
                               (gx#syntax-e _%$%g2822528247%_)))
                          (let ((_%$%hd2823028254%_ (##car _%$%e2822928250%_))
                                (_%$%tl2823128257%_ (##cdr _%$%e2822928250%_)))
                            (if (gx#stx-pair? _%$%tl2823128257%_)
                                (let ((_%$%e2823228260%_
                                       (gx#syntax-e _%$%tl2823128257%_)))
                                  (let ((_%$%hd2823328264%_
                                         (##car _%$%e2823228260%_))
                                        (_%$%tl2823428267%_
                                         (##cdr _%$%e2823228260%_)))
                                    (if (gx#stx-pair? _%$%tl2823428267%_)
                                        (let ((_%$%e2823528270%_
                                               (gx#syntax-e
                                                _%$%tl2823428267%_)))
                                          (let ((_%$%hd2823628274%_
                                                 (##car _%$%e2823528270%_))
                                                (_%$%tl2823728277%_
                                                 (##cdr _%$%e2823528270%_)))
                                            (if (and (gx#identifier-list?
                                                      _%$%hd2823628274%_)
                                                     (|gerbil/core/mop~MOP-4[1]#typedef-body?|
                                                      _%$%tl2823728277%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%generate28221%_
                                                   _%$%hd2823328264%_
                                                   _%$%hd2823628274%_
                                                   _%$%tl2823728277%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2822428243%_
                                                   _%$%g2822528247%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2822428243%_
                                           _%$%g2822528247%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2822428243%_ _%$%g2822528247%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2822428243%_ _%$%g2822528247%_))))))
            (declare (not safe))
            (_%$%g2822328301%_ _%stx28218%_)))))
    (define |gerbil/core/mop~MOP-4[:0:]#defmethod|
      (lambda (_%stx28370%_)
        (letrec ((_%wrap28373%_
                  (lambda (_%e-stx28719%_)
                    (gx#stx-wrap-source
                     _%e-stx28719%_
                     (gx#stx-source _%stx28370%_))))
                 (_%method-opt?28375%_
                  (lambda (_%x28716%_)
                    (memq (gx#stx-e _%x28716%_) '(rebind:)))))
          (let* ((_%$%g2837728406%_
                  (lambda (_%$%g2837828402%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2837828402%_)))
                 (_%$%g2837628712%_
                  (lambda (_%$%g2837828410%_)
                    (if (gx#stx-pair? _%$%g2837828410%_)
                        (let ((_%$%e2838328413%_
                               (gx#syntax-e _%$%g2837828410%_)))
                          (let ((_%$%hd2838428417%_ (##car _%$%e2838328413%_))
                                (_%$%tl2838528420%_ (##cdr _%$%e2838328413%_)))
                            (if (gx#stx-pair? _%$%tl2838528420%_)
                                (let ((_%$%e2838628423%_
                                       (gx#syntax-e _%$%tl2838528420%_)))
                                  (let ((_%$%hd2838728427%_
                                         (##car _%$%e2838628423%_))
                                        (_%$%tl2838828430%_
                                         (##cdr _%$%e2838628423%_)))
                                    (if (gx#stx-pair? _%$%hd2838728427%_)
                                        (let ((_%$%e2838928433%_
                                               (gx#syntax-e
                                                _%$%hd2838728427%_)))
                                          (let ((_%$%hd2839028437%_
                                                 (##car _%$%e2838928433%_))
                                                (_%$%tl2839128440%_
                                                 (##cdr _%$%e2838928433%_)))
                                            (if (gx#identifier?
                                                 _%$%hd2839028437%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/mop~MOP-4[1]#_g31075_|
                                                     _%$%hd2839028437%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl2839128440%_)
                                                        (let ((_%$%e2839228443%_
                                                               (gx#syntax-e
                                                                _%$%tl2839128440%_)))
                                                          (let ((_%$%hd2839328447%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2839228443%_))
                        (_%$%tl2839428450%_ (##cdr _%$%e2839228443%_)))
                    (if (gx#stx-pair? _%$%tl2839428450%_)
                        (let ((_%$%e2839528453%_
                               (gx#syntax-e _%$%tl2839428450%_)))
                          (let ((_%$%hd2839628457%_ (##car _%$%e2839528453%_))
                                (_%$%tl2839728460%_ (##cdr _%$%e2839528453%_)))
                            (if (gx#stx-null? _%$%tl2839728460%_)
                                (if (gx#stx-pair? _%$%tl2838828430%_)
                                    (let ((_%$%e2839828463%_
                                           (gx#syntax-e _%$%tl2838828430%_)))
                                      (let ((_%$%hd2839928467%_
                                             (##car _%$%e2839828463%_))
                                            (_%$%tl2840028470%_
                                             (##cdr _%$%e2839828463%_)))
                                        (if (and (gx#identifier?
                                                  _%$%hd2839328447%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
                                                    _%$%hd2839628457%_))
                                                 (gx#stx-plist?
                                                  _%$%tl2840028470%_
                                                  _%method-opt?28375%_))
                                            (let* ((_%klass28504%_
                                                    (gx#syntax-local-value
                                                     _%$%hd2839628457%_))
                                                   (_%rebind?28507%_
                                                    (gx#stx-e
                                                     (gx#stx-getq
                                                      'rebind:
                                                      _%$%tl2840028470%_)))
                                                   (_%$%g2851028518%_
                                                    (lambda (_%$%g2851128514%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2851128514%_)))
                                                   (_%$%g2850928702%_
                                                    (lambda (_%$%g2851128522%_)
                                                      (let* ((_%$%g2854028548%_
                                                              (lambda (_%$%g2854128544%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2854128544%_)))
                     (_%$%g2853928698%_
                      (lambda (_%$%g2854128552%_)
                        (let* ((_%$%g2856828576%_
                                (lambda (_%$%g2856928572%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2856928572%_)))
                               (_%$%g2856728694%_
                                (lambda (_%$%g2856928580%_)
                                  (let* ((_%$%g2859628604%_
                                          (lambda (_%$%g2859728600%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2859728600%_)))
                                         (_%$%g2859528690%_
                                          (lambda (_%$%g2859728608%_)
                                            (let* ((_%$%g2862428632%_
                                                    (lambda (_%$%g2862528628%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2862528628%_)))
                                                   (_%$%g2862328686%_
                                                    (lambda (_%$%g2862528636%_)
                                                      (let* ((_%$%g2865228660%_
                                                              (lambda (_%$%g2865328656%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2865328656%_)))
                     (_%$%g2865128682%_
                      (lambda (_%$%g2865328664%_)
                        (let ((__tmp31076
                               (cons (gx#datum->syntax '#f 'begin)
                                     (cons _%$%g2859728608%_
                                           (cons _%$%g2865328664%_ '())))))
                          (declare (not safe))
                          (_%wrap28373%_ __tmp31076))))
                     (__tmp31077
                      (let ((__tmp31078
                             (cons (gx#datum->syntax '#f 'bind-method!)
                                   (cons _%$%g2851128522%_
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'quote)
                                                     (cons _%$%hd2839328447%_
                                                           '()))
                                               (cons _%$%g2854128552%_
                                                     (cons _%$%g2862528636%_
                                                           '())))))))
                        (declare (not safe))
                        (_%wrap28373%_ __tmp31078))))
                (declare (not safe))
                (_%$%g2865128682%_ __tmp31077)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g2862328686%_
                                               _%rebind?28507%_))))
                                         (__tmp31079
                                          (let ((__tmp31080
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'def)
                                                       (cons _%$%g2854128552%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'let-syntax)
                                 (cons (cons (cons _%$%g2856928580%_
                                                   (cons (cons (gx#datum->syntax
                                                                '#f
                                                                'syntax-rules)
                                                               (cons '()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (cons (gx#datum->syntax '#f '_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'obj)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'arg)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          '...)
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'call-next-method)
                                                     (cons _%$%g2851128522%_
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'obj)
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%hd2839328447%_ '()))
                               (cons (gx#datum->syntax '#f 'arg)
                                     (cons (gx#datum->syntax '#f '...)
                                           '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '()))
                                   '())))
                 '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())
                                       (cons _%$%hd2839928467%_ '())))
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%wrap28373%_ __tmp31080))))
                                    (declare (not safe))
                                    (_%$%g2859528690%_ __tmp31079))))
                               (__tmp31081
                                (gx#stx-identifier
                                 _%$%hd2839628457%_
                                 '@next-method)))
                          (declare (not safe))
                          (_%$%g2856728694%_ __tmp31081))))
                     (__tmp31082
                      (gx#stx-identifier
                       _%$%hd2839628457%_
                       _%$%hd2839628457%_
                       '"::"
                       _%$%hd2839328447%_)))
                (declare (not safe))
                (_%$%g2853928698%_ __tmp31082))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp31083
                                                    (let ((__obj30733
                                                           _%klass28504%_))
                                                      (if (##structure-direct-instance-of?
                                                           __obj30733
                                                           'gerbil/core#runtime-type-info::t)
                                                          (##unchecked-structure-ref
                                                           __obj30733
                                                           '3
                                                           '#f
                                                           '#f)
                                                          (class-slot-ref
                                                           gerbil/core/mop~MOP-2#runtime-type-info::t
                                                           __obj30733
                                                           'type-descriptor)))))
                                              (declare (not safe))
                                              (_%$%g2850928702%_ __tmp31083))
                                            (if (gx#identifier?
                                                 _%$%hd2839328447%_)
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
                                                       _%$%hd2839628457%_))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"bad syntax; illegal method options"
                                                     _%stx28370%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"bad syntax; invalid class type"
                                                     _%stx28370%_
                                                     _%$%hd2839628457%_))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"bad syntax; expected method identifier"
                                                 _%stx28370%_
                                                 _%$%hd2839328447%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2837728406%_ _%$%g2837828410%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2837728406%_ _%$%g2837828410%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2837728406%_ _%$%g2837828410%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g2837728406%_ _%$%g2837828410%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g2837728406%_
                                                       _%$%g2837828410%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2837728406%_
                                                   _%$%g2837828410%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2837728406%_
                                           _%$%g2837828410%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2837728406%_ _%$%g2837828410%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2837728406%_ _%$%g2837828410%_))))))
            (declare (not safe))
            (_%$%g2837628712%_ _%stx28370%_)))))
    (define |gerbil/core/mop~MOP-4[:0:]#@method|
      (lambda (_%stx28722%_)
        (letrec ((_%dotted-identifier?28725%_
                  (lambda (_%id29350%_)
                    (if (gx#identifier? _%id29350%_)
                        (let ((_%id-str29353%_
                               (symbol->string (gx#stx-e _%id29350%_))))
                          (if (string-index _%id-str29353%_ '#\.)
                              (let ((_%split29356%_
                                     (string-split _%id-str29353%_ '#\.)))
                                (##fx= (length _%split29356%_) '2))
                              '#f))
                        '#f)))
                 (_%split-dotted28727%_
                  (lambda (_%id29339%_)
                    (let* ((_%id-str29342%_
                            (symbol->string (gx#stx-e _%id29339%_)))
                           (_%split29345%_
                            (string-split _%id-str29342%_ '#\.)))
                      (cons (gx#stx-identifier
                             _%id29339%_
                             (car _%split29345%_))
                            (cons (gx#stx-identifier
                                   _%id29339%_
                                   (cadr _%split29345%_))
                                  '()))))))
          (let* ((_%__stx3046030462%_ _%stx28722%_)
                 (_%$%g2873228819%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx3046030462%_))))
            (let ((_%__kont3046330464%_
                   (lambda (_%$%g2873429232%_
                            _%$%g2873529234%_
                            _%$%g2873629235%_)
                     (let* ((_%$%g2926329278%_
                             (lambda (_%$%g2926429274%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g2926429274%_)))
                            (_%$%g2926229331%_
                             (lambda (_%$%g2926429282%_)
                               (if (gx#stx-pair? _%$%g2926429282%_)
                                   (let ((_%$%e2926729285%_
                                          (gx#syntax-e _%$%g2926429282%_)))
                                     (let ((_%$%hd2926829289%_
                                            (##car _%$%e2926729285%_))
                                           (_%$%tl2926929292%_
                                            (##cdr _%$%e2926729285%_)))
                                       (if (gx#stx-pair? _%$%tl2926929292%_)
                                           (let ((_%$%e2927029295%_
                                                  (gx#syntax-e
                                                   _%$%tl2926929292%_)))
                                             (let ((_%$%hd2927129299%_
                                                    (##car _%$%e2927029295%_))
                                                   (_%$%tl2927229302%_
                                                    (##cdr _%$%e2927029295%_)))
                                               (if (gx#stx-null?
                                                    _%$%tl2927229302%_)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'apply)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'call-method)
                                                               (cons _%$%hd2926829289%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (gx#datum->syntax '#f 'quote)
                                         (cons _%$%hd2927129299%_ '()))
                                   (cons (cons (gx#datum->syntax '#f '@list)
                                               (foldr (lambda (_%$%g2932229325%_
                                                               _%$%g2932329328%_)
                                                        (cons _%$%g2932229325%_
                                                              _%$%g2932329328%_))
                                                      '()
                                                      _%$%g2873529234%_))
                                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g2926329278%_
                                                      _%$%g2926429282%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g2926329278%_
                                              _%$%g2926429282%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g2926329278%_ _%$%g2926429282%_)))))
                            (__tmp31084
                             (let ()
                               (declare (not safe))
                               (_%split-dotted28727%_ _%$%g2873629235%_))))
                       (declare (not safe))
                       (_%$%g2926229331%_ __tmp31084))))
                  (_%__kont3046730468%_
                   (lambda (_%$%g2875529076%_ _%$%g2875629078%_)
                     (let* ((_%$%g2909529110%_
                             (lambda (_%$%g2909629106%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g2909629106%_)))
                            (_%$%g2909429163%_
                             (lambda (_%$%g2909629114%_)
                               (if (gx#stx-pair? _%$%g2909629114%_)
                                   (let ((_%$%e2909929117%_
                                          (gx#syntax-e _%$%g2909629114%_)))
                                     (let ((_%$%hd2910029121%_
                                            (##car _%$%e2909929117%_))
                                           (_%$%tl2910129124%_
                                            (##cdr _%$%e2909929117%_)))
                                       (if (gx#stx-pair? _%$%tl2910129124%_)
                                           (let ((_%$%e2910229127%_
                                                  (gx#syntax-e
                                                   _%$%tl2910129124%_)))
                                             (let ((_%$%hd2910329131%_
                                                    (##car _%$%e2910229127%_))
                                                   (_%$%tl2910429134%_
                                                    (##cdr _%$%e2910229127%_)))
                                               (if (gx#stx-null?
                                                    _%$%tl2910429134%_)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'call-method)
                                                         (cons _%$%hd2910029121%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'quote)
                                   (cons _%$%hd2910329131%_ '()))
                             (foldr (lambda (_%$%g2915429157%_
                                             _%$%g2915529160%_)
                                      (cons _%$%g2915429157%_
                                            _%$%g2915529160%_))
                                    '()
                                    _%$%g2875529076%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g2909529110%_
                                                      _%$%g2909629114%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g2909529110%_
                                              _%$%g2909629114%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g2909529110%_ _%$%g2909629114%_)))))
                            (__tmp31085
                             (let ()
                               (declare (not safe))
                               (_%split-dotted28727%_ _%$%g2875629078%_))))
                       (declare (not safe))
                       (_%$%g2909429163%_ __tmp31085))))
                  (_%__kont3047130472%_
                   (lambda (_%$%g2877228982%_
                            _%$%g2877328984%_
                            _%$%g2877428985%_)
                     (cons (gx#datum->syntax '#f 'apply)
                           (cons (gx#datum->syntax '#f 'call-method)
                                 (cons _%$%g2877328984%_
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'quote)
                                                   (cons _%$%g2877428985%_
                                                         '()))
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          '@list)
                                                         (foldr (lambda (_%$%g2901229015%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g2901329018%_)
                          (cons _%$%g2901229015%_ _%$%g2901329018%_))
                        '()
                        _%$%g2877228982%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '())))))))
                  (_%__kont3047530476%_
                   (lambda (_%$%g2879328884%_
                            _%$%g2879428886%_
                            _%$%g2879528887%_)
                     (cons (gx#datum->syntax '#f 'call-method)
                           (cons _%$%g2879428886%_
                                 (cons (cons (gx#datum->syntax '#f 'quote)
                                             (cons _%$%g2879528887%_ '()))
                                       (foldr (lambda (_%$%g2890828911%_
                                                       _%$%g2890928914%_)
                                                (cons _%$%g2890828911%_
                                                      _%$%g2890928914%_))
                                              '()
                                              _%$%g2879328884%_)))))))
              (let* ((_%__match3057930580%_
                      (lambda (_%$%e2879628826%_
                               _%$%hd2879728830%_
                               _%$%tl2879828833%_
                               _%$%e2879928836%_
                               _%$%hd2880028840%_
                               _%$%tl2880128843%_
                               _%$%e2880228846%_
                               _%$%hd2880328850%_
                               _%$%tl2880428853%_
                               _%__splice3047730478%_
                               _%$%target2880528856%_
                               _%$%tl2880728859%_)
                        (letrec ((_%$%loop2880828862%_
                                  (lambda (_%$%hd2880628866%_
                                           _%$%arg2881228869%_)
                                    (if (gx#stx-pair? _%$%hd2880628866%_)
                                        (let ((_%$%e2880928871%_
                                               (gx#syntax-e
                                                _%$%hd2880628866%_)))
                                          (let ((_%$%lp-tl2881128878%_
                                                 (##cdr _%$%e2880928871%_))
                                                (_%$%lp-hd2881028875%_
                                                 (##car _%$%e2880928871%_)))
                                            (let ((__tmp31086
                                                   (cons _%$%lp-hd2881028875%_
                                                         _%$%arg2881228869%_)))
                                              (declare (not safe))
                                              (_%$%loop2880828862%_
                                               _%$%lp-tl2881128878%_
                                               __tmp31086))))
                                        (let ((_%$%arg2881328881%_
                                               (reverse _%$%arg2881228869%_)))
                                          (let ((_%$%g2879328884%_
                                                 _%$%arg2881328881%_)
                                                (_%$%g2879428886%_
                                                 _%$%hd2880328850%_)
                                                (_%$%g2879528887%_
                                                 _%$%hd2880028840%_))
                                            (if (gx#identifier?
                                                 _%$%g2879528887%_)
                                                (_%__kont3047530476%_
                                                 _%$%g2879328884%_
                                                 _%$%g2879428886%_
                                                 _%$%g2879528887%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2873228819%_)))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2880828862%_
                             _%$%target2880528856%_
                             '())))))
                     (_%__match3055330554%_
                      (lambda (_%$%e2877528924%_
                               _%$%hd2877628928%_
                               _%$%tl2877728931%_
                               _%$%e2877828934%_
                               _%$%hd2877928938%_
                               _%$%tl2878028941%_
                               _%$%e2878128944%_
                               _%$%hd2878228948%_
                               _%$%tl2878328951%_
                               _%__splice3047330474%_
                               _%$%target2878428954%_
                               _%$%tl2878628957%_)
                        (letrec ((_%$%loop2878728960%_
                                  (lambda (_%$%hd2878528964%_
                                           _%$%arg2879128967%_)
                                    (if (gx#stx-pair? _%$%hd2878528964%_)
                                        (let ((_%$%e2878828969%_
                                               (gx#syntax-e
                                                _%$%hd2878528964%_)))
                                          (let ((_%$%lp-tl2879028976%_
                                                 (##cdr _%$%e2878828969%_))
                                                (_%$%lp-hd2878928973%_
                                                 (##car _%$%e2878828969%_)))
                                            (let ((__tmp31087
                                                   (cons _%$%lp-hd2878928973%_
                                                         _%$%arg2879128967%_)))
                                              (declare (not safe))
                                              (_%$%loop2878728960%_
                                               _%$%lp-tl2879028976%_
                                               __tmp31087))))
                                        (let ((_%$%arg2879228979%_
                                               (reverse _%$%arg2879128967%_)))
                                          (let ((_%$%g2877228982%_
                                                 _%$%arg2879228979%_)
                                                (_%$%g2877328984%_
                                                 _%$%hd2878228948%_)
                                                (_%$%g2877428985%_
                                                 _%$%hd2877928938%_))
                                            (if (and (gx#identifier?
                                                      _%$%g2877428985%_)
                                                     (gx#stx-ormap
                                                      gx#ellipsis?
                                                      (foldr (lambda (_%$%g2900429007%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g2900529010%_)
                       (cons _%$%g2900429007%_ _%$%g2900529010%_))
                     '()
                     _%$%g2877228982%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont3047130472%_
                                                 _%$%g2877228982%_
                                                 _%$%g2877328984%_
                                                 _%$%g2877428985%_)
                                                (_%__match3057930580%_
                                                 _%$%e2877528924%_
                                                 _%$%hd2877628928%_
                                                 _%$%tl2877728931%_
                                                 _%$%e2877828934%_
                                                 _%$%hd2877928938%_
                                                 _%$%tl2878028941%_
                                                 _%$%e2878128944%_
                                                 _%$%hd2878228948%_
                                                 _%$%tl2878328951%_
                                                 _%__splice3047330474%_
                                                 _%$%target2878428954%_
                                                 _%$%tl2878628957%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2878728960%_
                             _%$%target2878428954%_
                             '())))))
                     (_%__match3053930540%_
                      (lambda (_%$%e2877528924%_
                               _%$%hd2877628928%_
                               _%$%tl2877728931%_
                               _%$%e2877828934%_
                               _%$%hd2877928938%_
                               _%$%tl2878028941%_)
                        (if (gx#stx-pair? _%$%tl2878028941%_)
                            (let ((_%$%e2878128944%_
                                   (gx#syntax-e _%$%tl2878028941%_)))
                              (let ((_%$%tl2878328951%_
                                     (##cdr _%$%e2878128944%_))
                                    (_%$%hd2878228948%_
                                     (##car _%$%e2878128944%_)))
                                (if (gx#stx-pair/null? _%$%tl2878328951%_)
                                    (let ((_%__splice3047330474%_
                                           (gx#syntax-split-splice->vector
                                            _%$%tl2878328951%_
                                            '0)))
                                      (let ((_%$%tl2878628957%_
                                             (##vector-ref
                                              _%__splice3047330474%_
                                              '1))
                                            (_%$%target2878428954%_
                                             (##vector-ref
                                              _%__splice3047330474%_
                                              '0)))
                                        (if (gx#stx-null? _%$%tl2878628957%_)
                                            (_%__match3055330554%_
                                             _%$%e2877528924%_
                                             _%$%hd2877628928%_
                                             _%$%tl2877728931%_
                                             _%$%e2877828934%_
                                             _%$%hd2877928938%_
                                             _%$%tl2878028941%_
                                             _%$%e2878128944%_
                                             _%$%hd2878228948%_
                                             _%$%tl2878328951%_
                                             _%__splice3047330474%_
                                             _%$%target2878428954%_
                                             _%$%tl2878628957%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2873228819%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2873228819%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2873228819%_)))))
                     (_%__match3052730528%_
                      (lambda (_%$%e2875729028%_
                               _%$%hd2875829032%_
                               _%$%tl2875929035%_
                               _%$%e2876029038%_
                               _%$%hd2876129042%_
                               _%$%tl2876229045%_
                               _%__splice3046930470%_
                               _%$%target2876329048%_
                               _%$%tl2876529051%_)
                        (letrec ((_%$%loop2876629054%_
                                  (lambda (_%$%hd2876429058%_
                                           _%$%arg2877029061%_)
                                    (if (gx#stx-pair? _%$%hd2876429058%_)
                                        (let ((_%$%e2876729063%_
                                               (gx#syntax-e
                                                _%$%hd2876429058%_)))
                                          (let ((_%$%lp-tl2876929070%_
                                                 (##cdr _%$%e2876729063%_))
                                                (_%$%lp-hd2876829067%_
                                                 (##car _%$%e2876729063%_)))
                                            (let ((__tmp31088
                                                   (cons _%$%lp-hd2876829067%_
                                                         _%$%arg2877029061%_)))
                                              (declare (not safe))
                                              (_%$%loop2876629054%_
                                               _%$%lp-tl2876929070%_
                                               __tmp31088))))
                                        (let ((_%$%arg2877129073%_
                                               (reverse _%$%arg2877029061%_)))
                                          (let ((_%$%g2875529076%_
                                                 _%$%arg2877129073%_)
                                                (_%$%g2875629078%_
                                                 _%$%hd2876129042%_))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (_%dotted-identifier?28725%_
                                                   _%$%g2875629078%_))
                                                (_%__kont3046730468%_
                                                 _%$%g2875529076%_
                                                 _%$%g2875629078%_)
                                                (_%__match3053930540%_
                                                 _%$%e2875729028%_
                                                 _%$%hd2875829032%_
                                                 _%$%tl2875929035%_
                                                 _%$%e2876029038%_
                                                 _%$%hd2876129042%_
                                                 _%$%tl2876229045%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2876629054%_
                             _%$%target2876329048%_
                             '())))))
                     (_%__match3052530526%_
                      (lambda (_%$%e2875729028%_
                               _%$%hd2875829032%_
                               _%$%tl2875929035%_
                               _%$%e2876029038%_
                               _%$%hd2876129042%_
                               _%$%tl2876229045%_
                               _%__splice3046930470%_
                               _%$%target2876329048%_
                               _%$%tl2876529051%_)
                        (if (gx#stx-null? _%$%tl2876529051%_)
                            (_%__match3052730528%_
                             _%$%e2875729028%_
                             _%$%hd2875829032%_
                             _%$%tl2875929035%_
                             _%$%e2876029038%_
                             _%$%hd2876129042%_
                             _%$%tl2876229045%_
                             _%__splice3046930470%_
                             _%$%target2876329048%_
                             _%$%tl2876529051%_)
                            (_%__match3053930540%_
                             _%$%e2875729028%_
                             _%$%hd2875829032%_
                             _%$%tl2875929035%_
                             _%$%e2876029038%_
                             _%$%hd2876129042%_
                             _%$%tl2876229045%_))))
                     (_%__match3050730508%_
                      (lambda (_%$%e2873729174%_
                               _%$%hd2873829178%_
                               _%$%tl2873929181%_
                               _%$%e2874029184%_
                               _%$%hd2874129188%_
                               _%$%tl2874229191%_
                               _%__splice3046530466%_
                               _%$%target2874329194%_
                               _%$%tl2874529197%_
                               _%$%e2875229200%_
                               _%$%hd2875329204%_
                               _%$%tl2875429207%_)
                        (letrec ((_%$%loop2874629210%_
                                  (lambda (_%$%hd2874429214%_
                                           _%$%arg2875029217%_)
                                    (if (gx#stx-pair? _%$%hd2874429214%_)
                                        (let ((_%$%e2874729219%_
                                               (gx#syntax-e
                                                _%$%hd2874429214%_)))
                                          (let ((_%$%lp-tl2874929226%_
                                                 (##cdr _%$%e2874729219%_))
                                                (_%$%lp-hd2874829223%_
                                                 (##car _%$%e2874729219%_)))
                                            (let ((__tmp31089
                                                   (cons _%$%lp-hd2874829223%_
                                                         _%$%arg2875029217%_)))
                                              (declare (not safe))
                                              (_%$%loop2874629210%_
                                               _%$%lp-tl2874929226%_
                                               __tmp31089))))
                                        (let ((_%$%arg2875129229%_
                                               (reverse _%$%arg2875029217%_)))
                                          (let ((_%$%g2873429232%_
                                                 _%$%hd2875329204%_)
                                                (_%$%g2873529234%_
                                                 _%$%arg2875129229%_)
                                                (_%$%g2873629235%_
                                                 _%$%hd2874129188%_))
                                            (if (and (let ()
                                                       (declare (not safe))
                                                       (_%dotted-identifier?28725%_
                                                        _%$%g2873629235%_))
                                                     (gx#stx-ormap
                                                      gx#ellipsis?
                                                      (foldr (lambda (_%$%g2925429257%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g2925529260%_)
                       (cons _%$%g2925429257%_ _%$%g2925529260%_))
                     '()
                     _%$%g2873529234%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont3046330464%_
                                                 _%$%g2873429232%_
                                                 _%$%g2873529234%_
                                                 _%$%g2873629235%_)
                                                (let ((_%__splice3046930470%_
                                                       (gx#syntax-split-splice->vector
                                                        _%$%tl2874229191%_
                                                        '0)))
                                                  (let ((_%$%tl2876529051%_
                                                         (##vector-ref
                                                          _%__splice3046930470%_
                                                          '1))
                                                        (_%$%target2876329048%_
                                                         (##vector-ref
                                                          _%__splice3046930470%_
                                                          '0)))
                                                    (_%__match3052530526%_
                                                     _%$%e2873729174%_
                                                     _%$%hd2873829178%_
                                                     _%$%tl2873929181%_
                                                     _%$%e2874029184%_
                                                     _%$%hd2874129188%_
                                                     _%$%tl2874229191%_
                                                     _%__splice3046930470%_
                                                     _%$%target2876329048%_
                                                     _%$%tl2876529051%_))))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2874629210%_
                             _%$%target2874329194%_
                             '()))))))
                (if (gx#stx-pair? _%__stx3046030462%_)
                    (let ((_%$%e2873729174%_
                           (gx#syntax-e _%__stx3046030462%_)))
                      (let ((_%$%tl2873929181%_ (##cdr _%$%e2873729174%_))
                            (_%$%hd2873829178%_ (##car _%$%e2873729174%_)))
                        (if (gx#stx-pair? _%$%tl2873929181%_)
                            (let ((_%$%e2874029184%_
                                   (gx#syntax-e _%$%tl2873929181%_)))
                              (let ((_%$%tl2874229191%_
                                     (##cdr _%$%e2874029184%_))
                                    (_%$%hd2874129188%_
                                     (##car _%$%e2874029184%_)))
                                (if (gx#stx-pair/null? _%$%tl2874229191%_)
                                    (if (fx>= (gx#stx-length
                                               _%$%tl2874229191%_)
                                              '1)
                                        (let ((_%__splice3046530466%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl2874229191%_
                                                '1)))
                                          (let ((_%$%tl2874529197%_
                                                 (##vector-ref
                                                  _%__splice3046530466%_
                                                  '1))
                                                (_%$%target2874329194%_
                                                 (##vector-ref
                                                  _%__splice3046530466%_
                                                  '0)))
                                            (if (gx#stx-pair?
                                                 _%$%tl2874529197%_)
                                                (let ((_%$%e2875229200%_
                                                       (gx#syntax-e
                                                        _%$%tl2874529197%_)))
                                                  (let ((_%$%tl2875429207%_
                                                         (##cdr _%$%e2875229200%_))
                                                        (_%$%hd2875329204%_
                                                         (##car _%$%e2875229200%_)))
                                                    (if (gx#stx-null?
                                                         _%$%tl2875429207%_)
                                                        (_%__match3050730508%_
                                                         _%$%e2873729174%_
                                                         _%$%hd2873829178%_
                                                         _%$%tl2873929181%_
                                                         _%$%e2874029184%_
                                                         _%$%hd2874129188%_
                                                         _%$%tl2874229191%_
                                                         _%__splice3046530466%_
                                                         _%$%target2874329194%_
                                                         _%$%tl2874529197%_
                                                         _%$%e2875229200%_
                                                         _%$%hd2875329204%_
                                                         _%$%tl2875429207%_)
                                                        (let ((_%__splice3046930470%_
                                                               (gx#syntax-split-splice->vector
                                                                _%$%tl2874229191%_
                                                                '0)))
                                                          (let ((_%$%tl2876529051%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##vector-ref _%__splice3046930470%_ '1))
                        (_%$%target2876329048%_
                         (##vector-ref _%__splice3046930470%_ '0)))
                    (_%__match3052530526%_
                     _%$%e2873729174%_
                     _%$%hd2873829178%_
                     _%$%tl2873929181%_
                     _%$%e2874029184%_
                     _%$%hd2874129188%_
                     _%$%tl2874229191%_
                     _%__splice3046930470%_
                     _%$%target2876329048%_
                     _%$%tl2876529051%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%__splice3046930470%_
                                                       (gx#syntax-split-splice->vector
                                                        _%$%tl2874229191%_
                                                        '0)))
                                                  (let ((_%$%tl2876529051%_
                                                         (##vector-ref
                                                          _%__splice3046930470%_
                                                          '1))
                                                        (_%$%target2876329048%_
                                                         (##vector-ref
                                                          _%__splice3046930470%_
                                                          '0)))
                                                    (_%__match3052530526%_
                                                     _%$%e2873729174%_
                                                     _%$%hd2873829178%_
                                                     _%$%tl2873929181%_
                                                     _%$%e2874029184%_
                                                     _%$%hd2874129188%_
                                                     _%$%tl2874229191%_
                                                     _%__splice3046930470%_
                                                     _%$%target2876329048%_
                                                     _%$%tl2876529051%_))))))
                                        (let ((_%__splice3046930470%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl2874229191%_
                                                '0)))
                                          (let ((_%$%tl2876529051%_
                                                 (##vector-ref
                                                  _%__splice3046930470%_
                                                  '1))
                                                (_%$%target2876329048%_
                                                 (##vector-ref
                                                  _%__splice3046930470%_
                                                  '0)))
                                            (_%__match3052530526%_
                                             _%$%e2873729174%_
                                             _%$%hd2873829178%_
                                             _%$%tl2873929181%_
                                             _%$%e2874029184%_
                                             _%$%hd2874129188%_
                                             _%$%tl2874229191%_
                                             _%__splice3046930470%_
                                             _%$%target2876329048%_
                                             _%$%tl2876529051%_))))
                                    (_%__match3053930540%_
                                     _%$%e2873729174%_
                                     _%$%hd2873829178%_
                                     _%$%tl2873929181%_
                                     _%$%e2874029184%_
                                     _%$%hd2874129188%_
                                     _%$%tl2874229191%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2873228819%_)))))
                    (let () (declare (not safe)) (_%$%g2873228819%_)))))))))
    (define |gerbil/core/mop~MOP-4[:0:]#@|
      (lambda (_%$stx29363%_)
        (let* ((_%__stx3058230584%_ _%$stx29363%_)
               (_%$%g2936829408%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx3058230584%_))))
          (let ((_%__kont3058530586%_
                 (lambda (_%$%g2937029544%_ _%$%g2937129546%_)
                   (cons (gx#datum->syntax '#f 'slot-ref)
                         (cons _%$%g2937129546%_
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g2937029544%_ '()))
                                     '())))))
                (_%__kont3058730588%_
                 (lambda (_%$%g2938129473%_
                          _%$%g2938229475%_
                          _%$%g2938329476%_
                          _%$%g2938429477%_)
                   (cons _%$%g2938429477%_
                         (cons (cons _%$%g2938429477%_
                                     (cons _%$%g2938329476%_
                                           (cons _%$%g2938229475%_ '())))
                               (foldr (lambda (_%$%g2949829501%_
                                               _%$%g2949929504%_)
                                        (cons _%$%g2949829501%_
                                              _%$%g2949929504%_))
                                      '()
                                      _%$%g2938129473%_))))))
            (let* ((_%__match3063730638%_
                    (lambda (_%$%e2938529415%_
                             _%$%hd2938629419%_
                             _%$%tl2938729422%_
                             _%$%e2938829425%_
                             _%$%hd2938929429%_
                             _%$%tl2939029432%_
                             _%$%e2939129435%_
                             _%$%hd2939229439%_
                             _%$%tl2939329442%_
                             _%__splice3058930590%_
                             _%$%target2939429445%_
                             _%$%tl2939629448%_)
                      (letrec ((_%$%loop2939729451%_
                                (lambda (_%$%hd2939529455%_
                                         _%$%rest2940129458%_)
                                  (if (gx#stx-pair? _%$%hd2939529455%_)
                                      (let ((_%$%e2939829460%_
                                             (gx#syntax-e _%$%hd2939529455%_)))
                                        (let ((_%$%lp-tl2940029467%_
                                               (##cdr _%$%e2939829460%_))
                                              (_%$%lp-hd2939929464%_
                                               (##car _%$%e2939829460%_)))
                                          (let ((__tmp31090
                                                 (cons _%$%lp-hd2939929464%_
                                                       _%$%rest2940129458%_)))
                                            (declare (not safe))
                                            (_%$%loop2939729451%_
                                             _%$%lp-tl2940029467%_
                                             __tmp31090))))
                                      (let ((_%$%rest2940229470%_
                                             (reverse _%$%rest2940129458%_)))
                                        (_%__kont3058730588%_
                                         _%$%rest2940229470%_
                                         _%$%hd2939229439%_
                                         _%$%hd2938929429%_
                                         _%$%hd2938629419%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop2939729451%_ _%$%target2939429445%_ '())))))
                   (_%__match3062930630%_
                    (lambda (_%$%e2938529415%_
                             _%$%hd2938629419%_
                             _%$%tl2938729422%_
                             _%$%e2938829425%_
                             _%$%hd2938929429%_
                             _%$%tl2939029432%_
                             _%$%e2939129435%_
                             _%$%hd2939229439%_
                             _%$%tl2939329442%_)
                      (if (gx#stx-pair/null? _%$%tl2939329442%_)
                          (let ((_%__splice3058930590%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl2939329442%_
                                  '0)))
                            (let ((_%$%tl2939629448%_
                                   (##vector-ref _%__splice3058930590%_ '1))
                                  (_%$%target2939429445%_
                                   (##vector-ref _%__splice3058930590%_ '0)))
                              (if (gx#stx-null? _%$%tl2939629448%_)
                                  (_%__match3063730638%_
                                   _%$%e2938529415%_
                                   _%$%hd2938629419%_
                                   _%$%tl2938729422%_
                                   _%$%e2938829425%_
                                   _%$%hd2938929429%_
                                   _%$%tl2939029432%_
                                   _%$%e2939129435%_
                                   _%$%hd2939229439%_
                                   _%$%tl2939329442%_
                                   _%__splice3058930590%_
                                   _%$%target2939429445%_
                                   _%$%tl2939629448%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2936829408%_)))))
                          (let () (declare (not safe)) (_%$%g2936829408%_)))))
                   (_%__match3061130612%_
                    (lambda (_%$%e2937229514%_
                             _%$%hd2937329518%_
                             _%$%tl2937429521%_
                             _%$%e2937529524%_
                             _%$%hd2937629528%_
                             _%$%tl2937729531%_
                             _%$%e2937829534%_
                             _%$%hd2937929538%_
                             _%$%tl2938029541%_)
                      (let ((_%$%g2937029544%_ _%$%hd2937929538%_)
                            (_%$%g2937129546%_ _%$%hd2937629528%_))
                        (if (gx#identifier? _%$%g2937029544%_)
                            (_%__kont3058530586%_
                             _%$%g2937029544%_
                             _%$%g2937129546%_)
                            (_%__match3062930630%_
                             _%$%e2937229514%_
                             _%$%hd2937329518%_
                             _%$%tl2937429521%_
                             _%$%e2937529524%_
                             _%$%hd2937629528%_
                             _%$%tl2937729531%_
                             _%$%e2937829534%_
                             _%$%hd2937929538%_
                             _%$%tl2938029541%_))))))
              (if (gx#stx-pair? _%__stx3058230584%_)
                  (let ((_%$%e2937229514%_ (gx#syntax-e _%__stx3058230584%_)))
                    (let ((_%$%tl2937429521%_ (##cdr _%$%e2937229514%_))
                          (_%$%hd2937329518%_ (##car _%$%e2937229514%_)))
                      (if (gx#stx-pair? _%$%tl2937429521%_)
                          (let ((_%$%e2937529524%_
                                 (gx#syntax-e _%$%tl2937429521%_)))
                            (let ((_%$%tl2937729531%_
                                   (##cdr _%$%e2937529524%_))
                                  (_%$%hd2937629528%_
                                   (##car _%$%e2937529524%_)))
                              (if (gx#stx-pair? _%$%tl2937729531%_)
                                  (let ((_%$%e2937829534%_
                                         (gx#syntax-e _%$%tl2937729531%_)))
                                    (let ((_%$%tl2938029541%_
                                           (##cdr _%$%e2937829534%_))
                                          (_%$%hd2937929538%_
                                           (##car _%$%e2937829534%_)))
                                      (if (gx#stx-null? _%$%tl2938029541%_)
                                          (_%__match3061130612%_
                                           _%$%e2937229514%_
                                           _%$%hd2937329518%_
                                           _%$%tl2937429521%_
                                           _%$%e2937529524%_
                                           _%$%hd2937629528%_
                                           _%$%tl2937729531%_
                                           _%$%e2937829534%_
                                           _%$%hd2937929538%_
                                           _%$%tl2938029541%_)
                                          (_%__match3062930630%_
                                           _%$%e2937229514%_
                                           _%$%hd2937329518%_
                                           _%$%tl2937429521%_
                                           _%$%e2937529524%_
                                           _%$%hd2937629528%_
                                           _%$%tl2937729531%_
                                           _%$%e2937829534%_
                                           _%$%hd2937929538%_
                                           _%$%tl2938029541%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2936829408%_)))))
                          (let () (declare (not safe)) (_%$%g2936829408%_)))))
                  (let () (declare (not safe)) (_%$%g2936829408%_))))))))
    (define |gerbil/core/mop~MOP-4[:0:]#@-set!|
      (lambda (_%$stx29566%_)
        (let* ((_%__stx3064030642%_ _%$stx29566%_)
               (_%$%g2957129623%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx3064030642%_))))
          (let ((_%__kont3064330644%_
                 (lambda (_%$%g2957329797%_
                          _%$%g2957429799%_
                          _%$%g2957529800%_)
                   (cons (gx#datum->syntax '#f 'slot-set!)
                         (cons _%$%g2957529800%_
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g2957429799%_ '()))
                                     (cons _%$%g2957329797%_ '()))))))
                (_%__kont3064530646%_
                 (lambda (_%$%g2958829708%_
                          _%$%g2958929710%_
                          _%$%g2959029711%_
                          _%$%g2959129712%_
                          _%$%g2959229713%_
                          _%$%g2959329714%_)
                   (cons _%$%g2959329714%_
                         (cons (cons (gx#datum->syntax '#f '@)
                                     (cons _%$%g2959229713%_
                                           (cons _%$%g2959129712%_
                                                 (foldr (lambda (_%$%g2974129744%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g2974229747%_)
                  (cons _%$%g2974129744%_ _%$%g2974229747%_))
                '()
                _%$%g2959029711%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (cons _%$%g2958929710%_
                                     (cons _%$%g2958829708%_ '())))))))
            (let* ((_%__match3071530716%_
                    (lambda (_%$%e2959429630%_
                             _%$%hd2959529634%_
                             _%$%tl2959629637%_
                             _%$%e2959729640%_
                             _%$%hd2959829644%_
                             _%$%tl2959929647%_
                             _%$%e2960029650%_
                             _%$%hd2960129654%_
                             _%$%tl2960229657%_
                             _%__splice3064730648%_
                             _%$%target2960329660%_
                             _%$%tl2960529663%_
                             _%$%e2961229666%_
                             _%$%hd2961329670%_
                             _%$%tl2961429673%_
                             _%$%e2961529676%_
                             _%$%hd2961629680%_
                             _%$%tl2961729683%_)
                      (letrec ((_%$%loop2960629686%_
                                (lambda (_%$%hd2960429690%_
                                         _%$%path2961029693%_)
                                  (if (gx#stx-pair? _%$%hd2960429690%_)
                                      (let ((_%$%e2960729695%_
                                             (gx#syntax-e _%$%hd2960429690%_)))
                                        (let ((_%$%lp-tl2960929702%_
                                               (##cdr _%$%e2960729695%_))
                                              (_%$%lp-hd2960829699%_
                                               (##car _%$%e2960729695%_)))
                                          (let ((__tmp31091
                                                 (cons _%$%lp-hd2960829699%_
                                                       _%$%path2961029693%_)))
                                            (declare (not safe))
                                            (_%$%loop2960629686%_
                                             _%$%lp-tl2960929702%_
                                             __tmp31091))))
                                      (let ((_%$%path2961129705%_
                                             (reverse _%$%path2961029693%_)))
                                        (_%__kont3064530646%_
                                         _%$%hd2961629680%_
                                         _%$%hd2961329670%_
                                         _%$%path2961129705%_
                                         _%$%hd2960129654%_
                                         _%$%hd2959829644%_
                                         _%$%hd2959529634%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop2960629686%_ _%$%target2960329660%_ '())))))
                   (_%__match3069330694%_
                    (lambda (_%$%e2959429630%_
                             _%$%hd2959529634%_
                             _%$%tl2959629637%_
                             _%$%e2959729640%_
                             _%$%hd2959829644%_
                             _%$%tl2959929647%_
                             _%$%e2960029650%_
                             _%$%hd2960129654%_
                             _%$%tl2960229657%_)
                      (if (gx#stx-pair/null? _%$%tl2960229657%_)
                          (if (fx>= (gx#stx-length _%$%tl2960229657%_) '2)
                              (let ((_%__splice3064730648%_
                                     (gx#syntax-split-splice->vector
                                      _%$%tl2960229657%_
                                      '2)))
                                (let ((_%$%tl2960529663%_
                                       (##vector-ref
                                        _%__splice3064730648%_
                                        '1))
                                      (_%$%target2960329660%_
                                       (##vector-ref
                                        _%__splice3064730648%_
                                        '0)))
                                  (if (gx#stx-pair? _%$%tl2960529663%_)
                                      (let ((_%$%e2961229666%_
                                             (gx#syntax-e _%$%tl2960529663%_)))
                                        (let ((_%$%tl2961429673%_
                                               (##cdr _%$%e2961229666%_))
                                              (_%$%hd2961329670%_
                                               (##car _%$%e2961229666%_)))
                                          (if (gx#stx-pair? _%$%tl2961429673%_)
                                              (let ((_%$%e2961529676%_
                                                     (gx#syntax-e
                                                      _%$%tl2961429673%_)))
                                                (let ((_%$%tl2961729683%_
                                                       (##cdr _%$%e2961529676%_))
                                                      (_%$%hd2961629680%_
                                                       (##car _%$%e2961529676%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl2961729683%_)
                                                      (_%__match3071530716%_
                                                       _%$%e2959429630%_
                                                       _%$%hd2959529634%_
                                                       _%$%tl2959629637%_
                                                       _%$%e2959729640%_
                                                       _%$%hd2959829644%_
                                                       _%$%tl2959929647%_
                                                       _%$%e2960029650%_
                                                       _%$%hd2960129654%_
                                                       _%$%tl2960229657%_
                                                       _%__splice3064730648%_
                                                       _%$%target2960329660%_
                                                       _%$%tl2960529663%_
                                                       _%$%e2961229666%_
                                                       _%$%hd2961329670%_
                                                       _%$%tl2961429673%_
                                                       _%$%e2961529676%_
                                                       _%$%hd2961629680%_
                                                       _%$%tl2961729683%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g2957129623%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g2957129623%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2957129623%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2957129623%_)))
                          (let () (declare (not safe)) (_%$%g2957129623%_)))))
                   (_%__match3067530676%_
                    (lambda (_%$%e2957629757%_
                             _%$%hd2957729761%_
                             _%$%tl2957829764%_
                             _%$%e2957929767%_
                             _%$%hd2958029771%_
                             _%$%tl2958129774%_
                             _%$%e2958229777%_
                             _%$%hd2958329781%_
                             _%$%tl2958429784%_
                             _%$%e2958529787%_
                             _%$%hd2958629791%_
                             _%$%tl2958729794%_)
                      (let ((_%$%g2957329797%_ _%$%hd2958629791%_)
                            (_%$%g2957429799%_ _%$%hd2958329781%_)
                            (_%$%g2957529800%_ _%$%hd2958029771%_))
                        (if (gx#identifier? _%$%g2957429799%_)
                            (_%__kont3064330644%_
                             _%$%g2957329797%_
                             _%$%g2957429799%_
                             _%$%g2957529800%_)
                            (_%__match3069330694%_
                             _%$%e2957629757%_
                             _%$%hd2957729761%_
                             _%$%tl2957829764%_
                             _%$%e2957929767%_
                             _%$%hd2958029771%_
                             _%$%tl2958129774%_
                             _%$%e2958229777%_
                             _%$%hd2958329781%_
                             _%$%tl2958429784%_))))))
              (if (gx#stx-pair? _%__stx3064030642%_)
                  (let ((_%$%e2957629757%_ (gx#syntax-e _%__stx3064030642%_)))
                    (let ((_%$%tl2957829764%_ (##cdr _%$%e2957629757%_))
                          (_%$%hd2957729761%_ (##car _%$%e2957629757%_)))
                      (if (gx#stx-pair? _%$%tl2957829764%_)
                          (let ((_%$%e2957929767%_
                                 (gx#syntax-e _%$%tl2957829764%_)))
                            (let ((_%$%tl2958129774%_
                                   (##cdr _%$%e2957929767%_))
                                  (_%$%hd2958029771%_
                                   (##car _%$%e2957929767%_)))
                              (if (gx#stx-pair? _%$%tl2958129774%_)
                                  (let ((_%$%e2958229777%_
                                         (gx#syntax-e _%$%tl2958129774%_)))
                                    (let ((_%$%tl2958429784%_
                                           (##cdr _%$%e2958229777%_))
                                          (_%$%hd2958329781%_
                                           (##car _%$%e2958229777%_)))
                                      (if (gx#stx-pair? _%$%tl2958429784%_)
                                          (let ((_%$%e2958529787%_
                                                 (gx#syntax-e
                                                  _%$%tl2958429784%_)))
                                            (let ((_%$%tl2958729794%_
                                                   (##cdr _%$%e2958529787%_))
                                                  (_%$%hd2958629791%_
                                                   (##car _%$%e2958529787%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl2958729794%_)
                                                  (_%__match3067530676%_
                                                   _%$%e2957629757%_
                                                   _%$%hd2957729761%_
                                                   _%$%tl2957829764%_
                                                   _%$%e2957929767%_
                                                   _%$%hd2958029771%_
                                                   _%$%tl2958129774%_
                                                   _%$%e2958229777%_
                                                   _%$%hd2958329781%_
                                                   _%$%tl2958429784%_
                                                   _%$%e2958529787%_
                                                   _%$%hd2958629791%_
                                                   _%$%tl2958729794%_)
                                                  (_%__match3069330694%_
                                                   _%$%e2957629757%_
                                                   _%$%hd2957729761%_
                                                   _%$%tl2957829764%_
                                                   _%$%e2957929767%_
                                                   _%$%hd2958029771%_
                                                   _%$%tl2958129774%_
                                                   _%$%e2958229777%_
                                                   _%$%hd2958329781%_
                                                   _%$%tl2958429784%_))))
                                          (_%__match3069330694%_
                                           _%$%e2957629757%_
                                           _%$%hd2957729761%_
                                           _%$%tl2957829764%_
                                           _%$%e2957929767%_
                                           _%$%hd2958029771%_
                                           _%$%tl2958129774%_
                                           _%$%e2958229777%_
                                           _%$%hd2958329781%_
                                           _%$%tl2958429784%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2957129623%_)))))
                          (let () (declare (not safe)) (_%$%g2957129623%_)))))
                  (let () (declare (not safe)) (_%$%g2957129623%_))))))))))
