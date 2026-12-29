(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __scheme-source (make-parameter '#f))
  (define load-scheme
    (lambda (_%path231812%_)
      (let ((__tmp231822 (lambda () (load _%path231812%_))))
        (##fast-call
         call-with-parameters__1
         __tmp231822
         __scheme-source
         _%path231812%_))))
  (define __modules
    (let ()
      (##fast-call
       make-hash-table__%
       '#f
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value)))
  (define __load-mx (make-mutex 'loader))
  (define __load-cv (make-condition-variable 'loader))
  (define __load-path '())
  (define __load-order
    (let ()
      (##fast-call
       make-hash-table__%
       '#f
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value)))
  (define __load-order-next (let ((_%val231804%_ '1)) _%val231804%_))
  (define __fetch-library-module '#f)
  (define set-fetch-library-module!
    (lambda (_%proc231802%_) (set! __fetch-library-module _%proc231802%_)))
  (define fetch-library-module
    (lambda (_%modpath231799%_ _%expander?231800%_)
      (if __fetch-library-module
          (__fetch-library-module _%modpath231799%_ _%expander?231800%_)
          '#f)))
  (define load-path (lambda () __load-path))
  (define add-load-path!
    (lambda _%paths231785%_
      (set! __load-path
            (let ((_%val231787%_ (append _%paths231785%_ __load-path)))
              (if (let () (##fast-call list-of?__1 string? _%paths231785%_))
                  _%val231787%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (__raise-contract-violation
                       '"\"gerbil/runtime/loader.ss\"@59.21-59.47"
                       '((lambda (val) (and (true val) (list-of? string? val)))
                         val)
                       _%val231787%_))
                    '#!void))))))
  (define __set-load-path!
    (lambda (_%paths231759%_)
      (let ((_%paths231768%_ _%paths231759%_))
        (set! __load-path _%paths231768%_))))
  (define set-load-path!
    (lambda (_%paths231733%_)
      (let ((_%paths231747%_
             (let ((_%val231742%_ _%paths231733%_))
               (if (let () (##fast-call list-of?__1 string? _%val231742%_))
                   _%val231742%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/loader.ss\"@61.23-61.28"
                        '((lambda (val)
                            (and (true val) (list-of? string? val)))
                          val)
                        _%val231742%_))
                     '#!void)))))
        (__set-load-path! _%paths231747%_))))
  (define __load-module
    (lambda (_%modpath231712%_)
      (let ((_%modpath231721%_ _%modpath231712%_))
        (__load-module-from-path__% _%modpath231721%_ '#f '#f '#f '#t))))
  (define load-module
    (lambda (_%modpath231688%_)
      (let ((_%modpath231700%_
             (let ((_%val231697%_ _%modpath231688%_))
               (if (string? _%val231697%_)
                   _%val231697%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/loader.ss\"@64.20-64.27"
                        '(string? val)
                        _%val231697%_))
                     '#!void)))))
        (__load-module _%modpath231700%_))))
  (define __load-module-from-file__%
    (lambda (_%@@keywords231642%_
             _%$%linker231639231643%_
             _%modpath231644%_
             _%path231645%_)
      (let* ((_%linker231647%_
              (if (eq? _%$%linker231639231643%_ absent-value)
                  '#f
                  _%$%linker231639231643%_))
             (_%modpath231657%_ _%modpath231644%_)
             (_%path231662%_ _%path231645%_)
             (_%linker231665%_ _%linker231647%_))
        (__load-module-from-path__0
         _%modpath231657%_
         (path-expand _%path231662%_)
         _%linker231665%_))))
  (define __load-module-from-file__@
    (letrec ((_g231824_
              (lambda (_g231825_
                       #!optional
                       (_g231827_ '#!missing-argument)
                       #!rest
                       _g231826_)
                (if (##vector? _g231825_)
                    (let _g231828_ ((_g231830_ _g231827_) (_g231831_ #f))
                      (cond ((##not (##pair? _g231830_))
                             (##apply __load-module-from-file__%
                                      #f
                                      absent-value
                                      _g231827_))
                            ((##keyword? (##car _g231830_))
                             (let _g231829_ ((_g231830_ _g231830_)
                                             (_g231823_ absent-value))
                               (if (##pair? _g231830_)
                                   (let ((_g231832_ (##car _g231830_))
                                         (_g231833_ (##cdr _g231830_)))
                                     (cond ((##not (##pair? _g231833_))
                                            (##apply keyword-dispatch
                                                     _g231825_
                                                     _g231824_
                                                     _g231827_))
                                           ((and (##eq? _g231832_ 'linker:)
                                                 (##eq? _g231823_
                                                        absent-value))
                                            (_g231829_
                                             (##cdr _g231833_)
                                             (##car _g231833_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g231825_
                                                     _g231824_
                                                     _g231827_))))
                                   (if _g231831_
                                       (begin
                                         (##set-cdr! _g231831_ '())
                                         (##apply __load-module-from-file__%
                                                  #f
                                                  _g231823_
                                                  _g231827_))
                                       (__load-module-from-file__%
                                        #f
                                        _g231823_)))))
                            ((or (##eq? (##car _g231830_) '#!key)
                                 (##eq? (##car _g231830_) '#!rest))
                             (##apply keyword-dispatch
                                      _g231825_
                                      _g231824_
                                      _g231827_))
                            (else (_g231828_ (##cdr _g231830_) _g231830_))))
                    (##apply __load-module-from-file__%
                             _g231825_
                             (symbolic-table-ref
                              _g231825_
                              'linker:
                              absent-value)
                             (if (##eq? _g231827_ '#!missing-argument)
                                 _g231826_
                                 (##cons _g231827_ _g231826_)))))))
      _g231824_))
  (define __load-module-from-file
    (lambda _%$%args231640231685%_
      (__load-module-from-file__@ '#(linker:) _%$%args231640231685%_)))
  (define load-module-from-file__%
    (lambda (_%@@keywords231578%_
             _%$%linker231575231579%_
             _%modpath231580%_
             _%path231581%_)
      (let* ((_%linker231583%_
              (if (eq? _%$%linker231575231579%_ absent-value)
                  '#f
                  _%$%linker231575231579%_))
             (_%modpath231596%_
              (let ((_%val231593%_ _%modpath231580%_))
                (if (string? _%val231593%_)
                    _%val231593%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/loader.ss\"@70.30-70.37"
                         '(string? val)
                         _%val231593%_))
                      '#!void))))
             (_%path231604%_
              (let ((_%val231601%_ _%path231581%_))
                (if (string? _%val231601%_)
                    _%val231601%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/loader.ss\"@71.30-71.34"
                         '(string? val)
                         _%val231601%_))
                      '#!void))))
             (_%linker231615%_
              (let ((_%val231607%_ _%linker231583%_))
                (if (or (not _%val231607%_) (string? _%val231607%_))
                    _%val231607%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/loader.ss\"@72.38-72.44"
                         '((lambda (val) (or (not val) (string? val))) val)
                         _%val231607%_))
                      '#!void)))))
        (__load-module-from-file__%
         '#f
         _%linker231615%_
         _%modpath231596%_
         _%path231604%_))))
  (define load-module-from-file__@
    (letrec ((_g231835_
              (lambda (_g231836_
                       #!optional
                       (_g231838_ '#!missing-argument)
                       #!rest
                       _g231837_)
                (if (##vector? _g231836_)
                    (let _g231839_ ((_g231841_ _g231838_) (_g231842_ #f))
                      (cond ((##not (##pair? _g231841_))
                             (##apply load-module-from-file__%
                                      #f
                                      absent-value
                                      _g231838_))
                            ((##keyword? (##car _g231841_))
                             (let _g231840_ ((_g231841_ _g231841_)
                                             (_g231834_ absent-value))
                               (if (##pair? _g231841_)
                                   (let ((_g231843_ (##car _g231841_))
                                         (_g231844_ (##cdr _g231841_)))
                                     (cond ((##not (##pair? _g231844_))
                                            (##apply keyword-dispatch
                                                     _g231836_
                                                     _g231835_
                                                     _g231838_))
                                           ((and (##eq? _g231843_ 'linker:)
                                                 (##eq? _g231834_
                                                        absent-value))
                                            (_g231840_
                                             (##cdr _g231844_)
                                             (##car _g231844_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g231836_
                                                     _g231835_
                                                     _g231838_))))
                                   (if _g231842_
                                       (begin
                                         (##set-cdr! _g231842_ '())
                                         (##apply load-module-from-file__%
                                                  #f
                                                  _g231834_
                                                  _g231838_))
                                       (load-module-from-file__%
                                        #f
                                        _g231834_)))))
                            ((or (##eq? (##car _g231841_) '#!key)
                                 (##eq? (##car _g231841_) '#!rest))
                             (##apply keyword-dispatch
                                      _g231836_
                                      _g231835_
                                      _g231838_))
                            (else (_g231839_ (##cdr _g231841_) _g231841_))))
                    (##apply load-module-from-file__%
                             _g231836_
                             (symbolic-table-ref
                              _g231836_
                              'linker:
                              absent-value)
                             (if (##eq? _g231838_ '#!missing-argument)
                                 _g231837_
                                 (##cons _g231838_ _g231837_)))))))
      _g231835_))
  (define load-module-from-file
    (lambda _%$%args231576231635%_
      (load-module-from-file__@ '#(linker:) _%$%args231576231635%_)))
  (define __reload-module-from-file__%
    (lambda (_%@@keywords231528%_
             _%$%linker231525231529%_
             _%modpath231530%_
             _%path231531%_)
      (let* ((_%linker231533%_
              (if (eq? _%$%linker231525231529%_ absent-value)
                  '#f
                  _%$%linker231525231529%_))
             (_%modpath231543%_ _%modpath231530%_)
             (_%path231548%_ _%path231531%_)
             (_%linker231551%_ _%linker231533%_))
        (__load-module-from-path__1
         _%modpath231543%_
         (path-normalize _%path231548%_)
         _%linker231551%_
         '#t))))
  (define __reload-module-from-file__@
    (letrec ((_g231846_
              (lambda (_g231847_
                       #!optional
                       (_g231849_ '#!missing-argument)
                       #!rest
                       _g231848_)
                (if (##vector? _g231847_)
                    (let _g231850_ ((_g231852_ _g231849_) (_g231853_ #f))
                      (cond ((##not (##pair? _g231852_))
                             (##apply __reload-module-from-file__%
                                      #f
                                      absent-value
                                      _g231849_))
                            ((##keyword? (##car _g231852_))
                             (let _g231851_ ((_g231852_ _g231852_)
                                             (_g231845_ absent-value))
                               (if (##pair? _g231852_)
                                   (let ((_g231854_ (##car _g231852_))
                                         (_g231855_ (##cdr _g231852_)))
                                     (cond ((##not (##pair? _g231855_))
                                            (##apply keyword-dispatch
                                                     _g231847_
                                                     _g231846_
                                                     _g231849_))
                                           ((and (##eq? _g231854_ 'linker:)
                                                 (##eq? _g231845_
                                                        absent-value))
                                            (_g231851_
                                             (##cdr _g231855_)
                                             (##car _g231855_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g231847_
                                                     _g231846_
                                                     _g231849_))))
                                   (if _g231853_
                                       (begin
                                         (##set-cdr! _g231853_ '())
                                         (##apply __reload-module-from-file__%
                                                  #f
                                                  _g231845_
                                                  _g231849_))
                                       (__reload-module-from-file__%
                                        #f
                                        _g231845_)))))
                            ((or (##eq? (##car _g231852_) '#!key)
                                 (##eq? (##car _g231852_) '#!rest))
                             (##apply keyword-dispatch
                                      _g231847_
                                      _g231846_
                                      _g231849_))
                            (else (_g231850_ (##cdr _g231852_) _g231852_))))
                    (##apply __reload-module-from-file__%
                             _g231847_
                             (symbolic-table-ref
                              _g231847_
                              'linker:
                              absent-value)
                             (if (##eq? _g231849_ '#!missing-argument)
                                 _g231848_
                                 (##cons _g231849_ _g231848_)))))))
      _g231846_))
  (define __reload-module-from-file
    (lambda _%$%args231526231571%_
      (__reload-module-from-file__@ '#(linker:) _%$%args231526231571%_)))
  (define reload-module-from-file__%
    (lambda (_%@@keywords231464%_
             _%$%linker231461231465%_
             _%modpath231466%_
             _%path231467%_)
      (let* ((_%linker231469%_
              (if (eq? _%$%linker231461231465%_ absent-value)
                  '#f
                  _%$%linker231461231465%_))
             (_%modpath231482%_
              (let ((_%val231479%_ _%modpath231466%_))
                (if (string? _%val231479%_)
                    _%val231479%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/loader.ss\"@79.32-79.39"
                         '(string? val)
                         _%val231479%_))
                      '#!void))))
             (_%path231490%_
              (let ((_%val231487%_ _%path231467%_))
                (if (string? _%val231487%_)
                    _%val231487%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/loader.ss\"@80.32-80.36"
                         '(string? val)
                         _%val231487%_))
                      '#!void))))
             (_%linker231501%_
              (let ((_%val231493%_ _%linker231469%_))
                (if (or (not _%val231493%_) (string? _%val231493%_))
                    _%val231493%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/loader.ss\"@81.40-81.46"
                         '((lambda (val) (or (not val) (string? val))) val)
                         _%val231493%_))
                      '#!void)))))
        (__reload-module-from-file__%
         '#f
         _%linker231501%_
         _%modpath231482%_
         _%path231490%_))))
  (define reload-module-from-file__@
    (letrec ((_g231857_
              (lambda (_g231858_
                       #!optional
                       (_g231860_ '#!missing-argument)
                       #!rest
                       _g231859_)
                (if (##vector? _g231858_)
                    (let _g231861_ ((_g231863_ _g231860_) (_g231864_ #f))
                      (cond ((##not (##pair? _g231863_))
                             (##apply reload-module-from-file__%
                                      #f
                                      absent-value
                                      _g231860_))
                            ((##keyword? (##car _g231863_))
                             (let _g231862_ ((_g231863_ _g231863_)
                                             (_g231856_ absent-value))
                               (if (##pair? _g231863_)
                                   (let ((_g231865_ (##car _g231863_))
                                         (_g231866_ (##cdr _g231863_)))
                                     (cond ((##not (##pair? _g231866_))
                                            (##apply keyword-dispatch
                                                     _g231858_
                                                     _g231857_
                                                     _g231860_))
                                           ((and (##eq? _g231865_ 'linker:)
                                                 (##eq? _g231856_
                                                        absent-value))
                                            (_g231862_
                                             (##cdr _g231866_)
                                             (##car _g231866_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g231858_
                                                     _g231857_
                                                     _g231860_))))
                                   (if _g231864_
                                       (begin
                                         (##set-cdr! _g231864_ '())
                                         (##apply reload-module-from-file__%
                                                  #f
                                                  _g231856_
                                                  _g231860_))
                                       (reload-module-from-file__%
                                        #f
                                        _g231856_)))))
                            ((or (##eq? (##car _g231863_) '#!key)
                                 (##eq? (##car _g231863_) '#!rest))
                             (##apply keyword-dispatch
                                      _g231858_
                                      _g231857_
                                      _g231860_))
                            (else (_g231861_ (##cdr _g231863_) _g231863_))))
                    (##apply reload-module-from-file__%
                             _g231858_
                             (symbolic-table-ref
                              _g231858_
                              'linker:
                              absent-value)
                             (if (##eq? _g231860_ '#!missing-argument)
                                 _g231859_
                                 (##cons _g231860_ _g231859_)))))))
      _g231857_))
  (define reload-module-from-file
    (lambda _%$%args231462231521%_
      (reload-module-from-file__@ '#(linker:) _%$%args231462231521%_)))
  (define __load-module-from-path__%
    (lambda (_%modpath231064%_
             _%path231065%_
             _%linker231066%_
             _%reload?231067%_
             _%fetch?231068%_)
      (mutex-lock! __load-mx)
      (if _%reload?231067%_
          (let ((_%state231102%_
                 (let* ((_%h231076%_ __modules)
                        (_%key231079%_ _%modpath231064%_)
                        (_%key231100%_
                         (let ((_%owner231092%_ _%h231076%_)
                               (_%candidate231094%_ _%key231079%_))
                           _%candidate231094%_)))
                   (##fast-call __hash-get _%h231076%_ _%key231100%_))))
            (if (eq? _%state231102%_ 'builtin)
                (let ()
                  (mutex-unlock! __load-mx)
                  (let ()
                    (declare (not safe))
                    (error '"cannot reload builtin module" _%modpath231064%_)))
                (if (if (eq? _%state231102%_ 'loading)
                        '#f
                        (or (not (string? _%state231102%_))
                            (equal? (path-extension _%state231102%_) '".scm")
                            (not (equal? _%state231102%_ _%path231065%_))))
                    (let* ((_%h231119%_ __modules)
                           (_%key231122%_ _%modpath231064%_)
                           (_%key231143%_
                            (let ((_%owner231135%_ _%h231119%_)
                                  (_%candidate231137%_ _%key231122%_))
                              _%candidate231137%_)))
                      (##fast-call __hash-remove! _%h231119%_ _%key231143%_))
                    '#!void)))
          '#!void)
      (let ((_%$e231176%_
             (let* ((_%h231150%_ __modules)
                    (_%key231153%_ _%modpath231064%_)
                    (_%key231174%_
                     (let ((_%owner231166%_ _%h231150%_)
                           (_%candidate231168%_ _%key231153%_))
                       _%candidate231168%_)))
               (##fast-call __hash-get _%h231150%_ _%key231174%_))))
        (if _%$e231176%_
            (let ((_%state231180%_ _%$e231176%_))
              (if (or (eq? 'builtin _%state231180%_) (string? _%state231180%_))
                  (let () (mutex-unlock! __load-mx) _%state231180%_)
                  (if (eq? 'loading _%state231180%_)
                      (let ()
                        (mutex-unlock! __load-mx __load-cv)
                        (__load-module-from-path__%
                         _%modpath231064%_
                         _%path231065%_
                         _%linker231066%_
                         _%reload?231067%_
                         _%fetch?231068%_))
                      (if (and (pair? _%state231180%_)
                               (eq? (##car _%state231180%_) 'error))
                          (let ()
                            (mutex-unlock! __load-mx)
                            (let ((__tmp231867 (cadr _%state231180%_)))
                              (##fast-call raise __tmp231867)))
                          (let ()
                            (mutex-unlock! __load-mx)
                            (let ()
                              (declare (not safe))
                              (error '"inernal error; unexpected loading state"
                                     _%state231180%_)))))))
            (let ((_%$e231193%_
                   (let ((_%$e231190%_ _%path231065%_))
                     (if _%$e231190%_
                         _%$e231190%_
                         (__find-library-module _%modpath231064%_)))))
              (if _%$e231193%_
                  (let ((_%path231196%_ _%$e231193%_))
                    (let* ((_%h231205%_ __modules)
                           (_%key231208%_ _%modpath231064%_)
                           (_%value231211%_ 'loading)
                           (_%key231233%_
                            (let ((_%owner231225%_ _%h231205%_)
                                  (_%candidate231227%_ _%key231208%_))
                              _%candidate231227%_))
                           (_%value231243%_
                            (let ((_%owner231235%_ _%h231205%_)
                                  (_%candidate231237%_ _%value231211%_))
                              _%candidate231237%_)))
                      (##fast-call
                       __hash-put!
                       _%h231205%_
                       _%key231233%_
                       _%value231243%_))
                    (mutex-unlock! __load-mx)
                    (let ((__tmp231869
                           (lambda (_%exn231245%_)
                             (mutex-lock! __load-mx)
                             (let* ((_%h231253%_ __modules)
                                    (_%key231256%_ _%modpath231064%_)
                                    (_%value231259%_
                                     (list 'error _%exn231245%_))
                                    (_%key231281%_
                                     (let ((_%owner231273%_ _%h231253%_)
                                           (_%candidate231275%_ _%key231256%_))
                                       _%candidate231275%_))
                                    (_%value231291%_
                                     (let ((_%owner231283%_ _%h231253%_)
                                           (_%candidate231285%_
                                            _%value231259%_))
                                       _%candidate231285%_)))
                               (##fast-call
                                __hash-put!
                                _%h231253%_
                                _%key231281%_
                                _%value231291%_))
                             (condition-variable-broadcast! __load-cv)
                             (mutex-unlock! __load-mx)
                             (let () (##fast-call raise _%exn231245%_))))
                          (__tmp231868
                           (lambda ()
                             (let ((_%loaded-path231294%_
                                    (if _%linker231066%_
                                        (##load _%path231196%_
                                                void
                                                '#t
                                                '#t
                                                _%linker231066%_
                                                '#f)
                                        (load-scheme _%path231196%_))))
                               (mutex-lock! __load-mx)
                               (let* ((_%h231303%_ __modules)
                                      (_%key231306%_ _%modpath231064%_)
                                      (_%value231309%_ _%loaded-path231294%_)
                                      (_%key231331%_
                                       (let ((_%owner231323%_ _%h231303%_)
                                             (_%candidate231325%_
                                              _%key231306%_))
                                         _%candidate231325%_))
                                      (_%value231341%_
                                       (let ((_%owner231333%_ _%h231303%_)
                                             (_%candidate231335%_
                                              _%value231309%_))
                                         _%candidate231335%_)))
                                 (##fast-call
                                  __hash-put!
                                  _%h231303%_
                                  _%key231331%_
                                  _%value231341%_))
                               (if (let* ((_%h231348%_ __load-order)
                                          (_%key231351%_ _%modpath231064%_)
                                          (_%key231372%_
                                           (let ((_%owner231364%_ _%h231348%_)
                                                 (_%candidate231366%_
                                                  _%key231351%_))
                                             _%candidate231366%_)))
                                     (##fast-call
                                      __hash-get
                                      _%h231348%_
                                      _%key231372%_))
                                   '#!void
                                   (begin
                                     (let* ((_%h231379%_ __load-order)
                                            (_%key231382%_ _%modpath231064%_)
                                            (_%value231385%_ __load-order-next)
                                            (_%key231407%_
                                             (let ((_%owner231399%_
                                                    _%h231379%_)
                                                   (_%candidate231401%_
                                                    _%key231382%_))
                                               _%candidate231401%_))
                                            (_%value231417%_
                                             (let ((_%owner231409%_
                                                    _%h231379%_)
                                                   (_%candidate231411%_
                                                    _%value231385%_))
                                               _%candidate231411%_)))
                                       (##fast-call
                                        __hash-put!
                                        _%h231379%_
                                        _%key231407%_
                                        _%value231417%_))
                                     (set! __load-order-next
                                           (let ((_%val231432%_
                                                  (let* ((_%x231419%_
                                                          __load-order-next)
                                                         (_%x231426%_
                                                          (let ((_%val231423%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%x231419%_))
                    _%val231423%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     __1+
                                                     _%x231426%_))))
                                             (if (exact-integer? _%val231432%_)
                                                 _%val231432%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (__raise-contract-violation
                                                      '"\"gerbil/runtime/loader.ss\"@135.42-135.64"
                                                      '(exact-integer? val)
                                                      _%val231432%_))
                                                   '#!void))))))
                               (condition-variable-broadcast! __load-cv)
                               (mutex-unlock! __load-mx)
                               _%loaded-path231294%_))))
                      (##fast-call with-catch __tmp231869 __tmp231868)))
                  (let ()
                    (mutex-unlock! __load-mx)
                    (if (and _%fetch?231068%_
                             (fetch-library-module _%modpath231064%_ '#f))
                        (__load-module-from-path__%
                         _%modpath231064%_
                         _%path231065%_
                         _%linker231066%_
                         _%reload?231067%_
                         '#f)
                        (let ()
                          (declare (not safe))
                          (error '"module not found"
                                 _%modpath231064%_))))))))))
  (define __load-module-from-path__0
    (lambda (_%modpath231439%_ _%path231440%_ _%linker231441%_)
      (let* ((_%reload?231443%_ '#f) (_%fetch?231445%_ '#f))
        (__load-module-from-path__%
         _%modpath231439%_
         _%path231440%_
         _%linker231441%_
         _%reload?231443%_
         _%fetch?231445%_))))
  (define __load-module-from-path__1
    (lambda (_%modpath231447%_
             _%path231448%_
             _%linker231449%_
             _%reload?231450%_)
      (let ((_%fetch?231452%_ '#f))
        (__load-module-from-path__%
         _%modpath231447%_
         _%path231448%_
         _%linker231449%_
         _%reload?231450%_
         _%fetch?231452%_))))
  (define __load-module-from-path
    (lambda (_g231870_
             _g231871_
             _g231872_
             #!optional
             (_g231873_ '#!missing-argument)
             (_g231874_ '#!missing-argument))
      (cond ((##eq? _g231873_ '#!missing-argument)
             (__load-module-from-path__0 _g231870_ _g231871_ _g231872_))
            ((##eq? _g231874_ '#!missing-argument)
             (__load-module-from-path__1
              _g231870_
              _g231871_
              _g231872_
              _g231873_))
            (else
             (__load-module-from-path__%
              _g231870_
              _g231871_
              _g231872_
              _g231873_
              _g231874_)))))
  (define __reload-module!
    (lambda (_%modpath230887%_)
      (let ((_%modpath230896%_ _%modpath230887%_))
        (mutex-lock! __load-mx)
        (let ((_%$e230940%_
               (let* ((_%h230914%_ __modules)
                      (_%key230917%_ _%modpath230896%_)
                      (_%key230938%_
                       (let ((_%owner230930%_ _%h230914%_)
                             (_%candidate230932%_ _%key230917%_))
                         _%candidate230932%_)))
                 (##fast-call __hash-get _%h230914%_ _%key230938%_))))
          (if _%$e230940%_
              (let ((_%state230944%_ _%$e230940%_))
                (if (eq? _%state230944%_ 'builtin)
                    (let ()
                      (mutex-unlock! __load-mx)
                      (let ()
                        (declare (not safe))
                        (error '"cannot reload builtin module"
                               _%modpath230896%_)))
                    (if (eq? 'loading _%state230944%_)
                        (let ()
                          (mutex-unlock! __load-mx __load-cv)
                          (let ()
                            (declare (not safe))
                            (error '"module is still loading")))
                        (if (string? _%state230944%_)
                            (let ((_%latest-path230950%_
                                   (__find-library-module _%modpath230896%_)))
                              (if (or (equal? (path-extension _%state230944%_)
                                              '".scm")
                                      (not (equal? _%state230944%_
                                                   _%latest-path230950%_)))
                                  (begin
                                    (let* ((_%h230962%_ __modules)
                                           (_%key230965%_ _%modpath230896%_)
                                           (_%key230986%_
                                            (let ((_%owner230978%_ _%h230962%_)
                                                  (_%candidate230980%_
                                                   _%key230965%_))
                                              _%candidate230980%_)))
                                      (##fast-call
                                       __hash-remove!
                                       _%h230962%_
                                       _%key230986%_))
                                    (mutex-unlock! __load-mx)
                                    (let* ((_%modpath230988%_
                                            _%modpath230896%_)
                                           (_%modpath230995%_
                                            (let ((_%val230992%_
                                                   _%modpath230988%_))
                                              _%val230992%_)))
                                      (__load-module _%modpath230995%_)))
                                  (mutex-unlock! __load-mx)))
                            (if (and (pair? _%state230944%_)
                                     (eq? (##car _%state230944%_) 'error))
                                (let ()
                                  (let* ((_%h231008%_ __modules)
                                         (_%key231011%_ _%modpath230896%_)
                                         (_%key231032%_
                                          (let ((_%owner231024%_ _%h231008%_)
                                                (_%candidate231026%_
                                                 _%key231011%_))
                                            _%candidate231026%_)))
                                    (##fast-call
                                     __hash-remove!
                                     _%h231008%_
                                     _%key231032%_))
                                  (mutex-unlock! __load-mx)
                                  (let* ((_%modpath231034%_ _%modpath230896%_)
                                         (_%modpath231041%_
                                          (let ((_%val231038%_
                                                 _%modpath231034%_))
                                            _%val231038%_)))
                                    (__load-module _%modpath231041%_)))
                                (let ()
                                  (mutex-unlock! __load-mx)
                                  (let ()
                                    (declare (not safe))
                                    (error '"inernal error; unexpected loading state"
                                           _%state230944%_))))))))
              (let ()
                (mutex-unlock! __load-mx)
                (let* ((_%modpath231049%_ _%modpath230896%_)
                       (_%modpath231056%_
                        (let ((_%val231053%_ _%modpath231049%_))
                          _%val231053%_)))
                  (__load-module _%modpath231056%_))))))))
  (define reload-module!
    (lambda (_%modpath230863%_)
      (let ((_%modpath230875%_
             (let ((_%val230872%_ _%modpath230863%_))
               (if (string? _%val230872%_)
                   _%val230872%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/loader.ss\"@145.23-145.30"
                        '(string? val)
                        _%val230872%_))
                     '#!void)))))
        (__reload-module! _%modpath230875%_))))
  (define __find-library-module
    (lambda (_%modpath230735%_)
      (letrec ((_%find-compiled-file230737%_
                (lambda (_%npath230830%_)
                  (let ((_%basepath230832%_
                         (##string-append _%npath230830%_ '".o")))
                    (let _%lp230834%_ ((_%n230836%_ '1)
                                       (_%current230837%_ '#f))
                      (let* ((_%n230849%_ _%n230836%_)
                             (_%next230861%_
                              (##string-append
                               _%basepath230832%_
                               (##number->string _%n230849%_))))
                        (if (##file-exists? _%next230861%_)
                            (let ((__tmp231875 (##fx+ _%n230849%_ '1)))
                              (declare (not safe))
                              (_%lp230834%_ __tmp231875 _%next230861%_))
                            _%current230837%_))))))
               (_%find-source-file230738%_
                (lambda (_%npath230826%_)
                  (let ((_%spath230828%_
                         (##string-append _%npath230826%_ '".scm")))
                    (if (##file-exists? _%spath230828%_)
                        _%spath230828%_
                        '#f)))))
        (let _%lp230740%_ ((_%rest230742%_ (load-path)))
          (let* ((_%$%rest230743230751%_ _%rest230742%_)
                 (_%$%else230745230759%_ (lambda () '#f))
                 (_%$%K230747230814%_
                  (lambda (_%rest230762%_ _%dir230763%_)
                    (let* ((_%npath230765%_
                            (path-expand
                             _%modpath230735%_
                             (path-expand _%dir230763%_)))
                           (_%native230767%_
                            (let ()
                              (declare (not safe))
                              (_%find-compiled-file230737%_ _%npath230765%_)))
                           (_%source230769%_
                            (let ()
                              (declare (not safe))
                              (_%find-source-file230738%_ _%npath230765%_))))
                      (if (and _%source230769%_
                               (or (not _%native230767%_)
                                   (let* ((_%file1230775%_ _%source230769%_)
                                          (_%file2230778%_ _%native230767%_)
                                          (_%file1230785%_
                                           (let ((_%val230782%_
                                                  _%file1230775%_))
                                             _%val230782%_))
                                          (_%file2230807%_
                                           (let ((_%val230804%_
                                                  _%file2230778%_))
                                             (if (string? _%val230804%_)
                                                 _%val230804%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (__raise-contract-violation
                                                      'gerbil/runtime/loader
                                                      '(string? val)
                                                      _%val230804%_))
                                                   '#!void)))))
                                     (##fast-call
                                      __file-newer?
                                      _%file1230785%_
                                      _%file2230807%_))))
                          (path-normalize _%source230769%_)
                          (if _%native230767%_
                              (path-normalize _%native230767%_)
                              (let ()
                                (declare (not safe))
                                (_%lp230740%_ _%rest230762%_))))))))
            (if (pair? _%$%rest230743230751%_)
                (let ((_%$%hd230748230817%_ (##car _%$%rest230743230751%_))
                      (_%$%tl230749230819%_ (##cdr _%$%rest230743230751%_)))
                  (let* ((_%dir230822%_ _%$%hd230748230817%_)
                         (_%rest230824%_ _%$%tl230749230819%_))
                    (declare (not safe))
                    (_%$%K230747230814%_ _%rest230824%_ _%dir230822%_)))
                (let () (declare (not safe)) (_%$%else230745230759%_))))))))
  (define list-modules
    (lambda ()
      (let ()
        (mutex-lock! __load-mx)
        (let ((_%result230732%_
               (let ((_%h230720%_ __modules))
                 (##fast-call __hash->list _%h230720%_))))
          (mutex-unlock! __load-mx)
          _%result230732%_))))
  (define __module-load-order
    (lambda (_%modpath230620%_)
      (let ((_%modpath230629%_ _%modpath230620%_))
        (mutex-lock! __load-mx)
        (let ((_%ord230709%_
               (if (eq? (let* ((_%h230647%_ __modules)
                               (_%key230650%_ _%modpath230629%_)
                               (_%key230671%_
                                (let ((_%owner230663%_ _%h230647%_)
                                      (_%candidate230665%_ _%key230650%_))
                                  _%candidate230665%_)))
                          (##fast-call __hash-get _%h230647%_ _%key230671%_))
                        'builtin)
                   '0
                   (let ((_%$e230705%_
                          (let* ((_%h230679%_ __load-order)
                                 (_%key230682%_ _%modpath230629%_)
                                 (_%key230703%_
                                  (let ((_%owner230695%_ _%h230679%_)
                                        (_%candidate230697%_ _%key230682%_))
                                    _%candidate230697%_)))
                            (##fast-call
                             __hash-get
                             _%h230679%_
                             _%key230703%_))))
                     (if _%$e230705%_ _%$e230705%_ '#f)))))
          (mutex-unlock! __load-mx)
          (if (exact-integer? _%ord230709%_)
              _%ord230709%_
              (begin
                (let ()
                  (declare (not safe))
                  (error '"unknown module load order"
                         'module:
                         _%modpath230629%_))
                '#!void))))))
  (define module-load-order
    (lambda (_%modpath230596%_)
      (let ((_%modpath230608%_
             (let ((_%val230605%_ _%modpath230596%_))
               (if (string? _%val230605%_)
                   _%val230605%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/loader.ss\"@210.26-210.33"
                        '(string? val)
                        _%val230605%_))
                     '#!void)))))
        (__module-load-order _%modpath230608%_)))))
