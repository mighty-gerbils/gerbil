(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/contract~ClassMeta#!class-precedence-list
    (lambda (_%klass85831%_)
      (let ((_%$e85833%_
             (let ((__obj160821 _%klass85831%_))
               (if (##structure-direct-instance-of?
                    __obj160821
                    'gerbil/core#class-type-info::t)
                   (##unchecked-structure-ref __obj160821 '8 '#f '#f)
                   (class-slot-ref
                    gerbil/core/mop~MOP-2#class-type-info::t
                    __obj160821
                    'precedence-list)))))
        (if _%$e85833%_
            _%$e85833%_
            (let ((_g160966_
                   (c4-linearize
                    '()
                    (let ((__obj160822 _%klass85831%_))
                      (if (##structure-direct-instance-of?
                           __obj160822
                           'gerbil/core#class-type-info::t)
                          (##unchecked-structure-ref __obj160822 '6 '#f '#f)
                          (class-slot-ref
                           gerbil/core/mop~MOP-2#class-type-info::t
                           __obj160822
                           'super)))
                    'get-precedence-list:
                    (lambda (_%klass-id85837%_)
                      (cons _%klass-id85837%_
                            (gerbil/core/contract~ClassMeta#!class-precedence-list
                             (gx#syntax-local-value _%klass-id85837%_))))
                    'struct:
                    (lambda (_%klass-id85839%_)
                      (let ((__obj160823
                             (gx#syntax-local-value _%klass-id85839%_)))
                        (if (##structure-direct-instance-of?
                             __obj160823
                             'gerbil/core#class-type-info::t)
                            (##unchecked-structure-ref __obj160823 '10 '#f '#f)
                            (class-slot-ref
                             gerbil/core/mop~MOP-2#class-type-info::t
                             __obj160823
                             'struct?))))
                    'eq:
                    gx#free-identifier=?
                    'get-name:
                    gx#stx-e)))
              (begin
                (let ((_g160967_
                       (if (##values? _g160966_)
                           (##values-length _g160966_)
                           1)))
                  (if (not (##fx= _g160967_ 2))
                      (error "Context expects 2 values" _g160967_)))
                (let ((_%precedence-list85841%_ (##values-ref _g160966_ 0))
                      (_%base-struct85842%_ (##values-ref _g160966_ 1)))
                  (let ((_%precedence-list85886%_
                         (if (memq (let ((__obj160824 _%klass85831%_))
                                     (if (##structure-direct-instance-of?
                                          __obj160824
                                          'gerbil/core#class-type-info::t)
                                         (##unchecked-structure-ref
                                          __obj160824
                                          '2
                                          '#f
                                          '#f)
                                         (class-slot-ref
                                          gerbil/core/mop~MOP-2#class-type-info::t
                                          __obj160824
                                          'id)))
                                   '(t object class))
                             _%precedence-list85841%_
                             (if (member ':object
                                         _%precedence-list85841%_
                                         gx#free-identifier=?)
                                 _%precedence-list85841%_
                                 (if (let ((__obj160825 _%klass85831%_))
                                       (if (##structure-direct-instance-of?
                                            __obj160825
                                            'gerbil/core#class-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj160825
                                            '12
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/mop~MOP-2#class-type-info::t
                                            __obj160825
                                            'system?)))
                                     (if (member ':t
                                                 _%precedence-list85841%_
                                                 gx#free-identifier=?)
                                         _%precedence-list85841%_
                                         (append _%precedence-list85841%_
                                                 (cons (gx#core-quote-syntax
                                                        ':t)
                                                       '())))
                                     (let _%loop85848%_ ((_%tail85850%_
                                                          _%precedence-list85841%_)
                                                         (_%head85851%_ '()))
                                       (let* ((_%$%tail8585285860%_
                                               _%tail85850%_)
                                              (_%$%else8585485868%_
                                               (lambda ()
                                                 (foldl cons
                                                        (cons (gx#core-quote-syntax
                                                               ':object)
                                                              (cons (gx#core-quote-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             ':t)
                            '()))
                _%head85851%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%K8585685874%_
                                               (lambda (_%rest85871%_
                                                        _%hd85872%_)
                                                 (if (gx#free-identifier=?
                                                      _%hd85872%_
                                                      ':t)
                                                     (foldl cons
                                                            (cons (gx#core-quote-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           ':object)
                          _%tail85850%_)
                    _%head85851%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((__tmp160968
                                                            (cons _%hd85872%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%head85851%_)))
               (declare (not safe))
               (_%loop85848%_ _%rest85871%_ __tmp160968))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (if (pair? _%$%tail8585285860%_)
                                             (let ((_%$%hd8585785877%_
                                                    (##car _%$%tail8585285860%_))
                                                   (_%$%tl8585885879%_
                                                    (##cdr _%$%tail8585285860%_)))
                                               (let* ((_%hd85882%_
                                                       _%$%hd8585785877%_)
                                                      (_%rest85884%_
                                                       _%$%tl8585885879%_))
                                                 (declare (not safe))
                                                 (_%$%K8585685874%_
                                                  _%rest85884%_
                                                  _%hd85882%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else8585485868%_))))))))))
                    (let ((__obj160826 _%klass85831%_))
                      (if (##structure-direct-instance-of?
                           __obj160826
                           'gerbil/core#class-type-info::t)
                          (##unchecked-structure-set!
                           __obj160826
                           _%precedence-list85886%_
                           '8
                           '#f
                           '#f)
                          (class-slot-set!
                           gerbil/core/mop~MOP-2#class-type-info::t
                           __obj160826
                           'precedence-list
                           _%precedence-list85886%_)))
                    _%precedence-list85886%_))))))))
  (define gerbil/core/contract~ClassMeta#class-type-info::precedence-list
    gerbil/core/contract~ClassMeta#!class-precedence-list)
  (bind-method!
   gerbil/core/mop~MOP-2#class-type-info::t
   'precedence-list
   gerbil/core/contract~ClassMeta#class-type-info::precedence-list
   '#f)
  (define gerbil/core/contract~ClassMeta#meta-object-method-ref
    (lambda (_%meta85701%_ _%method85702%_)
      (let ((_%$%tab8570385705%_
             (let ((__obj160829 _%meta85701%_))
               (if (##structure-direct-instance-of?
                    __obj160829
                    'gerbil/core#meta-object::t)
                   (##unchecked-structure-ref __obj160829 '1 '#f '#f)
                   (class-slot-ref
                    gerbil/core/mop~MOP-2#meta-object::t
                    __obj160829
                    'methods)))))
        (if _%$%tab8570385705%_
            (let ((_%tab85707%_ _%$%tab8570385705%_))
              (hash-get _%tab85707%_ _%method85702%_))
            '#f))))
  (define gerbil/core/contract~ClassMeta#get-meta-object-method
    (lambda (_%meta85695%_ _%method85696%_)
      (let ((_%$e85698%_
             (gerbil/core/contract~ClassMeta#meta-object-method-ref
              _%meta85695%_
              _%method85696%_)))
        (if _%$e85698%_
            _%$e85698%_
            (gerbil/core/contract~ClassMeta#get-meta-object-method-mixin
             _%meta85695%_
             _%method85696%_)))))
  (define gerbil/core/contract~ClassMeta#get-meta-object-method-mixin
    (lambda (_%meta85644%_ _%method85645%_)
      (let ((_%$e85647%_ (method-ref _%meta85644%_ 'precedence-list)))
        (if _%$e85647%_
            (let _%loop85652%_ ((_%rest85654%_ (_%$e85647%_ _%meta85644%_)))
              (let* ((_%$%rest8565585663%_ _%rest85654%_)
                     (_%$%else8565785671%_ (lambda () '#f))
                     (_%$%K8565985682%_
                      (lambda (_%rest85674%_ _%klass85675%_)
                        (let* ((_%meta85677%_
                                (gx#syntax-local-value _%klass85675%_))
                               (_%$e85679%_
                                (if (let ()
                                      (declare (not safe))
                                      (class-instance?
                                       gerbil/core/mop~MOP-2#meta-object::t
                                       _%meta85677%_))
                                    (gerbil/core/contract~ClassMeta#meta-object-method-ref
                                     _%meta85677%_
                                     _%method85645%_)
                                    '#f)))
                          (if _%$e85679%_
                              _%$e85679%_
                              (let ()
                                (declare (not safe))
                                (_%loop85652%_ _%rest85674%_)))))))
                (if (pair? _%$%rest8565585663%_)
                    (let ((_%$%hd8566085685%_ (##car _%$%rest8565585663%_))
                          (_%$%tl8566185687%_ (##cdr _%$%rest8565585663%_)))
                      (let* ((_%klass85690%_ _%$%hd8566085685%_)
                             (_%rest85692%_ _%$%tl8566185687%_))
                        (declare (not safe))
                        (_%$%K8565985682%_ _%rest85692%_ _%klass85690%_)))
                    (let () (declare (not safe)) (_%$%else8565785671%_)))))
            '#f))))
  (define gerbil/core/contract~ClassMeta#call-meta-object
    (lambda (_%meta85634%_ _%method85635%_ . _%args85636%_)
      (let ((_%$e85638%_
             (gerbil/core/contract~ClassMeta#get-meta-object-method
              _%meta85634%_
              _%method85635%_)))
        (if _%$e85638%_
            (apply _%$e85638%_ _%meta85634%_ _%args85636%_)
            (error '"missing meta object method"
                   'meta-object:
                   _%meta85634%_
                   'method:
                   'method))))))
