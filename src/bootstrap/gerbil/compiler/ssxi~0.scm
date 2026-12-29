(declare (block) (standard-bindings) (extended-bindings))
(define gxc#builtin-predicate-type
  (lambda (_%pred489602%_)
    (let ((_%$e489604%_
           (let () (##fast-call gxc#unary-predicate-domain _%pred489602%_))))
      (if _%$e489604%_
          (let () (##fast-call gxc#optimizer-lookup-class-name _%$e489604%_))
          't::t))))
