(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#indexed-literal-folders
    (cons (cons 'vector-length (cons vector? (cons vector-length '())))
          (cons (cons 'string-length (cons string? (cons string-length '())))
                (cons (cons 'u8vector-length
                            (cons u8vector? (cons u8vector-length '())))
                      (cons (cons 's8vector-length
                                  (cons s8vector? (cons s8vector-length '())))
                            (cons (cons 'u16vector-length
                                        (cons u16vector?
                                              (cons u16vector-length '())))
                                  (cons (cons 's16vector-length
                                              (cons s16vector?
                                                    (cons s16vector-length
                                                          '())))
                                        (cons (cons 'u32vector-length
                                                    (cons u32vector?
                                                          (cons u32vector-length
                                                                '())))
                                              (cons (cons 's32vector-length
                                                          (cons s32vector?
                                                                (cons s32vector-length
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons 'u64vector-length
                                                                (cons u64vector?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons u64vector-length '())))
                  (cons (cons 's64vector-length
                              (cons s64vector? (cons s64vector-length '())))
                        (cons (cons 'f32vector-length
                                    (cons f32vector?
                                          (cons f32vector-length '())))
                              (cons (cons 'f64vector-length
                                          (cons f64vector?
                                                (cons f64vector-length '())))
                                    '())))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gxc#indexed-family::t
    (let ((__tmp396014 (list))
          (__tmp396013
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-family::t
       'indexed-family
       __tmp396014
       '(length kind predicate element literal-folder)
       __tmp396013
       '#f)))
  (define gxc#indexed-family?
    (let () (##fast-call __make-class-predicate gxc#indexed-family::t)))
  (define gxc#indexed-family-length
    (let ()
      (##fast-call __make-class-slot-accessor gxc#indexed-family::t 'length)))
  (define gxc#indexed-family-kind
    (let ()
      (##fast-call __make-class-slot-accessor gxc#indexed-family::t 'kind)))
  (define gxc#indexed-family-predicate
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-family::t
       'predicate)))
  (define gxc#indexed-family-element
    (let ()
      (##fast-call __make-class-slot-accessor gxc#indexed-family::t 'element)))
  (define gxc#indexed-family-literal-folder
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-family::t
       'literal-folder)))
  (define gxc#indexed-family-unchecked-length-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#indexed-family::t 'length)))
  (define gxc#indexed-family-unchecked-kind-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#indexed-family::t 'kind)))
  (define gxc#indexed-family-unchecked-predicate-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-family::t
       'predicate)))
  (define gxc#indexed-family-unchecked-element-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#indexed-family::t 'element)))
  (define gxc#indexed-family-literal-folder-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-family::t
       'literal-folder)))
  (define gxc#&indexed-family-length
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'length)))
  (define gxc#&indexed-family-kind
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'kind)))
  (define gxc#&indexed-family-predicate
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'predicate)))
  (define gxc#&indexed-family-element
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'element)))
  (define gxc#&indexed-family-literal-folder
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'literal-folder)))
  (define gxc#&indexed-family-unchecked-length-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'length)))
  (define gxc#&indexed-family-unchecked-kind-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'kind)))
  (define gxc#&indexed-family-unchecked-predicate-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'predicate)))
  (define gxc#&indexed-family-unchecked-element-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'element)))
  (define gxc#&indexed-family-literal-folder-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'literal-folder)))
  (define gxc#__make-indexed-family
    (lambda (_%length394321%_
             _%kind394322%_
             _%predicate394323%_
             _%element394324%_
             _%literal-folder394325%_)
      (let* ((_%length394334%_ _%length394321%_)
             (_%kind394339%_ _%kind394322%_)
             (_%predicate394342%_ _%predicate394323%_)
             (_%element394345%_ _%element394324%_))
        (##structure
         gxc#indexed-family::t
         _%length394334%_
         _%kind394339%_
         _%predicate394342%_
         _%element394345%_
         _%literal-folder394325%_))))
  (define gxc#make-indexed-family
    (lambda (_%length394264%_
             _%kind394265%_
             _%predicate394266%_
             _%element394267%_
             _%literal-folder394268%_)
      (let* ((_%length394281%_
              (let ((_%val394278%_ _%length394264%_))
                (if (symbol? _%val394278%_)
                    _%val394278%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(symbol? val)
                         _%val394278%_))
                      '#!void))))
             (_%kind394289%_
              (let ((_%val394286%_ _%kind394265%_))
                (if (symbol? _%val394286%_)
                    _%val394286%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(symbol? val)
                         _%val394286%_))
                      '#!void))))
             (_%predicate394300%_
              (let ((_%val394292%_ _%predicate394266%_))
                (if (or (not _%val394292%_) (symbol? _%val394292%_))
                    _%val394292%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         _%val394292%_))
                      '#!void))))
             (_%element394311%_
              (let ((_%val394303%_ _%element394267%_))
                (if (or (not _%val394303%_) (symbol? _%val394303%_))
                    _%val394303%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         _%val394303%_))
                      '#!void)))))
        (gxc#__make-indexed-family
         _%length394281%_
         _%kind394289%_
         _%predicate394300%_
         _%element394311%_
         _%literal-folder394268%_))))
  (define gxc#__indexed-family-length-set!
    (lambda (_%$obj394239%_ _%length394240%_)
      (let* ((_%$obj394249%_ _%$obj394239%_)
             (_%length394254%_ _%length394240%_))
        (##unchecked-structure-set!
         _%$obj394249%_
         _%length394254%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-family-length-set!
    (lambda (_%$obj394207%_ _%length394208%_)
      (let* ((_%$obj394221%_
              (let ((_%val394218%_ _%$obj394207%_))
                (if (##structure-direct-instance-of?
                     _%val394218%_
                     'gxc#indexed-family::t)
                    _%val394218%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-family? val)
                         _%val394218%_))
                      '#!void))))
             (_%length394229%_
              (let ((_%val394226%_ _%length394208%_))
                (if (symbol? _%val394226%_)
                    _%val394226%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(symbol? val)
                         _%val394226%_))
                      '#!void)))))
        (gxc#__indexed-family-length-set! _%$obj394221%_ _%length394229%_))))
  (define gxc#__indexed-family-kind-set!
    (lambda (_%$obj394182%_ _%kind394183%_)
      (let* ((_%$obj394192%_ _%$obj394182%_) (_%kind394197%_ _%kind394183%_))
        (##unchecked-structure-set!
         _%$obj394192%_
         _%kind394197%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-family-kind-set!
    (lambda (_%$obj394150%_ _%kind394151%_)
      (let* ((_%$obj394164%_
              (let ((_%val394161%_ _%$obj394150%_))
                (if (##structure-direct-instance-of?
                     _%val394161%_
                     'gxc#indexed-family::t)
                    _%val394161%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-family? val)
                         _%val394161%_))
                      '#!void))))
             (_%kind394172%_
              (let ((_%val394169%_ _%kind394151%_))
                (if (symbol? _%val394169%_)
                    _%val394169%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(symbol? val)
                         _%val394169%_))
                      '#!void)))))
        (gxc#__indexed-family-kind-set! _%$obj394164%_ _%kind394172%_))))
  (define gxc#__indexed-family-predicate-set!
    (lambda (_%$obj394125%_ _%predicate394126%_)
      (let* ((_%$obj394135%_ _%$obj394125%_)
             (_%predicate394140%_ _%predicate394126%_))
        (##unchecked-structure-set!
         _%$obj394135%_
         _%predicate394140%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-family-predicate-set!
    (lambda (_%$obj394088%_ _%predicate394089%_)
      (let* ((_%$obj394102%_
              (let ((_%val394099%_ _%$obj394088%_))
                (if (##structure-direct-instance-of?
                     _%val394099%_
                     'gxc#indexed-family::t)
                    _%val394099%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-family? val)
                         _%val394099%_))
                      '#!void))))
             (_%predicate394115%_
              (let ((_%val394107%_ _%predicate394089%_))
                (if (or (not _%val394107%_) (symbol? _%val394107%_))
                    _%val394107%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         _%val394107%_))
                      '#!void)))))
        (gxc#__indexed-family-predicate-set!
         _%$obj394102%_
         _%predicate394115%_))))
  (define gxc#__indexed-family-element-set!
    (lambda (_%$obj394063%_ _%element394064%_)
      (let* ((_%$obj394073%_ _%$obj394063%_)
             (_%element394078%_ _%element394064%_))
        (##unchecked-structure-set!
         _%$obj394073%_
         _%element394078%_
         '4
         '#f
         '#f))))
  (define gxc#indexed-family-element-set!
    (lambda (_%$obj394025%_ _%element394027%_)
      (let* ((_%$obj394040%_
              (let ((_%val394037%_ _%$obj394025%_))
                (if (##structure-direct-instance-of?
                     _%val394037%_
                     'gxc#indexed-family::t)
                    _%val394037%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-family? val)
                         _%val394037%_))
                      '#!void))))
             (_%element394053%_
              (let ((_%val394045%_ _%element394027%_))
                (if (or (not _%val394045%_) (symbol? _%val394045%_))
                    _%val394045%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         _%val394045%_))
                      '#!void)))))
        (gxc#__indexed-family-element-set! _%$obj394040%_ _%element394053%_))))
  (define gxc#indexed-operation::t
    (let ((__tmp396016 (list))
          (__tmp396015
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-operation::t
       'indexed-operation
       __tmp396016
       '(unchecked family setter?)
       __tmp396015
       '#f)))
  (define gxc#indexed-operation?
    (let () (##fast-call __make-class-predicate gxc#indexed-operation::t)))
  (define gxc#indexed-operation-unchecked
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operation::t
       'unchecked)))
  (define gxc#indexed-operation-family
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operation::t
       'family)))
  (define gxc#indexed-operation-setter?
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operation::t
       'setter?)))
  (define gxc#indexed-operation-unchecked-unchecked-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operation::t
       'unchecked)))
  (define gxc#indexed-operation-unchecked-family-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operation::t
       'family)))
  (define gxc#indexed-operation-unchecked-setter?-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operation::t
       'setter?)))
  (define gxc#&indexed-operation-unchecked
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operation::t
       'unchecked)))
  (define gxc#&indexed-operation-family
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operation::t
       'family)))
  (define gxc#&indexed-operation-setter?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operation::t
       'setter?)))
  (define gxc#&indexed-operation-unchecked-unchecked-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operation::t
       'unchecked)))
  (define gxc#&indexed-operation-unchecked-family-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operation::t
       'family)))
  (define gxc#&indexed-operation-unchecked-setter?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operation::t
       'setter?)))
  (define gxc#__make-indexed-operation
    (lambda (_%unchecked393996%_ _%family393997%_ _%setter?393998%_)
      (let* ((_%unchecked394007%_ _%unchecked393996%_)
             (_%family394012%_ _%family393997%_)
             (_%setter?394015%_ _%setter?393998%_))
        (##structure
         gxc#indexed-operation::t
         _%unchecked394007%_
         _%family394012%_
         _%setter?394015%_))))
  (define gxc#make-indexed-operation
    (lambda (_%unchecked393958%_ _%family393959%_ _%setter?393960%_)
      (let* ((_%unchecked393972%_
              (let ((_%val393969%_ _%unchecked393958%_))
                (if (symbol? _%val393969%_)
                    _%val393969%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(symbol? val)
                         _%val393969%_))
                      '#!void))))
             (_%family393980%_
              (let ((_%val393977%_ _%family393959%_))
                (if (##structure-direct-instance-of?
                     _%val393977%_
                     'gxc#indexed-family::t)
                    _%val393977%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-family? val)
                         _%val393977%_))
                      '#!void))))
             (_%setter?393986%_
              (let ((_%val393983%_ _%setter?393960%_))
                (if (boolean? _%val393983%_)
                    _%val393983%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(boolean? val)
                         _%val393983%_))
                      '#!void)))))
        (gxc#__make-indexed-operation
         _%unchecked393972%_
         _%family393980%_
         _%setter?393986%_))))
  (define gxc#__indexed-operation-unchecked-set!
    (lambda (_%$obj393933%_ _%unchecked393934%_)
      (let* ((_%$obj393943%_ _%$obj393933%_)
             (_%unchecked393948%_ _%unchecked393934%_))
        (##unchecked-structure-set!
         _%$obj393943%_
         _%unchecked393948%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-operation-unchecked-set!
    (lambda (_%$obj393901%_ _%unchecked393902%_)
      (let* ((_%$obj393915%_
              (let ((_%val393912%_ _%$obj393901%_))
                (if (##structure-direct-instance-of?
                     _%val393912%_
                     'gxc#indexed-operation::t)
                    _%val393912%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operation? val)
                         _%val393912%_))
                      '#!void))))
             (_%unchecked393923%_
              (let ((_%val393920%_ _%unchecked393902%_))
                (if (symbol? _%val393920%_)
                    _%val393920%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(symbol? val)
                         _%val393920%_))
                      '#!void)))))
        (gxc#__indexed-operation-unchecked-set!
         _%$obj393915%_
         _%unchecked393923%_))))
  (define gxc#__indexed-operation-family-set!
    (lambda (_%$obj393876%_ _%family393877%_)
      (let* ((_%$obj393886%_ _%$obj393876%_)
             (_%family393891%_ _%family393877%_))
        (##unchecked-structure-set!
         _%$obj393886%_
         _%family393891%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-operation-family-set!
    (lambda (_%$obj393844%_ _%family393845%_)
      (let* ((_%$obj393858%_
              (let ((_%val393855%_ _%$obj393844%_))
                (if (##structure-direct-instance-of?
                     _%val393855%_
                     'gxc#indexed-operation::t)
                    _%val393855%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operation? val)
                         _%val393855%_))
                      '#!void))))
             (_%family393866%_
              (let ((_%val393863%_ _%family393845%_))
                (if (##structure-direct-instance-of?
                     _%val393863%_
                     'gxc#indexed-family::t)
                    _%val393863%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-family? val)
                         _%val393863%_))
                      '#!void)))))
        (gxc#__indexed-operation-family-set!
         _%$obj393858%_
         _%family393866%_))))
  (define gxc#__indexed-operation-setter?-set!
    (lambda (_%$obj393819%_ _%setter?393820%_)
      (let* ((_%$obj393829%_ _%$obj393819%_)
             (_%setter?393834%_ _%setter?393820%_))
        (##unchecked-structure-set!
         _%$obj393829%_
         _%setter?393834%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-operation-setter?-set!
    (lambda (_%$obj393786%_ _%setter?393788%_)
      (let* ((_%$obj393801%_
              (let ((_%val393798%_ _%$obj393786%_))
                (if (##structure-direct-instance-of?
                     _%val393798%_
                     'gxc#indexed-operation::t)
                    _%val393798%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operation? val)
                         _%val393798%_))
                      '#!void))))
             (_%setter?393809%_
              (let ((_%val393806%_ _%setter?393788%_))
                (if (boolean? _%val393806%_)
                    _%val393806%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(boolean? val)
                         _%val393806%_))
                      '#!void)))))
        (gxc#__indexed-operation-setter?-set!
         _%$obj393801%_
         _%setter?393809%_))))
  (define gxc#indexed-operations::t
    (let ((__tmp396018 (list))
          (__tmp396017
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-operations::t
       'indexed-operations
       __tmp396018
       '(calls lengths
               constructors
               results
               arguments
               stores
               store-relations
               queries
               result-operations)
       __tmp396017
       '#f)))
  (define gxc#indexed-operations?
    (let () (##fast-call __make-class-predicate gxc#indexed-operations::t)))
  (define gxc#indexed-operations-calls
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'calls)))
  (define gxc#indexed-operations-lengths
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'lengths)))
  (define gxc#indexed-operations-constructors
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'constructors)))
  (define gxc#indexed-operations-results
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'results)))
  (define gxc#indexed-operations-arguments
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'arguments)))
  (define gxc#indexed-operations-stores
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'stores)))
  (define gxc#indexed-operations-store-relations
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'store-relations)))
  (define gxc#indexed-operations-queries
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'queries)))
  (define gxc#indexed-operations-result-operations
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'result-operations)))
  (define gxc#indexed-operations-unchecked-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'calls)))
  (define gxc#indexed-operations-unchecked-lengths-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'lengths)))
  (define gxc#indexed-operations-unchecked-constructors-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'constructors)))
  (define gxc#indexed-operations-unchecked-results-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'results)))
  (define gxc#indexed-operations-unchecked-arguments-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'arguments)))
  (define gxc#indexed-operations-unchecked-stores-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'stores)))
  (define gxc#indexed-operations-store-relations-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'store-relations)))
  (define gxc#indexed-operations-unchecked-queries-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'queries)))
  (define gxc#indexed-operations-unchecked-result-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'result-operations)))
  (define gxc#&indexed-operations-calls
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'calls)))
  (define gxc#&indexed-operations-lengths
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'lengths)))
  (define gxc#&indexed-operations-constructors
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'constructors)))
  (define gxc#&indexed-operations-results
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'results)))
  (define gxc#&indexed-operations-arguments
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'arguments)))
  (define gxc#&indexed-operations-stores
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'stores)))
  (define gxc#&indexed-operations-store-relations
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'store-relations)))
  (define gxc#&indexed-operations-queries
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'queries)))
  (define gxc#&indexed-operations-result-operations
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'result-operations)))
  (define gxc#&indexed-operations-unchecked-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'calls)))
  (define gxc#&indexed-operations-unchecked-lengths-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'lengths)))
  (define gxc#&indexed-operations-unchecked-constructors-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'constructors)))
  (define gxc#&indexed-operations-unchecked-results-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'results)))
  (define gxc#&indexed-operations-unchecked-arguments-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'arguments)))
  (define gxc#&indexed-operations-unchecked-stores-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'stores)))
  (define gxc#&indexed-operations-store-relations-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'store-relations)))
  (define gxc#&indexed-operations-unchecked-queries-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'queries)))
  (define gxc#&indexed-operations-unchecked-result-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'result-operations)))
  (define gxc#__make-indexed-operations
    (lambda (_%calls393736%_
             _%lengths393737%_
             _%constructors393738%_
             _%results393739%_
             _%arguments393740%_
             _%stores393741%_
             _%store-relations393742%_
             _%queries393743%_
             _%result-operations393744%_)
      (let* ((_%calls393753%_ _%calls393736%_)
             (_%lengths393758%_ _%lengths393737%_)
             (_%constructors393761%_ _%constructors393738%_)
             (_%results393764%_ _%results393739%_)
             (_%arguments393767%_ _%arguments393740%_)
             (_%stores393770%_ _%stores393741%_)
             (_%queries393773%_ _%queries393743%_)
             (_%result-operations393776%_ _%result-operations393744%_))
        (##structure
         gxc#indexed-operations::t
         _%calls393753%_
         _%lengths393758%_
         _%constructors393761%_
         _%results393764%_
         _%arguments393767%_
         _%stores393770%_
         _%store-relations393742%_
         _%queries393773%_
         _%result-operations393776%_))))
  (define gxc#make-indexed-operations
    (lambda (_%calls393685%_
             _%lengths393686%_
             _%constructors393687%_
             _%results393688%_
             _%arguments393689%_
             _%stores393690%_
             _%store-relations393691%_
             _%queries393693%_
             _%result-operations393694%_)
      (let* ((_%calls393703%_
              (let ((_g395967_ _%calls393685%_))
                (if (##structure-direct-instance-of? _g395967_ 'HashTable::t)
                    _g395967_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395967_)))))
             (_%lengths393708%_
              (let ((_g395968_ _%lengths393686%_))
                (if (##structure-direct-instance-of? _g395968_ 'HashTable::t)
                    _g395968_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395968_)))))
             (_%constructors393711%_
              (let ((_g395969_ _%constructors393687%_))
                (if (##structure-direct-instance-of? _g395969_ 'HashTable::t)
                    _g395969_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395969_)))))
             (_%results393714%_
              (let ((_g395970_ _%results393688%_))
                (if (##structure-direct-instance-of? _g395970_ 'HashTable::t)
                    _g395970_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395970_)))))
             (_%arguments393717%_
              (let ((_g395971_ _%arguments393689%_))
                (if (##structure-direct-instance-of? _g395971_ 'HashTable::t)
                    _g395971_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395971_)))))
             (_%stores393720%_
              (let ((_g395972_ _%stores393690%_))
                (if (##structure-direct-instance-of? _g395972_ 'HashTable::t)
                    _g395972_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395972_)))))
             (_%queries393723%_
              (let ((_g395973_ _%queries393693%_))
                (if (##structure-direct-instance-of? _g395973_ 'HashTable::t)
                    _g395973_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395973_)))))
             (_%result-operations393726%_
              (let ((_g395974_ _%result-operations393694%_))
                (if (##structure-direct-instance-of? _g395974_ 'HashTable::t)
                    _g395974_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395974_))))))
        (gxc#__make-indexed-operations
         _%calls393703%_
         _%lengths393708%_
         _%constructors393711%_
         _%results393714%_
         _%arguments393717%_
         _%stores393720%_
         _%store-relations393691%_
         _%queries393723%_
         _%result-operations393726%_))))
  (define gxc#__indexed-operations-calls-set!
    (lambda (_%$obj393660%_ _%calls393661%_)
      (let* ((_%$obj393670%_ _%$obj393660%_) (_%calls393675%_ _%calls393661%_))
        (##unchecked-structure-set!
         _%$obj393670%_
         _%calls393675%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-operations-calls-set!
    (lambda (_%$obj393631%_ _%calls393632%_)
      (let* ((_%$obj393645%_
              (let ((_%val393642%_ _%$obj393631%_))
                (if (##structure-direct-instance-of?
                     _%val393642%_
                     'gxc#indexed-operations::t)
                    _%val393642%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operations? val)
                         _%val393642%_))
                      '#!void))))
             (_%calls393650%_
              (let ((_g395975_ _%calls393632%_))
                (if (##structure-direct-instance-of? _g395975_ 'HashTable::t)
                    _g395975_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395975_))))))
        (gxc#__indexed-operations-calls-set! _%$obj393645%_ _%calls393650%_))))
  (define gxc#__indexed-operations-lengths-set!
    (lambda (_%$obj393606%_ _%lengths393607%_)
      (let* ((_%$obj393616%_ _%$obj393606%_)
             (_%lengths393621%_ _%lengths393607%_))
        (##unchecked-structure-set!
         _%$obj393616%_
         _%lengths393621%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-operations-lengths-set!
    (lambda (_%$obj393577%_ _%lengths393578%_)
      (let* ((_%$obj393591%_
              (let ((_%val393588%_ _%$obj393577%_))
                (if (##structure-direct-instance-of?
                     _%val393588%_
                     'gxc#indexed-operations::t)
                    _%val393588%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operations? val)
                         _%val393588%_))
                      '#!void))))
             (_%lengths393596%_
              (let ((_g395976_ _%lengths393578%_))
                (if (##structure-direct-instance-of? _g395976_ 'HashTable::t)
                    _g395976_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395976_))))))
        (gxc#__indexed-operations-lengths-set!
         _%$obj393591%_
         _%lengths393596%_))))
  (define gxc#__indexed-operations-constructors-set!
    (lambda (_%$obj393552%_ _%constructors393553%_)
      (let* ((_%$obj393562%_ _%$obj393552%_)
             (_%constructors393567%_ _%constructors393553%_))
        (##unchecked-structure-set!
         _%$obj393562%_
         _%constructors393567%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-operations-constructors-set!
    (lambda (_%$obj393523%_ _%constructors393524%_)
      (let* ((_%$obj393537%_
              (let ((_%val393534%_ _%$obj393523%_))
                (if (##structure-direct-instance-of?
                     _%val393534%_
                     'gxc#indexed-operations::t)
                    _%val393534%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operations? val)
                         _%val393534%_))
                      '#!void))))
             (_%constructors393542%_
              (let ((_g395977_ _%constructors393524%_))
                (if (##structure-direct-instance-of? _g395977_ 'HashTable::t)
                    _g395977_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395977_))))))
        (gxc#__indexed-operations-constructors-set!
         _%$obj393537%_
         _%constructors393542%_))))
  (define gxc#__indexed-operations-results-set!
    (lambda (_%$obj393498%_ _%results393499%_)
      (let* ((_%$obj393508%_ _%$obj393498%_)
             (_%results393513%_ _%results393499%_))
        (##unchecked-structure-set!
         _%$obj393508%_
         _%results393513%_
         '4
         '#f
         '#f))))
  (define gxc#indexed-operations-results-set!
    (lambda (_%$obj393469%_ _%results393470%_)
      (let* ((_%$obj393483%_
              (let ((_%val393480%_ _%$obj393469%_))
                (if (##structure-direct-instance-of?
                     _%val393480%_
                     'gxc#indexed-operations::t)
                    _%val393480%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operations? val)
                         _%val393480%_))
                      '#!void))))
             (_%results393488%_
              (let ((_g395978_ _%results393470%_))
                (if (##structure-direct-instance-of? _g395978_ 'HashTable::t)
                    _g395978_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395978_))))))
        (gxc#__indexed-operations-results-set!
         _%$obj393483%_
         _%results393488%_))))
  (define gxc#__indexed-operations-arguments-set!
    (lambda (_%$obj393444%_ _%arguments393445%_)
      (let* ((_%$obj393454%_ _%$obj393444%_)
             (_%arguments393459%_ _%arguments393445%_))
        (##unchecked-structure-set!
         _%$obj393454%_
         _%arguments393459%_
         '5
         '#f
         '#f))))
  (define gxc#indexed-operations-arguments-set!
    (lambda (_%$obj393415%_ _%arguments393416%_)
      (let* ((_%$obj393429%_
              (let ((_%val393426%_ _%$obj393415%_))
                (if (##structure-direct-instance-of?
                     _%val393426%_
                     'gxc#indexed-operations::t)
                    _%val393426%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operations? val)
                         _%val393426%_))
                      '#!void))))
             (_%arguments393434%_
              (let ((_g395979_ _%arguments393416%_))
                (if (##structure-direct-instance-of? _g395979_ 'HashTable::t)
                    _g395979_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395979_))))))
        (gxc#__indexed-operations-arguments-set!
         _%$obj393429%_
         _%arguments393434%_))))
  (define gxc#__indexed-operations-stores-set!
    (lambda (_%$obj393390%_ _%stores393391%_)
      (let* ((_%$obj393400%_ _%$obj393390%_)
             (_%stores393405%_ _%stores393391%_))
        (##unchecked-structure-set!
         _%$obj393400%_
         _%stores393405%_
         '6
         '#f
         '#f))))
  (define gxc#indexed-operations-stores-set!
    (lambda (_%$obj393361%_ _%stores393362%_)
      (let* ((_%$obj393375%_
              (let ((_%val393372%_ _%$obj393361%_))
                (if (##structure-direct-instance-of?
                     _%val393372%_
                     'gxc#indexed-operations::t)
                    _%val393372%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operations? val)
                         _%val393372%_))
                      '#!void))))
             (_%stores393380%_
              (let ((_g395980_ _%stores393362%_))
                (if (##structure-direct-instance-of? _g395980_ 'HashTable::t)
                    _g395980_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395980_))))))
        (gxc#__indexed-operations-stores-set!
         _%$obj393375%_
         _%stores393380%_))))
  (define gxc#__indexed-operations-queries-set!
    (lambda (_%$obj393336%_ _%queries393337%_)
      (let* ((_%$obj393346%_ _%$obj393336%_)
             (_%queries393351%_ _%queries393337%_))
        (##unchecked-structure-set!
         _%$obj393346%_
         _%queries393351%_
         '8
         '#f
         '#f))))
  (define gxc#indexed-operations-queries-set!
    (lambda (_%$obj393307%_ _%queries393308%_)
      (let* ((_%$obj393321%_
              (let ((_%val393318%_ _%$obj393307%_))
                (if (##structure-direct-instance-of?
                     _%val393318%_
                     'gxc#indexed-operations::t)
                    _%val393318%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operations? val)
                         _%val393318%_))
                      '#!void))))
             (_%queries393326%_
              (let ((_g395981_ _%queries393308%_))
                (if (##structure-direct-instance-of? _g395981_ 'HashTable::t)
                    _g395981_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395981_))))))
        (gxc#__indexed-operations-queries-set!
         _%$obj393321%_
         _%queries393326%_))))
  (define gxc#__indexed-operations-result-operations-set!
    (lambda (_%$obj393282%_ _%result-operations393283%_)
      (let* ((_%$obj393292%_ _%$obj393282%_)
             (_%result-operations393297%_ _%result-operations393283%_))
        (##unchecked-structure-set!
         _%$obj393292%_
         _%result-operations393297%_
         '9
         '#f
         '#f))))
  (define gxc#indexed-operations-result-operations-set!
    (lambda (_%$obj393252%_ _%result-operations393254%_)
      (let* ((_%$obj393267%_
              (let ((_%val393264%_ _%$obj393252%_))
                (if (##structure-direct-instance-of?
                     _%val393264%_
                     'gxc#indexed-operations::t)
                    _%val393264%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operations? val)
                         _%val393264%_))
                      '#!void))))
             (_%result-operations393272%_
              (let ((_g395982_ _%result-operations393254%_))
                (if (##structure-direct-instance-of? _g395982_ 'HashTable::t)
                    _g395982_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395982_))))))
        (gxc#__indexed-operations-result-operations-set!
         _%$obj393267%_
         _%result-operations393272%_))))
  (define gxc#__collect-indexed-operations
    (lambda (_%rules391568%_)
      (let ((_%rules391577%_ _%rules391568%_))
        (let ((_%calls391589%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%lengths391590%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%elements391591%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (for-each
           (lambda (_%rule391593%_)
             (let* ((_%$%rule391594391614%_ _%rule391593%_)
                    (_%$%else391596391622%_ (lambda () '#!void))
                    (_%$%K391598391681%_
                     (lambda (_%element391625%_ _%pred391626%_ _%kind391627%_)
                       (let* ((_%h391641%_ _%elements391591%_)
                              (_%key391644%_ _%kind391627%_)
                              (_%value391647%_
                               (cons _%pred391626%_
                                     (cons _%element391625%_ '())))
                              (_%key391669%_
                               (let ((_%owner391661%_ _%h391641%_)
                                     (_%candidate391663%_ _%key391644%_))
                                 _%candidate391663%_))
                              (_%value391679%_
                               (let ((_%owner391671%_ _%h391641%_)
                                     (_%candidate391673%_ _%value391647%_))
                                 _%candidate391673%_)))
                         (##fast-call
                          __hash-put!
                          _%h391641%_
                          _%key391669%_
                          _%value391679%_)))))
               (if (pair? _%$%rule391594391614%_)
                   (let ((_%$%tl391600391684%_ (##cdr _%$%rule391594391614%_)))
                     (if (pair? _%$%tl391600391684%_)
                         (let ((_%$%hd391601391687%_
                                (##car _%$%tl391600391684%_))
                               (_%$%tl391602391689%_
                                (##cdr _%$%tl391600391684%_)))
                           (if (pair? _%$%hd391601391687%_)
                               (let ((_%$%hd391605391692%_
                                      (##car _%$%hd391601391687%_))
                                     (_%$%tl391606391694%_
                                      (##cdr _%$%hd391601391687%_)))
                                 (if (##eq? _%$%hd391605391692%_
                                            'indexed-elements)
                                     (if (pair? _%$%tl391606391694%_)
                                         (let ((_%$%hd391607391697%_
                                                (##car _%$%tl391606391694%_))
                                               (_%$%tl391608391699%_
                                                (##cdr _%$%tl391606391694%_)))
                                           (let ((_%kind391702%_
                                                  _%$%hd391607391697%_))
                                             (if (pair? _%$%tl391608391699%_)
                                                 (let ((_%$%hd391609391704%_
                                                        (##car _%$%tl391608391699%_))
                                                       (_%$%tl391610391706%_
                                                        (##cdr _%$%tl391608391699%_)))
                                                   (let ((_%pred391709%_
                                                          _%$%hd391609391704%_))
                                                     (if (pair? _%$%tl391610391706%_)
                                                         (let ((_%$%hd391611391711%_
                                                                (##car _%$%tl391610391706%_))
                                                               (_%$%tl391612391713%_
                                                                (##cdr _%$%tl391610391706%_)))
                                                           (let ((_%element391716%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd391611391711%_))
                     (if (null? _%$%tl391612391713%_)
                         (if (pair? _%$%tl391602391689%_)
                             (let ((_%$%hd391603391718%_
                                    (##car _%$%tl391602391689%_))
                                   (_%$%tl391604391720%_
                                    (##cdr _%$%tl391602391689%_)))
                               (if (null? _%$%hd391603391718%_)
                                   (if (null? _%$%tl391604391720%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K391598391681%_
                                          _%element391716%_
                                          _%pred391709%_
                                          _%kind391702%_))
                                       '#!void)
                                   '#!void))
                             '#!void)
                         '#!void)))
                 '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#!void)))
                                         '#!void)
                                     '#!void))
                               '#!void))
                         '#!void))
                   '#!void)))
           (let* ((_%h391730%_ _%rules391577%_)
                  (_%key391733%_ 'indexed-elements)
                  (_%default391736%_ '())
                  (_%key391758%_
                   (let ((_%owner391750%_ _%h391730%_)
                         (_%candidate391752%_ _%key391733%_))
                     _%candidate391752%_)))
             (##fast-call
              __hash-ref__case1
              _%h391730%_
              _%key391758%_
              _%default391736%_)))
          (for-each
           (lambda (_%rule391760%_)
             (let* ((_%$%rule391761391781%_ _%rule391760%_)
                    (_%$%else391763391789%_ (lambda () '#!void))
                    (_%$%K391765391937%_
                     (lambda (_%kind391792%_
                              _%unchecked391793%_
                              _%name391794%_)
                       (let* ((_%spec391832%_
                               (let* ((_%h391806%_ _%elements391591%_)
                                      (_%key391809%_ _%kind391792%_)
                                      (_%key391830%_
                                       (let ((_%owner391822%_ _%h391806%_)
                                             (_%candidate391824%_
                                              _%key391809%_))
                                         _%candidate391824%_)))
                                 (##fast-call
                                  __hash-get
                                  _%h391806%_
                                  _%key391830%_)))
                              (_%h391840%_ _%lengths391590%_)
                              (_%key391843%_ _%name391794%_)
                              (_%value391906%_
                               (let* ((_%length391846%_ _%unchecked391793%_)
                                      (_%kind391849%_ _%kind391792%_)
                                      (_%predicate391852%_
                                       (if _%spec391832%_
                                           (car _%spec391832%_)
                                           '#f))
                                      (_%element391855%_
                                       (if _%spec391832%_
                                           (cadr _%spec391832%_)
                                           '#f))
                                      (_%literal-folder391858%_
                                       (let ()
                                         (##fast-call
                                          agetq__0
                                          _%name391794%_
                                          gxc#indexed-literal-folders)))
                                      (_%length391865%_
                                       (let ((_%val391862%_ _%length391846%_))
                                         (if (symbol? _%val391862%_)
                                             _%val391862%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (__raise-contract-violation
                                                  'gerbil/compiler/optimize-proof
                                                  '(symbol? val)
                                                  _%val391862%_))
                                               '#!void))))
                                      (_%kind391880%_
                                       (let ((_%val391877%_ _%kind391849%_))
                                         (if (symbol? _%val391877%_)
                                             _%val391877%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (__raise-contract-violation
                                                  'gerbil/compiler/optimize-proof
                                                  '(symbol? val)
                                                  _%val391877%_))
                                               '#!void))))
                                      (_%predicate391891%_
                                       (let ((_%val391883%_
                                              _%predicate391852%_))
                                         (if (or (not _%val391883%_)
                                                 (symbol? _%val391883%_))
                                             _%val391883%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (__raise-contract-violation
                                                  'gerbil/compiler/optimize-proof
                                                  '((lambda (val)
                                                      (or (not val)
                                                          (symbol? val)))
                                                    val)
                                                  _%val391883%_))
                                               '#!void))))
                                      (_%element391902%_
                                       (let ((_%val391894%_ _%element391855%_))
                                         (if (or (not _%val391894%_)
                                                 (symbol? _%val391894%_))
                                             _%val391894%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (__raise-contract-violation
                                                  'gerbil/compiler/optimize-proof
                                                  '((lambda (val)
                                                      (or (not val)
                                                          (symbol? val)))
                                                    val)
                                                  _%val391894%_))
                                               '#!void)))))
                                 (gxc#__make-indexed-family
                                  _%length391865%_
                                  _%kind391880%_
                                  _%predicate391891%_
                                  _%element391902%_
                                  _%literal-folder391858%_)))
                              (_%key391925%_
                               (let ((_%owner391917%_ _%h391840%_)
                                     (_%candidate391919%_ _%key391843%_))
                                 _%candidate391919%_))
                              (_%value391935%_
                               (let ((_%owner391927%_ _%h391840%_)
                                     (_%candidate391929%_ _%value391906%_))
                                 _%candidate391929%_)))
                         (##fast-call
                          __hash-put!
                          _%h391840%_
                          _%key391925%_
                          _%value391935%_)))))
               (if (pair? _%$%rule391761391781%_)
                   (let ((_%$%tl391767391940%_ (##cdr _%$%rule391761391781%_)))
                     (if (pair? _%$%tl391767391940%_)
                         (let ((_%$%hd391768391943%_
                                (##car _%$%tl391767391940%_))
                               (_%$%tl391769391945%_
                                (##cdr _%$%tl391767391940%_)))
                           (if (pair? _%$%hd391768391943%_)
                               (let ((_%$%hd391772391948%_
                                      (##car _%$%hd391768391943%_))
                                     (_%$%tl391773391950%_
                                      (##cdr _%$%hd391768391943%_)))
                                 (if (##eq? _%$%hd391772391948%_
                                            'indexed-length)
                                     (if (pair? _%$%tl391773391950%_)
                                         (let ((_%$%hd391774391953%_
                                                (##car _%$%tl391773391950%_))
                                               (_%$%tl391775391955%_
                                                (##cdr _%$%tl391773391950%_)))
                                           (let ((_%name391958%_
                                                  _%$%hd391774391953%_))
                                             (if (pair? _%$%tl391775391955%_)
                                                 (let ((_%$%hd391776391960%_
                                                        (##car _%$%tl391775391955%_))
                                                       (_%$%tl391777391962%_
                                                        (##cdr _%$%tl391775391955%_)))
                                                   (let ((_%unchecked391965%_
                                                          _%$%hd391776391960%_))
                                                     (if (pair? _%$%tl391777391962%_)
                                                         (let ((_%$%hd391778391967%_
                                                                (##car _%$%tl391777391962%_))
                                                               (_%$%tl391779391969%_
                                                                (##cdr _%$%tl391777391962%_)))
                                                           (let ((_%kind391972%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd391778391967%_))
                     (if (null? _%$%tl391779391969%_)
                         (if (pair? _%$%tl391769391945%_)
                             (let ((_%$%hd391770391974%_
                                    (##car _%$%tl391769391945%_))
                                   (_%$%tl391771391976%_
                                    (##cdr _%$%tl391769391945%_)))
                               (if (null? _%$%hd391770391974%_)
                                   (if (null? _%$%tl391771391976%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K391765391937%_
                                          _%kind391972%_
                                          _%unchecked391965%_
                                          _%name391958%_))
                                       '#!void)
                                   '#!void))
                             '#!void)
                         '#!void)))
                 '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#!void)))
                                         '#!void)
                                     '#!void))
                               '#!void))
                         '#!void))
                   '#!void)))
           (let* ((_%h391986%_ _%rules391577%_)
                  (_%key391989%_ 'indexed-length)
                  (_%default391992%_ '())
                  (_%key392014%_
                   (let ((_%owner392006%_ _%h391986%_)
                         (_%candidate392008%_ _%key391989%_))
                     _%candidate392008%_)))
             (##fast-call
              __hash-ref__case1
              _%h391986%_
              _%key392014%_
              _%default391992%_)))
          (for-each
           (lambda (_%rule392016%_)
             (let* ((_%$%rule392017392039%_ _%rule392016%_)
                    (_%$%else392019392047%_ (lambda () '#!void))
                    (_%$%K392021392176%_
                     (lambda (_%mode392050%_
                              _%length392051%_
                              _%unchecked392052%_
                              _%name392053%_)
                       (let ((_%$%family392054392092%_
                              (let* ((_%h392066%_ _%lengths391590%_)
                                     (_%key392069%_ _%length392051%_)
                                     (_%key392090%_
                                      (let ((_%owner392082%_ _%h392066%_)
                                            (_%candidate392084%_
                                             _%key392069%_))
                                        _%candidate392084%_)))
                                (##fast-call
                                 __hash-get
                                 _%h392066%_
                                 _%key392090%_))))
                         (if _%$%family392054392092%_
                             (let ((_%family392094%_ _%$%family392054392092%_))
                               (if (memq _%mode392050%_ '(ref set!))
                                   (let* ((_%h392103%_ _%calls391589%_)
                                          (_%key392106%_ _%name392053%_)
                                          (_%value392145%_
                                           (let* ((_%unchecked392109%_
                                                   _%unchecked392052%_)
                                                  (_%family392112%_
                                                   _%family392094%_)
                                                  (_%setter?392115%_
                                                   (eq? _%mode392050%_ 'set!))
                                                  (_%unchecked392122%_
                                                   (let ((_%val392119%_
                                                          _%unchecked392109%_))
                                                     (if (symbol? _%val392119%_)
                                                         _%val392119%_
                                                         (begin
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (__raise-contract-violation
                                                              'gerbil/compiler/optimize-proof
                                                              '(symbol? val)
                                                              _%val392119%_))
                                                           '#!void))))
                                                  (_%family392135%_
                                                   (let ((_%val392132%_
                                                          _%family392112%_))
                                                     (if (##structure-direct-instance-of?
                                                          _%val392132%_
                                                          'gxc#indexed-family::t)
                                                         _%val392132%_
                                                         (begin
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (__raise-contract-violation
                                                              'gerbil/compiler/optimize-proof
                                                              '(indexed-family?
                                                                val)
                                                              _%val392132%_))
                                                           '#!void))))
                                                  (_%setter?392141%_
                                                   (let ((_%val392138%_
                                                          _%setter?392115%_))
                                                     _%val392138%_)))
                                             (gxc#__make-indexed-operation
                                              _%unchecked392122%_
                                              _%family392135%_
                                              _%setter?392141%_)))
                                          (_%key392164%_
                                           (let ((_%owner392156%_ _%h392103%_)
                                                 (_%candidate392158%_
                                                  _%key392106%_))
                                             _%candidate392158%_))
                                          (_%value392174%_
                                           (let ((_%owner392166%_ _%h392103%_)
                                                 (_%candidate392168%_
                                                  _%value392145%_))
                                             _%candidate392168%_)))
                                     (##fast-call
                                      __hash-put!
                                      _%h392103%_
                                      _%key392164%_
                                      _%value392174%_))
                                   '#!void))
                             '#f)))))
               (if (pair? _%$%rule392017392039%_)
                   (let ((_%$%tl392023392179%_ (##cdr _%$%rule392017392039%_)))
                     (if (pair? _%$%tl392023392179%_)
                         (let ((_%$%hd392024392182%_
                                (##car _%$%tl392023392179%_))
                               (_%$%tl392025392184%_
                                (##cdr _%$%tl392023392179%_)))
                           (if (pair? _%$%hd392024392182%_)
                               (let ((_%$%hd392028392187%_
                                      (##car _%$%hd392024392182%_))
                                     (_%$%tl392029392189%_
                                      (##cdr _%$%hd392024392182%_)))
                                 (if (##eq? _%$%hd392028392187%_
                                            'indexed-operation)
                                     (if (pair? _%$%tl392029392189%_)
                                         (let ((_%$%hd392030392192%_
                                                (##car _%$%tl392029392189%_))
                                               (_%$%tl392031392194%_
                                                (##cdr _%$%tl392029392189%_)))
                                           (let ((_%name392197%_
                                                  _%$%hd392030392192%_))
                                             (if (pair? _%$%tl392031392194%_)
                                                 (let ((_%$%hd392032392199%_
                                                        (##car _%$%tl392031392194%_))
                                                       (_%$%tl392033392201%_
                                                        (##cdr _%$%tl392031392194%_)))
                                                   (let ((_%unchecked392204%_
                                                          _%$%hd392032392199%_))
                                                     (if (pair? _%$%tl392033392201%_)
                                                         (let ((_%$%hd392034392206%_
                                                                (##car _%$%tl392033392201%_))
                                                               (_%$%tl392035392208%_
                                                                (##cdr _%$%tl392033392201%_)))
                                                           (let ((_%length392211%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd392034392206%_))
                     (if (pair? _%$%tl392035392208%_)
                         (let ((_%$%hd392036392213%_
                                (##car _%$%tl392035392208%_))
                               (_%$%tl392037392215%_
                                (##cdr _%$%tl392035392208%_)))
                           (let ((_%mode392218%_ _%$%hd392036392213%_))
                             (if (null? _%$%tl392037392215%_)
                                 (if (pair? _%$%tl392025392184%_)
                                     (let ((_%$%hd392026392220%_
                                            (##car _%$%tl392025392184%_))
                                           (_%$%tl392027392222%_
                                            (##cdr _%$%tl392025392184%_)))
                                       (if (null? _%$%hd392026392220%_)
                                           (if (null? _%$%tl392027392222%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%K392021392176%_
                                                  _%mode392218%_
                                                  _%length392211%_
                                                  _%unchecked392204%_
                                                  _%name392197%_))
                                               '#!void)
                                           '#!void))
                                     '#!void)
                                 '#!void)))
                         '#!void)))
                 '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#!void)))
                                         '#!void)
                                     '#!void))
                               '#!void))
                         '#!void))
                   '#!void)))
           (let* ((_%h392232%_ _%rules391577%_)
                  (_%key392235%_ 'indexed-operation)
                  (_%default392238%_ '())
                  (_%key392260%_
                   (let ((_%owner392252%_ _%h392232%_)
                         (_%candidate392254%_ _%key392235%_))
                     _%candidate392254%_)))
             (##fast-call
              __hash-ref__case1
              _%h392232%_
              _%key392260%_
              _%default392238%_)))
          (let ((_%constructors392262%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%results392263%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%arguments392264%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%stores392265%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%store-relations392266%_ '())
                (_%queries392267%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%result-operations392268%_
                 (let () (declare (not safe)) (make-hash-table-eq))))
            (for-each
             (lambda (_%rule392270%_)
               (let* ((_%$%g392271392282%_ (cadr _%rule392270%_))
                      (_%$%E392273392286%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g392271392282%_
                                  '([_ op kind])))
                         '#!void))
                      (_%$%K392274392342%_
                       (lambda (_%kind392289%_ _%op392290%_)
                         (let* ((_%h392302%_ _%constructors392262%_)
                                (_%key392305%_ _%op392290%_)
                                (_%value392308%_ _%kind392289%_)
                                (_%key392330%_
                                 (let ((_%owner392322%_ _%h392302%_)
                                       (_%candidate392324%_ _%key392305%_))
                                   _%candidate392324%_))
                                (_%value392340%_
                                 (let ((_%owner392332%_ _%h392302%_)
                                       (_%candidate392334%_ _%value392308%_))
                                   _%candidate392334%_)))
                           (##fast-call
                            __hash-put!
                            _%h392302%_
                            _%key392330%_
                            _%value392340%_)))))
                 (if (pair? _%$%g392271392282%_)
                     (let ((_%$%tl392276392345%_ (##cdr _%$%g392271392282%_)))
                       (if (pair? _%$%tl392276392345%_)
                           (let ((_%$%hd392277392348%_
                                  (##car _%$%tl392276392345%_))
                                 (_%$%tl392278392350%_
                                  (##cdr _%$%tl392276392345%_)))
                             (let ((_%op392353%_ _%$%hd392277392348%_))
                               (if (pair? _%$%tl392278392350%_)
                                   (let ((_%$%hd392279392355%_
                                          (##car _%$%tl392278392350%_))
                                         (_%$%tl392280392357%_
                                          (##cdr _%$%tl392278392350%_)))
                                     (let ((_%kind392360%_
                                            _%$%hd392279392355%_))
                                       (if (null? _%$%tl392280392357%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K392274392342%_
                                              _%kind392360%_
                                              _%op392353%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E392273392286%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E392273392286%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E392273392286%_))))
                     (let () (declare (not safe)) (_%$%E392273392286%_)))))
             (let* ((_%h392369%_ _%rules391577%_)
                    (_%key392372%_ 'indexed-constructor)
                    (_%default392375%_ '())
                    (_%key392397%_
                     (let ((_%owner392389%_ _%h392369%_)
                           (_%candidate392391%_ _%key392372%_))
                       _%candidate392391%_)))
               (##fast-call
                __hash-ref__case1
                _%h392369%_
                _%key392397%_
                _%default392375%_)))
            (for-each
             (lambda (_%rule392399%_)
               (let* ((_%$%g392400392411%_ (cadr _%rule392399%_))
                      (_%$%E392402392415%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g392400392411%_
                                  '([_ op relation])))
                         '#!void))
                      (_%$%K392403392470%_
                       (lambda (_%relation392418%_ _%op392419%_)
                         (let* ((_%h392430%_ _%result-operations392268%_)
                                (_%key392433%_ _%op392419%_)
                                (_%value392436%_ _%relation392418%_)
                                (_%key392458%_
                                 (let ((_%owner392450%_ _%h392430%_)
                                       (_%candidate392452%_ _%key392433%_))
                                   _%candidate392452%_))
                                (_%value392468%_
                                 (let ((_%owner392460%_ _%h392430%_)
                                       (_%candidate392462%_ _%value392436%_))
                                   _%candidate392462%_)))
                           (##fast-call
                            __hash-put!
                            _%h392430%_
                            _%key392458%_
                            _%value392468%_)))))
                 (if (pair? _%$%g392400392411%_)
                     (let ((_%$%tl392405392473%_ (##cdr _%$%g392400392411%_)))
                       (if (pair? _%$%tl392405392473%_)
                           (let ((_%$%hd392406392476%_
                                  (##car _%$%tl392405392473%_))
                                 (_%$%tl392407392478%_
                                  (##cdr _%$%tl392405392473%_)))
                             (let ((_%op392481%_ _%$%hd392406392476%_))
                               (if (pair? _%$%tl392407392478%_)
                                   (let ((_%$%hd392408392483%_
                                          (##car _%$%tl392407392478%_))
                                         (_%$%tl392409392485%_
                                          (##cdr _%$%tl392407392478%_)))
                                     (let ((_%relation392488%_
                                            _%$%hd392408392483%_))
                                       (if (null? _%$%tl392409392485%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K392403392470%_
                                              _%relation392488%_
                                              _%op392481%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E392402392415%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E392402392415%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E392402392415%_))))
                     (let () (declare (not safe)) (_%$%E392402392415%_)))))
             (let* ((_%h392497%_ _%rules391577%_)
                    (_%key392500%_ 'result-operation)
                    (_%default392503%_ '())
                    (_%key392525%_
                     (let ((_%owner392517%_ _%h392497%_)
                           (_%candidate392519%_ _%key392500%_))
                       _%candidate392519%_)))
               (##fast-call
                __hash-ref__case1
                _%h392497%_
                _%key392525%_
                _%default392503%_)))
            (for-each
             (lambda (_%rule392527%_)
               (let* ((_%$%g392528392539%_ (cadr _%rule392527%_))
                      (_%$%E392530392543%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g392528392539%_
                                  '([_ op relation])))
                         '#!void))
                      (_%$%K392531392598%_
                       (lambda (_%relation392546%_ _%op392547%_)
                         (let* ((_%h392558%_ _%queries392267%_)
                                (_%key392561%_ _%op392547%_)
                                (_%value392564%_ _%relation392546%_)
                                (_%key392586%_
                                 (let ((_%owner392578%_ _%h392558%_)
                                       (_%candidate392580%_ _%key392561%_))
                                   _%candidate392580%_))
                                (_%value392596%_
                                 (let ((_%owner392588%_ _%h392558%_)
                                       (_%candidate392590%_ _%value392564%_))
                                   _%candidate392590%_)))
                           (##fast-call
                            __hash-put!
                            _%h392558%_
                            _%key392586%_
                            _%value392596%_)))))
                 (if (pair? _%$%g392528392539%_)
                     (let ((_%$%tl392533392601%_ (##cdr _%$%g392528392539%_)))
                       (if (pair? _%$%tl392533392601%_)
                           (let ((_%$%hd392534392604%_
                                  (##car _%$%tl392533392601%_))
                                 (_%$%tl392535392606%_
                                  (##cdr _%$%tl392533392601%_)))
                             (let ((_%op392609%_ _%$%hd392534392604%_))
                               (if (pair? _%$%tl392535392606%_)
                                   (let ((_%$%hd392536392611%_
                                          (##car _%$%tl392535392606%_))
                                         (_%$%tl392537392613%_
                                          (##cdr _%$%tl392535392606%_)))
                                     (let ((_%relation392616%_
                                            _%$%hd392536392611%_))
                                       (if (null? _%$%tl392537392613%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K392531392598%_
                                              _%relation392616%_
                                              _%op392609%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E392530392543%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E392530392543%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E392530392543%_))))
                     (let () (declare (not safe)) (_%$%E392530392543%_)))))
             (let* ((_%h392625%_ _%rules391577%_)
                    (_%key392628%_ 'field-query)
                    (_%default392631%_ '())
                    (_%key392653%_
                     (let ((_%owner392645%_ _%h392625%_)
                           (_%candidate392647%_ _%key392628%_))
                       _%candidate392647%_)))
               (##fast-call
                __hash-ref__case1
                _%h392625%_
                _%key392653%_
                _%default392631%_)))
            (for-each
             (lambda (_%rule392655%_)
               (let* ((_%$%g392656392667%_ (cadr _%rule392655%_))
                      (_%$%E392658392671%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g392656392667%_
                                  '([_ op field])))
                         '#!void))
                      (_%$%K392659392756%_
                       (lambda (_%field392674%_ _%op392675%_)
                         (let* ((_%klass392708%_
                                 (let ((_%$%proc392676392678%_
                                        (let ()
                                          (##fast-call
                                           gxc#optimizer-lookup-type
                                           _%op392675%_))))
                                   (if _%$%proc392676392678%_
                                       (let* ((_%proc392680%_
                                               _%$%proc392676392678%_)
                                              (_%$%_392681392683%_
                                               (##structure-instance-of?
                                                _%proc392680%_
                                                'gxc#!primitive-lambda::t)))
                                         (if _%$%_392681392683%_
                                             (let* ((_%_392692%_
                                                     _%$%_392681392683%_)
                                                    (_%$%sig392694392696%_
                                                     (##structure-ref
                                                      _%proc392680%_
                                                      '2
                                                      gxc#!procedure::t
                                                      '#f)))
                                               (if _%$%sig392694392696%_
                                                   (let* ((_%sig392699%_
                                                           _%$%sig392694392696%_)
                                                          (_%$%args392701392703%_
                                                           (##unchecked-structure-ref
                                                            _%sig392699%_
                                                            '3
                                                            '#f
                                                            '#f)))
                                                     (if _%$%args392701392703%_
                                                         (let ((_%args392705%_
                                                                _%$%args392701392703%_))
                                                           (if (pair? _%args392705%_)
                                                               (let ((__tmp396019
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##car _%args392705%_)))
                         (##fast-call gxc#optimizer-lookup-class __tmp396019))
                       '#f))
                 '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f))
                                             '#f))
                                       '#f)))
                                (_%h392716%_ _%stores392265%_)
                                (_%key392719%_ _%op392675%_)
                                (_%value392722%_
                                 (cons _%field392674%_ _%klass392708%_))
                                (_%key392744%_
                                 (let ((_%owner392736%_ _%h392716%_)
                                       (_%candidate392738%_ _%key392719%_))
                                   _%candidate392738%_))
                                (_%value392754%_
                                 (let ((_%owner392746%_ _%h392716%_)
                                       (_%candidate392748%_ _%value392722%_))
                                   _%candidate392748%_)))
                           (##fast-call
                            __hash-put!
                            _%h392716%_
                            _%key392744%_
                            _%value392754%_))
                         (if (memq _%field392674%_ _%store-relations392266%_)
                             '#!void
                             (set! _%store-relations392266%_
                                   (cons _%field392674%_
                                         _%store-relations392266%_))))))
                 (if (pair? _%$%g392656392667%_)
                     (let ((_%$%tl392661392759%_ (##cdr _%$%g392656392667%_)))
                       (if (pair? _%$%tl392661392759%_)
                           (let ((_%$%hd392662392762%_
                                  (##car _%$%tl392661392759%_))
                                 (_%$%tl392663392764%_
                                  (##cdr _%$%tl392661392759%_)))
                             (let ((_%op392767%_ _%$%hd392662392762%_))
                               (if (pair? _%$%tl392663392764%_)
                                   (let ((_%$%hd392664392769%_
                                          (##car _%$%tl392663392764%_))
                                         (_%$%tl392665392771%_
                                          (##cdr _%$%tl392663392764%_)))
                                     (let ((_%field392774%_
                                            _%$%hd392664392769%_))
                                       (if (null? _%$%tl392665392771%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K392659392756%_
                                              _%field392774%_
                                              _%op392767%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E392658392671%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E392658392671%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E392658392671%_))))
                     (let () (declare (not safe)) (_%$%E392658392671%_)))))
             (let* ((_%h392783%_ _%rules391577%_)
                    (_%key392786%_ 'field-store)
                    (_%default392789%_ '())
                    (_%key392811%_
                     (let ((_%owner392803%_ _%h392783%_)
                           (_%candidate392805%_ _%key392786%_))
                       _%candidate392805%_)))
               (##fast-call
                __hash-ref__case1
                _%h392783%_
                _%key392811%_
                _%default392789%_)))
            (for-each
             (lambda (_%rule392813%_)
               (let* ((_%$%rule392814392834%_ _%rule392813%_)
                      (_%$%else392816392842%_ (lambda () '#!void))
                      (_%$%K392818392917%_
                       (lambda (_%pred392845%_ _%arity392846%_ _%proc392847%_)
                         (let* ((_%h392861%_ _%results392263%_)
                                (_%key392864%_ _%proc392847%_)
                                (_%update392871%_
                                 (lambda (_%$%g392866392868%_)
                                   (cons (cons _%arity392846%_ _%pred392845%_)
                                         _%$%g392866392868%_)))
                                (_%default392874%_ '())
                                (_%key392899%_
                                 (let ((_%owner392891%_ _%h392861%_)
                                       (_%candidate392893%_ _%key392864%_))
                                   _%candidate392893%_))
                                (_%update392915%_
                                 (let ((_%owner392901%_ _%h392861%_)
                                       (_%candidate392903%_ _%update392871%_))
                                   _%candidate392903%_)))
                           (##fast-call
                            __hash-update!__case1
                            _%h392861%_
                            _%key392899%_
                            _%update392915%_
                            _%default392874%_)))))
                 (if (pair? _%$%rule392814392834%_)
                     (let ((_%$%tl392820392920%_
                            (##cdr _%$%rule392814392834%_)))
                       (if (pair? _%$%tl392820392920%_)
                           (let ((_%$%hd392821392923%_
                                  (##car _%$%tl392820392920%_))
                                 (_%$%tl392822392925%_
                                  (##cdr _%$%tl392820392920%_)))
                             (if (pair? _%$%hd392821392923%_)
                                 (let ((_%$%hd392825392928%_
                                        (##car _%$%hd392821392923%_))
                                       (_%$%tl392826392930%_
                                        (##cdr _%$%hd392821392923%_)))
                                   (if (##eq? _%$%hd392825392928%_
                                              'result-predicate)
                                       (if (pair? _%$%tl392826392930%_)
                                           (let ((_%$%hd392827392933%_
                                                  (##car _%$%tl392826392930%_))
                                                 (_%$%tl392828392935%_
                                                  (##cdr _%$%tl392826392930%_)))
                                             (let ((_%proc392938%_
                                                    _%$%hd392827392933%_))
                                               (if (pair? _%$%tl392828392935%_)
                                                   (let ((_%$%hd392829392940%_
                                                          (##car _%$%tl392828392935%_))
                                                         (_%$%tl392830392942%_
                                                          (##cdr _%$%tl392828392935%_)))
                                                     (let ((_%arity392945%_
                                                            _%$%hd392829392940%_))
                                                       (if (pair? _%$%tl392830392942%_)
                                                           (let ((_%$%hd392831392947%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl392830392942%_))
                         (_%$%tl392832392949%_ (##cdr _%$%tl392830392942%_)))
                     (let ((_%pred392952%_ _%$%hd392831392947%_))
                       (if (null? _%$%tl392832392949%_)
                           (if (pair? _%$%tl392822392925%_)
                               (let ((_%$%hd392823392954%_
                                      (##car _%$%tl392822392925%_))
                                     (_%$%tl392824392956%_
                                      (##cdr _%$%tl392822392925%_)))
                                 (if (null? _%$%hd392823392954%_)
                                     (if (null? _%$%tl392824392956%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K392818392917%_
                                            _%pred392952%_
                                            _%arity392945%_
                                            _%proc392938%_))
                                         '#!void)
                                     '#!void))
                               '#!void)
                           '#!void)))
                   '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)))
                                           '#!void)
                                       '#!void))
                                 '#!void))
                           '#!void))
                     '#!void)))
             (let* ((_%h392966%_ _%rules391577%_)
                    (_%key392969%_ 'result-predicate)
                    (_%default392972%_ '())
                    (_%key392994%_
                     (let ((_%owner392986%_ _%h392966%_)
                           (_%candidate392988%_ _%key392969%_))
                       _%candidate392988%_)))
               (##fast-call
                __hash-ref__case1
                _%h392966%_
                _%key392994%_
                _%default392972%_)))
            (for-each
             (lambda (_%rule392996%_)
               (let* ((_%$%rule392997393019%_ _%rule392996%_)
                      (_%$%else392999393027%_ (lambda () '#!void))
                      (_%$%K393001393103%_
                       (lambda (_%pred393030%_
                                _%position393031%_
                                _%arity393032%_
                                _%proc393033%_)
                         (let* ((_%h393047%_ _%arguments392264%_)
                                (_%key393050%_ _%proc393033%_)
                                (_%update393057%_
                                 (lambda (_%$%g393052393054%_)
                                   (cons (cons _%arity393032%_
                                               (cons _%position393031%_
                                                     (cons _%pred393030%_
                                                           '())))
                                         _%$%g393052393054%_)))
                                (_%default393060%_ '())
                                (_%key393085%_
                                 (let ((_%owner393077%_ _%h393047%_)
                                       (_%candidate393079%_ _%key393050%_))
                                   _%candidate393079%_))
                                (_%update393101%_
                                 (let ((_%owner393087%_ _%h393047%_)
                                       (_%candidate393089%_ _%update393057%_))
                                   _%candidate393089%_)))
                           (##fast-call
                            __hash-update!__case1
                            _%h393047%_
                            _%key393085%_
                            _%update393101%_
                            _%default393060%_)))))
                 (if (pair? _%$%rule392997393019%_)
                     (let ((_%$%tl393003393106%_
                            (##cdr _%$%rule392997393019%_)))
                       (if (pair? _%$%tl393003393106%_)
                           (let ((_%$%hd393004393109%_
                                  (##car _%$%tl393003393106%_))
                                 (_%$%tl393005393111%_
                                  (##cdr _%$%tl393003393106%_)))
                             (if (pair? _%$%hd393004393109%_)
                                 (let ((_%$%hd393008393114%_
                                        (##car _%$%hd393004393109%_))
                                       (_%$%tl393009393116%_
                                        (##cdr _%$%hd393004393109%_)))
                                   (if (##eq? _%$%hd393008393114%_
                                              'argument-predicate)
                                       (if (pair? _%$%tl393009393116%_)
                                           (let ((_%$%hd393010393119%_
                                                  (##car _%$%tl393009393116%_))
                                                 (_%$%tl393011393121%_
                                                  (##cdr _%$%tl393009393116%_)))
                                             (let ((_%proc393124%_
                                                    _%$%hd393010393119%_))
                                               (if (pair? _%$%tl393011393121%_)
                                                   (let ((_%$%hd393012393126%_
                                                          (##car _%$%tl393011393121%_))
                                                         (_%$%tl393013393128%_
                                                          (##cdr _%$%tl393011393121%_)))
                                                     (let ((_%arity393131%_
                                                            _%$%hd393012393126%_))
                                                       (if (pair? _%$%tl393013393128%_)
                                                           (let ((_%$%hd393014393133%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl393013393128%_))
                         (_%$%tl393015393135%_ (##cdr _%$%tl393013393128%_)))
                     (let ((_%position393138%_ _%$%hd393014393133%_))
                       (if (pair? _%$%tl393015393135%_)
                           (let ((_%$%hd393016393140%_
                                  (##car _%$%tl393015393135%_))
                                 (_%$%tl393017393142%_
                                  (##cdr _%$%tl393015393135%_)))
                             (let ((_%pred393145%_ _%$%hd393016393140%_))
                               (if (null? _%$%tl393017393142%_)
                                   (if (pair? _%$%tl393005393111%_)
                                       (let ((_%$%hd393006393147%_
                                              (##car _%$%tl393005393111%_))
                                             (_%$%tl393007393149%_
                                              (##cdr _%$%tl393005393111%_)))
                                         (if (null? _%$%hd393006393147%_)
                                             (if (null? _%$%tl393007393149%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%K393001393103%_
                                                    _%pred393145%_
                                                    _%position393138%_
                                                    _%arity393131%_
                                                    _%proc393124%_))
                                                 '#!void)
                                             '#!void))
                                       '#!void)
                                   '#!void)))
                           '#!void)))
                   '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)))
                                           '#!void)
                                       '#!void))
                                 '#!void))
                           '#!void))
                     '#!void)))
             (let* ((_%h393159%_ _%rules391577%_)
                    (_%key393162%_ 'argument-predicate)
                    (_%default393165%_ '())
                    (_%key393187%_
                     (let ((_%owner393179%_ _%h393159%_)
                           (_%candidate393181%_ _%key393162%_))
                       _%candidate393181%_)))
               (##fast-call
                __hash-ref__case1
                _%h393159%_
                _%key393187%_
                _%default393165%_)))
            (let* ((_%calls393189%_ _%calls391589%_)
                   (_%lengths393192%_ _%lengths391590%_)
                   (_%constructors393195%_ _%constructors392262%_)
                   (_%results393198%_ _%results392263%_)
                   (_%arguments393201%_ _%arguments392264%_)
                   (_%stores393204%_ _%stores392265%_)
                   (_%store-relations393207%_ _%store-relations392266%_)
                   (_%queries393210%_ _%queries392267%_)
                   (_%result-operations393213%_ _%result-operations392268%_)
                   (_%calls393217%_ _%calls393189%_)
                   (_%lengths393230%_ _%lengths393192%_)
                   (_%constructors393233%_ _%constructors393195%_)
                   (_%results393236%_ _%results393198%_)
                   (_%arguments393239%_ _%arguments393201%_)
                   (_%stores393242%_ _%stores393204%_)
                   (_%queries393245%_ _%queries393210%_)
                   (_%result-operations393248%_ _%result-operations393213%_))
              (gxc#__make-indexed-operations
               _%calls393217%_
               _%lengths393230%_
               _%constructors393233%_
               _%results393236%_
               _%arguments393239%_
               _%stores393242%_
               _%store-relations393207%_
               _%queries393245%_
               _%result-operations393248%_)))))))
  (define gxc#collect-indexed-operations
    (lambda (_%rules391547%_)
      (let ((_%rules391556%_
             (let ((_g395983_ _%rules391547%_))
               (if (##structure-direct-instance-of? _g395983_ 'HashTable::t)
                   _g395983_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g395983_))))))
        (gxc#__collect-indexed-operations _%rules391556%_))))
  (define gxc#::find-proof-site::t
    (let ((__tmp396021 (list gxc#::find-code::t))
          (__tmp396020 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::find-proof-site::t
       '::find-proof-site
       __tmp396021
       '(indexed)
       __tmp396020
       '#f)))
  (define gxc#::find-proof-site?
    (let () (##fast-call __make-class-predicate gxc#::find-proof-site::t)))
  (define gxc#::find-proof-site-indexed
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::find-proof-site::t
       'indexed)))
  (define gxc#::find-proof-site-unchecked-indexed-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::find-proof-site::t
       'indexed)))
  (define gxc#&::find-proof-site-indexed
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::find-proof-site::t
       'indexed)))
  (define gxc#&::find-proof-site-unchecked-indexed-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::find-proof-site::t
       'indexed)))
  (define gxc#__make-::find-proof-site__%
    (lambda (_%@@keywords391508%_ _%$%indexed391505391509%_)
      (let* ((_%indexed391512%_
              (if (eq? _%$%indexed391505391509%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed391505391509%_))
             (_%indexed391522%_ _%indexed391512%_))
        (##structure gxc#::find-proof-site::t _%indexed391522%_))))
  (define gxc#__make-::find-proof-site__@
    (letrec ((_g396023_
              (lambda (_g396024_
                       #!optional
                       (_g396026_ '#!missing-argument)
                       #!rest
                       _g396025_)
                (if (##vector? _g396024_)
                    (let _g396027_ ((_g396029_ _g396026_) (_g396030_ #f))
                      (cond ((##not (##pair? _g396029_))
                             (##apply gxc#__make-::find-proof-site__%
                                      #f
                                      absent-value
                                      _g396026_))
                            ((##keyword? (##car _g396029_))
                             (let _g396028_ ((_g396029_ _g396029_)
                                             (_g396022_ absent-value))
                               (if (##pair? _g396029_)
                                   (let ((_g396031_ (##car _g396029_))
                                         (_g396032_ (##cdr _g396029_)))
                                     (cond ((##not (##pair? _g396032_))
                                            (##apply keyword-dispatch
                                                     _g396024_
                                                     _g396023_
                                                     _g396026_))
                                           ((and (##eq? _g396031_ 'indexed:)
                                                 (##eq? _g396022_
                                                        absent-value))
                                            (_g396028_
                                             (##cdr _g396032_)
                                             (##car _g396032_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g396024_
                                                     _g396023_
                                                     _g396026_))))
                                   (if _g396030_
                                       (begin
                                         (##set-cdr! _g396030_ '())
                                         (##apply gxc#__make-::find-proof-site__%
                                                  #f
                                                  _g396022_
                                                  _g396026_))
                                       (gxc#__make-::find-proof-site__%
                                        #f
                                        _g396022_)))))
                            ((or (##eq? (##car _g396029_) '#!key)
                                 (##eq? (##car _g396029_) '#!rest))
                             (##apply keyword-dispatch
                                      _g396024_
                                      _g396023_
                                      _g396026_))
                            (else (_g396027_ (##cdr _g396029_) _g396029_))))
                    (##apply gxc#__make-::find-proof-site__%
                             _g396024_
                             (symbolic-table-ref
                              _g396024_
                              'indexed:
                              absent-value)
                             (if (##eq? _g396026_ '#!missing-argument)
                                 _g396025_
                                 (##cons _g396026_ _g396025_)))))))
      _g396023_))
  (define gxc#__make-::find-proof-site
    (lambda _%$%args391506391544%_
      (gxc#__make-::find-proof-site__@ '#(indexed:) _%$%args391506391544%_)))
  (define gxc#make-::find-proof-site__%
    (lambda (_%@@keywords391462%_ _%$%indexed391459391463%_)
      (let* ((_%indexed391466%_
              (if (eq? _%$%indexed391459391463%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed391459391463%_))
             (_%indexed391479%_
              (let ((_%val391476%_ _%indexed391466%_))
                (if (##structure-direct-instance-of?
                     _%val391476%_
                     'gxc#indexed-operations::t)
                    _%val391476%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operations? val)
                         _%val391476%_))
                      '#!void)))))
        (gxc#__make-::find-proof-site__% '#f _%indexed391479%_))))
  (define gxc#make-::find-proof-site__@
    (letrec ((_g396034_
              (lambda (_g396035_
                       #!optional
                       (_g396037_ '#!missing-argument)
                       #!rest
                       _g396036_)
                (if (##vector? _g396035_)
                    (let _g396038_ ((_g396040_ _g396037_) (_g396041_ #f))
                      (cond ((##not (##pair? _g396040_))
                             (##apply gxc#make-::find-proof-site__%
                                      #f
                                      absent-value
                                      _g396037_))
                            ((##keyword? (##car _g396040_))
                             (let _g396039_ ((_g396040_ _g396040_)
                                             (_g396033_ absent-value))
                               (if (##pair? _g396040_)
                                   (let ((_g396042_ (##car _g396040_))
                                         (_g396043_ (##cdr _g396040_)))
                                     (cond ((##not (##pair? _g396043_))
                                            (##apply keyword-dispatch
                                                     _g396035_
                                                     _g396034_
                                                     _g396037_))
                                           ((and (##eq? _g396042_ 'indexed:)
                                                 (##eq? _g396033_
                                                        absent-value))
                                            (_g396039_
                                             (##cdr _g396043_)
                                             (##car _g396043_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g396035_
                                                     _g396034_
                                                     _g396037_))))
                                   (if _g396041_
                                       (begin
                                         (##set-cdr! _g396041_ '())
                                         (##apply gxc#make-::find-proof-site__%
                                                  #f
                                                  _g396033_
                                                  _g396037_))
                                       (gxc#make-::find-proof-site__%
                                        #f
                                        _g396033_)))))
                            ((or (##eq? (##car _g396040_) '#!key)
                                 (##eq? (##car _g396040_) '#!rest))
                             (##apply keyword-dispatch
                                      _g396035_
                                      _g396034_
                                      _g396037_))
                            (else (_g396038_ (##cdr _g396040_) _g396040_))))
                    (##apply gxc#make-::find-proof-site__%
                             _g396035_
                             (symbolic-table-ref
                              _g396035_
                              'indexed:
                              absent-value)
                             (if (##eq? _g396037_ '#!missing-argument)
                                 _g396036_
                                 (##cons _g396037_ _g396036_)))))))
      _g396034_))
  (define gxc#make-::find-proof-site
    (lambda _%$%args391460391501%_
      (gxc#make-::find-proof-site__@ '#(indexed:) _%$%args391460391501%_)))
  (define gxc#__::find-proof-site-indexed-set!
    (lambda (_%$obj391433%_ _%indexed391434%_)
      (let* ((_%$obj391443%_ _%$obj391433%_)
             (_%indexed391448%_ _%indexed391434%_))
        (##unchecked-structure-set!
         _%$obj391443%_
         _%indexed391448%_
         '1
         '#f
         '#f))))
  (define gxc#::find-proof-site-indexed-set!
    (lambda (_%$obj391400%_ _%indexed391402%_)
      (let* ((_%$obj391415%_
              (let ((_%val391412%_ _%$obj391400%_))
                (if (##structure-direct-instance-of?
                     _%val391412%_
                     'gxc#::find-proof-site::t)
                    _%val391412%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(::find-proof-site? val)
                         _%val391412%_))
                      '#!void))))
             (_%indexed391423%_
              (let ((_%val391420%_ _%indexed391402%_))
                (if (##structure-direct-instance-of?
                     _%val391420%_
                     'gxc#indexed-operations::t)
                    _%val391420%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operations? val)
                         _%val391420%_))
                      '#!void)))))
        (gxc#__::find-proof-site-indexed-set!
         _%$obj391415%_
         _%indexed391423%_))))
  (define gxc#::find-proof-site-bind-methods!
    (let ((__tmp396044
           (lambda ()
             (force gxc#::find-code-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-proof-site::t
                '%#ref
                gxc#find-indexed-operation-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-proof-site::t
                '%#begin-annotation
                gxc#find-proof-annotation%))
             (let () (##fast-call __seal-class! gxc#::find-proof-site::t)))))
      (##fast-call make-atomic-promise __tmp396044)))
  (define gxc#__apply-find-proof-site__%
    (lambda (_%@@keywords391341%_ _%$%indexed391338391342%_ _%stx391343%_)
      (let* ((_%indexed391345%_
              (if (eq? _%$%indexed391338391342%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed391338391342%_))
             (_%indexed391355%_ _%indexed391345%_))
        (force gxc#::find-proof-site-bind-methods!)
        (let* ((_%self391381%_
                (let* ((_%indexed391367%_ _%indexed391355%_)
                       (_%indexed391374%_
                        (let ((_%val391371%_ _%indexed391367%_))
                          _%val391371%_)))
                  (gxc#__make-::find-proof-site__% '#f _%indexed391374%_)))
               (__tmp396045
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self391381%_
                     _%stx391343%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp396045
           gxc#current-compile-method
           _%self391381%_)))))
  (define gxc#__apply-find-proof-site__@
    (letrec ((_g396047_
              (lambda (_g396048_
                       #!optional
                       (_g396050_ '#!missing-argument)
                       #!rest
                       _g396049_)
                (if (##vector? _g396048_)
                    (let _g396051_ ((_g396053_ _g396050_) (_g396054_ #f))
                      (cond ((##not (##pair? _g396053_))
                             (##apply gxc#__apply-find-proof-site__%
                                      #f
                                      absent-value
                                      _g396050_))
                            ((##keyword? (##car _g396053_))
                             (let _g396052_ ((_g396053_ _g396053_)
                                             (_g396046_ absent-value))
                               (if (##pair? _g396053_)
                                   (let ((_g396055_ (##car _g396053_))
                                         (_g396056_ (##cdr _g396053_)))
                                     (cond ((##not (##pair? _g396056_))
                                            (##apply keyword-dispatch
                                                     _g396048_
                                                     _g396047_
                                                     _g396050_))
                                           ((and (##eq? _g396055_ 'indexed:)
                                                 (##eq? _g396046_
                                                        absent-value))
                                            (_g396052_
                                             (##cdr _g396056_)
                                             (##car _g396056_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g396048_
                                                     _g396047_
                                                     _g396050_))))
                                   (if _g396054_
                                       (begin
                                         (##set-cdr! _g396054_ '())
                                         (##apply gxc#__apply-find-proof-site__%
                                                  #f
                                                  _g396046_
                                                  _g396050_))
                                       (gxc#__apply-find-proof-site__%
                                        #f
                                        _g396046_)))))
                            ((or (##eq? (##car _g396053_) '#!key)
                                 (##eq? (##car _g396053_) '#!rest))
                             (##apply keyword-dispatch
                                      _g396048_
                                      _g396047_
                                      _g396050_))
                            (else (_g396051_ (##cdr _g396053_) _g396053_))))
                    (##apply gxc#__apply-find-proof-site__%
                             _g396048_
                             (symbolic-table-ref
                              _g396048_
                              'indexed:
                              absent-value)
                             (if (##eq? _g396050_ '#!missing-argument)
                                 _g396049_
                                 (##cons _g396050_ _g396049_)))))))
      _g396047_))
  (define gxc#__apply-find-proof-site
    (lambda _%$%args391339391396%_
      (gxc#__apply-find-proof-site__@ '#(indexed:) _%$%args391339391396%_)))
  (define gxc#apply-find-proof-site__%
    (lambda (_%@@keywords391294%_ _%$%indexed391291391295%_ _%stx391296%_)
      (let* ((_%indexed391299%_
              (if (eq? _%$%indexed391291391295%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed391291391295%_))
             (_%indexed391312%_
              (let ((_%val391309%_ _%indexed391299%_))
                (if (##structure-direct-instance-of?
                     _%val391309%_
                     'gxc#indexed-operations::t)
                    _%val391309%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-proof.ss\"@129.52-129.59"
                         '(indexed-operations? val)
                         _%val391309%_))
                      '#!void)))))
        (gxc#__apply-find-proof-site__% '#f _%indexed391312%_ _%stx391296%_))))
  (define gxc#apply-find-proof-site__@
    (letrec ((_g396058_
              (lambda (_g396059_
                       #!optional
                       (_g396061_ '#!missing-argument)
                       #!rest
                       _g396060_)
                (if (##vector? _g396059_)
                    (let _g396062_ ((_g396064_ _g396061_) (_g396065_ #f))
                      (cond ((##not (##pair? _g396064_))
                             (##apply gxc#apply-find-proof-site__%
                                      #f
                                      absent-value
                                      _g396061_))
                            ((##keyword? (##car _g396064_))
                             (let _g396063_ ((_g396064_ _g396064_)
                                             (_g396057_ absent-value))
                               (if (##pair? _g396064_)
                                   (let ((_g396066_ (##car _g396064_))
                                         (_g396067_ (##cdr _g396064_)))
                                     (cond ((##not (##pair? _g396067_))
                                            (##apply keyword-dispatch
                                                     _g396059_
                                                     _g396058_
                                                     _g396061_))
                                           ((and (##eq? _g396066_ 'indexed:)
                                                 (##eq? _g396057_
                                                        absent-value))
                                            (_g396063_
                                             (##cdr _g396067_)
                                             (##car _g396067_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g396059_
                                                     _g396058_
                                                     _g396061_))))
                                   (if _g396065_
                                       (begin
                                         (##set-cdr! _g396065_ '())
                                         (##apply gxc#apply-find-proof-site__%
                                                  #f
                                                  _g396057_
                                                  _g396061_))
                                       (gxc#apply-find-proof-site__%
                                        #f
                                        _g396057_)))))
                            ((or (##eq? (##car _g396064_) '#!key)
                                 (##eq? (##car _g396064_) '#!rest))
                             (##apply keyword-dispatch
                                      _g396059_
                                      _g396058_
                                      _g396061_))
                            (else (_g396062_ (##cdr _g396064_) _g396064_))))
                    (##apply gxc#apply-find-proof-site__%
                             _g396059_
                             (symbolic-table-ref
                              _g396059_
                              'indexed:
                              absent-value)
                             (if (##eq? _g396061_ '#!missing-argument)
                                 _g396060_
                                 (##cons _g396061_ _g396060_)))))))
      _g396058_))
  (define gxc#apply-find-proof-site
    (lambda _%$%args391292391334%_
      (gxc#apply-find-proof-site__@ '#(indexed:) _%$%args391292391334%_)))
  (define gxc#element-union-operation?
    (lambda (_%name391243%_)
      (let ((_%rules391245%_
             (##structure-ref
              (let ()
                (declare (not safe))
                (gxc#current-compile-optimizer-info))
              '9
              gxc#optimizer-info::t
              '#f)))
        (let ((__tmp396069
               (lambda (_%rule391249%_)
                 (let ((_%head391251%_ (cadr _%rule391249%_)))
                   (if (eq? (cadr _%head391251%_) 'call-result)
                       (memq 'element-union (cddr _%head391251%_))
                       '#f))))
              (__tmp396068
               (let* ((_%h391260%_ _%rules391245%_)
                      (_%key391263%_ _%name391243%_)
                      (_%default391266%_ '())
                      (_%key391288%_
                       (let ((_%owner391280%_ _%h391260%_)
                             (_%candidate391282%_ _%key391263%_))
                         _%candidate391282%_)))
                 (##fast-call
                  __hash-ref__case1
                  _%h391260%_
                  _%key391288%_
                  _%default391266%_))))
          (##fast-call ormap__0 __tmp396069 __tmp396068)))))
  (define gxc#__find-indexed-operation-ref%
    (lambda (_%self391007%_ _%stx391008%_)
      (let* ((_%self391017%_ _%self391007%_)
             (_%$%g391029391042%_
              (lambda (_%$%g391030391039%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g391030391039%_))))
             (_%$%g391028391240%_
              (lambda (_%$%g391030391045%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g391030391045%_))
                    (let ((_%$%e391032391047%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g391030391045%_))))
                      (let ((_%$%hd391033391050%_ (##car _%$%e391032391047%_))
                            (_%$%tl391034391052%_ (##cdr _%$%e391032391047%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl391034391052%_))
                            (let ((_%$%e391035391055%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl391034391052%_))))
                              (let ((_%$%hd391036391058%_
                                     (##car _%$%e391035391055%_))
                                    (_%$%tl391037391060%_
                                     (##cdr _%$%e391035391055%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl391037391060%_))
                                    (let ((_%ops391075%_
                                           (##unchecked-structure-ref
                                            _%self391017%_
                                            '1
                                            '#f
                                            '#f))
                                          (_%name391078%_
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%hd391036391058%_))))
                                      (let ((_%$e391080%_
                                             (eq? _%name391078%_ 'values)))
                                        (if _%$e391080%_
                                            _%$e391080%_
                                            (let ((_%$e391115%_
                                                   (let* ((_%h391089%_
                                                           (##unchecked-structure-ref
                                                            _%ops391075%_
                                                            '1
                                                            '#f
                                                            '#f))
                                                          (_%key391092%_
                                                           _%name391078%_)
                                                          (_%key391113%_
                                                           (let ((_%owner391105%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%h391089%_)
                         (_%candidate391107%_ _%key391092%_))
                     _%candidate391107%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      __hash-get
                                                      _%h391089%_
                                                      _%key391113%_))))
                                              (if _%$e391115%_
                                                  _%$e391115%_
                                                  (let ((_%$e391150%_
                                                         (let* ((_%h391124%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##unchecked-structure-ref _%ops391075%_ '6 '#f '#f))
                        (_%key391127%_ _%name391078%_)
                        (_%key391148%_
                         (let ((_%owner391140%_ _%h391124%_)
                               (_%candidate391142%_ _%key391127%_))
                           _%candidate391142%_)))
                   (##fast-call __hash-get _%h391124%_ _%key391148%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%$e391150%_
                                                        _%$e391150%_
                                                        (let ((_%$e391185%_
                                                               (let* ((_%h391159%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (##unchecked-structure-ref
                                _%ops391075%_
                                '5
                                '#f
                                '#f))
                              (_%key391162%_ _%name391078%_)
                              (_%key391183%_
                               (let ((_%owner391175%_ _%h391159%_)
                                     (_%candidate391177%_ _%key391162%_))
                                 _%candidate391177%_)))
                         (##fast-call __hash-get _%h391159%_ _%key391183%_))))
                  (if _%$e391185%_
                      _%$e391185%_
                      (let ((_%$e391188%_
                             (let ()
                               (##fast-call
                                gxc#structural-rule
                                _%name391078%_
                                '(element-arguments traversal-arguments)))))
                        (if _%$e391188%_
                            _%$e391188%_
                            (let ((_%$e391191%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-rule
                                      _%name391078%_
                                      'unchecked-entry))))
                              (if _%$e391191%_
                                  _%$e391191%_
                                  (let ((_%$e391194%_
                                         (let ()
                                           (##fast-call
                                            gxc#structural-rule
                                            _%name391078%_
                                            'lookup-entry))))
                                    (if _%$e391194%_
                                        _%$e391194%_
                                        (let ((_%$e391197%_
                                               (let ()
                                                 (##fast-call
                                                  gxc#structural-rule
                                                  _%name391078%_
                                                  'project-path))))
                                          (if _%$e391197%_
                                              _%$e391197%_
                                              (let ((_%$e391200%_
                                                     (gxc#element-union-operation?
                                                      _%name391078%_)))
                                                (if _%$e391200%_
                                                    _%$e391200%_
                                                    (let* ((_%h391214%_
                                                            (##structure-ref
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gxc#current-compile-optimizer-info))
                     '13
                     gxc#optimizer-info::t
                     '#f))
                   (_%key391217%_ _%name391078%_)
                   (_%key391238%_
                    (let ((_%owner391230%_ _%h391214%_)
                          (_%candidate391232%_ _%key391217%_))
                      _%candidate391232%_)))
              (##fast-call
               __hash-get
               _%h391214%_
               _%key391238%_)))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g391029391042%_
                                       _%$%g391030391045%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g391029391042%_ _%$%g391030391045%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g391029391042%_ _%$%g391030391045%_))))))
        (declare (not safe))
        (_%$%g391028391240%_ _%stx391008%_))))
  (define gxc#find-indexed-operation-ref%
    (lambda (_%self390985%_ _%stx390986%_)
      (let ((_%self390995%_ _%self390985%_))
        (gxc#__find-indexed-operation-ref% _%self390995%_ _%stx390986%_))))
  (define gxc#find-proof-annotation%
    (lambda (_%self390912%_ _%stx390913%_)
      (let* ((_%$%g390915390932%_
              (lambda (_%$%g390916390929%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g390916390929%_))))
             (_%$%g390914390982%_
              (lambda (_%$%g390916390935%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g390916390935%_))
                    (let ((_%$%e390919390937%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g390916390935%_))))
                      (let ((_%$%hd390920390940%_ (##car _%$%e390919390937%_))
                            (_%$%tl390921390942%_ (##cdr _%$%e390919390937%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl390921390942%_))
                            (let ((_%$%e390922390945%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl390921390942%_))))
                              (let ((_%$%hd390923390948%_
                                     (##car _%$%e390922390945%_))
                                    (_%$%tl390924390950%_
                                     (##cdr _%$%e390922390945%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl390924390950%_))
                                    (let ((_%$%e390925390953%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl390924390950%_))))
                                      (let ((_%$%hd390926390956%_
                                             (##car _%$%e390925390953%_))
                                            (_%$%tl390927390958%_
                                             (##cdr _%$%e390925390953%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl390927390958%_))
                                            (let* ((_%tag390977%_
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd390923390948%_))
                                                        (let ()
                                                          (##fast-call
                                                           gxc#stx-car-e
                                                           _%$%hd390923390948%_))
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd390923390948%_))))
                                                   (_%$e390979%_
                                                    (memq _%tag390977%_
                                                          '(@loop @assume-predicates
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          @result-check
                          @structural-check
                          @component-read
                          @procedure-result
                          @template-argument
                          @template-procedure-result
                          @template-membership))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if _%$e390979%_
                                                  _%$e390979%_
                                                  (let ()
                                                    (##fast-call
                                                     gxc#compile-e__1
                                                     _%self390912%_
                                                     _%$%hd390926390956%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g390915390932%_
                                               _%$%g390916390935%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g390915390932%_
                                       _%$%g390916390935%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g390915390932%_ _%$%g390916390935%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g390915390932%_ _%$%g390916390935%_))))))
        (declare (not safe))
        (_%$%g390914390982%_ _%stx390913%_))))
  (define gxc#::proof-context::t
    (let ((__tmp396070
           (list gxc#::basic-xform-expression::t
                 gxc#::identity-special-form::t)))
      (##fast-call
       make-class-type
       'gxc#::proof-context::t
       '::proof-context
       __tmp396070
       '(facts refinement
               projections
               rules
               rewrite?
               effects
               split
               indexed
               predicates
               operations
               nominal-predicates)
       '()
       '#f)))
  (define gxc#::proof-context?
    (let () (##fast-call __make-class-predicate gxc#::proof-context::t)))
  (define gxc#::proof-context-facts
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::proof-context::t 'facts)))
  (define gxc#::proof-context-refinement
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'refinement)))
  (define gxc#::proof-context-projections
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'projections)))
  (define gxc#::proof-context-rules
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::proof-context::t 'rules)))
  (define gxc#::proof-context-rewrite?
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'rewrite?)))
  (define gxc#::proof-context-effects
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'effects)))
  (define gxc#::proof-context-split
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::proof-context::t 'split)))
  (define gxc#::proof-context-indexed
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'indexed)))
  (define gxc#::proof-context-predicates
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'predicates)))
  (define gxc#::proof-context-operations
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'operations)))
  (define gxc#::proof-context-nominal-predicates
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'nominal-predicates)))
  (define gxc#::proof-context-facts-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'facts)))
  (define gxc#::proof-context-unchecked-refinement-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'refinement)))
  (define gxc#::proof-context-unchecked-projections-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'projections)))
  (define gxc#::proof-context-unchecked-rules-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'rules)))
  (define gxc#::proof-context-unchecked-rewrite?-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'rewrite?)))
  (define gxc#::proof-context-effects-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'effects)))
  (define gxc#::proof-context-unchecked-split-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'split)))
  (define gxc#::proof-context-unchecked-indexed-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'indexed)))
  (define gxc#::proof-context-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'predicates)))
  (define gxc#::proof-context-unchecked-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'operations)))
  (define gxc#::proof-context-unchecked-nominal-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'nominal-predicates)))
  (define gxc#&::proof-context-facts
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'facts)))
  (define gxc#&::proof-context-refinement
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'refinement)))
  (define gxc#&::proof-context-projections
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'projections)))
  (define gxc#&::proof-context-rules
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'rules)))
  (define gxc#&::proof-context-rewrite?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'rewrite?)))
  (define gxc#&::proof-context-effects
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'effects)))
  (define gxc#&::proof-context-split
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'split)))
  (define gxc#&::proof-context-indexed
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'indexed)))
  (define gxc#&::proof-context-predicates
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'predicates)))
  (define gxc#&::proof-context-operations
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'operations)))
  (define gxc#&::proof-context-nominal-predicates
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'nominal-predicates)))
  (define gxc#&::proof-context-facts-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'facts)))
  (define gxc#&::proof-context-unchecked-refinement-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'refinement)))
  (define gxc#&::proof-context-unchecked-projections-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'projections)))
  (define gxc#&::proof-context-unchecked-rules-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'rules)))
  (define gxc#&::proof-context-unchecked-rewrite?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'rewrite?)))
  (define gxc#&::proof-context-effects-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'effects)))
  (define gxc#&::proof-context-unchecked-split-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'split)))
  (define gxc#&::proof-context-unchecked-indexed-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'indexed)))
  (define gxc#&::proof-context-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'predicates)))
  (define gxc#&::proof-context-unchecked-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'operations)))
  (define gxc#&::proof-context-unchecked-nominal-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'nominal-predicates)))
  (define gxc#__make-::proof-context__%
    (lambda (_%@@keywords390799%_
             _%$%facts390786390800%_
             _%$%refinement390787390802%_
             _%$%projections390788390804%_
             _%$%rules390789390806%_
             _%$%rewrite?390790390808%_
             _%$%effects390791390810%_
             _%$%split390792390812%_
             _%$%indexed390793390814%_
             _%$%predicates390794390816%_
             _%$%operations390795390818%_
             _%$%nominal-predicates390796390820%_)
      (let* ((_%facts390823%_
              (if (eq? _%$%facts390786390800%_ absent-value)
                  '#f
                  _%$%facts390786390800%_))
             (_%refinement390825%_
              (if (eq? _%$%refinement390787390802%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'refinement:))
                  _%$%refinement390787390802%_))
             (_%projections390827%_
              (if (eq? _%$%projections390788390804%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'projections:))
                  _%$%projections390788390804%_))
             (_%rules390829%_
              (if (eq? _%$%rules390789390806%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules390789390806%_))
             (_%rewrite?390831%_
              (if (eq? _%$%rewrite?390790390808%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rewrite?:))
                  _%$%rewrite?390790390808%_))
             (_%effects390833%_
              (if (eq? _%$%effects390791390810%_ absent-value)
                  '#f
                  _%$%effects390791390810%_))
             (_%split390835%_
              (if (eq? _%$%split390792390812%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'split:))
                  _%$%split390792390812%_))
             (_%indexed390837%_
              (if (eq? _%$%indexed390793390814%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed390793390814%_))
             (_%predicates390839%_
              (if (eq? _%$%predicates390794390816%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates390794390816%_))
             (_%operations390841%_
              (if (eq? _%$%operations390795390818%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'operations:))
                  _%$%operations390795390818%_))
             (_%nominal-predicates390843%_
              (if (eq? _%$%nominal-predicates390796390820%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'nominal-predicates:))
                  _%$%nominal-predicates390796390820%_))
             (_%refinement390863%_ _%refinement390825%_)
             (_%projections390868%_ _%projections390827%_)
             (_%rules390871%_ _%rules390829%_)
             (_%rewrite?390874%_ _%rewrite?390831%_)
             (_%split390877%_ _%split390835%_)
             (_%indexed390880%_ _%indexed390837%_)
             (_%predicates390883%_ _%predicates390839%_)
             (_%operations390886%_ _%operations390841%_)
             (_%nominal-predicates390889%_ _%nominal-predicates390843%_))
        (##structure
         gxc#::proof-context::t
         _%facts390823%_
         _%refinement390863%_
         _%projections390868%_
         _%rules390871%_
         _%rewrite?390874%_
         _%effects390833%_
         _%split390877%_
         _%indexed390880%_
         _%predicates390883%_
         _%operations390886%_
         _%nominal-predicates390889%_))))
  (define gxc#__make-::proof-context__@
    (letrec ((_g396082_
              (lambda (_g396083_
                       #!optional
                       (_g396085_ '#!missing-argument)
                       #!rest
                       _g396084_)
                (if (##vector? _g396083_)
                    (let _g396086_ ((_g396088_ _g396085_) (_g396089_ #f))
                      (cond ((##not (##pair? _g396088_))
                             (##apply gxc#__make-::proof-context__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g396085_))
                            ((##keyword? (##car _g396088_))
                             (let _g396087_ ((_g396088_ _g396088_)
                                             (_g396071_ absent-value)
                                             (_g396072_ absent-value)
                                             (_g396073_ absent-value)
                                             (_g396074_ absent-value)
                                             (_g396075_ absent-value)
                                             (_g396076_ absent-value)
                                             (_g396077_ absent-value)
                                             (_g396078_ absent-value)
                                             (_g396079_ absent-value)
                                             (_g396080_ absent-value)
                                             (_g396081_ absent-value))
                               (if (##pair? _g396088_)
                                   (let ((_g396090_ (##car _g396088_))
                                         (_g396091_ (##cdr _g396088_)))
                                     (cond ((##not (##pair? _g396091_))
                                            (##apply keyword-dispatch
                                                     _g396083_
                                                     _g396082_
                                                     _g396085_))
                                           ((and (##eq? _g396090_ 'facts:)
                                                 (##eq? _g396071_
                                                        absent-value))
                                            (_g396087_
                                             (##cdr _g396091_)
                                             (##car _g396091_)
                                             _g396072_
                                             _g396073_
                                             _g396074_
                                             _g396075_
                                             _g396076_
                                             _g396077_
                                             _g396078_
                                             _g396079_
                                             _g396080_
                                             _g396081_))
                                           ((and (##eq? _g396090_ 'refinement:)
                                                 (##eq? _g396072_
                                                        absent-value))
                                            (_g396087_
                                             (##cdr _g396091_)
                                             _g396071_
                                             (##car _g396091_)
                                             _g396073_
                                             _g396074_
                                             _g396075_
                                             _g396076_
                                             _g396077_
                                             _g396078_
                                             _g396079_
                                             _g396080_
                                             _g396081_))
                                           ((and (##eq? _g396090_
                                                        'projections:)
                                                 (##eq? _g396073_
                                                        absent-value))
                                            (_g396087_
                                             (##cdr _g396091_)
                                             _g396071_
                                             _g396072_
                                             (##car _g396091_)
                                             _g396074_
                                             _g396075_
                                             _g396076_
                                             _g396077_
                                             _g396078_
                                             _g396079_
                                             _g396080_
                                             _g396081_))
                                           ((and (##eq? _g396090_ 'rules:)
                                                 (##eq? _g396074_
                                                        absent-value))
                                            (_g396087_
                                             (##cdr _g396091_)
                                             _g396071_
                                             _g396072_
                                             _g396073_
                                             (##car _g396091_)
                                             _g396075_
                                             _g396076_
                                             _g396077_
                                             _g396078_
                                             _g396079_
                                             _g396080_
                                             _g396081_))
                                           ((and (##eq? _g396090_ 'rewrite?:)
                                                 (##eq? _g396075_
                                                        absent-value))
                                            (_g396087_
                                             (##cdr _g396091_)
                                             _g396071_
                                             _g396072_
                                             _g396073_
                                             _g396074_
                                             (##car _g396091_)
                                             _g396076_
                                             _g396077_
                                             _g396078_
                                             _g396079_
                                             _g396080_
                                             _g396081_))
                                           ((and (##eq? _g396090_ 'effects:)
                                                 (##eq? _g396076_
                                                        absent-value))
                                            (_g396087_
                                             (##cdr _g396091_)
                                             _g396071_
                                             _g396072_
                                             _g396073_
                                             _g396074_
                                             _g396075_
                                             (##car _g396091_)
                                             _g396077_
                                             _g396078_
                                             _g396079_
                                             _g396080_
                                             _g396081_))
                                           ((and (##eq? _g396090_ 'split:)
                                                 (##eq? _g396077_
                                                        absent-value))
                                            (_g396087_
                                             (##cdr _g396091_)
                                             _g396071_
                                             _g396072_
                                             _g396073_
                                             _g396074_
                                             _g396075_
                                             _g396076_
                                             (##car _g396091_)
                                             _g396078_
                                             _g396079_
                                             _g396080_
                                             _g396081_))
                                           ((and (##eq? _g396090_ 'indexed:)
                                                 (##eq? _g396078_
                                                        absent-value))
                                            (_g396087_
                                             (##cdr _g396091_)
                                             _g396071_
                                             _g396072_
                                             _g396073_
                                             _g396074_
                                             _g396075_
                                             _g396076_
                                             _g396077_
                                             (##car _g396091_)
                                             _g396079_
                                             _g396080_
                                             _g396081_))
                                           ((and (##eq? _g396090_ 'predicates:)
                                                 (##eq? _g396079_
                                                        absent-value))
                                            (_g396087_
                                             (##cdr _g396091_)
                                             _g396071_
                                             _g396072_
                                             _g396073_
                                             _g396074_
                                             _g396075_
                                             _g396076_
                                             _g396077_
                                             _g396078_
                                             (##car _g396091_)
                                             _g396080_
                                             _g396081_))
                                           ((and (##eq? _g396090_ 'operations:)
                                                 (##eq? _g396080_
                                                        absent-value))
                                            (_g396087_
                                             (##cdr _g396091_)
                                             _g396071_
                                             _g396072_
                                             _g396073_
                                             _g396074_
                                             _g396075_
                                             _g396076_
                                             _g396077_
                                             _g396078_
                                             _g396079_
                                             (##car _g396091_)
                                             _g396081_))
                                           ((and (##eq? _g396090_
                                                        'nominal-predicates:)
                                                 (##eq? _g396081_
                                                        absent-value))
                                            (_g396087_
                                             (##cdr _g396091_)
                                             _g396071_
                                             _g396072_
                                             _g396073_
                                             _g396074_
                                             _g396075_
                                             _g396076_
                                             _g396077_
                                             _g396078_
                                             _g396079_
                                             _g396080_
                                             (##car _g396091_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g396083_
                                                     _g396082_
                                                     _g396085_))))
                                   (if _g396089_
                                       (begin
                                         (##set-cdr! _g396089_ '())
                                         (##apply gxc#__make-::proof-context__%
                                                  #f
                                                  _g396071_
                                                  _g396072_
                                                  _g396073_
                                                  _g396074_
                                                  _g396075_
                                                  _g396076_
                                                  _g396077_
                                                  _g396078_
                                                  _g396079_
                                                  _g396080_
                                                  _g396081_
                                                  _g396085_))
                                       (gxc#__make-::proof-context__%
                                        #f
                                        _g396071_
                                        _g396072_
                                        _g396073_
                                        _g396074_
                                        _g396075_
                                        _g396076_
                                        _g396077_
                                        _g396078_
                                        _g396079_
                                        _g396080_
                                        _g396081_)))))
                            ((or (##eq? (##car _g396088_) '#!key)
                                 (##eq? (##car _g396088_) '#!rest))
                             (##apply keyword-dispatch
                                      _g396083_
                                      _g396082_
                                      _g396085_))
                            (else (_g396086_ (##cdr _g396088_) _g396088_))))
                    (##apply gxc#__make-::proof-context__%
                             _g396083_
                             (symbolic-table-ref
                              _g396083_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g396083_
                              'refinement:
                              absent-value)
                             (symbolic-table-ref
                              _g396083_
                              'projections:
                              absent-value)
                             (symbolic-table-ref
                              _g396083_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g396083_
                              'rewrite?:
                              absent-value)
                             (symbolic-table-ref
                              _g396083_
                              'effects:
                              absent-value)
                             (symbolic-table-ref
                              _g396083_
                              'split:
                              absent-value)
                             (symbolic-table-ref
                              _g396083_
                              'indexed:
                              absent-value)
                             (symbolic-table-ref
                              _g396083_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g396083_
                              'operations:
                              absent-value)
                             (symbolic-table-ref
                              _g396083_
                              'nominal-predicates:
                              absent-value)
                             (if (##eq? _g396085_ '#!missing-argument)
                                 _g396084_
                                 (##cons _g396085_ _g396084_)))))))
      _g396082_))
  (define gxc#__make-::proof-context
    (lambda _%$%args390797390909%_
      (gxc#__make-::proof-context__@
       '#(rewrite?:
          projections:
          #f
          #f
          nominal-predicates:
          #f
          #f
          #f
          #f
          effects:
          indexed:
          #f
          #f
          #f
          #f
          #f
          refinement:
          #f
          #f
          split:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          operations:
          rules:
          #f
          #f
          #f
          facts:
          #f
          #f
          predicates:)
       _%$%args390797390909%_)))
  (define gxc#make-::proof-context__%
    (lambda (_%@@keywords390652%_
             _%$%facts390639390653%_
             _%$%refinement390640390655%_
             _%$%projections390641390657%_
             _%$%rules390642390659%_
             _%$%rewrite?390643390661%_
             _%$%effects390644390663%_
             _%$%split390645390665%_
             _%$%indexed390646390667%_
             _%$%predicates390647390669%_
             _%$%operations390648390671%_
             _%$%nominal-predicates390649390673%_)
      (let* ((_%facts390676%_
              (if (eq? _%$%facts390639390653%_ absent-value)
                  '#f
                  _%$%facts390639390653%_))
             (_%refinement390679%_
              (if (eq? _%$%refinement390640390655%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'refinement:))
                  _%$%refinement390640390655%_))
             (_%projections390681%_
              (if (eq? _%$%projections390641390657%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'projections:))
                  _%$%projections390641390657%_))
             (_%rules390683%_
              (if (eq? _%$%rules390642390659%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules390642390659%_))
             (_%rewrite?390685%_
              (if (eq? _%$%rewrite?390643390661%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rewrite?:))
                  _%$%rewrite?390643390661%_))
             (_%effects390687%_
              (if (eq? _%$%effects390644390663%_ absent-value)
                  '#f
                  _%$%effects390644390663%_))
             (_%split390690%_
              (if (eq? _%$%split390645390665%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'split:))
                  _%$%split390645390665%_))
             (_%indexed390692%_
              (if (eq? _%$%indexed390646390667%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed390646390667%_))
             (_%predicates390694%_
              (if (eq? _%$%predicates390647390669%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates390647390669%_))
             (_%operations390696%_
              (if (eq? _%$%operations390648390671%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'operations:))
                  _%$%operations390648390671%_))
             (_%nominal-predicates390698%_
              (if (eq? _%$%nominal-predicates390649390673%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'nominal-predicates:))
                  _%$%nominal-predicates390649390673%_))
             (_%refinement390721%_
              (let ((_%val390718%_ _%refinement390679%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::refine-type-info::t
                       _%val390718%_))
                    _%val390718%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(::refine-type-info? val)
                         _%val390718%_))
                      '#!void))))
             (_%projections390726%_
              (let ((_g395987_ _%projections390681%_))
                (if (##structure-direct-instance-of? _g395987_ 'HashTable::t)
                    _g395987_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395987_)))))
             (_%rules390729%_
              (let ((_g395988_ _%rules390683%_))
                (if (##structure-direct-instance-of? _g395988_ 'HashTable::t)
                    _g395988_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395988_)))))
             (_%rewrite?390735%_
              (let ((_%val390732%_ _%rewrite?390685%_))
                (if (boolean? _%val390732%_)
                    _%val390732%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(boolean? val)
                         _%val390732%_))
                      '#!void))))
             (_%split390741%_
              (let ((_%val390738%_ _%split390690%_))
                (if (procedure? _%val390738%_)
                    _%val390738%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(procedure? val)
                         _%val390738%_))
                      '#!void))))
             (_%indexed390747%_
              (let ((_%val390744%_ _%indexed390692%_))
                (if (##structure-direct-instance-of?
                     _%val390744%_
                     'gxc#indexed-operations::t)
                    _%val390744%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operations? val)
                         _%val390744%_))
                      '#!void))))
             (_%predicates390753%_
              (let ((_%val390750%_ _%predicates390694%_))
                (if (procedure? _%val390750%_)
                    _%val390750%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(procedure? val)
                         _%val390750%_))
                      '#!void))))
             (_%operations390756%_
              (let ((_g395989_ _%operations390696%_))
                (if (##structure-direct-instance-of? _g395989_ 'HashTable::t)
                    _g395989_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395989_)))))
             (_%nominal-predicates390762%_
              (let ((_%val390759%_ _%nominal-predicates390698%_))
                (if (procedure? _%val390759%_)
                    _%val390759%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(procedure? val)
                         _%val390759%_))
                      '#!void)))))
        (gxc#__make-::proof-context__%
         '#f
         _%facts390676%_
         _%refinement390721%_
         _%projections390726%_
         _%rules390729%_
         _%rewrite?390735%_
         _%effects390687%_
         _%split390741%_
         _%indexed390747%_
         _%predicates390753%_
         _%operations390756%_
         _%nominal-predicates390762%_))))
  (define gxc#make-::proof-context__@
    (letrec ((_g396103_
              (lambda (_g396104_
                       #!optional
                       (_g396106_ '#!missing-argument)
                       #!rest
                       _g396105_)
                (if (##vector? _g396104_)
                    (let _g396107_ ((_g396109_ _g396106_) (_g396110_ #f))
                      (cond ((##not (##pair? _g396109_))
                             (##apply gxc#make-::proof-context__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g396106_))
                            ((##keyword? (##car _g396109_))
                             (let _g396108_ ((_g396109_ _g396109_)
                                             (_g396092_ absent-value)
                                             (_g396093_ absent-value)
                                             (_g396094_ absent-value)
                                             (_g396095_ absent-value)
                                             (_g396096_ absent-value)
                                             (_g396097_ absent-value)
                                             (_g396098_ absent-value)
                                             (_g396099_ absent-value)
                                             (_g396100_ absent-value)
                                             (_g396101_ absent-value)
                                             (_g396102_ absent-value))
                               (if (##pair? _g396109_)
                                   (let ((_g396111_ (##car _g396109_))
                                         (_g396112_ (##cdr _g396109_)))
                                     (cond ((##not (##pair? _g396112_))
                                            (##apply keyword-dispatch
                                                     _g396104_
                                                     _g396103_
                                                     _g396106_))
                                           ((and (##eq? _g396111_ 'facts:)
                                                 (##eq? _g396092_
                                                        absent-value))
                                            (_g396108_
                                             (##cdr _g396112_)
                                             (##car _g396112_)
                                             _g396093_
                                             _g396094_
                                             _g396095_
                                             _g396096_
                                             _g396097_
                                             _g396098_
                                             _g396099_
                                             _g396100_
                                             _g396101_
                                             _g396102_))
                                           ((and (##eq? _g396111_ 'refinement:)
                                                 (##eq? _g396093_
                                                        absent-value))
                                            (_g396108_
                                             (##cdr _g396112_)
                                             _g396092_
                                             (##car _g396112_)
                                             _g396094_
                                             _g396095_
                                             _g396096_
                                             _g396097_
                                             _g396098_
                                             _g396099_
                                             _g396100_
                                             _g396101_
                                             _g396102_))
                                           ((and (##eq? _g396111_
                                                        'projections:)
                                                 (##eq? _g396094_
                                                        absent-value))
                                            (_g396108_
                                             (##cdr _g396112_)
                                             _g396092_
                                             _g396093_
                                             (##car _g396112_)
                                             _g396095_
                                             _g396096_
                                             _g396097_
                                             _g396098_
                                             _g396099_
                                             _g396100_
                                             _g396101_
                                             _g396102_))
                                           ((and (##eq? _g396111_ 'rules:)
                                                 (##eq? _g396095_
                                                        absent-value))
                                            (_g396108_
                                             (##cdr _g396112_)
                                             _g396092_
                                             _g396093_
                                             _g396094_
                                             (##car _g396112_)
                                             _g396096_
                                             _g396097_
                                             _g396098_
                                             _g396099_
                                             _g396100_
                                             _g396101_
                                             _g396102_))
                                           ((and (##eq? _g396111_ 'rewrite?:)
                                                 (##eq? _g396096_
                                                        absent-value))
                                            (_g396108_
                                             (##cdr _g396112_)
                                             _g396092_
                                             _g396093_
                                             _g396094_
                                             _g396095_
                                             (##car _g396112_)
                                             _g396097_
                                             _g396098_
                                             _g396099_
                                             _g396100_
                                             _g396101_
                                             _g396102_))
                                           ((and (##eq? _g396111_ 'effects:)
                                                 (##eq? _g396097_
                                                        absent-value))
                                            (_g396108_
                                             (##cdr _g396112_)
                                             _g396092_
                                             _g396093_
                                             _g396094_
                                             _g396095_
                                             _g396096_
                                             (##car _g396112_)
                                             _g396098_
                                             _g396099_
                                             _g396100_
                                             _g396101_
                                             _g396102_))
                                           ((and (##eq? _g396111_ 'split:)
                                                 (##eq? _g396098_
                                                        absent-value))
                                            (_g396108_
                                             (##cdr _g396112_)
                                             _g396092_
                                             _g396093_
                                             _g396094_
                                             _g396095_
                                             _g396096_
                                             _g396097_
                                             (##car _g396112_)
                                             _g396099_
                                             _g396100_
                                             _g396101_
                                             _g396102_))
                                           ((and (##eq? _g396111_ 'indexed:)
                                                 (##eq? _g396099_
                                                        absent-value))
                                            (_g396108_
                                             (##cdr _g396112_)
                                             _g396092_
                                             _g396093_
                                             _g396094_
                                             _g396095_
                                             _g396096_
                                             _g396097_
                                             _g396098_
                                             (##car _g396112_)
                                             _g396100_
                                             _g396101_
                                             _g396102_))
                                           ((and (##eq? _g396111_ 'predicates:)
                                                 (##eq? _g396100_
                                                        absent-value))
                                            (_g396108_
                                             (##cdr _g396112_)
                                             _g396092_
                                             _g396093_
                                             _g396094_
                                             _g396095_
                                             _g396096_
                                             _g396097_
                                             _g396098_
                                             _g396099_
                                             (##car _g396112_)
                                             _g396101_
                                             _g396102_))
                                           ((and (##eq? _g396111_ 'operations:)
                                                 (##eq? _g396101_
                                                        absent-value))
                                            (_g396108_
                                             (##cdr _g396112_)
                                             _g396092_
                                             _g396093_
                                             _g396094_
                                             _g396095_
                                             _g396096_
                                             _g396097_
                                             _g396098_
                                             _g396099_
                                             _g396100_
                                             (##car _g396112_)
                                             _g396102_))
                                           ((and (##eq? _g396111_
                                                        'nominal-predicates:)
                                                 (##eq? _g396102_
                                                        absent-value))
                                            (_g396108_
                                             (##cdr _g396112_)
                                             _g396092_
                                             _g396093_
                                             _g396094_
                                             _g396095_
                                             _g396096_
                                             _g396097_
                                             _g396098_
                                             _g396099_
                                             _g396100_
                                             _g396101_
                                             (##car _g396112_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g396104_
                                                     _g396103_
                                                     _g396106_))))
                                   (if _g396110_
                                       (begin
                                         (##set-cdr! _g396110_ '())
                                         (##apply gxc#make-::proof-context__%
                                                  #f
                                                  _g396092_
                                                  _g396093_
                                                  _g396094_
                                                  _g396095_
                                                  _g396096_
                                                  _g396097_
                                                  _g396098_
                                                  _g396099_
                                                  _g396100_
                                                  _g396101_
                                                  _g396102_
                                                  _g396106_))
                                       (gxc#make-::proof-context__%
                                        #f
                                        _g396092_
                                        _g396093_
                                        _g396094_
                                        _g396095_
                                        _g396096_
                                        _g396097_
                                        _g396098_
                                        _g396099_
                                        _g396100_
                                        _g396101_
                                        _g396102_)))))
                            ((or (##eq? (##car _g396109_) '#!key)
                                 (##eq? (##car _g396109_) '#!rest))
                             (##apply keyword-dispatch
                                      _g396104_
                                      _g396103_
                                      _g396106_))
                            (else (_g396107_ (##cdr _g396109_) _g396109_))))
                    (##apply gxc#make-::proof-context__%
                             _g396104_
                             (symbolic-table-ref
                              _g396104_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g396104_
                              'refinement:
                              absent-value)
                             (symbolic-table-ref
                              _g396104_
                              'projections:
                              absent-value)
                             (symbolic-table-ref
                              _g396104_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g396104_
                              'rewrite?:
                              absent-value)
                             (symbolic-table-ref
                              _g396104_
                              'effects:
                              absent-value)
                             (symbolic-table-ref
                              _g396104_
                              'split:
                              absent-value)
                             (symbolic-table-ref
                              _g396104_
                              'indexed:
                              absent-value)
                             (symbolic-table-ref
                              _g396104_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g396104_
                              'operations:
                              absent-value)
                             (symbolic-table-ref
                              _g396104_
                              'nominal-predicates:
                              absent-value)
                             (if (##eq? _g396106_ '#!missing-argument)
                                 _g396105_
                                 (##cons _g396106_ _g396105_)))))))
      _g396103_))
  (define gxc#make-::proof-context
    (lambda _%$%args390650390782%_
      (gxc#make-::proof-context__@
       '#(rewrite?:
          projections:
          #f
          #f
          nominal-predicates:
          #f
          #f
          #f
          #f
          effects:
          indexed:
          #f
          #f
          #f
          #f
          #f
          refinement:
          #f
          #f
          split:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          operations:
          rules:
          #f
          #f
          #f
          facts:
          #f
          #f
          predicates:)
       _%$%args390650390782%_)))
  (define gxc#__::proof-context-refinement-set!
    (lambda (_%$obj390613%_ _%refinement390614%_)
      (let* ((_%$obj390623%_ _%$obj390613%_)
             (_%refinement390628%_ _%refinement390614%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj390623%_
         'refinement
         _%refinement390628%_))))
  (define gxc#::proof-context-refinement-set!
    (lambda (_%$obj390581%_ _%refinement390582%_)
      (let* ((_%$obj390595%_
              (let ((_%val390592%_ _%$obj390581%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val390592%_))
                    _%val390592%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(::proof-context? val)
                         _%val390592%_))
                      '#!void))))
             (_%refinement390603%_
              (let ((_%val390600%_ _%refinement390582%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::refine-type-info::t
                       _%val390600%_))
                    _%val390600%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(::refine-type-info? val)
                         _%val390600%_))
                      '#!void)))))
        (gxc#__::proof-context-refinement-set!
         _%$obj390595%_
         _%refinement390603%_))))
  (define gxc#__::proof-context-projections-set!
    (lambda (_%$obj390556%_ _%projections390557%_)
      (let* ((_%$obj390566%_ _%$obj390556%_)
             (_%projections390571%_ _%projections390557%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj390566%_
         'projections
         _%projections390571%_))))
  (define gxc#::proof-context-projections-set!
    (lambda (_%$obj390527%_ _%projections390528%_)
      (let* ((_%$obj390541%_
              (let ((_%val390538%_ _%$obj390527%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val390538%_))
                    _%val390538%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(::proof-context? val)
                         _%val390538%_))
                      '#!void))))
             (_%projections390546%_
              (let ((_g395990_ _%projections390528%_))
                (if (##structure-direct-instance-of? _g395990_ 'HashTable::t)
                    _g395990_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395990_))))))
        (gxc#__::proof-context-projections-set!
         _%$obj390541%_
         _%projections390546%_))))
  (define gxc#__::proof-context-rules-set!
    (lambda (_%$obj390502%_ _%rules390503%_)
      (let* ((_%$obj390512%_ _%$obj390502%_) (_%rules390517%_ _%rules390503%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj390512%_
         'rules
         _%rules390517%_))))
  (define gxc#::proof-context-rules-set!
    (lambda (_%$obj390473%_ _%rules390474%_)
      (let* ((_%$obj390487%_
              (let ((_%val390484%_ _%$obj390473%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val390484%_))
                    _%val390484%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(::proof-context? val)
                         _%val390484%_))
                      '#!void))))
             (_%rules390492%_
              (let ((_g395991_ _%rules390474%_))
                (if (##structure-direct-instance-of? _g395991_ 'HashTable::t)
                    _g395991_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395991_))))))
        (gxc#__::proof-context-rules-set! _%$obj390487%_ _%rules390492%_))))
  (define gxc#__::proof-context-rewrite?-set!
    (lambda (_%$obj390448%_ _%rewrite?390449%_)
      (let* ((_%$obj390458%_ _%$obj390448%_)
             (_%rewrite?390463%_ _%rewrite?390449%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj390458%_
         'rewrite?
         _%rewrite?390463%_))))
  (define gxc#::proof-context-rewrite?-set!
    (lambda (_%$obj390416%_ _%rewrite?390417%_)
      (let* ((_%$obj390430%_
              (let ((_%val390427%_ _%$obj390416%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val390427%_))
                    _%val390427%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(::proof-context? val)
                         _%val390427%_))
                      '#!void))))
             (_%rewrite?390438%_
              (let ((_%val390435%_ _%rewrite?390417%_))
                (if (boolean? _%val390435%_)
                    _%val390435%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(boolean? val)
                         _%val390435%_))
                      '#!void)))))
        (gxc#__::proof-context-rewrite?-set!
         _%$obj390430%_
         _%rewrite?390438%_))))
  (define gxc#__::proof-context-split-set!
    (lambda (_%$obj390391%_ _%split390392%_)
      (let* ((_%$obj390401%_ _%$obj390391%_) (_%split390406%_ _%split390392%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj390401%_
         'split
         _%split390406%_))))
  (define gxc#::proof-context-split-set!
    (lambda (_%$obj390359%_ _%split390360%_)
      (let* ((_%$obj390373%_
              (let ((_%val390370%_ _%$obj390359%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val390370%_))
                    _%val390370%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(::proof-context? val)
                         _%val390370%_))
                      '#!void))))
             (_%split390381%_
              (let ((_%val390378%_ _%split390360%_))
                (if (procedure? _%val390378%_)
                    _%val390378%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(procedure? val)
                         _%val390378%_))
                      '#!void)))))
        (gxc#__::proof-context-split-set! _%$obj390373%_ _%split390381%_))))
  (define gxc#__::proof-context-indexed-set!
    (lambda (_%$obj390334%_ _%indexed390335%_)
      (let* ((_%$obj390344%_ _%$obj390334%_)
             (_%indexed390349%_ _%indexed390335%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj390344%_
         'indexed
         _%indexed390349%_))))
  (define gxc#::proof-context-indexed-set!
    (lambda (_%$obj390302%_ _%indexed390303%_)
      (let* ((_%$obj390316%_
              (let ((_%val390313%_ _%$obj390302%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val390313%_))
                    _%val390313%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(::proof-context? val)
                         _%val390313%_))
                      '#!void))))
             (_%indexed390324%_
              (let ((_%val390321%_ _%indexed390303%_))
                (if (##structure-direct-instance-of?
                     _%val390321%_
                     'gxc#indexed-operations::t)
                    _%val390321%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(indexed-operations? val)
                         _%val390321%_))
                      '#!void)))))
        (gxc#__::proof-context-indexed-set!
         _%$obj390316%_
         _%indexed390324%_))))
  (define gxc#__::proof-context-predicates-set!
    (lambda (_%$obj390277%_ _%predicates390278%_)
      (let* ((_%$obj390287%_ _%$obj390277%_)
             (_%predicates390292%_ _%predicates390278%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj390287%_
         'predicates
         _%predicates390292%_))))
  (define gxc#::proof-context-predicates-set!
    (lambda (_%$obj390245%_ _%predicates390246%_)
      (let* ((_%$obj390259%_
              (let ((_%val390256%_ _%$obj390245%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val390256%_))
                    _%val390256%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(::proof-context? val)
                         _%val390256%_))
                      '#!void))))
             (_%predicates390267%_
              (let ((_%val390264%_ _%predicates390246%_))
                (if (procedure? _%val390264%_)
                    _%val390264%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(procedure? val)
                         _%val390264%_))
                      '#!void)))))
        (gxc#__::proof-context-predicates-set!
         _%$obj390259%_
         _%predicates390267%_))))
  (define gxc#__::proof-context-operations-set!
    (lambda (_%$obj390220%_ _%operations390221%_)
      (let* ((_%$obj390230%_ _%$obj390220%_)
             (_%operations390235%_ _%operations390221%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj390230%_
         'operations
         _%operations390235%_))))
  (define gxc#::proof-context-operations-set!
    (lambda (_%$obj390191%_ _%operations390192%_)
      (let* ((_%$obj390205%_
              (let ((_%val390202%_ _%$obj390191%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val390202%_))
                    _%val390202%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(::proof-context? val)
                         _%val390202%_))
                      '#!void))))
             (_%operations390210%_
              (let ((_g395992_ _%operations390192%_))
                (if (##structure-direct-instance-of? _g395992_ 'HashTable::t)
                    _g395992_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g395992_))))))
        (gxc#__::proof-context-operations-set!
         _%$obj390205%_
         _%operations390210%_))))
  (define gxc#__::proof-context-nominal-predicates-set!
    (lambda (_%$obj390166%_ _%nominal-predicates390167%_)
      (let* ((_%$obj390176%_ _%$obj390166%_)
             (_%nominal-predicates390181%_ _%nominal-predicates390167%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj390176%_
         'nominal-predicates
         _%nominal-predicates390181%_))))
  (define gxc#::proof-context-nominal-predicates-set!
    (lambda (_%$obj390133%_ _%nominal-predicates390135%_)
      (let* ((_%$obj390148%_
              (let ((_%val390145%_ _%$obj390133%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val390145%_))
                    _%val390145%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(::proof-context? val)
                         _%val390145%_))
                      '#!void))))
             (_%nominal-predicates390156%_
              (let ((_%val390153%_ _%nominal-predicates390135%_))
                (if (procedure? _%val390153%_)
                    _%val390153%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-proof
                         '(procedure? val)
                         _%val390153%_))
                      '#!void)))))
        (gxc#__::proof-context-nominal-predicates-set!
         _%$obj390148%_
         _%nominal-predicates390156%_))))
  (define gxc#::proof-context-bind-methods!
    (let ((__tmp396113
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (force gxc#::identity-special-form-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::proof-context::t)))))
      (##fast-call make-atomic-promise __tmp396113)))
  (define gxc#::proof-transfer::t
    (let ((__tmp396115 (list gxc#::void::t))
          (__tmp396114 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::proof-transfer::t
       '::proof-transfer
       __tmp396115
       '(facts context)
       __tmp396114
       '#f)))
  (define gxc#::proof-transfer?
    (let () (##fast-call __make-class-predicate gxc#::proof-transfer::t)))
  (define gxc#make-::proof-transfer
    (lambda _%$args390129%_
      (##apply make-instance gxc#::proof-transfer::t _%$args390129%_)))
  (define gxc#::proof-transfer-facts
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::proof-transfer::t 'facts)))
  (define gxc#::proof-transfer-context
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-transfer::t
       'context)))
  (define gxc#::proof-transfer-facts-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-transfer::t 'facts)))
  (define gxc#::proof-transfer-context-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-transfer::t
       'context)))
  (define gxc#&::proof-transfer-facts
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-transfer::t
       'facts)))
  (define gxc#&::proof-transfer-context
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-transfer::t
       'context)))
  (define gxc#&::proof-transfer-facts-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-transfer::t
       'facts)))
  (define gxc#&::proof-transfer-context-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-transfer::t
       'context)))
  (define gxc#::proof-transfer-bind-methods!
    (let ((__tmp396116
           (lambda ()
             (force gxc#::void-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#ref
                gxc#preserve-proof-facts%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#quote
                gxc#preserve-proof-facts%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#lambda
                gxc#preserve-proof-facts%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#case-lambda
                gxc#preserve-proof-facts%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#if
                gxc#transfer-proof-branch%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#let-values
                gxc#transfer-proof-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#begin-annotation
                gxc#transfer-proof-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#call
                gxc#transfer-proof-call%))
             (let () (##fast-call __seal-class! gxc#::proof-transfer::t)))))
      (##fast-call make-atomic-promise __tmp396116)))
  (define gxc#apply-proof-transfer__%
    (lambda (_%@@keywords390097%_
             _%$%facts390093390098%_
             _%$%context390094390099%_
             _%stx390100%_)
      (let* ((_%facts390103%_
              (if (eq? _%$%facts390093390098%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'facts:))
                  _%$%facts390093390098%_))
             (_%context390105%_
              (if (eq? _%$%context390094390099%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'context:))
                  _%$%context390094390099%_)))
        (force gxc#::proof-transfer-bind-methods!)
        (let* ((_%self390107%_
                (let ((__obj395994
                       (##structure gxc#::proof-transfer::t '#f '#f)))
                  (##unchecked-structure-set!
                   __obj395994
                   _%facts390103%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj395994
                   _%context390105%_
                   '2
                   '#f
                   '#f)
                  __obj395994))
               (__tmp396117
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self390107%_
                     _%stx390100%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp396117
           gxc#current-compile-method
           _%self390107%_)))))
  (define gxc#apply-proof-transfer__@
    (letrec ((_g396120_
              (lambda (_g396121_
                       #!optional
                       (_g396123_ '#!missing-argument)
                       #!rest
                       _g396122_)
                (if (##vector? _g396121_)
                    (let _g396124_ ((_g396126_ _g396123_) (_g396127_ #f))
                      (cond ((##not (##pair? _g396126_))
                             (##apply gxc#apply-proof-transfer__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g396123_))
                            ((##keyword? (##car _g396126_))
                             (let _g396125_ ((_g396126_ _g396126_)
                                             (_g396118_ absent-value)
                                             (_g396119_ absent-value))
                               (if (##pair? _g396126_)
                                   (let ((_g396128_ (##car _g396126_))
                                         (_g396129_ (##cdr _g396126_)))
                                     (cond ((##not (##pair? _g396129_))
                                            (##apply keyword-dispatch
                                                     _g396121_
                                                     _g396120_
                                                     _g396123_))
                                           ((and (##eq? _g396128_ 'facts:)
                                                 (##eq? _g396118_
                                                        absent-value))
                                            (_g396125_
                                             (##cdr _g396129_)
                                             (##car _g396129_)
                                             _g396119_))
                                           ((and (##eq? _g396128_ 'context:)
                                                 (##eq? _g396119_
                                                        absent-value))
                                            (_g396125_
                                             (##cdr _g396129_)
                                             _g396118_
                                             (##car _g396129_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g396121_
                                                     _g396120_
                                                     _g396123_))))
                                   (if _g396127_
                                       (begin
                                         (##set-cdr! _g396127_ '())
                                         (##apply gxc#apply-proof-transfer__%
                                                  #f
                                                  _g396118_
                                                  _g396119_
                                                  _g396123_))
                                       (gxc#apply-proof-transfer__%
                                        #f
                                        _g396118_
                                        _g396119_)))))
                            ((or (##eq? (##car _g396126_) '#!key)
                                 (##eq? (##car _g396126_) '#!rest))
                             (##apply keyword-dispatch
                                      _g396121_
                                      _g396120_
                                      _g396123_))
                            (else (_g396124_ (##cdr _g396126_) _g396126_))))
                    (##apply gxc#apply-proof-transfer__%
                             _g396121_
                             (symbolic-table-ref
                              _g396121_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g396121_
                              'context:
                              absent-value)
                             (if (##eq? _g396123_ '#!missing-argument)
                                 _g396122_
                                 (##cons _g396123_ _g396122_)))))))
      _g396120_))
  (define gxc#apply-proof-transfer
    (lambda _%$%args390095390125%_
      (gxc#apply-proof-transfer__@
       '#(#f #f context: #f #f facts: #f #f #f)
       _%$%args390095390125%_)))
  (define gxc#__preserve-proof-facts%
    (lambda (_%self390070%_ _%stx390071%_)
      (let ((_%self390080%_ _%self390070%_))
        (##unchecked-structure-ref _%self390080%_ '1 '#f '#f))))
  (define gxc#preserve-proof-facts%
    (lambda (_%self390048%_ _%stx390049%_)
      (let ((_%self390058%_ _%self390048%_))
        (gxc#__preserve-proof-facts% _%self390058%_ _%stx390049%_))))
  (define gxc#forget-store-facts
    (lambda (_%facts390039%_ _%relations390040%_)
      (letrec ((_%affected?390042%_
                (lambda (_%proof390046%_)
                  (memq (car (##direct-structure-ref
                              _%proof390046%_
                              '1
                              gxc#inference-proof::t
                              '#f))
                        _%relations390040%_))))
        (if (let () (##fast-call ormap__0 _%affected?390042%_ _%facts390039%_))
            (filter (lambda (_%proof390044%_)
                      (not (let ()
                             (declare (not safe))
                             (_%affected?390042%_ _%proof390044%_))))
                    _%facts390039%_)
            _%facts390039%_))))
  (define gxc#__before-opaque-operation
    (lambda (_%context390017%_ _%facts390018%_)
      (let ((_%context390027%_ _%context390017%_))
        (gxc#forget-store-facts
         _%facts390018%_
         (##unchecked-structure-ref
          (let () (##fast-call unchecked-slot-ref _%context390027%_ 'indexed))
          '7
          '#f
          '#f)))))
  (define gxc#before-opaque-operation
    (lambda (_%context389995%_ _%facts389996%_)
      (let ((_%context390005%_ _%context389995%_))
        (gxc#__before-opaque-operation _%context390005%_ _%facts389996%_))))
  (define gxc#guard-checks-predicate?
    (lambda (_%test389788%_ _%pred389789%_ _%v389790%_)
      (let* ((_%__stx394367394368%_ _%test389788%_)
             (_%$%g389794389838%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx394367394368%_)))))
        (let ((_%__kont394369394370%_
               (lambda (_%$%g389796389973%_ _%$%g389797389974%_)
                 (if (eq? (let ()
                            (##fast-call
                             gxc#proof-operator
                             _%$%g389797389974%_))
                          _%pred389789%_)
                     (eq? (let ()
                            (##fast-call
                             gxc#proof-operand
                             _%$%g389796389973%_))
                          _%v389790%_)
                     '#f)))
              (_%__kont394371394372%_
               (lambda (_%$%g389813389901%_ _%$%g389814389902%_)
                 (let ((_%$e389925%_
                        (gxc#guard-checks-predicate?
                         _%$%g389814389902%_
                         _%pred389789%_
                         _%v389790%_)))
                   (if _%$e389925%_
                       _%$e389925%_
                       (gxc#guard-checks-predicate?
                        _%$%g389813389901%_
                        _%pred389789%_
                        _%v389790%_)))))
              (_%__kont394373394374%_ (lambda () '#f)))
          (let ((_%__match394424394425%_
                 (lambda (_%$%e389815389850%_
                          _%$%hd389816389853%_
                          _%$%tl389817389855%_)
                   (if (let ()
                         (##fast-call gx#stx-eq? '%#if _%$%hd389816389853%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl389817389855%_))
                           (let ((_%$%e389818389858%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl389817389855%_))))
                             (let ((_%$%tl389820389863%_
                                    (##cdr _%$%e389818389858%_))
                                   (_%$%hd389819389861%_
                                    (##car _%$%e389818389858%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl389820389863%_))
                                   (let ((_%$%e389821389866%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl389820389863%_))))
                                     (let ((_%$%tl389823389871%_
                                            (##cdr _%$%e389821389866%_))
                                           (_%$%hd389822389869%_
                                            (##car _%$%e389821389866%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl389823389871%_))
                                           (let ((_%$%e389824389874%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl389823389871%_))))
                                             (let ((_%$%tl389826389879%_
                                                    (##cdr _%$%e389824389874%_))
                                                   (_%$%hd389825389877%_
                                                    (##car _%$%e389824389874%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd389825389877%_))
                                                   (let ((_%$%e389827389882%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%hd389825389877%_))))
                                                     (let ((_%$%tl389829389887%_
                                                            (##cdr _%$%e389827389882%_))
                                                           (_%$%hd389828389885%_
                                                            (##car _%$%e389827389882%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#identifier?
                                                              _%$%hd389828389885%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#stx-eq?
                          '%#quote
                          _%$%hd389828389885%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl389829389887%_))
                           (let ((_%$%e389830389890%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl389829389887%_))))
                             (let ((_%$%tl389832389895%_
                                    (##cdr _%$%e389830389890%_))
                                   (_%$%hd389831389893%_
                                    (##car _%$%e389830389890%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-datum?
                                      _%$%hd389831389893%_))
                                   (let ((_%$%e389833389898%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd389831389893%_))))
                                     (if (equal? _%$%e389833389898%_ '#f)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl389832389895%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl389826389879%_))
                                                 (_%__kont394371394372%_
                                                  _%$%hd389822389869%_
                                                  _%$%hd389819389861%_)
                                                 (_%__kont394373394374%_))
                                             (_%__kont394373394374%_))
                                         (_%__kont394373394374%_)))
                                   (_%__kont394373394374%_))))
                           (_%__kont394373394374%_))
                       (_%__kont394373394374%_))
                   (_%__kont394373394374%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont394373394374%_))))
                                           (_%__kont394373394374%_))))
                                   (_%__kont394373394374%_))))
                           (_%__kont394373394374%_))
                       (_%__kont394373394374%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx394367394368%_))
                (let ((_%$%e389798389933%_
                       (let () (##fast-call gx#stx-e _%__stx394367394368%_))))
                  (let ((_%$%tl389800389938%_ (##cdr _%$%e389798389933%_))
                        (_%$%hd389799389936%_ (##car _%$%e389798389933%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd389799389936%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd389799389936%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl389800389938%_))
                                (let ((_%$%e389801389941%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl389800389938%_))))
                                  (let ((_%$%tl389803389946%_
                                         (##cdr _%$%e389801389941%_))
                                        (_%$%hd389802389944%_
                                         (##car _%$%e389801389941%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd389802389944%_))
                                        (let ((_%$%e389804389949%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd389802389944%_))))
                                          (let ((_%$%tl389806389954%_
                                                 (##cdr _%$%e389804389949%_))
                                                (_%$%hd389805389952%_
                                                 (##car _%$%e389804389949%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd389805389952%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#ref
                                                       _%$%hd389805389952%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl389806389954%_))
                                                        (let ((_%$%e389807389957%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl389806389954%_))))
                  (let ((_%$%tl389809389962%_ (##cdr _%$%e389807389957%_))
                        (_%$%hd389808389960%_ (##car _%$%e389807389957%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl389809389962%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl389803389946%_))
                            (let ((_%$%e389810389965%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl389803389946%_))))
                              (let ((_%$%tl389812389970%_
                                     (##cdr _%$%e389810389965%_))
                                    (_%$%hd389811389968%_
                                     (##car _%$%e389810389965%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl389812389970%_))
                                    (_%__kont394369394370%_
                                     _%$%hd389811389968%_
                                     _%$%hd389808389960%_)
                                    (_%__kont394373394374%_))))
                            (_%__kont394373394374%_))
                        (_%__kont394373394374%_))))
                (_%__kont394373394374%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont394373394374%_))
                                                (_%__kont394373394374%_))))
                                        (_%__kont394373394374%_))))
                                (_%__kont394373394374%_))
                            (_%__match394424394425%_
                             _%$%e389798389933%_
                             _%$%hd389799389936%_
                             _%$%tl389800389938%_))
                        (_%__kont394373394374%_))))
                (_%__kont394373394374%_)))))))
  (define gxc#__transfer-proof-branch%
    (lambda (_%self389270%_ _%expr389271%_)
      (let ((_%self389280%_ _%self389270%_))
        (letrec* ((_%context389292%_
                   (##unchecked-structure-ref _%self389280%_ '2 '#f '#f))
                  (_%after389295%_
                   (let ((__tmp396132
                          (let* ((_%context389752%_ _%context389292%_)
                                 (_%facts389755%_
                                  (##unchecked-structure-ref
                                   _%self389280%_
                                   '1
                                   '#f
                                   '#f))
                                 (_%context389759%_ _%context389752%_))
                            (gxc#__before-opaque-operation
                             _%context389759%_
                             _%facts389755%_)))
                         (__tmp396131
                          (let ((__obj395995 _%context389292%_))
                            (if (##structure-direct-instance-of?
                                 __obj395995
                                 'gxc#::proof-context::t)
                                (##unchecked-structure-ref
                                 __obj395995
                                 '6
                                 '#f
                                 '#f)
                                (##fast-call
                                 unchecked-slot-ref
                                 __obj395995
                                 'effects))))
                         (__tmp396130
                          (lambda (_%$%g389765389767%_)
                            (let* ((_%stx389770%_ _%expr389271%_)
                                   (_%policy389773%_ _%$%g389765389767%_)
                                   (_%policy389780%_
                                    (let ((_%val389777%_ _%policy389773%_))
                                      (if (##structure-direct-instance-of?
                                           _%val389777%_
                                           'gxc#proof-effect::t)
                                          _%val389777%_
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (__raise-contract-violation
                                               'gerbil/compiler/optimize-proof
                                               '(proof-effect? val)
                                               _%val389777%_))
                                            '#!void)))))
                              (##fast-call
                               gxc#__apply-mentions-effect__%
                               '#f
                               _%policy389780%_
                               _%stx389770%_)))))
                     (##fast-call
                      gxc#invalidate-proof-facts
                      __tmp396132
                      __tmp396131
                      __tmp396130))))
          (let ((_%$e389749%_
                 (let* ((_%__stx394473394474%_ _%expr389271%_)
                        (_%$%g389298389372%_
                         (lambda ()
                           (let ()
                             (declare (not safe))
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%__stx394473394474%_)))))
                   (let ((_%__kont394475394476%_
                          (lambda (_%$%g389300389548%_
                                   _%$%g389301389549%_
                                   _%$%g389302389550%_
                                   _%$%g389303389551%_
                                   _%$%g389304389552%_)
                            (let ((_%$%op389601389603%_
                                   (let ()
                                     (##fast-call
                                      gxc#proof-operator
                                      _%$%g389301389549%_))))
                              (if _%$%op389601389603%_
                                  (let* ((_%op389605%_ _%$%op389601389603%_)
                                         (_%$%indexed389606389642%_
                                          (let* ((_%h389616%_
                                                  (##unchecked-structure-ref
                                                   (let ((__obj395996
                                                          _%context389292%_))
                                                     (if (##structure-direct-instance-of?
                                                          __obj395996
                                                          'gxc#::proof-context::t)
                                                         (##unchecked-structure-ref
                                                          __obj395996
                                                          '8
                                                          '#f
                                                          '#f)
                                                         (##fast-call
                                                          unchecked-slot-ref
                                                          __obj395996
                                                          'indexed)))
                                                   '1
                                                   '#f
                                                   '#f))
                                                 (_%key389619%_ _%op389605%_)
                                                 (_%key389640%_
                                                  (let ((_%owner389632%_
                                                         _%h389616%_)
                                                        (_%candidate389634%_
                                                         _%key389619%_))
                                                    _%candidate389634%_)))
                                            (##fast-call
                                             __hash-get
                                             _%h389616%_
                                             _%key389640%_))))
                                    (if _%$%indexed389606389642%_
                                        (let* ((_%indexed389645%_
                                                _%$%indexed389606389642%_)
                                               (_%$%_389647389649%_
                                                (##direct-structure-ref
                                                 _%indexed389645%_
                                                 '3
                                                 gxc#indexed-operation::t
                                                 '#f)))
                                          (if _%$%_389647389649%_
                                              (let* ((_%_389652%_
                                                      _%$%_389647389649%_)
                                                     (_%$%_389654389656%_
                                                      (eq? (let ()
                                                             (##fast-call
                                                              gxc#proof-operator
                                                              _%$%g389303389551%_))
                                                           (##direct-structure-ref
                                                            _%indexed389645%_
                                                            '1
                                                            gxc#indexed-operation::t
                                                            '#f))))
                                                (if _%$%_389654389656%_
                                                    (let* ((_%_389658%_
                                                            _%$%_389654389656%_)
                                                           (_%$%_389659389668%_
                                                            (##fx= (length (let ((__tmp396133
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                          (lambda (_%$%g389660389663%_
                                                   _%$%g389661389665%_)
                                            (cons _%$%g389660389663%_
                                                  _%$%g389661389665%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp396133
                                      '()
                                      _%$%g389300389548%_)))
                           '3)))
              (if _%$%_389659389668%_
                  (let* ((_%_389670%_ _%$%_389659389668%_)
                         (_%$%_389671389680%_
                          (##fx= (length (let ((__tmp396134
                                                (lambda (_%$%g389672389675%_
                                                         _%$%g389673389677%_)
                                                  (cons _%$%g389672389675%_
                                                        _%$%g389673389677%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp396134
                                            '()
                                            _%$%g389302389550%_)))
                                 '3)))
                    (if _%$%_389671389680%_
                        (let* ((_%_389682%_ _%$%_389671389680%_)
                               (_%$%v389683389692%_
                                (let ((__tmp396135
                                       (car (let ((__tmp396136
                                                   (lambda (_%$%g389684389687%_
                                                            _%$%g389685389689%_)
                                                     (cons _%$%g389684389687%_
                                                           _%$%g389685389689%_))))
                                              (##fast-call
                                               foldr__0
                                               __tmp396136
                                               '()
                                               _%$%g389300389548%_)))))
                                  (##fast-call
                                   gxc#proof-operand
                                   __tmp396135))))
                          (if _%$%v389683389692%_
                              (let* ((_%v389694%_ _%$%v389683389692%_)
                                     (_%$%_389695389704%_
                                      (eq? (let ((__tmp396137
                                                  (car (let ((__tmp396138
                                                              (lambda (_%$%g389696389699%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g389697389701%_)
                        (cons _%$%g389696389699%_ _%$%g389697389701%_))))
                 (##fast-call foldr__0 __tmp396138 '() _%$%g389302389550%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (##fast-call
                                              gxc#proof-operand
                                              __tmp396137))
                                           _%v389694%_)))
                                (if _%$%_389695389704%_
                                    (let* ((_%_389706%_ _%$%_389695389704%_)
                                           (_%$%_389707389709%_
                                            (gxc#guard-checks-predicate?
                                             _%$%g389304389552%_
                                             '##mutable?
                                             _%v389694%_)))
                                      (if _%$%_389707389709%_
                                          (let* ((_%_389711%_
                                                  _%$%_389707389709%_)
                                                 (_%family389714%_
                                                  (##direct-structure-ref
                                                   _%indexed389645%_
                                                   '2
                                                   gxc#indexed-operation::t
                                                   '#f))
                                                 (_%kind389730%_
                                                  (##unchecked-structure-ref
                                                   _%family389714%_
                                                   '2
                                                   '#f
                                                   '#f))
                                                 (_%pred389733%_
                                                  (##unchecked-structure-ref
                                                   _%family389714%_
                                                   '3
                                                   '#f
                                                   '#f))
                                                 (_%target389736%_
                                                  (let ()
                                                    (##fast-call
                                                     gxc#proof-alias
                                                     _%v389694%_
                                                     _%after389295%_)))
                                                 (_%fast-kind?389741%_
                                                  (let ((_%$e389738%_
                                                         (if _%pred389733%_
                                                             (gxc#guard-checks-predicate?
                                                              _%$%g389304389552%_
                                                              _%pred389733%_
                                                              _%v389694%_)
                                                             '#f)))
                                                    (if _%$e389738%_
                                                        _%$e389738%_
                                                        (eq? (##direct-structure-ref
                                                              (let ((__tmp396142
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (let ((__obj395997 _%context389292%_))
                               (if (##structure-direct-instance-of?
                                    __obj395997
                                    'gxc#::proof-context::t)
                                   (##unchecked-structure-ref
                                    __obj395997
                                    '4
                                    '#f
                                    '#f)
                                   (##fast-call
                                    unchecked-slot-ref
                                    __obj395997
                                    'rules))))
                            (__tmp396141
                             (##unchecked-structure-ref
                              _%self389280%_
                              '1
                              '#f
                              '#f))
                            (__tmp396139
                             (cons _%kind389730%_
                                   (cons (let ((__tmp396140
                                                (##unchecked-structure-ref
                                                 _%self389280%_
                                                 '1
                                                 '#f
                                                 '#f)))
                                           (##fast-call
                                            gxc#proof-alias
                                            _%v389694%_
                                            __tmp396140))
                                         '()))))
                        (##fast-call
                         gxc#inference-query__0
                         __tmp396142
                         __tmp396141
                         __tmp396139))
                      '1
                      gxc#inference-answer::t
                      '#f)
                     'proven))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%out389743%_
                                                  (let ((__tmp396143
                                                         (cons 'mutable
                                                               (cons _%target389736%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     gxc#observe
                                                     __tmp396143
                                                     _%expr389271%_
                                                     _%after389295%_))))
                                            (if _%fast-kind?389741%_
                                                (let ((__tmp396144
                                                       (cons _%kind389730%_
                                                             (cons _%target389736%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#observe
                                                   __tmp396144
                                                   _%expr389271%_
                                                   _%out389743%_))
                                                _%out389743%_))
                                          '#f))
                                    '#f))
                              '#f))
                        '#f))
                  '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f))
                                              '#f))
                                        '#f))
                                  '#f))))
                         (_%__kont394481394482%_ (lambda () '#f)))
                     (let ((_%__match394558394559%_
                            (lambda (_%$%e389305389384%_
                                     _%$%hd389306389387%_
                                     _%$%tl389307389389%_
                                     _%$%e389308389392%_
                                     _%$%hd389309389395%_
                                     _%$%tl389310389397%_
                                     _%$%e389311389400%_
                                     _%$%hd389312389403%_
                                     _%$%tl389313389405%_
                                     _%$%e389314389408%_
                                     _%$%hd389315389411%_
                                     _%$%tl389316389413%_
                                     _%$%e389317389416%_
                                     _%$%hd389318389419%_
                                     _%$%tl389319389421%_
                                     _%$%e389320389424%_
                                     _%$%hd389321389427%_
                                     _%$%tl389322389429%_
                                     _%$%e389323389432%_
                                     _%$%hd389324389435%_
                                     _%$%tl389325389437%_
                                     _%$%e389326389440%_
                                     _%$%hd389327389443%_
                                     _%$%tl389328389445%_
                                     _%$%e389329389448%_
                                     _%$%hd389330389451%_
                                     _%$%tl389331389453%_
                                     _%__splice394477394478%_
                                     _%$%target389332389456%_
                                     _%$%tl389334389458%_)
                              (letrec ((_%$%loop389335389461%_
                                        (lambda (_%$%hd389333389464%_
                                                 _%$%raw-arg389339389466%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd389333389464%_))
                                              (let ((_%$%e389336389468%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd389333389464%_))))
                                                (let ((_%$%lp-tl389338389473%_
                                                       (##cdr _%$%e389336389468%_))
                                                      (_%$%lp-hd389337389471%_
                                                       (##car _%$%e389336389468%_)))
                                                  (let ((__tmp396145
                                                         (cons _%$%lp-hd389337389471%_
                                                               _%$%raw-arg389339389466%_)))
                                                    (declare (not safe))
                                                    (_%$%loop389335389461%_
                                                     _%$%lp-tl389338389473%_
                                                     __tmp396145))))
                                              (let ((_%$%raw-arg389340389476%_
                                                     (reverse _%$%raw-arg389339389466%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl389319389421%_))
                                                    (let ((_%$%e389341389478%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl389319389421%_))))
                                                      (let ((_%$%tl389343389483%_
                                                             (##cdr _%$%e389341389478%_))
                                                            (_%$%hd389342389481%_
                                                             (##car _%$%e389341389478%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl389343389483%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl389313389405%_))
                        (let ((_%$%e389344389486%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl389313389405%_))))
                          (let ((_%$%tl389346389491%_
                                 (##cdr _%$%e389344389486%_))
                                (_%$%hd389345389489%_
                                 (##car _%$%e389344389486%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd389345389489%_))
                                (let ((_%$%e389347389494%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd389345389489%_))))
                                  (let ((_%$%tl389349389499%_
                                         (##cdr _%$%e389347389494%_))
                                        (_%$%hd389348389497%_
                                         (##car _%$%e389347389494%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd389348389497%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#call
                                               _%$%hd389348389497%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl389349389499%_))
                                                (let ((_%$%e389350389502%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl389349389499%_))))
                                                  (let ((_%$%tl389352389507%_
                                                         (##cdr _%$%e389350389502%_))
                                                        (_%$%hd389351389505%_
                                                         (##car _%$%e389350389502%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd389351389505%_))
                                                        (let ((_%$%e389353389510%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd389351389505%_))))
                  (let ((_%$%tl389355389515%_ (##cdr _%$%e389353389510%_))
                        (_%$%hd389354389513%_ (##car _%$%e389353389510%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd389354389513%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#ref
                               _%$%hd389354389513%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl389355389515%_))
                                (let ((_%$%e389356389518%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl389355389515%_))))
                                  (let ((_%$%tl389358389523%_
                                         (##cdr _%$%e389356389518%_))
                                        (_%$%hd389357389521%_
                                         (##car _%$%e389356389518%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl389358389523%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair/null?
                                               _%$%tl389352389507%_))
                                            (let ((_%__splice394479394480%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-split-splice->vector
                                                      _%$%tl389352389507%_
                                                      '0))))
                                              (let ((_%$%tl389361389528%_
                                                     (##vector-ref
                                                      _%__splice394479394480%_
                                                      '1))
                                                    (_%$%target389359389526%_
                                                     (##vector-ref
                                                      _%__splice394479394480%_
                                                      '0)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl389361389528%_))
                                                    (letrec ((_%$%loop389362389531%_
                                                              (lambda (_%$%hd389360389534%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%arg389366389536%_)
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd389360389534%_))
                            (let ((_%$%e389363389538%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd389360389534%_))))
                              (let ((_%$%lp-tl389365389543%_
                                     (##cdr _%$%e389363389538%_))
                                    (_%$%lp-hd389364389541%_
                                     (##car _%$%e389363389538%_)))
                                (let ((__tmp396146
                                       (cons _%$%lp-hd389364389541%_
                                             _%$%arg389366389536%_)))
                                  (declare (not safe))
                                  (_%$%loop389362389531%_
                                   _%$%lp-tl389365389543%_
                                   __tmp396146))))
                            (let ((_%$%arg389367389546%_
                                   (reverse _%$%arg389366389536%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl389346389491%_))
                                  (_%__kont394475394476%_
                                   _%$%arg389367389546%_
                                   _%$%hd389357389521%_
                                   _%$%raw-arg389340389476%_
                                   _%$%hd389330389451%_
                                   _%$%hd389309389395%_)
                                  (_%__kont394481394482%_)))))))
              (let ()
                (declare (not safe))
                (_%$%loop389362389531%_ _%$%target389359389526%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont394481394482%_))))
                                            (_%__kont394481394482%_))
                                        (_%__kont394481394482%_))))
                                (_%__kont394481394482%_))
                            (_%__kont394481394482%_))
                        (_%__kont394481394482%_))))
                (_%__kont394481394482%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont394481394482%_))
                                            (_%__kont394481394482%_))
                                        (_%__kont394481394482%_))))
                                (_%__kont394481394482%_))))
                        (_%__kont394481394482%_))
                    (_%__kont394481394482%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont394481394482%_)))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop389335389461%_
                                   _%$%target389332389456%_
                                   '()))))))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx394473394474%_))
                           (let ((_%$%e389305389384%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx394473394474%_))))
                             (let ((_%$%tl389307389389%_
                                    (##cdr _%$%e389305389384%_))
                                   (_%$%hd389306389387%_
                                    (##car _%$%e389305389384%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl389307389389%_))
                                   (let ((_%$%e389308389392%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl389307389389%_))))
                                     (let ((_%$%tl389310389397%_
                                            (##cdr _%$%e389308389392%_))
                                           (_%$%hd389309389395%_
                                            (##car _%$%e389308389392%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl389310389397%_))
                                           (let ((_%$%e389311389400%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl389310389397%_))))
                                             (let ((_%$%tl389313389405%_
                                                    (##cdr _%$%e389311389400%_))
                                                   (_%$%hd389312389403%_
                                                    (##car _%$%e389311389400%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd389312389403%_))
                                                   (let ((_%$%e389314389408%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%hd389312389403%_))))
                                                     (let ((_%$%tl389316389413%_
                                                            (##cdr _%$%e389314389408%_))
                                                           (_%$%hd389315389411%_
                                                            (##car _%$%e389314389408%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#identifier?
                                                              _%$%hd389315389411%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#stx-eq?
                          '%#begin
                          _%$%hd389315389411%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl389316389413%_))
                           (let ((_%$%e389317389416%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl389316389413%_))))
                             (let ((_%$%tl389319389421%_
                                    (##cdr _%$%e389317389416%_))
                                   (_%$%hd389318389419%_
                                    (##car _%$%e389317389416%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd389318389419%_))
                                   (let ((_%$%e389320389424%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd389318389419%_))))
                                     (let ((_%$%tl389322389429%_
                                            (##cdr _%$%e389320389424%_))
                                           (_%$%hd389321389427%_
                                            (##car _%$%e389320389424%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd389321389427%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#call
                                                  _%$%hd389321389427%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl389322389429%_))
                                                   (let ((_%$%e389323389432%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl389322389429%_))))
                                                     (let ((_%$%tl389325389437%_
                                                            (##cdr _%$%e389323389432%_))
                                                           (_%$%hd389324389435%_
                                                            (##car _%$%e389323389432%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd389324389435%_))
                                                           (let ((_%$%e389326389440%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd389324389435%_))))
                     (let ((_%$%tl389328389445%_ (##cdr _%$%e389326389440%_))
                           (_%$%hd389327389443%_ (##car _%$%e389326389440%_)))
                       (if (let ()
                             (##fast-call gx#identifier? _%$%hd389327389443%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-eq?
                                  '%#ref
                                  _%$%hd389327389443%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl389328389445%_))
                                   (let ((_%$%e389329389448%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl389328389445%_))))
                                     (let ((_%$%tl389331389453%_
                                            (##cdr _%$%e389329389448%_))
                                           (_%$%hd389330389451%_
                                            (##car _%$%e389329389448%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl389331389453%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair/null?
                                                  _%$%tl389325389437%_))
                                               (let ((_%__splice394477394478%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#syntax-split-splice->vector
                                                         _%$%tl389325389437%_
                                                         '0))))
                                                 (let ((_%$%tl389334389458%_
                                                        (##vector-ref
                                                         _%__splice394477394478%_
                                                         '1))
                                                       (_%$%target389332389456%_
                                                        (##vector-ref
                                                         _%__splice394477394478%_
                                                         '0)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl389334389458%_))
                                                       (_%__match394558394559%_
                                                        _%$%e389305389384%_
                                                        _%$%hd389306389387%_
                                                        _%$%tl389307389389%_
                                                        _%$%e389308389392%_
                                                        _%$%hd389309389395%_
                                                        _%$%tl389310389397%_
                                                        _%$%e389311389400%_
                                                        _%$%hd389312389403%_
                                                        _%$%tl389313389405%_
                                                        _%$%e389314389408%_
                                                        _%$%hd389315389411%_
                                                        _%$%tl389316389413%_
                                                        _%$%e389317389416%_
                                                        _%$%hd389318389419%_
                                                        _%$%tl389319389421%_
                                                        _%$%e389320389424%_
                                                        _%$%hd389321389427%_
                                                        _%$%tl389322389429%_
                                                        _%$%e389323389432%_
                                                        _%$%hd389324389435%_
                                                        _%$%tl389325389437%_
                                                        _%$%e389326389440%_
                                                        _%$%hd389327389443%_
                                                        _%$%tl389328389445%_
                                                        _%$%e389329389448%_
                                                        _%$%hd389330389451%_
                                                        _%$%tl389331389453%_
                                                        _%__splice394477394478%_
                                                        _%$%target389332389456%_
                                                        _%$%tl389334389458%_)
                                                       (_%__kont394481394482%_))))
                                               (_%__kont394481394482%_))
                                           (_%__kont394481394482%_))))
                                   (_%__kont394481394482%_))
                               (_%__kont394481394482%_))
                           (_%__kont394481394482%_))))
                   (_%__kont394481394482%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont394481394482%_))
                                               (_%__kont394481394482%_))
                                           (_%__kont394481394482%_))))
                                   (_%__kont394481394482%_))))
                           (_%__kont394481394482%_))
                       (_%__kont394481394482%_))
                   (_%__kont394481394482%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont394481394482%_))))
                                           (_%__kont394481394482%_))))
                                   (_%__kont394481394482%_))))
                           (_%__kont394481394482%_)))))))
            (if _%$e389749%_ _%$e389749%_ _%after389295%_))))))
  (define gxc#transfer-proof-branch%
    (lambda (_%self389248%_ _%expr389249%_)
      (let ((_%self389258%_ _%self389248%_))
        (gxc#__transfer-proof-branch% _%self389258%_ _%expr389249%_))))
  (define gxc#__transfer-proof-let%
    (lambda (_%self388954%_ _%expr388955%_)
      (let* ((_%self388964%_ _%self388954%_)
             (_%__stx394561394562%_ _%expr388955%_)
             (_%$%g388978389018%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx394561394562%_)))))
        (let ((_%__kont394563394564%_
               (lambda (_%$%g388980389213%_)
                 (let* ((_%expr389226%_ _%$%g388980389213%_)
                        (_%facts389229%_
                         (##unchecked-structure-ref _%self388964%_ '1 '#f '#f))
                        (_%context389232%_
                         (##unchecked-structure-ref _%self388964%_ '2 '#f '#f))
                        (_%context389236%_ _%context389232%_))
                   (gxc#__transfer-proofs
                    _%expr389226%_
                    _%facts389229%_
                    _%context389236%_))))
              (_%__kont394565394566%_
               (lambda (_%$%g388990389086%_
                        _%$%g388991389087%_
                        _%$%g388992389088%_)
                 (let ((_%$%out389112389133%_
                        (let* ((_%expr389114%_ _%$%g388991389087%_)
                               (_%facts389117%_
                                (##unchecked-structure-ref
                                 _%self388964%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context389120%_
                                (##unchecked-structure-ref
                                 _%self388964%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context389124%_ _%context389120%_))
                          (gxc#__transfer-proofs
                           _%expr389114%_
                           _%facts389117%_
                           _%context389124%_))))
                   (if _%$%out389112389133%_
                       (let* ((_%out389135%_ _%$%out389112389133%_)
                              (_%source389137%_
                               (if (let ()
                                     (##fast-call
                                      gxc#mutable-binding?
                                      _%$%g388992389088%_))
                                   '#f
                                   (let ()
                                     (##fast-call
                                      gxc#proof-result-reference
                                      _%$%g388991389087%_)))))
                         (if _%source389137%_
                             (let* ((_%alias389139%_
                                     (##structure
                                      gxc#inference-proof::t
                                      (cons 'alias
                                            (cons (let ()
                                                    (##fast-call
                                                     gxc#identifier-symbol
                                                     _%$%g388992389088%_))
                                                  (cons (let ()
                                                          (##fast-call
                                                           gxc#proof-alias
                                                           _%source389137%_
                                                           _%out389135%_))
                                                        '())))
                                      _%expr388955%_
                                      '()))
                                    (_%result389163%_
                                     (let* ((_%expr389145%_
                                             _%$%g388990389086%_)
                                            (_%facts389148%_
                                             (cons _%alias389139%_
                                                   _%out389135%_))
                                            (_%context389151%_
                                             (##unchecked-structure-ref
                                              _%self388964%_
                                              '2
                                              '#f
                                              '#f))
                                            (_%context389155%_
                                             _%context389151%_))
                                       (gxc#__transfer-proofs
                                        _%expr389145%_
                                        _%facts389148%_
                                        _%context389155%_))))
                               (if _%result389163%_
                                   (remq _%alias389139%_ _%result389163%_)
                                   '#f))
                             (let* ((_%expr389166%_ _%$%g388990389086%_)
                                    (_%facts389169%_ _%out389135%_)
                                    (_%context389172%_
                                     (##unchecked-structure-ref
                                      _%self388964%_
                                      '2
                                      '#f
                                      '#f))
                                    (_%context389176%_ _%context389172%_))
                               (gxc#__transfer-proofs
                                _%expr389166%_
                                _%facts389169%_
                                _%context389176%_))))
                       '#f))))
              (_%__kont394567394568%_ (lambda () '#!void)))
          (let* ((_%__match394640394641%_
                  (lambda (_%$%e388993389030%_
                           _%$%hd388994389033%_
                           _%$%tl388995389035%_
                           _%$%e388996389038%_
                           _%$%hd388997389041%_
                           _%$%tl388998389043%_
                           _%$%e388999389046%_
                           _%$%hd389000389049%_
                           _%$%tl389001389051%_
                           _%$%e389002389054%_
                           _%$%hd389003389057%_
                           _%$%tl389004389059%_
                           _%$%e389005389062%_
                           _%$%hd389006389065%_
                           _%$%tl389007389067%_
                           _%$%e389008389070%_
                           _%$%hd389009389073%_
                           _%$%tl389010389075%_
                           _%$%e389011389078%_
                           _%$%hd389012389081%_
                           _%$%tl389013389083%_)
                    (let ((_%$%g388990389086%_ _%$%hd389012389081%_)
                          (_%$%g388991389087%_ _%$%hd389009389073%_)
                          (_%$%g388992389088%_ _%$%hd389006389065%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g388992389088%_))
                          (_%__kont394565394566%_
                           _%$%g388990389086%_
                           _%$%g388991389087%_
                           _%$%g388992389088%_)
                          (_%__kont394567394568%_)))))
                 (_%__match394602394603%_
                  (lambda (_%$%e388993389030%_
                           _%$%hd388994389033%_
                           _%$%tl388995389035%_
                           _%$%e388996389038%_
                           _%$%hd388997389041%_
                           _%$%tl388998389043%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd388997389041%_))
                        (let ((_%$%e388999389046%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd388997389041%_))))
                          (let ((_%$%tl389001389051%_
                                 (##cdr _%$%e388999389046%_))
                                (_%$%hd389000389049%_
                                 (##car _%$%e388999389046%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd389000389049%_))
                                (let ((_%$%e389002389054%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd389000389049%_))))
                                  (let ((_%$%tl389004389059%_
                                         (##cdr _%$%e389002389054%_))
                                        (_%$%hd389003389057%_
                                         (##car _%$%e389002389054%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd389003389057%_))
                                        (let ((_%$%e389005389062%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd389003389057%_))))
                                          (let ((_%$%tl389007389067%_
                                                 (##cdr _%$%e389005389062%_))
                                                (_%$%hd389006389065%_
                                                 (##car _%$%e389005389062%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl389007389067%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl389004389059%_))
                                                    (let ((_%$%e389008389070%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl389004389059%_))))
                                                      (let ((_%$%tl389010389075%_
                                                             (##cdr _%$%e389008389070%_))
                                                            (_%$%hd389009389073%_
                                                             (##car _%$%e389008389070%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl389010389075%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl389001389051%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl388998389043%_))
                            (let ((_%$%e389011389078%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl388998389043%_))))
                              (let ((_%$%tl389013389083%_
                                     (##cdr _%$%e389011389078%_))
                                    (_%$%hd389012389081%_
                                     (##car _%$%e389011389078%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl389013389083%_))
                                    (_%__match394640394641%_
                                     _%$%e388993389030%_
                                     _%$%hd388994389033%_
                                     _%$%tl388995389035%_
                                     _%$%e388996389038%_
                                     _%$%hd388997389041%_
                                     _%$%tl388998389043%_
                                     _%$%e388999389046%_
                                     _%$%hd389000389049%_
                                     _%$%tl389001389051%_
                                     _%$%e389002389054%_
                                     _%$%hd389003389057%_
                                     _%$%tl389004389059%_
                                     _%$%e389005389062%_
                                     _%$%hd389006389065%_
                                     _%$%tl389007389067%_
                                     _%$%e389008389070%_
                                     _%$%hd389009389073%_
                                     _%$%tl389010389075%_
                                     _%$%e389011389078%_
                                     _%$%hd389012389081%_
                                     _%$%tl389013389083%_)
                                    (_%__kont394567394568%_))))
                            (_%__kont394567394568%_))
                        (_%__kont394567394568%_))
                    (_%__kont394567394568%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont394567394568%_))
                                                (_%__kont394567394568%_))))
                                        (_%__kont394567394568%_))))
                                (_%__kont394567394568%_))))
                        (_%__kont394567394568%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx394561394562%_))
                (let ((_%$%e388981389189%_
                       (let () (##fast-call gx#stx-e _%__stx394561394562%_))))
                  (let ((_%$%tl388983389194%_ (##cdr _%$%e388981389189%_))
                        (_%$%hd388982389192%_ (##car _%$%e388981389189%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl388983389194%_))
                        (let ((_%$%e388984389197%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl388983389194%_))))
                          (let ((_%$%tl388986389202%_
                                 (##cdr _%$%e388984389197%_))
                                (_%$%hd388985389200%_
                                 (##car _%$%e388984389197%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%hd388985389200%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl388986389202%_))
                                    (let ((_%$%e388987389205%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl388986389202%_))))
                                      (let ((_%$%tl388989389210%_
                                             (##cdr _%$%e388987389205%_))
                                            (_%$%hd388988389208%_
                                             (##car _%$%e388987389205%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl388989389210%_))
                                            (_%__kont394563394564%_
                                             _%$%hd388988389208%_)
                                            (_%__kont394567394568%_))))
                                    (_%__kont394567394568%_))
                                (_%__match394602394603%_
                                 _%$%e388981389189%_
                                 _%$%hd388982389192%_
                                 _%$%tl388983389194%_
                                 _%$%e388984389197%_
                                 _%$%hd388985389200%_
                                 _%$%tl388986389202%_))))
                        (_%__kont394567394568%_))))
                (_%__kont394567394568%_)))))))
  (define gxc#transfer-proof-let%
    (lambda (_%self388932%_ _%expr388933%_)
      (let ((_%self388942%_ _%self388932%_))
        (gxc#__transfer-proof-let% _%self388942%_ _%expr388933%_))))
  (define gxc#__transfer-component-write
    (lambda (_%self388685%_
             _%expr388686%_
             _%body388687%_
             _%receiver388688%_
             _%meta388689%_)
      (let* ((_%self388698%_ _%self388685%_)
             (_%out388729%_
              (let* ((_%expr388710%_ _%body388687%_)
                     (_%facts388713%_
                      (##unchecked-structure-ref _%self388698%_ '1 '#f '#f))
                     (_%context388716%_
                      (##unchecked-structure-ref _%self388698%_ '2 '#f '#f))
                     (_%context388720%_ _%context388716%_))
                (gxc#__transfer-proofs
                 _%expr388710%_
                 _%facts388713%_
                 _%context388720%_))))
        (if _%out388729%_
            (let ((_%$e388929%_
                   (let* ((_%$%g388731388762%_
                           (lambda (_%$%g388732388759%_)
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g388732388759%_))))
                          (_%$%g388730388926%_
                           (lambda (_%$%g388732388765%_)
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%g388732388765%_))
                                 (let ((_%$%e388734388767%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g388732388765%_))))
                                   (let ((_%$%hd388735388770%_
                                          (##car _%$%e388734388767%_))
                                         (_%$%tl388736388772%_
                                          (##cdr _%$%e388734388767%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl388736388772%_))
                                         (let ((_%$%e388737388775%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl388736388772%_))))
                                           (let ((_%$%hd388738388778%_
                                                  (##car _%$%e388737388775%_))
                                                 (_%$%tl388739388780%_
                                                  (##cdr _%$%e388737388775%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd388738388778%_))
                                                 (let ((_g396147_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice
                                                           _%$%hd388738388778%_
                                                           '0))))
                                                   (begin
                                                     #!void
                                                     (let ((_%$%target388740388783%_
                                                            (##values-ref
                                                             _g396147_
                                                             0))
                                                           (_%$%tl388742388785%_
                                                            (##values-ref
                                                             _g396147_
                                                             1)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl388742388785%_))
                                                           (letrec ((_%$%loop388743388788%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda (_%$%hd388741388791%_
                                      _%$%arg388747388793%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd388741388791%_))
                                   (let ((_%$%e388744388795%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd388741388791%_))))
                                     (let ((_%$%lp-hd388745388798%_
                                            (##car _%$%e388744388795%_))
                                           (_%$%lp-tl388746388800%_
                                            (##cdr _%$%e388744388795%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%lp-hd388745388798%_))
                                           (let ((_%$%e388749388803%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%lp-hd388745388798%_))))
                                             (let ((_%$%hd388750388806%_
                                                    (##car _%$%e388749388803%_))
                                                   (_%$%tl388751388808%_
                                                    (##cdr _%$%e388749388803%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl388751388808%_))
                                                   (let ((_%$%e388752388811%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl388751388808%_))))
                                                     (let ((_%$%hd388753388814%_
                                                            (##car _%$%e388752388811%_))
                                                           (_%$%tl388754388816%_
                                                            (##cdr _%$%e388752388811%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl388754388816%_))
                                                           (let ((__tmp396148
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd388753388814%_ _%$%arg388747388793%_)))
                     (declare (not safe))
                     (_%$%loop388743388788%_
                      _%$%lp-tl388746388800%_
                      __tmp396148))
                   (let ()
                     (declare (not safe))
                     (_%$%g388731388762%_ _%$%g388732388765%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g388731388762%_
                                                      _%$%g388732388765%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g388731388762%_
                                              _%$%g388732388765%_)))))
                                   (let ((_%$%arg388748388819%_
                                          (reverse _%$%arg388747388793%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl388739388780%_))
                                         (let ((_%$%e388755388821%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl388739388780%_))))
                                           (let ((_%$%hd388756388824%_
                                                  (##car _%$%e388755388821%_))
                                                 (_%$%tl388757388826%_
                                                  (##cdr _%$%e388755388821%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl388757388826%_))
                                                 (let* ((_%args388854%_
                                                         (let ((__tmp396149
                                                                (lambda (_%$%g388846388849%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g388847388851%_)
                          (cons _%$%g388846388849%_ _%$%g388847388851%_))))
                   (##fast-call
                    foldr__0
                    __tmp396149
                    '()
                    _%$%arg388748388819%_)))
                (_%target388856%_ (list-ref _%args388854%_ _%receiver388688%_))
                (_%$%name388858388860%_
                 (let ()
                   (##fast-call gxc#proof-result-reference _%target388856%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if _%$%name388858388860%_
                                                       (let* ((_%name388862%_
                                                               _%$%name388858388860%_)
                                                              (_%$%before388863388899%_
                                                               (let ((__obj395998
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (let* ((_%self388885%_
                                      (let* ((_%self388865%_
                                              (##unchecked-structure-ref
                                               _%self388698%_
                                               '2
                                               '#f
                                               '#f))
                                             (_%facts388868%_
                                              (##unchecked-structure-ref
                                               _%self388698%_
                                               '1
                                               '#f
                                               '#f))
                                             (_%self388872%_ _%self388865%_))
                                        (gxc#__with-proof-facts
                                         _%self388872%_
                                         _%facts388868%_)))
                                     (_%operands388888%_ _%args388854%_)
                                     (_%self388892%_ _%self388885%_))
                                (gxc#__proof-operand-context
                                 _%self388892%_
                                 _%operands388888%_))))
                         (if (##structure-direct-instance-of?
                              __obj395998
                              'gxc#::proof-context::t)
                             (##unchecked-structure-ref __obj395998 '1 '#f '#f)
                             (##fast-call
                              unchecked-slot-ref
                              __obj395998
                              'facts)))))
                 (if _%$%before388863388899%_
                     (let* ((_%before388902%_ _%$%before388863388899%_)
                            (_%$%actual388904388906%_
                             (gxc#path-operand-type
                              (##unchecked-structure-ref
                               _%self388698%_
                               '2
                               '#f
                               '#f)
                              _%target388856%_
                              _%before388902%_)))
                       (if _%$%actual388904388906%_
                           (let* ((_%actual388908%_ _%$%actual388904388906%_)
                                  (_%$%_388909388911%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-type?
                                      _%actual388908%_))))
                             (if _%$%_388909388911%_
                                 (let* ((_%_388913%_ _%$%_388909388911%_)
                                        (_%$%type388914388916%_
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-admit-type
                                            _%expr388686%_
                                            _%meta388689%_))))
                                   (if _%$%type388914388916%_
                                       (let* ((_%type388918%_
                                               _%$%type388914388916%_)
                                              (_%$%_388919388921%_
                                               (let ()
                                                 (##fast-call
                                                  gxc#!invariant-argument=?
                                                  _%actual388908%_
                                                  _%type388918%_))))
                                         (if _%$%_388919388921%_
                                             (let* ((_%_388923%_
                                                     _%$%_388919388921%_)
                                                    (__tmp396150
                                                     (cons 'product-shape
                                                           (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gxc#proof-alias
                            _%name388862%_
                            _%before388902%_))
                         (cons _%type388918%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (##fast-call
                                                gxc#observe
                                                __tmp396150
                                                _%expr388686%_
                                                _%out388729%_))
                                             '#f))
                                       '#f))
                                 '#f))
                           '#f))
                     '#f))
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g388731388762%_
                                                    _%$%g388732388765%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g388731388762%_
                                            _%$%g388732388765%_))))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop388743388788%_ _%$%target388740388783%_ '())))
                   (let ()
                     (declare (not safe))
                     (_%$%g388731388762%_ _%$%g388732388765%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g388731388762%_
                                                    _%$%g388732388765%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g388731388762%_
                                            _%$%g388732388765%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g388731388762%_
                                    _%$%g388732388765%_))))))
                     (declare (not safe))
                     (_%$%g388730388926%_ _%body388687%_))))
              (if _%$e388929%_ _%$e388929%_ _%out388729%_))
            '#f))))
  (define gxc#transfer-component-write
    (lambda (_%self388660%_
             _%expr388661%_
             _%body388662%_
             _%receiver388663%_
             _%meta388664%_)
      (let ((_%self388673%_ _%self388660%_))
        (gxc#__transfer-component-write
         _%self388673%_
         _%expr388661%_
         _%body388662%_
         _%receiver388663%_
         _%meta388664%_))))
  (define gxc#__transfer-proof-annotation%
    (lambda (_%self388201%_ _%expr388202%_)
      (let* ((_%self388211%_ _%self388201%_)
             (_%__stx394643394644%_ _%expr388202%_)
             (_%$%g388227388305%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx394643394644%_)))))
        (let ((_%__kont394645394646%_ (lambda () '#f))
              (_%__kont394647394648%_
               (lambda ()
                 (##unchecked-structure-ref _%self388211%_ '1 '#f '#f)))
              (_%__kont394649394650%_
               (lambda (_%$%g388256388521%_
                        _%$%g388257388522%_
                        _%$%g388258388523%_)
                 (let* ((_%self388544%_ _%self388211%_)
                        (_%expr388547%_ _%expr388202%_)
                        (_%body388550%_ _%$%g388256388521%_)
                        (_%receiver388553%_
                         (let () (##fast-call gx#stx-e _%$%g388258388523%_)))
                        (_%meta388556%_
                         (let () (##fast-call gx#stx-e _%$%g388257388522%_)))
                        (_%self388560%_ _%self388544%_))
                   (gxc#__transfer-component-write
                    _%self388560%_
                    _%expr388547%_
                    _%body388550%_
                    _%receiver388553%_
                    _%meta388556%_))))
              (_%__kont394651394652%_
               (lambda (_%$%g388277388410%_)
                 (let ((_%$%out388424388445%_
                        (let* ((_%expr388426%_ _%$%g388277388410%_)
                               (_%facts388429%_
                                (##unchecked-structure-ref
                                 _%self388211%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context388432%_
                                (##unchecked-structure-ref
                                 _%self388211%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context388436%_ _%context388432%_))
                          (gxc#__transfer-proofs
                           _%expr388426%_
                           _%facts388429%_
                           _%context388436%_))))
                   (if _%$%out388424388445%_
                       (let* ((_%out388447%_ _%$%out388424388445%_)
                              (_%$e388465%_
                               (let ((_%$%name388448388450%_
                                      (let ()
                                        (##fast-call
                                         gxc#proof-result-reference
                                         _%$%g388277388410%_))))
                                 (if _%$%name388448388450%_
                                     (let* ((_%name388452%_
                                             _%$%name388448388450%_)
                                            (_%$%type388453388455%_
                                             (gxc#apply-result-ascription__%
                                              '#f
                                              (##unchecked-structure-ref
                                               _%self388211%_
                                               '2
                                               '#f
                                               '#f)
                                              _%$%g388277388410%_)))
                                       (if _%$%type388453388455%_
                                           (let* ((_%type388457%_
                                                   _%$%type388453388455%_)
                                                  (_%$%_388458388460%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#structural-type?
                                                      _%type388457%_))))
                                             (if _%$%_388458388460%_
                                                 (let* ((_%_388462%_
                                                         _%$%_388458388460%_)
                                                        (__tmp396151
                                                         (cons 'product-shape
                                                               (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (##fast-call
                                gxc#proof-alias
                                _%name388452%_
                                _%out388447%_))
                             (cons _%type388457%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#observe
                                                    __tmp396151
                                                    _%expr388202%_
                                                    _%out388447%_))
                                                 '#f))
                                           '#f))
                                     '#f))))
                         (if _%$e388465%_ _%$e388465%_ _%out388447%_))
                       '#f))))
              (_%__kont394653394654%_
               (lambda (_%$%g388290388334%_ _%$%g388291388335%_)
                 (let ((_%out388369%_
                        (let* ((_%expr388350%_ _%$%g388290388334%_)
                               (_%facts388353%_
                                (##unchecked-structure-ref
                                 _%self388211%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context388356%_
                                (##unchecked-structure-ref
                                 _%self388211%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context388360%_ _%context388356%_))
                          (gxc#__transfer-proofs
                           _%expr388350%_
                           _%facts388353%_
                           _%context388360%_))))
                   (if _%out388369%_
                       (let ((__tmp396153
                              (let ((__tmp396154
                                     (##unchecked-structure-ref
                                      _%self388211%_
                                      '2
                                      '#f
                                      '#f)))
                                (##fast-call
                                 unchecked-slot-ref
                                 __tmp396154
                                 'effects)))
                             (__tmp396152
                              (lambda (_%p388371%_)
                                (memq (##direct-structure-ref
                                       _%p388371%_
                                       '1
                                       gxc#proof-effect::t
                                       '#f)
                                      (let ()
                                        (##fast-call
                                         gxc#annotation-effects
                                         _%$%g388291388335%_))))))
                         (##fast-call
                          gxc#invalidate-proof-facts
                          _%out388369%_
                          __tmp396153
                          __tmp396152))
                       '#f)))))
          (let* ((_%__match394816394817%_
                  (lambda (_%$%e388292388310%_
                           _%$%hd388293388313%_
                           _%$%tl388294388315%_
                           _%$%e388295388318%_
                           _%$%hd388296388321%_
                           _%$%tl388297388323%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl388297388323%_))
                        (let ((_%$%e388298388326%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl388297388323%_))))
                          (let ((_%$%tl388300388331%_
                                 (##cdr _%$%e388298388326%_))
                                (_%$%hd388299388329%_
                                 (##car _%$%e388298388326%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl388300388331%_))
                                (_%__kont394653394654%_
                                 _%$%hd388299388329%_
                                 _%$%hd388296388321%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g388227388305%_)))))
                        (let () (declare (not safe)) (_%$%g388227388305%_)))))
                 (_%__match394792394793%_
                  (lambda (_%$%e388278388378%_
                           _%$%hd388279388381%_
                           _%$%tl388280388383%_
                           _%$%e388281388386%_
                           _%$%hd388282388389%_
                           _%$%tl388283388391%_
                           _%$%e388284388394%_
                           _%$%hd388285388397%_
                           _%$%tl388286388399%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@structural-check
                           _%$%hd388285388397%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl388286388399%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl388283388391%_))
                                (let ((_%$%e388287388402%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl388283388391%_))))
                                  (let ((_%$%tl388289388407%_
                                         (##cdr _%$%e388287388402%_))
                                        (_%$%hd388288388405%_
                                         (##car _%$%e388287388402%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl388289388407%_))
                                        (_%__kont394651394652%_
                                         _%$%hd388288388405%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g388227388305%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g388227388305%_)))
                            (_%__match394816394817%_
                             _%$%e388278388378%_
                             _%$%hd388279388381%_
                             _%$%tl388280388383%_
                             _%$%e388281388386%_
                             _%$%hd388282388389%_
                             _%$%tl388283388391%_))
                        (_%__match394816394817%_
                         _%$%e388278388378%_
                         _%$%hd388279388381%_
                         _%$%tl388280388383%_
                         _%$%e388281388386%_
                         _%$%hd388282388389%_
                         _%$%tl388283388391%_))))
                 (_%__match394748394749%_
                  (lambda (_%$%e388259388473%_
                           _%$%hd388260388476%_
                           _%$%tl388261388478%_
                           _%$%e388262388481%_
                           _%$%hd388263388484%_
                           _%$%tl388264388486%_
                           _%$%e388265388489%_
                           _%$%hd388266388492%_
                           _%$%tl388267388494%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@component-write
                           _%$%hd388266388492%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl388267388494%_))
                            (let ((_%$%e388268388497%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl388267388494%_))))
                              (let ((_%$%tl388270388502%_
                                     (##cdr _%$%e388268388497%_))
                                    (_%$%hd388269388500%_
                                     (##car _%$%e388268388497%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl388270388502%_))
                                    (let ((_%$%e388271388505%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl388270388502%_))))
                                      (let ((_%$%tl388273388510%_
                                             (##cdr _%$%e388271388505%_))
                                            (_%$%hd388272388508%_
                                             (##car _%$%e388271388505%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl388273388510%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl388264388486%_))
                                                (let ((_%$%e388274388513%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl388264388486%_))))
                                                  (let ((_%$%tl388276388518%_
                                                         (##cdr _%$%e388274388513%_))
                                                        (_%$%hd388275388516%_
                                                         (##car _%$%e388274388513%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl388276388518%_))
                                                        (_%__kont394649394650%_
                                                         _%$%hd388275388516%_
                                                         _%$%hd388272388508%_
                                                         _%$%hd388269388500%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g388227388305%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g388227388305%_)))
                                            (_%__match394816394817%_
                                             _%$%e388259388473%_
                                             _%$%hd388260388476%_
                                             _%$%tl388261388478%_
                                             _%$%e388262388481%_
                                             _%$%hd388263388484%_
                                             _%$%tl388264388486%_))))
                                    (_%__match394816394817%_
                                     _%$%e388259388473%_
                                     _%$%hd388260388476%_
                                     _%$%tl388261388478%_
                                     _%$%e388262388481%_
                                     _%$%hd388263388484%_
                                     _%$%tl388264388486%_))))
                            (_%__match394816394817%_
                             _%$%e388259388473%_
                             _%$%hd388260388476%_
                             _%$%tl388261388478%_
                             _%$%e388262388481%_
                             _%$%hd388263388484%_
                             _%$%tl388264388486%_))
                        (_%__match394792394793%_
                         _%$%e388259388473%_
                         _%$%hd388260388476%_
                         _%$%tl388261388478%_
                         _%$%e388262388481%_
                         _%$%hd388263388484%_
                         _%$%tl388264388486%_
                         _%$%e388265388489%_
                         _%$%hd388266388492%_
                         _%$%tl388267388494%_))))
                 (_%__match394706394707%_
                  (lambda (_%$%e388241388576%_
                           _%$%hd388242388579%_
                           _%$%tl388243388581%_
                           _%$%e388244388584%_
                           _%$%hd388245388587%_
                           _%$%tl388246388589%_
                           _%$%e388247388592%_
                           _%$%hd388248388595%_
                           _%$%tl388249388597%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@effect
                           _%$%hd388248388595%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl388249388597%_))
                            (let ((_%$%e388250388600%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl388249388597%_))))
                              (let ((_%$%tl388252388605%_
                                     (##cdr _%$%e388250388600%_))
                                    (_%$%hd388251388603%_
                                     (##car _%$%e388250388600%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd388251388603%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           'pure
                                           _%$%hd388251388603%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl388252388605%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl388246388589%_))
                                                (let ((_%$%e388253388608%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl388246388589%_))))
                                                  (let ((_%$%tl388255388613%_
                                                         (##cdr _%$%e388253388608%_))
                                                        (_%$%hd388254388611%_
                                                         (##car _%$%e388253388608%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl388255388613%_))
                                                        (_%__kont394647394648%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g388227388305%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g388227388305%_)))
                                            (_%__match394816394817%_
                                             _%$%e388241388576%_
                                             _%$%hd388242388579%_
                                             _%$%tl388243388581%_
                                             _%$%e388244388584%_
                                             _%$%hd388245388587%_
                                             _%$%tl388246388589%_))
                                        (_%__match394816394817%_
                                         _%$%e388241388576%_
                                         _%$%hd388242388579%_
                                         _%$%tl388243388581%_
                                         _%$%e388244388584%_
                                         _%$%hd388245388587%_
                                         _%$%tl388246388589%_))
                                    (_%__match394816394817%_
                                     _%$%e388241388576%_
                                     _%$%hd388242388579%_
                                     _%$%tl388243388581%_
                                     _%$%e388244388584%_
                                     _%$%hd388245388587%_
                                     _%$%tl388246388589%_))))
                            (_%__match394816394817%_
                             _%$%e388241388576%_
                             _%$%hd388242388579%_
                             _%$%tl388243388581%_
                             _%$%e388244388584%_
                             _%$%hd388245388587%_
                             _%$%tl388246388589%_))
                        (_%__match394748394749%_
                         _%$%e388241388576%_
                         _%$%hd388242388579%_
                         _%$%tl388243388581%_
                         _%$%e388244388584%_
                         _%$%hd388245388587%_
                         _%$%tl388246388589%_
                         _%$%e388247388592%_
                         _%$%hd388248388595%_
                         _%$%tl388249388597%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx394643394644%_))
                (let ((_%$%e388229388623%_
                       (let () (##fast-call gx#stx-e _%__stx394643394644%_))))
                  (let ((_%$%tl388231388628%_ (##cdr _%$%e388229388623%_))
                        (_%$%hd388230388626%_ (##car _%$%e388229388623%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl388231388628%_))
                        (let ((_%$%e388232388631%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl388231388628%_))))
                          (let ((_%$%tl388234388636%_
                                 (##cdr _%$%e388232388631%_))
                                (_%$%hd388233388634%_
                                 (##car _%$%e388232388631%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd388233388634%_))
                                (let ((_%$%e388235388639%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd388233388634%_))))
                                  (let ((_%$%tl388237388644%_
                                         (##cdr _%$%e388235388639%_))
                                        (_%$%hd388236388642%_
                                         (##car _%$%e388235388639%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd388236388642%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@abort
                                               _%$%hd388236388642%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl388237388644%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl388234388636%_))
                                                    (let ((_%$%e388238388647%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl388234388636%_))))
                                                      (let ((_%$%tl388240388652%_
                                                             (##cdr _%$%e388238388647%_))
                                                            (_%$%hd388239388650%_
                                                             (##car _%$%e388238388647%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl388240388652%_))
                                                            (_%__kont394645394646%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g388227388305%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g388227388305%_)))
                                                (_%__match394816394817%_
                                                 _%$%e388229388623%_
                                                 _%$%hd388230388626%_
                                                 _%$%tl388231388628%_
                                                 _%$%e388232388631%_
                                                 _%$%hd388233388634%_
                                                 _%$%tl388234388636%_))
                                            (_%__match394706394707%_
                                             _%$%e388229388623%_
                                             _%$%hd388230388626%_
                                             _%$%tl388231388628%_
                                             _%$%e388232388631%_
                                             _%$%hd388233388634%_
                                             _%$%tl388234388636%_
                                             _%$%e388235388639%_
                                             _%$%hd388236388642%_
                                             _%$%tl388237388644%_))
                                        (_%__match394816394817%_
                                         _%$%e388229388623%_
                                         _%$%hd388230388626%_
                                         _%$%tl388231388628%_
                                         _%$%e388232388631%_
                                         _%$%hd388233388634%_
                                         _%$%tl388234388636%_))))
                                (_%__match394816394817%_
                                 _%$%e388229388623%_
                                 _%$%hd388230388626%_
                                 _%$%tl388231388628%_
                                 _%$%e388232388631%_
                                 _%$%hd388233388634%_
                                 _%$%tl388234388636%_))))
                        (let () (declare (not safe)) (_%$%g388227388305%_)))))
                (let () (declare (not safe)) (_%$%g388227388305%_))))))))
  (define gxc#transfer-proof-annotation%
    (lambda (_%self388179%_ _%expr388180%_)
      (let ((_%self388189%_ _%self388179%_))
        (gxc#__transfer-proof-annotation% _%self388189%_ _%expr388180%_))))
  (define gxc#__opaque-expression-facts
    (lambda (_%expr388119%_ _%facts388120%_ _%context388121%_)
      (let ((_%context388130%_ _%context388121%_))
        (let ((__tmp396157
               (let* ((_%context388142%_ _%context388130%_)
                      (_%facts388145%_ _%facts388120%_)
                      (_%context388149%_ _%context388142%_))
                 (gxc#__before-opaque-operation
                  _%context388149%_
                  _%facts388145%_)))
              (__tmp396156
               (let ()
                 (##fast-call unchecked-slot-ref _%context388130%_ 'effects)))
              (__tmp396155
               (lambda (_%$%g388156388158%_)
                 (let* ((_%stx388161%_ _%expr388119%_)
                        (_%policy388164%_ _%$%g388156388158%_)
                        (_%policy388171%_
                         (let ((_%val388168%_ _%policy388164%_))
                           (if (##structure-direct-instance-of?
                                _%val388168%_
                                'gxc#proof-effect::t)
                               _%val388168%_
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (__raise-contract-violation
                                    'gerbil/compiler/optimize-proof
                                    '(proof-effect? val)
                                    _%val388168%_))
                                 '#!void)))))
                   (##fast-call
                    gxc#__apply-mentions-effect__%
                    '#f
                    _%policy388171%_
                    _%stx388161%_)))))
          (##fast-call
           gxc#invalidate-proof-facts
           __tmp396157
           __tmp396156
           __tmp396155)))))
  (define gxc#opaque-expression-facts
    (lambda (_%expr388096%_ _%facts388097%_ _%context388098%_)
      (let ((_%context388107%_ _%context388098%_))
        (gxc#__opaque-expression-facts
         _%expr388096%_
         _%facts388097%_
         _%context388107%_))))
  (define gxc#__transfer-field-store
    (lambda (_%self387990%_
             _%expr387991%_
             _%op387992%_
             _%store387993%_
             _%receiver387994%_
             _%value387995%_)
      (let* ((_%self388004%_ _%self387990%_)
             (_%$%store388015388022%_ _%store387993%_)
             (_%$%E388017388025%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"No clause matching"
                         _%$%store388015388022%_
                         '([field . klass])))
                '#!void))
             (_%$%K388018388084%_
              (lambda (_%klass388028%_ _%field388029%_)
                (let* ((_%facts388031%_
                        (##unchecked-structure-ref _%self388004%_ '1 '#f '#f))
                       (_%target388033%_
                        (let ()
                          (##fast-call
                           gxc#proof-alias
                           _%receiver387994%_
                           _%facts388031%_)))
                       (_%term388035%_
                        (let ()
                          (##fast-call gxc#proof-operand _%value387995%_)))
                       (_%out388081%_
                        (if _%term388035%_
                            (let ((__tmp396163
                                   (cons _%field388029%_
                                         (cons _%target388033%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gxc#proof-alias
                                                        _%term388035%_
                                                        _%facts388031%_))
                                                     '()))))
                                  (__tmp396158
                                   (let ((__tmp396162
                                          (gxc#forget-store-facts
                                           _%facts388031%_
                                           (cons _%field388029%_ '())))
                                         (__tmp396160
                                          (let ((__tmp396161
                                                 (##unchecked-structure-ref
                                                  _%self388004%_
                                                  '2
                                                  '#f
                                                  '#f)))
                                            (##fast-call
                                             unchecked-slot-ref
                                             __tmp396161
                                             'effects)))
                                         (__tmp396159
                                          (lambda (_%$%g388036388038%_)
                                            (let* ((_%policy388041%_
                                                    _%$%g388036388038%_)
                                                   (_%name388044%_
                                                    _%op387992%_)
                                                   (_%policy388048%_
                                                    _%policy388041%_))
                                              (##fast-call
                                               gxc#__procedure-has-effect?
                                               _%policy388048%_
                                               _%name388044%_)))))
                                     (##fast-call
                                      gxc#invalidate-proof-facts
                                      __tmp396162
                                      __tmp396160
                                      __tmp396159))))
                              (##fast-call
                               gxc#observe
                               __tmp396163
                               _%expr387991%_
                               __tmp396158))
                            (let* ((_%expr388063%_ _%expr387991%_)
                                   (_%facts388066%_ _%facts388031%_)
                                   (_%context388069%_
                                    (##unchecked-structure-ref
                                     _%self388004%_
                                     '2
                                     '#f
                                     '#f))
                                   (_%context388073%_ _%context388069%_))
                              (gxc#__opaque-expression-facts
                               _%expr388063%_
                               _%facts388066%_
                               _%context388073%_)))))
                  (if _%klass388028%_
                      (let ((__tmp396164
                             (cons 'nominal-type
                                   (cons _%target388033%_
                                         (cons _%klass388028%_ '())))))
                        (##fast-call
                         gxc#observe
                         __tmp396164
                         _%expr387991%_
                         _%out388081%_))
                      _%out388081%_)))))
        (if (pair? _%$%store388015388022%_)
            (let ((_%$%hd388019388087%_ (##car _%$%store388015388022%_))
                  (_%$%tl388020388089%_ (##cdr _%$%store388015388022%_)))
              (let* ((_%field388092%_ _%$%hd388019388087%_)
                     (_%klass388094%_ _%$%tl388020388089%_))
                (declare (not safe))
                (_%$%K388018388084%_ _%klass388094%_ _%field388092%_)))
            (let () (declare (not safe)) (_%$%E388017388025%_))))))
  (define gxc#transfer-field-store
    (lambda (_%self387964%_
             _%expr387965%_
             _%op387966%_
             _%store387967%_
             _%receiver387968%_
             _%value387969%_)
      (let ((_%self387978%_ _%self387964%_))
        (gxc#__transfer-field-store
         _%self387978%_
         _%expr387965%_
         _%op387966%_
         _%store387967%_
         _%receiver387968%_
         _%value387969%_))))
  (define gxc#__transfer-proof-call%
    (lambda (_%self387542%_ _%expr387543%_)
      (let ((_%self387552%_ _%self387542%_))
        (letrec* ((_%context387564%_
                   (##unchecked-structure-ref _%self387552%_ '2 '#f '#f)))
          (let* ((_%__stx394827394828%_ _%expr387543%_)
                 (_%$%g387569387598%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx394827394828%_)))))
            (let ((_%__kont394829394830%_
                   (lambda (_%$%g387571387664%_ _%$%g387572387665%_)
                     (let ((_%op387693%_
                            (let ()
                              (##fast-call
                               gxc#proof-operator
                               _%$%g387572387665%_)))
                           (_%args387694%_
                            (let ((__tmp396165
                                   (lambda (_%$%g387685387688%_
                                            _%$%g387686387690%_)
                                     (cons _%$%g387685387688%_
                                           _%$%g387686387690%_))))
                              (##fast-call
                               foldr__0
                               __tmp396165
                               '()
                               _%$%g387571387664%_))))
                       (if _%op387693%_
                           (let ((_%$e387783%_
                                  (let ((_%$%store387696387731%_
                                         (let* ((_%h387705%_
                                                 (##unchecked-structure-ref
                                                  (let ((__obj395999
                                                         _%context387564%_))
                                                    (if (##structure-direct-instance-of?
                                                         __obj395999
                                                         'gxc#::proof-context::t)
                                                        (##unchecked-structure-ref
                                                         __obj395999
                                                         '8
                                                         '#f
                                                         '#f)
                                                        (##fast-call
                                                         unchecked-slot-ref
                                                         __obj395999
                                                         'indexed)))
                                                  '6
                                                  '#f
                                                  '#f))
                                                (_%key387708%_ _%op387693%_)
                                                (_%key387729%_
                                                 (let ((_%owner387721%_
                                                        _%h387705%_)
                                                       (_%candidate387723%_
                                                        _%key387708%_))
                                                   _%candidate387723%_)))
                                           (##fast-call
                                            __hash-get
                                            _%h387705%_
                                            _%key387729%_))))
                                    (if _%$%store387696387731%_
                                        (let* ((_%store387734%_
                                                _%$%store387696387731%_)
                                               (_%$%_387736387738%_
                                                (##fx= (length _%args387694%_)
                                                       '2)))
                                          (if _%$%_387736387738%_
                                              (let* ((_%_387740%_
                                                      _%$%_387736387738%_)
                                                     (_%$%receiver387741387743%_
                                                      (let ((__tmp396166
                                                             (car _%args387694%_)))
                                                        (##fast-call
                                                         gxc#proof-operand
                                                         __tmp396166))))
                                                (if _%$%receiver387741387743%_
                                                    (let* ((_%receiver387745%_
                                                            _%$%receiver387741387743%_)
                                                           (_%self387748%_
                                                            _%self387552%_)
                                                           (_%expr387751%_
                                                            _%expr387543%_)
                                                           (_%op387754%_
                                                            _%op387693%_)
                                                           (_%store387757%_
                                                            _%store387734%_)
                                                           (_%receiver387760%_
                                                            _%receiver387745%_)
                                                           (_%value387763%_
                                                            (cadr _%args387694%_))
                                                           (_%self387767%_
                                                            _%self387748%_))
                                                      (gxc#__transfer-field-store
                                                       _%self387767%_
                                                       _%expr387751%_
                                                       _%op387754%_
                                                       _%store387757%_
                                                       _%receiver387760%_
                                                       _%value387763%_))
                                                    '#f))
                                              '#f))
                                        '#f))))
                             (if _%$e387783%_
                                 _%$e387783%_
                                 (let ((_%$e387839%_
                                        (if (let* ((_%h387792%_
                                                    (##unchecked-structure-ref
                                                     (let ((__obj396000
                                                            _%context387564%_))
                                                       (if (##structure-direct-instance-of?
                                                            __obj396000
                                                            'gxc#::proof-context::t)
                                                           (##unchecked-structure-ref
                                                            __obj396000
                                                            '8
                                                            '#f
                                                            '#f)
                                                           (##fast-call
                                                            unchecked-slot-ref
                                                            __obj396000
                                                            'indexed)))
                                                     '1
                                                     '#f
                                                     '#f))
                                                   (_%key387795%_ _%op387693%_)
                                                   (_%key387816%_
                                                    (let ((_%owner387808%_
                                                           _%h387792%_)
                                                          (_%candidate387810%_
                                                           _%key387795%_))
                                                      _%candidate387810%_)))
                                              (##fast-call
                                               __hash-get
                                               _%h387792%_
                                               _%key387816%_))
                                            (let ((_%$%call387817387819%_
                                                   (let ((__tmp396167
                                                          (##unchecked-structure-ref
                                                           _%self387552%_
                                                           '1
                                                           '#f
                                                           '#f)))
                                                     (##fast-call
                                                      gxc#proof-call__%
                                                      _%expr387543%_
                                                      __tmp396167))))
                                              (if _%$%call387817387819%_
                                                  (let* ((_%call387821%_
                                                          _%$%call387817387819%_)
                                                         (_%rules387823%_
                                                          (let ((__obj396001
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%context387564%_))
                    (if (##structure-direct-instance-of?
                         __obj396001
                         'gxc#::proof-context::t)
                        (##unchecked-structure-ref __obj396001 '4 '#f '#f)
                        (##fast-call unchecked-slot-ref __obj396001 'rules))))
                 (_%goal387826%_ (cons 'public-call _%call387821%_))
                 (_%rules387830%_ _%rules387823%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     gxc#__inference-obligations
                                                     _%rules387830%_
                                                     _%goal387826%_))
                                                  '#f))
                                            '#f)))
                                   (if _%$e387839%_
                                       (let ((_%checks387842%_ _%$e387839%_))
                                         (let ((__tmp396172
                                                (lambda (_%goal387844%_
                                                         _%out387845%_)
                                                  (let ()
                                                    (##fast-call
                                                     gxc#observe
                                                     _%goal387844%_
                                                     _%expr387543%_
                                                     _%out387845%_))))
                                               (__tmp396168
                                                (let ((__tmp396171
                                                       (##unchecked-structure-ref
                                                        _%self387552%_
                                                        '1
                                                        '#f
                                                        '#f))
                                                      (__tmp396170
                                                       (let ((__obj396003
                                                              _%context387564%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj396003
                                                              'gxc#::proof-context::t)
                                                             (##unchecked-structure-ref
                                                              __obj396003
                                                              '6
                                                              '#f
                                                              '#f)
                                                             (##fast-call
                                                              unchecked-slot-ref
                                                              __obj396003
                                                              'effects))))
                                                      (__tmp396169
                                                       (lambda (_%$%g387846387848%_)
                                                         (let* ((_%policy387851%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g387846387848%_)
                        (_%name387854%_ _%op387693%_)
                        (_%policy387858%_ _%policy387851%_))
                   (##fast-call
                    gxc#__procedure-has-effect?
                    _%policy387858%_
                    _%name387854%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#invalidate-proof-facts
                                                   __tmp396171
                                                   __tmp396170
                                                   __tmp396169))))
                                           (##fast-call
                                            foldl__0
                                            __tmp396172
                                            __tmp396168
                                            _%checks387842%_)))
                                       (let ((_%$e387957%_
                                              (let ((_%$%indexed387867387900%_
                                                     (let* ((_%h387874%_
                                                             (##unchecked-structure-ref
                                                              (let ((__obj396002
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%context387564%_))
                        (if (##structure-direct-instance-of?
                             __obj396002
                             'gxc#::proof-context::t)
                            (##unchecked-structure-ref __obj396002 '8 '#f '#f)
                            (##fast-call
                             unchecked-slot-ref
                             __obj396002
                             'indexed)))
                      '1
                      '#f
                      '#f))
                    (_%key387877%_ _%op387693%_)
                    (_%key387898%_
                     (let ((_%owner387890%_ _%h387874%_)
                           (_%candidate387892%_ _%key387877%_))
                       _%candidate387892%_)))
               (##fast-call __hash-get _%h387874%_ _%key387898%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if _%$%indexed387867387900%_
                                                    (let* ((_%indexed387903%_
                                                            _%$%indexed387867387900%_)
                                                           (_%$%_387905387907%_
                                                            (##direct-structure-ref
                                                             _%indexed387903%_
                                                             '3
                                                             gxc#indexed-operation::t
                                                             '#f)))
                                                      (if _%$%_387905387907%_
                                                          (let* ((_%_387910%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%_387905387907%_)
                         (_%$%_387912387914%_
                          (##fx= (length _%args387694%_) '3)))
                    (if _%$%_387912387914%_
                        (let* ((_%_387916%_ _%$%_387912387914%_)
                               (_%$%v387917387919%_
                                (let ((__tmp396173 (car _%args387694%_)))
                                  (##fast-call
                                   gxc#proof-operand
                                   __tmp396173))))
                          (if _%$%v387917387919%_
                              (let* ((_%v387921%_ _%$%v387917387919%_)
                                     (_%after387947%_
                                      (let* ((_%expr387924%_ _%expr387543%_)
                                             (_%facts387927%_
                                              (##unchecked-structure-ref
                                               _%self387552%_
                                               '1
                                               '#f
                                               '#f))
                                             (_%context387930%_
                                              _%context387564%_)
                                             (_%context387934%_
                                              _%context387930%_))
                                        (gxc#__opaque-expression-facts
                                         _%expr387924%_
                                         _%facts387927%_
                                         _%context387934%_)))
                                     (_%target387949%_
                                      (let ()
                                        (##fast-call
                                         gxc#proof-alias
                                         _%v387921%_
                                         _%after387947%_)))
                                     (_%family387951%_
                                      (##direct-structure-ref
                                       _%indexed387903%_
                                       '2
                                       gxc#indexed-operation::t
                                       '#f)))
                                (let ((__tmp396176
                                       (cons 'mutable
                                             (cons _%target387949%_ '())))
                                      (__tmp396174
                                       (let ((__tmp396175
                                              (cons (##unchecked-structure-ref
                                                     _%family387951%_
                                                     '2
                                                     '#f
                                                     '#f)
                                                    (cons _%target387949%_
                                                          '()))))
                                         (##fast-call
                                          gxc#observe
                                          __tmp396175
                                          _%expr387543%_
                                          _%after387947%_))))
                                  (##fast-call
                                   gxc#observe
                                   __tmp396176
                                   _%expr387543%_
                                   __tmp396174)))
                              '#f))
                        '#f))
                  '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f))))
                                         (if _%$e387957%_
                                             _%$e387957%_
                                             '#!void))))))
                           '#!void))))
                  (_%__kont394833394834%_ (lambda () '#!void)))
              (let ((_%__match394872394873%_
                     (lambda (_%$%e387573387610%_
                              _%$%hd387574387613%_
                              _%$%tl387575387615%_
                              _%$%e387576387618%_
                              _%$%hd387577387621%_
                              _%$%tl387578387623%_
                              _%$%e387579387626%_
                              _%$%hd387580387629%_
                              _%$%tl387581387631%_
                              _%$%e387582387634%_
                              _%$%hd387583387637%_
                              _%$%tl387584387639%_
                              _%__splice394831394832%_
                              _%$%target387585387642%_
                              _%$%tl387587387644%_)
                       (letrec ((_%$%loop387588387647%_
                                 (lambda (_%$%hd387586387650%_
                                          _%$%arg387592387652%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd387586387650%_))
                                       (let ((_%$%e387589387654%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd387586387650%_))))
                                         (let ((_%$%lp-tl387591387659%_
                                                (##cdr _%$%e387589387654%_))
                                               (_%$%lp-hd387590387657%_
                                                (##car _%$%e387589387654%_)))
                                           (let ((__tmp396177
                                                  (cons _%$%lp-hd387590387657%_
                                                        _%$%arg387592387652%_)))
                                             (declare (not safe))
                                             (_%$%loop387588387647%_
                                              _%$%lp-tl387591387659%_
                                              __tmp396177))))
                                       (let ((_%$%arg387593387662%_
                                              (reverse _%$%arg387592387652%_)))
                                         (_%__kont394829394830%_
                                          _%$%arg387593387662%_
                                          _%$%hd387583387637%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop387588387647%_
                            _%$%target387585387642%_
                            '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx394827394828%_))
                    (let ((_%$%e387573387610%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx394827394828%_))))
                      (let ((_%$%tl387575387615%_ (##cdr _%$%e387573387610%_))
                            (_%$%hd387574387613%_ (##car _%$%e387573387610%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl387575387615%_))
                            (let ((_%$%e387576387618%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl387575387615%_))))
                              (let ((_%$%tl387578387623%_
                                     (##cdr _%$%e387576387618%_))
                                    (_%$%hd387577387621%_
                                     (##car _%$%e387576387618%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd387577387621%_))
                                    (let ((_%$%e387579387626%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd387577387621%_))))
                                      (let ((_%$%tl387581387631%_
                                             (##cdr _%$%e387579387626%_))
                                            (_%$%hd387580387629%_
                                             (##car _%$%e387579387626%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd387580387629%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd387580387629%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl387581387631%_))
                                                    (let ((_%$%e387582387634%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl387581387631%_))))
                                                      (let ((_%$%tl387584387639%_
                                                             (##cdr _%$%e387582387634%_))
                                                            (_%$%hd387583387637%_
                                                             (##car _%$%e387582387634%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl387584387639%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair/null? _%$%tl387578387623%_))
                        (let ((_%__splice394831394832%_
                               (let ()
                                 (##fast-call
                                  gx#syntax-split-splice->vector
                                  _%$%tl387578387623%_
                                  '0))))
                          (let ((_%$%tl387587387644%_
                                 (##vector-ref _%__splice394831394832%_ '1))
                                (_%$%target387585387642%_
                                 (##vector-ref _%__splice394831394832%_ '0)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl387587387644%_))
                                (_%__match394872394873%_
                                 _%$%e387573387610%_
                                 _%$%hd387574387613%_
                                 _%$%tl387575387615%_
                                 _%$%e387576387618%_
                                 _%$%hd387577387621%_
                                 _%$%tl387578387623%_
                                 _%$%e387579387626%_
                                 _%$%hd387580387629%_
                                 _%$%tl387581387631%_
                                 _%$%e387582387634%_
                                 _%$%hd387583387637%_
                                 _%$%tl387584387639%_
                                 _%__splice394831394832%_
                                 _%$%target387585387642%_
                                 _%$%tl387587387644%_)
                                (_%__kont394833394834%_))))
                        (_%__kont394833394834%_))
                    (_%__kont394833394834%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont394833394834%_))
                                                (_%__kont394833394834%_))
                                            (_%__kont394833394834%_))))
                                    (_%__kont394833394834%_))))
                            (_%__kont394833394834%_))))
                    (_%__kont394833394834%_)))))))))
  (define gxc#transfer-proof-call%
    (lambda (_%self387520%_ _%expr387521%_)
      (let ((_%self387530%_ _%self387520%_))
        (gxc#__transfer-proof-call% _%self387530%_ _%expr387521%_))))
  (define gxc#__transfer-proofs
    (lambda (_%expr387471%_ _%facts387472%_ _%context387473%_)
      (let* ((_%context387482%_ _%context387473%_)
             (_%out387494%_
              (gxc#apply-proof-transfer__%
               '#f
               _%facts387472%_
               _%context387482%_
               _%expr387471%_)))
        (if (eq? _%out387494%_ '#!void)
            (if (##structure-instance-of?
                 (let ()
                   (##fast-call
                    gxc#apply-basic-expression-type
                    _%expr387471%_))
                 'gxc#!abort::t)
                '#f
                (let* ((_%expr387499%_ _%expr387471%_)
                       (_%facts387502%_ _%facts387472%_)
                       (_%context387505%_ _%context387482%_)
                       (_%context387509%_ _%context387505%_))
                  (gxc#__opaque-expression-facts
                   _%expr387499%_
                   _%facts387502%_
                   _%context387509%_)))
            _%out387494%_))))
  (define gxc#transfer-proofs
    (lambda (_%expr387448%_ _%facts387449%_ _%context387450%_)
      (let ((_%context387459%_ _%context387450%_))
        (gxc#__transfer-proofs
         _%expr387448%_
         _%facts387449%_
         _%context387459%_))))
  (define gxc#__observe-predicate
    (lambda (_%self387417%_
             _%pred387418%_
             _%name387419%_
             _%source387420%_
             _%facts387421%_)
      (let ((_%self387430%_ _%self387417%_))
        (let ((__tmp396181
               (lambda (_%call387442%_ _%f387443%_)
                 (let ((__tmp396182 (cons 'true _%call387442%_)))
                   (##fast-call
                    gxc#observe
                    __tmp396182
                    _%source387420%_
                    _%f387443%_))))
              (__tmp396178
               (let ((_%$e387445%_
                      (let ((__tmp396180
                             (let ()
                               (##fast-call
                                unchecked-slot-ref
                                _%self387430%_
                                'predicates)))
                            (__tmp396179
                             (cons _%pred387418%_ (cons _%name387419%_ '()))))
                        (declare (not safe))
                        (__tmp396180 __tmp396179))))
                 (if _%$e387445%_ _%$e387445%_ '()))))
          (##fast-call foldl__0 __tmp396181 _%facts387421%_ __tmp396178)))))
  (define gxc#observe-predicate
    (lambda (_%self387392%_
             _%pred387393%_
             _%name387394%_
             _%source387395%_
             _%facts387396%_)
      (let ((_%self387405%_ _%self387392%_))
        (gxc#__observe-predicate
         _%self387405%_
         _%pred387393%_
         _%name387394%_
         _%source387395%_
         _%facts387396%_))))
  (define gxc#__observe-call-result
    (lambda (_%self387112%_ _%name387113%_ _%rhs387114%_ _%facts387115%_)
      (let* ((_%self387124%_ _%self387112%_)
             (_%__stx394875394876%_ _%rhs387114%_)
             (_%$%g387137387166%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx394875394876%_)))))
        (let ((_%__kont394877394878%_
               (lambda (_%$%g387139387232%_ _%$%g387140387233%_)
                 (let ((_%$e387294%_
                        (if (pair? (let ((__tmp396183
                                          (lambda (_%$%g387254387257%_
                                                   _%$%g387255387259%_)
                                            (cons _%$%g387254387257%_
                                                  _%$%g387255387259%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp396183
                                      '()
                                      _%$%g387139387232%_)))
                            (let* ((_%h387268%_
                                    (##unchecked-structure-ref
                                     (let ()
                                       (##fast-call
                                        unchecked-slot-ref
                                        _%self387124%_
                                        'indexed))
                                     '3
                                     '#f
                                     '#f))
                                   (_%key387271%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-operator
                                       _%$%g387140387233%_)))
                                   (_%key387292%_
                                    (let ((_%owner387284%_ _%h387268%_)
                                          (_%candidate387286%_ _%key387271%_))
                                      _%candidate387286%_)))
                              (##fast-call
                               __hash-get
                               _%h387268%_
                               _%key387292%_))
                            '#f)))
                   (if _%$e387294%_
                       (let* ((_%kind387297%_ _%$e387294%_)
                              (_%out387299%_
                               (let ((__tmp396186
                                      (cons _%kind387297%_
                                            (cons _%name387113%_ '())))
                                     (__tmp396184
                                      (let ((__tmp396185
                                             (cons 'mutable
                                                   (cons _%name387113%_ '()))))
                                        (##fast-call
                                         gxc#observe
                                         __tmp396185
                                         _%rhs387114%_
                                         _%facts387115%_))))
                                 (##fast-call
                                  gxc#observe
                                  __tmp396186
                                  _%rhs387114%_
                                  __tmp396184)))
                              (_%$e387308%_
                               (let ((__tmp396187
                                      (car (let ((__tmp396188
                                                  (lambda (_%$%g387300387303%_
                                                           _%$%g387301387305%_)
                                                    (cons _%$%g387300387303%_
                                                          _%$%g387301387305%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp396188
                                              '()
                                              _%$%g387139387232%_)))))
                                 (##fast-call gxc#proof-operand __tmp396187))))
                         (if _%$e387308%_
                             (let* ((_%n387311%_ _%$e387308%_)
                                    (__tmp396189
                                     (cons 'extent
                                           (cons _%name387113%_
                                                 (cons (let ()
                                                         (##fast-call
                                                          gxc#proof-alias
                                                          _%n387311%_
                                                          _%facts387115%_))
                                                       '())))))
                               (##fast-call
                                gxc#observe
                                __tmp396189
                                _%rhs387114%_
                                _%out387299%_))
                             _%out387299%_))
                       (let ((_%$e387346%_
                              (let* ((_%h387320%_
                                      (##unchecked-structure-ref
                                       (let ()
                                         (##fast-call
                                          unchecked-slot-ref
                                          _%self387124%_
                                          'indexed))
                                       '9
                                       '#f
                                       '#f))
                                     (_%key387323%_
                                      (let ()
                                        (##fast-call
                                         gxc#proof-operator
                                         _%$%g387140387233%_)))
                                     (_%key387344%_
                                      (let ((_%owner387336%_ _%h387320%_)
                                            (_%candidate387338%_
                                             _%key387323%_))
                                        _%candidate387338%_)))
                                (##fast-call
                                 __hash-get
                                 _%h387320%_
                                 _%key387344%_))))
                         (if _%$e387346%_
                             (let ((_%relation387350%_ _%$e387346%_))
                               (let _%loop387353%_ ((_%args387355%_
                                                     (let ((__tmp396199
                                                            (lambda (_%$%g387380387383%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g387381387385%_)
                      (cons _%$%g387380387383%_ _%$%g387381387385%_))))
               (##fast-call foldr__0 __tmp396199 '() _%$%g387139387232%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%pos387356%_ '0)
                                                    (_%terms387357%_ '())
                                                    (_%facts387358%_
                                                     _%facts387115%_))
                                 (if (null? _%args387355%_)
                                     (let ((__tmp396190
                                            (cons _%relation387350%_
                                                  (cons _%name387113%_
                                                        (reverse _%terms387357%_)))))
                                       (##fast-call
                                        gxc#observe
                                        __tmp396190
                                        _%rhs387114%_
                                        _%facts387358%_))
                                     (let* ((_%arg387360%_
                                             (car _%args387355%_))
                                            (_%term387370%_
                                             (let ((_%$e387362%_
                                                    (let ()
                                                      (##fast-call
                                                       gxc#proof-operand
                                                       _%arg387360%_))))
                                               (if _%$e387362%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#proof-alias
                                                      _%$e387362%_
                                                      _%facts387358%_))
                                                   (cons 'argument
                                                         (cons _%name387113%_
                                                               (cons _%pos387356%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%preds387372%_
                                             (let ((__tmp396191
                                                    (let ()
                                                      (##fast-call
                                                       unchecked-slot-ref
                                                       _%self387124%_
                                                       'nominal-predicates))))
                                               (declare (not safe))
                                               (__tmp396191 _%arg387360%_))))
                                       (let ((__tmp396198 (cdr _%args387355%_))
                                             (__tmp396197 (+ _%pos387356%_ '1))
                                             (__tmp396196
                                              (cons _%term387370%_
                                                    _%terms387357%_))
                                             (__tmp396192
                                              (let ((__tmp396194
                                                     (lambda (_%p387375%_
                                                              _%out387376%_)
                                                       (let ((__tmp396195
                                                              (cons 'true
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%p387375%_ (cons _%term387370%_ '())))))
                 (##fast-call
                  gxc#observe
                  __tmp396195
                  _%arg387360%_
                  _%out387376%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp396193
                                                     (let ((_%$e387378%_
                                                            _%preds387372%_))
                                                       (if _%$e387378%_
                                                           _%$e387378%_
                                                           '()))))
                                                (##fast-call
                                                 foldl__0
                                                 __tmp396194
                                                 _%facts387358%_
                                                 __tmp396193))))
                                         (declare (not safe))
                                         (_%loop387353%_
                                          __tmp396198
                                          __tmp396197
                                          __tmp396196
                                          __tmp396192))))))
                             _%facts387115%_))))))
              (_%__kont394881394882%_ (lambda () _%facts387115%_)))
          (let ((_%__match394924394925%_
                 (lambda (_%$%e387141387178%_
                          _%$%hd387142387181%_
                          _%$%tl387143387183%_
                          _%$%e387144387186%_
                          _%$%hd387145387189%_
                          _%$%tl387146387191%_
                          _%$%e387147387194%_
                          _%$%hd387148387197%_
                          _%$%tl387149387199%_
                          _%$%e387150387202%_
                          _%$%hd387151387205%_
                          _%$%tl387152387207%_
                          _%__splice394879394880%_
                          _%$%target387153387210%_
                          _%$%tl387155387212%_)
                   (letrec ((_%$%loop387156387215%_
                             (lambda (_%$%hd387154387218%_
                                      _%$%arg387160387220%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd387154387218%_))
                                   (let ((_%$%e387157387222%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd387154387218%_))))
                                     (let ((_%$%lp-tl387159387227%_
                                            (##cdr _%$%e387157387222%_))
                                           (_%$%lp-hd387158387225%_
                                            (##car _%$%e387157387222%_)))
                                       (let ((__tmp396200
                                              (cons _%$%lp-hd387158387225%_
                                                    _%$%arg387160387220%_)))
                                         (declare (not safe))
                                         (_%$%loop387156387215%_
                                          _%$%lp-tl387159387227%_
                                          __tmp396200))))
                                   (let ((_%$%arg387161387230%_
                                          (reverse _%$%arg387160387220%_)))
                                     (_%__kont394877394878%_
                                      _%$%arg387161387230%_
                                      _%$%hd387151387205%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop387156387215%_
                        _%$%target387153387210%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx394875394876%_))
                (let ((_%$%e387141387178%_
                       (let () (##fast-call gx#stx-e _%__stx394875394876%_))))
                  (let ((_%$%tl387143387183%_ (##cdr _%$%e387141387178%_))
                        (_%$%hd387142387181%_ (##car _%$%e387141387178%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd387142387181%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd387142387181%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl387143387183%_))
                                (let ((_%$%e387144387186%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl387143387183%_))))
                                  (let ((_%$%tl387146387191%_
                                         (##cdr _%$%e387144387186%_))
                                        (_%$%hd387145387189%_
                                         (##car _%$%e387144387186%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd387145387189%_))
                                        (let ((_%$%e387147387194%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd387145387189%_))))
                                          (let ((_%$%tl387149387199%_
                                                 (##cdr _%$%e387147387194%_))
                                                (_%$%hd387148387197%_
                                                 (##car _%$%e387147387194%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd387148387197%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#ref
                                                       _%$%hd387148387197%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl387149387199%_))
                                                        (let ((_%$%e387150387202%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl387149387199%_))))
                  (let ((_%$%tl387152387207%_ (##cdr _%$%e387150387202%_))
                        (_%$%hd387151387205%_ (##car _%$%e387150387202%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl387152387207%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl387146387191%_))
                            (let ((_%__splice394879394880%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%tl387146387191%_
                                      '0))))
                              (let ((_%$%tl387155387212%_
                                     (##vector-ref
                                      _%__splice394879394880%_
                                      '1))
                                    (_%$%target387153387210%_
                                     (##vector-ref
                                      _%__splice394879394880%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl387155387212%_))
                                    (_%__match394924394925%_
                                     _%$%e387141387178%_
                                     _%$%hd387142387181%_
                                     _%$%tl387143387183%_
                                     _%$%e387144387186%_
                                     _%$%hd387145387189%_
                                     _%$%tl387146387191%_
                                     _%$%e387147387194%_
                                     _%$%hd387148387197%_
                                     _%$%tl387149387199%_
                                     _%$%e387150387202%_
                                     _%$%hd387151387205%_
                                     _%$%tl387152387207%_
                                     _%__splice394879394880%_
                                     _%$%target387153387210%_
                                     _%$%tl387155387212%_)
                                    (_%__kont394881394882%_))))
                            (_%__kont394881394882%_))
                        (_%__kont394881394882%_))))
                (_%__kont394881394882%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont394881394882%_))
                                                (_%__kont394881394882%_))))
                                        (_%__kont394881394882%_))))
                                (_%__kont394881394882%_))
                            (_%__kont394881394882%_))
                        (_%__kont394881394882%_))))
                (_%__kont394881394882%_)))))))
  (define gxc#observe-call-result
    (lambda (_%self387088%_ _%name387089%_ _%rhs387090%_ _%facts387091%_)
      (let ((_%self387100%_ _%self387088%_))
        (gxc#__observe-call-result
         _%self387100%_
         _%name387089%_
         _%rhs387090%_
         _%facts387091%_))))
  (define gxc#::template-shape::t
    (let ((__tmp396202 (list gxc#::false::t))
          (__tmp396201 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::template-shape::t
       '::template-shape
       __tmp396202
       '(facts)
       __tmp396201
       '#f)))
  (define gxc#::template-shape?
    (let () (##fast-call __make-class-predicate gxc#::template-shape::t)))
  (define gxc#make-::template-shape
    (lambda _%$args387085%_
      (##apply make-instance gxc#::template-shape::t _%$args387085%_)))
  (define gxc#::template-shape-facts
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::template-shape::t 'facts)))
  (define gxc#::template-shape-facts-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::template-shape::t 'facts)))
  (define gxc#&::template-shape-facts
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::template-shape::t
       'facts)))
  (define gxc#&::template-shape-facts-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::template-shape::t
       'facts)))
  (define gxc#::template-shape-bind-methods!
    (let ((__tmp396203
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::template-shape::t
                '%#ref
                gxc#template-shape-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::template-shape::t
                '%#begin-annotation
                gxc#template-shape-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::template-shape::t
                '%#call
                gxc#template-shape-call%))
             (let () (##fast-call __seal-class! gxc#::template-shape::t)))))
      (##fast-call make-atomic-promise __tmp396203)))
  (define gxc#apply-template-shape__%
    (lambda (_%@@keywords387057%_ _%$%facts387054387058%_ _%stx387059%_)
      (let ((_%facts387062%_
             (if (eq? _%$%facts387054387058%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'facts:))
                 _%$%facts387054387058%_)))
        (force gxc#::template-shape-bind-methods!)
        (let* ((_%self387064%_
                (let ((__obj396005 (##structure gxc#::template-shape::t '#f)))
                  (##unchecked-structure-set!
                   __obj396005
                   _%facts387062%_
                   '1
                   '#f
                   '#f)
                  __obj396005))
               (__tmp396204
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self387064%_
                     _%stx387059%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp396204
           gxc#current-compile-method
           _%self387064%_)))))
  (define gxc#apply-template-shape__@
    (letrec ((_g396206_
              (lambda (_g396207_
                       #!optional
                       (_g396209_ '#!missing-argument)
                       #!rest
                       _g396208_)
                (if (##vector? _g396207_)
                    (let _g396210_ ((_g396212_ _g396209_) (_g396213_ #f))
                      (cond ((##not (##pair? _g396212_))
                             (##apply gxc#apply-template-shape__%
                                      #f
                                      absent-value
                                      _g396209_))
                            ((##keyword? (##car _g396212_))
                             (let _g396211_ ((_g396212_ _g396212_)
                                             (_g396205_ absent-value))
                               (if (##pair? _g396212_)
                                   (let ((_g396214_ (##car _g396212_))
                                         (_g396215_ (##cdr _g396212_)))
                                     (cond ((##not (##pair? _g396215_))
                                            (##apply keyword-dispatch
                                                     _g396207_
                                                     _g396206_
                                                     _g396209_))
                                           ((and (##eq? _g396214_ 'facts:)
                                                 (##eq? _g396205_
                                                        absent-value))
                                            (_g396211_
                                             (##cdr _g396215_)
                                             (##car _g396215_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g396207_
                                                     _g396206_
                                                     _g396209_))))
                                   (if _g396213_
                                       (begin
                                         (##set-cdr! _g396213_ '())
                                         (##apply gxc#apply-template-shape__%
                                                  #f
                                                  _g396205_
                                                  _g396209_))
                                       (gxc#apply-template-shape__%
                                        #f
                                        _g396205_)))))
                            ((or (##eq? (##car _g396212_) '#!key)
                                 (##eq? (##car _g396212_) '#!rest))
                             (##apply keyword-dispatch
                                      _g396207_
                                      _g396206_
                                      _g396209_))
                            (else (_g396210_ (##cdr _g396212_) _g396212_))))
                    (##apply gxc#apply-template-shape__%
                             _g396207_
                             (symbolic-table-ref
                              _g396207_
                              'facts:
                              absent-value)
                             (if (##eq? _g396209_ '#!missing-argument)
                                 _g396208_
                                 (##cons _g396209_ _g396208_)))))))
      _g396206_))
  (define gxc#apply-template-shape
    (lambda _%$%args387055387081%_
      (gxc#apply-template-shape__@ '#(facts:) _%$%args387055387081%_)))
  (define gxc#__template-shape-ref%
    (lambda (_%self386929%_ _%stx386930%_)
      (let* ((_%self386939%_ _%self386929%_)
             (_%$%g386951386964%_
              (lambda (_%$%g386952386961%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g386952386961%_))))
             (_%$%g386950387050%_
              (lambda (_%$%g386952386967%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g386952386967%_))
                    (let ((_%$%e386954386969%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g386952386967%_))))
                      (let ((_%$%hd386955386972%_ (##car _%$%e386954386969%_))
                            (_%$%tl386956386974%_ (##cdr _%$%e386954386969%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl386956386974%_))
                            (let ((_%$%e386957386977%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl386956386974%_))))
                              (let ((_%$%hd386958386980%_
                                     (##car _%$%e386957386977%_))
                                    (_%$%tl386959386982%_
                                     (##cdr _%$%e386957386977%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl386959386982%_))
                                    (let ((_%$%name386996386998%_
                                           (let ()
                                             (##fast-call
                                              gxc#proof-reference
                                              _%$%hd386958386980%_))))
                                      (if _%$%name386996386998%_
                                          (let* ((_%name387000%_
                                                  _%$%name386996386998%_)
                                                 (_%$%source387001387003%_
                                                  (let ((__tmp396216
                                                         (##unchecked-structure-ref
                                                          _%self386939%_
                                                          '1
                                                          '#f
                                                          '#f)))
                                                    (##fast-call
                                                     gxc#proof-alias
                                                     _%name387000%_
                                                     __tmp396216))))
                                            (if _%$%source387001387003%_
                                                (let ((_%source387005%_
                                                       _%$%source387001387003%_))
                                                  (let ((__tmp396218
                                                         (lambda (_%p387008%_)
                                                           (let* ((_%$%g387009387019%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##direct-structure-ref
                            _%p387008%_
                            '1
                            gxc#inference-proof::t
                            '#f))
                          (_%$%else387011387027%_ (lambda () '#f))
                          (_%$%K387013387033%_
                           (lambda (_%shape387030%_ _%id387031%_)
                             (if (eq? _%id387031%_ _%source387005%_)
                                 _%shape387030%_
                                 '#f))))
                     (if (pair? _%$%g387009387019%_)
                         (let ((_%$%hd387014387036%_
                                (##car _%$%g387009387019%_))
                               (_%$%tl387015387038%_
                                (##cdr _%$%g387009387019%_)))
                           (if (##eq? _%$%hd387014387036%_ 'template-shape)
                               (if (pair? _%$%tl387015387038%_)
                                   (let ((_%$%hd387016387041%_
                                          (##car _%$%tl387015387038%_))
                                         (_%$%tl387017387043%_
                                          (##cdr _%$%tl387015387038%_)))
                                     (let* ((_%id387046%_ _%$%hd387016387041%_)
                                            (_%shape387048%_
                                             _%$%tl387017387043%_))
                                       (declare (not safe))
                                       (_%$%K387013387033%_
                                        _%shape387048%_
                                        _%id387046%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else387011387027%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else387011387027%_))))
                         (let ()
                           (declare (not safe))
                           (_%$%else387011387027%_))))))
                (__tmp396217
                 (##unchecked-structure-ref _%self386939%_ '1 '#f '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     ormap__0
                                                     __tmp396218
                                                     __tmp396217)))
                                                '#f))
                                          '#f))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g386951386964%_
                                       _%$%g386952386967%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g386951386964%_ _%$%g386952386967%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g386951386964%_ _%$%g386952386967%_))))))
        (declare (not safe))
        (_%$%g386950387050%_ _%stx386930%_))))
  (define gxc#template-shape-ref%
    (lambda (_%self386907%_ _%stx386908%_)
      (let ((_%self386917%_ _%self386907%_))
        (gxc#__template-shape-ref% _%self386917%_ _%stx386908%_))))
  (define gxc#__template-shape-annotation%
    (lambda (_%self386691%_ _%stx386692%_)
      (let* ((_%self386701%_ _%self386691%_)
             (_%__stx394927394928%_ _%stx386692%_)
             (_%$%g386714386758%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx394927394928%_)))))
        (let ((_%__kont394929394930%_
               (lambda (_%$%g386716386870%_
                        _%$%g386717386871%_
                        _%$%g386718386872%_
                        _%$%g386719386873%_)
                 (let ((_%$%name386898386900%_
                        (let ()
                          (##fast-call
                           gxc#proof-reference
                           _%$%g386719386873%_))))
                   (if _%$%name386898386900%_
                       (let ((_%name386902%_ _%$%name386898386900%_))
                         (cons (let ((__tmp396219
                                      (##unchecked-structure-ref
                                       _%self386701%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#proof-alias
                                  _%name386902%_
                                  __tmp396219))
                               (cons (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g386718386872%_))
                                     (cons (let ((__tmp396220
                                                  (cons (let ()
                                                          (##fast-call
                                                           gx#datum->syntax__0
                                                           '#f
                                                           '@type))
                                                        (cons _%$%g386716386870%_
                                                              '()))))
                                             (##fast-call
                                              gxc#basic-expression-type-annotation-typedecl
                                              _%stx386692%_
                                              __tmp396220))
                                           '()))))
                       '#f))))
              (_%__kont394931394932%_
               (lambda (_%$%g386744386787%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self386701%_
                    _%$%g386744386787%_)))))
          (let ((_%__match395000395001%_
                 (lambda (_%$%e386745386763%_
                          _%$%hd386746386766%_
                          _%$%tl386747386768%_
                          _%$%e386748386771%_
                          _%$%hd386749386774%_
                          _%$%tl386750386776%_)
                   (if (let () (##fast-call gx#stx-pair? _%$%tl386750386776%_))
                       (let ((_%$%e386751386779%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl386750386776%_))))
                         (let ((_%$%tl386753386784%_
                                (##cdr _%$%e386751386779%_))
                               (_%$%hd386752386782%_
                                (##car _%$%e386751386779%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl386753386784%_))
                               (_%__kont394931394932%_ _%$%hd386752386782%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g386714386758%_)))))
                       (let () (declare (not safe)) (_%$%g386714386758%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx394927394928%_))
                (let ((_%$%e386720386806%_
                       (let () (##fast-call gx#stx-e _%__stx394927394928%_))))
                  (let ((_%$%tl386722386811%_ (##cdr _%$%e386720386806%_))
                        (_%$%hd386721386809%_ (##car _%$%e386720386806%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl386722386811%_))
                        (let ((_%$%e386723386814%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl386722386811%_))))
                          (let ((_%$%tl386725386819%_
                                 (##cdr _%$%e386723386814%_))
                                (_%$%hd386724386817%_
                                 (##car _%$%e386723386814%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd386724386817%_))
                                (let ((_%$%e386726386822%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd386724386817%_))))
                                  (let ((_%$%tl386728386827%_
                                         (##cdr _%$%e386726386822%_))
                                        (_%$%hd386727386825%_
                                         (##car _%$%e386726386822%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd386727386825%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@template-result
                                               _%$%hd386727386825%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl386728386827%_))
                                                (let ((_%$%e386729386830%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl386728386827%_))))
                                                  (let ((_%$%tl386731386835%_
                                                         (##cdr _%$%e386729386830%_))
                                                        (_%$%hd386730386833%_
                                                         (##car _%$%e386729386830%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl386731386835%_))
                                                        (let ((_%$%e386732386838%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl386731386835%_))))
                  (let ((_%$%tl386734386843%_ (##cdr _%$%e386732386838%_))
                        (_%$%hd386733386841%_ (##car _%$%e386732386838%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl386734386843%_))
                        (let ((_%$%e386735386846%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl386734386843%_))))
                          (let ((_%$%tl386737386851%_
                                 (##cdr _%$%e386735386846%_))
                                (_%$%hd386736386849%_
                                 (##car _%$%e386735386846%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl386737386851%_))
                                (let ((_%$%e386738386854%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl386737386851%_))))
                                  (let ((_%$%tl386740386859%_
                                         (##cdr _%$%e386738386854%_))
                                        (_%$%hd386739386857%_
                                         (##car _%$%e386738386854%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl386740386859%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl386725386819%_))
                                            (let ((_%$%e386741386862%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl386725386819%_))))
                                              (let ((_%$%tl386743386867%_
                                                     (##cdr _%$%e386741386862%_))
                                                    (_%$%hd386742386865%_
                                                     (##car _%$%e386741386862%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl386743386867%_))
                                                    (_%__kont394929394930%_
                                                     _%$%hd386739386857%_
                                                     _%$%hd386736386849%_
                                                     _%$%hd386733386841%_
                                                     _%$%hd386730386833%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g386714386758%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g386714386758%_)))
                                        (_%__match395000395001%_
                                         _%$%e386720386806%_
                                         _%$%hd386721386809%_
                                         _%$%tl386722386811%_
                                         _%$%e386723386814%_
                                         _%$%hd386724386817%_
                                         _%$%tl386725386819%_))))
                                (_%__match395000395001%_
                                 _%$%e386720386806%_
                                 _%$%hd386721386809%_
                                 _%$%tl386722386811%_
                                 _%$%e386723386814%_
                                 _%$%hd386724386817%_
                                 _%$%tl386725386819%_))))
                        (_%__match395000395001%_
                         _%$%e386720386806%_
                         _%$%hd386721386809%_
                         _%$%tl386722386811%_
                         _%$%e386723386814%_
                         _%$%hd386724386817%_
                         _%$%tl386725386819%_))))
                (_%__match395000395001%_
                 _%$%e386720386806%_
                 _%$%hd386721386809%_
                 _%$%tl386722386811%_
                 _%$%e386723386814%_
                 _%$%hd386724386817%_
                 _%$%tl386725386819%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match395000395001%_
                                                 _%$%e386720386806%_
                                                 _%$%hd386721386809%_
                                                 _%$%tl386722386811%_
                                                 _%$%e386723386814%_
                                                 _%$%hd386724386817%_
                                                 _%$%tl386725386819%_))
                                            (_%__match395000395001%_
                                             _%$%e386720386806%_
                                             _%$%hd386721386809%_
                                             _%$%tl386722386811%_
                                             _%$%e386723386814%_
                                             _%$%hd386724386817%_
                                             _%$%tl386725386819%_))
                                        (_%__match395000395001%_
                                         _%$%e386720386806%_
                                         _%$%hd386721386809%_
                                         _%$%tl386722386811%_
                                         _%$%e386723386814%_
                                         _%$%hd386724386817%_
                                         _%$%tl386725386819%_))))
                                (_%__match395000395001%_
                                 _%$%e386720386806%_
                                 _%$%hd386721386809%_
                                 _%$%tl386722386811%_
                                 _%$%e386723386814%_
                                 _%$%hd386724386817%_
                                 _%$%tl386725386819%_))))
                        (let () (declare (not safe)) (_%$%g386714386758%_)))))
                (let () (declare (not safe)) (_%$%g386714386758%_))))))))
  (define gxc#template-shape-annotation%
    (lambda (_%self386669%_ _%stx386670%_)
      (let ((_%self386679%_ _%self386669%_))
        (gxc#__template-shape-annotation% _%self386679%_ _%stx386670%_))))
  (define gxc#template-shape-call%
    (lambda (_%self386429%_ _%stx386430%_)
      (let* ((_%__stx395037395038%_ _%stx386430%_)
             (_%$%g386433386453%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx395037395038%_)))))
        (let ((_%__kont395039395040%_
               (lambda (_%$%g386435386497%_ _%$%g386436386498%_)
                 (let* ((_%name386516%_
                         (let ()
                           (##fast-call
                            gxc#proof-operator
                            _%$%g386436386498%_)))
                        (_%projection386518%_
                         (let ()
                           (##fast-call
                            gxc#product-declaration
                            'product-projection
                            _%name386516%_))))
                   (if (or _%projection386518%_
                           (let ()
                             (##fast-call
                              gxc#product-declaration
                              'product-builder
                              _%name386516%_)))
                       (let* ((_%args386524%_ _%$%g386435386497%_)
                              (_%shapes386530%_
                               (map (lambda (_%$%g386525386527%_)
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__1
                                         _%self386429%_
                                         _%$%g386525386527%_)))
                                    _%args386524%_))
                              (_%source386532%_
                               (let ()
                                 (##fast-call
                                  find
                                  identity
                                  _%shapes386530%_))))
                         (letrec ((_%same-source?386535%_
                                   (lambda (_%shape386661%_)
                                     (let ((_%$e386663%_
                                            (not _%shape386661%_)))
                                       (if _%$e386663%_
                                           _%$e386663%_
                                           (if (eq? (car _%shape386661%_)
                                                    (car _%source386532%_))
                                               (eq? (cadr _%shape386661%_)
                                                    (cadr _%source386532%_))
                                               '#f))))))
                           (if _%source386532%_
                               (if (let ()
                                     (##fast-call
                                      andmap__0
                                      _%same-source?386535%_
                                      _%shapes386530%_))
                                   (let ((_%types386586%_
                                          (map (lambda (_%arg386537%_
                                                        _%shape386538%_)
                                                 (cons _%arg386537%_
                                                       (if _%shape386538%_
                                                           (caddr _%shape386538%_)
                                                           (let* ((_%__stx395011395012%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%arg386537%_)
                          (_%$%g386541386553%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx395011395012%_)))))
                     (let ((_%__kont395013395014%_
                            (lambda ()
                              (let ()
                                (##fast-call
                                 gxc#apply-basic-expression-type
                                 _%arg386537%_))))
                           (_%__kont395015395016%_ (lambda () '#f)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx395011395012%_))
                           (let ((_%$%e386543386565%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx395011395012%_))))
                             (let ((_%$%tl386545386570%_
                                    (##cdr _%$%e386543386565%_))
                                   (_%$%hd386544386568%_
                                    (##car _%$%e386543386565%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#identifier?
                                      _%$%hd386544386568%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-eq?
                                          '%#quote
                                          _%$%hd386544386568%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl386545386570%_))
                                           (let ((_%$%e386546386573%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl386545386570%_))))
                                             (let ((_%$%tl386548386578%_
                                                    (##cdr _%$%e386546386573%_))
                                                   (_%$%hd386547386576%_
                                                    (##car _%$%e386546386573%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl386548386578%_))
                                                   (_%__kont395013395014%_)
                                                   (_%__kont395015395016%_))))
                                           (_%__kont395015395016%_))
                                       (_%__kont395015395016%_))
                                   (_%__kont395015395016%_))))
                           (_%__kont395015395016%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%args386524%_
                                               _%shapes386530%_)))
                                     (letrec ((_%operand386588%_
                                               (lambda (_%arg386659%_)
                                                 (let ()
                                                   (##fast-call
                                                    agetq__0
                                                    _%arg386659%_
                                                    _%types386586%_)))))
                                       (let ((_%$%type386589386655%_
                                              (let ((_%$e386591%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#fresh-product-type__%
                                                        _%$%g386436386498%_
                                                        _%args386524%_
                                                        _%operand386588%_))))
                                                (if _%$e386591%_
                                                    _%$e386591%_
                                                    (let ((_%$%_386593386595%_
                                                           _%projection386518%_))
                                                      (if _%$%_386593386595%_
                                                          (let* ((_%_386597%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%_386593386595%_)
                         (_%$%_386598386600%_
                          (##fx= (length _%args386524%_) '1)))
                    (if _%$%_386598386600%_
                        (let* ((_%_386602%_ _%$%_386598386600%_)
                               (_%$%from386603386605%_
                                (let ((__tmp396221 (car _%args386524%_)))
                                  (declare (not safe))
                                  (_%operand386588%_ __tmp396221))))
                          (if _%$%from386603386605%_
                              (let* ((_%from386607%_ _%$%from386603386605%_)
                                     (_%$%product386608386613%_
                                      (let ((_%$e386610%_
                                             (let ()
                                               (##fast-call
                                                gxc#nonempty-spine-type
                                                _%stx386430%_
                                                _%from386607%_))))
                                        (if _%$e386610%_
                                            _%$e386610%_
                                            _%from386607%_))))
                                (if _%$%product386608386613%_
                                    (let* ((_%product386615%_
                                            _%$%product386608386613%_)
                                           (_%$%_386616386618%_
                                            (##structure-instance-of?
                                             _%product386615%_
                                             'gxc#!application::t)))
                                      (if _%$%_386616386618%_
                                          (let* ((_%_386641%_
                                                  _%$%_386616386618%_)
                                                 (_%$%builder386643386645%_
                                                  (let ((__tmp396222
                                                         (car _%projection386518%_)))
                                                    (##fast-call
                                                     gxc#product-declaration
                                                     'product-builder
                                                     __tmp396222))))
                                            (if _%$%builder386643386645%_
                                                (let* ((_%builder386647%_
                                                        _%$%builder386643386645%_)
                                                       (_%$%_386648386650%_
                                                        (eq? (car _%builder386647%_)
                                                             (##structure-ref
                                                              _%product386615%_
                                                              '2
                                                              gxc#!application::t
                                                              '#f))))
                                                  (if _%$%_386648386650%_
                                                      (let ((_%_386652%_
                                                             _%$%_386648386650%_))
                                                        (list-ref
                                                         (##structure-ref
                                                          _%product386615%_
                                                          '4
                                                          gxc#!application::t
                                                          '#f)
                                                         (caddr _%projection386518%_)))
                                                      '#f))
                                                '#f))
                                          '#f))
                                    '#f))
                              '#f))
                        '#f))
                  '#f))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (if _%$%type386589386655%_
                                             (let ((_%type386657%_
                                                    _%$%type386589386655%_))
                                               (cons (car _%source386532%_)
                                                     (cons (cadr _%source386532%_)
                                                           (cons _%type386657%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '#f))))
                                   '#f)
                               '#f)))
                       '#f))))
              (_%__kont395041395042%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx395037395038%_))
              (let ((_%$%e386437386465%_
                     (let () (##fast-call gx#stx-e _%__stx395037395038%_))))
                (let ((_%$%tl386439386470%_ (##cdr _%$%e386437386465%_))
                      (_%$%hd386438386468%_ (##car _%$%e386437386465%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl386439386470%_))
                      (let ((_%$%e386440386473%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl386439386470%_))))
                        (let ((_%$%tl386442386478%_
                               (##cdr _%$%e386440386473%_))
                              (_%$%hd386441386476%_
                               (##car _%$%e386440386473%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd386441386476%_))
                              (let ((_%$%e386443386481%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd386441386476%_))))
                                (let ((_%$%tl386445386486%_
                                       (##cdr _%$%e386443386481%_))
                                      (_%$%hd386444386484%_
                                       (##car _%$%e386443386481%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd386444386484%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd386444386484%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl386445386486%_))
                                              (let ((_%$%e386446386489%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl386445386486%_))))
                                                (let ((_%$%tl386448386494%_
                                                       (##cdr _%$%e386446386489%_))
                                                      (_%$%hd386447386492%_
                                                       (##car _%$%e386446386489%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl386448386494%_))
                                                      (_%__kont395039395040%_
                                                       _%$%tl386442386478%_
                                                       _%$%hd386447386492%_)
                                                      (_%__kont395041395042%_))))
                                              (_%__kont395041395042%_))
                                          (_%__kont395041395042%_))
                                      (_%__kont395041395042%_))))
                              (_%__kont395041395042%_))))
                      (_%__kont395041395042%_))))
              (_%__kont395041395042%_))))))
  (define gxc#structural-value-matches?
    (lambda (_%expr386389%_ _%actual386390%_ _%target386391%_)
      (if (eq? (##structure-ref _%target386391%_ '1 gxc#!type::t '#f) 't)
          '#t
          (if (let ()
                (##fast-call
                 gxc#!invariant-argument=?
                 _%actual386390%_
                 _%target386391%_))
              '#t
              (if (##structure-instance-of? _%actual386390%_ 'gxc#!union::t)
                  (let ((__tmp396224
                         (lambda (_%$%g386395386397%_)
                           (gxc#structural-value-matches?
                            _%expr386389%_
                            _%$%g386395386397%_
                            _%target386391%_)))
                        (__tmp396223
                         (##unchecked-structure-ref
                          _%actual386390%_
                          '2
                          '#f
                          '#f)))
                    (##fast-call andmap__0 __tmp396224 __tmp396223))
                  (if (##structure-instance-of?
                       _%target386391%_
                       'gxc#!nullable::t)
                      (let ((_%$e386401%_
                             (if (##structure-instance-of?
                                  _%actual386390%_
                                  'gxc#!class::t)
                                 (eq? (##unchecked-structure-ref
                                       _%actual386390%_
                                       '1
                                       '#f
                                       '#f)
                                      'false)
                                 '#f)))
                        (if _%$e386401%_
                            _%$e386401%_
                            (gxc#structural-value-matches?
                             _%expr386389%_
                             _%actual386390%_
                             (##unchecked-structure-ref
                              _%target386391%_
                              '2
                              '#f
                              '#f))))
                      (if (##structure-instance-of?
                           _%target386391%_
                           'gxc#!application::t)
                          (let* ((_%family386405%_
                                  (##unchecked-structure-ref
                                   _%target386391%_
                                   '2
                                   '#f
                                   '#f))
                                 (_%$e386407%_
                                  (let ()
                                    (##fast-call
                                     gxc#!application-view
                                     _%actual386390%_
                                     _%family386405%_))))
                            (if _%$e386407%_
                                (let ((_%view386410%_ _%$e386407%_))
                                  (let ((__tmp396227
                                         (lambda (_%$%g386411386414%_
                                                  _%$%g386412386416%_)
                                           (gxc#structural-value-matches?
                                            _%expr386389%_
                                            _%$%g386411386414%_
                                            _%$%g386412386416%_)))
                                        (__tmp396226
                                         (##unchecked-structure-ref
                                          _%view386410%_
                                          '4
                                          '#f
                                          '#f))
                                        (__tmp396225
                                         (##unchecked-structure-ref
                                          _%target386391%_
                                          '4
                                          '#f
                                          '#f)))
                                    (##fast-call
                                     andmap__1
                                     __tmp396227
                                     __tmp396226
                                     __tmp396225)))
                                (let ((_%$e386419%_
                                       (let ()
                                         (##fast-call
                                          gxc#structural-rule
                                          _%family386405%_
                                          'spine-shape))))
                                  (if _%$e386419%_
                                      (let* ((_%shape386422%_ _%$e386419%_)
                                             (_%$e386424%_
                                              (if (##structure-instance-of?
                                                   _%actual386390%_
                                                   'gxc#!class::t)
                                                  (let ((__tmp396228
                                                         (let ((__tmp396229
                                                                (caddr _%shape386422%_)))
                                                           (##fast-call
                                                            gxc#optimizer-resolve-class
                                                            _%expr386389%_
                                                            __tmp396229))))
                                                    (##fast-call
                                                     gxc#!type-subtype?
                                                     _%actual386390%_
                                                     __tmp396228))
                                                  '#f)))
                                        (if _%$e386424%_
                                            _%$e386424%_
                                            (if (##structure-instance-of?
                                                 _%actual386390%_
                                                 'gxc#!application::t)
                                                (if (eq? (##unchecked-structure-ref
                                                          _%actual386390%_
                                                          '2
                                                          '#f
                                                          '#f)
                                                         (car _%shape386422%_))
                                                    (gxc#structural-value-matches?
                                                     _%expr386389%_
                                                     _%actual386390%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#nonempty-spine-type
                                                        _%expr386389%_
                                                        _%target386391%_)))
                                                    '#f)
                                                '#f)))
                                      '#f))))
                          '#f)))))))
  (define gxc#__bind-rhs
    (lambda (_%self385325%_ _%id385326%_ _%rhs385327%_ _%facts385328%_)
      (let ((_%self385337%_ _%self385325%_))
        (letrec ((_%bind-length385349%_
                  (lambda (_%family386384%_
                           _%container386385%_
                           _%result386386%_
                           _%facts386387%_)
                    (let ((__tmp396232
                           (cons 'extent
                                 (cons _%container386385%_
                                       (cons _%result386386%_ '()))))
                          (__tmp396230
                           (let ((__tmp396231
                                  (cons (##direct-structure-ref
                                         _%family386384%_
                                         '2
                                         gxc#indexed-family::t
                                         '#f)
                                        (cons _%container386385%_ '()))))
                             (##fast-call
                              gxc#observe
                              __tmp396231
                              _%rhs385327%_
                              _%facts386387%_))))
                      (##fast-call
                       gxc#observe
                       __tmp396232
                       _%rhs385327%_
                       __tmp396230)))))
          (if (let () (##fast-call gxc#mutable-binding? _%id385326%_))
              _%facts385328%_
              (let ((_%name385351%_
                     (let ()
                       (##fast-call gxc#identifier-symbol _%id385326%_))))
                (let _%loop385353%_ ((_%expr385355%_ _%rhs385327%_))
                  (let* ((_%__stx395075395076%_ _%expr385355%_)
                         (_%$%g385360385414%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx395075395076%_)))))
                    (let ((_%__kont395077395078%_
                           (lambda (_%$%g385362385674%_
                                    _%$%g385363385675%_
                                    _%$%g385364385676%_)
                             (let ((_%$%owner385698385700%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-reference
                                       _%$%g385364385676%_))))
                               (if _%$%owner385698385700%_
                                   (let ((_%owner385702%_
                                          _%$%owner385698385700%_))
                                     (set! _%facts385328%_
                                           (let ((__tmp396233
                                                  (cons 'template-input
                                                        (cons (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#proof-alias
                         _%owner385702%_
                         _%facts385328%_))
                      (cons (let () (##fast-call gx#stx-e _%$%g385363385675%_))
                            (cons (let ()
                                    (##fast-call gx#stx-e _%$%g385362385674%_))
                                  (cons _%name385351%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (##fast-call
                                              gxc#observe
                                              __tmp396233
                                              _%rhs385327%_
                                              _%facts385328%_))))
                                   '#f))))
                          (_%__kont395079395080%_
                           (lambda (_%$%g385386385600%_)
                             (let ()
                               (declare (not safe))
                               (_%loop385353%_ _%$%g385386385600%_))))
                          (_%__kont395081395082%_
                           (lambda (_%$%g385396385458%_ _%$%g385397385459%_)
                             (let ((_%$%op385480385482%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-reference
                                       _%$%g385396385458%_))))
                               (if _%$%op385480385482%_
                                   (let* ((_%op385484%_ _%$%op385480385482%_)
                                          (_%source385486%_
                                           (let ()
                                             (##fast-call
                                              gxc#proof-alias
                                              _%op385484%_
                                              _%facts385328%_))))
                                     (for-each
                                      (lambda (_%p385488%_)
                                        (let* ((_%$%g385489385509%_
                                                (##direct-structure-ref
                                                 _%p385488%_
                                                 '1
                                                 gxc#inference-proof::t
                                                 '#f))
                                               (_%$%else385491385517%_
                                                (lambda () '#!void))
                                               (_%$%K385493385525%_
                                                (lambda (_%id385520%_
                                                         _%index385521%_
                                                         _%family385522%_
                                                         _%owner385523%_)
                                                  (if (eq? _%id385520%_
                                                           _%source385486%_)
                                                      (set! _%facts385328%_
                                                            (let ((__tmp396234
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons 'template-input
                                 (cons _%owner385523%_
                                       (cons _%family385522%_
                                             (cons _%index385521%_
                                                   (cons _%name385351%_
                                                         '())))))))
                      (##fast-call
                       gxc#observe
                       __tmp396234
                       _%rhs385327%_
                       _%facts385328%_)))
              '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (if (pair? _%$%g385489385509%_)
                                              (let ((_%$%hd385494385528%_
                                                     (##car _%$%g385489385509%_))
                                                    (_%$%tl385495385530%_
                                                     (##cdr _%$%g385489385509%_)))
                                                (if (##eq? _%$%hd385494385528%_
                                                           'template-input)
                                                    (if (pair? _%$%tl385495385530%_)
                                                        (let ((_%$%hd385496385533%_
                                                               (##car _%$%tl385495385530%_))
                                                              (_%$%tl385497385535%_
                                                               (##cdr _%$%tl385495385530%_)))
                                                          (let ((_%owner385538%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd385496385533%_))
                    (if (pair? _%$%tl385497385535%_)
                        (let ((_%$%hd385498385540%_
                               (##car _%$%tl385497385535%_))
                              (_%$%tl385499385542%_
                               (##cdr _%$%tl385497385535%_)))
                          (let ((_%family385545%_ _%$%hd385498385540%_))
                            (if (pair? _%$%tl385499385542%_)
                                (let ((_%$%hd385500385547%_
                                       (##car _%$%tl385499385542%_))
                                      (_%$%tl385501385549%_
                                       (##cdr _%$%tl385499385542%_)))
                                  (if (pair? _%$%hd385500385547%_)
                                      (let ((_%$%hd385504385552%_
                                             (##car _%$%hd385500385547%_))
                                            (_%$%tl385505385554%_
                                             (##cdr _%$%hd385500385547%_)))
                                        (if (##eq? _%$%hd385504385552%_
                                                   'result:)
                                            (if (pair? _%$%tl385505385554%_)
                                                (let ((_%$%hd385506385557%_
                                                       (##car _%$%tl385505385554%_))
                                                      (_%$%tl385507385559%_
                                                       (##cdr _%$%tl385505385554%_)))
                                                  (let ((_%index385562%_
                                                         _%$%hd385506385557%_))
                                                    (if (null? _%$%tl385507385559%_)
                                                        (if (pair? _%$%tl385501385549%_)
                                                            (let ((_%$%hd385502385564%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##car _%$%tl385501385549%_))
                          (_%$%tl385503385566%_ (##cdr _%$%tl385501385549%_)))
                      (let ((_%id385569%_ _%$%hd385502385564%_))
                        (if (null? _%$%tl385503385566%_)
                            (let ()
                              (declare (not safe))
                              (_%$%K385493385525%_
                               _%id385569%_
                               _%index385562%_
                               _%family385545%_
                               _%owner385538%_))
                            '#!void)))
                    '#!void)
                '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#!void)
                                            '#!void))
                                      '#!void))
                                '#!void)))
                        '#!void)))
                '#!void)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void))
                                              '#!void)))
                                      _%facts385328%_))
                                   '#f))))
                          (_%__kont395083395084%_ (lambda () '#!void)))
                      (let* ((_%__match395190395191%_
                              (lambda (_%$%e385398385426%_
                                       _%$%hd385399385429%_
                                       _%$%tl385400385431%_
                                       _%$%e385401385434%_
                                       _%$%hd385402385437%_
                                       _%$%tl385403385439%_
                                       _%$%e385404385442%_
                                       _%$%hd385405385445%_
                                       _%$%tl385406385447%_
                                       _%$%e385407385450%_
                                       _%$%hd385408385453%_
                                       _%$%tl385409385455%_)
                                (let ((_%$%g385396385458%_
                                       _%$%hd385408385453%_)
                                      (_%$%g385397385459%_
                                       _%$%hd385399385429%_))
                                  (if (and (pair? _%facts385328%_)
                                           (memq (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%g385397385459%_))
                                                 '(%#call %#call-unchecked)))
                                      (_%__kont395081395082%_
                                       _%$%g385396385458%_
                                       _%$%g385397385459%_)
                                      (_%__kont395083395084%_)))))
                             (_%__match395172395173%_
                              (lambda (_%$%e385398385426%_
                                       _%$%hd385399385429%_
                                       _%$%tl385400385431%_
                                       _%$%e385401385434%_
                                       _%$%hd385402385437%_
                                       _%$%tl385403385439%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd385402385437%_))
                                    (let ((_%$%e385404385442%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd385402385437%_))))
                                      (let ((_%$%tl385406385447%_
                                             (##cdr _%$%e385404385442%_))
                                            (_%$%hd385405385445%_
                                             (##car _%$%e385404385442%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd385405385445%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd385405385445%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl385406385447%_))
                                                    (let ((_%$%e385407385450%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl385406385447%_))))
                                                      (let ((_%$%tl385409385455%_
                                                             (##cdr _%$%e385407385450%_))
                                                            (_%$%hd385408385453%_
                                                             (##car _%$%e385407385450%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl385409385455%_))
                                                            (_%__match395190395191%_
                                                             _%$%e385398385426%_
                                                             _%$%hd385399385429%_
                                                             _%$%tl385400385431%_
                                                             _%$%e385401385434%_
                                                             _%$%hd385402385437%_
                                                             _%$%tl385403385439%_
                                                             _%$%e385404385442%_
                                                             _%$%hd385405385445%_
                                                             _%$%tl385406385447%_
                                                             _%$%e385407385450%_
                                                             _%$%hd385408385453%_
                                                             _%$%tl385409385455%_)
                                                            (_%__kont395083395084%_))))
                                                    (_%__kont395083395084%_))
                                                (_%__kont395083395084%_))
                                            (_%__kont395083395084%_))))
                                    (_%__kont395083395084%_))))
                             (_%__match395166395167%_
                              (lambda (_%$%e385398385426%_
                                       _%$%hd385399385429%_
                                       _%$%tl385400385431%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl385400385431%_))
                                    (let ((_%$%e385401385434%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl385400385431%_))))
                                      (let ((_%$%tl385403385439%_
                                             (##cdr _%$%e385401385434%_))
                                            (_%$%hd385402385437%_
                                             (##car _%$%e385401385434%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd385402385437%_))
                                            (let ((_%$%e385404385442%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd385402385437%_))))
                                              (let ((_%$%tl385406385447%_
                                                     (##cdr _%$%e385404385442%_))
                                                    (_%$%hd385405385445%_
                                                     (##car _%$%e385404385442%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd385405385445%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#ref
                                                           _%$%hd385405385445%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl385406385447%_))
                                                            (let ((_%$%e385407385450%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl385406385447%_))))
                      (let ((_%$%tl385409385455%_ (##cdr _%$%e385407385450%_))
                            (_%$%hd385408385453%_ (##car _%$%e385407385450%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl385409385455%_))
                            (_%__match395190395191%_
                             _%$%e385398385426%_
                             _%$%hd385399385429%_
                             _%$%tl385400385431%_
                             _%$%e385401385434%_
                             _%$%hd385402385437%_
                             _%$%tl385403385439%_
                             _%$%e385404385442%_
                             _%$%hd385405385445%_
                             _%$%tl385406385447%_
                             _%$%e385407385450%_
                             _%$%hd385408385453%_
                             _%$%tl385409385455%_)
                            (_%__kont395083395084%_))))
                    (_%__kont395083395084%_))
                (_%__kont395083395084%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont395083395084%_))))
                                            (_%__kont395083395084%_))))
                                    (_%__kont395083395084%_))))
                             (_%__match395152395153%_
                              (lambda (_%$%e385387385576%_
                                       _%$%hd385388385579%_
                                       _%$%tl385389385581%_
                                       _%$%e385390385584%_
                                       _%$%hd385391385587%_
                                       _%$%tl385392385589%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl385392385589%_))
                                    (let ((_%$%e385393385592%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl385392385589%_))))
                                      (let ((_%$%tl385395385597%_
                                             (##cdr _%$%e385393385592%_))
                                            (_%$%hd385394385595%_
                                             (##car _%$%e385393385592%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl385395385597%_))
                                            (_%__kont395079395080%_
                                             _%$%hd385394385595%_)
                                            (_%__match395172395173%_
                                             _%$%e385387385576%_
                                             _%$%hd385388385579%_
                                             _%$%tl385389385581%_
                                             _%$%e385390385584%_
                                             _%$%hd385391385587%_
                                             _%$%tl385392385589%_))))
                                    (_%__match395172395173%_
                                     _%$%e385387385576%_
                                     _%$%hd385388385579%_
                                     _%$%tl385389385581%_
                                     _%$%e385390385584%_
                                     _%$%hd385391385587%_
                                     _%$%tl385392385589%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx395075395076%_))
                            (let ((_%$%e385365385618%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx395075395076%_))))
                              (let ((_%$%tl385367385623%_
                                     (##cdr _%$%e385365385618%_))
                                    (_%$%hd385366385621%_
                                     (##car _%$%e385365385618%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd385366385621%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#begin-annotation
                                           _%$%hd385366385621%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl385367385623%_))
                                            (let ((_%$%e385368385626%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl385367385623%_))))
                                              (let ((_%$%tl385370385631%_
                                                     (##cdr _%$%e385368385626%_))
                                                    (_%$%hd385369385629%_
                                                     (##car _%$%e385368385626%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd385369385629%_))
                                                    (let ((_%$%e385371385634%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd385369385629%_))))
                                                      (let ((_%$%tl385373385639%_
                                                             (##cdr _%$%e385371385634%_))
                                                            (_%$%hd385372385637%_
                                                             (##car _%$%e385371385634%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd385372385637%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '@template-result
                           _%$%hd385372385637%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl385373385639%_))
                            (let ((_%$%e385374385642%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl385373385639%_))))
                              (let ((_%$%tl385376385647%_
                                     (##cdr _%$%e385374385642%_))
                                    (_%$%hd385375385645%_
                                     (##car _%$%e385374385642%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl385376385647%_))
                                    (let ((_%$%e385377385650%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl385376385647%_))))
                                      (let ((_%$%tl385379385655%_
                                             (##cdr _%$%e385377385650%_))
                                            (_%$%hd385378385653%_
                                             (##car _%$%e385377385650%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl385379385655%_))
                                            (let ((_%$%e385380385658%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl385379385655%_))))
                                              (let ((_%$%tl385382385663%_
                                                     (##cdr _%$%e385380385658%_))
                                                    (_%$%hd385381385661%_
                                                     (##car _%$%e385380385658%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl385370385631%_))
                                                    (let ((_%$%e385383385666%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl385370385631%_))))
                                                      (let ((_%$%tl385385385671%_
                                                             (##cdr _%$%e385383385666%_))
                                                            (_%$%hd385384385669%_
                                                             (##car _%$%e385383385666%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl385385385671%_))
                                                            (_%__kont395077395078%_
                                                             _%$%hd385381385661%_
                                                             _%$%hd385378385653%_
                                                             _%$%hd385375385645%_)
                                                            (_%__kont395083395084%_))))
                                                    (_%__kont395083395084%_))))
                                            (_%__match395152395153%_
                                             _%$%e385365385618%_
                                             _%$%hd385366385621%_
                                             _%$%tl385367385623%_
                                             _%$%e385368385626%_
                                             _%$%hd385369385629%_
                                             _%$%tl385370385631%_))))
                                    (_%__match395152395153%_
                                     _%$%e385365385618%_
                                     _%$%hd385366385621%_
                                     _%$%tl385367385623%_
                                     _%$%e385368385626%_
                                     _%$%hd385369385629%_
                                     _%$%tl385370385631%_))))
                            (_%__match395152395153%_
                             _%$%e385365385618%_
                             _%$%hd385366385621%_
                             _%$%tl385367385623%_
                             _%$%e385368385626%_
                             _%$%hd385369385629%_
                             _%$%tl385370385631%_))
                        (_%__match395152395153%_
                         _%$%e385365385618%_
                         _%$%hd385366385621%_
                         _%$%tl385367385623%_
                         _%$%e385368385626%_
                         _%$%hd385369385629%_
                         _%$%tl385370385631%_))
                    (_%__match395152395153%_
                     _%$%e385365385618%_
                     _%$%hd385366385621%_
                     _%$%tl385367385623%_
                     _%$%e385368385626%_
                     _%$%hd385369385629%_
                     _%$%tl385370385631%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match395152395153%_
                                                     _%$%e385365385618%_
                                                     _%$%hd385366385621%_
                                                     _%$%tl385367385623%_
                                                     _%$%e385368385626%_
                                                     _%$%hd385369385629%_
                                                     _%$%tl385370385631%_))))
                                            (_%__kont395083395084%_))
                                        (_%__match395166395167%_
                                         _%$%e385365385618%_
                                         _%$%hd385366385621%_
                                         _%$%tl385367385623%_))
                                    (_%__match395166395167%_
                                     _%$%e385365385618%_
                                     _%$%hd385366385621%_
                                     _%$%tl385367385623%_))))
                            (_%__kont395083395084%_))))))
                (let ((_%$%shape385706385708%_
                       (gxc#apply-template-shape__%
                        '#f
                        _%facts385328%_
                        _%rhs385327%_)))
                  (if _%$%shape385706385708%_
                      (let ((_%shape385710%_ _%$%shape385706385708%_))
                        (set! _%facts385328%_
                              (let ((__tmp396235
                                     (cons 'template-shape
                                           (cons _%name385351%_
                                                 _%shape385710%_))))
                                (##fast-call
                                 gxc#observe
                                 __tmp396235
                                 _%rhs385327%_
                                 _%facts385328%_))))
                      '#f))
                (let* ((_%__stx395193395194%_ _%rhs385327%_)
                       (_%$%g385713385726%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx395193395194%_)))))
                  (let ((_%__kont395195395196%_
                         (lambda (_%$%g385715385754%_)
                           (let ((_%n385766%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%g385715385754%_))))
                             (set! _%facts385328%_
                                   (let ((__tmp396242
                                          (cons 'integer-literal
                                                (cons _%name385351%_
                                                      (cons _%n385766%_ '()))))
                                         (__tmp396236
                                          (let ((__tmp396241
                                                 (cons 'exact-integer
                                                       (cons _%name385351%_
                                                             '())))
                                                (__tmp396237
                                                 (let ((__tmp396240
                                                        (cons 'at-most
                                                              (cons _%name385351%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%n385766%_ '()))))
               (__tmp396238
                (let ((__tmp396239
                       (cons 'at-most
                             (cons _%n385766%_ (cons _%name385351%_ '())))))
                  (##fast-call
                   gxc#observe
                   __tmp396239
                   _%rhs385327%_
                   _%facts385328%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#observe
                                                    __tmp396240
                                                    _%rhs385327%_
                                                    __tmp396238))))
                                            (##fast-call
                                             gxc#observe
                                             __tmp396241
                                             _%rhs385327%_
                                             __tmp396237))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp396242
                                      _%rhs385327%_
                                      __tmp396236))))))
                        (_%__kont395197395198%_ (lambda () '#!void)))
                    (let ((_%__match395216395217%_
                           (lambda (_%$%e385716385738%_
                                    _%$%hd385717385741%_
                                    _%$%tl385718385743%_
                                    _%$%e385719385746%_
                                    _%$%hd385720385749%_
                                    _%$%tl385721385751%_)
                             (let ((_%$%g385715385754%_ _%$%hd385720385749%_))
                               (if (exact-integer?
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g385715385754%_)))
                                   (_%__kont395195395196%_ _%$%g385715385754%_)
                                   (_%__kont395197395198%_))))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx395193395194%_))
                          (let ((_%$%e385716385738%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx395193395194%_))))
                            (let ((_%$%tl385718385743%_
                                   (##cdr _%$%e385716385738%_))
                                  (_%$%hd385717385741%_
                                   (##car _%$%e385716385738%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd385717385741%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#quote
                                         _%$%hd385717385741%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl385718385743%_))
                                          (let ((_%$%e385719385746%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl385718385743%_))))
                                            (let ((_%$%tl385721385751%_
                                                   (##cdr _%$%e385719385746%_))
                                                  (_%$%hd385720385749%_
                                                   (##car _%$%e385719385746%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl385721385751%_))
                                                  (_%__match395216395217%_
                                                   _%$%e385716385738%_
                                                   _%$%hd385717385741%_
                                                   _%$%tl385718385743%_
                                                   _%$%e385719385746%_
                                                   _%$%hd385720385749%_
                                                   _%$%tl385721385751%_)
                                                  (_%__kont395197395198%_))))
                                          (_%__kont395197395198%_))
                                      (_%__kont395197395198%_))
                                  (_%__kont395197395198%_))))
                          (_%__kont395197395198%_)))))
                (for-each
                 (lambda (_%pred385771%_)
                   (set! _%facts385328%_
                         (let ((__tmp396243
                                (cons 'true
                                      (cons _%pred385771%_
                                            (cons _%name385351%_ '())))))
                           (##fast-call
                            gxc#observe
                            __tmp396243
                            _%rhs385327%_
                            _%facts385328%_))))
                 (let ((_%$e385773%_
                        (let ((__tmp396244
                               (let ()
                                 (##fast-call
                                  unchecked-slot-ref
                                  _%self385337%_
                                  'nominal-predicates))))
                          (declare (not safe))
                          (__tmp396244 _%rhs385327%_))))
                   (if _%$e385773%_ _%$e385773%_ '())))
                (let ((_%$%pred385775385791%_
                       (let* ((_%stx385777%_ _%rhs385327%_)
                              (_%results385780%_
                               (##unchecked-structure-ref
                                (let ()
                                  (##fast-call
                                   unchecked-slot-ref
                                   _%self385337%_
                                   'indexed))
                                '4
                                '#f
                                '#f))
                              (_%results385784%_ _%results385780%_))
                         (##fast-call
                          gxc#__apply-result-predicate__%
                          '#f
                          _%results385784%_
                          _%stx385777%_))))
                  (if _%$%pred385775385791%_
                      (let ((_%pred385793%_ _%$%pred385775385791%_))
                        (set! _%facts385328%_
                              (let* ((_%self385795%_ _%self385337%_)
                                     (_%pred385798%_ _%pred385793%_)
                                     (_%name385801%_ _%name385351%_)
                                     (_%source385804%_ _%rhs385327%_)
                                     (_%facts385807%_ _%facts385328%_)
                                     (_%self385811%_ _%self385795%_))
                                (gxc#__observe-predicate
                                 _%self385811%_
                                 _%pred385798%_
                                 _%name385801%_
                                 _%source385804%_
                                 _%facts385807%_))))
                      '#f))
                (set! _%facts385328%_
                      (let* ((_%self385823%_ _%self385337%_)
                             (_%name385826%_ _%name385351%_)
                             (_%rhs385829%_ _%rhs385327%_)
                             (_%facts385832%_ _%facts385328%_)
                             (_%self385836%_ _%self385823%_))
                        (gxc#__observe-call-result
                         _%self385836%_
                         _%name385826%_
                         _%rhs385829%_
                         _%facts385832%_)))
                (if (pair? _%facts385328%_)
                    (let ((_%$%source385844385846%_
                           (let ()
                             (##fast-call
                              gxc#proof-result-reference
                              _%rhs385327%_))))
                      (if _%$%source385844385846%_
                          (let ((_%source385848%_ _%$%source385844385846%_))
                            (set! _%facts385328%_
                                  (let ((__tmp396245
                                         (cons 'alias
                                               (cons _%name385351%_
                                                     (cons (let ()
                                                             (##fast-call
                                                              gxc#proof-alias
                                                              _%source385848%_
                                                              _%facts385328%_))
                                                           '())))))
                                    (##fast-call
                                     gxc#observe
                                     __tmp396245
                                     _%rhs385327%_
                                     _%facts385328%_))))
                          '#f))
                    '#!void)
                (let* ((_%__stx395219395220%_ _%rhs385327%_)
                       (_%$%g385851385872%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx395219395220%_)))))
                  (let ((_%__kont395221395222%_
                         (lambda ()
                           (let ((_%$%binding385925385927%_
                                  (let ()
                                    (##fast-call
                                     gxc#compile-resolve-identifier
                                     _%id385326%_))))
                             (if _%$%binding385925385927%_
                                 (let* ((_%binding385945%_
                                         _%$%binding385925385927%_)
                                        (_%$%props385947385949%_
                                         (##unchecked-structure-ref
                                          _%binding385945%_
                                          '4
                                          '#f
                                          '#f)))
                                   (if _%$%props385947385949%_
                                       (let* ((_%props385951%_
                                               _%$%props385947385949%_)
                                              (_%$%meta385952385954%_
                                               (let ()
                                                 (##fast-call
                                                  pgetq__0
                                                  'erased-type:
                                                  _%props385951%_))))
                                         (if _%$%meta385952385954%_
                                             (let* ((_%meta385956%_
                                                     _%$%meta385952385954%_)
                                                    (_%$%_385957385959%_
                                                     (not (let ()
                                                            (##fast-call
                                                             pgetq__0
                                                             'volatile:
                                                             _%props385951%_)))))
                                               (if _%$%_385957385959%_
                                                   (let* ((_%_385961%_
                                                           _%$%_385957385959%_)
                                                          (_%$%shape385962385964%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#optimizer-admit-type
                                                              _%id385326%_
                                                              _%meta385956%_))))
                                                     (if _%$%shape385962385964%_
                                                         (let ((_%shape385966%_
                                                                _%$%shape385962385964%_))
                                                           (set! _%facts385328%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ((__tmp396246
                                (cons 'product-shape
                                      (cons (let ()
                                              (##fast-call
                                               gxc#proof-alias
                                               _%name385351%_
                                               _%facts385328%_))
                                            (cons _%shape385966%_
                                                  (cons 'erased: '()))))))
                           (##fast-call
                            gxc#observe
                            __tmp396246
                            _%rhs385327%_
                            _%facts385328%_))))
                 '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f))
                                             '#f))
                                       '#f))
                                 '#f))))
                        (_%__kont395223395224%_ (lambda () '#!void)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%__stx395219395220%_))
                        (let ((_%$%e385853385884%_
                               (let ()
                                 (##fast-call
                                  gx#stx-e
                                  _%__stx395219395220%_))))
                          (let ((_%$%tl385855385889%_
                                 (##cdr _%$%e385853385884%_))
                                (_%$%hd385854385887%_
                                 (##car _%$%e385853385884%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd385854385887%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#begin-annotation
                                       _%$%hd385854385887%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl385855385889%_))
                                        (let ((_%$%e385856385892%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl385855385889%_))))
                                          (let ((_%$%tl385858385897%_
                                                 (##cdr _%$%e385856385892%_))
                                                (_%$%hd385857385895%_
                                                 (##car _%$%e385856385892%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd385857385895%_))
                                                (let ((_%$%e385859385900%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd385857385895%_))))
                                                  (let ((_%$%tl385861385905%_
                                                         (##cdr _%$%e385859385900%_))
                                                        (_%$%hd385860385903%_
                                                         (##car _%$%e385859385900%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd385860385903%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '@type
                                                               _%$%hd385860385903%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl385861385905%_))
                        (let ((_%$%e385862385908%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl385861385905%_))))
                          (let ((_%$%tl385864385913%_
                                 (##cdr _%$%e385862385908%_))
                                (_%$%hd385863385911%_
                                 (##car _%$%e385862385908%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl385864385913%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl385858385897%_))
                                    (let ((_%$%e385865385916%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl385858385897%_))))
                                      (let ((_%$%tl385867385921%_
                                             (##cdr _%$%e385865385916%_))
                                            (_%$%hd385866385919%_
                                             (##car _%$%e385865385916%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl385867385921%_))
                                            (_%__kont395221395222%_)
                                            (_%__kont395223395224%_))))
                                    (_%__kont395223395224%_))
                                (_%__kont395223395224%_))))
                        (_%__kont395223395224%_))
                    (_%__kont395223395224%_))
                (_%__kont395223395224%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont395223395224%_))))
                                        (_%__kont395223395224%_))
                                    (_%__kont395223395224%_))
                                (_%__kont395223395224%_))))
                        (_%__kont395223395224%_))))
                (let ((_%$%type385971385973%_
                       (let ()
                         (##fast-call
                          gxc#optimizer-lookup-type
                          _%name385351%_))))
                  (if _%$%type385971385973%_
                      (let* ((_%type385975%_ _%$%type385971385973%_)
                             (_%$%_385976386016%_
                              (let ((_%$e385978%_
                                     (let ()
                                       (##fast-call
                                        gxc#structural-type?
                                        _%type385975%_))))
                                (if _%$e385978%_
                                    _%$e385978%_
                                    (let* ((_%__stx395269395270%_
                                            _%rhs385327%_)
                                           (_%$%g385982385991%_
                                            (lambda ()
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%__stx395269395270%_)))))
                                      (let ((_%__kont395271395272%_
                                             (lambda () '#t))
                                            (_%__kont395273395274%_
                                             (lambda () '#f)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%__stx395269395270%_))
                                            (let ((_%$%e385984386003%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%__stx395269395270%_))))
                                              (let ((_%$%tl385986386008%_
                                                     (##cdr _%$%e385984386003%_))
                                                    (_%$%hd385985386006%_
                                                     (##car _%$%e385984386003%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd385985386006%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#if
                                                           _%$%hd385985386006%_))
                                                        (_%__kont395271395272%_)
                                                        (_%__kont395273395274%_))
                                                    (_%__kont395273395274%_))))
                                            (_%__kont395273395274%_))))))))
                        (if _%$%_385976386016%_
                            (let* ((_%_386018%_ _%$%_385976386016%_)
                                   (_%$%binding386019386021%_
                                    (let ()
                                      (##fast-call
                                       gxc#compile-resolve-identifier
                                       _%id385326%_))))
                              (if _%$%binding386019386021%_
                                  (let* ((_%binding386028%_
                                          _%$%binding386019386021%_)
                                         (_%$%props386030386035%_
                                          (let ((_%$e386032%_
                                                 (##unchecked-structure-ref
                                                  _%binding386028%_
                                                  '4
                                                  '#f
                                                  '#f)))
                                            (if _%$e386032%_
                                                _%$e386032%_
                                                '()))))
                                    (if _%$%props386030386035%_
                                        (let* ((_%props386037%_
                                                _%$%props386030386035%_)
                                               (_%$%_386038386040%_
                                                (not (let ()
                                                       (##fast-call
                                                        pgetq__0
                                                        'volatile:
                                                        _%props386037%_)))))
                                          (if _%$%_386038386040%_
                                              (let* ((_%_386042%_
                                                      _%$%_386038386040%_)
                                                     (_%$%shape386043386111%_
                                                      (if (let ()
                                                            (##fast-call
                                                             pgetq__0
                                                             'formal:
                                                             _%props386037%_))
                                                          _%type385975%_
                                                          (let* ((_%__stx395287395288%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%rhs385327%_)
                         (_%$%g386046386060%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx395287395288%_)))))
                    (let ((_%__kont395289395290%_
                           (lambda (_%$%g386048386097%_) '#f))
                          (_%__kont395291395292%_
                           (lambda (_%$%g386055386065%_)
                             (gxc#path-operand-type
                              _%self385337%_
                              _%rhs385327%_
                              _%facts385328%_))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx395287395288%_))
                          (let ((_%$%e386049386081%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx395287395288%_))))
                            (let ((_%$%tl386051386086%_
                                   (##cdr _%$%e386049386081%_))
                                  (_%$%hd386050386084%_
                                   (##car _%$%e386049386081%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd386050386084%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd386050386084%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl386051386086%_))
                                          (let ((_%$%e386052386089%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl386051386086%_))))
                                            (let ((_%$%tl386054386094%_
                                                   (##cdr _%$%e386052386089%_))
                                                  (_%$%hd386053386092%_
                                                   (##car _%$%e386052386089%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl386054386094%_))
                                                  (_%__kont395289395290%_
                                                   _%$%hd386053386092%_)
                                                  (_%__kont395291395292%_
                                                   _%__stx395287395288%_))))
                                          (_%__kont395291395292%_
                                           _%__stx395287395288%_))
                                      (_%__kont395291395292%_
                                       _%__stx395287395288%_))
                                  (_%__kont395291395292%_
                                   _%__stx395287395288%_))))
                          (_%__kont395291395292%_ _%__stx395287395288%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if _%$%shape386043386111%_
                                                    (let* ((_%shape386113%_
                                                            _%$%shape386043386111%_)
                                                           (_%$%_386114386116%_
                                                            (let ()
                                                              (##fast-call
                                                               gxc#structural-type?
                                                               _%shape386113%_))))
                                                      (if _%$%_386114386116%_
                                                          (let ((_%_386118%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%_386114386116%_))
                    (set! _%facts385328%_
                          (let ((__tmp396247
                                 (cons 'product-shape
                                       (cons (let ()
                                               (##fast-call
                                                gxc#proof-alias
                                                _%name385351%_
                                                _%facts385328%_))
                                             (cons _%shape386113%_ '())))))
                            (##fast-call
                             gxc#observe
                             __tmp396247
                             _%rhs385327%_
                             _%facts385328%_))))
                  '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f))
                                              '#f))
                                        '#f))
                                  '#f))
                            '#f))
                      '#f))
                (set! _%facts385328%_
                      (gxc#bind-projection
                       _%id385326%_
                       _%rhs385327%_
                       _%facts385328%_))
                (let* ((_%$%g386120386138%_
                        (let ()
                          (##fast-call
                           gxc#proof-call__%
                           _%rhs385327%_
                           _%facts385328%_)))
                       (_%$%else386123386239%_
                        (lambda ()
                          (let* ((_%__stx395313395314%_ _%rhs385327%_)
                                 (_%$%g386147386160%_
                                  (lambda ()
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%__stx395313395314%_)))))
                            (let ((_%__kont395315395316%_
                                   (lambda (_%$%g386149386188%_)
                                     (let ((_%$e386233%_
                                            (let ((__tmp396249
                                                   (lambda (_%family386203%_)
                                                     (let ((_%$%folder386204386206%_
                                                            (##direct-structure-ref
                                                             _%family386203%_
                                                             '5
                                                             gxc#indexed-family::t
                                                             '#f)))
                                                       (if _%$%folder386204386206%_
                                                           (let* ((_%folder386211%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%folder386204386206%_)
                          (_%value386214%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g386149386188%_))))
                     (if ((car _%folder386211%_) _%value386214%_)
                         (let ((__tmp396250
                                ((cadr _%folder386211%_) _%value386214%_)))
                           (declare (not safe))
                           (_%bind-length385349%_
                            _%family386203%_
                            _%name385351%_
                            __tmp396250
                            _%facts385328%_))
                         '#f))
                   '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp396248
                                                   (let ((_%h386221%_
                                                          (##unchecked-structure-ref
                                                           (let ()
                                                             (##fast-call
                                                              unchecked-slot-ref
                                                              _%self385337%_
                                                              'indexed))
                                                           '2
                                                           '#f
                                                           '#f)))
                                                     (##fast-call
                                                      __hash-values
                                                      _%h386221%_))))
                                              (##fast-call
                                               ormap__0
                                               __tmp396249
                                               __tmp396248))))
                                       (if _%$e386233%_
                                           _%$e386233%_
                                           _%facts385328%_))))
                                  (_%__kont395317395318%_
                                   (lambda () _%facts385328%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%__stx395313395314%_))
                                  (let ((_%$%e386150386172%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%__stx395313395314%_))))
                                    (let ((_%$%tl386152386177%_
                                           (##cdr _%$%e386150386172%_))
                                          (_%$%hd386151386175%_
                                           (##car _%$%e386150386172%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd386151386175%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#quote
                                                 _%$%hd386151386175%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl386152386177%_))
                                                  (let ((_%$%e386153386180%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl386152386177%_))))
                                                    (let ((_%$%tl386155386185%_
                                                           (##cdr _%$%e386153386180%_))
                                                          (_%$%hd386154386183%_
                                                           (##car _%$%e386153386180%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl386155386185%_))
                                                          (_%__kont395315395316%_
                                                           _%$%hd386154386183%_)
                                                          (_%__kont395317395318%_))))
                                                  (_%__kont395317395318%_))
                                              (_%__kont395317395318%_))
                                          (_%__kont395317395318%_))))
                                  (_%__kont395317395318%_)))))))
                  (let ((_%$%K386130386368%_
                         (lambda (_%get386308%_)
                           (let ((_%$e386365%_
                                  (let ((_%$%op386309386344%_
                                         (let* ((_%h386318%_
                                                 (##unchecked-structure-ref
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self385337%_
                                                     'indexed))
                                                  '1
                                                  '#f
                                                  '#f))
                                                (_%key386321%_ _%get386308%_)
                                                (_%key386342%_
                                                 (let ((_%owner386334%_
                                                        _%h386318%_)
                                                       (_%candidate386336%_
                                                        _%key386321%_))
                                                   _%candidate386336%_)))
                                           (##fast-call
                                            __hash-get
                                            _%h386318%_
                                            _%key386342%_))))
                                    (if _%$%op386309386344%_
                                        (let* ((_%op386347%_
                                                _%$%op386309386344%_)
                                               (_%$%_386349386351%_
                                                (not (##direct-structure-ref
                                                      _%op386347%_
                                                      '3
                                                      gxc#indexed-operation::t
                                                      '#f))))
                                          (if _%$%_386349386351%_
                                              (let* ((_%_386353%_
                                                      _%$%_386349386351%_)
                                                     (_%$%element386354386356%_
                                                      (##unchecked-structure-ref
                                                       (##direct-structure-ref
                                                        _%op386347%_
                                                        '2
                                                        gxc#indexed-operation::t
                                                        '#f)
                                                       '4
                                                       '#f
                                                       '#f)))
                                                (if _%$%element386354386356%_
                                                    (let* ((_%element386361%_
                                                            _%$%element386354386356%_)
                                                           (__tmp396251
                                                            (cons _%element386361%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%name385351%_ '()))))
              (##fast-call
               gxc#observe
               __tmp396251
               _%rhs385327%_
               _%facts385328%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f))
                                              '#f))
                                        '#f))))
                             (if _%$e386365%_ _%$e386365%_ _%facts385328%_))))
                        (_%$%K386125386288%_
                         (lambda (_%container386243%_ _%op386244%_)
                           (let ((_%$e386280%_
                                  (let* ((_%h386254%_
                                          (##unchecked-structure-ref
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self385337%_
                                              'indexed))
                                           '2
                                           '#f
                                           '#f))
                                         (_%key386257%_ _%op386244%_)
                                         (_%key386278%_
                                          (let ((_%owner386270%_ _%h386254%_)
                                                (_%candidate386272%_
                                                 _%key386257%_))
                                            _%candidate386272%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h386254%_
                                     _%key386278%_))))
                             (if _%$e386280%_
                                 (let* ((_%family386284%_ _%$e386280%_)
                                        (__tmp396252
                                         (let ((__tmp396253
                                                (cons 'fixnum
                                                      (cons _%name385351%_
                                                            '()))))
                                           (##fast-call
                                            gxc#observe
                                            __tmp396253
                                            _%rhs385327%_
                                            _%facts385328%_))))
                                   (declare (not safe))
                                   (_%bind-length385349%_
                                    _%family386284%_
                                    _%container386243%_
                                    _%name385351%_
                                    __tmp396252))
                                 _%facts385328%_)))))
                    (if (pair? _%$%g386120386138%_)
                        (let ((_%$%tl386132386373%_
                               (##cdr _%$%g386120386138%_))
                              (_%$%hd386131386371%_
                               (##car _%$%g386120386138%_)))
                          (if (pair? _%$%tl386132386373%_)
                              (let ((_%$%tl386134386378%_
                                     (##cdr _%$%tl386132386373%_)))
                                (if (pair? _%$%tl386134386378%_)
                                    (let ((_%$%tl386136386381%_
                                           (##cdr _%$%tl386134386378%_)))
                                      (if (null? _%$%tl386136386381%_)
                                          (let ((_%get386376%_
                                                 _%$%hd386131386371%_))
                                            (declare (not safe))
                                            (_%$%K386130386368%_
                                             _%get386376%_))
                                          (let ((_%$%hd386128386298%_
                                                 (##car _%$%tl386132386373%_)))
                                            (declare (not safe))
                                            (_%$%else386123386239%_))))
                                    (let ((_%$%hd386128386298%_
                                           (##car _%$%tl386132386373%_)))
                                      (if (null? _%$%tl386134386378%_)
                                          (let ((_%op386296%_
                                                 _%$%hd386131386371%_)
                                                (_%container386303%_
                                                 _%$%hd386128386298%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K386125386288%_
                                               _%container386303%_
                                               _%op386296%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else386123386239%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%else386123386239%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else386123386239%_)))))))))))
  (define gxc#bind-rhs
    (lambda (_%self385301%_ _%id385302%_ _%rhs385303%_ _%facts385304%_)
      (let ((_%self385313%_ _%self385301%_))
        (gxc#__bind-rhs
         _%self385313%_
         _%id385302%_
         _%rhs385303%_
         _%facts385304%_))))
  (define gxc#__residual-indexed-call
    (lambda (_%expr385257%_
             _%raw385258%_
             _%family385259%_
             _%v385260%_
             _%i385261%_
             _%v-expr385262%_
             _%i-expr385263%_
             _%remaining385264%_)
      (let ((_%family385273%_ _%family385259%_))
        (letrec* ((_%guards385285%_ '())
                  (_%guard!385288%_
                   (lambda (_%goal385298%_ _%test385299%_)
                     (if (member _%goal385298%_ _%remaining385264%_)
                         (begin
                           (set! _%remaining385264%_
                                 (let ()
                                   (##fast-call
                                    remove1
                                    _%goal385298%_
                                    _%remaining385264%_)))
                           (set! _%guards385285%_
                                 (cons _%test385299%_ _%guards385285%_)))
                         '#!void))))
          (if (##unchecked-structure-ref _%family385273%_ '3 '#f '#f)
              (let ((__tmp396255
                     (cons (##unchecked-structure-ref
                            _%family385273%_
                            '2
                            '#f
                            '#f)
                           (cons _%v385260%_ '())))
                    (__tmp396254
                     (cons '%#call
                           (cons (cons '%#ref
                                       (cons (##unchecked-structure-ref
                                              _%family385273%_
                                              '3
                                              '#f
                                              '#f)
                                             '()))
                                 (cons _%v-expr385262%_ '())))))
                (declare (not safe))
                (_%guard!385288%_ __tmp396255 __tmp396254))
              '#!void)
          (let ((__tmp396257 (cons 'mutable (cons _%v385260%_ '())))
                (__tmp396256
                 (cons '%#call
                       (cons (cons '%#ref (cons '##mutable? '()))
                             (cons _%v-expr385262%_ '())))))
            (declare (not safe))
            (_%guard!385288%_ __tmp396257 __tmp396256))
          (let ((__tmp396259 (cons 'fixnum (cons _%i385261%_ '())))
                (__tmp396258
                 (cons '%#call
                       (cons (cons '%#ref (cons 'fixnum? '()))
                             (cons _%i-expr385263%_ '())))))
            (declare (not safe))
            (_%guard!385288%_ __tmp396259 __tmp396258))
          (let ((__tmp396261 (cons 'nonnegative (cons _%i385261%_ '())))
                (__tmp396260
                 (cons '%#call
                       (cons (cons '%#ref (cons '##fx<= '()))
                             (cons (cons '%#quote (cons '0 '()))
                                   (cons _%i-expr385263%_ '()))))))
            (declare (not safe))
            (_%guard!385288%_ __tmp396261 __tmp396260))
          (let ((__tmp396263
                 (cons 'before-end (cons _%v385260%_ (cons _%i385261%_ '()))))
                (__tmp396262
                 (cons '%#call
                       (cons (cons '%#ref (cons '##fx< '()))
                             (cons _%i-expr385263%_
                                   (cons (cons '%#call
                                               (cons (cons '%#ref
                                                           (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%family385273%_
                          '1
                          '#f
                          '#f)
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%v-expr385262%_
                                                           '())))
                                         '()))))))
            (declare (not safe))
            (_%guard!385288%_ __tmp396263 __tmp396262))
          (if (or (pair? _%remaining385264%_) (null? _%guards385285%_))
              _%expr385257%_
              (let* ((_%test385296%_
                      (let ((__tmp396266
                             (lambda (_%guard385293%_ _%success385294%_)
                               (cons '%#if
                                     (cons _%guard385293%_
                                           (cons _%success385294%_
                                                 (cons (cons '%#quote
                                                             (cons '#f '()))
                                                       '()))))))
                            (__tmp396265 (car _%guards385285%_))
                            (__tmp396264 (cdr _%guards385285%_)))
                        (##fast-call
                         foldl__0
                         __tmp396266
                         __tmp396265
                         __tmp396264)))
                     (__tmp396267
                      (cons '%#if
                            (cons _%test385296%_
                                  (cons _%raw385258%_
                                        (cons _%expr385257%_ '()))))))
                (##fast-call
                 gxc#xform-wrap-source
                 __tmp396267
                 _%expr385257%_)))))))
  (define gxc#residual-indexed-call
    (lambda (_%expr385229%_
             _%raw385230%_
             _%family385231%_
             _%v385232%_
             _%i385233%_
             _%v-expr385234%_
             _%i-expr385235%_
             _%remaining385236%_)
      (let ((_%family385245%_ _%family385231%_))
        (gxc#__residual-indexed-call
         _%expr385229%_
         _%raw385230%_
         _%family385245%_
         _%v385232%_
         _%i385233%_
         _%v-expr385234%_
         _%i-expr385235%_
         _%remaining385236%_))))
  (define gxc#__lower-indexed-call
    (lambda (_%expr385001%_
             _%operands385002%_
             _%call385003%_
             _%op385004%_
             _%facts385005%_
             _%rules385006%_
             _%rewrite?385007%_)
      (let* ((_%op385016%_ _%op385004%_) (_%rules385021%_ _%rules385006%_))
        (letrec* ((_%name385031%_ (car _%call385003%_))
                  (_%args385034%_ (cdr _%call385003%_))
                  (_%v385035%_ (car _%args385034%_))
                  (_%i385036%_ (cadr _%args385034%_))
                  (_%v-expr385037%_ (car _%operands385002%_))
                  (_%i-expr385038%_ (cadr _%operands385002%_)))
          (if (let () (##fast-call gxc#compile-target-fixnum? _%i385036%_))
              (begin
                (set! _%facts385005%_
                      (let ((__tmp396268
                             (cons 'fixnum (cons _%i385036%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp396268
                         _%expr385001%_
                         _%facts385005%_)))
                (set! _%facts385005%_
                      (let ((__tmp396269
                             (cons (if (negative? _%i385036%_)
                                       'negative
                                       'nonnegative)
                                   (cons _%i385036%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp396269
                         _%expr385001%_
                         _%facts385005%_)))
                (for-each
                 (lambda (_%p385040%_)
                   (let* ((_%$%g385041385053%_
                           (##direct-structure-ref
                            _%p385040%_
                            '1
                            gxc#inference-proof::t
                            '#f))
                          (_%$%else385043385061%_ (lambda () '#!void))
                          (_%$%K385045385066%_
                           (lambda (_%n385064%_)
                             (set! _%facts385005%_
                                   (let ((__tmp396270
                                          (cons (if (< _%i385036%_ _%n385064%_)
                                                    'less
                                                    'at-least)
                                                (cons _%i385036%_
                                                      (cons _%n385064%_
                                                            '())))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp396270
                                      _%expr385001%_
                                      _%facts385005%_))))))
                     (if (pair? _%$%g385041385053%_)
                         (let ((_%$%hd385046385069%_
                                (##car _%$%g385041385053%_))
                               (_%$%tl385047385071%_
                                (##cdr _%$%g385041385053%_)))
                           (if (##eq? _%$%hd385046385069%_ 'extent)
                               (if (pair? _%$%tl385047385071%_)
                                   (let ((_%$%tl385049385074%_
                                          (##cdr _%$%tl385047385071%_)))
                                     (if (pair? _%$%tl385049385074%_)
                                         (let ((_%$%hd385050385077%_
                                                (##car _%$%tl385049385074%_))
                                               (_%$%tl385051385079%_
                                                (##cdr _%$%tl385049385074%_)))
                                           (if (fixnum? _%$%hd385050385077%_)
                                               (let ((_%n385082%_
                                                      _%$%hd385050385077%_))
                                                 (if (null? _%$%tl385051385079%_)
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%K385045385066%_
                                                        _%n385082%_))
                                                     '#!void))
                                               '#!void))
                                         '#!void))
                                   '#!void)
                               '#!void))
                         '#!void)))
                 _%facts385005%_))
              '#!void)
          (if (##unchecked-structure-ref _%op385016%_ '3 '#f '#f)
              (let ((_%value385084%_ (caddr _%args385034%_)))
                (set! _%facts385005%_
                      (let ((__tmp396271
                             (cons 'operand (cons _%value385084%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp396271
                         _%expr385001%_
                         _%facts385005%_)))
                (if (exact-integer? _%value385084%_)
                    (set! _%facts385005%_
                          (let ((__tmp396274
                                 (cons 'exact-integer
                                       (cons _%value385084%_ '())))
                                (__tmp396272
                                 (let ((__tmp396273
                                        (cons 'at-most
                                              (cons _%value385084%_
                                                    (cons _%value385084%_
                                                          '())))))
                                   (##fast-call
                                    gxc#observe
                                    __tmp396273
                                    _%expr385001%_
                                    _%facts385005%_))))
                            (##fast-call
                             gxc#observe
                             __tmp396274
                             _%expr385001%_
                             __tmp396272)))
                    (if (flonum? _%value385084%_)
                        (set! _%facts385005%_
                              (let ((__tmp396275
                                     (cons 'flonum
                                           (cons _%value385084%_ '()))))
                                (##fast-call
                                 gxc#observe
                                 __tmp396275
                                 _%expr385001%_
                                 _%facts385005%_)))
                        '#!void)))
              '#!void)
          (let* ((_%public385088%_ (cons 'public-call _%call385003%_))
                 (_%requires385105%_
                  (let* ((_%rules385090%_ _%rules385021%_)
                         (_%goal385093%_ _%public385088%_)
                         (_%rules385097%_ _%rules385090%_))
                    (##fast-call
                     gxc#__inference-obligations
                     _%rules385097%_
                     _%goal385093%_)))
                 (_%lowering385122%_
                  (let* ((_%rules385107%_ _%rules385021%_)
                         (_%goal385110%_
                          (cons 'can-lower
                                (cons _%name385031%_
                                      (cons (##unchecked-structure-ref
                                             _%op385016%_
                                             '1
                                             '#f
                                             '#f)
                                            _%args385034%_))))
                         (_%rules385114%_ _%rules385107%_))
                    (##fast-call
                     gxc#__inference-obligations
                     _%rules385114%_
                     _%goal385110%_)))
                 (_%remaining385141%_
                  (filter (lambda (_%goal385124%_)
                            (let* ((_%answer385126%_
                                    (let ()
                                      (##fast-call
                                       gxc#inference-query__0
                                       _%rules385021%_
                                       _%facts385005%_
                                       _%goal385124%_)))
                                   (_%$e385128%_
                                    (##direct-structure-ref
                                     _%answer385126%_
                                     '1
                                     gxc#inference-answer::t
                                     '#f)))
                              (if (eq? 'proven _%$e385128%_)
                                  '#f
                                  (if (eq? 'refuted _%$e385128%_)
                                      (let ((_%p385131%_
                                             (##direct-structure-ref
                                              _%answer385126%_
                                              '2
                                              gxc#inference-answer::t
                                              '#f)))
                                        (let ((__tmp396278
                                               (##string-append
                                                (symbol->string _%name385031%_)
                                                '" precondition is provably false"))
                                              (__tmp396277
                                               (##direct-structure-ref
                                                _%p385131%_
                                                '2
                                                gxc#inference-proof::t
                                                '#f))
                                              (__tmp396276
                                               (map gxc#inference-proof-goal
                                                    (##direct-structure-ref
                                                     _%p385131%_
                                                     '3
                                                     gxc#inference-proof::t
                                                     '#f))))
                                          (declare (not safe))
                                          (gxc#raise-compile-error
                                           __tmp396278
                                           _%expr385001%_
                                           _%goal385124%_
                                           __tmp396277
                                           __tmp396276)))
                                      '#t))))
                          (let ((_%$e385138%_ _%requires385105%_))
                            (if _%$e385138%_ _%$e385138%_ '())))))
            (if (or (not _%rewrite?385007%_)
                    (not _%requires385105%_)
                    (not _%lowering385122%_))
                _%expr385001%_
                (if (let ((__tmp396279
                           (lambda (_%goal385151%_)
                             (or (equal? _%goal385151%_ _%public385088%_)
                                 (eq? (##direct-structure-ref
                                       (let ()
                                         (##fast-call
                                          gxc#inference-query__0
                                          _%rules385021%_
                                          _%facts385005%_
                                          _%goal385151%_))
                                       '1
                                       gxc#inference-answer::t
                                       '#f)
                                      'proven)))))
                      (##fast-call andmap__0 __tmp396279 _%lowering385122%_))
                    (let* ((_%invoke385158%_
                            (cons '%#call
                                  (cons (cons '%#ref
                                              (cons (##unchecked-structure-ref
                                                     _%op385016%_
                                                     '1
                                                     '#f
                                                     '#f)
                                                    '()))
                                        _%operands385002%_)))
                           (_%raw385160%_
                            (if (##unchecked-structure-ref
                                 _%op385016%_
                                 '3
                                 '#f
                                 '#f)
                                (cons '%#begin
                                      (cons _%invoke385158%_
                                            (cons (cons '%#quote
                                                        (cons '#!void '()))
                                                  '())))
                                _%invoke385158%_)))
                      (if (null? _%remaining385141%_)
                          (let ()
                            (##fast-call
                             gxc#xform-wrap-source
                             _%raw385160%_
                             _%expr385001%_))
                          (if (or (let ((__tmp396280
                                         (lambda (_%g385164%_)
                                           (or (equal? _%g385164%_
                                                       (cons 'nonnegative
                                                             (cons _%i385036%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (equal? _%g385164%_
                                                       (cons 'before-end
                                                             (cons _%v385035%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%i385036%_ '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (##fast-call
                                     andmap__0
                                     __tmp396280
                                     _%remaining385141%_))
                                  (and (##unchecked-structure-ref
                                        _%op385016%_
                                        '3
                                        '#f
                                        '#f)
                                       (let ((_%$%domain385171385173%_
                                              (##unchecked-structure-ref
                                               (##unchecked-structure-ref
                                                _%op385016%_
                                                '2
                                                '#f
                                                '#f)
                                               '4
                                               '#f
                                               '#f)))
                                         (and _%$%domain385171385173%_
                                              (let ((_%domain385183%_
                                                     _%$%domain385171385173%_))
                                                (if (eq? _%domain385183%_
                                                         'operand)
                                                    '#f
                                                    (let ((_%payload385186%_
                                                           (cons _%domain385183%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (caddr _%args385034%_) '()))))
              (and (member _%payload385186%_ _%requires385105%_)
                   (not (member _%payload385186%_ _%remaining385141%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let* ((_%expr385189%_ _%expr385001%_)
                                     (_%raw385192%_ _%raw385160%_)
                                     (_%family385195%_
                                      (##unchecked-structure-ref
                                       _%op385016%_
                                       '2
                                       '#f
                                       '#f))
                                     (_%v385198%_ _%v385035%_)
                                     (_%i385201%_ _%i385036%_)
                                     (_%v-expr385204%_ _%v-expr385037%_)
                                     (_%i-expr385207%_ _%i-expr385038%_)
                                     (_%remaining385210%_ _%remaining385141%_)
                                     (_%family385214%_ _%family385195%_))
                                (gxc#__residual-indexed-call
                                 _%expr385189%_
                                 _%raw385192%_
                                 _%family385214%_
                                 _%v385198%_
                                 _%i385201%_
                                 _%v-expr385204%_
                                 _%i-expr385207%_
                                 _%remaining385210%_))
                              _%expr385001%_)))
                    _%expr385001%_)))))))
  (define gxc#lower-indexed-call
    (lambda (_%expr384971%_
             _%operands384972%_
             _%call384973%_
             _%op384974%_
             _%facts384975%_
             _%rules384976%_
             _%rewrite?384977%_)
      (let* ((_%op384986%_ _%op384974%_)
             (_%rules384991%_
              (let ((_g396006_ _%rules384976%_))
                (if (##structure-direct-instance-of? _g396006_ 'HashTable::t)
                    _g396006_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g396006_))))))
        (gxc#__lower-indexed-call
         _%expr384971%_
         _%operands384972%_
         _%call384973%_
         _%op384986%_
         _%facts384975%_
         _%rules384991%_
         _%rewrite?384977%_))))
  (define gxc#__with-proof-facts
    (lambda (_%self384945%_ _%facts384946%_)
      (let ((_%self384955%_ _%self384945%_))
        (if (eq? (let ()
                   (##fast-call unchecked-slot-ref _%self384955%_ 'facts))
                 _%facts384946%_)
            _%self384955%_
            (let ((_%next384967%_
                   (let () (##fast-call __struct-copy _%self384955%_))))
              (let ((__obj396007 _%next384967%_))
                (if (##structure-direct-instance-of?
                     __obj396007
                     'gxc#::proof-context::t)
                    (##unchecked-structure-set!
                     __obj396007
                     _%facts384946%_
                     '1
                     '#f
                     '#f)
                    (##fast-call
                     unchecked-slot-set!
                     __obj396007
                     'facts
                     _%facts384946%_)))
              _%next384967%_)))))
  (define gxc#with-proof-facts
    (lambda (_%self384923%_ _%facts384924%_)
      (let ((_%self384933%_ _%self384923%_))
        (gxc#__with-proof-facts _%self384933%_ _%facts384924%_))))
  (define gxc#__loop-preserves-shape?
    (lambda (_%self384879%_ _%expr384880%_ _%type384881%_)
      (let ((_%self384890%_ _%self384879%_))
        (not (let ((__tmp396282
                    (lambda (_%policy384902%_)
                      (if (let ((__tmp396283
                                 (##direct-structure-ref
                                  _%policy384902%_
                                  '1
                                  gxc#proof-effect::t
                                  '#f)))
                            (##fast-call
                             gxc#shape-affected?
                             _%type384881%_
                             __tmp396283))
                          (let* ((_%stx384904%_ _%expr384880%_)
                                 (_%policy384907%_ _%policy384902%_)
                                 (_%policy384914%_
                                  (let ((_%val384911%_ _%policy384907%_))
                                    (if (##structure-direct-instance-of?
                                         _%val384911%_
                                         'gxc#proof-effect::t)
                                        _%val384911%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (__raise-contract-violation
                                             'gerbil/compiler/optimize-proof
                                             '(proof-effect? val)
                                             _%val384911%_))
                                          '#!void)))))
                            (##fast-call
                             gxc#__apply-mentions-effect__%
                             '#f
                             _%policy384914%_
                             _%stx384904%_))
                          '#f)))
                   (__tmp396281
                    (let ()
                      (##fast-call
                       unchecked-slot-ref
                       _%self384890%_
                       'effects))))
               (##fast-call ormap__0 __tmp396282 __tmp396281))))))
  (define gxc#loop-preserves-shape?
    (lambda (_%self384856%_ _%expr384857%_ _%type384858%_)
      (let ((_%self384867%_ _%self384856%_))
        (gxc#__loop-preserves-shape?
         _%self384867%_
         _%expr384857%_
         _%type384858%_))))
  (define gxc#loop-construction-type__%
    (lambda (_%self384722%_ _%expr384723%_ _%family384724%_)
      (letrec ((_%element-type384726%_
                (lambda (_%field384728%_)
                  (let ((_%$e384819%_
                         (let* ((_%__stx395364395365%_ _%field384728%_)
                                (_%$%g384731384751%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%__stx395364395365%_)))))
                           (let ((_%__kont395366395367%_
                                  (lambda (_%$%g384733384795%_
                                           _%$%g384734384796%_)
                                    (let ()
                                      (##fast-call
                                       gxc#fresh-operand-type
                                       _%$%g384734384796%_
                                       _%$%g384733384795%_
                                       _%element-type384726%_))))
                                 (_%__kont395368395369%_ (lambda () '#f)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%__stx395364395365%_))
                                 (let ((_%$%e384735384763%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%__stx395364395365%_))))
                                   (let ((_%$%tl384737384768%_
                                          (##cdr _%$%e384735384763%_))
                                         (_%$%hd384736384766%_
                                          (##car _%$%e384735384763%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd384736384766%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#call
                                                _%$%hd384736384766%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl384737384768%_))
                                                 (let ((_%$%e384738384771%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl384737384768%_))))
                                                   (let ((_%$%tl384740384776%_
                                                          (##cdr _%$%e384738384771%_))
                                                         (_%$%hd384739384774%_
                                                          (##car _%$%e384738384771%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd384739384774%_))
                                                         (let ((_%$%e384741384779%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd384739384774%_))))
                   (let ((_%$%tl384743384784%_ (##cdr _%$%e384741384779%_))
                         (_%$%hd384742384782%_ (##car _%$%e384741384779%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd384742384782%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd384742384782%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl384743384784%_))
                                 (let ((_%$%e384744384787%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl384743384784%_))))
                                   (let ((_%$%tl384746384792%_
                                          (##cdr _%$%e384744384787%_))
                                         (_%$%hd384745384790%_
                                          (##car _%$%e384744384787%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl384746384792%_))
                                         (_%__kont395366395367%_
                                          _%$%tl384740384776%_
                                          _%$%hd384745384790%_)
                                         (_%__kont395368395369%_))))
                                 (_%__kont395368395369%_))
                             (_%__kont395368395369%_))
                         (_%__kont395368395369%_))))
                 (_%__kont395368395369%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont395368395369%_))
                                             (_%__kont395368395369%_))
                                         (_%__kont395368395369%_))))
                                 (_%__kont395368395369%_))))))
                    (if _%$e384819%_
                        _%$e384819%_
                        (let ((_%type384822%_
                               (let ()
                                 (##fast-call
                                  gxc#soft-operand-type__0
                                  _%field384728%_))))
                          (if (and (let ()
                                     (##fast-call
                                      gxc#structural-type?
                                      _%type384822%_))
                                   (not (let* ((_%self384824%_ _%self384722%_)
                                               (_%expr384827%_ _%expr384723%_)
                                               (_%type384830%_ _%type384822%_)
                                               (_%self384834%_ _%self384824%_))
                                          (gxc#__loop-preserves-shape?
                                           _%self384834%_
                                           _%expr384827%_
                                           _%type384830%_))))
                              (let ()
                                (##fast-call
                                 gxc#without-structure
                                 _%type384822%_))
                              _%type384822%_)))))))
        (let ()
          (##fast-call
           gxc#loop-spine-result
           _%expr384723%_
           _%family384724%_
           _%element-type384726%_)))))
  (define gxc#loop-construction-type__0
    (lambda (_%self384847%_ _%expr384848%_)
      (let ((_%family384850%_ '#f))
        (gxc#loop-construction-type__%
         _%self384847%_
         _%expr384848%_
         _%family384850%_))))
  (define gxc#loop-construction-type
    (lambda (_g396284_ _g396285_ #!optional (_g396286_ '#!missing-argument))
      (cond ((##eq? _g396286_ '#!missing-argument)
             (gxc#loop-construction-type__0 _g396284_ _g396285_))
            (else
             (gxc#loop-construction-type__% _g396284_ _g396285_ _g396286_)))))
  (define gxc#result-expression
    (lambda (_%rhs384648%_)
      (let* ((_%__stx395406395407%_ _%rhs384648%_)
             (_%$%g384651384667%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx395406395407%_)))))
        (let ((_%__kont395408395409%_
               (lambda (_%$%g384653384703%_)
                 (gxc#result-expression _%$%g384653384703%_)))
              (_%__kont395410395411%_ (lambda () _%rhs384648%_)))
          (if (let () (##fast-call gx#stx-pair? _%__stx395406395407%_))
              (let ((_%$%e384654384679%_
                     (let () (##fast-call gx#stx-e _%__stx395406395407%_))))
                (let ((_%$%tl384656384684%_ (##cdr _%$%e384654384679%_))
                      (_%$%hd384655384682%_ (##car _%$%e384654384679%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd384655384682%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#let-values
                             _%$%hd384655384682%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl384656384684%_))
                              (let ((_%$%e384657384687%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl384656384684%_))))
                                (let ((_%$%tl384659384692%_
                                       (##cdr _%$%e384657384687%_))
                                      (_%$%hd384658384690%_
                                       (##car _%$%e384657384687%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%hd384658384690%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl384659384692%_))
                                          (let ((_%$%e384660384695%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl384659384692%_))))
                                            (let ((_%$%tl384662384700%_
                                                   (##cdr _%$%e384660384695%_))
                                                  (_%$%hd384661384698%_
                                                   (##car _%$%e384660384695%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl384662384700%_))
                                                  (_%__kont395408395409%_
                                                   _%$%hd384661384698%_)
                                                  (_%__kont395410395411%_))))
                                          (_%__kont395410395411%_))
                                      (_%__kont395410395411%_))))
                              (_%__kont395410395411%_))
                          (_%__kont395410395411%_))
                      (_%__kont395410395411%_))))
              (_%__kont395410395411%_))))))
  (define gxc#::result-ascription::t
    (let ((__tmp396288 (list gxc#::false::t))
          (__tmp396287 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::result-ascription::t
       '::result-ascription
       __tmp396288
       '(context)
       __tmp396287
       '#f)))
  (define gxc#::result-ascription?
    (let () (##fast-call __make-class-predicate gxc#::result-ascription::t)))
  (define gxc#make-::result-ascription
    (lambda _%$args384645%_
      (##apply make-instance gxc#::result-ascription::t _%$args384645%_)))
  (define gxc#::result-ascription-context
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::result-ascription::t
       'context)))
  (define gxc#::result-ascription-context-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::result-ascription::t
       'context)))
  (define gxc#&::result-ascription-context
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::result-ascription::t
       'context)))
  (define gxc#&::result-ascription-context-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::result-ascription::t
       'context)))
  (define gxc#::result-ascription-bind-methods!
    (let ((__tmp396289
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#begin
                gxc#apply-last-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#let-values
                gxc#result-ascription-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#letrec-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#letrec*-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#if
                gxc#result-ascription-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#quote
                gxc#basic-expression-type-quote%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#begin-annotation
                gxc#result-ascription-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#call
                gxc#result-ascription-call%))
             (let () (##fast-call __seal-class! gxc#::result-ascription::t)))))
      (##fast-call make-atomic-promise __tmp396289)))
  (define gxc#apply-result-ascription__%
    (lambda (_%@@keywords384617%_ _%$%context384614384618%_ _%stx384619%_)
      (let ((_%context384622%_
             (if (eq? _%$%context384614384618%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'context:))
                 _%$%context384614384618%_)))
        (force gxc#::result-ascription-bind-methods!)
        (let* ((_%self384624%_
                (let ((__obj396009
                       (##structure gxc#::result-ascription::t '#f)))
                  (##unchecked-structure-set!
                   __obj396009
                   _%context384622%_
                   '1
                   '#f
                   '#f)
                  __obj396009))
               (__tmp396290
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self384624%_
                     _%stx384619%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp396290
           gxc#current-compile-method
           _%self384624%_)))))
  (define gxc#apply-result-ascription__@
    (letrec ((_g396292_
              (lambda (_g396293_
                       #!optional
                       (_g396295_ '#!missing-argument)
                       #!rest
                       _g396294_)
                (if (##vector? _g396293_)
                    (let _g396296_ ((_g396298_ _g396295_) (_g396299_ #f))
                      (cond ((##not (##pair? _g396298_))
                             (##apply gxc#apply-result-ascription__%
                                      #f
                                      absent-value
                                      _g396295_))
                            ((##keyword? (##car _g396298_))
                             (let _g396297_ ((_g396298_ _g396298_)
                                             (_g396291_ absent-value))
                               (if (##pair? _g396298_)
                                   (let ((_g396300_ (##car _g396298_))
                                         (_g396301_ (##cdr _g396298_)))
                                     (cond ((##not (##pair? _g396301_))
                                            (##apply keyword-dispatch
                                                     _g396293_
                                                     _g396292_
                                                     _g396295_))
                                           ((and (##eq? _g396300_ 'context:)
                                                 (##eq? _g396291_
                                                        absent-value))
                                            (_g396297_
                                             (##cdr _g396301_)
                                             (##car _g396301_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g396293_
                                                     _g396292_
                                                     _g396295_))))
                                   (if _g396299_
                                       (begin
                                         (##set-cdr! _g396299_ '())
                                         (##apply gxc#apply-result-ascription__%
                                                  #f
                                                  _g396291_
                                                  _g396295_))
                                       (gxc#apply-result-ascription__%
                                        #f
                                        _g396291_)))))
                            ((or (##eq? (##car _g396298_) '#!key)
                                 (##eq? (##car _g396298_) '#!rest))
                             (##apply keyword-dispatch
                                      _g396293_
                                      _g396292_
                                      _g396295_))
                            (else (_g396296_ (##cdr _g396298_) _g396298_))))
                    (##apply gxc#apply-result-ascription__%
                             _g396293_
                             (symbolic-table-ref
                              _g396293_
                              'context:
                              absent-value)
                             (if (##eq? _g396295_ '#!missing-argument)
                                 _g396294_
                                 (##cons _g396295_ _g396294_)))))))
      _g396292_))
  (define gxc#apply-result-ascription
    (lambda _%$%args384615384641%_
      (gxc#apply-result-ascription__@ '#(context:) _%$%args384615384641%_)))
  (define gxc#result-lambda-type
    (lambda (_%context384546%_ _%proc384547%_ _%body384548%_)
      (let ((_%$%_384549384551%_
             (##structure-instance-of? _%proc384547%_ 'gxc#!lambda::t)))
        (if _%$%_384549384551%_
            (let* ((_%_384555%_ _%$%_384549384551%_)
                   (_%$%sig384557384559%_
                    (##structure-ref _%proc384547%_ '2 gxc#!procedure::t '#f)))
              (if _%$%sig384557384559%_
                  (let* ((_%sig384562%_ _%$%sig384557384559%_)
                         (_%$%_384564384566%_
                          (not (##unchecked-structure-ref
                                _%sig384562%_
                                '6
                                '#f
                                '#f))))
                    (if _%$%_384564384566%_
                        (let* ((_%_384568%_ _%$%_384564384566%_)
                               (_%$%inferred384569384595%_
                                (let* ((_%where384571%_ _%body384548%_)
                                       (_%signature384574%_ _%sig384562%_)
                                       (_%signature384586%_
                                        _%signature384574%_))
                                  (##fast-call
                                   gxc#__optimizer-signature-return-type
                                   _%where384571%_
                                   _%signature384586%_))))
                          (if _%$%inferred384569384595%_
                              (let* ((_%inferred384597%_
                                      _%$%inferred384569384595%_)
                                     (_%shape384600%_
                                      (gxc#apply-result-ascription__%
                                       '#f
                                       _%context384546%_
                                       _%body384548%_))
                                     (_%type384602%_
                                      (if (let ()
                                            (##fast-call
                                             gxc#structural-type?
                                             _%shape384600%_))
                                          _%shape384600%_
                                          (let ()
                                            (##fast-call
                                             gxc#without-structure
                                             _%inferred384597%_))))
                                     (_%local384604%_
                                      (let ()
                                        (##fast-call
                                         __struct-copy
                                         _%sig384562%_))))
                                (##unchecked-structure-set!
                                 _%local384604%_
                                 (if _%type384602%_
                                     (let ()
                                       (##fast-call
                                        gxc#optimizer-result-type-expression
                                        _%type384602%_))
                                     '#f)
                                 '1
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 _%local384604%_
                                 (let ()
                                   (##fast-call
                                    gxc#structural-type?
                                    _%shape384600%_))
                                 '6
                                 '#f
                                 '#f)
                                (let ((__obj396010
                                       (##structure
                                        gxc#!lambda::t
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f)))
                                  (let ((__tmp396302
                                         (##structure-ref
                                          _%proc384547%_
                                          '3
                                          gxc#!lambda::t
                                          '#f)))
                                    (##fast-call
                                     gxc#!lambda:::init!__%
                                     '#f
                                     _%local384604%_
                                     __obj396010
                                     __tmp396302
                                     '#f))
                                  __obj396010))
                              '#f))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__result-ascription-let%
    (lambda (_%self384139%_ _%stx384140%_)
      (let* ((_%self384149%_ _%self384139%_)
             (_%__stx395440395441%_ _%stx384140%_)
             (_%$%g384163384226%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx395440395441%_)))))
        (let ((_%__kont395442395443%_
               (lambda (_%$%g384165384498%_
                        _%$%g384166384499%_
                        _%$%g384167384500%_)
                 (let ((_%path384529%_
                        (let ()
                          (declare (not safe))
                          (gxc#current-compile-path-type))))
                   (let ((_%$%name384530384532%_
                          (let ()
                            (##fast-call
                             gxc#proof-reference
                             _%$%g384167384500%_))))
                     (if _%$%name384530384532%_
                         (let* ((_%name384534%_ _%$%name384530384532%_)
                                (_%$%type384535384537%_
                                 (gxc#result-lambda-type
                                  (##unchecked-structure-ref
                                   _%self384149%_
                                   '1
                                   '#f
                                   '#f)
                                  (let ()
                                    (##fast-call
                                     gxc#optimizer-lookup-type
                                     _%name384534%_))
                                  _%$%g384166384499%_)))
                           (if _%$%type384535384537%_
                               (let ((_%type384539%_ _%$%type384535384537%_))
                                 (set! _%path384529%_
                                       (cons (cons _%name384534%_
                                                   _%type384539%_)
                                             _%path384529%_)))
                               '#f))
                         '#f))
                   (let ((__tmp396303
                          (lambda ()
                            (let ()
                              (##fast-call
                               gxc#compile-e__1
                               _%self384149%_
                               _%$%g384165384498%_)))))
                     (##fast-call
                      call-with-parameters__1
                      __tmp396303
                      gxc#current-compile-path-type
                      _%path384529%_)))))
              (_%__kont395444395445%_
               (lambda (_%$%g384198384294%_
                        _%$%g384199384295%_
                        _%$%g384200384296%_)
                 (let ((_%$e384350%_
                        (let ((_%facts384344%_
                               (let* ((_%self384321%_
                                       (##unchecked-structure-ref
                                        _%self384149%_
                                        '1
                                        '#f
                                        '#f))
                                      (_%id384324%_ _%$%g384200384296%_)
                                      (_%rhs384327%_ _%$%g384199384295%_)
                                      (_%facts384330%_ '())
                                      (_%self384334%_ _%self384321%_))
                                 (gxc#__bind-rhs
                                  _%self384334%_
                                  _%id384324%_
                                  _%rhs384327%_
                                  _%facts384330%_)))
                              (_%result384345%_
                               (gxc#result-expression _%$%g384198384294%_)))
                          (let ((_%$e384347%_
                                 (gxc#projected-shape
                                  _%result384345%_
                                  _%facts384344%_)))
                            (if _%$e384347%_
                                _%$e384347%_
                                (gxc#path-operand-type
                                 (##unchecked-structure-ref
                                  _%self384149%_
                                  '1
                                  '#f
                                  '#f)
                                 _%result384345%_
                                 _%facts384344%_))))))
                   (if _%$e384350%_
                       _%$e384350%_
                       (let ((_%$%name384352384354%_
                              (let ()
                                (##fast-call
                                 gxc#proof-reference
                                 _%$%g384200384296%_))))
                         (if _%$%name384352384354%_
                             (let* ((_%name384356%_ _%$%name384352384354%_)
                                    (_%$%_384357384359%_
                                     (eq? _%name384356%_
                                          (let ()
                                            (##fast-call
                                             gxc#proof-result-reference
                                             _%$%g384198384294%_)))))
                               (if _%$%_384357384359%_
                                   (let* ((_%_384361%_ _%$%_384357384359%_)
                                          (_%$%type384362384364%_
                                           (let ()
                                             (##fast-call
                                              gxc#compile-e__1
                                              _%self384149%_
                                              _%$%g384199384295%_))))
                                     (if _%$%type384362384364%_
                                         (let* ((_%type384366%_
                                                 _%$%type384362384364%_)
                                                (_%$%_384367384369%_
                                                 (let ()
                                                   (##fast-call
                                                    gxc#structural-type?
                                                    _%type384366%_))))
                                           (if _%$%_384367384369%_
                                               (let* ((_%_384371%_
                                                       _%$%_384367384369%_)
                                                      (_%$%proof384372384374%_
                                                       (##structure
                                                        gxc#inference-proof::t
                                                        (cons 'product-shape
                                                              (cons _%name384356%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%type384366%_ '())))
                _%$%g384199384295%_
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if _%$%proof384372384374%_
                                                     (let* ((_%proof384386%_
                                                             _%$%proof384372384374%_)
                                                            (_%$%out384388384408%_
                                                             (let* ((_%expr384390%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g384198384294%_)
                            (_%facts384393%_ (cons _%proof384386%_ '()))
                            (_%context384396%_
                             (##unchecked-structure-ref
                              _%self384149%_
                              '1
                              '#f
                              '#f))
                            (_%context384400%_ _%context384396%_))
                       (gxc#__transfer-proofs
                        _%expr384390%_
                        _%facts384393%_
                        _%context384400%_))))
               (if _%$%out384388384408%_
                   (let ((_%out384410%_ _%$%out384388384408%_))
                     (if (memq _%proof384386%_ _%out384410%_)
                         _%type384366%_
                         '#f))
                   '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f))
                                               '#f))
                                         '#f))
                                   '#f))
                             '#f))))))
              (_%__kont395446395447%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#apply-body-last-let-values%
                    _%self384149%_
                    _%stx384140%_)))))
          (let* ((_%__match395571395572%_
                  (lambda (_%$%e384201384238%_
                           _%$%hd384202384241%_
                           _%$%tl384203384243%_
                           _%$%e384204384246%_
                           _%$%hd384205384249%_
                           _%$%tl384206384251%_
                           _%$%e384207384254%_
                           _%$%hd384208384257%_
                           _%$%tl384209384259%_
                           _%$%e384210384262%_
                           _%$%hd384211384265%_
                           _%$%tl384212384267%_
                           _%$%e384213384270%_
                           _%$%hd384214384273%_
                           _%$%tl384215384275%_
                           _%$%e384216384278%_
                           _%$%hd384217384281%_
                           _%$%tl384218384283%_
                           _%$%e384219384286%_
                           _%$%hd384220384289%_
                           _%$%tl384221384291%_)
                    (let ((_%$%g384198384294%_ _%$%hd384220384289%_)
                          (_%$%g384199384295%_ _%$%hd384217384281%_)
                          (_%$%g384200384296%_ _%$%hd384214384273%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g384200384296%_))
                          (_%__kont395444395445%_
                           _%$%g384198384294%_
                           _%$%g384199384295%_
                           _%$%g384200384296%_)
                          (_%__kont395446395447%_)))))
                 (_%__match395559395560%_
                  (lambda (_%$%e384201384238%_
                           _%$%hd384202384241%_
                           _%$%tl384203384243%_
                           _%$%e384204384246%_
                           _%$%hd384205384249%_
                           _%$%tl384206384251%_
                           _%$%e384207384254%_
                           _%$%hd384208384257%_
                           _%$%tl384209384259%_
                           _%$%e384210384262%_
                           _%$%hd384211384265%_
                           _%$%tl384212384267%_
                           _%$%e384213384270%_
                           _%$%hd384214384273%_
                           _%$%tl384215384275%_
                           _%$%e384216384278%_
                           _%$%hd384217384281%_
                           _%$%tl384218384283%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl384218384283%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl384209384259%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl384206384251%_))
                                (let ((_%$%e384219384286%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl384206384251%_))))
                                  (let ((_%$%tl384221384291%_
                                         (##cdr _%$%e384219384286%_))
                                        (_%$%hd384220384289%_
                                         (##car _%$%e384219384286%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl384221384291%_))
                                        (_%__match395571395572%_
                                         _%$%e384201384238%_
                                         _%$%hd384202384241%_
                                         _%$%tl384203384243%_
                                         _%$%e384204384246%_
                                         _%$%hd384205384249%_
                                         _%$%tl384206384251%_
                                         _%$%e384207384254%_
                                         _%$%hd384208384257%_
                                         _%$%tl384209384259%_
                                         _%$%e384210384262%_
                                         _%$%hd384211384265%_
                                         _%$%tl384212384267%_
                                         _%$%e384213384270%_
                                         _%$%hd384214384273%_
                                         _%$%tl384215384275%_
                                         _%$%e384216384278%_
                                         _%$%hd384217384281%_
                                         _%$%tl384218384283%_
                                         _%$%e384219384286%_
                                         _%$%hd384220384289%_
                                         _%$%tl384221384291%_)
                                        (_%__kont395446395447%_))))
                                (_%__kont395446395447%_))
                            (_%__kont395446395447%_))
                        (_%__kont395446395447%_))))
                 (_%__match395521395522%_
                  (lambda (_%$%e384168384418%_
                           _%$%hd384169384421%_
                           _%$%tl384170384423%_
                           _%$%e384171384426%_
                           _%$%hd384172384429%_
                           _%$%tl384173384431%_
                           _%$%e384174384434%_
                           _%$%hd384175384437%_
                           _%$%tl384176384439%_
                           _%$%e384177384442%_
                           _%$%hd384178384445%_
                           _%$%tl384179384447%_
                           _%$%e384180384450%_
                           _%$%hd384181384453%_
                           _%$%tl384182384455%_
                           _%$%e384183384458%_
                           _%$%hd384184384461%_
                           _%$%tl384185384463%_
                           _%$%e384186384466%_
                           _%$%hd384187384469%_
                           _%$%tl384188384471%_
                           _%$%e384189384474%_
                           _%$%hd384190384477%_
                           _%$%tl384191384479%_
                           _%$%e384192384482%_
                           _%$%hd384193384485%_
                           _%$%tl384194384487%_
                           _%$%e384195384490%_
                           _%$%hd384196384493%_
                           _%$%tl384197384495%_)
                    (let ((_%$%g384165384498%_ _%$%hd384196384493%_)
                          (_%$%g384166384499%_ _%$%hd384193384485%_)
                          (_%$%g384167384500%_ _%$%hd384181384453%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g384167384500%_))
                          (_%__kont395442395443%_
                           _%$%g384165384498%_
                           _%$%g384166384499%_
                           _%$%g384167384500%_)
                          (_%__match395571395572%_
                           _%$%e384168384418%_
                           _%$%hd384169384421%_
                           _%$%tl384170384423%_
                           _%$%e384171384426%_
                           _%$%hd384172384429%_
                           _%$%tl384173384431%_
                           _%$%e384174384434%_
                           _%$%hd384175384437%_
                           _%$%tl384176384439%_
                           _%$%e384177384442%_
                           _%$%hd384178384445%_
                           _%$%tl384179384447%_
                           _%$%e384180384450%_
                           _%$%hd384181384453%_
                           _%$%tl384182384455%_
                           _%$%e384183384458%_
                           _%$%hd384184384461%_
                           _%$%tl384185384463%_
                           _%$%e384195384490%_
                           _%$%hd384196384493%_
                           _%$%tl384197384495%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx395440395441%_))
                (let ((_%$%e384168384418%_
                       (let () (##fast-call gx#stx-e _%__stx395440395441%_))))
                  (let ((_%$%tl384170384423%_ (##cdr _%$%e384168384418%_))
                        (_%$%hd384169384421%_ (##car _%$%e384168384418%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl384170384423%_))
                        (let ((_%$%e384171384426%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl384170384423%_))))
                          (let ((_%$%tl384173384431%_
                                 (##cdr _%$%e384171384426%_))
                                (_%$%hd384172384429%_
                                 (##car _%$%e384171384426%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd384172384429%_))
                                (let ((_%$%e384174384434%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd384172384429%_))))
                                  (let ((_%$%tl384176384439%_
                                         (##cdr _%$%e384174384434%_))
                                        (_%$%hd384175384437%_
                                         (##car _%$%e384174384434%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd384175384437%_))
                                        (let ((_%$%e384177384442%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd384175384437%_))))
                                          (let ((_%$%tl384179384447%_
                                                 (##cdr _%$%e384177384442%_))
                                                (_%$%hd384178384445%_
                                                 (##car _%$%e384177384442%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd384178384445%_))
                                                (let ((_%$%e384180384450%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd384178384445%_))))
                                                  (let ((_%$%tl384182384455%_
                                                         (##cdr _%$%e384180384450%_))
                                                        (_%$%hd384181384453%_
                                                         (##car _%$%e384180384450%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl384182384455%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl384179384447%_))
                                                            (let ((_%$%e384183384458%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl384179384447%_))))
                      (let ((_%$%tl384185384463%_ (##cdr _%$%e384183384458%_))
                            (_%$%hd384184384461%_ (##car _%$%e384183384458%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd384184384461%_))
                            (let ((_%$%e384186384466%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd384184384461%_))))
                              (let ((_%$%tl384188384471%_
                                     (##cdr _%$%e384186384466%_))
                                    (_%$%hd384187384469%_
                                     (##car _%$%e384186384466%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd384187384469%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#lambda
                                           _%$%hd384187384469%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl384188384471%_))
                                            (let ((_%$%e384189384474%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl384188384471%_))))
                                              (let ((_%$%tl384191384479%_
                                                     (##cdr _%$%e384189384474%_))
                                                    (_%$%hd384190384477%_
                                                     (##car _%$%e384189384474%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl384191384479%_))
                                                    (let ((_%$%e384192384482%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl384191384479%_))))
                                                      (let ((_%$%tl384194384487%_
                                                             (##cdr _%$%e384192384482%_))
                                                            (_%$%hd384193384485%_
                                                             (##car _%$%e384192384482%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl384194384487%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl384185384463%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl384176384439%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl384173384431%_))
                                (let ((_%$%e384195384490%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl384173384431%_))))
                                  (let ((_%$%tl384197384495%_
                                         (##cdr _%$%e384195384490%_))
                                        (_%$%hd384196384493%_
                                         (##car _%$%e384195384490%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl384197384495%_))
                                        (_%__match395521395522%_
                                         _%$%e384168384418%_
                                         _%$%hd384169384421%_
                                         _%$%tl384170384423%_
                                         _%$%e384171384426%_
                                         _%$%hd384172384429%_
                                         _%$%tl384173384431%_
                                         _%$%e384174384434%_
                                         _%$%hd384175384437%_
                                         _%$%tl384176384439%_
                                         _%$%e384177384442%_
                                         _%$%hd384178384445%_
                                         _%$%tl384179384447%_
                                         _%$%e384180384450%_
                                         _%$%hd384181384453%_
                                         _%$%tl384182384455%_
                                         _%$%e384183384458%_
                                         _%$%hd384184384461%_
                                         _%$%tl384185384463%_
                                         _%$%e384186384466%_
                                         _%$%hd384187384469%_
                                         _%$%tl384188384471%_
                                         _%$%e384189384474%_
                                         _%$%hd384190384477%_
                                         _%$%tl384191384479%_
                                         _%$%e384192384482%_
                                         _%$%hd384193384485%_
                                         _%$%tl384194384487%_
                                         _%$%e384195384490%_
                                         _%$%hd384196384493%_
                                         _%$%tl384197384495%_)
                                        (_%__kont395446395447%_))))
                                (_%__kont395446395447%_))
                            (_%__kont395446395447%_))
                        (_%__kont395446395447%_))
                    (_%__match395559395560%_
                     _%$%e384168384418%_
                     _%$%hd384169384421%_
                     _%$%tl384170384423%_
                     _%$%e384171384426%_
                     _%$%hd384172384429%_
                     _%$%tl384173384431%_
                     _%$%e384174384434%_
                     _%$%hd384175384437%_
                     _%$%tl384176384439%_
                     _%$%e384177384442%_
                     _%$%hd384178384445%_
                     _%$%tl384179384447%_
                     _%$%e384180384450%_
                     _%$%hd384181384453%_
                     _%$%tl384182384455%_
                     _%$%e384183384458%_
                     _%$%hd384184384461%_
                     _%$%tl384185384463%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match395559395560%_
                                                     _%$%e384168384418%_
                                                     _%$%hd384169384421%_
                                                     _%$%tl384170384423%_
                                                     _%$%e384171384426%_
                                                     _%$%hd384172384429%_
                                                     _%$%tl384173384431%_
                                                     _%$%e384174384434%_
                                                     _%$%hd384175384437%_
                                                     _%$%tl384176384439%_
                                                     _%$%e384177384442%_
                                                     _%$%hd384178384445%_
                                                     _%$%tl384179384447%_
                                                     _%$%e384180384450%_
                                                     _%$%hd384181384453%_
                                                     _%$%tl384182384455%_
                                                     _%$%e384183384458%_
                                                     _%$%hd384184384461%_
                                                     _%$%tl384185384463%_))))
                                            (_%__match395559395560%_
                                             _%$%e384168384418%_
                                             _%$%hd384169384421%_
                                             _%$%tl384170384423%_
                                             _%$%e384171384426%_
                                             _%$%hd384172384429%_
                                             _%$%tl384173384431%_
                                             _%$%e384174384434%_
                                             _%$%hd384175384437%_
                                             _%$%tl384176384439%_
                                             _%$%e384177384442%_
                                             _%$%hd384178384445%_
                                             _%$%tl384179384447%_
                                             _%$%e384180384450%_
                                             _%$%hd384181384453%_
                                             _%$%tl384182384455%_
                                             _%$%e384183384458%_
                                             _%$%hd384184384461%_
                                             _%$%tl384185384463%_))
                                        (_%__match395559395560%_
                                         _%$%e384168384418%_
                                         _%$%hd384169384421%_
                                         _%$%tl384170384423%_
                                         _%$%e384171384426%_
                                         _%$%hd384172384429%_
                                         _%$%tl384173384431%_
                                         _%$%e384174384434%_
                                         _%$%hd384175384437%_
                                         _%$%tl384176384439%_
                                         _%$%e384177384442%_
                                         _%$%hd384178384445%_
                                         _%$%tl384179384447%_
                                         _%$%e384180384450%_
                                         _%$%hd384181384453%_
                                         _%$%tl384182384455%_
                                         _%$%e384183384458%_
                                         _%$%hd384184384461%_
                                         _%$%tl384185384463%_))
                                    (_%__match395559395560%_
                                     _%$%e384168384418%_
                                     _%$%hd384169384421%_
                                     _%$%tl384170384423%_
                                     _%$%e384171384426%_
                                     _%$%hd384172384429%_
                                     _%$%tl384173384431%_
                                     _%$%e384174384434%_
                                     _%$%hd384175384437%_
                                     _%$%tl384176384439%_
                                     _%$%e384177384442%_
                                     _%$%hd384178384445%_
                                     _%$%tl384179384447%_
                                     _%$%e384180384450%_
                                     _%$%hd384181384453%_
                                     _%$%tl384182384455%_
                                     _%$%e384183384458%_
                                     _%$%hd384184384461%_
                                     _%$%tl384185384463%_))))
                            (_%__match395559395560%_
                             _%$%e384168384418%_
                             _%$%hd384169384421%_
                             _%$%tl384170384423%_
                             _%$%e384171384426%_
                             _%$%hd384172384429%_
                             _%$%tl384173384431%_
                             _%$%e384174384434%_
                             _%$%hd384175384437%_
                             _%$%tl384176384439%_
                             _%$%e384177384442%_
                             _%$%hd384178384445%_
                             _%$%tl384179384447%_
                             _%$%e384180384450%_
                             _%$%hd384181384453%_
                             _%$%tl384182384455%_
                             _%$%e384183384458%_
                             _%$%hd384184384461%_
                             _%$%tl384185384463%_))))
                    (_%__kont395446395447%_))
                (_%__kont395446395447%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont395446395447%_))))
                                        (_%__kont395446395447%_))))
                                (_%__kont395446395447%_))))
                        (_%__kont395446395447%_))))
                (_%__kont395446395447%_)))))))
  (define gxc#result-ascription-let%
    (lambda (_%self384117%_ _%stx384118%_)
      (let ((_%self384127%_ _%self384117%_))
        (gxc#__result-ascription-let% _%self384127%_ _%stx384118%_))))
  (define gxc#__result-ascription-if%
    (lambda (_%self384076%_ _%stx384077%_)
      (let* ((_%self384086%_ _%self384076%_)
             (_%self384098%_
              (##unchecked-structure-ref _%self384086%_ '1 '#f '#f))
             (_%stx384101%_ _%stx384077%_)
             (_%facts384104%_ '())
             (_%self384108%_ _%self384098%_))
        (gxc#__conditional-operand-type
         _%self384108%_
         _%stx384101%_
         _%facts384104%_))))
  (define gxc#result-ascription-if%
    (lambda (_%self384054%_ _%stx384055%_)
      (let ((_%self384064%_ _%self384054%_))
        (gxc#__result-ascription-if% _%self384064%_ _%stx384055%_))))
  (define gxc#optional-spine
    (lambda (_%stx384031%_ _%longer384032%_ _%shorter384033%_)
      (let ((_%$%_384034384036%_
             (##structure-instance-of? _%longer384032%_ 'gxc#!application::t)))
        (if _%$%_384034384036%_
            (let* ((_%_384040%_ _%$%_384034384036%_)
                   (_%$%rule384042384044%_
                    (let ((__tmp396304
                           (##structure-ref
                            _%longer384032%_
                            '2
                            gxc#!application::t
                            '#f)))
                      (##fast-call
                       gxc#structural-rule
                       __tmp396304
                       'spine-extension))))
              (if _%$%rule384042384044%_
                  (let* ((_%rule384046%_ _%$%rule384042384044%_)
                         (_%$%_384047384049%_
                          (eq? (cadr (##structure-ref
                                      _%longer384032%_
                                      '4
                                      gxc#!application::t
                                      '#f))
                               _%shorter384033%_)))
                    (if _%$%_384047384049%_
                        (let* ((_%_384051%_ _%$%_384047384049%_)
                               (__tmp396305 (car _%rule384046%_)))
                          (##fast-call
                           gxc#structural-view
                           _%stx384031%_
                           _%longer384032%_
                           __tmp396305))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__conditional-operand-type
    (lambda (_%self383893%_ _%stx383894%_ _%facts383895%_)
      (let* ((_%self383904%_ _%self383893%_)
             (_%$%g383916383937%_
              (lambda (_%$%g383917383934%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g383917383934%_))))
             (_%$%g383915384028%_
              (lambda (_%$%g383917383940%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g383917383940%_))
                    (let ((_%$%e383921383942%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g383917383940%_))))
                      (let ((_%$%hd383922383945%_ (##car _%$%e383921383942%_))
                            (_%$%tl383923383947%_ (##cdr _%$%e383921383942%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl383923383947%_))
                            (let ((_%$%e383924383950%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl383923383947%_))))
                              (let ((_%$%hd383925383953%_
                                     (##car _%$%e383924383950%_))
                                    (_%$%tl383926383955%_
                                     (##cdr _%$%e383924383950%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl383926383955%_))
                                    (let ((_%$%e383927383958%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl383926383955%_))))
                                      (let ((_%$%hd383928383961%_
                                             (##car _%$%e383927383958%_))
                                            (_%$%tl383929383963%_
                                             (##cdr _%$%e383927383958%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl383929383963%_))
                                            (let ((_%$%e383930383966%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl383929383963%_))))
                                              (let ((_%$%hd383931383969%_
                                                     (##car _%$%e383930383966%_))
                                                    (_%$%tl383932383971%_
                                                     (##cdr _%$%e383930383966%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl383932383971%_))
                                                    (let ((_g396306_
                                                           (let ((_%val383994%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp396307
                                 (let ()
                                   (##fast-call
                                    unchecked-slot-ref
                                    _%self383904%_
                                    'split))))
                            (declare (not safe))
                            (__tmp396307
                             _%$%hd383925383953%_
                             _%facts383895%_))))
                     (if (and (##fx= (if (##values? _%val383994%_)
                                         (##values-length _%val383994%_)
                                         '1)
                                     '2)
                              (let ((_%val383999%_
                                     (let ()
                                       (##fast-call
                                        values-ref
                                        _%val383994%_
                                        '0))))
                                (or (not _%val383999%_)
                                    (let ()
                                      (##fast-call
                                       list-of?__1
                                       gxc#inference-proof?
                                       _%val383999%_))))
                              (let ((_%val384006%_
                                     (let ()
                                       (##fast-call
                                        values-ref
                                        _%val383994%_
                                        '1))))
                                (or (not _%val384006%_)
                                    (let ()
                                      (##fast-call
                                       list-of?__1
                                       gxc#inference-proof?
                                       _%val384006%_)))))
                         _%val383994%_
                         (begin
                           (let ()
                             (declare (not safe))
                             (__raise-contract-violation
                              'gerbil/compiler/optimize-proof
                              '((lambda (val)
                                  (and (fx= (values-count val) 2)
                                       ((lambda (val)
                                          (or (not val)
                                              ((lambda (val)
                                                 (and (true val)
                                                      (list-of?
                                                       inference-proof?
                                                       val)))
                                               val)))
                                        (values-ref val 0))
                                       ((lambda (val)
                                          (or (not val)
                                              ((lambda (val)
                                                 (and (true val)
                                                      (list-of?
                                                       inference-proof?
                                                       val)))
                                               val)))
                                        (values-ref val 1))))
                                val)
                              _%val383994%_))
                           '#!void)))))
              (begin
                #!void
                (let ((_%then384013%_ (##values-ref _g396306_ 0))
                      (_%else384014%_ (##values-ref _g396306_ 1)))
                  (let ((_%a384016%_
                         (if _%then384013%_
                             (gxc#path-operand-type
                              _%self383904%_
                              _%$%hd383928383961%_
                              _%then384013%_)
                             (let ((__obj396011
                                    (##structure gxc#!abort::t '#f)))
                               (let ()
                                 (##fast-call gxc#!abort:::init! __obj396011))
                               __obj396011)))
                        (_%b384017%_
                         (if _%else384014%_
                             (gxc#path-operand-type
                              _%self383904%_
                              _%$%hd383931383969%_
                              _%else384014%_)
                             (let ((__obj396012
                                    (##structure gxc#!abort::t '#f)))
                               (let ()
                                 (##fast-call gxc#!abort:::init! __obj396012))
                               __obj396012))))
                    (if _%a384016%_
                        (if _%b384017%_
                            (if (or (let ()
                                      (##fast-call
                                       gxc#structural-type?
                                       _%a384016%_))
                                    (let ()
                                      (##fast-call
                                       gxc#structural-type?
                                       _%b384017%_)))
                                (let ((_%$e384022%_
                                       (gxc#optional-spine
                                        _%stx383894%_
                                        _%a384016%_
                                        _%b384017%_)))
                                  (if _%$e384022%_
                                      _%$e384022%_
                                      (let ((_%$e384025%_
                                             (gxc#optional-spine
                                              _%stx383894%_
                                              _%b384017%_
                                              _%a384016%_)))
                                        (if _%$e384025%_
                                            _%$e384025%_
                                            (let ((__tmp396308
                                                   (cons _%a384016%_
                                                         (cons _%b384017%_
                                                               '()))))
                                              (##fast-call
                                               gxc#union-type
                                               __tmp396308))))))
                                (let ()
                                  (##fast-call
                                   gxc#greatest-common-type
                                   _%stx383894%_
                                   _%a384016%_
                                   _%b384017%_)))
                            '#f)
                        '#f)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g383916383937%_
                                                       _%$%g383917383940%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g383916383937%_
                                               _%$%g383917383940%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g383916383937%_
                                       _%$%g383917383940%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g383916383937%_ _%$%g383917383940%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g383916383937%_ _%$%g383917383940%_))))))
        (declare (not safe))
        (_%$%g383915384028%_ _%stx383894%_))))
  (define gxc#conditional-operand-type
    (lambda (_%self383870%_ _%stx383871%_ _%facts383872%_)
      (let ((_%self383881%_ _%self383870%_))
        (gxc#__conditional-operand-type
         _%self383881%_
         _%stx383871%_
         _%facts383872%_))))
  (define gxc#result-operand-type
    (lambda (_%context383790%_ _%expr383791%_)
      (let* ((_%type383793%_
              (let ()
                (##fast-call gxc#apply-basic-expression-type _%expr383791%_)))
             (_%__stx395574395575%_ _%expr383791%_)
             (_%$%g383796383812%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx395574395575%_)))))
        (let ((_%__kont395576395577%_
               (lambda (_%$%g383798383848%_)
                 (let ((_%$e383864%_
                        (gxc#result-lambda-type
                         _%context383790%_
                         (let ()
                           (##fast-call
                            gxc#procedure-operand-type
                            _%expr383791%_
                            _%type383793%_))
                         _%$%g383798383848%_)))
                   (if _%$e383864%_ _%$e383864%_ _%type383793%_))))
              (_%__kont395578395579%_ (lambda () _%type383793%_)))
          (if (let () (##fast-call gx#stx-pair? _%__stx395574395575%_))
              (let ((_%$%e383799383824%_
                     (let () (##fast-call gx#stx-e _%__stx395574395575%_))))
                (let ((_%$%tl383801383829%_ (##cdr _%$%e383799383824%_))
                      (_%$%hd383800383827%_ (##car _%$%e383799383824%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd383800383827%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#lambda
                             _%$%hd383800383827%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl383801383829%_))
                              (let ((_%$%e383802383832%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl383801383829%_))))
                                (let ((_%$%tl383804383837%_
                                       (##cdr _%$%e383802383832%_))
                                      (_%$%hd383803383835%_
                                       (##car _%$%e383802383832%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl383804383837%_))
                                      (let ((_%$%e383805383840%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl383804383837%_))))
                                        (let ((_%$%tl383807383845%_
                                               (##cdr _%$%e383805383840%_))
                                              (_%$%hd383806383843%_
                                               (##car _%$%e383805383840%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl383807383845%_))
                                              (_%__kont395576395577%_
                                               _%$%hd383806383843%_)
                                              (_%__kont395578395579%_))))
                                      (_%__kont395578395579%_))))
                              (_%__kont395578395579%_))
                          (_%__kont395578395579%_))
                      (_%__kont395578395579%_))))
              (_%__kont395578395579%_))))))
  (define gxc#__result-ascription-call%
    (lambda (_%self383667%_ _%stx383668%_)
      (let* ((_%self383677%_ _%self383667%_)
             (_%__stx395606395607%_ _%stx383668%_)
             (_%$%g383690383710%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx395606395607%_)))))
        (let ((_%__kont395608395609%_
               (lambda (_%$%g383692383754%_ _%$%g383693383755%_)
                 (let ((_%$e383777%_
                        (let ((__tmp396309
                               (lambda (_%$%g383772383774%_)
                                 (gxc#result-operand-type
                                  (##unchecked-structure-ref
                                   _%self383677%_
                                   '1
                                   '#f
                                   '#f)
                                  _%$%g383772383774%_))))
                          (##fast-call
                           gxc#declared-call-result__%
                           _%$%g383693383755%_
                           _%$%g383692383754%_
                           __tmp396309))))
                   (if _%$e383777%_
                       _%$e383777%_
                       (let ((_%$e383784%_
                              (if (let ()
                                    (##fast-call
                                     gxc#mutable-binding?
                                     _%$%g383693383755%_))
                                  '#f
                                  (let ((__tmp396310
                                         (lambda (_%$%g383779383781%_)
                                           (gxc#path-operand-type
                                            (##unchecked-structure-ref
                                             _%self383677%_
                                             '1
                                             '#f
                                             '#f)
                                            _%$%g383779383781%_
                                            '()))))
                                    (##fast-call
                                     gxc#apply-call-result-rule__%
                                     _%stx383668%_
                                     _%$%g383693383755%_
                                     _%$%g383692383754%_
                                     __tmp396310)))))
                         (if _%$e383784%_
                             _%$e383784%_
                             (let ()
                               (##fast-call
                                gxc#fresh-operand-type
                                _%$%g383693383755%_
                                _%$%g383692383754%_
                                gxc#soft-operand-type))))))))
              (_%__kont395610395611%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx395606395607%_))
              (let ((_%$%e383694383722%_
                     (let () (##fast-call gx#stx-e _%__stx395606395607%_))))
                (let ((_%$%tl383696383727%_ (##cdr _%$%e383694383722%_))
                      (_%$%hd383695383725%_ (##car _%$%e383694383722%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl383696383727%_))
                      (let ((_%$%e383697383730%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl383696383727%_))))
                        (let ((_%$%tl383699383735%_
                               (##cdr _%$%e383697383730%_))
                              (_%$%hd383698383733%_
                               (##car _%$%e383697383730%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd383698383733%_))
                              (let ((_%$%e383700383738%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd383698383733%_))))
                                (let ((_%$%tl383702383743%_
                                       (##cdr _%$%e383700383738%_))
                                      (_%$%hd383701383741%_
                                       (##car _%$%e383700383738%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd383701383741%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd383701383741%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl383702383743%_))
                                              (let ((_%$%e383703383746%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl383702383743%_))))
                                                (let ((_%$%tl383705383751%_
                                                       (##cdr _%$%e383703383746%_))
                                                      (_%$%hd383704383749%_
                                                       (##car _%$%e383703383746%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl383705383751%_))
                                                      (_%__kont395608395609%_
                                                       _%$%tl383699383735%_
                                                       _%$%hd383704383749%_)
                                                      (_%__kont395610395611%_))))
                                              (_%__kont395610395611%_))
                                          (_%__kont395610395611%_))
                                      (_%__kont395610395611%_))))
                              (_%__kont395610395611%_))))
                      (_%__kont395610395611%_))))
              (_%__kont395610395611%_))))))
  (define gxc#result-ascription-call%
    (lambda (_%self383645%_ _%stx383646%_)
      (let ((_%self383655%_ _%self383645%_))
        (gxc#__result-ascription-call% _%self383655%_ _%stx383646%_))))
  (define gxc#__result-ascription-annotation%
    (lambda (_%self383429%_ _%stx383430%_)
      (let* ((_%self383439%_ _%self383429%_)
             (_%__stx395644395645%_ _%stx383430%_)
             (_%$%g383453383495%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx395644395645%_)))))
        (let ((_%__kont395646395647%_
               (lambda (_%$%g383455383629%_)
                 (gxc#loop-construction-type__0
                  (##unchecked-structure-ref _%self383439%_ '1 '#f '#f)
                  _%$%g383455383629%_)))
              (_%__kont395648395649%_
               (lambda (_%$%g383465383583%_)
                 (let ((__tmp396311
                        (cons (let ()
                                (##fast-call gx#datum->syntax__0 '#f '@type))
                              (cons _%$%g383465383583%_ '()))))
                   (##fast-call
                    gxc#basic-expression-type-annotation-typedecl
                    _%stx383430%_
                    __tmp396311))))
              (_%__kont395650395651%_
               (lambda (_%$%g383481383524%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self383439%_
                    _%$%g383481383524%_)))))
          (let* ((_%__match395725395726%_
                  (lambda (_%$%e383482383500%_
                           _%$%hd383483383503%_
                           _%$%tl383484383505%_
                           _%$%e383485383508%_
                           _%$%hd383486383511%_
                           _%$%tl383487383513%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl383487383513%_))
                        (let ((_%$%e383488383516%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl383487383513%_))))
                          (let ((_%$%tl383490383521%_
                                 (##cdr _%$%e383488383516%_))
                                (_%$%hd383489383519%_
                                 (##car _%$%e383488383516%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl383490383521%_))
                                (_%__kont395650395651%_ _%$%hd383489383519%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g383453383495%_)))))
                        (let () (declare (not safe)) (_%$%g383453383495%_)))))
                 (_%__match395687395688%_
                  (lambda (_%$%e383466383543%_
                           _%$%hd383467383546%_
                           _%$%tl383468383548%_
                           _%$%e383469383551%_
                           _%$%hd383470383554%_
                           _%$%tl383471383556%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd383470383554%_))
                        (let ((_%$%e383472383559%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd383470383554%_))))
                          (let ((_%$%tl383474383564%_
                                 (##cdr _%$%e383472383559%_))
                                (_%$%hd383473383562%_
                                 (##car _%$%e383472383559%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd383473383562%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '@type
                                       _%$%hd383473383562%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl383474383564%_))
                                        (let ((_%$%e383475383567%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl383474383564%_))))
                                          (let ((_%$%tl383477383572%_
                                                 (##cdr _%$%e383475383567%_))
                                                (_%$%hd383476383570%_
                                                 (##car _%$%e383475383567%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl383477383572%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl383471383556%_))
                                                    (let ((_%$%e383478383575%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl383471383556%_))))
                                                      (let ((_%$%tl383480383580%_
                                                             (##cdr _%$%e383478383575%_))
                                                            (_%$%hd383479383578%_
                                                             (##car _%$%e383478383575%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl383480383580%_))
                                                            (_%__kont395648395649%_
                                                             _%$%hd383476383570%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g383453383495%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g383453383495%_)))
                                                (_%__match395725395726%_
                                                 _%$%e383466383543%_
                                                 _%$%hd383467383546%_
                                                 _%$%tl383468383548%_
                                                 _%$%e383469383551%_
                                                 _%$%hd383470383554%_
                                                 _%$%tl383471383556%_))))
                                        (_%__match395725395726%_
                                         _%$%e383466383543%_
                                         _%$%hd383467383546%_
                                         _%$%tl383468383548%_
                                         _%$%e383469383551%_
                                         _%$%hd383470383554%_
                                         _%$%tl383471383556%_))
                                    (_%__match395725395726%_
                                     _%$%e383466383543%_
                                     _%$%hd383467383546%_
                                     _%$%tl383468383548%_
                                     _%$%e383469383551%_
                                     _%$%hd383470383554%_
                                     _%$%tl383471383556%_))
                                (_%__match395725395726%_
                                 _%$%e383466383543%_
                                 _%$%hd383467383546%_
                                 _%$%tl383468383548%_
                                 _%$%e383469383551%_
                                 _%$%hd383470383554%_
                                 _%$%tl383471383556%_))))
                        (_%__match395725395726%_
                         _%$%e383466383543%_
                         _%$%hd383467383546%_
                         _%$%tl383468383548%_
                         _%$%e383469383551%_
                         _%$%hd383470383554%_
                         _%$%tl383471383556%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx395644395645%_))
                (let ((_%$%e383456383605%_
                       (let () (##fast-call gx#stx-e _%__stx395644395645%_))))
                  (let ((_%$%tl383458383610%_ (##cdr _%$%e383456383605%_))
                        (_%$%hd383457383608%_ (##car _%$%e383456383605%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl383458383610%_))
                        (let ((_%$%e383459383613%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl383458383610%_))))
                          (let ((_%$%tl383461383618%_
                                 (##cdr _%$%e383459383613%_))
                                (_%$%hd383460383616%_
                                 (##car _%$%e383459383613%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd383460383616%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '@loop
                                       _%$%hd383460383616%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl383461383618%_))
                                        (let ((_%$%e383462383621%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl383461383618%_))))
                                          (let ((_%$%tl383464383626%_
                                                 (##cdr _%$%e383462383621%_))
                                                (_%$%hd383463383624%_
                                                 (##car _%$%e383462383621%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl383464383626%_))
                                                (_%__kont395646395647%_
                                                 _%$%hd383463383624%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g383453383495%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g383453383495%_)))
                                    (_%__match395725395726%_
                                     _%$%e383456383605%_
                                     _%$%hd383457383608%_
                                     _%$%tl383458383610%_
                                     _%$%e383459383613%_
                                     _%$%hd383460383616%_
                                     _%$%tl383461383618%_))
                                (_%__match395687395688%_
                                 _%$%e383456383605%_
                                 _%$%hd383457383608%_
                                 _%$%tl383458383610%_
                                 _%$%e383459383613%_
                                 _%$%hd383460383616%_
                                 _%$%tl383461383618%_))))
                        (let () (declare (not safe)) (_%$%g383453383495%_)))))
                (let () (declare (not safe)) (_%$%g383453383495%_))))))))
  (define gxc#result-ascription-annotation%
    (lambda (_%self383407%_ _%stx383408%_)
      (let ((_%self383417%_ _%self383407%_))
        (gxc#__result-ascription-annotation% _%self383417%_ _%stx383408%_))))
  (define gxc#__proof-operand-context
    (lambda (_%self383320%_ _%operands383321%_)
      (let* ((_%self383330%_ _%self383320%_)
             (_%entry383345%_
              (let ((_%$e383342%_
                     (let ()
                       (##fast-call
                        unchecked-slot-ref
                        _%self383330%_
                        'facts))))
                (if _%$e383342%_ _%$e383342%_ '())))
             (_%facts383363%_
              (if (let ()
                    (##fast-call
                     andmap__0
                     gxc#atomic-operand?
                     _%operands383321%_))
                  _%entry383345%_
                  (let* ((_%context383347%_ _%self383330%_)
                         (_%facts383350%_ _%entry383345%_)
                         (_%context383354%_ _%context383347%_))
                    (gxc#__before-opaque-operation
                     _%context383354%_
                     _%facts383350%_))))
             (_%self383366%_ _%self383330%_)
             (_%facts383397%_
              (let ((__tmp396314
                     (let ()
                       (##fast-call
                        unchecked-slot-ref
                        _%self383330%_
                        'effects)))
                    (__tmp396312
                     (lambda (_%policy383369%_)
                       (let ((__tmp396313
                              (lambda (_%$%g383370383372%_)
                                (let* ((_%stx383375%_ _%$%g383370383372%_)
                                       (_%policy383378%_ _%policy383369%_)
                                       (_%policy383385%_
                                        (let ((_%val383382%_ _%policy383378%_))
                                          (if (##structure-direct-instance-of?
                                               _%val383382%_
                                               'gxc#proof-effect::t)
                                              _%val383382%_
                                              (begin
                                                (let ()
                                                  (declare (not safe))
                                                  (__raise-contract-violation
                                                   'gerbil/compiler/optimize-proof
                                                   '(proof-effect? val)
                                                   _%val383382%_))
                                                '#!void)))))
                                  (##fast-call
                                   gxc#__apply-mentions-effect__%
                                   '#f
                                   _%policy383385%_
                                   _%stx383375%_)))))
                         (##fast-call
                          ormap__0
                          __tmp396313
                          _%operands383321%_)))))
                (##fast-call
                 gxc#invalidate-proof-facts
                 _%facts383363%_
                 __tmp396314
                 __tmp396312)))
             (_%self383401%_ _%self383366%_))
        (gxc#__with-proof-facts _%self383401%_ _%facts383397%_))))
  (define gxc#proof-operand-context
    (lambda (_%self383298%_ _%operands383299%_)
      (let ((_%self383308%_ _%self383298%_))
        (gxc#__proof-operand-context _%self383308%_ _%operands383299%_))))
  (define gxc#path-reference-type
    (lambda (_%id383201%_ _%facts383202%_ _%nominal?383203%_)
      (let ((_%$%name383204383206%_
             (let () (##fast-call gxc#proof-reference _%id383201%_))))
        (if _%$%name383204383206%_
            (let* ((_%name383208%_ _%$%name383204383206%_)
                   (_%source383210%_
                    (let ()
                      (##fast-call
                       gxc#proof-alias
                       _%name383208%_
                       _%facts383202%_)))
                   (__tmp396315
                    (lambda (_%p383212%_)
                      (let* ((_%$%g383213383233%_
                              (##direct-structure-ref
                               _%p383212%_
                               '1
                               gxc#inference-proof::t
                               '#f))
                             (_%$%else383216383241%_ (lambda () '#f)))
                        (let ((_%$%K383225383276%_
                               (lambda (_%type383273%_ _%id383274%_)
                                 (if (eq? _%id383274%_ _%source383210%_)
                                     _%type383273%_
                                     '#f)))
                              (_%$%K383218383248%_
                               (lambda (_%type383245%_ _%id383246%_)
                                 (if _%nominal?383203%_
                                     (if (eq? _%id383246%_ _%source383210%_)
                                         _%type383245%_
                                         '#f)
                                     '#f))))
                          (if (pair? _%$%g383213383233%_)
                              (let ((_%$%tl383227383281%_
                                     (##cdr _%$%g383213383233%_))
                                    (_%$%hd383226383279%_
                                     (##car _%$%g383213383233%_)))
                                (if (##eq? _%$%hd383226383279%_ 'product-shape)
                                    (if (pair? _%$%tl383227383281%_)
                                        (let ((_%$%tl383229383286%_
                                               (##cdr _%$%tl383227383281%_))
                                              (_%$%hd383228383284%_
                                               (##car _%$%tl383227383281%_)))
                                          (if (pair? _%$%tl383229383286%_)
                                              (let ((_%$%tl383231383293%_
                                                     (##cdr _%$%tl383229383286%_))
                                                    (_%$%hd383230383291%_
                                                     (##car _%$%tl383229383286%_)))
                                                (if (null? _%$%tl383231383293%_)
                                                    (let ((_%id383289%_
                                                           _%$%hd383228383284%_)
                                                          (_%type383296%_
                                                           _%$%hd383230383291%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K383225383276%_
                                                         _%type383296%_
                                                         _%id383289%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else383216383241%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else383216383241%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else383216383241%_)))
                                    (if (##eq? _%$%hd383226383279%_
                                               'nominal-type)
                                        (if (pair? _%$%tl383227383281%_)
                                            (let ((_%$%tl383222383258%_
                                                   (##cdr _%$%tl383227383281%_))
                                                  (_%$%hd383221383256%_
                                                   (##car _%$%tl383227383281%_)))
                                              (if (pair? _%$%tl383222383258%_)
                                                  (let ((_%$%tl383224383265%_
                                                         (##cdr _%$%tl383222383258%_))
                                                        (_%$%hd383223383263%_
                                                         (##car _%$%tl383222383258%_)))
                                                    (if (null? _%$%tl383224383265%_)
                                                        (let ((_%id383261%_
                                                               _%$%hd383221383256%_)
                                                              (_%type383268%_
                                                               _%$%hd383223383263%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K383218383248%_
                                                             _%type383268%_
                                                             _%id383261%_)))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else383216383241%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else383216383241%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else383216383241%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else383216383241%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%else383216383241%_))))))))
              (##fast-call ormap__0 __tmp396315 _%facts383202%_))
            '#f))))
  (define gxc#projected-shape
    (lambda (_%expr383017%_ _%facts383018%_)
      (let* ((_%__stx395795395796%_ _%expr383017%_)
             (_%$%g383021383044%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx395795395796%_)))))
        (let ((_%__kont395797395798%_
               (lambda (_%$%g383023383096%_ _%$%g383024383097%_)
                 (let ((_%$%name383116383118%_
                        (let ()
                          (##fast-call
                           gxc#proof-operator
                           _%$%g383024383097%_))))
                   (if _%$%name383116383118%_
                       (let* ((_%name383120%_ _%$%name383116383118%_)
                              (_%$%decl383121383123%_
                               (let ()
                                 (##fast-call
                                  gxc#structural-rule
                                  _%name383120%_
                                  'project-path))))
                         (if _%$%decl383121383123%_
                             (let* ((_%decl383125%_ _%$%decl383121383123%_)
                                    (_%$%source383126383190%_
                                     (let* ((_%__stx395769395770%_
                                             _%$%g383023383096%_)
                                            (_%$%g383129383142%_
                                             (lambda ()
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%__stx395769395770%_)))))
                                       (let ((_%__kont395771395772%_
                                              (lambda (_%$%g383131383170%_)
                                                (gxc#path-reference-type
                                                 _%$%g383131383170%_
                                                 _%facts383018%_
                                                 '#f)))
                                             (_%__kont395773395774%_
                                              (lambda ()
                                                (gxc#projected-shape
                                                 _%$%g383023383096%_
                                                 _%facts383018%_))))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%__stx395769395770%_))
                                             (let ((_%$%e383132383154%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%__stx395769395770%_))))
                                               (let ((_%$%tl383134383159%_
                                                      (##cdr _%$%e383132383154%_))
                                                     (_%$%hd383133383157%_
                                                      (##car _%$%e383132383154%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd383133383157%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#ref
                                                            _%$%hd383133383157%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl383134383159%_))
                                                             (let ((_%$%e383135383162%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl383134383159%_))))
                       (let ((_%$%tl383137383167%_ (##cdr _%$%e383135383162%_))
                             (_%$%hd383136383165%_
                              (##car _%$%e383135383162%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl383137383167%_))
                             (_%__kont395771395772%_ _%$%hd383136383165%_)
                             (_%__kont395773395774%_))))
                     (_%__kont395773395774%_))
                 (_%__kont395773395774%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont395773395774%_))))
                                             (_%__kont395773395774%_))))))
                               (if _%$%source383126383190%_
                                   (let* ((_%source383192%_
                                           _%$%source383126383190%_)
                                          (__tmp396316
                                           (lambda (_%result383195%_
                                                    _%_383196%_)
                                             _%result383195%_)))
                                     (##fast-call
                                      gxc#project-path
                                      _%$%g383024383097%_
                                      _%decl383125%_
                                      _%source383192%_
                                      __tmp396316))
                                   '#f))
                             '#f))
                       '#f))))
              (_%__kont395799395800%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx395795395796%_))
              (let ((_%$%e383025383056%_
                     (let () (##fast-call gx#stx-e _%__stx395795395796%_))))
                (let ((_%$%tl383027383061%_ (##cdr _%$%e383025383056%_))
                      (_%$%hd383026383059%_ (##car _%$%e383025383056%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd383026383059%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#call
                             _%$%hd383026383059%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl383027383061%_))
                              (let ((_%$%e383028383064%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl383027383061%_))))
                                (let ((_%$%tl383030383069%_
                                       (##cdr _%$%e383028383064%_))
                                      (_%$%hd383029383067%_
                                       (##car _%$%e383028383064%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%hd383029383067%_))
                                      (let ((_%$%e383031383072%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%hd383029383067%_))))
                                        (let ((_%$%tl383033383077%_
                                               (##cdr _%$%e383031383072%_))
                                              (_%$%hd383032383075%_
                                               (##car _%$%e383031383072%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd383032383075%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#ref
                                                     _%$%hd383032383075%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl383033383077%_))
                                                      (let ((_%$%e383034383080%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl383033383077%_))))
                                                        (let ((_%$%tl383036383085%_
                                                               (##cdr _%$%e383034383080%_))
                                                              (_%$%hd383035383083%_
                                                               (##car _%$%e383034383080%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl383036383085%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl383030383069%_))
                          (let ((_%$%e383037383088%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl383030383069%_))))
                            (let ((_%$%tl383039383093%_
                                   (##cdr _%$%e383037383088%_))
                                  (_%$%hd383038383091%_
                                   (##car _%$%e383037383088%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl383039383093%_))
                                  (_%__kont395797395798%_
                                   _%$%hd383038383091%_
                                   _%$%hd383035383083%_)
                                  (_%__kont395799395800%_))))
                          (_%__kont395799395800%_))
                      (_%__kont395799395800%_))))
              (_%__kont395799395800%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont395799395800%_))
                                              (_%__kont395799395800%_))))
                                      (_%__kont395799395800%_))))
                              (_%__kont395799395800%_))
                          (_%__kont395799395800%_))
                      (_%__kont395799395800%_))))
              (_%__kont395799395800%_))))))
  (define gxc#bind-projection
    (lambda (_%id382989%_ _%rhs382990%_ _%facts382991%_)
      (let ((_%$e383014%_
             (let ((_%$%_382992382994%_ (pair? _%facts382991%_)))
               (if _%$%_382992382994%_
                   (let* ((_%_382996%_ _%$%_382992382994%_)
                          (_%$%shape382997382999%_
                           (gxc#projected-shape
                            _%rhs382990%_
                            _%facts382991%_)))
                     (if _%$%shape382997382999%_
                         (let* ((_%shape383001%_ _%$%shape382997382999%_)
                                (_%$%_383002383004%_
                                 (let ()
                                   (##fast-call
                                    gxc#structural-type?
                                    _%shape383001%_))))
                           (if _%$%_383002383004%_
                               (let* ((_%_383006%_ _%$%_383002383004%_)
                                      (_%$%name383007383009%_
                                       (let ()
                                         (##fast-call
                                          gxc#proof-reference
                                          _%id382989%_))))
                                 (if _%$%name383007383009%_
                                     (let* ((_%name383011%_
                                             _%$%name383007383009%_)
                                            (__tmp396317
                                             (cons 'product-shape
                                                   (cons _%name383011%_
                                                         (cons _%shape383001%_
                                                               '())))))
                                       (##fast-call
                                        gxc#observe
                                        __tmp396317
                                        _%rhs382990%_
                                        _%facts382991%_))
                                     '#f))
                               '#f))
                         '#f))
                   '#f))))
        (if _%$e383014%_ _%$e383014%_ _%facts382991%_))))
  (define gxc#projection-operand-type
    (lambda (_%self382910%_ _%expr382911%_ _%facts382912%_)
      (let* ((_%type382914%_
              (gxc#path-operand-type
               _%self382910%_
               _%expr382911%_
               _%facts382912%_))
             (_%$e382986%_
              (if (##structure-instance-of? _%type382914%_ 'gxc#!class::t)
                  (let* ((_%__stx395845395846%_ _%expr382911%_)
                         (_%$%g382917382930%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx395845395846%_)))))
                    (let ((_%__kont395847395848%_
                           (lambda (_%$%g382919382958%_)
                             (let ((_%$%shape382971382973%_
                                    (gxc#path-reference-type
                                     _%$%g382919382958%_
                                     _%facts382912%_
                                     '#f)))
                               (if _%$%shape382971382973%_
                                   (let* ((_%shape382975%_
                                           _%$%shape382971382973%_)
                                          (_%$%group382976382978%_
                                           (let ()
                                             (##fast-call
                                              gxc#nonempty-spine-type
                                              _%expr382911%_
                                              _%shape382975%_))))
                                     (if _%$%group382976382978%_
                                         (let ((_%group382980%_
                                                _%$%group382976382978%_))
                                           (if (let ((__tmp396318
                                                      (##unchecked-structure-ref
                                                       _%group382980%_
                                                       '3
                                                       '#f
                                                       '#f)))
                                                 (##fast-call
                                                  gxc#!type-subtype?
                                                  _%type382914%_
                                                  __tmp396318))
                                               _%group382980%_
                                               '#f))
                                         '#f))
                                   '#f))))
                          (_%__kont395849395850%_ (lambda () '#f)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx395845395846%_))
                          (let ((_%$%e382920382942%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx395845395846%_))))
                            (let ((_%$%tl382922382947%_
                                   (##cdr _%$%e382920382942%_))
                                  (_%$%hd382921382945%_
                                   (##car _%$%e382920382942%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd382921382945%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd382921382945%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl382922382947%_))
                                          (let ((_%$%e382923382950%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl382922382947%_))))
                                            (let ((_%$%tl382925382955%_
                                                   (##cdr _%$%e382923382950%_))
                                                  (_%$%hd382924382953%_
                                                   (##car _%$%e382923382950%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl382925382955%_))
                                                  (_%__kont395847395848%_
                                                   _%$%hd382924382953%_)
                                                  (_%__kont395849395850%_))))
                                          (_%__kont395849395850%_))
                                      (_%__kont395849395850%_))
                                  (_%__kont395849395850%_))))
                          (_%__kont395849395850%_))))
                  '#f)))
        (if _%$e382986%_ _%$e382986%_ _%type382914%_))))
  (define gxc#path-operand-type
    (lambda (_%self382691%_ _%expr382692%_ _%facts382693%_)
      (let* ((_%__stx395871395872%_ _%expr382692%_)
             (_%$%g382699382734%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx395871395872%_)))))
        (let ((_%__kont395873395874%_
               (lambda ()
                 (let ((_%$e382904%_
                        (gxc#apply-result-ascription__%
                         '#f
                         _%self382691%_
                         _%expr382692%_)))
                   (if _%$e382904%_
                       _%$e382904%_
                       (let ()
                         (##fast-call
                          gxc#soft-operand-type__0
                          _%expr382692%_))))))
              (_%__kont395875395876%_
               (lambda (_%$%g382710382857%_)
                 (let ((_%$e382870%_
                        (gxc#loop-construction-type__0
                         _%self382691%_
                         _%$%g382710382857%_)))
                   (if _%$e382870%_
                       _%$e382870%_
                       (let ()
                         (##fast-call
                          gxc#soft-operand-type__0
                          _%expr382692%_))))))
              (_%__kont395877395878%_
               (lambda ()
                 (let* ((_%self382804%_ _%self382691%_)
                        (_%stx382807%_ _%expr382692%_)
                        (_%facts382810%_ _%facts382693%_)
                        (_%self382814%_ _%self382804%_))
                   (gxc#__conditional-operand-type
                    _%self382814%_
                    _%stx382807%_
                    _%facts382810%_))))
              (_%__kont395879395880%_
               (lambda (_%$%g382723382773%_)
                 (let ((_%$e382786%_
                        (gxc#path-reference-type
                         _%$%g382723382773%_
                         _%facts382693%_
                         '#t)))
                   (if _%$e382786%_
                       _%$e382786%_
                       (let ()
                         (##fast-call
                          gxc#soft-operand-type__0
                          _%expr382692%_))))))
              (_%__kont395881395882%_
               (lambda ()
                 (let ((_%$e382749%_
                        (let ((__tmp396320
                               (lambda (_%$%g382740382742%_)
                                 (gxc#path-operand-type
                                  _%self382691%_
                                  _%$%g382740382742%_
                                  _%facts382693%_)))
                              (__tmp396319
                               (lambda (_%$%g382744382746%_)
                                 (gxc#result-operand-type
                                  _%self382691%_
                                  _%$%g382744382746%_))))
                          (##fast-call
                           gxc#soft-operand-type__%
                           _%expr382692%_
                           __tmp396320
                           __tmp396319))))
                   (if _%$e382749%_
                       _%$e382749%_
                       (gxc#apply-result-ascription__%
                        '#f
                        _%self382691%_
                        _%expr382692%_))))))
          (let* ((_%__match395952395953%_
                  (lambda (_%$%e382724382757%_
                           _%$%hd382725382760%_
                           _%$%tl382726382762%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd382725382760%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl382726382762%_))
                            (let ((_%$%e382727382765%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl382726382762%_))))
                              (let ((_%$%tl382729382770%_
                                     (##cdr _%$%e382727382765%_))
                                    (_%$%hd382728382768%_
                                     (##car _%$%e382727382765%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl382729382770%_))
                                    (_%__kont395879395880%_
                                     _%$%hd382728382768%_)
                                    (_%__kont395881395882%_))))
                            (_%__kont395881395882%_))
                        (_%__kont395881395882%_))))
                 (_%__match395942395943%_
                  (lambda (_%$%e382720382794%_
                           _%$%hd382721382797%_
                           _%$%tl382722382799%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#if _%$%hd382721382797%_))
                        (_%__kont395877395878%_)
                        (_%__match395952395953%_
                         _%$%e382720382794%_
                         _%$%hd382721382797%_
                         _%$%tl382722382799%_))))
                 (_%__match395914395915%_
                  (lambda (_%$%e382711382833%_
                           _%$%hd382712382836%_
                           _%$%tl382713382838%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '%#begin-annotation
                           _%$%hd382712382836%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl382713382838%_))
                            (let ((_%$%e382714382841%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl382713382838%_))))
                              (let ((_%$%tl382716382846%_
                                     (##cdr _%$%e382714382841%_))
                                    (_%$%hd382715382844%_
                                     (##car _%$%e382714382841%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd382715382844%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '@loop
                                           _%$%hd382715382844%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl382716382846%_))
                                            (let ((_%$%e382717382849%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl382716382846%_))))
                                              (let ((_%$%tl382719382854%_
                                                     (##cdr _%$%e382717382849%_))
                                                    (_%$%hd382718382852%_
                                                     (##car _%$%e382717382849%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl382719382854%_))
                                                    (_%__kont395875395876%_
                                                     _%$%hd382718382852%_)
                                                    (_%__kont395881395882%_))))
                                            (_%__kont395881395882%_))
                                        (_%__kont395881395882%_))
                                    (_%__kont395881395882%_))))
                            (_%__kont395881395882%_))
                        (_%__match395942395943%_
                         _%$%e382711382833%_
                         _%$%hd382712382836%_
                         _%$%tl382713382838%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx395871395872%_))
                (let ((_%$%e382701382878%_
                       (let () (##fast-call gx#stx-e _%__stx395871395872%_))))
                  (let ((_%$%tl382703382883%_ (##cdr _%$%e382701382878%_))
                        (_%$%hd382702382881%_ (##car _%$%e382701382878%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd382702382881%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#let-values
                               _%$%hd382702382881%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl382703382883%_))
                                (let ((_%$%e382704382886%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl382703382883%_))))
                                  (let ((_%$%tl382706382891%_
                                         (##cdr _%$%e382704382886%_))
                                        (_%$%hd382705382889%_
                                         (##car _%$%e382704382886%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl382706382891%_))
                                        (let ((_%$%e382707382894%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl382706382891%_))))
                                          (let ((_%$%tl382709382899%_
                                                 (##cdr _%$%e382707382894%_))
                                                (_%$%hd382708382897%_
                                                 (##car _%$%e382707382894%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl382709382899%_))
                                                (_%__kont395873395874%_)
                                                (_%__kont395881395882%_))))
                                        (_%__kont395881395882%_))))
                                (_%__kont395881395882%_))
                            (_%__match395914395915%_
                             _%$%e382701382878%_
                             _%$%hd382702382881%_
                             _%$%tl382703382883%_))
                        (_%__kont395881395882%_))))
                (_%__kont395881395882%_))))))))
