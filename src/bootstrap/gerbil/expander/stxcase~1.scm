(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gx[1]#_g254045_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254046_|
    (##structure
     gx#syntax-quote::t
     'expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254047_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254048_|
    (##structure
     gx#syntax-quote::t
     'make-syntax-pattern
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254049_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254050_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254051_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-depth
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254052_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-e
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254053_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254054_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-depth-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254055_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-e-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254056_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254057_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-depth
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254058_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-e
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254059_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254060_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-depth-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g254061_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-e-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gx[:0:]#syntax-pattern|
      (let ((__obj253892
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj253892
         'gx#syntax-pattern::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj253892 'syntax-pattern '3 '#f '#f)
        (##unchecked-structure-set! __obj253892 |gx[1]#_g254045_| '5 '#f '#f)
        (##unchecked-structure-set! __obj253892 '(id depth) '7 '#f '#f)
        (##unchecked-structure-set! __obj253892 '(e id depth) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj253892
         (cons |gx[1]#_g254046_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj253892 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj253892 '#f '11 '#f '#f)
        (##unchecked-structure-set! __obj253892 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj253892 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj253892 |gx[1]#_g254047_| '4 '#f '#f)
        (##unchecked-structure-set! __obj253892 |gx[1]#_g254048_| '15 '#f '#f)
        (##unchecked-structure-set! __obj253892 |gx[1]#_g254049_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj253892
         (cons (cons 'id |gx[1]#_g254050_|)
               (cons (cons 'depth |gx[1]#_g254051_|)
                     (cons (cons 'e |gx[1]#_g254052_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj253892
         (cons (cons 'id |gx[1]#_g254053_|)
               (cons (cons 'depth |gx[1]#_g254054_|)
                     (cons (cons 'e |gx[1]#_g254055_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj253892
         (cons (cons 'id |gx[1]#_g254056_|)
               (cons (cons 'depth |gx[1]#_g254057_|)
                     (cons (cons 'e |gx[1]#_g254058_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj253892
         (cons (cons 'id |gx[1]#_g254059_|)
               (cons (cons 'depth |gx[1]#_g254060_|)
                     (cons (cons 'e |gx[1]#_g254061_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set! __obj253892 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj253892 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj253892 '() '22 '#f '#f)
        __obj253892))
    (define |gx[:0:]#syntax-split-splice*|
      (lambda (_%$stx252331%_)
        (let* ((_%$%g252335252357%_
                (lambda (_%$%g252336252353%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g252336252353%_))))
               (_%$%g252334252427%_
                (lambda (_%$%g252336252361%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g252336252361%_))
                      (let ((_%$%e252340252364%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g252336252361%_))))
                        (let ((_%$%hd252341252368%_
                               (##car _%$%e252340252364%_))
                              (_%$%tl252342252371%_
                               (##cdr _%$%e252340252364%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl252342252371%_))
                              (let ((_%$%e252343252374%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl252342252371%_))))
                                (let ((_%$%hd252344252378%_
                                       (##car _%$%e252343252374%_))
                                      (_%$%tl252345252381%_
                                       (##cdr _%$%e252343252374%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl252345252381%_))
                                      (let ((_%$%e252346252384%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl252345252381%_))))
                                        (let ((_%$%hd252347252388%_
                                               (##car _%$%e252346252384%_))
                                              (_%$%tl252348252391%_
                                               (##cdr _%$%e252346252384%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl252348252391%_))
                                              (let ((_%$%e252349252394%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl252348252391%_))))
                                                (let ((_%$%hd252350252398%_
                                                       (##car _%$%e252349252394%_))
                                                      (_%$%tl252351252401%_
                                                       (##cdr _%$%e252349252394%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl252351252401%_))
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'let))
                                                            (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'lp))
                          (cons (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'rest))
                                            (cons _%$%hd252344252378%_ '()))
                                      (cons (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     'r))
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f '@list))
                      '())
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '()))
                                (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'if))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'stx-pair?))
                                                        (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'rest))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'match))
                      (cons (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0 '#f 'syntax-e))
                                  (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0 '#f 'rest))
                                        '()))
                            (cons (cons (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 '@list))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'hd))
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'rest))))
                                        (cons (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'lp))
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'rest))
                                                          (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'cons))
                              (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'hd))
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'r))
                                          '())))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  '())))
                (cons (cons (let ()
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'let))
                            (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0 '#f 'lp))
                                  (cons (cons (cons _%$%hd252347252388%_
                                                    (cons _%$%hd252347252388%_
                                                          '()))
                                              (cons (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'l))
                                                          (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'r))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'r))
                        (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'rest))
                              '()))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'cond))
                                                    (cons (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'null?))
                              (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'l))
                                    '()))
                        (cons (cons _%$%hd252350252398%_
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'l))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0 '#f 'r))
                                                '())))
                              '()))
                  (cons (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'fxpositive?))
                                    (cons _%$%hd252347252388%_ '()))
                              (cons (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'lp))
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'fx1-))
                                                      (cons _%$%hd252347252388%_
                                                            '()))
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'cdr))
                                                            (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'l))
                          '()))
              (cons (cons (let ()
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'cons))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'car))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'l))
                                            '()))
                                (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'r))
                                      '())))
                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'else))
                                    (cons (cons _%$%hd252350252398%_
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'reverse!))
                                                            (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'l))
                          '()))
              (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'r))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))))
                      '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              (let ()
                (declare (not safe))
                (_%$%g252335252357%_ _%$%g252336252361%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g252335252357%_
                                                 _%$%g252336252361%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g252335252357%_
                                         _%$%g252336252361%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g252335252357%_ _%$%g252336252361%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g252335252357%_ _%$%g252336252361%_))))))
          (declare (not safe))
          (_%$%g252334252427%_ _%$stx252331%_))))))
