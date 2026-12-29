(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __system_thread-group (make-thread-group 'system))
  (define system-thread-group (lambda () __system_thread-group))
  (define __make-system-thread
    (lambda (_%thunk230184%_ _%name230185%_)
      (let* ((_%thunk230194%_ _%thunk230184%_) (_%name230199%_ _%name230185%_))
        (make-thread
         (lambda () (thread-main _%thunk230194%_))
         _%name230199%_
         (system-thread-group)))))
  (define make-system-thread
    (lambda (_%thunk230153%_ _%name230154%_)
      (let* ((_%thunk230166%_
              (let ((_%val230163%_ _%thunk230153%_))
                (if (procedure? _%val230163%_)
                    _%val230163%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/thread.ss\"@18.27-18.32"
                         '(procedure? val)
                         _%val230163%_))
                      '#!void))))
             (_%name230174%_
              (let ((_%val230171%_ _%name230154%_))
                (if (symbol? _%val230171%_)
                    _%val230171%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/thread.ss\"@18.48-18.52"
                         '(symbol? val)
                         _%val230171%_))
                      '#!void)))))
        (__make-system-thread _%thunk230166%_ _%name230174%_))))
  (define __system-thread!
    (lambda (_%thunk230104%_ _%name230105%_)
      (let* ((_%thunk230114%_ _%thunk230104%_) (_%name230119%_ _%name230105%_))
        (thread-start!
         (let* ((_%thunk230129%_ _%thunk230114%_)
                (_%name230132%_ _%name230119%_)
                (_%thunk230139%_
                 (let ((_%val230136%_ _%thunk230129%_)) _%val230136%_))
                (_%name230149%_
                 (let ((_%val230146%_ _%name230132%_)) _%val230146%_)))
           (__make-system-thread _%thunk230139%_ _%name230149%_))))))
  (define system-thread!
    (lambda (_%thunk230073%_ _%name230074%_)
      (let* ((_%thunk230086%_
              (let ((_%val230083%_ _%thunk230073%_))
                (if (procedure? _%val230083%_)
                    _%val230083%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/thread.ss\"@21.23-21.28"
                         '(procedure? val)
                         _%val230083%_))
                      '#!void))))
             (_%name230094%_
              (let ((_%val230091%_ _%name230074%_))
                (if (symbol? _%val230091%_)
                    _%val230091%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/thread.ss\"@21.44-21.48"
                         '(symbol? val)
                         _%val230091%_))
                      '#!void)))))
        (__system-thread! _%thunk230086%_ _%name230094%_))))
  (define __system-actor!
    (lambda (_%thunk230000%_ _%name230001%_)
      (let* ((_%thunk230010%_ _%thunk230000%_)
             (_%name230015%_ _%name230001%_)
             (_%f230025%_ _%thunk230010%_)
             (_%args230028%_ '())
             (_%name230031%_ _%name230015%_)
             (_%tgroup230034%_ (system-thread-group))
             (_%f230041%_ (let ((_%val230038%_ _%f230025%_)) _%val230038%_))
             (_%args230055%_ _%args230028%_)
             (_%name230058%_ _%name230031%_)
             (_%tgroup230069%_ _%tgroup230034%_))
        (__spawn-actor
         _%f230041%_
         _%args230055%_
         _%name230058%_
         _%tgroup230069%_))))
  (define system-actor!
    (lambda (_%thunk229969%_ _%name229970%_)
      (let* ((_%thunk229982%_
              (let ((_%val229979%_ _%thunk229969%_))
                (if (procedure? _%val229979%_)
                    _%val229979%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/thread.ss\"@24.22-24.27"
                         '(procedure? val)
                         _%val229979%_))
                      '#!void))))
             (_%name229990%_
              (let ((_%val229987%_ _%name229970%_))
                (if (symbol? _%val229987%_)
                    _%val229987%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/thread.ss\"@24.43-24.47"
                         '(symbol? val)
                         _%val229987%_))
                      '#!void)))))
        (__system-actor! _%thunk229982%_ _%name229990%_))))
  (define __spawn
    (lambda (_%f229899%_ . _%args229900%_)
      (let* ((_%f229909%_ _%f229899%_)
             (_%f229921%_ _%f229909%_)
             (_%args229924%_ _%args229900%_)
             (_%name229927%_ '#!void)
             (_%tgroup229930%_ '#f)
             (_%f229937%_ (let ((_%val229934%_ _%f229921%_)) _%val229934%_))
             (_%args229951%_
              (let ((_%val229946%_ _%args229924%_))
                (if (let () (##fast-call list-of?__1 true _%val229946%_))
                    _%val229946%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/thread
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         _%val229946%_))
                      '#!void))))
             (_%name229954%_ _%name229927%_)
             (_%tgroup229965%_ _%tgroup229930%_))
        (__spawn-actor
         _%f229937%_
         _%args229951%_
         _%name229954%_
         _%tgroup229965%_))))
  (define spawn
    (lambda (_%f229874%_ . _%args229875%_)
      (let ((_%f229887%_
             (let ((_%val229884%_ _%f229874%_))
               (if (procedure? _%val229884%_)
                   _%val229884%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/thread.ss\"@28.14-28.15"
                        '(procedure? val)
                        _%val229884%_))
                     '#!void)))))
        (##apply __spawn _%f229887%_ _%args229875%_))))
  (define __spawn/name
    (lambda (_%name229803%_ _%f229804%_ . _%args229805%_)
      (let* ((_%f229814%_ _%f229804%_)
             (_%f229826%_ _%f229814%_)
             (_%args229829%_ _%args229805%_)
             (_%name229832%_ _%name229803%_)
             (_%tgroup229835%_ '#f)
             (_%f229842%_ (let ((_%val229839%_ _%f229826%_)) _%val229839%_))
             (_%args229856%_
              (let ((_%val229851%_ _%args229829%_))
                (if (let () (##fast-call list-of?__1 true _%val229851%_))
                    _%val229851%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/thread
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         _%val229851%_))
                      '#!void))))
             (_%name229859%_ _%name229832%_)
             (_%tgroup229870%_ _%tgroup229835%_))
        (__spawn-actor
         _%f229842%_
         _%args229856%_
         _%name229859%_
         _%tgroup229870%_))))
  (define spawn/name
    (lambda (_%name229777%_ _%f229778%_ . _%args229779%_)
      (let ((_%f229791%_
             (let ((_%val229788%_ _%f229778%_))
               (if (procedure? _%val229788%_)
                   _%val229788%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/thread.ss\"@33.24-33.25"
                        '(procedure? val)
                        _%val229788%_))
                     '#!void)))))
        (##apply __spawn/name _%name229777%_ _%f229791%_ _%args229779%_))))
  (define __spawn/group
    (lambda (_%name229703%_ _%f229704%_ . _%args229705%_)
      (let* ((_%f229714%_ _%f229704%_)
             (_%tgroup229726%_ (make-thread-group _%name229703%_))
             (_%f229728%_ _%f229714%_)
             (_%args229731%_ _%args229705%_)
             (_%name229734%_ _%name229703%_)
             (_%tgroup229737%_ _%tgroup229726%_)
             (_%f229744%_ (let ((_%val229741%_ _%f229728%_)) _%val229741%_))
             (_%args229759%_
              (let ((_%val229754%_ _%args229731%_))
                (if (let () (##fast-call list-of?__1 true _%val229754%_))
                    _%val229754%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/thread
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         _%val229754%_))
                      '#!void))))
             (_%name229762%_ _%name229734%_)
             (_%tgroup229773%_ _%tgroup229737%_))
        (__spawn-actor
         _%f229744%_
         _%args229759%_
         _%name229762%_
         _%tgroup229773%_))))
  (define spawn/group
    (lambda (_%name229677%_ _%f229678%_ . _%args229679%_)
      (let ((_%f229691%_
             (let ((_%val229688%_ _%f229678%_))
               (if (procedure? _%val229688%_)
                   _%val229688%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/thread.ss\"@38.25-38.26"
                        '(procedure? val)
                        _%val229688%_))
                     '#!void)))))
        (##apply __spawn/group _%name229677%_ _%f229691%_ _%args229679%_))))
  (define __spawn-actor
    (lambda (_%f229605%_ _%args229606%_ _%name229607%_ _%tgroup229608%_)
      (let* ((_%f229617%_ _%f229605%_)
             (_%args229622%_ _%args229606%_)
             (_%name229625%_ _%name229607%_)
             (_%tgroup229628%_ _%tgroup229608%_)
             (_%thunk229639%_
              (if (null? _%args229622%_)
                  _%f229617%_
                  (lambda ()
                    (let ((_g230232_ _%f229617%_) (_g230233_ _%args229622%_))
                      (if (list? _g230233_)
                          (##apply _g230232_ _g230233_)
                          (apply _g230232_ _g230233_))))))
             (_%thunk229668%_
              (lambda ()
                (let* ((_%thunk229642%_ _%thunk229639%_)
                       (_%error-port229645%_ (current-error-port))
                       (_%thunk229652%_
                        (let ((_%val229649%_ _%thunk229642%_)) _%val229649%_))
                       (_%error-port229664%_
                        (let ((_%val229661%_ _%error-port229645%_))
                          _%val229661%_)))
                  (__with-exception-stack-trace__%
                   _%thunk229652%_
                   _%error-port229664%_))))
             (_%tgroup229673%_
              (let ((_%$e229670%_ _%tgroup229628%_))
                (if _%$e229670%_ _%$e229670%_ (current-thread-group)))))
        (thread-start!
         (thread-init!
          (construct-actor-thread '#f '#f)
          (lambda () (thread-main _%thunk229668%_))
          _%name229625%_
          _%tgroup229673%_)))))
  (define spawn-actor
    (lambda (_%f229556%_ _%args229557%_ _%name229558%_ _%tgroup229559%_)
      (let* ((_%f229571%_
              (let ((_%val229568%_ _%f229556%_))
                (if (procedure? _%val229568%_)
                    _%val229568%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/thread.ss\"@43.20-43.21"
                         '(procedure? val)
                         _%val229568%_))
                      '#!void))))
             (_%args229581%_
              (let ((_%val229576%_ _%args229557%_))
                (if (let () (##fast-call list-of?__1 true _%val229576%_))
                    _%val229576%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/thread.ss\"@44.20-44.24"
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         _%val229576%_))
                      '#!void))))
             (_%name229584%_ _%name229558%_)
             (_%tgroup229595%_
              (let ((_%val229587%_ _%tgroup229559%_))
                (if (or (not _%val229587%_) (thread-group? _%val229587%_))
                    _%val229587%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/thread.ss\"@46.20-46.26"
                         '((lambda (val) (or (not val) (thread-group? val)))
                           val)
                         _%val229587%_))
                      '#!void)))))
        (__spawn-actor
         _%f229571%_
         _%args229581%_
         _%name229584%_
         _%tgroup229595%_))))
  (define spawn-thread__%
    (lambda (_%thunk229533%_ _%name229534%_ _%tgroup229535%_)
      (thread-start!
       (make-thread
        (lambda () (thread-main _%thunk229533%_))
        _%name229534%_
        _%tgroup229535%_))))
  (define spawn-thread__0
    (lambda (_%thunk229541%_)
      (let* ((_%name229543%_ absent-obj) (_%tgroup229545%_ absent-obj))
        (spawn-thread__% _%thunk229541%_ _%name229543%_ _%tgroup229545%_))))
  (define spawn-thread__1
    (lambda (_%thunk229547%_ _%name229548%_)
      (let ((_%tgroup229550%_ absent-obj))
        (spawn-thread__% _%thunk229547%_ _%name229548%_ _%tgroup229550%_))))
  (define spawn-thread
    (lambda (_g230238_
             #!optional
             (_g230239_ '#!missing-argument)
             (_g230240_ '#!missing-argument))
      (cond ((##eq? _g230239_ '#!missing-argument) (spawn-thread__0 _g230238_))
            ((##eq? _g230240_ '#!missing-argument)
             (spawn-thread__1 _g230238_ _g230239_))
            (else (spawn-thread__% _g230238_ _g230239_ _g230240_)))))
  (define thread-main
    (lambda (_%thunk229489%_)
      (let* ((_%handler229522%_
              (lambda (_%exn229497%_)
                (##continuation-capture
                 (lambda (_%cont229503%_)
                   (if (procedure? __unhandled-actor-exception-hook)
                       (let* ((_%handler229511%_ void)
                              (_%thunk229515%_
                               (lambda ()
                                 (__unhandled-actor-exception-hook
                                  _%cont229503%_
                                  _%exn229497%_))))
                         (##fast-call
                          __with-catch
                          _%handler229511%_
                          _%thunk229515%_))
                       '#!void)
                   (##continuation-graft
                    (##continuation-last _%cont229503%_)
                    ##primordial-exception-handler
                    _%exn229497%_)))))
             (_%thunk229525%_ _%thunk229489%_))
        (if (procedure? _%thunk229525%_)
            (let ()
              (##fast-call
               __with-exception-handler
               _%handler229522%_
               _%thunk229525%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/thread
                 'procedure?
                 _%thunk229525%_))
              '#!void)))))
  (define thread-local-ref__%
    (lambda (_%key229435%_ _%default229436%_)
      (let* ((_%tab229438%_ (thread-local-table))
             (_%h229449%_ _%tab229438%_)
             (_%key229452%_ _%key229435%_)
             (_%default229455%_ _%default229436%_))
        (if (##structure-instance-of? _%h229449%_ 'Table::template::t)
            (let ((_%key229477%_
                   (let ((_%owner229469%_ _%h229449%_)
                         (_%candidate229471%_ _%key229452%_))
                     ((let* ((_%obj229474%_ _%owner229469%_)
                             (__method230234
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj229474%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method230234
                            (let ()
                              (declare (not safe))
                              (__method230234 _%obj229474%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj229474%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate229471%_))))
              (##fast-call
               __hash-ref__case1
               _%h229449%_
               _%key229477%_
               _%default229455%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/thread
                 '(Table::template? h)
                 _%h229449%_))
              '#!void)))))
  (define thread-local-ref__0
    (lambda (_%key229482%_)
      (let ((_%default229484%_ absent-obj))
        (thread-local-ref__% _%key229482%_ _%default229484%_))))
  (define thread-local-ref
    (lambda (_g230241_ #!optional (_g230242_ '#!missing-argument))
      (cond ((##eq? _g230242_ '#!missing-argument)
             (thread-local-ref__0 _g230241_))
            (else (thread-local-ref__% _g230241_ _g230242_)))))
  (define thread-local-get
    (lambda (_%key229432%_) (thread-local-ref__% _%key229432%_ '#f)))
  (define thread-local-set!
    (lambda (_%key229380%_ _%value229381%_)
      (let* ((_%tab229383%_ (thread-local-table))
             (_%h229392%_ _%tab229383%_)
             (_%key229395%_ _%key229380%_)
             (_%value229398%_ _%value229381%_))
        (if (##structure-instance-of? _%h229392%_ 'Table::template::t)
            (let* ((_%key229420%_
                    (let ((_%owner229412%_ _%h229392%_)
                          (_%candidate229414%_ _%key229395%_))
                      ((let* ((_%obj229417%_ _%owner229412%_)
                              (__method230235
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj229417%_
                                  '|[:0:]#Table::check-argument-0|))))
                         (if __method230235
                             (let ()
                               (declare (not safe))
                               (__method230235 _%obj229417%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj229417%_
                                        '|[:0:]#Table::check-argument-0|))
                               '#!void)))
                       _%candidate229414%_)))
                   (_%value229430%_
                    (let ((_%owner229422%_ _%h229392%_)
                          (_%candidate229424%_ _%value229398%_))
                      ((let* ((_%obj229427%_ _%owner229422%_)
                              (__method230236
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj229427%_
                                  '|[:0:]#Table::check-argument-1|))))
                         (if __method230236
                             (let ()
                               (declare (not safe))
                               (__method230236 _%obj229427%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj229427%_
                                        '|[:0:]#Table::check-argument-1|))
                               '#!void)))
                       _%candidate229424%_))))
              (##fast-call
               __hash-put!
               _%h229392%_
               _%key229420%_
               _%value229430%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/thread
                 '(Table::template? h)
                 _%h229392%_))
              '#!void)))))
  (define thread-local-delete!
    (lambda (_%key229343%_)
      (let* ((_%tab229345%_ (thread-local-table))
             (_%h229354%_ _%tab229345%_)
             (_%key229357%_ _%key229343%_))
        (if (##structure-instance-of? _%h229354%_ 'Table::template::t)
            (let ((_%key229378%_
                   (let ((_%owner229370%_ _%h229354%_)
                         (_%candidate229372%_ _%key229357%_))
                     ((let* ((_%obj229375%_ _%owner229370%_)
                             (__method230237
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj229375%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method230237
                            (let ()
                              (declare (not safe))
                              (__method230237 _%obj229375%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj229375%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate229372%_))))
              (##fast-call __hash-remove! _%h229354%_ _%key229378%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/thread
                 '(Table::template? h)
                 _%h229354%_))
              '#!void)))))
  (define thread-local-table
    (lambda ()
      (let ((_%thr229237%_ (current-thread)))
        (if (actor-thread? _%thr229237%_)
            (let ((_%$e229240%_ (actor-thread-locals _%thr229237%_)))
              (if _%$e229240%_
                  _%$e229240%_
                  (let ((_%tab229244%_
                         (let () (declare (not safe)) (make-hash-table-eq))))
                    (actor-thread-locals-set! _%thr229237%_ _%tab229244%_)
                    _%tab229244%_)))
            (if (eq? _%thr229237%_ ##primordial-thread)
                __primordial-thread-locals
                (let ()
                  (mutex-lock! __thread-locals-mutex)
                  (let ((_%$e229286%_
                         (let* ((_%h229260%_ __thread-locals)
                                (_%key229263%_ _%thr229237%_)
                                (_%key229284%_
                                 (let ((_%owner229276%_ _%h229260%_)
                                       (_%candidate229278%_ _%key229263%_))
                                   _%candidate229278%_)))
                           (##fast-call
                            __hash-get
                            _%h229260%_
                            _%key229284%_))))
                    (if _%$e229286%_
                        (let ((_%tab229290%_ _%$e229286%_))
                          (mutex-unlock! __thread-locals-mutex)
                          _%tab229290%_)
                        (let ((_%tab229294%_
                               (let ()
                                 (declare (not safe))
                                 (make-hash-table-eq))))
                          (let* ((_%h229303%_ __thread-locals)
                                 (_%key229306%_ _%thr229237%_)
                                 (_%value229309%_ _%tab229294%_)
                                 (_%key229331%_
                                  (let ((_%owner229323%_ _%h229303%_)
                                        (_%candidate229325%_ _%key229306%_))
                                    _%candidate229325%_))
                                 (_%value229341%_
                                  (let ((_%owner229333%_ _%h229303%_)
                                        (_%candidate229335%_ _%value229309%_))
                                    _%candidate229335%_)))
                            (##fast-call
                             __hash-put!
                             _%h229303%_
                             _%key229331%_
                             _%value229341%_))
                          (mutex-unlock! __thread-locals-mutex)
                          _%tab229294%_)))))))))
  (define __primordial-thread-locals
    (let () (declare (not safe)) (make-hash-table-eq)))
  (define __thread-locals
    (let () (declare (not safe)) (make-hash-table-eq 'weak-keys: '#t)))
  (define __thread-locals-mutex (make-mutex 'thread-locals))
  (define __unhandled-actor-exception-hook '#f)
  (define unhandled-actor-exception-hook
    (lambda () __unhandled-actor-exception-hook))
  (define __unhandled-actor-exception-hook-set!
    (lambda (_%new-value229198%_)
      (let ((_%new-value229207%_ _%new-value229198%_))
        (set! __unhandled-actor-exception-hook _%new-value229207%_))))
  (define unhandled-actor-exception-hook-set!
    (lambda (_%new-value229168%_)
      (let ((_%new-value229186%_
             (let ((_%val229178%_ _%new-value229168%_))
               (if (or (not _%val229178%_) (procedure? _%val229178%_))
                   _%val229178%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        'gerbil/runtime/thread
                        '((lambda (val) (or (not val) (procedure? val))) val)
                        _%val229178%_))
                     '#!void)))))
        (__unhandled-actor-exception-hook-set! _%new-value229186%_))))
  (define current-thread-group
    (lambda () (thread-thread-group (current-thread))))
  (define __with-lock
    (lambda (_%mx229092%_ _%proc229093%_)
      (let* ((_%mx229103%_ _%mx229092%_)
             (_%proc229108%_ _%proc229093%_)
             (_%handler229119%_ (current-exception-handler))
             (_%handler229151%_
              (lambda (_%e229129%_)
                (mutex-unlock! _%mx229103%_)
                (let* ((_%handler229140%_ _%handler229119%_)
                       (_%thunk229144%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (_%handler229119%_ _%e229129%_)))))
                  (if (procedure? _%handler229140%_)
                      (let ()
                        (##fast-call
                         __with-exception-handler
                         _%handler229140%_
                         _%thunk229144%_))
                      (begin
                        (let ()
                          (declare (not safe))
                          (__raise-contract-violation
                           'gerbil/runtime/thread
                           'procedure?
                           _%handler229140%_))
                        '#!void)))
                (##thread-end-with-uncaught-exception! _%e229129%_)))
             (_%thunk229160%_
              (lambda ()
                (mutex-lock! _%mx229103%_)
                (let ((_%result229155%_
                       (let () (declare (not safe)) (_%proc229108%_))))
                  (mutex-unlock! _%mx229103%_)
                  _%result229155%_))))
        (##fast-call
         __with-exception-handler
         _%handler229151%_
         _%thunk229160%_))))
  (define with-lock
    (lambda (_%mx229059%_ _%proc229060%_)
      (let ((_%mx229073%_
             (let ((_%val229070%_ _%mx229059%_))
               (if (mutex? _%val229070%_)
                   _%val229070%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/thread.ss\"@138.22-138.24"
                        '(mutex? val)
                        _%val229070%_))
                     '#!void)))))
        (if (procedure? _%proc229060%_)
            (let ((_%proc229079%_ _%proc229060%_))
              (declare (not safe))
              (__with-lock _%mx229073%_ _%proc229079%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 '"\"gerbil/runtime/thread.ss\"@139.22-139.26"
                 'procedure?
                 _%proc229060%_))
              '#!void)))))
  (define __with-dynamic-lock
    (lambda (_%mx229028%_ _%proc229029%_)
      (let* ((_%mx229039%_ _%mx229028%_) (_%proc229044%_ _%proc229029%_))
        (##dynamic-wind
         (lambda () (mutex-lock! _%mx229039%_))
         _%proc229044%_
         (lambda () (mutex-unlock! _%mx229039%_))))))
  (define with-dynamic-lock
    (lambda (_%mx228995%_ _%proc228996%_)
      (let ((_%mx229009%_
             (let ((_%val229006%_ _%mx228995%_))
               (if (mutex? _%val229006%_)
                   _%val229006%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/thread.ss\"@155.30-155.32"
                        '(mutex? val)
                        _%val229006%_))
                     '#!void)))))
        (if (procedure? _%proc228996%_)
            (let ((_%proc229015%_ _%proc228996%_))
              (declare (not safe))
              (__with-dynamic-lock _%mx229009%_ _%proc229015%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 '"\"gerbil/runtime/thread.ss\"@156.30-156.34"
                 'procedure?
                 _%proc228996%_))
              '#!void)))))
  (define __with-exception-stack-trace__%
    (lambda (_%thunk228936%_ _%error-port228937%_)
      (let* ((_%thunk228946%_ _%thunk228936%_)
             (_%error-port228951%_ _%error-port228937%_)
             (_%handler228973%_
              (let ((_%E228967%_ (current-exception-handler)))
                (lambda (_%exn228969%_)
                  (##continuation-capture
                   (lambda (_%cont228971%_)
                     (if (let () (declare (not safe)) (dump-stack-trace?))
                         (dump-stack-trace!__%
                          _%cont228971%_
                          _%exn228969%_
                          _%error-port228951%_)
                         '#!void)
                     (let ()
                       (declare (not safe))
                       (_%E228967%_ _%exn228969%_)))))))
             (_%thunk228976%_ _%thunk228946%_))
        (##fast-call
         __with-exception-handler
         _%handler228973%_
         _%thunk228976%_))))
  (define __with-exception-stack-trace__0
    (lambda (_%thunk228986%_)
      (let ((_%error-port228988%_ (current-error-port)))
        (__with-exception-stack-trace__%
         _%thunk228986%_
         _%error-port228988%_))))
  (define __with-exception-stack-trace
    (lambda (_g230243_ #!optional (_g230244_ '#!missing-argument))
      (cond ((##eq? _g230244_ '#!missing-argument)
             (__with-exception-stack-trace__0 _g230243_))
            (else (__with-exception-stack-trace__% _g230243_ _g230244_)))))
  (define with-exception-stack-trace__%
    (lambda (_%thunk228894%_ _%error-port228895%_)
      (let* ((_%thunk228907%_
              (let ((_%val228904%_ _%thunk228894%_))
                (if (procedure? _%val228904%_)
                    _%val228904%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/thread.ss\"@164.35-164.40"
                         '(procedure? val)
                         _%val228904%_))
                      '#!void))))
             (_%error-port228915%_
              (let ((_%val228912%_ _%error-port228895%_))
                (if (port? _%val228912%_)
                    _%val228912%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/thread.ss\"@165.35-165.45"
                         '(port? val)
                         _%val228912%_))
                      '#!void)))))
        (__with-exception-stack-trace__%
         _%thunk228907%_
         _%error-port228915%_))))
  (define with-exception-stack-trace__0
    (lambda (_%thunk228928%_)
      (let ((_%error-port228930%_ (current-error-port)))
        (with-exception-stack-trace__% _%thunk228928%_ _%error-port228930%_))))
  (define with-exception-stack-trace
    (lambda (_g230245_ #!optional (_g230246_ '#!missing-argument))
      (cond ((##eq? _g230246_ '#!missing-argument)
             (with-exception-stack-trace__0 _g230245_))
            (else (with-exception-stack-trace__% _g230245_ _g230246_)))))
  (define dump-stack-trace!__%
    (lambda (_%cont228875%_ _%exn228876%_ _%error-port228877%_)
      (let ((_%out228879%_ (open-output-string)))
        (let () (##fast-call fix-port-width! _%out228879%_))
        (display '"*** Unhandled exception in " _%out228879%_)
        (display (current-thread) _%out228879%_)
        (newline _%out228879%_)
        (let () (##fast-call display-exception__% _%exn228876%_ _%out228879%_))
        (if (let () (##fast-call class-instance? StackTrace::t _%exn228876%_))
            '#!void
            (begin
              (display '"Continuation backtrace: " _%out228879%_)
              (newline _%out228879%_)
              (display-continuation-backtrace _%cont228875%_ _%out228879%_)))
        (##write-string
         (get-output-string _%out228879%_)
         _%error-port228877%_))))
  (define dump-stack-trace!__0
    (lambda (_%cont228884%_ _%exn228885%_)
      (let ((_%error-port228887%_ (current-error-port)))
        (dump-stack-trace!__%
         _%cont228884%_
         _%exn228885%_
         _%error-port228887%_))))
  (define dump-stack-trace!
    (lambda (_g230247_ _g230248_ #!optional (_g230249_ '#!missing-argument))
      (cond ((##eq? _g230249_ '#!missing-argument)
             (dump-stack-trace!__0 _g230247_ _g230248_))
            (else (dump-stack-trace!__% _g230247_ _g230248_ _g230249_)))))
  (define __thread-dead?
    (lambda (_%thread228853%_)
      (let ((_%thread228862%_ _%thread228853%_))
        (not (macro-thread-end-condvar _%thread228862%_)))))
  (define thread-dead?
    (lambda (_%thread228829%_)
      (let ((_%thread228841%_
             (let ((_%val228838%_ _%thread228829%_))
               (if (thread? _%val228838%_)
                   _%val228838%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/thread.ss\"@191.21-191.27"
                        '(thread? val)
                        _%val228838%_))
                     '#!void)))))
        (__thread-dead? _%thread228841%_))))
  (define-type-of-thread
   actor-thread
   constructor:
   construct-actor-thread
   id:
   actor::t
   state
   locals))
