(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#local-table-view::t
    (##fast-call
     make-class-type
     'gx#local-table-view::t
     'local-table-view
     (list)
     '(index id boundary)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print: id))))
     '#f))
  (define gx#local-table-view?
    (##fast-call __make-class-predicate gx#local-table-view::t))
  (define gx#make-local-table-view
    (lambda _%$args236028%_
      (##apply make-instance gx#local-table-view::t _%$args236028%_)))
  (define gx#local-table-view-index
    (##fast-call __make-class-slot-accessor gx#local-table-view::t 'index))
  (define gx#local-table-view-id
    (##fast-call __make-class-slot-accessor gx#local-table-view::t 'id))
  (define gx#local-table-view-boundary
    (##fast-call __make-class-slot-accessor gx#local-table-view::t 'boundary))
  (define gx#local-table-view-index-set!
    (##fast-call __make-class-slot-mutator gx#local-table-view::t 'index))
  (define gx#local-table-view-id-set!
    (##fast-call __make-class-slot-mutator gx#local-table-view::t 'id))
  (define gx#local-table-view-boundary-set!
    (##fast-call __make-class-slot-mutator gx#local-table-view::t 'boundary))
  (define gx#&local-table-view-index
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-table-view::t
     'index))
  (define gx#&local-table-view-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-table-view::t
     'id))
  (define gx#&local-table-view-boundary
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-table-view::t
     'boundary))
  (define gx#&local-table-view-index-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-table-view::t
     'index))
  (define gx#&local-table-view-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-table-view::t
     'id))
  (define gx#&local-table-view-boundary-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-table-view::t
     'boundary))
  (define gx#current-local-index (make-parameter '#f))
  (define gx#make-local-index
    (lambda ()
      (##fast-call
       make-raw-table__0
       '#f
       (lambda (_%key236023%_)
         (if (pair? _%key236023%_)
             (##fxxor (fxarithmetic-shift-left
                       (##symbol-hash (##car _%key236023%_))
                       '1)
                      (##symbol-hash (##cdr _%key236023%_)))
             (##symbol-hash _%key236023%_)))
       (lambda (_%a236025%_ _%b236026%_)
         (if (pair? _%a236025%_)
             (if (pair? _%b236026%_)
                 (if (eq? (##car _%a236025%_) (##car _%b236026%_))
                     (eq? (##cdr _%a236025%_) (##cdr _%b236026%_))
                     '#f)
                 '#f)
             (eq? _%a236025%_ _%b236026%_))))))
  (define gx#local-name-present?
    (lambda (_%index235977%_ _%name235978%_)
      (let ((_%table235980%_ (##fast-call &raw-table-table _%index235977%_))
            (_%seed235981%_ (##fast-call &raw-table-seed _%index235977%_)))
        (let* ((_%h235983%_
                (fxxor (##symbol-hash _%name235978%_) _%seed235981%_))
               (_%size235986%_ (vector-length _%table235980%_))
               (_%entries235989%_ (##fxquotient _%size235986%_ '2))
               (_%start235992%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h235983%_ _%entries235989%_)
                 '1)))
          (let _%loop235996%_ ((_%probe235999%_ _%start235992%_)
                               (_%i236001%_ '1)
                               (_%deleted236003%_ '#f))
            (let ((_%k236006%_ (vector-ref _%table235980%_ _%probe235999%_)))
              (if (eq? _%k236006%_ (macro-unused-obj))
                  '#f
                  (if (eq? _%k236006%_ (macro-deleted-obj))
                      (_%loop235996%_
                       (let ((_%next-probe236011%_
                              (fx+ _%start235992%_
                                   _%i236001%_
                                   (let ((_g236032_ _%i236001%_)
                                         (_g236033_ _%i236001%_))
                                     (let ((_g236034_
                                            (##fx*? _g236032_ _g236033_)))
                                       (if _g236034_
                                           _g236034_
                                           (fx* _g236032_ _g236033_)))))))
                         (fxmodulo _%next-probe236011%_ _%size235986%_))
                       (let ((_g236035_ _%i236001%_) (_g236036_ '1))
                         (let ((_g236037_ (##fx+? _g236035_ _g236036_)))
                           (if _g236037_ _g236037_ (fx+ _g236035_ _g236036_))))
                       (let ((_%$e236014%_ _%deleted236003%_))
                         (if _%$e236014%_ _%$e236014%_ _%probe235999%_)))
                      (if (eq? _%name235978%_ _%k236006%_)
                          (vector-ref
                           _%table235980%_
                           (let ((_g236038_ _%probe235999%_) (_g236039_ '1))
                             (let ((_g236040_ (##fx+? _g236038_ _g236039_)))
                               (if _g236040_
                                   _g236040_
                                   (fx+ _g236038_ _g236039_)))))
                          (_%loop235996%_
                           (let ((_%next-probe236019%_
                                  (fx+ _%start235992%_
                                       _%i236001%_
                                       (let ((_g236041_ _%i236001%_)
                                             (_g236042_ _%i236001%_))
                                         (let ((_g236043_
                                                (##fx*? _g236041_ _g236042_)))
                                           (if _g236043_
                                               _g236043_
                                               (fx* _g236041_ _g236042_)))))))
                             (fxmodulo _%next-probe236019%_ _%size235986%_))
                           (let ((_g236044_ _%i236001%_) (_g236045_ '1))
                             (let ((_g236046_ (##fx+? _g236044_ _g236045_)))
                               (if _g236046_
                                   _g236046_
                                   (fx+ _g236044_ _g236045_))))
                           _%deleted236003%_))))))))))
  (define gx#probe-local-binding
    (lambda (_%index235779%_ _%id235780%_ _%name235781%_ _%default235782%_)
      (let ((_%table235935%_ (##fast-call &raw-table-table _%index235779%_))
            (_%seed235936%_ (##fast-call &raw-table-seed _%index235779%_)))
        (let* ((_%h235938%_
                (fxxor (##fxxor (fxarithmetic-shift-left
                                 (##symbol-hash _%id235780%_)
                                 '1)
                                (##symbol-hash _%name235781%_))
                       _%seed235936%_))
               (_%size235941%_ (vector-length _%table235935%_))
               (_%entries235944%_ (##fxquotient _%size235941%_ '2))
               (_%start235947%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h235938%_ _%entries235944%_)
                 '1)))
          (let _%loop235951%_ ((_%probe235954%_ _%start235947%_)
                               (_%i235956%_ '1)
                               (_%deleted235958%_ '#f))
            (let ((_%k235961%_ (vector-ref _%table235935%_ _%probe235954%_)))
              (if (eq? _%k235961%_ (macro-unused-obj))
                  _%default235782%_
                  (if (eq? _%k235961%_ (macro-deleted-obj))
                      (_%loop235951%_
                       (let ((_%next-probe235966%_
                              (fx+ _%start235947%_
                                   _%i235956%_
                                   (let ((_g236049_ _%i235956%_)
                                         (_g236050_ _%i235956%_))
                                     (let ((_g236051_
                                            (##fx*? _g236049_ _g236050_)))
                                       (if _g236051_
                                           _g236051_
                                           (fx* _g236049_ _g236050_)))))))
                         (fxmodulo _%next-probe235966%_ _%size235941%_))
                       (let ((_g236052_ _%i235956%_) (_g236053_ '1))
                         (let ((_g236054_ (##fx+? _g236052_ _g236053_)))
                           (if _g236054_ _g236054_ (fx+ _g236052_ _g236053_))))
                       (let ((_%$e235969%_ _%deleted235958%_))
                         (if _%$e235969%_ _%$e235969%_ _%probe235954%_)))
                      (if (and (pair? _%k235961%_)
                               (eq? _%id235780%_ (##car _%k235961%_))
                               (eq? _%name235781%_ (##cdr _%k235961%_)))
                          (vector-ref
                           _%table235935%_
                           (let ((_g236055_ _%probe235954%_) (_g236056_ '1))
                             (let ((_g236057_ (##fx+? _g236055_ _g236056_)))
                               (if _g236057_
                                   _g236057_
                                   (fx+ _g236055_ _g236056_)))))
                          (_%loop235951%_
                           (let ((_%next-probe235974%_
                                  (fx+ _%start235947%_
                                       _%i235956%_
                                       (let ((_g236058_ _%i235956%_)
                                             (_g236059_ _%i235956%_))
                                         (let ((_g236060_
                                                (##fx*? _g236058_ _g236059_)))
                                           (if _g236060_
                                               _g236060_
                                               (fx* _g236058_ _g236059_)))))))
                             (fxmodulo _%next-probe235974%_ _%size235941%_))
                           (let ((_g236061_ _%i235956%_) (_g236062_ '1))
                             (let ((_g236063_ (##fx+? _g236061_ _g236062_)))
                               (if _g236063_
                                   _g236063_
                                   (fx+ _g236061_ _g236062_))))
                           _%deleted235958%_))))))))))
  (define gx#make-local-view__%
    (lambda (_%id235752%_
             _%parent-table235753%_
             _%super235754%_
             _%origin235755%_)
      (if (##structure-direct-instance-of?
           _%parent-table235753%_
           'gx#local-table-view::t)
          (##structure
           gx#local-table-view::t
           (##unchecked-structure-ref _%parent-table235753%_ '1 '#f '#f)
           _%id235752%_
           (##unchecked-structure-ref _%parent-table235753%_ '3 '#f '#f))
          (let ((_%index235763%_
                 (let ((_%$e235757%_
                        (if _%origin235755%_
                            (##unchecked-structure-ref
                             _%origin235755%_
                             '1
                             '#f
                             '#f)
                            '#f)))
                   (if _%$e235757%_
                       _%$e235757%_
                       (let ((_%$e235760%_ (gx#current-local-index)))
                         (if _%$e235760%_
                             _%$e235760%_
                             (gx#make-local-index)))))))
            (##structure
             gx#local-table-view::t
             _%index235763%_
             _%id235752%_
             _%super235754%_)))))
  (define gx#make-local-view__0
    (lambda (_%id235768%_ _%parent-table235769%_ _%super235770%_)
      (let ((_%origin235772%_ '#f))
        (gx#make-local-view__%
         _%id235768%_
         _%parent-table235769%_
         _%super235770%_
         _%origin235772%_))))
  (define gx#make-local-view
    (lambda (_g236065_
             _g236066_
             _g236067_
             #!optional
             (_g236068_ '#!missing-argument))
      (cond ((##eq? _g236068_ '#!missing-argument)
             (gx#make-local-view__0 _g236065_ _g236066_ _g236067_))
            (else
             (gx#make-local-view__%
              _g236065_
              _g236066_
              _g236067_
              _g236068_)))))
  (define gx#local-table-ref
    (lambda (_%view235747%_ _%key235748%_ _%default235749%_)
      (gx#probe-local-binding
       (##unchecked-structure-ref _%view235747%_ '1 '#f '#f)
       (##unchecked-structure-ref _%view235747%_ '2 '#f '#f)
       _%key235748%_
       _%default235749%_)))
  (define gx#local-table-set!
    (lambda (_%view235741%_ _%key235742%_ _%value235743%_)
      (let ((_%index235745%_
             (##unchecked-structure-ref _%view235741%_ '1 '#f '#f)))
        (if (gx#local-name-present? _%index235745%_ _%key235742%_)
            '#!void
            (##fast-call raw-table-set! _%index235745%_ _%key235742%_ '#t))
        (##fast-call
         raw-table-set!
         _%index235745%_
         (cons (##unchecked-structure-ref _%view235741%_ '2 '#f '#f)
               _%key235742%_)
         _%value235743%_))))
  (define gx#local-table-for-each
    (lambda (_%view235733%_ _%visit235734%_)
      (let ((_%id235736%_
             (##unchecked-structure-ref _%view235733%_ '2 '#f '#f)))
        (##fast-call
         raw-table-for-each
         (##unchecked-structure-ref _%view235733%_ '1 '#f '#f)
         (lambda (_%key235738%_ _%value235739%_)
           (if (and (pair? _%key235738%_)
                    (eq? (##car _%key235738%_) _%id235736%_))
               (_%visit235734%_ (##cdr _%key235738%_) _%value235739%_)
               '#!void))))))
  (define gx#context-table->list
    (lambda (_%table235724%_)
      (let ((_%entries235726%_ '()))
        (letrec ((_%collect235728%_
                  (lambda (_%key235730%_ _%value235731%_)
                    (set! _%entries235726%_
                          (cons (cons _%key235730%_ _%value235731%_)
                                _%entries235726%_)))))
          (if (##structure-direct-instance-of?
               _%table235724%_
               'gx#local-table-view::t)
              (gx#local-table-for-each _%table235724%_ _%collect235728%_)
              (##fast-call
               raw-table-for-each
               _%table235724%_
               _%collect235728%_))
          _%entries235726%_)))))
