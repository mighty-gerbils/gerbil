(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(define |gerbil/core/sugar~Quasiquote[:0:]#quasiquote|
  (lambda (_%stx20690%_)
    (let* ((_%$%g2069320707%_
            (lambda (_%$%g2069420703%_)
              (gx#raise-syntax-error
               '#f
               '"Bad syntax; invalid match target"
               _%$%g2069420703%_)))
           (_%$%g2069220749%_
            (lambda (_%$%g2069420711%_)
              (if (gx#stx-pair? _%$%g2069420711%_)
                  (let ((_%$%e2069620714%_ (gx#syntax-e _%$%g2069420711%_)))
                    (let ((_%$%hd2069720718%_ (##car _%$%e2069620714%_))
                          (_%$%tl2069820721%_ (##cdr _%$%e2069620714%_)))
                      (if (gx#stx-pair? _%$%tl2069820721%_)
                          (let ((_%$%e2069920724%_
                                 (gx#syntax-e _%$%tl2069820721%_)))
                            (let ((_%$%hd2070020728%_
                                   (##car _%$%e2069920724%_))
                                  (_%$%tl2070120731%_
                                   (##cdr _%$%e2069920724%_)))
                              (if (gx#stx-null? _%$%tl2070120731%_)
                                  (let ()
                                    (declare (not safe))
                                    (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand
                                     _%$%hd2070020728%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2069320707%_ _%$%g2069420711%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g2069320707%_ _%$%g2069420711%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g2069320707%_ _%$%g2069420711%_))))))
      (declare (not safe))
      (_%$%g2069220749%_ _%stx20690%_))))
