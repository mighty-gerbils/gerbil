(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/sugar~QuasiquoteExpander#_g23801_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23815_
    (##structure
     gx#syntax-quote::t
     'quasiquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23816_
    (##structure
     gx#syntax-quote::t
     'unquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23817_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23818_
    (##structure
     gx#syntax-quote::t
     'qq-quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23819_
    (##structure
     gx#syntax-quote::t
     'qq-quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23820_
    (##structure
     gx#syntax-quote::t
     'qq-append
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23821_
    (##structure
     gx#syntax-quote::t
     'qq-list*
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23822_
    (##structure
     gx#syntax-quote::t
     'qq-list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23823_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23825_
    (##structure
     gx#syntax-quote::t
     'qq-quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23827_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
      (lambda (_%e19966%_)
        (let* ((_%__stx2347023471%_ _%e19966%_)
               (_%$%g1997720028%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2347023471%_))))
          (let ((_%__kont2347223473%_ (lambda () (values 'qq-null '())))
                (_%__kont2347423475%_
                 (lambda () (values 'qq-quote _%e19966%_)))
                (_%__kont2347623477%_
                 (lambda () (values 'qq-quote _%e19966%_)))
                (_%__kont2347823479%_
                 (lambda (_%$%g1998520629%_)
                   (values 'unquote-splicing _%$%g1998520629%_)))
                (_%__kont2348023481%_
                 (lambda (_%$%g1999220597%_)
                   (values 'unquote _%$%g1999220597%_)))
                (_%__kont2348223483%_
                 (lambda (_%$%g1999920565%_)
                   (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                    (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand
                     _%$%g1999920565%_))))
                (_%__kont2348423485%_
                 (lambda (_%$%g2000620285%_ _%$%g2000720286%_)
                   (let ((_g23797_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           _%$%g2000720286%_))
                         (_g23799_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           _%$%g2000620285%_)))
                     (begin
                       (let ((_g23798_
                              (if (##values? _g23797_)
                                  (##values-length _g23797_)
                                  1)))
                         (if (not (##fx= _g23798_ 2))
                             (error "Context expects 2 values" _g23798_)))
                       (let ((_g23800_
                              (if (##values? _g23799_)
                                  (##values-length _g23799_)
                                  1)))
                         (if (not (##fx= _g23800_ 2))
                             (error "Context expects 2 values" _g23800_)))
                       (let ((_%atop20296%_ (##values-ref _g23797_ 0))
                             (_%a20297%_ (##values-ref _g23797_ 1)))
                         (let ((_%dtop20298%_ (##values-ref _g23799_ 0))
                               (_%d20299%_ (##values-ref _g23799_ 1)))
                           (begin
                             (if (eq? _%dtop20298%_ 'unquote-splicing)
                                 (gx#raise-syntax-error
                                  '#f
                                  '",@ after dot"
                                  _%e19966%_)
                                 '#!void)
                             (let* ((_%$%g2030120308%_
                                     (lambda (_%$%g2030220305%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g2030220305%_)))
                                    (_%$%g2030020541%_
                                     (lambda (_%$%g2030220311%_)
                                       (let* ((_%$%g2032320330%_
                                               (lambda (_%$%g2032420327%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g2032420327%_)))
                                              (_%$%g2032220538%_
                                               (lambda (_%$%g2032420333%_)
                                                 (if (eq? _%atop20296%_
                                                          'unquote-splicing)
                                                     (if (eq? _%dtop20298%_
                                                              'qq-null)
                                                         (let* ((_%__stx2344423445%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%a20297%_)
                        (_%$%g2034720359%_
                         (lambda ()
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%__stx2344423445%_))))
                   (let ((_%__kont2344623447%_
                          (lambda ()
                            (values 'qq-append (cons _%$%g2030220311%_ '()))))
                         (_%__kont2344823449%_
                          (lambda ()
                            (gerbil/core/sugar~QuasiquoteExpander#unquote-expand
                             _%a20297%_))))
                     (if (gx#stx-pair? _%__stx2344423445%_)
                         (let ((_%$%e2034920371%_
                                (gx#syntax-e _%__stx2344423445%_)))
                           (let ((_%$%tl2035120376%_ (##cdr _%$%e2034920371%_))
                                 (_%$%hd2035020374%_
                                  (##car _%$%e2034920371%_)))
                             (if (gx#identifier? _%$%hd2035020374%_)
                                 (if (gx#free-identifier=?
                                      gerbil/core/sugar~QuasiquoteExpander#_g23801_
                                      _%$%hd2035020374%_)
                                     (if (gx#stx-pair? _%$%tl2035120376%_)
                                         (let ((_%$%e2035220379%_
                                                (gx#syntax-e
                                                 _%$%tl2035120376%_)))
                                           (let ((_%$%tl2035420384%_
                                                  (##cdr _%$%e2035220379%_))
                                                 (_%$%hd2035320382%_
                                                  (##car _%$%e2035220379%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl2035420384%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__kont2344623447%_))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__kont2344823449%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%__kont2344823449%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%__kont2344823449%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%__kont2344823449%_)))))
                         (let ()
                           (declare (not safe))
                           (_%__kont2344823449%_)))))
                 (values 'qq-append
                         (if (eq? _%dtop20298%_ 'qq-append)
                             (cons _%$%g2030220311%_ _%$%g2032420333%_)
                             (let* ((_%$%g2039220399%_
                                     (lambda (_%$%g2039320396%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g2039320396%_)))
                                    (_%$%g2039120415%_
                                     (lambda (_%$%g2039320402%_)
                                       (cons _%$%g2030220311%_
                                             (cons _%$%g2039320402%_ '()))))
                                    (__tmp23802
                                     (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                      _%dtop20298%_
                                      _%d20299%_)))
                               (declare (not safe))
                               (_%$%g2039120415%_ __tmp23802)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let* ((_%default20472%_
                                                             (lambda ()
                                                               (let* ((_%$%g2041920433%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (lambda (_%$%g2042020430%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g2042020430%_)))
                              (_%$%g2041820469%_
                               (lambda (_%$%g2042020436%_)
                                 (if (gx#stx-pair? _%$%g2042020436%_)
                                     (let ((_%$%e2042320438%_
                                            (gx#syntax-e _%$%g2042020436%_)))
                                       (let ((_%$%hd2042420441%_
                                              (##car _%$%e2042320438%_))
                                             (_%$%tl2042520443%_
                                              (##cdr _%$%e2042320438%_)))
                                         (if (gx#stx-pair? _%$%tl2042520443%_)
                                             (let ((_%$%e2042620446%_
                                                    (gx#syntax-e
                                                     _%$%tl2042520443%_)))
                                               (let ((_%$%hd2042720449%_
                                                      (##car _%$%e2042620446%_))
                                                     (_%$%tl2042820451%_
                                                      (##cdr _%$%e2042620446%_)))
                                                 (if (gx#stx-null?
                                                      _%$%tl2042820451%_)
                                                     (values 'qq-list*
                                                             (cons _%$%hd2042420441%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%hd2042720449%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g2041920433%_
                                                        _%$%g2042020436%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g2041920433%_
                                                _%$%g2042020436%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g2041920433%_
                                        _%$%g2042020436%_)))))
                              (__tmp23803
                               (list (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                      _%atop20296%_
                                      _%a20297%_)
                                     (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                      _%dtop20298%_
                                      _%d20299%_))))
                         (declare (not safe))
                         (_%$%g2041820469%_ __tmp23803))))
                    (_%$e20474%_ _%dtop20298%_))
               (if (or (eq? 'qq-quote _%$e20474%_)
                       (eq? 'qq-literal _%$e20474%_)
                       (eq? 'qq-null _%$e20474%_))
                   (if (member _%atop20296%_ '(qq-quote qq-literal qq-null))
                       (values 'qq-quote
                               (cons _%$%g2030220311%_ _%$%g2032420333%_))
                       (if (eq? _%dtop20298%_ 'qq-null)
                           (let* ((_%$%g2048520492%_
                                   (lambda (_%$%g2048620489%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g2048620489%_)))
                                  (_%$%g2048420508%_
                                   (lambda (_%$%g2048620495%_)
                                     (values 'qq-list
                                             (cons _%$%g2048620495%_ '()))))
                                  (__tmp23804
                                   (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                    _%atop20296%_
                                    _%a20297%_)))
                             (declare (not safe))
                             (_%$%g2048420508%_ __tmp23804))
                           (let () (declare (not safe)) (_%default20472%_))))
                   (if (or (eq? 'qq-list _%$e20474%_)
                           (eq? 'qq-list* _%$e20474%_))
                       (let* ((_%$%g2051520522%_
                               (lambda (_%$%g2051620519%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g2051620519%_)))
                              (_%$%g2051420535%_
                               (lambda (_%$%g2051620525%_)
                                 (values _%dtop20298%_
                                         (cons _%$%g2051620525%_
                                               _%$%g2032420333%_))))
                              (__tmp23805
                               (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                _%atop20296%_
                                _%a20297%_)))
                         (declare (not safe))
                         (_%$%g2051420535%_ __tmp23805))
                       (let () (declare (not safe)) (_%default20472%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%$%g2032220538%_ _%d20299%_)))))
                               (declare (not safe))
                               (_%$%g2030020541%_ _%a20297%_)))))))))
                (_%__kont2348623487%_
                 (lambda (_%$%g2001120153%_)
                   (let ((_g23806_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           (foldr (lambda (_%$%g2016420167%_ _%$%g2016520169%_)
                                    (cons _%$%g2016420167%_ _%$%g2016520169%_))
                                  '()
                                  _%$%g2001120153%_))))
                     (begin
                       (let ((_g23807_
                              (if (##values? _g23806_)
                                  (##values-length _g23806_)
                                  1)))
                         (if (not (##fx= _g23807_ 2))
                             (error "Context expects 2 values" _g23807_)))
                       (let ((_%top20172%_ (##values-ref _g23806_ 0))
                             (_%r120173%_ (##values-ref _g23806_ 1)))
                         (let* ((_%$%g2017520191%_
                                 (lambda (_%$%g2017620188%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g2017620188%_)))
                                (_%$%g2017420269%_
                                 (lambda (_%$%g2017620194%_)
                                   (if (gx#stx-pair/null? _%$%g2017620194%_)
                                       (let ((_g23808_
                                              (gx#syntax-split-splice
                                               _%$%g2017620194%_
                                               '0)))
                                         (begin
                                           (let ((_g23809_
                                                  (if (##values? _g23808_)
                                                      (##values-length
                                                       _g23808_)
                                                      1)))
                                             (if (not (##fx= _g23809_ 2))
                                                 (error "Context expects 2 values"
                                                        _g23809_)))
                                           (let ((_%$%target2017820196%_
                                                  (##values-ref _g23808_ 0))
                                                 (_%$%tl2018020198%_
                                                  (##values-ref _g23808_ 1)))
                                             (if (gx#stx-null?
                                                  _%$%tl2018020198%_)
                                                 (letrec ((_%$%loop2018120201%_
                                                           (lambda (_%$%hd2017920204%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%r12018520206%_)
                     (if (gx#stx-pair? _%$%hd2017920204%_)
                         (let ((_%$%e2018220208%_
                                (gx#syntax-e _%$%hd2017920204%_)))
                           (let ((_%$%lp-hd2018320211%_
                                  (##car _%$%e2018220208%_))
                                 (_%$%lp-tl2018420213%_
                                  (##cdr _%$%e2018220208%_)))
                             (let ((__tmp23810
                                    (cons _%$%lp-hd2018320211%_
                                          _%$%r12018520206%_)))
                               (declare (not safe))
                               (_%$%loop2018120201%_
                                _%$%lp-tl2018420213%_
                                __tmp23810))))
                         (let* ((_%$%r12018620216%_
                                 (reverse _%$%r12018520206%_))
                                (_%$e20232%_ _%top20172%_))
                           (if (or (eq? 'qq-quote _%$e20232%_)
                                   (eq? 'qq-literal _%$e20232%_)
                                   (eq? 'qq-null _%$e20232%_))
                               (values 'qq-quote
                                       (list->vector
                                        (foldr (lambda (_%$%g2024020243%_
                                                        _%$%g2024120245%_)
                                                 (cons _%$%g2024020243%_
                                                       _%$%g2024120245%_))
                                               '()
                                               _%$%r12018620216%_)))
                               (if (eq? 'qq-list _%$e20232%_)
                                   (values 'unquote
                                           (cons (gx#datum->syntax '#f 'vector)
                                                 (foldr (lambda (_%$%g2024720250%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g2024820252%_)
                  (cons _%$%g2024720250%_ _%$%g2024820252%_))
                '()
                _%$%r12018620216%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (if (eq? 'qq-list* _%$e20232%_)
                                       (values 'unquote
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'list->vector)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'qq-list*)
                         (foldr (lambda (_%$%g2025420257%_ _%$%g2025520259%_)
                                  (cons _%$%g2025420257%_ _%$%g2025520259%_))
                                '()
                                _%$%r12018620216%_))
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (if (eq? 'qq-append _%$e20232%_)
                                           (values 'unquote
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'list->vector)
                                                         (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'qq-append)
                             (foldr (lambda (_%$%g2026120264%_
                                             _%$%g2026220266%_)
                                      (cons _%$%g2026120264%_
                                            _%$%g2026220266%_))
                                    '()
                                    _%$%r12018620216%_))
                       '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '#!void)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%loop2018120201%_
                                                      _%$%target2017820196%_
                                                      '())))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g2017520191%_
                                                    _%$%g2017620194%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g2017520191%_
                                          _%$%g2017620194%_))))))
                           (declare (not safe))
                           (_%$%g2017420269%_ _%r120173%_)))))))
                (_%__kont2349023491%_
                 (lambda (_%$%g2002220043%_)
                   (let ((_g23811_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           _%$%g2002220043%_)))
                     (begin
                       (let ((_g23812_
                              (if (##values? _g23811_)
                                  (##values-length _g23811_)
                                  1)))
                         (if (not (##fx= _g23812_ 2))
                             (error "Context expects 2 values" _g23812_)))
                       (let ((_%top20053%_ (##values-ref _g23811_ 0))
                             (_%x120054%_ (##values-ref _g23811_ 1)))
                         (let ((_%$e20056%_ _%top20053%_))
                           (if (or (eq? 'qq-quote _%$e20056%_)
                                   (eq? 'qq-literal _%$e20056%_)
                                   (eq? 'qq-null _%$e20056%_))
                               (values 'qq-quote
                                       (let* ((_%$%g2006520072%_
                                               (lambda (_%$%g2006620069%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g2006620069%_)))
                                              (_%$%g2006420088%_
                                               (lambda (_%$%g2006620075%_)
                                                 (box _%$%g2006620075%_))))
                                         (declare (not safe))
                                         (_%$%g2006420088%_ _%x120054%_)))
                               (if (or (eq? 'qq-list _%$e20056%_)
                                       (eq? 'qq-list* _%$e20056%_)
                                       (eq? 'qq-append _%$e20056%_)
                                       (eq? 'unquote _%$e20056%_))
                                   (let* ((_%$%g2010020107%_
                                           (lambda (_%$%g2010120104%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g2010120104%_)))
                                          (_%$%g2009920120%_
                                           (lambda (_%$%g2010120110%_)
                                             (values 'unquote
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'box)
                                                           (cons _%$%g2010120110%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (__tmp23813
                                           (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                            _%top20053%_
                                            _%x120054%_)))
                                     (declare (not safe))
                                     (_%$%g2009920120%_ __tmp23813))
                                   (if (eq? 'unquote-splicing _%$e20056%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '",@ after #&"
                                        _%$%g2002220043%_)
                                       '#!void)))))))))
                (_%__kont2349223493%_
                 (lambda () (values 'qq-literal _%e19966%_))))
            (let* ((_%$%g1997520123%_
                    (lambda ()
                      (if (gx#stx-box? _%__stx2347023471%_)
                          (let ((_%$%e2002320040%_
                                 (unbox (gx#syntax-e _%__stx2347023471%_))))
                            (_%__kont2349023491%_ _%$%e2002320040%_))
                          (_%__kont2349223493%_))))
                   (_%__match2358723588%_
                    (lambda (_%$%e2001220128%_
                             _%__splice2348823489%_
                             _%$%target2001320131%_
                             _%$%tl2001520133%_)
                      (letrec ((_%$%loop2001620136%_
                                (lambda (_%$%hd2001420139%_ _%$%r2002020141%_)
                                  (if (gx#stx-pair? _%$%hd2001420139%_)
                                      (let ((_%$%e2001720143%_
                                             (gx#syntax-e _%$%hd2001420139%_)))
                                        (let ((_%$%lp-tl2001920148%_
                                               (##cdr _%$%e2001720143%_))
                                              (_%$%lp-hd2001820146%_
                                               (##car _%$%e2001720143%_)))
                                          (let ((__tmp23814
                                                 (cons _%$%lp-hd2001820146%_
                                                       _%$%r2002020141%_)))
                                            (declare (not safe))
                                            (_%$%loop2001620136%_
                                             _%$%lp-tl2001920148%_
                                             __tmp23814))))
                                      (let ((_%$%r2002120151%_
                                             (reverse _%$%r2002020141%_)))
                                        (_%__kont2348623487%_
                                         _%$%r2002120151%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop2001620136%_ _%$%target2001320131%_ '())))))
                   (_%$%g1997420272%_
                    (lambda ()
                      (if (gx#stx-vector? _%__stx2347023471%_)
                          (let ((_%$%e2001220128%_
                                 (vector->list
                                  (gx#syntax-e _%__stx2347023471%_))))
                            (if (gx#stx-pair/null? _%$%e2001220128%_)
                                (let ((_%__splice2348823489%_
                                       (gx#syntax-split-splice->vector
                                        _%$%e2001220128%_
                                        '0)))
                                  (let ((_%$%tl2001520133%_
                                         (##vector-ref
                                          _%__splice2348823489%_
                                          '1))
                                        (_%$%target2001320131%_
                                         (##vector-ref
                                          _%__splice2348823489%_
                                          '0)))
                                    (if (gx#stx-null? _%$%tl2001520133%_)
                                        (_%__match2358723588%_
                                         _%$%e2001220128%_
                                         _%__splice2348823489%_
                                         _%$%target2001320131%_
                                         _%$%tl2001520133%_)
                                        (_%__kont2349223493%_))))
                                (_%__kont2349223493%_)))
                          (let () (declare (not safe)) (_%$%g1997520123%_)))))
                   (_%__match2355923560%_
                    (lambda (_%$%e2000020549%_
                             _%$%hd2000120552%_
                             _%$%tl2000220554%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23815_
                           _%$%hd2000120552%_)
                          (if (gx#stx-pair? _%$%tl2000220554%_)
                              (let ((_%$%e2000320557%_
                                     (gx#syntax-e _%$%tl2000220554%_)))
                                (let ((_%$%tl2000520562%_
                                       (##cdr _%$%e2000320557%_))
                                      (_%$%hd2000420560%_
                                       (##car _%$%e2000320557%_)))
                                  (if (gx#stx-null? _%$%tl2000520562%_)
                                      (_%__kont2348223483%_ _%$%hd2000420560%_)
                                      (_%__kont2348423485%_
                                       _%$%tl2000220554%_
                                       _%$%hd2000120552%_))))
                              (_%__kont2348423485%_
                               _%$%tl2000220554%_
                               _%$%hd2000120552%_))
                          (_%__kont2348423485%_
                           _%$%tl2000220554%_
                           _%$%hd2000120552%_))))
                   (_%__match2354123542%_
                    (lambda (_%$%e1999320581%_
                             _%$%hd1999420584%_
                             _%$%tl1999520586%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23816_
                           _%$%hd1999420584%_)
                          (if (gx#stx-pair? _%$%tl1999520586%_)
                              (let ((_%$%e1999620589%_
                                     (gx#syntax-e _%$%tl1999520586%_)))
                                (let ((_%$%tl1999820594%_
                                       (##cdr _%$%e1999620589%_))
                                      (_%$%hd1999720592%_
                                       (##car _%$%e1999620589%_)))
                                  (if (gx#stx-null? _%$%tl1999820594%_)
                                      (_%__kont2348023481%_ _%$%hd1999720592%_)
                                      (_%__kont2348423485%_
                                       _%$%tl1999520586%_
                                       _%$%hd1999420584%_))))
                              (_%__kont2348423485%_
                               _%$%tl1999520586%_
                               _%$%hd1999420584%_))
                          (_%__match2355923560%_
                           _%$%e1999320581%_
                           _%$%hd1999420584%_
                           _%$%tl1999520586%_))))
                   (_%$%g1997020640%_
                    (lambda ()
                      (if (gx#stx-pair? _%__stx2347023471%_)
                          (let ((_%$%e1998620613%_
                                 (gx#syntax-e _%__stx2347023471%_)))
                            (let ((_%$%tl1998820618%_
                                   (##cdr _%$%e1998620613%_))
                                  (_%$%hd1998720616%_
                                   (##car _%$%e1998620613%_)))
                              (if (gx#identifier? _%$%hd1998720616%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23817_
                                       _%$%hd1998720616%_)
                                      (if (gx#stx-pair? _%$%tl1998820618%_)
                                          (let ((_%$%e1998920621%_
                                                 (gx#syntax-e
                                                  _%$%tl1998820618%_)))
                                            (let ((_%$%tl1999120626%_
                                                   (##cdr _%$%e1998920621%_))
                                                  (_%$%hd1999020624%_
                                                   (##car _%$%e1998920621%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1999120626%_)
                                                  (_%__kont2347823479%_
                                                   _%$%hd1999020624%_)
                                                  (_%__kont2348423485%_
                                                   _%$%tl1998820618%_
                                                   _%$%hd1998720616%_))))
                                          (_%__kont2348423485%_
                                           _%$%tl1998820618%_
                                           _%$%hd1998720616%_))
                                      (_%__match2354123542%_
                                       _%$%e1998620613%_
                                       _%$%hd1998720616%_
                                       _%$%tl1998820618%_))
                                  (_%__kont2348423485%_
                                   _%$%tl1998820618%_
                                   _%$%hd1998720616%_))))
                          (let () (declare (not safe)) (_%$%g1997420272%_)))))
                   (_%$%g1996920647%_
                    (lambda ()
                      (if (gx#identifier? _%e19966%_)
                          (_%__kont2347623477%_)
                          (let () (declare (not safe)) (_%$%g1997020640%_)))))
                   (_%$%g1996820670%_
                    (lambda ()
                      (if (gx#stx-pair? _%__stx2347023471%_)
                          (let ((_%$%e1997920652%_
                                 (gx#syntax-e _%__stx2347023471%_)))
                            (let ((_%$%tl1998120657%_
                                   (##cdr _%$%e1997920652%_))
                                  (_%$%hd1998020655%_
                                   (##car _%$%e1997920652%_)))
                              (if (gx#identifier? _%$%hd1998020655%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23818_
                                       _%$%hd1998020655%_)
                                      (if (gx#stx-pair? _%$%tl1998120657%_)
                                          (let ((_%$%e1998220660%_
                                                 (gx#syntax-e
                                                  _%$%tl1998120657%_)))
                                            (let ((_%$%tl1998420665%_
                                                   (##cdr _%$%e1998220660%_))
                                                  (_%$%hd1998320663%_
                                                   (##car _%$%e1998220660%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1998420665%_)
                                                  (_%__kont2347423475%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1996920647%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1996920647%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1996920647%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1996920647%_)))))
                          (let () (declare (not safe)) (_%$%g1996920647%_))))))
              (if (gx#stx-null? _%__stx2347023471%_)
                  (_%__kont2347223473%_)
                  (let () (declare (not safe)) (_%$%g1996820670%_))))))))
    (define gerbil/core/sugar~QuasiquoteExpander#unquote-expand
      (lambda (_%e19718%_)
        (let* ((_%__stx2359423595%_ _%e19718%_)
               (_%$%g1972919770%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2359423595%_))))
          (let ((_%__kont2359623597%_ (lambda () (values 'qq-null '())))
                (_%__kont2359823599%_ (lambda () (values 'unquote _%e19718%_)))
                (_%__kont2360023601%_
                 (lambda (_%$%g1973119938%_)
                   (values 'unquote
                           (cons (gx#datum->syntax '#f 'apply)
                                 (cons (gx#datum->syntax '#f 'qq-append)
                                       (cons _%$%g1973119938%_ '()))))))
                (_%__kont2360223603%_
                 (lambda (_%$%g1973819908%_)
                   (values 'qq-list _%$%g1973819908%_)))
                (_%__kont2360423605%_
                 (lambda (_%$%g1974219886%_)
                   (values 'qq-list* _%$%g1974219886%_)))
                (_%__kont2360623607%_
                 (lambda (_%$%g1974619863%_)
                   (values 'qq-append _%$%g1974619863%_)))
                (_%__kont2360823609%_ (lambda () (values 'qq-null '())))
                (_%__kont2361023611%_
                 (lambda (_%$%g1975619813%_)
                   (values 'qq-quote _%$%g1975619813%_)))
                (_%__kont2361223613%_ (lambda () (values 'unquote _%e19718%_)))
                (_%__kont2361423615%_
                 (lambda () (values 'qq-literal _%e19718%_))))
            (let* ((_%__match2370323704%_
                    (lambda (_%$%e1975719797%_
                             _%$%hd1975819800%_
                             _%$%tl1975919802%_
                             _%$%e1976019805%_
                             _%$%hd1976119808%_
                             _%$%tl1976219810%_)
                      (if (gx#stx-null? _%$%tl1976219810%_)
                          (_%__kont2361023611%_ _%$%hd1976119808%_)
                          (_%__kont2361223613%_))))
                   (_%__match2367523676%_
                    (lambda (_%$%e1975019832%_
                             _%$%hd1975119835%_
                             _%$%tl1975219837%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23819_
                           _%$%hd1975119835%_)
                          (if (gx#stx-pair? _%$%tl1975219837%_)
                              (let ((_%$%e1975319840%_
                                     (gx#syntax-e _%$%tl1975219837%_)))
                                (let ((_%$%tl1975519845%_
                                       (##cdr _%$%e1975319840%_))
                                      (_%$%hd1975419843%_
                                       (##car _%$%e1975319840%_)))
                                  (if (gx#stx-null? _%$%hd1975419843%_)
                                      (if (gx#stx-null? _%$%tl1975519845%_)
                                          (_%__kont2360823609%_)
                                          (_%__kont2361223613%_))
                                      (_%__match2370323704%_
                                       _%$%e1975019832%_
                                       _%$%hd1975119835%_
                                       _%$%tl1975219837%_
                                       _%$%e1975319840%_
                                       _%$%hd1975419843%_
                                       _%$%tl1975519845%_))))
                              (_%__kont2361223613%_))
                          (_%__kont2361223613%_))))
                   (_%__match2366523666%_
                    (lambda (_%$%e1974719855%_
                             _%$%hd1974819858%_
                             _%$%tl1974919860%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23820_
                           _%$%hd1974819858%_)
                          (_%__kont2360623607%_ _%$%tl1974919860%_)
                          (_%__match2367523676%_
                           _%$%e1974719855%_
                           _%$%hd1974819858%_
                           _%$%tl1974919860%_))))
                   (_%__match2365523656%_
                    (lambda (_%$%e1974319878%_
                             _%$%hd1974419881%_
                             _%$%tl1974519883%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23821_
                           _%$%hd1974419881%_)
                          (_%__kont2360423605%_ _%$%tl1974519883%_)
                          (_%__match2366523666%_
                           _%$%e1974319878%_
                           _%$%hd1974419881%_
                           _%$%tl1974519883%_))))
                   (_%__match2364523646%_
                    (lambda (_%$%e1973919900%_
                             _%$%hd1974019903%_
                             _%$%tl1974119905%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23822_
                           _%$%hd1974019903%_)
                          (_%__kont2360223603%_ _%$%tl1974119905%_)
                          (_%__match2365523656%_
                           _%$%e1973919900%_
                           _%$%hd1974019903%_
                           _%$%tl1974119905%_))))
                   (_%$%g1972119949%_
                    (lambda ()
                      (if (gx#stx-pair? _%__stx2359423595%_)
                          (let ((_%$%e1973219922%_
                                 (gx#syntax-e _%__stx2359423595%_)))
                            (let ((_%$%tl1973419927%_
                                   (##cdr _%$%e1973219922%_))
                                  (_%$%hd1973319925%_
                                   (##car _%$%e1973219922%_)))
                              (if (gx#identifier? _%$%hd1973319925%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23823_
                                       _%$%hd1973319925%_)
                                      (if (gx#stx-pair? _%$%tl1973419927%_)
                                          (let ((_%$%e1973519930%_
                                                 (gx#syntax-e
                                                  _%$%tl1973419927%_)))
                                            (let ((_%$%tl1973719935%_
                                                   (##cdr _%$%e1973519930%_))
                                                  (_%$%hd1973619933%_
                                                   (##car _%$%e1973519930%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1973719935%_)
                                                  (_%__kont2360023601%_
                                                   _%$%hd1973619933%_)
                                                  (_%__kont2361223613%_))))
                                          (_%__kont2361223613%_))
                                      (_%__match2364523646%_
                                       _%$%e1973219922%_
                                       _%$%hd1973319925%_
                                       _%$%tl1973419927%_))
                                  (_%__kont2361223613%_))))
                          (_%__kont2361423615%_))))
                   (_%$%g1972019956%_
                    (lambda ()
                      (if (gx#identifier? _%e19718%_)
                          (_%__kont2359823599%_)
                          (let () (declare (not safe)) (_%$%g1972119949%_))))))
              (if (gx#stx-null? _%__stx2359423595%_)
                  (_%__kont2359623597%_)
                  (let () (declare (not safe)) (_%$%g1972019956%_))))))))
    (define gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
      (lambda (_%top19471%_ _%x19472%_)
        (let* ((_%$%g1947419481%_
                (lambda (_%$%g1947519478%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1947519478%_)))
               (_%$%g1947319715%_
                (lambda (_%$%g1947519484%_)
                  (let ((_%$e19496%_ _%top19471%_))
                    (if (or (eq? 'unquote _%$e19496%_)
                            (eq? 'qq-literal _%$e19496%_))
                        _%x19472%_
                        (if (eq? 'qq-null _%$e19496%_)
                            (cons (gx#datum->syntax '#f 'qq-quote)
                                  (cons '() '()))
                            (if (eq? 'qq-quote _%$e19496%_)
                                (cons (gx#datum->syntax '#f 'qq-quote)
                                      (cons _%$%g1947519484%_ '()))
                                (if (eq? 'qq-list* _%$e19496%_)
                                    (let* ((_%__stx2371423715%_ _%x19472%_)
                                           (_%$%g1950419549%_
                                            (lambda ()
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%__stx2371423715%_))))
                                      (let ((_%__kont2371623717%_
                                             (lambda (_%$%g1950619686%_
                                                      _%$%g1950719687%_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'qq-append)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'qq-list)
                         (foldr (lambda (_%$%g1970419707%_ _%$%g1970519709%_)
                                  (cons _%$%g1970419707%_ _%$%g1970519709%_))
                                '()
                                _%$%g1950719687%_))
                   (cons (cons (gx#datum->syntax '#f 'unquote-splicing)
                               (cons _%$%g1950619686%_ '()))
                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%__kont2372023721%_
                                             (lambda (_%$%g1952619607%_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'qq-list)
                                                     (foldr (lambda (_%$%g1962719630%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g1962819632%_)
                      (cons _%$%g1962719630%_ _%$%g1962819632%_))
                    '()
                    _%$%g1952619607%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%__kont2372423725%_
                                             (lambda ()
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'qq-list*)
                                                     _%$%g1947519484%_))))
                                        (let* ((_%__match2379523796%_
                                                (lambda (_%__splice2372223723%_
                                                         _%$%target1952719561%_
                                                         _%$%tl1952919563%_
                                                         _%$%e1953619566%_
                                                         _%$%hd1953719569%_
                                                         _%$%tl1953819571%_
                                                         _%$%e1953919574%_
                                                         _%$%hd1954019577%_
                                                         _%$%tl1954119579%_
                                                         _%$%e1954219582%_
                                                         _%$%hd1954319585%_
                                                         _%$%tl1954419587%_)
                                                  (letrec ((_%$%loop1953019590%_
                                                            (lambda (_%$%hd1952819593%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%elems1953419595%_)
                      (if (gx#stx-pair? _%$%hd1952819593%_)
                          (let ((_%$%e1953119597%_
                                 (gx#syntax-e _%$%hd1952819593%_)))
                            (let ((_%$%lp-tl1953319602%_
                                   (##cdr _%$%e1953119597%_))
                                  (_%$%lp-hd1953219600%_
                                   (##car _%$%e1953119597%_)))
                              (let ((__tmp23824
                                     (cons _%$%lp-hd1953219600%_
                                           _%$%elems1953419595%_)))
                                (declare (not safe))
                                (_%$%loop1953019590%_
                                 _%$%lp-tl1953319602%_
                                 __tmp23824))))
                          (let ((_%$%elems1953519605%_
                                 (reverse _%$%elems1953419595%_)))
                            (declare (not safe))
                            (_%__kont2372023721%_ _%$%elems1953519605%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop1953019590%_
                                                       _%$%target1952719561%_
                                                       '())))))
                                               (_%__match2378123782%_
                                                (lambda (_%__splice2372223723%_
                                                         _%$%target1952719561%_
                                                         _%$%tl1952919563%_
                                                         _%$%e1953619566%_
                                                         _%$%hd1953719569%_
                                                         _%$%tl1953819571%_
                                                         _%$%e1953919574%_
                                                         _%$%hd1954019577%_
                                                         _%$%tl1954119579%_)
                                                  (if (gx#free-identifier=?
                                                       gerbil/core/sugar~QuasiquoteExpander#_g23825_
                                                       _%$%hd1954019577%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl1954119579%_)
                                                          (let ((_%$%e1954219582%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1954119579%_)))
                    (let ((_%$%tl1954419587%_ (##cdr _%$%e1954219582%_))
                          (_%$%hd1954319585%_ (##car _%$%e1954219582%_)))
                      (if (gx#stx-null? _%$%hd1954319585%_)
                          (if (gx#stx-null? _%$%tl1954419587%_)
                              (if (gx#stx-null? _%$%tl1953819571%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%__match2379523796%_
                                     _%__splice2372223723%_
                                     _%$%target1952719561%_
                                     _%$%tl1952919563%_
                                     _%$%e1953619566%_
                                     _%$%hd1953719569%_
                                     _%$%tl1953819571%_
                                     _%$%e1953919574%_
                                     _%$%hd1954019577%_
                                     _%$%tl1954119579%_
                                     _%$%e1954219582%_
                                     _%$%hd1954319585%_
                                     _%$%tl1954419587%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont2372423725%_)))
                              (let ()
                                (declare (not safe))
                                (_%__kont2372423725%_)))
                          (let ()
                            (declare (not safe))
                            (_%__kont2372423725%_)))))
                  (let () (declare (not safe)) (_%__kont2372423725%_)))
              (let () (declare (not safe)) (_%__kont2372423725%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__match2375923760%_
                                                (lambda (_%__splice2371823719%_
                                                         _%$%target1950819640%_
                                                         _%$%tl1951019642%_
                                                         _%$%e1951719645%_
                                                         _%$%hd1951819648%_
                                                         _%$%tl1951919650%_
                                                         _%$%e1952019653%_
                                                         _%$%hd1952119656%_
                                                         _%$%tl1952219658%_
                                                         _%$%e1952319661%_
                                                         _%$%hd1952419664%_
                                                         _%$%tl1952519666%_)
                                                  (letrec ((_%$%loop1951119669%_
                                                            (lambda (_%$%hd1950919672%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%elems1951519674%_)
                      (if (gx#stx-pair? _%$%hd1950919672%_)
                          (let ((_%$%e1951219676%_
                                 (gx#syntax-e _%$%hd1950919672%_)))
                            (let ((_%$%lp-tl1951419681%_
                                   (##cdr _%$%e1951219676%_))
                                  (_%$%lp-hd1951319679%_
                                   (##car _%$%e1951219676%_)))
                              (let ((__tmp23826
                                     (cons _%$%lp-hd1951319679%_
                                           _%$%elems1951519674%_)))
                                (declare (not safe))
                                (_%$%loop1951119669%_
                                 _%$%lp-tl1951419681%_
                                 __tmp23826))))
                          (let ((_%$%elems1951619684%_
                                 (reverse _%$%elems1951519674%_)))
                            (declare (not safe))
                            (_%__kont2371623717%_
                             _%$%hd1952419664%_
                             _%$%elems1951619684%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop1951119669%_
                                                       _%$%target1950819640%_
                                                       '()))))))
                                          (if (gx#stx-pair/null?
                                               _%__stx2371423715%_)
                                              (if (fx>= (gx#stx-length
                                                         _%__stx2371423715%_)
                                                        '1)
                                                  (let ((_%__splice2371823719%_
                                                         (gx#syntax-split-splice->vector
                                                          _%__stx2371423715%_
                                                          '1)))
                                                    (let ((_%$%tl1951019642%_
                                                           (##vector-ref
                                                            _%__splice2371823719%_
                                                            '1))
                                                          (_%$%target1950819640%_
                                                           (##vector-ref
                                                            _%__splice2371823719%_
                                                            '0)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1951019642%_)
                                                          (let ((_%$%e1951719645%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1951019642%_)))
                    (let ((_%$%tl1951919650%_ (##cdr _%$%e1951719645%_))
                          (_%$%hd1951819648%_ (##car _%$%e1951719645%_)))
                      (if (gx#stx-pair? _%$%hd1951819648%_)
                          (let ((_%$%e1952019653%_
                                 (gx#syntax-e _%$%hd1951819648%_)))
                            (let ((_%$%tl1952219658%_
                                   (##cdr _%$%e1952019653%_))
                                  (_%$%hd1952119656%_
                                   (##car _%$%e1952019653%_)))
                              (if (gx#identifier? _%$%hd1952119656%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23827_
                                       _%$%hd1952119656%_)
                                      (if (gx#stx-pair? _%$%tl1952219658%_)
                                          (let ((_%$%e1952319661%_
                                                 (gx#syntax-e
                                                  _%$%tl1952219658%_)))
                                            (let ((_%$%tl1952519666%_
                                                   (##cdr _%$%e1952319661%_))
                                                  (_%$%hd1952419664%_
                                                   (##car _%$%e1952319661%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1952519666%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl1951919650%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%__match2375923760%_
                                                         _%__splice2371823719%_
                                                         _%$%target1950819640%_
                                                         _%$%tl1951019642%_
                                                         _%$%e1951719645%_
                                                         _%$%hd1951819648%_
                                                         _%$%tl1951919650%_
                                                         _%$%e1952019653%_
                                                         _%$%hd1952119656%_
                                                         _%$%tl1952219658%_
                                                         _%$%e1952319661%_
                                                         _%$%hd1952419664%_
                                                         _%$%tl1952519666%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%__kont2372423725%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont2372423725%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont2372423725%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%__match2378123782%_
                                         _%__splice2371823719%_
                                         _%$%target1950819640%_
                                         _%$%tl1951019642%_
                                         _%$%e1951719645%_
                                         _%$%hd1951819648%_
                                         _%$%tl1951919650%_
                                         _%$%e1952019653%_
                                         _%$%hd1952119656%_
                                         _%$%tl1952219658%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont2372423725%_)))))
                          (let ()
                            (declare (not safe))
                            (_%__kont2372423725%_)))))
                  (let () (declare (not safe)) (_%__kont2372423725%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont2372423725%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%__kont2372423725%_))))))
                                    (if (eq? 'qq-list _%$e19496%_)
                                        (cons (gx#datum->syntax '#f 'qq-list)
                                              _%$%g1947519484%_)
                                        (if (eq? 'qq-append _%$e19496%_)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   'qq-append)
                                                  _%$%g1947519484%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"quasiquote-expand-1 error"
                                             _%top19471%_
                                             _%x19472%_)))))))))))
          (declare (not safe))
          (_%$%g1947319715%_ _%x19472%_))))
    (define gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand
      (lambda (_%e19466%_)
        (let ((_g23828_
               (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                _%e19466%_)))
          (begin
            (let ((_g23829_
                   (if (##values? _g23828_) (##values-length _g23828_) 1)))
              (if (not (##fx= _g23829_ 2))
                  (error "Context expects 2 values" _g23829_)))
            (let ((_%top19468%_ (##values-ref _g23828_ 0))
                  (_%arg19469%_ (##values-ref _g23828_ 1)))
              (begin
                (if (eq? _%top19468%_ 'unquote-splicing)
                    (gx#raise-syntax-error '#f '",@ after `" _%e19466%_)
                    '#!void)
                (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                 _%top19468%_
                 _%arg19469%_)))))))))
