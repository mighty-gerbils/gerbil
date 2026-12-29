(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __runtime-initialized '#f)
  (define __interrupt-handler
    (lambda ()
      (if __DEBUG
          (begin
            (newline (current-error-port))
            (display '"--- continuation backtrace:" (current-error-port))
            (newline (current-error-port))
            (let ((_%stack-trace-head232083%_
                   (let ((_%$e232080%_
                          (string->number
                           (##getenv '"GERBIL_DEBUG_STACKTRACE" '"10"))))
                     (if _%$e232080%_ _%$e232080%_ '10))))
              (##continuation-capture
               (lambda (_%cont232085%_)
                 (display-continuation-backtrace
                  _%cont232085%_
                  (current-error-port)
                  '1
                  '1
                  '0
                  _%stack-trace-head232083%_)))))
          '#!void)
      (##default-user-interrupt-handler)))
  (define gerbil-runtime-init!
    (lambda (_%builtin-modules231901%_)
      (if __runtime-initialized
          '#!void
          (begin
            (let () (declare (not safe)) (dump-stack-trace? '#t))
            (let* ((_%home231903%_ (let () (##fast-call gerbil-home)))
                   (_%libdir231905%_ (path-expand '"lib" _%home231903%_))
                   (_%userpath231907%_
                    (path-expand '"lib" (let () (##fast-call gerbil-path))))
                   (_%loadpath231909%_
                    (if (##getenv '"GERBIL_BUILD_PREFIX" '#f)
                        (cons _%libdir231905%_ '())
                        (cons _%userpath231907%_ (cons _%libdir231905%_ '()))))
                   (_%loadpath231966%_
                    (let ((_%$e231911%_ (##getenv '"GERBIL_LOADPATH" '#f)))
                      (if _%$e231911%_
                          (let ((_%envvar231914%_ _%$e231911%_))
                            (##append
                             (filter (lambda (_%x231916%_)
                                       (not (let* ((_%str231929%_ _%x231916%_)
                                                   (_%str231936%_
                                                    (let ((_%val231933%_
                                                           _%str231929%_))
                                                      _%val231933%_)))
                                              (##fast-call
                                               __string-empty?
                                               _%str231936%_))))
                                     (let* ((_%str231942%_ _%envvar231914%_)
                                            (_%char231945%_ '#\:)
                                            (_%str231952%_
                                             (let ((_%val231949%_
                                                    _%str231942%_))
                                               (if (string? _%val231949%_)
                                                   _%val231949%_
                                                   (begin
                                                     (let ()
                                                       (declare (not safe))
                                                       (__raise-contract-violation
                                                        'gerbil/runtime/init
                                                        '(string? val)
                                                        _%val231949%_))
                                                     '#!void))))
                                            (_%char231961%_
                                             (let ((_%val231958%_
                                                    _%char231945%_))
                                               _%val231958%_)))
                                       (##fast-call
                                        __string-split
                                        _%str231952%_
                                        _%char231961%_)))
                             _%loadpath231909%_))
                          _%loadpath231909%_)))
                   (_%paths231969%_ _%loadpath231966%_)
                   (_%paths231978%_
                    (let ((_%val231973%_ _%paths231969%_))
                      (if (let ()
                            (##fast-call list-of?__1 string? _%val231973%_))
                          _%val231973%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (__raise-contract-violation
                               'gerbil/runtime/init
                               '((lambda (val)
                                   (and (true val) (list-of? string? val)))
                                 val)
                               _%val231973%_))
                            '#!void)))))
              (##fast-call __set-load-path! _%paths231978%_))
            (for-each
             (lambda (_%mod231986%_)
               (let* ((_%h231994%_ __modules)
                      (_%key231997%_ _%mod231986%_)
                      (_%value232000%_ 'builtin)
                      (_%key232022%_
                       (let ((_%owner232014%_ _%h231994%_)
                             (_%candidate232016%_ _%key231997%_))
                         _%candidate232016%_))
                      (_%value232032%_
                       (let ((_%owner232024%_ _%h231994%_)
                             (_%candidate232026%_ _%value232000%_))
                         _%candidate232026%_)))
                 (##fast-call
                  __hash-put!
                  _%h231994%_
                  _%key232022%_
                  _%value232032%_))
               (let* ((_%h232039%_ __modules)
                      (_%key232042%_ (string-append _%mod231986%_ '"~0"))
                      (_%value232045%_ 'builtin)
                      (_%key232067%_
                       (let ((_%owner232059%_ _%h232039%_)
                             (_%candidate232061%_ _%key232042%_))
                         _%candidate232061%_))
                      (_%value232077%_
                       (let ((_%owner232069%_ _%h232039%_)
                             (_%candidate232071%_ _%value232045%_))
                         _%candidate232071%_)))
                 (##fast-call
                  __hash-put!
                  _%h232039%_
                  _%key232067%_
                  _%value232077%_)))
             _%builtin-modules231901%_)
            (current-user-interrupt-handler __interrupt-handler)
            (current-readtable __*readtable*)
            (random-source-randomize! default-random-source)
            (set! __runtime-initialized '#t))))))
