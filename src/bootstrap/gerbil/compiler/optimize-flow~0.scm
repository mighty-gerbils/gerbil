(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#flow-graph::t
    (let ((__tmp311150 (list))
          (__tmp311149
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-graph::t
       'flow-graph
       __tmp311150
       '(entry blocks)
       __tmp311149
       '#f)))
  (define gxc#flow-graph?
    (let () (##fast-call __make-class-predicate gxc#flow-graph::t)))
  (define gxc#flow-graph-entry
    (let () (##fast-call __make-class-slot-accessor gxc#flow-graph::t 'entry)))
  (define gxc#flow-graph-blocks
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-graph::t 'blocks)))
  (define gxc#flow-graph-unchecked-entry-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-graph::t 'entry)))
  (define gxc#flow-graph-unchecked-blocks-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-graph::t 'blocks)))
  (define gxc#&flow-graph-entry
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-graph::t
       'entry)))
  (define gxc#&flow-graph-blocks
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-graph::t
       'blocks)))
  (define gxc#&flow-graph-unchecked-entry-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-graph::t
       'entry)))
  (define gxc#&flow-graph-unchecked-blocks-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-graph::t
       'blocks)))
  (define gxc#__make-flow-graph
    (lambda (_%entry310949%_ _%blocks310950%_)
      (let* ((_%entry310959%_ _%entry310949%_)
             (_%blocks310964%_ _%blocks310950%_))
        (##structure gxc#flow-graph::t _%entry310959%_ _%blocks310964%_))))
  (define gxc#make-flow-graph
    (lambda (_%entry310916%_ _%blocks310917%_)
      (let* ((_%entry310929%_
              (let ((_%val310926%_ _%entry310916%_))
                (if (fixnum? _%val310926%_)
                    _%val310926%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val310926%_))
                      '#!void))))
             (_%blocks310939%_
              (let ((_%val310934%_ _%blocks310917%_))
                (if (let () (##fast-call list-of?__1 true _%val310934%_))
                    _%val310934%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         _%val310934%_))
                      '#!void)))))
        (gxc#__make-flow-graph _%entry310929%_ _%blocks310939%_))))
  (define gxc#__flow-graph-entry-set!
    (lambda (_%$obj310891%_ _%entry310892%_)
      (let* ((_%$obj310901%_ _%$obj310891%_) (_%entry310906%_ _%entry310892%_))
        (##unchecked-structure-set!
         _%$obj310901%_
         _%entry310906%_
         '1
         '#f
         '#f))))
  (define gxc#flow-graph-entry-set!
    (lambda (_%$obj310859%_ _%entry310860%_)
      (let* ((_%$obj310873%_
              (let ((_%val310870%_ _%$obj310859%_))
                (if (##structure-direct-instance-of?
                     _%val310870%_
                     'gxc#flow-graph::t)
                    _%val310870%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-graph? val)
                         _%val310870%_))
                      '#!void))))
             (_%entry310881%_
              (let ((_%val310878%_ _%entry310860%_))
                (if (fixnum? _%val310878%_)
                    _%val310878%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val310878%_))
                      '#!void)))))
        (gxc#__flow-graph-entry-set! _%$obj310873%_ _%entry310881%_))))
  (define gxc#__flow-graph-blocks-set!
    (lambda (_%$obj310834%_ _%blocks310835%_)
      (let* ((_%$obj310844%_ _%$obj310834%_)
             (_%blocks310849%_ _%blocks310835%_))
        (##unchecked-structure-set!
         _%$obj310844%_
         _%blocks310849%_
         '2
         '#f
         '#f))))
  (define gxc#flow-graph-blocks-set!
    (lambda (_%$obj310799%_ _%blocks310801%_)
      (let* ((_%$obj310814%_
              (let ((_%val310811%_ _%$obj310799%_))
                (if (##structure-direct-instance-of?
                     _%val310811%_
                     'gxc#flow-graph::t)
                    _%val310811%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-graph? val)
                         _%val310811%_))
                      '#!void))))
             (_%blocks310824%_
              (let ((_%val310819%_ _%blocks310801%_))
                (if (let () (##fast-call list-of?__1 true _%val310819%_))
                    _%val310819%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         _%val310819%_))
                      '#!void)))))
        (gxc#__flow-graph-blocks-set! _%$obj310814%_ _%blocks310824%_))))
  (define gxc#flow-block::t
    (let ((__tmp311152 (list))
          (__tmp311151
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-block::t
       'flow-block
       __tmp311152
       '(id expression exit source)
       __tmp311151
       '#f)))
  (define gxc#flow-block?
    (let () (##fast-call __make-class-predicate gxc#flow-block::t)))
  (define gxc#flow-block-id
    (let () (##fast-call __make-class-slot-accessor gxc#flow-block::t 'id)))
  (define gxc#flow-block-expression
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-block::t 'expression)))
  (define gxc#flow-block-exit
    (let () (##fast-call __make-class-slot-accessor gxc#flow-block::t 'exit)))
  (define gxc#flow-block-source
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-block::t 'source)))
  (define gxc#flow-block-unchecked-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-block::t 'id)))
  (define gxc#flow-block-expression-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-block::t 'expression)))
  (define gxc#flow-block-exit-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-block::t 'exit)))
  (define gxc#flow-block-source-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-block::t 'source)))
  (define gxc#&flow-block-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-block::t
       'id)))
  (define gxc#&flow-block-expression
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-block::t
       'expression)))
  (define gxc#&flow-block-exit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-block::t
       'exit)))
  (define gxc#&flow-block-source
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-block::t
       'source)))
  (define gxc#&flow-block-unchecked-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#flow-block::t 'id)))
  (define gxc#&flow-block-expression-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-block::t
       'expression)))
  (define gxc#&flow-block-exit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-block::t
       'exit)))
  (define gxc#&flow-block-source-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-block::t
       'source)))
  (define gxc#__make-flow-block
    (lambda (_%id310775%_ _%expression310776%_ _%exit310777%_ _%source310778%_)
      (let ((_%id310787%_ _%id310775%_))
        (##structure
         gxc#flow-block::t
         _%id310787%_
         _%expression310776%_
         _%exit310777%_
         _%source310778%_))))
  (define gxc#make-flow-block
    (lambda (_%id310745%_ _%expression310746%_ _%exit310748%_ _%source310750%_)
      (let ((_%id310763%_
             (let ((_%val310760%_ _%id310745%_))
               (if (fixnum? _%val310760%_)
                   _%val310760%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        'gerbil/compiler/optimize-flow
                        '(fixnum? val)
                        _%val310760%_))
                     '#!void)))))
        (gxc#__make-flow-block
         _%id310763%_
         _%expression310746%_
         _%exit310748%_
         _%source310750%_))))
  (define gxc#__flow-block-id-set!
    (lambda (_%$obj310720%_ _%id310721%_)
      (let* ((_%$obj310730%_ _%$obj310720%_) (_%id310735%_ _%id310721%_))
        (##unchecked-structure-set! _%$obj310730%_ _%id310735%_ '1 '#f '#f))))
  (define gxc#flow-block-id-set!
    (lambda (_%$obj310687%_ _%id310689%_)
      (let* ((_%$obj310702%_
              (let ((_%val310699%_ _%$obj310687%_))
                (if (##structure-direct-instance-of?
                     _%val310699%_
                     'gxc#flow-block::t)
                    _%val310699%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-block? val)
                         _%val310699%_))
                      '#!void))))
             (_%id310710%_
              (let ((_%val310707%_ _%id310689%_))
                (if (fixnum? _%val310707%_)
                    _%val310707%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val310707%_))
                      '#!void)))))
        (gxc#__flow-block-id-set! _%$obj310702%_ _%id310710%_))))
  (define gxc#flow-return::t
    (let ((__tmp311154 (list))
          (__tmp311153
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-return::t
       'flow-return
       __tmp311154
       '()
       __tmp311153
       '#f)))
  (define gxc#flow-return?
    (let () (##fast-call __make-class-predicate gxc#flow-return::t)))
  (define gxc#make-flow-return
    (lambda _%$args310684%_
      (##apply make-instance gxc#flow-return::t _%$args310684%_)))
  (define gxc#flow-next::t
    (let ((__tmp311156 (list))
          (__tmp311155
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-next::t
       'flow-next
       __tmp311156
       '(target)
       __tmp311155
       '#f)))
  (define gxc#flow-next?
    (let () (##fast-call __make-class-predicate gxc#flow-next::t)))
  (define gxc#flow-next-target
    (let () (##fast-call __make-class-slot-accessor gxc#flow-next::t 'target)))
  (define gxc#flow-next-unchecked-target-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-next::t 'target)))
  (define gxc#&flow-next-target
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-next::t
       'target)))
  (define gxc#&flow-next-unchecked-target-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-next::t
       'target)))
  (define gxc#__make-flow-next
    (lambda (_%target310663%_)
      (let ((_%target310672%_ _%target310663%_))
        (##structure gxc#flow-next::t _%target310672%_))))
  (define gxc#make-flow-next
    (lambda (_%target310639%_)
      (let ((_%target310651%_
             (let ((_%val310648%_ _%target310639%_))
               (if (fixnum? _%val310648%_)
                   _%val310648%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        'gerbil/compiler/optimize-flow
                        '(fixnum? val)
                        _%val310648%_))
                     '#!void)))))
        (gxc#__make-flow-next _%target310651%_))))
  (define gxc#__flow-next-target-set!
    (lambda (_%$obj310614%_ _%target310615%_)
      (let* ((_%$obj310624%_ _%$obj310614%_)
             (_%target310629%_ _%target310615%_))
        (##unchecked-structure-set!
         _%$obj310624%_
         _%target310629%_
         '1
         '#f
         '#f))))
  (define gxc#flow-next-target-set!
    (lambda (_%$obj310581%_ _%target310583%_)
      (let* ((_%$obj310596%_
              (let ((_%val310593%_ _%$obj310581%_))
                (if (##structure-direct-instance-of?
                     _%val310593%_
                     'gxc#flow-next::t)
                    _%val310593%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-next? val)
                         _%val310593%_))
                      '#!void))))
             (_%target310604%_
              (let ((_%val310601%_ _%target310583%_))
                (if (fixnum? _%val310601%_)
                    _%val310601%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val310601%_))
                      '#!void)))))
        (gxc#__flow-next-target-set! _%$obj310596%_ _%target310604%_))))
  (define gxc#flow-branch::t
    (let ((__tmp311158 (list))
          (__tmp311157
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-branch::t
       'flow-branch
       __tmp311158
       '(test consequent alternate join)
       __tmp311157
       '#f)))
  (define gxc#flow-branch?
    (let () (##fast-call __make-class-predicate gxc#flow-branch::t)))
  (define gxc#flow-branch-test
    (let () (##fast-call __make-class-slot-accessor gxc#flow-branch::t 'test)))
  (define gxc#flow-branch-consequent
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-branch::t 'consequent)))
  (define gxc#flow-branch-alternate
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-branch::t 'alternate)))
  (define gxc#flow-branch-join
    (let () (##fast-call __make-class-slot-accessor gxc#flow-branch::t 'join)))
  (define gxc#flow-branch-test-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-branch::t 'test)))
  (define gxc#flow-branch-unchecked-consequent-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-branch::t 'consequent)))
  (define gxc#flow-branch-unchecked-alternate-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-branch::t 'alternate)))
  (define gxc#flow-branch-unchecked-join-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-branch::t 'join)))
  (define gxc#&flow-branch-test
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-branch::t
       'test)))
  (define gxc#&flow-branch-consequent
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-branch::t
       'consequent)))
  (define gxc#&flow-branch-alternate
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-branch::t
       'alternate)))
  (define gxc#&flow-branch-join
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-branch::t
       'join)))
  (define gxc#&flow-branch-test-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-branch::t
       'test)))
  (define gxc#&flow-branch-unchecked-consequent-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-branch::t
       'consequent)))
  (define gxc#&flow-branch-unchecked-alternate-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-branch::t
       'alternate)))
  (define gxc#&flow-branch-unchecked-join-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-branch::t
       'join)))
  (define gxc#__make-flow-branch
    (lambda (_%test310551%_
             _%consequent310552%_
             _%alternate310553%_
             _%join310554%_)
      (let* ((_%consequent310563%_ _%consequent310552%_)
             (_%alternate310568%_ _%alternate310553%_)
             (_%join310571%_ _%join310554%_))
        (##structure
         gxc#flow-branch::t
         _%test310551%_
         _%consequent310563%_
         _%alternate310568%_
         _%join310571%_))))
  (define gxc#make-flow-branch
    (lambda (_%test310506%_
             _%consequent310508%_
             _%alternate310509%_
             _%join310510%_)
      (let* ((_%consequent310522%_
              (let ((_%val310519%_ _%consequent310508%_))
                (if (fixnum? _%val310519%_)
                    _%val310519%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val310519%_))
                      '#!void))))
             (_%alternate310530%_
              (let ((_%val310527%_ _%alternate310509%_))
                (if (fixnum? _%val310527%_)
                    _%val310527%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val310527%_))
                      '#!void))))
             (_%join310541%_
              (let ((_%val310533%_ _%join310510%_))
                (if (or (not _%val310533%_) (fixnum? _%val310533%_))
                    _%val310533%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         _%val310533%_))
                      '#!void)))))
        (gxc#__make-flow-branch
         _%test310506%_
         _%consequent310522%_
         _%alternate310530%_
         _%join310541%_))))
  (define gxc#__flow-branch-consequent-set!
    (lambda (_%$obj310481%_ _%consequent310482%_)
      (let* ((_%$obj310491%_ _%$obj310481%_)
             (_%consequent310496%_ _%consequent310482%_))
        (##unchecked-structure-set!
         _%$obj310491%_
         _%consequent310496%_
         '2
         '#f
         '#f))))
  (define gxc#flow-branch-consequent-set!
    (lambda (_%$obj310449%_ _%consequent310450%_)
      (let* ((_%$obj310463%_
              (let ((_%val310460%_ _%$obj310449%_))
                (if (##structure-direct-instance-of?
                     _%val310460%_
                     'gxc#flow-branch::t)
                    _%val310460%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-branch? val)
                         _%val310460%_))
                      '#!void))))
             (_%consequent310471%_
              (let ((_%val310468%_ _%consequent310450%_))
                (if (fixnum? _%val310468%_)
                    _%val310468%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val310468%_))
                      '#!void)))))
        (gxc#__flow-branch-consequent-set!
         _%$obj310463%_
         _%consequent310471%_))))
  (define gxc#__flow-branch-alternate-set!
    (lambda (_%$obj310424%_ _%alternate310425%_)
      (let* ((_%$obj310434%_ _%$obj310424%_)
             (_%alternate310439%_ _%alternate310425%_))
        (##unchecked-structure-set!
         _%$obj310434%_
         _%alternate310439%_
         '3
         '#f
         '#f))))
  (define gxc#flow-branch-alternate-set!
    (lambda (_%$obj310392%_ _%alternate310393%_)
      (let* ((_%$obj310406%_
              (let ((_%val310403%_ _%$obj310392%_))
                (if (##structure-direct-instance-of?
                     _%val310403%_
                     'gxc#flow-branch::t)
                    _%val310403%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-branch? val)
                         _%val310403%_))
                      '#!void))))
             (_%alternate310414%_
              (let ((_%val310411%_ _%alternate310393%_))
                (if (fixnum? _%val310411%_)
                    _%val310411%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val310411%_))
                      '#!void)))))
        (gxc#__flow-branch-alternate-set!
         _%$obj310406%_
         _%alternate310414%_))))
  (define gxc#__flow-branch-join-set!
    (lambda (_%$obj310367%_ _%join310368%_)
      (let* ((_%$obj310377%_ _%$obj310367%_) (_%join310382%_ _%join310368%_))
        (##unchecked-structure-set!
         _%$obj310377%_
         _%join310382%_
         '4
         '#f
         '#f))))
  (define gxc#flow-branch-join-set!
    (lambda (_%$obj310329%_ _%join310331%_)
      (let* ((_%$obj310344%_
              (let ((_%val310341%_ _%$obj310329%_))
                (if (##structure-direct-instance-of?
                     _%val310341%_
                     'gxc#flow-branch::t)
                    _%val310341%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-branch? val)
                         _%val310341%_))
                      '#!void))))
             (_%join310357%_
              (let ((_%val310349%_ _%join310331%_))
                (if (or (not _%val310349%_) (fixnum? _%val310349%_))
                    _%val310349%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         _%val310349%_))
                      '#!void)))))
        (gxc#__flow-branch-join-set! _%$obj310344%_ _%join310357%_))))
  (define gxc#flow-abort::t
    (let ((__tmp311160 (list))
          (__tmp311159
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-abort::t
       'flow-abort
       __tmp311160
       '(resume)
       __tmp311159
       '#f)))
  (define gxc#flow-abort?
    (let () (##fast-call __make-class-predicate gxc#flow-abort::t)))
  (define gxc#flow-abort-resume
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-abort::t 'resume)))
  (define gxc#flow-abort-unchecked-resume-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-abort::t 'resume)))
  (define gxc#&flow-abort-resume
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-abort::t
       'resume)))
  (define gxc#&flow-abort-unchecked-resume-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-abort::t
       'resume)))
  (define gxc#__make-flow-abort
    (lambda (_%resume310308%_)
      (let ((_%resume310317%_ _%resume310308%_))
        (##structure gxc#flow-abort::t _%resume310317%_))))
  (define gxc#make-flow-abort
    (lambda (_%resume310279%_)
      (let ((_%resume310296%_
             (let ((_%val310288%_ _%resume310279%_))
               (if (or (not _%val310288%_) (fixnum? _%val310288%_))
                   _%val310288%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        'gerbil/compiler/optimize-flow
                        '((lambda (val) (or (not val) (fixnum? val))) val)
                        _%val310288%_))
                     '#!void)))))
        (gxc#__make-flow-abort _%resume310296%_))))
  (define gxc#__flow-abort-resume-set!
    (lambda (_%$obj310254%_ _%resume310255%_)
      (let* ((_%$obj310264%_ _%$obj310254%_)
             (_%resume310269%_ _%resume310255%_))
        (##unchecked-structure-set!
         _%$obj310264%_
         _%resume310269%_
         '1
         '#f
         '#f))))
  (define gxc#flow-abort-resume-set!
    (lambda (_%$obj310216%_ _%resume310218%_)
      (let* ((_%$obj310231%_
              (let ((_%val310228%_ _%$obj310216%_))
                (if (##structure-direct-instance-of?
                     _%val310228%_
                     'gxc#flow-abort::t)
                    _%val310228%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-abort? val)
                         _%val310228%_))
                      '#!void))))
             (_%resume310244%_
              (let ((_%val310236%_ _%resume310218%_))
                (if (or (not _%val310236%_) (fixnum? _%val310236%_))
                    _%val310236%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         _%val310236%_))
                      '#!void)))))
        (gxc#__flow-abort-resume-set! _%$obj310231%_ _%resume310244%_))))
  (define gxc#lower-flow-graph
    (lambda (_%stx309667%_)
      (letrec* ((_%blocks309670%_ '())
                (_%serial309674%_ '0)
                (_%block309675%_
                 (lambda (_%expression310183%_ _%exit310184%_ _%source310185%_)
                   (let ((_%id310187%_ _%serial309674%_))
                     (set! _%serial309674%_ (+ _%serial309674%_ '1))
                     (set! _%blocks309670%_
                           (cons (let* ((_%id310189%_ _%id310187%_)
                                        (_%expression310192%_
                                         _%expression310183%_)
                                        (_%exit310195%_ _%exit310184%_)
                                        (_%source310198%_ _%source310185%_)
                                        (_%id310205%_
                                         (let ((_%val310202%_ _%id310189%_))
                                           (if (fixnum? _%val310202%_)
                                               _%val310202%_
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (__raise-contract-violation
                                                    'gerbil/compiler/optimize-flow
                                                    '(fixnum? val)
                                                    _%val310202%_))
                                                 '#!void)))))
                                   (gxc#__make-flow-block
                                    _%id310205%_
                                    _%expression310192%_
                                    _%exit310195%_
                                    _%source310198%_))
                                 _%blocks309670%_))
                     _%id310187%_)))
                (_%__lower309677%_
                 (lambda (_%expr309760%_ _%next309761%_)
                   (let* ((_%next309770%_ _%next309761%_)
                          (_%__stx310980310981%_ _%expr309760%_)
                          (_%$%g309785309836%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx310980310981%_)))))
                     (let ((_%__kont310982310983%_
                            (lambda (_%$%g309787310126%_ _%$%g309788310127%_)
                              (let _%loop310143%_ ((_%rest310145%_
                                                    (reverse (cons _%$%g309788310127%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ((__tmp311163
                                  (lambda (_%$%g310172310175%_
                                           _%$%g310173310177%_)
                                    (cons _%$%g310172310175%_
                                          _%$%g310173310177%_))))
                             (##fast-call
                              foldr__0
                              __tmp311163
                              '()
                              _%$%g309787310126%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%next310146%_
                                                    _%next309770%_))
                                (if (null? _%rest310145%_)
                                    _%next310146%_
                                    (let ((__tmp311162 (cdr _%rest310145%_))
                                          (__tmp311161
                                           (let* ((_%expr310148%_
                                                   (car _%rest310145%_))
                                                  (_%next310151%_
                                                   _%next310146%_)
                                                  (_%next310163%_
                                                   (let ((_%val310155%_
                                                          _%next310151%_))
                                                     (if (or (not _%val310155%_)
                                                             (fixnum? _%val310155%_))
                                                         _%val310155%_
                                                         (begin
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (__raise-contract-violation
                                                              'gerbil/compiler/optimize-flow
                                                              '((lambda (val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (or (not val) (fixnum? val)))
                        val)
                      _%val310155%_))
                   '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (declare (not safe))
                                             (_%__lower309677%_
                                              _%expr310148%_
                                              _%next310163%_))))
                                      (declare (not safe))
                                      (_%loop310143%_
                                       __tmp311162
                                       __tmp311161))))))
                           (_%__kont310986310987%_
                            (lambda (_%$%g309804309969%_
                                     _%$%g309805309970%_
                                     _%$%g309806309971%_)
                              (let* ((_%K310011%_
                                      (let* ((_%expr309988%_
                                              _%$%g309805309970%_)
                                             (_%next309991%_ _%next309770%_)
                                             (_%next310003%_ _%next309991%_))
                                        (declare (not safe))
                                        (_%__lower309677%_
                                         _%expr309988%_
                                         _%next310003%_)))
                                     (_%E310036%_
                                      (let* ((_%expr310013%_
                                              _%$%g309804309969%_)
                                             (_%next310016%_ _%next309770%_)
                                             (_%next310028%_ _%next310016%_))
                                        (declare (not safe))
                                        (_%__lower309677%_
                                         _%expr310013%_
                                         _%next310028%_)))
                                     (__tmp311164
                                      (let* ((_%test310039%_
                                              _%$%g309806309971%_)
                                             (_%consequent310042%_ _%K310011%_)
                                             (_%alternate310045%_ _%E310036%_)
                                             (_%join310048%_ _%next309770%_)
                                             (_%consequent310055%_
                                              (let ((_%val310052%_
                                                     _%consequent310042%_))
                                                (if (fixnum? _%val310052%_)
                                                    _%val310052%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (__raise-contract-violation
                                                         'gerbil/compiler/optimize-flow
                                                         '(fixnum? val)
                                                         _%val310052%_))
                                                      '#!void))))
                                             (_%alternate310068%_
                                              (let ((_%val310065%_
                                                     _%alternate310045%_))
                                                (if (fixnum? _%val310065%_)
                                                    _%val310065%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (__raise-contract-violation
                                                         'gerbil/compiler/optimize-flow
                                                         '(fixnum? val)
                                                         _%val310065%_))
                                                      '#!void))))
                                             (_%join310079%_ _%join310048%_))
                                        (gxc#__make-flow-branch
                                         _%test310039%_
                                         _%consequent310055%_
                                         _%alternate310068%_
                                         _%join310079%_))))
                                (declare (not safe))
                                (_%block309675%_
                                 '#f
                                 __tmp311164
                                 _%expr309760%_))))
                           (_%__kont310988310989%_
                            (lambda (_%$%g309819309898%_)
                              (let ((__tmp311165
                                     (let* ((_%resume309913%_ _%next309770%_)
                                            (_%resume309925%_
                                             _%resume309913%_))
                                       (gxc#__make-flow-abort
                                        _%resume309925%_))))
                                (declare (not safe))
                                (_%block309675%_
                                 _%expr309760%_
                                 __tmp311165
                                 _%expr309760%_))))
                           (_%__kont310990310991%_
                            (lambda ()
                              (let ((__tmp311166
                                     (if _%next309770%_
                                         (let* ((_%target309843%_
                                                 _%next309770%_)
                                                (_%target309850%_
                                                 (let ((_%val309847%_
                                                        _%target309843%_))
                                                   _%val309847%_)))
                                           (gxc#__make-flow-next
                                            _%target309850%_))
                                         (##structure gxc#flow-return::t))))
                                (declare (not safe))
                                (_%block309675%_
                                 _%expr309760%_
                                 __tmp311166
                                 _%expr309760%_)))))
                       (let* ((_%__match311053311054%_
                               (lambda (_%$%e309820309866%_
                                        _%$%hd309821309869%_
                                        _%$%tl309822309871%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#begin-annotation
                                        _%$%hd309821309869%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl309822309871%_))
                                         (let ((_%$%e309823309874%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl309822309871%_))))
                                           (let ((_%$%tl309825309879%_
                                                  (##cdr _%$%e309823309874%_))
                                                 (_%$%hd309824309877%_
                                                  (##car _%$%e309823309874%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd309824309877%_))
                                                 (let ((_%$%e309826309882%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd309824309877%_))))
                                                   (let ((_%$%tl309828309887%_
                                                          (##cdr _%$%e309826309882%_))
                                                         (_%$%hd309827309885%_
                                                          (##car _%$%e309826309882%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd309827309885%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '@abort
                                                                _%$%hd309827309885%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-null? _%$%tl309828309887%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl309825309879%_))
                             (let ((_%$%e309829309890%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl309825309879%_))))
                               (let ((_%$%tl309831309895%_
                                      (##cdr _%$%e309829309890%_))
                                     (_%$%hd309830309893%_
                                      (##car _%$%e309829309890%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl309831309895%_))
                                     (_%__kont310988310989%_
                                      _%$%hd309830309893%_)
                                     (_%__kont310990310991%_))))
                             (_%__kont310990310991%_))
                         (_%__kont310990310991%_))
                     (_%__kont310990310991%_))
                 (_%__kont310990310991%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont310990310991%_))))
                                         (_%__kont310990310991%_))
                                     (_%__kont310990310991%_))))
                              (_%__match311023311024%_
                               (lambda (_%$%e309807309937%_
                                        _%$%hd309808309940%_
                                        _%$%tl309809309942%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#if
                                        _%$%hd309808309940%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl309809309942%_))
                                         (let ((_%$%e309810309945%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl309809309942%_))))
                                           (let ((_%$%tl309812309950%_
                                                  (##cdr _%$%e309810309945%_))
                                                 (_%$%hd309811309948%_
                                                  (##car _%$%e309810309945%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl309812309950%_))
                                                 (let ((_%$%e309813309953%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl309812309950%_))))
                                                   (let ((_%$%tl309815309958%_
                                                          (##cdr _%$%e309813309953%_))
                                                         (_%$%hd309814309956%_
                                                          (##car _%$%e309813309953%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl309815309958%_))
                                                         (let ((_%$%e309816309961%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl309815309958%_))))
                   (let ((_%$%tl309818309966%_ (##cdr _%$%e309816309961%_))
                         (_%$%hd309817309964%_ (##car _%$%e309816309961%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl309818309966%_))
                         (_%__kont310986310987%_
                          _%$%hd309817309964%_
                          _%$%hd309814309956%_
                          _%$%hd309811309948%_)
                         (_%__kont310990310991%_))))
                 (_%__kont310990310991%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont310990310991%_))))
                                         (_%__kont310990310991%_))
                                     (_%__match311053311054%_
                                      _%$%e309807309937%_
                                      _%$%hd309808309940%_
                                      _%$%tl309809309942%_))))
                              (_%__match311015311016%_
                               (lambda (_%$%e309789310088%_
                                        _%$%hd309790310091%_
                                        _%$%tl309791310093%_
                                        _%$%e309792310096%_
                                        _%$%hd309793310099%_
                                        _%$%tl309794310101%_
                                        _%__splice310984310985%_
                                        _%$%target309795310104%_
                                        _%$%tl309797310106%_)
                                 (letrec ((_%$%loop309798310109%_
                                           (lambda (_%$%hd309796310112%_
                                                    _%$%rest309802310114%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd309796310112%_))
                                                 (let ((_%$%e309799310116%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd309796310112%_))))
                                                   (let ((_%$%lp-tl309801310121%_
                                                          (##cdr _%$%e309799310116%_))
                                                         (_%$%lp-hd309800310119%_
                                                          (##car _%$%e309799310116%_)))
                                                     (let ((__tmp311167
                                                            (cons _%$%lp-hd309800310119%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%rest309802310114%_)))
               (declare (not safe))
               (_%$%loop309798310109%_ _%$%lp-tl309801310121%_ __tmp311167))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%rest309803310124%_
                                                        (reverse _%$%rest309802310114%_)))
                                                   (_%__kont310982310983%_
                                                    _%$%rest309803310124%_
                                                    _%$%hd309793310099%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop309798310109%_
                                      _%$%target309795310104%_
                                      '()))))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx310980310981%_))
                             (let ((_%$%e309789310088%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx310980310981%_))))
                               (let ((_%$%tl309791310093%_
                                      (##cdr _%$%e309789310088%_))
                                     (_%$%hd309790310091%_
                                      (##car _%$%e309789310088%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd309790310091%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#begin
                                            _%$%hd309790310091%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl309791310093%_))
                                             (let ((_%$%e309792310096%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl309791310093%_))))
                                               (let ((_%$%tl309794310101%_
                                                      (##cdr _%$%e309792310096%_))
                                                     (_%$%hd309793310099%_
                                                      (##car _%$%e309792310096%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair/null?
                                                        _%$%tl309794310101%_))
                                                     (let ((_%__splice310984310985%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#syntax-split-splice->vector
                                                               _%$%tl309794310101%_
                                                               '0))))
                                                       (let ((_%$%tl309797310106%_
                                                              (##vector-ref
                                                               _%__splice310984310985%_
                                                               '1))
                                                             (_%$%target309795310104%_
                                                              (##vector-ref
                                                               _%__splice310984310985%_
                                                               '0)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl309797310106%_))
                                                             (_%__match311015311016%_
                                                              _%$%e309789310088%_
                                                              _%$%hd309790310091%_
                                                              _%$%tl309791310093%_
                                                              _%$%e309792310096%_
                                                              _%$%hd309793310099%_
                                                              _%$%tl309794310101%_
                                                              _%__splice310984310985%_
                                                              _%$%target309795310104%_
                                                              _%$%tl309797310106%_)
                                                             (_%__kont310990310991%_))))
                                                     (_%__kont310990310991%_))))
                                             (_%__kont310990310991%_))
                                         (_%__match311023311024%_
                                          _%$%e309789310088%_
                                          _%$%hd309790310091%_
                                          _%$%tl309791310093%_))
                                     (_%__kont310990310991%_))))
                             (_%__kont310990310991%_)))))))
                (_%lower309678%_
                 (lambda (_%expr309730%_ _%next309731%_)
                   (let ((_%next309748%_
                          (let ((_%val309740%_ _%next309731%_))
                            (if (or (not _%val309740%_)
                                    (fixnum? _%val309740%_))
                                _%val309740%_
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (__raise-contract-violation
                                     '"\"gerbil/compiler/optimize-flow.ss\"@35.21-35.25"
                                     '((lambda (val)
                                         (or (not val) (fixnum? val)))
                                       val)
                                     _%val309740%_))
                                  '#!void)))))
                     (declare (not safe))
                     (_%__lower309677%_ _%expr309730%_ _%next309748%_)))))
        (let* ((_%entry309702%_
                (let* ((_%expr309680%_ _%stx309667%_)
                       (_%next309683%_ '#f)
                       (_%next309695%_ _%next309683%_))
                  (declare (not safe))
                  (_%__lower309677%_ _%expr309680%_ _%next309695%_)))
               (_%entry309704%_ _%entry309702%_)
               (_%blocks309707%_ (reverse! _%blocks309670%_))
               (_%entry309714%_
                (let ((_%val309711%_ _%entry309704%_))
                  (if (fixnum? _%val309711%_)
                      _%val309711%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (__raise-contract-violation
                           'gerbil/compiler/optimize-flow
                           '(fixnum? val)
                           _%val309711%_))
                        '#!void))))
               (_%blocks309726%_ _%blocks309707%_))
          (gxc#__make-flow-graph _%entry309714%_ _%blocks309726%_)))))
  (define gxc#__flow-block-normal-successors
    (lambda (_%block309577%_)
      (let ((_%val309657%_
             (let* ((_%block309586%_ _%block309577%_)
                    (_%exit309598%_
                     (##unchecked-structure-ref _%block309586%_ '3 '#f '#f)))
               (if (##structure-direct-instance-of?
                    _%exit309598%_
                    'gxc#flow-next::t)
                   (let ((_%exit309604%_
                          (let ((_%val309601%_ _%exit309598%_))
                            _%val309601%_)))
                     (list (##unchecked-structure-ref
                            _%exit309604%_
                            '1
                            '#f
                            '#f)))
                   (if (##structure-direct-instance-of?
                        _%exit309598%_
                        'gxc#flow-branch::t)
                       (let ((_%exit309614%_
                              (let ((_%val309611%_ _%exit309598%_))
                                _%val309611%_)))
                         (list (##unchecked-structure-ref
                                _%exit309614%_
                                '2
                                '#f
                                '#f)
                               (##unchecked-structure-ref
                                _%exit309614%_
                                '3
                                '#f
                                '#f)))
                       (if (or (##structure-direct-instance-of?
                                _%exit309598%_
                                'gxc#flow-return::t)
                               (##structure-direct-instance-of?
                                _%exit309598%_
                                'gxc#flow-abort::t))
                           '()
                           (let* ((_%where309623%_
                                   '"\"gerbil/compiler/optimize-flow.ss\"@60.17-60.45")
                                  (_%origin309626%_
                                   'flow-block-normal-successors)
                                  (_%message309629%_ '"invalid flow exit")
                                  (_%irritants309632%_
                                   (cons _%exit309598%_ '()))
                                  (_%message309639%_
                                   (let ((_%val309636%_ _%message309629%_))
                                     _%val309636%_))
                                  (_%irritants309653%_ _%irritants309632%_))
                             (##fast-call
                              gxc#__raise-compiler-bug
                              _%where309623%_
                              _%origin309626%_
                              _%message309639%_
                              _%irritants309653%_))))))))
        (if (let () (##fast-call list-of?__1 true _%val309657%_))
            _%val309657%_
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/compiler/optimize-flow
                 '((lambda (val) (and (true val) (list-of? true val))) val)
                 _%val309657%_))
              '#!void)))))
  (define gxc#flow-block-normal-successors
    (lambda (_%block309548%_)
      (let ((_%block309560%_
             (let ((_%val309557%_ _%block309548%_))
               (if (##structure-direct-instance-of?
                    _%val309557%_
                    'gxc#flow-block::t)
                   _%val309557%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/optimize-flow.ss\"@52.37-52.42"
                        '(flow-block? val)
                        _%val309557%_))
                     '#!void)))))
        (gxc#__flow-block-normal-successors _%block309560%_))))
  (define gxc#__flow-graph->syntax
    (lambda (_%graph308336%_)
      (let ((_%graph308345%_ _%graph308336%_))
        (let ((_%blocks308357%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%seen308358%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__lookup308364%_
                    (lambda (_%id309455%_)
                      (let* ((_%id309464%_ _%id309455%_)
                             (_%val309545%_
                              (let ((_%$e309508%_
                                     (let* ((_%h309482%_ _%blocks308357%_)
                                            (_%key309485%_ _%id309464%_)
                                            (_%key309506%_
                                             (let ((_%owner309498%_
                                                    _%h309482%_)
                                                   (_%candidate309500%_
                                                    _%key309485%_))
                                               _%candidate309500%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h309482%_
                                        _%key309506%_))))
                                (if _%$e309508%_
                                    _%$e309508%_
                                    (let* ((_%where309511%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@70.40-70.46")
                                           (_%origin309514%_ 'lookup)
                                           (_%message309517%_
                                            '"missing flow block")
                                           (_%irritants309520%_
                                            (cons _%id309464%_ '()))
                                           (_%message309527%_
                                            (let ((_%val309524%_
                                                   _%message309517%_))
                                              _%val309524%_))
                                           (_%irritants309541%_
                                            _%irritants309520%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where309511%_
                                       _%origin309514%_
                                       _%message309527%_
                                       _%irritants309541%_))))))
                        (if (##structure-direct-instance-of?
                             _%val309545%_
                             'gxc#flow-block::t)
                            _%val309545%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (__raise-contract-violation
                                 '"\"gerbil/compiler/optimize-flow.ss\"@70.10-70.72"
                                 '(flow-block? val)
                                 _%val309545%_))
                              '#!void)))))
                   (_%lookup308365%_
                    (lambda (_%id309431%_)
                      (let ((_%id309443%_
                             (let ((_%val309440%_ _%id309431%_))
                               (if (fixnum? _%val309440%_)
                                   _%val309440%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        '"\"gerbil/compiler/optimize-flow.ss\"@69.19-69.21"
                                        '(fixnum? val)
                                        _%val309440%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__lookup308364%_ _%id309443%_))))
                   (_%wrap308366%_
                    (lambda (_%form309428%_ _%source309429%_)
                      (let ()
                        (##fast-call
                         gxc#xform-wrap-source
                         _%form309428%_
                         _%source309429%_))))
                   (_%__sequence308368%_
                    (lambda (_%expression309372%_
                             _%next309373%_
                             _%stop309374%_
                             _%source309375%_)
                      (let* ((_%next309384%_ _%next309373%_)
                             (_%stop309389%_ _%stop309374%_))
                        (if (eqv? _%next309384%_ _%stop309389%_)
                            _%expression309372%_
                            (let ((__tmp311168
                                   (cons '%#begin
                                         (cons _%expression309372%_
                                               (cons (let* ((_%id309399%_
                                                             _%next309384%_)
                                                            (_%stop309402%_
                                                             _%stop309389%_)
                                                            (_%id309409%_
                                                             (let ((_%val309406%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%id309399%_))
                       (if (fixnum? _%val309406%_)
                           _%val309406%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (__raise-contract-violation
                                'gerbil/compiler/optimize-flow
                                '(fixnum? val)
                                _%val309406%_))
                             '#!void))))
                    (_%stop309424%_ _%stop309402%_))
               (declare (not safe))
               (_%__region308371%_ _%id309409%_ _%stop309424%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))))
                              (##fast-call
                               gxc#xform-wrap-source
                               __tmp311168
                               _%source309375%_))))))
                   (_%sequence308369%_
                    (lambda (_%expression309329%_
                             _%next309330%_
                             _%stop309331%_
                             _%source309332%_)
                      (let* ((_%next309349%_
                              (let ((_%val309341%_ _%next309330%_))
                                (if (or (not _%val309341%_)
                                        (fixnum? _%val309341%_))
                                    _%val309341%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@72.32-72.36"
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         _%val309341%_))
                                      '#!void))))
                             (_%stop309362%_
                              (let ((_%val309354%_ _%stop309331%_))
                                (if (or (not _%val309354%_)
                                        (fixnum? _%val309354%_))
                                    _%val309354%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@72.50-72.54"
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         _%val309354%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__sequence308368%_
                         _%expression309329%_
                         _%next309349%_
                         _%stop309362%_
                         _%source309332%_))))
                   (_%__region308371%_
                    (lambda (_%id308678%_ _%stop308679%_)
                      (let* ((_%id308688%_ _%id308678%_)
                             (_%stop308693%_ _%stop308679%_))
                        (if (eqv? _%id308688%_ _%stop308693%_)
                            (let* ((_%where308703%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@78.14-78.20")
                                   (_%origin308706%_ 'region)
                                   (_%message308709%_ '"empty flow region")
                                   (_%irritants308712%_
                                    (cons _%id308688%_ '()))
                                   (_%message308719%_
                                    (let ((_%val308716%_ _%message308709%_))
                                      _%val308716%_))
                                   (_%irritants308733%_ _%irritants308712%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where308703%_
                               _%origin308706%_
                               _%message308719%_
                               _%irritants308733%_))
                            '#!void)
                        (let* ((_%block308750%_
                                (let* ((_%id308737%_ _%id308688%_)
                                       (_%id308744%_
                                        (let ((_%val308741%_ _%id308737%_))
                                          _%val308741%_)))
                                  (declare (not safe))
                                  (_%__lookup308364%_ _%id308744%_)))
                               (_%block308755%_
                                (let ((_%val308752%_ _%block308750%_))
                                  _%val308752%_)))
                          (let ((_%expression308759%_
                                 (##unchecked-structure-ref
                                  _%block308755%_
                                  '2
                                  '#f
                                  '#f))
                                (_%exit308760%_
                                 (##unchecked-structure-ref
                                  _%block308755%_
                                  '3
                                  '#f
                                  '#f))
                                (_%source308761%_
                                 (##unchecked-structure-ref
                                  _%block308755%_
                                  '4
                                  '#f
                                  '#f)))
                            (if (let* ((_%h308769%_ _%seen308358%_)
                                       (_%key308772%_ _%id308688%_)
                                       (_%key308793%_
                                        (let ((_%owner308785%_ _%h308769%_)
                                              (_%candidate308787%_
                                               _%key308772%_))
                                          _%candidate308787%_)))
                                  (##fast-call
                                   __hash-get
                                   _%h308769%_
                                   _%key308793%_))
                                (let* ((_%where308795%_
                                        '"\"gerbil/compiler/optimize-flow.ss\"@82.18-82.24")
                                       (_%origin308798%_ 'region)
                                       (_%message308801%_
                                        '"cyclic or shared flow region")
                                       (_%irritants308804%_
                                        (cons _%id308688%_ '()))
                                       (_%message308811%_
                                        (let ((_%val308808%_
                                               _%message308801%_))
                                          _%val308808%_))
                                       (_%irritants308824%_
                                        _%irritants308804%_))
                                  (##fast-call
                                   gxc#__raise-compiler-bug
                                   _%where308795%_
                                   _%origin308798%_
                                   _%message308811%_
                                   _%irritants308824%_))
                                '#!void)
                            (let* ((_%h308833%_ _%seen308358%_)
                                   (_%key308836%_ _%id308688%_)
                                   (_%value308839%_ '#t)
                                   (_%key308861%_
                                    (let ((_%owner308853%_ _%h308833%_)
                                          (_%candidate308855%_ _%key308836%_))
                                      _%candidate308855%_))
                                   (_%value308871%_
                                    (let ((_%owner308863%_ _%h308833%_)
                                          (_%candidate308865%_
                                           _%value308839%_))
                                      _%candidate308865%_)))
                              (##fast-call
                               __hash-put!
                               _%h308833%_
                               _%key308861%_
                               _%value308871%_))
                            (if (##structure-direct-instance-of?
                                 _%exit308760%_
                                 'gxc#flow-branch::t)
                                (let ()
                                  (if _%expression308759%_
                                      (let* ((_%where308874%_
                                              '"\"gerbil/compiler/optimize-flow.ss\"@86.35-86.41")
                                             (_%origin308877%_ 'region)
                                             (_%message308880%_
                                              '"branch block has an expression")
                                             (_%irritants308883%_
                                              (cons _%id308688%_ '()))
                                             (_%message308890%_
                                              (let ((_%val308887%_
                                                     _%message308880%_))
                                                _%val308887%_))
                                             (_%irritants308904%_
                                              _%irritants308883%_))
                                        (##fast-call
                                         gxc#__raise-compiler-bug
                                         _%where308874%_
                                         _%origin308877%_
                                         _%message308890%_
                                         _%irritants308904%_))
                                      '#!void)
                                  (let* ((_%exit308911%_
                                          (let ((_%val308908%_ _%exit308760%_))
                                            _%val308908%_))
                                         (_%join308914%_
                                          (##unchecked-structure-ref
                                           _%exit308911%_
                                           '4
                                           '#f
                                           '#f))
                                         (_%K308945%_
                                          (let* ((_%id308917%_
                                                  (##unchecked-structure-ref
                                                   _%exit308911%_
                                                   '2
                                                   '#f
                                                   '#f))
                                                 (_%stop308920%_
                                                  _%join308914%_)
                                                 (_%id308927%_
                                                  (let ((_%val308924%_
                                                         _%id308917%_))
                                                    _%val308924%_))
                                                 (_%stop308941%_
                                                  _%stop308920%_))
                                            (declare (not safe))
                                            (_%__region308371%_
                                             _%id308927%_
                                             _%stop308941%_)))
                                         (_%E308976%_
                                          (let* ((_%id308947%_
                                                  (##unchecked-structure-ref
                                                   _%exit308911%_
                                                   '3
                                                   '#f
                                                   '#f))
                                                 (_%stop308950%_
                                                  _%join308914%_)
                                                 (_%id308957%_
                                                  (let ((_%val308954%_
                                                         _%id308947%_))
                                                    _%val308954%_))
                                                 (_%stop308972%_
                                                  _%stop308950%_))
                                            (declare (not safe))
                                            (_%__region308371%_
                                             _%id308957%_
                                             _%stop308972%_)))
                                         (_%branch308978%_
                                          (let ((__tmp311169
                                                 (cons '%#if
                                                       (cons (##unchecked-structure-ref
                                                              _%exit308911%_
                                                              '1
                                                              '#f
                                                              '#f)
                                                             (cons _%K308945%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%E308976%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (##fast-call
                                             gxc#xform-wrap-source
                                             __tmp311169
                                             _%source308761%_)))
                                         (_%expression308981%_
                                          _%branch308978%_)
                                         (_%next308984%_ _%join308914%_)
                                         (_%stop308987%_ _%stop308693%_)
                                         (_%source308990%_ _%source308761%_)
                                         (_%next309002%_ _%next308984%_)
                                         (_%stop309021%_ _%stop308987%_))
                                    (declare (not safe))
                                    (_%__sequence308368%_
                                     _%expression308981%_
                                     _%next309002%_
                                     _%stop309021%_
                                     _%source308990%_)))
                                (let ()
                                  (if _%expression308759%_
                                      '#!void
                                      (let* ((_%where309026%_
                                              '"\"gerbil/compiler/optimize-flow.ss\"@94.37-94.43")
                                             (_%origin309029%_ 'region)
                                             (_%message309032%_
                                              '"flow block has no expression")
                                             (_%irritants309035%_
                                              (cons _%id308688%_ '()))
                                             (_%message309042%_
                                              (let ((_%val309039%_
                                                     _%message309032%_))
                                                _%val309039%_))
                                             (_%irritants309056%_
                                              _%irritants309035%_))
                                        (##fast-call
                                         gxc#__raise-compiler-bug
                                         _%where309026%_
                                         _%origin309029%_
                                         _%message309042%_
                                         _%irritants309056%_)))
                                  (if (##structure-direct-instance-of?
                                       _%exit308760%_
                                       'gxc#flow-return::t)
                                      (let ()
                                        (if _%stop308693%_
                                            (let* ((_%where309061%_
                                                    '"\"gerbil/compiler/optimize-flow.ss\"@97.31-97.37")
                                                   (_%origin309064%_ 'region)
                                                   (_%message309067%_
                                                    '"return before flow join")
                                                   (_%irritants309070%_
                                                    (cons _%id308688%_
                                                          (cons _%stop308693%_
                                                                '())))
                                                   (_%message309077%_
                                                    (let ((_%val309074%_
                                                           _%message309067%_))
                                                      _%val309074%_))
                                                   (_%irritants309091%_
                                                    _%irritants309070%_))
                                              (##fast-call
                                               gxc#__raise-compiler-bug
                                               _%where309061%_
                                               _%origin309064%_
                                               _%message309077%_
                                               _%irritants309091%_))
                                            '#!void)
                                        _%expression308759%_)
                                      (if (##structure-direct-instance-of?
                                           _%exit308760%_
                                           'gxc#flow-next::t)
                                          (let* ((_%exit309099%_
                                                  (let ((_%val309096%_
                                                         _%exit308760%_))
                                                    _%val309096%_))
                                                 (_%expression309103%_
                                                  _%expression308759%_)
                                                 (_%next309106%_
                                                  (##unchecked-structure-ref
                                                   _%exit309099%_
                                                   '1
                                                   '#f
                                                   '#f))
                                                 (_%stop309109%_
                                                  _%stop308693%_)
                                                 (_%source309112%_
                                                  _%source308761%_)
                                                 (_%next309124%_
                                                  _%next309106%_)
                                                 (_%stop309140%_
                                                  _%stop309109%_))
                                            (declare (not safe))
                                            (_%__sequence308368%_
                                             _%expression309103%_
                                             _%next309124%_
                                             _%stop309140%_
                                             _%source309112%_))
                                          (if (##structure-direct-instance-of?
                                               _%exit308760%_
                                               'gxc#flow-abort::t)
                                              (let ()
                                                (if (let* ((_%__stx311084311085%_
                                                            _%expression308759%_)
                                                           (_%$%g309146309164%_
                                                            (lambda ()
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; invalid match target"
                         _%__stx311084311085%_)))))
              (let ((_%__kont311086311087%_ (lambda () '#t))
                    (_%__kont311088311089%_ (lambda () '#f)))
                (if (let () (##fast-call gx#stx-pair? _%__stx311084311085%_))
                    (let ((_%$%e309148309176%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx311084311085%_))))
                      (let ((_%$%tl309150309181%_ (##cdr _%$%e309148309176%_))
                            (_%$%hd309149309179%_ (##car _%$%e309148309176%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd309149309179%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#begin-annotation
                                   _%$%hd309149309179%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl309150309181%_))
                                    (let ((_%$%e309151309184%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl309150309181%_))))
                                      (let ((_%$%tl309153309189%_
                                             (##cdr _%$%e309151309184%_))
                                            (_%$%hd309152309187%_
                                             (##car _%$%e309151309184%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd309152309187%_))
                                            (let ((_%$%e309154309192%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd309152309187%_))))
                                              (let ((_%$%tl309156309197%_
                                                     (##cdr _%$%e309154309192%_))
                                                    (_%$%hd309155309195%_
                                                     (##car _%$%e309154309192%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd309155309195%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '@abort
                                                           _%$%hd309155309195%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl309156309197%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl309153309189%_))
                        (let ((_%$%e309157309200%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl309153309189%_))))
                          (let ((_%$%tl309159309205%_
                                 (##cdr _%$%e309157309200%_))
                                (_%$%hd309158309203%_
                                 (##car _%$%e309157309200%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl309159309205%_))
                                (_%__kont311086311087%_)
                                (_%__kont311088311089%_))))
                        (_%__kont311088311089%_))
                    (_%__kont311088311089%_))
                (_%__kont311088311089%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont311088311089%_))))
                                            (_%__kont311088311089%_))))
                                    (_%__kont311088311089%_))
                                (_%__kont311088311089%_))
                            (_%__kont311088311089%_))))
                    (_%__kont311088311089%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void
                                                    (let* ((_%where309213%_
                                                            '"\"gerbil/compiler/optimize-flow.ss\"@106.22-106.28")
                                                           (_%origin309216%_
                                                            'region)
                                                           (_%message309219%_
                                                            '"flow abort lacks nonreturn evidence")
                                                           (_%irritants309222%_
                                                            (cons _%id308688%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
                   (_%message309229%_
                    (let ((_%val309226%_ _%message309219%_)) _%val309226%_))
                   (_%irritants309243%_ _%irritants309222%_))
              (##fast-call
               gxc#__raise-compiler-bug
               _%where309213%_
               _%origin309216%_
               _%message309229%_
               _%irritants309243%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let* ((_%exit309250%_
                                                        (let ((_%val309247%_
                                                               _%exit308760%_))
                                                          _%val309247%_))
                                                       (_%expression309253%_
                                                        _%expression308759%_)
                                                       (_%next309256%_
                                                        (##unchecked-structure-ref
                                                         _%exit309250%_
                                                         '1
                                                         '#f
                                                         '#f))
                                                       (_%stop309259%_
                                                        _%stop308693%_)
                                                       (_%source309262%_
                                                        _%source308761%_)
                                                       (_%next309274%_
                                                        _%next309256%_)
                                                       (_%stop309290%_
                                                        _%stop309259%_))
                                                  (declare (not safe))
                                                  (_%__sequence308368%_
                                                   _%expression309253%_
                                                   _%next309274%_
                                                   _%stop309290%_
                                                   _%source309262%_)))
                                              (let* ((_%where309295%_
                                                      '"\"gerbil/compiler/optimize-flow.ss\"@109.25-109.31")
                                                     (_%origin309298%_ 'region)
                                                     (_%message309301%_
                                                      '"invalid flow exit")
                                                     (_%irritants309304%_
                                                      (cons _%exit308760%_
                                                            '()))
                                                     (_%message309311%_
                                                      (let ((_%val309308%_
                                                             _%message309301%_))
                                                        _%val309308%_))
                                                     (_%irritants309325%_
                                                      _%irritants309304%_))
                                                (##fast-call
                                                 gxc#__raise-compiler-bug
                                                 _%where309295%_
                                                 _%origin309298%_
                                                 _%message309311%_
                                                 _%irritants309325%_))))))))))))
                   (_%region308372%_
                    (lambda (_%id308642%_ _%stop308643%_)
                      (let* ((_%id308655%_
                              (let ((_%val308652%_ _%id308642%_))
                                (if (fixnum? _%val308652%_)
                                    _%val308652%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@76.19-76.21"
                                         '(fixnum? val)
                                         _%val308652%_))
                                      '#!void))))
                             (_%stop308668%_
                              (let ((_%val308660%_ _%stop308643%_))
                                (if (or (not _%val308660%_)
                                        (fixnum? _%val308660%_))
                                    _%val308660%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@76.34-76.38"
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         _%val308660%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__region308371%_ _%id308655%_ _%stop308668%_)))))
            (for-each
             (lambda (_%block308374%_)
               (let* ((_%block308386%_
                       (let ((_%val308383%_ _%block308374%_))
                         (if (##structure-direct-instance-of?
                              _%val308383%_
                              'gxc#flow-block::t)
                             _%val308383%_
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (__raise-contract-violation
                                  '"\"gerbil/compiler/optimize-flow.ss\"@111.17-111.22"
                                  '(flow-block? val)
                                  _%val308383%_))
                               '#!void))))
                      (_%id308398%_
                       (##unchecked-structure-ref _%block308386%_ '1 '#f '#f)))
                 (if (##fx< _%id308398%_ '0)
                     (let* ((_%where308402%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@113.31-113.49")
                            (_%origin308405%_ 'flow-graph->syntax)
                            (_%message308408%_ '"invalid flow block id")
                            (_%irritants308411%_ (cons _%id308398%_ '()))
                            (_%message308418%_
                             (let ((_%val308415%_ _%message308408%_))
                               _%val308415%_))
                            (_%irritants308431%_ _%irritants308411%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where308402%_
                        _%origin308405%_
                        _%message308418%_
                        _%irritants308431%_))
                     '#!void)
                 (if (let* ((_%h308440%_ _%blocks308357%_)
                            (_%key308443%_ _%id308398%_)
                            (_%key308464%_
                             (let ((_%owner308456%_ _%h308440%_)
                                   (_%candidate308458%_ _%key308443%_))
                               _%candidate308458%_)))
                       (##fast-call __hash-get _%h308440%_ _%key308464%_))
                     (let* ((_%where308466%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@114.43-114.61")
                            (_%origin308469%_ 'flow-graph->syntax)
                            (_%message308472%_ '"duplicate flow block")
                            (_%irritants308475%_ (cons _%id308398%_ '()))
                            (_%message308482%_
                             (let ((_%val308479%_ _%message308472%_))
                               _%val308479%_))
                            (_%irritants308495%_ _%irritants308475%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where308466%_
                        _%origin308469%_
                        _%message308482%_
                        _%irritants308495%_))
                     '#!void)
                 (let* ((_%h308504%_ _%blocks308357%_)
                        (_%key308507%_ _%id308398%_)
                        (_%value308510%_ _%block308386%_)
                        (_%key308532%_
                         (let ((_%owner308524%_ _%h308504%_)
                               (_%candidate308526%_ _%key308507%_))
                           _%candidate308526%_))
                        (_%value308542%_
                         (let ((_%owner308534%_ _%h308504%_)
                               (_%candidate308536%_ _%value308510%_))
                           _%candidate308536%_)))
                   (##fast-call
                    __hash-put!
                    _%h308504%_
                    _%key308532%_
                    _%value308542%_))))
             (##unchecked-structure-ref _%graph308345%_ '2 '#f '#f))
            (let ((_%result308572%_
                   (let* ((_%id308544%_
                           (##unchecked-structure-ref
                            _%graph308345%_
                            '1
                            '#f
                            '#f))
                          (_%stop308547%_ '#f)
                          (_%id308554%_
                           (let ((_%val308551%_ _%id308544%_)) _%val308551%_))
                          (_%stop308568%_ _%stop308547%_))
                     (declare (not safe))
                     (_%__region308371%_ _%id308554%_ _%stop308568%_))))
              (if (##fx= (let ((_%h308580%_ _%seen308358%_))
                           (##fast-call __hash-length _%h308580%_))
                         (let ((_%h308597%_ _%blocks308357%_))
                           (##fast-call __hash-length _%h308597%_)))
                  '#!void
                  (let* ((_%where308609%_
                          '"\"gerbil/compiler/optimize-flow.ss\"@119.14-119.32")
                         (_%origin308612%_ 'flow-graph->syntax)
                         (_%message308615%_ '"orphan flow blocks")
                         (_%irritants308618%_ (cons _%graph308345%_ '()))
                         (_%message308625%_
                          (let ((_%val308622%_ _%message308615%_))
                            _%val308622%_))
                         (_%irritants308638%_ _%irritants308618%_))
                    (##fast-call
                     gxc#__raise-compiler-bug
                     _%where308609%_
                     _%origin308612%_
                     _%message308625%_
                     _%irritants308638%_)))
              _%result308572%_))))))
  (define gxc#flow-graph->syntax
    (lambda (_%graph308312%_)
      (let ((_%graph308324%_
             (let ((_%val308321%_ _%graph308312%_))
               (if (##structure-direct-instance-of?
                    _%val308321%_
                    'gxc#flow-graph::t)
                   _%val308321%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/optimize-flow.ss\"@67.27-67.32"
                        '(flow-graph? val)
                        _%val308321%_))
                     '#!void)))))
        (gxc#__flow-graph->syntax _%graph308324%_))))
  (define gxc#__verify-flow-graph
    (lambda (_%graph308277%_)
      (let ((_%graph308286%_ _%graph308277%_))
        (let* ((_%graph308298%_ _%graph308286%_)
               (_%graph308305%_
                (let ((_%val308302%_ _%graph308298%_)) _%val308302%_)))
          (gxc#__flow-graph->syntax _%graph308305%_))
        '#t)))
  (define gxc#verify-flow-graph
    (lambda (_%graph308253%_)
      (let ((_%graph308265%_
             (let ((_%val308262%_ _%graph308253%_))
               (if (##structure-direct-instance-of?
                    _%val308262%_
                    'gxc#flow-graph::t)
                   _%val308262%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/optimize-flow.ss\"@122.26-122.31"
                        '(flow-graph? val)
                        _%val308262%_))
                     '#!void)))))
        (gxc#__verify-flow-graph _%graph308265%_))))
  (define gxc#flow-value::t
    (let ((__tmp311171 (list)) (__tmp311170 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#flow-value::t
       'flow-value
       __tmp311171
       '(id)
       __tmp311170
       '#f)))
  (define gxc#flow-value?
    (let () (##fast-call __make-class-predicate gxc#flow-value::t)))
  (define gxc#flow-value-id
    (let () (##fast-call __make-class-slot-accessor gxc#flow-value::t 'id)))
  (define gxc#flow-value-unchecked-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-value::t 'id)))
  (define gxc#&flow-value-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value::t
       'id)))
  (define gxc#&flow-value-unchecked-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#flow-value::t 'id)))
  (define gxc#__make-flow-value
    (lambda (_%id308232%_)
      (let ((_%id308241%_ _%id308232%_))
        (##structure gxc#flow-value::t _%id308241%_))))
  (define gxc#make-flow-value
    (lambda (_%id308208%_)
      (let ((_%id308220%_
             (let ((_%val308217%_ _%id308208%_))
               (if (fixnum? _%val308217%_)
                   _%val308217%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        'gerbil/compiler/optimize-flow
                        '(fixnum? val)
                        _%val308217%_))
                     '#!void)))))
        (gxc#__make-flow-value _%id308220%_))))
  (define gxc#__flow-value-id-set!
    (lambda (_%$obj308183%_ _%id308184%_)
      (let* ((_%$obj308193%_ _%$obj308183%_) (_%id308198%_ _%id308184%_))
        (##unchecked-structure-set! _%$obj308193%_ _%id308198%_ '1 '#f '#f))))
  (define gxc#flow-value-id-set!
    (lambda (_%$obj308150%_ _%id308152%_)
      (let* ((_%$obj308165%_
              (let ((_%val308162%_ _%$obj308150%_))
                (if (##structure-instance-of? _%val308162%_ 'gxc#flow-value::t)
                    _%val308162%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-value? val)
                         _%val308162%_))
                      '#!void))))
             (_%id308173%_
              (let ((_%val308170%_ _%id308152%_))
                (if (fixnum? _%val308170%_)
                    _%val308170%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val308170%_))
                      '#!void)))))
        (gxc#__flow-value-id-set! _%$obj308165%_ _%id308173%_))))
  (define gxc#flow-bundle::t
    (let ((__tmp311173 (list gxc#flow-value::t))
          (__tmp311172
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-bundle::t
       'flow-bundle
       __tmp311173
       '(block)
       __tmp311172
       '#f)))
  (define gxc#flow-bundle?
    (let () (##fast-call __make-class-predicate gxc#flow-bundle::t)))
  (define gxc#flow-bundle-block
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-bundle::t 'block)))
  (define gxc#flow-bundle-id
    (let () (##fast-call __make-class-slot-accessor gxc#flow-bundle::t 'id)))
  (define gxc#flow-bundle-unchecked-block-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-bundle::t 'block)))
  (define gxc#flow-bundle-unchecked-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-bundle::t 'id)))
  (define gxc#&flow-bundle-block
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-bundle::t
       'block)))
  (define gxc#&flow-bundle-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-bundle::t
       'id)))
  (define gxc#&flow-bundle-unchecked-block-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-bundle::t
       'block)))
  (define gxc#&flow-bundle-unchecked-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-bundle::t
       'id)))
  (define gxc#__make-flow-bundle
    (lambda (_%id308125%_ _%block308126%_)
      (let* ((_%id308135%_ _%id308125%_) (_%block308140%_ _%block308126%_))
        (##structure gxc#flow-bundle::t _%id308135%_ _%block308140%_))))
  (define gxc#make-flow-bundle
    (lambda (_%id308094%_ _%block308095%_)
      (let* ((_%id308107%_
              (let ((_%val308104%_ _%id308094%_))
                (if (fixnum? _%val308104%_)
                    _%val308104%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val308104%_))
                      '#!void))))
             (_%block308115%_
              (let ((_%val308112%_ _%block308095%_))
                (if (fixnum? _%val308112%_)
                    _%val308112%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val308112%_))
                      '#!void)))))
        (gxc#__make-flow-bundle _%id308107%_ _%block308115%_))))
  (define gxc#__flow-bundle-block-set!
    (lambda (_%$obj308069%_ _%block308070%_)
      (let* ((_%$obj308079%_ _%$obj308069%_) (_%block308084%_ _%block308070%_))
        (##unchecked-structure-set!
         _%$obj308079%_
         _%block308084%_
         '2
         '#f
         '#f))))
  (define gxc#flow-bundle-block-set!
    (lambda (_%$obj308037%_ _%block308038%_)
      (let* ((_%$obj308051%_
              (let ((_%val308048%_ _%$obj308037%_))
                (if (##structure-direct-instance-of?
                     _%val308048%_
                     'gxc#flow-bundle::t)
                    _%val308048%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-bundle? val)
                         _%val308048%_))
                      '#!void))))
             (_%block308059%_
              (let ((_%val308056%_ _%block308038%_))
                (if (fixnum? _%val308056%_)
                    _%val308056%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val308056%_))
                      '#!void)))))
        (gxc#__flow-bundle-block-set! _%$obj308051%_ _%block308059%_))))
  (define gxc#__flow-bundle-id-set!
    (lambda (_%$obj308012%_ _%id308013%_)
      (let* ((_%$obj308022%_ _%$obj308012%_) (_%id308027%_ _%id308013%_))
        (##unchecked-structure-set! _%$obj308022%_ _%id308027%_ '1 '#f '#f))))
  (define gxc#flow-bundle-id-set!
    (lambda (_%$obj307979%_ _%id307981%_)
      (let* ((_%$obj307994%_
              (let ((_%val307991%_ _%$obj307979%_))
                (if (##structure-direct-instance-of?
                     _%val307991%_
                     'gxc#flow-bundle::t)
                    _%val307991%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-bundle? val)
                         _%val307991%_))
                      '#!void))))
             (_%id308002%_
              (let ((_%val307999%_ _%id307981%_))
                (if (fixnum? _%val307999%_)
                    _%val307999%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val307999%_))
                      '#!void)))))
        (gxc#__flow-bundle-id-set! _%$obj307994%_ _%id308002%_))))
  (define gxc#flow-value-join::t
    (let ((__tmp311175 (list gxc#flow-value::t))
          (__tmp311174
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-value-join::t
       'flow-value-join
       __tmp311175
       '(branch inputs)
       __tmp311174
       '#f)))
  (define gxc#flow-value-join?
    (let () (##fast-call __make-class-predicate gxc#flow-value-join::t)))
  (define gxc#flow-value-join-branch
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-join::t 'branch)))
  (define gxc#flow-value-join-inputs
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-join::t 'inputs)))
  (define gxc#flow-value-join-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-join::t 'id)))
  (define gxc#flow-value-join-unchecked-branch-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-join::t 'branch)))
  (define gxc#flow-value-join-unchecked-inputs-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-join::t 'inputs)))
  (define gxc#flow-value-join-unchecked-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-join::t 'id)))
  (define gxc#&flow-value-join-branch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-join::t
       'branch)))
  (define gxc#&flow-value-join-inputs
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-join::t
       'inputs)))
  (define gxc#&flow-value-join-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-join::t
       'id)))
  (define gxc#&flow-value-join-unchecked-branch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-join::t
       'branch)))
  (define gxc#&flow-value-join-unchecked-inputs-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-join::t
       'inputs)))
  (define gxc#&flow-value-join-unchecked-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-join::t
       'id)))
  (define gxc#__make-flow-value-join
    (lambda (_%id307950%_ _%branch307951%_ _%inputs307952%_)
      (let* ((_%id307961%_ _%id307950%_)
             (_%branch307966%_ _%branch307951%_)
             (_%inputs307969%_ _%inputs307952%_))
        (##structure
         gxc#flow-value-join::t
         _%id307961%_
         _%branch307966%_
         _%inputs307969%_))))
  (define gxc#make-flow-value-join
    (lambda (_%id307910%_ _%branch307911%_ _%inputs307912%_)
      (let* ((_%id307924%_
              (let ((_%val307921%_ _%id307910%_))
                (if (fixnum? _%val307921%_)
                    _%val307921%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val307921%_))
                      '#!void))))
             (_%branch307932%_
              (let ((_%val307929%_ _%branch307911%_))
                (if (fixnum? _%val307929%_)
                    _%val307929%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val307929%_))
                      '#!void))))
             (_%inputs307940%_
              (let ((_%val307935%_ _%inputs307912%_))
                (if (let () (##fast-call list-of?__1 true _%val307935%_))
                    _%val307935%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         _%val307935%_))
                      '#!void)))))
        (gxc#__make-flow-value-join
         _%id307924%_
         _%branch307932%_
         _%inputs307940%_))))
  (define gxc#__flow-value-join-branch-set!
    (lambda (_%$obj307885%_ _%branch307886%_)
      (let* ((_%$obj307895%_ _%$obj307885%_)
             (_%branch307900%_ _%branch307886%_))
        (##unchecked-structure-set!
         _%$obj307895%_
         _%branch307900%_
         '2
         '#f
         '#f))))
  (define gxc#flow-value-join-branch-set!
    (lambda (_%$obj307853%_ _%branch307854%_)
      (let* ((_%$obj307867%_
              (let ((_%val307864%_ _%$obj307853%_))
                (if (##structure-direct-instance-of?
                     _%val307864%_
                     'gxc#flow-value-join::t)
                    _%val307864%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-value-join? val)
                         _%val307864%_))
                      '#!void))))
             (_%branch307875%_
              (let ((_%val307872%_ _%branch307854%_))
                (if (fixnum? _%val307872%_)
                    _%val307872%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val307872%_))
                      '#!void)))))
        (gxc#__flow-value-join-branch-set! _%$obj307867%_ _%branch307875%_))))
  (define gxc#__flow-value-join-inputs-set!
    (lambda (_%$obj307828%_ _%inputs307829%_)
      (let* ((_%$obj307838%_ _%$obj307828%_)
             (_%inputs307843%_ _%inputs307829%_))
        (##unchecked-structure-set!
         _%$obj307838%_
         _%inputs307843%_
         '3
         '#f
         '#f))))
  (define gxc#flow-value-join-inputs-set!
    (lambda (_%$obj307794%_ _%inputs307795%_)
      (let* ((_%$obj307808%_
              (let ((_%val307805%_ _%$obj307794%_))
                (if (##structure-direct-instance-of?
                     _%val307805%_
                     'gxc#flow-value-join::t)
                    _%val307805%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-value-join? val)
                         _%val307805%_))
                      '#!void))))
             (_%inputs307818%_
              (let ((_%val307813%_ _%inputs307795%_))
                (if (let () (##fast-call list-of?__1 true _%val307813%_))
                    _%val307813%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         _%val307813%_))
                      '#!void)))))
        (gxc#__flow-value-join-inputs-set! _%$obj307808%_ _%inputs307818%_))))
  (define gxc#__flow-value-join-id-set!
    (lambda (_%$obj307769%_ _%id307770%_)
      (let* ((_%$obj307779%_ _%$obj307769%_) (_%id307784%_ _%id307770%_))
        (##unchecked-structure-set! _%$obj307779%_ _%id307784%_ '1 '#f '#f))))
  (define gxc#flow-value-join-id-set!
    (lambda (_%$obj307736%_ _%id307738%_)
      (let* ((_%$obj307751%_
              (let ((_%val307748%_ _%$obj307736%_))
                (if (##structure-direct-instance-of?
                     _%val307748%_
                     'gxc#flow-value-join::t)
                    _%val307748%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-value-join? val)
                         _%val307748%_))
                      '#!void))))
             (_%id307759%_
              (let ((_%val307756%_ _%id307738%_))
                (if (fixnum? _%val307756%_)
                    _%val307756%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val307756%_))
                      '#!void)))))
        (gxc#__flow-value-join-id-set! _%$obj307751%_ _%id307759%_))))
  (define gxc#flow-value-input::t
    (let ((__tmp311177 (list))
          (__tmp311176
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-value-input::t
       'flow-value-input
       __tmp311177
       '(arm value)
       __tmp311176
       '#f)))
  (define gxc#flow-value-input?
    (let () (##fast-call __make-class-predicate gxc#flow-value-input::t)))
  (define gxc#flow-value-input-arm
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-input::t 'arm)))
  (define gxc#flow-value-input-value
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-input::t 'value)))
  (define gxc#flow-value-input-unchecked-arm-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-input::t 'arm)))
  (define gxc#flow-value-input-unchecked-value-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-input::t 'value)))
  (define gxc#&flow-value-input-arm
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-input::t
       'arm)))
  (define gxc#&flow-value-input-value
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-input::t
       'value)))
  (define gxc#&flow-value-input-unchecked-arm-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-input::t
       'arm)))
  (define gxc#&flow-value-input-unchecked-value-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-input::t
       'value)))
  (define gxc#__make-flow-value-input
    (lambda (_%arm307711%_ _%value307712%_)
      (let* ((_%arm307721%_ _%arm307711%_) (_%value307726%_ _%value307712%_))
        (##structure gxc#flow-value-input::t _%arm307721%_ _%value307726%_))))
  (define gxc#make-flow-value-input
    (lambda (_%arm307680%_ _%value307681%_)
      (let* ((_%arm307693%_
              (let ((_%val307690%_ _%arm307680%_))
                (if (fixnum? _%val307690%_)
                    _%val307690%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val307690%_))
                      '#!void))))
             (_%value307701%_
              (let ((_%val307698%_ _%value307681%_))
                (if (fixnum? _%val307698%_)
                    _%val307698%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val307698%_))
                      '#!void)))))
        (gxc#__make-flow-value-input _%arm307693%_ _%value307701%_))))
  (define gxc#__flow-value-input-arm-set!
    (lambda (_%$obj307655%_ _%arm307656%_)
      (let* ((_%$obj307665%_ _%$obj307655%_) (_%arm307670%_ _%arm307656%_))
        (##unchecked-structure-set! _%$obj307665%_ _%arm307670%_ '1 '#f '#f))))
  (define gxc#flow-value-input-arm-set!
    (lambda (_%$obj307623%_ _%arm307624%_)
      (let* ((_%$obj307637%_
              (let ((_%val307634%_ _%$obj307623%_))
                (if (##structure-direct-instance-of?
                     _%val307634%_
                     'gxc#flow-value-input::t)
                    _%val307634%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-value-input? val)
                         _%val307634%_))
                      '#!void))))
             (_%arm307645%_
              (let ((_%val307642%_ _%arm307624%_))
                (if (fixnum? _%val307642%_)
                    _%val307642%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val307642%_))
                      '#!void)))))
        (gxc#__flow-value-input-arm-set! _%$obj307637%_ _%arm307645%_))))
  (define gxc#__flow-value-input-value-set!
    (lambda (_%$obj307598%_ _%value307599%_)
      (let* ((_%$obj307608%_ _%$obj307598%_) (_%value307613%_ _%value307599%_))
        (##unchecked-structure-set!
         _%$obj307608%_
         _%value307613%_
         '2
         '#f
         '#f))))
  (define gxc#flow-value-input-value-set!
    (lambda (_%$obj307565%_ _%value307567%_)
      (let* ((_%$obj307580%_
              (let ((_%val307577%_ _%$obj307565%_))
                (if (##structure-direct-instance-of?
                     _%val307577%_
                     'gxc#flow-value-input::t)
                    _%val307577%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-value-input? val)
                         _%val307577%_))
                      '#!void))))
             (_%value307588%_
              (let ((_%val307585%_ _%value307567%_))
                (if (fixnum? _%val307585%_)
                    _%val307585%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val307585%_))
                      '#!void)))))
        (gxc#__flow-value-input-value-set! _%$obj307580%_ _%value307588%_))))
  (define gxc#flow-discard::t
    (let ((__tmp311179 (list))
          (__tmp311178
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-discard::t
       'flow-discard
       __tmp311179
       '(value target)
       __tmp311178
       '#f)))
  (define gxc#flow-discard?
    (let () (##fast-call __make-class-predicate gxc#flow-discard::t)))
  (define gxc#flow-discard-value
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-discard::t 'value)))
  (define gxc#flow-discard-target
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-discard::t 'target)))
  (define gxc#flow-discard-unchecked-value-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-discard::t 'value)))
  (define gxc#flow-discard-unchecked-target-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-discard::t 'target)))
  (define gxc#&flow-discard-value
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-discard::t
       'value)))
  (define gxc#&flow-discard-target
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-discard::t
       'target)))
  (define gxc#&flow-discard-unchecked-value-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-discard::t
       'value)))
  (define gxc#&flow-discard-unchecked-target-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-discard::t
       'target)))
  (define gxc#__make-flow-discard
    (lambda (_%value307540%_ _%target307541%_)
      (let* ((_%value307550%_ _%value307540%_)
             (_%target307555%_ _%target307541%_))
        (##structure gxc#flow-discard::t _%value307550%_ _%target307555%_))))
  (define gxc#make-flow-discard
    (lambda (_%value307509%_ _%target307510%_)
      (let* ((_%value307522%_
              (let ((_%val307519%_ _%value307509%_))
                (if (fixnum? _%val307519%_)
                    _%val307519%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val307519%_))
                      '#!void))))
             (_%target307530%_
              (let ((_%val307527%_ _%target307510%_))
                (if (fixnum? _%val307527%_)
                    _%val307527%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val307527%_))
                      '#!void)))))
        (gxc#__make-flow-discard _%value307522%_ _%target307530%_))))
  (define gxc#__flow-discard-value-set!
    (lambda (_%$obj307484%_ _%value307485%_)
      (let* ((_%$obj307494%_ _%$obj307484%_) (_%value307499%_ _%value307485%_))
        (##unchecked-structure-set!
         _%$obj307494%_
         _%value307499%_
         '1
         '#f
         '#f))))
  (define gxc#flow-discard-value-set!
    (lambda (_%$obj307452%_ _%value307453%_)
      (let* ((_%$obj307466%_
              (let ((_%val307463%_ _%$obj307452%_))
                (if (##structure-direct-instance-of?
                     _%val307463%_
                     'gxc#flow-discard::t)
                    _%val307463%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-discard? val)
                         _%val307463%_))
                      '#!void))))
             (_%value307474%_
              (let ((_%val307471%_ _%value307453%_))
                (if (fixnum? _%val307471%_)
                    _%val307471%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val307471%_))
                      '#!void)))))
        (gxc#__flow-discard-value-set! _%$obj307466%_ _%value307474%_))))
  (define gxc#__flow-discard-target-set!
    (lambda (_%$obj307427%_ _%target307428%_)
      (let* ((_%$obj307437%_ _%$obj307427%_)
             (_%target307442%_ _%target307428%_))
        (##unchecked-structure-set!
         _%$obj307437%_
         _%target307442%_
         '2
         '#f
         '#f))))
  (define gxc#flow-discard-target-set!
    (lambda (_%$obj307394%_ _%target307396%_)
      (let* ((_%$obj307409%_
              (let ((_%val307406%_ _%$obj307394%_))
                (if (##structure-direct-instance-of?
                     _%val307406%_
                     'gxc#flow-discard::t)
                    _%val307406%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-discard? val)
                         _%val307406%_))
                      '#!void))))
             (_%target307417%_
              (let ((_%val307414%_ _%target307396%_))
                (if (fixnum? _%val307414%_)
                    _%val307414%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(fixnum? val)
                         _%val307414%_))
                      '#!void)))))
        (gxc#__flow-discard-target-set! _%$obj307409%_ _%target307417%_))))
  (define gxc#flow-values::t
    (let ((__tmp311181 (list))
          (__tmp311180
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-values::t
       'flow-values
       __tmp311181
       '(graph definitions discards result)
       __tmp311180
       '#f)))
  (define gxc#flow-values?
    (let () (##fast-call __make-class-predicate gxc#flow-values::t)))
  (define gxc#flow-values-graph
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-values::t 'graph)))
  (define gxc#flow-values-definitions
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#flow-values::t
       'definitions)))
  (define gxc#flow-values-discards
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-values::t 'discards)))
  (define gxc#flow-values-result
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-values::t 'result)))
  (define gxc#flow-values-unchecked-graph-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-values::t 'graph)))
  (define gxc#flow-values-unchecked-definitions-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-values::t 'definitions)))
  (define gxc#flow-values-unchecked-discards-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-values::t 'discards)))
  (define gxc#flow-values-unchecked-result-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-values::t 'result)))
  (define gxc#&flow-values-graph
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-values::t
       'graph)))
  (define gxc#&flow-values-definitions
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-values::t
       'definitions)))
  (define gxc#&flow-values-discards
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-values::t
       'discards)))
  (define gxc#&flow-values-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-values::t
       'result)))
  (define gxc#&flow-values-unchecked-graph-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-values::t
       'graph)))
  (define gxc#&flow-values-unchecked-definitions-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-values::t
       'definitions)))
  (define gxc#&flow-values-unchecked-discards-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-values::t
       'discards)))
  (define gxc#&flow-values-unchecked-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-values::t
       'result)))
  (define gxc#__make-flow-values
    (lambda (_%graph307361%_
             _%definitions307362%_
             _%discards307363%_
             _%result307364%_)
      (let* ((_%graph307373%_ _%graph307361%_)
             (_%definitions307378%_ _%definitions307362%_)
             (_%discards307381%_ _%discards307363%_)
             (_%result307384%_ _%result307364%_))
        (##structure
         gxc#flow-values::t
         _%graph307373%_
         _%definitions307378%_
         _%discards307381%_
         _%result307384%_))))
  (define gxc#make-flow-values
    (lambda (_%graph307307%_
             _%definitions307308%_
             _%discards307309%_
             _%result307310%_)
      (let* ((_%graph307322%_
              (let ((_%val307319%_ _%graph307307%_))
                (if (##structure-direct-instance-of?
                     _%val307319%_
                     'gxc#flow-graph::t)
                    _%val307319%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-graph? val)
                         _%val307319%_))
                      '#!void))))
             (_%definitions307332%_
              (let ((_%val307327%_ _%definitions307308%_))
                (if (let () (##fast-call list-of?__1 true _%val307327%_))
                    _%val307327%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         _%val307327%_))
                      '#!void))))
             (_%discards307340%_
              (let ((_%val307335%_ _%discards307309%_))
                (if (let () (##fast-call list-of?__1 true _%val307335%_))
                    _%val307335%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         _%val307335%_))
                      '#!void))))
             (_%result307351%_
              (let ((_%val307343%_ _%result307310%_))
                (if (or (not _%val307343%_) (fixnum? _%val307343%_))
                    _%val307343%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         _%val307343%_))
                      '#!void)))))
        (gxc#__make-flow-values
         _%graph307322%_
         _%definitions307332%_
         _%discards307340%_
         _%result307351%_))))
  (define gxc#__flow-values-graph-set!
    (lambda (_%$obj307282%_ _%graph307283%_)
      (let* ((_%$obj307292%_ _%$obj307282%_) (_%graph307297%_ _%graph307283%_))
        (##unchecked-structure-set!
         _%$obj307292%_
         _%graph307297%_
         '1
         '#f
         '#f))))
  (define gxc#flow-values-graph-set!
    (lambda (_%$obj307250%_ _%graph307251%_)
      (let* ((_%$obj307264%_
              (let ((_%val307261%_ _%$obj307250%_))
                (if (##structure-direct-instance-of?
                     _%val307261%_
                     'gxc#flow-values::t)
                    _%val307261%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-values? val)
                         _%val307261%_))
                      '#!void))))
             (_%graph307272%_
              (let ((_%val307269%_ _%graph307251%_))
                (if (##structure-direct-instance-of?
                     _%val307269%_
                     'gxc#flow-graph::t)
                    _%val307269%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-graph? val)
                         _%val307269%_))
                      '#!void)))))
        (gxc#__flow-values-graph-set! _%$obj307264%_ _%graph307272%_))))
  (define gxc#__flow-values-definitions-set!
    (lambda (_%$obj307225%_ _%definitions307226%_)
      (let* ((_%$obj307235%_ _%$obj307225%_)
             (_%definitions307240%_ _%definitions307226%_))
        (##unchecked-structure-set!
         _%$obj307235%_
         _%definitions307240%_
         '2
         '#f
         '#f))))
  (define gxc#flow-values-definitions-set!
    (lambda (_%$obj307191%_ _%definitions307192%_)
      (let* ((_%$obj307205%_
              (let ((_%val307202%_ _%$obj307191%_))
                (if (##structure-direct-instance-of?
                     _%val307202%_
                     'gxc#flow-values::t)
                    _%val307202%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-values? val)
                         _%val307202%_))
                      '#!void))))
             (_%definitions307215%_
              (let ((_%val307210%_ _%definitions307192%_))
                (if (let () (##fast-call list-of?__1 true _%val307210%_))
                    _%val307210%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         _%val307210%_))
                      '#!void)))))
        (gxc#__flow-values-definitions-set!
         _%$obj307205%_
         _%definitions307215%_))))
  (define gxc#__flow-values-discards-set!
    (lambda (_%$obj307166%_ _%discards307167%_)
      (let* ((_%$obj307176%_ _%$obj307166%_)
             (_%discards307181%_ _%discards307167%_))
        (##unchecked-structure-set!
         _%$obj307176%_
         _%discards307181%_
         '3
         '#f
         '#f))))
  (define gxc#flow-values-discards-set!
    (lambda (_%$obj307132%_ _%discards307133%_)
      (let* ((_%$obj307146%_
              (let ((_%val307143%_ _%$obj307132%_))
                (if (##structure-direct-instance-of?
                     _%val307143%_
                     'gxc#flow-values::t)
                    _%val307143%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-values? val)
                         _%val307143%_))
                      '#!void))))
             (_%discards307156%_
              (let ((_%val307151%_ _%discards307133%_))
                (if (let () (##fast-call list-of?__1 true _%val307151%_))
                    _%val307151%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         _%val307151%_))
                      '#!void)))))
        (gxc#__flow-values-discards-set! _%$obj307146%_ _%discards307156%_))))
  (define gxc#__flow-values-result-set!
    (lambda (_%$obj307107%_ _%result307108%_)
      (let* ((_%$obj307117%_ _%$obj307107%_)
             (_%result307122%_ _%result307108%_))
        (##unchecked-structure-set!
         _%$obj307117%_
         _%result307122%_
         '4
         '#f
         '#f))))
  (define gxc#flow-values-result-set!
    (lambda (_%$obj307069%_ _%result307071%_)
      (let* ((_%$obj307084%_
              (let ((_%val307081%_ _%$obj307069%_))
                (if (##structure-direct-instance-of?
                     _%val307081%_
                     'gxc#flow-values::t)
                    _%val307081%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-values? val)
                         _%val307081%_))
                      '#!void))))
             (_%result307097%_
              (let ((_%val307089%_ _%result307071%_))
                (if (or (not _%val307089%_) (fixnum? _%val307089%_))
                    _%val307089%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         _%val307089%_))
                      '#!void)))))
        (gxc#__flow-values-result-set! _%$obj307084%_ _%result307097%_))))
  (define gxc#__fold-flow-values
    (lambda (_%graph306296%_
             _%produce306297%_
             _%merge306298%_
             _%discard306299%_)
      (let* ((_%graph306308%_ _%graph306296%_)
             (_%produce306313%_ _%produce306297%_)
             (_%merge306316%_ _%merge306298%_)
             (_%discard306319%_ _%discard306299%_))
        (let* ((_%graph306329%_ _%graph306308%_)
               (_%graph306336%_
                (let ((_%val306333%_ _%graph306329%_)) _%val306333%_)))
          (gxc#__verify-flow-graph _%graph306336%_))
        (let ((_%blocks306343%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__lookup306348%_
                    (lambda (_%id306960%_)
                      (let* ((_%id306969%_ _%id306960%_)
                             (_%val307050%_
                              (let ((_%$e307013%_
                                     (let* ((_%h306987%_ _%blocks306343%_)
                                            (_%key306990%_ _%id306969%_)
                                            (_%key307011%_
                                             (let ((_%owner307003%_
                                                    _%h306987%_)
                                                   (_%candidate307005%_
                                                    _%key306990%_))
                                               _%candidate307005%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h306987%_
                                        _%key307011%_))))
                                (if _%$e307013%_
                                    _%$e307013%_
                                    (let* ((_%where307016%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@149.40-149.46")
                                           (_%origin307019%_ 'lookup)
                                           (_%message307022%_
                                            '"missing value-flow block")
                                           (_%irritants307025%_
                                            (cons _%id306969%_ '()))
                                           (_%message307032%_
                                            (let ((_%val307029%_
                                                   _%message307022%_))
                                              _%val307029%_))
                                           (_%irritants307046%_
                                            _%irritants307025%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where307016%_
                                       _%origin307019%_
                                       _%message307032%_
                                       _%irritants307046%_))))))
                        (if (##structure-direct-instance-of?
                             _%val307050%_
                             'gxc#flow-block::t)
                            _%val307050%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (__raise-contract-violation
                                 '"\"gerbil/compiler/optimize-flow.ss\"@149.10-149.78"
                                 '(flow-block? val)
                                 _%val307050%_))
                              '#!void)))))
                   (_%lookup306349%_
                    (lambda (_%id306936%_)
                      (let ((_%id306948%_
                             (let ((_%val306945%_ _%id306936%_))
                               (if (fixnum? _%val306945%_)
                                   _%val306945%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        '"\"gerbil/compiler/optimize-flow.ss\"@148.19-148.21"
                                        '(fixnum? val)
                                        _%val306945%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__lookup306348%_ _%id306948%_))))
                   (_%__finish306351%_
                    (lambda (_%value306831%_ _%next306832%_ _%stop306833%_)
                      (let* ((_%value306842%_ _%value306831%_)
                             (_%next306847%_ _%next306832%_)
                             (_%stop306850%_ _%stop306833%_))
                        (if _%value306842%_
                            (if (eqv? _%next306847%_ _%stop306850%_)
                                _%value306842%_
                                (let ((_%next306905%_
                                       (let ((_%val306902%_
                                              (let ((_%$e306863%_
                                                     _%next306847%_))
                                                (if _%$e306863%_
                                                    _%$e306863%_
                                                    (let* ((_%where306866%_
                                                            '"\"gerbil/compiler/optimize-flow.ss\"@155.37-155.43")
                                                           (_%origin306869%_
                                                            'finish)
                                                           (_%message306872%_
                                                            '"missing value continuation")
                                                           (_%irritants306875%_
                                                            (cons _%value306842%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%stop306850%_ '())))
                   (_%message306882%_
                    (let ((_%val306879%_ _%message306872%_)) _%val306879%_))
                   (_%irritants306898%_ _%irritants306875%_))
              (##fast-call
               gxc#__raise-compiler-bug
               _%where306866%_
               _%origin306869%_
               _%message306882%_
               _%irritants306898%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%val306902%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%discard306319%_
                                     _%value306842%_
                                     _%next306905%_))
                                  (let* ((_%id306908%_ _%next306905%_)
                                         (_%stop306911%_ _%stop306850%_)
                                         (_%id306918%_
                                          (let ((_%val306915%_ _%id306908%_))
                                            _%val306915%_))
                                         (_%stop306932%_ _%stop306911%_))
                                    (declare (not safe))
                                    (_%__walk306354%_
                                     _%id306918%_
                                     _%stop306932%_))))
                            '#f))))
                   (_%finish306352%_
                    (lambda (_%value306778%_ _%next306779%_ _%stop306780%_)
                      (let* ((_%value306797%_
                              (let ((_%val306789%_ _%value306778%_))
                                (if (or (not _%val306789%_)
                                        (fixnum? _%val306789%_))
                                    _%val306789%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@150.19-150.24"
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         _%val306789%_))
                                      '#!void))))
                             (_%next306810%_
                              (let ((_%val306802%_ _%next306779%_))
                                (if (or (not _%val306802%_)
                                        (fixnum? _%val306802%_))
                                    _%val306802%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@150.38-150.42"
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         _%val306802%_))
                                      '#!void))))
                             (_%stop306821%_
                              (let ((_%val306813%_ _%stop306780%_))
                                (if (or (not _%val306813%_)
                                        (fixnum? _%val306813%_))
                                    _%val306813%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@150.56-150.60"
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         _%val306813%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__finish306351%_
                         _%value306797%_
                         _%next306810%_
                         _%stop306821%_))))
                   (_%__walk306354%_
                    (lambda (_%id306499%_ _%stop306500%_)
                      (let* ((_%id306509%_ _%id306499%_)
                             (_%stop306514%_ _%stop306500%_)
                             (_%block306538%_
                              (let* ((_%id306524%_ _%id306509%_)
                                     (_%id306531%_
                                      (let ((_%val306528%_ _%id306524%_))
                                        _%val306528%_)))
                                (declare (not safe))
                                (_%__lookup306348%_ _%id306531%_)))
                             (_%block306543%_
                              (let ((_%val306540%_ _%block306538%_))
                                _%val306540%_))
                             (_%exit306547%_
                              (##unchecked-structure-ref
                               _%block306543%_
                               '3
                               '#f
                               '#f)))
                        (if (##structure-direct-instance-of?
                             _%exit306547%_
                             'gxc#flow-abort::t)
                            '#f
                            (if (##structure-direct-instance-of?
                                 _%exit306547%_
                                 'gxc#flow-branch::t)
                                (let* ((_%exit306554%_
                                        (let ((_%val306551%_ _%exit306547%_))
                                          _%val306551%_))
                                       (_%K306587%_
                                        (let* ((_%id306559%_
                                                (##unchecked-structure-ref
                                                 _%exit306554%_
                                                 '2
                                                 '#f
                                                 '#f))
                                               (_%stop306562%_
                                                (##unchecked-structure-ref
                                                 _%exit306554%_
                                                 '4
                                                 '#f
                                                 '#f))
                                               (_%id306569%_
                                                (let ((_%val306566%_
                                                       _%id306559%_))
                                                  _%val306566%_))
                                               (_%stop306583%_ _%stop306562%_))
                                          (declare (not safe))
                                          (_%__walk306354%_
                                           _%id306569%_
                                           _%stop306583%_)))
                                       (_%E306618%_
                                        (let* ((_%id306589%_
                                                (##unchecked-structure-ref
                                                 _%exit306554%_
                                                 '3
                                                 '#f
                                                 '#f))
                                               (_%stop306592%_
                                                (##unchecked-structure-ref
                                                 _%exit306554%_
                                                 '4
                                                 '#f
                                                 '#f))
                                               (_%id306599%_
                                                (let ((_%val306596%_
                                                       _%id306589%_))
                                                  _%val306596%_))
                                               (_%stop306614%_ _%stop306592%_))
                                          (declare (not safe))
                                          (_%__walk306354%_
                                           _%id306599%_
                                           _%stop306614%_)))
                                       (_%value306626%_
                                        (if (or _%K306587%_ _%E306618%_)
                                            (let ((_%val306623%_
                                                   (let ((__tmp311184
                                                          (##unchecked-structure-ref
                                                           _%block306543%_
                                                           '1
                                                           '#f
                                                           '#f))
                                                         (__tmp311183
                                                          (##unchecked-structure-ref
                                                           _%exit306554%_
                                                           '2
                                                           '#f
                                                           '#f))
                                                         (__tmp311182
                                                          (##unchecked-structure-ref
                                                           _%exit306554%_
                                                           '3
                                                           '#f
                                                           '#f)))
                                                     (declare (not safe))
                                                     (_%merge306316%_
                                                      __tmp311184
                                                      __tmp311183
                                                      _%K306587%_
                                                      __tmp311182
                                                      _%E306618%_))))
                                              (if (fixnum? _%val306623%_)
                                                  _%val306623%_
                                                  (begin
                                                    (let ()
                                                      (declare (not safe))
                                                      (__raise-contract-violation
                                                       '"\"gerbil/compiler/optimize-flow.ss\"@168.37-168.88"
                                                       '(fixnum? val)
                                                       _%val306623%_))
                                                    '#!void)))
                                            '#f))
                                       (_%value306629%_ _%value306626%_)
                                       (_%next306632%_
                                        (##unchecked-structure-ref
                                         _%exit306554%_
                                         '4
                                         '#f
                                         '#f))
                                       (_%stop306635%_ _%stop306514%_)
                                       (_%value306647%_ _%value306629%_)
                                       (_%next306665%_ _%next306632%_)
                                       (_%stop306676%_ _%stop306635%_))
                                  (declare (not safe))
                                  (_%__finish306351%_
                                   _%value306647%_
                                   _%next306665%_
                                   _%stop306676%_))
                                (if (##structure-direct-instance-of?
                                     _%exit306547%_
                                     'gxc#flow-return::t)
                                    (let ((_%val306681%_
                                           (let ((__tmp311185
                                                  (##unchecked-structure-ref
                                                   _%block306543%_
                                                   '1
                                                   '#f
                                                   '#f)))
                                             (declare (not safe))
                                             (_%produce306313%_ __tmp311185))))
                                      (if (fixnum? _%val306681%_)
                                          _%val306681%_
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (__raise-contract-violation
                                               '"\"gerbil/compiler/optimize-flow.ss\"@170.36-170.54"
                                               '(fixnum? val)
                                               _%val306681%_))
                                            '#!void)))
                                    (if (##structure-direct-instance-of?
                                         _%exit306547%_
                                         'gxc#flow-next::t)
                                        (let* ((_%exit306688%_
                                                (let ((_%val306685%_
                                                       _%exit306547%_))
                                                  _%val306685%_))
                                               (_%value306695%_
                                                (let ((_%val306692%_
                                                       (let ((__tmp311186
                                                              (##unchecked-structure-ref
                                                               _%block306543%_
                                                               '1
                                                               '#f
                                                               '#f)))
                                                         (declare (not safe))
                                                         (_%produce306313%_
                                                          __tmp311186))))
                                                  (if (fixnum? _%val306692%_)
                                                      _%val306692%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (__raise-contract-violation
                                                           '"\"gerbil/compiler/optimize-flow.ss\"@173.26-173.44"
                                                           '(fixnum? val)
                                                           _%val306692%_))
                                                        '#!void))))
                                               (_%next306698%_
                                                (##unchecked-structure-ref
                                                 _%exit306688%_
                                                 '1
                                                 '#f
                                                 '#f))
                                               (_%stop306701%_ _%stop306514%_)
                                               (_%value306713%_
                                                _%value306695%_)
                                               (_%next306728%_ _%next306698%_)
                                               (_%stop306739%_ _%stop306701%_))
                                          (declare (not safe))
                                          (_%__finish306351%_
                                           _%value306713%_
                                           _%next306728%_
                                           _%stop306739%_))
                                        (let* ((_%where306744%_
                                                '"\"gerbil/compiler/optimize-flow.ss\"@174.23-174.27")
                                               (_%origin306747%_ 'walk)
                                               (_%message306750%_
                                                '"invalid value-flow exit")
                                               (_%irritants306753%_
                                                (cons _%exit306547%_ '()))
                                               (_%message306760%_
                                                (let ((_%val306757%_
                                                       _%message306750%_))
                                                  _%val306757%_))
                                               (_%irritants306774%_
                                                _%irritants306753%_))
                                          (##fast-call
                                           gxc#__raise-compiler-bug
                                           _%where306744%_
                                           _%origin306747%_
                                           _%message306760%_
                                           _%irritants306774%_)))))))))
                   (_%walk306355%_
                    (lambda (_%id306463%_ _%stop306464%_)
                      (let* ((_%id306476%_
                              (let ((_%val306473%_ _%id306463%_))
                                (if (fixnum? _%val306473%_)
                                    _%val306473%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@158.17-158.19"
                                         '(fixnum? val)
                                         _%val306473%_))
                                      '#!void))))
                             (_%stop306489%_
                              (let ((_%val306481%_ _%stop306464%_))
                                (if (or (not _%val306481%_)
                                        (fixnum? _%val306481%_))
                                    _%val306481%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@158.32-158.36"
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         _%val306481%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__walk306354%_ _%id306476%_ _%stop306489%_)))))
            (for-each
             (lambda (_%block306357%_)
               (let* ((_%block306369%_
                       (let ((_%val306366%_ _%block306357%_))
                         (if (##structure-direct-instance-of?
                              _%val306366%_
                              'gxc#flow-block::t)
                             _%val306366%_
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (__raise-contract-violation
                                  '"\"gerbil/compiler/optimize-flow.ss\"@176.17-176.22"
                                  '(flow-block? val)
                                  _%val306366%_))
                               '#!void))))
                      (_%h306387%_ _%blocks306343%_)
                      (_%key306390%_
                       (##unchecked-structure-ref _%block306369%_ '1 '#f '#f))
                      (_%value306393%_ _%block306369%_)
                      (_%key306415%_
                       (let ((_%owner306407%_ _%h306387%_)
                             (_%candidate306409%_ _%key306390%_))
                         _%candidate306409%_))
                      (_%value306425%_
                       (let ((_%owner306417%_ _%h306387%_)
                             (_%candidate306419%_ _%value306393%_))
                         _%candidate306419%_)))
                 (##fast-call
                  __hash-put!
                  _%h306387%_
                  _%key306415%_
                  _%value306425%_)))
             (##unchecked-structure-ref _%graph306308%_ '2 '#f '#f))
            (let* ((_%id306427%_
                    (##unchecked-structure-ref _%graph306308%_ '1 '#f '#f))
                   (_%stop306430%_ '#f)
                   (_%id306437%_
                    (let ((_%val306434%_ _%id306427%_)) _%val306434%_))
                   (_%stop306451%_ _%stop306430%_))
              (declare (not safe))
              (_%__walk306354%_ _%id306437%_ _%stop306451%_)))))))
  (define gxc#fold-flow-values
    (lambda (_%graph306243%_
             _%produce306244%_
             _%merge306245%_
             _%discard306246%_)
      (let* ((_%graph306258%_
              (let ((_%val306255%_ _%graph306243%_))
                (if (##structure-direct-instance-of?
                     _%val306255%_
                     'gxc#flow-graph::t)
                    _%val306255%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-flow.ss\"@144.25-144.30"
                         '(flow-graph? val)
                         _%val306255%_))
                      '#!void))))
             (_%produce306266%_
              (let ((_%val306263%_ _%produce306244%_))
                (if (procedure? _%val306263%_)
                    _%val306263%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-flow.ss\"@144.46-144.53"
                         '(procedure? val)
                         _%val306263%_))
                      '#!void))))
             (_%merge306272%_
              (let ((_%val306269%_ _%merge306245%_))
                (if (procedure? _%val306269%_)
                    _%val306269%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-flow.ss\"@145.25-145.30"
                         '(procedure? val)
                         _%val306269%_))
                      '#!void))))
             (_%discard306278%_
              (let ((_%val306275%_ _%discard306246%_))
                (if (procedure? _%val306275%_)
                    _%val306275%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-flow.ss\"@145.46-145.53"
                         '(procedure? val)
                         _%val306275%_))
                      '#!void)))))
        (gxc#__fold-flow-values
         _%graph306258%_
         _%produce306266%_
         _%merge306272%_
         _%discard306278%_))))
  (define gxc#__flow-value-inputs
    (lambda (_%K-arm306153%_ _%K306154%_ _%E-arm306155%_ _%E306156%_)
      (let ((_%val306233%_
             (let* ((_%K-arm306165%_ _%K-arm306153%_)
                    (_%K306170%_ _%K306154%_)
                    (_%E-arm306173%_ _%E-arm306155%_)
                    (_%E306176%_ _%E306156%_))
               (append (if _%K306170%_
                           (list (let* ((_%arm306186%_ _%K-arm306165%_)
                                        (_%value306189%_ _%K306170%_)
                                        (_%arm306196%_
                                         (let ((_%val306193%_ _%arm306186%_))
                                           _%val306193%_))
                                        (_%value306206%_
                                         (let ((_%val306203%_ _%value306189%_))
                                           _%val306203%_)))
                                   (gxc#__make-flow-value-input
                                    _%arm306196%_
                                    _%value306206%_)))
                           '())
                       (if _%E306176%_
                           (list (let* ((_%arm306210%_ _%E-arm306173%_)
                                        (_%value306213%_ _%E306176%_)
                                        (_%arm306220%_
                                         (let ((_%val306217%_ _%arm306210%_))
                                           _%val306217%_))
                                        (_%value306229%_
                                         (let ((_%val306226%_ _%value306213%_))
                                           _%val306226%_)))
                                   (gxc#__make-flow-value-input
                                    _%arm306220%_
                                    _%value306229%_)))
                           '())))))
        (if (let () (##fast-call list-of?__1 true _%val306233%_))
            _%val306233%_
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/compiler/optimize-flow
                 '((lambda (val) (and (true val) (list-of? true val))) val)
                 _%val306233%_))
              '#!void)))))
  (define gxc#flow-value-inputs
    (lambda (_%K-arm306093%_ _%K306094%_ _%E-arm306095%_ _%E306096%_)
      (let* ((_%K-arm306108%_
              (let ((_%val306105%_ _%K-arm306093%_))
                (if (fixnum? _%val306105%_)
                    _%val306105%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-flow.ss\"@180.26-180.31"
                         '(fixnum? val)
                         _%val306105%_))
                      '#!void))))
             (_%K306121%_
              (let ((_%val306113%_ _%K306094%_))
                (if (or (not _%val306113%_) (fixnum? _%val306113%_))
                    _%val306113%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-flow.ss\"@180.44-180.45"
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         _%val306113%_))
                      '#!void))))
             (_%E-arm306127%_
              (let ((_%val306124%_ _%E-arm306095%_))
                (if (fixnum? _%val306124%_)
                    _%val306124%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-flow.ss\"@181.25-181.30"
                         '(fixnum? val)
                         _%val306124%_))
                      '#!void))))
             (_%E306138%_
              (let ((_%val306130%_ _%E306096%_))
                (if (or (not _%val306130%_) (fixnum? _%val306130%_))
                    _%val306130%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-flow.ss\"@181.43-181.44"
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         _%val306130%_))
                      '#!void)))))
        (gxc#__flow-value-inputs
         _%K-arm306108%_
         _%K306121%_
         _%E-arm306127%_
         _%E306138%_))))
  (define gxc#__flow-value-input-pairs
    (lambda (_%inputs306037%_)
      (let ((_%inputs306046%_ _%inputs306037%_))
        (map (lambda (_%input306058%_)
               (let ((_%input306071%_
                      (let ((_%val306068%_ _%input306058%_))
                        (if (##structure-direct-instance-of?
                             _%val306068%_
                             'gxc#flow-value-input::t)
                            _%val306068%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (__raise-contract-violation
                                 '"\"gerbil/compiler/optimize-flow.ss\"@186.18-186.23"
                                 '(flow-value-input? val)
                                 _%val306068%_))
                              '#!void)))))
                 (cons (##unchecked-structure-ref _%input306071%_ '1 '#f '#f)
                       (##unchecked-structure-ref
                        _%input306071%_
                        '2
                        '#f
                        '#f))))
             _%inputs306046%_))))
  (define gxc#flow-value-input-pairs
    (lambda (_%inputs306006%_)
      (let ((_%inputs306020%_
             (let ((_%val306015%_ _%inputs306006%_))
               (if (let () (##fast-call list-of?__1 true _%val306015%_))
                   _%val306015%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/optimize-flow.ss\"@185.31-185.37"
                        '((lambda (val) (and (true val) (list-of? true val)))
                          val)
                        _%val306015%_))
                     '#!void)))))
        (gxc#__flow-value-input-pairs _%inputs306020%_))))
  (define gxc#__flow-graph-values
    (lambda (_%graph305525%_)
      (let ((_%graph305534%_ _%graph305525%_))
        (letrec* ((_%serial305546%_ '0)
                  (_%definitions305547%_ '())
                  (_%discards305550%_ '())
                  (_%fresh305551%_
                   (lambda ()
                     (let ((_%id306004%_ _%serial305546%_))
                       (set! _%serial305546%_ (+ _%serial305546%_ '1))
                       _%id306004%_)))
                  (_%__produce305553%_
                   (lambda (_%block305955%_)
                     (let* ((_%block305964%_ _%block305955%_)
                            (_%id305976%_
                             (let () (declare (not safe)) (_%fresh305551%_))))
                       (set! _%definitions305547%_
                             (cons (let* ((_%id305978%_ _%id305976%_)
                                          (_%block305981%_ _%block305964%_)
                                          (_%id305988%_
                                           (let ((_%val305985%_ _%id305978%_))
                                             (if (fixnum? _%val305985%_)
                                                 _%val305985%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (__raise-contract-violation
                                                      'gerbil/compiler/optimize-flow
                                                      '(fixnum? val)
                                                      _%val305985%_))
                                                   '#!void))))
                                          (_%block305999%_
                                           (let ((_%val305996%_
                                                  _%block305981%_))
                                             _%val305996%_)))
                                     (gxc#__make-flow-bundle
                                      _%id305988%_
                                      _%block305999%_))
                                   _%definitions305547%_))
                       _%id305976%_)))
                  (_%produce305554%_
                   (lambda (_%block305931%_)
                     (let ((_%block305943%_
                            (let ((_%val305940%_ _%block305931%_))
                              (if (fixnum? _%val305940%_)
                                  _%val305940%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (__raise-contract-violation
                                       '"\"gerbil/compiler/optimize-flow.ss\"@194.18-194.23"
                                       '(fixnum? val)
                                       _%val305940%_))
                                    '#!void)))))
                       (declare (not safe))
                       (_%__produce305553%_ _%block305943%_))))
                  (_%__merge305556%_
                   (lambda (_%branch305802%_
                            _%K-arm305803%_
                            _%K305804%_
                            _%E-arm305805%_
                            _%E305806%_)
                     (let* ((_%branch305815%_ _%branch305802%_)
                            (_%K-arm305820%_ _%K-arm305803%_)
                            (_%K305823%_ _%K305804%_)
                            (_%E-arm305826%_ _%E-arm305805%_)
                            (_%E305829%_ _%E305806%_)
                            (_%id305839%_
                             (let () (declare (not safe)) (_%fresh305551%_))))
                       (set! _%definitions305547%_
                             (cons (let* ((_%id305841%_ _%id305839%_)
                                          (_%branch305844%_ _%branch305815%_)
                                          (_%inputs305904%_
                                           (let* ((_%K-arm305847%_
                                                   _%K-arm305820%_)
                                                  (_%K305850%_ _%K305823%_)
                                                  (_%E-arm305853%_
                                                   _%E-arm305826%_)
                                                  (_%E305856%_ _%E305829%_)
                                                  (_%K-arm305863%_
                                                   (let ((_%val305860%_
                                                          _%K-arm305847%_))
                                                     _%val305860%_))
                                                  (_%K305883%_ _%K305850%_)
                                                  (_%E-arm305889%_
                                                   (let ((_%val305886%_
                                                          _%E-arm305853%_))
                                                     _%val305886%_))
                                                  (_%E305900%_ _%E305856%_))
                                             (gxc#__flow-value-inputs
                                              _%K-arm305863%_
                                              _%K305883%_
                                              _%E-arm305889%_
                                              _%E305900%_)))
                                          (_%id305911%_
                                           (let ((_%val305908%_ _%id305841%_))
                                             (if (fixnum? _%val305908%_)
                                                 _%val305908%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (__raise-contract-violation
                                                      'gerbil/compiler/optimize-flow
                                                      '(fixnum? val)
                                                      _%val305908%_))
                                                   '#!void))))
                                          (_%branch305919%_
                                           (let ((_%val305916%_
                                                  _%branch305844%_))
                                             _%val305916%_))
                                          (_%inputs305927%_ _%inputs305904%_))
                                     (gxc#__make-flow-value-join
                                      _%id305911%_
                                      _%branch305919%_
                                      _%inputs305927%_))
                                   _%definitions305547%_))
                       _%id305839%_)))
                  (_%merge305557%_
                   (lambda (_%branch305740%_
                            _%K-arm305741%_
                            _%K305742%_
                            _%E-arm305743%_
                            _%E305744%_)
                     (let* ((_%branch305756%_
                             (let ((_%val305753%_ _%branch305740%_))
                               (if (fixnum? _%val305753%_)
                                   _%val305753%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        '"\"gerbil/compiler/optimize-flow.ss\"@198.16-198.22"
                                        '(fixnum? val)
                                        _%val305753%_))
                                     '#!void))))
                            (_%K-arm305764%_
                             (let ((_%val305761%_ _%K-arm305741%_))
                               (if (fixnum? _%val305761%_)
                                   _%val305761%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        '"\"gerbil/compiler/optimize-flow.ss\"@198.35-198.40"
                                        '(fixnum? val)
                                        _%val305761%_))
                                     '#!void))))
                            (_%K305775%_
                             (let ((_%val305767%_ _%K305742%_))
                               (if (or (not _%val305767%_)
                                       (fixnum? _%val305767%_))
                                   _%val305767%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        '"\"gerbil/compiler/optimize-flow.ss\"@198.53-198.54"
                                        '((lambda (val)
                                            (or (not val) (fixnum? val)))
                                          val)
                                        _%val305767%_))
                                     '#!void))))
                            (_%E-arm305781%_
                             (let ((_%val305778%_ _%E-arm305743%_))
                               (if (fixnum? _%val305778%_)
                                   _%val305778%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        '"\"gerbil/compiler/optimize-flow.ss\"@199.16-199.21"
                                        '(fixnum? val)
                                        _%val305778%_))
                                     '#!void))))
                            (_%E305792%_
                             (let ((_%val305784%_ _%E305744%_))
                               (if (or (not _%val305784%_)
                                       (fixnum? _%val305784%_))
                                   _%val305784%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        '"\"gerbil/compiler/optimize-flow.ss\"@199.34-199.35"
                                        '((lambda (val)
                                            (or (not val) (fixnum? val)))
                                          val)
                                        _%val305784%_))
                                     '#!void)))))
                       (declare (not safe))
                       (_%__merge305556%_
                        _%branch305756%_
                        _%K-arm305764%_
                        _%K305775%_
                        _%E-arm305781%_
                        _%E305792%_))))
                  (_%__discard305559%_
                   (lambda (_%value305691%_ _%target305692%_)
                     (let* ((_%value305701%_ _%value305691%_)
                            (_%target305706%_ _%target305692%_))
                       (set! _%discards305550%_
                             (cons (let* ((_%value305716%_ _%value305701%_)
                                          (_%target305719%_ _%target305706%_)
                                          (_%value305726%_
                                           (let ((_%val305723%_
                                                  _%value305716%_))
                                             _%val305723%_))
                                          (_%target305736%_
                                           (let ((_%val305733%_
                                                  _%target305719%_))
                                             _%val305733%_)))
                                     (gxc#__make-flow-discard
                                      _%value305726%_
                                      _%target305736%_))
                                   _%discards305550%_)))))
                  (_%discard305560%_
                   (lambda (_%value305660%_ _%target305661%_)
                     (let* ((_%value305673%_
                             (let ((_%val305670%_ _%value305660%_))
                               (if (fixnum? _%val305670%_)
                                   _%val305670%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        '"\"gerbil/compiler/optimize-flow.ss\"@205.18-205.23"
                                        '(fixnum? val)
                                        _%val305670%_))
                                     '#!void))))
                            (_%target305681%_
                             (let ((_%val305678%_ _%target305661%_))
                               (if (fixnum? _%val305678%_)
                                   _%val305678%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        '"\"gerbil/compiler/optimize-flow.ss\"@205.36-205.42"
                                        '(fixnum? val)
                                        _%val305678%_))
                                     '#!void)))))
                       (declare (not safe))
                       (_%__discard305559%_
                        _%value305673%_
                        _%target305681%_)))))
          (let* ((_%result305605%_
                  (let* ((_%graph305562%_ _%graph305534%_)
                         (_%produce305565%_ _%produce305554%_)
                         (_%merge305568%_ _%merge305557%_)
                         (_%discard305571%_ _%discard305560%_)
                         (_%graph305578%_
                          (let ((_%val305575%_ _%graph305562%_))
                            _%val305575%_))
                         (_%produce305589%_
                          (let ((_%val305586%_ _%produce305565%_))
                            _%val305586%_))
                         (_%merge305595%_
                          (let ((_%val305592%_ _%merge305568%_))
                            _%val305592%_))
                         (_%discard305601%_
                          (let ((_%val305598%_ _%discard305571%_))
                            _%val305598%_)))
                    (gxc#__fold-flow-values
                     _%graph305578%_
                     _%produce305589%_
                     _%merge305595%_
                     _%discard305601%_)))
                 (_%graph305608%_ _%graph305534%_)
                 (_%definitions305611%_ (reverse! _%definitions305547%_))
                 (_%discards305614%_ (reverse! _%discards305550%_))
                 (_%result305617%_ _%result305605%_)
                 (_%graph305624%_
                  (let ((_%val305621%_ _%graph305608%_)) _%val305621%_))
                 (_%definitions305637%_
                  (let ((_%val305632%_ _%definitions305611%_))
                    (if (let () (##fast-call list-of?__1 true _%val305632%_))
                        _%val305632%_
                        (begin
                          (let ()
                            (declare (not safe))
                            (__raise-contract-violation
                             'gerbil/compiler/optimize-flow
                             '((lambda (val)
                                 (and (true val) (list-of? true val)))
                               val)
                             _%val305632%_))
                          '#!void))))
                 (_%discards305645%_ _%discards305614%_)
                 (_%result305656%_ _%result305617%_))
            (gxc#__make-flow-values
             _%graph305624%_
             _%definitions305637%_
             _%discards305645%_
             _%result305656%_))))))
  (define gxc#flow-graph-values
    (lambda (_%graph305501%_)
      (let ((_%graph305513%_
             (let ((_%val305510%_ _%graph305501%_))
               (if (##structure-direct-instance-of?
                    _%val305510%_
                    'gxc#flow-graph::t)
                   _%val305510%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/optimize-flow.ss\"@188.26-188.31"
                        '(flow-graph? val)
                        _%val305510%_))
                     '#!void)))))
        (gxc#__flow-graph-values _%graph305513%_))))
  (define gxc#lower-flow-values
    (lambda (_%stx305483%_)
      (let* ((_%graph305486%_ (gxc#lower-flow-graph _%stx305483%_))
             (_%graph305493%_
              (let ((_%val305490%_ _%graph305486%_)) _%val305490%_)))
        (gxc#__flow-graph-values _%graph305493%_))))
  (define gxc#__verify-flow-values
    (lambda (_%view304018%_)
      (let ((_%view304027%_ _%view304018%_))
        (let ((_%definitions304039%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%producers304040%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%joins304041%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%discards304042%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%seen304043%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%seen-discards304044%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__register!304050%_
                    (lambda (_%table305350%_ _%key305351%_ _%value305352%_)
                      (let ((_%table305361%_ _%table305350%_))
                        (if (let* ((_%h305379%_ _%table305361%_)
                                   (_%key305382%_ _%key305351%_)
                                   (_%key305403%_
                                    (let ((_%owner305395%_ _%h305379%_)
                                          (_%candidate305397%_ _%key305382%_))
                                      _%candidate305397%_)))
                              (##fast-call
                               __hash-get
                               _%h305379%_
                               _%key305403%_))
                            (let* ((_%where305405%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@225.39-225.48")
                                   (_%origin305408%_ 'register!)
                                   (_%message305411%_
                                    '"duplicate value-flow definition")
                                   (_%irritants305414%_
                                    (cons _%key305351%_ '()))
                                   (_%message305421%_
                                    (let ((_%val305418%_ _%message305411%_))
                                      _%val305418%_))
                                   (_%irritants305434%_ _%irritants305414%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where305405%_
                               _%origin305408%_
                               _%message305421%_
                               _%irritants305434%_))
                            '#!void)
                        (let* ((_%h305443%_ _%table305361%_)
                               (_%key305446%_ _%key305351%_)
                               (_%value305449%_ _%value305352%_)
                               (_%key305471%_
                                (let ((_%owner305463%_ _%h305443%_)
                                      (_%candidate305465%_ _%key305446%_))
                                  _%candidate305465%_))
                               (_%value305481%_
                                (let ((_%owner305473%_ _%h305443%_)
                                      (_%candidate305475%_ _%value305449%_))
                                  _%candidate305475%_)))
                          (##fast-call
                           __hash-put!
                           _%h305443%_
                           _%key305471%_
                           _%value305481%_)))))
                   (_%register!304051%_
                    (lambda (_%table305327%_ _%key305328%_ _%value305329%_)
                      (let ((_%table305338%_
                             (let ((_g311139_ _%table305327%_))
                               (if (##structure-direct-instance-of?
                                    _g311139_
                                    'HashTable::t)
                                   _g311139_
                                   (let ()
                                     (##fast-call
                                      cast-adapt
                                      HashTable::interface
                                      _g311139_))))))
                        (declare (not safe))
                        (_%__register!304050%_
                         _%table305338%_
                         _%key305328%_
                         _%value305329%_))))
                   (_%__use304053%_
                    (lambda (_%value305196%_)
                      (let ((_%value305205%_ _%value305196%_))
                        (if (let* ((_%h305223%_ _%seen304043%_)
                                   (_%key305226%_
                                    (##unchecked-structure-ref
                                     _%value305205%_
                                     '1
                                     '#f
                                     '#f))
                                   (_%key305247%_
                                    (let ((_%owner305239%_ _%h305223%_)
                                          (_%candidate305241%_ _%key305226%_))
                                      _%candidate305241%_)))
                              (##fast-call
                               __hash-get
                               _%h305223%_
                               _%key305247%_))
                            (let* ((_%where305249%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@228.43-228.46")
                                   (_%origin305252%_ 'use)
                                   (_%message305255%_
                                    '"shared value-flow definition")
                                   (_%irritants305258%_
                                    (cons (##unchecked-structure-ref
                                           _%value305205%_
                                           '1
                                           '#f
                                           '#f)
                                          '()))
                                   (_%message305265%_
                                    (let ((_%val305262%_ _%message305255%_))
                                      _%val305262%_))
                                   (_%irritants305278%_ _%irritants305258%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where305249%_
                               _%origin305252%_
                               _%message305265%_
                               _%irritants305278%_))
                            '#!void)
                        (let* ((_%h305287%_ _%seen304043%_)
                               (_%key305290%_
                                (##unchecked-structure-ref
                                 _%value305205%_
                                 '1
                                 '#f
                                 '#f))
                               (_%value305293%_ '#t)
                               (_%key305315%_
                                (let ((_%owner305307%_ _%h305287%_)
                                      (_%candidate305309%_ _%key305290%_))
                                  _%candidate305309%_))
                               (_%value305325%_
                                (let ((_%owner305317%_ _%h305287%_)
                                      (_%candidate305319%_ _%value305293%_))
                                  _%candidate305319%_)))
                          (##fast-call
                           __hash-put!
                           _%h305287%_
                           _%key305315%_
                           _%value305325%_))
                        (##unchecked-structure-ref
                         _%value305205%_
                         '1
                         '#f
                         '#f))))
                   (_%use304054%_
                    (lambda (_%value305172%_)
                      (let ((_%value305184%_
                             (let ((_%val305181%_ _%value305172%_))
                               (if (##structure-instance-of?
                                    _%val305181%_
                                    'gxc#flow-value::t)
                                   _%val305181%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        '"\"gerbil/compiler/optimize-flow.ss\"@227.16-227.21"
                                        '(flow-value? val)
                                        _%val305181%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__use304053%_ _%value305184%_))))
                   (_%__produce304056%_
                    (lambda (_%block305066%_)
                      (let* ((_%block305075%_ _%block305066%_)
                             (_%value305159%_
                              (let ((_%val305156%_
                                     (let ((_%$e305119%_
                                            (let* ((_%h305093%_
                                                    _%producers304040%_)
                                                   (_%key305096%_
                                                    _%block305075%_)
                                                   (_%key305117%_
                                                    (let ((_%owner305109%_
                                                           _%h305093%_)
                                                          (_%candidate305111%_
                                                           _%key305096%_))
                                                      _%candidate305111%_)))
                                              (##fast-call
                                               __hash-get
                                               _%h305093%_
                                               _%key305117%_))))
                                       (if _%$e305119%_
                                           _%$e305119%_
                                           (let* ((_%where305122%_
                                                   '"\"gerbil/compiler/optimize-flow.ss\"@233.24-233.31")
                                                  (_%origin305125%_ 'produce)
                                                  (_%message305128%_
                                                   '"missing bundle producer")
                                                  (_%irritants305131%_
                                                   (cons _%block305075%_ '()))
                                                  (_%message305138%_
                                                   (let ((_%val305135%_
                                                          _%message305128%_))
                                                     _%val305135%_))
                                                  (_%irritants305152%_
                                                   _%irritants305131%_))
                                             (##fast-call
                                              gxc#__raise-compiler-bug
                                              _%where305122%_
                                              _%origin305125%_
                                              _%message305138%_
                                              _%irritants305152%_))))))
                                (if (##structure-direct-instance-of?
                                     _%val305156%_
                                     'gxc#flow-bundle::t)
                                    _%val305156%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@232.15-233.65"
                                         '(flow-bundle? val)
                                         _%val305156%_))
                                      '#!void))))
                             (_%value305166%_
                              (let ((_%val305163%_ _%value305159%_))
                                _%val305163%_)))
                        (declare (not safe))
                        (_%__use304053%_ _%value305166%_))))
                   (_%produce304057%_
                    (lambda (_%block305042%_)
                      (let ((_%block305054%_
                             (let ((_%val305051%_ _%block305042%_))
                               (if (fixnum? _%val305051%_)
                                   _%val305051%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        '"\"gerbil/compiler/optimize-flow.ss\"@231.20-231.25"
                                        '(fixnum? val)
                                        _%val305051%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__produce304056%_ _%block305054%_))))
                   (_%__merge304059%_
                    (lambda (_%branch304795%_
                             _%K-arm304796%_
                             _%K304797%_
                             _%E-arm304798%_
                             _%E304799%_)
                      (let* ((_%branch304808%_ _%branch304795%_)
                             (_%K-arm304813%_ _%K-arm304796%_)
                             (_%K304816%_ _%K304797%_)
                             (_%E-arm304819%_ _%E-arm304798%_)
                             (_%E304822%_ _%E304799%_)
                             (_%node304901%_
                              (let ((_%$e304864%_
                                     (let* ((_%h304838%_ _%joins304041%_)
                                            (_%key304841%_ _%branch304808%_)
                                            (_%key304862%_
                                             (let ((_%owner304854%_
                                                    _%h304838%_)
                                                   (_%candidate304856%_
                                                    _%key304841%_))
                                               _%candidate304856%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h304838%_
                                        _%key304862%_))))
                                (if _%$e304864%_
                                    _%$e304864%_
                                    (let* ((_%where304867%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@237.28-237.33")
                                           (_%origin304870%_ 'merge)
                                           (_%message304873%_
                                            '"missing bundle join")
                                           (_%irritants304876%_
                                            (cons _%branch304808%_ '()))
                                           (_%message304883%_
                                            (let ((_%val304880%_
                                                   _%message304873%_))
                                              _%val304880%_))
                                           (_%irritants304897%_
                                            _%irritants304876%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where304867%_
                                       _%origin304870%_
                                       _%message304883%_
                                       _%irritants304897%_)))))
                             (_%node304906%_
                              (let ((_%val304903%_ _%node304901%_))
                                (if (##structure-direct-instance-of?
                                     _%val304903%_
                                     'gxc#flow-value-join::t)
                                    _%val304903%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@236.15-236.19"
                                         '(flow-value-join? val)
                                         _%val304903%_))
                                      '#!void)))))
                        (let ((_%expected304978%_
                               (let* ((_%inputs304963%_
                                       (let* ((_%K-arm304910%_ _%K-arm304813%_)
                                              (_%K304913%_ _%K304816%_)
                                              (_%E-arm304916%_ _%E-arm304819%_)
                                              (_%E304919%_ _%E304822%_)
                                              (_%K-arm304926%_
                                               (let ((_%val304923%_
                                                      _%K-arm304910%_))
                                                 _%val304923%_))
                                              (_%K304942%_ _%K304913%_)
                                              (_%E-arm304948%_
                                               (let ((_%val304945%_
                                                      _%E-arm304916%_))
                                                 _%val304945%_))
                                              (_%E304959%_ _%E304919%_))
                                         (gxc#__flow-value-inputs
                                          _%K-arm304926%_
                                          _%K304942%_
                                          _%E-arm304948%_
                                          _%E304959%_)))
                                      (_%inputs304972%_ _%inputs304963%_))
                                 (gxc#__flow-value-input-pairs
                                  _%inputs304972%_))))
                          (if (equal? (let* ((_%inputs304981%_
                                              (##unchecked-structure-ref
                                               _%node304906%_
                                               '3
                                               '#f
                                               '#f))
                                             (_%inputs304990%_
                                              _%inputs304981%_))
                                        (gxc#__flow-value-input-pairs
                                         _%inputs304990%_))
                                      _%expected304978%_)
                              '#!void
                              (let* ((_%where304996%_
                                      '"\"gerbil/compiler/optimize-flow.ss\"@240.18-240.23")
                                     (_%origin304999%_ 'merge)
                                     (_%message305002%_
                                      '"invalid bundle join inputs")
                                     (_%irritants305005%_
                                      (cons _%node304906%_
                                            (cons _%expected304978%_ '())))
                                     (_%message305012%_
                                      (let ((_%val305009%_ _%message305002%_))
                                        _%val305009%_))
                                     (_%irritants305025%_ _%irritants305005%_))
                                (##fast-call
                                 gxc#__raise-compiler-bug
                                 _%where304996%_
                                 _%origin304999%_
                                 _%message305012%_
                                 _%irritants305025%_))))
                        (let* ((_%value305029%_ _%node304906%_)
                               (_%value305036%_
                                (let ((_%val305033%_ _%value305029%_))
                                  _%val305033%_)))
                          (declare (not safe))
                          (_%__use304053%_ _%value305036%_)))))
                   (_%merge304060%_
                    (lambda (_%branch304733%_
                             _%K-arm304734%_
                             _%K304735%_
                             _%E-arm304736%_
                             _%E304737%_)
                      (let* ((_%branch304749%_
                              (let ((_%val304746%_ _%branch304733%_))
                                (if (fixnum? _%val304746%_)
                                    _%val304746%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@234.18-234.24"
                                         '(fixnum? val)
                                         _%val304746%_))
                                      '#!void))))
                             (_%K-arm304757%_
                              (let ((_%val304754%_ _%K-arm304734%_))
                                (if (fixnum? _%val304754%_)
                                    _%val304754%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@234.37-234.42"
                                         '(fixnum? val)
                                         _%val304754%_))
                                      '#!void))))
                             (_%K304768%_
                              (let ((_%val304760%_ _%K304735%_))
                                (if (or (not _%val304760%_)
                                        (fixnum? _%val304760%_))
                                    _%val304760%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@234.55-234.56"
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         _%val304760%_))
                                      '#!void))))
                             (_%E-arm304774%_
                              (let ((_%val304771%_ _%E-arm304736%_))
                                (if (fixnum? _%val304771%_)
                                    _%val304771%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@235.18-235.23"
                                         '(fixnum? val)
                                         _%val304771%_))
                                      '#!void))))
                             (_%E304785%_
                              (let ((_%val304777%_ _%E304737%_))
                                (if (or (not _%val304777%_)
                                        (fixnum? _%val304777%_))
                                    _%val304777%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@235.36-235.37"
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         _%val304777%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__merge304059%_
                         _%branch304749%_
                         _%K-arm304757%_
                         _%K304768%_
                         _%E-arm304774%_
                         _%E304785%_))))
                   (_%__discard304062%_
                    (lambda (_%value304579%_ _%target304580%_)
                      (let* ((_%value304589%_ _%value304579%_)
                             (_%target304594%_ _%target304580%_)
                             (_%node304673%_
                              (let ((_%$e304636%_
                                     (let* ((_%h304610%_ _%discards304042%_)
                                            (_%key304613%_ _%value304589%_)
                                            (_%key304634%_
                                             (let ((_%owner304626%_
                                                    _%h304610%_)
                                                   (_%candidate304628%_
                                                    _%key304613%_))
                                               _%candidate304628%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h304610%_
                                        _%key304634%_))))
                                (if _%$e304636%_
                                    _%$e304636%_
                                    (let* ((_%where304639%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@244.28-244.35")
                                           (_%origin304642%_ 'discard)
                                           (_%message304645%_
                                            '"missing bundle discard")
                                           (_%irritants304648%_
                                            (cons _%value304589%_
                                                  (cons _%target304594%_ '())))
                                           (_%message304655%_
                                            (let ((_%val304652%_
                                                   _%message304645%_))
                                              _%val304652%_))
                                           (_%irritants304669%_
                                            _%irritants304648%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where304639%_
                                       _%origin304642%_
                                       _%message304655%_
                                       _%irritants304669%_)))))
                             (_%node304678%_
                              (let ((_%val304675%_ _%node304673%_))
                                (if (##structure-direct-instance-of?
                                     _%val304675%_
                                     'gxc#flow-discard::t)
                                    _%val304675%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@243.15-243.19"
                                         '(flow-discard? val)
                                         _%val304675%_))
                                      '#!void)))))
                        (if (eqv? (##unchecked-structure-ref
                                   _%node304678%_
                                   '2
                                   '#f
                                   '#f)
                                  _%target304594%_)
                            '#!void
                            (let* ((_%where304682%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@246.16-246.23")
                                   (_%origin304685%_ 'discard)
                                   (_%message304688%_
                                    '"invalid bundle discard target")
                                   (_%irritants304691%_
                                    (cons _%node304678%_
                                          (cons _%target304594%_ '())))
                                   (_%message304698%_
                                    (let ((_%val304695%_ _%message304688%_))
                                      _%val304695%_))
                                   (_%irritants304711%_ _%irritants304691%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where304682%_
                               _%origin304685%_
                               _%message304698%_
                               _%irritants304711%_)))
                        (let* ((_%table304715%_ _%seen-discards304044%_)
                               (_%key304718%_ _%value304589%_)
                               (_%value304721%_ '#t)
                               (_%table304725%_ _%table304715%_))
                          (declare (not safe))
                          (_%__register!304050%_
                           _%table304725%_
                           _%key304718%_
                           _%value304721%_)))))
                   (_%discard304063%_
                    (lambda (_%value304548%_ _%target304549%_)
                      (let* ((_%value304561%_
                              (let ((_%val304558%_ _%value304548%_))
                                (if (fixnum? _%val304558%_)
                                    _%val304558%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@242.20-242.25"
                                         '(fixnum? val)
                                         _%val304558%_))
                                      '#!void))))
                             (_%target304569%_
                              (let ((_%val304566%_ _%target304549%_))
                                (if (fixnum? _%val304566%_)
                                    _%val304566%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@242.38-242.44"
                                         '(fixnum? val)
                                         _%val304566%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__discard304062%_
                         _%value304561%_
                         _%target304569%_)))))
            (for-each
             (lambda (_%node304065%_)
               (let ((_%node304077%_
                      (let ((_%val304074%_ _%node304065%_))
                        (if (##structure-instance-of?
                             _%val304074%_
                             'gxc#flow-value::t)
                            _%val304074%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (__raise-contract-violation
                                 '"\"gerbil/compiler/optimize-flow.ss\"@249.17-249.21"
                                 '(flow-value? val)
                                 _%val304074%_))
                              '#!void)))))
                 (if (##fx< (##unchecked-structure-ref
                             _%node304077%_
                             '1
                             '#f
                             '#f)
                            '0)
                     (let* ((_%where304089%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@250.34-250.52")
                            (_%origin304092%_ 'verify-flow-values)
                            (_%message304095%_ '"negative value id")
                            (_%irritants304098%_
                             (cons (##unchecked-structure-ref
                                    _%node304077%_
                                    '1
                                    '#f
                                    '#f)
                                   '()))
                            (_%message304105%_
                             (let ((_%val304102%_ _%message304095%_))
                               _%val304102%_))
                            (_%irritants304119%_ _%irritants304098%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where304089%_
                        _%origin304092%_
                        _%message304105%_
                        _%irritants304119%_))
                     '#!void)
                 (let* ((_%table304123%_ _%definitions304039%_)
                        (_%key304126%_
                         (##unchecked-structure-ref _%node304077%_ '1 '#f '#f))
                        (_%value304129%_ _%node304077%_)
                        (_%table304133%_ _%table304123%_))
                   (declare (not safe))
                   (_%__register!304050%_
                    _%table304133%_
                    _%key304126%_
                    _%value304129%_))
                 (if (##structure-direct-instance-of?
                      _%node304077%_
                      'gxc#flow-bundle::t)
                     (let* ((_%node304145%_
                             (let ((_%val304142%_ _%node304077%_))
                               _%val304142%_))
                            (_%table304149%_ _%producers304040%_)
                            (_%key304152%_
                             (##unchecked-structure-ref
                              _%node304145%_
                              '2
                              '#f
                              '#f))
                            (_%value304155%_ _%node304145%_)
                            (_%table304159%_ _%table304149%_))
                       (declare (not safe))
                       (_%__register!304050%_
                        _%table304159%_
                        _%key304152%_
                        _%value304155%_))
                     (if (##structure-direct-instance-of?
                          _%node304077%_
                          'gxc#flow-value-join::t)
                         (let* ((_%node304171%_
                                 (let ((_%val304168%_ _%node304077%_))
                                   _%val304168%_))
                                (_%table304175%_ _%joins304041%_)
                                (_%key304178%_
                                 (##unchecked-structure-ref
                                  _%node304171%_
                                  '2
                                  '#f
                                  '#f))
                                (_%value304181%_ _%node304171%_)
                                (_%table304185%_ _%table304175%_))
                           (declare (not safe))
                           (_%__register!304050%_
                            _%table304185%_
                            _%key304178%_
                            _%value304181%_))
                         (let* ((_%where304194%_
                                 '"\"gerbil/compiler/optimize-flow.ss\"@257.21-257.39")
                                (_%origin304197%_ 'verify-flow-values)
                                (_%message304200%_
                                 '"invalid bundle definition")
                                (_%irritants304203%_ (cons _%node304077%_ '()))
                                (_%message304210%_
                                 (let ((_%val304207%_ _%message304200%_))
                                   _%val304207%_))
                                (_%irritants304224%_ _%irritants304203%_))
                           (##fast-call
                            gxc#__raise-compiler-bug
                            _%where304194%_
                            _%origin304197%_
                            _%message304210%_
                            _%irritants304224%_))))))
             (##unchecked-structure-ref _%view304027%_ '2 '#f '#f))
            (for-each
             (lambda (_%node304228%_)
               (let ((_%node304240%_
                      (let ((_%val304237%_ _%node304228%_))
                        (if (##structure-direct-instance-of?
                             _%val304237%_
                             'gxc#flow-discard::t)
                            _%val304237%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (__raise-contract-violation
                                 '"\"gerbil/compiler/optimize-flow.ss\"@260.17-260.21"
                                 '(flow-discard? val)
                                 _%val304237%_))
                              '#!void)))))
                 (if (let* ((_%h304258%_ _%definitions304039%_)
                            (_%key304261%_
                             (##unchecked-structure-ref
                              _%node304240%_
                              '1
                              '#f
                              '#f))
                            (_%key304282%_
                             (let ((_%owner304274%_ _%h304258%_)
                                   (_%candidate304276%_ _%key304261%_))
                               _%candidate304276%_)))
                       (##fast-call __hash-get _%h304258%_ _%key304282%_))
                     '#!void
                     (let* ((_%where304284%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@262.16-262.34")
                            (_%origin304287%_ 'verify-flow-values)
                            (_%message304290%_ '"undefined discarded bundle")
                            (_%irritants304293%_
                             (cons (##unchecked-structure-ref
                                    _%node304240%_
                                    '1
                                    '#f
                                    '#f)
                                   '()))
                            (_%message304300%_
                             (let ((_%val304297%_ _%message304290%_))
                               _%val304297%_))
                            (_%irritants304313%_ _%irritants304293%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where304284%_
                        _%origin304287%_
                        _%message304300%_
                        _%irritants304313%_)))
                 (let* ((_%table304317%_ _%discards304042%_)
                        (_%key304320%_
                         (##unchecked-structure-ref _%node304240%_ '1 '#f '#f))
                        (_%value304323%_ _%node304240%_)
                        (_%table304327%_ _%table304317%_))
                   (declare (not safe))
                   (_%__register!304050%_
                    _%table304327%_
                    _%key304320%_
                    _%value304323%_))))
             (##unchecked-structure-ref _%view304027%_ '3 '#f '#f))
            (let ((_%result304378%_
                   (let* ((_%graph304335%_
                           (##unchecked-structure-ref
                            _%view304027%_
                            '1
                            '#f
                            '#f))
                          (_%produce304338%_ _%produce304057%_)
                          (_%merge304341%_ _%merge304060%_)
                          (_%discard304344%_ _%discard304063%_)
                          (_%graph304351%_
                           (let ((_%val304348%_ _%graph304335%_))
                             _%val304348%_))
                          (_%produce304362%_
                           (let ((_%val304359%_ _%produce304338%_))
                             _%val304359%_))
                          (_%merge304368%_
                           (let ((_%val304365%_ _%merge304341%_))
                             _%val304365%_))
                          (_%discard304374%_
                           (let ((_%val304371%_ _%discard304344%_))
                             _%val304371%_)))
                     (gxc#__fold-flow-values
                      _%graph304351%_
                      _%produce304362%_
                      _%merge304368%_
                      _%discard304374%_))))
              (if (eqv? _%result304378%_
                        (##unchecked-structure-ref _%view304027%_ '4 '#f '#f))
                  '#!void
                  (let* ((_%where304381%_
                          '"\"gerbil/compiler/optimize-flow.ss\"@267.14-267.32")
                         (_%origin304384%_ 'verify-flow-values)
                         (_%message304387%_ '"invalid returned bundle")
                         (_%irritants304390%_
                          (cons (##unchecked-structure-ref
                                 _%view304027%_
                                 '4
                                 '#f
                                 '#f)
                                (cons _%result304378%_ '())))
                         (_%message304397%_
                          (let ((_%val304394%_ _%message304387%_))
                            _%val304394%_))
                         (_%irritants304410%_ _%irritants304390%_))
                    (##fast-call
                     gxc#__raise-compiler-bug
                     _%where304381%_
                     _%origin304384%_
                     _%message304397%_
                     _%irritants304410%_))))
            (if (##fx= (let ((_%h304419%_ _%definitions304039%_))
                         (##fast-call __hash-length _%h304419%_))
                       (let ((_%h304436%_ _%seen304043%_))
                         (##fast-call __hash-length _%h304436%_)))
                '#!void
                (let* ((_%where304448%_
                        '"\"gerbil/compiler/optimize-flow.ss\"@269.12-269.30")
                       (_%origin304451%_ 'verify-flow-values)
                       (_%message304454%_ '"orphan bundle definitions")
                       (_%irritants304457%_ (cons _%view304027%_ '()))
                       (_%message304464%_
                        (let ((_%val304461%_ _%message304454%_))
                          _%val304461%_))
                       (_%irritants304477%_ _%irritants304457%_))
                  (##fast-call
                   gxc#__raise-compiler-bug
                   _%where304448%_
                   _%origin304451%_
                   _%message304464%_
                   _%irritants304477%_)))
            (if (##fx= (let ((_%h304486%_ _%discards304042%_))
                         (##fast-call __hash-length _%h304486%_))
                       (let ((_%h304503%_ _%seen-discards304044%_))
                         (##fast-call __hash-length _%h304503%_)))
                '#!void
                (let* ((_%where304515%_
                        '"\"gerbil/compiler/optimize-flow.ss\"@271.12-271.30")
                       (_%origin304518%_ 'verify-flow-values)
                       (_%message304521%_ '"orphan bundle discards")
                       (_%irritants304524%_ (cons _%view304027%_ '()))
                       (_%message304531%_
                        (let ((_%val304528%_ _%message304521%_))
                          _%val304528%_))
                       (_%irritants304544%_ _%irritants304524%_))
                  (##fast-call
                   gxc#__raise-compiler-bug
                   _%where304515%_
                   _%origin304518%_
                   _%message304531%_
                   _%irritants304544%_)))
            '#t)))))
  (define gxc#verify-flow-values
    (lambda (_%view303994%_)
      (let ((_%view304006%_
             (let ((_%val304003%_ _%view303994%_))
               (if (##structure-direct-instance-of?
                    _%val304003%_
                    'gxc#flow-values::t)
                   _%val304003%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/optimize-flow.ss\"@217.27-217.31"
                        '(flow-values? val)
                        _%val304003%_))
                     '#!void)))))
        (gxc#__verify-flow-values _%view304006%_))))
  (define gxc#__flow-values->syntax
    (lambda (_%view303946%_)
      (let ((_%view303955%_ _%view303946%_))
        (let* ((_%view303967%_ _%view303955%_)
               (_%view303974%_
                (let ((_%val303971%_ _%view303967%_)) _%val303971%_)))
          (gxc#__verify-flow-values _%view303974%_))
        (let* ((_%graph303981%_
                (##unchecked-structure-ref _%view303955%_ '1 '#f '#f))
               (_%graph303988%_
                (let ((_%val303985%_ _%graph303981%_)) _%val303985%_)))
          (gxc#__flow-graph->syntax _%graph303988%_)))))
  (define gxc#flow-values->syntax
    (lambda (_%view303922%_)
      (let ((_%view303934%_
             (let ((_%val303931%_ _%view303922%_))
               (if (##structure-direct-instance-of?
                    _%val303931%_
                    'gxc#flow-values::t)
                   _%val303931%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/optimize-flow.ss\"@274.28-274.32"
                        '(flow-values? val)
                        _%val303931%_))
                     '#!void)))))
        (gxc#__flow-values->syntax _%view303934%_))))
  (define gxc#flow-analysis::t
    (let ((__tmp311188 (list))
          (__tmp311187
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-analysis::t
       'flow-analysis
       __tmp311188
       '(entries exits normal)
       __tmp311187
       '#f)))
  (define gxc#flow-analysis?
    (let () (##fast-call __make-class-predicate gxc#flow-analysis::t)))
  (define gxc#flow-analysis-entries
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-analysis::t 'entries)))
  (define gxc#flow-analysis-exits
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-analysis::t 'exits)))
  (define gxc#flow-analysis-normal
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-analysis::t 'normal)))
  (define gxc#flow-analysis-unchecked-entries-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-analysis::t 'entries)))
  (define gxc#flow-analysis-unchecked-exits-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-analysis::t 'exits)))
  (define gxc#flow-analysis-unchecked-normal-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-analysis::t 'normal)))
  (define gxc#&flow-analysis-entries
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-analysis::t
       'entries)))
  (define gxc#&flow-analysis-exits
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-analysis::t
       'exits)))
  (define gxc#&flow-analysis-normal
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-analysis::t
       'normal)))
  (define gxc#&flow-analysis-unchecked-entries-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-analysis::t
       'entries)))
  (define gxc#&flow-analysis-unchecked-exits-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-analysis::t
       'exits)))
  (define gxc#&flow-analysis-unchecked-normal-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-analysis::t
       'normal)))
  (define gxc#__make-flow-analysis
    (lambda (_%entries303893%_ _%exits303894%_ _%normal303895%_)
      (let* ((_%entries303904%_ _%entries303893%_)
             (_%exits303909%_ _%exits303894%_)
             (_%normal303912%_ _%normal303895%_))
        (##structure
         gxc#flow-analysis::t
         _%entries303904%_
         _%exits303909%_
         _%normal303912%_))))
  (define gxc#make-flow-analysis
    (lambda (_%entries303854%_ _%exits303855%_ _%normal303856%_)
      (let* ((_%entries303865%_
              (let ((_g311141_ _%entries303854%_))
                (if (##structure-direct-instance-of? _g311141_ 'HashTable::t)
                    _g311141_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g311141_)))))
             (_%exits303870%_
              (let ((_g311142_ _%exits303855%_))
                (if (##structure-direct-instance-of? _g311142_ 'HashTable::t)
                    _g311142_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g311142_)))))
             (_%normal303883%_
              (let ((_%val303873%_ _%normal303856%_))
                (if (or (not _%val303873%_)
                        (let () (##fast-call list-of?__1 true _%val303873%_)))
                    _%val303873%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val)
                             (or (not val)
                                 ((lambda (val)
                                    (and (true val) (list-of? true val)))
                                  val)))
                           val)
                         _%val303873%_))
                      '#!void)))))
        (gxc#__make-flow-analysis
         _%entries303865%_
         _%exits303870%_
         _%normal303883%_))))
  (define gxc#__flow-analysis-entries-set!
    (lambda (_%$obj303829%_ _%entries303830%_)
      (let* ((_%$obj303839%_ _%$obj303829%_)
             (_%entries303844%_ _%entries303830%_))
        (##unchecked-structure-set!
         _%$obj303839%_
         _%entries303844%_
         '1
         '#f
         '#f))))
  (define gxc#flow-analysis-entries-set!
    (lambda (_%$obj303800%_ _%entries303801%_)
      (let* ((_%$obj303814%_
              (let ((_%val303811%_ _%$obj303800%_))
                (if (##structure-direct-instance-of?
                     _%val303811%_
                     'gxc#flow-analysis::t)
                    _%val303811%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-analysis? val)
                         _%val303811%_))
                      '#!void))))
             (_%entries303819%_
              (let ((_g311143_ _%entries303801%_))
                (if (##structure-direct-instance-of? _g311143_ 'HashTable::t)
                    _g311143_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g311143_))))))
        (gxc#__flow-analysis-entries-set! _%$obj303814%_ _%entries303819%_))))
  (define gxc#__flow-analysis-exits-set!
    (lambda (_%$obj303775%_ _%exits303776%_)
      (let* ((_%$obj303785%_ _%$obj303775%_) (_%exits303790%_ _%exits303776%_))
        (##unchecked-structure-set!
         _%$obj303785%_
         _%exits303790%_
         '2
         '#f
         '#f))))
  (define gxc#flow-analysis-exits-set!
    (lambda (_%$obj303746%_ _%exits303747%_)
      (let* ((_%$obj303760%_
              (let ((_%val303757%_ _%$obj303746%_))
                (if (##structure-direct-instance-of?
                     _%val303757%_
                     'gxc#flow-analysis::t)
                    _%val303757%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-analysis? val)
                         _%val303757%_))
                      '#!void))))
             (_%exits303765%_
              (let ((_g311144_ _%exits303747%_))
                (if (##structure-direct-instance-of? _g311144_ 'HashTable::t)
                    _g311144_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g311144_))))))
        (gxc#__flow-analysis-exits-set! _%$obj303760%_ _%exits303765%_))))
  (define gxc#__flow-analysis-normal-set!
    (lambda (_%$obj303721%_ _%normal303722%_)
      (let* ((_%$obj303731%_ _%$obj303721%_)
             (_%normal303736%_ _%normal303722%_))
        (##unchecked-structure-set!
         _%$obj303731%_
         _%normal303736%_
         '3
         '#f
         '#f))))
  (define gxc#flow-analysis-normal-set!
    (lambda (_%$obj303681%_ _%normal303683%_)
      (let* ((_%$obj303696%_
              (let ((_%val303693%_ _%$obj303681%_))
                (if (##structure-direct-instance-of?
                     _%val303693%_
                     'gxc#flow-analysis::t)
                    _%val303693%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '(flow-analysis? val)
                         _%val303693%_))
                      '#!void))))
             (_%normal303711%_
              (let ((_%val303701%_ _%normal303683%_))
                (if (or (not _%val303701%_)
                        (let () (##fast-call list-of?__1 true _%val303701%_)))
                    _%val303701%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/optimize-flow
                         '((lambda (val)
                             (or (not val)
                                 ((lambda (val)
                                    (and (true val) (list-of? true val)))
                                  val)))
                           val)
                         _%val303701%_))
                      '#!void)))))
        (gxc#__flow-analysis-normal-set! _%$obj303696%_ _%normal303711%_))))
  (define gxc#__analyze-flow-graph__%
    (lambda (_%graph302734%_
             _%incoming302735%_
             _%transfer302736%_
             _%split302737%_
             _%join302738%_
             _%visit302739%_)
      (let* ((_%graph302748%_ _%graph302734%_)
             (_%incoming302753%_ _%incoming302735%_)
             (_%transfer302756%_ _%transfer302736%_)
             (_%split302759%_ _%split302737%_)
             (_%join302762%_ _%join302738%_))
        (let* ((_%graph302772%_ _%graph302748%_)
               (_%graph302779%_
                (let ((_%val302776%_ _%graph302772%_)) _%val302776%_)))
          (gxc#__verify-flow-graph _%graph302779%_))
        (let ((_%blocks302786%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%entries302787%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%exits302788%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__lookup302793%_
                    (lambda (_%id303570%_)
                      (let* ((_%id303579%_ _%id303570%_)
                             (_%val303660%_
                              (let ((_%$e303623%_
                                     (let* ((_%h303597%_ _%blocks302786%_)
                                            (_%key303600%_ _%id303579%_)
                                            (_%key303621%_
                                             (let ((_%owner303613%_
                                                    _%h303597%_)
                                                   (_%candidate303615%_
                                                    _%key303600%_))
                                               _%candidate303615%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h303597%_
                                        _%key303621%_))))
                                (if _%$e303623%_
                                    _%$e303623%_
                                    (let* ((_%where303626%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@301.40-301.46")
                                           (_%origin303629%_ 'lookup)
                                           (_%message303632%_
                                            '"missing flow block")
                                           (_%irritants303635%_
                                            (cons _%id303579%_ '()))
                                           (_%message303642%_
                                            (let ((_%val303639%_
                                                   _%message303632%_))
                                              _%val303639%_))
                                           (_%irritants303656%_
                                            _%irritants303635%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where303626%_
                                       _%origin303629%_
                                       _%message303642%_
                                       _%irritants303656%_))))))
                        (if (##structure-direct-instance-of?
                             _%val303660%_
                             'gxc#flow-block::t)
                            _%val303660%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (__raise-contract-violation
                                 '"\"gerbil/compiler/optimize-flow.ss\"@301.10-301.72"
                                 '(flow-block? val)
                                 _%val303660%_))
                              '#!void)))))
                   (_%lookup302794%_
                    (lambda (_%id303546%_)
                      (let ((_%id303558%_
                             (let ((_%val303555%_ _%id303546%_))
                               (if (fixnum? _%val303555%_)
                                   _%val303555%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        '"\"gerbil/compiler/optimize-flow.ss\"@300.19-300.21"
                                        '(fixnum? val)
                                        _%val303555%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__lookup302793%_ _%id303558%_))))
                   (_%__walk302796%_
                    (lambda (_%id303008%_ _%stop303009%_ _%path303010%_)
                      (let* ((_%id303019%_ _%id303008%_)
                             (_%stop303024%_ _%stop303009%_)
                             (_%path303027%_ _%path303010%_))
                        (if _%path303027%_
                            (if (eqv? _%id303019%_ _%stop303024%_)
                                _%path303027%_
                                (let* ((_%block303055%_
                                        (let* ((_%id303040%_ _%id303019%_)
                                               (_%id303047%_
                                                (let ((_%val303044%_
                                                       _%id303040%_))
                                                  (if (fixnum? _%val303044%_)
                                                      _%val303044%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (__raise-contract-violation
                                                           'gerbil/compiler/optimize-flow
                                                           '(fixnum? val)
                                                           _%val303044%_))
                                                        '#!void)))))
                                          (declare (not safe))
                                          (_%__lookup302793%_ _%id303047%_)))
                                       (_%block303060%_
                                        (let ((_%val303057%_ _%block303055%_))
                                          _%val303057%_)))
                                  (let* ((_%h303069%_ _%entries302787%_)
                                         (_%key303072%_ _%id303019%_)
                                         (_%value303075%_ _%path303027%_)
                                         (_%key303097%_
                                          (let ((_%owner303089%_ _%h303069%_)
                                                (_%candidate303091%_
                                                 _%key303072%_))
                                            _%candidate303091%_))
                                         (_%value303107%_
                                          (let ((_%owner303099%_ _%h303069%_)
                                                (_%candidate303101%_
                                                 _%value303075%_))
                                            _%candidate303101%_)))
                                    (##fast-call
                                     __hash-put!
                                     _%h303069%_
                                     _%key303097%_
                                     _%value303107%_))
                                  (let* ((_%exit303109%_
                                          (##unchecked-structure-ref
                                           _%block303060%_
                                           '3
                                           '#f
                                           '#f))
                                         (_%test303111%_
                                          (if (##structure-direct-instance-of?
                                               _%exit303109%_
                                               'gxc#flow-branch::t)
                                              (##unchecked-structure-ref
                                               _%exit303109%_
                                               '1
                                               '#f
                                               '#f)
                                              '#f)))
                                    (if _%visit302739%_
                                        (_%visit302739%_
                                         _%block303060%_
                                         _%path303027%_)
                                        '#!void)
                                    (if (##structure-direct-instance-of?
                                         _%exit303109%_
                                         'gxc#flow-abort::t)
                                        (let ()
                                          (let* ((_%h303124%_ _%exits302788%_)
                                                 (_%key303127%_ _%id303019%_)
                                                 (_%value303130%_ '#f)
                                                 (_%key303152%_
                                                  (let ((_%owner303144%_
                                                         _%h303124%_)
                                                        (_%candidate303146%_
                                                         _%key303127%_))
                                                    _%candidate303146%_))
                                                 (_%value303162%_
                                                  (let ((_%owner303154%_
                                                         _%h303124%_)
                                                        (_%candidate303156%_
                                                         _%value303130%_))
                                                    _%candidate303156%_)))
                                            (##fast-call
                                             __hash-put!
                                             _%h303124%_
                                             _%key303152%_
                                             _%value303162%_))
                                          '#f)
                                        (if (##structure-direct-instance-of?
                                             _%exit303109%_
                                             'gxc#flow-branch::t)
                                            (let* ((_%exit303168%_
                                                    (let ((_%val303165%_
                                                           _%exit303109%_))
                                                      _%val303165%_))
                                                   (_%out303182%_
                                                    (let ((_%val303172%_
                                                           (let ((__tmp311189
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##unchecked-structure-ref
                           _%exit303168%_
                           '1
                           '#f
                           '#f)))
                     (declare (not safe))
                     (_%transfer302756%_ __tmp311189 _%path303027%_))))
              (if (or (not _%val303172%_)
                      (let () (##fast-call list-of?__1 true _%val303172%_)))
                  _%val303172%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (__raise-contract-violation
                       '"\"gerbil/compiler/optimize-flow.ss\"@319.31-319.56"
                       '((lambda (val)
                           (or (not val)
                               ((lambda (val)
                                  (and (true val) (list-of? true val)))
                                val)))
                         val)
                       _%val303172%_))
                    '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%h303190%_
                                                      _%exits302788%_)
                                                     (_%key303193%_
                                                      _%id303019%_)
                                                     (_%value303196%_
                                                      _%out303182%_)
                                                     (_%key303218%_
                                                      (let ((_%owner303210%_
                                                             _%h303190%_)
                                                            (_%candidate303212%_
                                                             _%key303193%_))
                                                        _%candidate303212%_))
                                                     (_%value303228%_
                                                      (let ((_%owner303220%_
                                                             _%h303190%_)
                                                            (_%candidate303222%_
                                                             _%value303196%_))
                                                        _%candidate303222%_)))
                                                (##fast-call
                                                 __hash-put!
                                                 _%h303190%_
                                                 _%key303218%_
                                                 _%value303228%_))
                                              (if _%out303182%_
                                                  (let ((_g311190_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%split302759%_
                                                            _%test303111%_
                                                            _%out303182%_))))
                                                    (begin
                                                      (let ((_g311191_
                                                             (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _g311190_)
                         (##values-length _g311190_)
                         1)))
                (if (not (##fx= _g311191_ 2))
                    (error "Context expects 2 values" _g311191_)))
              (let ((_%K303230%_ (##values-ref _g311190_ 0))
                    (_%E303231%_ (##values-ref _g311190_ 1)))
                (let* ((_%K-out303284%_
                        (let* ((_%id303233%_
                                (##unchecked-structure-ref
                                 _%exit303168%_
                                 '2
                                 '#f
                                 '#f))
                               (_%stop303236%_
                                (##unchecked-structure-ref
                                 _%exit303168%_
                                 '4
                                 '#f
                                 '#f))
                               (_%path303239%_ _%K303230%_)
                               (_%id303251%_ _%id303233%_)
                               (_%stop303267%_ _%stop303236%_)
                               (_%path303280%_
                                (let ((_%val303270%_ _%path303239%_))
                                  (if (or (not _%val303270%_)
                                          (let ()
                                            (##fast-call
                                             list-of?__1
                                             true
                                             _%val303270%_)))
                                      _%val303270%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (__raise-contract-violation
                                           'gerbil/compiler/optimize-flow
                                           '((lambda (val)
                                               (or (not val)
                                                   ((lambda (val)
                                                      (and (true val)
                                                           (list-of?
                                                            true
                                                            val)))
                                                    val)))
                                             val)
                                           _%val303270%_))
                                        '#!void)))))
                          (declare (not safe))
                          (_%__walk302796%_
                           _%id303251%_
                           _%stop303267%_
                           _%path303280%_)))
                       (_%E-out303337%_
                        (let* ((_%id303286%_
                                (##unchecked-structure-ref
                                 _%exit303168%_
                                 '3
                                 '#f
                                 '#f))
                               (_%stop303289%_
                                (##unchecked-structure-ref
                                 _%exit303168%_
                                 '4
                                 '#f
                                 '#f))
                               (_%path303292%_ _%E303231%_)
                               (_%id303304%_ _%id303286%_)
                               (_%stop303320%_ _%stop303289%_)
                               (_%path303333%_
                                (let ((_%val303323%_ _%path303292%_))
                                  (if (or (not _%val303323%_)
                                          (let ()
                                            (##fast-call
                                             list-of?__1
                                             true
                                             _%val303323%_)))
                                      _%val303323%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (__raise-contract-violation
                                           'gerbil/compiler/optimize-flow
                                           '((lambda (val)
                                               (or (not val)
                                                   ((lambda (val)
                                                      (and (true val)
                                                           (list-of?
                                                            true
                                                            val)))
                                                    val)))
                                             val)
                                           _%val303323%_))
                                        '#!void)))))
                          (declare (not safe))
                          (_%__walk302796%_
                           _%id303304%_
                           _%stop303320%_
                           _%path303333%_)))
                       (_%id303340%_
                        (##unchecked-structure-ref _%exit303168%_ '4 '#f '#f))
                       (_%stop303343%_ _%stop303024%_)
                       (_%path303346%_
                        (let ()
                          (declare (not safe))
                          (_%join302762%_ _%K-out303284%_ _%E-out303337%_)))
                       (_%id303358%_ _%id303340%_)
                       (_%stop303375%_ _%stop303343%_)
                       (_%path303388%_
                        (let ((_%val303378%_ _%path303346%_))
                          (if (or (not _%val303378%_)
                                  (let ()
                                    (##fast-call
                                     list-of?__1
                                     true
                                     _%val303378%_)))
                              _%val303378%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/compiler/optimize-flow
                                   '((lambda (val)
                                       (or (not val)
                                           ((lambda (val)
                                              (and (true val)
                                                   (list-of? true val)))
                                            val)))
                                     val)
                                   _%val303378%_))
                                '#!void)))))
                  (declare (not safe))
                  (_%__walk302796%_
                   _%id303358%_
                   _%stop303375%_
                   _%path303388%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '#f))
                                            (let ((_%out303403%_
                                                   (let ((_%val303393%_
                                                          (let ((__tmp311192
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##unchecked-structure-ref
                          _%block303060%_
                          '2
                          '#f
                          '#f)))
                    (declare (not safe))
                    (_%transfer302756%_ __tmp311192 _%path303027%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (or (not _%val303393%_)
                                                             (let ()
                                                               (##fast-call
                                                                list-of?__1
                                                                true
                                                                _%val303393%_)))
                                                         _%val303393%_
                                                         (begin
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (__raise-contract-violation
                                                              '"\"gerbil/compiler/optimize-flow.ss\"@327.29-327.61"
                                                              '((lambda (val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (or (not val)
                              ((lambda (val)
                                 (and (true val) (list-of? true val)))
                               val)))
                        val)
                      _%val303393%_))
                   '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%h303412%_
                                                      _%exits302788%_)
                                                     (_%key303415%_
                                                      _%id303019%_)
                                                     (_%value303418%_
                                                      _%out303403%_)
                                                     (_%key303440%_
                                                      (let ((_%owner303432%_
                                                             _%h303412%_)
                                                            (_%candidate303434%_
                                                             _%key303415%_))
                                                        _%candidate303434%_))
                                                     (_%value303450%_
                                                      (let ((_%owner303442%_
                                                             _%h303412%_)
                                                            (_%candidate303444%_
                                                             _%value303418%_))
                                                        _%candidate303444%_)))
                                                (##fast-call
                                                 __hash-put!
                                                 _%h303412%_
                                                 _%key303440%_
                                                 _%value303450%_))
                                              (if (##structure-direct-instance-of?
                                                   _%exit303109%_
                                                   'gxc#flow-return::t)
                                                  _%out303403%_
                                                  (if (##structure-direct-instance-of?
                                                       _%exit303109%_
                                                       'gxc#flow-next::t)
                                                      (let* ((_%exit303457%_
                                                              (let ((_%val303454%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%exit303109%_))
                        _%val303454%_))
                     (_%id303461%_
                      (##unchecked-structure-ref _%exit303457%_ '1 '#f '#f))
                     (_%stop303464%_ _%stop303024%_)
                     (_%path303467%_ _%out303403%_)
                     (_%id303479%_ _%id303461%_)
                     (_%stop303494%_ _%stop303464%_)
                     (_%path303507%_ _%path303467%_))
                (declare (not safe))
                (_%__walk302796%_ _%id303479%_ _%stop303494%_ _%path303507%_))
              (let* ((_%where303512%_
                      '"\"gerbil/compiler/optimize-flow.ss\"@333.29-333.33")
                     (_%origin303515%_ 'walk)
                     (_%message303518%_ '"invalid flow exit")
                     (_%irritants303521%_ (cons _%exit303109%_ '()))
                     (_%message303528%_
                      (let ((_%val303525%_ _%message303518%_)) _%val303525%_))
                     (_%irritants303542%_ _%irritants303521%_))
                (##fast-call
                 gxc#__raise-compiler-bug
                 _%where303512%_
                 _%origin303515%_
                 _%message303528%_
                 _%irritants303542%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                            '#f))))
                   (_%walk302797%_
                    (lambda (_%id302953%_ _%stop302954%_ _%path302955%_)
                      (let* ((_%id302972%_
                              (let ((_%val302964%_ _%id302953%_))
                                (if (or (not _%val302964%_)
                                        (fixnum? _%val302964%_))
                                    _%val302964%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@302.17-302.19"
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         _%val302964%_))
                                      '#!void))))
                             (_%stop302985%_
                              (let ((_%val302977%_ _%stop302954%_))
                                (if (or (not _%val302977%_)
                                        (fixnum? _%val302977%_))
                                    _%val302977%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@302.33-302.37"
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         _%val302977%_))
                                      '#!void))))
                             (_%path302998%_
                              (let ((_%val302988%_ _%path302955%_))
                                (if (or (not _%val302988%_)
                                        (let ()
                                          (##fast-call
                                           list-of?__1
                                           true
                                           _%val302988%_)))
                                    _%val302988%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         '"\"gerbil/compiler/optimize-flow.ss\"@302.51-302.55"
                                         '((lambda (val)
                                             (or (not val)
                                                 ((lambda (val)
                                                    (and (true val)
                                                         (list-of? true val)))
                                                  val)))
                                           val)
                                         _%val302988%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__walk302796%_
                         _%id302972%_
                         _%stop302985%_
                         _%path302998%_)))))
            (for-each
             (lambda (_%block302799%_)
               (let* ((_%block302811%_
                       (let ((_%val302808%_ _%block302799%_))
                         (if (##structure-direct-instance-of?
                              _%val302808%_
                              'gxc#flow-block::t)
                             _%val302808%_
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (__raise-contract-violation
                                  '"\"gerbil/compiler/optimize-flow.ss\"@335.17-335.22"
                                  '(flow-block? val)
                                  _%val302808%_))
                               '#!void))))
                      (_%h302829%_ _%blocks302786%_)
                      (_%key302832%_
                       (##unchecked-structure-ref _%block302811%_ '1 '#f '#f))
                      (_%value302835%_ _%block302811%_)
                      (_%key302857%_
                       (let ((_%owner302849%_ _%h302829%_)
                             (_%candidate302851%_ _%key302832%_))
                         _%candidate302851%_))
                      (_%value302867%_
                       (let ((_%owner302859%_ _%h302829%_)
                             (_%candidate302861%_ _%value302835%_))
                         _%candidate302861%_)))
                 (##fast-call
                  __hash-put!
                  _%h302829%_
                  _%key302857%_
                  _%value302867%_)))
             (##unchecked-structure-ref _%graph302748%_ '2 '#f '#f))
            (let* ((_%entries302869%_ _%entries302787%_)
                   (_%exits302872%_ _%exits302788%_)
                   (_%normal302927%_
                    (let* ((_%id302875%_
                            (##unchecked-structure-ref
                             _%graph302748%_
                             '1
                             '#f
                             '#f))
                           (_%stop302878%_ '#f)
                           (_%path302881%_ _%incoming302753%_)
                           (_%id302893%_ _%id302875%_)
                           (_%stop302910%_ _%stop302878%_)
                           (_%path302923%_ _%path302881%_))
                      (declare (not safe))
                      (_%__walk302796%_
                       _%id302893%_
                       _%stop302910%_
                       _%path302923%_)))
                   (_%entries302931%_ _%entries302869%_)
                   (_%exits302936%_ _%exits302872%_)
                   (_%normal302949%_ _%normal302927%_))
              (gxc#__make-flow-analysis
               _%entries302931%_
               _%exits302936%_
               _%normal302949%_)))))))
  (define gxc#__analyze-flow-graph__0
    (lambda (_%graph303666%_
             _%incoming303667%_
             _%transfer303668%_
             _%split303669%_
             _%join303670%_)
      (let ((_%visit303672%_ '#f))
        (gxc#__analyze-flow-graph__%
         _%graph303666%_
         _%incoming303667%_
         _%transfer303668%_
         _%split303669%_
         _%join303670%_
         _%visit303672%_))))
  (define gxc#__analyze-flow-graph
    (lambda (_g311193_
             _g311194_
             _g311195_
             _g311196_
             _g311197_
             #!optional
             (_g311198_ '#!missing-argument))
      (cond ((##eq? _g311198_ '#!missing-argument)
             (gxc#__analyze-flow-graph__0
              _g311193_
              _g311194_
              _g311195_
              _g311196_
              _g311197_))
            (else
             (gxc#__analyze-flow-graph__%
              _g311193_
              _g311194_
              _g311195_
              _g311196_
              _g311197_
              _g311198_)))))
  (define gxc#analyze-flow-graph__%
    (lambda (_%graph302655%_
             _%incoming302656%_
             _%transfer302657%_
             _%split302658%_
             _%join302659%_
             _%visit302660%_)
      (let* ((_%graph302672%_
              (let ((_%val302669%_ _%graph302655%_))
                (if (##structure-direct-instance-of?
                     _%val302669%_
                     'gxc#flow-graph::t)
                    _%val302669%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-flow.ss\"@293.27-293.32"
                         '(flow-graph? val)
                         _%val302669%_))
                      '#!void))))
             (_%incoming302687%_
              (let ((_%val302677%_ _%incoming302656%_))
                (if (or (not _%val302677%_)
                        (let () (##fast-call list-of?__1 true _%val302677%_)))
                    _%val302677%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-flow.ss\"@293.48-293.56"
                         '((lambda (val)
                             (or (not val)
                                 ((lambda (val)
                                    (and (true val) (list-of? true val)))
                                  val)))
                           val)
                         _%val302677%_))
                      '#!void))))
             (_%transfer302693%_
              (let ((_%val302690%_ _%transfer302657%_))
                (if (procedure? _%val302690%_)
                    _%val302690%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-flow.ss\"@294.27-294.35"
                         '(procedure? val)
                         _%val302690%_))
                      '#!void))))
             (_%split302699%_
              (let ((_%val302696%_ _%split302658%_))
                (if (procedure? _%val302696%_)
                    _%val302696%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-flow.ss\"@294.51-294.56"
                         '(procedure? val)
                         _%val302696%_))
                      '#!void))))
             (_%join302705%_
              (let ((_%val302702%_ _%join302659%_))
                (if (procedure? _%val302702%_)
                    _%val302702%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/optimize-flow.ss\"@295.27-295.31"
                         '(procedure? val)
                         _%val302702%_))
                      '#!void)))))
        (gxc#__analyze-flow-graph__%
         _%graph302672%_
         _%incoming302687%_
         _%transfer302693%_
         _%split302699%_
         _%join302705%_
         _%visit302660%_))))
  (define gxc#analyze-flow-graph__0
    (lambda (_%graph302718%_
             _%incoming302719%_
             _%transfer302720%_
             _%split302721%_
             _%join302722%_)
      (let ((_%visit302724%_ '#f))
        (gxc#analyze-flow-graph__%
         _%graph302718%_
         _%incoming302719%_
         _%transfer302720%_
         _%split302721%_
         _%join302722%_
         _%visit302724%_))))
  (define gxc#analyze-flow-graph
    (lambda (_g311199_
             _g311200_
             _g311201_
             _g311202_
             _g311203_
             #!optional
             (_g311204_ '#!missing-argument))
      (cond ((##eq? _g311204_ '#!missing-argument)
             (gxc#analyze-flow-graph__0
              _g311199_
              _g311200_
              _g311201_
              _g311202_
              _g311203_))
            (else
             (gxc#analyze-flow-graph__%
              _g311199_
              _g311200_
              _g311201_
              _g311202_
              _g311203_
              _g311204_)))))
  (define gxc#::flow-roundtrip::t
    (let ((__tmp311206 (list gxc#::basic-xform::t))
          (__tmp311205 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::flow-roundtrip::t
       '::flow-roundtrip
       __tmp311206
       '()
       __tmp311205
       '#f)))
  (define gxc#::flow-roundtrip?
    (let () (##fast-call __make-class-predicate gxc#::flow-roundtrip::t)))
  (define gxc#make-::flow-roundtrip
    (lambda _%$args302651%_
      (##apply make-instance gxc#::flow-roundtrip::t _%$args302651%_)))
  (define gxc#::flow-roundtrip-bind-methods!
    (let ((__tmp311207
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::flow-roundtrip::t
                '%#begin
                gxc#flow-roundtrip%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::flow-roundtrip::t
                '%#if
                gxc#flow-roundtrip%))
             (let () (##fast-call __seal-class! gxc#::flow-roundtrip::t)))))
      (##fast-call make-atomic-promise __tmp311207)))
  (define gxc#apply-flow-roundtrip
    (lambda (_%stx302641%_)
      (force gxc#::flow-roundtrip-bind-methods!)
      (let* ((_%self302644%_
              (let ((__obj311146 (##structure gxc#::flow-roundtrip::t)))
                __obj311146))
             (__tmp311208
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self302644%_
                   _%stx302641%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp311208
         gxc#current-compile-method
         _%self302644%_))))
  (define gxc#flow-roundtrip%
    (lambda (_%self302624%_ _%stx302625%_)
      (let* ((_%graph302627%_
              (gxc#lower-flow-graph
               (let ()
                 (##fast-call
                  gxc#xform-operands
                  _%self302624%_
                  _%stx302625%_))))
             (_%graph302634%_
              (let ((_%val302631%_ _%graph302627%_)) _%val302631%_)))
        (gxc#__flow-graph->syntax _%graph302634%_))))
  (define gxc#::flow-values-roundtrip::t
    (let ((__tmp311210 (list gxc#::basic-xform::t))
          (__tmp311209 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::flow-values-roundtrip::t
       '::flow-values-roundtrip
       __tmp311210
       '()
       __tmp311209
       '#f)))
  (define gxc#::flow-values-roundtrip?
    (let ()
      (##fast-call __make-class-predicate gxc#::flow-values-roundtrip::t)))
  (define gxc#make-::flow-values-roundtrip
    (lambda _%$args302621%_
      (##apply make-instance gxc#::flow-values-roundtrip::t _%$args302621%_)))
  (define gxc#::flow-values-roundtrip-bind-methods!
    (let ((__tmp311211
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::flow-values-roundtrip::t
                '%#begin
                gxc#flow-values-roundtrip%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::flow-values-roundtrip::t
                '%#if
                gxc#flow-values-roundtrip%))
             (let ()
               (##fast-call __seal-class! gxc#::flow-values-roundtrip::t)))))
      (##fast-call make-atomic-promise __tmp311211)))
  (define gxc#apply-flow-values-roundtrip
    (lambda (_%stx302611%_)
      (force gxc#::flow-values-roundtrip-bind-methods!)
      (let* ((_%self302614%_
              (let ((__obj311148 (##structure gxc#::flow-values-roundtrip::t)))
                __obj311148))
             (__tmp311212
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self302614%_
                   _%stx302611%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp311212
         gxc#current-compile-method
         _%self302614%_))))
  (define gxc#flow-values-roundtrip%
    (lambda (_%self302594%_ _%stx302595%_)
      (let* ((_%view302597%_
              (gxc#lower-flow-values
               (let ()
                 (##fast-call
                  gxc#xform-operands
                  _%self302594%_
                  _%stx302595%_))))
             (_%view302604%_
              (let ((_%val302601%_ _%view302597%_)) _%val302601%_)))
        (gxc#__flow-values->syntax _%view302604%_)))))
