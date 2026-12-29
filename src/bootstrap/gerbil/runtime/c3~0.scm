(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define c4-linearize__%
    (lambda (_%@@keywords191459%_
             _%$%get-precedence-list191453191460%_
             _%$%struct?191454191461%_
             _%$%eq191455191462%_
             _%$%get-name191456191463%_
             _%rhead191464%_
             _%supers191465%_)
      (let* ((_%get-precedence-list191467%_
              (if (eq? _%$%get-precedence-list191453191460%_ absent-value)
                  (error '"Missing required keyword argument"
                         'get-precedence-list:)
                  _%$%get-precedence-list191453191460%_))
             (_%struct?191471%_
              (if (eq? _%$%struct?191454191461%_ absent-value)
                  (lambda (_%_191469%_) '#f)
                  _%$%struct?191454191461%_))
             (_%eq191473%_
              (if (eq? _%$%eq191455191462%_ absent-value)
                  eq?
                  _%$%eq191455191462%_))
             (_%get-name191475%_
              (if (eq? _%$%get-name191456191463%_ absent-value)
                  identity
                  _%$%get-name191456191463%_)))
        (c4-linearize*__%
         '#f
         _%get-precedence-list191467%_
         _%struct?191471%_
         absent-value
         _%eq191473%_
         _%get-name191475%_
         (reverse _%rhead191464%_)
         (list _%supers191465%_)))))
  (define c4-linearize__@
    (letrec ((_g191594_
              (lambda (_g191595_
                       #!optional
                       (_g191597_ '#!missing-argument)
                       #!rest
                       _g191596_)
                (if (##vector? _g191595_)
                    (let _g191598_ ((_g191600_ _g191597_) (_g191601_ #f))
                      (cond ((##not (##pair? _g191600_))
                             (##apply c4-linearize__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g191597_))
                            ((##keyword? (##car _g191600_))
                             (let _g191599_ ((_g191600_ _g191600_)
                                             (_g191590_ absent-value)
                                             (_g191591_ absent-value)
                                             (_g191592_ absent-value)
                                             (_g191593_ absent-value))
                               (if (##pair? _g191600_)
                                   (let ((_g191602_ (##car _g191600_))
                                         (_g191603_ (##cdr _g191600_)))
                                     (cond ((##not (##pair? _g191603_))
                                            (##apply keyword-dispatch
                                                     _g191595_
                                                     _g191594_
                                                     _g191597_))
                                           ((and (##eq? _g191602_
                                                        'get-precedence-list:)
                                                 (##eq? _g191590_
                                                        absent-value))
                                            (_g191599_
                                             (##cdr _g191603_)
                                             (##car _g191603_)
                                             _g191591_
                                             _g191592_
                                             _g191593_))
                                           ((and (##eq? _g191602_ 'struct:)
                                                 (##eq? _g191591_
                                                        absent-value))
                                            (_g191599_
                                             (##cdr _g191603_)
                                             _g191590_
                                             (##car _g191603_)
                                             _g191592_
                                             _g191593_))
                                           ((and (##eq? _g191602_ 'eq:)
                                                 (##eq? _g191592_
                                                        absent-value))
                                            (_g191599_
                                             (##cdr _g191603_)
                                             _g191590_
                                             _g191591_
                                             (##car _g191603_)
                                             _g191593_))
                                           ((and (##eq? _g191602_ 'get-name:)
                                                 (##eq? _g191593_
                                                        absent-value))
                                            (_g191599_
                                             (##cdr _g191603_)
                                             _g191590_
                                             _g191591_
                                             _g191592_
                                             (##car _g191603_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g191595_
                                                     _g191594_
                                                     _g191597_))))
                                   (if _g191601_
                                       (begin
                                         (##set-cdr! _g191601_ '())
                                         (##apply c4-linearize__%
                                                  #f
                                                  _g191590_
                                                  _g191591_
                                                  _g191592_
                                                  _g191593_
                                                  _g191597_))
                                       (c4-linearize__%
                                        #f
                                        _g191590_
                                        _g191591_
                                        _g191592_
                                        _g191593_)))))
                            ((or (##eq? (##car _g191600_) '#!key)
                                 (##eq? (##car _g191600_) '#!rest))
                             (##apply keyword-dispatch
                                      _g191595_
                                      _g191594_
                                      _g191597_))
                            (else (_g191598_ (##cdr _g191600_) _g191600_))))
                    (##apply c4-linearize__%
                             _g191595_
                             (symbolic-table-ref
                              _g191595_
                              'get-precedence-list:
                              absent-value)
                             (symbolic-table-ref
                              _g191595_
                              'struct:
                              absent-value)
                             (symbolic-table-ref _g191595_ 'eq: absent-value)
                             (symbolic-table-ref
                              _g191595_
                              'get-name:
                              absent-value)
                             (if (##eq? _g191597_ '#!missing-argument)
                                 _g191596_
                                 (##cons _g191597_ _g191596_)))))))
      _g191594_))
  (define c4-linearize
    (lambda _%$%args191457191488%_
      (c4-linearize__@
       '#(#f get-name: struct: get-precedence-list: #f eq:)
       _%$%args191457191488%_)))
  (define c4-linearize*__%
    (lambda (_%@@keywords190678%_
             _%$%get-precedence-list190671190679%_
             _%$%suffix?190672190680%_
             _%$%super-suffix190673190681%_
             _%$%eq190674190682%_
             _%$%get-name190675190683%_
             _%head190684%_
             _%parents190685%_)
      (let* ((_%get-precedence-list190687%_
              (if (eq? _%$%get-precedence-list190671190679%_ absent-value)
                  (error '"Missing required keyword argument"
                         'get-precedence-list:)
                  _%$%get-precedence-list190671190679%_))
             (_%suffix?190689%_
              (if (eq? _%$%suffix?190672190680%_ absent-value)
                  (error '"Missing required keyword argument" 'suffix:)
                  _%$%suffix?190672190680%_))
             (_%super-suffix190709%_
              (if (eq? _%$%super-suffix190673190681%_ absent-value)
                  (lambda (_%x190691%_)
                    (let* ((_%pred190700%_ _%suffix?190689%_)
                           (_%lst190703%_
                            (cdr (_%get-precedence-list190687%_ _%x190691%_))))
                      (if (procedure? _%pred190700%_)
                          (let ()
                            (##fast-call __find _%pred190700%_ _%lst190703%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (__raise-contract-violation
                               'gerbil/runtime/c3
                               'procedure?
                               _%pred190700%_))
                            '#!void))))
                  _%$%super-suffix190673190681%_))
             (_%eq190711%_
              (if (eq? _%$%eq190674190682%_ absent-value)
                  eq?
                  _%$%eq190674190682%_))
             (_%get-name190713%_
              (if (eq? _%$%get-name190675190683%_ absent-value)
                  identity
                  _%$%get-name190675190683%_)))
        (set! _%parents190685%_
              (let () (##fast-call remove-nulls! _%parents190685%_)))
        (if (null? _%parents190685%_)
            (values _%head190684%_ '#f)
            (if (and (null? (cdr _%parents190685%_))
                     (null? (cdar _%parents190685%_)))
                (let* ((_%parent190718%_ (caar _%parents190685%_))
                       (_%pl190720%_
                        (_%get-precedence-list190687%_ _%parent190718%_)))
                  (values (append _%head190684%_ _%pl190720%_)
                          (if (_%suffix?190689%_ _%parent190718%_)
                              _%parent190718%_
                              (_%super-suffix190709%_ _%parent190718%_))))
                (let ((_%rcandidates190724%_ '())
                      (_%suffix190725%_ '#f)
                      (_%suffix-tail190732%_ '()))
                  (letrec* ((_g191604_
                             (let ((_g191605_
                                    (if (eq? _%eq190711%_ eq?)
                                        (values (lambda ()
                                                  (make-table 'test: eq?))
                                                table-ref
                                                table-set!
                                                table-set!
                                                table->list)
                                        (if (eq? _%eq190711%_ eqv?)
                                            (values (lambda ()
                                                      (make-table 'test: eqv?))
                                                    table-ref
                                                    table-set!
                                                    table-set!
                                                    table->list)
                                            (if (eq? _%eq190711%_ equal?)
                                                (values (lambda ()
                                                          (make-table
                                                           'test:
                                                           equal?))
                                                        table-ref
                                                        table-set!
                                                        table-set!
                                                        table->list)
                                                (values (lambda ()
                                                          (letrec* ((_%this191368%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons '#f '())))
                    (##set-car! _%this191368%_ _%this191368%_)
                    _%this191368%_))
                (lambda (_%tab191373%_ _%key191374%_ _%default191375%_)
                  (let ((_%$e191377%_
                         (assoc _%key191374%_
                                (cdr _%tab191373%_)
                                _%eq190711%_)))
                    (if _%$e191377%_ (##cdr _%$e191377%_) _%default191375%_)))
                (lambda (_%tab191381%_ _%key191382%_ _%value191383%_)
                  (let ((_%$e191385%_
                         (assoc _%key191382%_
                                (cdr _%tab191381%_)
                                _%eq190711%_)))
                    (if _%$e191385%_
                        (let ((_%entry191388%_ _%$e191385%_))
                          (##set-cdr! _%entry191388%_ _%value191383%_))
                        (let ((_%tail191391%_
                               (cons (cons _%key191382%_ _%value191383%_)
                                     '())))
                          (set-cdr! (car _%tab191381%_) _%tail191391%_)
                          (set-car! _%tab191381%_ _%tail191391%_)))))
                (lambda (_%tab191393%_ _%key191394%_)
                  (let _%lp191396%_ ((_%prev191398%_ _%tab191393%_)
                                     (_%rest191399%_ (cdr _%tab191393%_)))
                    (let* ((_%$%rest191400191409%_ _%rest191399%_)
                           (_%$%E191403191413%_
                            (lambda ()
                              (error '"No clause matching"
                                     _%$%rest191400191409%_
                                     '([])
                                     '([entry . tail]))
                              '#!void)))
                      (let ((_%$%K191407191436%_ (lambda () '#!void))
                            (_%$%K191404191420%_
                             (lambda (_%tail191417%_ _%entry191418%_)
                               (if (_%eq190711%_
                                    _%key191394%_
                                    (car _%entry191418%_))
                                   (begin
                                     (set-cdr! _%prev191398%_ _%tail191417%_)
                                     (if (null? _%tail191417%_)
                                         (set-car!
                                          _%tab191393%_
                                          _%prev191398%_)
                                         '#!void))
                                   (let ()
                                     (declare (not safe))
                                     (_%lp191396%_
                                      _%rest191399%_
                                      _%tail191417%_))))))
                        (let ((_%$%try-match191402191432%_
                               (lambda ()
                                 (if (pair? _%$%rest191400191409%_)
                                     (let ((_%$%tl191406191425%_
                                            (##cdr _%$%rest191400191409%_))
                                           (_%$%hd191405191423%_
                                            (##car _%$%rest191400191409%_)))
                                       (let ((_%entry191428%_
                                              _%$%hd191405191423%_)
                                             (_%tail191430%_
                                              _%$%tl191406191425%_))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K191404191420%_
                                            _%tail191430%_
                                            _%entry191428%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E191403191413%_))))))
                          (if (null? _%$%rest191400191409%_)
                              '#!void
                              (let ()
                                (declare (not safe))
                                (_%$%try-match191402191432%_))))))))
                cdr))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               #!void
                               _g191605_))
                            (_%make-tab190734%_ (##values-ref _g191604_ 0))
                            (_%tab-ref190735%_ (##values-ref _g191604_ 1))
                            (_%tab-set!190736%_ (##values-ref _g191604_ 2))
                            (_%tab-remove!190737%_ (##values-ref _g191604_ 3))
                            (_%tab->list190738%_ (##values-ref _g191604_ 4))
                            (_%get-names190739%_
                             (lambda (_%lst191358%_)
                               (map _%get-name190713%_ _%lst191358%_)))
                            (_%err190740%_
                             (lambda _%a191330%_
                               (apply error
                                      '"Inconsistent precedence graph"
                                      'head:
                                      (let ()
                                        (declare (not safe))
                                        (_%get-names190739%_ _%head190684%_))
                                      'parents:
                                      (map _%get-names190739%_
                                           _%parents190685%_)
                                      'precedence-lists:
                                      (map _%get-names190739%_
                                           (map _%get-precedence-list190687%_
                                                (let* ((_%f191346%_ append)
                                                       (_%iv191349%_ '())
                                                       (_%lst191352%_
                                                        _%parents190685%_))
                                                  (##fast-call
                                                   __foldl__case0
                                                   _%f191346%_
                                                   _%iv191349%_
                                                   _%lst191352%_))))
                                      'common-suffix-tail:
                                      (let ()
                                        (declare (not safe))
                                        (_%get-names190739%_
                                         _%suffix-tail190732%_))
                                      'rcandidates:
                                      (map _%get-names190739%_
                                           _%rcandidates190724%_)
                                      _%a191330%_)))
                            (_%super-suffix?190742%_
                             (lambda (_%s1191317%_ _%s2191318%_)
                               (let ((_%$e191320%_ (not _%s2191318%_)))
                                 (if _%$e191320%_
                                     _%$e191320%_
                                     (let _%loop191323%_ ((_%s191325%_
                                                           _%s1191317%_))
                                       (if _%s191325%_
                                           (let ((_%$e191327%_
                                                  (_%eq190711%_
                                                   _%s191325%_
                                                   _%s2191318%_)))
                                             (if _%$e191327%_
                                                 _%$e191327%_
                                                 (let ((__tmp191606
                                                        (_%super-suffix190709%_
                                                         _%s191325%_)))
                                                   (declare (not safe))
                                                   (_%loop191323%_
                                                    __tmp191606))))
                                           '#f))))))
                            (_%merge-suffix190743%_
                             (lambda (_%s1191301%_ _%s2191302%_)
                               (if _%s2191302%_
                                   (if _%s1191301%_
                                       (let _%loop191307%_ ((_%t1191309%_
                                                             _%s1191301%_)
                                                            (_%t2191310%_
                                                             _%s2191302%_))
                                         (if _%t1191309%_
                                             (if _%t2191310%_
                                                 (if (_%eq190711%_
                                                      _%t1191309%_
                                                      _%s2191302%_)
                                                     _%s1191301%_
                                                     (if (_%eq190711%_
                                                          _%t2191310%_
                                                          _%s1191301%_)
                                                         _%s2191302%_
                                                         (let ((__tmp191608
                                                                (_%super-suffix190709%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%t1191309%_))
                       (__tmp191607 (_%super-suffix190709%_ _%t2191310%_)))
                   (declare (not safe))
                   (_%loop191307%_ __tmp191608 __tmp191607))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (_%super-suffix?190742%_
                                                        _%t1191309%_
                                                        _%s2191302%_))
                                                     _%s1191301%_
                                                     (let ((__tmp191609
                                                            (cons (_%get-name190713%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%s1191301%_)
                          (cons (_%get-name190713%_ _%s2191302%_) '()))))
               (declare (not safe))
               (_%err190740%_ 'suffix-incompatibility: __tmp191609))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (if (let ()
                                                   (declare (not safe))
                                                   (_%super-suffix?190742%_
                                                    _%t2191310%_
                                                    _%s1191301%_))
                                                 _%s2191302%_
                                                 (let ((__tmp191610
                                                        (cons (_%get-name190713%_
                                                               _%s1191301%_)
                                                              (cons (_%get-name190713%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%s2191302%_)
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%err190740%_
                                                    'suffix-incompatibility:
                                                    __tmp191610)))))
                                       _%s2191302%_)
                                   _%s1191301%_)))
                            (_%ancestor-counts190744%_
                             (let ()
                               (declare (not safe))
                               (_%make-tab190734%_)))
                            (_%get-ancestor-count190745%_
                             (lambda (_%c191299%_)
                               (let ()
                                 (declare (not safe))
                                 (_%tab-ref190735%_
                                  _%ancestor-counts190744%_
                                  _%c191299%_
                                  '0))))
                            (_%increment-ancestor-count190746%_
                             (lambda (_%c191283%_)
                               (let ((__tmp191611
                                      (let* ((_%x191285%_
                                              (let ()
                                                (declare (not safe))
                                                (_%get-ancestor-count190745%_
                                                 _%c191283%_)))
                                             (_%x191292%_
                                              (let ((_%val191289%_
                                                     _%x191285%_))
                                                (if (number? _%val191289%_)
                                                    _%val191289%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (__raise-contract-violation
                                                         'gerbil/runtime/c3
                                                         '(number? val)
                                                         _%val191289%_))
                                                      '#!void)))))
                                        (##fast-call __1+ _%x191292%_))))
                                 (declare (not safe))
                                 (_%tab-set!190736%_
                                  _%ancestor-counts190744%_
                                  _%c191283%_
                                  __tmp191611))))
                            (_%decrement-ancestor-count190747%_
                             (lambda (_%c191264%_)
                               (let ((_%count191280%_
                                      (let* ((_%x191266%_
                                              (let ()
                                                (declare (not safe))
                                                (_%get-ancestor-count190745%_
                                                 _%c191264%_)))
                                             (_%x191273%_
                                              (let ((_%val191270%_
                                                     _%x191266%_))
                                                (if (number? _%val191270%_)
                                                    _%val191270%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (__raise-contract-violation
                                                         'gerbil/runtime/c3
                                                         '(number? val)
                                                         _%val191270%_))
                                                      '#!void)))))
                                        (##fast-call __1- _%x191273%_))))
                                 (if (= '0 _%count191280%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%tab-remove!190737%_
                                        _%ancestor-counts190744%_
                                        _%c191264%_))
                                     (let ()
                                       (declare (not safe))
                                       (_%tab-set!190736%_
                                        _%ancestor-counts190744%_
                                        _%c191264%_
                                        _%count191280%_))))))
                            (_g191612_
                             (let ((_g191613_
                                    (for-each
                                     (lambda (_%parent-list190749%_)
                                       (for-each
                                        (lambda (_%parent190751%_)
                                          (if (zero? (let ()
                                                       (declare (not safe))
                                                       (_%get-ancestor-count190745%_
                                                        _%parent190751%_)))
                                              (let _%loop190753%_ ((_%al190755%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (_%get-precedence-list190687%_ _%parent190751%_))
                           (_%r190756%_ '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (letrec ((_%done190758%_
                                                          (lambda ()
                                                            (if (null? _%r190756%_)
                                                                '#!void
                                                                (set! _%rcandidates190724%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%r190756%_ _%rcandidates190724%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%$%al190759190768%_
                                                          _%al190755%_)
                                                         (_%$%E190762190772%_
                                                          (lambda ()
                                                            (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%al190759190768%_
                           '([])
                           '([a . ar]))
                    '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%K190766190839%_
                                                           (lambda ()
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (_%done190758%_))))
                  (_%$%K190763190823%_
                   (lambda (_%ar190776%_ _%a190777%_)
                     (if (_%suffix?190689%_ _%a190777%_)
                         (let ((_%ms190779%_
                                (let ()
                                  (declare (not safe))
                                  (_%merge-suffix190743%_
                                   _%a190777%_
                                   _%suffix190725%_))))
                           (if (and _%suffix190725%_
                                    (_%eq190711%_
                                     _%ms190779%_
                                     _%suffix190725%_))
                               '#!void
                               (begin
                                 (let _%loop2190781%_ ((_%tl190783%_
                                                        _%al190755%_))
                                   (let* ((_%$%tl190784190793%_ _%tl190783%_)
                                          (_%$%E190787190797%_
                                           (lambda ()
                                             (error '"No clause matching"
                                                    _%$%tl190784190793%_
                                                    '([])
                                                    '([t . tr]))
                                             '#!void)))
                                     (let ((_%$%K190791190820%_
                                            (lambda () '#!void))
                                           (_%$%K190788190804%_
                                            (lambda (_%tr190801%_ _%t190802%_)
                                              (if (and _%suffix190725%_
                                                       (_%eq190711%_
                                                        _%t190802%_
                                                        _%suffix190725%_))
                                                  '#!void
                                                  (begin
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%increment-ancestor-count190746%_
                                                       _%t190802%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%loop2190781%_
                                                       _%tr190801%_)))))))
                                       (let ((_%$%try-match190786190816%_
                                              (lambda ()
                                                (if (pair? _%$%tl190784190793%_)
                                                    (let ((_%$%tl190790190809%_
                                                           (##cdr _%$%tl190784190793%_))
                                                          (_%$%hd190789190807%_
                                                           (##car _%$%tl190784190793%_)))
                                                      (let ((_%t190812%_
                                                             _%$%hd190789190807%_)
                                                            (_%tr190814%_
                                                             _%$%tl190790190809%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K190788190804%_
                                                           _%tr190814%_
                                                           _%t190812%_))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E190787190797%_))))))
                                         (if (null? _%$%tl190784190793%_)
                                             '#!void
                                             (let ()
                                               (declare (not safe))
                                               (_%$%try-match190786190816%_)))))))
                                 (set! _%suffix190725%_ _%a190777%_)
                                 (set! _%suffix-tail190732%_ _%al190755%_)))
                           (let () (declare (not safe)) (_%done190758%_)))
                         (begin
                           (let ()
                             (declare (not safe))
                             (_%increment-ancestor-count190746%_ _%a190777%_))
                           (let ((__tmp191615 (cons _%a190777%_ _%r190756%_)))
                             (declare (not safe))
                             (_%loop190753%_ _%ar190776%_ __tmp191615)))))))
              (let ((_%$%try-match190761190835%_
                     (lambda ()
                       (if (pair? _%$%al190759190768%_)
                           (let ((_%$%tl190765190828%_
                                  (##cdr _%$%al190759190768%_))
                                 (_%$%hd190764190826%_
                                  (##car _%$%al190759190768%_)))
                             (let ((_%a190831%_ _%$%hd190764190826%_)
                                   (_%ar190833%_ _%$%tl190765190828%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%K190763190823%_
                                  _%ar190833%_
                                  _%a190831%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%E190762190772%_))))))
                (if (null? _%$%al190759190768%_)
                    (let () (declare (not safe)) (_%done190758%_))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match190761190835%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '#!void))
                                        _%parent-list190749%_))
                                     _%parents190685%_)))
                               #!void
                               _g191613_))
                            (_%suffix-tail-index190842%_
                             (let ()
                               (declare (not safe))
                               (_%make-tab190734%_)))
                            (_g191616_
                             (let ((_g191617_
                                    (let _%loop190844%_ ((_%i190846%_
                                                          (length _%suffix-tail190732%_))
                                                         (_%t190847%_
                                                          _%suffix-tail190732%_))
                                      (let* ((_%$%t190848190857%_ _%t190847%_)
                                             (_%$%E190851190861%_
                                              (lambda ()
                                                (error '"No clause matching"
                                                       _%$%t190848190857%_
                                                       '([])
                                                       '([a . r]))
                                                '#!void)))
                                        (let ((_%$%K190855190903%_
                                               (lambda () '#!void))
                                              (_%$%K190852190887%_
                                               (lambda (_%r190865%_
                                                        _%a190866%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%tab-set!190736%_
                                                    _%suffix-tail-index190842%_
                                                    _%a190866%_
                                                    _%i190846%_))
                                                 (let ((__tmp191619
                                                        (let* ((_%x190868%_
                                                                _%i190846%_)
                                                               (_%x190875%_
                                                                (let ((_%val190872%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%x190868%_))
                          (if (number? _%val190872%_)
                              _%val190872%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/runtime/c3
                                   '(number? val)
                                   _%val190872%_))
                                '#!void)))))
                  (##fast-call __1- _%x190875%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%loop190844%_
                                                    __tmp191619
                                                    _%r190865%_)))))
                                          (let ((_%$%try-match190850190899%_
                                                 (lambda ()
                                                   (if (pair? _%$%t190848190857%_)
                                                       (let ((_%$%tl190854190892%_
                                                              (##cdr _%$%t190848190857%_))
                                                             (_%$%hd190853190890%_
                                                              (##car _%$%t190848190857%_)))
                                                         (let ((_%a190895%_
                                                                _%$%hd190853190890%_)
                                                               (_%r190897%_
                                                                _%$%tl190854190892%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K190852190887%_
                                                              _%r190897%_
                                                              _%a190895%_))))
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%$%E190851190861%_))))))
                                            (if (null? _%$%t190848190857%_)
                                                '#!void
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%try-match190850190899%_)))))))))
                               #!void
                               _g191617_))
                            (_%r-local-order190905%_
                             (let* ((_%f191255%_
                                     (lambda (_%parent-list191253%_)
                                       (if (null? (cdr _%parent-list191253%_))
                                           '#f
                                           (reverse _%parent-list191253%_))))
                                    (_%lst191258%_ _%parents190685%_))
                               (##fast-call
                                __filter-map__case0
                                _%f191255%_
                                _%lst191258%_)))
                            (_g191620_
                             (let ((_g191621_
                                    (for-each
                                     (lambda (_%cl190907%_)
                                       (for-each
                                        _%increment-ancestor-count190746%_
                                        _%cl190907%_))
                                     _%r-local-order190905%_)))
                               #!void
                               _g191621_))
                            (_g191623_
                             (let ((_g191624_
                                    (set! _%rcandidates190724%_
                                          (append _%r-local-order190905%_
                                                  _%rcandidates190724%_))))
                               #!void
                               _g191624_))
                            (_%remove-suffix-tail-and-reverse190908%_
                             (lambda (_%rcl191118%_)
                               (let _%u191120%_ ((_%cl-rhead191122%_
                                                  _%rcl191118%_)
                                                 (_%suffix-pos191123%_ '-1))
                                 (let* ((_%$%cl-rhead191124191133%_
                                         _%cl-rhead191122%_)
                                        (_%$%E191127191137%_
                                         (lambda ()
                                           (error '"No clause matching"
                                                  _%$%cl-rhead191124191133%_
                                                  '([])
                                                  '([c . clrh]))
                                           '#!void)))
                                   (let ((_%$%K191131191239%_ (lambda () '()))
                                         (_%$%K191128191223%_
                                          (lambda (_%clrh191141%_ _%c191142%_)
                                            (let ((_%p191144%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%tab-ref190735%_
                                                      _%suffix-tail-index190842%_
                                                      _%c191142%_
                                                      '#f))))
                                              (letrec ((_%err2191146%_
                                                        (lambda _%a191189%_
                                                          (##apply _%err190740%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           'reverse-candidate-list:
                           (let ()
                             (declare (not safe))
                             (_%get-names190739%_ _%rcl191118%_))
                           'suffix-tail-index:
                           (map (lambda (_%$%e191190191192%_)
                                  (let* ((_%$%$%e191190191194191201%_
                                          _%$%e191190191192%_)
                                         (_%$%E191196191205%_
                                          (lambda ()
                                            (error '"No clause matching"
                                                   _%$%$%e191190191194191201%_
                                                   '([a . i]))
                                            '#!void))
                                         (_%$%K191197191211%_
                                          (lambda (_%i191208%_ _%a191209%_)
                                            (cons (_%get-name190713%_
                                                   _%a191209%_)
                                                  _%i191208%_))))
                                    (if (pair? _%$%$%e191190191194191201%_)
                                        (let ((_%$%hd191198191214%_
                                               (##car _%$%$%e191190191194191201%_))
                                              (_%$%tl191199191216%_
                                               (##cdr _%$%$%e191190191194191201%_)))
                                          (let* ((_%a191219%_
                                                  _%$%hd191198191214%_)
                                                 (_%i191221%_
                                                  _%$%tl191199191216%_))
                                            (declare (not safe))
                                            (_%$%K191197191211%_
                                             _%i191221%_
                                             _%a191219%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E191196191205%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%tab->list190738%_
                                   _%suffix-tail-index190842%_)))
                           'c:
                           (_%get-name190713%_ _%c191142%_)
                           'p:
                           _%p191144%_
                           'suffix-pos:
                           _%suffix-pos191123%_
                           _%a191189%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if _%p191144%_
                                                    (if (> _%p191144%_
                                                           _%suffix-pos191123%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%u191120%_
                                                           _%clrh191141%_
                                                           _%p191144%_))
                                                        (let ((__tmp191626
                                                               (_%get-name190713%_
                                                                _%c191142%_)))
                                                          (declare (not safe))
                                                          (_%err2191146%_
                                                           'ancestor-out-of-order-vs-suffix-tail:
                                                           __tmp191626)))
                                                    (let ((_g191627_
                                                           (let* ((_%pred191162%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g191157191159%_)
                             (let ()
                               (declare (not safe))
                               (_%tab-ref190735%_
                                _%suffix-tail-index190842%_
                                _%$%g191157191159%_
                                '#f))))
                          (_%rhead191165%_ _%clrh191141%_)
                          (_%tail191168%_ (cons _%c191142%_ '()))
                          (_%pred191175%_
                           (let ((_%val191172%_ _%pred191162%_))
                             _%val191172%_)))
                     (##fast-call
                      __append-reverse-until
                      _%pred191175%_
                      _%rhead191165%_
                      _%tail191168%_))))
              (begin
                #!void
                (let ((_%clrh2191184%_ (##values-ref _g191627_ 0))
                      (_%h191185%_ (##values-ref _g191627_ 1)))
                  (if (null? _%clrh2191184%_)
                      _%h191185%_
                      (let ((__tmp191631
                             (let ()
                               (declare (not safe))
                               (_%get-names190739%_ _%h191185%_)))
                            (__tmp191630
                             (_%get-name190713%_ (car _%clrh2191184%_)))
                            (__tmp191628
                             (let ((__tmp191629 (reverse _%clrh2191184%_)))
                               (declare (not safe))
                               (_%get-names190739%_ __tmp191629))))
                        (declare (not safe))
                        (_%err2191146%_
                         'precedence-list-tail:
                         __tmp191631
                         'ancestor-out-of-order-vs-suffix-tail:
                         __tmp191630
                         'precedence-list-head:
                         __tmp191628))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (let ((_%$%try-match191126191235%_
                                            (lambda ()
                                              (if (pair? _%$%cl-rhead191124191133%_)
                                                  (let ((_%$%tl191130191228%_
                                                         (##cdr _%$%cl-rhead191124191133%_))
                                                        (_%$%hd191129191226%_
                                                         (##car _%$%cl-rhead191124191133%_)))
                                                    (let ((_%c191231%_
                                                           _%$%hd191129191226%_)
                                                          (_%clrh191233%_
                                                           _%$%tl191130191228%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K191128191223%_
                                                         _%clrh191233%_
                                                         _%c191231%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%E191127191137%_))))))
                                       (if (null? _%$%cl-rhead191124191133%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K191131191239%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%try-match191126191235%_)))))))))
                            (_%candidates190909%_
                             (reverse (let ((__tmp191632
                                             (map _%remove-suffix-tail-and-reverse190908%_
                                                  _%rcandidates190724%_)))
                                        (##fast-call
                                         remove-nulls!
                                         __tmp191632))))
                            (_g191633_
                             (let ((_g191634_
                                    (for-each
                                     (lambda (_%cl190911%_)
                                       (let ((__tmp191636 (car _%cl190911%_)))
                                         (declare (not safe))
                                         (_%decrement-ancestor-count190747%_
                                          __tmp191636)))
                                     _%candidates190909%_)))
                               #!void
                               _g191634_))
                            (_%c3-select-next190912%_
                             (lambda (_%tails191074%_)
                               (let _%loop191076%_ ((_%ts191078%_
                                                     _%tails191074%_))
                                 (let* ((_%$%ts191079191089%_ _%ts191078%_)
                                        (_%$%else191081191097%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (_%err190740%_
                                              'c3-select-next:
                                              'fail))))
                                        (_%$%K191083191103%_
                                         (lambda (_%rts191100%_ _%c191101%_)
                                           (if (zero? (let ()
                                                        (declare (not safe))
                                                        (_%get-ancestor-count190745%_
                                                         _%c191101%_)))
                                               _%c191101%_
                                               (let ()
                                                 (declare (not safe))
                                                 (_%loop191076%_
                                                  _%rts191100%_))))))
                                   (if (pair? _%$%ts191079191089%_)
                                       (let ((_%$%hd191084191106%_
                                              (##car _%$%ts191079191089%_))
                                             (_%$%tl191085191108%_
                                              (##cdr _%$%ts191079191089%_)))
                                         (if (pair? _%$%hd191084191106%_)
                                             (let* ((_%$%hd191086191111%_
                                                     (##car _%$%hd191084191106%_))
                                                    (_%c191114%_
                                                     _%$%hd191086191111%_)
                                                    (_%rts191116%_
                                                     _%$%tl191085191108%_))
                                               (declare (not safe))
                                               (_%$%K191083191103%_
                                                _%rts191116%_
                                                _%c191114%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else191081191097%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else191081191097%_)))))))
                            (_%remove-next!190913%_
                             (lambda (_%next190964%_ _%tails190965%_)
                               (let _%loop190967%_ ((_%t190969%_
                                                     _%tails190965%_))
                                 (let* ((_%$%t190970190985%_ _%t190969%_)
                                        (_%$%E190974190989%_
                                         (lambda ()
                                           (error '"No clause matching"
                                                  _%$%t190970190985%_
                                                  '([(and hd
                                                          [(? (cut eq next <>))
                                                           .
                                                           tl])
                                                     .
                                                     rr])
                                                  '([_ . rr])
                                                  '(_))
                                           '#!void)))
                                   (let ((_%$%K190979191051%_
                                          (lambda (_%rr191014%_
                                                   _%tl191015%_
                                                   _%hd191016%_)
                                            (let* ((_%$%tl191017191026%_
                                                    _%tl191015%_)
                                                   (_%$%E191020191030%_
                                                    (lambda ()
                                                      (error '"No clause matching"
                                                             _%$%tl191017191026%_
                                                             '([c . _])
                                                             '(_))
                                                      '#!void)))
                                              (let ((_%$%K191022191043%_
                                                     (lambda (_%c191041%_)
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%decrement-ancestor-count190747%_
                                                          _%c191041%_))))
                                                    (_%$%K191021191035%_
                                                     (lambda () '#!void)))
                                                (if (pair? _%$%tl191017191026%_)
                                                    (let* ((_%$%hd191023191046%_
                                                            (##car _%$%tl191017191026%_))
                                                           (_%c191049%_
                                                            _%$%hd191023191046%_))
                                                      (declare (not safe))
                                                      (_%decrement-ancestor-count190747%_
                                                       _%c191049%_))
                                                    '#!void)))
                                            (set-car! _%t190969%_ _%tl191015%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%loop190967%_ _%rr191014%_))))
                                         (_%$%K190976191003%_
                                          (lambda (_%rr191001%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%loop190967%_ _%rr191001%_))))
                                         (_%$%K190975190994%_
                                          (lambda () _%tails190965%_)))
                                     (if (pair? _%$%t190970190985%_)
                                         (let ((_%$%tl190981191056%_
                                                (##cdr _%$%t190970190985%_))
                                               (_%$%hd190980191054%_
                                                (##car _%$%t190970190985%_)))
                                           (if (pair? _%$%hd190980191054%_)
                                               (let ((_%$%tl190983191063%_
                                                      (##cdr _%$%hd190980191054%_))
                                                     (_%$%hd190982191061%_
                                                      (##car _%$%hd190980191054%_)))
                                                 (if (_%eq190711%_
                                                      _%next190964%_
                                                      _%$%hd190982191061%_)
                                                     (let ((_%hd191059%_
                                                            _%$%hd190980191054%_)
                                                           (_%tl191070%_
                                                            _%$%tl190983191063%_)
                                                           (_%rr191072%_
                                                            _%$%tl190981191056%_))
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%$%K190979191051%_
                                                          _%rr191072%_
                                                          _%tl191070%_
                                                          _%hd191059%_)))
                                                     (let ((_%rr191009%_
                                                            _%$%tl190981191056%_))
                                                       (declare (not safe))
                                                       (_%loop190967%_
                                                        _%rr191009%_))))
                                               (let ((_%rr191009%_
                                                      _%$%tl190981191056%_))
                                                 (declare (not safe))
                                                 (_%loop190967%_
                                                  _%rr191009%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K190975190994%_))))))))
                            (_%precedence-list190914%_
                             (let _%c3loop190916%_ ((_%rhead190918%_
                                                     (reverse _%head190684%_))
                                                    (_%tails190919%_
                                                     _%candidates190909%_))
                               (let* ((_%$%tails190920190930%_ _%tails190919%_)
                                      (_%$%else190923190941%_
                                       (lambda ()
                                         (let ((_%next190938%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%c3-select-next190912%_
                                                   _%tails190919%_))))
                                           (let ((__tmp191639
                                                  (cons _%next190938%_
                                                        _%rhead190918%_))
                                                 (__tmp191637
                                                  (let ((__tmp191638
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%remove-next!190913%_
                                                            _%next190938%_
                                                            _%tails190919%_))))
                                                    (##fast-call
                                                     remove-nulls!
                                                     __tmp191638))))
                                             (declare (not safe))
                                             (_%c3loop190916%_
                                              __tmp191639
                                              __tmp191637))))))
                                 (let ((_%$%K190928190961%_
                                        (lambda ()
                                          (append-reverse
                                           _%rhead190918%_
                                           _%suffix-tail190732%_)))
                                       (_%$%K190925190947%_
                                        (lambda (_%tail190945%_)
                                          (append-reverse
                                           _%rhead190918%_
                                           (append _%tail190945%_
                                                   _%suffix-tail190732%_)))))
                                   (let ((_%$%try-match190922190957%_
                                          (lambda ()
                                            (if (pair? _%$%tails190920190930%_)
                                                (let ((_%$%tl190927190952%_
                                                       (##cdr _%$%tails190920190930%_))
                                                      (_%$%hd190926190950%_
                                                       (##car _%$%tails190920190930%_)))
                                                  (if (null? _%$%tl190927190952%_)
                                                      (let ((_%tail190955%_
                                                             _%$%hd190926190950%_))
                                                        (declare (not safe))
                                                        (_%$%K190925190947%_
                                                         _%tail190955%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%else190923190941%_))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else190923190941%_))))))
                                     (if (null? _%$%tails190920190930%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K190928190961%_))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%try-match190922190957%_)))))))))
                    (values _%precedence-list190914%_ _%suffix190725%_))))))))
  (define c4-linearize*__@
    (letrec ((_g191645_
              (lambda (_g191646_
                       #!optional
                       (_g191648_ '#!missing-argument)
                       #!rest
                       _g191647_)
                (if (##vector? _g191646_)
                    (let _g191649_ ((_g191651_ _g191648_) (_g191652_ #f))
                      (cond ((##not (##pair? _g191651_))
                             (##apply c4-linearize*__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g191648_))
                            ((##keyword? (##car _g191651_))
                             (let _g191650_ ((_g191651_ _g191651_)
                                             (_g191640_ absent-value)
                                             (_g191641_ absent-value)
                                             (_g191642_ absent-value)
                                             (_g191643_ absent-value)
                                             (_g191644_ absent-value))
                               (if (##pair? _g191651_)
                                   (let ((_g191653_ (##car _g191651_))
                                         (_g191654_ (##cdr _g191651_)))
                                     (cond ((##not (##pair? _g191654_))
                                            (##apply keyword-dispatch
                                                     _g191646_
                                                     _g191645_
                                                     _g191648_))
                                           ((and (##eq? _g191653_
                                                        'get-precedence-list:)
                                                 (##eq? _g191640_
                                                        absent-value))
                                            (_g191650_
                                             (##cdr _g191654_)
                                             (##car _g191654_)
                                             _g191641_
                                             _g191642_
                                             _g191643_
                                             _g191644_))
                                           ((and (##eq? _g191653_ 'suffix:)
                                                 (##eq? _g191641_
                                                        absent-value))
                                            (_g191650_
                                             (##cdr _g191654_)
                                             _g191640_
                                             (##car _g191654_)
                                             _g191642_
                                             _g191643_
                                             _g191644_))
                                           ((and (##eq? _g191653_
                                                        'super-suffix:)
                                                 (##eq? _g191642_
                                                        absent-value))
                                            (_g191650_
                                             (##cdr _g191654_)
                                             _g191640_
                                             _g191641_
                                             (##car _g191654_)
                                             _g191643_
                                             _g191644_))
                                           ((and (##eq? _g191653_ 'eq:)
                                                 (##eq? _g191643_
                                                        absent-value))
                                            (_g191650_
                                             (##cdr _g191654_)
                                             _g191640_
                                             _g191641_
                                             _g191642_
                                             (##car _g191654_)
                                             _g191644_))
                                           ((and (##eq? _g191653_ 'get-name:)
                                                 (##eq? _g191644_
                                                        absent-value))
                                            (_g191650_
                                             (##cdr _g191654_)
                                             _g191640_
                                             _g191641_
                                             _g191642_
                                             _g191643_
                                             (##car _g191654_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g191646_
                                                     _g191645_
                                                     _g191648_))))
                                   (if _g191652_
                                       (begin
                                         (##set-cdr! _g191652_ '())
                                         (##apply c4-linearize*__%
                                                  #f
                                                  _g191640_
                                                  _g191641_
                                                  _g191642_
                                                  _g191643_
                                                  _g191644_
                                                  _g191648_))
                                       (c4-linearize*__%
                                        #f
                                        _g191640_
                                        _g191641_
                                        _g191642_
                                        _g191643_
                                        _g191644_)))))
                            ((or (##eq? (##car _g191651_) '#!key)
                                 (##eq? (##car _g191651_) '#!rest))
                             (##apply keyword-dispatch
                                      _g191646_
                                      _g191645_
                                      _g191648_))
                            (else (_g191649_ (##cdr _g191651_) _g191651_))))
                    (##apply c4-linearize*__%
                             _g191646_
                             (symbolic-table-ref
                              _g191646_
                              'get-precedence-list:
                              absent-value)
                             (symbolic-table-ref
                              _g191646_
                              'suffix:
                              absent-value)
                             (symbolic-table-ref
                              _g191646_
                              'super-suffix:
                              absent-value)
                             (symbolic-table-ref _g191646_ 'eq: absent-value)
                             (symbolic-table-ref
                              _g191646_
                              'get-name:
                              absent-value)
                             (if (##eq? _g191648_ '#!missing-argument)
                                 _g191647_
                                 (##cons _g191648_ _g191647_)))))))
      _g191645_))
  (define c4-linearize*
    (lambda _%$%args190676191449%_
      (c4-linearize*__@
       '#(#f
          #f
          super-suffix:
          eq:
          suffix:
          #f
          #f
          get-precedence-list:
          #f
          get-name:)
       _%$%args190676191449%_)))
  (define c4-compute-class-slots
    (lambda (_%precedence-list190628%_
             _%direct-slot-list190629%_
             _%mixin-slot-names190630%_
             _%result190631%_)
      (let* ((_%next-slot190633%_ '1)
             (_%slot-table190635%_
              (let () (##fast-call make-symbolic-table__% '#f '0)))
             (_%r-slots190637%_ (cons 'class '()))
             (_%process-slot190659%_
              (lambda (_%slot190639%_)
                (if (symbol? _%slot190639%_)
                    '#!void
                    (error '"invalid slot name" _%slot190639%_))
                (if (eq? (let ()
                           (##fast-call
                            symbolic-table-ref
                            _%slot-table190635%_
                            _%slot190639%_
                            absent-value))
                         absent-value)
                    (begin
                      (let ()
                        (##fast-call
                         symbolic-table-set!
                         _%slot-table190635%_
                         _%slot190639%_
                         _%next-slot190633%_))
                      (let ((__tmp191655
                             (let* ((_%sym190641%_ _%slot190639%_)
                                    (_%sym190648%_
                                     (let ((_%val190645%_ _%sym190641%_))
                                       (if (symbol? _%val190645%_)
                                           _%val190645%_
                                           (begin
                                             (let ()
                                               (declare (not safe))
                                               (__raise-contract-violation
                                                'gerbil/runtime/c3
                                                '(symbol? val)
                                                _%val190645%_))
                                             '#!void)))))
                               (##fast-call __symbol->keyword _%sym190648%_))))
                        (##fast-call
                         symbolic-table-set!
                         _%slot-table190635%_
                         __tmp191655
                         _%next-slot190633%_))
                      (set! _%r-slots190637%_
                            (cons _%slot190639%_ _%r-slots190637%_))
                      (set! _%next-slot190633%_
                            (##fx+ _%next-slot190633%_ '1)))
                    '#!void)))
             (_%process-slots190665%_
              (lambda (_%$%g190660190662%_)
                (for-each _%process-slot190659%_ _%$%g190660190662%_))))
        (for-each
         (lambda (_%mixin190668%_)
           (let ((__tmp191656 (_%mixin-slot-names190630%_ _%mixin190668%_)))
             (declare (not safe))
             (_%process-slots190665%_ __tmp191656)))
         (reverse _%precedence-list190628%_))
        (let ()
          (declare (not safe))
          (_%process-slots190665%_ _%direct-slot-list190629%_))
        (_%result190631%_
         (reverse! _%r-slots190637%_)
         _%slot-table190635%_)))))
