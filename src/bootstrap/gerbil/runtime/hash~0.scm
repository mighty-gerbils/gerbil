(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define UnboundKeyError::t
    (let ((__tmp226632 (list Error::t)))
      (##fast-call
       make-class-type
       'UnboundKeyError::t
       'UnboundKeyError
       __tmp226632
       '()
       '()
       ':init!)))
  (define UnboundKeyError?
    (let () (##fast-call __make-class-predicate UnboundKeyError::t)))
  (define make-UnboundKeyError
    (lambda _%$args225627%_
      (##apply make-instance UnboundKeyError::t _%$args225627%_)))
  (define UnboundKeyError-continuation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       UnboundKeyError::t
       'continuation)))
  (define UnboundKeyError-message
    (let ()
      (##fast-call __make-class-slot-accessor UnboundKeyError::t 'message)))
  (define UnboundKeyError-irritants
    (let ()
      (##fast-call __make-class-slot-accessor UnboundKeyError::t 'irritants)))
  (define UnboundKeyError-where
    (let ()
      (##fast-call __make-class-slot-accessor UnboundKeyError::t 'where)))
  (define UnboundKeyError-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       UnboundKeyError::t
       'continuation)))
  (define UnboundKeyError-message-set!
    (let ()
      (##fast-call __make-class-slot-mutator UnboundKeyError::t 'message)))
  (define UnboundKeyError-irritants-set!
    (let ()
      (##fast-call __make-class-slot-mutator UnboundKeyError::t 'irritants)))
  (define UnboundKeyError-where-set!
    (let () (##fast-call __make-class-slot-mutator UnboundKeyError::t 'where)))
  (define &UnboundKeyError-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       UnboundKeyError::t
       'continuation)))
  (define &UnboundKeyError-message
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       UnboundKeyError::t
       'message)))
  (define &UnboundKeyError-irritants
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       UnboundKeyError::t
       'irritants)))
  (define &UnboundKeyError-where
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       UnboundKeyError::t
       'where)))
  (define &UnboundKeyError-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       UnboundKeyError::t
       'continuation)))
  (define &UnboundKeyError-message-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       UnboundKeyError::t
       'message)))
  (define &UnboundKeyError-irritants-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       UnboundKeyError::t
       'irritants)))
  (define &UnboundKeyError-where-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       UnboundKeyError::t
       'where)))
  (define UnboundKeyError:::init! Error:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     UnboundKeyError::t
     ':init!
     UnboundKeyError:::init!
     '#f))
  (define raise-unbound-key-error
    (lambda (_%where225501%_ _%message225502%_ . _%irritants225503%_)
      (let ((__tmp226633
             (let ((__obj226472
                    (##structure UnboundKeyError::t '#f '#f '#f '#f)))
               (let ()
                 (declare (not safe))
                 (UnboundKeyError:::init!
                  __obj226472
                  _%message225502%_
                  'where:
                  _%where225501%_
                  'irritants:
                  _%irritants225503%_))
               __obj226472)))
        (##fast-call raise __tmp226633))))
  (define unbound-key-error? UnboundKeyError?)
  (define Table::template::t
    (let ((__tmp226634 (cons interface-instance::t '())))
      (##fast-call
       make-class-type
       'Table::template::t
       'Table::template
       __tmp226634
       '(clear! copy delete! for-each length new ref set! update!)
       '((abstract: . #t) (struct: . #t))
       '#f)))
  (define Table::template::interface
    (let ((__obj226490 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj226490
         Table::template::t
         '((Table::template::clear!)
           (Table::template::copy)
           (Table::template::delete!)
           (Table::template::for-each)
           (Table::template::length)
           (Table::template::new)
           (Table::template::ref)
           (Table::template::set!)
           (Table::template::update!))))
      __obj226490))
  (let ()
    (##fast-call
     class-type-properties-put!
     Table::template::t
     'interface-descriptor:
     Table::template::interface))
  (define make-Table::template
    (lambda (_%obj225493%_)
      (let ((_g226491_ _%obj225493%_))
        (if (##structure-direct-instance-of? _g226491_ 'Table::template::t)
            _g226491_
            (let ()
              (##fast-call
               cast-adapt
               Table::template::interface
               _g226491_))))))
  (define try-Table::template
    (lambda (_%obj225485%_)
      (let ()
        (##fast-call try-cast Table::template::interface _%obj225485%_))))
  (define Table::template?
    (lambda (_%obj225483%_)
      (let ((__tmp226635 (##type-id Table::template::t)))
        (declare (not safe))
        (##structure-instance-of? _%obj225483%_ __tmp226635))))
  (define is-Table::template?
    (lambda (_%obj225480%_)
      (if (let ()
            (##fast-call satisfies? Table::template::interface _%obj225480%_))
          '#t
          '#f)))
  (define __Table::template-clear!
    (lambda (_%$%self209490225454%_)
      (let ((_%$%self209490225462%_ _%$%self209490225454%_))
        (declare (not safe))
        (let ((_%$%object225472225477%_
               (##unchecked-structure-ref
                _%$%self209490225462%_
                '1
                '#f
                'clear!))
              (_%$%method225473225478%_
               (##unchecked-structure-ref
                _%$%self209490225462%_
                '2
                '#f
                'clear!)))
          (_%$%method225473225478%_ _%$%object225472225477%_)))))
  (define ::Table::template-clear!
    (lambda (_%$%self209491225428%_)
      (let ((_%$%self209491225436%_
             (let ((_g226493_ _%$%self209491225428%_))
               (if (##structure-direct-instance-of?
                    _g226493_
                    'Table::template::t)
                   _g226493_
                   (let ()
                     (##fast-call
                      cast-adapt
                      Table::template::interface
                      _g226493_))))))
        (declare (not safe))
        (let ((_%$%object225446225451%_
               (##unchecked-structure-ref
                _%$%self209491225436%_
                '1
                '#f
                'clear!))
              (_%$%method225447225452%_
               (##unchecked-structure-ref
                _%$%self209491225436%_
                '2
                '#f
                'clear!)))
          (_%$%method225447225452%_ _%$%object225446225451%_)))))
  (define __Table::template-copy
    (lambda (_%$%self209495225402%_)
      (let ((_%$%self209495225410%_ _%$%self209495225402%_))
        (declare (not safe))
        (let ((_%$%object225420225425%_
               (##unchecked-structure-ref _%$%self209495225410%_ '1 '#f 'copy))
              (_%$%method225421225426%_
               (##unchecked-structure-ref
                _%$%self209495225410%_
                '3
                '#f
                'copy)))
          (_%$%method225421225426%_ _%$%object225420225425%_)))))
  (define ::Table::template-copy
    (lambda (_%$%self209496225376%_)
      (let ((_%$%self209496225384%_
             (let ((_g226494_ _%$%self209496225376%_))
               (if (##structure-direct-instance-of?
                    _g226494_
                    'Table::template::t)
                   _g226494_
                   (let ()
                     (##fast-call
                      cast-adapt
                      Table::template::interface
                      _g226494_))))))
        (declare (not safe))
        (let ((_%$%object225394225399%_
               (##unchecked-structure-ref _%$%self209496225384%_ '1 '#f 'copy))
              (_%$%method225395225400%_
               (##unchecked-structure-ref
                _%$%self209496225384%_
                '3
                '#f
                'copy)))
          (_%$%method225395225400%_ _%$%object225394225399%_)))))
  (define __Table::template-delete!
    (lambda (_%$%self209500225346%_ _%key225347%_)
      (let* ((_%$%self209500225355%_ _%$%self209500225346%_)
             (_%key225359%_ _%key225347%_))
        (declare (not safe))
        (let ((_%$%object225368225373%_
               (##unchecked-structure-ref
                _%$%self209500225355%_
                '1
                '#f
                'delete!))
              (_%$%method225369225374%_
               (##unchecked-structure-ref
                _%$%self209500225355%_
                '4
                '#f
                'delete!)))
          (_%$%method225369225374%_ _%$%object225368225373%_ _%key225359%_)))))
  (define ::Table::template-delete!
    (lambda (_%$%self209501225316%_ _%key225317%_)
      (let* ((_%$%self209501225325%_
              (let ((_g226495_ _%$%self209501225316%_))
                (if (##structure-direct-instance-of?
                     _g226495_
                     'Table::template::t)
                    _g226495_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g226495_)))))
             (_%key225329%_ _%key225317%_))
        (declare (not safe))
        (let ((_%$%object225338225343%_
               (##unchecked-structure-ref
                _%$%self209501225325%_
                '1
                '#f
                'delete!))
              (_%$%method225339225344%_
               (##unchecked-structure-ref
                _%$%self209501225325%_
                '4
                '#f
                'delete!)))
          (_%$%method225339225344%_ _%$%object225338225343%_ _%key225329%_)))))
  (define __Table::template-for-each
    (lambda (_%$%self209505225286%_ _%proc225287%_)
      (let* ((_%$%self209505225295%_ _%$%self209505225286%_)
             (_%proc225299%_ _%proc225287%_))
        (declare (not safe))
        (let ((_%$%object225308225313%_
               (##unchecked-structure-ref
                _%$%self209505225295%_
                '1
                '#f
                'for-each))
              (_%$%method225309225314%_
               (##unchecked-structure-ref
                _%$%self209505225295%_
                '5
                '#f
                'for-each)))
          (_%$%method225309225314%_
           _%$%object225308225313%_
           _%proc225299%_)))))
  (define ::Table::template-for-each
    (lambda (_%$%self209506225253%_ _%proc225254%_)
      (let* ((_%$%self209506225262%_
              (let ((_g226496_ _%$%self209506225253%_))
                (if (##structure-direct-instance-of?
                     _g226496_
                     'Table::template::t)
                    _g226496_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g226496_)))))
             (_%proc225269%_
              (let ((_%val225266%_ _%proc225254%_))
                (if (procedure? _%val225266%_)
                    _%val225266%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(procedure? val)
                         _%val225266%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%$%object225278225283%_
               (##unchecked-structure-ref
                _%$%self209506225262%_
                '1
                '#f
                'for-each))
              (_%$%method225279225284%_
               (##unchecked-structure-ref
                _%$%self209506225262%_
                '5
                '#f
                'for-each)))
          (_%$%method225279225284%_
           _%$%object225278225283%_
           _%proc225269%_)))))
  (define __Table::template-length
    (lambda (_%$%self209510225227%_)
      (let ((_%$%self209510225235%_ _%$%self209510225227%_))
        (declare (not safe))
        (let ((_%$%object225245225250%_
               (##unchecked-structure-ref
                _%$%self209510225235%_
                '1
                '#f
                'length))
              (_%$%method225246225251%_
               (##unchecked-structure-ref
                _%$%self209510225235%_
                '6
                '#f
                'length)))
          (_%$%method225246225251%_ _%$%object225245225250%_)))))
  (define ::Table::template-length
    (lambda (_%$%self209511225201%_)
      (let ((_%$%self209511225209%_
             (let ((_g226497_ _%$%self209511225201%_))
               (if (##structure-direct-instance-of?
                    _g226497_
                    'Table::template::t)
                   _g226497_
                   (let ()
                     (##fast-call
                      cast-adapt
                      Table::template::interface
                      _g226497_))))))
        (declare (not safe))
        (let ((_%$%object225219225224%_
               (##unchecked-structure-ref
                _%$%self209511225209%_
                '1
                '#f
                'length))
              (_%$%method225220225225%_
               (##unchecked-structure-ref
                _%$%self209511225209%_
                '6
                '#f
                'length)))
          (_%$%method225220225225%_ _%$%object225219225224%_)))))
  (define __Table::template-new__%
    (lambda (_%$%self209515225161%_ _%size-hint225162%_)
      (let* ((_%$%self209515225170%_ _%$%self209515225161%_)
             (_%size-hint225174%_ _%size-hint225162%_))
        (declare (not safe))
        (let ((_%$%object225183225188%_
               (##unchecked-structure-ref _%$%self209515225170%_ '1 '#f 'new))
              (_%$%method225184225189%_
               (##unchecked-structure-ref _%$%self209515225170%_ '7 '#f 'new)))
          (_%$%method225184225189%_
           _%$%object225183225188%_
           _%size-hint225174%_)))))
  (define __Table::template-new__0
    (lambda (_%$%self209515225194%_)
      (let ((_%size-hint225196%_ '#f))
        (__Table::template-new__%
         _%$%self209515225194%_
         _%size-hint225196%_))))
  (define __Table::template-new
    (lambda (_g226636_ #!optional (_g226637_ '#!missing-argument))
      (cond ((##eq? _g226637_ '#!missing-argument)
             (__Table::template-new__0 _g226636_))
            (else (__Table::template-new__% _g226636_ _g226637_)))))
  (define ::Table::template-new__%
    (lambda (_%$%self209516225111%_ _%size-hint225112%_)
      (let* ((_%$%self209516225121%_
              (let ((_g226498_ _%$%self209516225111%_))
                (if (##structure-direct-instance-of?
                     _g226498_
                     'Table::template::t)
                    _g226498_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g226498_)))))
             (_%size-hint225133%_
              (let ((_%val225125%_ _%size-hint225112%_))
                (if (or (not _%val225125%_) (fixnum? _%val225125%_))
                    _%val225125%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         _%val225125%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%$%object225142225147%_
               (##unchecked-structure-ref _%$%self209516225121%_ '1 '#f 'new))
              (_%$%method225143225148%_
               (##unchecked-structure-ref _%$%self209516225121%_ '7 '#f 'new)))
          (_%$%method225143225148%_
           _%$%object225142225147%_
           _%size-hint225133%_)))))
  (define ::Table::template-new__0
    (lambda (_%$%self209516225153%_)
      (let ((_%size-hint225155%_ '#f))
        (::Table::template-new__%
         _%$%self209516225153%_
         _%size-hint225155%_))))
  (define ::Table::template-new
    (lambda (_g226638_ #!optional (_g226639_ '#!missing-argument))
      (cond ((##eq? _g226639_ '#!missing-argument)
             (::Table::template-new__0 _g226638_))
            (else (::Table::template-new__% _g226638_ _g226639_)))))
  (define __Table::template-ref
    (lambda (_%$%self209520225076%_ _%key225077%_ _%default225078%_)
      (let* ((_%$%self209520225086%_ _%$%self209520225076%_)
             (_%key225090%_ _%key225077%_)
             (_%default225093%_ _%default225078%_))
        (declare (not safe))
        (let ((_%$%object225102225107%_
               (##unchecked-structure-ref _%$%self209520225086%_ '1 '#f 'ref))
              (_%$%method225103225108%_
               (##unchecked-structure-ref _%$%self209520225086%_ '8 '#f 'ref)))
          (_%$%method225103225108%_
           _%$%object225102225107%_
           _%key225090%_
           _%default225093%_)))))
  (define ::Table::template-ref
    (lambda (_%$%self209521225042%_ _%key225043%_ _%default225044%_)
      (let* ((_%$%self209521225052%_
              (let ((_g226499_ _%$%self209521225042%_))
                (if (##structure-direct-instance-of?
                     _g226499_
                     'Table::template::t)
                    _g226499_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g226499_)))))
             (_%key225056%_ _%key225043%_)
             (_%default225059%_ _%default225044%_))
        (declare (not safe))
        (let ((_%$%object225068225073%_
               (##unchecked-structure-ref _%$%self209521225052%_ '1 '#f 'ref))
              (_%$%method225069225074%_
               (##unchecked-structure-ref _%$%self209521225052%_ '8 '#f 'ref)))
          (_%$%method225069225074%_
           _%$%object225068225073%_
           _%key225056%_
           _%default225059%_)))))
  (define __Table::template-set!
    (lambda (_%$%self209525225008%_ _%key225009%_ _%value225010%_)
      (let* ((_%$%self209525225018%_ _%$%self209525225008%_)
             (_%key225022%_ _%key225009%_)
             (_%value225025%_ _%value225010%_))
        (declare (not safe))
        (let ((_%$%object225034225039%_
               (##unchecked-structure-ref _%$%self209525225018%_ '1 '#f 'set!))
              (_%$%method225035225040%_
               (##unchecked-structure-ref
                _%$%self209525225018%_
                '9
                '#f
                'set!)))
          (_%$%method225035225040%_
           _%$%object225034225039%_
           _%key225022%_
           _%value225025%_)))))
  (define ::Table::template-set!
    (lambda (_%$%self209526224973%_ _%key224974%_ _%value224975%_)
      (let* ((_%$%self209526224984%_
              (let ((_g226500_ _%$%self209526224973%_))
                (if (##structure-direct-instance-of?
                     _g226500_
                     'Table::template::t)
                    _g226500_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g226500_)))))
             (_%key224988%_ _%key224974%_)
             (_%value224991%_ _%value224975%_))
        (declare (not safe))
        (let ((_%$%object225000225005%_
               (##unchecked-structure-ref _%$%self209526224984%_ '1 '#f 'set!))
              (_%$%method225001225006%_
               (##unchecked-structure-ref
                _%$%self209526224984%_
                '9
                '#f
                'set!)))
          (_%$%method225001225006%_
           _%$%object225000225005%_
           _%key224988%_
           _%value224991%_)))))
  (define __Table::template-update!
    (lambda (_%$%self209530224935%_
             _%key224936%_
             _%proc224937%_
             _%default224938%_)
      (let* ((_%$%self209530224946%_ _%$%self209530224935%_)
             (_%key224950%_ _%key224936%_)
             (_%proc224953%_ _%proc224937%_)
             (_%default224956%_ _%default224938%_))
        (declare (not safe))
        (let ((_%$%object224965224970%_
               (##unchecked-structure-ref
                _%$%self209530224946%_
                '1
                '#f
                'update!))
              (_%$%method224966224971%_
               (##unchecked-structure-ref
                _%$%self209530224946%_
                '10
                '#f
                'update!)))
          (_%$%method224966224971%_
           _%$%object224965224970%_
           _%key224950%_
           _%proc224953%_
           _%default224956%_)))))
  (define ::Table::template-update!
    (lambda (_%$%self209531224891%_
             _%key224892%_
             _%proc224894%_
             _%default224896%_)
      (let* ((_%$%self209531224905%_
              (let ((_g226501_ _%$%self209531224891%_))
                (if (##structure-direct-instance-of?
                     _g226501_
                     'Table::template::t)
                    _g226501_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g226501_)))))
             (_%key224909%_ _%key224892%_)
             (_%proc224915%_
              (let ((_%val224912%_ _%proc224894%_))
                (if (procedure? _%val224912%_)
                    _%val224912%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(procedure? val)
                         _%val224912%_))
                      '#!void))))
             (_%default224918%_ _%default224896%_))
        (declare (not safe))
        (let ((_%$%object224927224932%_
               (##unchecked-structure-ref
                _%$%self209531224905%_
                '1
                '#f
                'update!))
              (_%$%method224928224933%_
               (##unchecked-structure-ref
                _%$%self209531224905%_
                '10
                '#f
                'update!)))
          (_%$%method224928224933%_
           _%$%object224927224932%_
           _%key224909%_
           _%proc224915%_
           _%default224918%_)))))
  (define Table::instance? Table::template?)
  (define HashTable::t
    (let ((__tmp226640 (cons Table::template::t '())))
      (##fast-call
       make-class-type
       'HashTable::t
       'HashTable
       __tmp226640
       '()
       '((final: . #t) (struct: . #t))
       '#f)))
  (define HashTable::interface
    (let ((__obj226508 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj226508
         HashTable::t
         '((HashTable::clear! Table::template::clear!)
           (HashTable::copy Table::template::copy)
           (HashTable::delete! Table::template::delete!)
           (HashTable::for-each Table::template::for-each)
           (HashTable::length Table::template::length)
           (HashTable::new Table::template::new)
           (HashTable::ref Table::template::ref)
           (HashTable::set! Table::template::set!)
           (HashTable::update! Table::template::update!))))
      __obj226508))
  (let ()
    (##fast-call
     class-type-properties-put!
     HashTable::t
     'interface-descriptor:
     HashTable::interface))
  (define make-HashTable
    (lambda (_%obj224883%_)
      (let ((_g226509_ _%obj224883%_))
        (if (##structure-direct-instance-of? _g226509_ 'HashTable::t)
            _g226509_
            (let ()
              (##fast-call cast-adapt HashTable::interface _g226509_))))))
  (define try-HashTable
    (lambda (_%obj224875%_)
      (let () (##fast-call try-cast HashTable::interface _%obj224875%_))))
  (define HashTable?
    (lambda (_%obj224873%_)
      (let ((__tmp226641 (##type-id HashTable::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj224873%_ __tmp226641))))
  (define is-HashTable?
    (lambda (_%obj224870%_)
      (if (let () (##fast-call satisfies? HashTable::interface _%obj224870%_))
          '#t
          '#f)))
  (define __HashTable-clear!
    (lambda (_%$%self209647224844%_)
      (let ((_%$%self209647224852%_ _%$%self209647224844%_))
        (declare (not safe))
        (let ((_%$%object224862224867%_
               (##unchecked-structure-ref
                _%$%self209647224852%_
                '1
                '#f
                'clear!))
              (_%$%method224863224868%_
               (##unchecked-structure-ref
                _%$%self209647224852%_
                '2
                '#f
                'clear!)))
          (_%$%method224863224868%_ _%$%object224862224867%_)))))
  (define ::HashTable-clear!
    (lambda (_%$%self209648224818%_)
      (let ((_%$%self209648224826%_
             (let ((_g226511_ _%$%self209648224818%_))
               (if (##structure-direct-instance-of? _g226511_ 'HashTable::t)
                   _g226511_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226511_))))))
        (declare (not safe))
        (let ((_%$%object224836224841%_
               (##unchecked-structure-ref
                _%$%self209648224826%_
                '1
                '#f
                'clear!))
              (_%$%method224837224842%_
               (##unchecked-structure-ref
                _%$%self209648224826%_
                '2
                '#f
                'clear!)))
          (_%$%method224837224842%_ _%$%object224836224841%_)))))
  (define __HashTable-copy
    (lambda (_%$%self209652224792%_)
      (let ((_%$%self209652224800%_ _%$%self209652224792%_))
        (declare (not safe))
        (let ((_%$%object224810224815%_
               (##unchecked-structure-ref _%$%self209652224800%_ '1 '#f 'copy))
              (_%$%method224811224816%_
               (##unchecked-structure-ref
                _%$%self209652224800%_
                '3
                '#f
                'copy)))
          (_%$%method224811224816%_ _%$%object224810224815%_)))))
  (define ::HashTable-copy
    (lambda (_%$%self209653224766%_)
      (let ((_%$%self209653224774%_
             (let ((_g226512_ _%$%self209653224766%_))
               (if (##structure-direct-instance-of? _g226512_ 'HashTable::t)
                   _g226512_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226512_))))))
        (declare (not safe))
        (let ((_%$%object224784224789%_
               (##unchecked-structure-ref _%$%self209653224774%_ '1 '#f 'copy))
              (_%$%method224785224790%_
               (##unchecked-structure-ref
                _%$%self209653224774%_
                '3
                '#f
                'copy)))
          (_%$%method224785224790%_ _%$%object224784224789%_)))))
  (define __HashTable-delete!
    (lambda (_%$%self209657224736%_ _%key224737%_)
      (let* ((_%$%self209657224745%_ _%$%self209657224736%_)
             (_%key224749%_ _%key224737%_))
        (declare (not safe))
        (let ((_%$%object224758224763%_
               (##unchecked-structure-ref
                _%$%self209657224745%_
                '1
                '#f
                'delete!))
              (_%$%method224759224764%_
               (##unchecked-structure-ref
                _%$%self209657224745%_
                '4
                '#f
                'delete!)))
          (_%$%method224759224764%_ _%$%object224758224763%_ _%key224749%_)))))
  (define ::HashTable-delete!
    (lambda (_%$%self209658224706%_ _%key224707%_)
      (let* ((_%$%self209658224715%_
              (let ((_g226513_ _%$%self209658224706%_))
                (if (##structure-direct-instance-of? _g226513_ 'HashTable::t)
                    _g226513_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g226513_)))))
             (_%key224719%_ _%key224707%_))
        (declare (not safe))
        (let ((_%$%object224728224733%_
               (##unchecked-structure-ref
                _%$%self209658224715%_
                '1
                '#f
                'delete!))
              (_%$%method224729224734%_
               (##unchecked-structure-ref
                _%$%self209658224715%_
                '4
                '#f
                'delete!)))
          (_%$%method224729224734%_ _%$%object224728224733%_ _%key224719%_)))))
  (define __HashTable-for-each
    (lambda (_%$%self209662224676%_ _%proc224677%_)
      (let* ((_%$%self209662224685%_ _%$%self209662224676%_)
             (_%proc224689%_ _%proc224677%_))
        (declare (not safe))
        (let ((_%$%object224698224703%_
               (##unchecked-structure-ref
                _%$%self209662224685%_
                '1
                '#f
                'for-each))
              (_%$%method224699224704%_
               (##unchecked-structure-ref
                _%$%self209662224685%_
                '5
                '#f
                'for-each)))
          (_%$%method224699224704%_
           _%$%object224698224703%_
           _%proc224689%_)))))
  (define ::HashTable-for-each
    (lambda (_%$%self209663224643%_ _%proc224644%_)
      (let* ((_%$%self209663224652%_
              (let ((_g226514_ _%$%self209663224643%_))
                (if (##structure-direct-instance-of? _g226514_ 'HashTable::t)
                    _g226514_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g226514_)))))
             (_%proc224659%_
              (let ((_%val224656%_ _%proc224644%_))
                (if (procedure? _%val224656%_)
                    _%val224656%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(procedure? val)
                         _%val224656%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%$%object224668224673%_
               (##unchecked-structure-ref
                _%$%self209663224652%_
                '1
                '#f
                'for-each))
              (_%$%method224669224674%_
               (##unchecked-structure-ref
                _%$%self209663224652%_
                '5
                '#f
                'for-each)))
          (_%$%method224669224674%_
           _%$%object224668224673%_
           _%proc224659%_)))))
  (define __HashTable-length
    (lambda (_%$%self209667224617%_)
      (let ((_%$%self209667224625%_ _%$%self209667224617%_))
        (declare (not safe))
        (let ((_%$%object224635224640%_
               (##unchecked-structure-ref
                _%$%self209667224625%_
                '1
                '#f
                'length))
              (_%$%method224636224641%_
               (##unchecked-structure-ref
                _%$%self209667224625%_
                '6
                '#f
                'length)))
          (_%$%method224636224641%_ _%$%object224635224640%_)))))
  (define ::HashTable-length
    (lambda (_%$%self209668224591%_)
      (let ((_%$%self209668224599%_
             (let ((_g226515_ _%$%self209668224591%_))
               (if (##structure-direct-instance-of? _g226515_ 'HashTable::t)
                   _g226515_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226515_))))))
        (declare (not safe))
        (let ((_%$%object224609224614%_
               (##unchecked-structure-ref
                _%$%self209668224599%_
                '1
                '#f
                'length))
              (_%$%method224610224615%_
               (##unchecked-structure-ref
                _%$%self209668224599%_
                '6
                '#f
                'length)))
          (_%$%method224610224615%_ _%$%object224609224614%_)))))
  (define __HashTable-new__%
    (lambda (_%$%self209672224551%_ _%size-hint224552%_)
      (let* ((_%$%self209672224560%_ _%$%self209672224551%_)
             (_%size-hint224564%_ _%size-hint224552%_))
        (declare (not safe))
        (let ((_%$%object224573224578%_
               (##unchecked-structure-ref _%$%self209672224560%_ '1 '#f 'new))
              (_%$%method224574224579%_
               (##unchecked-structure-ref _%$%self209672224560%_ '7 '#f 'new)))
          (_%$%method224574224579%_
           _%$%object224573224578%_
           _%size-hint224564%_)))))
  (define __HashTable-new__0
    (lambda (_%$%self209672224584%_)
      (let ((_%size-hint224586%_ '#f))
        (__HashTable-new__% _%$%self209672224584%_ _%size-hint224586%_))))
  (define __HashTable-new
    (lambda (_g226642_ #!optional (_g226643_ '#!missing-argument))
      (cond ((##eq? _g226643_ '#!missing-argument)
             (__HashTable-new__0 _g226642_))
            (else (__HashTable-new__% _g226642_ _g226643_)))))
  (define ::HashTable-new__%
    (lambda (_%$%self209673224501%_ _%size-hint224502%_)
      (let* ((_%$%self209673224511%_
              (let ((_g226516_ _%$%self209673224501%_))
                (if (##structure-direct-instance-of? _g226516_ 'HashTable::t)
                    _g226516_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g226516_)))))
             (_%size-hint224523%_
              (let ((_%val224515%_ _%size-hint224502%_))
                (if (or (not _%val224515%_) (fixnum? _%val224515%_))
                    _%val224515%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         _%val224515%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%$%object224532224537%_
               (##unchecked-structure-ref _%$%self209673224511%_ '1 '#f 'new))
              (_%$%method224533224538%_
               (##unchecked-structure-ref _%$%self209673224511%_ '7 '#f 'new)))
          (_%$%method224533224538%_
           _%$%object224532224537%_
           _%size-hint224523%_)))))
  (define ::HashTable-new__0
    (lambda (_%$%self209673224543%_)
      (let ((_%size-hint224545%_ '#f))
        (::HashTable-new__% _%$%self209673224543%_ _%size-hint224545%_))))
  (define ::HashTable-new
    (lambda (_g226644_ #!optional (_g226645_ '#!missing-argument))
      (cond ((##eq? _g226645_ '#!missing-argument)
             (::HashTable-new__0 _g226644_))
            (else (::HashTable-new__% _g226644_ _g226645_)))))
  (define __HashTable-ref
    (lambda (_%$%self209677224466%_ _%key224467%_ _%default224468%_)
      (let* ((_%$%self209677224476%_ _%$%self209677224466%_)
             (_%key224480%_ _%key224467%_)
             (_%default224483%_ _%default224468%_))
        (declare (not safe))
        (let ((_%$%object224492224497%_
               (##unchecked-structure-ref _%$%self209677224476%_ '1 '#f 'ref))
              (_%$%method224493224498%_
               (##unchecked-structure-ref _%$%self209677224476%_ '8 '#f 'ref)))
          (_%$%method224493224498%_
           _%$%object224492224497%_
           _%key224480%_
           _%default224483%_)))))
  (define ::HashTable-ref
    (lambda (_%$%self209678224432%_ _%key224433%_ _%default224434%_)
      (let* ((_%$%self209678224442%_
              (let ((_g226517_ _%$%self209678224432%_))
                (if (##structure-direct-instance-of? _g226517_ 'HashTable::t)
                    _g226517_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g226517_)))))
             (_%key224446%_ _%key224433%_)
             (_%default224449%_ _%default224434%_))
        (declare (not safe))
        (let ((_%$%object224458224463%_
               (##unchecked-structure-ref _%$%self209678224442%_ '1 '#f 'ref))
              (_%$%method224459224464%_
               (##unchecked-structure-ref _%$%self209678224442%_ '8 '#f 'ref)))
          (_%$%method224459224464%_
           _%$%object224458224463%_
           _%key224446%_
           _%default224449%_)))))
  (define __HashTable-set!
    (lambda (_%$%self209682224398%_ _%key224399%_ _%value224400%_)
      (let* ((_%$%self209682224408%_ _%$%self209682224398%_)
             (_%key224412%_ _%key224399%_)
             (_%value224415%_ _%value224400%_))
        (declare (not safe))
        (let ((_%$%object224424224429%_
               (##unchecked-structure-ref _%$%self209682224408%_ '1 '#f 'set!))
              (_%$%method224425224430%_
               (##unchecked-structure-ref
                _%$%self209682224408%_
                '9
                '#f
                'set!)))
          (_%$%method224425224430%_
           _%$%object224424224429%_
           _%key224412%_
           _%value224415%_)))))
  (define ::HashTable-set!
    (lambda (_%$%self209683224363%_ _%key224364%_ _%value224365%_)
      (let* ((_%$%self209683224374%_
              (let ((_g226518_ _%$%self209683224363%_))
                (if (##structure-direct-instance-of? _g226518_ 'HashTable::t)
                    _g226518_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g226518_)))))
             (_%key224378%_ _%key224364%_)
             (_%value224381%_ _%value224365%_))
        (declare (not safe))
        (let ((_%$%object224390224395%_
               (##unchecked-structure-ref _%$%self209683224374%_ '1 '#f 'set!))
              (_%$%method224391224396%_
               (##unchecked-structure-ref
                _%$%self209683224374%_
                '9
                '#f
                'set!)))
          (_%$%method224391224396%_
           _%$%object224390224395%_
           _%key224378%_
           _%value224381%_)))))
  (define __HashTable-update!
    (lambda (_%$%self209687224325%_
             _%key224326%_
             _%proc224327%_
             _%default224328%_)
      (let* ((_%$%self209687224336%_ _%$%self209687224325%_)
             (_%key224340%_ _%key224326%_)
             (_%proc224343%_ _%proc224327%_)
             (_%default224346%_ _%default224328%_))
        (declare (not safe))
        (let ((_%$%object224355224360%_
               (##unchecked-structure-ref
                _%$%self209687224336%_
                '1
                '#f
                'update!))
              (_%$%method224356224361%_
               (##unchecked-structure-ref
                _%$%self209687224336%_
                '10
                '#f
                'update!)))
          (_%$%method224356224361%_
           _%$%object224355224360%_
           _%key224340%_
           _%proc224343%_
           _%default224346%_)))))
  (define ::HashTable-update!
    (lambda (_%$%self209688224281%_
             _%key224282%_
             _%proc224284%_
             _%default224286%_)
      (let* ((_%$%self209688224295%_
              (let ((_g226519_ _%$%self209688224281%_))
                (if (##structure-direct-instance-of? _g226519_ 'HashTable::t)
                    _g226519_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g226519_)))))
             (_%key224299%_ _%key224282%_)
             (_%proc224305%_
              (let ((_%val224302%_ _%proc224284%_))
                (if (procedure? _%val224302%_)
                    _%val224302%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(procedure? val)
                         _%val224302%_))
                      '#!void))))
             (_%default224308%_ _%default224286%_))
        (declare (not safe))
        (let ((_%$%object224317224322%_
               (##unchecked-structure-ref
                _%$%self209688224295%_
                '1
                '#f
                'update!))
              (_%$%method224318224323%_
               (##unchecked-structure-ref
                _%$%self209688224295%_
                '10
                '#f
                'update!)))
          (_%$%method224318224323%_
           _%$%object224317224322%_
           _%key224299%_
           _%proc224305%_
           _%default224308%_)))))
  (let* ((_%check224277%_ identity)
         (__tmp226646 (lambda (_%_224279%_) _%check224277%_)))
    (##fast-call
     bind-method!__0
     HashTable::t
     '|[:0:]#Table::check-argument-0|
     __tmp226646))
  (let* ((_%check224271%_ identity)
         (__tmp226647 (lambda (_%_224274%_) _%check224271%_)))
    (##fast-call
     bind-method!__0
     HashTable::t
     '|[:0:]#Table::check-argument-1|
     __tmp226647))
  (define StringTable::t
    (let ((__tmp226648 (cons Table::template::t '())))
      (##fast-call
       make-class-type
       'StringTable::t
       'StringTable
       __tmp226648
       '()
       '((final: . #t) (struct: . #t))
       '#f)))
  (define StringTable::interface
    (let ((__obj226526 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj226526
         StringTable::t
         '((StringTable::clear! Table::template::clear!)
           (StringTable::copy Table::template::copy)
           (StringTable::delete! Table::template::delete!)
           (StringTable::for-each Table::template::for-each)
           (StringTable::length Table::template::length)
           (StringTable::new Table::template::new)
           (StringTable::ref Table::template::ref)
           (StringTable::set! Table::template::set!)
           (StringTable::update! Table::template::update!))))
      __obj226526))
  (let ()
    (##fast-call
     class-type-properties-put!
     StringTable::t
     'interface-descriptor:
     StringTable::interface))
  (define make-StringTable
    (lambda (_%obj224263%_)
      (let ((_g226527_ _%obj224263%_))
        (if (##structure-direct-instance-of? _g226527_ 'StringTable::t)
            _g226527_
            (let ()
              (##fast-call cast-adapt StringTable::interface _g226527_))))))
  (define try-StringTable
    (lambda (_%obj224255%_)
      (let () (##fast-call try-cast StringTable::interface _%obj224255%_))))
  (define StringTable?
    (lambda (_%obj224253%_)
      (let ((__tmp226649 (##type-id StringTable::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj224253%_ __tmp226649))))
  (define is-StringTable?
    (lambda (_%obj224250%_)
      (if (let ()
            (##fast-call satisfies? StringTable::interface _%obj224250%_))
          '#t
          '#f)))
  (define __StringTable-clear!
    (lambda (_%$%self209804224224%_)
      (let ((_%$%self209804224232%_ _%$%self209804224224%_))
        (declare (not safe))
        (let ((_%$%object224242224247%_
               (##unchecked-structure-ref
                _%$%self209804224232%_
                '1
                '#f
                'clear!))
              (_%$%method224243224248%_
               (##unchecked-structure-ref
                _%$%self209804224232%_
                '2
                '#f
                'clear!)))
          (_%$%method224243224248%_ _%$%object224242224247%_)))))
  (define ::StringTable-clear!
    (lambda (_%$%self209805224198%_)
      (let ((_%$%self209805224206%_
             (let ((_g226529_ _%$%self209805224198%_))
               (if (##structure-direct-instance-of? _g226529_ 'StringTable::t)
                   _g226529_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g226529_))))))
        (declare (not safe))
        (let ((_%$%object224216224221%_
               (##unchecked-structure-ref
                _%$%self209805224206%_
                '1
                '#f
                'clear!))
              (_%$%method224217224222%_
               (##unchecked-structure-ref
                _%$%self209805224206%_
                '2
                '#f
                'clear!)))
          (_%$%method224217224222%_ _%$%object224216224221%_)))))
  (define __StringTable-copy
    (lambda (_%$%self209809224172%_)
      (let ((_%$%self209809224180%_ _%$%self209809224172%_))
        (declare (not safe))
        (let ((_%$%object224190224195%_
               (##unchecked-structure-ref _%$%self209809224180%_ '1 '#f 'copy))
              (_%$%method224191224196%_
               (##unchecked-structure-ref
                _%$%self209809224180%_
                '3
                '#f
                'copy)))
          (_%$%method224191224196%_ _%$%object224190224195%_)))))
  (define ::StringTable-copy
    (lambda (_%$%self209810224146%_)
      (let ((_%$%self209810224154%_
             (let ((_g226530_ _%$%self209810224146%_))
               (if (##structure-direct-instance-of? _g226530_ 'StringTable::t)
                   _g226530_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g226530_))))))
        (declare (not safe))
        (let ((_%$%object224164224169%_
               (##unchecked-structure-ref _%$%self209810224154%_ '1 '#f 'copy))
              (_%$%method224165224170%_
               (##unchecked-structure-ref
                _%$%self209810224154%_
                '3
                '#f
                'copy)))
          (_%$%method224165224170%_ _%$%object224164224169%_)))))
  (define __StringTable-delete!
    (lambda (_%$%self209814224116%_ _%key224117%_)
      (let* ((_%$%self209814224125%_ _%$%self209814224116%_)
             (_%key224129%_ _%key224117%_))
        (declare (not safe))
        (let ((_%$%object224138224143%_
               (##unchecked-structure-ref
                _%$%self209814224125%_
                '1
                '#f
                'delete!))
              (_%$%method224139224144%_
               (##unchecked-structure-ref
                _%$%self209814224125%_
                '4
                '#f
                'delete!)))
          (_%$%method224139224144%_ _%$%object224138224143%_ _%key224129%_)))))
  (define ::StringTable-delete!
    (lambda (_%$%self209815224083%_ _%key224084%_)
      (let* ((_%$%self209815224092%_
              (let ((_g226531_ _%$%self209815224083%_))
                (if (##structure-direct-instance-of? _g226531_ 'StringTable::t)
                    _g226531_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g226531_)))))
             (_%key224099%_
              (let ((_%val224096%_ _%key224084%_))
                (if (string? _%val224096%_)
                    _%val224096%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(string? val)
                         _%val224096%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%$%object224108224113%_
               (##unchecked-structure-ref
                _%$%self209815224092%_
                '1
                '#f
                'delete!))
              (_%$%method224109224114%_
               (##unchecked-structure-ref
                _%$%self209815224092%_
                '4
                '#f
                'delete!)))
          (_%$%method224109224114%_ _%$%object224108224113%_ _%key224099%_)))))
  (define __StringTable-for-each
    (lambda (_%$%self209819224053%_ _%proc224054%_)
      (let* ((_%$%self209819224062%_ _%$%self209819224053%_)
             (_%proc224066%_ _%proc224054%_))
        (declare (not safe))
        (let ((_%$%object224075224080%_
               (##unchecked-structure-ref
                _%$%self209819224062%_
                '1
                '#f
                'for-each))
              (_%$%method224076224081%_
               (##unchecked-structure-ref
                _%$%self209819224062%_
                '5
                '#f
                'for-each)))
          (_%$%method224076224081%_
           _%$%object224075224080%_
           _%proc224066%_)))))
  (define ::StringTable-for-each
    (lambda (_%$%self209820224020%_ _%proc224021%_)
      (let* ((_%$%self209820224029%_
              (let ((_g226532_ _%$%self209820224020%_))
                (if (##structure-direct-instance-of? _g226532_ 'StringTable::t)
                    _g226532_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g226532_)))))
             (_%proc224036%_
              (let ((_%val224033%_ _%proc224021%_))
                (if (procedure? _%val224033%_)
                    _%val224033%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(procedure? val)
                         _%val224033%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%$%object224045224050%_
               (##unchecked-structure-ref
                _%$%self209820224029%_
                '1
                '#f
                'for-each))
              (_%$%method224046224051%_
               (##unchecked-structure-ref
                _%$%self209820224029%_
                '5
                '#f
                'for-each)))
          (_%$%method224046224051%_
           _%$%object224045224050%_
           _%proc224036%_)))))
  (define __StringTable-length
    (lambda (_%$%self209824223994%_)
      (let ((_%$%self209824224002%_ _%$%self209824223994%_))
        (declare (not safe))
        (let ((_%$%object224012224017%_
               (##unchecked-structure-ref
                _%$%self209824224002%_
                '1
                '#f
                'length))
              (_%$%method224013224018%_
               (##unchecked-structure-ref
                _%$%self209824224002%_
                '6
                '#f
                'length)))
          (_%$%method224013224018%_ _%$%object224012224017%_)))))
  (define ::StringTable-length
    (lambda (_%$%self209825223968%_)
      (let ((_%$%self209825223976%_
             (let ((_g226533_ _%$%self209825223968%_))
               (if (##structure-direct-instance-of? _g226533_ 'StringTable::t)
                   _g226533_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g226533_))))))
        (declare (not safe))
        (let ((_%$%object223986223991%_
               (##unchecked-structure-ref
                _%$%self209825223976%_
                '1
                '#f
                'length))
              (_%$%method223987223992%_
               (##unchecked-structure-ref
                _%$%self209825223976%_
                '6
                '#f
                'length)))
          (_%$%method223987223992%_ _%$%object223986223991%_)))))
  (define __StringTable-new__%
    (lambda (_%$%self209829223928%_ _%size-hint223929%_)
      (let* ((_%$%self209829223937%_ _%$%self209829223928%_)
             (_%size-hint223941%_ _%size-hint223929%_))
        (declare (not safe))
        (let ((_%$%object223950223955%_
               (##unchecked-structure-ref _%$%self209829223937%_ '1 '#f 'new))
              (_%$%method223951223956%_
               (##unchecked-structure-ref _%$%self209829223937%_ '7 '#f 'new)))
          (_%$%method223951223956%_
           _%$%object223950223955%_
           _%size-hint223941%_)))))
  (define __StringTable-new__0
    (lambda (_%$%self209829223961%_)
      (let ((_%size-hint223963%_ '#f))
        (__StringTable-new__% _%$%self209829223961%_ _%size-hint223963%_))))
  (define __StringTable-new
    (lambda (_g226650_ #!optional (_g226651_ '#!missing-argument))
      (cond ((##eq? _g226651_ '#!missing-argument)
             (__StringTable-new__0 _g226650_))
            (else (__StringTable-new__% _g226650_ _g226651_)))))
  (define ::StringTable-new__%
    (lambda (_%$%self209830223878%_ _%size-hint223879%_)
      (let* ((_%$%self209830223888%_
              (let ((_g226534_ _%$%self209830223878%_))
                (if (##structure-direct-instance-of? _g226534_ 'StringTable::t)
                    _g226534_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g226534_)))))
             (_%size-hint223900%_
              (let ((_%val223892%_ _%size-hint223879%_))
                (if (or (not _%val223892%_) (fixnum? _%val223892%_))
                    _%val223892%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         _%val223892%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%$%object223909223914%_
               (##unchecked-structure-ref _%$%self209830223888%_ '1 '#f 'new))
              (_%$%method223910223915%_
               (##unchecked-structure-ref _%$%self209830223888%_ '7 '#f 'new)))
          (_%$%method223910223915%_
           _%$%object223909223914%_
           _%size-hint223900%_)))))
  (define ::StringTable-new__0
    (lambda (_%$%self209830223920%_)
      (let ((_%size-hint223922%_ '#f))
        (::StringTable-new__% _%$%self209830223920%_ _%size-hint223922%_))))
  (define ::StringTable-new
    (lambda (_g226652_ #!optional (_g226653_ '#!missing-argument))
      (cond ((##eq? _g226653_ '#!missing-argument)
             (::StringTable-new__0 _g226652_))
            (else (::StringTable-new__% _g226652_ _g226653_)))))
  (define __StringTable-ref
    (lambda (_%$%self209834223843%_ _%key223844%_ _%default223845%_)
      (let* ((_%$%self209834223853%_ _%$%self209834223843%_)
             (_%key223857%_ _%key223844%_)
             (_%default223860%_ _%default223845%_))
        (declare (not safe))
        (let ((_%$%object223869223874%_
               (##unchecked-structure-ref _%$%self209834223853%_ '1 '#f 'ref))
              (_%$%method223870223875%_
               (##unchecked-structure-ref _%$%self209834223853%_ '8 '#f 'ref)))
          (_%$%method223870223875%_
           _%$%object223869223874%_
           _%key223857%_
           _%default223860%_)))))
  (define ::StringTable-ref
    (lambda (_%$%self209835223806%_ _%key223807%_ _%default223808%_)
      (let* ((_%$%self209835223816%_
              (let ((_g226535_ _%$%self209835223806%_))
                (if (##structure-direct-instance-of? _g226535_ 'StringTable::t)
                    _g226535_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g226535_)))))
             (_%key223823%_
              (let ((_%val223820%_ _%key223807%_))
                (if (string? _%val223820%_)
                    _%val223820%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(string? val)
                         _%val223820%_))
                      '#!void))))
             (_%default223826%_ _%default223808%_))
        (declare (not safe))
        (let ((_%$%object223835223840%_
               (##unchecked-structure-ref _%$%self209835223816%_ '1 '#f 'ref))
              (_%$%method223836223841%_
               (##unchecked-structure-ref _%$%self209835223816%_ '8 '#f 'ref)))
          (_%$%method223836223841%_
           _%$%object223835223840%_
           _%key223823%_
           _%default223826%_)))))
  (define __StringTable-set!
    (lambda (_%$%self209839223772%_ _%key223773%_ _%value223774%_)
      (let* ((_%$%self209839223782%_ _%$%self209839223772%_)
             (_%key223786%_ _%key223773%_)
             (_%value223789%_ _%value223774%_))
        (declare (not safe))
        (let ((_%$%object223798223803%_
               (##unchecked-structure-ref _%$%self209839223782%_ '1 '#f 'set!))
              (_%$%method223799223804%_
               (##unchecked-structure-ref
                _%$%self209839223782%_
                '9
                '#f
                'set!)))
          (_%$%method223799223804%_
           _%$%object223798223803%_
           _%key223786%_
           _%value223789%_)))))
  (define ::StringTable-set!
    (lambda (_%$%self209840223734%_ _%key223735%_ _%value223736%_)
      (let* ((_%$%self209840223745%_
              (let ((_g226536_ _%$%self209840223734%_))
                (if (##structure-direct-instance-of? _g226536_ 'StringTable::t)
                    _g226536_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g226536_)))))
             (_%key223752%_
              (let ((_%val223749%_ _%key223735%_))
                (if (string? _%val223749%_)
                    _%val223749%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(string? val)
                         _%val223749%_))
                      '#!void))))
             (_%value223755%_ _%value223736%_))
        (declare (not safe))
        (let ((_%$%object223764223769%_
               (##unchecked-structure-ref _%$%self209840223745%_ '1 '#f 'set!))
              (_%$%method223765223770%_
               (##unchecked-structure-ref
                _%$%self209840223745%_
                '9
                '#f
                'set!)))
          (_%$%method223765223770%_
           _%$%object223764223769%_
           _%key223752%_
           _%value223755%_)))))
  (define __StringTable-update!
    (lambda (_%$%self209844223696%_
             _%key223697%_
             _%proc223698%_
             _%default223699%_)
      (let* ((_%$%self209844223707%_ _%$%self209844223696%_)
             (_%key223711%_ _%key223697%_)
             (_%proc223714%_ _%proc223698%_)
             (_%default223717%_ _%default223699%_))
        (declare (not safe))
        (let ((_%$%object223726223731%_
               (##unchecked-structure-ref
                _%$%self209844223707%_
                '1
                '#f
                'update!))
              (_%$%method223727223732%_
               (##unchecked-structure-ref
                _%$%self209844223707%_
                '10
                '#f
                'update!)))
          (_%$%method223727223732%_
           _%$%object223726223731%_
           _%key223711%_
           _%proc223714%_
           _%default223717%_)))))
  (define ::StringTable-update!
    (lambda (_%$%self209845223649%_
             _%key223650%_
             _%proc223652%_
             _%default223654%_)
      (let* ((_%$%self209845223663%_
              (let ((_g226537_ _%$%self209845223649%_))
                (if (##structure-direct-instance-of? _g226537_ 'StringTable::t)
                    _g226537_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g226537_)))))
             (_%key223670%_
              (let ((_%val223667%_ _%key223650%_))
                (if (string? _%val223667%_)
                    _%val223667%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(string? val)
                         _%val223667%_))
                      '#!void))))
             (_%proc223676%_
              (let ((_%val223673%_ _%proc223652%_))
                (if (procedure? _%val223673%_)
                    _%val223673%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(procedure? val)
                         _%val223673%_))
                      '#!void))))
             (_%default223679%_ _%default223654%_))
        (declare (not safe))
        (let ((_%$%object223688223693%_
               (##unchecked-structure-ref
                _%$%self209845223663%_
                '1
                '#f
                'update!))
              (_%$%method223689223694%_
               (##unchecked-structure-ref
                _%$%self209845223663%_
                '10
                '#f
                'update!)))
          (_%$%method223689223694%_
           _%$%object223688223693%_
           _%key223670%_
           _%proc223676%_
           _%default223679%_)))))
  (let* ((_%check223645%_
          (lambda (_%x223639%_)
            (let ((_%val223642%_ _%x223639%_))
              (if (string? _%val223642%_)
                  _%val223642%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (__raise-contract-violation
                       'gerbil/runtime/hash
                       '(string? val)
                       _%val223642%_))
                    '#!void)))))
         (__tmp226654 (lambda (_%_223647%_) _%check223645%_)))
    (##fast-call
     bind-method!__0
     StringTable::t
     '|[:0:]#Table::check-argument-0|
     __tmp226654))
  (let* ((_%check223633%_ identity)
         (__tmp226655 (lambda (_%_223636%_) _%check223633%_)))
    (##fast-call
     bind-method!__0
     StringTable::t
     '|[:0:]#Table::check-argument-1|
     __tmp226655))
  (define SymbolicTable::t
    (let ((__tmp226656 (cons Table::template::t '())))
      (##fast-call
       make-class-type
       'SymbolicTable::t
       'SymbolicTable
       __tmp226656
       '()
       '((final: . #t) (struct: . #t))
       '#f)))
  (define SymbolicTable::interface
    (let ((__obj226544 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj226544
         SymbolicTable::t
         '((SymbolicTable::clear! Table::template::clear!)
           (SymbolicTable::copy Table::template::copy)
           (SymbolicTable::delete! Table::template::delete!)
           (SymbolicTable::for-each Table::template::for-each)
           (SymbolicTable::length Table::template::length)
           (SymbolicTable::new Table::template::new)
           (SymbolicTable::ref Table::template::ref)
           (SymbolicTable::set! Table::template::set!)
           (SymbolicTable::update! Table::template::update!))))
      __obj226544))
  (let ()
    (##fast-call
     class-type-properties-put!
     SymbolicTable::t
     'interface-descriptor:
     SymbolicTable::interface))
  (define make-SymbolicTable
    (lambda (_%obj223625%_)
      (let ((_g226545_ _%obj223625%_))
        (if (##structure-direct-instance-of? _g226545_ 'SymbolicTable::t)
            _g226545_
            (let ()
              (##fast-call cast-adapt SymbolicTable::interface _g226545_))))))
  (define try-SymbolicTable
    (lambda (_%obj223617%_)
      (let () (##fast-call try-cast SymbolicTable::interface _%obj223617%_))))
  (define SymbolicTable?
    (lambda (_%obj223615%_)
      (let ((__tmp226657 (##type-id SymbolicTable::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj223615%_ __tmp226657))))
  (define is-SymbolicTable?
    (lambda (_%obj223612%_)
      (if (let ()
            (##fast-call satisfies? SymbolicTable::interface _%obj223612%_))
          '#t
          '#f)))
  (define __SymbolicTable-clear!
    (lambda (_%$%self209961223586%_)
      (let ((_%$%self209961223594%_ _%$%self209961223586%_))
        (declare (not safe))
        (let ((_%$%object223604223609%_
               (##unchecked-structure-ref
                _%$%self209961223594%_
                '1
                '#f
                'clear!))
              (_%$%method223605223610%_
               (##unchecked-structure-ref
                _%$%self209961223594%_
                '2
                '#f
                'clear!)))
          (_%$%method223605223610%_ _%$%object223604223609%_)))))
  (define ::SymbolicTable-clear!
    (lambda (_%$%self209962223560%_)
      (let ((_%$%self209962223568%_
             (let ((_g226547_ _%$%self209962223560%_))
               (if (##structure-direct-instance-of?
                    _g226547_
                    'SymbolicTable::t)
                   _g226547_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g226547_))))))
        (declare (not safe))
        (let ((_%$%object223578223583%_
               (##unchecked-structure-ref
                _%$%self209962223568%_
                '1
                '#f
                'clear!))
              (_%$%method223579223584%_
               (##unchecked-structure-ref
                _%$%self209962223568%_
                '2
                '#f
                'clear!)))
          (_%$%method223579223584%_ _%$%object223578223583%_)))))
  (define __SymbolicTable-copy
    (lambda (_%$%self209966223534%_)
      (let ((_%$%self209966223542%_ _%$%self209966223534%_))
        (declare (not safe))
        (let ((_%$%object223552223557%_
               (##unchecked-structure-ref _%$%self209966223542%_ '1 '#f 'copy))
              (_%$%method223553223558%_
               (##unchecked-structure-ref
                _%$%self209966223542%_
                '3
                '#f
                'copy)))
          (_%$%method223553223558%_ _%$%object223552223557%_)))))
  (define ::SymbolicTable-copy
    (lambda (_%$%self209967223508%_)
      (let ((_%$%self209967223516%_
             (let ((_g226548_ _%$%self209967223508%_))
               (if (##structure-direct-instance-of?
                    _g226548_
                    'SymbolicTable::t)
                   _g226548_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g226548_))))))
        (declare (not safe))
        (let ((_%$%object223526223531%_
               (##unchecked-structure-ref _%$%self209967223516%_ '1 '#f 'copy))
              (_%$%method223527223532%_
               (##unchecked-structure-ref
                _%$%self209967223516%_
                '3
                '#f
                'copy)))
          (_%$%method223527223532%_ _%$%object223526223531%_)))))
  (define __SymbolicTable-delete!
    (lambda (_%$%self209971223478%_ _%key223479%_)
      (let* ((_%$%self209971223487%_ _%$%self209971223478%_)
             (_%key223491%_ _%key223479%_))
        (declare (not safe))
        (let ((_%$%object223500223505%_
               (##unchecked-structure-ref
                _%$%self209971223487%_
                '1
                '#f
                'delete!))
              (_%$%method223501223506%_
               (##unchecked-structure-ref
                _%$%self209971223487%_
                '4
                '#f
                'delete!)))
          (_%$%method223501223506%_ _%$%object223500223505%_ _%key223491%_)))))
  (define ::SymbolicTable-delete!
    (lambda (_%$%self209972223445%_ _%key223446%_)
      (let* ((_%$%self209972223454%_
              (let ((_g226549_ _%$%self209972223445%_))
                (if (##structure-direct-instance-of?
                     _g226549_
                     'SymbolicTable::t)
                    _g226549_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g226549_)))))
             (_%key223461%_
              (let ((_%val223458%_ _%key223446%_))
                (if (let () (##fast-call symbolic? _%val223458%_))
                    _%val223458%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(symbolic? val)
                         _%val223458%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%$%object223470223475%_
               (##unchecked-structure-ref
                _%$%self209972223454%_
                '1
                '#f
                'delete!))
              (_%$%method223471223476%_
               (##unchecked-structure-ref
                _%$%self209972223454%_
                '4
                '#f
                'delete!)))
          (_%$%method223471223476%_ _%$%object223470223475%_ _%key223461%_)))))
  (define __SymbolicTable-for-each
    (lambda (_%$%self209976223415%_ _%proc223416%_)
      (let* ((_%$%self209976223424%_ _%$%self209976223415%_)
             (_%proc223428%_ _%proc223416%_))
        (declare (not safe))
        (let ((_%$%object223437223442%_
               (##unchecked-structure-ref
                _%$%self209976223424%_
                '1
                '#f
                'for-each))
              (_%$%method223438223443%_
               (##unchecked-structure-ref
                _%$%self209976223424%_
                '5
                '#f
                'for-each)))
          (_%$%method223438223443%_
           _%$%object223437223442%_
           _%proc223428%_)))))
  (define ::SymbolicTable-for-each
    (lambda (_%$%self209977223382%_ _%proc223383%_)
      (let* ((_%$%self209977223391%_
              (let ((_g226550_ _%$%self209977223382%_))
                (if (##structure-direct-instance-of?
                     _g226550_
                     'SymbolicTable::t)
                    _g226550_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g226550_)))))
             (_%proc223398%_
              (let ((_%val223395%_ _%proc223383%_))
                (if (procedure? _%val223395%_)
                    _%val223395%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(procedure? val)
                         _%val223395%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%$%object223407223412%_
               (##unchecked-structure-ref
                _%$%self209977223391%_
                '1
                '#f
                'for-each))
              (_%$%method223408223413%_
               (##unchecked-structure-ref
                _%$%self209977223391%_
                '5
                '#f
                'for-each)))
          (_%$%method223408223413%_
           _%$%object223407223412%_
           _%proc223398%_)))))
  (define __SymbolicTable-length
    (lambda (_%$%self209981223356%_)
      (let ((_%$%self209981223364%_ _%$%self209981223356%_))
        (declare (not safe))
        (let ((_%$%object223374223379%_
               (##unchecked-structure-ref
                _%$%self209981223364%_
                '1
                '#f
                'length))
              (_%$%method223375223380%_
               (##unchecked-structure-ref
                _%$%self209981223364%_
                '6
                '#f
                'length)))
          (_%$%method223375223380%_ _%$%object223374223379%_)))))
  (define ::SymbolicTable-length
    (lambda (_%$%self209982223330%_)
      (let ((_%$%self209982223338%_
             (let ((_g226551_ _%$%self209982223330%_))
               (if (##structure-direct-instance-of?
                    _g226551_
                    'SymbolicTable::t)
                   _g226551_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g226551_))))))
        (declare (not safe))
        (let ((_%$%object223348223353%_
               (##unchecked-structure-ref
                _%$%self209982223338%_
                '1
                '#f
                'length))
              (_%$%method223349223354%_
               (##unchecked-structure-ref
                _%$%self209982223338%_
                '6
                '#f
                'length)))
          (_%$%method223349223354%_ _%$%object223348223353%_)))))
  (define __SymbolicTable-new__%
    (lambda (_%$%self209986223290%_ _%size-hint223291%_)
      (let* ((_%$%self209986223299%_ _%$%self209986223290%_)
             (_%size-hint223303%_ _%size-hint223291%_))
        (declare (not safe))
        (let ((_%$%object223312223317%_
               (##unchecked-structure-ref _%$%self209986223299%_ '1 '#f 'new))
              (_%$%method223313223318%_
               (##unchecked-structure-ref _%$%self209986223299%_ '7 '#f 'new)))
          (_%$%method223313223318%_
           _%$%object223312223317%_
           _%size-hint223303%_)))))
  (define __SymbolicTable-new__0
    (lambda (_%$%self209986223323%_)
      (let ((_%size-hint223325%_ '#f))
        (__SymbolicTable-new__% _%$%self209986223323%_ _%size-hint223325%_))))
  (define __SymbolicTable-new
    (lambda (_g226658_ #!optional (_g226659_ '#!missing-argument))
      (cond ((##eq? _g226659_ '#!missing-argument)
             (__SymbolicTable-new__0 _g226658_))
            (else (__SymbolicTable-new__% _g226658_ _g226659_)))))
  (define ::SymbolicTable-new__%
    (lambda (_%$%self209987223240%_ _%size-hint223241%_)
      (let* ((_%$%self209987223250%_
              (let ((_g226552_ _%$%self209987223240%_))
                (if (##structure-direct-instance-of?
                     _g226552_
                     'SymbolicTable::t)
                    _g226552_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g226552_)))))
             (_%size-hint223262%_
              (let ((_%val223254%_ _%size-hint223241%_))
                (if (or (not _%val223254%_) (fixnum? _%val223254%_))
                    _%val223254%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         _%val223254%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%$%object223271223276%_
               (##unchecked-structure-ref _%$%self209987223250%_ '1 '#f 'new))
              (_%$%method223272223277%_
               (##unchecked-structure-ref _%$%self209987223250%_ '7 '#f 'new)))
          (_%$%method223272223277%_
           _%$%object223271223276%_
           _%size-hint223262%_)))))
  (define ::SymbolicTable-new__0
    (lambda (_%$%self209987223282%_)
      (let ((_%size-hint223284%_ '#f))
        (::SymbolicTable-new__% _%$%self209987223282%_ _%size-hint223284%_))))
  (define ::SymbolicTable-new
    (lambda (_g226660_ #!optional (_g226661_ '#!missing-argument))
      (cond ((##eq? _g226661_ '#!missing-argument)
             (::SymbolicTable-new__0 _g226660_))
            (else (::SymbolicTable-new__% _g226660_ _g226661_)))))
  (define __SymbolicTable-ref
    (lambda (_%$%self209991223205%_ _%key223206%_ _%default223207%_)
      (let* ((_%$%self209991223215%_ _%$%self209991223205%_)
             (_%key223219%_ _%key223206%_)
             (_%default223222%_ _%default223207%_))
        (declare (not safe))
        (let ((_%$%object223231223236%_
               (##unchecked-structure-ref _%$%self209991223215%_ '1 '#f 'ref))
              (_%$%method223232223237%_
               (##unchecked-structure-ref _%$%self209991223215%_ '8 '#f 'ref)))
          (_%$%method223232223237%_
           _%$%object223231223236%_
           _%key223219%_
           _%default223222%_)))))
  (define ::SymbolicTable-ref
    (lambda (_%$%self209992223168%_ _%key223169%_ _%default223170%_)
      (let* ((_%$%self209992223178%_
              (let ((_g226553_ _%$%self209992223168%_))
                (if (##structure-direct-instance-of?
                     _g226553_
                     'SymbolicTable::t)
                    _g226553_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g226553_)))))
             (_%key223185%_
              (let ((_%val223182%_ _%key223169%_))
                (if (let () (##fast-call symbolic? _%val223182%_))
                    _%val223182%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(symbolic? val)
                         _%val223182%_))
                      '#!void))))
             (_%default223188%_ _%default223170%_))
        (declare (not safe))
        (let ((_%$%object223197223202%_
               (##unchecked-structure-ref _%$%self209992223178%_ '1 '#f 'ref))
              (_%$%method223198223203%_
               (##unchecked-structure-ref _%$%self209992223178%_ '8 '#f 'ref)))
          (_%$%method223198223203%_
           _%$%object223197223202%_
           _%key223185%_
           _%default223188%_)))))
  (define __SymbolicTable-set!
    (lambda (_%$%self209996223134%_ _%key223135%_ _%value223136%_)
      (let* ((_%$%self209996223144%_ _%$%self209996223134%_)
             (_%key223148%_ _%key223135%_)
             (_%value223151%_ _%value223136%_))
        (declare (not safe))
        (let ((_%$%object223160223165%_
               (##unchecked-structure-ref _%$%self209996223144%_ '1 '#f 'set!))
              (_%$%method223161223166%_
               (##unchecked-structure-ref
                _%$%self209996223144%_
                '9
                '#f
                'set!)))
          (_%$%method223161223166%_
           _%$%object223160223165%_
           _%key223148%_
           _%value223151%_)))))
  (define ::SymbolicTable-set!
    (lambda (_%$%self209997223096%_ _%key223097%_ _%value223098%_)
      (let* ((_%$%self209997223107%_
              (let ((_g226554_ _%$%self209997223096%_))
                (if (##structure-direct-instance-of?
                     _g226554_
                     'SymbolicTable::t)
                    _g226554_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g226554_)))))
             (_%key223114%_
              (let ((_%val223111%_ _%key223097%_))
                (if (let () (##fast-call symbolic? _%val223111%_))
                    _%val223111%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(symbolic? val)
                         _%val223111%_))
                      '#!void))))
             (_%value223117%_ _%value223098%_))
        (declare (not safe))
        (let ((_%$%object223126223131%_
               (##unchecked-structure-ref _%$%self209997223107%_ '1 '#f 'set!))
              (_%$%method223127223132%_
               (##unchecked-structure-ref
                _%$%self209997223107%_
                '9
                '#f
                'set!)))
          (_%$%method223127223132%_
           _%$%object223126223131%_
           _%key223114%_
           _%value223117%_)))))
  (define __SymbolicTable-update!
    (lambda (_%$%self210001223058%_
             _%key223059%_
             _%proc223060%_
             _%default223061%_)
      (let* ((_%$%self210001223069%_ _%$%self210001223058%_)
             (_%key223073%_ _%key223059%_)
             (_%proc223076%_ _%proc223060%_)
             (_%default223079%_ _%default223061%_))
        (declare (not safe))
        (let ((_%$%object223088223093%_
               (##unchecked-structure-ref
                _%$%self210001223069%_
                '1
                '#f
                'update!))
              (_%$%method223089223094%_
               (##unchecked-structure-ref
                _%$%self210001223069%_
                '10
                '#f
                'update!)))
          (_%$%method223089223094%_
           _%$%object223088223093%_
           _%key223073%_
           _%proc223076%_
           _%default223079%_)))))
  (define ::SymbolicTable-update!
    (lambda (_%$%self210002223011%_
             _%key223012%_
             _%proc223014%_
             _%default223016%_)
      (let* ((_%$%self210002223025%_
              (let ((_g226555_ _%$%self210002223011%_))
                (if (##structure-direct-instance-of?
                     _g226555_
                     'SymbolicTable::t)
                    _g226555_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g226555_)))))
             (_%key223032%_
              (let ((_%val223029%_ _%key223012%_))
                (if (let () (##fast-call symbolic? _%val223029%_))
                    _%val223029%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(symbolic? val)
                         _%val223029%_))
                      '#!void))))
             (_%proc223038%_
              (let ((_%val223035%_ _%proc223014%_))
                (if (procedure? _%val223035%_)
                    _%val223035%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(procedure? val)
                         _%val223035%_))
                      '#!void))))
             (_%default223041%_ _%default223016%_))
        (declare (not safe))
        (let ((_%$%object223050223055%_
               (##unchecked-structure-ref
                _%$%self210002223025%_
                '1
                '#f
                'update!))
              (_%$%method223051223056%_
               (##unchecked-structure-ref
                _%$%self210002223025%_
                '10
                '#f
                'update!)))
          (_%$%method223051223056%_
           _%$%object223050223055%_
           _%key223032%_
           _%proc223038%_
           _%default223041%_)))))
  (let* ((_%check223007%_
          (lambda (_%x223001%_)
            (let ((_%val223004%_ _%x223001%_))
              (if (let () (##fast-call symbolic? _%val223004%_))
                  _%val223004%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (__raise-contract-violation
                       'gerbil/runtime/hash
                       '(symbolic? val)
                       _%val223004%_))
                    '#!void)))))
         (__tmp226662 (lambda (_%_223009%_) _%check223007%_)))
    (##fast-call
     bind-method!__0
     SymbolicTable::t
     '|[:0:]#Table::check-argument-0|
     __tmp226662))
  (let* ((_%check222995%_ identity)
         (__tmp226663 (lambda (_%_222998%_) _%check222995%_)))
    (##fast-call
     bind-method!__0
     SymbolicTable::t
     '|[:0:]#Table::check-argument-1|
     __tmp226663))
  (define Locker::t
    (let ((__tmp226664 (cons interface-instance::t '())))
      (##fast-call
       make-class-type
       'Locker::t
       'Locker
       __tmp226664
       '(read-lock! read-unlock! write-lock! write-unlock!)
       '((final: . #t) (struct: . #t))
       '#f)))
  (define Locker::interface
    (let ((__obj226556 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj226556
         Locker::t
         '((Locker::read-lock!)
           (Locker::read-unlock!)
           (Locker::write-lock!)
           (Locker::write-unlock!))))
      __obj226556))
  (let ()
    (##fast-call
     class-type-properties-put!
     Locker::t
     'interface-descriptor:
     Locker::interface))
  (define make-Locker
    (lambda (_%obj222987%_)
      (let ((_g226557_ _%obj222987%_))
        (if (##structure-direct-instance-of? _g226557_ 'Locker::t)
            _g226557_
            (let () (##fast-call cast-adapt Locker::interface _g226557_))))))
  (define try-Locker
    (lambda (_%obj222979%_)
      (let () (##fast-call try-cast Locker::interface _%obj222979%_))))
  (define Locker?
    (lambda (_%obj222977%_)
      (let ((__tmp226665 (##type-id Locker::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj222977%_ __tmp226665))))
  (define is-Locker?
    (lambda (_%obj222974%_)
      (if (let () (##fast-call satisfies? Locker::interface _%obj222974%_))
          '#t
          '#f)))
  (define __Locker-read-lock!
    (lambda (_%$%self210010222948%_)
      (let ((_%$%self210010222956%_ _%$%self210010222948%_))
        (declare (not safe))
        (let ((_%$%object222966222971%_
               (##unchecked-structure-ref
                _%$%self210010222956%_
                '1
                '#f
                'read-lock!))
              (_%$%method222967222972%_
               (##unchecked-structure-ref
                _%$%self210010222956%_
                '2
                '#f
                'read-lock!)))
          (_%$%method222967222972%_ _%$%object222966222971%_)))))
  (define ::Locker-read-lock!
    (lambda (_%$%self210011222922%_)
      (let ((_%$%self210011222930%_
             (let ((_g226559_ _%$%self210011222922%_))
               (if (##structure-direct-instance-of? _g226559_ 'Locker::t)
                   _g226559_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g226559_))))))
        (declare (not safe))
        (let ((_%$%object222940222945%_
               (##unchecked-structure-ref
                _%$%self210011222930%_
                '1
                '#f
                'read-lock!))
              (_%$%method222941222946%_
               (##unchecked-structure-ref
                _%$%self210011222930%_
                '2
                '#f
                'read-lock!)))
          (_%$%method222941222946%_ _%$%object222940222945%_)))))
  (define __Locker-read-unlock!
    (lambda (_%$%self210015222896%_)
      (let ((_%$%self210015222904%_ _%$%self210015222896%_))
        (declare (not safe))
        (let ((_%$%object222914222919%_
               (##unchecked-structure-ref
                _%$%self210015222904%_
                '1
                '#f
                'read-unlock!))
              (_%$%method222915222920%_
               (##unchecked-structure-ref
                _%$%self210015222904%_
                '3
                '#f
                'read-unlock!)))
          (_%$%method222915222920%_ _%$%object222914222919%_)))))
  (define ::Locker-read-unlock!
    (lambda (_%$%self210016222870%_)
      (let ((_%$%self210016222878%_
             (let ((_g226560_ _%$%self210016222870%_))
               (if (##structure-direct-instance-of? _g226560_ 'Locker::t)
                   _g226560_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g226560_))))))
        (declare (not safe))
        (let ((_%$%object222888222893%_
               (##unchecked-structure-ref
                _%$%self210016222878%_
                '1
                '#f
                'read-unlock!))
              (_%$%method222889222894%_
               (##unchecked-structure-ref
                _%$%self210016222878%_
                '3
                '#f
                'read-unlock!)))
          (_%$%method222889222894%_ _%$%object222888222893%_)))))
  (define __Locker-write-lock!
    (lambda (_%$%self210020222844%_)
      (let ((_%$%self210020222852%_ _%$%self210020222844%_))
        (declare (not safe))
        (let ((_%$%object222862222867%_
               (##unchecked-structure-ref
                _%$%self210020222852%_
                '1
                '#f
                'write-lock!))
              (_%$%method222863222868%_
               (##unchecked-structure-ref
                _%$%self210020222852%_
                '4
                '#f
                'write-lock!)))
          (_%$%method222863222868%_ _%$%object222862222867%_)))))
  (define ::Locker-write-lock!
    (lambda (_%$%self210021222818%_)
      (let ((_%$%self210021222826%_
             (let ((_g226561_ _%$%self210021222818%_))
               (if (##structure-direct-instance-of? _g226561_ 'Locker::t)
                   _g226561_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g226561_))))))
        (declare (not safe))
        (let ((_%$%object222836222841%_
               (##unchecked-structure-ref
                _%$%self210021222826%_
                '1
                '#f
                'write-lock!))
              (_%$%method222837222842%_
               (##unchecked-structure-ref
                _%$%self210021222826%_
                '4
                '#f
                'write-lock!)))
          (_%$%method222837222842%_ _%$%object222836222841%_)))))
  (define __Locker-write-unlock!
    (lambda (_%$%self210025222792%_)
      (let ((_%$%self210025222800%_ _%$%self210025222792%_))
        (declare (not safe))
        (let ((_%$%object222810222815%_
               (##unchecked-structure-ref
                _%$%self210025222800%_
                '1
                '#f
                'write-unlock!))
              (_%$%method222811222816%_
               (##unchecked-structure-ref
                _%$%self210025222800%_
                '5
                '#f
                'write-unlock!)))
          (_%$%method222811222816%_ _%$%object222810222815%_)))))
  (define ::Locker-write-unlock!
    (lambda (_%$%self210026222766%_)
      (let ((_%$%self210026222774%_
             (let ((_g226562_ _%$%self210026222766%_))
               (if (##structure-direct-instance-of? _g226562_ 'Locker::t)
                   _g226562_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g226562_))))))
        (declare (not safe))
        (let ((_%$%object222784222789%_
               (##unchecked-structure-ref
                _%$%self210026222774%_
                '1
                '#f
                'write-unlock!))
              (_%$%method222785222790%_
               (##unchecked-structure-ref
                _%$%self210026222774%_
                '5
                '#f
                'write-unlock!)))
          (_%$%method222785222790%_ _%$%object222784222789%_)))))
  (let* ((_%klass222735%_ __table::t)
         (_%id222738%_ 'Table::template::ref)
         (_%proc222741%_ raw-table-ref)
         (_%rebind?222744%_ '#f)
         (_%id222751%_ (let ((_%val222748%_ _%id222738%_)) _%val222748%_))
         (_%proc222762%_ (let ((_%val222759%_ _%proc222741%_)) _%val222759%_)))
    (##fast-call
     __bind-method!__%
     _%klass222735%_
     _%id222751%_
     _%proc222762%_
     _%rebind?222744%_))
  (let* ((_%klass222704%_ __table::t)
         (_%id222707%_ 'Table::template::set!)
         (_%proc222710%_ raw-table-set!)
         (_%rebind?222713%_ '#f)
         (_%id222720%_ (let ((_%val222717%_ _%id222707%_)) _%val222717%_))
         (_%proc222731%_ (let ((_%val222728%_ _%proc222710%_)) _%val222728%_)))
    (##fast-call
     __bind-method!__%
     _%klass222704%_
     _%id222720%_
     _%proc222731%_
     _%rebind?222713%_))
  (let* ((_%klass222673%_ __table::t)
         (_%id222676%_ 'Table::template::update!)
         (_%proc222679%_ raw-table-update!)
         (_%rebind?222682%_ '#f)
         (_%id222689%_ (let ((_%val222686%_ _%id222676%_)) _%val222686%_))
         (_%proc222700%_ (let ((_%val222697%_ _%proc222679%_)) _%val222697%_)))
    (##fast-call
     __bind-method!__%
     _%klass222673%_
     _%id222689%_
     _%proc222700%_
     _%rebind?222682%_))
  (let* ((_%klass222642%_ __table::t)
         (_%id222645%_ 'Table::template::delete!)
         (_%proc222648%_ raw-table-delete!)
         (_%rebind?222651%_ '#f)
         (_%id222658%_ (let ((_%val222655%_ _%id222645%_)) _%val222655%_))
         (_%proc222669%_ (let ((_%val222666%_ _%proc222648%_)) _%val222666%_)))
    (##fast-call
     __bind-method!__%
     _%klass222642%_
     _%id222658%_
     _%proc222669%_
     _%rebind?222651%_))
  (let* ((_%klass222611%_ __table::t)
         (_%id222614%_ 'Table::template::for-each)
         (_%proc222617%_ raw-table-for-each)
         (_%rebind?222620%_ '#f)
         (_%id222627%_ (let ((_%val222624%_ _%id222614%_)) _%val222624%_))
         (_%proc222638%_ (let ((_%val222635%_ _%proc222617%_)) _%val222635%_)))
    (##fast-call
     __bind-method!__%
     _%klass222611%_
     _%id222627%_
     _%proc222638%_
     _%rebind?222620%_))
  (let* ((_%klass222580%_ __table::t)
         (_%id222583%_ 'Table::template::length)
         (_%proc222586%_ &raw-table-count)
         (_%rebind?222589%_ '#f)
         (_%id222596%_ (let ((_%val222593%_ _%id222583%_)) _%val222593%_))
         (_%proc222607%_ (let ((_%val222604%_ _%proc222586%_)) _%val222604%_)))
    (##fast-call
     __bind-method!__%
     _%klass222580%_
     _%id222596%_
     _%proc222607%_
     _%rebind?222589%_))
  (let* ((_%klass222549%_ __table::t)
         (_%id222552%_ 'Table::template::copy)
         (_%proc222555%_ raw-table-copy)
         (_%rebind?222558%_ '#f)
         (_%id222565%_ (let ((_%val222562%_ _%id222552%_)) _%val222562%_))
         (_%proc222576%_ (let ((_%val222573%_ _%proc222555%_)) _%val222573%_)))
    (##fast-call
     __bind-method!__%
     _%klass222549%_
     _%id222565%_
     _%proc222576%_
     _%rebind?222558%_))
  (let* ((_%klass222518%_ __table::t)
         (_%id222521%_ 'Table::template::new)
         (_%proc222524%_ raw-table-new)
         (_%rebind?222527%_ '#f)
         (_%id222534%_ (let ((_%val222531%_ _%id222521%_)) _%val222531%_))
         (_%proc222545%_ (let ((_%val222542%_ _%proc222524%_)) _%val222542%_)))
    (##fast-call
     __bind-method!__%
     _%klass222518%_
     _%id222534%_
     _%proc222545%_
     _%rebind?222527%_))
  (let* ((_%klass222487%_ __table::t)
         (_%id222490%_ 'Table::template::clear!)
         (_%proc222493%_ raw-table-clear!)
         (_%rebind?222496%_ '#f)
         (_%id222503%_ (let ((_%val222500%_ _%id222490%_)) _%val222500%_))
         (_%proc222514%_ (let ((_%val222511%_ _%proc222493%_)) _%val222511%_)))
    (##fast-call
     __bind-method!__%
     _%klass222487%_
     _%id222503%_
     _%proc222514%_
     _%rebind?222496%_))
  (let* ((_%klass222456%_ __gc-table::t)
         (_%id222459%_ 'Table::template::ref)
         (_%proc222462%_ gc-table-ref)
         (_%rebind?222465%_ '#f)
         (_%id222472%_ (let ((_%val222469%_ _%id222459%_)) _%val222469%_))
         (_%proc222483%_ (let ((_%val222480%_ _%proc222462%_)) _%val222480%_)))
    (##fast-call
     __bind-method!__%
     _%klass222456%_
     _%id222472%_
     _%proc222483%_
     _%rebind?222465%_))
  (let* ((_%klass222425%_ __gc-table::t)
         (_%id222428%_ 'Table::template::set!)
         (_%proc222431%_ gc-table-set!)
         (_%rebind?222434%_ '#f)
         (_%id222441%_ (let ((_%val222438%_ _%id222428%_)) _%val222438%_))
         (_%proc222452%_ (let ((_%val222449%_ _%proc222431%_)) _%val222449%_)))
    (##fast-call
     __bind-method!__%
     _%klass222425%_
     _%id222441%_
     _%proc222452%_
     _%rebind?222434%_))
  (let* ((_%klass222394%_ __gc-table::t)
         (_%id222397%_ 'Table::template::update!)
         (_%proc222400%_ gc-table-update!)
         (_%rebind?222403%_ '#f)
         (_%id222410%_ (let ((_%val222407%_ _%id222397%_)) _%val222407%_))
         (_%proc222421%_ (let ((_%val222418%_ _%proc222400%_)) _%val222418%_)))
    (##fast-call
     __bind-method!__%
     _%klass222394%_
     _%id222410%_
     _%proc222421%_
     _%rebind?222403%_))
  (let* ((_%klass222363%_ __gc-table::t)
         (_%id222366%_ 'Table::template::delete!)
         (_%proc222369%_ gc-table-delete!)
         (_%rebind?222372%_ '#f)
         (_%id222379%_ (let ((_%val222376%_ _%id222366%_)) _%val222376%_))
         (_%proc222390%_ (let ((_%val222387%_ _%proc222369%_)) _%val222387%_)))
    (##fast-call
     __bind-method!__%
     _%klass222363%_
     _%id222379%_
     _%proc222390%_
     _%rebind?222372%_))
  (let* ((_%klass222332%_ __gc-table::t)
         (_%id222335%_ 'Table::template::for-each)
         (_%proc222338%_ gc-table-for-each)
         (_%rebind?222341%_ '#f)
         (_%id222348%_ (let ((_%val222345%_ _%id222335%_)) _%val222345%_))
         (_%proc222359%_ (let ((_%val222356%_ _%proc222338%_)) _%val222356%_)))
    (##fast-call
     __bind-method!__%
     _%klass222332%_
     _%id222348%_
     _%proc222359%_
     _%rebind?222341%_))
  (let* ((_%klass222301%_ __gc-table::t)
         (_%id222304%_ 'Table::template::length)
         (_%proc222307%_ gc-table-length)
         (_%rebind?222310%_ '#f)
         (_%id222317%_ (let ((_%val222314%_ _%id222304%_)) _%val222314%_))
         (_%proc222328%_ (let ((_%val222325%_ _%proc222307%_)) _%val222325%_)))
    (##fast-call
     __bind-method!__%
     _%klass222301%_
     _%id222317%_
     _%proc222328%_
     _%rebind?222310%_))
  (let* ((_%klass222270%_ __gc-table::t)
         (_%id222273%_ 'Table::template::copy)
         (_%proc222276%_ gc-table-copy)
         (_%rebind?222279%_ '#f)
         (_%id222286%_ (let ((_%val222283%_ _%id222273%_)) _%val222283%_))
         (_%proc222297%_ (let ((_%val222294%_ _%proc222276%_)) _%val222294%_)))
    (##fast-call
     __bind-method!__%
     _%klass222270%_
     _%id222286%_
     _%proc222297%_
     _%rebind?222279%_))
  (let* ((_%klass222239%_ __gc-table::t)
         (_%id222242%_ 'Table::template::new)
         (_%proc222245%_ gc-table-new)
         (_%rebind?222248%_ '#f)
         (_%id222255%_ (let ((_%val222252%_ _%id222242%_)) _%val222252%_))
         (_%proc222266%_ (let ((_%val222263%_ _%proc222245%_)) _%val222263%_)))
    (##fast-call
     __bind-method!__%
     _%klass222239%_
     _%id222255%_
     _%proc222266%_
     _%rebind?222248%_))
  (let* ((_%klass222208%_ __gc-table::t)
         (_%id222211%_ 'Table::template::clear!)
         (_%proc222214%_ gc-table-clear!)
         (_%rebind?222217%_ '#f)
         (_%id222224%_ (let ((_%val222221%_ _%id222211%_)) _%val222221%_))
         (_%proc222235%_ (let ((_%val222232%_ _%proc222214%_)) _%val222232%_)))
    (##fast-call
     __bind-method!__%
     _%klass222208%_
     _%id222224%_
     _%proc222235%_
     _%rebind?222217%_))
  (define gambit-table-update!
    (lambda (_%table222201%_ _%key222202%_ _%update222203%_ _%default222204%_)
      (let ((_%result222206%_
             (table-ref _%table222201%_ _%key222202%_ _%default222204%_)))
        (table-set!
         _%table222201%_
         _%key222202%_
         (_%update222203%_ _%result222206%_)))))
  (define gambit-table-for-each
    (lambda (_%table222198%_ _%proc222199%_)
      (table-for-each _%proc222199%_ _%table222198%_)))
  (define gambit-table-clear!
    (lambda (_%table222196%_)
      (##unchecked-structure-set! _%table222196%_ '0 '5 '#f '#f)))
  (let* ((_%klass222165%_ (macro-type-table))
         (_%id222168%_ 'Table::template::ref)
         (_%proc222171%_ table-ref)
         (_%rebind?222174%_ '#f)
         (_%id222181%_ (let ((_%val222178%_ _%id222168%_)) _%val222178%_))
         (_%proc222192%_ (let ((_%val222189%_ _%proc222171%_)) _%val222189%_)))
    (##fast-call
     __bind-method!__%
     _%klass222165%_
     _%id222181%_
     _%proc222192%_
     _%rebind?222174%_))
  (let* ((_%klass222134%_ (macro-type-table))
         (_%id222137%_ 'Table::template::set!)
         (_%proc222140%_ table-set!)
         (_%rebind?222143%_ '#f)
         (_%id222150%_ (let ((_%val222147%_ _%id222137%_)) _%val222147%_))
         (_%proc222161%_ (let ((_%val222158%_ _%proc222140%_)) _%val222158%_)))
    (##fast-call
     __bind-method!__%
     _%klass222134%_
     _%id222150%_
     _%proc222161%_
     _%rebind?222143%_))
  (let* ((_%klass222103%_ (macro-type-table))
         (_%id222106%_ 'Table::template::update!)
         (_%proc222109%_ gambit-table-update!)
         (_%rebind?222112%_ '#f)
         (_%id222119%_ (let ((_%val222116%_ _%id222106%_)) _%val222116%_))
         (_%proc222130%_ (let ((_%val222127%_ _%proc222109%_)) _%val222127%_)))
    (##fast-call
     __bind-method!__%
     _%klass222103%_
     _%id222119%_
     _%proc222130%_
     _%rebind?222112%_))
  (let* ((_%klass222072%_ (macro-type-table))
         (_%id222075%_ 'Table::template::delete!)
         (_%proc222078%_ table-set!)
         (_%rebind?222081%_ '#f)
         (_%id222088%_ (let ((_%val222085%_ _%id222075%_)) _%val222085%_))
         (_%proc222099%_ (let ((_%val222096%_ _%proc222078%_)) _%val222096%_)))
    (##fast-call
     __bind-method!__%
     _%klass222072%_
     _%id222088%_
     _%proc222099%_
     _%rebind?222081%_))
  (let* ((_%klass222041%_ (macro-type-table))
         (_%id222044%_ 'Table::template::for-each)
         (_%proc222047%_ gambit-table-for-each)
         (_%rebind?222050%_ '#f)
         (_%id222057%_ (let ((_%val222054%_ _%id222044%_)) _%val222054%_))
         (_%proc222068%_ (let ((_%val222065%_ _%proc222047%_)) _%val222065%_)))
    (##fast-call
     __bind-method!__%
     _%klass222041%_
     _%id222057%_
     _%proc222068%_
     _%rebind?222050%_))
  (let* ((_%klass222010%_ (macro-type-table))
         (_%id222013%_ 'Table::template::length)
         (_%proc222016%_ table-length)
         (_%rebind?222019%_ '#f)
         (_%id222026%_ (let ((_%val222023%_ _%id222013%_)) _%val222023%_))
         (_%proc222037%_ (let ((_%val222034%_ _%proc222016%_)) _%val222034%_)))
    (##fast-call
     __bind-method!__%
     _%klass222010%_
     _%id222026%_
     _%proc222037%_
     _%rebind?222019%_))
  (let* ((_%klass221979%_ (macro-type-table))
         (_%id221982%_ 'Table::template::copy)
         (_%proc221985%_ table-copy)
         (_%rebind?221988%_ '#f)
         (_%id221995%_ (let ((_%val221992%_ _%id221982%_)) _%val221992%_))
         (_%proc222006%_ (let ((_%val222003%_ _%proc221985%_)) _%val222003%_)))
    (##fast-call
     __bind-method!__%
     _%klass221979%_
     _%id221995%_
     _%proc222006%_
     _%rebind?221988%_))
  (let* ((_%klass221948%_ (macro-type-table))
         (_%id221951%_ 'Table::template::new)
         (_%proc221954%_ table-new)
         (_%rebind?221957%_ '#f)
         (_%id221964%_ (let ((_%val221961%_ _%id221951%_)) _%val221961%_))
         (_%proc221975%_ (let ((_%val221972%_ _%proc221954%_)) _%val221972%_)))
    (##fast-call
     __bind-method!__%
     _%klass221948%_
     _%id221964%_
     _%proc221975%_
     _%rebind?221957%_))
  (let* ((_%klass221917%_ (macro-type-table))
         (_%id221920%_ 'Table::template::clear!)
         (_%proc221923%_ gambit-table-clear!)
         (_%rebind?221926%_ '#f)
         (_%id221933%_ (let ((_%val221930%_ _%id221920%_)) _%val221930%_))
         (_%proc221944%_ (let ((_%val221941%_ _%proc221923%_)) _%val221941%_)))
    (##fast-call
     __bind-method!__%
     _%klass221917%_
     _%id221933%_
     _%proc221944%_
     _%rebind?221926%_))
  (define hash-table::t
    (let* ((_%slots221882%_ '(table count free hash test seed lock))
           (_%slot-vector221884%_ (list->vector (cons '#f _%slots221882%_)))
           (_%slot-table221908%_
            (let ((_%slot-table221886%_
                   (let () (##fast-call make-symbolic-table__% '#f '0))))
              (for-each
               (lambda (_%slot221888%_ _%field221889%_)
                 (let ()
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table221886%_
                    _%slot221888%_
                    _%field221889%_))
                 (let ((__tmp226666
                        (let* ((_%sym221891%_ _%slot221888%_)
                               (_%sym221898%_
                                (let ((_%val221895%_ _%sym221891%_))
                                  (if (symbol? _%val221895%_)
                                      _%val221895%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (__raise-contract-violation
                                           'gerbil/runtime/hash
                                           '(symbol? val)
                                           _%val221895%_))
                                        '#!void)))))
                          (##fast-call __symbol->keyword _%sym221898%_))))
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table221886%_
                    __tmp226666
                    _%field221889%_)))
               _%slots221882%_
               (##iota (length _%slots221882%_) '1))
              _%slot-table221886%_))
           (_%flags221910%_
            (##fxior type-flag-extensible
                     type-flag-concrete
                     type-flag-id
                     class-type-flag-struct))
           (_%fields221912%_ '#())
           (_%properties221914%_
            (cons (cons 'direct-slots: _%slots221882%_) '((struct: . #t)))))
      (##structure
       class::t
       'hash-table::t
       'hash-table
       _%flags221910%_
       __table::t
       _%fields221912%_
       (cons object::t (cons t::t '()))
       _%slot-vector221884%_
       _%slot-table221908%_
       _%properties221914%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define gc-hash-table::t
    (let* ((_%slots221847%_ '(gcht immediate))
           (_%slot-vector221849%_ (list->vector (cons '#f _%slots221847%_)))
           (_%slot-table221873%_
            (let ((_%slot-table221851%_
                   (let () (##fast-call make-symbolic-table__% '#f '0))))
              (for-each
               (lambda (_%slot221853%_ _%field221854%_)
                 (let ()
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table221851%_
                    _%slot221853%_
                    _%field221854%_))
                 (let ((__tmp226667
                        (let* ((_%sym221856%_ _%slot221853%_)
                               (_%sym221863%_
                                (let ((_%val221860%_ _%sym221856%_))
                                  (if (symbol? _%val221860%_)
                                      _%val221860%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (__raise-contract-violation
                                           'gerbil/runtime/hash
                                           '(symbol? val)
                                           _%val221860%_))
                                        '#!void)))))
                          (##fast-call __symbol->keyword _%sym221863%_))))
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table221851%_
                    __tmp226667
                    _%field221854%_)))
               _%slots221847%_
               (##iota (length _%slots221847%_) '1))
              _%slot-table221851%_))
           (_%flags221875%_
            (##fxior type-flag-extensible
                     type-flag-concrete
                     type-flag-id
                     class-type-flag-struct))
           (_%fields221877%_ '#())
           (_%properties221879%_
            (cons (cons 'direct-slots: _%slots221847%_) '((struct: . #t)))))
      (##structure
       class::t
       'gc-hash-table::t
       'gc-hash-table
       _%flags221875%_
       __gc-table::t
       _%fields221877%_
       (cons object::t (cons t::t '()))
       _%slot-vector221849%_
       _%slot-table221873%_
       _%properties221879%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define locked-hash-table::t
    (let ((__tmp226669 (list))
          (__tmp226668
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'locked-hash-table::t
       'locked-hash-table
       __tmp226669
       '(table lock)
       __tmp226668
       '#f)))
  (define locked-hash-table?
    (let () (##fast-call __make-class-predicate locked-hash-table::t)))
  (define locked-hash-table-table
    (let ()
      (##fast-call __make-class-slot-accessor locked-hash-table::t 'table)))
  (define locked-hash-table-lock
    (let ()
      (##fast-call __make-class-slot-accessor locked-hash-table::t 'lock)))
  (define locked-hash-table-unchecked-table-set!
    (let ()
      (##fast-call __make-class-slot-mutator locked-hash-table::t 'table)))
  (define locked-hash-table-unchecked-lock-set!
    (let ()
      (##fast-call __make-class-slot-mutator locked-hash-table::t 'lock)))
  (define &locked-hash-table-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       locked-hash-table::t
       'table)))
  (define &locked-hash-table-lock
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       locked-hash-table::t
       'lock)))
  (define &locked-hash-table-unchecked-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       locked-hash-table::t
       'table)))
  (define &locked-hash-table-unchecked-lock-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       locked-hash-table::t
       'lock)))
  (define @contract-make-locked-hash-table-table-1
    (lambda (_%table221845%_)
      (##structure-instance-of? _%table221845%_ 'Table::template::t)))
  (define __make-locked-hash-table
    (lambda (_%table221790%_ _%lock221791%_)
      (let* ((_%table221800%_ _%table221790%_) (_%lock221805%_ _%lock221791%_))
        (##structure locked-hash-table::t _%table221800%_ _%lock221805%_))))
  (define make-locked-hash-table
    (lambda (_%table221737%_ _%lock221738%_)
      (if (##structure-instance-of? _%table221737%_ 'Table::template::t)
          (let ((_%lock221748%_
                 (let ((_g226564_ _%lock221738%_))
                   (if (##structure-direct-instance-of? _g226564_ 'Locker::t)
                       _g226564_
                       (let ()
                         (##fast-call
                          cast-adapt
                          Locker::interface
                          _g226564_))))))
            (__make-locked-hash-table _%table221737%_ _%lock221748%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               'gerbil/runtime/hash
               'Table::instance?
               _%table221737%_))
            '#!void))))
  (define @contract-locked-hash-table-table-set!-table-1
    (lambda (_%$obj221729%_ _%table221730%_)
      (let ((_%$obj221732%_ _%$obj221729%_))
        (##structure-instance-of? _%table221730%_ 'Table::template::t))))
  (define __locked-hash-table-table-set!
    (lambda (_%$obj221674%_ _%table221675%_)
      (let* ((_%$obj221684%_ _%$obj221674%_) (_%table221689%_ _%table221675%_))
        (##unchecked-structure-set!
         _%$obj221684%_
         _%table221689%_
         '1
         '#f
         '#f))))
  (define locked-hash-table-table-set!
    (lambda (_%$obj221617%_ _%table221618%_)
      (let ((_%$obj221631%_
             (let ((_%val221628%_ _%$obj221617%_))
               (if (##structure-direct-instance-of?
                    _%val221628%_
                    'locked-hash-table::t)
                   _%val221628%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        'gerbil/runtime/hash
                        '(locked-hash-table? val)
                        _%val221628%_))
                     '#!void)))))
        (if (##structure-instance-of? _%table221618%_ 'Table::template::t)
            (__locked-hash-table-table-set! _%$obj221631%_ _%table221618%_)
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/hash
                 'Table::instance?
                 _%table221618%_))
              '#!void)))))
  (define __locked-hash-table-lock-set!
    (lambda (_%$obj221592%_ _%lock221593%_)
      (let* ((_%$obj221602%_ _%$obj221592%_) (_%lock221607%_ _%lock221593%_))
        (##unchecked-structure-set!
         _%$obj221602%_
         _%lock221607%_
         '2
         '#f
         '#f))))
  (define locked-hash-table-lock-set!
    (lambda (_%$obj221562%_ _%lock221564%_)
      (let* ((_%$obj221577%_
              (let ((_%val221574%_ _%$obj221562%_))
                (if (##structure-direct-instance-of?
                     _%val221574%_
                     'locked-hash-table::t)
                    _%val221574%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/hash
                         '(locked-hash-table? val)
                         _%val221574%_))
                      '#!void))))
             (_%lock221582%_
              (let ((_g226565_ _%lock221564%_))
                (if (##structure-direct-instance-of? _g226565_ 'Locker::t)
                    _g226565_
                    (let ()
                      (##fast-call cast-adapt Locker::interface _g226565_))))))
        (__locked-hash-table-lock-set! _%$obj221577%_ _%lock221582%_))))
  (define eq-hash-table::t
    (let ((__tmp226671 (list hash-table::t))
          (__tmp226670 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'eq-hash-table::t
       'eq-hash-table
       __tmp226671
       '()
       __tmp226670
       '#f)))
  (define eq-hash-table?
    (let () (##fast-call __make-class-predicate eq-hash-table::t)))
  (define make-eq-hash-table
    (lambda _%$args221559%_
      (##apply make-instance eq-hash-table::t _%$args221559%_)))
  (define eqv-hash-table::t
    (let ((__tmp226673 (list hash-table::t))
          (__tmp226672 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'eqv-hash-table::t
       'eqv-hash-table
       __tmp226673
       '()
       __tmp226672
       '#f)))
  (define eqv-hash-table?
    (let () (##fast-call __make-class-predicate eqv-hash-table::t)))
  (define make-eqv-hash-table
    (lambda _%$args221556%_
      (##apply make-instance eqv-hash-table::t _%$args221556%_)))
  (define symbol-hash-table::t
    (let ((__tmp226675 (list hash-table::t))
          (__tmp226674 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'symbol-hash-table::t
       'symbol-hash-table
       __tmp226675
       '()
       __tmp226674
       '#f)))
  (define symbol-hash-table?
    (let () (##fast-call __make-class-predicate symbol-hash-table::t)))
  (define make-symbol-hash-table
    (lambda _%$args221553%_
      (##apply make-instance symbol-hash-table::t _%$args221553%_)))
  (define string-hash-table::t
    (let ((__tmp226677 (list hash-table::t))
          (__tmp226676 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'string-hash-table::t
       'string-hash-table
       __tmp226677
       '()
       __tmp226676
       '#f)))
  (define string-hash-table?
    (let () (##fast-call __make-class-predicate string-hash-table::t)))
  (define make-string-hash-table
    (lambda _%$args221550%_
      (##apply make-instance string-hash-table::t _%$args221550%_)))
  (define immediate-hash-table::t
    (let ((__tmp226679 (list hash-table::t))
          (__tmp226678 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'immediate-hash-table::t
       'immediate-hash-table
       __tmp226679
       '()
       __tmp226678
       '#f)))
  (define immediate-hash-table?
    (let () (##fast-call __make-class-predicate immediate-hash-table::t)))
  (define make-immediate-hash-table
    (lambda _%$args221547%_
      (##apply make-instance immediate-hash-table::t _%$args221547%_)))
  (let* ((_%klass221516%_ hash-table::t)
         (_%id221519%_ 'Table::template::ref)
         (_%proc221522%_ raw-table-ref)
         (_%rebind?221525%_ '#f)
         (_%id221532%_ (let ((_%val221529%_ _%id221519%_)) _%val221529%_))
         (_%proc221543%_ (let ((_%val221540%_ _%proc221522%_)) _%val221540%_)))
    (##fast-call
     __bind-method!__%
     _%klass221516%_
     _%id221532%_
     _%proc221543%_
     _%rebind?221525%_))
  (let* ((_%klass221485%_ hash-table::t)
         (_%id221488%_ 'Table::template::set!)
         (_%proc221491%_ raw-table-set!)
         (_%rebind?221494%_ '#f)
         (_%id221501%_ (let ((_%val221498%_ _%id221488%_)) _%val221498%_))
         (_%proc221512%_ (let ((_%val221509%_ _%proc221491%_)) _%val221509%_)))
    (##fast-call
     __bind-method!__%
     _%klass221485%_
     _%id221501%_
     _%proc221512%_
     _%rebind?221494%_))
  (let* ((_%klass221454%_ hash-table::t)
         (_%id221457%_ 'Table::template::update!)
         (_%proc221460%_ raw-table-update!)
         (_%rebind?221463%_ '#f)
         (_%id221470%_ (let ((_%val221467%_ _%id221457%_)) _%val221467%_))
         (_%proc221481%_ (let ((_%val221478%_ _%proc221460%_)) _%val221478%_)))
    (##fast-call
     __bind-method!__%
     _%klass221454%_
     _%id221470%_
     _%proc221481%_
     _%rebind?221463%_))
  (let* ((_%klass221423%_ hash-table::t)
         (_%id221426%_ 'Table::template::delete!)
         (_%proc221429%_ raw-table-delete!)
         (_%rebind?221432%_ '#f)
         (_%id221439%_ (let ((_%val221436%_ _%id221426%_)) _%val221436%_))
         (_%proc221450%_ (let ((_%val221447%_ _%proc221429%_)) _%val221447%_)))
    (##fast-call
     __bind-method!__%
     _%klass221423%_
     _%id221439%_
     _%proc221450%_
     _%rebind?221432%_))
  (let* ((_%klass221392%_ hash-table::t)
         (_%id221395%_ 'Table::template::for-each)
         (_%proc221398%_ raw-table-for-each)
         (_%rebind?221401%_ '#f)
         (_%id221408%_ (let ((_%val221405%_ _%id221395%_)) _%val221405%_))
         (_%proc221419%_ (let ((_%val221416%_ _%proc221398%_)) _%val221416%_)))
    (##fast-call
     __bind-method!__%
     _%klass221392%_
     _%id221408%_
     _%proc221419%_
     _%rebind?221401%_))
  (let* ((_%klass221361%_ hash-table::t)
         (_%id221364%_ 'Table::template::length)
         (_%proc221367%_ &raw-table-count)
         (_%rebind?221370%_ '#f)
         (_%id221377%_ (let ((_%val221374%_ _%id221364%_)) _%val221374%_))
         (_%proc221388%_ (let ((_%val221385%_ _%proc221367%_)) _%val221385%_)))
    (##fast-call
     __bind-method!__%
     _%klass221361%_
     _%id221377%_
     _%proc221388%_
     _%rebind?221370%_))
  (let* ((_%klass221330%_ hash-table::t)
         (_%id221333%_ 'Table::template::copy)
         (_%proc221336%_ raw-table-copy)
         (_%rebind?221339%_ '#f)
         (_%id221346%_ (let ((_%val221343%_ _%id221333%_)) _%val221343%_))
         (_%proc221357%_ (let ((_%val221354%_ _%proc221336%_)) _%val221354%_)))
    (##fast-call
     __bind-method!__%
     _%klass221330%_
     _%id221346%_
     _%proc221357%_
     _%rebind?221339%_))
  (let* ((_%klass221299%_ hash-table::t)
         (_%id221302%_ 'Table::template::new)
         (_%proc221305%_ raw-table-new)
         (_%rebind?221308%_ '#f)
         (_%id221315%_ (let ((_%val221312%_ _%id221302%_)) _%val221312%_))
         (_%proc221326%_ (let ((_%val221323%_ _%proc221305%_)) _%val221323%_)))
    (##fast-call
     __bind-method!__%
     _%klass221299%_
     _%id221315%_
     _%proc221326%_
     _%rebind?221308%_))
  (let* ((_%klass221268%_ hash-table::t)
         (_%id221271%_ 'Table::template::clear!)
         (_%proc221274%_ raw-table-clear!)
         (_%rebind?221277%_ '#f)
         (_%id221284%_ (let ((_%val221281%_ _%id221271%_)) _%val221281%_))
         (_%proc221295%_ (let ((_%val221292%_ _%proc221274%_)) _%val221292%_)))
    (##fast-call
     __bind-method!__%
     _%klass221268%_
     _%id221284%_
     _%proc221295%_
     _%rebind?221277%_))
  (let* ((_%klass221237%_ eq-hash-table::t)
         (_%id221240%_ 'Table::template::ref)
         (_%proc221243%_ eq-table-ref)
         (_%rebind?221246%_ '#f)
         (_%id221253%_ (let ((_%val221250%_ _%id221240%_)) _%val221250%_))
         (_%proc221264%_ (let ((_%val221261%_ _%proc221243%_)) _%val221261%_)))
    (##fast-call
     __bind-method!__%
     _%klass221237%_
     _%id221253%_
     _%proc221264%_
     _%rebind?221246%_))
  (let* ((_%klass221206%_ eq-hash-table::t)
         (_%id221209%_ 'Table::template::set!)
         (_%proc221212%_ eq-table-set!)
         (_%rebind?221215%_ '#f)
         (_%id221222%_ (let ((_%val221219%_ _%id221209%_)) _%val221219%_))
         (_%proc221233%_ (let ((_%val221230%_ _%proc221212%_)) _%val221230%_)))
    (##fast-call
     __bind-method!__%
     _%klass221206%_
     _%id221222%_
     _%proc221233%_
     _%rebind?221215%_))
  (let* ((_%klass221175%_ eq-hash-table::t)
         (_%id221178%_ 'Table::template::update!)
         (_%proc221181%_ eq-table-update!)
         (_%rebind?221184%_ '#f)
         (_%id221191%_ (let ((_%val221188%_ _%id221178%_)) _%val221188%_))
         (_%proc221202%_ (let ((_%val221199%_ _%proc221181%_)) _%val221199%_)))
    (##fast-call
     __bind-method!__%
     _%klass221175%_
     _%id221191%_
     _%proc221202%_
     _%rebind?221184%_))
  (let* ((_%klass221144%_ eq-hash-table::t)
         (_%id221147%_ 'Table::template::delete!)
         (_%proc221150%_ eq-table-delete!)
         (_%rebind?221153%_ '#f)
         (_%id221160%_ (let ((_%val221157%_ _%id221147%_)) _%val221157%_))
         (_%proc221171%_ (let ((_%val221168%_ _%proc221150%_)) _%val221168%_)))
    (##fast-call
     __bind-method!__%
     _%klass221144%_
     _%id221160%_
     _%proc221171%_
     _%rebind?221153%_))
  (let* ((_%klass221113%_ eqv-hash-table::t)
         (_%id221116%_ 'Table::template::ref)
         (_%proc221119%_ eqv-table-ref)
         (_%rebind?221122%_ '#f)
         (_%id221129%_ (let ((_%val221126%_ _%id221116%_)) _%val221126%_))
         (_%proc221140%_ (let ((_%val221137%_ _%proc221119%_)) _%val221137%_)))
    (##fast-call
     __bind-method!__%
     _%klass221113%_
     _%id221129%_
     _%proc221140%_
     _%rebind?221122%_))
  (let* ((_%klass221082%_ eqv-hash-table::t)
         (_%id221085%_ 'Table::template::set!)
         (_%proc221088%_ eqv-table-set!)
         (_%rebind?221091%_ '#f)
         (_%id221098%_ (let ((_%val221095%_ _%id221085%_)) _%val221095%_))
         (_%proc221109%_ (let ((_%val221106%_ _%proc221088%_)) _%val221106%_)))
    (##fast-call
     __bind-method!__%
     _%klass221082%_
     _%id221098%_
     _%proc221109%_
     _%rebind?221091%_))
  (let* ((_%klass221051%_ eqv-hash-table::t)
         (_%id221054%_ 'Table::template::update!)
         (_%proc221057%_ eqv-table-update!)
         (_%rebind?221060%_ '#f)
         (_%id221067%_ (let ((_%val221064%_ _%id221054%_)) _%val221064%_))
         (_%proc221078%_ (let ((_%val221075%_ _%proc221057%_)) _%val221075%_)))
    (##fast-call
     __bind-method!__%
     _%klass221051%_
     _%id221067%_
     _%proc221078%_
     _%rebind?221060%_))
  (let* ((_%klass221020%_ eqv-hash-table::t)
         (_%id221023%_ 'Table::template::delete!)
         (_%proc221026%_ eqv-table-delete!)
         (_%rebind?221029%_ '#f)
         (_%id221036%_ (let ((_%val221033%_ _%id221023%_)) _%val221033%_))
         (_%proc221047%_ (let ((_%val221044%_ _%proc221026%_)) _%val221044%_)))
    (##fast-call
     __bind-method!__%
     _%klass221020%_
     _%id221036%_
     _%proc221047%_
     _%rebind?221029%_))
  (let* ((_%klass220989%_ symbol-hash-table::t)
         (_%id220992%_ 'Table::template::ref)
         (_%proc220995%_ symbolic-table-ref)
         (_%rebind?220998%_ '#f)
         (_%id221005%_ (let ((_%val221002%_ _%id220992%_)) _%val221002%_))
         (_%proc221016%_ (let ((_%val221013%_ _%proc220995%_)) _%val221013%_)))
    (##fast-call
     __bind-method!__%
     _%klass220989%_
     _%id221005%_
     _%proc221016%_
     _%rebind?220998%_))
  (let* ((_%klass220958%_ symbol-hash-table::t)
         (_%id220961%_ 'Table::template::set!)
         (_%proc220964%_ symbolic-table-set!)
         (_%rebind?220967%_ '#f)
         (_%id220974%_ (let ((_%val220971%_ _%id220961%_)) _%val220971%_))
         (_%proc220985%_ (let ((_%val220982%_ _%proc220964%_)) _%val220982%_)))
    (##fast-call
     __bind-method!__%
     _%klass220958%_
     _%id220974%_
     _%proc220985%_
     _%rebind?220967%_))
  (let* ((_%klass220927%_ symbol-hash-table::t)
         (_%id220930%_ 'Table::template::update!)
         (_%proc220933%_ symbolic-table-update!)
         (_%rebind?220936%_ '#f)
         (_%id220943%_ (let ((_%val220940%_ _%id220930%_)) _%val220940%_))
         (_%proc220954%_ (let ((_%val220951%_ _%proc220933%_)) _%val220951%_)))
    (##fast-call
     __bind-method!__%
     _%klass220927%_
     _%id220943%_
     _%proc220954%_
     _%rebind?220936%_))
  (let* ((_%klass220896%_ symbol-hash-table::t)
         (_%id220899%_ 'Table::template::delete!)
         (_%proc220902%_ symbolic-table-delete!)
         (_%rebind?220905%_ '#f)
         (_%id220912%_ (let ((_%val220909%_ _%id220899%_)) _%val220909%_))
         (_%proc220923%_ (let ((_%val220920%_ _%proc220902%_)) _%val220920%_)))
    (##fast-call
     __bind-method!__%
     _%klass220896%_
     _%id220912%_
     _%proc220923%_
     _%rebind?220905%_))
  (let* ((_%klass220865%_ string-hash-table::t)
         (_%id220868%_ 'Table::template::ref)
         (_%proc220871%_ string-table-ref)
         (_%rebind?220874%_ '#f)
         (_%id220881%_ (let ((_%val220878%_ _%id220868%_)) _%val220878%_))
         (_%proc220892%_ (let ((_%val220889%_ _%proc220871%_)) _%val220889%_)))
    (##fast-call
     __bind-method!__%
     _%klass220865%_
     _%id220881%_
     _%proc220892%_
     _%rebind?220874%_))
  (let* ((_%klass220834%_ string-hash-table::t)
         (_%id220837%_ 'Table::template::set!)
         (_%proc220840%_ string-table-set!)
         (_%rebind?220843%_ '#f)
         (_%id220850%_ (let ((_%val220847%_ _%id220837%_)) _%val220847%_))
         (_%proc220861%_ (let ((_%val220858%_ _%proc220840%_)) _%val220858%_)))
    (##fast-call
     __bind-method!__%
     _%klass220834%_
     _%id220850%_
     _%proc220861%_
     _%rebind?220843%_))
  (let* ((_%klass220803%_ string-hash-table::t)
         (_%id220806%_ 'Table::template::update!)
         (_%proc220809%_ string-table-update!)
         (_%rebind?220812%_ '#f)
         (_%id220819%_ (let ((_%val220816%_ _%id220806%_)) _%val220816%_))
         (_%proc220830%_ (let ((_%val220827%_ _%proc220809%_)) _%val220827%_)))
    (##fast-call
     __bind-method!__%
     _%klass220803%_
     _%id220819%_
     _%proc220830%_
     _%rebind?220812%_))
  (let* ((_%klass220772%_ string-hash-table::t)
         (_%id220775%_ 'Table::template::delete!)
         (_%proc220778%_ string-table-delete!)
         (_%rebind?220781%_ '#f)
         (_%id220788%_ (let ((_%val220785%_ _%id220775%_)) _%val220785%_))
         (_%proc220799%_ (let ((_%val220796%_ _%proc220778%_)) _%val220796%_)))
    (##fast-call
     __bind-method!__%
     _%klass220772%_
     _%id220788%_
     _%proc220799%_
     _%rebind?220781%_))
  (let* ((_%klass220741%_ immediate-hash-table::t)
         (_%id220744%_ 'Table::template::ref)
         (_%proc220747%_ immediate-table-ref)
         (_%rebind?220750%_ '#f)
         (_%id220757%_ (let ((_%val220754%_ _%id220744%_)) _%val220754%_))
         (_%proc220768%_ (let ((_%val220765%_ _%proc220747%_)) _%val220765%_)))
    (##fast-call
     __bind-method!__%
     _%klass220741%_
     _%id220757%_
     _%proc220768%_
     _%rebind?220750%_))
  (let* ((_%klass220710%_ immediate-hash-table::t)
         (_%id220713%_ 'Table::template::set!)
         (_%proc220716%_ immediate-table-set!)
         (_%rebind?220719%_ '#f)
         (_%id220726%_ (let ((_%val220723%_ _%id220713%_)) _%val220723%_))
         (_%proc220737%_ (let ((_%val220734%_ _%proc220716%_)) _%val220734%_)))
    (##fast-call
     __bind-method!__%
     _%klass220710%_
     _%id220726%_
     _%proc220737%_
     _%rebind?220719%_))
  (let* ((_%klass220679%_ immediate-hash-table::t)
         (_%id220682%_ 'Table::template::update!)
         (_%proc220685%_ immediate-table-update!)
         (_%rebind?220688%_ '#f)
         (_%id220695%_ (let ((_%val220692%_ _%id220682%_)) _%val220692%_))
         (_%proc220706%_ (let ((_%val220703%_ _%proc220685%_)) _%val220703%_)))
    (##fast-call
     __bind-method!__%
     _%klass220679%_
     _%id220695%_
     _%proc220706%_
     _%rebind?220688%_))
  (let* ((_%klass220648%_ immediate-hash-table::t)
         (_%id220651%_ 'Table::template::delete!)
         (_%proc220654%_ immediate-table-delete!)
         (_%rebind?220657%_ '#f)
         (_%id220664%_ (let ((_%val220661%_ _%id220651%_)) _%val220661%_))
         (_%proc220675%_ (let ((_%val220672%_ _%proc220654%_)) _%val220672%_)))
    (##fast-call
     __bind-method!__%
     _%klass220648%_
     _%id220664%_
     _%proc220675%_
     _%rebind?220657%_))
  (let* ((_%klass220617%_ gc-hash-table::t)
         (_%id220620%_ 'Table::template::ref)
         (_%proc220623%_ gc-table-ref)
         (_%rebind?220626%_ '#f)
         (_%id220633%_ (let ((_%val220630%_ _%id220620%_)) _%val220630%_))
         (_%proc220644%_ (let ((_%val220641%_ _%proc220623%_)) _%val220641%_)))
    (##fast-call
     __bind-method!__%
     _%klass220617%_
     _%id220633%_
     _%proc220644%_
     _%rebind?220626%_))
  (let* ((_%klass220586%_ gc-hash-table::t)
         (_%id220589%_ 'Table::template::set!)
         (_%proc220592%_ gc-table-set!)
         (_%rebind?220595%_ '#f)
         (_%id220602%_ (let ((_%val220599%_ _%id220589%_)) _%val220599%_))
         (_%proc220613%_ (let ((_%val220610%_ _%proc220592%_)) _%val220610%_)))
    (##fast-call
     __bind-method!__%
     _%klass220586%_
     _%id220602%_
     _%proc220613%_
     _%rebind?220595%_))
  (let* ((_%klass220555%_ gc-hash-table::t)
         (_%id220558%_ 'Table::template::update!)
         (_%proc220561%_ gc-table-update!)
         (_%rebind?220564%_ '#f)
         (_%id220571%_ (let ((_%val220568%_ _%id220558%_)) _%val220568%_))
         (_%proc220582%_ (let ((_%val220579%_ _%proc220561%_)) _%val220579%_)))
    (##fast-call
     __bind-method!__%
     _%klass220555%_
     _%id220571%_
     _%proc220582%_
     _%rebind?220564%_))
  (let* ((_%klass220524%_ gc-hash-table::t)
         (_%id220527%_ 'Table::template::delete!)
         (_%proc220530%_ gc-table-delete!)
         (_%rebind?220533%_ '#f)
         (_%id220540%_ (let ((_%val220537%_ _%id220527%_)) _%val220537%_))
         (_%proc220551%_ (let ((_%val220548%_ _%proc220530%_)) _%val220548%_)))
    (##fast-call
     __bind-method!__%
     _%klass220524%_
     _%id220540%_
     _%proc220551%_
     _%rebind?220533%_))
  (let* ((_%klass220493%_ gc-hash-table::t)
         (_%id220496%_ 'Table::template::for-each)
         (_%proc220499%_ gc-table-for-each)
         (_%rebind?220502%_ '#f)
         (_%id220509%_ (let ((_%val220506%_ _%id220496%_)) _%val220506%_))
         (_%proc220520%_ (let ((_%val220517%_ _%proc220499%_)) _%val220517%_)))
    (##fast-call
     __bind-method!__%
     _%klass220493%_
     _%id220509%_
     _%proc220520%_
     _%rebind?220502%_))
  (let* ((_%klass220462%_ gc-hash-table::t)
         (_%id220465%_ 'Table::template::length)
         (_%proc220468%_ gc-table-length)
         (_%rebind?220471%_ '#f)
         (_%id220478%_ (let ((_%val220475%_ _%id220465%_)) _%val220475%_))
         (_%proc220489%_ (let ((_%val220486%_ _%proc220468%_)) _%val220486%_)))
    (##fast-call
     __bind-method!__%
     _%klass220462%_
     _%id220478%_
     _%proc220489%_
     _%rebind?220471%_))
  (let* ((_%klass220431%_ gc-hash-table::t)
         (_%id220434%_ 'Table::template::copy)
         (_%proc220437%_ gc-table-copy)
         (_%rebind?220440%_ '#f)
         (_%id220447%_ (let ((_%val220444%_ _%id220434%_)) _%val220444%_))
         (_%proc220458%_ (let ((_%val220455%_ _%proc220437%_)) _%val220455%_)))
    (##fast-call
     __bind-method!__%
     _%klass220431%_
     _%id220447%_
     _%proc220458%_
     _%rebind?220440%_))
  (let* ((_%klass220400%_ gc-hash-table::t)
         (_%id220403%_ 'Table::template::new)
         (_%proc220406%_ gc-table-new)
         (_%rebind?220409%_ '#f)
         (_%id220416%_ (let ((_%val220413%_ _%id220403%_)) _%val220413%_))
         (_%proc220427%_ (let ((_%val220424%_ _%proc220406%_)) _%val220424%_)))
    (##fast-call
     __bind-method!__%
     _%klass220400%_
     _%id220416%_
     _%proc220427%_
     _%rebind?220409%_))
  (let* ((_%klass220369%_ gc-hash-table::t)
         (_%id220372%_ 'Table::template::clear!)
         (_%proc220375%_ gc-table-clear!)
         (_%rebind?220378%_ '#f)
         (_%id220385%_ (let ((_%val220382%_ _%id220372%_)) _%val220382%_))
         (_%proc220396%_ (let ((_%val220393%_ _%proc220375%_)) _%val220393%_)))
    (##fast-call
     __bind-method!__%
     _%klass220369%_
     _%id220385%_
     _%proc220396%_
     _%rebind?220378%_))
  (define hash-table? Table::instance?)
  (define is-hash-table?
    (lambda (_%obj220364%_)
      (let ((_%$e220366%_
             (##structure-instance-of? _%obj220364%_ 'Table::template::t)))
        (if _%$e220366%_
            _%$e220366%_
            (let ()
              (declare (not safe))
              (is-Table::template? _%obj220364%_))))))
  (define __locked-table-ref
    (lambda (_%self220286%_ _%key220287%_ _%default220288%_)
      (let* ((_%self220298%_ _%self220286%_)
             (_%key220303%_ _%key220287%_)
             (_%default220306%_ _%default220288%_)
             (_%lock220317%_
              (##unchecked-structure-ref _%self220298%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self210012220323%_ _%lock220317%_))
             (declare (not safe))
             (let ((_%$%object220326220331%_
                    (##unchecked-structure-ref
                     _%$%self210012220323%_
                     '1
                     '#f
                     'read-lock!))
                   (_%$%method220327220332%_
                    (##unchecked-structure-ref
                     _%$%self210012220323%_
                     '2
                     '#f
                     'read-lock!)))
               (_%$%method220327220332%_ _%$%object220326220331%_))))
         (lambda ()
           (let* ((_%$%self209522220335%_
                   (##unchecked-structure-ref _%self220298%_ '1 '#f '#f))
                  (_%key220338%_ _%key220303%_)
                  (_%default220341%_ _%default220306%_))
             (declare (not safe))
             (let ((_%$%object220344220349%_
                    (##unchecked-structure-ref
                     _%$%self209522220335%_
                     '1
                     '#f
                     'ref))
                   (_%$%method220345220350%_
                    (##unchecked-structure-ref
                     _%$%self209522220335%_
                     '8
                     '#f
                     'ref)))
               (_%$%method220345220350%_
                _%$%object220344220349%_
                _%key220338%_
                _%default220341%_))))
         (lambda ()
           (let ((_%$%self210017220353%_ _%lock220317%_))
             (declare (not safe))
             (let ((_%$%object220356220361%_
                    (##unchecked-structure-ref
                     _%$%self210017220353%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%$%method220357220362%_
                    (##unchecked-structure-ref
                     _%$%self210017220353%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%$%method220357220362%_ _%$%object220356220361%_))))))))
  (define locked-table-ref
    (lambda (_%self220252%_ _%key220253%_ _%default220254%_)
      (let* ((_%self220264%_ _%self220252%_)
             (_%key220269%_ _%key220253%_)
             (_%default220272%_ _%default220254%_))
        (declare (not safe))
        (__locked-table-ref _%self220264%_ _%key220269%_ _%default220272%_))))
  (define locked-hash-table::Table::template::ref locked-table-ref)
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::ref
     locked-hash-table::Table::template::ref
     '#f))
  (define _%gerbil/runtime/hash:locked-hash-table::Table::template::set!-37%_
    (lambda (_%self220047%_ _%key220048%_ _%value220049%_)
      (let* ((_%self220059%_ _%self220047%_)
             (_%key220064%_ _%key220048%_)
             (_%value220067%_ _%value220049%_)
             (_%lock220078%_
              (##unchecked-structure-ref _%self220059%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self210022220085%_ _%lock220078%_))
             (declare (not safe))
             (let ((_%$%object220088220093%_
                    (##unchecked-structure-ref
                     _%$%self210022220085%_
                     '1
                     '#f
                     'write-lock!))
                   (_%$%method220089220094%_
                    (##unchecked-structure-ref
                     _%$%self210022220085%_
                     '4
                     '#f
                     'write-lock!)))
               (_%$%method220089220094%_ _%$%object220088220093%_))))
         (lambda ()
           (let* ((_%$%self209527220097%_
                   (##unchecked-structure-ref _%self220059%_ '1 '#f '#f))
                  (_%key220100%_ _%key220064%_)
                  (_%value220103%_ _%value220067%_))
             (declare (not safe))
             (let ((_%$%object220106220111%_
                    (##unchecked-structure-ref
                     _%$%self209527220097%_
                     '1
                     '#f
                     'set!))
                   (_%$%method220107220112%_
                    (##unchecked-structure-ref
                     _%$%self209527220097%_
                     '9
                     '#f
                     'set!)))
               (_%$%method220107220112%_
                _%$%object220106220111%_
                _%key220100%_
                _%value220103%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self210027220115%_ _%lock220078%_))
             (declare (not safe))
             (let ((_%$%object220118220123%_
                    (##unchecked-structure-ref
                     _%$%self210027220115%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%$%method220119220124%_
                    (##unchecked-structure-ref
                     _%$%self210027220115%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%$%method220119220124%_ _%$%object220118220123%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::set!
     _%gerbil/runtime/hash:locked-hash-table::Table::template::set!-37%_
     '#f))
  (define _%gerbil/runtime/hash:locked-hash-table::Table::template::update!-38%_
    (lambda (_%self219838%_ _%key219839%_ _%update219840%_ _%default219841%_)
      (let* ((_%self219851%_ _%self219838%_)
             (_%key219856%_ _%key219839%_)
             (_%update219859%_ _%update219840%_)
             (_%default219862%_ _%default219841%_)
             (_%lock219873%_
              (##unchecked-structure-ref _%self219851%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self210022219880%_ _%lock219873%_))
             (declare (not safe))
             (let ((_%$%object219883219888%_
                    (##unchecked-structure-ref
                     _%$%self210022219880%_
                     '1
                     '#f
                     'write-lock!))
                   (_%$%method219884219889%_
                    (##unchecked-structure-ref
                     _%$%self210022219880%_
                     '4
                     '#f
                     'write-lock!)))
               (_%$%method219884219889%_ _%$%object219883219888%_))))
         (lambda ()
           (let* ((_%$%self209532219892%_
                   (##unchecked-structure-ref _%self219851%_ '1 '#f '#f))
                  (_%key219895%_ _%key219856%_)
                  (_%proc219898%_ _%update219859%_)
                  (_%default219901%_ _%default219862%_))
             (declare (not safe))
             (let ((_%$%object219904219909%_
                    (##unchecked-structure-ref
                     _%$%self209532219892%_
                     '1
                     '#f
                     'update!))
                   (_%$%method219905219910%_
                    (##unchecked-structure-ref
                     _%$%self209532219892%_
                     '10
                     '#f
                     'update!)))
               (_%$%method219905219910%_
                _%$%object219904219909%_
                _%key219895%_
                _%proc219898%_
                _%default219901%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self210027219913%_ _%lock219873%_))
             (declare (not safe))
             (let ((_%$%object219916219921%_
                    (##unchecked-structure-ref
                     _%$%self210027219913%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%$%method219917219922%_
                    (##unchecked-structure-ref
                     _%$%self210027219913%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%$%method219917219922%_ _%$%object219916219921%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::update!
     _%gerbil/runtime/hash:locked-hash-table::Table::template::update!-38%_
     '#f))
  (define _%gerbil/runtime/hash:locked-hash-table::Table::template::delete!-39%_
    (lambda (_%self219643%_ _%key219644%_)
      (let* ((_%self219654%_ _%self219643%_)
             (_%key219659%_ _%key219644%_)
             (_%lock219670%_
              (##unchecked-structure-ref _%self219654%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self210022219677%_ _%lock219670%_))
             (declare (not safe))
             (let ((_%$%object219680219685%_
                    (##unchecked-structure-ref
                     _%$%self210022219677%_
                     '1
                     '#f
                     'write-lock!))
                   (_%$%method219681219686%_
                    (##unchecked-structure-ref
                     _%$%self210022219677%_
                     '4
                     '#f
                     'write-lock!)))
               (_%$%method219681219686%_ _%$%object219680219685%_))))
         (lambda ()
           (let* ((_%$%self209502219689%_
                   (##unchecked-structure-ref _%self219654%_ '1 '#f '#f))
                  (_%key219692%_ _%key219659%_))
             (declare (not safe))
             (let ((_%$%object219695219700%_
                    (##unchecked-structure-ref
                     _%$%self209502219689%_
                     '1
                     '#f
                     'delete!))
                   (_%$%method219696219701%_
                    (##unchecked-structure-ref
                     _%$%self209502219689%_
                     '4
                     '#f
                     'delete!)))
               (_%$%method219696219701%_
                _%$%object219695219700%_
                _%key219692%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self210027219704%_ _%lock219670%_))
             (declare (not safe))
             (let ((_%$%object219707219712%_
                    (##unchecked-structure-ref
                     _%$%self210027219704%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%$%method219708219713%_
                    (##unchecked-structure-ref
                     _%$%self210027219704%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%$%method219708219713%_ _%$%object219707219712%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::delete!
     _%gerbil/runtime/hash:locked-hash-table::Table::template::delete!-39%_
     '#f))
  (define _%gerbil/runtime/hash:locked-hash-table::Table::template::for-each-40%_
    (lambda (_%self219448%_ _%proc219449%_)
      (let* ((_%self219459%_ _%self219448%_)
             (_%proc219464%_ _%proc219449%_)
             (_%lock219475%_
              (##unchecked-structure-ref _%self219459%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self210012219482%_ _%lock219475%_))
             (declare (not safe))
             (let ((_%$%object219485219490%_
                    (##unchecked-structure-ref
                     _%$%self210012219482%_
                     '1
                     '#f
                     'read-lock!))
                   (_%$%method219486219491%_
                    (##unchecked-structure-ref
                     _%$%self210012219482%_
                     '2
                     '#f
                     'read-lock!)))
               (_%$%method219486219491%_ _%$%object219485219490%_))))
         (lambda ()
           (let* ((_%$%self209507219494%_
                   (##unchecked-structure-ref _%self219459%_ '1 '#f '#f))
                  (_%proc219497%_ _%proc219464%_))
             (declare (not safe))
             (let ((_%$%object219500219505%_
                    (##unchecked-structure-ref
                     _%$%self209507219494%_
                     '1
                     '#f
                     'for-each))
                   (_%$%method219501219506%_
                    (##unchecked-structure-ref
                     _%$%self209507219494%_
                     '5
                     '#f
                     'for-each)))
               (_%$%method219501219506%_
                _%$%object219500219505%_
                _%proc219497%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self210017219509%_ _%lock219475%_))
             (declare (not safe))
             (let ((_%$%object219512219517%_
                    (##unchecked-structure-ref
                     _%$%self210017219509%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%$%method219513219518%_
                    (##unchecked-structure-ref
                     _%$%self210017219509%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%$%method219513219518%_ _%$%object219512219517%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::for-each
     _%gerbil/runtime/hash:locked-hash-table::Table::template::for-each-40%_
     '#f))
  (define _%gerbil/runtime/hash:locked-hash-table::Table::template::length-41%_
    (lambda (_%self219260%_)
      (let* ((_%self219270%_ _%self219260%_)
             (_%lock219283%_
              (##unchecked-structure-ref _%self219270%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self210012219290%_ _%lock219283%_))
             (declare (not safe))
             (let ((_%$%object219293219298%_
                    (##unchecked-structure-ref
                     _%$%self210012219290%_
                     '1
                     '#f
                     'read-lock!))
                   (_%$%method219294219299%_
                    (##unchecked-structure-ref
                     _%$%self210012219290%_
                     '2
                     '#f
                     'read-lock!)))
               (_%$%method219294219299%_ _%$%object219293219298%_))))
         (lambda ()
           (let ((_%$%self209512219302%_
                  (##unchecked-structure-ref _%self219270%_ '1 '#f '#f)))
             (declare (not safe))
             (let ((_%$%object219305219310%_
                    (##unchecked-structure-ref
                     _%$%self209512219302%_
                     '1
                     '#f
                     'length))
                   (_%$%method219306219311%_
                    (##unchecked-structure-ref
                     _%$%self209512219302%_
                     '6
                     '#f
                     'length)))
               (_%$%method219306219311%_ _%$%object219305219310%_))))
         (lambda ()
           (let ((_%$%self210017219314%_ _%lock219283%_))
             (declare (not safe))
             (let ((_%$%object219317219322%_
                    (##unchecked-structure-ref
                     _%$%self210017219314%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%$%method219318219323%_
                    (##unchecked-structure-ref
                     _%$%self210017219314%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%$%method219318219323%_ _%$%object219317219322%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::length
     _%gerbil/runtime/hash:locked-hash-table::Table::template::length-41%_
     '#f))
  (define _%gerbil/runtime/hash:locked-hash-table::Table::template::copy-42%_
    (lambda (_%self219066%_)
      (let* ((_%self219076%_ _%self219066%_)
             (_%lock219089%_
              (##unchecked-structure-ref _%self219076%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self210012219096%_ _%lock219089%_))
             (declare (not safe))
             (let ((_%$%object219099219104%_
                    (##unchecked-structure-ref
                     _%$%self210012219096%_
                     '1
                     '#f
                     'read-lock!))
                   (_%$%method219100219105%_
                    (##unchecked-structure-ref
                     _%$%self210012219096%_
                     '2
                     '#f
                     'read-lock!)))
               (_%$%method219100219105%_ _%$%object219099219104%_))))
         (lambda ()
           (let* ((_%table219108%_
                   (let ((__tmp226680
                          (##unchecked-structure-ref
                           _%self219076%_
                           '1
                           '#f
                           '#f)))
                     (declare (not safe))
                     (__hash-copy __tmp226680)))
                  (_%lock219111%_
                   (##unchecked-structure-ref _%self219076%_ '2 '#f '#f)))
             (if (##structure-instance-of? _%table219108%_ 'Table::template::t)
                 (let ((_%lock219116%_ _%lock219111%_))
                   (__make-locked-hash-table _%table219108%_ _%lock219116%_))
                 (begin
                   (let ()
                     (declare (not safe))
                     (__raise-contract-violation
                      'gerbil/runtime/hash
                      'Table::instance?
                      _%table219108%_))
                   '#!void))))
         (lambda ()
           (let ((_%$%self210017219126%_ _%lock219089%_))
             (declare (not safe))
             (let ((_%$%object219129219134%_
                    (##unchecked-structure-ref
                     _%$%self210017219126%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%$%method219130219135%_
                    (##unchecked-structure-ref
                     _%$%self210017219126%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%$%method219130219135%_ _%$%object219129219134%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::copy
     _%gerbil/runtime/hash:locked-hash-table::Table::template::copy-42%_
     '#f))
  (define _%gerbil/runtime/hash:locked-hash-table::Table::template::new-43%_
    (lambda (_%self218837%_ _%size-hint218838%_)
      (let* ((_%self218848%_ _%self218837%_)
             (_%size-hint218853%_ _%size-hint218838%_)
             (_%lock218864%_
              (##unchecked-structure-ref _%self218848%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self210012218871%_ _%lock218864%_))
             (declare (not safe))
             (let ((_%$%object218874218879%_
                    (##unchecked-structure-ref
                     _%$%self210012218871%_
                     '1
                     '#f
                     'read-lock!))
                   (_%$%method218875218880%_
                    (##unchecked-structure-ref
                     _%$%self210012218871%_
                     '2
                     '#f
                     'read-lock!)))
               (_%$%method218875218880%_ _%$%object218874218879%_))))
         (lambda ()
           (let* ((_%table218915%_
                   (let* ((_%exemplar218883%_
                           (##unchecked-structure-ref
                            _%self218848%_
                            '1
                            '#f
                            '#f))
                          (_%obj218900%_
                           (let* ((_%$%self209517218886%_
                                   (##unchecked-structure-ref
                                    _%self218848%_
                                    '1
                                    '#f
                                    '#f))
                                  (_%size-hint218889%_ _%size-hint218853%_))
                             (declare (not safe))
                             (let ((_%$%object218892218897%_
                                    (##unchecked-structure-ref
                                     _%$%self209517218886%_
                                     '1
                                     '#f
                                     'new))
                                   (_%$%method218893218898%_
                                    (##unchecked-structure-ref
                                     _%$%self209517218886%_
                                     '7
                                     '#f
                                     'new)))
                               (_%$%method218893218898%_
                                _%$%object218892218897%_
                                _%size-hint218889%_))))
                          (_%exemplar218907%_
                           (let ((_%val218904%_ _%exemplar218883%_))
                             (if (##structure-instance-of?
                                  _%val218904%_
                                  'interface-instance::t)
                                 _%val218904%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (__raise-contract-violation
                                      'gerbil/runtime/hash
                                      '(interface-instance? val)
                                      _%val218904%_))
                                   '#!void)))))
                     (##fast-call __cast-to _%exemplar218907%_ _%obj218900%_)))
                  (_%lock218918%_
                   (##unchecked-structure-ref _%self218848%_ '2 '#f '#f)))
             (if (##structure-instance-of? _%table218915%_ 'Table::template::t)
                 (let ((_%lock218923%_ _%lock218918%_))
                   (__make-locked-hash-table _%table218915%_ _%lock218923%_))
                 (begin
                   (let ()
                     (declare (not safe))
                     (__raise-contract-violation
                      'gerbil/runtime/hash
                      'Table::instance?
                      _%table218915%_))
                   '#!void))))
         (lambda ()
           (let ((_%$%self210017218932%_ _%lock218864%_))
             (declare (not safe))
             (let ((_%$%object218935218940%_
                    (##unchecked-structure-ref
                     _%$%self210017218932%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%$%method218936218941%_
                    (##unchecked-structure-ref
                     _%$%self210017218932%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%$%method218936218941%_ _%$%object218935218940%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::new
     _%gerbil/runtime/hash:locked-hash-table::Table::template::new-43%_
     '#f))
  (define _%gerbil/runtime/hash:locked-hash-table::Table::template::clear!-44%_
    (lambda (_%self218649%_)
      (let* ((_%self218659%_ _%self218649%_)
             (_%lock218672%_
              (##unchecked-structure-ref _%self218659%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self210022218679%_ _%lock218672%_))
             (declare (not safe))
             (let ((_%$%object218682218687%_
                    (##unchecked-structure-ref
                     _%$%self210022218679%_
                     '1
                     '#f
                     'write-lock!))
                   (_%$%method218683218688%_
                    (##unchecked-structure-ref
                     _%$%self210022218679%_
                     '4
                     '#f
                     'write-lock!)))
               (_%$%method218683218688%_ _%$%object218682218687%_))))
         (lambda ()
           (let ((_%$%self209492218691%_
                  (##unchecked-structure-ref _%self218659%_ '1 '#f '#f)))
             (declare (not safe))
             (let ((_%$%object218694218699%_
                    (##unchecked-structure-ref
                     _%$%self209492218691%_
                     '1
                     '#f
                     'clear!))
                   (_%$%method218695218700%_
                    (##unchecked-structure-ref
                     _%$%self209492218691%_
                     '2
                     '#f
                     'clear!)))
               (_%$%method218695218700%_ _%$%object218694218699%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self210027218703%_ _%lock218672%_))
             (declare (not safe))
             (let ((_%$%object218706218711%_
                    (##unchecked-structure-ref
                     _%$%self210027218703%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%$%method218707218712%_
                    (##unchecked-structure-ref
                     _%$%self210027218703%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%$%method218707218712%_ _%$%object218706218711%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::clear!
     _%gerbil/runtime/hash:locked-hash-table::Table::template::clear!-44%_
     '#f))
  (let* ((_%klass218495%_ (macro-type-mutex))
         (_%id218498%_ 'Locker::read-lock!)
         (_%proc218501%_ mutex-lock!)
         (_%rebind?218504%_ '#f)
         (_%id218511%_ (let ((_%val218508%_ _%id218498%_)) _%val218508%_))
         (_%proc218522%_ (let ((_%val218519%_ _%proc218501%_)) _%val218519%_)))
    (##fast-call
     __bind-method!__%
     _%klass218495%_
     _%id218511%_
     _%proc218522%_
     _%rebind?218504%_))
  (let* ((_%klass218464%_ (macro-type-mutex))
         (_%id218467%_ 'Locker::read-unlock!)
         (_%proc218470%_ mutex-unlock!)
         (_%rebind?218473%_ '#f)
         (_%id218480%_ (let ((_%val218477%_ _%id218467%_)) _%val218477%_))
         (_%proc218491%_ (let ((_%val218488%_ _%proc218470%_)) _%val218488%_)))
    (##fast-call
     __bind-method!__%
     _%klass218464%_
     _%id218480%_
     _%proc218491%_
     _%rebind?218473%_))
  (let* ((_%klass218433%_ (macro-type-mutex))
         (_%id218436%_ 'Locker::write-lock!)
         (_%proc218439%_ mutex-lock!)
         (_%rebind?218442%_ '#f)
         (_%id218449%_ (let ((_%val218446%_ _%id218436%_)) _%val218446%_))
         (_%proc218460%_ (let ((_%val218457%_ _%proc218439%_)) _%val218457%_)))
    (##fast-call
     __bind-method!__%
     _%klass218433%_
     _%id218449%_
     _%proc218460%_
     _%rebind?218442%_))
  (let* ((_%klass218402%_ (macro-type-mutex))
         (_%id218405%_ 'Locker::write-unlock!)
         (_%proc218408%_ mutex-unlock!)
         (_%rebind?218411%_ '#f)
         (_%id218418%_ (let ((_%val218415%_ _%id218405%_)) _%val218415%_))
         (_%proc218429%_ (let ((_%val218426%_ _%proc218408%_)) _%val218426%_)))
    (##fast-call
     __bind-method!__%
     _%klass218402%_
     _%id218418%_
     _%proc218429%_
     _%rebind?218411%_))
  (define make-generic-hash-table__%
    (lambda (_%table218374%_
             _%count218375%_
             _%free218376%_
             _%hash218377%_
             _%test218378%_
             _%seed218379%_
             _%lock218380%_)
      (##structure
       hash-table::t
       _%table218374%_
       _%count218375%_
       _%free218376%_
       _%hash218377%_
       _%test218378%_
       _%seed218379%_
       (let () (##fast-call ensure-lock _%lock218380%_)))))
  (define make-generic-hash-table__0
    (lambda (_%table218385%_
             _%count218386%_
             _%free218387%_
             _%hash218388%_
             _%test218389%_
             _%seed218390%_)
      (let ((_%lock218392%_ '#f))
        (make-generic-hash-table__%
         _%table218385%_
         _%count218386%_
         _%free218387%_
         _%hash218388%_
         _%test218389%_
         _%seed218390%_
         _%lock218392%_))))
  (define make-generic-hash-table
    (lambda (_g226681_
             _g226682_
             _g226683_
             _g226684_
             _g226685_
             _g226686_
             #!optional
             (_g226687_ '#!missing-argument))
      (cond ((##eq? _g226687_ '#!missing-argument)
             (make-generic-hash-table__0
              _g226681_
              _g226682_
              _g226683_
              _g226684_
              _g226685_
              _g226686_))
            (else
             (make-generic-hash-table__%
              _g226681_
              _g226682_
              _g226683_
              _g226684_
              _g226685_
              _g226686_
              _g226687_)))))
  (define make-raw-hash-storage
    (lambda (_%size-hint218362%_
             _%kons218363%_
             _%hash218364%_
             _%test218365%_
             _%seed218366%_)
      (let* ((_%size218368%_
              (let ()
                (##fast-call raw-table-size-hint->size _%size-hint218362%_)))
             (_%table218370%_
              (##make-vector _%size218368%_ (macro-unused-obj))))
        (_%kons218363%_
         _%table218370%_
         '0
         (##fxquotient _%size218368%_ '2)
         _%hash218364%_
         _%test218365%_
         (if (fixnum? _%seed218366%_)
             _%seed218366%_
             (random-integer (macro-max-fixnum32)))
         '#f))))
  (define make-hash-storage__%
    (lambda (_%@@keywords218204%_
             _%$%size-hint218195218205%_
             _%$%seed218196218206%_
             _%$%test218197218207%_
             _%$%hash218198218208%_
             _%$%lock218199218209%_
             _%$%weak-keys218200218210%_
             _%$%weak-values218201218211%_)
      (let* ((_%size-hint218213%_
              (if (eq? _%$%size-hint218195218205%_ absent-value)
                  '#f
                  _%$%size-hint218195218205%_))
             (_%seed218215%_
              (if (eq? _%$%seed218196218206%_ absent-value)
                  '#f
                  _%$%seed218196218206%_))
             (_%test218217%_
              (if (eq? _%$%test218197218207%_ absent-value)
                  equal?
                  _%$%test218197218207%_))
             (_%hash218219%_
              (if (eq? _%$%hash218198218208%_ absent-value)
                  '#f
                  _%$%hash218198218208%_))
             (_%lock218221%_
              (if (eq? _%$%lock218199218209%_ absent-value)
                  '#f
                  _%$%lock218199218209%_))
             (_%weak-keys218223%_
              (if (eq? _%$%weak-keys218200218210%_ absent-value)
                  '#f
                  _%$%weak-keys218200218210%_))
             (_%weak-values218225%_
              (if (eq? _%$%weak-values218201218211%_ absent-value)
                  '#f
                  _%$%weak-values218201218211%_)))
        (letrec ((_%finish218227%_
                  (lambda (_%raw218321%_)
                    (if _%lock218221%_
                        (let* ((_%table218323%_
                                (let ((_g226566_ _%raw218321%_))
                                  (if (##structure-direct-instance-of?
                                       _g226566_
                                       'HashTable::t)
                                      _g226566_
                                      (let ()
                                        (##fast-call
                                         cast-adapt
                                         HashTable::interface
                                         _g226566_)))))
                               (_%lock218326%_ _%lock218221%_)
                               (_%lock218331%_
                                (let ((_g226567_ _%lock218326%_))
                                  (if (##structure-direct-instance-of?
                                       _g226567_
                                       'Locker::t)
                                      _g226567_
                                      (let ()
                                        (##fast-call
                                         cast-adapt
                                         Locker::interface
                                         _g226567_))))))
                          (__make-locked-hash-table
                           _%table218323%_
                           _%lock218331%_))
                        _%raw218321%_)))
                 (_%make218228%_
                  (lambda (_%kons218317%_ _%hash218318%_ _%test218319%_)
                    (let ((__tmp226688
                           (make-raw-hash-storage
                            _%size-hint218213%_
                            _%kons218317%_
                            _%hash218318%_
                            _%test218319%_
                            _%seed218215%_)))
                      (declare (not safe))
                      (_%finish218227%_ __tmp226688))))
                 (_%make-gc-hash-table218229%_
                  (lambda ()
                    (let ((__tmp226689
                           (let ()
                             (##fast-call
                              make-gc-table__1
                              _%size-hint218213%_
                              gc-hash-table::t))))
                      (declare (not safe))
                      (_%finish218227%_ __tmp226689))))
                 (_%make-gambit-table218230%_
                  (lambda ()
                    (let* ((_%size218298%_
                            (let ((_%$e218295%_ _%size-hint218213%_))
                              (if _%$e218295%_
                                  _%$e218295%_
                                  (macro-absent-obj))))
                           (_%test218303%_
                            (let ((_%$e218300%_ _%test218217%_))
                              (if _%$e218300%_ _%$e218300%_ equal?)))
                           (_%hash218311%_
                            (let ((_%$e218305%_ _%hash218219%_))
                              (if _%$e218305%_
                                  _%$e218305%_
                                  (if (eq? _%test218303%_ eq?)
                                      eq?-hash
                                      (if (eq? _%test218303%_ eqv?)
                                          eqv?-hash
                                          equal?-hash)))))
                           (_%ht218313%_
                            (make-table
                             'size:
                             _%size218298%_
                             'test:
                             _%test218303%_
                             'hash:
                             _%hash218311%_
                             'weak-keys:
                             _%weak-keys218223%_
                             'weak-values:
                             _%weak-values218225%_)))
                      (declare (not safe))
                      (_%finish218227%_ _%ht218313%_)))))
          (if (or _%weak-keys218223%_ _%weak-values218225%_)
              (let () (declare (not safe)) (_%make-gambit-table218230%_))
              (if (and (or (eq? _%test218217%_ eq?) (eq? _%test218217%_ ##eq?))
                       (or (not _%hash218219%_)
                           (eq? _%hash218219%_ eq?-hash)
                           (eq? _%hash218219%_ eq-hash))
                       (not _%seed218215%_))
                  (let () (declare (not safe)) (_%make-gc-hash-table218229%_))
                  (if (and (or (eq? _%test218217%_ eq?)
                               (eq? _%test218217%_ ##eq?))
                           (or (not _%hash218219%_)
                               (eq? _%hash218219%_ eq?-hash)
                               (eq? _%hash218219%_ eq-hash)))
                      (let ()
                        (declare (not safe))
                        (_%make218228%_ make-eq-hash-table eq-hash eq?))
                      (if (and (or (eq? _%test218217%_ eqv?)
                                   (eq? _%test218217%_ ##eqv?))
                               (or (not _%hash218219%_)
                                   (eq? _%hash218219%_ eqv?-hash)
                                   (eq? _%hash218219%_ eqv-hash)))
                          (let ()
                            (declare (not safe))
                            (_%make218228%_ make-eqv-hash-table eqv-hash eqv?))
                          (if (and (or (eq? _%test218217%_ eq?)
                                       (eq? _%test218217%_ ##eq?))
                                   (or (eq? _%hash218219%_ symbolic-hash)
                                       (eq? _%hash218219%_ ##symbol-hash)))
                              (let ()
                                (declare (not safe))
                                (_%make218228%_
                                 make-symbol-hash-table
                                 symbolic-hash
                                 eq?))
                              (if (and (or (eq? _%test218217%_ eq?)
                                           (eq? _%test218217%_ ##eq?))
                                       (eq? _%hash218219%_ immediate-hash))
                                  (let ()
                                    (declare (not safe))
                                    (_%make218228%_
                                     make-immediate-hash-table
                                     immediate-hash
                                     eq?))
                                  (if (and (or (eq? _%test218217%_ equal?)
                                               (eq? _%test218217%_ ##equal?)
                                               (eq? _%test218217%_ string=?)
                                               (eq? _%test218217%_ ##string=?))
                                           (or (eq? _%hash218219%_ string-hash)
                                               (eq? _%hash218219%_
                                                    ##string=?-hash)))
                                      (let ()
                                        (declare (not safe))
                                        (_%make218228%_
                                         make-string-hash-table
                                         string-hash
                                         ##string=?))
                                      (if (and (eq? _%test218217%_ equal?)
                                               (not _%hash218219%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%make218228%_
                                             make-generic-hash-table
                                             equal?-hash
                                             equal?))
                                          (if (procedure? _%test218217%_)
                                              (if (procedure? _%hash218219%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make218228%_
                                                     make-generic-hash-table
                                                     _%hash218219%_
                                                     _%test218217%_))
                                                  (let ()
                                                    (let ()
                                                      (declare (not safe))
                                                      (error '"bad hash table hash function; expected procedure"
                                                             _%hash218219%_))
                                                    '#!void))
                                              (let ()
                                                (let ()
                                                  (declare (not safe))
                                                  (error '"bad hash table test function; expected procedure"
                                                         _%test218217%_))
                                                '#!void))))))))))))))
  (define make-hash-storage__@
    (letrec ((_g226697_
              (lambda (_g226698_
                       #!optional
                       (_g226700_ '#!missing-argument)
                       #!rest
                       _g226699_)
                (if (##vector? _g226698_)
                    (let _g226701_ ((_g226703_ _g226700_) (_g226704_ #f))
                      (cond ((##not (##pair? _g226703_))
                             (##apply make-hash-storage__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g226700_))
                            ((##keyword? (##car _g226703_))
                             (let _g226702_ ((_g226703_ _g226703_)
                                             (_g226690_ absent-value)
                                             (_g226691_ absent-value)
                                             (_g226692_ absent-value)
                                             (_g226693_ absent-value)
                                             (_g226694_ absent-value)
                                             (_g226695_ absent-value)
                                             (_g226696_ absent-value))
                               (if (##pair? _g226703_)
                                   (let ((_g226705_ (##car _g226703_))
                                         (_g226706_ (##cdr _g226703_)))
                                     (cond ((##not (##pair? _g226706_))
                                            (##apply keyword-dispatch
                                                     _g226698_
                                                     _g226697_
                                                     _g226700_))
                                           ((and (##eq? _g226705_ 'size:)
                                                 (##eq? _g226690_
                                                        absent-value))
                                            (_g226702_
                                             (##cdr _g226706_)
                                             (##car _g226706_)
                                             _g226691_
                                             _g226692_
                                             _g226693_
                                             _g226694_
                                             _g226695_
                                             _g226696_))
                                           ((and (##eq? _g226705_ 'seed:)
                                                 (##eq? _g226691_
                                                        absent-value))
                                            (_g226702_
                                             (##cdr _g226706_)
                                             _g226690_
                                             (##car _g226706_)
                                             _g226692_
                                             _g226693_
                                             _g226694_
                                             _g226695_
                                             _g226696_))
                                           ((and (##eq? _g226705_ 'test:)
                                                 (##eq? _g226692_
                                                        absent-value))
                                            (_g226702_
                                             (##cdr _g226706_)
                                             _g226690_
                                             _g226691_
                                             (##car _g226706_)
                                             _g226693_
                                             _g226694_
                                             _g226695_
                                             _g226696_))
                                           ((and (##eq? _g226705_ 'hash:)
                                                 (##eq? _g226693_
                                                        absent-value))
                                            (_g226702_
                                             (##cdr _g226706_)
                                             _g226690_
                                             _g226691_
                                             _g226692_
                                             (##car _g226706_)
                                             _g226694_
                                             _g226695_
                                             _g226696_))
                                           ((and (##eq? _g226705_ 'lock:)
                                                 (##eq? _g226694_
                                                        absent-value))
                                            (_g226702_
                                             (##cdr _g226706_)
                                             _g226690_
                                             _g226691_
                                             _g226692_
                                             _g226693_
                                             (##car _g226706_)
                                             _g226695_
                                             _g226696_))
                                           ((and (##eq? _g226705_ 'weak-keys:)
                                                 (##eq? _g226695_
                                                        absent-value))
                                            (_g226702_
                                             (##cdr _g226706_)
                                             _g226690_
                                             _g226691_
                                             _g226692_
                                             _g226693_
                                             _g226694_
                                             (##car _g226706_)
                                             _g226696_))
                                           ((and (##eq? _g226705_
                                                        'weak-values:)
                                                 (##eq? _g226696_
                                                        absent-value))
                                            (_g226702_
                                             (##cdr _g226706_)
                                             _g226690_
                                             _g226691_
                                             _g226692_
                                             _g226693_
                                             _g226694_
                                             _g226695_
                                             (##car _g226706_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g226698_
                                                     _g226697_
                                                     _g226700_))))
                                   (if _g226704_
                                       (begin
                                         (##set-cdr! _g226704_ '())
                                         (##apply make-hash-storage__%
                                                  #f
                                                  _g226690_
                                                  _g226691_
                                                  _g226692_
                                                  _g226693_
                                                  _g226694_
                                                  _g226695_
                                                  _g226696_
                                                  _g226700_))
                                       (make-hash-storage__%
                                        #f
                                        _g226690_
                                        _g226691_
                                        _g226692_
                                        _g226693_
                                        _g226694_
                                        _g226695_
                                        _g226696_)))))
                            ((or (##eq? (##car _g226703_) '#!key)
                                 (##eq? (##car _g226703_) '#!rest))
                             (##apply keyword-dispatch
                                      _g226698_
                                      _g226697_
                                      _g226700_))
                            (else (_g226701_ (##cdr _g226703_) _g226703_))))
                    (##apply make-hash-storage__%
                             _g226698_
                             (symbolic-table-ref _g226698_ 'size: absent-value)
                             (symbolic-table-ref _g226698_ 'seed: absent-value)
                             (symbolic-table-ref _g226698_ 'test: absent-value)
                             (symbolic-table-ref _g226698_ 'hash: absent-value)
                             (symbolic-table-ref _g226698_ 'lock: absent-value)
                             (symbolic-table-ref
                              _g226698_
                              'weak-keys:
                              absent-value)
                             (symbolic-table-ref
                              _g226698_
                              'weak-values:
                              absent-value)
                             (if (##eq? _g226700_ '#!missing-argument)
                                 _g226699_
                                 (##cons _g226700_ _g226699_)))))))
      _g226697_))
  (define make-hash-storage
    (lambda _%$%args218202218359%_
      (make-hash-storage__@
       '#(weak-values:
          #f
          lock:
          #f
          #f
          #f
          #f
          test:
          weak-keys:
          #f
          #f
          hash:
          #f
          #f
          #f
          #f
          #f
          #f
          seed:
          #f
          size:
          #f)
       _%$%args218202218359%_)))
  (define fast-hash-size-arg
    (lambda (_%args218190%_)
      (if (pair? _%args218190%_)
          (if (eq? (##car _%args218190%_) 'size:)
              (if (pair? (##cdr _%args218190%_))
                  (if (null? (cddr _%args218190%_))
                      (let ((_%v218192%_ (cadr _%args218190%_)))
                        (if (fixnum? _%v218192%_)
                            (if (##fx> _%v218192%_ '0) _%v218192%_ '#f)
                            '#f))
                      '#f)
                  '#f)
              '#f)
          '#f)))
  (define __make-hash-table::construct
    (lambda (_%make218167%_
             _%size218169%_
             _%seed218170%_
             _%test218171%_
             _%hash218172%_
             _%lock218173%_
             _%weak-keys218174%_
             _%weak-values218175%_)
      (_%make218167%_
       (make-hash-storage__%
        '#f
        _%size218169%_
        _%seed218170%_
        _%test218171%_
        _%hash218172%_
        _%lock218173%_
        _%weak-keys218174%_
        _%weak-values218175%_))))
  (define make-hash-table__%
    (lambda (_%@@keywords218112%_
             _%$%size218103218113%_
             _%$%seed218104218115%_
             _%$%test218105218117%_
             _%$%hash218106218119%_
             _%$%lock218107218121%_
             _%$%weak-keys218108218123%_
             _%$%weak-values218109218125%_)
      (let* ((_%size218128%_
              (if (eq? _%$%size218103218113%_ absent-value)
                  '#f
                  _%$%size218103218113%_))
             (_%seed218131%_
              (if (eq? _%$%seed218104218115%_ absent-value)
                  '#f
                  _%$%seed218104218115%_))
             (_%test218134%_
              (if (eq? _%$%test218105218117%_ absent-value)
                  equal?
                  _%$%test218105218117%_))
             (_%hash218137%_
              (if (eq? _%$%hash218106218119%_ absent-value)
                  '#f
                  _%$%hash218106218119%_))
             (_%lock218140%_
              (if (eq? _%$%lock218107218121%_ absent-value)
                  '#f
                  _%$%lock218107218121%_))
             (_%weak-keys218143%_
              (if (eq? _%$%weak-keys218108218123%_ absent-value)
                  '#f
                  _%$%weak-keys218108218123%_))
             (_%weak-values218146%_
              (if (eq? _%$%weak-values218109218125%_ absent-value)
                  '#f
                  _%$%weak-values218109218125%_)))
        (declare (not safe))
        (__make-hash-table::construct
         make-HashTable
         _%size218128%_
         _%seed218131%_
         _%test218134%_
         _%hash218137%_
         _%lock218140%_
         _%weak-keys218143%_
         _%weak-values218146%_))))
  (define make-hash-table__@
    (letrec ((_g226714_
              (lambda (_g226715_
                       #!optional
                       (_g226717_ '#!missing-argument)
                       #!rest
                       _g226716_)
                (if (##vector? _g226715_)
                    (let _g226718_ ((_g226720_ _g226717_) (_g226721_ #f))
                      (cond ((##not (##pair? _g226720_))
                             (##apply make-hash-table__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g226717_))
                            ((##keyword? (##car _g226720_))
                             (let _g226719_ ((_g226720_ _g226720_)
                                             (_g226707_ absent-value)
                                             (_g226708_ absent-value)
                                             (_g226709_ absent-value)
                                             (_g226710_ absent-value)
                                             (_g226711_ absent-value)
                                             (_g226712_ absent-value)
                                             (_g226713_ absent-value))
                               (if (##pair? _g226720_)
                                   (let ((_g226722_ (##car _g226720_))
                                         (_g226723_ (##cdr _g226720_)))
                                     (cond ((##not (##pair? _g226723_))
                                            (##apply keyword-dispatch
                                                     _g226715_
                                                     _g226714_
                                                     _g226717_))
                                           ((and (##eq? _g226722_ 'size:)
                                                 (##eq? _g226707_
                                                        absent-value))
                                            (_g226719_
                                             (##cdr _g226723_)
                                             (##car _g226723_)
                                             _g226708_
                                             _g226709_
                                             _g226710_
                                             _g226711_
                                             _g226712_
                                             _g226713_))
                                           ((and (##eq? _g226722_ 'seed:)
                                                 (##eq? _g226708_
                                                        absent-value))
                                            (_g226719_
                                             (##cdr _g226723_)
                                             _g226707_
                                             (##car _g226723_)
                                             _g226709_
                                             _g226710_
                                             _g226711_
                                             _g226712_
                                             _g226713_))
                                           ((and (##eq? _g226722_ 'test:)
                                                 (##eq? _g226709_
                                                        absent-value))
                                            (_g226719_
                                             (##cdr _g226723_)
                                             _g226707_
                                             _g226708_
                                             (##car _g226723_)
                                             _g226710_
                                             _g226711_
                                             _g226712_
                                             _g226713_))
                                           ((and (##eq? _g226722_ 'hash:)
                                                 (##eq? _g226710_
                                                        absent-value))
                                            (_g226719_
                                             (##cdr _g226723_)
                                             _g226707_
                                             _g226708_
                                             _g226709_
                                             (##car _g226723_)
                                             _g226711_
                                             _g226712_
                                             _g226713_))
                                           ((and (##eq? _g226722_ 'lock:)
                                                 (##eq? _g226711_
                                                        absent-value))
                                            (_g226719_
                                             (##cdr _g226723_)
                                             _g226707_
                                             _g226708_
                                             _g226709_
                                             _g226710_
                                             (##car _g226723_)
                                             _g226712_
                                             _g226713_))
                                           ((and (##eq? _g226722_ 'weak-keys:)
                                                 (##eq? _g226712_
                                                        absent-value))
                                            (_g226719_
                                             (##cdr _g226723_)
                                             _g226707_
                                             _g226708_
                                             _g226709_
                                             _g226710_
                                             _g226711_
                                             (##car _g226723_)
                                             _g226713_))
                                           ((and (##eq? _g226722_
                                                        'weak-values:)
                                                 (##eq? _g226713_
                                                        absent-value))
                                            (_g226719_
                                             (##cdr _g226723_)
                                             _g226707_
                                             _g226708_
                                             _g226709_
                                             _g226710_
                                             _g226711_
                                             _g226712_
                                             (##car _g226723_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g226715_
                                                     _g226714_
                                                     _g226717_))))
                                   (if _g226721_
                                       (begin
                                         (##set-cdr! _g226721_ '())
                                         (##apply make-hash-table__%
                                                  #f
                                                  _g226707_
                                                  _g226708_
                                                  _g226709_
                                                  _g226710_
                                                  _g226711_
                                                  _g226712_
                                                  _g226713_
                                                  _g226717_))
                                       (make-hash-table__%
                                        #f
                                        _g226707_
                                        _g226708_
                                        _g226709_
                                        _g226710_
                                        _g226711_
                                        _g226712_
                                        _g226713_)))))
                            ((or (##eq? (##car _g226720_) '#!key)
                                 (##eq? (##car _g226720_) '#!rest))
                             (##apply keyword-dispatch
                                      _g226715_
                                      _g226714_
                                      _g226717_))
                            (else (_g226718_ (##cdr _g226720_) _g226720_))))
                    (##apply make-hash-table__%
                             _g226715_
                             (symbolic-table-ref _g226715_ 'size: absent-value)
                             (symbolic-table-ref _g226715_ 'seed: absent-value)
                             (symbolic-table-ref _g226715_ 'test: absent-value)
                             (symbolic-table-ref _g226715_ 'hash: absent-value)
                             (symbolic-table-ref _g226715_ 'lock: absent-value)
                             (symbolic-table-ref
                              _g226715_
                              'weak-keys:
                              absent-value)
                             (symbolic-table-ref
                              _g226715_
                              'weak-values:
                              absent-value)
                             (if (##eq? _g226717_ '#!missing-argument)
                                 _g226716_
                                 (##cons _g226717_ _g226716_)))))))
      _g226714_))
  (define make-hash-table
    (lambda _%$%args218110218160%_
      (make-hash-table__@
       '#(weak-values:
          #f
          lock:
          #f
          #f
          #f
          #f
          test:
          weak-keys:
          #f
          #f
          hash:
          #f
          #f
          #f
          #f
          #f
          #f
          seed:
          #f
          size:
          #f)
       _%$%args218110218160%_)))
  (define __make-hash-table-eq::construct
    (lambda (_%make218071%_ _%args218073%_)
      (_%make218071%_
       (if (null? _%args218073%_)
           (let ((_%size-hint218090%_ '#f))
             (##fast-call
              make-gc-table__1
              _%size-hint218090%_
              gc-hash-table::t))
           (let ((_%$e218096%_ (fast-hash-size-arg _%args218073%_)))
             (if _%$e218096%_
                 (let ((_%size-hint218099%_ _%$e218096%_))
                   (##fast-call
                    make-gc-table__1
                    _%size-hint218099%_
                    gc-hash-table::t))
                 (let ((_g226568_ make-hash-storage)
                       (_g226569_ 'test:)
                       (_g226570_ eq?)
                       (_g226571_ _%args218073%_))
                   (if (list? _g226571_)
                       (##apply _g226568_ _g226569_ _g226570_ _g226571_)
                       (apply _g226568_ _g226569_ _g226570_ _g226571_)))))))))
  (define make-hash-table-eq
    (lambda _%args218062%_
      (let ()
        (declare (not safe))
        (__make-hash-table-eq::construct make-HashTable _%args218062%_))))
  (define __make-hash-table-eqv::construct
    (lambda (_%make218031%_ _%args218033%_)
      (_%make218031%_
       (if (null? _%args218033%_)
           (let ((_%size-hint218050%_ '#f))
             (make-raw-hash-storage
              _%size-hint218050%_
              make-eqv-hash-table
              eqv-hash
              eqv?
              '#f))
           (let ((_%$e218056%_ (fast-hash-size-arg _%args218033%_)))
             (if _%$e218056%_
                 (let ((_%size-hint218059%_ _%$e218056%_))
                   (make-raw-hash-storage
                    _%size-hint218059%_
                    make-eqv-hash-table
                    eqv-hash
                    eqv?
                    '#f))
                 (let ((_g226572_ make-hash-storage)
                       (_g226573_ 'test:)
                       (_g226574_ eqv?)
                       (_g226575_ _%args218033%_))
                   (if (list? _g226575_)
                       (##apply _g226572_ _g226573_ _g226574_ _g226575_)
                       (apply _g226572_ _g226573_ _g226574_ _g226575_)))))))))
  (define make-hash-table-eqv
    (lambda _%args218022%_
      (let ()
        (declare (not safe))
        (__make-hash-table-eqv::construct make-HashTable _%args218022%_))))
  (define __make-hash-table-immediate::construct
    (lambda (_%make217991%_ _%args217993%_)
      (_%make217991%_
       (if (null? _%args217993%_)
           (let ((_%size-hint218010%_ '#f))
             (make-raw-hash-storage
              _%size-hint218010%_
              make-immediate-hash-table
              immediate-hash
              eq?
              '#f))
           (let ((_%$e218016%_ (fast-hash-size-arg _%args217993%_)))
             (if _%$e218016%_
                 (let ((_%size-hint218019%_ _%$e218016%_))
                   (make-raw-hash-storage
                    _%size-hint218019%_
                    make-immediate-hash-table
                    immediate-hash
                    eq?
                    '#f))
                 (let ((_g226576_ make-hash-storage)
                       (_g226577_ 'test:)
                       (_g226578_ eq?)
                       (_g226579_ 'hash:)
                       (_g226580_ immediate-hash)
                       (_g226581_ _%args217993%_))
                   (if (list? _g226581_)
                       (##apply _g226576_
                                _g226577_
                                _g226578_
                                _g226579_
                                _g226580_
                                _g226581_)
                       (apply _g226576_
                              _g226577_
                              _g226578_
                              _g226579_
                              _g226580_
                              _g226581_)))))))))
  (define make-hash-table-immediate
    (lambda _%args217982%_
      (let ()
        (declare (not safe))
        (__make-hash-table-immediate::construct
         make-HashTable
         _%args217982%_))))
  (define __make-hash-table-symbolic::construct
    (lambda (_%make217951%_ _%args217953%_)
      (_%make217951%_
       (if (null? _%args217953%_)
           (let ((_%size-hint217970%_ '#f))
             (make-raw-hash-storage
              _%size-hint217970%_
              make-symbol-hash-table
              symbolic-hash
              eq?
              '#f))
           (let ((_%$e217976%_ (fast-hash-size-arg _%args217953%_)))
             (if _%$e217976%_
                 (let ((_%size-hint217979%_ _%$e217976%_))
                   (make-raw-hash-storage
                    _%size-hint217979%_
                    make-symbol-hash-table
                    symbolic-hash
                    eq?
                    '#f))
                 (let ((_g226582_ make-hash-storage)
                       (_g226583_ 'test:)
                       (_g226584_ eq?)
                       (_g226585_ 'hash:)
                       (_g226586_ symbolic-hash)
                       (_g226587_ _%args217953%_))
                   (if (list? _g226587_)
                       (##apply _g226582_
                                _g226583_
                                _g226584_
                                _g226585_
                                _g226586_
                                _g226587_)
                       (apply _g226582_
                              _g226583_
                              _g226584_
                              _g226585_
                              _g226586_
                              _g226587_)))))))))
  (define make-hash-table-symbolic
    (lambda _%args217943%_
      (let ()
        (declare (not safe))
        (__make-hash-table-symbolic::construct
         make-SymbolicTable
         _%args217943%_))))
  (define __make-hash-table-string::construct
    (lambda (_%make217912%_ _%args217914%_)
      (_%make217912%_
       (if (null? _%args217914%_)
           (let ((_%size-hint217931%_ '#f))
             (make-raw-hash-storage
              _%size-hint217931%_
              make-string-hash-table
              string-hash
              ##string=?
              '#f))
           (let ((_%$e217937%_ (fast-hash-size-arg _%args217914%_)))
             (if _%$e217937%_
                 (let ((_%size-hint217940%_ _%$e217937%_))
                   (make-raw-hash-storage
                    _%size-hint217940%_
                    make-string-hash-table
                    string-hash
                    ##string=?
                    '#f))
                 (let ((_g226588_ make-hash-storage)
                       (_g226589_ 'test:)
                       (_g226590_ string=?)
                       (_g226591_ 'hash:)
                       (_g226592_ string-hash)
                       (_g226593_ _%args217914%_))
                   (if (list? _g226593_)
                       (##apply _g226588_
                                _g226589_
                                _g226590_
                                _g226591_
                                _g226592_
                                _g226593_)
                       (apply _g226588_
                              _g226589_
                              _g226590_
                              _g226591_
                              _g226592_
                              _g226593_)))))))))
  (define make-hash-table-string
    (lambda _%args217904%_
      (let ()
        (declare (not safe))
        (__make-hash-table-string::construct
         make-StringTable
         _%args217904%_))))
  (define __list->hash-table!
    (lambda (_%lst217792%_ _%h217793%_)
      (let ((_%h217803%_ _%h217793%_))
        (for-each
         (lambda (_%el217816%_)
           (let* ((_%$%el217818217825%_ _%el217816%_)
                  (_%$%E217820217829%_
                   (lambda ()
                     (let ()
                       (declare (not safe))
                       (error '"No clause matching"
                              _%$%el217818217825%_
                              '([k . v])))
                     '#!void))
                  (_%$%K217821217892%_
                   (lambda (_%v217832%_ _%k217833%_)
                     (let* ((_%$%instance217834217836%_ _%h217803%_)
                            (_%key217839%_ _%k217833%_)
                            (_%value217842%_ _%v217832%_)
                            (_%key217854%_
                             (let ((_%owner217846%_ _%$%instance217834217836%_)
                                   (_%candidate217848%_ _%key217839%_))
                               ((let* ((_%obj217851%_ _%owner217846%_)
                                       (__method226594
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj217851%_
                                           '|[:0:]#Table::check-argument-0|))))
                                  (if __method226594
                                      (let ()
                                        (declare (not safe))
                                        (__method226594 _%obj217851%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj217851%_
                                                 '|[:0:]#Table::check-argument-0|))
                                        '#!void)))
                                _%candidate217848%_)))
                            (_%key217856%_ _%key217854%_)
                            (_%value217878%_
                             (let ((_%owner217870%_ _%$%instance217834217836%_)
                                   (_%candidate217872%_ _%value217842%_))
                               ((let* ((_%obj217875%_ _%owner217870%_)
                                       (__method226595
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj217875%_
                                           '|[:0:]#Table::check-argument-1|))))
                                  (if __method226595
                                      (let ()
                                        (declare (not safe))
                                        (__method226595 _%obj217875%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj217875%_
                                                 '|[:0:]#Table::check-argument-1|))
                                        '#!void)))
                                _%candidate217872%_)))
                            (_%value217880%_ _%value217878%_))
                       (declare (not safe))
                       (let ((_%$%object217884217889%_
                              (##unchecked-structure-ref
                               _%$%instance217834217836%_
                               '1
                               '#f
                               'set!))
                             (_%$%method217885217890%_
                              (##unchecked-structure-ref
                               _%$%instance217834217836%_
                               '9
                               '#f
                               'set!)))
                         (_%$%method217885217890%_
                          _%$%object217884217889%_
                          _%key217856%_
                          _%value217880%_))))))
             (if (pair? _%$%el217818217825%_)
                 (let ((_%$%hd217822217895%_ (##car _%$%el217818217825%_))
                       (_%$%tl217823217897%_ (##cdr _%$%el217818217825%_)))
                   (let* ((_%k217900%_ _%$%hd217822217895%_)
                          (_%v217902%_ _%$%tl217823217897%_))
                     (declare (not safe))
                     (_%$%K217821217892%_ _%v217902%_ _%k217900%_)))
                 (let () (declare (not safe)) (_%$%E217820217829%_)))))
         _%lst217792%_)
        _%h217803%_)))
  (define list->hash-table!
    (lambda (_%lst217765%_ _%h217766%_)
      (if (##structure-instance-of? _%h217766%_ 'Table::template::t)
          (let ()
            (declare (not safe))
            (__list->hash-table! _%lst217765%_ _%h217766%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@444.53-444.54"
               '(Table::template? h)
               _%h217766%_))
            '#!void))))
  (define _%gerbil/runtime/hash:__fill-typed-alist!-62%_
    (lambda (_%lst217682%_ _%h217683%_)
      (let* ((_%lst217693%_ _%lst217682%_) (_%h217698%_ _%h217683%_))
        (for-each
         (lambda (_%el217709%_)
           (let* ((_%$%el217716217723%_ _%el217709%_)
                  (_%$%E217718217727%_
                   (lambda ()
                     (let ()
                       (declare (not safe))
                       (error '"No clause matching"
                              _%$%el217716217723%_
                              '([k . v])))
                     '#!void))
                  (_%$%K217719217750%_
                   (lambda (_%v217730%_ _%k217731%_)
                     (let* ((_%$%self209527217733%_ _%h217698%_)
                            (_%key217736%_ _%k217731%_)
                            (_%value217739%_ _%v217730%_))
                       (declare (not safe))
                       (let ((_%$%object217742217747%_
                              (##unchecked-structure-ref
                               _%$%self209527217733%_
                               '1
                               '#f
                               'set!))
                             (_%$%method217743217748%_
                              (##unchecked-structure-ref
                               _%$%self209527217733%_
                               '9
                               '#f
                               'set!)))
                         (_%$%method217743217748%_
                          _%$%object217742217747%_
                          _%key217736%_
                          _%value217739%_))))))
             (let ((_%$%hd217720217753%_ (##car _%$%el217716217723%_))
                   (_%$%tl217721217755%_ (##cdr _%$%el217716217723%_)))
               (let* ((_%k217758%_ _%$%hd217720217753%_)
                      (_%v217760%_ _%$%tl217721217755%_))
                 (declare (not safe))
                 (_%$%K217719217750%_ _%v217760%_ _%k217758%_)))))
         _%lst217693%_)
        _%h217698%_)))
  (define _%gerbil/runtime/hash:fill-typed-alist!-63%_
    (lambda (_%lst217653%_ _%h217654%_)
      (let* ((_%lst217664%_ _%lst217653%_) (_%h217669%_ _%h217654%_))
        (declare (not safe))
        (_%gerbil/runtime/hash:__fill-typed-alist!-62%_
         _%lst217664%_
         _%h217669%_))))
  (define __plist->hash-table!
    (lambda (_%lst217507%_ _%h217508%_)
      (let ((_%h217518%_ _%h217508%_))
        (let _%loop217531%_ ((_%rest217534%_ _%lst217507%_))
          (let* ((_%$%rest217536217548%_ _%rest217534%_)
                 (_%$%else217539217556%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"bad property list -- uneven list"
                             _%lst217507%_)))))
            (let ((_%$%K217542217631%_
                   (lambda (_%rest217567%_ _%v217568%_ _%k217569%_)
                     (let* ((_%$%instance217570217572%_ _%h217518%_)
                            (_%key217575%_ _%k217569%_)
                            (_%value217578%_ _%v217568%_)
                            (_%key217590%_
                             (let ((_%owner217582%_ _%$%instance217570217572%_)
                                   (_%candidate217584%_ _%key217575%_))
                               ((let* ((_%obj217587%_ _%owner217582%_)
                                       (__method226596
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj217587%_
                                           '|[:0:]#Table::check-argument-0|))))
                                  (if __method226596
                                      (let ()
                                        (declare (not safe))
                                        (__method226596 _%obj217587%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj217587%_
                                                 '|[:0:]#Table::check-argument-0|))
                                        '#!void)))
                                _%candidate217584%_)))
                            (_%key217592%_ _%key217590%_)
                            (_%value217617%_
                             (let ((_%owner217609%_ _%$%instance217570217572%_)
                                   (_%candidate217611%_ _%value217578%_))
                               ((let* ((_%obj217614%_ _%owner217609%_)
                                       (__method226597
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj217614%_
                                           '|[:0:]#Table::check-argument-1|))))
                                  (if __method226597
                                      (let ()
                                        (declare (not safe))
                                        (__method226597 _%obj217614%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj217614%_
                                                 '|[:0:]#Table::check-argument-1|))
                                        '#!void)))
                                _%candidate217611%_)))
                            (_%value217619%_ _%value217617%_))
                       (declare (not safe))
                       (let ((_%$%object217623217628%_
                              (##unchecked-structure-ref
                               _%$%instance217570217572%_
                               '1
                               '#f
                               'set!))
                             (_%$%method217624217629%_
                              (##unchecked-structure-ref
                               _%$%instance217570217572%_
                               '9
                               '#f
                               'set!)))
                         (_%$%method217624217629%_
                          _%$%object217623217628%_
                          _%key217592%_
                          _%value217619%_)))
                     (let ()
                       (declare (not safe))
                       (_%loop217531%_ _%rest217567%_))))
                  (_%$%K217541217561%_ (lambda () _%h217518%_)))
              (let ((_%$%try-match217538217564%_
                     (lambda ()
                       (if (null? _%$%rest217536217548%_)
                           (let () (declare (not safe)) (_%$%K217541217561%_))
                           (let ()
                             (declare (not safe))
                             (_%$%else217539217556%_))))))
                (if (pair? _%$%rest217536217548%_)
                    (let ((_%$%tl217544217636%_ (##cdr _%$%rest217536217548%_))
                          (_%$%hd217543217634%_
                           (##car _%$%rest217536217548%_)))
                      (if (pair? _%$%tl217544217636%_)
                          (let ((_%$%tl217546217643%_
                                 (##cdr _%$%tl217544217636%_))
                                (_%$%hd217545217641%_
                                 (##car _%$%tl217544217636%_)))
                            (let ((_%k217639%_ _%$%hd217543217634%_)
                                  (_%v217646%_ _%$%hd217545217641%_)
                                  (_%rest217648%_ _%$%tl217546217643%_))
                              (let ()
                                (declare (not safe))
                                (_%$%K217542217631%_
                                 _%rest217648%_
                                 _%v217646%_
                                 _%k217639%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else217539217556%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match217538217564%_))))))))))
  (define plist->hash-table!
    (lambda (_%lst217480%_ _%h217481%_)
      (if (##structure-instance-of? _%h217481%_ 'Table::template::t)
          (let ()
            (declare (not safe))
            (__plist->hash-table! _%lst217480%_ _%h217481%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@452.54-452.55"
               '(Table::template? h)
               _%h217481%_))
            '#!void))))
  (define _%gerbil/runtime/hash:__fill-typed-plist!-65%_
    (lambda (_%lst217374%_ _%h217375%_)
      (let* ((_%lst217385%_ _%lst217374%_) (_%h217390%_ _%h217375%_))
        (let _%loop217401%_ ((_%rest217404%_ _%lst217385%_))
          (let* ((_%$%rest217406217418%_ _%rest217404%_)
                 (_%$%else217409217426%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"bad property list -- uneven list"
                             _%lst217385%_)))))
            (let ((_%$%K217412217458%_
                   (lambda (_%rest217437%_ _%v217438%_ _%k217439%_)
                     (let* ((_%$%self209527217441%_ _%h217390%_)
                            (_%key217444%_ _%k217439%_)
                            (_%value217447%_ _%v217438%_))
                       (declare (not safe))
                       (let ((_%$%object217450217455%_
                              (##unchecked-structure-ref
                               _%$%self209527217441%_
                               '1
                               '#f
                               'set!))
                             (_%$%method217451217456%_
                              (##unchecked-structure-ref
                               _%$%self209527217441%_
                               '9
                               '#f
                               'set!)))
                         (_%$%method217451217456%_
                          _%$%object217450217455%_
                          _%key217444%_
                          _%value217447%_)))
                     (let ()
                       (declare (not safe))
                       (_%loop217401%_ _%rest217437%_))))
                  (_%$%K217411217431%_ (lambda () _%h217390%_)))
              (let ((_%$%try-match217408217434%_
                     (lambda ()
                       (if (null? _%$%rest217406217418%_)
                           (let () (declare (not safe)) (_%$%K217411217431%_))
                           (let ()
                             (declare (not safe))
                             (_%$%else217409217426%_))))))
                (if (pair? _%$%rest217406217418%_)
                    (let ((_%$%tl217414217463%_ (##cdr _%$%rest217406217418%_))
                          (_%$%hd217413217461%_
                           (##car _%$%rest217406217418%_)))
                      (if (pair? _%$%tl217414217463%_)
                          (let ((_%$%tl217416217470%_
                                 (##cdr _%$%tl217414217463%_))
                                (_%$%hd217415217468%_
                                 (##car _%$%tl217414217463%_)))
                            (let ((_%k217466%_ _%$%hd217413217461%_)
                                  (_%v217473%_ _%$%hd217415217468%_)
                                  (_%rest217475%_ _%$%tl217416217470%_))
                              (let ()
                                (declare (not safe))
                                (_%$%K217412217458%_
                                 _%rest217475%_
                                 _%v217473%_
                                 _%k217466%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else217409217426%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match217408217434%_))))))))))
  (define _%gerbil/runtime/hash:fill-typed-plist!-66%_
    (lambda (_%lst217345%_ _%h217346%_)
      (let* ((_%lst217356%_ _%lst217345%_) (_%h217361%_ _%h217346%_))
        (declare (not safe))
        (_%gerbil/runtime/hash:__fill-typed-plist!-65%_
         _%lst217356%_
         _%h217361%_))))
  (define __list->hash-table
    (lambda (_%lst217295%_ . _%args217296%_)
      (let ((_%h217315%_
             (let ((_g226598_ (##apply make-hash-storage _%args217296%_)))
               (if (##structure-direct-instance-of? _g226598_ 'HashTable::t)
                   _g226598_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226598_))))))
        (let* ((_%lst217326%_ _%lst217295%_) (_%h217329%_ _%h217315%_))
          (declare (not safe))
          (__list->hash-table! _%lst217326%_ _%h217329%_))
        _%h217315%_)))
  (define list->hash-table
    (lambda (_%lst217274%_ . _%args217276%_)
      (##apply __list->hash-table _%lst217274%_ _%args217276%_)))
  (define __list->hash-table-eq
    (lambda (_%lst217227%_ . _%args217228%_)
      (let ((_%h217247%_
             (let ((_g226599_
                    (##apply make-hash-storage 'test: eq? _%args217228%_)))
               (if (##structure-direct-instance-of? _g226599_ 'HashTable::t)
                   _g226599_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226599_))))))
        (let* ((_%lst217258%_ _%lst217227%_) (_%h217261%_ _%h217247%_))
          (declare (not safe))
          (__list->hash-table! _%lst217258%_ _%h217261%_))
        _%h217247%_)))
  (define list->hash-table-eq
    (lambda (_%lst217206%_ . _%args217208%_)
      (##apply __list->hash-table-eq _%lst217206%_ _%args217208%_)))
  (define __list->hash-table-eqv
    (lambda (_%lst217159%_ . _%args217160%_)
      (let ((_%h217179%_
             (let ((_g226600_
                    (##apply make-hash-storage 'test: eqv? _%args217160%_)))
               (if (##structure-direct-instance-of? _g226600_ 'HashTable::t)
                   _g226600_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226600_))))))
        (let* ((_%lst217190%_ _%lst217159%_) (_%h217193%_ _%h217179%_))
          (declare (not safe))
          (__list->hash-table! _%lst217190%_ _%h217193%_))
        _%h217179%_)))
  (define list->hash-table-eqv
    (lambda (_%lst217138%_ . _%args217140%_)
      (##apply __list->hash-table-eqv _%lst217138%_ _%args217140%_)))
  (define __list->hash-table-symbolic
    (lambda (_%lst217091%_ . _%args217092%_)
      (let ((_%h217111%_
             (let ((_g226601_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             symbolic-hash
                             _%args217092%_)))
               (if (##structure-direct-instance-of?
                    _g226601_
                    'SymbolicTable::t)
                   _g226601_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g226601_))))))
        (let* ((_%lst217122%_ _%lst217091%_) (_%h217125%_ _%h217111%_))
          (declare (not safe))
          (__list->hash-table! _%lst217122%_ _%h217125%_))
        _%h217111%_)))
  (define list->hash-table-symbolic
    (lambda (_%lst217070%_ . _%args217072%_)
      (##apply __list->hash-table-symbolic _%lst217070%_ _%args217072%_)))
  (define __list->hash-table-string
    (lambda (_%lst217023%_ . _%args217024%_)
      (let ((_%h217043%_
             (let ((_g226602_
                    (##apply make-hash-storage
                             'test:
                             string=?
                             'hash:
                             string-hash
                             _%args217024%_)))
               (if (##structure-direct-instance-of? _g226602_ 'StringTable::t)
                   _g226602_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g226602_))))))
        (let* ((_%lst217054%_ _%lst217023%_) (_%h217057%_ _%h217043%_))
          (declare (not safe))
          (__list->hash-table! _%lst217054%_ _%h217057%_))
        _%h217043%_)))
  (define list->hash-table-string
    (lambda (_%lst217002%_ . _%args217004%_)
      (##apply __list->hash-table-string _%lst217002%_ _%args217004%_)))
  (define __list->hash-table-immediate
    (lambda (_%lst216955%_ . _%args216956%_)
      (let ((_%h216975%_
             (let ((_g226603_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             immediate-hash
                             _%args216956%_)))
               (if (##structure-direct-instance-of? _g226603_ 'HashTable::t)
                   _g226603_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226603_))))))
        (let* ((_%lst216986%_ _%lst216955%_) (_%h216989%_ _%h216975%_))
          (declare (not safe))
          (__list->hash-table! _%lst216986%_ _%h216989%_))
        _%h216975%_)))
  (define list->hash-table-immediate
    (lambda (_%lst216934%_ . _%args216936%_)
      (##apply __list->hash-table-immediate _%lst216934%_ _%args216936%_)))
  (define __plist->hash-table
    (lambda (_%lst216887%_ . _%args216888%_)
      (let ((_%h216907%_
             (let ((_g226604_ (##apply make-hash-storage _%args216888%_)))
               (if (##structure-direct-instance-of? _g226604_ 'HashTable::t)
                   _g226604_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226604_))))))
        (let* ((_%lst216918%_ _%lst216887%_) (_%h216921%_ _%h216907%_))
          (declare (not safe))
          (__plist->hash-table! _%lst216918%_ _%h216921%_))
        _%h216907%_)))
  (define plist->hash-table
    (lambda (_%lst216866%_ . _%args216868%_)
      (##apply __plist->hash-table _%lst216866%_ _%args216868%_)))
  (define __plist->hash-table-eq
    (lambda (_%lst216819%_ . _%args216820%_)
      (let ((_%h216839%_
             (let ((_g226605_
                    (##apply make-hash-storage 'test: eq? _%args216820%_)))
               (if (##structure-direct-instance-of? _g226605_ 'HashTable::t)
                   _g226605_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226605_))))))
        (let* ((_%lst216850%_ _%lst216819%_) (_%h216853%_ _%h216839%_))
          (declare (not safe))
          (__plist->hash-table! _%lst216850%_ _%h216853%_))
        _%h216839%_)))
  (define plist->hash-table-eq
    (lambda (_%lst216798%_ . _%args216800%_)
      (##apply __plist->hash-table-eq _%lst216798%_ _%args216800%_)))
  (define __plist->hash-table-eqv
    (lambda (_%lst216751%_ . _%args216752%_)
      (let ((_%h216771%_
             (let ((_g226606_
                    (##apply make-hash-storage 'test: eqv? _%args216752%_)))
               (if (##structure-direct-instance-of? _g226606_ 'HashTable::t)
                   _g226606_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226606_))))))
        (let* ((_%lst216782%_ _%lst216751%_) (_%h216785%_ _%h216771%_))
          (declare (not safe))
          (__plist->hash-table! _%lst216782%_ _%h216785%_))
        _%h216771%_)))
  (define plist->hash-table-eqv
    (lambda (_%lst216730%_ . _%args216732%_)
      (##apply __plist->hash-table-eqv _%lst216730%_ _%args216732%_)))
  (define __plist->hash-table-symbolic
    (lambda (_%lst216683%_ . _%args216684%_)
      (let ((_%h216703%_
             (let ((_g226607_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             symbolic-hash
                             _%args216684%_)))
               (if (##structure-direct-instance-of?
                    _g226607_
                    'SymbolicTable::t)
                   _g226607_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g226607_))))))
        (let* ((_%lst216714%_ _%lst216683%_) (_%h216717%_ _%h216703%_))
          (declare (not safe))
          (__plist->hash-table! _%lst216714%_ _%h216717%_))
        _%h216703%_)))
  (define plist->hash-table-symbolic
    (lambda (_%lst216662%_ . _%args216664%_)
      (##apply __plist->hash-table-symbolic _%lst216662%_ _%args216664%_)))
  (define __plist->hash-table-string
    (lambda (_%lst216615%_ . _%args216616%_)
      (let ((_%h216635%_
             (let ((_g226608_
                    (##apply make-hash-storage
                             'test:
                             string=?
                             'hash:
                             string-hash
                             _%args216616%_)))
               (if (##structure-direct-instance-of? _g226608_ 'StringTable::t)
                   _g226608_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g226608_))))))
        (let* ((_%lst216646%_ _%lst216615%_) (_%h216649%_ _%h216635%_))
          (declare (not safe))
          (__plist->hash-table! _%lst216646%_ _%h216649%_))
        _%h216635%_)))
  (define plist->hash-table-string
    (lambda (_%lst216594%_ . _%args216596%_)
      (##apply __plist->hash-table-string _%lst216594%_ _%args216596%_)))
  (define __plist->hash-table-immediate
    (lambda (_%lst216547%_ . _%args216548%_)
      (let ((_%h216567%_
             (let ((_g226609_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             immediate-hash
                             _%args216548%_)))
               (if (##structure-direct-instance-of? _g226609_ 'HashTable::t)
                   _g226609_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226609_))))))
        (let* ((_%lst216578%_ _%lst216547%_) (_%h216581%_ _%h216567%_))
          (declare (not safe))
          (__plist->hash-table! _%lst216578%_ _%h216581%_))
        _%h216567%_)))
  (define plist->hash-table-immediate
    (lambda (_%lst216526%_ . _%args216528%_)
      (##apply __plist->hash-table-immediate _%lst216526%_ _%args216528%_)))
  (define __hash-length
    (lambda (_%h216490%_)
      (let* ((_%h216500%_ _%h216490%_)
             (_%$%instance216512216514%_ _%h216500%_))
        (declare (not safe))
        (let ((_%$%object216518216523%_
               (##unchecked-structure-ref
                _%$%instance216512216514%_
                '1
                '#f
                'length))
              (_%$%method216519216524%_
               (##unchecked-structure-ref
                _%$%instance216512216514%_
                '6
                '#f
                'length)))
          (_%$%method216519216524%_ _%$%object216518216523%_)))))
  (define hash-length
    (lambda (_%h216464%_)
      (if (##structure-instance-of? _%h216464%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-length _%h216464%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@493.26-493.27"
               '(Table::template? h)
               _%h216464%_))
            '#!void))))
  (define __hash-ref__case0
    (lambda (_%h216389%_ _%key216390%_)
      (let* ((_%h216400%_ _%h216389%_)
             (_%key216405%_ _%key216390%_)
             (_%result216458%_
              (let* ((_%$%instance216415216417%_ _%h216400%_)
                     (_%key216420%_ _%key216405%_)
                     (_%default216423%_ absent-obj)
                     (_%key216435%_
                      (let ((_%owner216427%_ _%$%instance216415216417%_)
                            (_%candidate216429%_ _%key216420%_))
                        _%candidate216429%_))
                     (_%key216437%_ _%key216435%_)
                     (_%default216447%_ _%default216423%_))
                (declare (not safe))
                (let ((_%$%object216450216455%_
                       (##unchecked-structure-ref
                        _%$%instance216415216417%_
                        '1
                        '#f
                        'ref))
                      (_%$%method216451216456%_
                       (##unchecked-structure-ref
                        _%$%instance216415216417%_
                        '8
                        '#f
                        'ref)))
                  (_%$%method216451216456%_
                   _%$%object216450216455%_
                   _%key216437%_
                   _%default216447%_)))))
        (if (eq? _%result216458%_ (macro-absent-obj))
            (raise-unbound-key-error
             'hash-ref
             '"unknown hash key"
             'hash:
             _%h216400%_
             'key:
             _%key216405%_)
            _%result216458%_))))
  (define hash-ref__case0
    (lambda (_%h216347%_ _%key216348%_)
      (if (##structure-instance-of? _%h216347%_ 'Table::template::t)
          (let* ((_%key216364%_ _%key216348%_)
                 (_%key216376%_
                  (let ((_%owner216368%_ _%h216347%_)
                        (_%candidate216370%_ _%key216364%_))
                    ((let* ((_%obj216373%_ _%owner216368%_)
                            (__method226610
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj216373%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method226610
                           (let ()
                             (declare (not safe))
                             (__method226610 _%obj216373%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj216373%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate216370%_))))
            (declare (not safe))
            (__hash-ref__case0 _%h216347%_ _%key216376%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@498.6-498.7"
               '(Table::template? h)
               _%h216347%_))
            '#!void))))
  (define __hash-ref__case1
    (lambda (_%h216267%_ _%key216268%_ _%default216269%_)
      (let* ((_%h216279%_ _%h216267%_)
             (_%key216284%_ _%key216268%_)
             (_%default216287%_ _%default216269%_)
             (_%value216340%_
              (let* ((_%$%instance216297216299%_ _%h216279%_)
                     (_%key216302%_ _%key216284%_)
                     (_%default216305%_ _%default216287%_)
                     (_%key216317%_
                      (let ((_%owner216309%_ _%$%instance216297216299%_)
                            (_%candidate216311%_ _%key216302%_))
                        _%candidate216311%_))
                     (_%key216319%_ _%key216317%_)
                     (_%default216329%_ _%default216305%_))
                (declare (not safe))
                (let ((_%$%object216332216337%_
                       (##unchecked-structure-ref
                        _%$%instance216297216299%_
                        '1
                        '#f
                        'ref))
                      (_%$%method216333216338%_
                       (##unchecked-structure-ref
                        _%$%instance216297216299%_
                        '8
                        '#f
                        'ref)))
                  (_%$%method216333216338%_
                   _%$%object216332216337%_
                   _%key216319%_
                   _%default216329%_)))))
        (if (eq? _%value216340%_ (macro-absent-obj))
            (raise-unbound-key-error
             'hash-ref
             '"unknown hash key"
             'hash:
             _%h216279%_
             'key:
             _%key216284%_)
            _%value216340%_))))
  (define hash-ref__case1
    (lambda (_%h216221%_ _%key216222%_ _%default216223%_)
      (if (##structure-instance-of? _%h216221%_ 'Table::template::t)
          (let* ((_%key216239%_ _%key216222%_)
                 (_%default216242%_ _%default216223%_)
                 (_%key216254%_
                  (let ((_%owner216246%_ _%h216221%_)
                        (_%candidate216248%_ _%key216239%_))
                    ((let* ((_%obj216251%_ _%owner216246%_)
                            (__method226611
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj216251%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method226611
                           (let ()
                             (declare (not safe))
                             (__method226611 _%obj216251%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj216251%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate216248%_))))
            (declare (not safe))
            (__hash-ref__case1 _%h216221%_ _%key216254%_ _%default216242%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@504.6-504.7"
               '(Table::template? h)
               _%h216221%_))
            '#!void))))
  (define hash-ref__0
    (lambda (_%$%arg212771216137%_ _%$%arg212772216138%_)
      (let* ((_%h216149%_ _%$%arg212771216137%_)
             (_%key216152%_ _%$%arg212772216138%_))
        (if (##structure-instance-of? _%h216149%_ 'Table::template::t)
            (let ((_%key216173%_
                   (let ((_%owner216165%_ _%h216149%_)
                         (_%candidate216167%_ _%key216152%_))
                     ((let* ((_%obj216170%_ _%owner216165%_)
                             (__method226612
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj216170%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method226612
                            (let ()
                              (declare (not safe))
                              (__method226612 _%obj216170%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj216170%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate216167%_))))
              (declare (not safe))
              (__hash-ref__case0 _%h216149%_ _%key216173%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/hash
                 '(Table::template? h)
                 _%h216149%_))
              '#!void)))))
  (define hash-ref__1
    (lambda (_%$%arg212773216175%_ _%$%arg212774216176%_ _%$%arg212775216177%_)
      (let* ((_%h216187%_ _%$%arg212773216175%_)
             (_%key216190%_ _%$%arg212774216176%_)
             (_%default216193%_ _%$%arg212775216177%_))
        (if (##structure-instance-of? _%h216187%_ 'Table::template::t)
            (let ((_%key216215%_
                   (let ((_%owner216207%_ _%h216187%_)
                         (_%candidate216209%_ _%key216190%_))
                     ((let* ((_%obj216212%_ _%owner216207%_)
                             (__method226613
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj216212%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method226613
                            (let ()
                              (declare (not safe))
                              (__method226613 _%obj216212%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj216212%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate216209%_))))
              (declare (not safe))
              (__hash-ref__case1 _%h216187%_ _%key216215%_ _%default216193%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/hash
                 '(Table::template? h)
                 _%h216187%_))
              '#!void)))))
  (define hash-ref
    (lambda (_g226724_ _g226725_ #!optional (_g226726_ '#!missing-argument))
      (cond ((##eq? _g226726_ '#!missing-argument)
             (hash-ref__0 _g226724_ _g226725_))
            (else (hash-ref__1 _g226724_ _g226725_ _g226726_)))))
  (define __hash-get
    (lambda (_%h216064%_ _%key216065%_)
      (let* ((_%h216075%_ _%h216064%_)
             (_%key216080%_ _%key216065%_)
             (_%$%instance216090216092%_ _%h216075%_)
             (_%key216095%_ _%key216080%_)
             (_%default216098%_ '#f)
             (_%key216110%_
              (let ((_%owner216102%_ _%$%instance216090216092%_)
                    (_%candidate216104%_ _%key216095%_))
                _%candidate216104%_))
             (_%key216112%_ _%key216110%_)
             (_%default216122%_ _%default216098%_))
        (declare (not safe))
        (let ((_%$%object216125216130%_
               (##unchecked-structure-ref
                _%$%instance216090216092%_
                '1
                '#f
                'ref))
              (_%$%method216126216131%_
               (##unchecked-structure-ref
                _%$%instance216090216092%_
                '8
                '#f
                'ref)))
          (_%$%method216126216131%_
           _%$%object216125216130%_
           _%key216112%_
           _%default216122%_)))))
  (define hash-get
    (lambda (_%h216023%_ _%key216024%_)
      (if (##structure-instance-of? _%h216023%_ 'Table::template::t)
          (let* ((_%key216040%_ _%key216024%_)
                 (_%key216052%_
                  (let ((_%owner216044%_ _%h216023%_)
                        (_%candidate216046%_ _%key216040%_))
                    ((let* ((_%obj216049%_ _%owner216044%_)
                            (__method226614
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj216049%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method226614
                           (let ()
                             (declare (not safe))
                             (__method226614 _%obj216049%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj216049%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate216046%_))))
            (declare (not safe))
            (__hash-get _%h216023%_ _%key216052%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@511.23-511.24"
               '(Table::template? h)
               _%h216023%_))
            '#!void))))
  (define __hash-put!
    (lambda (_%h215936%_ _%key215937%_ _%value215938%_)
      (let* ((_%h215948%_ _%h215936%_)
             (_%key215953%_ _%key215937%_)
             (_%value215956%_ _%value215938%_))
        (let* ((_%$%instance215966215968%_ _%h215948%_)
               (_%key215971%_ _%key215953%_)
               (_%value215974%_ _%value215956%_)
               (_%key215986%_
                (let ((_%owner215978%_ _%$%instance215966215968%_)
                      (_%candidate215980%_ _%key215971%_))
                  _%candidate215980%_))
               (_%key215988%_ _%key215986%_)
               (_%value216006%_
                (let ((_%owner215998%_ _%$%instance215966215968%_)
                      (_%candidate216000%_ _%value215974%_))
                  _%candidate216000%_))
               (_%value216008%_ _%value216006%_))
          (declare (not safe))
          (let ((_%$%object216012216017%_
                 (##unchecked-structure-ref
                  _%$%instance215966215968%_
                  '1
                  '#f
                  'set!))
                (_%$%method216013216018%_
                 (##unchecked-structure-ref
                  _%$%instance215966215968%_
                  '9
                  '#f
                  'set!)))
            (_%$%method216013216018%_
             _%$%object216012216017%_
             _%key215988%_
             _%value216008%_)))
        '#!void)))
  (define hash-put!
    (lambda (_%h215880%_ _%key215881%_ _%value215882%_)
      (if (##structure-instance-of? _%h215880%_ 'Table::template::t)
          (let* ((_%key215898%_ _%key215881%_)
                 (_%value215901%_ _%value215882%_)
                 (_%key215913%_
                  (let ((_%owner215905%_ _%h215880%_)
                        (_%candidate215907%_ _%key215898%_))
                    ((let* ((_%obj215910%_ _%owner215905%_)
                            (__method226615
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj215910%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method226615
                           (let ()
                             (declare (not safe))
                             (__method226615 _%obj215910%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj215910%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate215907%_)))
                 (_%value215923%_
                  (let ((_%owner215915%_ _%h215880%_)
                        (_%candidate215917%_ _%value215901%_))
                    ((let* ((_%obj215920%_ _%owner215915%_)
                            (__method226616
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj215920%_
                                '|[:0:]#Table::check-argument-1|))))
                       (if __method226616
                           (let ()
                             (declare (not safe))
                             (__method226616 _%obj215920%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj215920%_
                                      '|[:0:]#Table::check-argument-1|))
                             '#!void)))
                     _%candidate215917%_))))
            (declare (not safe))
            (__hash-put! _%h215880%_ _%key215913%_ _%value215923%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@515.24-515.25"
               '(Table::template? h)
               _%h215880%_))
            '#!void))))
  (define __hash-update!__case0
    (lambda (_%h215775%_ _%key215776%_ _%update215777%_)
      (let* ((_%h215788%_ _%h215775%_)
             (_%key215793%_ _%key215776%_)
             (_%update215796%_ _%update215777%_))
        (let* ((_%$%instance215806215809%_ _%h215788%_)
               (_%key215812%_ _%key215793%_)
               (_%proc215815%_ _%update215796%_)
               (_%default215818%_ '#!void)
               (_%key215830%_
                (let ((_%owner215822%_ _%$%instance215806215809%_)
                      (_%candidate215824%_ _%key215812%_))
                  _%candidate215824%_))
               (_%key215832%_ _%key215830%_)
               (_%proc215860%_
                (begin
                  (let ((_%val215843%_ _%proc215815%_)) _%val215843%_)
                  (let ((_%owner215846%_ _%$%instance215806215809%_)
                        (_%candidate215848%_ _%proc215815%_))
                    _%candidate215848%_)))
               (_%proc215862%_ _%proc215860%_)
               (_%default215866%_ _%default215818%_))
          (declare (not safe))
          (let ((_%$%object215869215874%_
                 (##unchecked-structure-ref
                  _%$%instance215806215809%_
                  '1
                  '#f
                  'update!))
                (_%$%method215870215875%_
                 (##unchecked-structure-ref
                  _%$%instance215806215809%_
                  '10
                  '#f
                  'update!)))
            (_%$%method215870215875%_
             _%$%object215869215874%_
             _%key215832%_
             _%proc215862%_
             _%default215866%_)))
        '#!void)))
  (define hash-update!__case0
    (lambda (_%h215709%_ _%key215710%_ _%update215711%_)
      (if (##structure-instance-of? _%h215709%_ 'Table::template::t)
          (let ((_%key215728%_ _%key215710%_))
            (if (procedure? _%update215711%_)
                (let* ((_%update215732%_ _%update215711%_)
                       (_%key215745%_
                        (let ((_%owner215737%_ _%h215709%_)
                              (_%candidate215739%_ _%key215728%_))
                          ((let* ((_%obj215742%_ _%owner215737%_)
                                  (__method226617
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj215742%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method226617
                                 (let ()
                                   (declare (not safe))
                                   (__method226617 _%obj215742%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj215742%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate215739%_)))
                       (_%update215761%_
                        (let ((_%owner215747%_ _%h215709%_)
                              (_%candidate215749%_ _%update215732%_))
                          (let ((_%check215755%_
                                 (let* ((_%obj215752%_ _%owner215747%_)
                                        (__method226618
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj215752%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method226618
                                       (let ()
                                         (declare (not safe))
                                         (__method226618 _%obj215752%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj215752%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check215755%_ identity)
                                _%candidate215749%_
                                (lambda (_%$%arg215720215758%_)
                                  (_%check215755%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate215749%_
                                      _%$%arg215720215758%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case0
                   _%h215709%_
                   _%key215745%_
                   _%update215761%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     '"\"gerbil/runtime/hash.ss\"@521.34-521.40"
                     'procedure?
                     _%update215711%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@521.6-521.7"
               '(Table::template? h)
               _%h215709%_))
            '#!void))))
  (define __hash-update!__case1
    (lambda (_%h215599%_ _%key215600%_ _%update215601%_ _%default215602%_)
      (let* ((_%h215613%_ _%h215599%_)
             (_%key215618%_ _%key215600%_)
             (_%update215621%_ _%update215601%_)
             (_%default215624%_ _%default215602%_))
        (let* ((_%$%instance215634215637%_ _%h215613%_)
               (_%key215640%_ _%key215618%_)
               (_%proc215643%_ _%update215621%_)
               (_%default215646%_ _%default215624%_)
               (_%key215658%_
                (let ((_%owner215650%_ _%$%instance215634215637%_)
                      (_%candidate215652%_ _%key215640%_))
                  _%candidate215652%_))
               (_%key215660%_ _%key215658%_)
               (_%proc215688%_
                (begin
                  (let ((_%val215671%_ _%proc215643%_)) _%val215671%_)
                  (let ((_%owner215674%_ _%$%instance215634215637%_)
                        (_%candidate215676%_ _%proc215643%_))
                    _%candidate215676%_)))
               (_%proc215690%_ _%proc215688%_)
               (_%default215694%_ _%default215646%_))
          (declare (not safe))
          (let ((_%$%object215697215702%_
                 (##unchecked-structure-ref
                  _%$%instance215634215637%_
                  '1
                  '#f
                  'update!))
                (_%$%method215698215703%_
                 (##unchecked-structure-ref
                  _%$%instance215634215637%_
                  '10
                  '#f
                  'update!)))
            (_%$%method215698215703%_
             _%$%object215697215702%_
             _%key215660%_
             _%proc215690%_
             _%default215694%_)))
        '#!void)))
  (define hash-update!__case1
    (lambda (_%h215529%_ _%key215530%_ _%update215531%_ _%default215532%_)
      (if (##structure-instance-of? _%h215529%_ 'Table::template::t)
          (let ((_%key215549%_ _%key215530%_))
            (if (procedure? _%update215531%_)
                (let* ((_%update215553%_ _%update215531%_)
                       (_%default215557%_ _%default215532%_)
                       (_%key215569%_
                        (let ((_%owner215561%_ _%h215529%_)
                              (_%candidate215563%_ _%key215549%_))
                          ((let* ((_%obj215566%_ _%owner215561%_)
                                  (__method226619
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj215566%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method226619
                                 (let ()
                                   (declare (not safe))
                                   (__method226619 _%obj215566%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj215566%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate215563%_)))
                       (_%update215585%_
                        (let ((_%owner215571%_ _%h215529%_)
                              (_%candidate215573%_ _%update215553%_))
                          (let ((_%check215579%_
                                 (let* ((_%obj215576%_ _%owner215571%_)
                                        (__method226620
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj215576%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method226620
                                       (let ()
                                         (declare (not safe))
                                         (__method226620 _%obj215576%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj215576%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check215579%_ identity)
                                _%candidate215573%_
                                (lambda (_%$%arg215541215582%_)
                                  (_%check215579%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate215573%_
                                      _%$%arg215541215582%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case1
                   _%h215529%_
                   _%key215569%_
                   _%update215585%_
                   _%default215557%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     '"\"gerbil/runtime/hash.ss\"@525.34-525.40"
                     'procedure?
                     _%update215531%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@525.6-525.7"
               '(Table::template? h)
               _%h215529%_))
            '#!void))))
  (define hash-update!__0
    (lambda (_%$%arg212999215399%_ _%$%arg213000215400%_ _%$%arg213001215401%_)
      (let* ((_%h215412%_ _%$%arg212999215399%_)
             (_%key215415%_ _%$%arg213000215400%_)
             (_%update215418%_ _%$%arg213001215401%_))
        (if (##structure-instance-of? _%h215412%_ 'Table::template::t)
            (if (procedure? _%update215418%_)
                (let* ((_%key215442%_
                        (let ((_%owner215434%_ _%h215412%_)
                              (_%candidate215436%_ _%key215415%_))
                          ((let* ((_%obj215439%_ _%owner215434%_)
                                  (__method226621
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj215439%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method226621
                                 (let ()
                                   (declare (not safe))
                                   (__method226621 _%obj215439%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj215439%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate215436%_)))
                       (_%update215458%_
                        (let ((_%owner215444%_ _%h215412%_)
                              (_%candidate215446%_ _%update215418%_))
                          (let ((_%check215452%_
                                 (let* ((_%obj215449%_ _%owner215444%_)
                                        (__method226622
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj215449%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method226622
                                       (let ()
                                         (declare (not safe))
                                         (__method226622 _%obj215449%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj215449%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check215452%_ identity)
                                _%candidate215446%_
                                (lambda (_%$%arg215421215455%_)
                                  (_%check215452%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate215446%_
                                      _%$%arg215421215455%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case0
                   _%h215412%_
                   _%key215442%_
                   _%update215458%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     'gerbil/runtime/hash
                     'procedure?
                     _%update215418%_))
                  '#!void))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/hash
                 '(Table::template? h)
                 _%h215412%_))
              '#!void)))))
  (define hash-update!__1
    (lambda (_%$%arg213002215460%_
             _%$%arg213003215461%_
             _%$%arg213004215462%_
             _%$%arg213005215463%_)
      (let* ((_%h215473%_ _%$%arg213002215460%_)
             (_%key215476%_ _%$%arg213003215461%_)
             (_%update215479%_ _%$%arg213004215462%_)
             (_%default215482%_ _%$%arg213005215463%_))
        (if (##structure-instance-of? _%h215473%_ 'Table::template::t)
            (if (procedure? _%update215479%_)
                (let* ((_%key215507%_
                        (let ((_%owner215499%_ _%h215473%_)
                              (_%candidate215501%_ _%key215476%_))
                          ((let* ((_%obj215504%_ _%owner215499%_)
                                  (__method226623
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj215504%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method226623
                                 (let ()
                                   (declare (not safe))
                                   (__method226623 _%obj215504%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj215504%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate215501%_)))
                       (_%update215523%_
                        (let ((_%owner215509%_ _%h215473%_)
                              (_%candidate215511%_ _%update215479%_))
                          (let ((_%check215517%_
                                 (let* ((_%obj215514%_ _%owner215509%_)
                                        (__method226624
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj215514%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method226624
                                       (let ()
                                         (declare (not safe))
                                         (__method226624 _%obj215514%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj215514%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check215517%_ identity)
                                _%candidate215511%_
                                (lambda (_%$%arg215485215520%_)
                                  (_%check215517%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate215511%_
                                      _%$%arg215485215520%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case1
                   _%h215473%_
                   _%key215507%_
                   _%update215523%_
                   _%default215482%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     'gerbil/runtime/hash
                     'procedure?
                     _%update215479%_))
                  '#!void))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/hash
                 '(Table::template? h)
                 _%h215473%_))
              '#!void)))))
  (define hash-update!
    (lambda (_g226727_
             _g226728_
             _g226729_
             #!optional
             (_g226730_ '#!missing-argument))
      (cond ((##eq? _g226730_ '#!missing-argument)
             (hash-update!__0 _g226727_ _g226728_ _g226729_))
            (else (hash-update!__1 _g226727_ _g226728_ _g226729_ _g226730_)))))
  (define __hash-remove!
    (lambda (_%h215333%_ _%key215334%_)
      (let* ((_%h215344%_ _%h215333%_) (_%key215349%_ _%key215334%_))
        (let* ((_%$%instance215359215361%_ _%h215344%_)
               (_%key215364%_ _%key215349%_)
               (_%key215376%_
                (let ((_%owner215368%_ _%$%instance215359215361%_)
                      (_%candidate215370%_ _%key215364%_))
                  _%candidate215370%_))
               (_%key215378%_ _%key215376%_))
          (declare (not safe))
          (let ((_%$%object215387215392%_
                 (##unchecked-structure-ref
                  _%$%instance215359215361%_
                  '1
                  '#f
                  'delete!))
                (_%$%method215388215393%_
                 (##unchecked-structure-ref
                  _%$%instance215359215361%_
                  '4
                  '#f
                  'delete!)))
            (_%$%method215388215393%_ _%$%object215387215392%_ _%key215378%_)))
        '#!void)))
  (define hash-remove!
    (lambda (_%h215292%_ _%key215293%_)
      (if (##structure-instance-of? _%h215292%_ 'Table::template::t)
          (let* ((_%key215309%_ _%key215293%_)
                 (_%key215321%_
                  (let ((_%owner215313%_ _%h215292%_)
                        (_%candidate215315%_ _%key215309%_))
                    ((let* ((_%obj215318%_ _%owner215313%_)
                            (__method226625
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj215318%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method226625
                           (let ()
                             (declare (not safe))
                             (__method226625 _%obj215318%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj215318%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate215315%_))))
            (declare (not safe))
            (__hash-remove! _%h215292%_ _%key215321%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@530.27-530.28"
               '(Table::template? h)
               _%h215292%_))
            '#!void))))
  (define __hash-key?
    (lambda (_%h215220%_ _%key215221%_)
      (let* ((_%h215231%_ _%h215220%_) (_%key215236%_ _%key215221%_))
        (not (eq? (let* ((_%$%instance215246215248%_ _%h215231%_)
                         (_%key215251%_ _%key215236%_)
                         (_%default215254%_ absent-value)
                         (_%key215266%_
                          (let ((_%owner215258%_ _%$%instance215246215248%_)
                                (_%candidate215260%_ _%key215251%_))
                            _%candidate215260%_))
                         (_%key215268%_ _%key215266%_)
                         (_%default215278%_ _%default215254%_))
                    (declare (not safe))
                    (let ((_%$%object215281215286%_
                           (##unchecked-structure-ref
                            _%$%instance215246215248%_
                            '1
                            '#f
                            'ref))
                          (_%$%method215282215287%_
                           (##unchecked-structure-ref
                            _%$%instance215246215248%_
                            '8
                            '#f
                            'ref)))
                      (_%$%method215282215287%_
                       _%$%object215281215286%_
                       _%key215268%_
                       _%default215278%_)))
                  absent-value)))))
  (define hash-key?
    (lambda (_%h215179%_ _%key215180%_)
      (if (##structure-instance-of? _%h215179%_ 'Table::template::t)
          (let* ((_%key215196%_ _%key215180%_)
                 (_%key215208%_
                  (let ((_%owner215200%_ _%h215179%_)
                        (_%candidate215202%_ _%key215196%_))
                    ((let* ((_%obj215205%_ _%owner215200%_)
                            (__method226626
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj215205%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method226626
                           (let ()
                             (declare (not safe))
                             (__method226626 _%obj215205%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj215205%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate215202%_))))
            (declare (not safe))
            (__hash-key? _%h215179%_ _%key215208%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@535.24-535.25"
               '(Table::template? h)
               _%h215179%_))
            '#!void))))
  (define __hash->list
    (lambda (_%h215117%_)
      (let* ((_%h215127%_ _%h215117%_) (_%lst215140%_ '()))
        (let* ((_%$%instance215141215143%_ _%h215127%_)
               (_%proc215149%_
                (lambda (_%k215146%_ _%v215147%_)
                  (set! _%lst215140%_
                        (cons (cons _%k215146%_ _%v215147%_) _%lst215140%_))))
               (_%proc215156%_
                (let ((_%val215153%_ _%proc215149%_)) _%val215153%_))
               (_%proc215158%_ _%proc215156%_))
          (declare (not safe))
          (let ((_%$%object215168215173%_
                 (##unchecked-structure-ref
                  _%$%instance215141215143%_
                  '1
                  '#f
                  'for-each))
                (_%$%method215169215174%_
                 (##unchecked-structure-ref
                  _%$%instance215141215143%_
                  '5
                  '#f
                  'for-each)))
            (_%$%method215169215174%_
             _%$%object215168215173%_
             _%proc215158%_)))
        _%lst215140%_)))
  (define hash->list
    (lambda (_%h215091%_)
      (if (##structure-instance-of? _%h215091%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash->list _%h215091%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@539.25-539.26"
               '(Table::template? h)
               _%h215091%_))
            '#!void))))
  (define __hash->plist
    (lambda (_%h215029%_)
      (let* ((_%h215039%_ _%h215029%_) (_%lst215052%_ '()))
        (let* ((_%$%instance215053215055%_ _%h215039%_)
               (_%proc215061%_
                (lambda (_%k215058%_ _%v215059%_)
                  (set! _%lst215052%_
                        (cons _%k215058%_ (cons _%v215059%_ _%lst215052%_)))))
               (_%proc215068%_
                (let ((_%val215065%_ _%proc215061%_)) _%val215065%_))
               (_%proc215070%_ _%proc215068%_))
          (declare (not safe))
          (let ((_%$%object215080215085%_
                 (##unchecked-structure-ref
                  _%$%instance215053215055%_
                  '1
                  '#f
                  'for-each))
                (_%$%method215081215086%_
                 (##unchecked-structure-ref
                  _%$%instance215053215055%_
                  '5
                  '#f
                  'for-each)))
            (_%$%method215081215086%_
             _%$%object215080215085%_
             _%proc215070%_)))
        _%lst215052%_)))
  (define hash->plist
    (lambda (_%h215003%_)
      (if (##structure-instance-of? _%h215003%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash->plist _%h215003%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@545.26-545.27"
               '(Table::template? h)
               _%h215003%_))
            '#!void))))
  (define __hash-for-each
    (lambda (_%proc214943%_ _%h214944%_)
      (let* ((_%proc214954%_ _%proc214943%_) (_%h214959%_ _%h214944%_))
        (let* ((_%$%instance214969214971%_ _%h214959%_)
               (_%proc214974%_ _%proc214954%_)
               (_%proc214981%_
                (let ((_%val214978%_ _%proc214974%_)) _%val214978%_))
               (_%proc214983%_ _%proc214981%_))
          (declare (not safe))
          (let ((_%$%object214992214997%_
                 (##unchecked-structure-ref
                  _%$%instance214969214971%_
                  '1
                  '#f
                  'for-each))
                (_%$%method214993214998%_
                 (##unchecked-structure-ref
                  _%$%instance214969214971%_
                  '5
                  '#f
                  'for-each)))
            (_%$%method214993214998%_
             _%$%object214992214997%_
             _%proc214983%_)))
        '#!void)))
  (define hash-for-each
    (lambda (_%proc214911%_ _%h214912%_)
      (if (procedure? _%proc214911%_)
          (let ((_%proc214923%_ _%proc214911%_))
            (if (##structure-instance-of? _%h214912%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-for-each _%proc214923%_ _%h214912%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     '"\"gerbil/runtime/hash.ss\"@551.51-551.52"
                     '(Table::template? h)
                     _%h214912%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@551.28-551.32"
               'procedure?
               _%proc214911%_))
            '#!void))))
  (define __hash-map
    (lambda (_%proc214845%_ _%h214846%_)
      (let* ((_%proc214856%_ _%proc214845%_)
             (_%h214861%_ _%h214846%_)
             (_%result214872%_ '()))
        (let* ((_%$%instance214873214875%_ _%h214861%_)
               (_%proc214881%_
                (lambda (_%k214878%_ _%v214879%_)
                  (set! _%result214872%_
                        (cons (let ()
                                (declare (not safe))
                                (_%proc214856%_ _%k214878%_ _%v214879%_))
                              _%result214872%_))))
               (_%proc214888%_
                (let ((_%val214885%_ _%proc214881%_)) _%val214885%_))
               (_%proc214890%_ _%proc214888%_))
          (declare (not safe))
          (let ((_%$%object214900214905%_
                 (##unchecked-structure-ref
                  _%$%instance214873214875%_
                  '1
                  '#f
                  'for-each))
                (_%$%method214901214906%_
                 (##unchecked-structure-ref
                  _%$%instance214873214875%_
                  '5
                  '#f
                  'for-each)))
            (_%$%method214901214906%_
             _%$%object214900214905%_
             _%proc214890%_)))
        _%result214872%_)))
  (define hash-map
    (lambda (_%proc214812%_ _%h214813%_)
      (if (procedure? _%proc214812%_)
          (let ((_%proc214824%_ _%proc214812%_))
            (if (##structure-instance-of? _%h214813%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-map _%proc214824%_ _%h214813%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     '"\"gerbil/runtime/hash.ss\"@556.47-556.48"
                     '(Table::template? h)
                     _%h214813%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@556.25-556.29"
               'procedure?
               _%proc214812%_))
            '#!void))))
  (define __hash-fold
    (lambda (_%proc214741%_ _%iv214742%_ _%h214743%_)
      (let* ((_%proc214753%_ _%proc214741%_)
             (_%iv214758%_ _%iv214742%_)
             (_%h214761%_ _%h214743%_)
             (_%result214772%_ _%iv214758%_))
        (let* ((_%$%instance214776214778%_ _%h214761%_)
               (_%proc214784%_
                (lambda (_%k214781%_ _%v214782%_)
                  (set! _%result214772%_
                        (let ()
                          (declare (not safe))
                          (_%proc214753%_
                           _%k214781%_
                           _%v214782%_
                           _%result214772%_)))))
               (_%proc214791%_
                (let ((_%val214788%_ _%proc214784%_)) _%val214788%_))
               (_%proc214793%_ _%proc214791%_))
          (declare (not safe))
          (let ((_%$%object214800214805%_
                 (##unchecked-structure-ref
                  _%$%instance214776214778%_
                  '1
                  '#f
                  'for-each))
                (_%$%method214801214806%_
                 (##unchecked-structure-ref
                  _%$%instance214776214778%_
                  '5
                  '#f
                  'for-each)))
            (_%$%method214801214806%_
             _%$%object214800214805%_
             _%proc214793%_)))
        _%result214772%_)))
  (define hash-fold
    (lambda (_%proc214703%_ _%iv214704%_ _%h214705%_)
      (if (procedure? _%proc214703%_)
          (let* ((_%proc214716%_ _%proc214703%_) (_%iv214722%_ _%iv214704%_))
            (if (##structure-instance-of? _%h214705%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-fold _%proc214716%_ _%iv214722%_ _%h214705%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     '"\"gerbil/runtime/hash.ss\"@562.67-562.68"
                     '(Table::template? h)
                     _%h214705%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@562.28-562.32"
               'procedure?
               _%proc214703%_))
            '#!void))))
  (define __hash-find__case0
    (lambda (_%proc214638%_ _%h214639%_)
      (let* ((_%proc214649%_ _%proc214638%_)
             (_%h214654%_ _%h214639%_)
             (_%proc214676%_ _%proc214649%_)
             (_%h214679%_ _%h214654%_)
             (_%default-value214682%_ '#f))
        (declare (not safe))
        (__hash-find__case1
         _%proc214676%_
         _%h214679%_
         _%default-value214682%_))))
  (define hash-find__case0
    (lambda (_%proc214604%_ _%h214605%_)
      (if (procedure? _%proc214604%_)
          (let ((_%proc214616%_ _%proc214604%_))
            (if (##structure-instance-of? _%h214605%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-find__case0 _%proc214616%_ _%h214605%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     '"\"gerbil/runtime/hash.ss\"@569.28-569.29"
                     '(Table::template? h)
                     _%h214605%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@569.6-569.10"
               'procedure?
               _%proc214604%_))
            '#!void))))
  (define __hash-find__case1
    (lambda (_%proc214529%_ _%h214530%_ _%default-value214531%_)
      (let* ((_%proc214541%_ _%proc214529%_)
             (_%h214546%_ _%h214530%_)
             (_%default-value214549%_ _%default-value214531%_))
        (##call-with-current-continuation
         (lambda (_%return214560%_)
           (let* ((_%$%instance214561214563%_ _%h214546%_)
                  (_%proc214572%_
                   (lambda (_%k214566%_ _%v214567%_)
                     (let ((_%$e214569%_
                            (let ()
                              (declare (not safe))
                              (_%proc214541%_ _%k214566%_ _%v214567%_))))
                       (if _%$e214569%_
                           (_%return214560%_ _%$e214569%_)
                           '#!void))))
                  (_%proc214579%_
                   (let ((_%val214576%_ _%proc214572%_)) _%val214576%_))
                  (_%proc214581%_ _%proc214579%_))
             (declare (not safe))
             (let ((_%$%object214591214596%_
                    (##unchecked-structure-ref
                     _%$%instance214561214563%_
                     '1
                     '#f
                     'for-each))
                   (_%$%method214592214597%_
                    (##unchecked-structure-ref
                     _%$%instance214561214563%_
                     '5
                     '#f
                     'for-each)))
               (_%$%method214592214597%_
                _%$%object214591214596%_
                _%proc214581%_)))
           _%default-value214549%_)))))
  (define hash-find__case1
    (lambda (_%proc214491%_ _%h214492%_ _%default-value214493%_)
      (if (procedure? _%proc214491%_)
          (let ((_%proc214504%_ _%proc214491%_))
            (if (##structure-instance-of? _%h214492%_ 'Table::template::t)
                (let ((_%default-value214514%_ _%default-value214493%_))
                  (declare (not safe))
                  (__hash-find__case1
                   _%proc214504%_
                   _%h214492%_
                   _%default-value214514%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     '"\"gerbil/runtime/hash.ss\"@572.28-572.29"
                     '(Table::template? h)
                     _%h214492%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@572.6-572.10"
               'procedure?
               _%proc214491%_))
            '#!void))))
  (define hash-find__0
    (lambda (_%$%arg213267214418%_ _%$%arg213268214419%_)
      (let* ((_%proc214432%_ _%$%arg213267214418%_)
             (_%h214435%_ _%$%arg213268214419%_))
        (if (procedure? _%proc214432%_)
            (if (##structure-instance-of? _%h214435%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-find__case0 _%proc214432%_ _%h214435%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     'gerbil/runtime/hash
                     '(Table::template? h)
                     _%h214435%_))
                  '#!void))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/hash
                 'procedure?
                 _%proc214432%_))
              '#!void)))))
  (define hash-find__1
    (lambda (_%$%arg213269214450%_ _%$%arg213270214451%_ _%$%arg213271214452%_)
      (let* ((_%proc214464%_ _%$%arg213269214450%_)
             (_%h214467%_ _%$%arg213270214451%_)
             (_%default-value214470%_ _%$%arg213271214452%_))
        (if (procedure? _%proc214464%_)
            (if (##structure-instance-of? _%h214467%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-find__case1
                   _%proc214464%_
                   _%h214467%_
                   _%default-value214470%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (__raise-contract-violation
                     'gerbil/runtime/hash
                     '(Table::template? h)
                     _%h214467%_))
                  '#!void))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/hash
                 'procedure?
                 _%proc214464%_))
              '#!void)))))
  (define hash-find
    (lambda (_g226731_ _g226732_ #!optional (_g226733_ '#!missing-argument))
      (cond ((##eq? _g226733_ '#!missing-argument)
             (hash-find__0 _g226731_ _g226732_))
            (else (hash-find__1 _g226731_ _g226732_ _g226733_)))))
  (define __hash-keys
    (lambda (_%h214354%_)
      (let* ((_%h214364%_ _%h214354%_) (_%result214377%_ '()))
        (let* ((_%$%instance214378214380%_ _%h214364%_)
               (_%proc214386%_
                (lambda (_%k214383%_ _%v214384%_)
                  (set! _%result214377%_ (cons _%k214383%_ _%result214377%_))))
               (_%proc214393%_
                (let ((_%val214390%_ _%proc214386%_)) _%val214390%_))
               (_%proc214395%_ _%proc214393%_))
          (declare (not safe))
          (let ((_%$%object214405214410%_
                 (##unchecked-structure-ref
                  _%$%instance214378214380%_
                  '1
                  '#f
                  'for-each))
                (_%$%method214406214411%_
                 (##unchecked-structure-ref
                  _%$%instance214378214380%_
                  '5
                  '#f
                  'for-each)))
            (_%$%method214406214411%_
             _%$%object214405214410%_
             _%proc214395%_)))
        _%result214377%_)))
  (define hash-keys
    (lambda (_%h214328%_)
      (if (##structure-instance-of? _%h214328%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-keys _%h214328%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@578.24-578.25"
               '(Table::template? h)
               _%h214328%_))
            '#!void))))
  (define __hash-values
    (lambda (_%h214266%_)
      (let* ((_%h214276%_ _%h214266%_) (_%result214289%_ '()))
        (let* ((_%$%instance214290214292%_ _%h214276%_)
               (_%proc214298%_
                (lambda (_%k214295%_ _%v214296%_)
                  (set! _%result214289%_ (cons _%v214296%_ _%result214289%_))))
               (_%proc214305%_
                (let ((_%val214302%_ _%proc214298%_)) _%val214302%_))
               (_%proc214307%_ _%proc214305%_))
          (declare (not safe))
          (let ((_%$%object214317214322%_
                 (##unchecked-structure-ref
                  _%$%instance214290214292%_
                  '1
                  '#f
                  'for-each))
                (_%$%method214318214323%_
                 (##unchecked-structure-ref
                  _%$%instance214290214292%_
                  '5
                  '#f
                  'for-each)))
            (_%$%method214318214323%_
             _%$%object214317214322%_
             _%proc214307%_)))
        _%result214289%_)))
  (define hash-values
    (lambda (_%h214240%_)
      (if (##structure-instance-of? _%h214240%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-values _%h214240%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@584.26-584.27"
               '(Table::template? h)
               _%h214240%_))
            '#!void))))
  (define @contract-hash-copy-h-1
    (lambda (_%h214235%_)
      (##structure-instance-of? _%h214235%_ 'Table::template::t)))
  (define __hash-copy
    (lambda (_%h214169%_)
      (let* ((_%h214179%_ _%h214169%_)
             (__tmp226734
              (let ((_%$%self209497214222%_ _%h214179%_))
                (declare (not safe))
                (let ((_%$%object214225214230%_
                       (##unchecked-structure-ref
                        _%$%self209497214222%_
                        '1
                        '#f
                        'copy))
                      (_%$%method214226214231%_
                       (##unchecked-structure-ref
                        _%$%self209497214222%_
                        '3
                        '#f
                        'copy)))
                  (_%$%method214226214231%_ _%$%object214225214230%_)))))
        (##fast-call __cast-to _%h214179%_ __tmp226734))))
  (define hash-copy
    (lambda (_%h214114%_)
      (if (##structure-instance-of? _%h214114%_ 'Table::template::t)
          (let ((_%h214125%_ _%h214114%_))
            (declare (not safe))
            (__hash-copy _%h214125%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@599.22-599.23"
               'Table::instance?
               _%h214114%_))
            '#!void))))
  (define @contract-hash-new-h-1
    (lambda (_%h214110%_)
      (##structure-instance-of? _%h214110%_ 'Table::template::t)))
  (define __hash-new
    (lambda (_%h214041%_)
      (let* ((_%h214051%_ _%h214041%_)
             (__tmp226735
              (let* ((_%$%self209517214094%_ _%h214051%_)
                     (_%size-hint214097%_ '#f))
                (declare (not safe))
                (let ((_%$%object214100214105%_
                       (##unchecked-structure-ref
                        _%$%self209517214094%_
                        '1
                        '#f
                        'new))
                      (_%$%method214101214106%_
                       (##unchecked-structure-ref
                        _%$%self209517214094%_
                        '7
                        '#f
                        'new)))
                  (_%$%method214101214106%_
                   _%$%object214100214105%_
                   _%size-hint214097%_)))))
        (##fast-call __cast-to _%h214051%_ __tmp226735))))
  (define hash-new
    (lambda (_%h213986%_)
      (if (##structure-instance-of? _%h213986%_ 'Table::template::t)
          (let ((_%h213997%_ _%h213986%_))
            (declare (not safe))
            (__hash-new _%h213997%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@603.21-603.22"
               'Table::instance?
               _%h213986%_))
            '#!void))))
  (define __hash-clear!
    (lambda (_%h213948%_)
      (let ((_%h213958%_ _%h213948%_))
        (let ((_%$%instance213970213972%_ _%h213958%_))
          (declare (not safe))
          (let ((_%$%object213976213981%_
                 (##unchecked-structure-ref
                  _%$%instance213970213972%_
                  '1
                  '#f
                  'clear!))
                (_%$%method213977213982%_
                 (##unchecked-structure-ref
                  _%$%instance213970213972%_
                  '2
                  '#f
                  'clear!)))
            (_%$%method213977213982%_ _%$%object213976213981%_)))
        '#!void)))
  (define hash-clear!
    (lambda (_%h213922%_)
      (if (##structure-instance-of? _%h213922%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-clear! _%h213922%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@607.26-607.27"
               '(Table::template? h)
               _%h213922%_))
            '#!void))))
  (define __hash-merge
    (lambda (_%h213890%_ . _%rest213891%_)
      (let* ((_%h213901%_ _%h213890%_)
             (_%copy213914%_
              (let () (declare (not safe)) (__hash-copy _%h213901%_))))
        (##apply hash-merge! _%copy213914%_ _%rest213891%_)
        _%copy213914%_)))
  (define hash-merge
    (lambda (_%h213863%_ . _%rest213864%_)
      (if (##structure-instance-of? _%h213863%_ 'Table::template::t)
          (##apply __hash-merge _%h213863%_ _%rest213864%_)
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@612.25-612.26"
               '(Table::template? h)
               _%h213863%_))
            '#!void))))
  (define __hash-merge-right
    (lambda (_%h213831%_ . _%rest213832%_)
      (let* ((_%h213842%_ _%h213831%_)
             (_%copy213855%_
              (let () (declare (not safe)) (__hash-copy _%h213842%_))))
        (##apply hash-merge-right! _%copy213855%_ _%rest213832%_)
        _%copy213855%_)))
  (define hash-merge-right
    (lambda (_%h213804%_ . _%rest213805%_)
      (if (##structure-instance-of? _%h213804%_ 'Table::template::t)
          (##apply __hash-merge-right _%h213804%_ _%rest213805%_)
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@618.31-618.32"
               '(Table::template? h)
               _%h213804%_))
            '#!void))))
  (define __hash-merge!
    (lambda (_%h213663%_ . _%rest213664%_)
      (let ((_%h213674%_ _%h213663%_))
        (for-each
         (lambda (_%source213687%_)
           (let* ((_%proc213784%_
                   (lambda (_%k213697%_ _%v213698%_)
                     (if (let* ((_%h213707%_ _%h213674%_)
                                (_%key213710%_ _%k213697%_)
                                (_%key213731%_
                                 (let ((_%owner213723%_ _%h213707%_)
                                       (_%candidate213725%_ _%key213710%_))
                                   ((let* ((_%obj213728%_ _%owner213723%_)
                                           (__method226627
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%obj213728%_
                                               '|[:0:]#Table::check-argument-0|))))
                                      (if __method226627
                                          (let ()
                                            (declare (not safe))
                                            (__method226627 _%obj213728%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (error '"Missing method"
                                                     _%obj213728%_
                                                     '|[:0:]#Table::check-argument-0|))
                                            '#!void)))
                                    _%candidate213725%_))))
                           (declare (not safe))
                           (__hash-key? _%h213707%_ _%key213731%_))
                         '#!void
                         (let* ((_%$%instance213732213734%_ _%h213674%_)
                                (_%key213737%_ _%k213697%_)
                                (_%value213740%_ _%v213698%_)
                                (_%key213752%_
                                 (let ((_%owner213744%_
                                        _%$%instance213732213734%_)
                                       (_%candidate213746%_ _%key213737%_))
                                   ((let* ((_%obj213749%_ _%owner213744%_)
                                           (__method226628
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%obj213749%_
                                               '|[:0:]#Table::check-argument-0|))))
                                      (if __method226628
                                          (let ()
                                            (declare (not safe))
                                            (__method226628 _%obj213749%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (error '"Missing method"
                                                     _%obj213749%_
                                                     '|[:0:]#Table::check-argument-0|))
                                            '#!void)))
                                    _%candidate213746%_)))
                                (_%key213754%_ _%key213752%_)
                                (_%value213770%_
                                 (let ((_%owner213762%_
                                        _%$%instance213732213734%_)
                                       (_%candidate213764%_ _%value213740%_))
                                   ((let* ((_%obj213767%_ _%owner213762%_)
                                           (__method226629
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%obj213767%_
                                               '|[:0:]#Table::check-argument-1|))))
                                      (if __method226629
                                          (let ()
                                            (declare (not safe))
                                            (__method226629 _%obj213767%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (error '"Missing method"
                                                     _%obj213767%_
                                                     '|[:0:]#Table::check-argument-1|))
                                            '#!void)))
                                    _%candidate213764%_)))
                                (_%value213772%_ _%value213770%_))
                           (declare (not safe))
                           (let ((_%$%object213776213781%_
                                  (##unchecked-structure-ref
                                   _%$%instance213732213734%_
                                   '1
                                   '#f
                                   'set!))
                                 (_%$%method213777213782%_
                                  (##unchecked-structure-ref
                                   _%$%instance213732213734%_
                                   '9
                                   '#f
                                   'set!)))
                             (_%$%method213777213782%_
                              _%$%object213776213781%_
                              _%key213754%_
                              _%value213772%_))))))
                  (_%h213787%_ _%source213687%_))
             (if (##structure-instance-of? _%h213787%_ 'Table::template::t)
                 (let ()
                   (declare (not safe))
                   (__hash-for-each _%proc213784%_ _%h213787%_))
                 (begin
                   (let ()
                     (declare (not safe))
                     (__raise-contract-violation
                      'gerbil/runtime/hash
                      '(Table::template? h)
                      _%h213787%_))
                   '#!void))))
         _%rest213664%_)
        _%h213674%_)))
  (define hash-merge!
    (lambda (_%h213636%_ . _%rest213637%_)
      (if (##structure-instance-of? _%h213636%_ 'Table::template::t)
          (##apply __hash-merge! _%h213636%_ _%rest213637%_)
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@624.26-624.27"
               '(Table::template? h)
               _%h213636%_))
            '#!void))))
  (define __hash-merge-right!
    (lambda (_%h213526%_ . _%rest213527%_)
      (let ((_%h213537%_ _%h213526%_))
        (for-each
         (lambda (_%source213550%_)
           (let* ((_%proc213616%_
                   (lambda (_%k213560%_ _%v213561%_)
                     (let* ((_%$%instance213562213564%_ _%h213537%_)
                            (_%key213567%_ _%k213560%_)
                            (_%value213570%_ _%v213561%_)
                            (_%key213582%_
                             (let ((_%owner213574%_ _%$%instance213562213564%_)
                                   (_%candidate213576%_ _%key213567%_))
                               ((let* ((_%obj213579%_ _%owner213574%_)
                                       (__method226630
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj213579%_
                                           '|[:0:]#Table::check-argument-0|))))
                                  (if __method226630
                                      (let ()
                                        (declare (not safe))
                                        (__method226630 _%obj213579%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj213579%_
                                                 '|[:0:]#Table::check-argument-0|))
                                        '#!void)))
                                _%candidate213576%_)))
                            (_%key213584%_ _%key213582%_)
                            (_%value213602%_
                             (let ((_%owner213594%_ _%$%instance213562213564%_)
                                   (_%candidate213596%_ _%value213570%_))
                               ((let* ((_%obj213599%_ _%owner213594%_)
                                       (__method226631
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj213599%_
                                           '|[:0:]#Table::check-argument-1|))))
                                  (if __method226631
                                      (let ()
                                        (declare (not safe))
                                        (__method226631 _%obj213599%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj213599%_
                                                 '|[:0:]#Table::check-argument-1|))
                                        '#!void)))
                                _%candidate213596%_)))
                            (_%value213604%_ _%value213602%_))
                       (declare (not safe))
                       (let ((_%$%object213608213613%_
                              (##unchecked-structure-ref
                               _%$%instance213562213564%_
                               '1
                               '#f
                               'set!))
                             (_%$%method213609213614%_
                              (##unchecked-structure-ref
                               _%$%instance213562213564%_
                               '9
                               '#f
                               'set!)))
                         (_%$%method213609213614%_
                          _%$%object213608213613%_
                          _%key213584%_
                          _%value213604%_)))))
                  (_%h213619%_ _%source213550%_))
             (if (##structure-instance-of? _%h213619%_ 'Table::template::t)
                 (let ()
                   (declare (not safe))
                   (__hash-for-each _%proc213616%_ _%h213619%_))
                 (begin
                   (let ()
                     (declare (not safe))
                     (__raise-contract-violation
                      'gerbil/runtime/hash
                      '(Table::template? h)
                      _%h213619%_))
                   '#!void))))
         _%rest213527%_)
        _%h213537%_)))
  (define hash-merge-right!
    (lambda (_%h213499%_ . _%rest213500%_)
      (if (##structure-instance-of? _%h213499%_ 'Table::template::t)
          (##apply __hash-merge-right! _%h213499%_ _%rest213500%_)
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/hash.ss\"@635.32-635.33"
               '(Table::template? h)
               _%h213499%_))
            '#!void)))))
