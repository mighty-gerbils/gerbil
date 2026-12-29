(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[:0:]#__load-linked-module|
    (lambda (_%$stx230532%_)
      (let* ((_%$%g230536230550%_
              (lambda (_%$%g230537230546%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g230537230546%_)))
             (_%$%g230535230592%_
              (lambda (_%$%g230537230554%_)
                (if (gx#stx-pair? _%$%g230537230554%_)
                    (let ((_%$%e230539230557%_
                           (gx#syntax-e _%$%g230537230554%_)))
                      (let ((_%$%hd230540230561%_ (##car _%$%e230539230557%_))
                            (_%$%tl230541230564%_ (##cdr _%$%e230539230557%_)))
                        (if (gx#stx-pair? _%$%tl230541230564%_)
                            (let ((_%$%e230542230567%_
                                   (gx#syntax-e _%$%tl230541230564%_)))
                              (let ((_%$%hd230543230571%_
                                     (##car _%$%e230542230567%_))
                                    (_%$%tl230544230574%_
                                     (##cdr _%$%e230542230567%_)))
                                (if (gx#stx-null? _%$%tl230544230574%_)
                                    '#f
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g230536230550%_
                                       _%$%g230537230554%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g230536230550%_ _%$%g230537230554%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g230536230550%_ _%$%g230537230554%_))))))
        (declare (not safe))
        (_%$%g230535230592%_ _%$stx230532%_))))
  (define |[:0:]#@set-load-path!|
    (let ((__tmp231884 (gx#datum->syntax '#f 'set-load-path!))
          (__tmp231883 (gx#datum->syntax '#f '__set-load-path!))
          (__tmp231882
           (cons (cons (gx#datum->syntax '#f 'paths)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (cons (gx#datum->syntax '#f 'List)
                                         (cons (gx#datum->syntax '#f ':string)
                                               '()))
                                   '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp231884
       __tmp231883
       __tmp231882)))
  (define |[:0:]#@load-module|
    (let ((__tmp231887 (gx#datum->syntax '#f 'load-module))
          (__tmp231886 (gx#datum->syntax '#f '__load-module))
          (__tmp231885
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp231887
       __tmp231886
       __tmp231885)))
  (define |[:0:]#@load-module-from-file|
    (let ((__tmp231890 (gx#datum->syntax '#f 'load-module-from-file))
          (__tmp231889 (gx#datum->syntax '#f '__load-module-from-file))
          (__tmp231888
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 (cons (cons (gx#datum->syntax '#f 'path)
                             (cons (gx#datum->syntax '#f ':)
                                   (cons (gx#datum->syntax '#f ':string) '())))
                       (cons 'linker:
                             (cons (cons (gx#datum->syntax '#f 'linker)
                                         (cons (gx#datum->syntax '#f ':?)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      ':string)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            ':=)
                                                           (cons '#f '())))))
                                   '()))))))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp231890
       __tmp231889
       __tmp231888)))
  (define |[:0:]#@reload-module-from-file|
    (let ((__tmp231893 (gx#datum->syntax '#f 'reload-module-from-file))
          (__tmp231892 (gx#datum->syntax '#f '__reload-module-from-file))
          (__tmp231891
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 (cons (cons (gx#datum->syntax '#f 'path)
                             (cons (gx#datum->syntax '#f ':)
                                   (cons (gx#datum->syntax '#f ':string) '())))
                       (cons 'linker:
                             (cons (cons (gx#datum->syntax '#f 'linker)
                                         (cons (gx#datum->syntax '#f ':?)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      ':string)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            ':=)
                                                           (cons '#f '())))))
                                   '()))))))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp231893
       __tmp231892
       __tmp231891)))
  (define |[:0:]#@reload-module!|
    (let ((__tmp231896 (gx#datum->syntax '#f 'reload-module!))
          (__tmp231895 (gx#datum->syntax '#f '__reload-module!))
          (__tmp231894
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp231896
       __tmp231895
       __tmp231894)))
  (define |[:0:]#@module-load-order|
    (let ((__tmp231899 (gx#datum->syntax '#f 'module-load-order))
          (__tmp231898 (gx#datum->syntax '#f '__module-load-order))
          (__tmp231897
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp231899
       __tmp231898
       __tmp231897))))
