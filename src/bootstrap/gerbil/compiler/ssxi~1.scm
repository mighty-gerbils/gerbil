(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g490554_|
    (##structure
     gx#syntax-quote::t
     '@list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490559_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490566_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490576_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490578_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490580_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490582_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490584_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490586_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490588_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490590_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490592_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490619_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490621_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490623_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490625_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g490627_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gxc[:0:]#declare-inference-rules|
      (lambda (_%$stx482318%_)
        (let* ((_%$%g482322482363%_
                (lambda (_%$%g482323482359%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g482323482359%_))))
               (_%$%g482321482502%_
                (lambda (_%$%g482323482367%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g482323482367%_))
                      (let ((_%$%e482327482370%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g482323482367%_))))
                        (let ((_%$%hd482328482374%_
                               (##car _%$%e482327482370%_))
                              (_%$%tl482329482377%_
                               (##cdr _%$%e482327482370%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl482329482377%_))
                              (let ((_g490516_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl482329482377%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target482330482380%_
                                         (##values-ref _g490516_ 0))
                                        (_%$%tl482332482383%_
                                         (##values-ref _g490516_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl482332482383%_))
                                        (letrec ((_%$%loop482333482386%_
                                                  (lambda (_%$%hd482331482390%_
                                                           _%$%premise482337482393%_
                                                           _%$%head482338482394%_
                                                           _%$%name482339482395%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd482331482390%_))
                                                        (let ((_%$%e482334482397%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd482331482390%_))))
                  (let ((_%$%lp-hd482335482401%_ (##car _%$%e482334482397%_))
                        (_%$%lp-tl482336482404%_ (##cdr _%$%e482334482397%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd482335482401%_))
                        (let ((_%$%e482343482407%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd482335482401%_))))
                          (let ((_%$%hd482344482411%_
                                 (##car _%$%e482343482407%_))
                                (_%$%tl482345482414%_
                                 (##cdr _%$%e482343482407%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl482345482414%_))
                                (let ((_%$%e482346482417%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl482345482414%_))))
                                  (let ((_%$%hd482347482421%_
                                         (##car _%$%e482346482417%_))
                                        (_%$%tl482348482424%_
                                         (##cdr _%$%e482346482417%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair/null?
                                           _%$%tl482348482424%_))
                                        (let ((_g490517_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-split-splice
                                                  _%$%tl482348482424%_
                                                  '0))))
                                          (begin
                                            #!void
                                            (let ((_%$%target482349482427%_
                                                   (##values-ref _g490517_ 0))
                                                  (_%$%tl482351482430%_
                                                   (##values-ref _g490517_ 1)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-null?
                                                     _%$%tl482351482430%_))
                                                  (letrec ((_%$%loop482352482433%_
                                                            (lambda (_%$%hd482350482437%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%premise482356482440%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%hd482350482437%_))
                          (let ((_%$%e482353482442%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%hd482350482437%_))))
                            (let ((_%$%lp-hd482354482446%_
                                   (##car _%$%e482353482442%_))
                                  (_%$%lp-tl482355482449%_
                                   (##cdr _%$%e482353482442%_)))
                              (let ((__tmp490518
                                     (cons _%$%lp-hd482354482446%_
                                           _%$%premise482356482440%_)))
                                (declare (not safe))
                                (_%$%loop482352482433%_
                                 _%$%lp-tl482355482449%_
                                 __tmp490518))))
                          (let ((_%$%premise482357482452%_
                                 (reverse _%$%premise482356482440%_)))
                            (let ((__tmp490521
                                   (cons _%$%premise482357482452%_
                                         _%$%premise482337482393%_))
                                  (__tmp490520
                                   (cons _%$%hd482347482421%_
                                         _%$%head482338482394%_))
                                  (__tmp490519
                                   (cons _%$%hd482344482411%_
                                         _%$%name482339482395%_)))
                              (declare (not safe))
                              (_%$%loop482333482386%_
                               _%$%lp-tl482336482404%_
                               __tmp490521
                               __tmp490520
                               __tmp490519)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop482352482433%_
                                                       _%$%target482349482427%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g482322482363%_
                                                     _%$%g482323482367%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g482322482363%_
                                           _%$%g482323482367%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g482322482363%_ _%$%g482323482367%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g482322482363%_ _%$%g482323482367%_)))))
                (let ((_%$%premise482340482455%_
                       (reverse _%$%premise482337482393%_))
                      (_%$%head482341482457%_ (reverse _%$%head482338482394%_))
                      (_%$%name482342482458%_
                       (reverse _%$%name482339482395%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'let))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'rules))
                                    (cons (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'optimizer-info-inference-rules))
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'current-compile-optimizer-info))
                                                            '())
                                                      '()))
                                          '()))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (gx#syntax-check-splice-targets
                                   _%$%premise482340482455%_
                                   _%$%head482341482457%_
                                   _%$%name482342482458%_))
                                (let ((__tmp490522
                                       (lambda (_%$%g482479482486%_
                                                _%$%g482480482489%_
                                                _%$%g482481482491%_
                                                _%$%g482482482493%_)
                                         (cons (cons (let ()
                                                       (declare (not safe))
                                                       (gx#datum->syntax__0
                                                        '#f
                                                        'inference-add-rule!))
                                                     (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#datum->syntax__0
                                                              '#f
                                                              'rules))
                                                           (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'quote))
                               (cons _%$%g482481482491%_ '()))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g482480482489%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons (let ((__tmp490523
                                                        (lambda (_%$%g482483482496%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g482484482499%_)
                  (cons _%$%g482483482496%_ _%$%g482484482499%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (foldr__0
                                                    __tmp490523
                                                    '()
                                                    _%$%g482479482486%_))
                                                 '()))
                                     '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%$%g482482482493%_))))
                                  (declare (not safe))
                                  (foldr__2
                                   __tmp490522
                                   '()
                                   _%$%premise482340482455%_
                                   _%$%head482341482457%_
                                   _%$%name482342482458%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop482333482386%_
                                             _%$%target482330482380%_
                                             '()
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g482322482363%_
                                           _%$%g482323482367%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g482322482363%_ _%$%g482323482367%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g482322482363%_ _%$%g482323482367%_))))))
          (declare (not safe))
          (_%$%g482321482502%_ _%$stx482318%_))))
    (define |gxc[:0:]#declare-type|
      (lambda (_%$stx482508%_)
        (let* ((_%$%g482512482530%_
                (lambda (_%$%g482513482526%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g482513482526%_))))
               (_%$%g482511482585%_
                (lambda (_%$%g482513482534%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g482513482534%_))
                      (let ((_%$%e482516482537%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g482513482534%_))))
                        (let ((_%$%hd482517482541%_
                               (##car _%$%e482516482537%_))
                              (_%$%tl482518482544%_
                               (##cdr _%$%e482516482537%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl482518482544%_))
                              (let ((_%$%e482519482547%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl482518482544%_))))
                                (let ((_%$%hd482520482551%_
                                       (##car _%$%e482519482547%_))
                                      (_%$%tl482521482554%_
                                       (##cdr _%$%e482519482547%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl482521482554%_))
                                      (let ((_%$%e482522482557%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl482521482554%_))))
                                        (let ((_%$%hd482523482561%_
                                               (##car _%$%e482522482557%_))
                                              (_%$%tl482524482564%_
                                               (##cdr _%$%e482522482557%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl482524482564%_))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd482520482551%_))
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'optimizer-declare-type!))
                                                        (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd482520482551%_ '()))
                      (cons _%$%hd482523482561%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g482512482530%_
                                                     _%$%g482513482534%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g482512482530%_
                                                 _%$%g482513482534%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g482512482530%_
                                         _%$%g482513482534%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g482512482530%_ _%$%g482513482534%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g482512482530%_ _%$%g482513482534%_))))))
          (declare (not safe))
          (_%$%g482511482585%_ _%$stx482508%_))))
    (define |gxc[:0:]#declare-class|
      (lambda (_%$stx482589%_)
        (let* ((_%$%g482593482611%_
                (lambda (_%$%g482594482607%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g482594482607%_))))
               (_%$%g482592482666%_
                (lambda (_%$%g482594482615%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g482594482615%_))
                      (let ((_%$%e482597482618%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g482594482615%_))))
                        (let ((_%$%hd482598482622%_
                               (##car _%$%e482597482618%_))
                              (_%$%tl482599482625%_
                               (##cdr _%$%e482597482618%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl482599482625%_))
                              (let ((_%$%e482600482628%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl482599482625%_))))
                                (let ((_%$%hd482601482632%_
                                       (##car _%$%e482600482628%_))
                                      (_%$%tl482602482635%_
                                       (##cdr _%$%e482600482628%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl482602482635%_))
                                      (let ((_%$%e482603482638%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl482602482635%_))))
                                        (let ((_%$%hd482604482642%_
                                               (##car _%$%e482603482638%_))
                                              (_%$%tl482605482645%_
                                               (##cdr _%$%e482603482638%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl482605482645%_))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd482601482632%_))
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'optimizer-declare-class!))
                                                        (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd482601482632%_ '()))
                      (cons _%$%hd482604482642%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g482593482611%_
                                                     _%$%g482594482615%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g482593482611%_
                                                 _%$%g482594482615%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g482593482611%_
                                         _%$%g482594482615%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g482593482611%_ _%$%g482594482615%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g482593482611%_ _%$%g482594482615%_))))))
          (declare (not safe))
          (_%$%g482592482666%_ _%$stx482589%_))))
    (define |gxc[:0:]#declare-type*|
      (lambda (_%$stx482670%_)
        (let* ((_%$%g482674482703%_
                (lambda (_%$%g482675482699%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g482675482699%_))))
               (_%$%g482673482799%_
                (lambda (_%$%g482675482707%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g482675482707%_))
                      (let ((_%$%e482678482710%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g482675482707%_))))
                        (let ((_%$%hd482679482714%_
                               (##car _%$%e482678482710%_))
                              (_%$%tl482680482717%_
                               (##cdr _%$%e482678482710%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl482680482717%_))
                              (let ((_g490524_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl482680482717%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target482681482720%_
                                         (##values-ref _g490524_ 0))
                                        (_%$%tl482683482723%_
                                         (##values-ref _g490524_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl482683482723%_))
                                        (letrec ((_%$%loop482684482726%_
                                                  (lambda (_%$%hd482682482730%_
                                                           _%$%type482688482733%_
                                                           _%$%symbol482689482734%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd482682482730%_))
                                                        (let ((_%$%e482685482736%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd482682482730%_))))
                  (let ((_%$%lp-hd482686482740%_ (##car _%$%e482685482736%_))
                        (_%$%lp-tl482687482743%_ (##cdr _%$%e482685482736%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd482686482740%_))
                        (let ((_%$%e482692482746%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd482686482740%_))))
                          (let ((_%$%hd482693482750%_
                                 (##car _%$%e482692482746%_))
                                (_%$%tl482694482753%_
                                 (##cdr _%$%e482692482746%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl482694482753%_))
                                (let ((_%$%e482695482756%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl482694482753%_))))
                                  (let ((_%$%hd482696482760%_
                                         (##car _%$%e482695482756%_))
                                        (_%$%tl482697482763%_
                                         (##cdr _%$%e482695482756%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl482697482763%_))
                                        (let ((__tmp490526
                                               (cons _%$%hd482696482760%_
                                                     _%$%type482688482733%_))
                                              (__tmp490525
                                               (cons _%$%hd482693482750%_
                                                     _%$%symbol482689482734%_)))
                                          (declare (not safe))
                                          (_%$%loop482684482726%_
                                           _%$%lp-tl482687482743%_
                                           __tmp490526
                                           __tmp490525))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g482674482703%_
                                           _%$%g482675482707%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g482674482703%_ _%$%g482675482707%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g482674482703%_ _%$%g482675482707%_)))))
                (let ((_%$%type482690482766%_ (reverse _%$%type482688482733%_))
                      (_%$%symbol482691482768%_
                       (reverse _%$%symbol482689482734%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%type482690482766%_
                             _%$%symbol482691482768%_))
                          (let ((__tmp490527
                                 (lambda (_%$%g482787482791%_
                                          _%$%g482788482794%_
                                          _%$%g482789482796%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-type))
                                               (cons _%$%g482788482794%_
                                                     (cons _%$%g482787482791%_
                                                           '())))
                                         _%$%g482789482796%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp490527
                             '()
                             _%$%type482690482766%_
                             _%$%symbol482691482768%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop482684482726%_
                                             _%$%target482681482720%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g482674482703%_
                                           _%$%g482675482707%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g482674482703%_ _%$%g482675482707%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g482674482703%_ _%$%g482675482707%_))))))
          (declare (not safe))
          (_%$%g482673482799%_ _%$stx482670%_))))
    (define |gxc[:0:]#declare-method|
      (lambda (_%$stx482804%_)
        (let* ((_%__stx489608489610%_ _%$stx482804%_)
               (_%$%g482809482851%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx489608489610%_)))))
          (let ((_%__kont489611489612%_
                 (lambda (_%$%g482811482979%_
                          _%$%g482812482981%_
                          _%$%g482813482982%_
                          _%$%g482814482983%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-method!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g482814482983%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g482813482982%_ '()))
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'quote))
                                                 (cons _%$%g482812482981%_
                                                       '()))
                                           (cons _%$%g482811482979%_ '())))))))
                (_%__kont489613489614%_
                 (lambda (_%$%g482830482898%_
                          _%$%g482831482900%_
                          _%$%g482832482901%_
                          _%$%g482833482902%_)
                   (cons _%$%g482833482902%_
                         (cons _%$%g482832482901%_
                               (cons _%$%g482831482900%_
                                     (cons _%$%g482830482898%_
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'rebind?))
                                                 '()))))))))
            (let* ((_%__match489671489672%_
                    (lambda (_%$%e482834482858%_
                             _%$%hd482835482862%_
                             _%$%tl482836482865%_
                             _%$%e482837482868%_
                             _%$%hd482838482872%_
                             _%$%tl482839482875%_
                             _%$%e482840482878%_
                             _%$%hd482841482882%_
                             _%$%tl482842482885%_
                             _%$%e482843482888%_
                             _%$%hd482844482892%_
                             _%$%tl482845482895%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl482845482895%_))
                          (_%__kont489613489614%_
                           _%$%hd482844482892%_
                           _%$%hd482841482882%_
                           _%$%hd482838482872%_
                           _%$%hd482835482862%_)
                          (let ()
                            (declare (not safe))
                            (_%$%g482809482851%_)))))
                   (_%__match489647489648%_
                    (lambda (_%$%e482815482929%_
                             _%$%hd482816482933%_
                             _%$%tl482817482936%_
                             _%$%e482818482939%_
                             _%$%hd482819482943%_
                             _%$%tl482820482946%_
                             _%$%e482821482949%_
                             _%$%hd482822482953%_
                             _%$%tl482823482956%_
                             _%$%e482824482959%_
                             _%$%hd482825482963%_
                             _%$%tl482826482966%_
                             _%$%e482827482969%_
                             _%$%hd482828482973%_
                             _%$%tl482829482976%_)
                      (let ((_%$%g482811482979%_ _%$%hd482828482973%_)
                            (_%$%g482812482981%_ _%$%hd482825482963%_)
                            (_%$%g482813482982%_ _%$%hd482822482953%_)
                            (_%$%g482814482983%_ _%$%hd482819482943%_))
                        (if (and (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g482814482983%_))
                                 (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g482813482982%_))
                                 (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g482812482981%_)))
                            (_%__kont489611489612%_
                             _%$%g482811482979%_
                             _%$%g482812482981%_
                             _%$%g482813482982%_
                             _%$%g482814482983%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g482809482851%_)))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx489608489610%_))
                  (let ((_%$%e482815482929%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx489608489610%_))))
                    (let ((_%$%tl482817482936%_ (##cdr _%$%e482815482929%_))
                          (_%$%hd482816482933%_ (##car _%$%e482815482929%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl482817482936%_))
                          (let ((_%$%e482818482939%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl482817482936%_))))
                            (let ((_%$%tl482820482946%_
                                   (##cdr _%$%e482818482939%_))
                                  (_%$%hd482819482943%_
                                   (##car _%$%e482818482939%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl482820482946%_))
                                  (let ((_%$%e482821482949%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl482820482946%_))))
                                    (let ((_%$%tl482823482956%_
                                           (##cdr _%$%e482821482949%_))
                                          (_%$%hd482822482953%_
                                           (##car _%$%e482821482949%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%tl482823482956%_))
                                          (let ((_%$%e482824482959%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%tl482823482956%_))))
                                            (let ((_%$%tl482826482966%_
                                                   (##cdr _%$%e482824482959%_))
                                                  (_%$%hd482825482963%_
                                                   (##car _%$%e482824482959%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%tl482826482966%_))
                                                  (let ((_%$%e482827482969%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%tl482826482966%_))))
                                                    (let ((_%$%tl482829482976%_
                                                           (##cdr _%$%e482827482969%_))
                                                          (_%$%hd482828482973%_
                                                           (##car _%$%e482827482969%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-null?
                                                             _%$%tl482829482976%_))
                                                          (_%__match489647489648%_
                                                           _%$%e482815482929%_
                                                           _%$%hd482816482933%_
                                                           _%$%tl482817482936%_
                                                           _%$%e482818482939%_
                                                           _%$%hd482819482943%_
                                                           _%$%tl482820482946%_
                                                           _%$%e482821482949%_
                                                           _%$%hd482822482953%_
                                                           _%$%tl482823482956%_
                                                           _%$%e482824482959%_
                                                           _%$%hd482825482963%_
                                                           _%$%tl482826482966%_
                                                           _%$%e482827482969%_
                                                           _%$%hd482828482973%_
                                                           _%$%tl482829482976%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%g482809482851%_)))))
                                                  (_%__match489671489672%_
                                                   _%$%e482815482929%_
                                                   _%$%hd482816482933%_
                                                   _%$%tl482817482936%_
                                                   _%$%e482818482939%_
                                                   _%$%hd482819482943%_
                                                   _%$%tl482820482946%_
                                                   _%$%e482821482949%_
                                                   _%$%hd482822482953%_
                                                   _%$%tl482823482956%_
                                                   _%$%e482824482959%_
                                                   _%$%hd482825482963%_
                                                   _%$%tl482826482966%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g482809482851%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g482809482851%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g482809482851%_)))))
                  (let () (declare (not safe)) (_%$%g482809482851%_))))))))
    (define |gxc[:0:]#declare-method*|
      (lambda (_%$stx483008%_)
        (let* ((_%$%g483012483047%_
                (lambda (_%$%g483013483043%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g483013483043%_))))
               (_%$%g483011483160%_
                (lambda (_%$%g483013483051%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g483013483051%_))
                      (let ((_%$%e483017483054%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g483013483051%_))))
                        (let ((_%$%hd483018483058%_
                               (##car _%$%e483017483054%_))
                              (_%$%tl483019483061%_
                               (##cdr _%$%e483017483054%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl483019483061%_))
                              (let ((_g490528_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl483019483061%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target483020483064%_
                                         (##values-ref _g490528_ 0))
                                        (_%$%tl483022483067%_
                                         (##values-ref _g490528_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl483022483067%_))
                                        (letrec ((_%$%loop483023483070%_
                                                  (lambda (_%$%hd483021483074%_
                                                           _%$%symbol483027483077%_
                                                           _%$%method483028483078%_
                                                           _%$%type-t483029483079%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd483021483074%_))
                                                        (let ((_%$%e483024483081%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd483021483074%_))))
                  (let ((_%$%lp-hd483025483085%_ (##car _%$%e483024483081%_))
                        (_%$%lp-tl483026483088%_ (##cdr _%$%e483024483081%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd483025483085%_))
                        (let ((_%$%e483033483091%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd483025483085%_))))
                          (let ((_%$%hd483034483095%_
                                 (##car _%$%e483033483091%_))
                                (_%$%tl483035483098%_
                                 (##cdr _%$%e483033483091%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl483035483098%_))
                                (let ((_%$%e483036483101%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl483035483098%_))))
                                  (let ((_%$%hd483037483105%_
                                         (##car _%$%e483036483101%_))
                                        (_%$%tl483038483108%_
                                         (##cdr _%$%e483036483101%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl483038483108%_))
                                        (let ((_%$%e483039483111%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl483038483108%_))))
                                          (let ((_%$%hd483040483115%_
                                                 (##car _%$%e483039483111%_))
                                                (_%$%tl483041483118%_
                                                 (##cdr _%$%e483039483111%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl483041483118%_))
                                                (let ((__tmp490531
                                                       (cons _%$%hd483040483115%_
                                                             _%$%symbol483027483077%_))
                                                      (__tmp490530
                                                       (cons _%$%hd483037483105%_
                                                             _%$%method483028483078%_))
                                                      (__tmp490529
                                                       (cons _%$%hd483034483095%_
                                                             _%$%type-t483029483079%_)))
                                                  (declare (not safe))
                                                  (_%$%loop483023483070%_
                                                   _%$%lp-tl483026483088%_
                                                   __tmp490531
                                                   __tmp490530
                                                   __tmp490529))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g483012483047%_
                                                   _%$%g483013483051%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g483012483047%_
                                           _%$%g483013483051%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g483012483047%_ _%$%g483013483051%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g483012483047%_ _%$%g483013483051%_)))))
                (let ((_%$%symbol483030483121%_
                       (reverse _%$%symbol483027483077%_))
                      (_%$%method483031483123%_
                       (reverse _%$%method483028483078%_))
                      (_%$%type-t483032483124%_
                       (reverse _%$%type-t483029483079%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%symbol483030483121%_
                             _%$%method483031483123%_
                             _%$%type-t483032483124%_))
                          (let ((__tmp490532
                                 (lambda (_%$%g483145483150%_
                                          _%$%g483146483153%_
                                          _%$%g483147483155%_
                                          _%$%g483148483157%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-method))
                                               (cons _%$%g483147483155%_
                                                     (cons _%$%g483146483153%_
                                                           (cons _%$%g483145483150%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%$%g483148483157%_))))
                            (declare (not safe))
                            (foldr__2
                             __tmp490532
                             '()
                             _%$%symbol483030483121%_
                             _%$%method483031483123%_
                             _%$%type-t483032483124%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop483023483070%_
                                             _%$%target483020483064%_
                                             '()
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g483012483047%_
                                           _%$%g483013483051%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g483012483047%_ _%$%g483013483051%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g483012483047%_ _%$%g483013483051%_))))))
          (declare (not safe))
          (_%$%g483011483160%_ _%$stx483008%_))))
    (define |gxc[:0:]#declare-methods|
      (lambda (_%$stx483165%_)
        (let* ((_%$%g483169483202%_
                (lambda (_%$%g483170483198%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g483170483198%_))))
               (_%$%g483168483312%_
                (lambda (_%$%g483170483206%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g483170483206%_))
                      (let ((_%$%e483174483209%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g483170483206%_))))
                        (let ((_%$%hd483175483213%_
                               (##car _%$%e483174483209%_))
                              (_%$%tl483176483216%_
                               (##cdr _%$%e483174483209%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl483176483216%_))
                              (let ((_%$%e483177483219%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl483176483216%_))))
                                (let ((_%$%hd483178483223%_
                                       (##car _%$%e483177483219%_))
                                      (_%$%tl483179483226%_
                                       (##cdr _%$%e483177483219%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%tl483179483226%_))
                                      (let ((_g490533_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%tl483179483226%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target483180483229%_
                                                 (##values-ref _g490533_ 0))
                                                (_%$%tl483182483232%_
                                                 (##values-ref _g490533_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl483182483232%_))
                                                (letrec ((_%$%loop483183483235%_
                                                          (lambda (_%$%hd483181483239%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%symbol483187483242%_
                           _%$%method483188483243%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd483181483239%_))
                        (let ((_%$%e483184483245%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd483181483239%_))))
                          (let ((_%$%lp-hd483185483249%_
                                 (##car _%$%e483184483245%_))
                                (_%$%lp-tl483186483252%_
                                 (##cdr _%$%e483184483245%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%lp-hd483185483249%_))
                                (let ((_%$%e483191483255%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e
                                          _%$%lp-hd483185483249%_))))
                                  (let ((_%$%hd483192483259%_
                                         (##car _%$%e483191483255%_))
                                        (_%$%tl483193483262%_
                                         (##cdr _%$%e483191483255%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl483193483262%_))
                                        (let ((_%$%e483194483265%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl483193483262%_))))
                                          (let ((_%$%hd483195483269%_
                                                 (##car _%$%e483194483265%_))
                                                (_%$%tl483196483272%_
                                                 (##cdr _%$%e483194483265%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl483196483272%_))
                                                (let ((__tmp490535
                                                       (cons _%$%hd483195483269%_
                                                             _%$%symbol483187483242%_))
                                                      (__tmp490534
                                                       (cons _%$%hd483192483259%_
                                                             _%$%method483188483243%_)))
                                                  (declare (not safe))
                                                  (_%$%loop483183483235%_
                                                   _%$%lp-tl483186483252%_
                                                   __tmp490535
                                                   __tmp490534))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g483169483202%_
                                                   _%$%g483170483206%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g483169483202%_
                                           _%$%g483170483206%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g483169483202%_ _%$%g483170483206%_)))))
                        (let ((_%$%symbol483189483275%_
                               (reverse _%$%symbol483187483242%_))
                              (_%$%method483190483277%_
                               (reverse _%$%method483188483243%_)))
                          (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'begin))
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-check-splice-targets
                                     _%$%symbol483189483275%_
                                     _%$%method483190483277%_))
                                  (let ((__tmp490536
                                         (lambda (_%$%g483300483304%_
                                                  _%$%g483301483307%_
                                                  _%$%g483302483309%_)
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'declare-method))
                                                       (cons _%$%hd483178483223%_
                                                             (cons _%$%g483301483307%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%g483300483304%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%$%g483302483309%_))))
                                    (declare (not safe))
                                    (foldr__1
                                     __tmp490536
                                     '()
                                     _%$%symbol483189483275%_
                                     _%$%method483190483277%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop483183483235%_
                                                     _%$%target483180483229%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g483169483202%_
                                                   _%$%g483170483206%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g483169483202%_
                                         _%$%g483170483206%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g483169483202%_ _%$%g483170483206%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g483169483202%_ _%$%g483170483206%_))))))
          (declare (not safe))
          (_%$%g483168483312%_ _%$stx483165%_))))
    (define |gxc[:0:]#@alias|
      (lambda (_%$stx483317%_)
        (let* ((_%$%g483321483335%_
                (lambda (_%$%g483322483331%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g483322483331%_))))
               (_%$%g483320483376%_
                (lambda (_%$%g483322483339%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g483322483339%_))
                      (let ((_%$%e483324483342%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g483322483339%_))))
                        (let ((_%$%hd483325483346%_
                               (##car _%$%e483324483342%_))
                              (_%$%tl483326483349%_
                               (##cdr _%$%e483324483342%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl483326483349%_))
                              (let ((_%$%e483327483352%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl483326483349%_))))
                                (let ((_%$%hd483328483356%_
                                       (##car _%$%e483327483352%_))
                                      (_%$%tl483329483359%_
                                       (##cdr _%$%e483327483352%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl483329483359%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!alias))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd483328483356%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g483321483335%_
                                         _%$%g483322483339%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g483321483335%_ _%$%g483322483339%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g483321483335%_ _%$%g483322483339%_))))))
          (declare (not safe))
          (_%$%g483320483376%_ _%$stx483317%_))))
    (define |gxc[:0:]#@class|
      (lambda (_%$stx483380%_)
        (let* ((_%$%g483384483438%_
                (lambda (_%$%g483385483434%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g483385483434%_))))
               (_%$%g483383483619%_
                (lambda (_%$%g483385483442%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g483385483442%_))
                      (let ((_%$%e483397483445%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g483385483442%_))))
                        (let ((_%$%hd483398483449%_
                               (##car _%$%e483397483445%_))
                              (_%$%tl483399483452%_
                               (##cdr _%$%e483397483445%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl483399483452%_))
                              (let ((_%$%e483400483455%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl483399483452%_))))
                                (let ((_%$%hd483401483459%_
                                       (##car _%$%e483400483455%_))
                                      (_%$%tl483402483462%_
                                       (##cdr _%$%e483400483455%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl483402483462%_))
                                      (let ((_%$%e483403483465%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl483402483462%_))))
                                        (let ((_%$%hd483404483469%_
                                               (##car _%$%e483403483465%_))
                                              (_%$%tl483405483472%_
                                               (##cdr _%$%e483403483465%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl483405483472%_))
                                              (let ((_%$%e483406483475%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl483405483472%_))))
                                                (let ((_%$%hd483407483479%_
                                                       (##car _%$%e483406483475%_))
                                                      (_%$%tl483408483482%_
                                                       (##cdr _%$%e483406483475%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl483408483482%_))
                                                      (let ((_%$%e483409483485%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl483408483482%_))))
                (let ((_%$%hd483410483489%_ (##car _%$%e483409483485%_))
                      (_%$%tl483411483492%_ (##cdr _%$%e483409483485%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl483411483492%_))
                      (let ((_%$%e483412483495%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl483411483492%_))))
                        (let ((_%$%hd483413483499%_
                               (##car _%$%e483412483495%_))
                              (_%$%tl483414483502%_
                               (##cdr _%$%e483412483495%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl483414483502%_))
                              (let ((_%$%e483415483505%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl483414483502%_))))
                                (let ((_%$%hd483416483509%_
                                       (##car _%$%e483415483505%_))
                                      (_%$%tl483417483512%_
                                       (##cdr _%$%e483415483505%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl483417483512%_))
                                      (let ((_%$%e483418483515%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl483417483512%_))))
                                        (let ((_%$%hd483419483519%_
                                               (##car _%$%e483418483515%_))
                                              (_%$%tl483420483522%_
                                               (##cdr _%$%e483418483515%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl483420483522%_))
                                              (let ((_%$%e483421483525%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl483420483522%_))))
                                                (let ((_%$%hd483422483529%_
                                                       (##car _%$%e483421483525%_))
                                                      (_%$%tl483423483532%_
                                                       (##cdr _%$%e483421483525%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl483423483532%_))
                                                      (let ((_%$%e483424483535%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl483423483532%_))))
                (let ((_%$%hd483425483539%_ (##car _%$%e483424483535%_))
                      (_%$%tl483426483542%_ (##cdr _%$%e483424483535%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl483426483542%_))
                      (let ((_%$%e483427483545%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl483426483542%_))))
                        (let ((_%$%hd483428483549%_
                               (##car _%$%e483427483545%_))
                              (_%$%tl483429483552%_
                               (##cdr _%$%e483427483545%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl483429483552%_))
                              (let ((_%$%e483430483555%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl483429483552%_))))
                                (let ((_%$%hd483431483559%_
                                       (##car _%$%e483430483555%_))
                                      (_%$%tl483432483562%_
                                       (##cdr _%$%e483430483555%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl483432483562%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!class))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd483401483459%_
                                                              '()))
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons _%$%hd483404483469%_ '()))
                (cons (cons (let ()
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd483407483479%_ '()))
                      (cons (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0 '#f 'quote))
                                  (cons _%$%hd483410483489%_ '()))
                            (cons (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0 '#f 'quote))
                                        (cons _%$%hd483413483499%_ '()))
                                  (cons (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'quote))
                                              (cons _%$%hd483416483509%_ '()))
                                        (cons _%$%hd483419483519%_
                                              (cons _%$%hd483422483529%_
                                                    (cons _%$%hd483425483539%_
                                                          (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd483428483549%_ '()))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'quote))
                                    (cons _%$%hd483431483559%_ '()))
                              '()))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g483384483438%_
                                         _%$%g483385483442%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g483384483438%_ _%$%g483385483442%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g483384483438%_ _%$%g483385483442%_)))))
              (let ()
                (declare (not safe))
                (_%$%g483384483438%_ _%$%g483385483442%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g483384483438%_
                                                 _%$%g483385483442%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g483384483438%_
                                         _%$%g483385483442%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g483384483438%_ _%$%g483385483442%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g483384483438%_ _%$%g483385483442%_)))))
              (let ()
                (declare (not safe))
                (_%$%g483384483438%_ _%$%g483385483442%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g483384483438%_
                                                 _%$%g483385483442%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g483384483438%_
                                         _%$%g483385483442%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g483384483438%_ _%$%g483385483442%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g483384483438%_ _%$%g483385483442%_))))))
          (declare (not safe))
          (_%$%g483383483619%_ _%$stx483380%_))))
    (define |gxc[:0:]#@predicate|
      (lambda (_%$stx483623%_)
        (let* ((_%$%g483627483641%_
                (lambda (_%$%g483628483637%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g483628483637%_))))
               (_%$%g483626483682%_
                (lambda (_%$%g483628483645%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g483628483645%_))
                      (let ((_%$%e483630483648%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g483628483645%_))))
                        (let ((_%$%hd483631483652%_
                               (##car _%$%e483630483648%_))
                              (_%$%tl483632483655%_
                               (##cdr _%$%e483630483648%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl483632483655%_))
                              (let ((_%$%e483633483658%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl483632483655%_))))
                                (let ((_%$%hd483634483662%_
                                       (##car _%$%e483633483658%_))
                                      (_%$%tl483635483665%_
                                       (##cdr _%$%e483633483658%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl483635483665%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!predicate))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd483634483662%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g483627483641%_
                                         _%$%g483628483645%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g483627483641%_ _%$%g483628483645%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g483627483641%_ _%$%g483628483645%_))))))
          (declare (not safe))
          (_%$%g483626483682%_ _%$stx483623%_))))
    (define |gxc[:0:]#@instance-predicate|
      (lambda (_%$stx483686%_)
        (let* ((_%$%g483690483704%_
                (lambda (_%$%g483691483700%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g483691483700%_))))
               (_%$%g483689483745%_
                (lambda (_%$%g483691483708%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g483691483708%_))
                      (let ((_%$%e483693483711%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g483691483708%_))))
                        (let ((_%$%hd483694483715%_
                               (##car _%$%e483693483711%_))
                              (_%$%tl483695483718%_
                               (##cdr _%$%e483693483711%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl483695483718%_))
                              (let ((_%$%e483696483721%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl483695483718%_))))
                                (let ((_%$%hd483697483725%_
                                       (##car _%$%e483696483721%_))
                                      (_%$%tl483698483728%_
                                       (##cdr _%$%e483696483721%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl483698483728%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!instance-predicate))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd483697483725%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g483690483704%_
                                         _%$%g483691483708%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g483690483704%_ _%$%g483691483708%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g483690483704%_ _%$%g483691483708%_))))))
          (declare (not safe))
          (_%$%g483689483745%_ _%$stx483686%_))))
    (define |gxc[:0:]#@interface-satisfiability-predicate|
      (lambda (_%$stx483749%_)
        (let* ((_%$%g483753483767%_
                (lambda (_%$%g483754483763%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g483754483763%_))))
               (_%$%g483752483808%_
                (lambda (_%$%g483754483771%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g483754483771%_))
                      (let ((_%$%e483756483774%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g483754483771%_))))
                        (let ((_%$%hd483757483778%_
                               (##car _%$%e483756483774%_))
                              (_%$%tl483758483781%_
                               (##cdr _%$%e483756483774%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl483758483781%_))
                              (let ((_%$%e483759483784%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl483758483781%_))))
                                (let ((_%$%hd483760483788%_
                                       (##car _%$%e483759483784%_))
                                      (_%$%tl483761483791%_
                                       (##cdr _%$%e483759483784%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl483761483791%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!interface-satisfiability-predicate))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd483760483788%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g483753483767%_
                                         _%$%g483754483771%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g483753483767%_ _%$%g483754483771%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g483753483767%_ _%$%g483754483771%_))))))
          (declare (not safe))
          (_%$%g483752483808%_ _%$stx483749%_))))
    (define |gxc[:0:]#@constructor|
      (lambda (_%$stx483812%_)
        (let* ((_%$%g483816483830%_
                (lambda (_%$%g483817483826%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g483817483826%_))))
               (_%$%g483815483871%_
                (lambda (_%$%g483817483834%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g483817483834%_))
                      (let ((_%$%e483819483837%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g483817483834%_))))
                        (let ((_%$%hd483820483841%_
                               (##car _%$%e483819483837%_))
                              (_%$%tl483821483844%_
                               (##cdr _%$%e483819483837%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl483821483844%_))
                              (let ((_%$%e483822483847%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl483821483844%_))))
                                (let ((_%$%hd483823483851%_
                                       (##car _%$%e483822483847%_))
                                      (_%$%tl483824483854%_
                                       (##cdr _%$%e483822483847%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl483824483854%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!constructor))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd483823483851%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g483816483830%_
                                         _%$%g483817483834%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g483816483830%_ _%$%g483817483834%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g483816483830%_ _%$%g483817483834%_))))))
          (declare (not safe))
          (_%$%g483815483871%_ _%$stx483812%_))))
    (define |gxc[:0:]#@accessor|
      (lambda (_%$stx483875%_)
        (let* ((_%$%g483879483901%_
                (lambda (_%$%g483880483897%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g483880483897%_))))
               (_%$%g483878483970%_
                (lambda (_%$%g483880483905%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g483880483905%_))
                      (let ((_%$%e483884483908%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g483880483905%_))))
                        (let ((_%$%hd483885483912%_
                               (##car _%$%e483884483908%_))
                              (_%$%tl483886483915%_
                               (##cdr _%$%e483884483908%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl483886483915%_))
                              (let ((_%$%e483887483918%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl483886483915%_))))
                                (let ((_%$%hd483888483922%_
                                       (##car _%$%e483887483918%_))
                                      (_%$%tl483889483925%_
                                       (##cdr _%$%e483887483918%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl483889483925%_))
                                      (let ((_%$%e483890483928%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl483889483925%_))))
                                        (let ((_%$%hd483891483932%_
                                               (##car _%$%e483890483928%_))
                                              (_%$%tl483892483935%_
                                               (##cdr _%$%e483890483928%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl483892483935%_))
                                              (let ((_%$%e483893483938%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl483892483935%_))))
                                                (let ((_%$%hd483894483942%_
                                                       (##car _%$%e483893483938%_))
                                                      (_%$%tl483895483945%_
                                                       (##cdr _%$%e483893483938%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl483895483945%_))
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'make-!accessor))
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd483888483922%_ '()))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd483891483932%_ '()))
                                (cons _%$%hd483894483942%_ '()))))
              (let ()
                (declare (not safe))
                (_%$%g483879483901%_ _%$%g483880483905%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g483879483901%_
                                                 _%$%g483880483905%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g483879483901%_
                                         _%$%g483880483905%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g483879483901%_ _%$%g483880483905%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g483879483901%_ _%$%g483880483905%_))))))
          (declare (not safe))
          (_%$%g483878483970%_ _%$stx483875%_))))
    (define |gxc[:0:]#@mutator|
      (lambda (_%$stx483974%_)
        (let* ((_%$%g483978484000%_
                (lambda (_%$%g483979483996%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g483979483996%_))))
               (_%$%g483977484069%_
                (lambda (_%$%g483979484004%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g483979484004%_))
                      (let ((_%$%e483983484007%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g483979484004%_))))
                        (let ((_%$%hd483984484011%_
                               (##car _%$%e483983484007%_))
                              (_%$%tl483985484014%_
                               (##cdr _%$%e483983484007%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl483985484014%_))
                              (let ((_%$%e483986484017%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl483985484014%_))))
                                (let ((_%$%hd483987484021%_
                                       (##car _%$%e483986484017%_))
                                      (_%$%tl483988484024%_
                                       (##cdr _%$%e483986484017%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl483988484024%_))
                                      (let ((_%$%e483989484027%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl483988484024%_))))
                                        (let ((_%$%hd483990484031%_
                                               (##car _%$%e483989484027%_))
                                              (_%$%tl483991484034%_
                                               (##cdr _%$%e483989484027%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl483991484034%_))
                                              (let ((_%$%e483992484037%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl483991484034%_))))
                                                (let ((_%$%hd483993484041%_
                                                       (##car _%$%e483992484037%_))
                                                      (_%$%tl483994484044%_
                                                       (##cdr _%$%e483992484037%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl483994484044%_))
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'make-!mutator))
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd483987484021%_ '()))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd483990484031%_ '()))
                                (cons _%$%hd483993484041%_ '()))))
              (let ()
                (declare (not safe))
                (_%$%g483978484000%_ _%$%g483979484004%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g483978484000%_
                                                 _%$%g483979484004%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g483978484000%_
                                         _%$%g483979484004%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g483978484000%_ _%$%g483979484004%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g483978484000%_ _%$%g483979484004%_))))))
          (declare (not safe))
          (_%$%g483977484069%_ _%$stx483974%_))))
    (define |gxc[:0:]#@primitive-predicate|
      (lambda (_%$stx484073%_)
        (let* ((_%$%g484077484091%_
                (lambda (_%$%g484078484087%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g484078484087%_))))
               (_%$%g484076484132%_
                (lambda (_%$%g484078484095%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g484078484095%_))
                      (let ((_%$%e484080484098%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g484078484095%_))))
                        (let ((_%$%hd484081484102%_
                               (##car _%$%e484080484098%_))
                              (_%$%tl484082484105%_
                               (##cdr _%$%e484080484098%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl484082484105%_))
                              (let ((_%$%e484083484108%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl484082484105%_))))
                                (let ((_%$%hd484084484112%_
                                       (##car _%$%e484083484108%_))
                                      (_%$%tl484085484115%_
                                       (##cdr _%$%e484083484108%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl484085484115%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!primitive-predicate))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd484084484112%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g484077484091%_
                                         _%$%g484078484095%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g484077484091%_ _%$%g484078484095%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g484077484091%_ _%$%g484078484095%_))))))
          (declare (not safe))
          (_%$%g484076484132%_ _%$stx484073%_))))
    (define |gxc[:0:]#@interface|
      (lambda (_%$stx484136%_)
        (let* ((_%$%g484140484158%_
                (lambda (_%$%g484141484154%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g484141484154%_))))
               (_%$%g484139484213%_
                (lambda (_%$%g484141484162%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g484141484162%_))
                      (let ((_%$%e484144484165%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g484141484162%_))))
                        (let ((_%$%hd484145484169%_
                               (##car _%$%e484144484165%_))
                              (_%$%tl484146484172%_
                               (##cdr _%$%e484144484165%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl484146484172%_))
                              (let ((_%$%e484147484175%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl484146484172%_))))
                                (let ((_%$%hd484148484179%_
                                       (##car _%$%e484147484175%_))
                                      (_%$%tl484149484182%_
                                       (##cdr _%$%e484147484175%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl484149484182%_))
                                      (let ((_%$%e484150484185%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl484149484182%_))))
                                        (let ((_%$%hd484151484189%_
                                               (##car _%$%e484150484185%_))
                                              (_%$%tl484152484192%_
                                               (##cdr _%$%e484150484185%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl484152484192%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!interface))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd484148484179%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd484151484189%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g484140484158%_
                                                 _%$%g484141484162%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g484140484158%_
                                         _%$%g484141484162%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g484140484158%_ _%$%g484141484162%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g484140484158%_ _%$%g484141484162%_))))))
          (declare (not safe))
          (_%$%g484139484213%_ _%$stx484136%_))))
    (define |gxc[:0:]#@lambda|
      (lambda (_%$stx484217%_)
        (let* ((_%__stx489676489678%_ _%$stx484217%_)
               (_%$%g484224484285%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx489676489678%_)))))
          (let ((_%__kont489679489680%_
                 (lambda (_%$%g484226484523%_ _%$%g484227484525%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'make-!lambda))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g484227484525%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g484226484523%_ '()))
                                     '())))))
                (_%__kont489681489682%_
                 (lambda (_%$%g484237484462%_
                          _%$%g484238484464%_
                          _%$%g484239484465%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'make-!lambda))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g484239484465%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g484238484464%_ '()))
                                     (cons 'signature:
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'apply))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'make-!signature))
                     (cons (cons (let ()
                                   (declare (not safe))
                                   (gx#datum->syntax__0 '#f 'quote))
                                 (cons _%$%g484237484462%_ '()))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))))))
                (_%__kont489683489684%_
                 (lambda (_%$%g484256484386%_ _%$%g484257484388%_)
                   (cons _%$%g484257484388%_
                         (cons _%$%g484256484386%_ (cons '#f '())))))
                (_%__kont489685489686%_
                 (lambda (_%$%g484264484336%_
                          _%$%g484265484338%_
                          _%$%g484266484339%_)
                   (cons _%$%g484266484339%_
                         (cons _%$%g484265484338%_
                               (cons '#f
                                     (cons 'signature:
                                           (cons _%$%g484264484336%_
                                                 '()))))))))
            (let* ((_%__match489777489778%_
                    (lambda (_%$%e484267484292%_
                             _%$%hd484268484296%_
                             _%$%tl484269484299%_
                             _%$%e484270484302%_
                             _%$%hd484271484306%_
                             _%$%tl484272484309%_
                             _%$%e484273484312%_
                             _%$%hd484274484316%_
                             _%$%tl484275484319%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-datum? _%$%hd484274484316%_))
                          (let ((_%$%e484276484322%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#stx-e _%$%hd484274484316%_))))
                            (if (equal? _%$%e484276484322%_ 'signature:)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%tl484275484319%_))
                                    (let ((_%$%e484277484326%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%tl484275484319%_))))
                                      (let ((_%$%tl484279484333%_
                                             (##cdr _%$%e484277484326%_))
                                            (_%$%hd484278484330%_
                                             (##car _%$%e484277484326%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-null?
                                               _%$%tl484279484333%_))
                                            (_%__kont489685489686%_
                                             _%$%hd484278484330%_
                                             _%$%hd484271484306%_
                                             _%$%hd484268484296%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g484224484285%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g484224484285%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g484224484285%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g484224484285%_)))))
                   (_%__match489771489772%_
                    (lambda (_%$%e484267484292%_
                             _%$%hd484268484296%_
                             _%$%tl484269484299%_
                             _%$%e484270484302%_
                             _%$%hd484271484306%_
                             _%$%tl484272484309%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl484272484309%_))
                          (let ((_%$%e484273484312%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl484272484309%_))))
                            (let ((_%$%tl484275484319%_
                                   (##cdr _%$%e484273484312%_))
                                  (_%$%hd484274484316%_
                                   (##car _%$%e484273484312%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd484274484316%_))
                                  (let ((_%$%e484276484322%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd484274484316%_))))
                                    (if (equal? _%$%e484276484322%_
                                                'signature:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl484275484319%_))
                                            (let ((_%$%e484277484326%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl484275484319%_))))
                                              (let ((_%$%tl484279484333%_
                                                     (##cdr _%$%e484277484326%_))
                                                    (_%$%hd484278484330%_
                                                     (##car _%$%e484277484326%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl484279484333%_))
                                                    (_%__kont489685489686%_
                                                     _%$%hd484278484330%_
                                                     _%$%hd484271484306%_
                                                     _%$%hd484268484296%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g484224484285%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g484224484285%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g484224484285%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g484224484285%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g484224484285%_)))))
                   (_%__match489757489758%_
                    (lambda (_%$%e484258484366%_
                             _%$%hd484259484370%_
                             _%$%tl484260484373%_
                             _%$%e484261484376%_
                             _%$%hd484262484380%_
                             _%$%tl484263484383%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl484263484383%_))
                          (_%__kont489683489684%_
                           _%$%hd484262484380%_
                           _%$%hd484259484370%_)
                          (_%__match489771489772%_
                           _%$%e484258484366%_
                           _%$%hd484259484370%_
                           _%$%tl484260484373%_
                           _%$%e484261484376%_
                           _%$%hd484262484380%_
                           _%$%tl484263484383%_))))
                   (_%__match489725489726%_
                    (lambda (_%$%e484240484408%_
                             _%$%hd484241484412%_
                             _%$%tl484242484415%_
                             _%$%e484243484418%_
                             _%$%hd484244484422%_
                             _%$%tl484245484425%_
                             _%$%e484246484428%_
                             _%$%hd484247484432%_
                             _%$%tl484248484435%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl484248484435%_))
                          (let ((_%$%e484249484438%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl484248484435%_))))
                            (let ((_%$%tl484251484445%_
                                   (##cdr _%$%e484249484438%_))
                                  (_%$%hd484250484442%_
                                   (##car _%$%e484249484438%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd484250484442%_))
                                  (let ((_%$%e484252484448%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd484250484442%_))))
                                    (if (equal? _%$%e484252484448%_
                                                'signature:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl484251484445%_))
                                            (let ((_%$%e484253484452%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl484251484445%_))))
                                              (let ((_%$%tl484255484459%_
                                                     (##cdr _%$%e484253484452%_))
                                                    (_%$%hd484254484456%_
                                                     (##car _%$%e484253484452%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl484255484459%_))
                                                    (_%__kont489681489682%_
                                                     _%$%hd484254484456%_
                                                     _%$%hd484247484432%_
                                                     _%$%hd484244484422%_)
                                                    (_%__match489777489778%_
                                                     _%$%e484240484408%_
                                                     _%$%hd484241484412%_
                                                     _%$%tl484242484415%_
                                                     _%$%e484243484418%_
                                                     _%$%hd484244484422%_
                                                     _%$%tl484245484425%_
                                                     _%$%e484246484428%_
                                                     _%$%hd484247484432%_
                                                     _%$%tl484248484435%_))))
                                            (_%__match489777489778%_
                                             _%$%e484240484408%_
                                             _%$%hd484241484412%_
                                             _%$%tl484242484415%_
                                             _%$%e484243484418%_
                                             _%$%hd484244484422%_
                                             _%$%tl484245484425%_
                                             _%$%e484246484428%_
                                             _%$%hd484247484432%_
                                             _%$%tl484248484435%_))
                                        (_%__match489777489778%_
                                         _%$%e484240484408%_
                                         _%$%hd484241484412%_
                                         _%$%tl484242484415%_
                                         _%$%e484243484418%_
                                         _%$%hd484244484422%_
                                         _%$%tl484245484425%_
                                         _%$%e484246484428%_
                                         _%$%hd484247484432%_
                                         _%$%tl484248484435%_)))
                                  (_%__match489777489778%_
                                   _%$%e484240484408%_
                                   _%$%hd484241484412%_
                                   _%$%tl484242484415%_
                                   _%$%e484243484418%_
                                   _%$%hd484244484422%_
                                   _%$%tl484245484425%_
                                   _%$%e484246484428%_
                                   _%$%hd484247484432%_
                                   _%$%tl484248484435%_))))
                          (_%__match489777489778%_
                           _%$%e484240484408%_
                           _%$%hd484241484412%_
                           _%$%tl484242484415%_
                           _%$%e484243484418%_
                           _%$%hd484244484422%_
                           _%$%tl484245484425%_
                           _%$%e484246484428%_
                           _%$%hd484247484432%_
                           _%$%tl484248484435%_)))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx489676489678%_))
                  (let ((_%$%e484228484493%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx489676489678%_))))
                    (let ((_%$%tl484230484500%_ (##cdr _%$%e484228484493%_))
                          (_%$%hd484229484497%_ (##car _%$%e484228484493%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl484230484500%_))
                          (let ((_%$%e484231484503%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl484230484500%_))))
                            (let ((_%$%tl484233484510%_
                                   (##cdr _%$%e484231484503%_))
                                  (_%$%hd484232484507%_
                                   (##car _%$%e484231484503%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl484233484510%_))
                                  (let ((_%$%e484234484513%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl484233484510%_))))
                                    (let ((_%$%tl484236484520%_
                                           (##cdr _%$%e484234484513%_))
                                          (_%$%hd484235484517%_
                                           (##car _%$%e484234484513%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl484236484520%_))
                                          (_%__kont489679489680%_
                                           _%$%hd484235484517%_
                                           _%$%hd484232484507%_)
                                          (_%__match489725489726%_
                                           _%$%e484228484493%_
                                           _%$%hd484229484497%_
                                           _%$%tl484230484500%_
                                           _%$%e484231484503%_
                                           _%$%hd484232484507%_
                                           _%$%tl484233484510%_
                                           _%$%e484234484513%_
                                           _%$%hd484235484517%_
                                           _%$%tl484236484520%_))))
                                  (_%__match489757489758%_
                                   _%$%e484228484493%_
                                   _%$%hd484229484497%_
                                   _%$%tl484230484500%_
                                   _%$%e484231484503%_
                                   _%$%hd484232484507%_
                                   _%$%tl484233484510%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g484224484285%_)))))
                  (let () (declare (not safe)) (_%$%g484224484285%_))))))))
    (define |gxc[:0:]#@case-lambda|
      (lambda (_%$stx484544%_)
        (let* ((_%$%g484548484577%_
                (lambda (_%$%g484549484573%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g484549484573%_))))
               (_%$%g484547484682%_
                (lambda (_%$%g484549484581%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g484549484581%_))
                      (let ((_%$%e484551484584%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g484549484581%_))))
                        (let ((_%$%hd484552484588%_
                               (##car _%$%e484551484584%_))
                              (_%$%tl484553484591%_
                               (##cdr _%$%e484551484584%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl484553484591%_))
                              (let ((_g490537_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl484553484591%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target484554484594%_
                                         (##values-ref _g490537_ 0))
                                        (_%$%tl484556484597%_
                                         (##values-ref _g490537_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl484556484597%_))
                                        (letrec ((_%$%loop484557484600%_
                                                  (lambda (_%$%hd484555484604%_
                                                           _%$%clause484561484607%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd484555484604%_))
                                                        (let ((_%$%e484558484609%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd484555484604%_))))
                  (let ((_%$%lp-hd484559484613%_ (##car _%$%e484558484609%_))
                        (_%$%lp-tl484560484616%_ (##cdr _%$%e484558484609%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair/null? _%$%lp-hd484559484613%_))
                        (let ((_g490538_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-split-splice
                                  _%$%lp-hd484559484613%_
                                  '0))))
                          (begin
                            #!void
                            (let ((_%$%target484563484619%_
                                   (##values-ref _g490538_ 0))
                                  (_%$%tl484565484622%_
                                   (##values-ref _g490538_ 1)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-null? _%$%tl484565484622%_))
                                  (letrec ((_%$%loop484566484625%_
                                            (lambda (_%$%hd484564484629%_
                                                     _%$%clause484570484632%_)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%hd484564484629%_))
                                                  (let ((_%$%e484567484634%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%hd484564484629%_))))
                                                    (let ((_%$%lp-hd484568484638%_
                                                           (##car _%$%e484567484634%_))
                                                          (_%$%lp-tl484569484641%_
                                                           (##cdr _%$%e484567484634%_)))
                                                      (let ((__tmp490539
                                                             (cons _%$%lp-hd484568484638%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause484570484632%_)))
                (declare (not safe))
                (_%$%loop484566484625%_ _%$%lp-tl484569484641%_ __tmp490539))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%$%clause484571484644%_
                                                          (reverse _%$%clause484570484632%_))
                                                         (__tmp490540
                                                          (cons _%$%clause484571484644%_
                                                                _%$%clause484561484607%_)))
                                                    (declare (not safe))
                                                    (_%$%loop484557484600%_
                                                     _%$%lp-tl484560484616%_
                                                     __tmp490540))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop484566484625%_
                                       _%$%target484563484619%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g484548484577%_
                                     _%$%g484549484581%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%g484548484577%_ _%$%g484549484581%_)))))
                (let ((_%$%clause484562484647%_
                       (reverse _%$%clause484561484607%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'make-!case-lambda))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f '@list))
                                    (let ((__tmp490541
                                           (lambda (_%$%g484665484670%_
                                                    _%$%g484666484673%_)
                                             (cons (cons (let ()
                                                           (declare (not safe))
                                                           (gx#datum->syntax__0
                                                            '#f
                                                            '@lambda))
                                                         (let ((__tmp490542
                                                                (lambda (_%$%g484667484676%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g484668484679%_)
                          (cons _%$%g484667484676%_ _%$%g484668484679%_))))
                   (declare (not safe))
                   (foldr__0 __tmp490542 '() _%$%g484665484670%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%$%g484666484673%_))))
                                      (declare (not safe))
                                      (foldr__0
                                       __tmp490541
                                       '()
                                       _%$%clause484562484647%_)))
                              '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop484557484600%_
                                             _%$%target484554484594%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g484548484577%_
                                           _%$%g484549484581%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g484548484577%_ _%$%g484549484581%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g484548484577%_ _%$%g484549484581%_))))))
          (declare (not safe))
          (_%$%g484547484682%_ _%$stx484544%_))))
    (define |gxc[:0:]#@kw-lambda|
      (lambda (_%$stx484688%_)
        (let* ((_%$%g484692484710%_
                (lambda (_%$%g484693484706%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g484693484706%_))))
               (_%$%g484691484765%_
                (lambda (_%$%g484693484714%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g484693484714%_))
                      (let ((_%$%e484696484717%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g484693484714%_))))
                        (let ((_%$%hd484697484721%_
                               (##car _%$%e484696484717%_))
                              (_%$%tl484698484724%_
                               (##cdr _%$%e484696484717%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl484698484724%_))
                              (let ((_%$%e484699484727%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl484698484724%_))))
                                (let ((_%$%hd484700484731%_
                                       (##car _%$%e484699484727%_))
                                      (_%$%tl484701484734%_
                                       (##cdr _%$%e484699484727%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl484701484734%_))
                                      (let ((_%$%e484702484737%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl484701484734%_))))
                                        (let ((_%$%hd484703484741%_
                                               (##car _%$%e484702484737%_))
                                              (_%$%tl484704484744%_
                                               (##cdr _%$%e484702484737%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl484704484744%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!kw-lambda))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd484700484731%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd484703484741%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g484692484710%_
                                                 _%$%g484693484714%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g484692484710%_
                                         _%$%g484693484714%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g484692484710%_ _%$%g484693484714%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g484692484710%_ _%$%g484693484714%_))))))
          (declare (not safe))
          (_%$%g484691484765%_ _%$stx484688%_))))
    (define |gxc[:0:]#@kw-lambda-dispatch|
      (lambda (_%$stx484769%_)
        (let* ((_%$%g484773484791%_
                (lambda (_%$%g484774484787%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g484774484787%_))))
               (_%$%g484772484846%_
                (lambda (_%$%g484774484795%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g484774484795%_))
                      (let ((_%$%e484777484798%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g484774484795%_))))
                        (let ((_%$%hd484778484802%_
                               (##car _%$%e484777484798%_))
                              (_%$%tl484779484805%_
                               (##cdr _%$%e484777484798%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl484779484805%_))
                              (let ((_%$%e484780484808%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl484779484805%_))))
                                (let ((_%$%hd484781484812%_
                                       (##car _%$%e484780484808%_))
                                      (_%$%tl484782484815%_
                                       (##cdr _%$%e484780484808%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl484782484815%_))
                                      (let ((_%$%e484783484818%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl484782484815%_))))
                                        (let ((_%$%hd484784484822%_
                                               (##car _%$%e484783484818%_))
                                              (_%$%tl484785484825%_
                                               (##cdr _%$%e484783484818%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl484785484825%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!kw-lambda-primary))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd484781484812%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd484784484822%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g484773484791%_
                                                 _%$%g484774484795%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g484773484791%_
                                         _%$%g484774484795%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g484773484791%_ _%$%g484774484795%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g484773484791%_ _%$%g484774484795%_))))))
          (declare (not safe))
          (_%$%g484772484846%_ _%$stx484769%_))))
    (define |gxc[:0:]#declare-inline-rules!|
      (lambda (_%$stx484850%_)
        (let* ((_%$%g484854484883%_
                (lambda (_%$%g484855484879%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g484855484879%_))))
               (_%$%g484853484979%_
                (lambda (_%$%g484855484887%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g484855484887%_))
                      (let ((_%$%e484858484890%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g484855484887%_))))
                        (let ((_%$%hd484859484894%_
                               (##car _%$%e484858484890%_))
                              (_%$%tl484860484897%_
                               (##cdr _%$%e484858484890%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl484860484897%_))
                              (let ((_g490543_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl484860484897%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target484861484900%_
                                         (##values-ref _g490543_ 0))
                                        (_%$%tl484863484903%_
                                         (##values-ref _g490543_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl484863484903%_))
                                        (letrec ((_%$%loop484864484906%_
                                                  (lambda (_%$%hd484862484910%_
                                                           _%$%rule484868484913%_
                                                           _%$%proc484869484914%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd484862484910%_))
                                                        (let ((_%$%e484865484916%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd484862484910%_))))
                  (let ((_%$%lp-hd484866484920%_ (##car _%$%e484865484916%_))
                        (_%$%lp-tl484867484923%_ (##cdr _%$%e484865484916%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd484866484920%_))
                        (let ((_%$%e484872484926%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd484866484920%_))))
                          (let ((_%$%hd484873484930%_
                                 (##car _%$%e484872484926%_))
                                (_%$%tl484874484933%_
                                 (##cdr _%$%e484872484926%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl484874484933%_))
                                (let ((_%$%e484875484936%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl484874484933%_))))
                                  (let ((_%$%hd484876484940%_
                                         (##car _%$%e484875484936%_))
                                        (_%$%tl484877484943%_
                                         (##cdr _%$%e484875484936%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl484877484943%_))
                                        (let ((__tmp490545
                                               (cons _%$%hd484876484940%_
                                                     _%$%rule484868484913%_))
                                              (__tmp490544
                                               (cons _%$%hd484873484930%_
                                                     _%$%proc484869484914%_)))
                                          (declare (not safe))
                                          (_%$%loop484864484906%_
                                           _%$%lp-tl484867484923%_
                                           __tmp490545
                                           __tmp490544))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g484854484883%_
                                           _%$%g484855484887%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g484854484883%_ _%$%g484855484887%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g484854484883%_ _%$%g484855484887%_)))))
                (let ((_%$%rule484870484946%_ (reverse _%$%rule484868484913%_))
                      (_%$%proc484871484948%_
                       (reverse _%$%proc484869484914%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%rule484870484946%_
                             _%$%proc484871484948%_))
                          (let ((__tmp490546
                                 (lambda (_%$%g484967484971%_
                                          _%$%g484968484974%_
                                          _%$%g484969484976%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-inline-rule!))
                                               (cons _%$%g484968484974%_
                                                     (cons _%$%g484967484971%_
                                                           '())))
                                         _%$%g484969484976%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp490546
                             '()
                             _%$%rule484870484946%_
                             _%$%proc484871484948%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop484864484906%_
                                             _%$%target484861484900%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g484854484883%_
                                           _%$%g484855484887%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g484854484883%_ _%$%g484855484887%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g484854484883%_ _%$%g484855484887%_))))))
          (declare (not safe))
          (_%$%g484853484979%_ _%$stx484850%_))))
    (define |gxc[:0:]#declare-inline-rule!|
      (lambda (_%$stx484984%_)
        (let* ((_%$%g484988485006%_
                (lambda (_%$%g484989485002%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g484989485002%_))))
               (_%$%g484987485061%_
                (lambda (_%$%g484989485010%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g484989485010%_))
                      (let ((_%$%e484992485013%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g484989485010%_))))
                        (let ((_%$%hd484993485017%_
                               (##car _%$%e484992485013%_))
                              (_%$%tl484994485020%_
                               (##cdr _%$%e484992485013%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl484994485020%_))
                              (let ((_%$%e484995485023%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl484994485020%_))))
                                (let ((_%$%hd484996485027%_
                                       (##car _%$%e484995485023%_))
                                      (_%$%tl484997485030%_
                                       (##cdr _%$%e484995485023%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl484997485030%_))
                                      (let ((_%$%e484998485033%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl484997485030%_))))
                                        (let ((_%$%hd484999485037%_
                                               (##car _%$%e484998485033%_))
                                              (_%$%tl485000485040%_
                                               (##cdr _%$%e484998485033%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl485000485040%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'let))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'type))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0
                                       '#f
                                       'optimizer-lookup-type))
                                    (cons (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'quote))
                                                (cons _%$%hd484996485027%_
                                                      '()))
                                          '()))
                              '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'if))
                              (cons (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0
                                             '#f
                                             '!lambda?))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'type))
                                                '()))
                                    (cons (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'compile-inline-rule!))
                                                (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'type))
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'quote))
                          (cons _%$%hd484999485037%_ '()))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'displayln))
                                                      (cons '"*** WARNING unknown procedure "
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd484996485027%_ '()))
                          (cons '"; ignoring inline rule" '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g484988485006%_
                                                 _%$%g484989485010%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g484988485006%_
                                         _%$%g484989485010%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g484988485006%_ _%$%g484989485010%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g484988485006%_ _%$%g484989485010%_))))))
          (declare (not safe))
          (_%$%g484987485061%_ _%$stx484984%_))))
    (define |gxc[:0:]#declare-primitive-predicates|
      (lambda (_%$stx485065%_)
        (let* ((_%__stx489794489796%_ _%$stx485065%_)
               (_%$%g485070485095%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx489794489796%_)))))
          (let ((_%__kont489797489798%_
                 (lambda ()
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         '())))
                (_%__kont489799489800%_
                 (lambda (_%$%g485075485142%_
                          _%$%g485076485144%_
                          _%$%g485077485145%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-primitive-predicate))
                                     (cons _%$%g485077485145%_
                                           (cons _%$%g485076485144%_ '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'declare-primitive-predicates))
                                           _%$%g485075485142%_)
                                     '()))))))
            (let ((_%__match489815489816%_
                   (lambda (_%$%e485078485102%_
                            _%$%hd485079485106%_
                            _%$%tl485080485109%_)
                     (if (let ()
                           (declare (not safe))
                           (gx#stx-pair? _%$%tl485080485109%_))
                         (let ((_%$%e485081485112%_
                                (let ()
                                  (declare (not safe))
                                  (gx#syntax-e _%$%tl485080485109%_))))
                           (let ((_%$%tl485083485119%_
                                  (##cdr _%$%e485081485112%_))
                                 (_%$%hd485082485116%_
                                  (##car _%$%e485081485112%_)))
                             (if (let ()
                                   (declare (not safe))
                                   (gx#stx-pair? _%$%hd485082485116%_))
                                 (let ((_%$%e485084485122%_
                                        (let ()
                                          (declare (not safe))
                                          (gx#syntax-e _%$%hd485082485116%_))))
                                   (let ((_%$%tl485086485129%_
                                          (##cdr _%$%e485084485122%_))
                                         (_%$%hd485085485126%_
                                          (##car _%$%e485084485122%_)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%tl485086485129%_))
                                         (let ((_%$%e485087485132%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%tl485086485129%_))))
                                           (let ((_%$%tl485089485139%_
                                                  (##cdr _%$%e485087485132%_))
                                                 (_%$%hd485088485136%_
                                                  (##car _%$%e485087485132%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#stx-null?
                                                    _%$%tl485089485139%_))
                                                 (_%__kont489799489800%_
                                                  _%$%tl485083485119%_
                                                  _%$%hd485088485136%_
                                                  _%$%hd485085485126%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g485070485095%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g485070485095%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g485070485095%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g485070485095%_))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx489794489796%_))
                  (let ((_%$%e485072485171%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx489794489796%_))))
                    (let ((_%$%tl485074485178%_ (##cdr _%$%e485072485171%_))
                          (_%$%hd485073485175%_ (##car _%$%e485072485171%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl485074485178%_))
                          (_%__kont489797489798%_)
                          (_%__match489815489816%_
                           _%$%e485072485171%_
                           _%$%hd485073485175%_
                           _%$%tl485074485178%_))))
                  (let () (declare (not safe)) (_%$%g485070485095%_))))))))
    (define |gxc[:0:]#declare-primitive-procedures|
      (lambda (_%$stx485189%_)
        (let* ((_%__stx489838489840%_ _%$stx485189%_)
               (_%$%g485194485225%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx489838489840%_)))))
          (let ((_%__kont489841489842%_
                 (lambda ()
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         '())))
                (_%__kont489843489844%_
                 (lambda (_%$%g485199485290%_
                          _%$%g485200485292%_
                          _%$%g485201485293%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-primitive-procedure))
                                     (cons _%$%g485201485293%_
                                           (let ((__tmp490547
                                                  (lambda (_%$%g485313485316%_
                                                           _%$%g485314485319%_)
                                                    (cons _%$%g485313485316%_
                                                          _%$%g485314485319%_))))
                                             (declare (not safe))
                                             (foldr__0
                                              __tmp490547
                                              '()
                                              _%$%g485200485292%_))))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'declare-primitive-procedures))
                                           _%$%g485199485290%_)
                                     '()))))))
            (let* ((_%__match489881489882%_
                    (lambda (_%$%e485202485232%_
                             _%$%hd485203485236%_
                             _%$%tl485204485239%_
                             _%$%e485205485242%_
                             _%$%hd485206485246%_
                             _%$%tl485207485249%_
                             _%$%e485208485252%_
                             _%$%hd485209485256%_
                             _%$%tl485210485259%_
                             _%__splice489845489846%_
                             _%$%target485211485262%_
                             _%$%tl485213485265%_)
                      (letrec ((_%$%loop485214485268%_
                                (lambda (_%$%hd485212485272%_
                                         _%$%sig485218485275%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd485212485272%_))
                                      (let ((_%$%e485215485277%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd485212485272%_))))
                                        (let ((_%$%lp-tl485217485284%_
                                               (##cdr _%$%e485215485277%_))
                                              (_%$%lp-hd485216485281%_
                                               (##car _%$%e485215485277%_)))
                                          (let ((__tmp490548
                                                 (cons _%$%lp-hd485216485281%_
                                                       _%$%sig485218485275%_)))
                                            (declare (not safe))
                                            (_%$%loop485214485268%_
                                             _%$%lp-tl485217485284%_
                                             __tmp490548))))
                                      (let ((_%$%sig485219485287%_
                                             (reverse _%$%sig485218485275%_)))
                                        (_%__kont489843489844%_
                                         _%$%tl485207485249%_
                                         _%$%sig485219485287%_
                                         _%$%hd485209485256%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop485214485268%_
                           _%$%target485211485262%_
                           '())))))
                   (_%__match489861489862%_
                    (lambda (_%$%e485202485232%_
                             _%$%hd485203485236%_
                             _%$%tl485204485239%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl485204485239%_))
                          (let ((_%$%e485205485242%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl485204485239%_))))
                            (let ((_%$%tl485207485249%_
                                   (##cdr _%$%e485205485242%_))
                                  (_%$%hd485206485246%_
                                   (##car _%$%e485205485242%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%hd485206485246%_))
                                  (let ((_%$%e485208485252%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%hd485206485246%_))))
                                    (let ((_%$%tl485210485259%_
                                           (##cdr _%$%e485208485252%_))
                                          (_%$%hd485209485256%_
                                           (##car _%$%e485208485252%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair/null?
                                             _%$%tl485210485259%_))
                                          (let ((_%__splice489845489846%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl485210485259%_
                                                    '0))))
                                            (let ((_%$%tl485213485265%_
                                                   (##vector-ref
                                                    _%__splice489845489846%_
                                                    '1))
                                                  (_%$%target485211485262%_
                                                   (##vector-ref
                                                    _%__splice489845489846%_
                                                    '0)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-null?
                                                     _%$%tl485213485265%_))
                                                  (_%__match489881489882%_
                                                   _%$%e485202485232%_
                                                   _%$%hd485203485236%_
                                                   _%$%tl485204485239%_
                                                   _%$%e485205485242%_
                                                   _%$%hd485206485246%_
                                                   _%$%tl485207485249%_
                                                   _%$%e485208485252%_
                                                   _%$%hd485209485256%_
                                                   _%$%tl485210485259%_
                                                   _%__splice489845489846%_
                                                   _%$%target485211485262%_
                                                   _%$%tl485213485265%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g485194485225%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g485194485225%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g485194485225%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g485194485225%_))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx489838489840%_))
                  (let ((_%$%e485196485329%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx489838489840%_))))
                    (let ((_%$%tl485198485336%_ (##cdr _%$%e485196485329%_))
                          (_%$%hd485197485333%_ (##car _%$%e485196485329%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl485198485336%_))
                          (_%__kont489841489842%_)
                          (_%__match489861489862%_
                           _%$%e485196485329%_
                           _%$%hd485197485333%_
                           _%$%tl485198485336%_))))
                  (let () (declare (not safe)) (_%$%g485194485225%_))))))))
    (define |gxc[:0:]#declare-primitive-procedure|
      (lambda (_%$stx485348%_)
        (let* ((_%__stx489884489886%_ _%$stx485348%_)
               (_%$%g485353485400%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx489884489886%_)))))
          (let ((_%__kont489887489888%_
                 (lambda (_%$%g485355485558%_ _%$%g485356485560%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'declare-primitive-case-lambda))
                         (cons _%$%g485356485560%_
                               (let ((__tmp490549
                                      (lambda (_%$%g485580485583%_
                                               _%$%g485581485586%_)
                                        (cons _%$%g485580485583%_
                                              _%$%g485581485586%_))))
                                 (declare (not safe))
                                 (foldr__0
                                  __tmp490549
                                  '()
                                  _%$%g485355485558%_))))))
                (_%__kont489891489892%_
                 (lambda (_%$%g485378485455%_ _%$%g485379485457%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'declare-primitive-lambda))
                         (cons _%$%g485379485457%_
                               (let ((__tmp490550
                                      (lambda (_%$%g485474485477%_
                                               _%$%g485475485480%_)
                                        (cons _%$%g485474485477%_
                                              _%$%g485475485480%_))))
                                 (declare (not safe))
                                 (foldr__0
                                  __tmp490550
                                  '()
                                  _%$%g485378485455%_)))))))
            (let* ((_%__match489951489952%_
                    (lambda (_%$%e485380485407%_
                             _%$%hd485381485411%_
                             _%$%tl485382485414%_
                             _%$%e485383485417%_
                             _%$%hd485384485421%_
                             _%$%tl485385485424%_
                             _%__splice489893489894%_
                             _%$%target485386485427%_
                             _%$%tl485388485430%_)
                      (letrec ((_%$%loop485389485433%_
                                (lambda (_%$%hd485387485437%_
                                         _%$%sig485393485440%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd485387485437%_))
                                      (let ((_%$%e485390485442%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd485387485437%_))))
                                        (let ((_%$%lp-tl485392485449%_
                                               (##cdr _%$%e485390485442%_))
                                              (_%$%lp-hd485391485446%_
                                               (##car _%$%e485390485442%_)))
                                          (let ((__tmp490551
                                                 (cons _%$%lp-hd485391485446%_
                                                       _%$%sig485393485440%_)))
                                            (declare (not safe))
                                            (_%$%loop485389485433%_
                                             _%$%lp-tl485392485449%_
                                             __tmp490551))))
                                      (let ((_%$%sig485394485452%_
                                             (reverse _%$%sig485393485440%_)))
                                        (_%__kont489891489892%_
                                         _%$%sig485394485452%_
                                         _%$%hd485384485421%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop485389485433%_
                           _%$%target485386485427%_
                           '())))))
                   (_%__match489943489944%_
                    (lambda (_%$%e485380485407%_
                             _%$%hd485381485411%_
                             _%$%tl485382485414%_
                             _%$%e485383485417%_
                             _%$%hd485384485421%_
                             _%$%tl485385485424%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair/null? _%$%tl485385485424%_))
                          (let ((_%__splice489893489894%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-split-splice->vector
                                    _%$%tl485385485424%_
                                    '0))))
                            (let ((_%$%tl485388485430%_
                                   (##vector-ref _%__splice489893489894%_ '1))
                                  (_%$%target485386485427%_
                                   (##vector-ref _%__splice489893489894%_ '0)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-null? _%$%tl485388485430%_))
                                  (_%__match489951489952%_
                                   _%$%e485380485407%_
                                   _%$%hd485381485411%_
                                   _%$%tl485382485414%_
                                   _%$%e485383485417%_
                                   _%$%hd485384485421%_
                                   _%$%tl485385485424%_
                                   _%__splice489893489894%_
                                   _%$%target485386485427%_
                                   _%$%tl485388485430%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g485353485400%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g485353485400%_)))))
                   (_%__match489931489932%_
                    (lambda (_%$%e485357485490%_
                             _%$%hd485358485494%_
                             _%$%tl485359485497%_
                             _%$%e485360485500%_
                             _%$%hd485361485504%_
                             _%$%tl485362485507%_
                             _%$%e485363485510%_
                             _%$%hd485364485514%_
                             _%$%tl485365485517%_
                             _%$%e485366485520%_
                             _%$%hd485367485524%_
                             _%$%tl485368485527%_
                             _%__splice489889489890%_
                             _%$%target485369485530%_
                             _%$%tl485371485533%_)
                      (letrec ((_%$%loop485372485536%_
                                (lambda (_%$%hd485370485540%_
                                         _%$%sig485376485543%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd485370485540%_))
                                      (let ((_%$%e485373485545%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd485370485540%_))))
                                        (let ((_%$%lp-tl485375485552%_
                                               (##cdr _%$%e485373485545%_))
                                              (_%$%lp-hd485374485549%_
                                               (##car _%$%e485373485545%_)))
                                          (let ((__tmp490552
                                                 (cons _%$%lp-hd485374485549%_
                                                       _%$%sig485376485543%_)))
                                            (declare (not safe))
                                            (_%$%loop485372485536%_
                                             _%$%lp-tl485375485552%_
                                             __tmp490552))))
                                      (let ((_%$%sig485377485555%_
                                             (reverse _%$%sig485376485543%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-null?
                                               _%$%tl485365485517%_))
                                            (_%__kont489887489888%_
                                             _%$%sig485377485555%_
                                             _%$%hd485361485504%_)
                                            (_%__match489943489944%_
                                             _%$%e485357485490%_
                                             _%$%hd485358485494%_
                                             _%$%tl485359485497%_
                                             _%$%e485360485500%_
                                             _%$%hd485361485504%_
                                             _%$%tl485362485507%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop485372485536%_
                           _%$%target485369485530%_
                           '()))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx489884489886%_))
                  (let ((_%$%e485357485490%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx489884489886%_))))
                    (let ((_%$%tl485359485497%_ (##cdr _%$%e485357485490%_))
                          (_%$%hd485358485494%_ (##car _%$%e485357485490%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl485359485497%_))
                          (let ((_%$%e485360485500%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl485359485497%_))))
                            (let ((_%$%tl485362485507%_
                                   (##cdr _%$%e485360485500%_))
                                  (_%$%hd485361485504%_
                                   (##car _%$%e485360485500%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl485362485507%_))
                                  (let ((_%$%e485363485510%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl485362485507%_))))
                                    (let ((_%$%tl485365485517%_
                                           (##cdr _%$%e485363485510%_))
                                          (_%$%hd485364485514%_
                                           (##car _%$%e485363485510%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%hd485364485514%_))
                                          (let ((_%$%e485366485520%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%hd485364485514%_))))
                                            (let ((_%$%tl485368485527%_
                                                   (##cdr _%$%e485366485520%_))
                                                  (_%$%hd485367485524%_
                                                   (##car _%$%e485366485520%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd485367485524%_))
                                                  (if (let ((__tmp490553
                                                             |gxc[1]#_g490554_|))
                                                        (declare (not safe))
                                                        (gx#free-identifier=?
                                                         __tmp490553
                                                         _%$%hd485367485524%_))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair/null?
                                                             _%$%tl485368485527%_))
                                                          (let ((_%__splice489889489890%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-split-splice->vector
                            _%$%tl485368485527%_
                            '0))))
                    (let ((_%$%tl485371485533%_
                           (##vector-ref _%__splice489889489890%_ '1))
                          (_%$%target485369485530%_
                           (##vector-ref _%__splice489889489890%_ '0)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl485371485533%_))
                          (_%__match489931489932%_
                           _%$%e485357485490%_
                           _%$%hd485358485494%_
                           _%$%tl485359485497%_
                           _%$%e485360485500%_
                           _%$%hd485361485504%_
                           _%$%tl485362485507%_
                           _%$%e485363485510%_
                           _%$%hd485364485514%_
                           _%$%tl485365485517%_
                           _%$%e485366485520%_
                           _%$%hd485367485524%_
                           _%$%tl485368485527%_
                           _%__splice489889489890%_
                           _%$%target485369485530%_
                           _%$%tl485371485533%_)
                          (_%__match489943489944%_
                           _%$%e485357485490%_
                           _%$%hd485358485494%_
                           _%$%tl485359485497%_
                           _%$%e485360485500%_
                           _%$%hd485361485504%_
                           _%$%tl485362485507%_))))
                  (_%__match489943489944%_
                   _%$%e485357485490%_
                   _%$%hd485358485494%_
                   _%$%tl485359485497%_
                   _%$%e485360485500%_
                   _%$%hd485361485504%_
                   _%$%tl485362485507%_))
              (_%__match489943489944%_
               _%$%e485357485490%_
               _%$%hd485358485494%_
               _%$%tl485359485497%_
               _%$%e485360485500%_
               _%$%hd485361485504%_
               _%$%tl485362485507%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match489943489944%_
                                                   _%$%e485357485490%_
                                                   _%$%hd485358485494%_
                                                   _%$%tl485359485497%_
                                                   _%$%e485360485500%_
                                                   _%$%hd485361485504%_
                                                   _%$%tl485362485507%_))))
                                          (_%__match489943489944%_
                                           _%$%e485357485490%_
                                           _%$%hd485358485494%_
                                           _%$%tl485359485497%_
                                           _%$%e485360485500%_
                                           _%$%hd485361485504%_
                                           _%$%tl485362485507%_))))
                                  (_%__match489943489944%_
                                   _%$%e485357485490%_
                                   _%$%hd485358485494%_
                                   _%$%tl485359485497%_
                                   _%$%e485360485500%_
                                   _%$%hd485361485504%_
                                   _%$%tl485362485507%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g485353485400%_)))))
                  (let () (declare (not safe)) (_%$%g485353485400%_))))))))
    (define |gxc[1]#verify-procedure!|
      (lambda (_%ctx487036%_ _%id487038%_)
        (let ((_%proc487042%_
               (let ((__tmp490555
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#eval-syntax__0 _%id487038%_)))))
                 (declare (not safe))
                 (with-catch false __tmp490555))))
          (if (procedure? _%proc487042%_)
              '#!void
              (let ()
                (declare (not safe))
                (gx#raise-syntax-error
                 '#f
                 '"unknown procedure"
                 _%ctx487036%_
                 _%id487038%_))))))
    (define |gxc[1]#verify-class!|
      (lambda (_%ctx487027%_ _%id487029%_)
        (let ((_%klass487033%_
               (let ((__tmp490556
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#eval-syntax__0 _%id487029%_)))))
                 (declare (not safe))
                 (with-catch false __tmp490556))))
          (if (##structure-instance-of? _%klass487033%_ 'class)
              '#!void
              (let ()
                (declare (not safe))
                (gx#raise-syntax-error
                 '#f
                 '"unknown class"
                 _%ctx487027%_
                 _%id487029%_))))))
    (define |gxc[1]#primitive-type-term|
      (lambda (_%ctx486803%_ _%spec486805%_)
        (letrec ((_%project486807%_
                  (lambda (_%type486887%_)
                    (let* ((_%$%g486889486913%_
                            (let ((__method490515
                                   (let ()
                                     (declare (not safe))
                                     (method-ref _%type486887%_ ':type))))
                              (if __method490515
                                  (let ()
                                    (declare (not safe))
                                    (__method490515 _%type486887%_))
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (error '"Missing method"
                                             _%type486887%_
                                             ':type))
                                    '#!void))))
                           (_%$%else486893486925%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Unsupported primitive signature type"
                                 _%ctx486803%_
                                 _%spec486805%_)))))
                      (let ((_%$%K486905486996%_
                             (lambda (_%args486991%_
                                      _%base486993%_
                                      _%name486994%_)
                               (cons 'application
                                     (cons _%name486994%_
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (_%project486807%_
                                                    _%base486993%_))
                                                 (map _%project486807%_
                                                      _%args486991%_))))))
                            (_%$%K486898486966%_
                             (lambda (_%descriptor486963%_)
                               (##structure-ref
                                (let ()
                                  (declare (not safe))
                                  (gx#resolve-identifier__0
                                   _%descriptor486963%_))
                                '1
                                gx#binding::t
                                '#f)))
                            (_%$%K486895486935%_
                             (lambda (_%args486931%_ _%tag486933%_)
                               (cons _%tag486933%_
                                     (map _%project486807%_ _%args486931%_)))))
                        (let* ((_%__match489993489994%_
                                (lambda (_%$%hd486896486939%_
                                         _%$%tl486897486942%_)
                                  (if (##eq? _%$%hd486896486939%_ 'values)
                                      (let ((_%tag486945%_
                                             _%$%hd486896486939%_)
                                            (_%args486954%_
                                             _%$%tl486897486942%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K486895486935%_
                                           _%args486954%_
                                           _%tag486945%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else486893486925%_)))))
                               (_%__match489989489990%_
                                (lambda (_%$%hd486896486939%_
                                         _%$%tl486897486942%_)
                                  (if (##eq? _%$%hd486896486939%_ 'union)
                                      (let ((_%tag486945%_
                                             _%$%hd486896486939%_)
                                            (_%args486951%_
                                             _%$%tl486897486942%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K486895486935%_
                                           _%args486951%_
                                           _%tag486945%_)))
                                      (_%__match489993489994%_
                                       _%$%hd486896486939%_
                                       _%$%tl486897486942%_)))))
                          (if (pair? _%$%g486889486913%_)
                              (let ((_%$%tl486907487003%_
                                     (##cdr _%$%g486889486913%_))
                                    (_%$%hd486906487000%_
                                     (##car _%$%g486889486913%_)))
                                (if (##eq? _%$%hd486906487000%_ 'application)
                                    (if (pair? _%$%tl486907487003%_)
                                        (let ((_%$%tl486909487009%_
                                               (##cdr _%$%tl486907487003%_))
                                              (_%$%hd486908487006%_
                                               (##car _%$%tl486907487003%_)))
                                          (if (pair? _%$%tl486909487009%_)
                                              (let ((_%$%tl486911487018%_
                                                     (##cdr _%$%tl486909487009%_))
                                                    (_%$%hd486910487015%_
                                                     (##car _%$%tl486909487009%_)))
                                                (let ((_%name487012%_
                                                       _%$%hd486908487006%_)
                                                      (_%base487021%_
                                                       _%$%hd486910487015%_)
                                                      (_%args487024%_
                                                       _%$%tl486911487018%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%K486905486996%_
                                                     _%args487024%_
                                                     _%base487021%_
                                                     _%name487012%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else486893486925%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else486893486925%_)))
                                    (if (##eq? _%$%hd486906487000%_ 'class)
                                        (if (pair? _%$%tl486907487003%_)
                                            (let ((_%$%tl486902486976%_
                                                   (##cdr _%$%tl486907487003%_)))
                                              (if (pair? _%$%tl486902486976%_)
                                                  (let* ((_%$%hd486903486980%_
                                                          (##car _%$%tl486902486976%_))
                                                         (_%descriptor486984%_
                                                          _%$%hd486903486980%_))
                                                    (declare (not safe))
                                                    (_%$%K486898486966%_
                                                     _%descriptor486984%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else486893486925%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else486893486925%_)))
                                        (if (##eq? _%$%hd486906487000%_
                                                   'nullable)
                                            (let ((_%tag486945%_
                                                   _%$%hd486906487000%_)
                                                  (_%args486948%_
                                                   _%$%tl486907487003%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K486895486935%_
                                                 _%args486948%_
                                                 _%tag486945%_)))
                                            (_%__match489989489990%_
                                             _%$%hd486906487000%_
                                             _%$%tl486907487003%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%else486893486925%_)))))))))
          (let* ((_%__stx489998490000%_ _%spec486805%_)
                 (_%$%g486811486825%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx489998490000%_)))))
            (let ((_%__kont490001490002%_
                   (lambda (_%$%g486813486867%_)
                     (cons 'soft
                           (cons (|gxc[1]#primitive-type-term|
                                  _%ctx486803%_
                                  _%$%g486813486867%_)
                                 '()))))
                  (_%__kont490003490004%_
                   (lambda ()
                     (if (or (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%spec486805%_))
                             (let ()
                               (declare (not safe))
                               (|gerbil/core/contract~TypeReference[1]#type-identifier?|
                                _%spec486805%_)))
                         (let ((__tmp490557
                                (let ()
                                  (declare (not safe))
                                  (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                   _%ctx486803%_
                                   _%spec486805%_))))
                           (declare (not safe))
                           (_%project486807%_ __tmp490557))
                         (begin
                           (|gxc[1]#verify-class!|
                            _%ctx486803%_
                            _%spec486805%_)
                           (let ()
                             (declare (not safe))
                             (gx#stx-e _%spec486805%_)))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx489998490000%_))
                  (let ((_%$%e486814486847%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx489998490000%_))))
                    (let ((_%$%tl486816486854%_ (##cdr _%$%e486814486847%_))
                          (_%$%hd486815486851%_ (##car _%$%e486814486847%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#identifier? _%$%hd486815486851%_))
                          (if (let ((__tmp490558 |gxc[1]#_g490559_|))
                                (declare (not safe))
                                (gx#free-identifier=?
                                 __tmp490558
                                 _%$%hd486815486851%_))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl486816486854%_))
                                  (let ((_%$%e486817486857%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl486816486854%_))))
                                    (let ((_%$%tl486819486864%_
                                           (##cdr _%$%e486817486857%_))
                                          (_%$%hd486818486861%_
                                           (##car _%$%e486817486857%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl486819486864%_))
                                          (_%__kont490001490002%_
                                           _%$%hd486818486861%_)
                                          (_%__kont490003490004%_))))
                                  (_%__kont490003490004%_))
                              (_%__kont490003490004%_))
                          (_%__kont490003490004%_))))
                  (_%__kont490003490004%_)))))))
    (define |gxc[1]#parse-signature|
      (lambda (_%ctx485984%_ _%proc485986%_ _%sig485987%_)
        (letrec ((_%signature-arity485989%_
                  (lambda (_%args486735%_)
                    (let _%loop486738%_ ((_%rest486741%_ _%args486735%_)
                                         (_%count486743%_ '0))
                      (let* ((_%$%rest486744486755%_ _%rest486741%_)
                             (_%$%E486748486761%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (error '"No clause matching"
                                         _%$%rest486744486755%_
                                         '([_ . rest])
                                         '([])
                                         '(_)))
                                '#!void)))
                        (let ((_%$%K486751486792%_
                               (lambda (_%rest486789%_)
                                 (let ((__tmp490560 (fx+ _%count486743%_ '1)))
                                   (declare (not safe))
                                   (_%loop486738%_
                                    _%rest486789%_
                                    __tmp490560))))
                              (_%$%K486750486781%_ (lambda () _%count486743%_))
                              (_%$%K486749486769%_
                               (lambda () (cons _%count486743%_ '()))))
                          (let ((_%$%try-match486746486785%_
                                 (lambda ()
                                   (if (null? _%$%rest486744486755%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K486750486781%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K486749486769%_))))))
                            (if (pair? _%$%rest486744486755%_)
                                (let* ((_%$%tl486753486796%_
                                        (##cdr _%$%rest486744486755%_))
                                       (_%rest486800%_ _%$%tl486753486796%_))
                                  (declare (not safe))
                                  (_%$%K486751486792%_ _%rest486800%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%try-match486746486785%_)))))))))
                 (_%make-signature485991%_
                  (lambda (_%args486548%_
                           _%return486550%_
                           _%effect486551%_
                           _%unchecked486552%_)
                    (letrec* ((_%domain486554%_
                               (lambda (_%formals486726%_)
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-pair? _%formals486726%_))
                                     (cons (|gxc[1]#primitive-type-term|
                                            _%ctx485984%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#stx-car _%formals486726%_)))
                                           (let ((__tmp490561
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#stx-cdr
                                                     _%formals486726%_))))
                                             (declare (not safe))
                                             (_%domain486554%_ __tmp490561)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-null? _%formals486726%_))
                                         '()
                                         (|gxc[1]#primitive-type-term|
                                          _%ctx485984%_
                                          _%formals486726%_)))))
                              (_g490562_
                               (let ((_g490563_
                                      (if _%unchecked486552%_
                                          (|gxc[1]#verify-procedure!|
                                           _%ctx485984%_
                                           _%unchecked486552%_)
                                          '#!void)))
                                 #!void
                                 _g490563_))
                              (_%soft-rest?486556%_
                               (let* ((_%__stx490034490036%_ _%args486548%_)
                                      (_%$%g486667486680%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx490034490036%_)))))
                                 (let ((_%__kont490037490038%_ (lambda () '#t))
                                       (_%__kont490039490040%_
                                        (lambda () '#f)))
                                   (if (let ()
                                         (declare (not safe))
                                         (gx#stx-pair? _%__stx490034490036%_))
                                       (let ((_%$%e486669486698%_
                                              (let ()
                                                (declare (not safe))
                                                (gx#syntax-e
                                                 _%__stx490034490036%_))))
                                         (let ((_%$%tl486671486705%_
                                                (##cdr _%$%e486669486698%_))
                                               (_%$%hd486670486702%_
                                                (##car _%$%e486669486698%_)))
                                           (if (let ()
                                                 (declare (not safe))
                                                 (gx#identifier?
                                                  _%$%hd486670486702%_))
                                               (if (let ((__tmp490565
                                                          |gxc[1]#_g490566_|))
                                                     (declare (not safe))
                                                     (gx#free-identifier=?
                                                      __tmp490565
                                                      _%$%hd486670486702%_))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%tl486671486705%_))
                                                       (let ((_%$%e486672486708%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%tl486671486705%_))))
                 (let ((_%$%tl486674486715%_ (##cdr _%$%e486672486708%_))
                       (_%$%hd486673486712%_ (##car _%$%e486672486708%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#stx-null? _%$%tl486674486715%_))
                       (_%__kont490037490038%_)
                       (_%__kont490039490040%_))))
               (_%__kont490039490040%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont490039490040%_))
                                               (_%__kont490039490040%_))))
                                       (_%__kont490039490040%_))))))
                      (let ((_%arity486560%_
                             (if _%soft-rest?486556%_
                                 (cons '0 '())
                                 (let ((__tmp490567
                                        (let ()
                                          (declare (not safe))
                                          (gx#stx-map1
                                           gx#stx-e
                                           _%args486548%_))))
                                   (declare (not safe))
                                   (_%signature-arity485989%_ __tmp490567)))))
                        (if _%effect486551%_
                            (let ((_%effect486563%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax->datum _%effect486551%_))))
                              (if (and (list? _%effect486563%_)
                                       (let ()
                                         (declare (not safe))
                                         (andmap__0 symbol? _%effect486563%_)))
                                  '#!void
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"bad effect"
                                     _%ctx485984%_
                                     _%proc485986%_
                                     _%effect486563%_))))
                            '#!void)
                        (cons _%arity486560%_
                              (cons (let* ((_%$%g486566486589%_
                                            (lambda (_%$%g486567486585%_)
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g486567486585%_))))
                                           (_%$%g486565486662%_
                                            (lambda (_%$%g486567486593%_)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%g486567486593%_))
                                                  (let ((_%$%e486572486596%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%g486567486593%_))))
                                                    (let ((_%$%hd486573486600%_
                                                           (##car _%$%e486572486596%_))
                                                          (_%$%tl486574486603%_
                                                           (##cdr _%$%e486572486596%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl486574486603%_))
                                                          (let ((_%$%e486575486606%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl486574486603%_))))
                    (let ((_%$%hd486576486610%_ (##car _%$%e486575486606%_))
                          (_%$%tl486577486613%_ (##cdr _%$%e486575486606%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl486577486613%_))
                          (let ((_%$%e486578486616%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl486577486613%_))))
                            (let ((_%$%hd486579486620%_
                                   (##car _%$%e486578486616%_))
                                  (_%$%tl486580486623%_
                                   (##cdr _%$%e486578486616%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl486580486623%_))
                                  (let ((_%$%e486581486626%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl486580486623%_))))
                                    (let ((_%$%hd486582486630%_
                                           (##car _%$%e486581486626%_))
                                          (_%$%tl486583486633%_
                                           (##cdr _%$%e486581486626%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl486583486633%_))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'make-!signature))
                                                (cons 'arguments:
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'quote))
                          (cons _%$%hd486573486600%_ '()))
                    (cons 'return:
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd486576486610%_ '()))
                                (cons 'effect:
                                      (cons (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     'quote))
                                                  (cons _%$%hd486579486620%_
                                                        '()))
                                            (cons 'unchecked:
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons _%$%hd486582486630%_ '()))
                (cons 'origin:
                      (cons (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0 '#f 'quote))
                                  (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0 '#f 'builtin))
                                        '()))
                            '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g486566486589%_
                                             _%$%g486567486593%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g486566486589%_
                                     _%$%g486567486593%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g486566486589%_ _%$%g486567486593%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g486566486589%_ _%$%g486567486593%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g486566486589%_
                                                     _%$%g486567486593%_)))))
                                           (__tmp490568
                                            (list (if _%soft-rest?486556%_
                                                      (|gxc[1]#primitive-type-term|
                                                       _%ctx485984%_
                                                       _%args486548%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%domain486554%_
                                                         _%args486548%_)))
                                                  (|gxc[1]#primitive-type-term|
                                                   _%ctx485984%_
                                                   _%return486550%_)
                                                  _%effect486551%_
                                                  _%unchecked486552%_)))
                                      (declare (not safe))
                                      (_%$%g486565486662%_ __tmp490568))
                                    '())))))))
          (|gxc[1]#verify-procedure!| _%ctx485984%_ _%proc485986%_)
          (let* ((_%__stx490062490064%_ _%sig485987%_)
                 (_%$%g485998486101%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx490062490064%_)))))
            (let ((_%__kont490065490066%_
                   (lambda (_%$%g486000486529%_ _%$%g486001486531%_)
                     (let ()
                       (declare (not safe))
                       (_%make-signature485991%_
                        _%$%g486001486531%_
                        _%$%g486000486529%_
                        '#f
                        '#f))))
                  (_%__kont490067490068%_
                   (lambda (_%$%g486008486480%_
                            _%$%g486009486482%_
                            _%$%g486010486483%_)
                     (let ()
                       (declare (not safe))
                       (_%make-signature485991%_
                        _%$%g486010486483%_
                        _%$%g486009486482%_
                        _%$%g486008486480%_
                        '#f))))
                  (_%__kont490069490070%_
                   (lambda (_%$%g486024486404%_
                            _%$%g486025486406%_
                            _%$%g486026486407%_)
                     (let ((__tmp490569
                            (let ((__tmp490570
                                   (let ()
                                     (declare (not safe))
                                     (gx#stx-e _%proc485986%_))))
                              (declare (not safe))
                              (make-symbol__1 '"##" __tmp490570))))
                       (declare (not safe))
                       (_%make-signature485991%_
                        _%$%g486026486407%_
                        _%$%g486025486406%_
                        _%$%g486024486404%_
                        __tmp490569))))
                  (_%__kont490071490072%_
                   (lambda (_%$%g486044486310%_
                            _%$%g486045486312%_
                            _%$%g486046486313%_
                            _%$%g486047486314%_)
                     (let ((__tmp490571
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%g486044486310%_))))
                       (declare (not safe))
                       (_%make-signature485991%_
                        _%$%g486047486314%_
                        _%$%g486046486313%_
                        _%$%g486045486312%_
                        __tmp490571))))
                  (_%__kont490073490074%_
                   (lambda (_%$%g486068486217%_ _%$%g486069486219%_)
                     (let ((__tmp490572
                            (let ((__tmp490573
                                   (let ()
                                     (declare (not safe))
                                     (gx#stx-e _%proc485986%_))))
                              (declare (not safe))
                              (make-symbol__1 '"##" __tmp490573))))
                       (declare (not safe))
                       (_%make-signature485991%_
                        _%$%g486069486219%_
                        _%$%g486068486217%_
                        '#f
                        __tmp490572))))
                  (_%__kont490075490076%_
                   (lambda (_%$%g486080486152%_
                            _%$%g486081486154%_
                            _%$%g486082486155%_)
                     (let ((__tmp490574
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%g486080486152%_))))
                       (declare (not safe))
                       (_%make-signature485991%_
                        _%$%g486082486155%_
                        _%$%g486081486154%_
                        '#f
                        __tmp490574)))))
              (let* ((_%__match490267490268%_
                      (lambda (_%$%e486083486108%_
                               _%$%hd486084486112%_
                               _%$%tl486085486115%_
                               _%$%e486086486118%_
                               _%$%hd486087486122%_
                               _%$%tl486088486125%_
                               _%$%e486089486128%_
                               _%$%hd486090486132%_
                               _%$%tl486091486135%_
                               _%$%e486092486138%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl486091486135%_))
                            (let ((_%$%e486093486142%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl486091486135%_))))
                              (let ((_%$%tl486095486149%_
                                     (##cdr _%$%e486093486142%_))
                                    (_%$%hd486094486146%_
                                     (##car _%$%e486093486142%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl486095486149%_))
                                    (_%__kont490075490076%_
                                     _%$%hd486094486146%_
                                     _%$%hd486087486122%_
                                     _%$%hd486084486112%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g485998486101%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g485998486101%_)))))
                     (_%__match490239490240%_
                      (lambda (_%$%e486070486183%_
                               _%$%hd486071486187%_
                               _%$%tl486072486190%_
                               _%$%e486073486193%_
                               _%$%hd486074486197%_
                               _%$%tl486075486200%_
                               _%$%e486076486203%_
                               _%$%hd486077486207%_
                               _%$%tl486078486210%_
                               _%$%e486079486213%_)
                        (if (equal? _%$%e486079486213%_ 'unchecked:)
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-null? _%$%tl486078486210%_))
                                (_%__kont490073490074%_
                                 _%$%hd486074486197%_
                                 _%$%hd486071486187%_)
                                (_%__match490267490268%_
                                 _%$%e486070486183%_
                                 _%$%hd486071486187%_
                                 _%$%tl486072486190%_
                                 _%$%e486073486193%_
                                 _%$%hd486074486197%_
                                 _%$%tl486075486200%_
                                 _%$%e486076486203%_
                                 _%$%hd486077486207%_
                                 _%$%tl486078486210%_
                                 _%$%e486079486213%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g485998486101%_)))))
                     (_%__match490209490210%_
                      (lambda (_%$%e486048486242%_
                               _%$%hd486049486246%_
                               _%$%tl486050486249%_
                               _%$%e486051486252%_
                               _%$%hd486052486256%_
                               _%$%tl486053486259%_
                               _%$%e486054486262%_
                               _%$%hd486055486266%_
                               _%$%tl486056486269%_
                               _%$%e486057486272%_
                               _%$%e486058486276%_
                               _%$%hd486059486280%_
                               _%$%tl486060486283%_
                               _%$%e486061486286%_
                               _%$%hd486062486290%_
                               _%$%tl486063486293%_
                               _%$%e486064486296%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl486063486293%_))
                            (let ((_%$%e486065486300%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl486063486293%_))))
                              (let ((_%$%tl486067486307%_
                                     (##cdr _%$%e486065486300%_))
                                    (_%$%hd486066486304%_
                                     (##car _%$%e486065486300%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl486067486307%_))
                                    (_%__kont490071490072%_
                                     _%$%hd486066486304%_
                                     _%$%hd486059486280%_
                                     _%$%hd486052486256%_
                                     _%$%hd486049486246%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g485998486101%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g485998486101%_)))))
                     (_%__match490153490154%_
                      (lambda (_%$%e486027486346%_
                               _%$%hd486028486350%_
                               _%$%tl486029486353%_
                               _%$%e486030486356%_
                               _%$%hd486031486360%_
                               _%$%tl486032486363%_
                               _%$%e486033486366%_
                               _%$%hd486034486370%_
                               _%$%tl486035486373%_
                               _%$%e486036486376%_
                               _%$%e486037486380%_
                               _%$%hd486038486384%_
                               _%$%tl486039486387%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl486039486387%_))
                            (let ((_%$%e486040486390%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl486039486387%_))))
                              (let ((_%$%tl486042486397%_
                                     (##cdr _%$%e486040486390%_))
                                    (_%$%hd486041486394%_
                                     (##car _%$%e486040486390%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-datum? _%$%hd486041486394%_))
                                    (let ((_%$%e486043486400%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#stx-e _%$%hd486041486394%_))))
                                      (if (equal? _%$%e486043486400%_
                                                  'unchecked:)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl486042486397%_))
                                              (_%__kont490069490070%_
                                               _%$%hd486038486384%_
                                               _%$%hd486031486360%_
                                               _%$%hd486028486350%_)
                                              (_%__match490209490210%_
                                               _%$%e486027486346%_
                                               _%$%hd486028486350%_
                                               _%$%tl486029486353%_
                                               _%$%e486030486356%_
                                               _%$%hd486031486360%_
                                               _%$%tl486032486363%_
                                               _%$%e486033486366%_
                                               _%$%hd486034486370%_
                                               _%$%tl486035486373%_
                                               _%$%e486036486376%_
                                               _%$%e486037486380%_
                                               _%$%hd486038486384%_
                                               _%$%tl486039486387%_
                                               _%$%e486040486390%_
                                               _%$%hd486041486394%_
                                               _%$%tl486042486397%_
                                               _%$%e486043486400%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g485998486101%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g485998486101%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g485998486101%_)))))
                     (_%__match490103490104%_
                      (lambda (_%$%e486011486436%_
                               _%$%hd486012486440%_
                               _%$%tl486013486443%_
                               _%$%e486014486446%_
                               _%$%hd486015486450%_
                               _%$%tl486016486453%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl486016486453%_))
                            (let ((_%$%e486017486456%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl486016486453%_))))
                              (let ((_%$%tl486019486463%_
                                     (##cdr _%$%e486017486456%_))
                                    (_%$%hd486018486460%_
                                     (##car _%$%e486017486456%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-datum? _%$%hd486018486460%_))
                                    (let ((_%$%e486020486466%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#stx-e _%$%hd486018486460%_))))
                                      (if (equal? _%$%e486020486466%_ 'effect:)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl486019486463%_))
                                              (let ((_%$%e486021486470%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl486019486463%_))))
                                                (let ((_%$%tl486023486477%_
                                                       (##cdr _%$%e486021486470%_))
                                                      (_%$%hd486022486474%_
                                                       (##car _%$%e486021486470%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl486023486477%_))
                                                      (_%__kont490067490068%_
                                                       _%$%hd486022486474%_
                                                       _%$%hd486015486450%_
                                                       _%$%hd486012486440%_)
                                                      (_%__match490153490154%_
                                                       _%$%e486011486436%_
                                                       _%$%hd486012486440%_
                                                       _%$%tl486013486443%_
                                                       _%$%e486014486446%_
                                                       _%$%hd486015486450%_
                                                       _%$%tl486016486453%_
                                                       _%$%e486017486456%_
                                                       _%$%hd486018486460%_
                                                       _%$%tl486019486463%_
                                                       _%$%e486020486466%_
                                                       _%$%e486021486470%_
                                                       _%$%hd486022486474%_
                                                       _%$%tl486023486477%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g485998486101%_)))
                                          (_%__match490239490240%_
                                           _%$%e486011486436%_
                                           _%$%hd486012486440%_
                                           _%$%tl486013486443%_
                                           _%$%e486014486446%_
                                           _%$%hd486015486450%_
                                           _%$%tl486016486453%_
                                           _%$%e486017486456%_
                                           _%$%hd486018486460%_
                                           _%$%tl486019486463%_
                                           _%$%e486020486466%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g485998486101%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g485998486101%_))))))
                (if (let ()
                      (declare (not safe))
                      (gx#stx-pair? _%__stx490062490064%_))
                    (let ((_%$%e486002486509%_
                           (let ()
                             (declare (not safe))
                             (gx#syntax-e _%__stx490062490064%_))))
                      (let ((_%$%tl486004486516%_ (##cdr _%$%e486002486509%_))
                            (_%$%hd486003486513%_ (##car _%$%e486002486509%_)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl486004486516%_))
                            (let ((_%$%e486005486519%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl486004486516%_))))
                              (let ((_%$%tl486007486526%_
                                     (##cdr _%$%e486005486519%_))
                                    (_%$%hd486006486523%_
                                     (##car _%$%e486005486519%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl486007486526%_))
                                    (_%__kont490065490066%_
                                     _%$%hd486006486523%_
                                     _%$%hd486003486513%_)
                                    (_%__match490103490104%_
                                     _%$%e486002486509%_
                                     _%$%hd486003486513%_
                                     _%$%tl486004486516%_
                                     _%$%e486005486519%_
                                     _%$%hd486006486523%_
                                     _%$%tl486007486526%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g485998486101%_)))))
                    (let () (declare (not safe)) (_%$%g485998486101%_)))))))))
    (define |gxc[1]#signature->unchecked-signature|
      (lambda (_%sig485595%_)
        (let* ((_%$%g485598485678%_
                (lambda (_%$%g485599485674%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g485599485674%_))))
               (_%$%g485597485980%_
                (lambda (_%$%g485599485682%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g485599485682%_))
                      (let ((_%$%e485605485685%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g485599485682%_))))
                        (let ((_%$%hd485606485689%_
                               (##car _%$%e485605485685%_))
                              (_%$%tl485607485692%_
                               (##cdr _%$%e485605485685%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl485607485692%_))
                              (let ((_%$%e485608485695%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl485607485692%_))))
                                (let ((_%$%hd485609485699%_
                                       (##car _%$%e485608485695%_))
                                      (_%$%tl485610485702%_
                                       (##cdr _%$%e485608485695%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-datum? _%$%hd485609485699%_))
                                      (let ((_%$%e485611485705%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#stx-e
                                                _%$%hd485609485699%_))))
                                        (if (equal? _%$%e485611485705%_
                                                    'arguments:)
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl485610485702%_))
                                                (let ((_%$%e485612485709%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl485610485702%_))))
                                                  (let ((_%$%hd485613485713%_
                                                         (##car _%$%e485612485709%_))
                                                        (_%$%tl485614485716%_
                                                         (##cdr _%$%e485612485709%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd485613485713%_))
                                                        (let ((_%$%e485615485719%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd485613485713%_))))
                  (let ((_%$%hd485616485723%_ (##car _%$%e485615485719%_))
                        (_%$%tl485617485726%_ (##cdr _%$%e485615485719%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#identifier? _%$%hd485616485723%_))
                        (if (let ((__tmp490575 |gxc[1]#_g490576_|))
                              (declare (not safe))
                              (gx#free-identifier=?
                               __tmp490575
                               _%$%hd485616485723%_))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl485617485726%_))
                                (let ((_%$%e485618485729%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl485617485726%_))))
                                  (let ((_%$%hd485619485733%_
                                         (##car _%$%e485618485729%_))
                                        (_%$%tl485620485736%_
                                         (##cdr _%$%e485618485729%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl485620485736%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl485614485716%_))
                                            (let ((_%$%e485621485739%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl485614485716%_))))
                                              (let ((_%$%hd485622485743%_
                                                     (##car _%$%e485621485739%_))
                                                    (_%$%tl485623485746%_
                                                     (##cdr _%$%e485621485739%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-datum?
                                                       _%$%hd485622485743%_))
                                                    (let ((_%$%e485624485749%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-e
                                                              _%$%hd485622485743%_))))
                                                      (if (equal? _%$%e485624485749%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          'return:)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl485623485746%_))
                      (let ((_%$%e485625485753%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl485623485746%_))))
                        (let ((_%$%hd485626485757%_
                               (##car _%$%e485625485753%_))
                              (_%$%tl485627485760%_
                               (##cdr _%$%e485625485753%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%hd485626485757%_))
                              (let ((_%$%e485628485763%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%hd485626485757%_))))
                                (let ((_%$%hd485629485767%_
                                       (##car _%$%e485628485763%_))
                                      (_%$%tl485630485770%_
                                       (##cdr _%$%e485628485763%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#identifier? _%$%hd485629485767%_))
                                      (if (let ((__tmp490577
                                                 |gxc[1]#_g490578_|))
                                            (declare (not safe))
                                            (gx#free-identifier=?
                                             __tmp490577
                                             _%$%hd485629485767%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl485630485770%_))
                                              (let ((_%$%e485631485773%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl485630485770%_))))
                                                (let ((_%$%hd485632485777%_
                                                       (##car _%$%e485631485773%_))
                                                      (_%$%tl485633485780%_
                                                       (##cdr _%$%e485631485773%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl485633485780%_))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl485627485760%_))
                                                          (let ((_%$%e485634485783%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl485627485760%_))))
                    (let ((_%$%hd485635485787%_ (##car _%$%e485634485783%_))
                          (_%$%tl485636485790%_ (##cdr _%$%e485634485783%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-datum? _%$%hd485635485787%_))
                          (let ((_%$%e485637485793%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#stx-e _%$%hd485635485787%_))))
                            (if (equal? _%$%e485637485793%_ 'effect:)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%tl485636485790%_))
                                    (let ((_%$%e485638485797%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%tl485636485790%_))))
                                      (let ((_%$%hd485639485801%_
                                             (##car _%$%e485638485797%_))
                                            (_%$%tl485640485804%_
                                             (##cdr _%$%e485638485797%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%hd485639485801%_))
                                            (let ((_%$%e485641485807%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%hd485639485801%_))))
                                              (let ((_%$%hd485642485811%_
                                                     (##car _%$%e485641485807%_))
                                                    (_%$%tl485643485814%_
                                                     (##cdr _%$%e485641485807%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#identifier?
                                                       _%$%hd485642485811%_))
                                                    (if (let ((__tmp490579
                                                               |gxc[1]#_g490580_|))
                                                          (declare (not safe))
                                                          (gx#free-identifier=?
                                                           __tmp490579
                                                           _%$%hd485642485811%_))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-pair?
                                                               _%$%tl485643485814%_))
                                                            (let ((_%$%e485644485817%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gx#syntax-e _%$%tl485643485814%_))))
                      (let ((_%$%hd485645485821%_ (##car _%$%e485644485817%_))
                            (_%$%tl485646485824%_ (##cdr _%$%e485644485817%_)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-null? _%$%tl485646485824%_))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl485640485804%_))
                                (let ((_%$%e485647485827%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl485640485804%_))))
                                  (let ((_%$%hd485648485831%_
                                         (##car _%$%e485647485827%_))
                                        (_%$%tl485649485834%_
                                         (##cdr _%$%e485647485827%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-datum? _%$%hd485648485831%_))
                                        (let ((_%$%e485650485837%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#stx-e
                                                  _%$%hd485648485831%_))))
                                          (if (equal? _%$%e485650485837%_
                                                      'unchecked:)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%tl485649485834%_))
                                                  (let ((_%$%e485651485841%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%tl485649485834%_))))
                                                    (let ((_%$%hd485652485845%_
                                                           (##car _%$%e485651485841%_))
                                                          (_%$%tl485653485848%_
                                                           (##cdr _%$%e485651485841%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%hd485652485845%_))
                                                          (let ((_%$%e485654485851%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%hd485652485845%_))))
                    (let ((_%$%hd485655485855%_ (##car _%$%e485654485851%_))
                          (_%$%tl485656485858%_ (##cdr _%$%e485654485851%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#identifier? _%$%hd485655485855%_))
                          (if (let ((__tmp490581 |gxc[1]#_g490582_|))
                                (declare (not safe))
                                (gx#free-identifier=?
                                 __tmp490581
                                 _%$%hd485655485855%_))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl485656485858%_))
                                  (let ((_%$%e485657485861%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl485656485858%_))))
                                    (let ((_%$%hd485658485865%_
                                           (##car _%$%e485657485861%_))
                                          (_%$%tl485659485868%_
                                           (##cdr _%$%e485657485861%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl485659485868%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl485653485848%_))
                                              (let ((_%$%e485660485871%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl485653485848%_))))
                                                (let ((_%$%hd485661485875%_
                                                       (##car _%$%e485660485871%_))
                                                      (_%$%tl485662485878%_
                                                       (##cdr _%$%e485660485871%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-datum?
                                                         _%$%hd485661485875%_))
                                                      (let ((_%$%e485663485881%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-e _%$%hd485661485875%_))))
                (if (equal? _%$%e485663485881%_ 'origin:)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%tl485662485878%_))
                        (let ((_%$%e485664485885%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%tl485662485878%_))))
                          (let ((_%$%hd485665485889%_
                                 (##car _%$%e485664485885%_))
                                (_%$%tl485666485892%_
                                 (##cdr _%$%e485664485885%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%hd485665485889%_))
                                (let ((_%$%e485667485895%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%hd485665485889%_))))
                                  (let ((_%$%hd485668485899%_
                                         (##car _%$%e485667485895%_))
                                        (_%$%tl485669485902%_
                                         (##cdr _%$%e485667485895%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#identifier?
                                           _%$%hd485668485899%_))
                                        (if (let ((__tmp490583
                                                   |gxc[1]#_g490584_|))
                                              (declare (not safe))
                                              (gx#free-identifier=?
                                               __tmp490583
                                               _%$%hd485668485899%_))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl485669485902%_))
                                                (let ((_%$%e485670485905%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl485669485902%_))))
                                                  (let ((_%$%hd485671485909%_
                                                         (##car _%$%e485670485905%_))
                                                        (_%$%tl485672485912%_
                                                         (##cdr _%$%e485670485905%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-null?
                                                           _%$%tl485672485912%_))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl485666485892%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#stx-e _%$%hd485658485865%_))
                        (cons _%$%hd485658485865%_
                              (cons (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0
                                             '#f
                                             'make-!signature))
                                          (cons 'return:
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'quote))
                                                            (cons _%$%hd485632485777%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons 'effect:
                    (cons (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd485645485821%_ '()))
                          (cons 'origin:
                                (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'quote))
                                            (cons _%$%hd485671485909%_ '()))
                                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        '#f)
                    (let ()
                      (declare (not safe))
                      (_%$%g485598485678%_ _%$%g485599485682%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g485598485678%_ _%$%g485599485682%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g485598485678%_
                                                   _%$%g485599485682%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g485598485678%_
                                               _%$%g485599485682%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g485598485678%_
                                           _%$%g485599485682%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g485598485678%_ _%$%g485599485682%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g485598485678%_ _%$%g485599485682%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%g485598485678%_ _%$%g485599485682%_))))
              (let ()
                (declare (not safe))
                (_%$%g485598485678%_ _%$%g485599485682%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g485598485678%_
                                                 _%$%g485599485682%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g485598485678%_
                                             _%$%g485599485682%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g485598485678%_ _%$%g485599485682%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%g485598485678%_ _%$%g485599485682%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g485598485678%_ _%$%g485599485682%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g485598485678%_ _%$%g485599485682%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g485598485678%_
                                                     _%$%g485599485682%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g485598485678%_
                                                 _%$%g485599485682%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g485598485678%_
                                           _%$%g485599485682%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g485598485678%_ _%$%g485599485682%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g485598485678%_ _%$%g485599485682%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g485598485678%_ _%$%g485599485682%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g485598485678%_ _%$%g485599485682%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g485598485678%_
                                                       _%$%g485599485682%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g485598485678%_
                                               _%$%g485599485682%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g485598485678%_
                                       _%$%g485599485682%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g485598485678%_ _%$%g485599485682%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g485598485678%_ _%$%g485599485682%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g485598485678%_ _%$%g485599485682%_)))
              (let ()
                (declare (not safe))
                (_%$%g485598485678%_ _%$%g485599485682%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g485598485678%_
                                                 _%$%g485599485682%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g485598485678%_
                                             _%$%g485599485682%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g485598485678%_
                                         _%$%g485599485682%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g485598485678%_ _%$%g485599485682%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g485598485678%_ _%$%g485599485682%_)))
                  (let ()
                    (declare (not safe))
                    (_%$%g485598485678%_ _%$%g485599485682%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g485598485678%_
                                                       _%$%g485599485682%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g485598485678%_
                                               _%$%g485599485682%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g485598485678%_
                                           _%$%g485599485682%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g485598485678%_ _%$%g485599485682%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g485598485678%_ _%$%g485599485682%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g485598485678%_ _%$%g485599485682%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g485598485678%_ _%$%g485599485682%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g485598485678%_
                                                   _%$%g485599485682%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g485598485678%_
                                               _%$%g485599485682%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g485598485678%_
                                         _%$%g485599485682%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g485598485678%_ _%$%g485599485682%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g485598485678%_ _%$%g485599485682%_))))))
          (declare (not safe))
          (_%$%g485597485980%_ _%sig485595%_))))
    (define |gxc[:0:]#declare-primitive-predicate|
      (lambda (_%stx487046%_)
        (let* ((_%$%g487049487067%_
                (lambda (_%$%g487050487063%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g487050487063%_))))
               (_%$%g487048487122%_
                (lambda (_%$%g487050487071%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g487050487071%_))
                      (let ((_%$%e487053487074%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g487050487071%_))))
                        (let ((_%$%hd487054487078%_
                               (##car _%$%e487053487074%_))
                              (_%$%tl487055487081%_
                               (##cdr _%$%e487053487074%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl487055487081%_))
                              (let ((_%$%e487056487084%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl487055487081%_))))
                                (let ((_%$%hd487057487088%_
                                       (##car _%$%e487056487084%_))
                                      (_%$%tl487058487091%_
                                       (##cdr _%$%e487056487084%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl487058487091%_))
                                      (let ((_%$%e487059487094%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl487058487091%_))))
                                        (let ((_%$%hd487060487098%_
                                               (##car _%$%e487059487094%_))
                                              (_%$%tl487061487101%_
                                               (##cdr _%$%e487059487094%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl487061487101%_))
                                              (if (and (let ()
                                                         (declare (not safe))
                                                         (gx#identifier?
                                                          _%$%hd487057487088%_))
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#identifier?
                                                          _%$%hd487060487098%_)))
                                                  (begin
                                                    (|gxc[1]#verify-procedure!|
                                                     _%stx487046%_
                                                     _%$%hd487057487088%_)
                                                    (|gxc[1]#verify-class!|
                                                     _%stx487046%_
                                                     _%$%hd487060487098%_)
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'declare-type))
                                                          (cons _%$%hd487057487088%_
                                                                (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      (declare (not safe))
                                      (gx#datum->syntax__0
                                       '#f
                                       'make-!primitive-predicate))
                                    (cons (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'quote))
                                                (cons _%$%hd487060487098%_
                                                      '()))
                                          '()))
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g487049487067%_
                                                     _%$%g487050487071%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g487049487067%_
                                                 _%$%g487050487071%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g487049487067%_
                                         _%$%g487050487071%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g487049487067%_ _%$%g487050487071%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g487049487067%_ _%$%g487050487071%_))))))
          (declare (not safe))
          (_%$%g487048487122%_ _%stx487046%_))))
    (define |gxc[:0:]#declare-primitive-lambda|
      (lambda (_%stx487126%_)
        (letrec ((_%predicate487129%_
                  (lambda (_%spec488205%_)
                    (let* ((_%__stx490278490280%_ _%spec488205%_)
                           (_%$%g488209488223%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx490278490280%_)))))
                      (let ((_%__kont490281490282%_
                             (lambda (_%$%g488211488261%_)
                               _%$%g488211488261%_))
                            (_%__kont490283490284%_ (lambda () '#f)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%__stx490278490280%_))
                            (let ((_%$%e488212488241%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%__stx490278490280%_))))
                              (let ((_%$%tl488214488248%_
                                     (##cdr _%$%e488212488241%_))
                                    (_%$%hd488213488245%_
                                     (##car _%$%e488212488241%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#identifier? _%$%hd488213488245%_))
                                    (if (let ((__tmp490585 |gxc[1]#_g490586_|))
                                          (declare (not safe))
                                          (gx#free-identifier=?
                                           __tmp490585
                                           _%$%hd488213488245%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl488214488248%_))
                                            (let ((_%$%e488215488251%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl488214488248%_))))
                                              (let ((_%$%tl488217488258%_
                                                     (##cdr _%$%e488215488251%_))
                                                    (_%$%hd488216488255%_
                                                     (##car _%$%e488215488251%_)))
                                                (_%__kont490281490282%_
                                                 _%$%hd488216488255%_)))
                                            (_%__kont490283490284%_))
                                        (_%__kont490283490284%_))
                                    (_%__kont490283490284%_))))
                            (_%__kont490283490284%_))))))
                 (_%nominal487131%_
                  (lambda (_%spec488049%_)
                    (let* ((_%__stx490304490306%_ _%spec488049%_)
                           (_%$%g488054488082%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx490304490306%_)))))
                      (let ((_%__kont490307490308%_
                             (lambda (_%$%g488056488188%_)
                               (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 't::t))))
                            (_%__kont490309490310%_
                             (lambda (_%$%g488063488140%_ _%$%g488064488142%_)
                               _%$%g488063488140%_))
                            (_%__kont490311490312%_
                             (lambda () _%spec488049%_)))
                        (let ((_%__match490347490348%_
                               (lambda (_%$%e488065488100%_
                                        _%$%hd488066488104%_
                                        _%$%tl488067488107%_
                                        _%$%e488068488110%_
                                        _%$%hd488069488114%_
                                        _%$%tl488070488117%_)
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-pair? _%$%tl488070488117%_))
                                     (let ((_%$%e488071488120%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#syntax-e
                                               _%$%tl488070488117%_))))
                                       (let ((_%$%tl488073488127%_
                                              (##cdr _%$%e488071488120%_))
                                             (_%$%hd488072488124%_
                                              (##car _%$%e488071488120%_)))
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#identifier?
                                                _%$%hd488072488124%_))
                                             (if (let ((__tmp490587
                                                        |gxc[1]#_g490588_|))
                                                   (declare (not safe))
                                                   (gx#free-identifier=?
                                                    __tmp490587
                                                    _%$%hd488072488124%_))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-pair?
                                                        _%$%tl488073488127%_))
                                                     (let ((_%$%e488074488130%_
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#syntax-e
                                                               _%$%tl488073488127%_))))
                                                       (let ((_%$%tl488076488137%_
                                                              (##cdr _%$%e488074488130%_))
                                                             (_%$%hd488075488134%_
                                                              (##car _%$%e488074488130%_)))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-null? _%$%tl488076488137%_))
                     (_%__kont490309490310%_
                      _%$%hd488075488134%_
                      _%$%hd488069488114%_)
                     (_%__kont490311490312%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont490311490312%_))
                                                 (_%__kont490311490312%_))
                                             (_%__kont490311490312%_))))
                                     (_%__kont490311490312%_)))))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%__stx490304490306%_))
                              (let ((_%$%e488057488168%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%__stx490304490306%_))))
                                (let ((_%$%tl488059488175%_
                                       (##cdr _%$%e488057488168%_))
                                      (_%$%hd488058488172%_
                                       (##car _%$%e488057488168%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#identifier? _%$%hd488058488172%_))
                                      (if (let ((__tmp490589
                                                 |gxc[1]#_g490590_|))
                                            (declare (not safe))
                                            (gx#free-identifier=?
                                             __tmp490589
                                             _%$%hd488058488172%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl488059488175%_))
                                              (let ((_%$%e488060488178%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl488059488175%_))))
                                                (let ((_%$%tl488062488185%_
                                                       (##cdr _%$%e488060488178%_))
                                                      (_%$%hd488061488182%_
                                                       (##car _%$%e488060488178%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl488062488185%_))
                                                      (_%__kont490307490308%_
                                                       _%$%hd488061488182%_)
                                                      (_%__match490347490348%_
                                                       _%$%e488057488168%_
                                                       _%$%hd488058488172%_
                                                       _%$%tl488059488175%_
                                                       _%$%e488060488178%_
                                                       _%$%hd488061488182%_
                                                       _%$%tl488062488185%_))))
                                              (_%__kont490311490312%_))
                                          (_%__kont490311490312%_))
                                      (_%__kont490311490312%_))))
                              (_%__kont490311490312%_)))))))
                 (_%project487132%_
                  (lambda (_%spec487974%_)
                    (let* ((_%__stx490368490370%_ _%spec487974%_)
                           (_%$%g487978487992%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx490368490370%_)))))
                      (let ((_%__kont490371490372%_
                             (lambda (_%$%g487980488030%_)
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'builtin-predicate-type))
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'quote))
                                                 (cons _%$%g487980488030%_
                                                       '()))
                                           '()))))
                            (_%__kont490373490374%_
                             (lambda ()
                               (cons 'quote
                                     (cons (|gxc[1]#primitive-type-term|
                                            _%stx487126%_
                                            (let ()
                                              (declare (not safe))
                                              (_%nominal487131%_
                                               _%spec487974%_)))
                                           '())))))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%__stx490368490370%_))
                            (let ((_%$%e487981488010%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%__stx490368490370%_))))
                              (let ((_%$%tl487983488017%_
                                     (##cdr _%$%e487981488010%_))
                                    (_%$%hd487982488014%_
                                     (##car _%$%e487981488010%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#identifier? _%$%hd487982488014%_))
                                    (if (let ((__tmp490591 |gxc[1]#_g490592_|))
                                          (declare (not safe))
                                          (gx#free-identifier=?
                                           __tmp490591
                                           _%$%hd487982488014%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl487983488017%_))
                                            (let ((_%$%e487984488020%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl487983488017%_))))
                                              (let ((_%$%tl487986488027%_
                                                     (##cdr _%$%e487984488020%_))
                                                    (_%$%hd487985488024%_
                                                     (##car _%$%e487984488020%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl487986488027%_))
                                                    (_%__kont490371490372%_
                                                     _%$%hd487985488024%_)
                                                    (_%__kont490373490374%_))))
                                            (_%__kont490373490374%_))
                                        (_%__kont490373490374%_))
                                    (_%__kont490373490374%_))))
                            (_%__kont490373490374%_)))))))
          (let* ((_%$%g487134487166%_
                  (lambda (_%$%g487135487162%_)
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%$%g487135487162%_))))
                 (_%$%g487133487970%_
                  (lambda (_%$%g487135487170%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%g487135487170%_))
                        (let ((_%$%e487140487173%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%g487135487170%_))))
                          (let ((_%$%hd487141487177%_
                                 (##car _%$%e487140487173%_))
                                (_%$%tl487142487180%_
                                 (##cdr _%$%e487140487173%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl487142487180%_))
                                (let ((_%$%e487143487183%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl487142487180%_))))
                                  (let ((_%$%hd487144487187%_
                                         (##car _%$%e487143487183%_))
                                        (_%$%tl487145487190%_
                                         (##cdr _%$%e487143487183%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl487145487190%_))
                                        (let ((_%$%e487146487193%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl487145487190%_))))
                                          (let ((_%$%hd487147487197%_
                                                 (##car _%$%e487146487193%_))
                                                (_%$%tl487148487200%_
                                                 (##cdr _%$%e487146487193%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl487148487200%_))
                                                (let ((_%$%e487149487203%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl487148487200%_))))
                                                  (let ((_%$%hd487150487207%_
                                                         (##car _%$%e487149487203%_))
                                                        (_%$%tl487151487210%_
                                                         (##cdr _%$%e487149487203%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair/null?
                                                           _%$%tl487151487210%_))
                                                        (let ((_g490593_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-split-splice _%$%tl487151487210%_ '0))))
                  (begin
                    #!void
                    (let ((_%$%target487152487213%_ (##values-ref _g490593_ 0))
                          (_%$%tl487154487216%_ (##values-ref _g490593_ 1)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl487154487216%_))
                          (letrec ((_%$%loop487155487219%_
                                    (lambda (_%$%hd487153487223%_
                                             _%$%option487159487226%_)
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%hd487153487223%_))
                                          (let ((_%$%e487156487228%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%hd487153487223%_))))
                                            (let ((_%$%lp-hd487157487232%_
                                                   (##car _%$%e487156487228%_))
                                                  (_%$%lp-tl487158487235%_
                                                   (##cdr _%$%e487156487228%_)))
                                              (let ((__tmp490594
                                                     (cons _%$%lp-hd487157487232%_
                                                           _%$%option487159487226%_)))
                                                (declare (not safe))
                                                (_%$%loop487155487219%_
                                                 _%$%lp-tl487158487235%_
                                                 __tmp490594))))
                                          (let* ((_%$%option487160487238%_
                                                  (reverse _%$%option487159487226%_))
                                                 (_%fixed?487270%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#stx-list?
                                                     _%$%hd487147487197%_)))
                                                 (_%args487273%_
                                                  (if _%fixed?487270%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#stx-map1
                                                         identity
                                                         _%$%hd487147487197%_))
                                                      '#f))
                                                 (_%domains487276%_
                                                  (if _%fixed?487270%_
                                                      (map _%nominal487131%_
                                                           _%args487273%_)
                                                      _%$%hd487147487197%_))
                                                 (_%checks487290%_
                                                  (if _%fixed?487270%_
                                                      (let ((__tmp490596
                                                             (lambda (_%arg487279%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%pos487281%_)
                       (let ((_%$%pred487282487284%_
                              (let ()
                                (declare (not safe))
                                (_%predicate487129%_ _%arg487279%_))))
                         (if _%$%pred487282487284%_
                             (let ((_%pred487287%_ _%$%pred487282487284%_))
                               (cons _%pos487281%_ (cons _%pred487287%_ '())))
                             '#f))))
                    (__tmp490595 (##iota (length _%args487273%_))))
                (declare (not safe))
                (filter-map__1 __tmp490596 _%args487273%_ __tmp490595))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%$%g487295487310%_
                                                  (lambda (_%$%g487296487306%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g487296487306%_))))
                                                 (_%$%g487294487958%_
                                                  (lambda (_%$%g487296487314%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%g487296487314%_))
                                                        (let ((_%$%e487299487317%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%g487296487314%_))))
                  (let ((_%$%hd487300487321%_ (##car _%$%e487299487317%_))
                        (_%$%tl487301487324%_ (##cdr _%$%e487299487317%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%tl487301487324%_))
                        (let ((_%$%e487302487327%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%tl487301487324%_))))
                          (let ((_%$%hd487303487331%_
                                 (##car _%$%e487302487327%_))
                                (_%$%tl487304487334%_
                                 (##cdr _%$%e487302487327%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-null? _%$%tl487304487334%_))
                                (let* ((_%$%g487360487411%_
                                        (lambda (_%$%g487361487407%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g487361487407%_))))
                                       (_%$%g487359487954%_
                                        (lambda (_%$%g487361487415%_)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%g487361487415%_))
                                              (let ((_%$%e487368487418%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%g487361487415%_))))
                                                (let ((_%$%hd487369487422%_
                                                       (##car _%$%e487368487418%_))
                                                      (_%$%tl487370487425%_
                                                       (##cdr _%$%e487368487418%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl487370487425%_))
                                                      (let ((_%$%e487371487428%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl487370487425%_))))
                (let ((_%$%hd487372487432%_ (##car _%$%e487371487428%_))
                      (_%$%tl487373487435%_ (##cdr _%$%e487371487428%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-datum? _%$%hd487372487432%_))
                      (let ((_%$%e487374487438%_
                             (let ()
                               (declare (not safe))
                               (gx#stx-e _%$%hd487372487432%_))))
                        (if (equal? _%$%e487374487438%_ 'arguments:)
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl487373487435%_))
                                (let ((_%$%e487375487442%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl487373487435%_))))
                                  (let ((_%$%hd487376487446%_
                                         (##car _%$%e487375487442%_))
                                        (_%$%tl487377487449%_
                                         (##cdr _%$%e487375487442%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl487377487449%_))
                                        (let ((_%$%e487378487452%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl487377487449%_))))
                                          (let ((_%$%hd487379487456%_
                                                 (##car _%$%e487378487452%_))
                                                (_%$%tl487380487459%_
                                                 (##cdr _%$%e487378487452%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-datum?
                                                   _%$%hd487379487456%_))
                                                (let ((_%$%e487381487462%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#stx-e
                                                          _%$%hd487379487456%_))))
                                                  (if (equal? _%$%e487381487462%_
                                                              'return:)
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl487380487459%_))
                                                          (let ((_%$%e487382487466%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl487380487459%_))))
                    (let ((_%$%hd487383487470%_ (##car _%$%e487382487466%_))
                          (_%$%tl487384487473%_ (##cdr _%$%e487382487466%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl487384487473%_))
                          (let ((_%$%e487385487476%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl487384487473%_))))
                            (let ((_%$%hd487386487480%_
                                   (##car _%$%e487385487476%_))
                                  (_%$%tl487387487483%_
                                   (##cdr _%$%e487385487476%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd487386487480%_))
                                  (let ((_%$%e487388487486%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd487386487480%_))))
                                    (if (equal? _%$%e487388487486%_ 'effect:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl487387487483%_))
                                            (let ((_%$%e487389487490%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl487387487483%_))))
                                              (let ((_%$%hd487390487494%_
                                                     (##car _%$%e487389487490%_))
                                                    (_%$%tl487391487497%_
                                                     (##cdr _%$%e487389487490%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-pair?
                                                       _%$%tl487391487497%_))
                                                    (let ((_%$%e487392487500%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#syntax-e
                                                              _%$%tl487391487497%_))))
                                                      (let ((_%$%hd487393487504%_
                                                             (##car _%$%e487392487500%_))
                                                            (_%$%tl487394487507%_
                                                             (##cdr _%$%e487392487500%_)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-datum?
                                                               _%$%hd487393487504%_))
                                                            (let ((_%$%e487395487510%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gx#stx-e _%$%hd487393487504%_))))
                      (if (equal? _%$%e487395487510%_ 'unchecked:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl487394487507%_))
                              (let ((_%$%e487396487514%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl487394487507%_))))
                                (let ((_%$%hd487397487518%_
                                       (##car _%$%e487396487514%_))
                                      (_%$%tl487398487521%_
                                       (##cdr _%$%e487396487514%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl487398487521%_))
                                      (let ((_%$%e487399487524%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl487398487521%_))))
                                        (let ((_%$%hd487400487528%_
                                               (##car _%$%e487399487524%_))
                                              (_%$%tl487401487531%_
                                               (##cdr _%$%e487399487524%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-datum?
                                                 _%$%hd487400487528%_))
                                              (let ((_%$%e487402487534%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#stx-e
                                                        _%$%hd487400487528%_))))
                                                (if (equal? _%$%e487402487534%_
                                                            'origin:)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%tl487401487531%_))
                                                        (let ((_%$%e487403487538%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%tl487401487531%_))))
                  (let ((_%$%hd487404487542%_ (##car _%$%e487403487538%_))
                        (_%$%tl487405487545%_ (##cdr _%$%e487403487538%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-null? _%$%tl487405487545%_))
                        (let* ((_%$%g487598487606%_
                                (lambda (_%$%g487599487602%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g487599487602%_))))
                               (_%$%g487597487950%_
                                (lambda (_%$%g487599487610%_)
                                  (let* ((_%$%g487626487634%_
                                          (lambda (_%$%g487627487630%_)
                                            (let ()
                                              (declare (not safe))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g487627487630%_))))
                                         (_%$%g487625487946%_
                                          (lambda (_%$%g487627487638%_)
                                            (let* ((_%$%g487654487662%_
                                                    (lambda (_%$%g487655487658%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g487655487658%_))))
                                                   (_%$%g487653487942%_
                                                    (lambda (_%$%g487655487666%_)
                                                      (let* ((_%raw487682%_
                                                              (|gxc[1]#signature->unchecked-signature|
                                                               _%$%hd487303487331%_))
                                                             (_%$%g487685487693%_
                                                              (lambda (_%$%g487686487689%_)
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g487686487689%_))))
                     (_%$%g487684487907%_
                      (lambda (_%$%g487686487697%_)
                        (let* ((_%$%g487714487740%_
                                (lambda (_%$%g487715487736%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g487715487736%_))))
                               (_%$%g487713487903%_
                                (lambda (_%$%g487715487744%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%g487715487744%_))
                                      (let ((_g490597_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%g487715487744%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target487718487747%_
                                                 (##values-ref _g490597_ 0))
                                                (_%$%tl487720487750%_
                                                 (##values-ref _g490597_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl487720487750%_))
                                                (letrec ((_%$%loop487721487753%_
                                                          (lambda (_%$%hd487719487757%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%pred487725487760%_
                           _%$%pos487726487761%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd487719487757%_))
                        (let ((_%$%e487722487763%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd487719487757%_))))
                          (let ((_%$%lp-hd487723487767%_
                                 (##car _%$%e487722487763%_))
                                (_%$%lp-tl487724487770%_
                                 (##cdr _%$%e487722487763%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%lp-hd487723487767%_))
                                (let ((_%$%e487729487773%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e
                                          _%$%lp-hd487723487767%_))))
                                  (let ((_%$%hd487730487777%_
                                         (##car _%$%e487729487773%_))
                                        (_%$%tl487731487780%_
                                         (##cdr _%$%e487729487773%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl487731487780%_))
                                        (let ((_%$%e487732487783%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl487731487780%_))))
                                          (let ((_%$%hd487733487787%_
                                                 (##car _%$%e487732487783%_))
                                                (_%$%tl487734487790%_
                                                 (##cdr _%$%e487732487783%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl487734487790%_))
                                                (let ((__tmp490599
                                                       (cons _%$%hd487733487787%_
                                                             _%$%pred487725487760%_))
                                                      (__tmp490598
                                                       (cons _%$%hd487730487777%_
                                                             _%$%pos487726487761%_)))
                                                  (declare (not safe))
                                                  (_%$%loop487721487753%_
                                                   _%$%lp-tl487724487770%_
                                                   __tmp490599
                                                   __tmp490598))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g487714487740%_
                                                   _%$%g487715487744%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g487714487740%_
                                           _%$%g487715487744%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g487714487740%_ _%$%g487715487744%_)))))
                        (let ((_%$%pred487727487793%_
                               (reverse _%$%pred487725487760%_))
                              (_%$%pos487728487795%_
                               (reverse _%$%pos487726487761%_)))
                          (let* ((_%$%g487816487824%_
                                  (lambda (_%$%g487817487820%_)
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g487817487820%_))))
                                 (_%$%g487815487857%_
                                  (lambda (_%$%g487817487828%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'begin))
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'declare-type))
                                                      (cons _%$%hd487144487187%_
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0
                                   '#f
                                   'make-!primitive-lambda))
                                (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'quote))
                                            (cons _%$%hd487300487321%_ '()))
                                      (cons '#f
                                            (cons 'signature:
                                                  (cons (cons _%$%hd487369487422%_
                                                              (cons 'arguments:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%g487599487610%_
                                  (cons 'return:
                                        (cons _%$%g487627487638%_
                                              (cons 'effect:
                                                    (cons _%$%hd487390487494%_
                                                          (cons 'unchecked:
                                                                (cons _%$%g487655487666%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons 'origin:
                                    (cons _%$%hd487404487542%_ '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons _%$%g487686487697%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (gx#syntax-check-splice-targets
                                                           _%$%pred487727487793%_
                                                           _%$%pos487728487795%_))
                                                        (let ((__tmp490601
                                                               (lambda (_%$%g487845487849%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g487846487852%_
                                _%$%g487847487854%_)
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-inference-rules))
                                     (cons (cons _%$%hd487144487187%_
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'argument-predicate))
                     (cons _%$%hd487144487187%_
                           (cons _%$%hd487300487321%_
                                 (cons _%$%g487846487852%_
                                       (cons _%$%g487845487849%_ '())))))
               '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))
                               _%$%g487847487854%_)))
                      (__tmp490600 (cons _%$%g487817487828%_ '())))
                  (declare (not safe))
                  (foldr__1
                   __tmp490601
                   __tmp490600
                   _%$%pred487727487793%_
                   _%$%pos487728487795%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (__tmp490602
                                  (let ((_%$e487861%_
                                         (let ()
                                           (declare (not safe))
                                           (_%predicate487129%_
                                            _%$%hd487150487207%_))))
                                    (if _%$e487861%_
                                        (let* ((_%p487865%_ _%$e487861%_)
                                               (_%$%g487868487876%_
                                                (lambda (_%$%g487869487872%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g487869487872%_))))
                                               (_%$%g487867487897%_
                                                (lambda (_%$%g487869487880%_)
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'declare-inference-rules))
                                                        (cons (cons _%$%hd487144487187%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0
                                           '#f
                                           'result-predicate))
                                        (cons _%$%hd487144487187%_
                                              (cons _%$%hd487300487321%_
                                                    (cons _%$%g487869487880%_
                                                          '()))))
                                  '()))
                      '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (declare (not safe))
                                          (_%$%g487867487897%_ _%p487865%_))
                                        (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'begin))
                                              '())))))
                            (declare (not safe))
                            (_%$%g487815487857%_ __tmp490602)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop487721487753%_
                                                     _%$%target487718487747%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g487714487740%_
                                                   _%$%g487715487744%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g487714487740%_
                                         _%$%g487715487744%_))))))
                          (declare (not safe))
                          (_%$%g487713487903%_ _%checks487290%_))))
                     (__tmp490603
                      (if _%raw487682%_
                          (let* ((_%$%g487911487919%_
                                  (lambda (_%$%g487912487915%_)
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g487912487915%_))))
                                 (_%$%g487910487938%_
                                  (lambda (_%$%g487912487923%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0
                                             '#f
                                             'declare-type))
                                          (cons _%$%g487912487923%_
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'make-!primitive-lambda))
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd487300487321%_ '()))
                          (cons '#f
                                (cons 'signature:
                                      (cons (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     'make-!signature))
                                                  (cons 'return:
                                                        (cons _%$%g487627487638%_
                                                              (cons 'effect:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd487390487494%_
                                  (cons 'origin:
                                        (cons _%$%hd487404487542%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (__tmp490604
                                  (let ()
                                    (declare (not safe))
                                    (gx#stx-car _%raw487682%_))))
                            (declare (not safe))
                            (_%$%g487910487938%_ __tmp490604))
                          (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'begin))
                                '()))))
                (declare (not safe))
                (_%$%g487684487907%_ __tmp490603))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp490605
                                                    (if (pair? _%checks487290%_)
                                                        (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons '#f '()))
                _%$%hd487397487518%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g487653487942%_
                                               __tmp490605))))
                                         (__tmp490606
                                          (let ()
                                            (declare (not safe))
                                            (_%project487132%_
                                             _%$%hd487150487207%_))))
                                    (declare (not safe))
                                    (_%$%g487625487946%_ __tmp490606))))
                               (__tmp490607
                                (if (pair? _%checks487290%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'list))
                                          (map _%project487132%_
                                               _%args487273%_))
                                    _%$%hd487376487446%_)))
                          (declare (not safe))
                          (_%$%g487597487950%_ __tmp490607))
                        (let ()
                          (declare (not safe))
                          (_%$%g487360487411%_ _%$%g487361487415%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g487360487411%_ _%$%g487361487415%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g487360487411%_
                                                       _%$%g487361487415%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g487360487411%_
                                                 _%$%g487361487415%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g487360487411%_
                                         _%$%g487361487415%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g487360487411%_ _%$%g487361487415%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g487360487411%_ _%$%g487361487415%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g487360487411%_ _%$%g487361487415%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g487360487411%_
                                                       _%$%g487361487415%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g487360487411%_
                                               _%$%g487361487415%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g487360487411%_
                                           _%$%g487361487415%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g487360487411%_
                                     _%$%g487361487415%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g487360487411%_ _%$%g487361487415%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g487360487411%_ _%$%g487361487415%_)))
              (let ()
                (declare (not safe))
                (_%$%g487360487411%_ _%$%g487361487415%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g487360487411%_
                                                   _%$%g487361487415%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g487360487411%_
                                           _%$%g487361487415%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g487360487411%_ _%$%g487361487415%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g487360487411%_ _%$%g487361487415%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g487360487411%_ _%$%g487361487415%_)))))
              (let ()
                (declare (not safe))
                (_%$%g487360487411%_ _%$%g487361487415%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g487360487411%_
                                                 _%$%g487361487415%_))))))
                                  (declare (not safe))
                                  (_%$%g487359487954%_ _%$%hd487303487331%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g487295487310%_ _%$%g487296487314%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g487295487310%_ _%$%g487296487314%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g487295487310%_ _%$%g487296487314%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp490608
                                                  (|gxc[1]#parse-signature|
                                                   _%stx487126%_
                                                   _%$%hd487144487187%_
                                                   (cons _%domains487276%_
                                                         (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%nominal487131%_ _%$%hd487150487207%_))
                       (let ((__tmp490609
                              (lambda (_%$%g487961487964%_ _%$%g487962487967%_)
                                (cons _%$%g487961487964%_
                                      _%$%g487962487967%_))))
                         (declare (not safe))
                         (foldr__0
                          __tmp490609
                          '()
                          _%$%option487160487238%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g487294487958%_
                                             __tmp490608))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop487155487219%_
                               _%$%target487152487213%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g487134487166%_ _%$%g487135487170%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g487134487166%_ _%$%g487135487170%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g487134487166%_
                                                   _%$%g487135487170%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g487134487166%_
                                           _%$%g487135487170%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g487134487166%_ _%$%g487135487170%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g487134487166%_ _%$%g487135487170%_))))))
            (declare (not safe))
            (_%$%g487133487970%_ _%stx487126%_)))))
    (define |gxc[:0:]#declare-primitive-case-lambda|
      (lambda (_%stx488282%_)
        (let* ((_%$%g488285488309%_
                (lambda (_%$%g488286488305%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g488286488305%_))))
               (_%$%g488284489184%_
                (lambda (_%$%g488286488313%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g488286488313%_))
                      (let ((_%$%e488289488316%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g488286488313%_))))
                        (let ((_%$%hd488290488320%_
                               (##car _%$%e488289488316%_))
                              (_%$%tl488291488323%_
                               (##cdr _%$%e488289488316%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl488291488323%_))
                              (let ((_%$%e488292488326%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl488291488323%_))))
                                (let ((_%$%hd488293488330%_
                                       (##car _%$%e488292488326%_))
                                      (_%$%tl488294488333%_
                                       (##cdr _%$%e488292488326%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%tl488294488333%_))
                                      (let ((_g490610_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%tl488294488333%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target488295488336%_
                                                 (##values-ref _g490610_ 0))
                                                (_%$%tl488297488339%_
                                                 (##values-ref _g490610_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl488297488339%_))
                                                (letrec ((_%$%loop488298488342%_
                                                          (lambda (_%$%hd488296488346%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%case-signature488302488349%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd488296488346%_))
                        (let ((_%$%e488299488351%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd488296488346%_))))
                          (let ((_%$%lp-hd488300488355%_
                                 (##car _%$%e488299488351%_))
                                (_%$%lp-tl488301488358%_
                                 (##cdr _%$%e488299488351%_)))
                            (let ((__tmp490611
                                   (cons _%$%lp-hd488300488355%_
                                         _%$%case-signature488302488349%_)))
                              (declare (not safe))
                              (_%$%loop488298488342%_
                               _%$%lp-tl488301488358%_
                               __tmp490611))))
                        (let ((_%$%case-signature488303488361%_
                               (reverse _%$%case-signature488302488349%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#identifier? _%$%hd488293488330%_))
                              (let* ((_%signatures488397%_
                                      (map (lambda (_%$%g488383488385%_)
                                             (|gxc[1]#parse-signature|
                                              _%stx488282%_
                                              _%$%hd488293488330%_
                                              _%$%g488383488385%_))
                                           (let ((__tmp490612
                                                  (lambda (_%$%g488388488391%_
                                                           _%$%g488389488394%_)
                                                    (cons _%$%g488388488391%_
                                                          _%$%g488389488394%_))))
                                             (declare (not safe))
                                             (foldr__0
                                              __tmp490612
                                              '()
                                              _%$%case-signature488303488361%_))))
                                     (_%$%g488400488426%_
                                      (lambda (_%$%g488401488422%_)
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g488401488422%_))))
                                     (_%$%g488399489180%_
                                      (lambda (_%$%g488401488430%_)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair/null?
                                               _%$%g488401488430%_))
                                            (let ((_g490613_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-split-splice
                                                      _%$%g488401488430%_
                                                      '0))))
                                              (begin
                                                #!void
                                                (let ((_%$%target488404488433%_
                                                       (##values-ref
                                                        _g490613_
                                                        0))
                                                      (_%$%tl488406488436%_
                                                       (##values-ref
                                                        _g490613_
                                                        1)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl488406488436%_))
                                                      (letrec ((_%$%loop488407488439%_
                                                                (lambda (_%$%hd488405488443%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%sig488411488446%_
                                 _%$%arity488412488447%_)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%hd488405488443%_))
                              (let ((_%$%e488408488449%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%hd488405488443%_))))
                                (let ((_%$%lp-hd488409488453%_
                                       (##car _%$%e488408488449%_))
                                      (_%$%lp-tl488410488456%_
                                       (##cdr _%$%e488408488449%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%lp-hd488409488453%_))
                                      (let ((_%$%e488415488459%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%lp-hd488409488453%_))))
                                        (let ((_%$%hd488416488463%_
                                               (##car _%$%e488415488459%_))
                                              (_%$%tl488417488466%_
                                               (##cdr _%$%e488415488459%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl488417488466%_))
                                              (let ((_%$%e488418488469%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl488417488466%_))))
                                                (let ((_%$%hd488419488473%_
                                                       (##car _%$%e488418488469%_))
                                                      (_%$%tl488420488476%_
                                                       (##cdr _%$%e488418488469%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl488420488476%_))
                                                      (let ((__tmp490615
                                                             (cons _%$%hd488419488473%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%sig488411488446%_))
                    (__tmp490614
                     (cons _%$%hd488416488463%_ _%$%arity488412488447%_)))
                (declare (not safe))
                (_%$%loop488407488439%_
                 _%$%lp-tl488410488456%_
                 __tmp490615
                 __tmp490614))
              (let ()
                (declare (not safe))
                (_%$%g488400488426%_ _%$%g488401488430%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g488400488426%_
                                                 _%$%g488401488430%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g488400488426%_
                                         _%$%g488401488430%_)))))
                              (let ((_%$%sig488413488479%_
                                     (reverse _%$%sig488411488446%_))
                                    (_%$%arity488414488481%_
                                     (reverse _%$%arity488412488447%_)))
                                (let* ((_%$%g488502488510%_
                                        (lambda (_%$%g488503488506%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g488503488506%_))))
                                       (_%$%g488501489165%_
                                        (lambda (_%$%g488503488514%_)
                                          (let* ((_%$%g488530488538%_
                                                  (lambda (_%$%g488531488534%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g488531488534%_))))
                                                 (_%$%g488529488560%_
                                                  (lambda (_%$%g488531488542%_)
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'begin))
                                                          (cons _%$%g488503488514%_
                                                                (cons _%$%g488531488542%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp490616
                                                  (let ((_g490617_
                                                         (let _%loop488564%_ ((_%rest488567%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       _%signatures488397%_)
                                      (_%unchecked-proc488569%_ '#f)
                                      (_%unchecked-clauses488570%_ '()))
                   (let* ((_%$%rest488571488579%_ _%rest488567%_)
                          (_%$%else488573488591%_
                           (lambda ()
                             (values _%unchecked-proc488569%_
                                     (reverse! _%unchecked-clauses488570%_))))
                          (_%$%K488575489032%_
                           (lambda (_%rest488595%_ _%hd488597%_)
                             (let* ((_%$%g488599488686%_
                                     (lambda (_%$%g488600488682%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g488600488682%_))))
                                    (_%$%g488598489028%_
                                     (lambda (_%$%g488600488690%_)
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%g488600488690%_))
                                           (let ((_%$%e488607488693%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%g488600488690%_))))
                                             (let ((_%$%hd488608488697%_
                                                    (##car _%$%e488607488693%_))
                                                   (_%$%tl488609488700%_
                                                    (##cdr _%$%e488607488693%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-pair?
                                                      _%$%tl488609488700%_))
                                                   (let ((_%$%e488610488703%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#syntax-e
                                                             _%$%tl488609488700%_))))
                                                     (let ((_%$%hd488611488707%_
                                                            (##car _%$%e488610488703%_))
                                                           (_%$%tl488612488710%_
                                                            (##cdr _%$%e488610488703%_)))
                                                       (if (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-pair?
                                                              _%$%hd488611488707%_))
                                                           (let ((_%$%e488613488713%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#syntax-e _%$%hd488611488707%_))))
                     (let ((_%$%hd488614488717%_ (##car _%$%e488613488713%_))
                           (_%$%tl488615488720%_ (##cdr _%$%e488613488713%_)))
                       (if (let ()
                             (declare (not safe))
                             (gx#stx-pair? _%$%tl488615488720%_))
                           (let ((_%$%e488616488723%_
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-e _%$%tl488615488720%_))))
                             (let ((_%$%hd488617488727%_
                                    (##car _%$%e488616488723%_))
                                   (_%$%tl488618488730%_
                                    (##cdr _%$%e488616488723%_)))
                               (if (let ()
                                     (declare (not safe))
                                     (gx#stx-datum? _%$%hd488617488727%_))
                                   (let ((_%$%e488619488733%_
                                          (let ()
                                            (declare (not safe))
                                            (gx#stx-e _%$%hd488617488727%_))))
                                     (if (equal? _%$%e488619488733%_
                                                 'arguments:)
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#stx-pair?
                                                _%$%tl488618488730%_))
                                             (let ((_%$%e488620488737%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#syntax-e
                                                       _%$%tl488618488730%_))))
                                               (let ((_%$%hd488621488741%_
                                                      (##car _%$%e488620488737%_))
                                                     (_%$%tl488622488744%_
                                                      (##cdr _%$%e488620488737%_)))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-pair?
                                                        _%$%hd488621488741%_))
                                                     (let ((_%$%e488623488747%_
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#syntax-e
                                                               _%$%hd488621488741%_))))
                                                       (let ((_%$%hd488624488751%_
                                                              (##car _%$%e488623488747%_))
                                                             (_%$%tl488625488754%_
                                                              (##cdr _%$%e488623488747%_)))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#identifier? _%$%hd488624488751%_))
                     (if (let ((__tmp490618 |gxc[1]#_g490619_|))
                           (declare (not safe))
                           (gx#free-identifier=?
                            __tmp490618
                            _%$%hd488624488751%_))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%tl488625488754%_))
                             (let ((_%$%e488626488757%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%tl488625488754%_))))
                               (let ((_%$%hd488627488761%_
                                      (##car _%$%e488626488757%_))
                                     (_%$%tl488628488764%_
                                      (##cdr _%$%e488626488757%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-null? _%$%tl488628488764%_))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%tl488622488744%_))
                                         (let ((_%$%e488629488767%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%tl488622488744%_))))
                                           (let ((_%$%hd488630488771%_
                                                  (##car _%$%e488629488767%_))
                                                 (_%$%tl488631488774%_
                                                  (##cdr _%$%e488629488767%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#stx-datum?
                                                    _%$%hd488630488771%_))
                                                 (let ((_%$%e488632488777%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (gx#stx-e
                                                           _%$%hd488630488771%_))))
                                                   (if (equal? _%$%e488632488777%_
                                                               'return:)
                                                       (if (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-pair?
                                                              _%$%tl488631488774%_))
                                                           (let ((_%$%e488633488781%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#syntax-e _%$%tl488631488774%_))))
                     (let ((_%$%hd488634488785%_ (##car _%$%e488633488781%_))
                           (_%$%tl488635488788%_ (##cdr _%$%e488633488781%_)))
                       (if (let ()
                             (declare (not safe))
                             (gx#stx-pair? _%$%hd488634488785%_))
                           (let ((_%$%e488636488791%_
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-e _%$%hd488634488785%_))))
                             (let ((_%$%hd488637488795%_
                                    (##car _%$%e488636488791%_))
                                   (_%$%tl488638488798%_
                                    (##cdr _%$%e488636488791%_)))
                               (if (let ()
                                     (declare (not safe))
                                     (gx#identifier? _%$%hd488637488795%_))
                                   (if (let ((__tmp490620 |gxc[1]#_g490621_|))
                                         (declare (not safe))
                                         (gx#free-identifier=?
                                          __tmp490620
                                          _%$%hd488637488795%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%tl488638488798%_))
                                           (let ((_%$%e488639488801%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%tl488638488798%_))))
                                             (let ((_%$%hd488640488805%_
                                                    (##car _%$%e488639488801%_))
                                                   (_%$%tl488641488808%_
                                                    (##cdr _%$%e488639488801%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-null?
                                                      _%$%tl488641488808%_))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%tl488635488788%_))
                                                       (let ((_%$%e488642488811%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%tl488635488788%_))))
                 (let ((_%$%hd488643488815%_ (##car _%$%e488642488811%_))
                       (_%$%tl488644488818%_ (##cdr _%$%e488642488811%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#stx-datum? _%$%hd488643488815%_))
                       (let ((_%$%e488645488821%_
                              (let ()
                                (declare (not safe))
                                (gx#stx-e _%$%hd488643488815%_))))
                         (if (equal? _%$%e488645488821%_ 'effect:)
                             (if (let ()
                                   (declare (not safe))
                                   (gx#stx-pair? _%$%tl488644488818%_))
                                 (let ((_%$%e488646488825%_
                                        (let ()
                                          (declare (not safe))
                                          (gx#syntax-e _%$%tl488644488818%_))))
                                   (let ((_%$%hd488647488829%_
                                          (##car _%$%e488646488825%_))
                                         (_%$%tl488648488832%_
                                          (##cdr _%$%e488646488825%_)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%hd488647488829%_))
                                         (let ((_%$%e488649488835%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%hd488647488829%_))))
                                           (let ((_%$%hd488650488839%_
                                                  (##car _%$%e488649488835%_))
                                                 (_%$%tl488651488842%_
                                                  (##cdr _%$%e488649488835%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#identifier?
                                                    _%$%hd488650488839%_))
                                                 (if (let ((__tmp490622
                                                            |gxc[1]#_g490623_|))
                                                       (declare (not safe))
                                                       (gx#free-identifier=?
                                                        __tmp490622
                                                        _%$%hd488650488839%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (gx#stx-pair?
                                                            _%$%tl488651488842%_))
                                                         (let ((_%$%e488652488845%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#syntax-e _%$%tl488651488842%_))))
                   (let ((_%$%hd488653488849%_ (##car _%$%e488652488845%_))
                         (_%$%tl488654488852%_ (##cdr _%$%e488652488845%_)))
                     (if (let ()
                           (declare (not safe))
                           (gx#stx-null? _%$%tl488654488852%_))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%tl488648488832%_))
                             (let ((_%$%e488655488855%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%tl488648488832%_))))
                               (let ((_%$%hd488656488859%_
                                      (##car _%$%e488655488855%_))
                                     (_%$%tl488657488862%_
                                      (##cdr _%$%e488655488855%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-datum? _%$%hd488656488859%_))
                                     (let ((_%$%e488658488865%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#stx-e
                                               _%$%hd488656488859%_))))
                                       (if (equal? _%$%e488658488865%_
                                                   'unchecked:)
                                           (if (let ()
                                                 (declare (not safe))
                                                 (gx#stx-pair?
                                                  _%$%tl488657488862%_))
                                               (let ((_%$%e488659488869%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#syntax-e
                                                         _%$%tl488657488862%_))))
                                                 (let ((_%$%hd488660488873%_
                                                        (##car _%$%e488659488869%_))
                                                       (_%$%tl488661488876%_
                                                        (##cdr _%$%e488659488869%_)))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%hd488660488873%_))
                                                       (let ((_%$%e488662488879%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%hd488660488873%_))))
                 (let ((_%$%hd488663488883%_ (##car _%$%e488662488879%_))
                       (_%$%tl488664488886%_ (##cdr _%$%e488662488879%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#identifier? _%$%hd488663488883%_))
                       (if (let ((__tmp490624 |gxc[1]#_g490625_|))
                             (declare (not safe))
                             (gx#free-identifier=?
                              __tmp490624
                              _%$%hd488663488883%_))
                           (if (let ()
                                 (declare (not safe))
                                 (gx#stx-pair? _%$%tl488664488886%_))
                               (let ((_%$%e488665488889%_
                                      (let ()
                                        (declare (not safe))
                                        (gx#syntax-e _%$%tl488664488886%_))))
                                 (let ((_%$%hd488666488893%_
                                        (##car _%$%e488665488889%_))
                                       (_%$%tl488667488896%_
                                        (##cdr _%$%e488665488889%_)))
                                   (if (let ()
                                         (declare (not safe))
                                         (gx#stx-null? _%$%tl488667488896%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%tl488661488876%_))
                                           (let ((_%$%e488668488899%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%tl488661488876%_))))
                                             (let ((_%$%hd488669488903%_
                                                    (##car _%$%e488668488899%_))
                                                   (_%$%tl488670488906%_
                                                    (##cdr _%$%e488668488899%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-datum?
                                                      _%$%hd488669488903%_))
                                                   (let ((_%$%e488671488909%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-e
                                                             _%$%hd488669488903%_))))
                                                     (if (equal? _%$%e488671488909%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         'origin:)
                 (if (let ()
                       (declare (not safe))
                       (gx#stx-pair? _%$%tl488670488906%_))
                     (let ((_%$%e488672488913%_
                            (let ()
                              (declare (not safe))
                              (gx#syntax-e _%$%tl488670488906%_))))
                       (let ((_%$%hd488673488917%_ (##car _%$%e488672488913%_))
                             (_%$%tl488674488920%_
                              (##cdr _%$%e488672488913%_)))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%hd488673488917%_))
                             (let ((_%$%e488675488923%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%hd488673488917%_))))
                               (let ((_%$%hd488676488927%_
                                      (##car _%$%e488675488923%_))
                                     (_%$%tl488677488930%_
                                      (##cdr _%$%e488675488923%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#identifier? _%$%hd488676488927%_))
                                     (if (let ((__tmp490626
                                                |gxc[1]#_g490627_|))
                                           (declare (not safe))
                                           (gx#free-identifier=?
                                            __tmp490626
                                            _%$%hd488676488927%_))
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#stx-pair?
                                                _%$%tl488677488930%_))
                                             (let ((_%$%e488678488933%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#syntax-e
                                                       _%$%tl488677488930%_))))
                                               (let ((_%$%hd488679488937%_
                                                      (##car _%$%e488678488933%_))
                                                     (_%$%tl488680488940%_
                                                      (##cdr _%$%e488678488933%_)))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-null?
                                                        _%$%tl488680488940%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (gx#stx-null?
                                                            _%$%tl488674488920%_))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-null? _%$%tl488612488710%_))
                     (let ((_%clause489020%_
                            (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0
                                     '#f
                                     'make-!primitive-lambda))
                                  (cons (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'quote))
                                              (cons _%$%hd488608488697%_ '()))
                                        (cons '#f
                                              (cons 'signature:
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'make-!signature))
                        (cons 'return:
                              (cons (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'quote))
                                          (cons _%$%hd488640488805%_ '()))
                                    (cons 'effect:
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'quote))
                                                      (cons _%$%hd488653488849%_
                                                            '()))
                                                (cons 'origin:
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'quote))
                          (cons _%$%hd488679488937%_ '()))
                    '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%unchecked489022%_
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%hd488666488893%_))))
                       (let ((__tmp490629
                              (let ((_%$e489024%_ _%unchecked489022%_))
                                (if _%$e489024%_
                                    _%$e489024%_
                                    _%unchecked-proc488569%_)))
                             (__tmp490628
                              (cons _%clause489020%_
                                    _%unchecked-clauses488570%_)))
                         (declare (not safe))
                         (_%loop488564%_
                          _%rest488595%_
                          __tmp490629
                          __tmp490628)))
                     (let ()
                       (declare (not safe))
                       (_%$%g488599488686%_ _%$%g488600488690%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g488599488686%_ _%$%g488600488690%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g488599488686%_
                                                        _%$%g488600488690%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g488599488686%_
                                                _%$%g488600488690%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g488599488686%_
                                            _%$%g488600488690%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g488599488686%_
                                        _%$%g488600488690%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g488599488686%_ _%$%g488600488690%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g488599488686%_ _%$%g488600488690%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g488599488686%_ _%$%g488600488690%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g488599488686%_
                                                      _%$%g488600488690%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g488599488686%_
                                              _%$%g488600488690%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g488599488686%_
                                          _%$%g488600488690%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g488599488686%_ _%$%g488600488690%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g488599488686%_ _%$%g488600488690%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g488599488686%_ _%$%g488600488690%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g488599488686%_ _%$%g488600488690%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g488599488686%_
                                                  _%$%g488600488690%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g488599488686%_
                                              _%$%g488600488690%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g488599488686%_
                                        _%$%g488600488690%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g488599488686%_ _%$%g488600488690%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g488599488686%_ _%$%g488600488690%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g488599488686%_ _%$%g488600488690%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g488599488686%_
                                                        _%$%g488600488690%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g488599488686%_
                                                    _%$%g488600488690%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g488599488686%_
                                            _%$%g488600488690%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g488599488686%_ _%$%g488600488690%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%g488599488686%_ _%$%g488600488690%_))))
                       (let ()
                         (declare (not safe))
                         (_%$%g488599488686%_ _%$%g488600488690%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g488599488686%_ _%$%g488600488690%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g488599488686%_
                                                      _%$%g488600488690%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g488599488686%_
                                              _%$%g488600488690%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g488599488686%_
                                          _%$%g488600488690%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g488599488686%_
                                      _%$%g488600488690%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g488599488686%_ _%$%g488600488690%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g488599488686%_ _%$%g488600488690%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g488599488686%_ _%$%g488600488690%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g488599488686%_
                                                    _%$%g488600488690%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g488599488686%_
                                            _%$%g488600488690%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g488599488686%_
                                        _%$%g488600488690%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g488599488686%_ _%$%g488600488690%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g488599488686%_ _%$%g488600488690%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g488599488686%_ _%$%g488600488690%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g488599488686%_
                                                        _%$%g488600488690%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g488599488686%_
                                                _%$%g488600488690%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g488599488686%_
                                            _%$%g488600488690%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g488599488686%_
                                      _%$%g488600488690%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g488599488686%_ _%$%g488600488690%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g488599488686%_ _%$%g488600488690%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g488599488686%_
                                                      _%$%g488600488690%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g488599488686%_
                                              _%$%g488600488690%_))))))
                               (declare (not safe))
                               (_%$%g488598489028%_ _%hd488597%_)))))
                     (if (pair? _%$%rest488571488579%_)
                         (let ((_%$%hd488576489036%_
                                (##car _%$%rest488571488579%_))
                               (_%$%tl488577489039%_
                                (##cdr _%$%rest488571488579%_)))
                           (let* ((_%hd489042%_ _%$%hd488576489036%_)
                                  (_%rest489045%_ _%$%tl488577489039%_))
                             (declare (not safe))
                             (_%$%K488575489032%_
                              _%rest489045%_
                              _%hd489042%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%else488573488591%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (begin
                                                      #!void
                                                      (let ((_%unchecked-proc489048%_
                                                             (##values-ref
                                                              _g490617_
                                                              0))
                                                            (_%unchecked-clauses489050%_
                                                             (##values-ref
                                                              _g490617_
                                                              1)))
                                                        (if _%unchecked-proc489048%_
                                                            (let* ((_%$%g489052489076%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g489053489072%_)
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g489053489072%_))))
                           (_%$%g489051489161%_
                            (lambda (_%$%g489053489080%_)
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%g489053489080%_))
                                  (let ((_%$%e489056489083%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e _%$%g489053489080%_))))
                                    (let ((_%$%hd489057489087%_
                                           (##car _%$%e489056489083%_))
                                          (_%$%tl489058489090%_
                                           (##cdr _%$%e489056489083%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%tl489058489090%_))
                                          (let ((_%$%e489059489093%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%tl489058489090%_))))
                                            (let ((_%$%hd489060489097%_
                                                   (##car _%$%e489059489093%_))
                                                  (_%$%tl489061489100%_
                                                   (##cdr _%$%e489059489093%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair/null?
                                                     _%$%hd489060489097%_))
                                                  (let ((_g490630_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-split-splice
                                                            _%$%hd489060489097%_
                                                            '0))))
                                                    (begin
                                                      #!void
                                                      (let ((_%$%target489062489103%_
                                                             (##values-ref
                                                              _g490630_
                                                              0))
                                                            (_%$%tl489064489106%_
                                                             (##values-ref
                                                              _g490630_
                                                              1)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl489064489106%_))
                                                            (letrec ((_%$%loop489065489109%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda (_%$%hd489063489113%_
                                       _%$%clause489069489116%_)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%hd489063489113%_))
                                    (let ((_%$%e489066489118%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%hd489063489113%_))))
                                      (let ((_%$%lp-hd489067489122%_
                                             (##car _%$%e489066489118%_))
                                            (_%$%lp-tl489068489125%_
                                             (##cdr _%$%e489066489118%_)))
                                        (let ((__tmp490631
                                               (cons _%$%lp-hd489067489122%_
                                                     _%$%clause489069489116%_)))
                                          (declare (not safe))
                                          (_%$%loop489065489109%_
                                           _%$%lp-tl489068489125%_
                                           __tmp490631))))
                                    (let ((_%$%clause489070489128%_
                                           (reverse _%$%clause489069489116%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl489061489100%_))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'declare-type))
                                                (cons _%$%hd489057489087%_
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0
                             '#f
                             'make-!primitive-case-lambda))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f '@list))
                                      (let ((__tmp490632
                                             (lambda (_%$%g489152489155%_
                                                      _%$%g489153489158%_)
                                               (cons _%$%g489152489155%_
                                                     _%$%g489153489158%_))))
                                        (declare (not safe))
                                        (foldr__0
                                         __tmp490632
                                         '()
                                         _%$%clause489070489128%_)))
                                '()))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g489052489076%_
                                             _%$%g489053489080%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop489065489109%_ _%$%target489062489103%_ '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g489052489076%_ _%$%g489053489080%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g489052489076%_
                                                     _%$%g489053489080%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g489052489076%_
                                             _%$%g489053489080%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g489052489076%_
                                     _%$%g489053489080%_)))))
                           (__tmp490633
                            (list _%unchecked-proc489048%_
                                  _%unchecked-clauses489050%_)))
                      (declare (not safe))
                      (_%$%g489051489161%_ __tmp490633))
                    '(begin)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g488529488560%_
                                             __tmp490616))))
                                       (__tmp490634
                                        (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'declare-type))
                                              (cons _%$%hd488293488330%_
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0
                           '#f
                           'make-!primitive-case-lambda))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f '@list))
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (gx#syntax-check-splice-targets
                                         _%$%sig488413488479%_
                                         _%$%arity488414488481%_))
                                      (let ((__tmp490635
                                             (lambda (_%$%g489168489172%_
                                                      _%$%g489169489175%_
                                                      _%$%g489170489177%_)
                                               (cons (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#datum->syntax__0
                                                              '#f
                                                              'make-!primitive-lambda))
                                                           (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'quote))
                               (cons _%$%g489169489175%_ '()))
                         (cons '#f
                               (cons 'signature:
                                     (cons _%$%g489168489172%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%$%g489170489177%_))))
                                        (declare (not safe))
                                        (foldr__1
                                         __tmp490635
                                         '()
                                         _%$%sig488413488479%_
                                         _%$%arity488414488481%_))))
                              '()))
                  '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (declare (not safe))
                                  (_%$%g488501489165%_ __tmp490634)))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop488407488439%_ _%$%target488404488433%_ '() '())))
              (let ()
                (declare (not safe))
                (_%$%g488400488426%_ _%$%g488401488430%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g488400488426%_
                                               _%$%g488401488430%_))))))
                                (declare (not safe))
                                (_%$%g488399489180%_ _%signatures488397%_))
                              (let ()
                                (declare (not safe))
                                (_%$%g488285488309%_
                                 _%$%g488286488313%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop488298488342%_
                                                     _%$%target488295488336%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g488285488309%_
                                                   _%$%g488286488313%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g488285488309%_
                                         _%$%g488286488313%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g488285488309%_ _%$%g488286488313%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g488285488309%_ _%$%g488286488313%_))))))
          (declare (not safe))
          (_%$%g488284489184%_ _%stx488282%_))))
    (define |gxc[:0:]#declare-builtin-class|
      (lambda (_%$stx489192%_)
        (let* ((_%__stx490396490398%_ _%$stx489192%_)
               (_%$%g489198489258%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx490396490398%_)))))
          (let ((_%__kont490399490400%_
                 (lambda (_%$%g489200489480%_ _%$%g489201489482%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g489201489482%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'make-!class))
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'class-type-id))
                                                       (cons _%$%g489201489482%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g489200489480%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f '@list))
                           '())
                     (cons '#f
                           (cons '#f (cons '#f (cons '#t (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont490401490402%_
                 (lambda (_%$%g489215489405%_
                          _%$%g489216489407%_
                          _%$%g489217489408%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g489217489408%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'make-!class))
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'class-type-id))
                                                       (cons _%$%g489217489408%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g489216489407%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'quote))
                           (cons _%$%g489215489405%_ '()))
                     (cons '#f
                           (cons '#f (cons '#f (cons '#f (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont490403490404%_
                 (lambda (_%$%g489234489319%_
                          _%$%g489235489321%_
                          _%$%g489236489322%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g489236489322%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'make-!class))
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'class-type-id))
                                                       (cons _%$%g489236489322%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g489235489321%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'quote))
                           (cons _%$%g489234489319%_ '()))
                     (cons '#f
                           (cons '#t (cons '#f (cons '#f (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
            (let* ((_%__match490491490492%_
                    (lambda (_%$%e489237489265%_
                             _%$%hd489238489269%_
                             _%$%tl489239489272%_
                             _%$%e489240489275%_
                             _%$%hd489241489279%_
                             _%$%tl489242489282%_
                             _%$%e489243489285%_)
                      (if (equal? _%$%e489243489285%_ 'struct:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl489242489282%_))
                              (let ((_%$%e489244489289%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl489242489282%_))))
                                (let ((_%$%tl489246489296%_
                                       (##cdr _%$%e489244489289%_))
                                      (_%$%hd489245489293%_
                                       (##car _%$%e489244489289%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl489246489296%_))
                                      (let ((_%$%e489247489299%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl489246489296%_))))
                                        (let ((_%$%tl489249489306%_
                                               (##cdr _%$%e489247489299%_))
                                              (_%$%hd489248489303%_
                                               (##car _%$%e489247489299%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl489249489306%_))
                                              (let ((_%$%e489250489309%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl489249489306%_))))
                                                (let ((_%$%tl489252489316%_
                                                       (##cdr _%$%e489250489309%_))
                                                      (_%$%hd489251489313%_
                                                       (##car _%$%e489250489309%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl489252489316%_))
                                                      (_%__kont490403490404%_
                                                       _%$%hd489251489313%_
                                                       _%$%hd489248489303%_
                                                       _%$%hd489245489293%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g489198489258%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g489198489258%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g489198489258%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g489198489258%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g489198489258%_)))))
                   (_%__match490453490454%_
                    (lambda (_%$%e489218489351%_
                             _%$%hd489219489355%_
                             _%$%tl489220489358%_
                             _%$%e489221489361%_
                             _%$%hd489222489365%_
                             _%$%tl489223489368%_
                             _%$%e489224489371%_)
                      (if (equal? _%$%e489224489371%_ 'class:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl489223489368%_))
                              (let ((_%$%e489225489375%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl489223489368%_))))
                                (let ((_%$%tl489227489382%_
                                       (##cdr _%$%e489225489375%_))
                                      (_%$%hd489226489379%_
                                       (##car _%$%e489225489375%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl489227489382%_))
                                      (let ((_%$%e489228489385%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl489227489382%_))))
                                        (let ((_%$%tl489230489392%_
                                               (##cdr _%$%e489228489385%_))
                                              (_%$%hd489229489389%_
                                               (##car _%$%e489228489385%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl489230489392%_))
                                              (let ((_%$%e489231489395%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl489230489392%_))))
                                                (let ((_%$%tl489233489402%_
                                                       (##cdr _%$%e489231489395%_))
                                                      (_%$%hd489232489399%_
                                                       (##car _%$%e489231489395%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl489233489402%_))
                                                      (_%__kont490401490402%_
                                                       _%$%hd489232489399%_
                                                       _%$%hd489229489389%_
                                                       _%$%hd489226489379%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g489198489258%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g489198489258%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g489198489258%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g489198489258%_)))
                          (_%__match490491490492%_
                           _%$%e489218489351%_
                           _%$%hd489219489355%_
                           _%$%tl489220489358%_
                           _%$%e489221489361%_
                           _%$%hd489222489365%_
                           _%$%tl489223489368%_
                           _%$%e489224489371%_)))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx490396490398%_))
                  (let ((_%$%e489202489436%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx490396490398%_))))
                    (let ((_%$%tl489204489443%_ (##cdr _%$%e489202489436%_))
                          (_%$%hd489203489440%_ (##car _%$%e489202489436%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl489204489443%_))
                          (let ((_%$%e489205489446%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl489204489443%_))))
                            (let ((_%$%tl489207489453%_
                                   (##cdr _%$%e489205489446%_))
                                  (_%$%hd489206489450%_
                                   (##car _%$%e489205489446%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd489206489450%_))
                                  (let ((_%$%e489208489456%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd489206489450%_))))
                                    (if (equal? _%$%e489208489456%_ 'system:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl489207489453%_))
                                            (let ((_%$%e489209489460%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl489207489453%_))))
                                              (let ((_%$%tl489211489467%_
                                                     (##cdr _%$%e489209489460%_))
                                                    (_%$%hd489210489464%_
                                                     (##car _%$%e489209489460%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-pair?
                                                       _%$%tl489211489467%_))
                                                    (let ((_%$%e489212489470%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#syntax-e
                                                              _%$%tl489211489467%_))))
                                                      (let ((_%$%tl489214489477%_
                                                             (##cdr _%$%e489212489470%_))
                                                            (_%$%hd489213489474%_
                                                             (##car _%$%e489212489470%_)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl489214489477%_))
                                                            (_%__kont490399490400%_
                                                             _%$%hd489213489474%_
                                                             _%$%hd489210489464%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g489198489258%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g489198489258%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g489198489258%_)))
                                        (_%__match490453490454%_
                                         _%$%e489202489436%_
                                         _%$%hd489203489440%_
                                         _%$%tl489204489443%_
                                         _%$%e489205489446%_
                                         _%$%hd489206489450%_
                                         _%$%tl489207489453%_
                                         _%$%e489208489456%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g489198489258%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g489198489258%_)))))
                  (let () (declare (not safe)) (_%$%g489198489258%_))))))))
    (define |gxc[:0:]#declare-builtin-classes|
      (lambda (_%$stx489504%_)
        (let* ((_%$%g489508489528%_
                (lambda (_%$%g489509489524%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g489509489524%_))))
               (_%$%g489507489597%_
                (lambda (_%$%g489509489532%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g489509489532%_))
                      (let ((_%$%e489511489535%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g489509489532%_))))
                        (let ((_%$%hd489512489539%_
                               (##car _%$%e489511489535%_))
                              (_%$%tl489513489542%_
                               (##cdr _%$%e489511489535%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl489513489542%_))
                              (let ((_g490636_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl489513489542%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target489514489545%_
                                         (##values-ref _g490636_ 0))
                                        (_%$%tl489516489548%_
                                         (##values-ref _g490636_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl489516489548%_))
                                        (letrec ((_%$%loop489517489551%_
                                                  (lambda (_%$%hd489515489555%_
                                                           _%$%decl489521489558%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd489515489555%_))
                                                        (let ((_%$%e489518489560%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd489515489555%_))))
                  (let ((_%$%lp-hd489519489564%_ (##car _%$%e489518489560%_))
                        (_%$%lp-tl489520489567%_ (##cdr _%$%e489518489560%_)))
                    (let ((__tmp490637
                           (cons _%$%lp-hd489519489564%_
                                 _%$%decl489521489558%_)))
                      (declare (not safe))
                      (_%$%loop489517489551%_
                       _%$%lp-tl489520489567%_
                       __tmp490637))))
                (let ((_%$%decl489522489570%_
                       (reverse _%$%decl489521489558%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (let ((__tmp490638
                               (lambda (_%$%g489588489591%_
                                        _%$%g489589489594%_)
                                 (cons (cons (let ()
                                               (declare (not safe))
                                               (gx#datum->syntax__0
                                                '#f
                                                'declare-builtin-class))
                                             _%$%g489588489591%_)
                                       _%$%g489589489594%_))))
                          (declare (not safe))
                          (foldr__0
                           __tmp490638
                           '()
                           _%$%decl489522489570%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop489517489551%_
                                             _%$%target489514489545%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g489508489528%_
                                           _%$%g489509489532%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g489508489528%_ _%$%g489509489532%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g489508489528%_ _%$%g489509489532%_))))))
          (declare (not safe))
          (_%$%g489507489597%_ _%$stx489504%_))))))
