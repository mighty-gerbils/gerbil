(declare (block) (standard-bindings) (extended-bindings))
(define replx
  (lambda ()
    (letrec ((_%write-reason230496%_
              (lambda (_%exn230524%_)
                (lambda (_%cont230526%_ _%port230527%_)
                  (##display-exception-in-context
                   _%exn230524%_
                   _%cont230526%_
                   _%port230527%_)
                  '#f))))
      (let* ((_%handler230514%_
              (lambda (_%exn230506%_)
                (##continuation-capture
                 (lambda (_%cont230512%_)
                   (##repl-within
                    _%cont230512%_
                    (let ()
                      (declare (not safe))
                      (_%write-reason230496%_ _%exn230506%_))
                    _%exn230506%_)))))
             (_%thunk230517%_ ##repl))
        (if (procedure? _%thunk230517%_)
            (let ()
              (##fast-call
               __with-exception-handler
               _%handler230514%_
               _%thunk230517%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/repl
                 'procedure?
                 _%thunk230517%_))
              '#!void))))))
