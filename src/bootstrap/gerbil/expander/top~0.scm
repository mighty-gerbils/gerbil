(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#core-expand-begin%
    (lambda (_%stx245117%_)
      (letrec ((_%expand-special245119%_
                (lambda (_%hd245121%_ _%K245122%_ _%rest245123%_ _%r245124%_)
                  (_%K245122%_
                   _%rest245123%_
                   (cons (##fast-call gx#core-expand-top _%hd245121%_)
                         _%r245124%_)))))
        (##fast-call
         gx#core-expand-block__0
         _%stx245117%_
         _%expand-special245119%_))))
  (define gx#core-expand-begin-syntax%
    (lambda (_%stx244700%_)
      (letrec* ((_%pending-types244702%_ '())
                (_%expand-special244705%_
                 (lambda (_%hd244847%_ _%K244848%_ _%rest244849%_ _%r244850%_)
                   (let* ((_%K*244854%_
                           (lambda (_%e244852%_)
                             (_%K244848%_
                              _%rest244849%_
                              (cons _%e244852%_ _%r244850%_))))
                          (_%$%e244855244917%_ _%hd244847%_)
                          (_%$%E244903244921%_
                           (lambda ()
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid syntax-case clause"
                              _%$%e244855244917%_)))
                          (_%$%E244899244963%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244855244917%_)
                                 (let ((_%$%e244904244925%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244855244917%_)))
                                   (let ((_%$%hd244905244928%_
                                          (##car _%$%e244904244925%_))
                                         (_%$%tl244906244930%_
                                          (##cdr _%$%e244904244925%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244905244928%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244905244928%_
                                               '%#bind-runtime-properties!))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl244906244930%_)
                                             (let ((_%$%e244907244933%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl244906244930%_)))
                                               (let ((_%$%hd244908244936%_
                                                      (##car _%$%e244907244933%_))
                                                     (_%$%tl244909244938%_
                                                      (##cdr _%$%e244907244933%_)))
                                                 (if (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd244908244936%_)
                                                     (let ((_%$%e244913244941%_
                                                            (##fast-call
                                                             gx#syntax-e
                                                             _%$%hd244908244936%_)))
                                                       (let ((_%$%hd244914244944%_
                                                              (##car _%$%e244913244941%_))
                                                             (_%$%tl244915244946%_
                                                              (##cdr _%$%e244913244941%_)))
                                                         (let ((_%id244949%_
                                                                _%$%hd244914244944%_))
                                                           (if (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl244915244946%_)
                                                               (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#stx-pair?
                            _%$%tl244909244938%_)
                           (let ((_%$%e244910244951%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl244909244938%_)))
                             (let ((_%$%hd244911244954%_
                                    (##car _%$%e244910244951%_))
                                   (_%$%tl244912244956%_
                                    (##cdr _%$%e244910244951%_)))
                               (let ((_%props244959%_ _%$%hd244911244954%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl244912244956%_)
                                     (let ((_%bind244961%_
                                            (##fast-call
                                             gx#resolve-identifier__0
                                             _%id244949%_)))
                                       (set! _%pending-types244702%_
                                             (gx#core-bind-head-properties!__0
                                              _%bind244961%_
                                              _%props244959%_
                                              _%pending-types244702%_))
                                       (_%K244848%_
                                        _%rest244849%_
                                        _%r244850%_))
                                     (_%$%E244903244921%_)))))
                           (_%$%E244903244921%_))
                       (_%$%E244903244921%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E244903244921%_))))
                                             (_%$%E244903244921%_))
                                         (_%$%E244903244921%_))))
                                 (_%$%E244903244921%_))))
                          (_%$%E244889244975%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244855244917%_)
                                 (let ((_%$%e244900244967%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244855244917%_)))
                                   (let ((_%$%hd244901244970%_
                                          (##car _%$%e244900244967%_))
                                         (_%$%tl244902244972%_
                                          (##cdr _%$%e244900244967%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244901244970%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244901244970%_
                                               '%#define-runtime))
                                         (_%K*244854%_
                                          (gx#core-expand-define-runtime%
                                           _%hd244847%_))
                                         (_%$%E244899244963%_))))
                                 (_%$%E244899244963%_))))
                          (_%$%E244885245011%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244855244917%_)
                                 (let ((_%$%e244890244979%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244855244917%_)))
                                   (let ((_%$%hd244891244982%_
                                          (##car _%$%e244890244979%_))
                                         (_%$%tl244892244984%_
                                          (##cdr _%$%e244890244979%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244891244982%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244891244982%_
                                               '%#define-runtime))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl244892244984%_)
                                             (let ((_%$%e244893244987%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl244892244984%_)))
                                               (let ((_%$%hd244894244990%_
                                                      (##car _%$%e244893244987%_))
                                                     (_%$%tl244895244992%_
                                                      (##cdr _%$%e244893244987%_)))
                                                 (let ((_%id244995%_
                                                        _%$%hd244894244990%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl244895244992%_)
                                                       (let ((_%$%e244896244997%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl244895244992%_)))
                                                         (let ((_%$%hd244897245000%_
                                                                (##car _%$%e244896244997%_))
                                                               (_%$%tl244898245002%_
                                                                (##cdr _%$%e244896244997%_)))
                                                           (let* ((_%eid245005%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd244897245000%_)
                          (_%props245007%_ _%$%tl244898245002%_))
                     (if (and (##fast-call gx#identifier? _%id244995%_)
                              (##fast-call gx#identifier? _%eid245005%_)
                              (##fast-call gx#stx-list? _%props245007%_)
                              (not (##fast-call gx#stx-null? _%props245007%_)))
                         (let ((_%head245009%_
                                (gx#core-expand-define-runtime%
                                 (##fast-call
                                  gx#core-cons
                                  '%#define-runtime
                                  (cons _%id244995%_
                                        (cons _%eid245005%_ '()))))))
                           (set! _%pending-types244702%_
                                 (gx#core-bind-head-properties!__%
                                  (##fast-call
                                   gx#resolve-identifier__0
                                   _%id244995%_)
                                  _%props245007%_
                                  _%pending-types244702%_
                                  '#t))
                           (_%K*244854%_ _%head245009%_))
                         (_%$%E244889244975%_)))))
               (_%$%E244889244975%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E244889244975%_))
                                         (_%$%E244889244975%_))))
                                 (_%$%E244889244975%_))))
                          (_%$%E244881245023%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244855244917%_)
                                 (let ((_%$%e244886245015%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244855244917%_)))
                                   (let ((_%$%hd244887245018%_
                                          (##car _%$%e244886245015%_))
                                         (_%$%tl244888245020%_
                                          (##cdr _%$%e244886245015%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244887245018%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244887245018%_
                                               '%#define-alias))
                                         (_%K*244854%_
                                          (gx#core-expand-define-alias%
                                           _%hd244847%_))
                                         (_%$%E244885245011%_))))
                                 (_%$%E244885245011%_))))
                          (_%$%E244871245035%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244855244917%_)
                                 (let ((_%$%e244882245027%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244855244917%_)))
                                   (let ((_%$%hd244883245030%_
                                          (##car _%$%e244882245027%_))
                                         (_%$%tl244884245032%_
                                          (##cdr _%$%e244882245027%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244883245030%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244883245030%_
                                               '%#define-syntax))
                                         (_%K*244854%_
                                          (gx#core-expand-define-syntax%
                                           _%hd244847%_))
                                         (_%$%E244881245023%_))))
                                 (_%$%E244881245023%_))))
                          (_%$%E244861245067%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244855244917%_)
                                 (let ((_%$%e244872245039%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244855244917%_)))
                                   (let ((_%$%hd244873245042%_
                                          (##car _%$%e244872245039%_))
                                         (_%$%tl244874245044%_
                                          (##cdr _%$%e244872245039%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244873245042%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244873245042%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl244874245044%_)
                                             (let ((_%$%e244875245047%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl244874245044%_)))
                                               (let ((_%$%hd244876245050%_
                                                      (##car _%$%e244875245047%_))
                                                     (_%$%tl244877245052%_
                                                      (##cdr _%$%e244875245047%_)))
                                                 (let ((_%hd-bind245055%_
                                                        _%$%hd244876245050%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl244877245052%_)
                                                       (let ((_%$%e244878245057%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl244877245052%_)))
                                                         (let ((_%$%hd244879245060%_
                                                                (##car _%$%e244878245057%_))
                                                               (_%$%tl244880245062%_
                                                                (##cdr _%$%e244878245057%_)))
                                                           (let ((_%expr245065%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd244879245060%_))
                     (if (##fast-call gx#stx-null? _%$%tl244880245062%_)
                         (if (gx#core-bind-values? _%hd-bind245055%_)
                             (begin
                               (gx#core-bind-values!__0 _%hd-bind245055%_)
                               (_%K*244854%_ _%hd244847%_))
                             (_%$%E244871245035%_))
                         (_%$%E244871245035%_)))))
               (_%$%E244871245035%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E244871245035%_))
                                         (_%$%E244871245035%_))))
                                 (_%$%E244871245035%_))))
                          (_%$%E244857245101%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244855244917%_)
                                 (let ((_%$%e244862245071%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244855244917%_)))
                                   (let ((_%$%hd244863245074%_
                                          (##car _%$%e244862245071%_))
                                         (_%$%tl244864245076%_
                                          (##cdr _%$%e244862245071%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244863245074%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244863245074%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl244864245076%_)
                                             (let ((_%$%e244865245079%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl244864245076%_)))
                                               (let ((_%$%hd244866245082%_
                                                      (##car _%$%e244865245079%_))
                                                     (_%$%tl244867245084%_
                                                      (##cdr _%$%e244865245079%_)))
                                                 (let ((_%hd-bind245087%_
                                                        _%$%hd244866245082%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl244867245084%_)
                                                       (let ((_%$%e244868245089%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl244867245084%_)))
                                                         (let ((_%$%hd244869245092%_
                                                                (##car _%$%e244868245089%_))
                                                               (_%$%tl244870245094%_
                                                                (##cdr _%$%e244868245089%_)))
                                                           (let* ((_%expr245097%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd244869245092%_)
                          (_%props245099%_ _%$%tl244870245094%_))
                     (if (and (gx#core-bind-values? _%hd-bind245087%_)
                              (##fast-call gx#stx-list? _%props245099%_)
                              (not (##fast-call gx#stx-null? _%props245099%_)))
                         (begin
                           (gx#core-bind-values!__0 _%hd-bind245087%_)
                           (_%K244848%_
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#bind-runtime-properties!
                                   (cons _%hd-bind245087%_
                                         (cons _%props245099%_ '())))
                                  _%rest244849%_)
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#define-values
                                   (cons _%hd-bind245087%_
                                         (cons _%expr245097%_ '())))
                                  _%r244850%_)))
                         (_%$%E244861245067%_)))))
               (_%$%E244861245067%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E244861245067%_))
                                         (_%$%E244861245067%_))))
                                 (_%$%E244861245067%_))))
                          (_%$%E244856245113%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244855244917%_)
                                 (let ((_%$%e244858245105%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244855244917%_)))
                                   (let ((_%$%hd244859245108%_
                                          (##car _%$%e244858245105%_))
                                         (_%$%tl244860245110%_
                                          (##cdr _%$%e244858245105%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244859245108%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244859245108%_
                                               '%#begin-syntax))
                                         (_%K*244854%_
                                          (gx#core-expand-begin-syntax%
                                           _%hd244847%_))
                                         (_%$%E244857245101%_))))
                                 (_%$%E244857245101%_)))))
                     (_%$%E244856245113%_))))
                (_%eval-body244706%_
                 (lambda (_%rbody244716%_)
                   (let _%lp244718%_ ((_%rest244720%_ _%rbody244716%_)
                                      (_%body244721%_ '())
                                      (_%ebody244722%_ '()))
                     (let* ((_%$%rest244723244731%_ _%rest244720%_)
                            (_%$%else244725244739%_
                             (lambda ()
                               (values _%body244721%_
                                       (##fast-call
                                        gx#eval-syntax*
                                        (##fast-call
                                         gx#core-quote-syntax__1
                                         (##fast-call
                                          gx#core-cons
                                          '%#begin
                                          _%ebody244722%_)
                                         (##fast-call
                                          gx#stx-source
                                          _%stx244700%_))))))
                            (_%$%K244727244835%_
                             (lambda (_%rest244742%_ _%hd244743%_)
                               (let* ((_%$%e244744244765%_ _%hd244743%_)
                                      (_%$%E244760244771%_
                                       (lambda ()
                                         (let ((_%expr244769%_
                                                (##fast-call
                                                 gx#core-expand-expression
                                                 _%hd244743%_)))
                                           (_%lp244718%_
                                            _%rest244742%_
                                            (cons _%expr244769%_
                                                  _%body244721%_)
                                            (cons _%expr244769%_
                                                  _%ebody244722%_)))))
                                      (_%$%E244756244785%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e244744244765%_)
                                             (let ((_%$%e244761244775%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e244744244765%_)))
                                               (let ((_%$%hd244762244778%_
                                                      (##car _%$%e244761244775%_))
                                                     (_%$%tl244763244780%_
                                                      (##cdr _%$%e244761244775%_)))
                                                 (let ((_%form244783%_
                                                        _%$%hd244762244778%_))
                                                   (if (##fast-call
                                                        gx#core-bound-identifier?__%
                                                        _%form244783%_
                                                        gx#special-form-binding?)
                                                       (_%lp244718%_
                                                        _%rest244742%_
                                                        (cons _%hd244743%_
                                                              _%body244721%_)
                                                        (cons _%hd244743%_
                                                              _%ebody244722%_))
                                                       (_%$%E244760244771%_)))))
                                             (_%$%E244760244771%_))))
                                      (_%$%E244746244797%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e244744244765%_)
                                             (let ((_%$%e244757244789%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e244744244765%_)))
                                               (let ((_%$%hd244758244792%_
                                                      (##car _%$%e244757244789%_))
                                                     (_%$%tl244759244794%_
                                                      (##cdr _%$%e244757244789%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd244758244792%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd244758244792%_
                                                           '%#begin-syntax))
                                                     (_%lp244718%_
                                                      _%rest244742%_
                                                      (cons _%hd244743%_
                                                            _%body244721%_)
                                                      _%ebody244722%_)
                                                     (_%$%E244756244785%_))))
                                             (_%$%E244756244785%_))))
                                      (_%$%E244745244831%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e244744244765%_)
                                             (let ((_%$%e244747244801%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e244744244765%_)))
                                               (let ((_%$%hd244748244804%_
                                                      (##car _%$%e244747244801%_))
                                                     (_%$%tl244749244806%_
                                                      (##cdr _%$%e244747244801%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd244748244804%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd244748244804%_
                                                           '%#define-values))
                                                     (if (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl244749244806%_)
                                                         (let ((_%$%e244750244809%_
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#syntax-e
                         _%$%tl244749244806%_)))
                   (let ((_%$%hd244751244812%_ (##car _%$%e244750244809%_))
                         (_%$%tl244752244814%_ (##cdr _%$%e244750244809%_)))
                     (let ((_%hd-bind244817%_ _%$%hd244751244812%_))
                       (if (##fast-call gx#stx-pair? _%$%tl244752244814%_)
                           (let ((_%$%e244753244819%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl244752244814%_)))
                             (let ((_%$%hd244754244822%_
                                    (##car _%$%e244753244819%_))
                                   (_%$%tl244755244824%_
                                    (##cdr _%$%e244753244819%_)))
                               (let ((_%expr244827%_ _%$%hd244754244822%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl244755244824%_)
                                     (let ((_%ehd244829%_
                                            (##fast-call
                                             gx#core-quote-syntax__1
                                             (cons (##fast-call
                                                    gx#core-quote-syntax__0
                                                    '%#define-values)
                                                   (cons (gx#core-quote-bind-values
                                                          _%hd-bind244817%_)
                                                         (cons (##fast-call
                                                                gx#core-expand-expression
                                                                _%expr244827%_)
                                                               '())))
                                             (##fast-call
                                              gx#stx-source
                                              _%hd244743%_))))
                                       (_%lp244718%_
                                        _%rest244742%_
                                        (cons _%ehd244829%_ _%body244721%_)
                                        (cons _%ehd244829%_ _%ebody244722%_)))
                                     (_%$%E244746244797%_)))))
                           (_%$%E244746244797%_)))))
                 (_%$%E244746244797%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E244746244797%_))))
                                             (_%$%E244746244797%_)))))
                                 (_%$%E244745244831%_)))))
                       (if (pair? _%$%rest244723244731%_)
                           (let ((_%$%hd244728244838%_
                                  (##car _%$%rest244723244731%_))
                                 (_%$%tl244729244840%_
                                  (##cdr _%$%rest244723244731%_)))
                             (let* ((_%hd244843%_ _%$%hd244728244838%_)
                                    (_%rest244845%_ _%$%tl244729244840%_))
                               (_%$%K244727244835%_
                                _%rest244845%_
                                _%hd244843%_)))
                           (_%$%else244725244739%_)))))))
        (##fast-call
         call-with-parameters__1
         (lambda ()
           (let ((_%rbody244711%_
                  (##fast-call
                   gx#core-expand-block__%
                   _%stx244700%_
                   _%expand-special244705%_
                   '#f
                   (lambda (_%expr244709%_)
                     (if (null? _%pending-types244702%_)
                         (##fast-call gx#core-expand-expression _%expr244709%_)
                         _%expr244709%_)))))
             (gx#core-bind-pending-types! _%pending-types244702%_)
             (let ((_g245150_ (_%eval-body244706%_ _%rbody244711%_)))
               (begin
                 #!void
                 (let ((_%expanded-body244713%_ (##values-ref _g245150_ 0))
                       (_%value244714%_ (##values-ref _g245150_ 1)))
                   (##fast-call
                    gx#core-quote-syntax__1
                    (if (##structure-instance-of?
                         (gx#current-expander-context)
                         'gx#module-context::t)
                        (##fast-call
                         gx#core-cons
                         '%#begin-syntax
                         _%expanded-body244713%_)
                        (cons (##fast-call gx#core-quote-syntax__0 '%#quote)
                              (cons _%value244714%_ '())))
                    (##fast-call gx#stx-source _%stx244700%_)))))))
         gx#current-expander-phi
         (fx+ (gx#current-expander-phi) '1)))))
  (define gx#core-expand-begin-foreign%
    (lambda (_%stx244670%_)
      (let* ((_%$%e244671244678%_ _%stx244670%_)
             (_%$%E244673244682%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e244671244678%_)))
             (_%$%E244672244696%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e244671244678%_)
                    (let ((_%$%e244674244686%_
                           (##fast-call gx#syntax-e _%$%e244671244678%_)))
                      (let ((_%$%hd244675244689%_ (##car _%$%e244674244686%_))
                            (_%$%tl244676244691%_ (##cdr _%$%e244674244686%_)))
                        (let ((_%body244694%_ _%$%tl244676244691%_))
                          (if (##fast-call gx#stx-list? _%body244694%_)
                              (##fast-call
                               gx#core-quote-syntax__1
                               (##fast-call
                                gx#core-cons
                                '%#begin-foreign
                                _%body244694%_)
                               (##fast-call gx#stx-source _%stx244670%_))
                              (_%$%E244673244682%_)))))
                    (_%$%E244673244682%_)))))
        (_%$%E244672244696%_))))
  (define gx#core-expand-begin-module%
    (lambda (_%stx244668%_)
      (gx#raise-syntax-error '#f '"Illegal expansion" _%stx244668%_)))
  (define gx#core-expand-begin-annotation%
    (lambda (_%stx244614%_)
      (let* ((_%$%e244615244628%_ _%stx244614%_)
             (_%$%E244617244632%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e244615244628%_)))
             (_%$%E244616244664%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e244615244628%_)
                    (let ((_%$%e244618244636%_
                           (##fast-call gx#syntax-e _%$%e244615244628%_)))
                      (let ((_%$%hd244619244639%_ (##car _%$%e244618244636%_))
                            (_%$%tl244620244641%_ (##cdr _%$%e244618244636%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl244620244641%_)
                            (let ((_%$%e244621244644%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl244620244641%_)))
                              (let ((_%$%hd244622244647%_
                                     (##car _%$%e244621244644%_))
                                    (_%$%tl244623244649%_
                                     (##cdr _%$%e244621244644%_)))
                                (let ((_%ann244652%_ _%$%hd244622244647%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl244623244649%_)
                                      (let ((_%$%e244624244654%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl244623244649%_)))
                                        (let ((_%$%hd244625244657%_
                                               (##car _%$%e244624244654%_))
                                              (_%$%tl244626244659%_
                                               (##cdr _%$%e244624244654%_)))
                                          (let ((_%expr244662%_
                                                 _%$%hd244625244657%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl244626244659%_)
                                                (##fast-call
                                                 gx#core-quote-syntax__1
                                                 (cons (##fast-call
                                                        gx#core-quote-syntax__0
                                                        '%#begin-annotation)
                                                       (cons _%ann244652%_
                                                             (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#core-expand-expression
                            _%expr244662%_)
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (##fast-call
                                                  gx#stx-source
                                                  _%stx244614%_))
                                                (_%$%E244617244632%_)))))
                                      (_%$%E244617244632%_)))))
                            (_%$%E244617244632%_))))
                    (_%$%E244617244632%_)))))
        (_%$%E244616244664%_))))
  (define gx#core-expand-local-block
    (lambda (_%stx244239%_ _%body244240%_)
      (letrec ((_%expand-special244242%_
                (lambda (_%hd244609%_ _%K244610%_ _%rest244611%_ _%r244612%_)
                  (_%K244610%_
                   '()
                   (cons (_%expand-internal244243%_
                          _%hd244609%_
                          _%rest244611%_)
                         _%r244612%_))))
               (_%expand-internal244243%_
                (lambda (_%hd244605%_ _%rest244606%_)
                  (##fast-call
                   call-with-parameters__1
                   (lambda ()
                     (_%wrap-internal244245%_
                      (##fast-call
                       gx#core-expand-block__1
                       (##fast-call
                        gx#stx-wrap-source
                        (cons '%#begin (cons _%hd244605%_ _%rest244606%_))
                        (##fast-call gx#stx-source _%stx244239%_))
                       _%expand-internal-special244244%_
                       '#f)))
                   gx#current-expander-context
                   (let ((__obj245134
                          (##structure
                           gx#local-context::t
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f)))
                     (##fast-call gx#local-context:::init!__0 __obj245134)
                     __obj245134))))
               (_%expand-internal-special244244%_
                (lambda (_%hd244401%_ _%K244402%_ _%rest244403%_ _%r244404%_)
                  (let* ((_%$%e244405244453%_ _%hd244401%_)
                         (_%$%E244448244457%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e244405244453%_)))
                         (_%$%E244435244469%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e244405244453%_)
                                (let ((_%$%e244449244461%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e244405244453%_)))
                                  (let ((_%$%hd244450244464%_
                                         (##car _%$%e244449244461%_))
                                        (_%$%tl244451244466%_
                                         (##cdr _%$%e244449244461%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd244450244464%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd244450244464%_
                                              '%#declare))
                                        (_%K244402%_
                                         _%rest244403%_
                                         (cons (gx#core-expand-declare%
                                                _%hd244401%_)
                                               _%r244404%_))
                                        (_%$%E244448244457%_))))
                                (_%$%E244448244457%_))))
                         (_%$%E244431244511%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e244405244453%_)
                                (let ((_%$%e244436244473%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e244405244453%_)))
                                  (let ((_%$%hd244437244476%_
                                         (##car _%$%e244436244473%_))
                                        (_%$%tl244438244478%_
                                         (##cdr _%$%e244436244473%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd244437244476%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd244437244476%_
                                              '%#bind-runtime-properties!))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl244438244478%_)
                                            (let ((_%$%e244439244481%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl244438244478%_)))
                                              (let ((_%$%hd244440244484%_
                                                     (##car _%$%e244439244481%_))
                                                    (_%$%tl244441244486%_
                                                     (##cdr _%$%e244439244481%_)))
                                                (if (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd244440244484%_)
                                                    (let ((_%$%e244445244489%_
                                                           (##fast-call
                                                            gx#syntax-e
                                                            _%$%hd244440244484%_)))
                                                      (let ((_%$%hd244446244492%_
                                                             (##car _%$%e244445244489%_))
                                                            (_%$%tl244447244494%_
                                                             (##cdr _%$%e244445244489%_)))
                                                        (let ((_%id244497%_
                                                               _%$%hd244446244492%_))
                                                          (if (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl244447244494%_)
                                                              (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#stx-pair?
                           _%$%tl244441244486%_)
                          (let ((_%$%e244442244499%_
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%tl244441244486%_)))
                            (let ((_%$%hd244443244502%_
                                   (##car _%$%e244442244499%_))
                                  (_%$%tl244444244504%_
                                   (##cdr _%$%e244442244499%_)))
                              (let ((_%props244507%_ _%$%hd244443244502%_))
                                (if (##fast-call
                                     gx#stx-null?
                                     _%$%tl244444244504%_)
                                    (let ((_%bind244509%_
                                           (##fast-call
                                            gx#resolve-identifier__0
                                            _%id244497%_)))
                                      (gx#core-bind-runtime-properties!__0
                                       _%bind244509%_
                                       _%props244507%_)
                                      (_%K244402%_ _%rest244403%_ _%r244404%_))
                                    (_%$%E244435244469%_)))))
                          (_%$%E244435244469%_))
                      (_%$%E244435244469%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E244435244469%_))))
                                            (_%$%E244435244469%_))
                                        (_%$%E244435244469%_))))
                                (_%$%E244435244469%_))))
                         (_%$%E244427244523%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e244405244453%_)
                                (let ((_%$%e244432244515%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e244405244453%_)))
                                  (let ((_%$%hd244433244518%_
                                         (##car _%$%e244432244515%_))
                                        (_%$%tl244434244520%_
                                         (##cdr _%$%e244432244515%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd244433244518%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd244433244518%_
                                              '%#define-alias))
                                        (begin
                                          (gx#core-expand-define-alias%
                                           _%hd244401%_)
                                          (_%K244402%_
                                           _%rest244403%_
                                           _%r244404%_))
                                        (_%$%E244431244511%_))))
                                (_%$%E244431244511%_))))
                         (_%$%E244417244535%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e244405244453%_)
                                (let ((_%$%e244428244527%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e244405244453%_)))
                                  (let ((_%$%hd244429244530%_
                                         (##car _%$%e244428244527%_))
                                        (_%$%tl244430244532%_
                                         (##cdr _%$%e244428244527%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd244429244530%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd244429244530%_
                                              '%#define-syntax))
                                        (begin
                                          (gx#core-expand-define-syntax%
                                           _%hd244401%_)
                                          (_%K244402%_
                                           _%rest244403%_
                                           _%r244404%_))
                                        (_%$%E244427244523%_))))
                                (_%$%E244427244523%_))))
                         (_%$%E244407244567%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e244405244453%_)
                                (let ((_%$%e244418244539%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e244405244453%_)))
                                  (let ((_%$%hd244419244542%_
                                         (##car _%$%e244418244539%_))
                                        (_%$%tl244420244544%_
                                         (##cdr _%$%e244418244539%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd244419244542%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd244419244542%_
                                              '%#define-values))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl244420244544%_)
                                            (let ((_%$%e244421244547%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl244420244544%_)))
                                              (let ((_%$%hd244422244550%_
                                                     (##car _%$%e244421244547%_))
                                                    (_%$%tl244423244552%_
                                                     (##cdr _%$%e244421244547%_)))
                                                (let ((_%hd-bind244555%_
                                                       _%$%hd244422244550%_))
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl244423244552%_)
                                                      (let ((_%$%e244424244557%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%tl244423244552%_)))
                                                        (let ((_%$%hd244425244560%_
                                                               (##car _%$%e244424244557%_))
                                                              (_%$%tl244426244562%_
                                                               (##cdr _%$%e244424244557%_)))
                                                          (let ((_%expr244565%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd244425244560%_))
                    (if (##fast-call gx#stx-null? _%$%tl244426244562%_)
                        (if (gx#core-bind-values? _%hd-bind244555%_)
                            (begin
                              (gx#core-bind-values!__0 _%hd-bind244555%_)
                              (_%K244402%_
                               _%rest244403%_
                               (cons _%hd244401%_ _%r244404%_)))
                            (_%$%E244417244535%_))
                        (_%$%E244417244535%_)))))
              (_%$%E244417244535%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E244417244535%_))
                                        (_%$%E244417244535%_))))
                                (_%$%E244417244535%_))))
                         (_%$%E244406244601%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e244405244453%_)
                                (let ((_%$%e244408244571%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e244405244453%_)))
                                  (let ((_%$%hd244409244574%_
                                         (##car _%$%e244408244571%_))
                                        (_%$%tl244410244576%_
                                         (##cdr _%$%e244408244571%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd244409244574%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd244409244574%_
                                              '%#define-values))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl244410244576%_)
                                            (let ((_%$%e244411244579%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl244410244576%_)))
                                              (let ((_%$%hd244412244582%_
                                                     (##car _%$%e244411244579%_))
                                                    (_%$%tl244413244584%_
                                                     (##cdr _%$%e244411244579%_)))
                                                (let ((_%hd-bind244587%_
                                                       _%$%hd244412244582%_))
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl244413244584%_)
                                                      (let ((_%$%e244414244589%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%tl244413244584%_)))
                                                        (let ((_%$%hd244415244592%_
                                                               (##car _%$%e244414244589%_))
                                                              (_%$%tl244416244594%_
                                                               (##cdr _%$%e244414244589%_)))
                                                          (let* ((_%expr244597%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd244415244592%_)
                         (_%props244599%_ _%$%tl244416244594%_))
                    (if (and (gx#core-bind-values? _%hd-bind244587%_)
                             (##fast-call gx#stx-list? _%props244599%_)
                             (not (##fast-call gx#stx-null? _%props244599%_)))
                        (begin
                          (gx#core-bind-values!__0 _%hd-bind244587%_)
                          (_%K244402%_
                           (cons (##fast-call
                                  gx#core-cons
                                  '%#bind-runtime-properties!
                                  (cons _%hd-bind244587%_
                                        (cons _%props244599%_ '())))
                                 _%rest244403%_)
                           (cons (##fast-call
                                  gx#core-cons
                                  '%#define-values
                                  (cons _%hd-bind244587%_
                                        (cons _%expr244597%_ '())))
                                 _%r244404%_)))
                        (_%$%E244407244567%_)))))
              (_%$%E244407244567%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E244407244567%_))
                                        (_%$%E244407244567%_))))
                                (_%$%E244407244567%_)))))
                    (_%$%E244406244601%_))))
               (_%wrap-internal244245%_
                (lambda (_%rbody244247%_)
                  (let _%lp244249%_ ((_%rest244251%_ _%rbody244247%_)
                                     (_%decls244252%_ '())
                                     (_%bind244253%_ '())
                                     (_%body244254%_ '()))
                    (let* ((_%$%e244255244262%_ _%rest244251%_)
                           (_%$%E244257244311%_
                            (lambda ()
                              (let* ((_%body244306%_
                                      (let* ((_%$%body244265244275%_
                                              _%body244254%_)
                                             (_%$%else244268244283%_
                                              (lambda ()
                                                (##fast-call
                                                 gx#core-quote-syntax__1
                                                 (##fast-call
                                                  gx#core-cons
                                                  '%#begin
                                                  _%body244254%_)
                                                 (##fast-call
                                                  gx#stx-source
                                                  _%stx244239%_)))))
                                        (let ((_%$%K244273244303%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; empty body"
                                                  _%stx244239%_)))
                                              (_%$%K244270244289%_
                                               (lambda (_%expr244287%_)
                                                 _%expr244287%_)))
                                          (let ((_%$%try-match244267244299%_
                                                 (lambda ()
                                                   (if (pair? _%$%body244265244275%_)
                                                       (let ((_%$%tl244272244294%_
                                                              (##cdr _%$%body244265244275%_))
                                                             (_%$%hd244271244292%_
                                                              (##car _%$%body244265244275%_)))
                                                         (if (null? _%$%tl244272244294%_)
                                                             (let ((_%expr244297%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd244271244292%_))
                       (_%$%K244270244289%_ _%expr244297%_))
                     (_%$%else244268244283%_)))
               (_%$%else244268244283%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (null? _%$%body244265244275%_)
                                                (_%$%K244273244303%_)
                                                (_%$%try-match244267244299%_))))))
                                     (_%body244308%_
                                      (if (null? _%bind244253%_)
                                          _%body244306%_
                                          (##fast-call
                                           gx#core-quote-syntax__1
                                           (cons (##fast-call
                                                  gx#core-quote-syntax__0
                                                  '%#letrec*-values)
                                                 (cons _%bind244253%_
                                                       (cons _%body244306%_
                                                             '())))
                                           (##fast-call
                                            gx#stx-source
                                            _%stx244239%_)))))
                                (if (null? _%decls244252%_)
                                    _%body244308%_
                                    (##fast-call
                                     gx#core-quote-syntax__1
                                     (cons (##fast-call
                                            gx#core-quote-syntax__0
                                            '%#begin-annotation)
                                           (cons _%decls244252%_
                                                 (cons _%body244308%_ '())))
                                     (##fast-call
                                      gx#stx-source
                                      _%stx244239%_))))))
                           (_%$%E244256244397%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%e244255244262%_)
                                  (let ((_%$%e244258244315%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%e244255244262%_)))
                                    (let ((_%$%hd244259244318%_
                                           (##car _%$%e244258244315%_))
                                          (_%$%tl244260244320%_
                                           (##cdr _%$%e244258244315%_)))
                                      (let* ((_%hd244323%_
                                              _%$%hd244259244318%_)
                                             (_%rest244325%_
                                              _%$%tl244260244320%_)
                                             (_%$%e244326244343%_ _%hd244323%_)
                                             (_%$%E244338244347%_
                                              (lambda ()
                                                (if (null? _%bind244253%_)
                                                    (_%lp244249%_
                                                     _%rest244325%_
                                                     _%decls244252%_
                                                     _%bind244253%_
                                                     (cons _%hd244323%_
                                                           _%body244254%_))
                                                    (_%lp244249%_
                                                     _%rest244325%_
                                                     _%decls244252%_
                                                     (cons (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%hd244323%_ '()))
                   _%bind244253%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%body244254%_))))
                                             (_%$%E244328244361%_
                                              (lambda ()
                                                (if (##fast-call
                                                     gx#stx-pair?
                                                     _%$%e244326244343%_)
                                                    (let ((_%$%e244339244351%_
                                                           (##fast-call
                                                            gx#syntax-e
                                                            _%$%e244326244343%_)))
                                                      (let ((_%$%hd244340244354%_
                                                             (##car _%$%e244339244351%_))
                                                            (_%$%tl244341244356%_
                                                             (##cdr _%$%e244339244351%_)))
                                                        (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#identifier?
                          _%$%hd244340244354%_)
                         (##fast-call
                          gx#core-identifier=?
                          _%$%hd244340244354%_
                          '%#declare))
                    (let ((_%xdecls244359%_ _%$%tl244341244356%_))
                      (_%lp244249%_
                       _%rest244325%_
                       (##fast-call
                        gx#stx-foldr
                        cons
                        _%decls244252%_
                        _%xdecls244359%_)
                       _%bind244253%_
                       _%body244254%_))
                    (_%$%E244338244347%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E244338244347%_))))
                                             (_%$%E244327244393%_
                                              (lambda ()
                                                (if (##fast-call
                                                     gx#stx-pair?
                                                     _%$%e244326244343%_)
                                                    (let ((_%$%e244329244365%_
                                                           (##fast-call
                                                            gx#syntax-e
                                                            _%$%e244326244343%_)))
                                                      (let ((_%$%hd244330244368%_
                                                             (##car _%$%e244329244365%_))
                                                            (_%$%tl244331244370%_
                                                             (##cdr _%$%e244329244365%_)))
                                                        (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#identifier?
                          _%$%hd244330244368%_)
                         (##fast-call
                          gx#core-identifier=?
                          _%$%hd244330244368%_
                          '%#define-values))
                    (if (##fast-call gx#stx-pair? _%$%tl244331244370%_)
                        (let ((_%$%e244332244373%_
                               (##fast-call gx#syntax-e _%$%tl244331244370%_)))
                          (let ((_%$%hd244333244376%_
                                 (##car _%$%e244332244373%_))
                                (_%$%tl244334244378%_
                                 (##cdr _%$%e244332244373%_)))
                            (let ((_%hd-bind244381%_ _%$%hd244333244376%_))
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl244334244378%_)
                                  (let ((_%$%e244335244383%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl244334244378%_)))
                                    (let ((_%$%hd244336244386%_
                                           (##car _%$%e244335244383%_))
                                          (_%$%tl244337244388%_
                                           (##cdr _%$%e244335244383%_)))
                                      (let ((_%expr244391%_
                                             _%$%hd244336244386%_))
                                        (if (##fast-call
                                             gx#stx-null?
                                             _%$%tl244337244388%_)
                                            (_%lp244249%_
                                             _%rest244325%_
                                             _%decls244252%_
                                             (cons (cons (gx#core-quote-bind-values
                                                          _%hd-bind244381%_)
                                                         (cons (##fast-call
                                                                gx#core-expand-expression
                                                                _%expr244391%_)
                                                               '()))
                                                   _%bind244253%_)
                                             _%body244254%_)
                                            (_%$%E244328244361%_)))))
                                  (_%$%E244328244361%_)))))
                        (_%$%E244328244361%_))
                    (_%$%E244328244361%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E244328244361%_)))))
                                        (_%$%E244327244393%_))))
                                  (_%$%E244257244311%_)))))
                      (_%$%E244256244397%_))))))
        (##fast-call
         gx#core-expand-block*
         (##fast-call
          gx#stx-wrap-source
          (cons '%#begin _%body244240%_)
          (##fast-call gx#stx-source _%stx244239%_))
         _%expand-special244242%_))))
  (define gx#core-expand-declare%
    (lambda (_%stx244177%_)
      (let* ((_%$%e244178244185%_ _%stx244177%_)
             (_%$%E244180244189%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e244178244185%_)))
             (_%$%E244179244235%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e244178244185%_)
                    (let ((_%$%e244181244193%_
                           (##fast-call gx#syntax-e _%$%e244178244185%_)))
                      (let ((_%$%hd244182244196%_ (##car _%$%e244181244193%_))
                            (_%$%tl244183244198%_ (##cdr _%$%e244181244193%_)))
                        (let ((_%body244201%_ _%$%tl244183244198%_))
                          (if (##fast-call gx#stx-list? _%body244201%_)
                              (##fast-call
                               gx#core-quote-syntax__1
                               (##fast-call
                                gx#core-cons
                                '%#declare
                                (##fast-call
                                 gx#stx-map1
                                 (lambda (_%decl244203%_)
                                   (let* ((_%$%e244204244211%_ _%decl244203%_)
                                          (_%$%E244206244215%_
                                           (lambda ()
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid syntax-case clause"
                                              _%$%e244204244211%_)))
                                          (_%$%E244205244231%_
                                           (lambda ()
                                             (if (##fast-call
                                                  gx#stx-pair?
                                                  _%$%e244204244211%_)
                                                 (let ((_%$%e244207244219%_
                                                        (##fast-call
                                                         gx#syntax-e
                                                         _%$%e244204244211%_)))
                                                   (let ((_%$%hd244208244222%_
                                                          (##car _%$%e244207244219%_))
                                                         (_%$%tl244209244224%_
                                                          (##cdr _%$%e244207244219%_)))
                                                     (let* ((_%head244227%_
                                                             _%$%hd244208244222%_)
                                                            (_%args244229%_
                                                             _%$%tl244209244224%_))
                                                       (if (##fast-call
                                                            gx#stx-list?
                                                            _%args244229%_)
                                                           (##fast-call
                                                            gx#stx-map1
                                                            gx#core-quote-syntax
                                                            _%decl244203%_)
                                                           (_%$%E244206244215%_)))))
                                                 (_%$%E244206244215%_)))))
                                     (_%$%E244205244231%_)))
                                 _%body244201%_))
                               (##fast-call gx#stx-source _%stx244177%_))
                              (_%$%E244180244189%_)))))
                    (_%$%E244180244189%_)))))
        (_%$%E244179244235%_))))
  (define gx#core-expand-extern%
    (lambda (_%stx244081%_)
      (let* ((_%$%e244082244089%_ _%stx244081%_)
             (_%$%E244084244093%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e244082244089%_)))
             (_%$%E244083244173%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e244082244089%_)
                    (let ((_%$%e244085244097%_
                           (##fast-call gx#syntax-e _%$%e244082244089%_)))
                      (let ((_%$%hd244086244100%_ (##car _%$%e244085244097%_))
                            (_%$%tl244087244102%_ (##cdr _%$%e244085244097%_)))
                        (let ((_%body244105%_ _%$%tl244087244102%_))
                          (let _%lp244107%_ ((_%rest244109%_ _%body244105%_)
                                             (_%r244110%_ '()))
                            (let* ((_%$%e244111244125%_ _%rest244109%_)
                                   (_%$%E244123244129%_
                                    (lambda ()
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; %#extern expects list of (internal external) identifier lists"
                                       _%stx244081%_)))
                                   (_%$%E244113244133%_
                                    (lambda ()
                                      (if (##fast-call
                                           gx#stx-null?
                                           _%$%e244111244125%_)
                                          (##fast-call
                                           gx#core-quote-syntax__1
                                           (##fast-call
                                            gx#core-cons
                                            '%#extern
                                            (reverse _%r244110%_))
                                           (##fast-call
                                            gx#stx-source
                                            _%stx244081%_))
                                          (_%$%E244123244129%_))))
                                   (_%$%E244112244169%_
                                    (lambda ()
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%e244111244125%_)
                                          (let ((_%$%e244114244137%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%e244111244125%_)))
                                            (let ((_%$%hd244115244140%_
                                                   (##car _%$%e244114244137%_))
                                                  (_%$%tl244116244142%_
                                                   (##cdr _%$%e244114244137%_)))
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd244115244140%_)
                                                  (let ((_%$%e244117244145%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%hd244115244140%_)))
                                                    (let ((_%$%hd244118244148%_
                                                           (##car _%$%e244117244145%_))
                                                          (_%$%tl244119244150%_
                                                           (##cdr _%$%e244117244145%_)))
                                                      (let ((_%id244153%_
                                                             _%$%hd244118244148%_))
                                                        (if (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl244119244150%_)
                                                            (let ((_%$%e244120244155%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#syntax-e _%$%tl244119244150%_)))
                      (let ((_%$%hd244121244158%_ (##car _%$%e244120244155%_))
                            (_%$%tl244122244160%_ (##cdr _%$%e244120244155%_)))
                        (let ((_%eid244163%_ _%$%hd244121244158%_))
                          (if (##fast-call gx#stx-null? _%$%tl244122244160%_)
                              (let ((_%rest244165%_ _%$%tl244116244142%_))
                                (if (and (##fast-call
                                          gx#identifier?
                                          _%id244153%_)
                                         (##fast-call
                                          gx#identifier?
                                          _%eid244163%_))
                                    (let ((_%eid244167%_
                                           (##fast-call
                                            gx#stx-e
                                            _%eid244163%_)))
                                      (gx#core-bind-extern!__0
                                       _%id244153%_
                                       _%eid244167%_)
                                      (_%lp244107%_
                                       _%rest244165%_
                                       (cons (cons (##fast-call
                                                    gx#core-quote-syntax__0
                                                    _%id244153%_)
                                                   (cons _%eid244167%_ '()))
                                             _%r244110%_)))
                                    (_%$%E244113244133%_)))
                              (_%$%E244113244133%_)))))
                    (_%$%E244113244133%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E244113244133%_))))
                                          (_%$%E244113244133%_)))))
                              (_%$%E244112244169%_))))))
                    (_%$%E244084244093%_)))))
        (_%$%E244083244173%_))))
  (define gx#core-expand-define-values%
    (lambda (_%stx243983%_)
      (let* ((_%$%e243984244007%_ _%stx243983%_)
             (_%$%E243996244011%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243984244007%_)))
             (_%$%E243986244043%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243984244007%_)
                    (let ((_%$%e243997244015%_
                           (##fast-call gx#syntax-e _%$%e243984244007%_)))
                      (let ((_%$%hd243998244018%_ (##car _%$%e243997244015%_))
                            (_%$%tl243999244020%_ (##cdr _%$%e243997244015%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243999244020%_)
                            (let ((_%$%e244000244023%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243999244020%_)))
                              (let ((_%$%hd244001244026%_
                                     (##car _%$%e244000244023%_))
                                    (_%$%tl244002244028%_
                                     (##cdr _%$%e244000244023%_)))
                                (let ((_%hd244031%_ _%$%hd244001244026%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl244002244028%_)
                                      (let ((_%$%e244003244033%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl244002244028%_)))
                                        (let ((_%$%hd244004244036%_
                                               (##car _%$%e244003244033%_))
                                              (_%$%tl244005244038%_
                                               (##cdr _%$%e244003244033%_)))
                                          (let ((_%expr244041%_
                                                 _%$%hd244004244036%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl244005244038%_)
                                                (if (gx#core-bind-values?
                                                     _%hd244031%_)
                                                    (begin
                                                      (gx#core-bind-values!__0
                                                       _%hd244031%_)
                                                      (##fast-call
                                                       gx#core-quote-syntax__1
                                                       (cons (##fast-call
                                                              gx#core-quote-syntax__0
                                                              '%#define-values)
                                                             (cons (gx#core-quote-bind-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%hd244031%_)
                           (cons (##fast-call
                                  gx#core-expand-expression
                                  _%expr244041%_)
                                 '())))
               (##fast-call gx#stx-source _%stx243983%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E243996244011%_))
                                                (_%$%E243996244011%_)))))
                                      (_%$%E243996244011%_)))))
                            (_%$%E243996244011%_))))
                    (_%$%E243996244011%_))))
             (_%$%E243985244077%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243984244007%_)
                    (let ((_%$%e243987244047%_
                           (##fast-call gx#syntax-e _%$%e243984244007%_)))
                      (let ((_%$%hd243988244050%_ (##car _%$%e243987244047%_))
                            (_%$%tl243989244052%_ (##cdr _%$%e243987244047%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243989244052%_)
                            (let ((_%$%e243990244055%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243989244052%_)))
                              (let ((_%$%hd243991244058%_
                                     (##car _%$%e243990244055%_))
                                    (_%$%tl243992244060%_
                                     (##cdr _%$%e243990244055%_)))
                                (let ((_%hd244063%_ _%$%hd243991244058%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl243992244060%_)
                                      (let ((_%$%e243993244065%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl243992244060%_)))
                                        (let ((_%$%hd243994244068%_
                                               (##car _%$%e243993244065%_))
                                              (_%$%tl243995244070%_
                                               (##cdr _%$%e243993244065%_)))
                                          (let* ((_%expr244073%_
                                                  _%$%hd243994244068%_)
                                                 (_%props244075%_
                                                  _%$%tl243995244070%_))
                                            (if (and (##fast-call
                                                      gx#stx-list?
                                                      _%props244075%_)
                                                     (not (##fast-call
                                                           gx#stx-null?
                                                           _%props244075%_)))
                                                (##fast-call
                                                 gx#core-cons
                                                 '%#begin
                                                 (cons (##fast-call
                                                        gx#core-cons
                                                        '%#define-values
                                                        (cons _%hd244063%_
                                                              (cons _%expr244073%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
               (cons (##fast-call
                      gx#core-cons
                      '%#bind-runtime-properties!
                      (cons _%hd244063%_ (cons _%props244075%_ '())))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E243986244043%_)))))
                                      (_%$%E243986244043%_)))))
                            (_%$%E243986244043%_))))
                    (_%$%E243986244043%_)))))
        (_%$%E243985244077%_))))
  (define gx#core-expand-define-runtime%
    (lambda (_%stx243922%_)
      (let* ((_%$%e243923243936%_ _%stx243922%_)
             (_%$%E243925243940%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243923243936%_)))
             (_%$%E243924243979%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243923243936%_)
                    (let ((_%$%e243926243944%_
                           (##fast-call gx#syntax-e _%$%e243923243936%_)))
                      (let ((_%$%hd243927243947%_ (##car _%$%e243926243944%_))
                            (_%$%tl243928243949%_ (##cdr _%$%e243926243944%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243928243949%_)
                            (let ((_%$%e243929243952%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243928243949%_)))
                              (let ((_%$%hd243930243955%_
                                     (##car _%$%e243929243952%_))
                                    (_%$%tl243931243957%_
                                     (##cdr _%$%e243929243952%_)))
                                (let ((_%id243960%_ _%$%hd243930243955%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl243931243957%_)
                                      (let ((_%$%e243932243962%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl243931243957%_)))
                                        (let ((_%$%hd243933243965%_
                                               (##car _%$%e243932243962%_))
                                              (_%$%tl243934243967%_
                                               (##cdr _%$%e243932243962%_)))
                                          (let* ((_%binding-id243970%_
                                                  _%$%hd243933243965%_)
                                                 (_%props243972%_
                                                  _%$%tl243934243967%_))
                                            (if (and (##fast-call
                                                      gx#identifier?
                                                      _%id243960%_)
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%binding-id243970%_)
                                                     (##fast-call
                                                      gx#stx-list?
                                                      _%props243972%_))
                                                (let* ((_%eid243974%_
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%binding-id243970%_))
                                                       (_%bind243976%_
                                                        (gx#core-bind-runtime-reference!__0
                                                         _%id243960%_
                                                         _%eid243974%_)))
                                                  (gx#core-bind-runtime-properties!__%
                                                   _%bind243976%_
                                                   _%props243972%_
                                                   '#t)
                                                  (##fast-call
                                                   gx#core-quote-syntax__0
                                                   (cons (##fast-call
                                                          gx#core-quote-syntax__0
                                                          '%#define-runtime)
                                                         (cons (##fast-call
                                                                gx#core-quote-syntax__0
                                                                _%id243960%_)
                                                               (cons _%eid243974%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E243925243940%_)))))
                                      (_%$%E243925243940%_)))))
                            (_%$%E243925243940%_))))
                    (_%$%E243925243940%_)))))
        (_%$%E243924243979%_))))
  (define gx#core-expand-bind-runtime-properties%
    (lambda (_%stx243855%_)
      (let* ((_%$%e243856243872%_ _%stx243855%_)
             (_%$%E243858243876%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243856243872%_)))
             (_%$%E243857243918%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243856243872%_)
                    (let ((_%$%e243859243880%_
                           (##fast-call gx#syntax-e _%$%e243856243872%_)))
                      (let ((_%$%hd243860243883%_ (##car _%$%e243859243880%_))
                            (_%$%tl243861243885%_ (##cdr _%$%e243859243880%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243861243885%_)
                            (let ((_%$%e243862243888%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243861243885%_)))
                              (let ((_%$%hd243863243891%_
                                     (##car _%$%e243862243888%_))
                                    (_%$%tl243864243893%_
                                     (##cdr _%$%e243862243888%_)))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%hd243863243891%_)
                                    (let ((_%$%e243868243896%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%hd243863243891%_)))
                                      (let ((_%$%hd243869243899%_
                                             (##car _%$%e243868243896%_))
                                            (_%$%tl243870243901%_
                                             (##cdr _%$%e243868243896%_)))
                                        (let ((_%id243904%_
                                               _%$%hd243869243899%_))
                                          (if (##fast-call
                                               gx#stx-null?
                                               _%$%tl243870243901%_)
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl243864243893%_)
                                                  (let ((_%$%e243865243906%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%tl243864243893%_)))
                                                    (let ((_%$%hd243866243909%_
                                                           (##car _%$%e243865243906%_))
                                                          (_%$%tl243867243911%_
                                                           (##cdr _%$%e243865243906%_)))
                                                      (let ((_%props243914%_
                                                             _%$%hd243866243909%_))
                                                        (if (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl243867243911%_)
                                                            (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              gx#identifier?
                              _%id243904%_)
                             (##fast-call gx#stx-list? _%props243914%_))
                        (let ((_%bind243916%_
                               (##fast-call
                                gx#resolve-identifier__0
                                _%id243904%_)))
                          (if (##structure-instance-of?
                               _%bind243916%_
                               'gx#runtime-binding::t)
                              '#!void
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; expected runtime binding"
                               _%stx243855%_
                               _%id243904%_
                               _%bind243916%_))
                          (gx#core-bind-runtime-properties!__0
                           _%bind243916%_
                           _%props243914%_)
                          (##fast-call gx#core-cons '%#begin '()))
                        (_%$%E243858243876%_))
                    (_%$%E243858243876%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E243858243876%_))
                                              (_%$%E243858243876%_)))))
                                    (_%$%E243858243876%_))))
                            (_%$%E243858243876%_))))
                    (_%$%E243858243876%_)))))
        (_%$%E243857243918%_))))
  (define gx#core-bind-head-properties!__%
    (lambda (_%bind243749%_
             _%props243750%_
             _%pending243751%_
             _%interface?243752%_)
      (let _%loop243754%_ ((_%rest243756%_ _%props243750%_)
                           (_%other243757%_ '())
                           (_%pending243758%_ _%pending243751%_))
        (let* ((_%$%e243759243777%_ _%rest243756%_)
               (_%$%E243775243781%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e243759243777%_)))
               (_%$%E243768243785%_
                (lambda ()
                  (if (##fast-call gx#stx-null? _%$%e243759243777%_)
                      (begin
                        (if (null? _%other243757%_)
                            '#!void
                            (gx#core-bind-runtime-properties!__%
                             _%bind243749%_
                             (reverse! _%other243757%_)
                             _%interface?243752%_))
                        _%pending243758%_)
                      (_%$%E243775243781%_))))
               (_%$%E243761243811%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e243759243777%_)
                      (let ((_%$%e243769243789%_
                             (##fast-call gx#syntax-e _%$%e243759243777%_)))
                        (let ((_%$%hd243770243792%_
                               (##car _%$%e243769243789%_))
                              (_%$%tl243771243794%_
                               (##cdr _%$%e243769243789%_)))
                          (let ((_%key243797%_ _%$%hd243770243792%_))
                            (if (##fast-call gx#stx-pair? _%$%tl243771243794%_)
                                (let ((_%$%e243772243799%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl243771243794%_)))
                                  (let ((_%$%hd243773243802%_
                                         (##car _%$%e243772243799%_))
                                        (_%$%tl243774243804%_
                                         (##cdr _%$%e243772243799%_)))
                                    (let* ((_%expr243807%_
                                            _%$%hd243773243802%_)
                                           (_%tail243809%_
                                            _%$%tl243774243804%_))
                                      (_%loop243754%_
                                       _%tail243809%_
                                       (cons _%expr243807%_
                                             (cons _%key243797%_
                                                   _%other243757%_))
                                       _%pending243758%_))))
                                (_%$%E243768243785%_)))))
                      (_%$%E243768243785%_))))
               (_%$%E243760243837%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e243759243777%_)
                      (let ((_%$%e243762243815%_
                             (##fast-call gx#syntax-e _%$%e243759243777%_)))
                        (let ((_%$%hd243763243818%_
                               (##car _%$%e243762243815%_))
                              (_%$%tl243764243820%_
                               (##cdr _%$%e243762243815%_)))
                          (let ((_%key243823%_ _%$%hd243763243818%_))
                            (if (##fast-call gx#stx-pair? _%$%tl243764243820%_)
                                (let ((_%$%e243765243825%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl243764243820%_)))
                                  (let ((_%$%hd243766243828%_
                                         (##car _%$%e243765243825%_))
                                        (_%$%tl243767243830%_
                                         (##cdr _%$%e243765243825%_)))
                                    (let* ((_%expr243833%_
                                            _%$%hd243766243828%_)
                                           (_%tail243835%_
                                            _%$%tl243767243830%_))
                                      (if (memq (##fast-call
                                                 gx#stx-e
                                                 _%key243823%_)
                                                '(type:
                                                  constructor-result:
                                                  inferred-type:))
                                          (_%loop243754%_
                                           _%tail243835%_
                                           _%other243757%_
                                           (cons (cons _%bind243749%_
                                                       (cons _%key243823%_
                                                             (cons _%expr243833%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%pending243758%_))
                                          (_%$%E243761243811%_)))))
                                (_%$%E243761243811%_)))))
                      (_%$%E243761243811%_)))))
          (_%$%E243760243837%_)))))
  (define gx#core-bind-head-properties!__0
    (lambda (_%bind243844%_ _%props243845%_ _%pending243846%_)
      (let ((_%interface?243848%_ '#f))
        (gx#core-bind-head-properties!__%
         _%bind243844%_
         _%props243845%_
         _%pending243846%_
         _%interface?243848%_))))
  (define gx#core-bind-head-properties!
    (lambda (_g245151_
             _g245152_
             _g245153_
             #!optional
             (_g245154_ '#!missing-argument))
      (cond ((##eq? _g245154_ '#!missing-argument)
             (gx#core-bind-head-properties!__0 _g245151_ _g245152_ _g245153_))
            (else
             (gx#core-bind-head-properties!__%
              _g245151_
              _g245152_
              _g245153_
              _g245154_)))))
  (define gx#core-bind-pending-types!
    (lambda (_%pending243740%_)
      (let ((_%entries243742%_ (reverse! _%pending243740%_)))
        (for-each
         (lambda (_%entry243744%_)
           (if (##fast-call gx#stx-eq? (cadr _%entry243744%_) 'inferred-type:)
               '#!void
               (gx#core-bind-runtime-properties!__0
                (car _%entry243744%_)
                (cdr _%entry243744%_))))
         _%entries243742%_)
        (for-each
         (lambda (_%entry243746%_)
           (if (##fast-call gx#stx-eq? (cadr _%entry243746%_) 'inferred-type:)
               (gx#core-bind-runtime-properties!__0
                (car _%entry243746%_)
                (cdr _%entry243746%_))
               '#!void))
         _%entries243742%_))))
  (define gx#core-bind-runtime-properties!__%
    (lambda (_%bind243657%_ _%props243658%_ _%interface?243659%_)
      (letrec ((_%eval-prop243661%_
                (lambda (_%prop243726%_)
                  (##fast-call gx#eval-expression+1 _%prop243726%_))))
        (let _%loop243663%_ ((_%rest243665%_ _%props243658%_)
                             (_%props243666%_ '()))
          (let* ((_%$%e243667243678%_ _%rest243665%_)
                 (_%$%E243676243682%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid syntax-case clause"
                     _%$%e243667243678%_)))
                 (_%$%E243669243689%_
                  (lambda ()
                    (if (##fast-call gx#stx-null? _%$%e243667243678%_)
                        (if (null? _%props243666%_)
                            '#!void
                            (##structure-set!
                             _%bind243657%_
                             (##fast-call
                              foldl__0
                              cons
                              (let ((_%$e243686%_
                                     (##structure-ref
                                      _%bind243657%_
                                      '4
                                      gx#binding::t
                                      '#f)))
                                (if _%$e243686%_ _%$e243686%_ '()))
                              _%props243666%_)
                             '4
                             gx#binding::t
                             '#f))
                        (_%$%E243676243682%_))))
                 (_%$%E243668243722%_
                  (lambda ()
                    (if (##fast-call gx#stx-pair? _%$%e243667243678%_)
                        (let ((_%$%e243670243693%_
                               (##fast-call gx#syntax-e _%$%e243667243678%_)))
                          (let ((_%$%hd243671243696%_
                                 (##car _%$%e243670243693%_))
                                (_%$%tl243672243698%_
                                 (##cdr _%$%e243670243693%_)))
                            (let ((_%key243701%_ _%$%hd243671243696%_))
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl243672243698%_)
                                  (let ((_%$%e243673243703%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl243672243698%_)))
                                    (let ((_%$%hd243674243706%_
                                           (##car _%$%e243673243703%_))
                                          (_%$%tl243675243708%_
                                           (##cdr _%$%e243673243703%_)))
                                      (let* ((_%prop243711%_
                                              _%$%hd243674243706%_)
                                             (_%rest243713%_
                                              _%$%tl243675243708%_))
                                        (if (##fast-call
                                             gx#stx-keyword?
                                             _%key243701%_)
                                            (let* ((_%key243715%_
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%key243701%_))
                                                   (_%$e243717%_
                                                    _%key243715%_))
                                              (if (eq? 'mutable: _%$e243717%_)
                                                  (begin
                                                    (if (and _%interface?243659%_
                                                             (##structure-instance-of?
                                                              _%bind243657%_
                                                              'gx#module-binding::t)
                                                             (eq? (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#stx-e
                           _%prop243711%_)
                          '#t))
                '#!void
                (gx#raise-syntax-error
                 '#f
                 '"Mutability is established by set! in the defining module"
                 _%rest243713%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##unchecked-structure-set!
                                                     _%bind243657%_
                                                     '#t
                                                     '7
                                                     '#f
                                                     '#f)
                                                    (_%loop243663%_
                                                     _%rest243713%_
                                                     _%props243666%_))
                                                  (if (eq? 'macro:
                                                           _%$e243717%_)
                                                      (begin
                                                        (##structure-set!
                                                         _%bind243657%_
                                                         (if (##fast-call
                                                              gx#identifier?
                                                              _%prop243711%_)
                                                             (##fast-call
                                                              gx#core-quote-syntax__0
                                                              _%prop243711%_)
                                                             (##fast-call
                                                              gx#eval-expression+1
                                                              _%prop243711%_))
                                                         '6
                                                         gx#runtime-binding::t
                                                         '#f)
                                                        (_%loop243663%_
                                                         _%rest243713%_
                                                         _%props243666%_))
                                                      (if (eq? 'inferred-type:
                                                               _%$e243717%_)
                                                          (let ((_%type243720%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#eval-expression+1 _%prop243711%_)))
                    (_%loop243663%_
                     _%rest243713%_
                     (if _%type243720%_
                         (cons _%type243720%_
                               (cons _%key243715%_ _%props243666%_))
                         _%props243666%_)))
                  (if (eq? 'type: _%$e243717%_)
                      (begin
                        (##structure-set!
                         _%bind243657%_
                         (##fast-call gx#eval-expression+1 _%prop243711%_)
                         '5
                         gx#runtime-binding::t
                         '#f)
                        (_%loop243663%_ _%rest243713%_ _%props243666%_))
                      (_%loop243663%_
                       _%rest243713%_
                       (cons (##fast-call gx#eval-expression+1 _%prop243711%_)
                             (cons _%key243715%_ _%props243666%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E243669243689%_)))))
                                  (_%$%E243669243689%_)))))
                        (_%$%E243669243689%_)))))
            (_%$%E243668243722%_))))))
  (define gx#core-bind-runtime-properties!__0
    (lambda (_%bind243731%_ _%props243732%_)
      (let ((_%interface?243734%_ '#f))
        (gx#core-bind-runtime-properties!__%
         _%bind243731%_
         _%props243732%_
         _%interface?243734%_))))
  (define gx#core-bind-runtime-properties!
    (lambda (_g245155_ _g245156_ #!optional (_g245157_ '#!missing-argument))
      (cond ((##eq? _g245157_ '#!missing-argument)
             (gx#core-bind-runtime-properties!__0 _g245155_ _g245156_))
            (else
             (gx#core-bind-runtime-properties!__%
              _g245155_
              _g245156_
              _g245157_)))))
  (define gx#core-expand-define-syntax%
    (lambda (_%stx243599%_)
      (let* ((_%$%e243600243613%_ _%stx243599%_)
             (_%$%E243602243617%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243600243613%_)))
             (_%$%E243601243652%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243600243613%_)
                    (let ((_%$%e243603243621%_
                           (##fast-call gx#syntax-e _%$%e243600243613%_)))
                      (let ((_%$%hd243604243624%_ (##car _%$%e243603243621%_))
                            (_%$%tl243605243626%_ (##cdr _%$%e243603243621%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243605243626%_)
                            (let ((_%$%e243606243629%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243605243626%_)))
                              (let ((_%$%hd243607243632%_
                                     (##car _%$%e243606243629%_))
                                    (_%$%tl243608243634%_
                                     (##cdr _%$%e243606243629%_)))
                                (let ((_%id243637%_ _%$%hd243607243632%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl243608243634%_)
                                      (let ((_%$%e243609243639%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl243608243634%_)))
                                        (let ((_%$%hd243610243642%_
                                               (##car _%$%e243609243639%_))
                                              (_%$%tl243611243644%_
                                               (##cdr _%$%e243609243639%_)))
                                          (let ((_%expr243647%_
                                                 _%$%hd243610243642%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl243611243644%_)
                                                (if (##fast-call
                                                     gx#identifier?
                                                     _%id243637%_)
                                                    (let ((_g245158_
                                                           (##fast-call
                                                            gx#core-expand-expression+1
                                                            _%expr243647%_)))
                                                      (begin
                                                        #!void
                                                        (let ((_%e-stx243649%_
                                                               (##values-ref
                                                                _g245158_
                                                                0))
                                                              (_%e243650%_
                                                               (##values-ref
                                                                _g245158_
                                                                1)))
                                                          (begin
                                                            (gx#core-bind-syntax!__0
                                                             _%id243637%_
                                                             _%e243650%_)
                                                            (##fast-call
                                                             gx#core-quote-syntax__1
                                                             (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#core-quote-syntax__0
                            '%#define-syntax)
                           (cons (##fast-call
                                  gx#core-quote-syntax__0
                                  _%id243637%_)
                                 (cons _%e-stx243649%_ '())))
                     (##fast-call gx#stx-source _%stx243599%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E243602243617%_))
                                                (_%$%E243602243617%_)))))
                                      (_%$%E243602243617%_)))))
                            (_%$%E243602243617%_))))
                    (_%$%E243602243617%_)))))
        (_%$%E243601243652%_))))
  (define gx#core-expand-define-alias%
    (lambda (_%stx243543%_)
      (let* ((_%$%e243544243557%_ _%stx243543%_)
             (_%$%E243546243561%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243544243557%_)))
             (_%$%E243545243595%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243544243557%_)
                    (let ((_%$%e243547243565%_
                           (##fast-call gx#syntax-e _%$%e243544243557%_)))
                      (let ((_%$%hd243548243568%_ (##car _%$%e243547243565%_))
                            (_%$%tl243549243570%_ (##cdr _%$%e243547243565%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243549243570%_)
                            (let ((_%$%e243550243573%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243549243570%_)))
                              (let ((_%$%hd243551243576%_
                                     (##car _%$%e243550243573%_))
                                    (_%$%tl243552243578%_
                                     (##cdr _%$%e243550243573%_)))
                                (let ((_%id243581%_ _%$%hd243551243576%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl243552243578%_)
                                      (let ((_%$%e243553243583%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl243552243578%_)))
                                        (let ((_%$%hd243554243586%_
                                               (##car _%$%e243553243583%_))
                                              (_%$%tl243555243588%_
                                               (##cdr _%$%e243553243583%_)))
                                          (let ((_%alias-id243591%_
                                                 _%$%hd243554243586%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl243555243588%_)
                                                (if (and (##fast-call
                                                          gx#identifier?
                                                          _%id243581%_)
                                                         (##fast-call
                                                          gx#identifier?
                                                          _%alias-id243591%_))
                                                    (let ((_%alias-id243593%_
                                                           (##fast-call
                                                            gx#core-quote-syntax__0
                                                            _%alias-id243591%_)))
                                                      (gx#core-bind-alias!__0
                                                       _%id243581%_
                                                       _%alias-id243593%_)
                                                      (##fast-call
                                                       gx#core-quote-syntax__0
                                                       (cons (##fast-call
                                                              gx#core-quote-syntax__0
                                                              '%#define-alias)
                                                             (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#core-quote-syntax__0
                            _%id243581%_)
                           (cons _%alias-id243593%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E243546243561%_))
                                                (_%$%E243546243561%_)))))
                                      (_%$%E243546243561%_)))))
                            (_%$%E243546243561%_))))
                    (_%$%E243546243561%_)))))
        (_%$%E243545243595%_))))
  (define gx#core-expand-lambda%__%
    (lambda (_%stx243486%_ _%wrap?243487%_)
      (let* ((_%$%e243488243498%_ _%stx243486%_)
             (_%$%E243490243502%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243488243498%_)))
             (_%$%E243489243529%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243488243498%_)
                    (let ((_%$%e243491243506%_
                           (##fast-call gx#syntax-e _%$%e243488243498%_)))
                      (let ((_%$%hd243492243509%_ (##car _%$%e243491243506%_))
                            (_%$%tl243493243511%_ (##cdr _%$%e243491243506%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243493243511%_)
                            (let ((_%$%e243494243514%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243493243511%_)))
                              (let ((_%$%hd243495243517%_
                                     (##car _%$%e243494243514%_))
                                    (_%$%tl243496243519%_
                                     (##cdr _%$%e243494243514%_)))
                                (let* ((_%hd243522%_ _%$%hd243495243517%_)
                                       (_%body243524%_ _%$%tl243496243519%_))
                                  (if (gx#core-bind-values? _%hd243522%_)
                                      (##fast-call
                                       call-with-parameters__1
                                       (lambda ()
                                         (gx#core-bind-values!__0 _%hd243522%_)
                                         (let ((_%body243527%_
                                                (cons (gx#core-quote-bind-values
                                                       _%hd243522%_)
                                                      (cons (gx#core-expand-local-block
                                                             _%stx243486%_
                                                             _%body243524%_)
                                                            '()))))
                                           (if _%wrap?243487%_
                                               (##fast-call
                                                gx#core-quote-syntax__1
                                                (##fast-call
                                                 gx#core-cons
                                                 '%#lambda
                                                 _%body243527%_)
                                                (##fast-call
                                                 gx#stx-source
                                                 _%stx243486%_))
                                               _%body243527%_)))
                                       gx#current-expander-context
                                       (let ((__obj245135
                                              (##structure
                                               gx#local-context::t
                                               '#f
                                               '#f
                                               '#f
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          gx#local-context:::init!__0
                                          __obj245135)
                                         __obj245135))
                                      (_%$%E243490243502%_)))))
                            (_%$%E243490243502%_))))
                    (_%$%E243490243502%_)))))
        (_%$%E243489243529%_))))
  (define gx#core-expand-lambda%__0
    (lambda (_%stx243536%_)
      (let ((_%wrap?243538%_ '#t))
        (gx#core-expand-lambda%__% _%stx243536%_ _%wrap?243538%_))))
  (define gx#core-expand-lambda%
    (lambda (_g245159_ #!optional (_g245160_ '#!missing-argument))
      (cond ((##eq? _g245160_ '#!missing-argument)
             (gx#core-expand-lambda%__0 _g245159_))
            (else (gx#core-expand-lambda%__% _g245159_ _g245160_)))))
  (define gx#core-expand-case-lambda%
    (lambda (_%stx243450%_)
      (let* ((_%$%e243451243458%_ _%stx243450%_)
             (_%$%E243453243462%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243451243458%_)))
             (_%$%E243452243481%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243451243458%_)
                    (let ((_%$%e243454243466%_
                           (##fast-call gx#syntax-e _%$%e243451243458%_)))
                      (let ((_%$%hd243455243469%_ (##car _%$%e243454243466%_))
                            (_%$%tl243456243471%_ (##cdr _%$%e243454243466%_)))
                        (let ((_%clauses243474%_ _%$%tl243456243471%_))
                          (if (##fast-call gx#stx-list? _%clauses243474%_)
                              (##fast-call
                               gx#core-quote-syntax__1
                               (##fast-call
                                gx#core-cons
                                '%#case-lambda
                                (##fast-call
                                 gx#stx-map1
                                 (lambda (_%clause243476%_)
                                   (gx#core-expand-lambda%__%
                                    (##fast-call
                                     gx#stx-wrap-source
                                     (cons '%#case-lambda-clause
                                           _%clause243476%_)
                                     (let ((_%$e243478%_
                                            (##fast-call
                                             gx#stx-source
                                             _%clause243476%_)))
                                       (if _%$e243478%_
                                           _%$e243478%_
                                           (##fast-call
                                            gx#stx-source
                                            _%stx243450%_))))
                                    '#f))
                                 _%clauses243474%_))
                               (##fast-call gx#stx-source _%stx243450%_))
                              (_%$%E243453243462%_)))))
                    (_%$%E243453243462%_)))))
        (_%$%E243452243481%_))))
  (define gx#core-expand-let-values%
    (lambda (_%stx243404%_)
      (let* ((_%$%e243405243415%_ _%stx243404%_)
             (_%$%E243407243419%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243405243415%_)))
             (_%$%E243406243446%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243405243415%_)
                    (let ((_%$%e243408243423%_
                           (##fast-call gx#syntax-e _%$%e243405243415%_)))
                      (let ((_%$%hd243409243426%_ (##car _%$%e243408243423%_))
                            (_%$%tl243410243428%_ (##cdr _%$%e243408243423%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243410243428%_)
                            (let ((_%$%e243411243431%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243410243428%_)))
                              (let ((_%$%hd243412243434%_
                                     (##car _%$%e243411243431%_))
                                    (_%$%tl243413243436%_
                                     (##cdr _%$%e243411243431%_)))
                                (let* ((_%hd243439%_ _%$%hd243412243434%_)
                                       (_%body243441%_ _%$%tl243413243436%_))
                                  (if (gx#core-expand-let-bind? _%hd243439%_)
                                      (let ((_%expressions243443%_
                                             (##fast-call
                                              gx#stx-map1
                                              gx#core-expand-let-bind-expression
                                              _%hd243439%_)))
                                        (##fast-call
                                         call-with-parameters__1
                                         (lambda ()
                                           (##fast-call
                                            gx#stx-for-each1
                                            gx#core-expand-let-bind-values!
                                            _%hd243439%_)
                                           (##fast-call
                                            gx#core-quote-syntax__1
                                            (cons (##fast-call
                                                   gx#core-quote-syntax__0
                                                   '%#let-values)
                                                  (cons (##fast-call
                                                         gx#stx-map2
                                                         gx#core-expand-let-bind-quote
                                                         _%hd243439%_
                                                         _%expressions243443%_)
                                                        (cons (gx#core-expand-local-block
                                                               _%stx243404%_
                                                               _%body243441%_)
                                                              '())))
                                            (##fast-call
                                             gx#stx-source
                                             _%stx243404%_)))
                                         gx#current-expander-context
                                         (let ((__obj245136
                                                (##structure
                                                 gx#local-context::t
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f)))
                                           (##fast-call
                                            gx#local-context:::init!__0
                                            __obj245136)
                                           __obj245136)))
                                      (_%$%E243407243419%_)))))
                            (_%$%E243407243419%_))))
                    (_%$%E243407243419%_)))))
        (_%$%E243406243446%_))))
  (define gx#core-expand-letrec-values%__%
    (lambda (_%stx243349%_ _%form243350%_)
      (let* ((_%$%e243351243361%_ _%stx243349%_)
             (_%$%E243353243365%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243351243361%_)))
             (_%$%E243352243390%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243351243361%_)
                    (let ((_%$%e243354243369%_
                           (##fast-call gx#syntax-e _%$%e243351243361%_)))
                      (let ((_%$%hd243355243372%_ (##car _%$%e243354243369%_))
                            (_%$%tl243356243374%_ (##cdr _%$%e243354243369%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243356243374%_)
                            (let ((_%$%e243357243377%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243356243374%_)))
                              (let ((_%$%hd243358243380%_
                                     (##car _%$%e243357243377%_))
                                    (_%$%tl243359243382%_
                                     (##cdr _%$%e243357243377%_)))
                                (let* ((_%hd243385%_ _%$%hd243358243380%_)
                                       (_%body243387%_ _%$%tl243359243382%_))
                                  (if (gx#core-expand-let-bind? _%hd243385%_)
                                      (##fast-call
                                       call-with-parameters__1
                                       (lambda ()
                                         (##fast-call
                                          gx#stx-for-each1
                                          gx#core-expand-let-bind-values!
                                          _%hd243385%_)
                                         (##fast-call
                                          gx#core-quote-syntax__1
                                          (cons (##fast-call
                                                 gx#core-quote-syntax__0
                                                 _%form243350%_)
                                                (cons (##fast-call
                                                       gx#stx-map2
                                                       gx#core-expand-let-bind-quote
                                                       _%hd243385%_
                                                       (##fast-call
                                                        gx#stx-map1
                                                        gx#core-expand-let-bind-expression
                                                        _%hd243385%_))
                                                      (cons (gx#core-expand-local-block
                                                             _%stx243349%_
                                                             _%body243387%_)
                                                            '())))
                                          (##fast-call
                                           gx#stx-source
                                           _%stx243349%_)))
                                       gx#current-expander-context
                                       (let ((__obj245137
                                              (##structure
                                               gx#local-context::t
                                               '#f
                                               '#f
                                               '#f
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          gx#local-context:::init!__0
                                          __obj245137)
                                         __obj245137))
                                      (_%$%E243353243365%_)))))
                            (_%$%E243353243365%_))))
                    (_%$%E243353243365%_)))))
        (_%$%E243352243390%_))))
  (define gx#core-expand-letrec-values%__0
    (lambda (_%stx243397%_)
      (let ((_%form243399%_ '%#letrec-values))
        (gx#core-expand-letrec-values%__% _%stx243397%_ _%form243399%_))))
  (define gx#core-expand-letrec-values%
    (lambda (_g245161_ #!optional (_g245162_ '#!missing-argument))
      (cond ((##eq? _g245162_ '#!missing-argument)
             (gx#core-expand-letrec-values%__0 _g245161_))
            (else (gx#core-expand-letrec-values%__% _g245161_ _g245162_)))))
  (define gx#core-expand-letrec*-values%
    (lambda (_%stx243346%_)
      (gx#core-expand-letrec-values%__% _%stx243346%_ '%#letrec*-values)))
  (define gx#core-expand-let-bind?
    (lambda (_%stx243261%_)
      (if (##fast-call gx#stx-list? _%stx243261%_)
          (##fast-call
           gx#stx-andmap
           (lambda (_%bind243263%_)
             (let* ((_%$%e243264243284%_ _%bind243263%_)
                    (_%$%E243273243288%_ (lambda () '#f))
                    (_%$%E243266243320%_
                     (lambda ()
                       (if (##fast-call gx#stx-pair? _%$%e243264243284%_)
                           (let ((_%$%e243274243292%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%e243264243284%_)))
                             (let ((_%$%hd243275243295%_
                                    (##car _%$%e243274243292%_))
                                   (_%$%tl243276243297%_
                                    (##cdr _%$%e243274243292%_)))
                               (if (##fast-call
                                    gx#stx-pair?
                                    _%$%hd243275243295%_)
                                   (let ((_%$%e243280243300%_
                                          (##fast-call
                                           gx#syntax-e
                                           _%$%hd243275243295%_)))
                                     (let ((_%$%hd243281243303%_
                                            (##car _%$%e243280243300%_))
                                           (_%$%tl243282243305%_
                                            (##cdr _%$%e243280243300%_)))
                                       (let ((_%id243308%_
                                              _%$%hd243281243303%_))
                                         (if (##fast-call
                                              gx#stx-null?
                                              _%$%tl243282243305%_)
                                             (if (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl243276243297%_)
                                                 (let ((_%$%e243277243310%_
                                                        (##fast-call
                                                         gx#syntax-e
                                                         _%$%tl243276243297%_)))
                                                   (let ((_%$%hd243278243313%_
                                                          (##car _%$%e243277243310%_))
                                                         (_%$%tl243279243315%_
                                                          (##cdr _%$%e243277243310%_)))
                                                     (let ((_%props243318%_
                                                            _%$%tl243279243315%_))
                                                       (if (##fast-call
                                                            gx#identifier?
                                                            _%id243308%_)
                                                           (##fast-call
                                                            gx#stx-plist?__0
                                                            _%props243318%_)
                                                           '#f))))
                                                 (_%$%E243273243288%_))
                                             (_%$%E243273243288%_)))))
                                   (_%$%E243273243288%_))))
                           (_%$%E243273243288%_))))
                    (_%$%E243265243342%_
                     (lambda ()
                       (if (##fast-call gx#stx-pair? _%$%e243264243284%_)
                           (let ((_%$%e243267243324%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%e243264243284%_)))
                             (let ((_%$%hd243268243327%_
                                    (##car _%$%e243267243324%_))
                                   (_%$%tl243269243329%_
                                    (##cdr _%$%e243267243324%_)))
                               (let ((_%hd243332%_ _%$%hd243268243327%_))
                                 (if (##fast-call
                                      gx#stx-pair?
                                      _%$%tl243269243329%_)
                                     (let ((_%$%e243270243334%_
                                            (##fast-call
                                             gx#syntax-e
                                             _%$%tl243269243329%_)))
                                       (let ((_%$%hd243271243337%_
                                              (##car _%$%e243270243334%_))
                                             (_%$%tl243272243339%_
                                              (##cdr _%$%e243270243334%_)))
                                         (if (##fast-call
                                              gx#stx-null?
                                              _%$%tl243272243339%_)
                                             (gx#core-bind-values?
                                              _%hd243332%_)
                                             (_%$%E243266243320%_))))
                                     (_%$%E243266243320%_)))))
                           (_%$%E243266243320%_)))))
               (_%$%E243265243342%_)))
           _%stx243261%_)
          '#f)))
  (define gx#core-expand-let-bind-expression
    (lambda (_%bind243220%_)
      (let* ((_%$%e243221243231%_ _%bind243220%_)
             (_%$%E243223243235%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243221243231%_)))
             (_%$%E243222243257%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243221243231%_)
                    (let ((_%$%e243224243239%_
                           (##fast-call gx#syntax-e _%$%e243221243231%_)))
                      (let ((_%$%hd243225243242%_ (##car _%$%e243224243239%_))
                            (_%$%tl243226243244%_ (##cdr _%$%e243224243239%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243226243244%_)
                            (let ((_%$%e243227243247%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243226243244%_)))
                              (let ((_%$%hd243228243250%_
                                     (##car _%$%e243227243247%_))
                                    (_%$%tl243229243252%_
                                     (##cdr _%$%e243227243247%_)))
                                (let ((_%expr243255%_ _%$%hd243228243250%_))
                                  (##fast-call
                                   gx#core-expand-expression
                                   _%expr243255%_))))
                            (_%$%E243223243235%_))))
                    (_%$%E243223243235%_)))))
        (_%$%E243222243257%_))))
  (define gx#core-expand-let-bind-values!
    (lambda (_%bind243135%_)
      (let* ((_%$%e243136243156%_ _%bind243135%_)
             (_%$%E243145243160%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243136243156%_)))
             (_%$%E243138243194%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243136243156%_)
                    (let ((_%$%e243146243164%_
                           (##fast-call gx#syntax-e _%$%e243136243156%_)))
                      (let ((_%$%hd243147243167%_ (##car _%$%e243146243164%_))
                            (_%$%tl243148243169%_ (##cdr _%$%e243146243164%_)))
                        (if (##fast-call gx#stx-pair? _%$%hd243147243167%_)
                            (let ((_%$%e243152243172%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%hd243147243167%_)))
                              (let ((_%$%hd243153243175%_
                                     (##car _%$%e243152243172%_))
                                    (_%$%tl243154243177%_
                                     (##cdr _%$%e243152243172%_)))
                                (let ((_%id243180%_ _%$%hd243153243175%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl243154243177%_)
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%tl243148243169%_)
                                          (let ((_%$%e243149243182%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%tl243148243169%_)))
                                            (let ((_%$%hd243150243185%_
                                                   (##car _%$%e243149243182%_))
                                                  (_%$%tl243151243187%_
                                                   (##cdr _%$%e243149243182%_)))
                                              (let* ((_%props243190%_
                                                      _%$%tl243151243187%_)
                                                     (_%binding243192%_
                                                      (gx#core-bind-runtime!__0
                                                       _%id243180%_)))
                                                (gx#core-bind-runtime-properties!__0
                                                 _%binding243192%_
                                                 _%props243190%_))))
                                          (_%$%E243145243160%_))
                                      (_%$%E243145243160%_)))))
                            (_%$%E243145243160%_))))
                    (_%$%E243145243160%_))))
             (_%$%E243137243216%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243136243156%_)
                    (let ((_%$%e243139243198%_
                           (##fast-call gx#syntax-e _%$%e243136243156%_)))
                      (let ((_%$%hd243140243201%_ (##car _%$%e243139243198%_))
                            (_%$%tl243141243203%_ (##cdr _%$%e243139243198%_)))
                        (let ((_%hd243206%_ _%$%hd243140243201%_))
                          (if (##fast-call gx#stx-pair? _%$%tl243141243203%_)
                              (let ((_%$%e243142243208%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl243141243203%_)))
                                (let ((_%$%hd243143243211%_
                                       (##car _%$%e243142243208%_))
                                      (_%$%tl243144243213%_
                                       (##cdr _%$%e243142243208%_)))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl243144243213%_)
                                      (gx#core-bind-values!__0 _%hd243206%_)
                                      (_%$%E243138243194%_))))
                              (_%$%E243138243194%_)))))
                    (_%$%E243138243194%_)))))
        (_%$%E243137243216%_))))
  (define gx#core-expand-let-bind-quote
    (lambda (_%bind243093%_ _%expr243094%_)
      (let* ((_%$%e243095243105%_ _%bind243093%_)
             (_%$%E243097243109%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243095243105%_)))
             (_%$%E243096243131%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243095243105%_)
                    (let ((_%$%e243098243113%_
                           (##fast-call gx#syntax-e _%$%e243095243105%_)))
                      (let ((_%$%hd243099243116%_ (##car _%$%e243098243113%_))
                            (_%$%tl243100243118%_ (##cdr _%$%e243098243113%_)))
                        (let ((_%hd243121%_ _%$%hd243099243116%_))
                          (if (##fast-call gx#stx-pair? _%$%tl243100243118%_)
                              (let ((_%$%e243101243123%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl243100243118%_)))
                                (let ((_%$%hd243102243126%_
                                       (##car _%$%e243101243123%_))
                                      (_%$%tl243103243128%_
                                       (##cdr _%$%e243101243123%_)))
                                  (cons (gx#core-quote-bind-values
                                         _%hd243121%_)
                                        (cons _%expr243094%_ '()))))
                              (_%$%E243097243109%_)))))
                    (_%$%E243097243109%_)))))
        (_%$%E243096243131%_))))
  (define gx#core-expand-let-syntax%
    (lambda (_%stx243047%_)
      (let* ((_%$%e243048243058%_ _%stx243047%_)
             (_%$%E243050243062%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243048243058%_)))
             (_%$%E243049243089%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243048243058%_)
                    (let ((_%$%e243051243066%_
                           (##fast-call gx#syntax-e _%$%e243048243058%_)))
                      (let ((_%$%hd243052243069%_ (##car _%$%e243051243066%_))
                            (_%$%tl243053243071%_ (##cdr _%$%e243051243066%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243053243071%_)
                            (let ((_%$%e243054243074%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243053243071%_)))
                              (let ((_%$%hd243055243077%_
                                     (##car _%$%e243054243074%_))
                                    (_%$%tl243056243079%_
                                     (##cdr _%$%e243054243074%_)))
                                (let* ((_%hd243082%_ _%$%hd243055243077%_)
                                       (_%body243084%_ _%$%tl243056243079%_))
                                  (if (gx#core-expand-let-bind-syntax?
                                       _%hd243082%_)
                                      (let ((_%expanders243086%_
                                             (##fast-call
                                              gx#stx-map1
                                              gx#core-expand-let-bind-syntax-expression
                                              _%hd243082%_)))
                                        (##fast-call
                                         call-with-parameters__1
                                         (lambda ()
                                           (##fast-call
                                            gx#stx-for-each2
                                            gx#core-expand-let-bind-syntax!
                                            _%hd243082%_
                                            _%expanders243086%_)
                                           (gx#core-expand-local-block
                                            _%stx243047%_
                                            _%body243084%_))
                                         gx#current-expander-context
                                         (let ((__obj245138
                                                (##structure
                                                 gx#local-context::t
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f)))
                                           (##fast-call
                                            gx#local-context:::init!__0
                                            __obj245138)
                                           __obj245138)))
                                      (_%$%E243050243062%_)))))
                            (_%$%E243050243062%_))))
                    (_%$%E243050243062%_)))))
        (_%$%E243049243089%_))))
  (define gx#core-expand-letrec-syntax%
    (lambda (_%stx242996%_)
      (let* ((_%$%e242997243007%_ _%stx242996%_)
             (_%$%E242999243011%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242997243007%_)))
             (_%$%E242998243043%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242997243007%_)
                    (let ((_%$%e243000243015%_
                           (##fast-call gx#syntax-e _%$%e242997243007%_)))
                      (let ((_%$%hd243001243018%_ (##car _%$%e243000243015%_))
                            (_%$%tl243002243020%_ (##cdr _%$%e243000243015%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243002243020%_)
                            (let ((_%$%e243003243023%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243002243020%_)))
                              (let ((_%$%hd243004243026%_
                                     (##car _%$%e243003243023%_))
                                    (_%$%tl243005243028%_
                                     (##cdr _%$%e243003243023%_)))
                                (let* ((_%hd243031%_ _%$%hd243004243026%_)
                                       (_%body243033%_ _%$%tl243005243028%_))
                                  (if (gx#core-expand-let-bind-syntax?
                                       _%hd243031%_)
                                      (##fast-call
                                       call-with-parameters__1
                                       (lambda ()
                                         (##fast-call
                                          gx#stx-for-each2
                                          gx#core-expand-let-bind-syntax!
                                          _%hd243031%_
                                          (make-list
                                           (##fast-call
                                            gx#stx-length
                                            _%hd243031%_)
                                           '#!void))
                                         (##fast-call
                                          gx#stx-for-each2
                                          (lambda (_%$%g243035243038%_
                                                   _%$%g243036243040%_)
                                            (gx#core-expand-let-bind-syntax!__%
                                             _%$%g243035243038%_
                                             _%$%g243036243040%_
                                             '#t))
                                          _%hd243031%_
                                          (##fast-call
                                           gx#stx-map1
                                           gx#core-expand-let-bind-syntax-expression
                                           _%hd243031%_))
                                         (gx#core-expand-local-block
                                          _%stx242996%_
                                          _%body243033%_))
                                       gx#current-expander-context
                                       (let ((__obj245139
                                              (##structure
                                               gx#local-context::t
                                               '#f
                                               '#f
                                               '#f
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          gx#local-context:::init!__0
                                          __obj245139)
                                         __obj245139))
                                      (_%$%E242999243011%_)))))
                            (_%$%E242999243011%_))))
                    (_%$%E242999243011%_)))))
        (_%$%E242998243043%_))))
  (define gx#core-expand-let-bind-syntax?
    (lambda (_%stx242953%_)
      (if (##fast-call gx#stx-list? _%stx242953%_)
          (##fast-call
           gx#stx-andmap
           (lambda (_%bind242955%_)
             (let* ((_%$%e242956242966%_ _%bind242955%_)
                    (_%$%E242958242970%_ (lambda () '#f))
                    (_%$%E242957242992%_
                     (lambda ()
                       (if (##fast-call gx#stx-pair? _%$%e242956242966%_)
                           (let ((_%$%e242959242974%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%e242956242966%_)))
                             (let ((_%$%hd242960242977%_
                                    (##car _%$%e242959242974%_))
                                   (_%$%tl242961242979%_
                                    (##cdr _%$%e242959242974%_)))
                               (let ((_%hd242982%_ _%$%hd242960242977%_))
                                 (if (##fast-call
                                      gx#stx-pair?
                                      _%$%tl242961242979%_)
                                     (let ((_%$%e242962242984%_
                                            (##fast-call
                                             gx#syntax-e
                                             _%$%tl242961242979%_)))
                                       (let ((_%$%hd242963242987%_
                                              (##car _%$%e242962242984%_))
                                             (_%$%tl242964242989%_
                                              (##cdr _%$%e242962242984%_)))
                                         (if (##fast-call
                                              gx#stx-null?
                                              _%$%tl242964242989%_)
                                             (##fast-call
                                              gx#identifier?
                                              _%hd242982%_)
                                             (_%$%E242958242970%_))))
                                     (_%$%E242958242970%_)))))
                           (_%$%E242958242970%_)))))
               (_%$%E242957242992%_)))
           _%stx242953%_)
          '#f)))
  (define gx#core-expand-let-bind-syntax-expression
    (lambda (_%bind242909%_)
      (let* ((_%$%e242910242920%_ _%bind242909%_)
             (_%$%E242912242924%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242910242920%_)))
             (_%$%E242911242949%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242910242920%_)
                    (let ((_%$%e242913242928%_
                           (##fast-call gx#syntax-e _%$%e242910242920%_)))
                      (let ((_%$%hd242914242931%_ (##car _%$%e242913242928%_))
                            (_%$%tl242915242933%_ (##cdr _%$%e242913242928%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242915242933%_)
                            (let ((_%$%e242916242936%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242915242933%_)))
                              (let ((_%$%hd242917242939%_
                                     (##car _%$%e242916242936%_))
                                    (_%$%tl242918242941%_
                                     (##cdr _%$%e242916242936%_)))
                                (let ((_%expr242944%_ _%$%hd242917242939%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242918242941%_)
                                      (let ((_g245163_
                                             (##fast-call
                                              gx#core-expand-expression+1
                                              _%expr242944%_)))
                                        (begin
                                          #!void
                                          (let ((_%_242946%_
                                                 (##values-ref _g245163_ 0))
                                                (_%e242947%_
                                                 (##values-ref _g245163_ 1)))
                                            _%e242947%_)))
                                      (_%$%E242912242924%_)))))
                            (_%$%E242912242924%_))))
                    (_%$%E242912242924%_)))))
        (_%$%E242911242949%_))))
  (define gx#core-expand-let-bind-syntax!__%
    (lambda (_%bind242854%_ _%e242855%_ _%rebind?242856%_)
      (let* ((_%$%e242857242867%_ _%bind242854%_)
             (_%$%E242859242871%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242857242867%_)))
             (_%$%E242858242893%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242857242867%_)
                    (let ((_%$%e242860242875%_
                           (##fast-call gx#syntax-e _%$%e242857242867%_)))
                      (let ((_%$%hd242861242878%_ (##car _%$%e242860242875%_))
                            (_%$%tl242862242880%_ (##cdr _%$%e242860242875%_)))
                        (let ((_%id242883%_ _%$%hd242861242878%_))
                          (if (##fast-call gx#stx-pair? _%$%tl242862242880%_)
                              (let ((_%$%e242863242885%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl242862242880%_)))
                                (let ((_%$%hd242864242888%_
                                       (##car _%$%e242863242885%_))
                                      (_%$%tl242865242890%_
                                       (##cdr _%$%e242863242885%_)))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242865242890%_)
                                      (gx#core-bind-syntax!__1
                                       _%id242883%_
                                       _%e242855%_
                                       _%rebind?242856%_)
                                      (_%$%E242859242871%_))))
                              (_%$%E242859242871%_)))))
                    (_%$%E242859242871%_)))))
        (_%$%E242858242893%_))))
  (define gx#core-expand-let-bind-syntax!__0
    (lambda (_%bind242900%_ _%e242901%_)
      (let ((_%rebind?242903%_ '#f))
        (gx#core-expand-let-bind-syntax!__%
         _%bind242900%_
         _%e242901%_
         _%rebind?242903%_))))
  (define gx#core-expand-let-bind-syntax!
    (lambda (_g245164_ _g245165_ #!optional (_g245166_ '#!missing-argument))
      (cond ((##eq? _g245166_ '#!missing-argument)
             (gx#core-expand-let-bind-syntax!__0 _g245164_ _g245165_))
            (else
             (gx#core-expand-let-bind-syntax!__%
              _g245164_
              _g245165_
              _g245166_)))))
  (define gx#core-expand-expression%
    (lambda (_%stx242812%_)
      (let* ((_%$%e242813242823%_ _%stx242812%_)
             (_%$%E242815242827%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242813242823%_)))
             (_%$%E242814242849%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242813242823%_)
                    (let ((_%$%e242816242831%_
                           (##fast-call gx#syntax-e _%$%e242813242823%_)))
                      (let ((_%$%hd242817242834%_ (##car _%$%e242816242831%_))
                            (_%$%tl242818242836%_ (##cdr _%$%e242816242831%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242818242836%_)
                            (let ((_%$%e242819242839%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242818242836%_)))
                              (let ((_%$%hd242820242842%_
                                     (##car _%$%e242819242839%_))
                                    (_%$%tl242821242844%_
                                     (##cdr _%$%e242819242839%_)))
                                (let ((_%expr242847%_ _%$%hd242820242842%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242821242844%_)
                                      (##fast-call
                                       gx#core-expand-expression
                                       _%expr242847%_)
                                      (_%$%E242815242827%_)))))
                            (_%$%E242815242827%_))))
                    (_%$%E242815242827%_)))))
        (_%$%E242814242849%_))))
  (define gx#core-expand-quote%
    (lambda (_%stx242771%_)
      (let* ((_%$%e242772242782%_ _%stx242771%_)
             (_%$%E242774242786%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242772242782%_)))
             (_%$%E242773242808%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242772242782%_)
                    (let ((_%$%e242775242790%_
                           (##fast-call gx#syntax-e _%$%e242772242782%_)))
                      (let ((_%$%hd242776242793%_ (##car _%$%e242775242790%_))
                            (_%$%tl242777242795%_ (##cdr _%$%e242775242790%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242777242795%_)
                            (let ((_%$%e242778242798%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242777242795%_)))
                              (let ((_%$%hd242779242801%_
                                     (##car _%$%e242778242798%_))
                                    (_%$%tl242780242803%_
                                     (##cdr _%$%e242778242798%_)))
                                (let ((_%e242806%_ _%$%hd242779242801%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242780242803%_)
                                      (##fast-call
                                       gx#core-quote-syntax__1
                                       (cons (##fast-call
                                              gx#core-quote-syntax__0
                                              '%#quote)
                                             (cons (##fast-call
                                                    gx#syntax->datum
                                                    _%e242806%_)
                                                   '()))
                                       (##fast-call
                                        gx#stx-source
                                        _%stx242771%_))
                                      (_%$%E242774242786%_)))))
                            (_%$%E242774242786%_))))
                    (_%$%E242774242786%_)))))
        (_%$%E242773242808%_))))
  (define gx#core-expand-quote-syntax%
    (lambda (_%stx242730%_)
      (let* ((_%$%e242731242741%_ _%stx242730%_)
             (_%$%E242733242745%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242731242741%_)))
             (_%$%E242732242767%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242731242741%_)
                    (let ((_%$%e242734242749%_
                           (##fast-call gx#syntax-e _%$%e242731242741%_)))
                      (let ((_%$%hd242735242752%_ (##car _%$%e242734242749%_))
                            (_%$%tl242736242754%_ (##cdr _%$%e242734242749%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242736242754%_)
                            (let ((_%$%e242737242757%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242736242754%_)))
                              (let ((_%$%hd242738242760%_
                                     (##car _%$%e242737242757%_))
                                    (_%$%tl242739242762%_
                                     (##cdr _%$%e242737242757%_)))
                                (let ((_%e242765%_ _%$%hd242738242760%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242739242762%_)
                                      (##fast-call
                                       gx#core-quote-syntax__1
                                       (cons (##fast-call
                                              gx#core-quote-syntax__0
                                              '%#quote-syntax)
                                             (cons (##fast-call
                                                    gx#core-quote-syntax__0
                                                    _%e242765%_)
                                                   '()))
                                       (##fast-call
                                        gx#stx-source
                                        _%stx242730%_))
                                      (_%$%E242733242745%_)))))
                            (_%$%E242733242745%_))))
                    (_%$%E242733242745%_)))))
        (_%$%E242732242767%_))))
  (define gx#core-expand-call%
    (lambda (_%stx242624%_)
      (letrec ((_%expand-runtime-call242626%_
                (lambda (_%rator-expr242727%_ _%args242728%_)
                  (##fast-call
                   gx#core-quote-syntax__1
                   (gx#core-cons*
                    '%#call
                    _%rator-expr242727%_
                    (##fast-call
                     gx#stx-map1
                     gx#core-expand-expression
                     _%args242728%_))
                   (##fast-call gx#stx-source _%stx242624%_)))))
        (let* ((_%$%e242627242637%_ _%stx242624%_)
               (_%$%E242629242641%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e242627242637%_)))
               (_%$%E242628242723%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e242627242637%_)
                      (let ((_%$%e242630242645%_
                             (##fast-call gx#syntax-e _%$%e242627242637%_)))
                        (let ((_%$%hd242631242648%_
                               (##car _%$%e242630242645%_))
                              (_%$%tl242632242650%_
                               (##cdr _%$%e242630242645%_)))
                          (if (##fast-call gx#stx-pair? _%$%tl242632242650%_)
                              (let ((_%$%e242633242653%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl242632242650%_)))
                                (let ((_%$%hd242634242656%_
                                       (##car _%$%e242633242653%_))
                                      (_%$%tl242635242658%_
                                       (##cdr _%$%e242633242653%_)))
                                  (let* ((_%rator242661%_ _%$%hd242634242656%_)
                                         (_%args242663%_ _%$%tl242635242658%_))
                                    (if (##fast-call
                                         gx#stx-list?
                                         _%args242663%_)
                                        (let* ((_%rator-expr242665%_
                                                (##fast-call
                                                 gx#core-expand-expression
                                                 _%rator242661%_))
                                               (_%$%e242666242676%_
                                                _%rator-expr242665%_)
                                               (_%$%E242668242680%_
                                                (lambda ()
                                                  (_%expand-runtime-call242626%_
                                                   _%rator-expr242665%_
                                                   _%args242663%_)))
                                               (_%$%E242667242719%_
                                                (lambda ()
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%e242666242676%_)
                                                      (let ((_%$%e242669242684%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%e242666242676%_)))
                                                        (let ((_%$%hd242670242687%_
                                                               (##car _%$%e242669242684%_))
                                                              (_%$%tl242671242689%_
                                                               (##cdr _%$%e242669242684%_)))
                                                          (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#identifier?
                            _%$%hd242670242687%_)
                           (##fast-call
                            gx#core-identifier=?
                            _%$%hd242670242687%_
                            '%#ref))
                      (if (##fast-call gx#stx-pair? _%$%tl242671242689%_)
                          (let ((_%$%e242672242692%_
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%tl242671242689%_)))
                            (let ((_%$%hd242673242695%_
                                   (##car _%$%e242672242692%_))
                                  (_%$%tl242674242697%_
                                   (##cdr _%$%e242672242692%_)))
                              (let ((_%id242700%_ _%$%hd242673242695%_))
                                (if (##fast-call
                                     gx#stx-null?
                                     _%$%tl242674242697%_)
                                    (let ((_%$e242702%_
                                           (##fast-call
                                            gx#resolve-identifier__0
                                            _%id242700%_)))
                                      (if _%$e242702%_
                                          (let ((_%bind242705%_ _%$e242702%_))
                                            (let _%again242707%_ ((_%bind242709%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%bind242705%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ((_%$e242711%_
                                                     (if (##structure-instance-of?
                                                          _%bind242709%_
                                                          'gx#runtime-binding::t)
                                                         (##unchecked-structure-ref
                                                          _%bind242709%_
                                                          '6
                                                          '#f
                                                          '#f)
                                                         '#f)))
                                                (if _%$e242711%_
                                                    (let ((_%macro242714%_
                                                           _%$e242711%_))
                                                      (##fast-call
                                                       gx#core-expand-expression
                                                       (##fast-call
                                                        gx#stx-wrap-source
                                                        (cons _%macro242714%_
                                                              _%args242663%_)
                                                        (##fast-call
                                                         gx#stx-source
                                                         _%stx242624%_))))
                                                    (if (##structure-direct-instance-of?
                                                         _%bind242709%_
                                                         'gx#import-binding::t)
                                                        (_%again242707%_
                                                         (##unchecked-structure-ref
                                                          _%bind242709%_
                                                          '5
                                                          '#f
                                                          '#f))
                                                        (_%expand-runtime-call242626%_
                                                         _%rator-expr242665%_
                                                         _%args242663%_))))))
                                          (_%expand-runtime-call242626%_
                                           _%rator-expr242665%_
                                           _%args242663%_)))
                                    (_%$%E242668242680%_)))))
                          (_%$%E242668242680%_))
                      (_%$%E242668242680%_))))
              (_%$%E242668242680%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (_%$%E242667242719%_))
                                        (_%$%E242629242641%_)))))
                              (_%$%E242629242641%_))))
                      (_%$%E242629242641%_)))))
          (_%$%E242628242723%_)))))
  (define gx#core-expand-if%
    (lambda (_%stx242557%_)
      (let* ((_%$%e242558242574%_ _%stx242557%_)
             (_%$%E242560242578%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242558242574%_)))
             (_%$%E242559242620%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242558242574%_)
                    (let ((_%$%e242561242582%_
                           (##fast-call gx#syntax-e _%$%e242558242574%_)))
                      (let ((_%$%hd242562242585%_ (##car _%$%e242561242582%_))
                            (_%$%tl242563242587%_ (##cdr _%$%e242561242582%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242563242587%_)
                            (let ((_%$%e242564242590%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242563242587%_)))
                              (let ((_%$%hd242565242593%_
                                     (##car _%$%e242564242590%_))
                                    (_%$%tl242566242595%_
                                     (##cdr _%$%e242564242590%_)))
                                (let ((_%test242598%_ _%$%hd242565242593%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl242566242595%_)
                                      (let ((_%$%e242567242600%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl242566242595%_)))
                                        (let ((_%$%hd242568242603%_
                                               (##car _%$%e242567242600%_))
                                              (_%$%tl242569242605%_
                                               (##cdr _%$%e242567242600%_)))
                                          (let ((_%K242608%_
                                                 _%$%hd242568242603%_))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl242569242605%_)
                                                (let ((_%$%e242570242610%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl242569242605%_)))
                                                  (let ((_%$%hd242571242613%_
                                                         (##car _%$%e242570242610%_))
                                                        (_%$%tl242572242615%_
                                                         (##cdr _%$%e242570242610%_)))
                                                    (let ((_%E242618%_
                                                           _%$%hd242571242613%_))
                                                      (if (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl242572242615%_)
                                                          (##fast-call
                                                           gx#core-quote-syntax__1
                                                           (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#core-quote-syntax__0
                          '%#if)
                         (cons (##fast-call
                                gx#core-expand-expression
                                _%test242598%_)
                               (cons (##fast-call
                                      gx#core-expand-expression
                                      _%K242608%_)
                                     (cons (##fast-call
                                            gx#core-expand-expression
                                            _%E242618%_)
                                           '()))))
                   (##fast-call gx#stx-source _%stx242557%_))
                  (_%$%E242560242578%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E242560242578%_)))))
                                      (_%$%E242560242578%_)))))
                            (_%$%E242560242578%_))))
                    (_%$%E242560242578%_)))))
        (_%$%E242559242620%_))))
  (define gx#core-expand-ref%
    (lambda (_%stx242516%_)
      (let* ((_%$%e242517242527%_ _%stx242516%_)
             (_%$%E242519242531%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242517242527%_)))
             (_%$%E242518242553%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242517242527%_)
                    (let ((_%$%e242520242535%_
                           (##fast-call gx#syntax-e _%$%e242517242527%_)))
                      (let ((_%$%hd242521242538%_ (##car _%$%e242520242535%_))
                            (_%$%tl242522242540%_ (##cdr _%$%e242520242535%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242522242540%_)
                            (let ((_%$%e242523242543%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242522242540%_)))
                              (let ((_%$%hd242524242546%_
                                     (##car _%$%e242523242543%_))
                                    (_%$%tl242525242548%_
                                     (##cdr _%$%e242523242543%_)))
                                (let ((_%id242551%_ _%$%hd242524242546%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242525242548%_)
                                      (if (##fast-call
                                           gx#identifier?
                                           _%id242551%_)
                                          (##fast-call
                                           gx#core-quote-syntax__1
                                           (cons (##fast-call
                                                  gx#core-quote-syntax__0
                                                  '%#ref)
                                                 (cons (gx#core-quote-runtime-ref
                                                        _%id242551%_
                                                        _%stx242516%_)
                                                       '()))
                                           (##fast-call
                                            gx#stx-source
                                            _%stx242516%_))
                                          (_%$%E242519242531%_))
                                      (_%$%E242519242531%_)))))
                            (_%$%E242519242531%_))))
                    (_%$%E242519242531%_)))))
        (_%$%E242518242553%_))))
  (define gx#core-expand-setq%
    (lambda (_%stx242420%_)
      (let* ((_%$%e242421242434%_ _%stx242420%_)
             (_%$%E242423242438%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242421242434%_)))
             (_%$%E242422242512%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242421242434%_)
                    (let ((_%$%e242424242442%_
                           (##fast-call gx#syntax-e _%$%e242421242434%_)))
                      (let ((_%$%hd242425242445%_ (##car _%$%e242424242442%_))
                            (_%$%tl242426242447%_ (##cdr _%$%e242424242442%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242426242447%_)
                            (let ((_%$%e242427242450%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242426242447%_)))
                              (let ((_%$%hd242428242453%_
                                     (##car _%$%e242427242450%_))
                                    (_%$%tl242429242455%_
                                     (##cdr _%$%e242427242450%_)))
                                (let ((_%id242458%_ _%$%hd242428242453%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl242429242455%_)
                                      (let ((_%$%e242430242460%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl242429242455%_)))
                                        (let ((_%$%hd242431242463%_
                                               (##car _%$%e242430242460%_))
                                              (_%$%tl242432242465%_
                                               (##cdr _%$%e242430242460%_)))
                                          (let ((_%expr242468%_
                                                 _%$%hd242431242463%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl242432242465%_)
                                                (if (##fast-call
                                                     gx#identifier?
                                                     _%id242458%_)
                                                    (let* ((_%bind242470%_
                                                            (##fast-call
                                                             gx#resolve-identifier__0
                                                             _%id242458%_))
                                                           (_%type242472%_
                                                            (if (##structure-instance-of?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%bind242470%_
                         'gx#runtime-binding::t)
                        (##unchecked-structure-ref _%bind242470%_ '5 '#f '#f)
                        '#f))
                   (_%check242474%_
                    (if _%type242472%_
                        (##fast-call
                         method-ref
                         _%type242472%_
                         ':check-assignment)
                        '#f))
                   (_%module?242476%_
                    (##structure-instance-of?
                     _%bind242470%_
                     'gx#module-binding::t))
                   (_%own?242494%_
                    (if _%module?242476%_
                        (eq? (##unchecked-structure-ref
                              _%bind242470%_
                              '8
                              '#f
                              '#f)
                             (##fast-call gx#core-context-top__0))
                        '#f)))
              (if (or (##structure-instance-of?
                       _%bind242470%_
                       'gx#extern-binding::t)
                      (if _%bind242470%_
                          '#f
                          (##fast-call
                           gx#core-extern-symbol?
                           (##fast-call gx#stx-e _%id242458%_))))
                  (gx#raise-syntax-error
                   '#f
                   '"Cannot assign an extern binding"
                   _%stx242420%_
                   _%id242458%_)
                  (if (and _%module?242476%_
                           (if _%own?242494%_
                               '#f
                               (not (##unchecked-structure-ref
                                     _%bind242470%_
                                     '7
                                     '#f
                                     '#f))))
                      (gx#raise-syntax-error
                       '#f
                       '"Cannot assign an imported binding without a set! in its defining module"
                       _%stx242420%_
                       _%id242458%_)
                      (if (and _%module?242476%_
                               (if _%own?242494%_ '#f (not _%check242474%_)))
                          (gx#raise-syntax-error
                           '#f
                           '"Imported assignment requires a declared binding type; use a setter from the defining module"
                           _%stx242420%_
                           _%id242458%_)
                          '#!void)))
              (let* ((_%target242503%_
                      (gx#core-quote-runtime-ref _%id242458%_ _%stx242420%_))
                     (_%guard242505%_
                      (if (##structure-instance-of?
                           _%bind242470%_
                           'gx#local-binding::t)
                          (if (##unchecked-structure-ref
                               _%bind242470%_
                               '4
                               '#f
                               '#f)
                              (##fast-call
                               pgetq__0
                               'check-assignment:
                               (##unchecked-structure-ref
                                _%bind242470%_
                                '4
                                '#f
                                '#f))
                              '#f)
                          '#f))
                     (_%value242507%_
                      (if _%guard242505%_
                          (gx#core-list '%#call _%guard242505%_ _%expr242468%_)
                          _%expr242468%_))
                     (_%rhs242509%_
                      (##fast-call
                       gx#core-expand-expression
                       (if _%check242474%_
                           (_%check242474%_
                            _%type242472%_
                            _%id242458%_
                            _%value242507%_)
                           _%value242507%_))))
                (if (##structure-instance-of?
                     _%bind242470%_
                     'gx#runtime-binding::t)
                    (##unchecked-structure-set! _%bind242470%_ '#t '7 '#f '#f)
                    '#!void)
                (##fast-call
                 gx#core-quote-syntax__1
                 (cons (##fast-call gx#core-quote-syntax__0 '%#set!)
                       (cons _%target242503%_ (cons _%rhs242509%_ '())))
                 (##fast-call gx#stx-source _%stx242420%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E242423242438%_))
                                                (_%$%E242423242438%_)))))
                                      (_%$%E242423242438%_)))))
                            (_%$%E242423242438%_))))
                    (_%$%E242423242438%_)))))
        (_%$%E242422242512%_))))
  (define gx#macro-expand-extern
    (lambda (_%stx242265%_)
      (letrec ((_%generate242267%_
                (lambda (_%body242297%_)
                  (let _%lp242299%_ ((_%rest242301%_ _%body242297%_)
                                     (_%ns242302%_
                                      (##fast-call
                                       gx#core-context-namespace__0))
                                     (_%r242303%_ '()))
                    (let* ((_%$%e242304242319%_ _%rest242301%_)
                           (_%$%E242317242323%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid syntax-case clause"
                               _%$%e242304242319%_)))
                           (_%$%E242313242327%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-null?
                                   _%$%e242304242319%_)
                                  (reverse _%r242303%_)
                                  (_%$%E242317242323%_))))
                           (_%$%E242306242384%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%e242304242319%_)
                                  (let ((_%$%e242314242331%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%e242304242319%_)))
                                    (let ((_%$%hd242315242334%_
                                           (##car _%$%e242314242331%_))
                                          (_%$%tl242316242336%_
                                           (##cdr _%$%e242314242331%_)))
                                      (let* ((_%hd242339%_
                                              _%$%hd242315242334%_)
                                             (_%rest242341%_
                                              _%$%tl242316242336%_))
                                        (if (##fast-call
                                             gx#identifier?
                                             _%hd242339%_)
                                            (_%lp242299%_
                                             _%rest242341%_
                                             _%ns242302%_
                                             (cons (cons _%hd242339%_
                                                         (cons (if _%ns242302%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#stx-identifier
                            _%hd242339%_
                            _%ns242302%_
                            '"#"
                            _%hd242339%_)
                           _%hd242339%_)
                       '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%r242303%_))
                                            (let* ((_%$%e242342242352%_
                                                    _%hd242339%_)
                                                   (_%$%E242344242356%_
                                                    (lambda ()
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid syntax-case clause"
                                                       _%$%e242342242352%_)))
                                                   (_%$%E242343242380%_
                                                    (lambda ()
                                                      (if (##fast-call
                                                           gx#stx-pair?
                                                           _%$%e242342242352%_)
                                                          (let ((_%$%e242345242360%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#syntax-e _%$%e242342242352%_)))
                    (let ((_%$%hd242346242363%_ (##car _%$%e242345242360%_))
                          (_%$%tl242347242365%_ (##cdr _%$%e242345242360%_)))
                      (let ((_%id242368%_ _%$%hd242346242363%_))
                        (if (##fast-call gx#stx-pair? _%$%tl242347242365%_)
                            (let ((_%$%e242348242370%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242347242365%_)))
                              (let ((_%$%hd242349242373%_
                                     (##car _%$%e242348242370%_))
                                    (_%$%tl242350242375%_
                                     (##cdr _%$%e242348242370%_)))
                                (let ((_%eid242378%_ _%$%hd242349242373%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242350242375%_)
                                      (if (and (##fast-call
                                                gx#identifier?
                                                _%id242368%_)
                                               (##fast-call
                                                gx#identifier?
                                                _%eid242378%_))
                                          (_%lp242299%_
                                           _%rest242341%_
                                           _%ns242302%_
                                           (cons (cons _%id242368%_
                                                       (cons _%eid242378%_
                                                             '()))
                                                 _%r242303%_))
                                          (_%$%E242344242356%_))
                                      (_%$%E242344242356%_)))))
                            (_%$%E242344242356%_)))))
                  (_%$%E242344242356%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%E242343242380%_))))))
                                  (_%$%E242313242327%_))))
                           (_%$%E242305242416%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%e242304242319%_)
                                  (let ((_%$%e242307242388%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%e242304242319%_)))
                                    (let ((_%$%hd242308242391%_
                                           (##car _%$%e242307242388%_))
                                          (_%$%tl242309242393%_
                                           (##cdr _%$%e242307242388%_)))
                                      (if (eq? (##fast-call
                                                gx#stx-e
                                                _%$%hd242308242391%_)
                                               'namespace:)
                                          (if (##fast-call
                                               gx#stx-pair?
                                               _%$%tl242309242393%_)
                                              (let ((_%$%e242310242396%_
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl242309242393%_)))
                                                (let ((_%$%hd242311242399%_
                                                       (##car _%$%e242310242396%_))
                                                      (_%$%tl242312242401%_
                                                       (##cdr _%$%e242310242396%_)))
                                                  (let* ((_%ns242404%_
                                                          _%$%hd242311242399%_)
                                                         (_%rest242406%_
                                                          _%$%tl242312242401%_)
                                                         (_%ns242414%_
                                                          (if (##fast-call
                                                               gx#identifier?
                                                               _%ns242404%_)
                                                              (symbol->string
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%ns242404%_))
                                                              (if (or (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               gx#stx-string?
                               _%ns242404%_)
                              (##fast-call gx#stx-false? _%ns242404%_))
                          (##fast-call gx#stx-e _%ns242404%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; extern expects namespace identifier"
                           _%stx242265%_
                           _%ns242404%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%lp242299%_
                                                     _%rest242406%_
                                                     _%ns242414%_
                                                     _%r242303%_))))
                                              (_%$%E242306242384%_))
                                          (_%$%E242306242384%_))))
                                  (_%$%E242306242384%_)))))
                      (_%$%E242305242416%_))))))
        (let* ((_%$%e242268242275%_ _%stx242265%_)
               (_%$%E242270242279%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e242268242275%_)))
               (_%$%E242269242293%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e242268242275%_)
                      (let ((_%$%e242271242283%_
                             (##fast-call gx#syntax-e _%$%e242268242275%_)))
                        (let ((_%$%hd242272242286%_
                               (##car _%$%e242271242283%_))
                              (_%$%tl242273242288%_
                               (##cdr _%$%e242271242283%_)))
                          (let ((_%body242291%_ _%$%tl242273242288%_))
                            (if (##fast-call gx#stx-list? _%body242291%_)
                                (##fast-call
                                 gx#core-cons
                                 '%#extern
                                 (_%generate242267%_ _%body242291%_))
                                (_%$%E242270242279%_)))))
                      (_%$%E242270242279%_)))))
          (_%$%E242269242293%_)))))
  (define gx#macro-expand-lambda%
    (lambda (_%stx242222%_)
      (let* ((_%$%e242223242233%_ _%stx242222%_)
             (_%$%E242225242237%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242223242233%_)))
             (_%$%E242224242261%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242223242233%_)
                    (let ((_%$%e242226242241%_
                           (##fast-call gx#syntax-e _%$%e242223242233%_)))
                      (let ((_%$%hd242227242244%_ (##car _%$%e242226242241%_))
                            (_%$%tl242228242246%_ (##cdr _%$%e242226242241%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242228242246%_)
                            (let ((_%$%e242229242249%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242228242246%_)))
                              (let ((_%$%hd242230242252%_
                                     (##car _%$%e242229242249%_))
                                    (_%$%tl242231242254%_
                                     (##cdr _%$%e242229242249%_)))
                                (let* ((_%hd242257%_ _%$%hd242230242252%_)
                                       (_%body242259%_ _%$%tl242231242254%_))
                                  (if (and (##fast-call
                                            gx#stx-andmap
                                            gx#identifier?
                                            _%hd242257%_)
                                           (##fast-call
                                            gx#stx-list?
                                            _%body242259%_)
                                           (not (##fast-call
                                                 gx#stx-null?
                                                 _%body242259%_)))
                                      (gx#core-cons*
                                       '%#lambda
                                       (##fast-call
                                        gx#stx-map1
                                        identity
                                        _%hd242257%_)
                                       _%body242259%_)
                                      (_%$%E242225242237%_)))))
                            (_%$%E242225242237%_))))
                    (_%$%E242225242237%_)))))
        (_%$%E242224242261%_))))
  (define gx#macro-expand-case-lambda
    (lambda (_%stx242158%_)
      (letrec ((_%generate242160%_
                (lambda (_%clause242190%_)
                  (let* ((_%$%e242191242198%_ _%clause242190%_)
                         (_%$%E242193242202%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; malformed clause"
                             _%stx242158%_
                             _%clause242190%_)))
                         (_%$%E242192242218%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242191242198%_)
                                (let ((_%$%e242194242206%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242191242198%_)))
                                  (let ((_%$%hd242195242209%_
                                         (##car _%$%e242194242206%_))
                                        (_%$%tl242196242211%_
                                         (##cdr _%$%e242194242206%_)))
                                    (let* ((_%hd242214%_ _%$%hd242195242209%_)
                                           (_%body242216%_
                                            _%$%tl242196242211%_))
                                      (if (and (##fast-call
                                                gx#stx-andmap
                                                gx#identifier?
                                                _%hd242214%_)
                                               (##fast-call
                                                gx#stx-list?
                                                _%body242216%_)
                                               (not (##fast-call
                                                     gx#stx-null?
                                                     _%body242216%_)))
                                          (##fast-call
                                           gx#stx-wrap-source
                                           (cons (##fast-call
                                                  gx#stx-map1
                                                  identity
                                                  _%hd242214%_)
                                                 _%body242216%_)
                                           (##fast-call
                                            gx#stx-source
                                            _%clause242190%_))
                                          (_%$%E242193242202%_)))))
                                (_%$%E242193242202%_)))))
                    (_%$%E242192242218%_)))))
        (let* ((_%$%e242161242168%_ _%stx242158%_)
               (_%$%E242163242172%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e242161242168%_)))
               (_%$%E242162242186%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e242161242168%_)
                      (let ((_%$%e242164242176%_
                             (##fast-call gx#syntax-e _%$%e242161242168%_)))
                        (let ((_%$%hd242165242179%_
                               (##car _%$%e242164242176%_))
                              (_%$%tl242166242181%_
                               (##cdr _%$%e242164242176%_)))
                          (let ((_%clauses242184%_ _%$%tl242166242181%_))
                            (if (##fast-call gx#stx-list? _%clauses242184%_)
                                (##fast-call
                                 gx#core-cons
                                 '%#case-lambda
                                 (##fast-call
                                  gx#stx-map1
                                  _%generate242160%_
                                  _%clauses242184%_))
                                (_%$%E242163242172%_)))))
                      (_%$%E242163242172%_)))))
          (_%$%E242162242186%_)))))
  (define gx#macro-expand-let-values__%
    (lambda (_%stx242015%_ _%form242016%_)
      (letrec ((_%generate242018%_
                (lambda (_%bind242061%_)
                  (let* ((_%$%e242062242082%_ _%bind242061%_)
                         (_%$%E242071242086%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; malformed binding"
                             _%stx242015%_
                             _%bind242061%_)))
                         (_%$%E242064242120%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242062242082%_)
                                (let ((_%$%e242072242090%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242062242082%_)))
                                  (let ((_%$%hd242073242093%_
                                         (##car _%$%e242072242090%_))
                                        (_%$%tl242074242095%_
                                         (##cdr _%$%e242072242090%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%hd242073242093%_)
                                        (let ((_%$%e242078242098%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%hd242073242093%_)))
                                          (let ((_%$%hd242079242101%_
                                                 (##car _%$%e242078242098%_))
                                                (_%$%tl242080242103%_
                                                 (##cdr _%$%e242078242098%_)))
                                            (let ((_%id242106%_
                                                   _%$%hd242079242101%_))
                                              (if (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl242080242103%_)
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl242074242095%_)
                                                      (let ((_%$%e242075242108%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%tl242074242095%_)))
                                                        (let ((_%$%hd242076242111%_
                                                               (##car _%$%e242075242108%_))
                                                              (_%$%tl242077242113%_
                                                               (##cdr _%$%e242075242108%_)))
                                                          (let* ((_%expr242116%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd242076242111%_)
                         (_%props242118%_ _%$%tl242077242113%_))
                    (if (and (##fast-call gx#identifier? _%id242106%_)
                             (##fast-call gx#stx-plist?__0 _%props242118%_))
                        (cons (cons _%id242106%_ '())
                              (cons _%expr242116%_ _%props242118%_))
                        (_%$%E242071242086%_)))))
              (_%$%E242071242086%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E242071242086%_)))))
                                        (_%$%E242071242086%_))))
                                (_%$%E242071242086%_))))
                         (_%$%E242063242144%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e242062242082%_)
                                (let ((_%$%e242065242124%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e242062242082%_)))
                                  (let ((_%$%hd242066242127%_
                                         (##car _%$%e242065242124%_))
                                        (_%$%tl242067242129%_
                                         (##cdr _%$%e242065242124%_)))
                                    (let ((_%ids242132%_ _%$%hd242066242127%_))
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%tl242067242129%_)
                                          (let ((_%$%e242068242134%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%tl242067242129%_)))
                                            (let ((_%$%hd242069242137%_
                                                   (##car _%$%e242068242134%_))
                                                  (_%$%tl242070242139%_
                                                   (##cdr _%$%e242068242134%_)))
                                              (let ((_%expr242142%_
                                                     _%$%hd242069242137%_))
                                                (if (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl242070242139%_)
                                                    (if (##fast-call
                                                         gx#stx-andmap
                                                         gx#identifier?
                                                         _%ids242132%_)
                                                        (cons (##fast-call
                                                               gx#stx-map1
                                                               identity
                                                               _%ids242132%_)
                                                              (cons _%expr242142%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (_%$%E242064242120%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E242064242120%_)))))
                                          (_%$%E242064242120%_)))))
                                (_%$%E242064242120%_)))))
                    (_%$%E242063242144%_)))))
        (let* ((_%$%e242019242029%_ _%stx242015%_)
               (_%$%E242021242033%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e242019242029%_)))
               (_%$%E242020242057%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e242019242029%_)
                      (let ((_%$%e242022242037%_
                             (##fast-call gx#syntax-e _%$%e242019242029%_)))
                        (let ((_%$%hd242023242040%_
                               (##car _%$%e242022242037%_))
                              (_%$%tl242024242042%_
                               (##cdr _%$%e242022242037%_)))
                          (if (##fast-call gx#stx-pair? _%$%tl242024242042%_)
                              (let ((_%$%e242025242045%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl242024242042%_)))
                                (let ((_%$%hd242026242048%_
                                       (##car _%$%e242025242045%_))
                                      (_%$%tl242027242050%_
                                       (##cdr _%$%e242025242045%_)))
                                  (let* ((_%hd242053%_ _%$%hd242026242048%_)
                                         (_%body242055%_ _%$%tl242027242050%_))
                                    (if (and (##fast-call
                                              gx#stx-list?
                                              _%hd242053%_)
                                             (##fast-call
                                              gx#stx-list?
                                              _%body242055%_)
                                             (not (##fast-call
                                                   gx#stx-null?
                                                   _%body242055%_)))
                                        (gx#core-cons*
                                         _%form242016%_
                                         (##fast-call
                                          gx#stx-map1
                                          _%generate242018%_
                                          _%hd242053%_)
                                         _%body242055%_)
                                        (_%$%E242021242033%_)))))
                              (_%$%E242021242033%_))))
                      (_%$%E242021242033%_)))))
          (_%$%E242020242057%_)))))
  (define gx#macro-expand-let-values__0
    (lambda (_%stx242151%_)
      (let ((_%form242153%_ '%#let-values))
        (gx#macro-expand-let-values__% _%stx242151%_ _%form242153%_))))
  (define gx#macro-expand-let-values
    (lambda (_g245167_ #!optional (_g245168_ '#!missing-argument))
      (cond ((##eq? _g245168_ '#!missing-argument)
             (gx#macro-expand-let-values__0 _g245167_))
            (else (gx#macro-expand-let-values__% _g245167_ _g245168_)))))
  (define gx#macro-expand-letrec-values
    (lambda (_%stx242012%_)
      (gx#macro-expand-let-values__% _%stx242012%_ '%#letrec-values)))
  (define gx#macro-expand-letrec*-values
    (lambda (_%stx242010%_)
      (gx#macro-expand-let-values__% _%stx242010%_ '%#letrec*-values)))
  (define gx#macro-expand-if
    (lambda (_%stx241901%_)
      (let* ((_%$%e241902241928%_ _%stx241901%_)
             (_%$%E241914241932%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e241902241928%_)))
             (_%$%E241904241974%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e241902241928%_)
                    (let ((_%$%e241915241936%_
                           (##fast-call gx#syntax-e _%$%e241902241928%_)))
                      (let ((_%$%hd241916241939%_ (##car _%$%e241915241936%_))
                            (_%$%tl241917241941%_ (##cdr _%$%e241915241936%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl241917241941%_)
                            (let ((_%$%e241918241944%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl241917241941%_)))
                              (let ((_%$%hd241919241947%_
                                     (##car _%$%e241918241944%_))
                                    (_%$%tl241920241949%_
                                     (##cdr _%$%e241918241944%_)))
                                (let ((_%test241952%_ _%$%hd241919241947%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl241920241949%_)
                                      (let ((_%$%e241921241954%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl241920241949%_)))
                                        (let ((_%$%hd241922241957%_
                                               (##car _%$%e241921241954%_))
                                              (_%$%tl241923241959%_
                                               (##cdr _%$%e241921241954%_)))
                                          (let ((_%K241962%_
                                                 _%$%hd241922241957%_))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl241923241959%_)
                                                (let ((_%$%e241924241964%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl241923241959%_)))
                                                  (let ((_%$%hd241925241967%_
                                                         (##car _%$%e241924241964%_))
                                                        (_%$%tl241926241969%_
                                                         (##cdr _%$%e241924241964%_)))
                                                    (let ((_%E241972%_
                                                           _%$%hd241925241967%_))
                                                      (if (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl241926241969%_)
                                                          (gx#core-list
                                                           '%#if
                                                           _%test241952%_
                                                           _%K241962%_
                                                           _%E241972%_)
                                                          (_%$%E241914241932%_)))))
                                                (_%$%E241914241932%_)))))
                                      (_%$%E241914241932%_)))))
                            (_%$%E241914241932%_))))
                    (_%$%E241914241932%_))))
             (_%$%E241903242006%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e241902241928%_)
                    (let ((_%$%e241905241978%_
                           (##fast-call gx#syntax-e _%$%e241902241928%_)))
                      (let ((_%$%hd241906241981%_ (##car _%$%e241905241978%_))
                            (_%$%tl241907241983%_ (##cdr _%$%e241905241978%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl241907241983%_)
                            (let ((_%$%e241908241986%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl241907241983%_)))
                              (let ((_%$%hd241909241989%_
                                     (##car _%$%e241908241986%_))
                                    (_%$%tl241910241991%_
                                     (##cdr _%$%e241908241986%_)))
                                (let ((_%test241994%_ _%$%hd241909241989%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl241910241991%_)
                                      (let ((_%$%e241911241996%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl241910241991%_)))
                                        (let ((_%$%hd241912241999%_
                                               (##car _%$%e241911241996%_))
                                              (_%$%tl241913242001%_
                                               (##cdr _%$%e241911241996%_)))
                                          (let ((_%K242004%_
                                                 _%$%hd241912241999%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl241913242001%_)
                                                (gx#core-list
                                                 '%#if
                                                 _%test241994%_
                                                 _%K242004%_
                                                 '#!void)
                                                (_%$%E241904241974%_)))))
                                      (_%$%E241904241974%_)))))
                            (_%$%E241904241974%_))))
                    (_%$%E241904241974%_)))))
        (_%$%E241903242006%_))))
  (define gx#free-identifier=?
    (lambda (_%xid241898%_ _%yid241899%_)
      (gx#compile-resolved-identifier=?
       _%xid241898%_
       _%yid241899%_
       (##fast-call gx#resolve-identifier__0 _%xid241898%_)
       (##fast-call gx#resolve-identifier__0 _%yid241899%_))))
  (define gx#compile-resolved-identifier=?
    (lambda (_%xid241884%_ _%yid241885%_ _%xe241886%_ _%ye241887%_)
      (if (and _%xe241886%_ _%ye241887%_)
          (let ((_%$e241890%_ (eq? _%xe241886%_ _%ye241887%_)))
            (if _%$e241890%_
                _%$e241890%_
                (if (##structure-instance-of? _%xe241886%_ 'gx#binding::t)
                    (if (##structure-instance-of? _%ye241887%_ 'gx#binding::t)
                        (eq? (##unchecked-structure-ref
                              _%xe241886%_
                              '1
                              '#f
                              '#f)
                             (##unchecked-structure-ref
                              _%ye241887%_
                              '1
                              '#f
                              '#f))
                        '#f)
                    '#f)))
          (if (or _%xe241886%_ _%ye241887%_)
              '#f
              (##fast-call gx#stx-eq? _%xid241884%_ _%yid241885%_)))))
  (define gx#bound-identifier=?
    (lambda (_%xid241865%_ _%yid241866%_)
      (letrec ((_%context241868%_
                (lambda (_%e241882%_)
                  (if (##structure-direct-instance-of?
                       _%e241882%_
                       'gx#syntax-quote::t)
                      (##unchecked-structure-ref _%e241882%_ '3 '#f '#f)
                      (gx#current-expander-context))))
               (_%marks241869%_
                (lambda (_%e241877%_)
                  (if (symbol? _%e241877%_)
                      '()
                      (if (##structure-direct-instance-of?
                           _%e241877%_
                           'gx#identifier-wrap::t)
                          (##unchecked-structure-ref _%e241877%_ '3 '#f '#f)
                          (##unchecked-structure-ref
                           _%e241877%_
                           '4
                           '#f
                           '#f)))))
               (_%unwrap241870%_
                (lambda (_%e241875%_)
                  (if (symbol? _%e241875%_)
                      _%e241875%_
                      (##fast-call gx#syntax-local-unwrap _%e241875%_)))))
        (let ((_%x241872%_ (_%unwrap241870%_ _%xid241865%_))
              (_%y241873%_ (_%unwrap241870%_ _%yid241866%_)))
          (if (##fast-call gx#stx-eq? _%x241872%_ _%y241873%_)
              (if (eq? (_%context241868%_ _%x241872%_)
                       (_%context241868%_ _%y241873%_))
                  (equal? (_%marks241869%_ _%x241872%_)
                          (_%marks241869%_ _%y241873%_))
                  '#f)
              '#f)))))
  (define gx#underscore?
    (lambda (_%stx241863%_)
      (if (##fast-call gx#identifier? _%stx241863%_)
          (##fast-call gx#core-identifier=? _%stx241863%_ '_)
          '#f)))
  (define gx#ellipsis?
    (lambda (_%stx241861%_)
      (if (##fast-call gx#identifier? _%stx241861%_)
          (##fast-call gx#core-identifier=? _%stx241861%_ '...)
          '#f)))
  (define gx#check-duplicate-identifiers__%
    (lambda (_%stx241804%_ _%where241805%_)
      (let _%lp241807%_ ((_%rest241809%_
                          (##fast-call gx#syntax->list _%stx241804%_)))
        (let* ((_%$%rest241810241818%_ _%rest241809%_)
               (_%$%else241812241826%_ (lambda () '#t))
               (_%$%K241814241839%_
                (lambda (_%rest241829%_ _%hd241830%_)
                  (if (##fast-call gx#identifier? _%hd241830%_)
                      (if (##fast-call
                           find
                           (lambda (_%$%g241832241834%_)
                             (gx#bound-identifier=?
                              _%$%g241832241834%_
                              _%hd241830%_))
                           _%rest241829%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Duplicate identifier"
                           _%where241805%_
                           _%hd241830%_)
                          (_%lp241807%_ _%rest241829%_))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad identifier"
                       _%where241805%_
                       _%hd241830%_)))))
          (if (pair? _%$%rest241810241818%_)
              (let ((_%$%hd241815241842%_ (##car _%$%rest241810241818%_))
                    (_%$%tl241816241844%_ (##cdr _%$%rest241810241818%_)))
                (let* ((_%hd241847%_ _%$%hd241815241842%_)
                       (_%rest241849%_ _%$%tl241816241844%_))
                  (_%$%K241814241839%_ _%rest241849%_ _%hd241847%_)))
              (_%$%else241812241826%_))))))
  (define gx#check-duplicate-identifiers__0
    (lambda (_%stx241854%_)
      (let ((_%where241856%_ _%stx241854%_))
        (gx#check-duplicate-identifiers__% _%stx241854%_ _%where241856%_))))
  (define gx#check-duplicate-identifiers
    (lambda (_g245169_ #!optional (_g245170_ '#!missing-argument))
      (cond ((##eq? _g245170_ '#!missing-argument)
             (gx#check-duplicate-identifiers__0 _g245169_))
            (else (gx#check-duplicate-identifiers__% _g245169_ _g245170_)))))
  (define gx#core-bind-values?
    (lambda (_%stx241796%_)
      (##fast-call
       gx#stx-andmap
       (lambda (_%x241798%_)
         (let ((_%$e241800%_ (##fast-call gx#identifier? _%x241798%_)))
           (if _%$e241800%_
               _%$e241800%_
               (##fast-call gx#stx-false? _%x241798%_))))
       _%stx241796%_)))
  (define gx#core-bind-values!__%
    (lambda (_%stx241760%_ _%rebind?241761%_ _%phi241762%_ _%ctx241763%_)
      (##fast-call
       gx#stx-for-each1
       (lambda (_%id241765%_)
         (if (##fast-call gx#identifier? _%id241765%_)
             (gx#core-bind-runtime!__%
              _%id241765%_
              _%rebind?241761%_
              _%phi241762%_
              _%ctx241763%_)
             '#!void))
       _%stx241760%_)))
  (define gx#core-bind-values!__0
    (lambda (_%stx241770%_)
      (let* ((_%rebind?241772%_ '#f)
             (_%phi241774%_ (gx#current-expander-phi))
             (_%ctx241776%_ (gx#current-expander-context)))
        (gx#core-bind-values!__%
         _%stx241770%_
         _%rebind?241772%_
         _%phi241774%_
         _%ctx241776%_))))
  (define gx#core-bind-values!__1
    (lambda (_%stx241778%_ _%rebind?241779%_)
      (let* ((_%phi241781%_ (gx#current-expander-phi))
             (_%ctx241783%_ (gx#current-expander-context)))
        (gx#core-bind-values!__%
         _%stx241778%_
         _%rebind?241779%_
         _%phi241781%_
         _%ctx241783%_))))
  (define gx#core-bind-values!__2
    (lambda (_%stx241785%_ _%rebind?241786%_ _%phi241787%_)
      (let ((_%ctx241789%_ (gx#current-expander-context)))
        (gx#core-bind-values!__%
         _%stx241785%_
         _%rebind?241786%_
         _%phi241787%_
         _%ctx241789%_))))
  (define gx#core-bind-values!
    (lambda (_g245171_
             #!optional
             (_g245172_ '#!missing-argument)
             (_g245173_ '#!missing-argument)
             (_g245174_ '#!missing-argument))
      (cond ((##eq? _g245172_ '#!missing-argument)
             (gx#core-bind-values!__0 _g245171_))
            ((##eq? _g245173_ '#!missing-argument)
             (gx#core-bind-values!__1 _g245171_ _g245172_))
            ((##eq? _g245174_ '#!missing-argument)
             (gx#core-bind-values!__2 _g245171_ _g245172_ _g245173_))
            (else
             (gx#core-bind-values!__%
              _g245171_
              _g245172_
              _g245173_
              _g245174_)))))
  (define gx#core-quote-bind-values
    (lambda (_%stx241755%_)
      (##fast-call
       gx#stx-map1
       (lambda (_%x241757%_)
         (if (##fast-call gx#identifier? _%x241757%_)
             (##fast-call gx#core-quote-syntax__0 _%x241757%_)
             '#f))
       _%stx241755%_)))
  (define gx#core-runtime-ref?
    (lambda (_%stx241748%_)
      (if (##fast-call gx#identifier? _%stx241748%_)
          (let* ((_%bind241750%_
                  (##fast-call gx#resolve-identifier__0 _%stx241748%_))
                 (_%$e241752%_ (not _%bind241750%_)))
            (if _%$e241752%_
                _%$e241752%_
                (##structure-instance-of?
                 _%bind241750%_
                 'gx#runtime-binding::t)))
          '#f)))
  (define gx#core-quote-runtime-ref
    (lambda (_%id241727%_ _%form241728%_)
      (let* ((_%sealed241730%_
              (##fast-call gx#sealed-syntax-unwrap _%id241727%_))
             (_%ref241732%_
              (if _%sealed241730%_
                  (##structure
                   gx#syntax-quote::t
                   (##unchecked-structure-ref _%sealed241730%_ '1 '#f '#f)
                   (##unchecked-structure-ref _%sealed241730%_ '2 '#f '#f)
                   (##unchecked-structure-ref _%sealed241730%_ '3 '#f '#f)
                   (##unchecked-structure-ref _%sealed241730%_ '4 '#f '#f)
                   '#f)
                  (##fast-call gx#core-quote-syntax__0 _%id241727%_)))
             (_%phi241734%_ (gx#current-expander-phi))
             (_%bind241739%_
              (##fast-call
               gx#resolve-identifier__1
               (let ((_%$e241736%_ _%sealed241730%_))
                 (if _%$e241736%_ _%$e241736%_ _%ref241732%_))
               _%phi241734%_)))
        (if (##structure-instance-of? _%bind241739%_ 'gx#runtime-binding::t)
            (let ()
              (##unchecked-structure-set!
               _%ref241732%_
               (if (fxzero? _%phi241734%_)
                   _%bind241739%_
                   (cons _%phi241734%_ _%bind241739%_))
               '5
               '#f
               '#f)
              _%ref241732%_)
            (if _%bind241739%_
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; not a runtime binding"
                 _%form241728%_
                 _%id241727%_)
                (if (or (gx#core-context-rebind?__%
                         (##fast-call gx#core-context-top__0))
                        (##fast-call
                         gx#core-extern-symbol?
                         (##fast-call gx#stx-e _%id241727%_)))
                    _%ref241732%_
                    (gx#raise-syntax-error
                     '#f
                     '"Reference to unbound identifier"
                     _%form241728%_
                     _%id241727%_)))))))
  (define gx#core-bind-runtime!__%
    (lambda (_%id241682%_ _%rebind?241683%_ _%phi241684%_ _%ctx241685%_)
      (let* ((_%key241687%_ (##fast-call gx#core-identifier-key _%id241682%_))
             (_%eid241689%_
              (gx#make-binding-id__%
               _%key241687%_
               '#f
               _%phi241684%_
               _%ctx241685%_))
             (_%bind241695%_
              (if (##structure-instance-of?
                   _%ctx241685%_
                   'gx#module-context::t)
                  (let ((__obj245143
                         (##structure
                          gx#module-binding::t
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f)))
                    (##fast-call
                     gx#module-binding:::init!
                     __obj245143
                     _%eid241689%_
                     _%key241687%_
                     _%phi241684%_
                     _%ctx241685%_)
                    __obj245143)
                  (if (##structure-instance-of?
                       _%ctx241685%_
                       'gx#top-context::t)
                      (let ((__obj245142
                             (##structure
                              gx#top-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (gx#top-binding:::init!
                         __obj245142
                         _%eid241689%_
                         _%key241687%_
                         _%phi241684%_)
                        __obj245142)
                      (if (##structure-instance-of?
                           _%ctx241685%_
                           'gx#local-context::t)
                          (let ((__obj245141
                                 (##structure
                                  gx#local-binding::t
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f)))
                            (gx#local-binding:::init!
                             __obj245141
                             _%eid241689%_
                             _%key241687%_
                             _%phi241684%_)
                            __obj245141)
                          (let ((__obj245140
                                 (##structure
                                  gx#runtime-binding::t
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f)))
                            (gx#runtime-binding:::init!
                             __obj245140
                             _%eid241689%_
                             _%key241687%_
                             _%phi241684%_)
                            __obj245140))))))
        (##fast-call
         gx#bind-identifier!__%
         _%id241682%_
         _%bind241695%_
         _%rebind?241683%_
         _%phi241684%_
         _%ctx241685%_))))
  (define gx#core-bind-runtime!__0
    (lambda (_%id241701%_)
      (let* ((_%rebind?241703%_ '#f)
             (_%phi241705%_ (gx#current-expander-phi))
             (_%ctx241707%_ (gx#current-expander-context)))
        (gx#core-bind-runtime!__%
         _%id241701%_
         _%rebind?241703%_
         _%phi241705%_
         _%ctx241707%_))))
  (define gx#core-bind-runtime!__1
    (lambda (_%id241709%_ _%rebind?241710%_)
      (let* ((_%phi241712%_ (gx#current-expander-phi))
             (_%ctx241714%_ (gx#current-expander-context)))
        (gx#core-bind-runtime!__%
         _%id241709%_
         _%rebind?241710%_
         _%phi241712%_
         _%ctx241714%_))))
  (define gx#core-bind-runtime!__2
    (lambda (_%id241716%_ _%rebind?241717%_ _%phi241718%_)
      (let ((_%ctx241720%_ (gx#current-expander-context)))
        (gx#core-bind-runtime!__%
         _%id241716%_
         _%rebind?241717%_
         _%phi241718%_
         _%ctx241720%_))))
  (define gx#core-bind-runtime!
    (lambda (_g245175_
             #!optional
             (_g245176_ '#!missing-argument)
             (_g245177_ '#!missing-argument)
             (_g245178_ '#!missing-argument))
      (cond ((##eq? _g245176_ '#!missing-argument)
             (gx#core-bind-runtime!__0 _g245175_))
            ((##eq? _g245177_ '#!missing-argument)
             (gx#core-bind-runtime!__1 _g245175_ _g245176_))
            ((##eq? _g245178_ '#!missing-argument)
             (gx#core-bind-runtime!__2 _g245175_ _g245176_ _g245177_))
            (else
             (gx#core-bind-runtime!__%
              _g245175_
              _g245176_
              _g245177_
              _g245178_)))))
  (define gx#core-bind-runtime-reference!__%
    (lambda (_%id241634%_
             _%eid241635%_
             _%rebind?241636%_
             _%phi241637%_
             _%ctx241638%_)
      (let* ((_%key241640%_ (##fast-call gx#core-identifier-key _%id241634%_))
             (_%bind241645%_
              (if (##structure-instance-of?
                   _%ctx241638%_
                   'gx#module-context::t)
                  (let ((__obj245146
                         (##structure
                          gx#module-binding::t
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f)))
                    (##fast-call
                     gx#module-binding:::init!
                     __obj245146
                     _%eid241635%_
                     _%key241640%_
                     _%phi241637%_
                     _%ctx241638%_)
                    __obj245146)
                  (if (##structure-instance-of?
                       _%ctx241638%_
                       'gx#top-context::t)
                      (let ((__obj245145
                             (##structure
                              gx#top-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (gx#top-binding:::init!
                         __obj245145
                         _%eid241635%_
                         _%key241640%_
                         _%phi241637%_)
                        __obj245145)
                      (let ((__obj245144
                             (##structure
                              gx#runtime-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (gx#runtime-binding:::init!
                         __obj245144
                         _%eid241635%_
                         _%key241640%_
                         _%phi241637%_)
                        __obj245144)))))
        (##fast-call
         gx#bind-identifier!__%
         _%id241634%_
         _%bind241645%_
         _%rebind?241636%_
         _%phi241637%_
         _%ctx241638%_))))
  (define gx#core-bind-runtime-reference!__0
    (lambda (_%id241651%_ _%eid241652%_)
      (let* ((_%rebind?241654%_ '#f)
             (_%phi241656%_ (gx#current-expander-phi))
             (_%ctx241658%_ (gx#current-expander-context)))
        (gx#core-bind-runtime-reference!__%
         _%id241651%_
         _%eid241652%_
         _%rebind?241654%_
         _%phi241656%_
         _%ctx241658%_))))
  (define gx#core-bind-runtime-reference!__1
    (lambda (_%id241660%_ _%eid241661%_ _%rebind?241662%_)
      (let* ((_%phi241664%_ (gx#current-expander-phi))
             (_%ctx241666%_ (gx#current-expander-context)))
        (gx#core-bind-runtime-reference!__%
         _%id241660%_
         _%eid241661%_
         _%rebind?241662%_
         _%phi241664%_
         _%ctx241666%_))))
  (define gx#core-bind-runtime-reference!__2
    (lambda (_%id241668%_ _%eid241669%_ _%rebind?241670%_ _%phi241671%_)
      (let ((_%ctx241673%_ (gx#current-expander-context)))
        (gx#core-bind-runtime-reference!__%
         _%id241668%_
         _%eid241669%_
         _%rebind?241670%_
         _%phi241671%_
         _%ctx241673%_))))
  (define gx#core-bind-runtime-reference!
    (lambda (_g245179_
             _g245180_
             #!optional
             (_g245181_ '#!missing-argument)
             (_g245182_ '#!missing-argument)
             (_g245183_ '#!missing-argument))
      (cond ((##eq? _g245181_ '#!missing-argument)
             (gx#core-bind-runtime-reference!__0 _g245179_ _g245180_))
            ((##eq? _g245182_ '#!missing-argument)
             (gx#core-bind-runtime-reference!__1
              _g245179_
              _g245180_
              _g245181_))
            ((##eq? _g245183_ '#!missing-argument)
             (gx#core-bind-runtime-reference!__2
              _g245179_
              _g245180_
              _g245181_
              _g245182_))
            (else
             (gx#core-bind-runtime-reference!__%
              _g245179_
              _g245180_
              _g245181_
              _g245182_
              _g245183_)))))
  (define gx#core-bind-extern!__%
    (lambda (_%id241594%_
             _%eid241595%_
             _%rebind?241596%_
             _%phi241597%_
             _%ctx241598%_)
      (##fast-call
       gx#bind-identifier!__%
       _%id241594%_
       (let ((__obj245147
              (##structure gx#extern-binding::t '#f '#f '#f '#f '#f '#f '#f)))
         (gx#extern-binding:::init!
          __obj245147
          _%eid241595%_
          (##fast-call gx#core-identifier-key _%id241594%_)
          _%phi241597%_)
         __obj245147)
       _%rebind?241596%_
       _%phi241597%_
       _%ctx241598%_)))
  (define gx#core-bind-extern!__0
    (lambda (_%id241603%_ _%eid241604%_)
      (let* ((_%rebind?241606%_ '#f)
             (_%phi241608%_ (gx#current-expander-phi))
             (_%ctx241610%_ (gx#current-expander-context)))
        (gx#core-bind-extern!__%
         _%id241603%_
         _%eid241604%_
         _%rebind?241606%_
         _%phi241608%_
         _%ctx241610%_))))
  (define gx#core-bind-extern!__1
    (lambda (_%id241612%_ _%eid241613%_ _%rebind?241614%_)
      (let* ((_%phi241616%_ (gx#current-expander-phi))
             (_%ctx241618%_ (gx#current-expander-context)))
        (gx#core-bind-extern!__%
         _%id241612%_
         _%eid241613%_
         _%rebind?241614%_
         _%phi241616%_
         _%ctx241618%_))))
  (define gx#core-bind-extern!__2
    (lambda (_%id241620%_ _%eid241621%_ _%rebind?241622%_ _%phi241623%_)
      (let ((_%ctx241625%_ (gx#current-expander-context)))
        (gx#core-bind-extern!__%
         _%id241620%_
         _%eid241621%_
         _%rebind?241622%_
         _%phi241623%_
         _%ctx241625%_))))
  (define gx#core-bind-extern!
    (lambda (_g245184_
             _g245185_
             #!optional
             (_g245186_ '#!missing-argument)
             (_g245187_ '#!missing-argument)
             (_g245188_ '#!missing-argument))
      (cond ((##eq? _g245186_ '#!missing-argument)
             (gx#core-bind-extern!__0 _g245184_ _g245185_))
            ((##eq? _g245187_ '#!missing-argument)
             (gx#core-bind-extern!__1 _g245184_ _g245185_ _g245186_))
            ((##eq? _g245188_ '#!missing-argument)
             (gx#core-bind-extern!__2 _g245184_ _g245185_ _g245186_ _g245187_))
            (else
             (gx#core-bind-extern!__%
              _g245184_
              _g245185_
              _g245186_
              _g245187_
              _g245188_)))))
  (define gx#core-bind-syntax!__%
    (lambda (_%id241548%_
             _%e241549%_
             _%rebind?241550%_
             _%phi241551%_
             _%ctx241552%_)
      (##fast-call
       gx#bind-identifier!__%
       _%id241548%_
       (let ((_%key241557%_ (##fast-call gx#core-identifier-key _%id241548%_))
             (_%e241558%_
              (if (or (##structure-instance-of? _%e241549%_ 'gx#expander::t)
                      (##structure-instance-of?
                       _%e241549%_
                       'gx#expander-context::t))
                  _%e241549%_
                  (##structure
                   gx#user-expander::t
                   _%e241549%_
                   _%ctx241552%_
                   _%phi241551%_))))
         (let ((__obj245148
                (##structure gx#syntax-binding::t '#f '#f '#f '#f '#f)))
           (##fast-call
            gx#syntax-binding:::init!
            __obj245148
            (gx#make-binding-id__%
             _%key241557%_
             '#t
             _%phi241551%_
             _%ctx241552%_)
            _%key241557%_
            _%phi241551%_
            _%e241558%_)
           __obj245148))
       _%rebind?241550%_
       _%phi241551%_
       _%ctx241552%_)))
  (define gx#core-bind-syntax!__0
    (lambda (_%id241563%_ _%e241564%_)
      (let* ((_%rebind?241566%_ '#f)
             (_%phi241568%_ (gx#current-expander-phi))
             (_%ctx241570%_ (gx#current-expander-context)))
        (gx#core-bind-syntax!__%
         _%id241563%_
         _%e241564%_
         _%rebind?241566%_
         _%phi241568%_
         _%ctx241570%_))))
  (define gx#core-bind-syntax!__1
    (lambda (_%id241572%_ _%e241573%_ _%rebind?241574%_)
      (let* ((_%phi241576%_ (gx#current-expander-phi))
             (_%ctx241578%_ (gx#current-expander-context)))
        (gx#core-bind-syntax!__%
         _%id241572%_
         _%e241573%_
         _%rebind?241574%_
         _%phi241576%_
         _%ctx241578%_))))
  (define gx#core-bind-syntax!__2
    (lambda (_%id241580%_ _%e241581%_ _%rebind?241582%_ _%phi241583%_)
      (let ((_%ctx241585%_ (gx#current-expander-context)))
        (gx#core-bind-syntax!__%
         _%id241580%_
         _%e241581%_
         _%rebind?241582%_
         _%phi241583%_
         _%ctx241585%_))))
  (define gx#core-bind-syntax!
    (lambda (_g245189_
             _g245190_
             #!optional
             (_g245191_ '#!missing-argument)
             (_g245192_ '#!missing-argument)
             (_g245193_ '#!missing-argument))
      (cond ((##eq? _g245191_ '#!missing-argument)
             (gx#core-bind-syntax!__0 _g245189_ _g245190_))
            ((##eq? _g245192_ '#!missing-argument)
             (gx#core-bind-syntax!__1 _g245189_ _g245190_ _g245191_))
            ((##eq? _g245193_ '#!missing-argument)
             (gx#core-bind-syntax!__2 _g245189_ _g245190_ _g245191_ _g245192_))
            (else
             (gx#core-bind-syntax!__%
              _g245189_
              _g245190_
              _g245191_
              _g245192_
              _g245193_)))))
  (define gx#core-bind-root-syntax!__%
    (lambda (_%id241531%_ _%e241532%_ _%rebind?241533%_)
      (gx#core-bind-syntax!__%
       _%id241531%_
       _%e241532%_
       _%rebind?241533%_
       '0
       (##fast-call gx#core-context-root__0))))
  (define gx#core-bind-root-syntax!__0
    (lambda (_%id241538%_ _%e241539%_)
      (let ((_%rebind?241541%_ '#f))
        (gx#core-bind-root-syntax!__%
         _%id241538%_
         _%e241539%_
         _%rebind?241541%_))))
  (define gx#core-bind-root-syntax!
    (lambda (_g245194_ _g245195_ #!optional (_g245196_ '#!missing-argument))
      (cond ((##eq? _g245196_ '#!missing-argument)
             (gx#core-bind-root-syntax!__0 _g245194_ _g245195_))
            (else
             (gx#core-bind-root-syntax!__% _g245194_ _g245195_ _g245196_)))))
  (define gx#core-bind-alias!__%
    (lambda (_%id241489%_
             _%alias-id241490%_
             _%rebind?241491%_
             _%phi241492%_
             _%ctx241493%_)
      (##fast-call
       gx#bind-identifier!__%
       _%id241489%_
       (let* ((_%key241495%_ (##fast-call gx#core-identifier-key _%id241489%_))
              (__obj245149
               (##structure gx#alias-binding::t '#f '#f '#f '#f '#f)))
         (##fast-call
          gx#alias-binding:::init!
          __obj245149
          (gx#make-binding-id__% _%key241495%_ '#t _%phi241492%_ _%ctx241493%_)
          _%key241495%_
          _%phi241492%_
          _%alias-id241490%_)
         __obj245149)
       _%rebind?241491%_
       _%phi241492%_
       _%ctx241493%_)))
  (define gx#core-bind-alias!__0
    (lambda (_%id241500%_ _%alias-id241501%_)
      (let* ((_%rebind?241503%_ '#f)
             (_%phi241505%_ (gx#current-expander-phi))
             (_%ctx241507%_ (gx#current-expander-context)))
        (gx#core-bind-alias!__%
         _%id241500%_
         _%alias-id241501%_
         _%rebind?241503%_
         _%phi241505%_
         _%ctx241507%_))))
  (define gx#core-bind-alias!__1
    (lambda (_%id241509%_ _%alias-id241510%_ _%rebind?241511%_)
      (let* ((_%phi241513%_ (gx#current-expander-phi))
             (_%ctx241515%_ (gx#current-expander-context)))
        (gx#core-bind-alias!__%
         _%id241509%_
         _%alias-id241510%_
         _%rebind?241511%_
         _%phi241513%_
         _%ctx241515%_))))
  (define gx#core-bind-alias!__2
    (lambda (_%id241517%_ _%alias-id241518%_ _%rebind?241519%_ _%phi241520%_)
      (let ((_%ctx241522%_ (gx#current-expander-context)))
        (gx#core-bind-alias!__%
         _%id241517%_
         _%alias-id241518%_
         _%rebind?241519%_
         _%phi241520%_
         _%ctx241522%_))))
  (define gx#core-bind-alias!
    (lambda (_g245197_
             _g245198_
             #!optional
             (_g245199_ '#!missing-argument)
             (_g245200_ '#!missing-argument)
             (_g245201_ '#!missing-argument))
      (cond ((##eq? _g245199_ '#!missing-argument)
             (gx#core-bind-alias!__0 _g245197_ _g245198_))
            ((##eq? _g245200_ '#!missing-argument)
             (gx#core-bind-alias!__1 _g245197_ _g245198_ _g245199_))
            ((##eq? _g245201_ '#!missing-argument)
             (gx#core-bind-alias!__2 _g245197_ _g245198_ _g245199_ _g245200_))
            (else
             (gx#core-bind-alias!__%
              _g245197_
              _g245198_
              _g245199_
              _g245200_
              _g245201_)))))
  (define gx#hidden-binding-counts (make-hash-table-eq 'weak-keys: '#t))
  (define gx#hidden-binding-id
    (lambda (_%name241480%_ _%ctx241481%_)
      (if (##structure-instance-of? _%ctx241481%_ 'gx#module-context::t)
          (let ((_%count241486%_
                 (fx+ (let ((_%$e241483%_
                             (##fast-call
                              hash-get
                              gx#hidden-binding-counts
                              _%ctx241481%_)))
                        (if _%$e241483%_ _%$e241483%_ '0))
                      '1)))
            (##fast-call
             hash-put!
             gx#hidden-binding-counts
             _%ctx241481%_
             _%count241486%_)
            (##string->uninterned-symbol
             (##string-append
              (if (##fast-call gx#generated-name? _%name241480%_)
                  (gx#generated-name-hint _%name241480%_)
                  (symbol->string _%name241480%_))
              '"-"
              (##number->string _%count241486%_))))
          (gensym _%name241480%_))))
  (define gx#generated-name-hint
    (lambda (_%name241468%_)
      (let* ((_%str241470%_ (symbol->string _%name241468%_))
             (_%start241472%_ (##string-contains _%str241470%_ '"$%")))
        (##string-append
         (substring _%str241470%_ '0 _%start241472%_)
         (list->string
          (filter (lambda (_%c241475%_)
                    (not (let ((_%$e241477%_ (eq? _%c241475%_ '#\%)))
                           (if _%$e241477%_
                               _%$e241477%_
                               (char-numeric? _%c241475%_)))))
                  (##string->list
                   (substring
                    _%str241470%_
                    (fx+ _%start241472%_ '2)
                    (##string-length _%str241470%_)))))))))
  (define gx#make-binding-id__%
    (lambda (_%key241418%_ _%syntax?241419%_ _%phi241420%_ _%ctx241421%_)
      (if (uninterned-symbol? _%key241418%_)
          (gx#hidden-binding-id 'L _%ctx241421%_)
          (if (pair? _%key241418%_)
              (gx#hidden-binding-id
               (if (uninterned-symbol? (##car _%key241418%_))
                   'L
                   (##car _%key241418%_))
               _%ctx241421%_)
              (if (and (##structure-instance-of?
                        _%ctx241421%_
                        'gx#module-context::t)
                       (##fast-call gx#generated-name? _%key241418%_))
                  (gx#hidden-binding-id _%key241418%_ _%ctx241421%_)
                  (if (##structure-instance-of?
                       _%ctx241421%_
                       'gx#top-context::t)
                      (let ((_%ns241427%_
                             (##fast-call
                              gx#core-context-namespace__%
                              _%ctx241421%_)))
                        (if (and (fxzero? _%phi241420%_)
                                 (not _%syntax?241419%_))
                            (if _%ns241427%_
                                (make-symbol__1
                                 _%ns241427%_
                                 '"#"
                                 _%key241418%_)
                                _%key241418%_)
                            (if _%syntax?241419%_
                                (make-symbol__1
                                 (let ((_%$e241431%_ _%ns241427%_))
                                   (if _%$e241431%_ _%$e241431%_ '""))
                                 '"[:"
                                 (number->string _%phi241420%_)
                                 '":]#"
                                 _%key241418%_)
                                (make-symbol__1
                                 (let ((_%$e241435%_ _%ns241427%_))
                                   (if _%$e241435%_ _%$e241435%_ '""))
                                 '"["
                                 (number->string _%phi241420%_)
                                 '"]#"
                                 _%key241418%_))))
                      (gensym _%key241418%_)))))))
  (define gx#make-binding-id__0
    (lambda (_%key241442%_)
      (let* ((_%syntax?241444%_ '#f)
             (_%phi241446%_ (gx#current-expander-phi))
             (_%ctx241448%_ (gx#current-expander-context)))
        (gx#make-binding-id__%
         _%key241442%_
         _%syntax?241444%_
         _%phi241446%_
         _%ctx241448%_))))
  (define gx#make-binding-id__1
    (lambda (_%key241450%_ _%syntax?241451%_)
      (let* ((_%phi241453%_ (gx#current-expander-phi))
             (_%ctx241455%_ (gx#current-expander-context)))
        (gx#make-binding-id__%
         _%key241450%_
         _%syntax?241451%_
         _%phi241453%_
         _%ctx241455%_))))
  (define gx#make-binding-id__2
    (lambda (_%key241457%_ _%syntax?241458%_ _%phi241459%_)
      (let ((_%ctx241461%_ (gx#current-expander-context)))
        (gx#make-binding-id__%
         _%key241457%_
         _%syntax?241458%_
         _%phi241459%_
         _%ctx241461%_))))
  (define gx#make-binding-id
    (lambda (_g245202_
             #!optional
             (_g245203_ '#!missing-argument)
             (_g245204_ '#!missing-argument)
             (_g245205_ '#!missing-argument))
      (cond ((##eq? _g245203_ '#!missing-argument)
             (gx#make-binding-id__0 _g245202_))
            ((##eq? _g245204_ '#!missing-argument)
             (gx#make-binding-id__1 _g245202_ _g245203_))
            ((##eq? _g245205_ '#!missing-argument)
             (gx#make-binding-id__2 _g245202_ _g245203_ _g245204_))
            (else
             (gx#make-binding-id__%
              _g245202_
              _g245203_
              _g245204_
              _g245205_))))))
