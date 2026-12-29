(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/more-sugar[1]#_g51899_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51913_|
    (##structure
     gx#syntax-quote::t
     'finally
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51915_|
    (##structure
     gx#syntax-quote::t
     'catch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51918_|
    (##structure
     gx#syntax-quote::t
     'catch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51920_|
    (##structure
     gx#syntax-quote::t
     'finally
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51954_|
    (##structure
     gx#syntax-quote::t
     'unquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51955_|
    (##structure
     gx#syntax-quote::t
     'quasiquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51956_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/more-sugar[1]#setq-macro::t|
      (make-class-type
       '|gerbil/core/more-sugar[1]#setq-macro::t|
       'setq-macro
       (list gerbil/core/macro-object#macro-object::t)
       '()
       '()
       '#f))
    (define |gerbil/core/more-sugar[1]#setq-macro?|
      (make-class-predicate |gerbil/core/more-sugar[1]#setq-macro::t|))
    (define |gerbil/core/more-sugar[1]#make-setq-macro|
      (lambda _%$args46045%_
        (apply make-instance
               |gerbil/core/more-sugar[1]#setq-macro::t|
               _%$args46045%_)))
    (define |gerbil/core/more-sugar[1]#setq-macro-macro|
      (make-class-slot-accessor
       |gerbil/core/more-sugar[1]#setq-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#setq-macro-macro-set!|
      (make-class-slot-mutator
       |gerbil/core/more-sugar[1]#setq-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#&setq-macro-macro|
      (make-class-slot-unchecked-accessor
       |gerbil/core/more-sugar[1]#setq-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#&setq-macro-macro-set!|
      (make-class-slot-unchecked-mutator
       |gerbil/core/more-sugar[1]#setq-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#setf-macro::t|
      (make-class-type
       '|gerbil/core/more-sugar[1]#setf-macro::t|
       'setf-macro
       (list gerbil/core/macro-object#macro-object::t)
       '()
       '()
       '#f))
    (define |gerbil/core/more-sugar[1]#setf-macro?|
      (make-class-predicate |gerbil/core/more-sugar[1]#setf-macro::t|))
    (define |gerbil/core/more-sugar[1]#make-setf-macro|
      (lambda _%$args46041%_
        (apply make-instance
               |gerbil/core/more-sugar[1]#setf-macro::t|
               _%$args46041%_)))
    (define |gerbil/core/more-sugar[1]#setf-macro-macro|
      (make-class-slot-accessor
       |gerbil/core/more-sugar[1]#setf-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#setf-macro-macro-set!|
      (make-class-slot-mutator
       |gerbil/core/more-sugar[1]#setf-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#&setf-macro-macro|
      (make-class-slot-unchecked-accessor
       |gerbil/core/more-sugar[1]#setf-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#&setf-macro-macro-set!|
      (make-class-slot-unchecked-mutator
       |gerbil/core/more-sugar[1]#setf-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#syntax-local-setf-macro?|
      (lambda (_%stx46038%_)
        (if (gx#identifier? _%stx46038%_)
            (let ((__tmp51816 (gx#syntax-local-value _%stx46038%_ false)))
              (declare (not safe))
              (class-instance?
               |gerbil/core/more-sugar[1]#setf-macro::t|
               __tmp51816))
            '#f)))
    (define |gerbil/core/more-sugar[1]#syntax-local-setq-macro?|
      (lambda (_%stx46035%_)
        (if (gx#identifier? _%stx46035%_)
            (let ((__tmp51817 (gx#syntax-local-value _%stx46035%_ false)))
              (declare (not safe))
              (class-instance?
               |gerbil/core/more-sugar[1]#setq-macro::t|
               __tmp51817))
            '#f)))
    (define |gerbil/core/more-sugar[1]#expand-set!|
      (lambda (_%stx45662%_)
        (let* ((_%__stx5120951211%_ _%stx45662%_)
               (_%$%g4566845731%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx5120951211%_))))
          (let ((_%__kont5121251213%_
                 (lambda (_%$%g4567046012%_ _%$%g4567146014%_)
                   (gx#core-apply-expander
                    (gx#syntax-local-e _%$%g4567146014%_)
                    _%stx45662%_)))
                (_%__kont5121451215%_
                 (lambda (_%$%g4568445901%_
                          _%$%g4568545903%_
                          _%$%g4568645904%_)
                   (let* ((_%$%g4592645934%_
                           (lambda (_%$%g4592745930%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g4592745930%_)))
                          (_%$%g4592545961%_
                           (lambda (_%$%g4592745938%_)
                             (cons _%$%g4592745938%_
                                   (foldr (lambda (_%$%g4595245955%_
                                                   _%$%g4595345958%_)
                                            (cons _%$%g4595245955%_
                                                  _%$%g4595345958%_))
                                          (cons _%$%g4568445901%_ '())
                                          _%$%g4568545903%_))))
                          (__tmp51818
                           (gx#stx-identifier
                            _%$%g4568645904%_
                            _%$%g4568645904%_
                            '"-set!")))
                     (declare (not safe))
                     (_%$%g4592545961%_ __tmp51818))))
                (_%__kont5121851219%_
                 (lambda (_%$%g4570845813%_)
                   (gx#core-apply-expander
                    (gx#syntax-local-e _%$%g4570845813%_)
                    _%stx45662%_)))
                (_%__kont5122051221%_
                 (lambda (_%$%g4571545768%_ _%$%g4571645770%_)
                   (cons (gx#datum->syntax '#f '%#set!)
                         (cons _%$%g4571645770%_
                               (cons _%$%g4571545768%_ '()))))))
            (let* ((_%__match5130651307%_
                    (lambda (_%$%e4571745738%_
                             _%$%hd4571845742%_
                             _%$%tl4571945745%_
                             _%$%e4572045748%_
                             _%$%hd4572145752%_
                             _%$%tl4572245755%_
                             _%$%e4572345758%_
                             _%$%hd4572445762%_
                             _%$%tl4572545765%_)
                      (let ((_%$%g4571545768%_ _%$%hd4572445762%_)
                            (_%$%g4571645770%_ _%$%hd4572145752%_))
                        (if (gx#identifier? _%$%g4571645770%_)
                            (_%__kont5122051221%_
                             _%$%g4571545768%_
                             _%$%g4571645770%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g4566845731%_))))))
                   (_%__match5129851299%_
                    (lambda (_%$%e4571745738%_
                             _%$%hd4571845742%_
                             _%$%tl4571945745%_
                             _%$%e4572045748%_
                             _%$%hd4572145752%_
                             _%$%tl4572245755%_)
                      (if (gx#stx-pair? _%$%tl4572245755%_)
                          (let ((_%$%e4572345758%_
                                 (gx#syntax-e _%$%tl4572245755%_)))
                            (let ((_%$%tl4572545765%_
                                   (##cdr _%$%e4572345758%_))
                                  (_%$%hd4572445762%_
                                   (##car _%$%e4572345758%_)))
                              (if (gx#stx-null? _%$%tl4572545765%_)
                                  (_%__match5130651307%_
                                   _%$%e4571745738%_
                                   _%$%hd4571845742%_
                                   _%$%tl4571945745%_
                                   _%$%e4572045748%_
                                   _%$%hd4572145752%_
                                   _%$%tl4572245755%_
                                   _%$%e4572345758%_
                                   _%$%hd4572445762%_
                                   _%$%tl4572545765%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4566845731%_)))))
                          (let () (declare (not safe)) (_%$%g4566845731%_)))))
                   (_%__match5128651287%_
                    (lambda (_%$%e4570945793%_
                             _%$%hd4571045797%_
                             _%$%tl4571145800%_
                             _%$%e4571245803%_
                             _%$%hd4571345807%_
                             _%$%tl4571445810%_)
                      (let ((_%$%g4570845813%_ _%$%hd4571345807%_))
                        (if (|gerbil/core/more-sugar[1]#syntax-local-setq-macro?|
                             _%$%g4570845813%_)
                            (_%__kont5121851219%_ _%$%g4570845813%_)
                            (_%__match5129851299%_
                             _%$%e4570945793%_
                             _%$%hd4571045797%_
                             _%$%tl4571145800%_
                             _%$%e4571245803%_
                             _%$%hd4571345807%_
                             _%$%tl4571445810%_)))))
                   (_%__match5127451275%_
                    (lambda (_%$%e4568745833%_
                             _%$%hd4568845837%_
                             _%$%tl4568945840%_
                             _%$%e4569045843%_
                             _%$%hd4569145847%_
                             _%$%tl4569245850%_
                             _%$%e4569345853%_
                             _%$%hd4569445857%_
                             _%$%tl4569545860%_
                             _%__splice5121651217%_
                             _%$%target4569645863%_
                             _%$%tl4569845866%_)
                      (letrec ((_%$%loop4569945869%_
                                (lambda (_%$%hd4569745873%_
                                         _%$%arg4570345876%_)
                                  (if (gx#stx-pair? _%$%hd4569745873%_)
                                      (let ((_%$%e4570045878%_
                                             (gx#syntax-e _%$%hd4569745873%_)))
                                        (let ((_%$%lp-tl4570245885%_
                                               (##cdr _%$%e4570045878%_))
                                              (_%$%lp-hd4570145882%_
                                               (##car _%$%e4570045878%_)))
                                          (let ((__tmp51819
                                                 (cons _%$%lp-hd4570145882%_
                                                       _%$%arg4570345876%_)))
                                            (declare (not safe))
                                            (_%$%loop4569945869%_
                                             _%$%lp-tl4570245885%_
                                             __tmp51819))))
                                      (let ((_%$%arg4570445888%_
                                             (reverse _%$%arg4570345876%_)))
                                        (if (gx#stx-pair? _%$%tl4569245850%_)
                                            (let ((_%$%e4570545891%_
                                                   (gx#syntax-e
                                                    _%$%tl4569245850%_)))
                                              (let ((_%$%tl4570745898%_
                                                     (##cdr _%$%e4570545891%_))
                                                    (_%$%hd4570645895%_
                                                     (##car _%$%e4570545891%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl4570745898%_)
                                                    (let ((_%$%g4568445901%_
                                                           _%$%hd4570645895%_)
                                                          (_%$%g4568545903%_
                                                           _%$%arg4570445888%_)
                                                          (_%$%g4568645904%_
                                                           _%$%hd4569445857%_))
                                                      (if (gx#identifier?
                                                           _%$%g4568645904%_)
                                                          (_%__kont5121451215%_
                                                           _%$%g4568445901%_
                                                           _%$%g4568545903%_
                                                           _%$%g4568645904%_)
                                                          (_%__match5128651287%_
                                                           _%$%e4568745833%_
                                                           _%$%hd4568845837%_
                                                           _%$%tl4568945840%_
                                                           _%$%e4569045843%_
                                                           _%$%hd4569145847%_
                                                           _%$%tl4569245850%_)))
                                                    (_%__match5128651287%_
                                                     _%$%e4568745833%_
                                                     _%$%hd4568845837%_
                                                     _%$%tl4568945840%_
                                                     _%$%e4569045843%_
                                                     _%$%hd4569145847%_
                                                     _%$%tl4569245850%_))))
                                            (_%__match5128651287%_
                                             _%$%e4568745833%_
                                             _%$%hd4568845837%_
                                             _%$%tl4568945840%_
                                             _%$%e4569045843%_
                                             _%$%hd4569145847%_
                                             _%$%tl4569245850%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4569945869%_ _%$%target4569645863%_ '())))))
                   (_%__match5126651267%_
                    (lambda (_%$%e4568745833%_
                             _%$%hd4568845837%_
                             _%$%tl4568945840%_
                             _%$%e4569045843%_
                             _%$%hd4569145847%_
                             _%$%tl4569245850%_
                             _%$%e4569345853%_
                             _%$%hd4569445857%_
                             _%$%tl4569545860%_)
                      (if (gx#stx-pair/null? _%$%tl4569545860%_)
                          (let ((_%__splice5121651217%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl4569545860%_
                                  '0)))
                            (let ((_%$%tl4569845866%_
                                   (##vector-ref _%__splice5121651217%_ '1))
                                  (_%$%target4569645863%_
                                   (##vector-ref _%__splice5121651217%_ '0)))
                              (if (gx#stx-null? _%$%tl4569845866%_)
                                  (_%__match5127451275%_
                                   _%$%e4568745833%_
                                   _%$%hd4568845837%_
                                   _%$%tl4568945840%_
                                   _%$%e4569045843%_
                                   _%$%hd4569145847%_
                                   _%$%tl4569245850%_
                                   _%$%e4569345853%_
                                   _%$%hd4569445857%_
                                   _%$%tl4569545860%_
                                   _%__splice5121651217%_
                                   _%$%target4569645863%_
                                   _%$%tl4569845866%_)
                                  (_%__match5128651287%_
                                   _%$%e4568745833%_
                                   _%$%hd4568845837%_
                                   _%$%tl4568945840%_
                                   _%$%e4569045843%_
                                   _%$%hd4569145847%_
                                   _%$%tl4569245850%_))))
                          (_%__match5128651287%_
                           _%$%e4568745833%_
                           _%$%hd4568845837%_
                           _%$%tl4568945840%_
                           _%$%e4569045843%_
                           _%$%hd4569145847%_
                           _%$%tl4569245850%_))))
                   (_%__match5124851249%_
                    (lambda (_%$%e4567245972%_
                             _%$%hd4567345976%_
                             _%$%tl4567445979%_
                             _%$%e4567545982%_
                             _%$%hd4567645986%_
                             _%$%tl4567745989%_
                             _%$%e4567845992%_
                             _%$%hd4567945996%_
                             _%$%tl4568045999%_
                             _%$%e4568146002%_
                             _%$%hd4568246006%_
                             _%$%tl4568346009%_)
                      (let ((_%$%g4567046012%_ _%$%hd4568246006%_)
                            (_%$%g4567146014%_ _%$%hd4567945996%_))
                        (if (|gerbil/core/more-sugar[1]#syntax-local-setf-macro?|
                             _%$%g4567146014%_)
                            (_%__kont5121251213%_
                             _%$%g4567046012%_
                             _%$%g4567146014%_)
                            (_%__match5126651267%_
                             _%$%e4567245972%_
                             _%$%hd4567345976%_
                             _%$%tl4567445979%_
                             _%$%e4567545982%_
                             _%$%hd4567645986%_
                             _%$%tl4567745989%_
                             _%$%e4567845992%_
                             _%$%hd4567945996%_
                             _%$%tl4568045999%_))))))
              (if (gx#stx-pair? _%__stx5120951211%_)
                  (let ((_%$%e4567245972%_ (gx#syntax-e _%__stx5120951211%_)))
                    (let ((_%$%tl4567445979%_ (##cdr _%$%e4567245972%_))
                          (_%$%hd4567345976%_ (##car _%$%e4567245972%_)))
                      (if (gx#stx-pair? _%$%tl4567445979%_)
                          (let ((_%$%e4567545982%_
                                 (gx#syntax-e _%$%tl4567445979%_)))
                            (let ((_%$%tl4567745989%_
                                   (##cdr _%$%e4567545982%_))
                                  (_%$%hd4567645986%_
                                   (##car _%$%e4567545982%_)))
                              (if (gx#stx-pair? _%$%hd4567645986%_)
                                  (let ((_%$%e4567845992%_
                                         (gx#syntax-e _%$%hd4567645986%_)))
                                    (let ((_%$%tl4568045999%_
                                           (##cdr _%$%e4567845992%_))
                                          (_%$%hd4567945996%_
                                           (##car _%$%e4567845992%_)))
                                      (if (gx#stx-pair? _%$%tl4567745989%_)
                                          (let ((_%$%e4568146002%_
                                                 (gx#syntax-e
                                                  _%$%tl4567745989%_)))
                                            (let ((_%$%tl4568346009%_
                                                   (##cdr _%$%e4568146002%_))
                                                  (_%$%hd4568246006%_
                                                   (##car _%$%e4568146002%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl4568346009%_)
                                                  (_%__match5124851249%_
                                                   _%$%e4567245972%_
                                                   _%$%hd4567345976%_
                                                   _%$%tl4567445979%_
                                                   _%$%e4567545982%_
                                                   _%$%hd4567645986%_
                                                   _%$%tl4567745989%_
                                                   _%$%e4567845992%_
                                                   _%$%hd4567945996%_
                                                   _%$%tl4568045999%_
                                                   _%$%e4568146002%_
                                                   _%$%hd4568246006%_
                                                   _%$%tl4568346009%_)
                                                  (_%__match5126651267%_
                                                   _%$%e4567245972%_
                                                   _%$%hd4567345976%_
                                                   _%$%tl4567445979%_
                                                   _%$%e4567545982%_
                                                   _%$%hd4567645986%_
                                                   _%$%tl4567745989%_
                                                   _%$%e4567845992%_
                                                   _%$%hd4567945996%_
                                                   _%$%tl4568045999%_))))
                                          (_%__match5126651267%_
                                           _%$%e4567245972%_
                                           _%$%hd4567345976%_
                                           _%$%tl4567445979%_
                                           _%$%e4567545982%_
                                           _%$%hd4567645986%_
                                           _%$%tl4567745989%_
                                           _%$%e4567845992%_
                                           _%$%hd4567945996%_
                                           _%$%tl4568045999%_))))
                                  (_%__match5128651287%_
                                   _%$%e4567245972%_
                                   _%$%hd4567345976%_
                                   _%$%tl4567445979%_
                                   _%$%e4567545982%_
                                   _%$%hd4567645986%_
                                   _%$%tl4567745989%_))))
                          (let () (declare (not safe)) (_%$%g4566845731%_)))))
                  (let () (declare (not safe)) (_%$%g4566845731%_))))))))
    (define |gerbil/core/more-sugar[1]#stx-re-source|
      (lambda (_%stx45658%_ _%src45660%_)
        (if (gx#identifier? _%stx45658%_)
            _%stx45658%_
            (gx#stx-wrap-source
             (gx#syntax-e _%stx45658%_)
             (gx#stx-source _%src45660%_)))))
    (define |gerbil/core/more-sugar[1]#stx-substitute__%|
      (lambda (_%subs45615%_ _%stx45617%_ _%id=?45618%_)
        (let _%recur45620%_ ((_%stx45623%_ _%stx45617%_))
          (if (gx#identifier? _%stx45623%_)
              (let ((_%$e45628%_
                     (assoc _%stx45623%_ _%subs45615%_ _%id=?45618%_)))
                (if _%$e45628%_ (##cdr _%$e45628%_) _%stx45623%_))
              (if (gx#stx-pair? _%stx45623%_)
                  (|gerbil/core/more-sugar[1]#stx-re-source|
                   (cons (let ((__tmp51820 (gx#stx-car _%stx45623%_)))
                           (declare (not safe))
                           (_%recur45620%_ __tmp51820))
                         (let ((__tmp51821 (gx#stx-cdr _%stx45623%_)))
                           (declare (not safe))
                           (_%recur45620%_ __tmp51821)))
                   _%stx45623%_)
                  (if (gx#stx-vector? _%stx45623%_)
                      (|gerbil/core/more-sugar[1]#stx-re-source|
                       (vector-map _%recur45620%_ (gx#syntax-e _%stx45623%_))
                       _%stx45623%_)
                      (if (gx#stx-box? _%stx45623%_)
                          (|gerbil/core/more-sugar[1]#stx-re-source|
                           (box (let ((__tmp51822
                                       (unbox (gx#syntax-e _%stx45623%_))))
                                  (declare (not safe))
                                  (_%recur45620%_ __tmp51822)))
                           _%stx45623%_)
                          _%stx45623%_)))))))
    (define |gerbil/core/more-sugar[1]#stx-substitute__0|
      (lambda (_%subs45646%_ _%stx45648%_)
        (let ((_%id=?45650%_ gx#bound-identifier=?))
          (|gerbil/core/more-sugar[1]#stx-substitute__%|
           _%subs45646%_
           _%stx45648%_
           _%id=?45650%_))))
    (define |gerbil/core/more-sugar[1]#stx-substitute|
      (lambda (_g51823_ _g51824_ #!optional (_g51825_ '#!missing-argument))
        (cond ((##eq? _g51825_ '#!missing-argument)
               (|gerbil/core/more-sugar[1]#stx-substitute__0|
                _g51823_
                _g51824_))
              (else
               (|gerbil/core/more-sugar[1]#stx-substitute__%|
                _g51823_
                _g51824_
                _g51825_)))))
    (define |gerbil/core/more-sugar[:0:]#set!|
      (lambda (_%stx46052%_)
        (|gerbil/core/more-sugar[1]#expand-set!| _%stx46052%_)))
    (define |gerbil/core/more-sugar[:0:]#values-set!|
      (lambda (_%stx46055%_)
        (let* ((_%$%g4605846082%_
                (lambda (_%$%g4605946078%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4605946078%_)))
               (_%$%g4605746256%_
                (lambda (_%$%g4605946086%_)
                  (if (gx#stx-pair? _%$%g4605946086%_)
                      (let ((_%$%e4606246089%_
                             (gx#syntax-e _%$%g4605946086%_)))
                        (let ((_%$%hd4606346093%_ (##car _%$%e4606246089%_))
                              (_%$%tl4606446096%_ (##cdr _%$%e4606246089%_)))
                          (if (gx#stx-pair/null? _%$%tl4606446096%_)
                              (if (fx>= (gx#stx-length _%$%tl4606446096%_) '1)
                                  (let ((_g51826_
                                         (gx#syntax-split-splice
                                          _%$%tl4606446096%_
                                          '1)))
                                    (begin
                                      (let ((_g51827_
                                             (if (##values? _g51826_)
                                                 (##values-length _g51826_)
                                                 1)))
                                        (if (not (##fx= _g51827_ 2))
                                            (error "Context expects 2 values"
                                                   _g51827_)))
                                      (let ((_%$%target4606546099%_
                                             (##values-ref _g51826_ 0))
                                            (_%$%tl4606746102%_
                                             (##values-ref _g51826_ 1)))
                                        (if (gx#stx-pair? _%$%tl4606746102%_)
                                            (let ((_%$%e4607446105%_
                                                   (gx#syntax-e
                                                    _%$%tl4606746102%_)))
                                              (let ((_%$%hd4607546109%_
                                                     (##car _%$%e4607446105%_))
                                                    (_%$%tl4607646112%_
                                                     (##cdr _%$%e4607446105%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl4607646112%_)
                                                    (letrec ((_%$%loop4606846115%_
                                                              (lambda (_%$%hd4606646119%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%tgt4607246122%_)
                        (if (gx#stx-pair? _%$%hd4606646119%_)
                            (let ((_%$%e4606946124%_
                                   (gx#syntax-e _%$%hd4606646119%_)))
                              (let ((_%$%lp-hd4607046128%_
                                     (##car _%$%e4606946124%_))
                                    (_%$%lp-tl4607146131%_
                                     (##cdr _%$%e4606946124%_)))
                                (let ((__tmp51828
                                       (cons _%$%lp-hd4607046128%_
                                             _%$%tgt4607246122%_)))
                                  (declare (not safe))
                                  (_%$%loop4606846115%_
                                   _%$%lp-tl4607146131%_
                                   __tmp51828))))
                            (let* ((_%$%tgt4607346134%_
                                    (reverse _%$%tgt4607246122%_))
                                   (_%$%g4615746174%_
                                    (lambda (_%$%g4615846170%_)
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g4615846170%_)))
                                   (_%$%g4615646244%_
                                    (lambda (_%$%g4615846178%_)
                                      (if (gx#stx-pair/null? _%$%g4615846178%_)
                                          (let ((_g51829_
                                                 (gx#syntax-split-splice
                                                  _%$%g4615846178%_
                                                  '0)))
                                            (begin
                                              (let ((_g51830_
                                                     (if (##values? _g51829_)
                                                         (##values-length
                                                          _g51829_)
                                                         1)))
                                                (if (not (##fx= _g51830_ 2))
                                                    (error "Context expects 2 values"
                                                           _g51830_)))
                                              (let ((_%$%target4616046181%_
                                                     (##values-ref _g51829_ 0))
                                                    (_%$%tl4616246184%_
                                                     (##values-ref
                                                      _g51829_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl4616246184%_)
                                                    (letrec ((_%$%loop4616346187%_
                                                              (lambda (_%$%hd4616146191%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%$e4616746194%_)
                        (if (gx#stx-pair? _%$%hd4616146191%_)
                            (let ((_%$%e4616446196%_
                                   (gx#syntax-e _%$%hd4616146191%_)))
                              (let ((_%$%lp-hd4616546200%_
                                     (##car _%$%e4616446196%_))
                                    (_%$%lp-tl4616646203%_
                                     (##cdr _%$%e4616446196%_)))
                                (let ((__tmp51831
                                       (cons _%$%lp-hd4616546200%_
                                             _%$%$e4616746194%_)))
                                  (declare (not safe))
                                  (_%$%loop4616346187%_
                                   _%$%lp-tl4616646203%_
                                   __tmp51831))))
                            (let ((_%$%$e4616846206%_
                                   (reverse _%$%$e4616746194%_)))
                              (cons (gx#datum->syntax '#f 'let-values)
                                    (cons (cons (cons (foldr (lambda (_%$%g4622446230%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g4622546233%_)
                       (cons _%$%g4622446230%_ _%$%g4622546233%_))
                     '()
                     _%$%$e4616846206%_)
              (cons _%$%hd4607546109%_ '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())
                                          (begin
                                            (gx#syntax-check-splice-targets
                                             _%$%$e4616846206%_
                                             _%$%tgt4607346134%_)
                                            (foldr (lambda (_%$%g4622646236%_
                                                            _%$%g4622746239%_
                                                            _%$%g4622846241%_)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'set!)
                         (cons _%$%g4622746239%_ (cons _%$%g4622646236%_ '())))
                   _%$%g4622846241%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()
                                                   _%$%$e4616846206%_
                                                   _%$%tgt4607346134%_)))))))))
              (let ()
                (declare (not safe))
                (_%$%loop4616346187%_ _%$%target4616046181%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4615746174%_
                                                       _%$%g4615846178%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4615746174%_
                                             _%$%g4615846178%_)))))
                                   (__tmp51832
                                    (gx#gentemps
                                     (foldr (lambda (_%$%g4624746250%_
                                                     _%$%g4624846253%_)
                                              (cons _%$%g4624746250%_
                                                    _%$%g4624846253%_))
                                            '()
                                            _%$%tgt4607346134%_))))
                              (declare (not safe))
                              (_%$%g4615646244%_ __tmp51832))))))
              (let ()
                (declare (not safe))
                (_%$%loop4606846115%_ _%$%target4606546099%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4605846082%_
                                                       _%$%g4605946086%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g4605846082%_
                                               _%$%g4605946086%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4605846082%_ _%$%g4605946086%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%g4605846082%_ _%$%g4605946086%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4605846082%_ _%$%g4605946086%_))))))
          (declare (not safe))
          (_%$%g4605746256%_ _%stx46055%_))))
    (define |gerbil/core/more-sugar[:0:]#parameterize|
      (lambda (_%$stx46262%_)
        (let* ((_%__stx5130951311%_ _%$stx46262%_)
               (_%$%g4626846356%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx5130951311%_))))
          (let ((_%__kont5131251313%_
                 (lambda (_%$%g4627046696%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons '()
                               (foldr (lambda (_%$%g4671246715%_
                                               _%$%g4671346718%_)
                                        (cons _%$%g4671246715%_
                                              _%$%g4671346718%_))
                                      '()
                                      _%$%g4627046696%_)))))
                (_%__kont5131651317%_
                 (lambda (_%$%g4628646606%_
                          _%$%g4628746608%_
                          _%$%g4628846609%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters)
                         (cons (cons (gx#datum->syntax '#f 'lambda)
                                     (cons '()
                                           (foldr (lambda (_%$%g4663246635%_
                                                           _%$%g4663346638%_)
                                                    (cons _%$%g4663246635%_
                                                          _%$%g4663346638%_))
                                                  '()
                                                  _%$%g4628646606%_)))
                               (cons _%$%g4628846609%_
                                     (cons _%$%g4628746608%_ '()))))))
                (_%__kont5132051321%_
                 (lambda (_%$%g4631346469%_
                          _%$%g4631446471%_
                          _%$%g4631546472%_
                          _%$%g4631646473%_
                          _%$%g4631746474%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters)
                         (cons (cons (gx#datum->syntax '#f 'lambda)
                                     (cons '()
                                           (cons (cons _%$%g4631746474%_
                                                       (cons (foldr (lambda (_%$%g4650446509%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g4650546512%_)
                              (cons _%$%g4650446509%_ _%$%g4650546512%_))
                            '()
                            _%$%g4631446471%_)
                     (foldr (lambda (_%$%g4650646515%_ _%$%g4650746518%_)
                              (cons _%$%g4650646515%_ _%$%g4650746518%_))
                            '()
                            _%$%g4631346469%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (cons _%$%g4631646473%_
                                     (cons _%$%g4631546472%_ '())))))))
            (let* ((_%__match5143051431%_
                    (lambda (_%$%e4631846363%_
                             _%$%hd4631946367%_
                             _%$%tl4632046370%_
                             _%$%e4632146373%_
                             _%$%hd4632246377%_
                             _%$%tl4632346380%_
                             _%$%e4632446383%_
                             _%$%hd4632546387%_
                             _%$%tl4632646390%_
                             _%$%e4632746393%_
                             _%$%hd4632846397%_
                             _%$%tl4632946400%_
                             _%$%e4633046403%_
                             _%$%hd4633146407%_
                             _%$%tl4633246410%_
                             _%__splice5132251323%_
                             _%$%target4633346413%_
                             _%$%tl4633546416%_)
                      (letrec ((_%$%loop4633646419%_
                                (lambda (_%$%hd4633446423%_
                                         _%$%rest4634046426%_)
                                  (if (gx#stx-pair? _%$%hd4633446423%_)
                                      (let ((_%$%e4633746428%_
                                             (gx#syntax-e _%$%hd4633446423%_)))
                                        (let ((_%$%lp-tl4633946435%_
                                               (##cdr _%$%e4633746428%_))
                                              (_%$%lp-hd4633846432%_
                                               (##car _%$%e4633746428%_)))
                                          (let ((__tmp51833
                                                 (cons _%$%lp-hd4633846432%_
                                                       _%$%rest4634046426%_)))
                                            (declare (not safe))
                                            (_%$%loop4633646419%_
                                             _%$%lp-tl4633946435%_
                                             __tmp51833))))
                                      (let ((_%$%rest4634146438%_
                                             (reverse _%$%rest4634046426%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl4632346380%_)
                                            (let ((_%__splice5132451325%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl4632346380%_
                                                    '0)))
                                              (let ((_%$%tl4634446444%_
                                                     (##vector-ref
                                                      _%__splice5132451325%_
                                                      '1))
                                                    (_%$%target4634246441%_
                                                     (##vector-ref
                                                      _%__splice5132451325%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl4634446444%_)
                                                    (letrec ((_%$%loop4634546447%_
                                                              (lambda (_%$%hd4634346451%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body4634946454%_)
                        (if (gx#stx-pair? _%$%hd4634346451%_)
                            (let ((_%$%e4634646456%_
                                   (gx#syntax-e _%$%hd4634346451%_)))
                              (let ((_%$%lp-tl4634846463%_
                                     (##cdr _%$%e4634646456%_))
                                    (_%$%lp-hd4634746460%_
                                     (##car _%$%e4634646456%_)))
                                (let ((__tmp51834
                                       (cons _%$%lp-hd4634746460%_
                                             _%$%body4634946454%_)))
                                  (declare (not safe))
                                  (_%$%loop4634546447%_
                                   _%$%lp-tl4634846463%_
                                   __tmp51834))))
                            (let ((_%$%body4635046466%_
                                   (reverse _%$%body4634946454%_)))
                              (_%__kont5132051321%_
                               _%$%body4635046466%_
                               _%$%rest4634146438%_
                               _%$%hd4633146407%_
                               _%$%hd4632846397%_
                               _%$%hd4631946367%_))))))
              (let ()
                (declare (not safe))
                (_%$%loop4634546447%_ _%$%target4634246441%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4626846356%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g4626846356%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4633646419%_ _%$%target4633346413%_ '())))))
                   (_%__match5142251423%_
                    (lambda (_%$%e4631846363%_
                             _%$%hd4631946367%_
                             _%$%tl4632046370%_
                             _%$%e4632146373%_
                             _%$%hd4632246377%_
                             _%$%tl4632346380%_
                             _%$%e4632446383%_
                             _%$%hd4632546387%_
                             _%$%tl4632646390%_
                             _%$%e4632746393%_
                             _%$%hd4632846397%_
                             _%$%tl4632946400%_
                             _%$%e4633046403%_
                             _%$%hd4633146407%_
                             _%$%tl4633246410%_)
                      (if (gx#stx-pair/null? _%$%tl4632646390%_)
                          (let ((_%__splice5132251323%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl4632646390%_
                                  '0)))
                            (let ((_%$%tl4633546416%_
                                   (##vector-ref _%__splice5132251323%_ '1))
                                  (_%$%target4633346413%_
                                   (##vector-ref _%__splice5132251323%_ '0)))
                              (if (gx#stx-null? _%$%tl4633546416%_)
                                  (_%__match5143051431%_
                                   _%$%e4631846363%_
                                   _%$%hd4631946367%_
                                   _%$%tl4632046370%_
                                   _%$%e4632146373%_
                                   _%$%hd4632246377%_
                                   _%$%tl4632346380%_
                                   _%$%e4632446383%_
                                   _%$%hd4632546387%_
                                   _%$%tl4632646390%_
                                   _%$%e4632746393%_
                                   _%$%hd4632846397%_
                                   _%$%tl4632946400%_
                                   _%$%e4633046403%_
                                   _%$%hd4633146407%_
                                   _%$%tl4633246410%_
                                   _%__splice5132251323%_
                                   _%$%target4633346413%_
                                   _%$%tl4633546416%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4626846356%_)))))
                          (let () (declare (not safe)) (_%$%g4626846356%_)))))
                   (_%__match5139051391%_
                    (lambda (_%$%e4628946528%_
                             _%$%hd4629046532%_
                             _%$%tl4629146535%_
                             _%$%e4629246538%_
                             _%$%hd4629346542%_
                             _%$%tl4629446545%_
                             _%$%e4629546548%_
                             _%$%hd4629646552%_
                             _%$%tl4629746555%_
                             _%$%e4629846558%_
                             _%$%hd4629946562%_
                             _%$%tl4630046565%_
                             _%$%e4630146568%_
                             _%$%hd4630246572%_
                             _%$%tl4630346575%_
                             _%__splice5131851319%_
                             _%$%target4630446578%_
                             _%$%tl4630646581%_)
                      (letrec ((_%$%loop4630746584%_
                                (lambda (_%$%hd4630546588%_
                                         _%$%body4631146591%_)
                                  (if (gx#stx-pair? _%$%hd4630546588%_)
                                      (let ((_%$%e4630846593%_
                                             (gx#syntax-e _%$%hd4630546588%_)))
                                        (let ((_%$%lp-tl4631046600%_
                                               (##cdr _%$%e4630846593%_))
                                              (_%$%lp-hd4630946597%_
                                               (##car _%$%e4630846593%_)))
                                          (let ((__tmp51835
                                                 (cons _%$%lp-hd4630946597%_
                                                       _%$%body4631146591%_)))
                                            (declare (not safe))
                                            (_%$%loop4630746584%_
                                             _%$%lp-tl4631046600%_
                                             __tmp51835))))
                                      (let ((_%$%body4631246603%_
                                             (reverse _%$%body4631146591%_)))
                                        (_%__kont5131651317%_
                                         _%$%body4631246603%_
                                         _%$%hd4630246572%_
                                         _%$%hd4629946562%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4630746584%_ _%$%target4630446578%_ '())))))
                   (_%__match5136051361%_
                    (lambda (_%$%e4628946528%_
                             _%$%hd4629046532%_
                             _%$%tl4629146535%_
                             _%$%e4629246538%_
                             _%$%hd4629346542%_
                             _%$%tl4629446545%_)
                      (if (gx#stx-pair? _%$%hd4629346542%_)
                          (let ((_%$%e4629546548%_
                                 (gx#syntax-e _%$%hd4629346542%_)))
                            (let ((_%$%tl4629746555%_
                                   (##cdr _%$%e4629546548%_))
                                  (_%$%hd4629646552%_
                                   (##car _%$%e4629546548%_)))
                              (if (gx#stx-pair? _%$%hd4629646552%_)
                                  (let ((_%$%e4629846558%_
                                         (gx#syntax-e _%$%hd4629646552%_)))
                                    (let ((_%$%tl4630046565%_
                                           (##cdr _%$%e4629846558%_))
                                          (_%$%hd4629946562%_
                                           (##car _%$%e4629846558%_)))
                                      (if (gx#stx-pair? _%$%tl4630046565%_)
                                          (let ((_%$%e4630146568%_
                                                 (gx#syntax-e
                                                  _%$%tl4630046565%_)))
                                            (let ((_%$%tl4630346575%_
                                                   (##cdr _%$%e4630146568%_))
                                                  (_%$%hd4630246572%_
                                                   (##car _%$%e4630146568%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl4630346575%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl4629746555%_)
                                                      (if (gx#stx-pair/null?
                                                           _%$%tl4629446545%_)
                                                          (let ((_%__splice5131851319%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-split-splice->vector
                          _%$%tl4629446545%_
                          '0)))
                    (let ((_%$%tl4630646581%_
                           (##vector-ref _%__splice5131851319%_ '1))
                          (_%$%target4630446578%_
                           (##vector-ref _%__splice5131851319%_ '0)))
                      (if (gx#stx-null? _%$%tl4630646581%_)
                          (_%__match5139051391%_
                           _%$%e4628946528%_
                           _%$%hd4629046532%_
                           _%$%tl4629146535%_
                           _%$%e4629246538%_
                           _%$%hd4629346542%_
                           _%$%tl4629446545%_
                           _%$%e4629546548%_
                           _%$%hd4629646552%_
                           _%$%tl4629746555%_
                           _%$%e4629846558%_
                           _%$%hd4629946562%_
                           _%$%tl4630046565%_
                           _%$%e4630146568%_
                           _%$%hd4630246572%_
                           _%$%tl4630346575%_
                           _%__splice5131851319%_
                           _%$%target4630446578%_
                           _%$%tl4630646581%_)
                          (_%__match5142251423%_
                           _%$%e4628946528%_
                           _%$%hd4629046532%_
                           _%$%tl4629146535%_
                           _%$%e4629246538%_
                           _%$%hd4629346542%_
                           _%$%tl4629446545%_
                           _%$%e4629546548%_
                           _%$%hd4629646552%_
                           _%$%tl4629746555%_
                           _%$%e4629846558%_
                           _%$%hd4629946562%_
                           _%$%tl4630046565%_
                           _%$%e4630146568%_
                           _%$%hd4630246572%_
                           _%$%tl4630346575%_))))
                  (_%__match5142251423%_
                   _%$%e4628946528%_
                   _%$%hd4629046532%_
                   _%$%tl4629146535%_
                   _%$%e4629246538%_
                   _%$%hd4629346542%_
                   _%$%tl4629446545%_
                   _%$%e4629546548%_
                   _%$%hd4629646552%_
                   _%$%tl4629746555%_
                   _%$%e4629846558%_
                   _%$%hd4629946562%_
                   _%$%tl4630046565%_
                   _%$%e4630146568%_
                   _%$%hd4630246572%_
                   _%$%tl4630346575%_))
              (_%__match5142251423%_
               _%$%e4628946528%_
               _%$%hd4629046532%_
               _%$%tl4629146535%_
               _%$%e4629246538%_
               _%$%hd4629346542%_
               _%$%tl4629446545%_
               _%$%e4629546548%_
               _%$%hd4629646552%_
               _%$%tl4629746555%_
               _%$%e4629846558%_
               _%$%hd4629946562%_
               _%$%tl4630046565%_
               _%$%e4630146568%_
               _%$%hd4630246572%_
               _%$%tl4630346575%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g4626846356%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4626846356%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4626846356%_)))))
                          (let () (declare (not safe)) (_%$%g4626846356%_)))))
                   (_%__match5134851349%_
                    (lambda (_%$%e4627146648%_
                             _%$%hd4627246652%_
                             _%$%tl4627346655%_
                             _%$%e4627446658%_
                             _%$%hd4627546662%_
                             _%$%tl4627646665%_
                             _%__splice5131451315%_
                             _%$%target4627746668%_
                             _%$%tl4627946671%_)
                      (letrec ((_%$%loop4628046674%_
                                (lambda (_%$%hd4627846678%_
                                         _%$%body4628446681%_)
                                  (if (gx#stx-pair? _%$%hd4627846678%_)
                                      (let ((_%$%e4628146683%_
                                             (gx#syntax-e _%$%hd4627846678%_)))
                                        (let ((_%$%lp-tl4628346690%_
                                               (##cdr _%$%e4628146683%_))
                                              (_%$%lp-hd4628246687%_
                                               (##car _%$%e4628146683%_)))
                                          (let ((__tmp51836
                                                 (cons _%$%lp-hd4628246687%_
                                                       _%$%body4628446681%_)))
                                            (declare (not safe))
                                            (_%$%loop4628046674%_
                                             _%$%lp-tl4628346690%_
                                             __tmp51836))))
                                      (let ((_%$%body4628546693%_
                                             (reverse _%$%body4628446681%_)))
                                        (_%__kont5131251313%_
                                         _%$%body4628546693%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4628046674%_
                           _%$%target4627746668%_
                           '()))))))
              (if (gx#stx-pair? _%__stx5130951311%_)
                  (let ((_%$%e4627146648%_ (gx#syntax-e _%__stx5130951311%_)))
                    (let ((_%$%tl4627346655%_ (##cdr _%$%e4627146648%_))
                          (_%$%hd4627246652%_ (##car _%$%e4627146648%_)))
                      (if (gx#stx-pair? _%$%tl4627346655%_)
                          (let ((_%$%e4627446658%_
                                 (gx#syntax-e _%$%tl4627346655%_)))
                            (let ((_%$%tl4627646665%_
                                   (##cdr _%$%e4627446658%_))
                                  (_%$%hd4627546662%_
                                   (##car _%$%e4627446658%_)))
                              (if (gx#stx-null? _%$%hd4627546662%_)
                                  (if (gx#stx-pair/null? _%$%tl4627646665%_)
                                      (let ((_%__splice5131451315%_
                                             (gx#syntax-split-splice->vector
                                              _%$%tl4627646665%_
                                              '0)))
                                        (let ((_%$%tl4627946671%_
                                               (##vector-ref
                                                _%__splice5131451315%_
                                                '1))
                                              (_%$%target4627746668%_
                                               (##vector-ref
                                                _%__splice5131451315%_
                                                '0)))
                                          (if (gx#stx-null? _%$%tl4627946671%_)
                                              (_%__match5134851349%_
                                               _%$%e4627146648%_
                                               _%$%hd4627246652%_
                                               _%$%tl4627346655%_
                                               _%$%e4627446658%_
                                               _%$%hd4627546662%_
                                               _%$%tl4627646665%_
                                               _%__splice5131451315%_
                                               _%$%target4627746668%_
                                               _%$%tl4627946671%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4626846356%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4626846356%_)))
                                  (_%__match5136051361%_
                                   _%$%e4627146648%_
                                   _%$%hd4627246652%_
                                   _%$%tl4627346655%_
                                   _%$%e4627446658%_
                                   _%$%hd4627546662%_
                                   _%$%tl4627646665%_))))
                          (let () (declare (not safe)) (_%$%g4626846356%_)))))
                  (let () (declare (not safe)) (_%$%g4626846356%_))))))))
    (define |gerbil/core/more-sugar[:0:]#let/cc|
      (lambda (_%$stx46729%_)
        (let* ((_%$%g4673346757%_
                (lambda (_%$%g4673446753%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4673446753%_)))
               (_%$%g4673246840%_
                (lambda (_%$%g4673446761%_)
                  (if (gx#stx-pair? _%$%g4673446761%_)
                      (let ((_%$%e4673746764%_
                             (gx#syntax-e _%$%g4673446761%_)))
                        (let ((_%$%hd4673846768%_ (##car _%$%e4673746764%_))
                              (_%$%tl4673946771%_ (##cdr _%$%e4673746764%_)))
                          (if (gx#stx-pair? _%$%tl4673946771%_)
                              (let ((_%$%e4674046774%_
                                     (gx#syntax-e _%$%tl4673946771%_)))
                                (let ((_%$%hd4674146778%_
                                       (##car _%$%e4674046774%_))
                                      (_%$%tl4674246781%_
                                       (##cdr _%$%e4674046774%_)))
                                  (if (gx#stx-pair/null? _%$%tl4674246781%_)
                                      (let ((_g51837_
                                             (gx#syntax-split-splice
                                              _%$%tl4674246781%_
                                              '0)))
                                        (begin
                                          (let ((_g51838_
                                                 (if (##values? _g51837_)
                                                     (##values-length _g51837_)
                                                     1)))
                                            (if (not (##fx= _g51838_ 2))
                                                (error "Context expects 2 values"
                                                       _g51838_)))
                                          (let ((_%$%target4674346784%_
                                                 (##values-ref _g51837_ 0))
                                                (_%$%tl4674546787%_
                                                 (##values-ref _g51837_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4674546787%_)
                                                (letrec ((_%$%loop4674646790%_
                                                          (lambda (_%$%hd4674446794%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4675046797%_)
                    (if (gx#stx-pair? _%$%hd4674446794%_)
                        (let ((_%$%e4674746799%_
                               (gx#syntax-e _%$%hd4674446794%_)))
                          (let ((_%$%lp-hd4674846803%_
                                 (##car _%$%e4674746799%_))
                                (_%$%lp-tl4674946806%_
                                 (##cdr _%$%e4674746799%_)))
                            (let ((__tmp51839
                                   (cons _%$%lp-hd4674846803%_
                                         _%$%body4675046797%_)))
                              (declare (not safe))
                              (_%$%loop4674646790%_
                               _%$%lp-tl4674946806%_
                               __tmp51839))))
                        (let ((_%$%body4675146809%_
                               (reverse _%$%body4675046797%_)))
                          (if (gx#identifier? _%$%hd4674146778%_)
                              (cons (gx#datum->syntax '#f 'call/cc)
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons (cons _%$%hd4674146778%_
                                                            '())
                                                      (foldr (lambda (_%$%g4683146834%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g4683246837%_)
                       (cons _%$%g4683146834%_ _%$%g4683246837%_))
                     '()
                     _%$%body4675146809%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (let ()
                                (declare (not safe))
                                (_%$%g4673346757%_ _%$%g4673446761%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4674646790%_
                                                     _%$%target4674346784%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4673346757%_
                                                   _%$%g4673446761%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4673346757%_
                                         _%$%g4673446761%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4673346757%_ _%$%g4673446761%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4673346757%_ _%$%g4673446761%_))))))
          (declare (not safe))
          (_%$%g4673246840%_ _%$stx46729%_))))
    (define |gerbil/core/more-sugar[:0:]#unwind-protect|
      (lambda (_%$stx46845%_)
        (let* ((_%$%g4684946877%_
                (lambda (_%$%g4685046873%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4685046873%_)))
               (_%$%g4684846974%_
                (lambda (_%$%g4685046881%_)
                  (if (gx#stx-pair? _%$%g4685046881%_)
                      (let ((_%$%e4685446884%_
                             (gx#syntax-e _%$%g4685046881%_)))
                        (let ((_%$%hd4685546888%_ (##car _%$%e4685446884%_))
                              (_%$%tl4685646891%_ (##cdr _%$%e4685446884%_)))
                          (if (gx#stx-pair? _%$%tl4685646891%_)
                              (let ((_%$%e4685746894%_
                                     (gx#syntax-e _%$%tl4685646891%_)))
                                (let ((_%$%hd4685846898%_
                                       (##car _%$%e4685746894%_))
                                      (_%$%tl4685946901%_
                                       (##cdr _%$%e4685746894%_)))
                                  (if (gx#stx-pair? _%$%tl4685946901%_)
                                      (let ((_%$%e4686046904%_
                                             (gx#syntax-e _%$%tl4685946901%_)))
                                        (let ((_%$%hd4686146908%_
                                               (##car _%$%e4686046904%_))
                                              (_%$%tl4686246911%_
                                               (##cdr _%$%e4686046904%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4686246911%_)
                                              (let ((_g51840_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4686246911%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51841_
                                                         (if (##values?
                                                              _g51840_)
                                                             (##values-length
                                                              _g51840_)
                                                             1)))
                                                    (if (not (##fx= _g51841_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51841_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4686346914%_
                                                         (##values-ref
                                                          _g51840_
                                                          0))
                                                        (_%$%tl4686546917%_
                                                         (##values-ref
                                                          _g51840_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4686546917%_)
                                                        (letrec ((_%$%loop4686646920%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4686446924%_ _%$%rest4687046927%_)
                            (if (gx#stx-pair? _%$%hd4686446924%_)
                                (let ((_%$%e4686746929%_
                                       (gx#syntax-e _%$%hd4686446924%_)))
                                  (let ((_%$%lp-hd4686846933%_
                                         (##car _%$%e4686746929%_))
                                        (_%$%lp-tl4686946936%_
                                         (##cdr _%$%e4686746929%_)))
                                    (let ((__tmp51842
                                           (cons _%$%lp-hd4686846933%_
                                                 _%$%rest4687046927%_)))
                                      (declare (not safe))
                                      (_%$%loop4686646920%_
                                       _%$%lp-tl4686946936%_
                                       __tmp51842))))
                                (let ((_%$%rest4687146939%_
                                       (reverse _%$%rest4687046927%_)))
                                  (cons (gx#datum->syntax
                                         '#f
                                         'with-unwind-protect)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'lambda)
                                                    (cons '()
                                                          (cons _%$%hd4685846898%_
                                                                '())))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'lambda)
                                                          (cons '()
                                                                (cons _%$%hd4686146908%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (foldr (lambda (_%$%g4696546968%_
                                              _%$%g4696646971%_)
                                       (cons _%$%g4696546968%_
                                             _%$%g4696646971%_))
                                     '()
                                     _%$%rest4687146939%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4686646920%_ _%$%target4686346914%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4684946877%_ _%$%g4685046881%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4684946877%_
                                                 _%$%g4685046881%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4684946877%_
                                         _%$%g4685046881%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4684946877%_ _%$%g4685046881%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4684946877%_ _%$%g4685046881%_))))))
          (declare (not safe))
          (_%$%g4684846974%_ _%$stx46845%_))))
    (define |gerbil/core/more-sugar[:0:]#unwind-protect!|
      (lambda (_%$stx46979%_)
        (let* ((_%$%g4698347011%_
                (lambda (_%$%g4698447007%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4698447007%_)))
               (_%$%g4698247108%_
                (lambda (_%$%g4698447015%_)
                  (if (gx#stx-pair? _%$%g4698447015%_)
                      (let ((_%$%e4698847018%_
                             (gx#syntax-e _%$%g4698447015%_)))
                        (let ((_%$%hd4698947022%_ (##car _%$%e4698847018%_))
                              (_%$%tl4699047025%_ (##cdr _%$%e4698847018%_)))
                          (if (gx#stx-pair? _%$%tl4699047025%_)
                              (let ((_%$%e4699147028%_
                                     (gx#syntax-e _%$%tl4699047025%_)))
                                (let ((_%$%hd4699247032%_
                                       (##car _%$%e4699147028%_))
                                      (_%$%tl4699347035%_
                                       (##cdr _%$%e4699147028%_)))
                                  (if (gx#stx-pair? _%$%tl4699347035%_)
                                      (let ((_%$%e4699447038%_
                                             (gx#syntax-e _%$%tl4699347035%_)))
                                        (let ((_%$%hd4699547042%_
                                               (##car _%$%e4699447038%_))
                                              (_%$%tl4699647045%_
                                               (##cdr _%$%e4699447038%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4699647045%_)
                                              (let ((_g51843_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4699647045%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51844_
                                                         (if (##values?
                                                              _g51843_)
                                                             (##values-length
                                                              _g51843_)
                                                             1)))
                                                    (if (not (##fx= _g51844_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51844_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4699747048%_
                                                         (##values-ref
                                                          _g51843_
                                                          0))
                                                        (_%$%tl4699947051%_
                                                         (##values-ref
                                                          _g51843_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4699947051%_)
                                                        (letrec ((_%$%loop4700047054%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4699847058%_ _%$%rest4700447061%_)
                            (if (gx#stx-pair? _%$%hd4699847058%_)
                                (let ((_%$%e4700147063%_
                                       (gx#syntax-e _%$%hd4699847058%_)))
                                  (let ((_%$%lp-hd4700247067%_
                                         (##car _%$%e4700147063%_))
                                        (_%$%lp-tl4700347070%_
                                         (##cdr _%$%e4700147063%_)))
                                    (let ((__tmp51845
                                           (cons _%$%lp-hd4700247067%_
                                                 _%$%rest4700447061%_)))
                                      (declare (not safe))
                                      (_%$%loop4700047054%_
                                       _%$%lp-tl4700347070%_
                                       __tmp51845))))
                                (let ((_%$%rest4700547073%_
                                       (reverse _%$%rest4700447061%_)))
                                  (cons (gx#datum->syntax
                                         '#f
                                         'with-unwind-protect!)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'lambda)
                                                    (cons '()
                                                          (cons _%$%hd4699247032%_
                                                                '())))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'lambda)
                                                          (cons '()
                                                                (cons _%$%hd4699547042%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (foldr (lambda (_%$%g4709947102%_
                                              _%$%g4710047105%_)
                                       (cons _%$%g4709947102%_
                                             _%$%g4710047105%_))
                                     '()
                                     _%$%rest4700547073%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4700047054%_ _%$%target4699747048%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4698347011%_ _%$%g4698447015%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4698347011%_
                                                 _%$%g4698447015%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4698347011%_
                                         _%$%g4698447015%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4698347011%_ _%$%g4698447015%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4698347011%_ _%$%g4698447015%_))))))
          (declare (not safe))
          (_%$%g4698247108%_ _%$stx46979%_))))
    (define |gerbil/core/more-sugar[:0:]#do|
      (lambda (_%$stx47113%_)
        (let* ((_%$%g4711747188%_
                (lambda (_%$%g4711847184%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4711847184%_)))
               (_%$%g4711647465%_
                (lambda (_%$%g4711847192%_)
                  (if (gx#stx-pair? _%$%g4711847192%_)
                      (let ((_%$%e4712547195%_
                             (gx#syntax-e _%$%g4711847192%_)))
                        (let ((_%$%hd4712647199%_ (##car _%$%e4712547195%_))
                              (_%$%tl4712747202%_ (##cdr _%$%e4712547195%_)))
                          (if (gx#stx-pair? _%$%tl4712747202%_)
                              (let ((_%$%e4712847205%_
                                     (gx#syntax-e _%$%tl4712747202%_)))
                                (let ((_%$%hd4712947209%_
                                       (##car _%$%e4712847205%_))
                                      (_%$%tl4713047212%_
                                       (##cdr _%$%e4712847205%_)))
                                  (if (gx#stx-pair/null? _%$%hd4712947209%_)
                                      (let ((_g51846_
                                             (gx#syntax-split-splice
                                              _%$%hd4712947209%_
                                              '0)))
                                        (begin
                                          (let ((_g51847_
                                                 (if (##values? _g51846_)
                                                     (##values-length _g51846_)
                                                     1)))
                                            (if (not (##fx= _g51847_ 2))
                                                (error "Context expects 2 values"
                                                       _g51847_)))
                                          (let ((_%$%target4713147215%_
                                                 (##values-ref _g51846_ 0))
                                                (_%$%tl4713347218%_
                                                 (##values-ref _g51846_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4713347218%_)
                                                (letrec ((_%$%loop4713447221%_
                                                          (lambda (_%$%hd4713247225%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%step4713847228%_
                           _%$%init4713947229%_
                           _%$%var4714047230%_)
                    (if (gx#stx-pair? _%$%hd4713247225%_)
                        (let ((_%$%e4713547232%_
                               (gx#syntax-e _%$%hd4713247225%_)))
                          (let ((_%$%lp-hd4713647236%_
                                 (##car _%$%e4713547232%_))
                                (_%$%lp-tl4713747239%_
                                 (##cdr _%$%e4713547232%_)))
                            (if (gx#stx-pair? _%$%lp-hd4713647236%_)
                                (let ((_%$%e4714447242%_
                                       (gx#syntax-e _%$%lp-hd4713647236%_)))
                                  (let ((_%$%hd4714547246%_
                                         (##car _%$%e4714447242%_))
                                        (_%$%tl4714647249%_
                                         (##cdr _%$%e4714447242%_)))
                                    (if (gx#stx-pair? _%$%tl4714647249%_)
                                        (let ((_%$%e4714747252%_
                                               (gx#syntax-e
                                                _%$%tl4714647249%_)))
                                          (let ((_%$%hd4714847256%_
                                                 (##car _%$%e4714747252%_))
                                                (_%$%tl4714947259%_
                                                 (##cdr _%$%e4714747252%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl4714947259%_)
                                                (let ((_g51848_
                                                       (gx#syntax-split-splice
                                                        _%$%tl4714947259%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g51849_
                                                           (if (##values?
                                                                _g51848_)
                                                               (##values-length
                                                                _g51848_)
                                                               1)))
                                                      (if (not (##fx= _g51849_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g51849_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target4715047262%_
                                                           (##values-ref
                                                            _g51848_
                                                            0))
                                                          (_%$%tl4715247265%_
                                                           (##values-ref
                                                            _g51848_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl4715247265%_)
                                                          (letrec ((_%$%loop4715347268%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd4715147272%_ _%$%step4715747275%_)
                              (if (gx#stx-pair? _%$%hd4715147272%_)
                                  (let ((_%$%e4715447277%_
                                         (gx#syntax-e _%$%hd4715147272%_)))
                                    (let ((_%$%lp-hd4715547281%_
                                           (##car _%$%e4715447277%_))
                                          (_%$%lp-tl4715647284%_
                                           (##cdr _%$%e4715447277%_)))
                                      (let ((__tmp51850
                                             (cons _%$%lp-hd4715547281%_
                                                   _%$%step4715747275%_)))
                                        (declare (not safe))
                                        (_%$%loop4715347268%_
                                         _%$%lp-tl4715647284%_
                                         __tmp51850))))
                                  (let ((_%$%step4715847287%_
                                         (reverse _%$%step4715747275%_)))
                                    (let ((__tmp51853
                                           (cons _%$%step4715847287%_
                                                 _%$%step4713847228%_))
                                          (__tmp51852
                                           (cons _%$%hd4714847256%_
                                                 _%$%init4713947229%_))
                                          (__tmp51851
                                           (cons _%$%hd4714547246%_
                                                 _%$%var4714047230%_)))
                                      (declare (not safe))
                                      (_%$%loop4713447221%_
                                       _%$%lp-tl4713747239%_
                                       __tmp51853
                                       __tmp51852
                                       __tmp51851)))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop4715347268%_ _%$%target4715047262%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g4711747188%_ _%$%g4711847192%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4711747188%_
                                                   _%$%g4711847192%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4711747188%_
                                           _%$%g4711847192%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4711747188%_ _%$%g4711847192%_)))))
                        (let ((_%$%step4714147290%_
                               (reverse _%$%step4713847228%_))
                              (_%$%init4714247292%_
                               (reverse _%$%init4713947229%_))
                              (_%$%var4714347293%_
                               (reverse _%$%var4714047230%_)))
                          (if (gx#stx-pair? _%$%tl4713047212%_)
                              (let ((_%$%e4715947295%_
                                     (gx#syntax-e _%$%tl4713047212%_)))
                                (let ((_%$%hd4716047299%_
                                       (##car _%$%e4715947295%_))
                                      (_%$%tl4716147302%_
                                       (##cdr _%$%e4715947295%_)))
                                  (if (gx#stx-pair? _%$%hd4716047299%_)
                                      (let ((_%$%e4716247305%_
                                             (gx#syntax-e _%$%hd4716047299%_)))
                                        (let ((_%$%hd4716347309%_
                                               (##car _%$%e4716247305%_))
                                              (_%$%tl4716447312%_
                                               (##cdr _%$%e4716247305%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4716447312%_)
                                              (let ((_g51854_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4716447312%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51855_
                                                         (if (##values?
                                                              _g51854_)
                                                             (##values-length
                                                              _g51854_)
                                                             1)))
                                                    (if (not (##fx= _g51855_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51855_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4716547315%_
                                                         (##values-ref
                                                          _g51854_
                                                          0))
                                                        (_%$%tl4716747318%_
                                                         (##values-ref
                                                          _g51854_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4716747318%_)
                                                        (letrec ((_%$%loop4716847321%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4716647325%_ _%$%fini4717247328%_)
                            (if (gx#stx-pair? _%$%hd4716647325%_)
                                (let ((_%$%e4716947330%_
                                       (gx#syntax-e _%$%hd4716647325%_)))
                                  (let ((_%$%lp-hd4717047334%_
                                         (##car _%$%e4716947330%_))
                                        (_%$%lp-tl4717147337%_
                                         (##cdr _%$%e4716947330%_)))
                                    (let ((__tmp51856
                                           (cons _%$%lp-hd4717047334%_
                                                 _%$%fini4717247328%_)))
                                      (declare (not safe))
                                      (_%$%loop4716847321%_
                                       _%$%lp-tl4717147337%_
                                       __tmp51856))))
                                (let ((_%$%fini4717347340%_
                                       (reverse _%$%fini4717247328%_)))
                                  (if (gx#stx-pair/null? _%$%tl4716147302%_)
                                      (let ((_g51857_
                                             (gx#syntax-split-splice
                                              _%$%tl4716147302%_
                                              '0)))
                                        (begin
                                          (let ((_g51858_
                                                 (if (##values? _g51857_)
                                                     (##values-length _g51857_)
                                                     1)))
                                            (if (not (##fx= _g51858_ 2))
                                                (error "Context expects 2 values"
                                                       _g51858_)))
                                          (let ((_%$%target4717447343%_
                                                 (##values-ref _g51857_ 0))
                                                (_%$%tl4717647346%_
                                                 (##values-ref _g51857_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4717647346%_)
                                                (letrec ((_%$%loop4717747349%_
                                                          (lambda (_%$%hd4717547353%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4718147356%_)
                    (if (gx#stx-pair? _%$%hd4717547353%_)
                        (let ((_%$%e4717847358%_
                               (gx#syntax-e _%$%hd4717547353%_)))
                          (let ((_%$%lp-hd4717947362%_
                                 (##car _%$%e4717847358%_))
                                (_%$%lp-tl4718047365%_
                                 (##cdr _%$%e4717847358%_)))
                            (let ((__tmp51859
                                   (cons _%$%lp-hd4717947362%_
                                         _%$%body4718147356%_)))
                              (declare (not safe))
                              (_%$%loop4717747349%_
                               _%$%lp-tl4718047365%_
                               __tmp51859))))
                        (let ((_%$%body4718247368%_
                               (reverse _%$%body4718147356%_)))
                          (if (gx#stx-andmap
                               gx#identifier?
                               (foldr (lambda (_%$%g4741047413%_
                                               _%$%g4741147416%_)
                                        (cons _%$%g4741047413%_
                                              _%$%g4741147416%_))
                                      '()
                                      _%$%var4714347293%_))
                              (cons (gx#datum->syntax '#f 'let)
                                    (cons (gx#datum->syntax '#f '$loop)
                                          (cons (begin
                                                  (gx#syntax-check-splice-targets
                                                   _%$%init4714247292%_
                                                   _%$%var4714347293%_)
                                                  (foldr (lambda (_%$%g4741847431%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4741947434%_
                          _%$%g4742047436%_)
                   (cons (cons _%$%g4741947434%_ (cons _%$%g4741847431%_ '()))
                         _%$%g4742047436%_))
                 '()
                 _%$%init4714247292%_
                 _%$%var4714347293%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'if)
                                                            (cons _%$%hd4716347309%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (cons (gx#datum->syntax '#f 'begin)
                                      (cons '#!void
                                            (foldr (lambda (_%$%g4742147439%_
                                                            _%$%g4742247442%_)
                                                     (cons _%$%g4742147439%_
                                                           _%$%g4742247442%_))
                                                   '()
                                                   _%$%fini4717347340%_)))
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons '()
                                                  (foldr (lambda (_%$%g4742347445%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4742447448%_)
                   (cons _%$%g4742347445%_ _%$%g4742447448%_))
                 (cons (cons (gx#datum->syntax '#f '$loop)
                             (begin
                               (gx#syntax-check-splice-targets
                                _%$%step4714147290%_
                                _%$%var4714347293%_)
                               (foldr (lambda (_%$%g4742547451%_
                                               _%$%g4742647454%_
                                               _%$%g4742747456%_)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'begin)
                                                    (cons _%$%g4742647454%_
                                                          (foldr (lambda (_%$%g4742847459%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g4742947462%_)
                           (cons _%$%g4742847459%_ _%$%g4742947462%_))
                         '()
                         _%$%g4742547451%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              _%$%g4742747456%_))
                                      '()
                                      _%$%step4714147290%_
                                      _%$%var4714347293%_)))
                       '())
                 _%$%body4718247368%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%g4711747188%_ _%$%g4711847192%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4717747349%_
                                                     _%$%target4717447343%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4711747188%_
                                                   _%$%g4711847192%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4711747188%_
                                         _%$%g4711847192%_))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4716847321%_ _%$%target4716547315%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4711747188%_ _%$%g4711847192%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4711747188%_
                                                 _%$%g4711847192%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4711747188%_
                                         _%$%g4711847192%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4711747188%_ _%$%g4711847192%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4713447221%_
                                                     _%$%target4713147215%_
                                                     '()
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4711747188%_
                                                   _%$%g4711847192%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4711747188%_
                                         _%$%g4711847192%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4711747188%_ _%$%g4711847192%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4711747188%_ _%$%g4711847192%_))))))
          (declare (not safe))
          (_%$%g4711647465%_ _%$stx47113%_))))
    (define |gerbil/core/more-sugar[:0:]#do-while|
      (lambda (_%$stx47473%_)
        (let* ((_%$%g4747747548%_
                (lambda (_%$%g4747847544%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4747847544%_)))
               (_%$%g4747647825%_
                (lambda (_%$%g4747847552%_)
                  (if (gx#stx-pair? _%$%g4747847552%_)
                      (let ((_%$%e4748547555%_
                             (gx#syntax-e _%$%g4747847552%_)))
                        (let ((_%$%hd4748647559%_ (##car _%$%e4748547555%_))
                              (_%$%tl4748747562%_ (##cdr _%$%e4748547555%_)))
                          (if (gx#stx-pair? _%$%tl4748747562%_)
                              (let ((_%$%e4748847565%_
                                     (gx#syntax-e _%$%tl4748747562%_)))
                                (let ((_%$%hd4748947569%_
                                       (##car _%$%e4748847565%_))
                                      (_%$%tl4749047572%_
                                       (##cdr _%$%e4748847565%_)))
                                  (if (gx#stx-pair/null? _%$%hd4748947569%_)
                                      (let ((_g51860_
                                             (gx#syntax-split-splice
                                              _%$%hd4748947569%_
                                              '0)))
                                        (begin
                                          (let ((_g51861_
                                                 (if (##values? _g51860_)
                                                     (##values-length _g51860_)
                                                     1)))
                                            (if (not (##fx= _g51861_ 2))
                                                (error "Context expects 2 values"
                                                       _g51861_)))
                                          (let ((_%$%target4749147575%_
                                                 (##values-ref _g51860_ 0))
                                                (_%$%tl4749347578%_
                                                 (##values-ref _g51860_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4749347578%_)
                                                (letrec ((_%$%loop4749447581%_
                                                          (lambda (_%$%hd4749247585%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%step4749847588%_
                           _%$%init4749947589%_
                           _%$%var4750047590%_)
                    (if (gx#stx-pair? _%$%hd4749247585%_)
                        (let ((_%$%e4749547592%_
                               (gx#syntax-e _%$%hd4749247585%_)))
                          (let ((_%$%lp-hd4749647596%_
                                 (##car _%$%e4749547592%_))
                                (_%$%lp-tl4749747599%_
                                 (##cdr _%$%e4749547592%_)))
                            (if (gx#stx-pair? _%$%lp-hd4749647596%_)
                                (let ((_%$%e4750447602%_
                                       (gx#syntax-e _%$%lp-hd4749647596%_)))
                                  (let ((_%$%hd4750547606%_
                                         (##car _%$%e4750447602%_))
                                        (_%$%tl4750647609%_
                                         (##cdr _%$%e4750447602%_)))
                                    (if (gx#stx-pair? _%$%tl4750647609%_)
                                        (let ((_%$%e4750747612%_
                                               (gx#syntax-e
                                                _%$%tl4750647609%_)))
                                          (let ((_%$%hd4750847616%_
                                                 (##car _%$%e4750747612%_))
                                                (_%$%tl4750947619%_
                                                 (##cdr _%$%e4750747612%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl4750947619%_)
                                                (let ((_g51862_
                                                       (gx#syntax-split-splice
                                                        _%$%tl4750947619%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g51863_
                                                           (if (##values?
                                                                _g51862_)
                                                               (##values-length
                                                                _g51862_)
                                                               1)))
                                                      (if (not (##fx= _g51863_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g51863_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target4751047622%_
                                                           (##values-ref
                                                            _g51862_
                                                            0))
                                                          (_%$%tl4751247625%_
                                                           (##values-ref
                                                            _g51862_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl4751247625%_)
                                                          (letrec ((_%$%loop4751347628%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd4751147632%_ _%$%step4751747635%_)
                              (if (gx#stx-pair? _%$%hd4751147632%_)
                                  (let ((_%$%e4751447637%_
                                         (gx#syntax-e _%$%hd4751147632%_)))
                                    (let ((_%$%lp-hd4751547641%_
                                           (##car _%$%e4751447637%_))
                                          (_%$%lp-tl4751647644%_
                                           (##cdr _%$%e4751447637%_)))
                                      (let ((__tmp51864
                                             (cons _%$%lp-hd4751547641%_
                                                   _%$%step4751747635%_)))
                                        (declare (not safe))
                                        (_%$%loop4751347628%_
                                         _%$%lp-tl4751647644%_
                                         __tmp51864))))
                                  (let ((_%$%step4751847647%_
                                         (reverse _%$%step4751747635%_)))
                                    (let ((__tmp51867
                                           (cons _%$%step4751847647%_
                                                 _%$%step4749847588%_))
                                          (__tmp51866
                                           (cons _%$%hd4750847616%_
                                                 _%$%init4749947589%_))
                                          (__tmp51865
                                           (cons _%$%hd4750547606%_
                                                 _%$%var4750047590%_)))
                                      (declare (not safe))
                                      (_%$%loop4749447581%_
                                       _%$%lp-tl4749747599%_
                                       __tmp51867
                                       __tmp51866
                                       __tmp51865)))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop4751347628%_ _%$%target4751047622%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g4747747548%_ _%$%g4747847552%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4747747548%_
                                                   _%$%g4747847552%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4747747548%_
                                           _%$%g4747847552%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4747747548%_ _%$%g4747847552%_)))))
                        (let ((_%$%step4750147650%_
                               (reverse _%$%step4749847588%_))
                              (_%$%init4750247652%_
                               (reverse _%$%init4749947589%_))
                              (_%$%var4750347653%_
                               (reverse _%$%var4750047590%_)))
                          (if (gx#stx-pair? _%$%tl4749047572%_)
                              (let ((_%$%e4751947655%_
                                     (gx#syntax-e _%$%tl4749047572%_)))
                                (let ((_%$%hd4752047659%_
                                       (##car _%$%e4751947655%_))
                                      (_%$%tl4752147662%_
                                       (##cdr _%$%e4751947655%_)))
                                  (if (gx#stx-pair? _%$%hd4752047659%_)
                                      (let ((_%$%e4752247665%_
                                             (gx#syntax-e _%$%hd4752047659%_)))
                                        (let ((_%$%hd4752347669%_
                                               (##car _%$%e4752247665%_))
                                              (_%$%tl4752447672%_
                                               (##cdr _%$%e4752247665%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4752447672%_)
                                              (let ((_g51868_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4752447672%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51869_
                                                         (if (##values?
                                                              _g51868_)
                                                             (##values-length
                                                              _g51868_)
                                                             1)))
                                                    (if (not (##fx= _g51869_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51869_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4752547675%_
                                                         (##values-ref
                                                          _g51868_
                                                          0))
                                                        (_%$%tl4752747678%_
                                                         (##values-ref
                                                          _g51868_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4752747678%_)
                                                        (letrec ((_%$%loop4752847681%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4752647685%_ _%$%fini4753247688%_)
                            (if (gx#stx-pair? _%$%hd4752647685%_)
                                (let ((_%$%e4752947690%_
                                       (gx#syntax-e _%$%hd4752647685%_)))
                                  (let ((_%$%lp-hd4753047694%_
                                         (##car _%$%e4752947690%_))
                                        (_%$%lp-tl4753147697%_
                                         (##cdr _%$%e4752947690%_)))
                                    (let ((__tmp51870
                                           (cons _%$%lp-hd4753047694%_
                                                 _%$%fini4753247688%_)))
                                      (declare (not safe))
                                      (_%$%loop4752847681%_
                                       _%$%lp-tl4753147697%_
                                       __tmp51870))))
                                (let ((_%$%fini4753347700%_
                                       (reverse _%$%fini4753247688%_)))
                                  (if (gx#stx-pair/null? _%$%tl4752147662%_)
                                      (let ((_g51871_
                                             (gx#syntax-split-splice
                                              _%$%tl4752147662%_
                                              '0)))
                                        (begin
                                          (let ((_g51872_
                                                 (if (##values? _g51871_)
                                                     (##values-length _g51871_)
                                                     1)))
                                            (if (not (##fx= _g51872_ 2))
                                                (error "Context expects 2 values"
                                                       _g51872_)))
                                          (let ((_%$%target4753447703%_
                                                 (##values-ref _g51871_ 0))
                                                (_%$%tl4753647706%_
                                                 (##values-ref _g51871_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4753647706%_)
                                                (letrec ((_%$%loop4753747709%_
                                                          (lambda (_%$%hd4753547713%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4754147716%_)
                    (if (gx#stx-pair? _%$%hd4753547713%_)
                        (let ((_%$%e4753847718%_
                               (gx#syntax-e _%$%hd4753547713%_)))
                          (let ((_%$%lp-hd4753947722%_
                                 (##car _%$%e4753847718%_))
                                (_%$%lp-tl4754047725%_
                                 (##cdr _%$%e4753847718%_)))
                            (let ((__tmp51873
                                   (cons _%$%lp-hd4753947722%_
                                         _%$%body4754147716%_)))
                              (declare (not safe))
                              (_%$%loop4753747709%_
                               _%$%lp-tl4754047725%_
                               __tmp51873))))
                        (let ((_%$%body4754247728%_
                               (reverse _%$%body4754147716%_)))
                          (if (gx#stx-andmap
                               gx#identifier?
                               (foldr (lambda (_%$%g4777047773%_
                                               _%$%g4777147776%_)
                                        (cons _%$%g4777047773%_
                                              _%$%g4777147776%_))
                                      '()
                                      _%$%var4750347653%_))
                              (cons (gx#datum->syntax '#f 'let)
                                    (cons (gx#datum->syntax '#f '$loop)
                                          (cons (begin
                                                  (gx#syntax-check-splice-targets
                                                   _%$%init4750247652%_
                                                   _%$%var4750347653%_)
                                                  (foldr (lambda (_%$%g4777847791%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4777947794%_
                          _%$%g4778047796%_)
                   (cons (cons _%$%g4777947794%_ (cons _%$%g4777847791%_ '()))
                         _%$%g4778047796%_))
                 '()
                 _%$%init4750247652%_
                 _%$%var4750347653%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (foldr (lambda (_%$%g4778147799%_
                                                                _%$%g4778247802%_)
                                                         (cons _%$%g4778147799%_
                                                               _%$%g4778247802%_))
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'if)
                           (cons _%$%hd4752347669%_
                                 (cons (cons (gx#datum->syntax '#f '$loop)
                                             (begin
                                               (gx#syntax-check-splice-targets
                                                _%$%step4750147650%_
                                                _%$%var4750347653%_)
                                               (foldr (lambda (_%$%g4778347805%_
                                                               _%$%g4778447808%_
                                                               _%$%g4778547810%_)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'begin)
                            (cons _%$%g4778447808%_
                                  (foldr (lambda (_%$%g4778647813%_
                                                  _%$%g4778747816%_)
                                           (cons _%$%g4778647813%_
                                                 _%$%g4778747816%_))
                                         '()
                                         _%$%g4778347805%_)))
                      _%$%g4778547810%_))
              '()
              _%$%step4750147650%_
              _%$%var4750347653%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'begin)
                                                   (cons '#!void
                                                         (foldr (lambda (_%$%g4778847819%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g4778947822%_)
                          (cons _%$%g4778847819%_ _%$%g4778947822%_))
                        '()
                        _%$%fini4753347700%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '()))))
                     '())
               _%$%body4754247728%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%g4747747548%_ _%$%g4747847552%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4753747709%_
                                                     _%$%target4753447703%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4747747548%_
                                                   _%$%g4747847552%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4747747548%_
                                         _%$%g4747847552%_))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4752847681%_ _%$%target4752547675%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4747747548%_ _%$%g4747847552%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4747747548%_
                                                 _%$%g4747847552%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4747747548%_
                                         _%$%g4747847552%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4747747548%_ _%$%g4747847552%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4749447581%_
                                                     _%$%target4749147575%_
                                                     '()
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4747747548%_
                                                   _%$%g4747847552%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4747747548%_
                                         _%$%g4747847552%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4747747548%_ _%$%g4747847552%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4747747548%_ _%$%g4747847552%_))))))
          (declare (not safe))
          (_%$%g4747647825%_ _%$stx47473%_))))
    (define |gerbil/core/more-sugar[:0:]#while|
      (lambda (_%$stx47833%_)
        (let* ((_%$%g4783747861%_
                (lambda (_%$%g4783847857%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4783847857%_)))
               (_%$%g4783647944%_
                (lambda (_%$%g4783847865%_)
                  (if (gx#stx-pair? _%$%g4783847865%_)
                      (let ((_%$%e4784147868%_
                             (gx#syntax-e _%$%g4783847865%_)))
                        (let ((_%$%hd4784247872%_ (##car _%$%e4784147868%_))
                              (_%$%tl4784347875%_ (##cdr _%$%e4784147868%_)))
                          (if (gx#stx-pair? _%$%tl4784347875%_)
                              (let ((_%$%e4784447878%_
                                     (gx#syntax-e _%$%tl4784347875%_)))
                                (let ((_%$%hd4784547882%_
                                       (##car _%$%e4784447878%_))
                                      (_%$%tl4784647885%_
                                       (##cdr _%$%e4784447878%_)))
                                  (if (gx#stx-pair/null? _%$%tl4784647885%_)
                                      (let ((_g51874_
                                             (gx#syntax-split-splice
                                              _%$%tl4784647885%_
                                              '0)))
                                        (begin
                                          (let ((_g51875_
                                                 (if (##values? _g51874_)
                                                     (##values-length _g51874_)
                                                     1)))
                                            (if (not (##fx= _g51875_ 2))
                                                (error "Context expects 2 values"
                                                       _g51875_)))
                                          (let ((_%$%target4784747888%_
                                                 (##values-ref _g51874_ 0))
                                                (_%$%tl4784947891%_
                                                 (##values-ref _g51874_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4784947891%_)
                                                (letrec ((_%$%loop4785047894%_
                                                          (lambda (_%$%hd4784847898%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4785447901%_)
                    (if (gx#stx-pair? _%$%hd4784847898%_)
                        (let ((_%$%e4785147903%_
                               (gx#syntax-e _%$%hd4784847898%_)))
                          (let ((_%$%lp-hd4785247907%_
                                 (##car _%$%e4785147903%_))
                                (_%$%lp-tl4785347910%_
                                 (##cdr _%$%e4785147903%_)))
                            (let ((__tmp51876
                                   (cons _%$%lp-hd4785247907%_
                                         _%$%body4785447901%_)))
                              (declare (not safe))
                              (_%$%loop4785047894%_
                               _%$%lp-tl4785347910%_
                               __tmp51876))))
                        (let ((_%$%body4785547913%_
                               (reverse _%$%body4785447901%_)))
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (gx#datum->syntax '#f 'lp)
                                      (cons '()
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'when)
                                                        (cons _%$%hd4784547882%_
                                                              (foldr (lambda (_%$%g4793547938%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g4793647941%_)
                               (cons _%$%g4793547938%_ _%$%g4793647941%_))
                             (cons (cons (gx#datum->syntax '#f 'lp) '()) '())
                             _%$%body4785547913%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4785047894%_
                                                     _%$%target4784747888%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4783747861%_
                                                   _%$%g4783847865%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4783747861%_
                                         _%$%g4783847865%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4783747861%_ _%$%g4783847865%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4783747861%_ _%$%g4783847865%_))))))
          (declare (not safe))
          (_%$%g4783647944%_ _%$stx47833%_))))
    (define |gerbil/core/more-sugar[:0:]#until|
      (lambda (_%$stx47949%_)
        (let* ((_%$%g4795347977%_
                (lambda (_%$%g4795447973%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4795447973%_)))
               (_%$%g4795248060%_
                (lambda (_%$%g4795447981%_)
                  (if (gx#stx-pair? _%$%g4795447981%_)
                      (let ((_%$%e4795747984%_
                             (gx#syntax-e _%$%g4795447981%_)))
                        (let ((_%$%hd4795847988%_ (##car _%$%e4795747984%_))
                              (_%$%tl4795947991%_ (##cdr _%$%e4795747984%_)))
                          (if (gx#stx-pair? _%$%tl4795947991%_)
                              (let ((_%$%e4796047994%_
                                     (gx#syntax-e _%$%tl4795947991%_)))
                                (let ((_%$%hd4796147998%_
                                       (##car _%$%e4796047994%_))
                                      (_%$%tl4796248001%_
                                       (##cdr _%$%e4796047994%_)))
                                  (if (gx#stx-pair/null? _%$%tl4796248001%_)
                                      (let ((_g51877_
                                             (gx#syntax-split-splice
                                              _%$%tl4796248001%_
                                              '0)))
                                        (begin
                                          (let ((_g51878_
                                                 (if (##values? _g51877_)
                                                     (##values-length _g51877_)
                                                     1)))
                                            (if (not (##fx= _g51878_ 2))
                                                (error "Context expects 2 values"
                                                       _g51878_)))
                                          (let ((_%$%target4796348004%_
                                                 (##values-ref _g51877_ 0))
                                                (_%$%tl4796548007%_
                                                 (##values-ref _g51877_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4796548007%_)
                                                (letrec ((_%$%loop4796648010%_
                                                          (lambda (_%$%hd4796448014%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4797048017%_)
                    (if (gx#stx-pair? _%$%hd4796448014%_)
                        (let ((_%$%e4796748019%_
                               (gx#syntax-e _%$%hd4796448014%_)))
                          (let ((_%$%lp-hd4796848023%_
                                 (##car _%$%e4796748019%_))
                                (_%$%lp-tl4796948026%_
                                 (##cdr _%$%e4796748019%_)))
                            (let ((__tmp51879
                                   (cons _%$%lp-hd4796848023%_
                                         _%$%body4797048017%_)))
                              (declare (not safe))
                              (_%$%loop4796648010%_
                               _%$%lp-tl4796948026%_
                               __tmp51879))))
                        (let ((_%$%body4797148029%_
                               (reverse _%$%body4797048017%_)))
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (gx#datum->syntax '#f 'lp)
                                      (cons '()
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'unless)
                                                        (cons _%$%hd4796147998%_
                                                              (foldr (lambda (_%$%g4805148054%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g4805248057%_)
                               (cons _%$%g4805148054%_ _%$%g4805248057%_))
                             (cons (cons (gx#datum->syntax '#f 'lp) '()) '())
                             _%$%body4797148029%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4796648010%_
                                                     _%$%target4796348004%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4795347977%_
                                                   _%$%g4795447981%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4795347977%_
                                         _%$%g4795447981%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4795347977%_ _%$%g4795447981%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4795347977%_ _%$%g4795447981%_))))))
          (declare (not safe))
          (_%$%g4795248060%_ _%$stx47949%_))))
    (define |gerbil/core/more-sugar[:0:]#catch|
      (lambda (_%$stx48065%_)
        (let ((_%$%g4806848075%_
               (lambda (_%$%g4806948071%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g4806948071%_))))
          (declare (not safe))
          (_%$%g4806848075%_ _%$stx48065%_))))
    (define |gerbil/core/more-sugar[:0:]#finally|
      (lambda (_%$stx48079%_)
        (let ((_%$%g4808248089%_
               (lambda (_%$%g4808348085%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g4808348085%_))))
          (declare (not safe))
          (_%$%g4808248089%_ _%$stx48079%_))))
    (define |gerbil/core/more-sugar[:0:]#try|
      (lambda (_%stx48093%_)
        (letrec ((_%generate-thunk48096%_
                  (lambda (_%body49415%_)
                    (if (null? _%body49415%_)
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; missing body"
                         _%stx48093%_)
                        (let* ((_%$%g4941849435%_
                                (lambda (_%$%g4941949431%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g4941949431%_)))
                               (_%$%g4941749494%_
                                (lambda (_%$%g4941949439%_)
                                  (if (gx#stx-pair/null? _%$%g4941949439%_)
                                      (let ((_g51880_
                                             (gx#syntax-split-splice
                                              _%$%g4941949439%_
                                              '0)))
                                        (begin
                                          (let ((_g51881_
                                                 (if (##values? _g51880_)
                                                     (##values-length _g51880_)
                                                     1)))
                                            (if (not (##fx= _g51881_ 2))
                                                (error "Context expects 2 values"
                                                       _g51881_)))
                                          (let ((_%$%target4942149442%_
                                                 (##values-ref _g51880_ 0))
                                                (_%$%tl4942349445%_
                                                 (##values-ref _g51880_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4942349445%_)
                                                (letrec ((_%$%loop4942449448%_
                                                          (lambda (_%$%hd4942249452%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%e4942849455%_)
                    (if (gx#stx-pair? _%$%hd4942249452%_)
                        (let ((_%$%e4942549457%_
                               (gx#syntax-e _%$%hd4942249452%_)))
                          (let ((_%$%lp-hd4942649461%_
                                 (##car _%$%e4942549457%_))
                                (_%$%lp-tl4942749464%_
                                 (##cdr _%$%e4942549457%_)))
                            (let ((__tmp51882
                                   (cons _%$%lp-hd4942649461%_
                                         _%$%e4942849455%_)))
                              (declare (not safe))
                              (_%$%loop4942449448%_
                               _%$%lp-tl4942749464%_
                               __tmp51882))))
                        (let ((_%$%e4942949467%_ (reverse _%$%e4942849455%_)))
                          (cons (gx#datum->syntax '#f 'lambda)
                                (cons '()
                                      (foldr (lambda (_%$%g4948549488%_
                                                      _%$%g4948649491%_)
                                               (cons _%$%g4948549488%_
                                                     _%$%g4948649491%_))
                                             '()
                                             _%$%e4942949467%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4942449448%_
                                                     _%$%target4942149442%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4941849435%_
                                                   _%$%g4941949439%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4941849435%_
                                         _%$%g4941949439%_)))))
                               (__tmp51883 (reverse _%body49415%_)))
                          (declare (not safe))
                          (_%$%g4941749494%_ __tmp51883)))))
                 (_%generate-fini48098%_
                  (lambda (_%thunk49298%_ _%fini49300%_)
                    (let* ((_%$%g4930249326%_
                            (lambda (_%$%g4930349322%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g4930349322%_)))
                           (_%$%g4930149411%_
                            (lambda (_%$%g4930349330%_)
                              (if (gx#stx-pair? _%$%g4930349330%_)
                                  (let ((_%$%e4930649333%_
                                         (gx#syntax-e _%$%g4930349330%_)))
                                    (let ((_%$%hd4930749337%_
                                           (##car _%$%e4930649333%_))
                                          (_%$%tl4930849340%_
                                           (##cdr _%$%e4930649333%_)))
                                      (if (gx#stx-pair? _%$%tl4930849340%_)
                                          (let ((_%$%e4930949343%_
                                                 (gx#syntax-e
                                                  _%$%tl4930849340%_)))
                                            (let ((_%$%hd4931049347%_
                                                   (##car _%$%e4930949343%_))
                                                  (_%$%tl4931149350%_
                                                   (##cdr _%$%e4930949343%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%hd4931049347%_)
                                                  (let ((_g51884_
                                                         (gx#syntax-split-splice
                                                          _%$%hd4931049347%_
                                                          '0)))
                                                    (begin
                                                      (let ((_g51885_
                                                             (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _g51884_)
                         (##values-length _g51884_)
                         1)))
                (if (not (##fx= _g51885_ 2))
                    (error "Context expects 2 values" _g51885_)))
              (let ((_%$%target4931249353%_ (##values-ref _g51884_ 0))
                    (_%$%tl4931449356%_ (##values-ref _g51884_ 1)))
                (if (gx#stx-null? _%$%tl4931449356%_)
                    (letrec ((_%$%loop4931549359%_
                              (lambda (_%$%hd4931349363%_ _%$%e4931949366%_)
                                (if (gx#stx-pair? _%$%hd4931349363%_)
                                    (let ((_%$%e4931649368%_
                                           (gx#syntax-e _%$%hd4931349363%_)))
                                      (let ((_%$%lp-hd4931749372%_
                                             (##car _%$%e4931649368%_))
                                            (_%$%lp-tl4931849375%_
                                             (##cdr _%$%e4931649368%_)))
                                        (let ((__tmp51886
                                               (cons _%$%lp-hd4931749372%_
                                                     _%$%e4931949366%_)))
                                          (declare (not safe))
                                          (_%$%loop4931549359%_
                                           _%$%lp-tl4931849375%_
                                           __tmp51886))))
                                    (let ((_%$%e4932049378%_
                                           (reverse _%$%e4931949366%_)))
                                      (if (gx#stx-null? _%$%tl4931149350%_)
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'with-unwind-protect)
                                                (cons _%$%hd4930749337%_
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'lambda)
                          (cons '()
                                (foldr (lambda (_%$%g4940249405%_
                                                _%$%g4940349408%_)
                                         (cons _%$%g4940249405%_
                                               _%$%g4940349408%_))
                                       '()
                                       _%$%e4932049378%_)))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4930249326%_
                                             _%$%g4930349330%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop4931549359%_ _%$%target4931249353%_ '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g4930249326%_ _%$%g4930349330%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g4930249326%_
                                                     _%$%g4930349330%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4930249326%_
                                             _%$%g4930349330%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4930249326%_ _%$%g4930349330%_)))))
                           (__tmp51887 (list _%thunk49298%_ _%fini49300%_)))
                      (declare (not safe))
                      (_%$%g4930149411%_ __tmp51887))))
                 (_%generate-catch48099%_
                  (lambda (_%handlers48713%_ _%thunk48715%_)
                    (let* ((_%$%g4871748725%_
                            (lambda (_%$%g4871848721%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g4871848721%_)))
                           (_%$%g4871649294%_
                            (lambda (_%$%g4871848729%_)
                              (let _%lp48744%_ ((_%rest48747%_
                                                 _%handlers48713%_)
                                                (_%clauses48749%_ '()))
                                (let* ((_%$%rest4875048758%_ _%rest48747%_)
                                       (_%$%else4875248889%_
                                        (lambda ()
                                          (let* ((_%$%g4877048794%_
                                                  (lambda (_%$%g4877148790%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g4877148790%_)))
                                                 (_%$%g4876948885%_
                                                  (lambda (_%$%g4877148798%_)
                                                    (if (gx#stx-pair?
                                                         _%$%g4877148798%_)
                                                        (let ((_%$%e4877448801%_
                                                               (gx#syntax-e
                                                                _%$%g4877148798%_)))
                                                          (let ((_%$%hd4877548805%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4877448801%_))
                        (_%$%tl4877648808%_ (##cdr _%$%e4877448801%_)))
                    (if (gx#stx-pair/null? _%$%hd4877548805%_)
                        (let ((_g51888_
                               (gx#syntax-split-splice _%$%hd4877548805%_ '0)))
                          (begin
                            (let ((_g51889_
                                   (if (##values? _g51888_)
                                       (##values-length _g51888_)
                                       1)))
                              (if (not (##fx= _g51889_ 2))
                                  (error "Context expects 2 values" _g51889_)))
                            (let ((_%$%target4877748811%_
                                   (##values-ref _g51888_ 0))
                                  (_%$%tl4877948814%_
                                   (##values-ref _g51888_ 1)))
                              (if (gx#stx-null? _%$%tl4877948814%_)
                                  (letrec ((_%$%loop4878048817%_
                                            (lambda (_%$%hd4877848821%_
                                                     _%$%clause4878448824%_)
                                              (if (gx#stx-pair?
                                                   _%$%hd4877848821%_)
                                                  (let ((_%$%e4878148826%_
                                                         (gx#syntax-e
                                                          _%$%hd4877848821%_)))
                                                    (let ((_%$%lp-hd4878248830%_
                                                           (##car _%$%e4878148826%_))
                                                          (_%$%lp-tl4878348833%_
                                                           (##cdr _%$%e4878148826%_)))
                                                      (let ((__tmp51890
                                                             (cons _%$%lp-hd4878248830%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause4878448824%_)))
                (declare (not safe))
                (_%$%loop4878048817%_ _%$%lp-tl4878348833%_ __tmp51890))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%clause4878548836%_
                                                         (reverse _%$%clause4878448824%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl4877648808%_)
                                                        (let ((_%$%e4878648839%_
                                                               (gx#syntax-e
                                                                _%$%tl4877648808%_)))
                                                          (let ((_%$%hd4878748843%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4878648839%_))
                        (_%$%tl4878848846%_ (##cdr _%$%e4878648839%_)))
                    (if (gx#stx-null? _%$%tl4878848846%_)
                        (cons (gx#datum->syntax '#f 'with-catch)
                              (cons (cons (gx#datum->syntax '#f 'lambda)
                                          (cons (cons _%$%g4871848729%_ '())
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'cond)
                                                            (foldr (lambda (_%$%g4887648879%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%g4887748882%_)
                             (cons _%$%g4887648879%_ _%$%g4887748882%_))
                           (cons (cons (gx#datum->syntax '#f 'else)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'raise)
                                                   (cons _%$%g4871848729%_
                                                         '()))
                                             '()))
                                 '())
                           _%$%clause4878548836%_))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (cons _%$%hd4878748843%_ '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g4877048794%_ _%$%g4877148798%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g4877048794%_ _%$%g4877148798%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop4878048817%_
                                       _%$%target4877748811%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4877048794%_ _%$%g4877148798%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4877048794%_ _%$%g4877148798%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g4877048794%_ _%$%g4877148798%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp51891
                                                  (list _%clauses48749%_
                                                        _%thunk48715%_)))
                                            (declare (not safe))
                                            (_%$%g4876948885%_ __tmp51891))))
                                       (_%$%K4875449278%_
                                        (lambda (_%rest48893%_ _%hd48895%_)
                                          (let* ((_%__stx5143351435%_
                                                  _%hd48895%_)
                                                 (_%$%g4890048970%_
                                                  (lambda ()
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%__stx5143351435%_))))
                                            (let ((_%__kont5143651437%_
                                                   (lambda (_%$%g4890249257%_
                                                            _%$%g4890349259%_)
                                                     (let ((__tmp51892
                                                            (cons (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                             '#f
                                             '?)
                                            (cons _%$%g4890349259%_ '()))
                                      (cons _%$%g4871848729%_ '()))
                                (cons (gx#datum->syntax '#f '=>)
                                      (cons _%$%g4890249257%_ '())))
                          _%clauses48749%_)))
               (declare (not safe))
               (_%lp48744%_ _%rest48893%_ __tmp51892))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont5143851439%_
                                                   (lambda (_%$%g4891349189%_
                                                            _%$%g4891449191%_
                                                            _%$%g4891549192%_)
                                                     (let ((__tmp51893
                                                            (cons (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                             '#f
                                             '?)
                                            (cons _%$%g4891549192%_ '()))
                                      (cons _%$%g4871848729%_ '()))
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (cons _%$%g4891449191%_
                                                              (cons _%$%g4871848729%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g4921149214%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4921249217%_)
                   (cons _%$%g4921149214%_ _%$%g4921249217%_))
                 '()
                 _%$%g4891349189%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))
                          _%clauses48749%_)))
               (declare (not safe))
               (_%lp48744%_ _%rest48893%_ __tmp51893))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont5144251443%_
                                                   (lambda (_%$%g4893449097%_
                                                            _%$%g4893549099%_)
                                                     (let ((__tmp51894
                                                            (cons (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (cons _%$%g4893549099%_
                                                              (cons _%$%g4871848729%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g4911549118%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4911649121%_)
                   (cons _%$%g4911549118%_ _%$%g4911649121%_))
                 '()
                 _%$%g4893449097%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))
                          _%clauses48749%_)))
               (declare (not safe))
               (_%lp48744%_ _%rest48893%_ __tmp51894))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont5144651447%_
                                                   (lambda (_%$%g4895149015%_
                                                            _%$%g4895249017%_)
                                                     (let ((__tmp51895
                                                            (cons (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (cons (gx#datum->syntax '#f 'begin)
                                            (foldr (lambda (_%$%g4903349036%_
                                                            _%$%g4903449039%_)
                                                     (cons _%$%g4903349036%_
                                                           _%$%g4903449039%_))
                                                   '()
                                                   _%$%g4895149015%_))
                                      '()))
                          _%clauses48749%_)))
               (declare (not safe))
               (_%lp48744%_ _%rest48893%_ __tmp51895)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%__match5153851539%_
                                                      (lambda (_%$%e4895348977%_
                                                               _%$%hd4895448981%_
                                                               _%$%tl4895548984%_
                                                               _%__splice5144851449%_
                                                               _%$%target4895648987%_
                                                               _%$%tl4895848990%_)
                                                        (letrec ((_%$%loop4895948993%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4895748997%_ _%$%body4896349000%_)
                            (if (gx#stx-pair? _%$%hd4895748997%_)
                                (let ((_%$%e4896049002%_
                                       (gx#syntax-e _%$%hd4895748997%_)))
                                  (let ((_%$%lp-tl4896249009%_
                                         (##cdr _%$%e4896049002%_))
                                        (_%$%lp-hd4896149006%_
                                         (##car _%$%e4896049002%_)))
                                    (let ((__tmp51896
                                           (cons _%$%lp-hd4896149006%_
                                                 _%$%body4896349000%_)))
                                      (declare (not safe))
                                      (_%$%loop4895948993%_
                                       _%$%lp-tl4896249009%_
                                       __tmp51896))))
                                (let ((_%$%body4896449012%_
                                       (reverse _%$%body4896349000%_)))
                                  (let ((_%$%g4895149015%_
                                         _%$%body4896449012%_)
                                        (_%$%g4895249017%_ _%$%hd4895448981%_))
                                    (if (gx#underscore? _%$%g4895249017%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont5144651447%_
                                           _%$%g4895149015%_
                                           _%$%g4895249017%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4890048970%_)))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4895948993%_ _%$%target4895648987%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5153051531%_
                                                      (lambda (_%$%e4895348977%_
                                                               _%$%hd4895448981%_
                                                               _%$%tl4895548984%_)
                                                        (if (gx#stx-pair/null?
                                                             _%$%tl4895548984%_)
                                                            (let ((_%__splice5144851449%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-split-splice->vector
                            _%$%tl4895548984%_
                            '0)))
                      (let ((_%$%tl4895848990%_
                             (##vector-ref _%__splice5144851449%_ '1))
                            (_%$%target4895648987%_
                             (##vector-ref _%__splice5144851449%_ '0)))
                        (if (gx#stx-null? _%$%tl4895848990%_)
                            (let ()
                              (declare (not safe))
                              (_%__match5153851539%_
                               _%$%e4895348977%_
                               _%$%hd4895448981%_
                               _%$%tl4895548984%_
                               _%__splice5144851449%_
                               _%$%target4895648987%_
                               _%$%tl4895848990%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g4890048970%_)))))
                    (let () (declare (not safe)) (_%$%g4890048970%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5152451525%_
                                                      (lambda (_%$%e4893649049%_
                                                               _%$%hd4893749053%_
                                                               _%$%tl4893849056%_
                                                               _%$%e4893949059%_
                                                               _%$%hd4894049063%_
                                                               _%$%tl4894149066%_
                                                               _%__splice5144451445%_
                                                               _%$%target4894249069%_
                                                               _%$%tl4894449072%_)
                                                        (letrec ((_%$%loop4894549075%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4894349079%_ _%$%body4894949082%_)
                            (if (gx#stx-pair? _%$%hd4894349079%_)
                                (let ((_%$%e4894649084%_
                                       (gx#syntax-e _%$%hd4894349079%_)))
                                  (let ((_%$%lp-tl4894849091%_
                                         (##cdr _%$%e4894649084%_))
                                        (_%$%lp-hd4894749088%_
                                         (##car _%$%e4894649084%_)))
                                    (let ((__tmp51897
                                           (cons _%$%lp-hd4894749088%_
                                                 _%$%body4894949082%_)))
                                      (declare (not safe))
                                      (_%$%loop4894549075%_
                                       _%$%lp-tl4894849091%_
                                       __tmp51897))))
                                (let ((_%$%body4895049094%_
                                       (reverse _%$%body4894949082%_)))
                                  (let ((_%$%g4893449097%_
                                         _%$%body4895049094%_)
                                        (_%$%g4893549099%_ _%$%hd4894049063%_))
                                    (if (gx#identifier? _%$%g4893549099%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont5144251443%_
                                           _%$%g4893449097%_
                                           _%$%g4893549099%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match5153851539%_
                                           _%$%e4893649049%_
                                           _%$%hd4893749053%_
                                           _%$%tl4893849056%_
                                           _%__splice5144451445%_
                                           _%$%target4894249069%_
                                           _%$%tl4894449072%_)))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4894549075%_ _%$%target4894249069%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5151451515%_
                                                      (lambda (_%$%e4893649049%_
                                                               _%$%hd4893749053%_
                                                               _%$%tl4893849056%_
                                                               _%$%e4893949059%_
                                                               _%$%hd4894049063%_
                                                               _%$%tl4894149066%_)
                                                        (if (gx#stx-null?
                                                             _%$%tl4894149066%_)
                                                            (if (gx#stx-pair/null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl4893849056%_)
                        (let ((_%__splice5144451445%_
                               (gx#syntax-split-splice->vector
                                _%$%tl4893849056%_
                                '0)))
                          (let ((_%$%tl4894449072%_
                                 (##vector-ref _%__splice5144451445%_ '1))
                                (_%$%target4894249069%_
                                 (##vector-ref _%__splice5144451445%_ '0)))
                            (if (gx#stx-null? _%$%tl4894449072%_)
                                (let ()
                                  (declare (not safe))
                                  (_%__match5152451525%_
                                   _%$%e4893649049%_
                                   _%$%hd4893749053%_
                                   _%$%tl4893849056%_
                                   _%$%e4893949059%_
                                   _%$%hd4894049063%_
                                   _%$%tl4894149066%_
                                   _%__splice5144451445%_
                                   _%$%target4894249069%_
                                   _%$%tl4894449072%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4890048970%_)))))
                        (let () (declare (not safe)) (_%$%g4890048970%_)))
                    (let ()
                      (declare (not safe))
                      (_%__match5153051531%_
                       _%$%e4893649049%_
                       _%$%hd4893749053%_
                       _%$%tl4893849056%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5150251503%_
                                                      (lambda (_%$%e4891649131%_
                                                               _%$%hd4891749135%_
                                                               _%$%tl4891849138%_
                                                               _%$%e4891949141%_
                                                               _%$%hd4892049145%_
                                                               _%$%tl4892149148%_
                                                               _%$%e4892249151%_
                                                               _%$%hd4892349155%_
                                                               _%$%tl4892449158%_
                                                               _%__splice5144051441%_
                                                               _%$%target4892549161%_
                                                               _%$%tl4892749164%_)
                                                        (letrec ((_%$%loop4892849167%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4892649171%_ _%$%body4893249174%_)
                            (if (gx#stx-pair? _%$%hd4892649171%_)
                                (let ((_%$%e4892949176%_
                                       (gx#syntax-e _%$%hd4892649171%_)))
                                  (let ((_%$%lp-tl4893149183%_
                                         (##cdr _%$%e4892949176%_))
                                        (_%$%lp-hd4893049180%_
                                         (##car _%$%e4892949176%_)))
                                    (let ((__tmp51898
                                           (cons _%$%lp-hd4893049180%_
                                                 _%$%body4893249174%_)))
                                      (declare (not safe))
                                      (_%$%loop4892849167%_
                                       _%$%lp-tl4893149183%_
                                       __tmp51898))))
                                (let ((_%$%body4893349186%_
                                       (reverse _%$%body4893249174%_)))
                                  (let ((_%$%g4891349189%_
                                         _%$%body4893349186%_)
                                        (_%$%g4891449191%_ _%$%hd4892349155%_)
                                        (_%$%g4891549192%_ _%$%hd4892049145%_))
                                    (if (gx#identifier? _%$%g4891449191%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont5143851439%_
                                           _%$%g4891349189%_
                                           _%$%g4891449191%_
                                           _%$%g4891549192%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match5153851539%_
                                           _%$%e4891649131%_
                                           _%$%hd4891749135%_
                                           _%$%tl4891849138%_
                                           _%__splice5144051441%_
                                           _%$%target4892549161%_
                                           _%$%tl4892749164%_)))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4892849167%_ _%$%target4892549161%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5148051481%_
                                                      (lambda (_%$%e4891649131%_
                                                               _%$%hd4891749135%_
                                                               _%$%tl4891849138%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd4891749135%_)
                                                            (let ((_%$%e4891949141%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd4891749135%_)))
                      (let ((_%$%tl4892149148%_ (##cdr _%$%e4891949141%_))
                            (_%$%hd4892049145%_ (##car _%$%e4891949141%_)))
                        (if (gx#stx-pair? _%$%tl4892149148%_)
                            (let ((_%$%e4892249151%_
                                   (gx#syntax-e _%$%tl4892149148%_)))
                              (let ((_%$%tl4892449158%_
                                     (##cdr _%$%e4892249151%_))
                                    (_%$%hd4892349155%_
                                     (##car _%$%e4892249151%_)))
                                (if (gx#stx-null? _%$%tl4892449158%_)
                                    (if (gx#stx-pair/null? _%$%tl4891849138%_)
                                        (let ((_%__splice5144051441%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl4891849138%_
                                                '0)))
                                          (let ((_%$%tl4892749164%_
                                                 (##vector-ref
                                                  _%__splice5144051441%_
                                                  '1))
                                                (_%$%target4892549161%_
                                                 (##vector-ref
                                                  _%__splice5144051441%_
                                                  '0)))
                                            (if (gx#stx-null?
                                                 _%$%tl4892749164%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__match5150251503%_
                                                   _%$%e4891649131%_
                                                   _%$%hd4891749135%_
                                                   _%$%tl4891849138%_
                                                   _%$%e4891949141%_
                                                   _%$%hd4892049145%_
                                                   _%$%tl4892149148%_
                                                   _%$%e4892249151%_
                                                   _%$%hd4892349155%_
                                                   _%$%tl4892449158%_
                                                   _%__splice5144051441%_
                                                   _%$%target4892549161%_
                                                   _%$%tl4892749164%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4890048970%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4890048970%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5153051531%_
                                       _%$%e4891649131%_
                                       _%$%hd4891749135%_
                                       _%$%tl4891849138%_)))))
                            (let ()
                              (declare (not safe))
                              (_%__match5151451515%_
                               _%$%e4891649131%_
                               _%$%hd4891749135%_
                               _%$%tl4891849138%_
                               _%$%e4891949141%_
                               _%$%hd4892049145%_
                               _%$%tl4892149148%_)))))
                    (let ()
                      (declare (not safe))
                      (_%__match5153051531%_
                       _%$%e4891649131%_
                       _%$%hd4891749135%_
                       _%$%tl4891849138%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (gx#stx-pair?
                                                     _%__stx5143351435%_)
                                                    (let ((_%$%e4890449227%_
                                                           (gx#syntax-e
                                                            _%__stx5143351435%_)))
                                                      (let ((_%$%tl4890649234%_
                                                             (##cdr _%$%e4890449227%_))
                                                            (_%$%hd4890549231%_
                                                             (##car _%$%e4890449227%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl4890649234%_)
                                                            (let ((_%$%e4890749237%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl4890649234%_)))
                      (let ((_%$%tl4890949244%_ (##cdr _%$%e4890749237%_))
                            (_%$%hd4890849241%_ (##car _%$%e4890749237%_)))
                        (if (gx#identifier? _%$%hd4890849241%_)
                            (if (gx#free-identifier=?
                                 |gerbil/core/more-sugar[1]#_g51899_|
                                 _%$%hd4890849241%_)
                                (if (gx#stx-pair? _%$%tl4890949244%_)
                                    (let ((_%$%e4891049247%_
                                           (gx#syntax-e _%$%tl4890949244%_)))
                                      (let ((_%$%tl4891249254%_
                                             (##cdr _%$%e4891049247%_))
                                            (_%$%hd4891149251%_
                                             (##car _%$%e4891049247%_)))
                                        (if (gx#stx-null? _%$%tl4891249254%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont5143651437%_
                                               _%$%hd4891149251%_
                                               _%$%hd4890549231%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%__match5148051481%_
                                               _%$%e4890449227%_
                                               _%$%hd4890549231%_
                                               _%$%tl4890649234%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5148051481%_
                                       _%$%e4890449227%_
                                       _%$%hd4890549231%_
                                       _%$%tl4890649234%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%__match5148051481%_
                                   _%$%e4890449227%_
                                   _%$%hd4890549231%_
                                   _%$%tl4890649234%_)))
                            (let ()
                              (declare (not safe))
                              (_%__match5148051481%_
                               _%$%e4890449227%_
                               _%$%hd4890549231%_
                               _%$%tl4890649234%_)))))
                    (let ()
                      (declare (not safe))
                      (_%__match5148051481%_
                       _%$%e4890449227%_
                       _%$%hd4890549231%_
                       _%$%tl4890649234%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4890048970%_)))))))))
                                  (if (pair? _%$%rest4875048758%_)
                                      (let ((_%$%hd4875549282%_
                                             (##car _%$%rest4875048758%_))
                                            (_%$%tl4875649285%_
                                             (##cdr _%$%rest4875048758%_)))
                                        (let* ((_%hd49288%_ _%$%hd4875549282%_)
                                               (_%rest49291%_
                                                _%$%tl4875649285%_))
                                          (declare (not safe))
                                          (_%$%K4875449278%_
                                           _%rest49291%_
                                           _%hd49288%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else4875248889%_)))))))
                           (__tmp51900 (gx#genident)))
                      (declare (not safe))
                      (_%$%g4871649294%_ __tmp51900)))))
          (let* ((_%$%g4810148121%_
                  (lambda (_%$%g4810248117%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g4810248117%_)))
                 (_%$%g4810048709%_
                  (lambda (_%$%g4810248125%_)
                    (if (gx#stx-pair? _%$%g4810248125%_)
                        (let ((_%$%e4810448128%_
                               (gx#syntax-e _%$%g4810248125%_)))
                          (let ((_%$%hd4810548132%_ (##car _%$%e4810448128%_))
                                (_%$%tl4810648135%_ (##cdr _%$%e4810448128%_)))
                            (if (gx#stx-pair/null? _%$%tl4810648135%_)
                                (let ((_g51901_
                                       (gx#syntax-split-splice
                                        _%$%tl4810648135%_
                                        '0)))
                                  (begin
                                    (let ((_g51902_
                                           (if (##values? _g51901_)
                                               (##values-length _g51901_)
                                               1)))
                                      (if (not (##fx= _g51902_ 2))
                                          (error "Context expects 2 values"
                                                 _g51902_)))
                                    (let ((_%$%target4810748138%_
                                           (##values-ref _g51901_ 0))
                                          (_%$%tl4810948141%_
                                           (##values-ref _g51901_ 1)))
                                      (if (gx#stx-null? _%$%tl4810948141%_)
                                          (letrec ((_%$%loop4811048144%_
                                                    (lambda (_%$%hd4810848148%_
                                                             _%$%e4811448151%_)
                                                      (if (gx#stx-pair?
                                                           _%$%hd4810848148%_)
                                                          (let ((_%$%e4811148153%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%hd4810848148%_)))
                    (let ((_%$%lp-hd4811248157%_ (##car _%$%e4811148153%_))
                          (_%$%lp-tl4811348160%_ (##cdr _%$%e4811148153%_)))
                      (let ((__tmp51903
                             (cons _%$%lp-hd4811248157%_ _%$%e4811448151%_)))
                        (declare (not safe))
                        (_%$%loop4811048144%_
                         _%$%lp-tl4811348160%_
                         __tmp51903))))
                  (let ((_%$%e4811548163%_ (reverse _%$%e4811448151%_)))
                    (let _%lp48183%_ ((_%rest48186%_
                                       (foldr (lambda (_%$%g4870048703%_
                                                       _%$%g4870148706%_)
                                                (cons _%$%g4870048703%_
                                                      _%$%g4870148706%_))
                                              '()
                                              _%$%e4811548163%_))
                                      (_%body48188%_ '()))
                      (let* ((_%__stx5165951661%_ _%rest48186%_)
                             (_%$%g4819148203%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx5165951661%_))))
                        (let ((_%__kont5166251663%_
                               (lambda (_%$%g4819348231%_ _%$%g4819448233%_)
                                 (let* ((_%__stx5160751609%_ _%$%g4819448233%_)
                                        (_%$%g4825048283%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx5160751609%_))))
                                   (let ((_%__kont5161051611%_
                                          (lambda (_%$%g4825248670%_)
                                            (if (gx#stx-null?
                                                 _%$%g4819348231%_)
                                                (let ((__tmp51905
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%generate-thunk48096%_
                                                          _%body48188%_)))
                                                      (__tmp51904
                                                       (foldr (lambda (_%$%g4868448687%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g4868548690%_)
                        (cons _%$%g4868448687%_ _%$%g4868548690%_))
                      '()
                      _%$%g4825248670%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%generate-fini48098%_
                                                   __tmp51905
                                                   __tmp51904))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Misplaced finally clause"
                                                 _%stx48093%_))))
                                         (_%__kont5161451615%_
                                          (lambda (_%$%g4826548339%_)
                                            (let _%lp48356%_ ((_%rest48359%_
                                                               _%$%g4819348231%_)
                                                              (_%handlers48361%_
                                                               (cons (foldr (lambda (_%$%g4861648619%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                             _%$%g4861748622%_)
                                      (cons _%$%g4861648619%_
                                            _%$%g4861748622%_))
                                    '()
                                    _%$%g4826548339%_)
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%__stx5154151543%_
                                                      _%rest48359%_)
                                                     (_%$%g4836548405%_
                                                      (lambda ()
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%__stx5154151543%_))))
                                                (let ((_%__kont5154451545%_
                                                       (lambda (_%$%g4836748586%_
                                                                _%$%g4836848588%_)
                                                         (let ((__tmp51906
                                                                (cons (foldr (lambda (_%$%g4860448607%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              _%$%g4860548610%_)
                                       (cons _%$%g4860448607%_
                                             _%$%g4860548610%_))
                                     '()
                                     _%$%g4836848588%_)
                              _%handlers48361%_)))
                   (declare (not safe))
                   (_%lp48356%_ _%$%g4836748586%_ __tmp51906))))
              (_%__kont5154851549%_
               (lambda (_%$%g4838448471%_)
                 (let* ((_%$%g4849248500%_
                         (lambda (_%$%g4849348496%_)
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%$%g4849348496%_)))
                        (_%$%g4849148527%_
                         (lambda (_%$%g4849348504%_)
                           (let ((__tmp51908
                                  (cons (gx#datum->syntax '#f 'lambda)
                                        (cons '()
                                              (cons _%$%g4849348504%_ '()))))
                                 (__tmp51907
                                  (foldr (lambda (_%$%g4851848521%_
                                                  _%$%g4851948524%_)
                                           (cons _%$%g4851848521%_
                                                 _%$%g4851948524%_))
                                         '()
                                         _%$%g4838448471%_)))
                             (declare (not safe))
                             (_%generate-fini48098%_ __tmp51908 __tmp51907))))
                        (__tmp51909
                         (let ((__tmp51910
                                (let ()
                                  (declare (not safe))
                                  (_%generate-thunk48096%_ _%body48188%_))))
                           (declare (not safe))
                           (_%generate-catch48099%_
                            _%handlers48361%_
                            __tmp51910))))
                   (declare (not safe))
                   (_%$%g4849148527%_ __tmp51909))))
              (_%__kont5155251553%_
               (lambda ()
                 (let ((__tmp51911
                        (let ()
                          (declare (not safe))
                          (_%generate-thunk48096%_ _%body48188%_))))
                   (declare (not safe))
                   (_%generate-catch48099%_ _%handlers48361%_ __tmp51911)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%$%g4836448416%_
                                                          (lambda ()
                                                            (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%__stx5154151543%_)
                        (let () (declare (not safe)) (_%__kont5155251553%_))
                        (let () (declare (not safe)) (_%$%g4836548405%_)))))
                 (_%__match5160251603%_
                  (lambda (_%$%e4838548423%_
                           _%$%hd4838648427%_
                           _%$%tl4838748430%_
                           _%$%e4838848433%_
                           _%$%hd4838948437%_
                           _%$%tl4839048440%_
                           _%__splice5155051551%_
                           _%$%target4839148443%_
                           _%$%tl4839348446%_)
                    (letrec ((_%$%loop4839448449%_
                              (lambda (_%$%hd4839248453%_ _%$%fini4839848456%_)
                                (if (gx#stx-pair? _%$%hd4839248453%_)
                                    (let ((_%$%e4839548458%_
                                           (gx#syntax-e _%$%hd4839248453%_)))
                                      (let ((_%$%lp-tl4839748465%_
                                             (##cdr _%$%e4839548458%_))
                                            (_%$%lp-hd4839648462%_
                                             (##car _%$%e4839548458%_)))
                                        (let ((__tmp51912
                                               (cons _%$%lp-hd4839648462%_
                                                     _%$%fini4839848456%_)))
                                          (declare (not safe))
                                          (_%$%loop4839448449%_
                                           _%$%lp-tl4839748465%_
                                           __tmp51912))))
                                    (let ((_%$%fini4839948468%_
                                           (reverse _%$%fini4839848456%_)))
                                      (if (gx#stx-null? _%$%tl4838748430%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont5154851549%_
                                             _%$%fini4839948468%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4836548405%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop4839448449%_ _%$%target4839148443%_ '())))))
                 (_%__match5159251593%_
                  (lambda (_%$%e4838548423%_
                           _%$%hd4838648427%_
                           _%$%tl4838748430%_
                           _%$%e4838848433%_
                           _%$%hd4838948437%_
                           _%$%tl4839048440%_)
                    (if (gx#free-identifier=?
                         |gerbil/core/more-sugar[1]#_g51913_|
                         _%$%hd4838948437%_)
                        (if (gx#stx-pair/null? _%$%tl4839048440%_)
                            (let ((_%__splice5155051551%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl4839048440%_
                                    '0)))
                              (let ((_%$%tl4839348446%_
                                     (##vector-ref _%__splice5155051551%_ '1))
                                    (_%$%target4839148443%_
                                     (##vector-ref _%__splice5155051551%_ '0)))
                                (if (gx#stx-null? _%$%tl4839348446%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5160251603%_
                                       _%$%e4838548423%_
                                       _%$%hd4838648427%_
                                       _%$%tl4838748430%_
                                       _%$%e4838848433%_
                                       _%$%hd4838948437%_
                                       _%$%tl4839048440%_
                                       _%__splice5155051551%_
                                       _%$%target4839148443%_
                                       _%$%tl4839348446%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g4836548405%_)))))
                            (let () (declare (not safe)) (_%$%g4836548405%_)))
                        (let () (declare (not safe)) (_%$%g4836548405%_)))))
                 (_%__match5157851579%_
                  (lambda (_%$%e4836948538%_
                           _%$%hd4837048542%_
                           _%$%tl4837148545%_
                           _%$%e4837248548%_
                           _%$%hd4837348552%_
                           _%$%tl4837448555%_
                           _%__splice5154651547%_
                           _%$%target4837548558%_
                           _%$%tl4837748561%_)
                    (letrec ((_%$%loop4837848564%_
                              (lambda (_%$%hd4837648568%_
                                       _%$%handler4838248571%_)
                                (if (gx#stx-pair? _%$%hd4837648568%_)
                                    (let ((_%$%e4837948573%_
                                           (gx#syntax-e _%$%hd4837648568%_)))
                                      (let ((_%$%lp-tl4838148580%_
                                             (##cdr _%$%e4837948573%_))
                                            (_%$%lp-hd4838048577%_
                                             (##car _%$%e4837948573%_)))
                                        (let ((__tmp51914
                                               (cons _%$%lp-hd4838048577%_
                                                     _%$%handler4838248571%_)))
                                          (declare (not safe))
                                          (_%$%loop4837848564%_
                                           _%$%lp-tl4838148580%_
                                           __tmp51914))))
                                    (let ((_%$%handler4838348583%_
                                           (reverse _%$%handler4838248571%_)))
                                      (declare (not safe))
                                      (_%__kont5154451545%_
                                       _%$%tl4837148545%_
                                       _%$%handler4838348583%_))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop4837848564%_ _%$%target4837548558%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (gx#stx-pair?
                                                         _%__stx5154151543%_)
                                                        (let ((_%$%e4836948538%_
                                                               (gx#syntax-e
                                                                _%__stx5154151543%_)))
                                                          (let ((_%$%tl4837148545%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e4836948538%_))
                        (_%$%hd4837048542%_ (##car _%$%e4836948538%_)))
                    (if (gx#stx-pair? _%$%hd4837048542%_)
                        (let ((_%$%e4837248548%_
                               (gx#syntax-e _%$%hd4837048542%_)))
                          (let ((_%$%tl4837448555%_ (##cdr _%$%e4837248548%_))
                                (_%$%hd4837348552%_ (##car _%$%e4837248548%_)))
                            (if (gx#identifier? _%$%hd4837348552%_)
                                (if (gx#free-identifier=?
                                     |gerbil/core/more-sugar[1]#_g51915_|
                                     _%$%hd4837348552%_)
                                    (if (gx#stx-pair/null? _%$%tl4837448555%_)
                                        (let ((_%__splice5154651547%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl4837448555%_
                                                '0)))
                                          (let ((_%$%tl4837748561%_
                                                 (##vector-ref
                                                  _%__splice5154651547%_
                                                  '1))
                                                (_%$%target4837548558%_
                                                 (##vector-ref
                                                  _%__splice5154651547%_
                                                  '0)))
                                            (if (gx#stx-null?
                                                 _%$%tl4837748561%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__match5157851579%_
                                                   _%$%e4836948538%_
                                                   _%$%hd4837048542%_
                                                   _%$%tl4837148545%_
                                                   _%$%e4837248548%_
                                                   _%$%hd4837348552%_
                                                   _%$%tl4837448555%_
                                                   _%__splice5154651547%_
                                                   _%$%target4837548558%_
                                                   _%$%tl4837748561%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4836548405%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4836548405%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5159251593%_
                                       _%$%e4836948538%_
                                       _%$%hd4837048542%_
                                       _%$%tl4837148545%_
                                       _%$%e4837248548%_
                                       _%$%hd4837348552%_
                                       _%$%tl4837448555%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4836548405%_)))))
                        (let () (declare (not safe)) (_%$%g4836548405%_)))))
                (let () (declare (not safe)) (_%$%g4836448416%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (_%__kont5161851619%_
                                          (lambda ()
                                            (let ((__tmp51916
                                                   (cons _%$%g4819448233%_
                                                         _%body48188%_)))
                                              (declare (not safe))
                                              (_%lp48183%_
                                               _%$%g4819348231%_
                                               __tmp51916)))))
                                     (let* ((_%__match5165651657%_
                                             (lambda (_%$%e4826648301%_
                                                      _%$%hd4826748305%_
                                                      _%$%tl4826848308%_
                                                      _%__splice5161651617%_
                                                      _%$%target4826948311%_
                                                      _%$%tl4827148314%_)
                                               (letrec ((_%$%loop4827248317%_
                                                         (lambda (_%$%hd4827048321%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%handler4827648324%_)
                   (if (gx#stx-pair? _%$%hd4827048321%_)
                       (let ((_%$%e4827348326%_
                              (gx#syntax-e _%$%hd4827048321%_)))
                         (let ((_%$%lp-tl4827548333%_
                                (##cdr _%$%e4827348326%_))
                               (_%$%lp-hd4827448330%_
                                (##car _%$%e4827348326%_)))
                           (let ((__tmp51917
                                  (cons _%$%lp-hd4827448330%_
                                        _%$%handler4827648324%_)))
                             (declare (not safe))
                             (_%$%loop4827248317%_
                              _%$%lp-tl4827548333%_
                              __tmp51917))))
                       (let ((_%$%handler4827748336%_
                              (reverse _%$%handler4827648324%_)))
                         (declare (not safe))
                         (_%__kont5161451615%_ _%$%handler4827748336%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop4827248317%_
                                                    _%$%target4826948311%_
                                                    '())))))
                                            (_%__match5164651647%_
                                             (lambda (_%$%e4826648301%_
                                                      _%$%hd4826748305%_
                                                      _%$%tl4826848308%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/more-sugar[1]#_g51918_|
                                                    _%$%hd4826748305%_)
                                                   (if (gx#stx-pair/null?
                                                        _%$%tl4826848308%_)
                                                       (let ((_%__splice5161651617%_
                                                              (gx#syntax-split-splice->vector
                                                               _%$%tl4826848308%_
                                                               '0)))
                                                         (let ((_%$%tl4827148314%_
                                                                (##vector-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%__splice5161651617%_
                         '1))
                       (_%$%target4826948311%_
                        (##vector-ref _%__splice5161651617%_ '0)))
                   (if (gx#stx-null? _%$%tl4827148314%_)
                       (let ()
                         (declare (not safe))
                         (_%__match5165651657%_
                          _%$%e4826648301%_
                          _%$%hd4826748305%_
                          _%$%tl4826848308%_
                          _%__splice5161651617%_
                          _%$%target4826948311%_
                          _%$%tl4827148314%_))
                       (let () (declare (not safe)) (_%__kont5161851619%_)))))
               (let () (declare (not safe)) (_%__kont5161851619%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5161851619%_)))))
                                            (_%__match5163851639%_
                                             (lambda (_%$%e4825348632%_
                                                      _%$%hd4825448636%_
                                                      _%$%tl4825548639%_
                                                      _%__splice5161251613%_
                                                      _%$%target4825648642%_
                                                      _%$%tl4825848645%_)
                                               (letrec ((_%$%loop4825948648%_
                                                         (lambda (_%$%hd4825748652%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%fini4826348655%_)
                   (if (gx#stx-pair? _%$%hd4825748652%_)
                       (let ((_%$%e4826048657%_
                              (gx#syntax-e _%$%hd4825748652%_)))
                         (let ((_%$%lp-tl4826248664%_
                                (##cdr _%$%e4826048657%_))
                               (_%$%lp-hd4826148661%_
                                (##car _%$%e4826048657%_)))
                           (let ((__tmp51919
                                  (cons _%$%lp-hd4826148661%_
                                        _%$%fini4826348655%_)))
                             (declare (not safe))
                             (_%$%loop4825948648%_
                              _%$%lp-tl4826248664%_
                              __tmp51919))))
                       (let ((_%$%fini4826448667%_
                              (reverse _%$%fini4826348655%_)))
                         (declare (not safe))
                         (_%__kont5161051611%_ _%$%fini4826448667%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop4825948648%_
                                                    _%$%target4825648642%_
                                                    '()))))))
                                       (if (gx#stx-pair? _%__stx5160751609%_)
                                           (let ((_%$%e4825348632%_
                                                  (gx#syntax-e
                                                   _%__stx5160751609%_)))
                                             (let ((_%$%tl4825548639%_
                                                    (##cdr _%$%e4825348632%_))
                                                   (_%$%hd4825448636%_
                                                    (##car _%$%e4825348632%_)))
                                               (if (gx#identifier?
                                                    _%$%hd4825448636%_)
                                                   (if (gx#free-identifier=?
                                                        |gerbil/core/more-sugar[1]#_g51920_|
                                                        _%$%hd4825448636%_)
                                                       (if (gx#stx-pair/null?
                                                            _%$%tl4825548639%_)
                                                           (let ((_%__splice5161251613%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-split-splice->vector
                           _%$%tl4825548639%_
                           '0)))
                     (let ((_%$%tl4825848645%_
                            (##vector-ref _%__splice5161251613%_ '1))
                           (_%$%target4825648642%_
                            (##vector-ref _%__splice5161251613%_ '0)))
                       (if (gx#stx-null? _%$%tl4825848645%_)
                           (let ()
                             (declare (not safe))
                             (_%__match5163851639%_
                              _%$%e4825348632%_
                              _%$%hd4825448636%_
                              _%$%tl4825548639%_
                              _%__splice5161251613%_
                              _%$%target4825648642%_
                              _%$%tl4825848645%_))
                           (let ()
                             (declare (not safe))
                             (_%__kont5161851619%_)))))
                   (let () (declare (not safe)) (_%__kont5161851619%_)))
               (let ()
                 (declare (not safe))
                 (_%__match5164651647%_
                  _%$%e4825348632%_
                  _%$%hd4825448636%_
                  _%$%tl4825548639%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5161851619%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%__kont5161851619%_))))))))
                              (_%__kont5166451665%_
                               (lambda ()
                                 (cons 'begin (reverse _%body48188%_)))))
                          (let ((_%$%g4819048214%_
                                 (lambda ()
                                   (if (gx#stx-null? _%__stx5165951661%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%__kont5166451665%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g4819148203%_))))))
                            (if (gx#stx-pair? _%__stx5165951661%_)
                                (let ((_%$%e4819548221%_
                                       (gx#syntax-e _%__stx5165951661%_)))
                                  (let ((_%$%tl4819748228%_
                                         (##cdr _%$%e4819548221%_))
                                        (_%$%hd4819648225%_
                                         (##car _%$%e4819548221%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont5166251663%_
                                       _%$%tl4819748228%_
                                       _%$%hd4819648225%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4819048214%_))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop4811048144%_
                                               _%$%target4810748138%_
                                               '())))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4810148121%_
                                             _%$%g4810248125%_))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4810148121%_ _%$%g4810248125%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4810148121%_ _%$%g4810248125%_))))))
            (declare (not safe))
            (_%$%g4810048709%_ _%stx48093%_)))))
    (define |gerbil/core/more-sugar[:0:]#spawn!|
      (lambda (_%$stx49509%_)
        (let* ((_%$%g4951349537%_
                (lambda (_%$%g4951449533%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4951449533%_)))
               (_%$%g4951249620%_
                (lambda (_%$%g4951449541%_)
                  (if (gx#stx-pair? _%$%g4951449541%_)
                      (let ((_%$%e4951749544%_
                             (gx#syntax-e _%$%g4951449541%_)))
                        (let ((_%$%hd4951849548%_ (##car _%$%e4951749544%_))
                              (_%$%tl4951949551%_ (##cdr _%$%e4951749544%_)))
                          (if (gx#stx-pair? _%$%tl4951949551%_)
                              (let ((_%$%e4952049554%_
                                     (gx#syntax-e _%$%tl4951949551%_)))
                                (let ((_%$%hd4952149558%_
                                       (##car _%$%e4952049554%_))
                                      (_%$%tl4952249561%_
                                       (##cdr _%$%e4952049554%_)))
                                  (if (gx#stx-pair/null? _%$%tl4952249561%_)
                                      (let ((_g51921_
                                             (gx#syntax-split-splice
                                              _%$%tl4952249561%_
                                              '0)))
                                        (begin
                                          (let ((_g51922_
                                                 (if (##values? _g51921_)
                                                     (##values-length _g51921_)
                                                     1)))
                                            (if (not (##fx= _g51922_ 2))
                                                (error "Context expects 2 values"
                                                       _g51922_)))
                                          (let ((_%$%target4952349564%_
                                                 (##values-ref _g51921_ 0))
                                                (_%$%tl4952549567%_
                                                 (##values-ref _g51921_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4952549567%_)
                                                (letrec ((_%$%loop4952649570%_
                                                          (lambda (_%$%hd4952449574%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%rest4953049577%_)
                    (if (gx#stx-pair? _%$%hd4952449574%_)
                        (let ((_%$%e4952749579%_
                               (gx#syntax-e _%$%hd4952449574%_)))
                          (let ((_%$%lp-hd4952849583%_
                                 (##car _%$%e4952749579%_))
                                (_%$%lp-tl4952949586%_
                                 (##cdr _%$%e4952749579%_)))
                            (let ((__tmp51923
                                   (cons _%$%lp-hd4952849583%_
                                         _%$%rest4953049577%_)))
                              (declare (not safe))
                              (_%$%loop4952649570%_
                               _%$%lp-tl4952949586%_
                               __tmp51923))))
                        (let ((_%$%rest4953149589%_
                               (reverse _%$%rest4953049577%_)))
                          (cons (gx#datum->syntax '#f 'spawn)
                                (cons (cons (gx#datum->syntax '#f 'lambda)
                                            (cons '()
                                                  (cons _%$%hd4952149558%_
                                                        (foldr (lambda (_%$%g4961149614%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g4961249617%_)
                         (cons _%$%g4961149614%_ _%$%g4961249617%_))
                       '()
                       _%$%rest4953149589%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4952649570%_
                                                     _%$%target4952349564%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4951349537%_
                                                   _%$%g4951449541%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4951349537%_
                                         _%$%g4951449541%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4951349537%_ _%$%g4951449541%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4951349537%_ _%$%g4951449541%_))))))
          (declare (not safe))
          (_%$%g4951249620%_ _%$stx49509%_))))
    (define |gerbil/core/more-sugar[:0:]#hash|
      (lambda (_%$stx49625%_)
        (let* ((_%$%g4962949658%_
                (lambda (_%$%g4963049654%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4963049654%_)))
               (_%$%g4962849754%_
                (lambda (_%$%g4963049662%_)
                  (if (gx#stx-pair? _%$%g4963049662%_)
                      (let ((_%$%e4963349665%_
                             (gx#syntax-e _%$%g4963049662%_)))
                        (let ((_%$%hd4963449669%_ (##car _%$%e4963349665%_))
                              (_%$%tl4963549672%_ (##cdr _%$%e4963349665%_)))
                          (if (gx#stx-pair/null? _%$%tl4963549672%_)
                              (let ((_g51924_
                                     (gx#syntax-split-splice
                                      _%$%tl4963549672%_
                                      '0)))
                                (begin
                                  (let ((_g51925_
                                         (if (##values? _g51924_)
                                             (##values-length _g51924_)
                                             1)))
                                    (if (not (##fx= _g51925_ 2))
                                        (error "Context expects 2 values"
                                               _g51925_)))
                                  (let ((_%$%target4963649675%_
                                         (##values-ref _g51924_ 0))
                                        (_%$%tl4963849678%_
                                         (##values-ref _g51924_ 1)))
                                    (if (gx#stx-null? _%$%tl4963849678%_)
                                        (letrec ((_%$%loop4963949681%_
                                                  (lambda (_%$%hd4963749685%_
                                                           _%$%val4964349688%_
                                                           _%$%key4964449689%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd4963749685%_)
                                                        (let ((_%$%e4964049691%_
                                                               (gx#syntax-e
                                                                _%$%hd4963749685%_)))
                                                          (let ((_%$%lp-hd4964149695%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4964049691%_))
                        (_%$%lp-tl4964249698%_ (##cdr _%$%e4964049691%_)))
                    (if (gx#stx-pair? _%$%lp-hd4964149695%_)
                        (let ((_%$%e4964749701%_
                               (gx#syntax-e _%$%lp-hd4964149695%_)))
                          (let ((_%$%hd4964849705%_ (##car _%$%e4964749701%_))
                                (_%$%tl4964949708%_ (##cdr _%$%e4964749701%_)))
                            (if (gx#stx-pair? _%$%tl4964949708%_)
                                (let ((_%$%e4965049711%_
                                       (gx#syntax-e _%$%tl4964949708%_)))
                                  (let ((_%$%hd4965149715%_
                                         (##car _%$%e4965049711%_))
                                        (_%$%tl4965249718%_
                                         (##cdr _%$%e4965049711%_)))
                                    (if (gx#stx-null? _%$%tl4965249718%_)
                                        (let ((__tmp51927
                                               (cons _%$%hd4965149715%_
                                                     _%$%val4964349688%_))
                                              (__tmp51926
                                               (cons _%$%hd4964849705%_
                                                     _%$%key4964449689%_)))
                                          (declare (not safe))
                                          (_%$%loop4963949681%_
                                           _%$%lp-tl4964249698%_
                                           __tmp51927
                                           __tmp51926))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4962949658%_
                                           _%$%g4963049662%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4962949658%_ _%$%g4963049662%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4962949658%_ _%$%g4963049662%_)))))
                (let ((_%$%val4964549721%_ (reverse _%$%val4964349688%_))
                      (_%$%key4964649723%_ (reverse _%$%key4964449689%_)))
                  (cons (gx#datum->syntax '#f '~hash-table)
                        (cons (gx#datum->syntax '#f 'make-hash-table)
                              (begin
                                (gx#syntax-check-splice-targets
                                 _%$%val4964549721%_
                                 _%$%key4964649723%_)
                                (foldr (lambda (_%$%g4974249746%_
                                                _%$%g4974349749%_
                                                _%$%g4974449751%_)
                                         (cons (cons _%$%g4974349749%_
                                                     (cons _%$%g4974249746%_
                                                           '()))
                                               _%$%g4974449751%_))
                                       '()
                                       _%$%val4964549721%_
                                       _%$%key4964649723%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop4963949681%_
                                             _%$%target4963649675%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4962949658%_
                                           _%$%g4963049662%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4962949658%_ _%$%g4963049662%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4962949658%_ _%$%g4963049662%_))))))
          (declare (not safe))
          (_%$%g4962849754%_ _%$stx49625%_))))
    (define |gerbil/core/more-sugar[:0:]#hash-eq|
      (lambda (_%$stx49759%_)
        (let* ((_%$%g4976349792%_
                (lambda (_%$%g4976449788%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4976449788%_)))
               (_%$%g4976249888%_
                (lambda (_%$%g4976449796%_)
                  (if (gx#stx-pair? _%$%g4976449796%_)
                      (let ((_%$%e4976749799%_
                             (gx#syntax-e _%$%g4976449796%_)))
                        (let ((_%$%hd4976849803%_ (##car _%$%e4976749799%_))
                              (_%$%tl4976949806%_ (##cdr _%$%e4976749799%_)))
                          (if (gx#stx-pair/null? _%$%tl4976949806%_)
                              (let ((_g51928_
                                     (gx#syntax-split-splice
                                      _%$%tl4976949806%_
                                      '0)))
                                (begin
                                  (let ((_g51929_
                                         (if (##values? _g51928_)
                                             (##values-length _g51928_)
                                             1)))
                                    (if (not (##fx= _g51929_ 2))
                                        (error "Context expects 2 values"
                                               _g51929_)))
                                  (let ((_%$%target4977049809%_
                                         (##values-ref _g51928_ 0))
                                        (_%$%tl4977249812%_
                                         (##values-ref _g51928_ 1)))
                                    (if (gx#stx-null? _%$%tl4977249812%_)
                                        (letrec ((_%$%loop4977349815%_
                                                  (lambda (_%$%hd4977149819%_
                                                           _%$%val4977749822%_
                                                           _%$%key4977849823%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd4977149819%_)
                                                        (let ((_%$%e4977449825%_
                                                               (gx#syntax-e
                                                                _%$%hd4977149819%_)))
                                                          (let ((_%$%lp-hd4977549829%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4977449825%_))
                        (_%$%lp-tl4977649832%_ (##cdr _%$%e4977449825%_)))
                    (if (gx#stx-pair? _%$%lp-hd4977549829%_)
                        (let ((_%$%e4978149835%_
                               (gx#syntax-e _%$%lp-hd4977549829%_)))
                          (let ((_%$%hd4978249839%_ (##car _%$%e4978149835%_))
                                (_%$%tl4978349842%_ (##cdr _%$%e4978149835%_)))
                            (if (gx#stx-pair? _%$%tl4978349842%_)
                                (let ((_%$%e4978449845%_
                                       (gx#syntax-e _%$%tl4978349842%_)))
                                  (let ((_%$%hd4978549849%_
                                         (##car _%$%e4978449845%_))
                                        (_%$%tl4978649852%_
                                         (##cdr _%$%e4978449845%_)))
                                    (if (gx#stx-null? _%$%tl4978649852%_)
                                        (let ((__tmp51931
                                               (cons _%$%hd4978549849%_
                                                     _%$%val4977749822%_))
                                              (__tmp51930
                                               (cons _%$%hd4978249839%_
                                                     _%$%key4977849823%_)))
                                          (declare (not safe))
                                          (_%$%loop4977349815%_
                                           _%$%lp-tl4977649832%_
                                           __tmp51931
                                           __tmp51930))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4976349792%_
                                           _%$%g4976449796%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4976349792%_ _%$%g4976449796%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4976349792%_ _%$%g4976449796%_)))))
                (let ((_%$%val4977949855%_ (reverse _%$%val4977749822%_))
                      (_%$%key4978049857%_ (reverse _%$%key4977849823%_)))
                  (cons (gx#datum->syntax '#f '~hash-table)
                        (cons (gx#datum->syntax '#f 'make-hash-table-eq)
                              (begin
                                (gx#syntax-check-splice-targets
                                 _%$%val4977949855%_
                                 _%$%key4978049857%_)
                                (foldr (lambda (_%$%g4987649880%_
                                                _%$%g4987749883%_
                                                _%$%g4987849885%_)
                                         (cons (cons _%$%g4987749883%_
                                                     (cons _%$%g4987649880%_
                                                           '()))
                                               _%$%g4987849885%_))
                                       '()
                                       _%$%val4977949855%_
                                       _%$%key4978049857%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop4977349815%_
                                             _%$%target4977049809%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4976349792%_
                                           _%$%g4976449796%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4976349792%_ _%$%g4976449796%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4976349792%_ _%$%g4976449796%_))))))
          (declare (not safe))
          (_%$%g4976249888%_ _%$stx49759%_))))
    (define |gerbil/core/more-sugar[:0:]#hash-eqv|
      (lambda (_%$stx49893%_)
        (let* ((_%$%g4989749926%_
                (lambda (_%$%g4989849922%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4989849922%_)))
               (_%$%g4989650022%_
                (lambda (_%$%g4989849930%_)
                  (if (gx#stx-pair? _%$%g4989849930%_)
                      (let ((_%$%e4990149933%_
                             (gx#syntax-e _%$%g4989849930%_)))
                        (let ((_%$%hd4990249937%_ (##car _%$%e4990149933%_))
                              (_%$%tl4990349940%_ (##cdr _%$%e4990149933%_)))
                          (if (gx#stx-pair/null? _%$%tl4990349940%_)
                              (let ((_g51932_
                                     (gx#syntax-split-splice
                                      _%$%tl4990349940%_
                                      '0)))
                                (begin
                                  (let ((_g51933_
                                         (if (##values? _g51932_)
                                             (##values-length _g51932_)
                                             1)))
                                    (if (not (##fx= _g51933_ 2))
                                        (error "Context expects 2 values"
                                               _g51933_)))
                                  (let ((_%$%target4990449943%_
                                         (##values-ref _g51932_ 0))
                                        (_%$%tl4990649946%_
                                         (##values-ref _g51932_ 1)))
                                    (if (gx#stx-null? _%$%tl4990649946%_)
                                        (letrec ((_%$%loop4990749949%_
                                                  (lambda (_%$%hd4990549953%_
                                                           _%$%val4991149956%_
                                                           _%$%key4991249957%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd4990549953%_)
                                                        (let ((_%$%e4990849959%_
                                                               (gx#syntax-e
                                                                _%$%hd4990549953%_)))
                                                          (let ((_%$%lp-hd4990949963%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4990849959%_))
                        (_%$%lp-tl4991049966%_ (##cdr _%$%e4990849959%_)))
                    (if (gx#stx-pair? _%$%lp-hd4990949963%_)
                        (let ((_%$%e4991549969%_
                               (gx#syntax-e _%$%lp-hd4990949963%_)))
                          (let ((_%$%hd4991649973%_ (##car _%$%e4991549969%_))
                                (_%$%tl4991749976%_ (##cdr _%$%e4991549969%_)))
                            (if (gx#stx-pair? _%$%tl4991749976%_)
                                (let ((_%$%e4991849979%_
                                       (gx#syntax-e _%$%tl4991749976%_)))
                                  (let ((_%$%hd4991949983%_
                                         (##car _%$%e4991849979%_))
                                        (_%$%tl4992049986%_
                                         (##cdr _%$%e4991849979%_)))
                                    (if (gx#stx-null? _%$%tl4992049986%_)
                                        (let ((__tmp51935
                                               (cons _%$%hd4991949983%_
                                                     _%$%val4991149956%_))
                                              (__tmp51934
                                               (cons _%$%hd4991649973%_
                                                     _%$%key4991249957%_)))
                                          (declare (not safe))
                                          (_%$%loop4990749949%_
                                           _%$%lp-tl4991049966%_
                                           __tmp51935
                                           __tmp51934))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4989749926%_
                                           _%$%g4989849930%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4989749926%_ _%$%g4989849930%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4989749926%_ _%$%g4989849930%_)))))
                (let ((_%$%val4991349989%_ (reverse _%$%val4991149956%_))
                      (_%$%key4991449991%_ (reverse _%$%key4991249957%_)))
                  (cons (gx#datum->syntax '#f '~hash-table)
                        (cons (gx#datum->syntax '#f 'make-hash-table-eqv)
                              (begin
                                (gx#syntax-check-splice-targets
                                 _%$%val4991349989%_
                                 _%$%key4991449991%_)
                                (foldr (lambda (_%$%g5001050014%_
                                                _%$%g5001150017%_
                                                _%$%g5001250019%_)
                                         (cons (cons _%$%g5001150017%_
                                                     (cons _%$%g5001050014%_
                                                           '()))
                                               _%$%g5001250019%_))
                                       '()
                                       _%$%val4991349989%_
                                       _%$%key4991449991%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop4990749949%_
                                             _%$%target4990449943%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4989749926%_
                                           _%$%g4989849930%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4989749926%_ _%$%g4989849930%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4989749926%_ _%$%g4989849930%_))))))
          (declare (not safe))
          (_%$%g4989650022%_ _%$stx49893%_))))
    (define |gerbil/core/more-sugar[:0:]#~hash-table|
      (lambda (_%stx50027%_)
        (let* ((_%$%g5003050054%_
                (lambda (_%$%g5003150050%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5003150050%_)))
               (_%$%g5002950295%_
                (lambda (_%$%g5003150058%_)
                  (if (gx#stx-pair? _%$%g5003150058%_)
                      (let ((_%$%e5003450061%_
                             (gx#syntax-e _%$%g5003150058%_)))
                        (let ((_%$%hd5003550065%_ (##car _%$%e5003450061%_))
                              (_%$%tl5003650068%_ (##cdr _%$%e5003450061%_)))
                          (if (gx#stx-pair? _%$%tl5003650068%_)
                              (let ((_%$%e5003750071%_
                                     (gx#syntax-e _%$%tl5003650068%_)))
                                (let ((_%$%hd5003850075%_
                                       (##car _%$%e5003750071%_))
                                      (_%$%tl5003950078%_
                                       (##cdr _%$%e5003750071%_)))
                                  (if (gx#stx-pair/null? _%$%tl5003950078%_)
                                      (let ((_g51936_
                                             (gx#syntax-split-splice
                                              _%$%tl5003950078%_
                                              '0)))
                                        (begin
                                          (let ((_g51937_
                                                 (if (##values? _g51936_)
                                                     (##values-length _g51936_)
                                                     1)))
                                            (if (not (##fx= _g51937_ 2))
                                                (error "Context expects 2 values"
                                                       _g51937_)))
                                          (let ((_%$%target5004050081%_
                                                 (##values-ref _g51936_ 0))
                                                (_%$%tl5004250084%_
                                                 (##values-ref _g51936_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl5004250084%_)
                                                (letrec ((_%$%loop5004350087%_
                                                          (lambda (_%$%hd5004150091%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%entry5004750094%_)
                    (if (gx#stx-pair? _%$%hd5004150091%_)
                        (let ((_%$%e5004450096%_
                               (gx#syntax-e _%$%hd5004150091%_)))
                          (let ((_%$%lp-hd5004550100%_
                                 (##car _%$%e5004450096%_))
                                (_%$%lp-tl5004650103%_
                                 (##cdr _%$%e5004450096%_)))
                            (let ((__tmp51938
                                   (cons _%$%lp-hd5004550100%_
                                         _%$%entry5004750094%_)))
                              (declare (not safe))
                              (_%$%loop5004350087%_
                               _%$%lp-tl5004650103%_
                               __tmp51938))))
                        (let* ((_%$%entry5004850106%_
                                (reverse _%$%entry5004750094%_))
                               (_%$%g5012950137%_
                                (lambda (_%$%g5013050133%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g5013050133%_)))
                               (_%$%g5012850283%_
                                (lambda (_%$%g5013050141%_)
                                  (let* ((_%$%g5015650182%_
                                          (lambda (_%$%g5015750178%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g5015750178%_)))
                                         (_%$%g5015550271%_
                                          (lambda (_%$%g5015750186%_)
                                            (if (gx#stx-pair/null?
                                                 _%$%g5015750186%_)
                                                (let ((_g51939_
                                                       (gx#syntax-split-splice
                                                        _%$%g5015750186%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g51940_
                                                           (if (##values?
                                                                _g51939_)
                                                               (##values-length
                                                                _g51939_)
                                                               1)))
                                                      (if (not (##fx= _g51940_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g51940_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target5016050189%_
                                                           (##values-ref
                                                            _g51939_
                                                            0))
                                                          (_%$%tl5016250192%_
                                                           (##values-ref
                                                            _g51939_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl5016250192%_)
                                                          (letrec ((_%$%loop5016350195%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd5016150199%_
                                     _%$%val5016750202%_
                                     _%$%key5016850203%_)
                              (if (gx#stx-pair? _%$%hd5016150199%_)
                                  (let ((_%$%e5016450205%_
                                         (gx#syntax-e _%$%hd5016150199%_)))
                                    (let ((_%$%lp-hd5016550209%_
                                           (##car _%$%e5016450205%_))
                                          (_%$%lp-tl5016650212%_
                                           (##cdr _%$%e5016450205%_)))
                                      (if (gx#stx-pair? _%$%lp-hd5016550209%_)
                                          (let ((_%$%e5017150215%_
                                                 (gx#syntax-e
                                                  _%$%lp-hd5016550209%_)))
                                            (let ((_%$%hd5017250219%_
                                                   (##car _%$%e5017150215%_))
                                                  (_%$%tl5017350222%_
                                                   (##cdr _%$%e5017150215%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl5017350222%_)
                                                  (let ((_%$%e5017450225%_
                                                         (gx#syntax-e
                                                          _%$%tl5017350222%_)))
                                                    (let ((_%$%hd5017550229%_
                                                           (##car _%$%e5017450225%_))
                                                          (_%$%tl5017650232%_
                                                           (##cdr _%$%e5017450225%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl5017650232%_)
                                                          (let ((__tmp51942
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%hd5017550229%_ _%$%val5016750202%_))
                        (__tmp51941
                         (cons _%$%hd5017250219%_ _%$%key5016850203%_)))
                    (declare (not safe))
                    (_%$%loop5016350195%_
                     _%$%lp-tl5016650212%_
                     __tmp51942
                     __tmp51941))
                  (let ()
                    (declare (not safe))
                    (_%$%g5015650182%_ _%$%g5015750186%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g5015650182%_
                                                     _%$%g5015750186%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g5015650182%_
                                             _%$%g5015750186%_)))))
                                  (let ((_%$%val5016950235%_
                                         (reverse _%$%val5016750202%_))
                                        (_%$%key5017050237%_
                                         (reverse _%$%key5016850203%_)))
                                    (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'ht)
                                                      (cons (cons _%$%hd5003850075%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons 'size: (cons _%$%g5013050141%_ '())))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (begin
                                                  (gx#syntax-check-splice-targets
                                                   _%$%val5016950235%_
                                                   _%$%key5017050237%_)
                                                  (foldr (lambda (_%$%g5025950263%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g5026050266%_
                          _%$%g5026150268%_)
                   (cons (cons (gx#datum->syntax '#f 'hash-put!)
                               (cons (gx#datum->syntax '#f 'ht)
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'quasiquote)
                                                 (cons _%$%g5026050266%_ '()))
                                           (cons _%$%g5025950263%_ '()))))
                         _%$%g5026150268%_))
                 (cons (gx#datum->syntax '#f 'ht) '())
                 _%$%val5016950235%_
                 _%$%key5017050237%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    (let ()
                      (declare (not safe))
                      (_%$%loop5016350195%_ _%$%target5016050189%_ '() '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g5015650182%_ _%$%g5015750186%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g5015650182%_
                                                   _%$%g5015750186%_)))))
                                         (__tmp51943
                                          (foldr (lambda (_%$%g5027450277%_
                                                          _%$%g5027550280%_)
                                                   (cons _%$%g5027450277%_
                                                         _%$%g5027550280%_))
                                                 '()
                                                 _%$%entry5004850106%_)))
                                    (declare (not safe))
                                    (_%$%g5015550271%_ __tmp51943))))
                               (__tmp51944
                                (gx#stx-length
                                 (foldr (lambda (_%$%g5028650289%_
                                                 _%$%g5028750292%_)
                                          (cons _%$%g5028650289%_
                                                _%$%g5028750292%_))
                                        '()
                                        _%$%entry5004850106%_))))
                          (declare (not safe))
                          (_%$%g5012850283%_ __tmp51944))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop5004350087%_
                                                     _%$%target5004050081%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g5003050054%_
                                                   _%$%g5003150058%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5003050054%_
                                         _%$%g5003150058%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5003050054%_ _%$%g5003150058%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5003050054%_ _%$%g5003150058%_))))))
          (declare (not safe))
          (_%$%g5002950295%_ _%stx50027%_))))
    (define |gerbil/core/more-sugar[:0:]#@bytes|
      (lambda (_%stx50301%_)
        (let* ((_%$%g5030450318%_
                (lambda (_%$%g5030550314%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5030550314%_)))
               (_%$%g5030350390%_
                (lambda (_%$%g5030550322%_)
                  (if (gx#stx-pair? _%$%g5030550322%_)
                      (let ((_%$%e5030750325%_
                             (gx#syntax-e _%$%g5030550322%_)))
                        (let ((_%$%hd5030850329%_ (##car _%$%e5030750325%_))
                              (_%$%tl5030950332%_ (##cdr _%$%e5030750325%_)))
                          (if (gx#stx-pair? _%$%tl5030950332%_)
                              (let ((_%$%e5031050335%_
                                     (gx#syntax-e _%$%tl5030950332%_)))
                                (let ((_%$%hd5031150339%_
                                       (##car _%$%e5031050335%_))
                                      (_%$%tl5031250342%_
                                       (##cdr _%$%e5031050335%_)))
                                  (if (gx#stx-null? _%$%tl5031250342%_)
                                      (if (gx#stx-string? _%$%hd5031150339%_)
                                          (let* ((_%$%g5035950367%_
                                                  (lambda (_%$%g5036050363%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g5036050363%_)))
                                                 (_%$%g5035850386%_
                                                  (lambda (_%$%g5036050371%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%g5036050371%_
                                                                '()))))
                                                 (__tmp51945
                                                  (string->bytes
                                                   (gx#stx-e
                                                    _%$%hd5031150339%_))))
                                            (declare (not safe))
                                            (_%$%g5035850386%_ __tmp51945))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g5030450318%_
                                             _%$%g5030550322%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5030450318%_
                                         _%$%g5030550322%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5030450318%_ _%$%g5030550322%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5030450318%_ _%$%g5030550322%_))))))
          (declare (not safe))
          (_%$%g5030350390%_ _%stx50301%_))))
    (define |gerbil/core/more-sugar[:0:]#@eval|
      (lambda (_%stx50394%_)
        (let* ((_%$%g5039750411%_
                (lambda (_%$%g5039850407%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5039850407%_)))
               (_%$%g5039650483%_
                (lambda (_%$%g5039850415%_)
                  (if (gx#stx-pair? _%$%g5039850415%_)
                      (let ((_%$%e5040050418%_
                             (gx#syntax-e _%$%g5039850415%_)))
                        (let ((_%$%hd5040150422%_ (##car _%$%e5040050418%_))
                              (_%$%tl5040250425%_ (##cdr _%$%e5040050418%_)))
                          (if (gx#stx-pair? _%$%tl5040250425%_)
                              (let ((_%$%e5040350428%_
                                     (gx#syntax-e _%$%tl5040250425%_)))
                                (let ((_%$%hd5040450432%_
                                       (##car _%$%e5040350428%_))
                                      (_%$%tl5040550435%_
                                       (##cdr _%$%e5040350428%_)))
                                  (if (gx#stx-null? _%$%tl5040550435%_)
                                      (let* ((_%$%g5045250460%_
                                              (lambda (_%$%g5045350456%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g5045350456%_)))
                                             (_%$%g5045150479%_
                                              (lambda (_%$%g5045350464%_)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'quote)
                                                      (cons _%$%g5045350464%_
                                                            '()))))
                                             (__tmp51946
                                              (gx#eval-syntax+1
                                               _%$%hd5040450432%_)))
                                        (declare (not safe))
                                        (_%$%g5045150479%_ __tmp51946))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5039750411%_
                                         _%$%g5039850415%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5039750411%_ _%$%g5039850415%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5039750411%_ _%$%g5039850415%_))))))
          (declare (not safe))
          (_%$%g5039650483%_ _%stx50394%_))))
    (define |gerbil/core/more-sugar[:0:]#include-js|
      (lambda (_%stx50487%_)
        (let* ((_%$%g5049050504%_
                (lambda (_%$%g5049150500%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5049150500%_)))
               (_%$%g5048950595%_
                (lambda (_%$%g5049150508%_)
                  (if (gx#stx-pair? _%$%g5049150508%_)
                      (let ((_%$%e5049350511%_
                             (gx#syntax-e _%$%g5049150508%_)))
                        (let ((_%$%hd5049450515%_ (##car _%$%e5049350511%_))
                              (_%$%tl5049550518%_ (##cdr _%$%e5049350511%_)))
                          (if (gx#stx-pair? _%$%tl5049550518%_)
                              (let ((_%$%e5049650521%_
                                     (gx#syntax-e _%$%tl5049550518%_)))
                                (let ((_%$%hd5049750525%_
                                       (##car _%$%e5049650521%_))
                                      (_%$%tl5049850528%_
                                       (##cdr _%$%e5049650521%_)))
                                  (if (gx#stx-null? _%$%tl5049850528%_)
                                      (if (gx#stx-string? _%$%hd5049750525%_)
                                          (if (eq? (gx#current-compilation-target)
                                                   'js)
                                              (let* ((_%file50545%_
                                                      (gx#core-resolve-path
                                                       _%$%hd5049750525%_
                                                       (gx#stx-source
                                                        _%stx50487%_)))
                                                     (_%text50548%_
                                                      (read-file-string
                                                       _%file50545%_))
                                                     (_%text50551%_
                                                      (string-join
                                                       (string-split
                                                        _%text50548%_
                                                        '#\@)
                                                       '"@@"))
                                                     (_%expr50554%_
                                                      (string-append
                                                       '"@host2foreign@(\n"
                                                       _%text50551%_
                                                       '"\n)"))
                                                     (_%$%g5055950567%_
                                                      (lambda (_%$%g5056050563%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g5056050563%_)))
                                                     (_%$%g5055850591%_
                                                      (lambda (_%$%g5056050571%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               '##inline-host-expression)
                                                              (cons _%$%g5056050571%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g5055850591%_
                                                 _%expr50554%_))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"include-js needs the js compilation target"
                                               _%stx50487%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g5049050504%_
                                             _%$%g5049150508%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5049050504%_
                                         _%$%g5049150508%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5049050504%_ _%$%g5049150508%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5049050504%_ _%$%g5049150508%_))))))
          (declare (not safe))
          (_%$%g5048950595%_ _%stx50487%_))))
    (define |gerbil/core/more-sugar[:0:]#eval-when-compile|
      (lambda (_%stx50599%_)
        (let* ((_%$%g5060250616%_
                (lambda (_%$%g5060350612%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5060350612%_)))
               (_%$%g5060150657%_
                (lambda (_%$%g5060350620%_)
                  (if (gx#stx-pair? _%$%g5060350620%_)
                      (let ((_%$%e5060550623%_
                             (gx#syntax-e _%$%g5060350620%_)))
                        (let ((_%$%hd5060650627%_ (##car _%$%e5060550623%_))
                              (_%$%tl5060750630%_ (##cdr _%$%e5060550623%_)))
                          (if (gx#stx-pair? _%$%tl5060750630%_)
                              (let ((_%$%e5060850633%_
                                     (gx#syntax-e _%$%tl5060750630%_)))
                                (let ((_%$%hd5060950637%_
                                       (##car _%$%e5060850633%_))
                                      (_%$%tl5061050640%_
                                       (##cdr _%$%e5060850633%_)))
                                  (if (gx#stx-null? _%$%tl5061050640%_)
                                      (let ()
                                        (if (gx#current-expander-compiling?)
                                            (gx#eval-syntax _%$%hd5060950637%_)
                                            '#!void)
                                        (cons (gx#datum->syntax '#f 'void)
                                              '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5060250616%_
                                         _%$%g5060350620%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5060250616%_ _%$%g5060350620%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5060250616%_ _%$%g5060350620%_))))))
          (declare (not safe))
          (_%$%g5060150657%_ _%stx50599%_))))
    (define |gerbil/core/more-sugar[:0:]#with-id|
      (lambda (_%stx50661%_)
        (let* ((_%$%g5066450697%_
                (lambda (_%$%g5066550693%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5066550693%_)))
               (_%$%g5066351202%_
                (lambda (_%$%g5066550701%_)
                  (if (gx#stx-pair? _%$%g5066550701%_)
                      (let ((_%$%e5066850704%_
                             (gx#syntax-e _%$%g5066550701%_)))
                        (let ((_%$%hd5066950708%_ (##car _%$%e5066850704%_))
                              (_%$%tl5067050711%_ (##cdr _%$%e5066850704%_)))
                          (if (gx#stx-pair? _%$%tl5067050711%_)
                              (let ((_%$%e5067150714%_
                                     (gx#syntax-e _%$%tl5067050711%_)))
                                (let ((_%$%hd5067250718%_
                                       (##car _%$%e5067150714%_))
                                      (_%$%tl5067350721%_
                                       (##cdr _%$%e5067150714%_)))
                                  (if (gx#stx-pair/null? _%$%hd5067250718%_)
                                      (let ((_g51947_
                                             (gx#syntax-split-splice
                                              _%$%hd5067250718%_
                                              '0)))
                                        (begin
                                          (let ((_g51948_
                                                 (if (##values? _g51947_)
                                                     (##values-length _g51947_)
                                                     1)))
                                            (if (not (##fx= _g51948_ 2))
                                                (error "Context expects 2 values"
                                                       _g51948_)))
                                          (let ((_%$%target5067450724%_
                                                 (##values-ref _g51947_ 0))
                                                (_%$%tl5067650727%_
                                                 (##values-ref _g51947_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl5067650727%_)
                                                (letrec ((_%$%loop5067750730%_
                                                          (lambda (_%$%hd5067550734%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause5068150737%_)
                    (if (gx#stx-pair? _%$%hd5067550734%_)
                        (let ((_%$%e5067850739%_
                               (gx#syntax-e _%$%hd5067550734%_)))
                          (let ((_%$%lp-hd5067950743%_
                                 (##car _%$%e5067850739%_))
                                (_%$%lp-tl5068050746%_
                                 (##cdr _%$%e5067850739%_)))
                            (let ((__tmp51949
                                   (cons _%$%lp-hd5067950743%_
                                         _%$%clause5068150737%_)))
                              (declare (not safe))
                              (_%$%loop5067750730%_
                               _%$%lp-tl5068050746%_
                               __tmp51949))))
                        (let ((_%$%clause5068250749%_
                               (reverse _%$%clause5068150737%_)))
                          (if (gx#stx-pair/null? _%$%tl5067350721%_)
                              (let ((_g51950_
                                     (gx#syntax-split-splice
                                      _%$%tl5067350721%_
                                      '0)))
                                (begin
                                  (let ((_g51951_
                                         (if (##values? _g51950_)
                                             (##values-length _g51950_)
                                             1)))
                                    (if (not (##fx= _g51951_ 2))
                                        (error "Context expects 2 values"
                                               _g51951_)))
                                  (let ((_%$%target5068350752%_
                                         (##values-ref _g51950_ 0))
                                        (_%$%tl5068550755%_
                                         (##values-ref _g51950_ 1)))
                                    (if (gx#stx-null? _%$%tl5068550755%_)
                                        (letrec ((_%$%loop5068650758%_
                                                  (lambda (_%$%hd5068450762%_
                                                           _%$%body5069050765%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd5068450762%_)
                                                        (let ((_%$%e5068750767%_
                                                               (gx#syntax-e
                                                                _%$%hd5068450762%_)))
                                                          (let ((_%$%lp-hd5068850771%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e5068750767%_))
                        (_%$%lp-tl5068950774%_ (##cdr _%$%e5068750767%_)))
                    (let ((__tmp51952
                           (cons _%$%lp-hd5068850771%_ _%$%body5069050765%_)))
                      (declare (not safe))
                      (_%$%loop5068650758%_
                       _%$%lp-tl5068950774%_
                       __tmp51952))))
                (let* ((_%$%body5069150777%_ (reverse _%$%body5069050765%_))
                       (_%subs51191%_
                        (map (lambda (_%clause50804%_)
                               (let* ((_%__stx5167751679%_ _%clause50804%_)
                                      (_%$%g5081050881%_
                                       (lambda ()
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx5167751679%_))))
                                 (let ((_%__kont5168051681%_
                                        (lambda (_%$%g5081251160%_
                                                 _%$%g5081351162%_)
                                          (cons _%$%g5081351162%_
                                                (gx#syntax-local-temp
                                                 (gx#stx-e
                                                  _%$%g5081251160%_)))))
                                       (_%__kont5168251683%_
                                        (lambda (_%$%g5082651094%_
                                                 _%$%g5082751096%_)
                                          (cons _%$%g5082751096%_
                                                (gx#genident 'local-id))))
                                       (_%__kont5168451685%_
                                        (lambda (_%$%g5084051028%_
                                                 _%$%g5084151030%_)
                                          (cons _%$%g5084151030%_
                                                (gx#syntax-local-introduce
                                                 _%$%g5084051028%_))))
                                       (_%__kont5168651687%_
                                        (lambda (_%$%g5085450946%_
                                                 _%$%g5085550948%_
                                                 _%$%g5085650949%_
                                                 _%$%g5085750950%_)
                                          (cons _%$%g5085750950%_
                                                (gx#stx-identifier
                                                 _%$%g5085650949%_
                                                 (cons _%$%g5085550948%_
                                                       (foldr (lambda (_%$%g5097250975%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g5097350978%_)
                        (cons _%$%g5097250975%_ _%$%g5097350978%_))
                      '()
                      _%$%g5085450946%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let* ((_%__match5181251813%_
                                           (lambda (_%$%e5085850888%_
                                                    _%$%hd5085950892%_
                                                    _%$%tl5086050895%_
                                                    _%$%e5086150898%_
                                                    _%$%hd5086250902%_
                                                    _%$%tl5086350905%_
                                                    _%$%e5086450908%_
                                                    _%$%hd5086550912%_
                                                    _%$%tl5086650915%_
                                                    _%__splice5168851689%_
                                                    _%$%target5086750918%_
                                                    _%$%tl5086950921%_)
                                             (letrec ((_%$%loop5087050924%_
                                                       (lambda (_%$%hd5086850928%_
                                                                _%$%components5087450931%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd5086850928%_)
                                                             (let ((_%$%e5087150933%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd5086850928%_)))
                       (let ((_%$%lp-tl5087350940%_ (##cdr _%$%e5087150933%_))
                             (_%$%lp-hd5087250937%_ (##car _%$%e5087150933%_)))
                         (let ((__tmp51953
                                (cons _%$%lp-hd5087250937%_
                                      _%$%components5087450931%_)))
                           (declare (not safe))
                           (_%$%loop5087050924%_
                            _%$%lp-tl5087350940%_
                            __tmp51953))))
                     (let ((_%$%components5087550943%_
                            (reverse _%$%components5087450931%_)))
                       (let ((_%$%g5085450946%_ _%$%components5087550943%_)
                             (_%$%g5085550948%_ _%$%hd5086550912%_)
                             (_%$%g5085650949%_ _%$%hd5086250902%_)
                             (_%$%g5085750950%_ _%$%hd5085950892%_))
                         (if (gx#identifier? _%$%g5085750950%_)
                             (let ()
                               (declare (not safe))
                               (_%__kont5168651687%_
                                _%$%g5085450946%_
                                _%$%g5085550948%_
                                _%$%g5085650949%_
                                _%$%g5085750950%_))
                             (let ()
                               (declare (not safe))
                               (_%$%g5081050881%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop5087050924%_
                                                  _%$%target5086750918%_
                                                  '())))))
                                          (_%__match5179851799%_
                                           (lambda (_%$%e5085850888%_
                                                    _%$%hd5085950892%_
                                                    _%$%tl5086050895%_
                                                    _%$%e5086150898%_
                                                    _%$%hd5086250902%_
                                                    _%$%tl5086350905%_)
                                             (if (gx#stx-pair?
                                                  _%$%tl5086350905%_)
                                                 (let ((_%$%e5086450908%_
                                                        (gx#syntax-e
                                                         _%$%tl5086350905%_)))
                                                   (let ((_%$%tl5086650915%_
                                                          (##cdr _%$%e5086450908%_))
                                                         (_%$%hd5086550912%_
                                                          (##car _%$%e5086450908%_)))
                                                     (if (gx#stx-pair/null?
                                                          _%$%tl5086650915%_)
                                                         (let ((_%__splice5168851689%_
                                                                (gx#syntax-split-splice->vector
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl5086650915%_
                         '0)))
                   (let ((_%$%tl5086950921%_
                          (##vector-ref _%__splice5168851689%_ '1))
                         (_%$%target5086750918%_
                          (##vector-ref _%__splice5168851689%_ '0)))
                     (if (gx#stx-null? _%$%tl5086950921%_)
                         (let ()
                           (declare (not safe))
                           (_%__match5181251813%_
                            _%$%e5085850888%_
                            _%$%hd5085950892%_
                            _%$%tl5086050895%_
                            _%$%e5086150898%_
                            _%$%hd5086250902%_
                            _%$%tl5086350905%_
                            _%$%e5086450908%_
                            _%$%hd5086550912%_
                            _%$%tl5086650915%_
                            _%__splice5168851689%_
                            _%$%target5086750918%_
                            _%$%tl5086950921%_))
                         (let () (declare (not safe)) (_%$%g5081050881%_)))))
                 (let () (declare (not safe)) (_%$%g5081050881%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g5081050881%_)))))
                                          (_%__match5178651787%_
                                           (lambda (_%$%e5084250988%_
                                                    _%$%hd5084350992%_
                                                    _%$%tl5084450995%_
                                                    _%$%e5084550998%_
                                                    _%$%hd5084651002%_
                                                    _%$%tl5084751005%_
                                                    _%$%e5084851008%_
                                                    _%$%hd5084951012%_
                                                    _%$%tl5085051015%_
                                                    _%$%e5085151018%_
                                                    _%$%hd5085251022%_
                                                    _%$%tl5085351025%_)
                                             (let ((_%$%g5084051028%_
                                                    _%$%hd5085251022%_)
                                                   (_%$%g5084151030%_
                                                    _%$%hd5084350992%_))
                                               (if (and (gx#identifier?
                                                         _%$%g5084151030%_)
                                                        (gx#identifier?
                                                         _%$%g5084051028%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5168451685%_
                                                      _%$%g5084051028%_
                                                      _%$%g5084151030%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5081050881%_))))))
                                          (_%__match5177451775%_
                                           (lambda (_%$%e5084250988%_
                                                    _%$%hd5084350992%_
                                                    _%$%tl5084450995%_
                                                    _%$%e5084550998%_
                                                    _%$%hd5084651002%_
                                                    _%$%tl5084751005%_
                                                    _%$%e5084851008%_
                                                    _%$%hd5084951012%_
                                                    _%$%tl5085051015%_)
                                             (if (gx#free-identifier=?
                                                  |gerbil/core/more-sugar[1]#_g51954_|
                                                  _%$%hd5084951012%_)
                                                 (if (gx#stx-pair?
                                                      _%$%tl5085051015%_)
                                                     (let ((_%$%e5085151018%_
                                                            (gx#syntax-e
                                                             _%$%tl5085051015%_)))
                                                       (let ((_%$%tl5085351025%_
                                                              (##cdr _%$%e5085151018%_))
                                                             (_%$%hd5085251022%_
                                                              (##car _%$%e5085151018%_)))
                                                         (if (gx#stx-null?
                                                              _%$%tl5085351025%_)
                                                             (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%tl5084751005%_)
                         (let ()
                           (declare (not safe))
                           (_%__match5178651787%_
                            _%$%e5084250988%_
                            _%$%hd5084350992%_
                            _%$%tl5084450995%_
                            _%$%e5084550998%_
                            _%$%hd5084651002%_
                            _%$%tl5084751005%_
                            _%$%e5084851008%_
                            _%$%hd5084951012%_
                            _%$%tl5085051015%_
                            _%$%e5085151018%_
                            _%$%hd5085251022%_
                            _%$%tl5085351025%_))
                         (let ()
                           (declare (not safe))
                           (_%__match5179851799%_
                            _%$%e5084250988%_
                            _%$%hd5084350992%_
                            _%$%tl5084450995%_
                            _%$%e5084550998%_
                            _%$%hd5084651002%_
                            _%$%tl5084751005%_)))
                     (let ()
                       (declare (not safe))
                       (_%__match5179851799%_
                        _%$%e5084250988%_
                        _%$%hd5084350992%_
                        _%$%tl5084450995%_
                        _%$%e5084550998%_
                        _%$%hd5084651002%_
                        _%$%tl5084751005%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%__match5179851799%_
                                                        _%$%e5084250988%_
                                                        _%$%hd5084350992%_
                                                        _%$%tl5084450995%_
                                                        _%$%e5084550998%_
                                                        _%$%hd5084651002%_
                                                        _%$%tl5084751005%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__match5179851799%_
                                                    _%$%e5084250988%_
                                                    _%$%hd5084350992%_
                                                    _%$%tl5084450995%_
                                                    _%$%e5084550998%_
                                                    _%$%hd5084651002%_
                                                    _%$%tl5084751005%_)))))
                                          (_%__match5175451755%_
                                           (lambda (_%$%e5082851054%_
                                                    _%$%hd5082951058%_
                                                    _%$%tl5083051061%_
                                                    _%$%e5083151064%_
                                                    _%$%hd5083251068%_
                                                    _%$%tl5083351071%_
                                                    _%$%e5083451074%_
                                                    _%$%hd5083551078%_
                                                    _%$%tl5083651081%_
                                                    _%$%e5083751084%_
                                                    _%$%hd5083851088%_
                                                    _%$%tl5083951091%_)
                                             (let ((_%$%g5082651094%_
                                                    _%$%hd5083851088%_)
                                                   (_%$%g5082751096%_
                                                    _%$%hd5082951058%_))
                                               (if (and (gx#identifier?
                                                         _%$%g5082751096%_)
                                                        (gx#identifier?
                                                         _%$%g5082651094%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5168251683%_
                                                      _%$%g5082651094%_
                                                      _%$%g5082751096%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5081050881%_))))))
                                          (_%__match5174251743%_
                                           (lambda (_%$%e5082851054%_
                                                    _%$%hd5082951058%_
                                                    _%$%tl5083051061%_
                                                    _%$%e5083151064%_
                                                    _%$%hd5083251068%_
                                                    _%$%tl5083351071%_
                                                    _%$%e5083451074%_
                                                    _%$%hd5083551078%_
                                                    _%$%tl5083651081%_)
                                             (if (gx#free-identifier=?
                                                  |gerbil/core/more-sugar[1]#_g51955_|
                                                  _%$%hd5083551078%_)
                                                 (if (gx#stx-pair?
                                                      _%$%tl5083651081%_)
                                                     (let ((_%$%e5083751084%_
                                                            (gx#syntax-e
                                                             _%$%tl5083651081%_)))
                                                       (let ((_%$%tl5083951091%_
                                                              (##cdr _%$%e5083751084%_))
                                                             (_%$%hd5083851088%_
                                                              (##car _%$%e5083751084%_)))
                                                         (if (gx#stx-null?
                                                              _%$%tl5083951091%_)
                                                             (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%tl5083351071%_)
                         (let ()
                           (declare (not safe))
                           (_%__match5175451755%_
                            _%$%e5082851054%_
                            _%$%hd5082951058%_
                            _%$%tl5083051061%_
                            _%$%e5083151064%_
                            _%$%hd5083251068%_
                            _%$%tl5083351071%_
                            _%$%e5083451074%_
                            _%$%hd5083551078%_
                            _%$%tl5083651081%_
                            _%$%e5083751084%_
                            _%$%hd5083851088%_
                            _%$%tl5083951091%_))
                         (let ()
                           (declare (not safe))
                           (_%__match5179851799%_
                            _%$%e5082851054%_
                            _%$%hd5082951058%_
                            _%$%tl5083051061%_
                            _%$%e5083151064%_
                            _%$%hd5083251068%_
                            _%$%tl5083351071%_)))
                     (let ()
                       (declare (not safe))
                       (_%__match5179851799%_
                        _%$%e5082851054%_
                        _%$%hd5082951058%_
                        _%$%tl5083051061%_
                        _%$%e5083151064%_
                        _%$%hd5083251068%_
                        _%$%tl5083351071%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%__match5179851799%_
                                                        _%$%e5082851054%_
                                                        _%$%hd5082951058%_
                                                        _%$%tl5083051061%_
                                                        _%$%e5083151064%_
                                                        _%$%hd5083251068%_
                                                        _%$%tl5083351071%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__match5177451775%_
                                                    _%$%e5082851054%_
                                                    _%$%hd5082951058%_
                                                    _%$%tl5083051061%_
                                                    _%$%e5083151064%_
                                                    _%$%hd5083251068%_
                                                    _%$%tl5083351071%_
                                                    _%$%e5083451074%_
                                                    _%$%hd5083551078%_
                                                    _%$%tl5083651081%_)))))
                                          (_%__match5172251723%_
                                           (lambda (_%$%e5081451120%_
                                                    _%$%hd5081551124%_
                                                    _%$%tl5081651127%_
                                                    _%$%e5081751130%_
                                                    _%$%hd5081851134%_
                                                    _%$%tl5081951137%_
                                                    _%$%e5082051140%_
                                                    _%$%hd5082151144%_
                                                    _%$%tl5082251147%_
                                                    _%$%e5082351150%_
                                                    _%$%hd5082451154%_
                                                    _%$%tl5082551157%_)
                                             (let ((_%$%g5081251160%_
                                                    _%$%hd5082451154%_)
                                                   (_%$%g5081351162%_
                                                    _%$%hd5081551124%_))
                                               (if (and (gx#identifier?
                                                         _%$%g5081351162%_)
                                                        (gx#identifier?
                                                         _%$%g5081251160%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5168051681%_
                                                      _%$%g5081251160%_
                                                      _%$%g5081351162%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5081050881%_)))))))
                                     (if (gx#stx-pair? _%__stx5167751679%_)
                                         (let ((_%$%e5081451120%_
                                                (gx#syntax-e
                                                 _%__stx5167751679%_)))
                                           (let ((_%$%tl5081651127%_
                                                  (##cdr _%$%e5081451120%_))
                                                 (_%$%hd5081551124%_
                                                  (##car _%$%e5081451120%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl5081651127%_)
                                                 (let ((_%$%e5081751130%_
                                                        (gx#syntax-e
                                                         _%$%tl5081651127%_)))
                                                   (let ((_%$%tl5081951137%_
                                                          (##cdr _%$%e5081751130%_))
                                                         (_%$%hd5081851134%_
                                                          (##car _%$%e5081751130%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%hd5081851134%_)
                                                         (let ((_%$%e5082051140%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd5081851134%_)))
                   (let ((_%$%tl5082251147%_ (##cdr _%$%e5082051140%_))
                         (_%$%hd5082151144%_ (##car _%$%e5082051140%_)))
                     (if (gx#identifier? _%$%hd5082151144%_)
                         (if (gx#free-identifier=?
                              |gerbil/core/more-sugar[1]#_g51956_|
                              _%$%hd5082151144%_)
                             (if (gx#stx-pair? _%$%tl5082251147%_)
                                 (let ((_%$%e5082351150%_
                                        (gx#syntax-e _%$%tl5082251147%_)))
                                   (let ((_%$%tl5082551157%_
                                          (##cdr _%$%e5082351150%_))
                                         (_%$%hd5082451154%_
                                          (##car _%$%e5082351150%_)))
                                     (if (gx#stx-null? _%$%tl5082551157%_)
                                         (if (gx#stx-null? _%$%tl5081951137%_)
                                             (let ()
                                               (declare (not safe))
                                               (_%__match5172251723%_
                                                _%$%e5081451120%_
                                                _%$%hd5081551124%_
                                                _%$%tl5081651127%_
                                                _%$%e5081751130%_
                                                _%$%hd5081851134%_
                                                _%$%tl5081951137%_
                                                _%$%e5082051140%_
                                                _%$%hd5082151144%_
                                                _%$%tl5082251147%_
                                                _%$%e5082351150%_
                                                _%$%hd5082451154%_
                                                _%$%tl5082551157%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%__match5179851799%_
                                                _%$%e5081451120%_
                                                _%$%hd5081551124%_
                                                _%$%tl5081651127%_
                                                _%$%e5081751130%_
                                                _%$%hd5081851134%_
                                                _%$%tl5081951137%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%__match5179851799%_
                                            _%$%e5081451120%_
                                            _%$%hd5081551124%_
                                            _%$%tl5081651127%_
                                            _%$%e5081751130%_
                                            _%$%hd5081851134%_
                                            _%$%tl5081951137%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%__match5179851799%_
                                    _%$%e5081451120%_
                                    _%$%hd5081551124%_
                                    _%$%tl5081651127%_
                                    _%$%e5081751130%_
                                    _%$%hd5081851134%_
                                    _%$%tl5081951137%_)))
                             (let ()
                               (declare (not safe))
                               (_%__match5174251743%_
                                _%$%e5081451120%_
                                _%$%hd5081551124%_
                                _%$%tl5081651127%_
                                _%$%e5081751130%_
                                _%$%hd5081851134%_
                                _%$%tl5081951137%_
                                _%$%e5082051140%_
                                _%$%hd5082151144%_
                                _%$%tl5082251147%_)))
                         (let ()
                           (declare (not safe))
                           (_%__match5179851799%_
                            _%$%e5081451120%_
                            _%$%hd5081551124%_
                            _%$%tl5081651127%_
                            _%$%e5081751130%_
                            _%$%hd5081851134%_
                            _%$%tl5081951137%_)))))
                 (let ()
                   (declare (not safe))
                   (_%__match5179851799%_
                    _%$%e5081451120%_
                    _%$%hd5081551124%_
                    _%$%tl5081651127%_
                    _%$%e5081751130%_
                    _%$%hd5081851134%_
                    _%$%tl5081951137%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g5081050881%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g5081050881%_)))))))
                             (gx#syntax->list
                              (foldr (lambda (_%$%g5118251185%_
                                              _%$%g5118351188%_)
                                       (cons _%$%g5118251185%_
                                             _%$%g5118351188%_))
                                     '()
                                     _%$%clause5068250749%_)))))
                  (|gerbil/core/more-sugar[1]#stx-substitute__0|
                   _%subs51191%_
                   (cons (gx#datum->syntax '#f 'begin)
                         (foldr (lambda (_%$%g5119351196%_ _%$%g5119451199%_)
                                  (cons _%$%g5119351196%_ _%$%g5119451199%_))
                                '()
                                _%$%body5069150777%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop5068650758%_
                                             _%$%target5068350752%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g5066450697%_
                                           _%$%g5066550701%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5066450697%_ _%$%g5066550701%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop5067750730%_
                                                     _%$%target5067450724%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g5066450697%_
                                                   _%$%g5066550701%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5066450697%_
                                         _%$%g5066550701%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5066450697%_ _%$%g5066550701%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5066450697%_ _%$%g5066550701%_))))))
          (declare (not safe))
          (_%$%g5066351202%_ _%stx50661%_))))))
