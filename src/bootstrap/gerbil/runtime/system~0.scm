(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil-version-string (lambda () '"v0.19.1-DEV-109-g10a81350a"))
  (define gerbil-system-manifest
    (cons (cons '"Gerbil" (gerbil-version-string))
          (cons (cons '"Mighty Gerbils Gambit" (system-version-string)) '())))
  (define __build-manifest
    (let ((_%val190581%_ gerbil-system-manifest))
      (if (let ((__tmp190588
                 (lambda (_%val190586%_)
                   (and (pair? _%val190586%_)
                        (string? (##car _%val190586%_))
                        (string? (##cdr _%val190586%_))))))
            (##fast-call list-of?__1 __tmp190588 _%val190581%_))
          _%val190581%_
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/system.ss\"@16.29-16.51"
               '((lambda (val)
                   (and (true val)
                        (list-of?
                         (lambda (val)
                           (and (pair? val)
                                (pair-fields? string? string? val)))
                         val)))
                 val)
               _%val190581%_))
            '#!void))))
  (define build-manifest (lambda () __build-manifest))
  (define __build-manifest-set!
    (lambda (_%new-value190552%_)
      (let ((_%new-value190561%_ _%new-value190552%_))
        (set! __build-manifest _%new-value190561%_))))
  (define build-manifest-set!
    (lambda (_%new-value190523%_)
      (let ((_%new-value190540%_
             (let ((_%val190533%_ _%new-value190523%_))
               (if (let ((__tmp190589
                          (lambda (_%val190538%_)
                            (and (pair? _%val190538%_)
                                 (string? (##car _%val190538%_))
                                 (string? (##cdr _%val190538%_))))))
                     (##fast-call list-of?__1 __tmp190589 _%val190533%_))
                   _%val190533%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        'gerbil/runtime/system
                        '((lambda (val)
                            (and (true val)
                                 (list-of?
                                  (lambda (val)
                                    (and (pair? val)
                                         (pair-fields? string? string? val)))
                                  val)))
                          val)
                        _%val190533%_))
                     '#!void)))))
        (__build-manifest-set! _%new-value190540%_))))
  (define __display-build-manifest__%
    (lambda (_%manifest190438%_ _%port190439%_)
      (let* ((_%manifest190448%_ _%manifest190438%_)
             (_%port190453%_ _%port190439%_))
        (let ((_%p190467%_
               (lambda (_%$%g190462190464%_)
                 (display _%$%g190462190464%_ _%port190453%_)))
              (_%i190468%_ '0))
          (for-each
           (lambda (_%layer190470%_)
             (if (zero? _%i190468%_)
                 '#!void
                 (if (= _%i190468%_ '1)
                     (let () (declare (not safe)) (_%p190467%_ '" on "))
                     (let () (declare (not safe)) (_%p190467%_ '", "))))
             (let* ((_%$%layer190479190486%_ _%layer190470%_)
                    (_%$%E190481190490%_
                     (lambda ()
                       (error '"No clause matching"
                              _%$%layer190479190486%_
                              '([name . version]))
                       '#!void))
                    (_%$%K190482190496%_
                     (lambda (_%version190493%_ _%name190494%_)
                       (let ()
                         (declare (not safe))
                         (_%p190467%_ _%name190494%_))
                       (let () (declare (not safe)) (_%p190467%_ '" "))
                       (let ()
                         (declare (not safe))
                         (_%p190467%_ _%version190493%_)))))
               (let ((_%$%hd190483190499%_ (##car _%$%layer190479190486%_))
                     (_%$%tl190484190501%_ (##cdr _%$%layer190479190486%_)))
                 (let* ((_%name190504%_ _%$%hd190483190499%_)
                        (_%version190506%_ _%$%tl190484190501%_))
                   (declare (not safe))
                   (_%$%K190482190496%_ _%version190506%_ _%name190504%_))))
             (set! _%i190468%_ (+ _%i190468%_ '1)))
           _%manifest190448%_)))))
  (define __display-build-manifest__0
    (lambda ()
      (let* ((_%manifest190512%_ __build-manifest)
             (_%port190514%_ (current-output-port)))
        (__display-build-manifest__% _%manifest190512%_ _%port190514%_))))
  (define __display-build-manifest__1
    (lambda (_%manifest190516%_)
      (let ((_%port190518%_ (current-output-port)))
        (__display-build-manifest__% _%manifest190516%_ _%port190518%_))))
  (define __display-build-manifest
    (lambda (#!optional
             (_g190590_ '#!missing-argument)
             (_g190591_ '#!missing-argument))
      (cond ((##eq? _g190590_ '#!missing-argument)
             (__display-build-manifest__0))
            ((##eq? _g190591_ '#!missing-argument)
             (__display-build-manifest__1 _g190590_))
            (else (__display-build-manifest__% _g190590_ _g190591_)))))
  (define display-build-manifest__%
    (lambda (_%manifest190387%_ _%port190388%_)
      (let* ((_%manifest190404%_
              (let ((_%val190397%_ _%manifest190387%_))
                (if (let ((__tmp190592
                           (lambda (_%val190402%_)
                             (and (pair? _%val190402%_)
                                  (string? (##car _%val190402%_))
                                  (string? (##cdr _%val190402%_))))))
                      (##fast-call list-of?__1 __tmp190592 _%val190397%_))
                    _%val190397%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/system.ss\"@19.31-19.39"
                         '((lambda (val)
                             (and (true val)
                                  (list-of?
                                   (lambda (val)
                                     (and (pair? val)
                                          (pair-fields? string? string? val)))
                                   val)))
                           val)
                         _%val190397%_))
                      '#!void))))
             (_%port190412%_
              (let ((_%val190409%_ _%port190388%_))
                (if (port? _%val190409%_)
                    _%val190409%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/system.ss\"@20.31-20.35"
                         '(port? val)
                         _%val190409%_))
                      '#!void)))))
        (__display-build-manifest__% _%manifest190404%_ _%port190412%_))))
  (define display-build-manifest__0
    (lambda ()
      (let* ((_%manifest190426%_ __build-manifest)
             (_%port190428%_ (current-output-port)))
        (display-build-manifest__% _%manifest190426%_ _%port190428%_))))
  (define display-build-manifest__1
    (lambda (_%manifest190430%_)
      (let ((_%port190432%_ (current-output-port)))
        (display-build-manifest__% _%manifest190430%_ _%port190432%_))))
  (define display-build-manifest
    (lambda (#!optional
             (_g190593_ '#!missing-argument)
             (_g190594_ '#!missing-argument))
      (cond ((##eq? _g190593_ '#!missing-argument) (display-build-manifest__0))
            ((##eq? _g190594_ '#!missing-argument)
             (display-build-manifest__1 _g190593_))
            (else (display-build-manifest__% _g190593_ _g190594_)))))
  (define build-manifest/layer
    (lambda (_%layer190381%_)
      (let ((_%l190384%_ (assoc _%layer190381%_ __build-manifest)))
        (if _%l190384%_ (cons _%l190384%_ '()) '()))))
  (define build-manifest/head (lambda () (cons (car __build-manifest) '())))
  (define __build-manifest-string__%
    (lambda (_%manifest190322%_)
      (call-with-output-string
       '()
       (lambda (_%p190340%_)
         (let* ((_%manifest190342%_ _%manifest190322%_)
                (_%port190345%_ _%p190340%_)
                (_%manifest190356%_
                 (let ((_%val190349%_ _%manifest190342%_))
                   (if (let ((__tmp190595
                              (lambda (_%val190354%_)
                                (and (pair? _%val190354%_)
                                     (string? (##car _%val190354%_))
                                     (string? (##cdr _%val190354%_))))))
                         (##fast-call list-of?__1 __tmp190595 _%val190349%_))
                       _%val190349%_
                       (begin
                         (let ()
                           (declare (not safe))
                           (__raise-contract-violation
                            'gerbil/runtime/system
                            '((lambda (val)
                                (and (true val)
                                     (list-of?
                                      (lambda (val)
                                        (and (pair? val)
                                             (pair-fields?
                                              string?
                                              string?
                                              val)))
                                      val)))
                              val)
                            _%val190349%_))
                         '#!void))))
                (_%port190367%_
                 (let ((_%val190364%_ _%port190345%_))
                   (if (port? _%val190364%_)
                       _%val190364%_
                       (begin
                         (let ()
                           (declare (not safe))
                           (__raise-contract-violation
                            'gerbil/runtime/system
                            '(port? val)
                            _%val190364%_))
                         '#!void)))))
           (__display-build-manifest__% _%manifest190356%_ _%port190367%_))))))
  (define __build-manifest-string__0
    (lambda ()
      (let ((_%manifest190375%_ __build-manifest))
        (__build-manifest-string__% _%manifest190375%_))))
  (define __build-manifest-string
    (lambda (#!optional (_g190596_ '#!missing-argument))
      (cond ((##eq? _g190596_ '#!missing-argument)
             (__build-manifest-string__0))
            (else (__build-manifest-string__% _g190596_)))))
  (define build-manifest-string__%
    (lambda (_%manifest190295%_)
      (__build-manifest-string__% _%manifest190295%_)))
  (define build-manifest-string__0
    (lambda ()
      (let ((_%manifest190317%_ __build-manifest))
        (__build-manifest-string__% _%manifest190317%_))))
  (define build-manifest-string
    (lambda (#!optional (_g190597_ '#!missing-argument))
      (cond ((##eq? _g190597_ '#!missing-argument) (build-manifest-string__0))
            (else (__build-manifest-string__% _g190597_)))))
  (define gerbil-system-version-string
    (lambda ()
      (let ((_%manifest190289%_ gerbil-system-manifest))
        (__build-manifest-string__% _%manifest190289%_))))
  (define __gerbil-greeting
    (let ((_%val190284%_ (gerbil-system-version-string))) _%val190284%_))
  (define gerbil-greeting (lambda () __gerbil-greeting))
  (define __gerbil-greeting-set!
    (lambda (_%new-value190259%_)
      (let ((_%new-value190268%_ _%new-value190259%_))
        (set! __gerbil-greeting
              (let ((_%val190280%_ _%new-value190268%_)) _%val190280%_)))))
  (define gerbil-greeting-set!
    (lambda (_%new-value190234%_)
      (let ((_%new-value190247%_
             (let ((_%val190244%_ _%new-value190234%_))
               (if (string? _%val190244%_)
                   _%val190244%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        'gerbil/runtime/system
                        '(string? val)
                        _%val190244%_))
                     '#!void)))))
        (__gerbil-greeting-set! _%new-value190247%_))))
  (define gerbil-system (lambda () 'gerbil-gambit))
  (define gerbil-home
    (lambda ()
      (let ((_%$e190230%_ (##getenv '"GERBIL_HOME" '#f)))
        (if _%$e190230%_ _%$e190230%_ (path-expand '"~~")))))
  (define gerbil-path
    (lambda ()
      (let ((_%$e190226%_ (##getenv '"GERBIL_PATH" '#f)))
        (if _%$e190226%_ _%$e190226%_ (path-expand '"~/.gerbil")))))
  (define __smp?
    (let ((__tmp190598
           (lambda ()
             (if (member '"--enable-smp"
                         (let* ((_%str190201%_ (configure-command-string))
                                (_%char190204%_ '#\')
                                (_%str190211%_
                                 (let ((_%val190208%_ _%str190201%_))
                                   _%val190208%_))
                                (_%char190221%_
                                 (let ((_%val190218%_ _%char190204%_))
                                   _%val190218%_)))
                           (##fast-call
                            __string-split
                            _%str190211%_
                            _%char190221%_)))
                 '#t
                 '#f))))
      (##fast-call make-atomic-promise __tmp190598)))
  (define gerbil-runtime-smp? (lambda () (force __smp?)))
  (define __DEBUG (##getenv '"GERBIL_DEBUG" '#f)))
