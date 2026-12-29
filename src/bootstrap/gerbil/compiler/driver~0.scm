(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#default-gerbil-gsc
    (path-expand '"gsc" (path-expand '"bin" (path-expand '"~~"))))
  (define gxc#default-gerbil-ar '"ar")
  (define gxc#+driver-mutex+ (make-mutex 'compiler/driver))
  (define gxc#compile-timestamp
    (lambda () (inexact->exact (floor (##time->seconds (current-time))))))
  (define gxc#compile-timestamp-nanos
    (lambda () (##time->seconds (current-time))))
  (define gxc#scheme-file-settings
    '(permissions: 420 char-encoding: UTF-8 eol-encoding: lf))
  (define gxc#current-compile-output-collector (make-parameter '#f))
  (define gxc#current-compile-native-job-collector (make-parameter '#f))
  (define gxc#collect-compile-output!
    (lambda (_%path481843%_)
      (if (let () (declare (not safe)) (gxc#current-compile-output-collector))
          ((let () (declare (not safe)) (gxc#current-compile-output-collector))
           _%path481843%_)
          '#!void)))
  (define gxc#__remove-output-file
    (lambda (_%path481799%_)
      (let ((_%path481808%_ _%path481799%_))
        (let* ((_%handler481832%_
                (lambda (_%exn481826%_)
                  (if (let ()
                        (##fast-call
                         no-such-file-or-directory-exception?
                         _%exn481826%_))
                      '#!void
                      (let () (##fast-call raise _%exn481826%_)))))
               (_%thunk481836%_ (lambda () (##delete-file _%path481808%_))))
          (##fast-call __with-catch _%handler481832%_ _%thunk481836%_))
        '#!void)))
  (define gxc#remove-output-file
    (lambda (_%path481775%_)
      (let ((_%path481787%_
             (let ((_%val481784%_ _%path481775%_))
               (if (string? _%val481784%_)
                   _%val481784%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/driver.ss\"@52.27-52.31"
                        '(string? val)
                        _%val481784%_))
                     '#!void)))))
        (gxc#__remove-output-file _%path481787%_))))
  (define gxc#__replace-output-file
    (lambda (_%path481725%_ _%write-file481726%_)
      (let* ((_%path481735%_ _%path481725%_)
             (_%write-file481740%_ _%write-file481726%_))
        (let* ((_%dir481750%_
                (create-temporary-directory
                 (cons 'path:
                       (cons (##string-append
                              (path-directory _%path481735%_)
                              '".gxc-"
                              (number->string (##os-getpid)))
                             (cons 'permissions: (cons '448 '()))))))
               (_%tmp481752%_ (path-expand '"output" _%dir481750%_)))
          (let ((__tmp482018
                 (lambda ()
                   (let ()
                     (declare (not safe))
                     (_%write-file481740%_ _%tmp481752%_))
                   (##rename-file _%tmp481752%_ _%path481735%_ '#t)))
                (__tmp482017
                 (lambda ()
                   (let* ((_%path481757%_ _%tmp481752%_)
                          (_%path481764%_
                           (let ((_%val481761%_ _%path481757%_))
                             _%val481761%_)))
                     (gxc#__remove-output-file _%path481764%_))
                   (##delete-directory _%dir481750%_))))
            (##fast-call with-unwind-protect __tmp482018 __tmp482017)))
        '#!void)))
  (define gxc#replace-output-file
    (lambda (_%path481694%_ _%write-file481695%_)
      (let* ((_%path481707%_
              (let ((_%val481704%_ _%path481694%_))
                (if (string? _%val481704%_)
                    _%val481704%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/driver.ss\"@65.28-65.32"
                         '(string? val)
                         _%val481704%_))
                      '#!void))))
             (_%write-file481715%_
              (let ((_%val481712%_ _%write-file481695%_))
                (if (procedure? _%val481712%_)
                    _%val481712%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/driver.ss\"@65.45-65.55"
                         '(procedure? val)
                         _%val481712%_))
                      '#!void)))))
        (gxc#__replace-output-file _%path481707%_ _%write-file481715%_))))
  (define gxc#with-output-to-scheme-file
    (lambda (_%path481665%_ _%fun481666%_)
      (let* ((_%path481668%_ _%path481665%_)
             (_%write-file481673%_
              (lambda (_%tmp481671%_)
                (with-output-to-file
                 (cons 'path: (cons _%tmp481671%_ gxc#scheme-file-settings))
                 _%fun481666%_)))
             (_%path481680%_
              (let ((_%val481677%_ _%path481668%_))
                (if (string? _%val481677%_)
                    _%val481677%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/compiler/driver
                         '(string? val)
                         _%val481677%_))
                      '#!void))))
             (_%write-file481690%_
              (let ((_%val481687%_ _%write-file481673%_)) _%val481687%_)))
        (gxc#__replace-output-file _%path481680%_ _%write-file481690%_))
      (gxc#collect-compile-output! _%path481665%_)))
  (define gxc#copy-scheme-file
    (lambda (_%from481661%_ _%to481662%_)
      (copy-file _%from481661%_ _%to481662%_)))
  (define gxc#ModuleDependencies::t
    (let ((__tmp482020 (list))
          (__tmp482019
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#ModuleDependencies::t
       'ModuleDependencies
       __tmp482020
       '(id imports files)
       __tmp482019
       '#f)))
  (define gxc#ModuleDependencies?
    (let () (##fast-call __make-class-predicate gxc#ModuleDependencies::t)))
  (define gxc#make-ModuleDependencies
    (lambda _%$args481658%_
      (##apply make-instance gxc#ModuleDependencies::t _%$args481658%_)))
  (define gxc#ModuleDependencies-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#ModuleDependencies::t 'id)))
  (define gxc#ModuleDependencies-imports
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#ModuleDependencies::t
       'imports)))
  (define gxc#ModuleDependencies-files
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#ModuleDependencies::t
       'files)))
  (define gxc#ModuleDependencies-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#ModuleDependencies::t 'id)))
  (define gxc#ModuleDependencies-imports-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#ModuleDependencies::t
       'imports)))
  (define gxc#ModuleDependencies-files-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#ModuleDependencies::t
       'files)))
  (define gxc#&ModuleDependencies-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#ModuleDependencies::t
       'id)))
  (define gxc#&ModuleDependencies-imports
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#ModuleDependencies::t
       'imports)))
  (define gxc#&ModuleDependencies-files
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#ModuleDependencies::t
       'files)))
  (define gxc#&ModuleDependencies-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#ModuleDependencies::t
       'id)))
  (define gxc#&ModuleDependencies-imports-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#ModuleDependencies::t
       'imports)))
  (define gxc#&ModuleDependencies-files-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#ModuleDependencies::t
       'files)))
  (define gxc#__module-file-id
    (lambda (_%id481629%_)
      (let* ((_%id481638%_ _%id481629%_)
             (_%name481650%_ (##symbol->string _%id481638%_))
             (_%$e481652%_
              (let () (##fast-call string-index__0 _%name481650%_ '#\~))))
        (if _%$e481652%_
            (let* ((_%ix481655%_ _%$e481652%_)
                   (__tmp482021 (substring _%name481650%_ '0 _%ix481655%_)))
              (##fast-call make-symbol__0 __tmp482021))
            _%id481638%_))))
  (define gxc#module-file-id
    (lambda (_%id481605%_)
      (let ((_%id481617%_
             (let ((_%val481614%_ _%id481605%_))
               (if (symbol? _%val481614%_)
                   _%val481614%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/driver.ss\"@100.23-100.25"
                        '(symbol? val)
                        _%val481614%_))
                     '#!void)))))
        (gxc#__module-file-id _%id481617%_))))
  (define gxc#dependency-source-contents
    (let () (declare (not safe)) (make-hash-table-eq 'weak-keys: '#t)))
  (define gxc#for-each-module-dependency
    (lambda (_%ctx481461%_ _%proc481462%_)
      (let ((_%id481478%_
             (let* ((_%id481464%_
                     (##structure-ref
                      _%ctx481461%_
                      '1
                      gx#expander-context::t
                      '#f))
                    (_%id481471%_
                     (let ((_%val481468%_ _%id481464%_))
                       (if (symbol? _%val481468%_)
                           _%val481468%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (__raise-contract-violation
                                'gerbil/compiler/driver
                                '(symbol? val)
                                _%val481468%_))
                             '#!void)))))
               (gxc#__module-file-id _%id481471%_)))
            (_%seen481480%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (letrec ((_%visit-module481482%_
                  (lambda (_%mod481521%_)
                    (if (let* ((_%h481529%_ _%seen481480%_)
                               (_%key481532%_ _%mod481521%_)
                               (_%key481553%_
                                (let ((_%owner481545%_ _%h481529%_)
                                      (_%candidate481547%_ _%key481532%_))
                                  _%candidate481547%_)))
                          (##fast-call __hash-get _%h481529%_ _%key481553%_))
                        '#!void
                        (begin
                          (let* ((_%h481560%_ _%seen481480%_)
                                 (_%key481563%_ _%mod481521%_)
                                 (_%value481566%_ '#t)
                                 (_%key481588%_
                                  (let ((_%owner481580%_ _%h481560%_)
                                        (_%candidate481582%_ _%key481563%_))
                                    _%candidate481582%_))
                                 (_%value481598%_
                                  (let ((_%owner481590%_ _%h481560%_)
                                        (_%candidate481592%_ _%value481566%_))
                                    _%candidate481592%_)))
                            (##fast-call
                             __hash-put!
                             _%h481560%_
                             _%key481588%_
                             _%value481598%_))
                          (let ((_%$%prelude481599481601%_
                                 (let ()
                                   (##fast-call
                                    gx#core-context-prelude__%
                                    _%mod481521%_))))
                            (if _%$%prelude481599481601%_
                                (let ((_%prelude481603%_
                                       _%$%prelude481599481601%_))
                                  (declare (not safe))
                                  (_%visit481483%_ _%prelude481603%_))
                                '#f))
                          (for-each
                           _%visit481483%_
                           (##structure-ref
                            _%mod481521%_
                            '8
                            gx#module-context::t
                            '#f))
                          (for-each
                           _%visit-module481482%_
                           (##structure-ref
                            _%mod481521%_
                            '12
                            gx#module-context::t
                            '#f))))))
                 (_%visit481483%_
                  (lambda (_%in481485%_)
                    (if (or (##structure-instance-of?
                             _%in481485%_
                             'gx#module-context::t)
                            (##structure-instance-of?
                             _%in481485%_
                             'gx#prelude-context::t))
                        (let ((_%$%dependency481490481492%_
                               (##structure-ref
                                _%in481485%_
                                '1
                                gx#expander-context::t
                                '#f)))
                          (if _%$%dependency481490481492%_
                              (let* ((_%dependency481494%_
                                      _%$%dependency481490481492%_)
                                     (_%owner481514%_
                                      (let* ((_%id481496%_
                                              _%dependency481494%_)
                                             (_%id481503%_
                                              (let ((_%val481500%_
                                                     _%id481496%_))
                                                (if (symbol? _%val481500%_)
                                                    _%val481500%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (__raise-contract-violation
                                                         'gerbil/compiler/driver
                                                         '(symbol? val)
                                                         _%val481500%_))
                                                      '#!void)))))
                                        (gxc#__module-file-id _%id481503%_))))
                                (if (eq? _%owner481514%_ _%id481478%_)
                                    (if (##structure-instance-of?
                                         _%in481485%_
                                         'gx#module-context::t)
                                        (let ()
                                          (declare (not safe))
                                          (_%visit-module481482%_
                                           _%in481485%_))
                                        '#!void)
                                    (_%proc481462%_
                                     _%owner481514%_
                                     _%in481485%_)))
                              '#f))
                        (if (##structure-direct-instance-of?
                             _%in481485%_
                             'gx#module-import::t)
                            (let ((__tmp482022
                                   (##unchecked-structure-ref
                                    _%in481485%_
                                    '1
                                    '#f
                                    '#f)))
                              (declare (not safe))
                              (_%visit481483%_ __tmp482022))
                            (if (##structure-direct-instance-of?
                                 _%in481485%_
                                 'gx#module-export::t)
                                (let ((__tmp482023
                                       (##unchecked-structure-ref
                                        _%in481485%_
                                        '1
                                        '#f
                                        '#f)))
                                  (declare (not safe))
                                  (_%visit481483%_ __tmp482023))
                                (if (##structure-direct-instance-of?
                                     _%in481485%_
                                     'gx#import-set::t)
                                    (let ((__tmp482024
                                           (##unchecked-structure-ref
                                            _%in481485%_
                                            '1
                                            '#f
                                            '#f)))
                                      (declare (not safe))
                                      (_%visit481483%_ __tmp482024))
                                    (let ()
                                      (declare (not safe))
                                      (gxc#raise-compile-error
                                       '"unexpected module import"
                                       _%in481485%_)))))))))
          (let ()
            (declare (not safe))
            (_%visit-module481482%_ _%ctx481461%_))))))
  (define gxc#__module-source-file?
    (lambda (_%path481435%_)
      (let* ((_%path481444%_ _%path481435%_)
             (_%ext481456%_ (path-extension _%path481444%_))
             (_%$e481458%_ (equal? _%ext481456%_ '".ss")))
        (if _%$e481458%_ _%$e481458%_ (equal? _%ext481456%_ '".sld")))))
  (define gxc#module-source-file?
    (lambda (_%path481411%_)
      (let ((_%path481423%_
             (let ((_%val481420%_ _%path481411%_))
               (if (string? _%val481420%_)
                   _%val481420%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/driver.ss\"@137.28-137.32"
                        '(string? val)
                        _%val481420%_))
                     '#!void)))))
        (gxc#__module-source-file? _%path481423%_))))
  (define gxc#__module-source-changed?
    (lambda (_%ctx481295%_ _%file481296%_)
      (let* ((_%file481305%_ _%file481296%_)
             (_%text481321%_
              (if (##file-exists? _%file481305%_)
                  (let ((__tmp482025
                         (lambda (_%$%g481316481318%_)
                           (read-line _%$%g481316481318%_ '#f))))
                    (##fast-call
                     gx#call-with-input-source-file
                     _%file481305%_
                     __tmp482025))
                  '#f)))
        (if _%text481321%_
            (if (and (##structure-instance-of?
                      _%ctx481295%_
                      'gx#module-context::t)
                     (gxc#input-files-changed? _%ctx481295%_))
                '#t
                (let ((_%$e481358%_
                       (let* ((_%h481332%_ gxc#dependency-source-contents)
                              (_%key481335%_ _%ctx481295%_)
                              (_%key481356%_
                               (let ((_%owner481348%_ _%h481332%_)
                                     (_%candidate481350%_ _%key481335%_))
                                 _%candidate481350%_)))
                         (##fast-call __hash-get _%h481332%_ _%key481356%_))))
                  (if _%$e481358%_
                      (let ((_%old481361%_ _%$e481358%_))
                        (not (equal? _%old481361%_ _%text481321%_)))
                      (let ()
                        (let* ((_%h481371%_ gxc#dependency-source-contents)
                               (_%key481374%_ _%ctx481295%_)
                               (_%value481377%_ _%text481321%_)
                               (_%key481399%_
                                (let ((_%owner481391%_ _%h481371%_)
                                      (_%candidate481393%_ _%key481374%_))
                                  _%candidate481393%_))
                               (_%value481409%_
                                (let ((_%owner481401%_ _%h481371%_)
                                      (_%candidate481403%_ _%value481377%_))
                                  _%candidate481403%_)))
                          (##fast-call
                           __hash-put!
                           _%h481371%_
                           _%key481399%_
                           _%value481409%_))
                        '#f))))
            '#t))))
  (define gxc#module-source-changed?
    (lambda (_%ctx481270%_ _%file481271%_)
      (let ((_%file481283%_
             (let ((_%val481280%_ _%file481271%_))
               (if (string? _%val481280%_)
                   _%val481280%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/driver.ss\"@144.35-144.39"
                        '(string? val)
                        _%val481280%_))
                     '#!void)))))
        (gxc#__module-source-changed? _%ctx481270%_ _%file481283%_))))
  (define gxc#input-files-changed?
    (lambda (_%ctx481265%_)
      (let ((__tmp482027
             (lambda (_%input481268%_)
               (not (equal? (cdr _%input481268%_)
                            (let ((__tmp482028 (car _%input481268%_)))
                              (##fast-call gx#input-file-time __tmp482028))))))
            (__tmp482026
             (let () (##fast-call gx#module-input-files _%ctx481265%_))))
        (##fast-call ormap__0 __tmp482027 __tmp482026))))
  (define gxc#__module-stale-source
    (lambda (_%ctx481011%_
             _%path481012%_
             _%checked481013%_
             _%import-source481014%_)
      (let ((_%val481249%_
             (let ((_%path481023%_ _%path481012%_))
               (letrec ((_%visit481035%_
                         (lambda (_%ctx481037%_)
                           (if (let* ((_%h481047%_ _%checked481013%_)
                                      (_%key481050%_ _%ctx481037%_))
                                 (if (##structure-instance-of?
                                      _%h481047%_
                                      'Table::template::t)
                                     (let ((_%key481071%_
                                            (let ((_%owner481063%_ _%h481047%_)
                                                  (_%candidate481065%_
                                                   _%key481050%_))
                                              ((let* ((_%obj481068%_
                                                       _%owner481063%_)
                                                      (__method482003
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj481068%_
                                                          '|[:0:]#Table::check-argument-0|))))
                                                 (if __method482003
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method482003
                                                        _%obj481068%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj481068%_
                                                                '|[:0:]#Table::check-argument-0|))
                                                       '#!void)))
                                               _%candidate481065%_))))
                                       (##fast-call
                                        __hash-key?
                                        _%h481047%_
                                        _%key481071%_))
                                     (begin
                                       (let ()
                                         (declare (not safe))
                                         (__raise-contract-violation
                                          'gerbil/compiler/driver
                                          '(Table::template? h)
                                          _%h481047%_))
                                       '#!void)))
                               (let* ((_%h481080%_ _%checked481013%_)
                                      (_%key481083%_ _%ctx481037%_))
                                 (if (##structure-instance-of?
                                      _%h481080%_
                                      'Table::template::t)
                                     (let ((_%key481104%_
                                            (let ((_%owner481096%_ _%h481080%_)
                                                  (_%candidate481098%_
                                                   _%key481083%_))
                                              ((let* ((_%obj481101%_
                                                       _%owner481096%_)
                                                      (__method482008
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj481101%_
                                                          '|[:0:]#Table::check-argument-0|))))
                                                 (if __method482008
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method482008
                                                        _%obj481101%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj481101%_
                                                                '|[:0:]#Table::check-argument-0|))
                                                       '#!void)))
                                               _%candidate481098%_))))
                                       (##fast-call
                                        __hash-ref__case0
                                        _%h481080%_
                                        _%key481104%_))
                                     (begin
                                       (let ()
                                         (declare (not safe))
                                         (__raise-contract-violation
                                          'gerbil/compiler/driver
                                          '(Table::template? h)
                                          _%h481080%_))
                                       '#!void)))
                               (let ((_%file481106%_
                                      (if (##structure-instance-of?
                                           _%ctx481037%_
                                           'gx#prelude-context::t)
                                          (##unchecked-structure-ref
                                           _%ctx481037%_
                                           '6
                                           '#f
                                           '#f)
                                          (let ()
                                            (##fast-call
                                             gx#module-source-path
                                             _%ctx481037%_)))))
                                 (let* ((_%h481114%_ _%checked481013%_)
                                        (_%key481117%_ _%ctx481037%_)
                                        (_%value481120%_ '#f))
                                   (if (##structure-instance-of?
                                        _%h481114%_
                                        'Table::template::t)
                                       (let* ((_%key481142%_
                                               (let ((_%owner481134%_
                                                      _%h481114%_)
                                                     (_%candidate481136%_
                                                      _%key481117%_))
                                                 ((let* ((_%obj481139%_
                                                          _%owner481134%_)
                                                         (__method482004
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%obj481139%_
                                                             '|[:0:]#Table::check-argument-0|))))
                                                    (if __method482004
                                                        (let ()
                                                          (declare (not safe))
                                                          (__method482004
                                                           _%obj481139%_))
                                                        (begin
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%obj481139%_
                           '|[:0:]#Table::check-argument-0|))
                  '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%candidate481136%_)))
                                              (_%value481152%_
                                               (let ((_%owner481144%_
                                                      _%h481114%_)
                                                     (_%candidate481146%_
                                                      _%value481120%_))
                                                 ((let* ((_%obj481149%_
                                                          _%owner481144%_)
                                                         (__method482005
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%obj481149%_
                                                             '|[:0:]#Table::check-argument-1|))))
                                                    (if __method482005
                                                        (let ()
                                                          (declare (not safe))
                                                          (__method482005
                                                           _%obj481149%_))
                                                        (begin
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%obj481149%_
                           '|[:0:]#Table::check-argument-1|))
                  '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%candidate481146%_))))
                                         (##fast-call
                                          __hash-put!
                                          _%h481114%_
                                          _%key481142%_
                                          _%value481152%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (__raise-contract-violation
                                            'gerbil/compiler/driver
                                            '(Table::template? h)
                                            _%h481114%_))
                                         '#!void)))
                                 (if (string? _%file481106%_)
                                     (if (or (equal? _%file481106%_
                                                     _%path481023%_)
                                             (let* ((_%path481157%_
                                                     _%file481106%_)
                                                    (_%path481164%_
                                                     (let ((_%val481161%_
                                                            _%path481157%_))
                                                       _%val481161%_)))
                                               (gxc#__module-source-file?
                                                _%path481164%_)))
                                         (let ((_%changed481201%_
                                                (if (let* ((_%ctx481171%_
                                                            _%ctx481037%_)
                                                           (_%file481174%_
                                                            _%file481106%_)
                                                           (_%file481181%_
                                                            (let ((_%val481178%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%file481174%_))
                      _%val481178%_)))
              (gxc#__module-source-changed? _%ctx481171%_ _%file481181%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%file481106%_
                                                    (if (##structure-instance-of?
                                                         _%ctx481037%_
                                                         'gx#prelude-context::t)
                                                        (let ((__tmp482029
                                                               (_%import-source481014%_
                                                                _%file481106%_
                                                                '#f)))
                                                          (declare (not safe))
                                                          (_%visit481035%_
                                                           __tmp482029))
                                                        (##call-with-current-continuation
                                                         (lambda (_%return481191%_)
                                                           (gxc#for-each-module-dependency
                                                            _%ctx481037%_
                                                            (lambda (_%_481193%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%dep481194%_)
                      (let ((_%$%source481195481197%_
                             (let ()
                               (declare (not safe))
                               (_%visit481035%_ _%dep481194%_))))
                        (if _%$%source481195481197%_
                            (let ((_%source481199%_ _%$%source481195481197%_))
                              (_%return481191%_ _%source481199%_))
                            '#f))))
                   '#f))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let* ((_%h481209%_
                                                   _%checked481013%_)
                                                  (_%key481212%_ _%ctx481037%_)
                                                  (_%value481215%_
                                                   _%changed481201%_))
                                             (if (##structure-instance-of?
                                                  _%h481209%_
                                                  'Table::template::t)
                                                 (let* ((_%key481237%_
                                                         (let ((_%owner481229%_
                                                                _%h481209%_)
                                                               (_%candidate481231%_
                                                                _%key481212%_))
                                                           ((let* ((_%obj481234%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%owner481229%_)
                           (__method482006
                            (let ()
                              (##fast-call
                               method-ref
                               _%obj481234%_
                               '|[:0:]#Table::check-argument-0|))))
                      (if __method482006
                          (let ()
                            (declare (not safe))
                            (__method482006 _%obj481234%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (error '"Missing method"
                                     _%obj481234%_
                                     '|[:0:]#Table::check-argument-0|))
                            '#!void)))
                    _%candidate481231%_)))
                (_%value481247%_
                 (let ((_%owner481239%_ _%h481209%_)
                       (_%candidate481241%_ _%value481215%_))
                   ((let* ((_%obj481244%_ _%owner481239%_)
                           (__method482007
                            (let ()
                              (##fast-call
                               method-ref
                               _%obj481244%_
                               '|[:0:]#Table::check-argument-1|))))
                      (if __method482007
                          (let ()
                            (declare (not safe))
                            (__method482007 _%obj481244%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (error '"Missing method"
                                     _%obj481244%_
                                     '|[:0:]#Table::check-argument-1|))
                            '#!void)))
                    _%candidate481241%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    __hash-put!
                                                    _%h481209%_
                                                    _%key481237%_
                                                    _%value481247%_))
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (__raise-contract-violation
                                                      'gerbil/compiler/driver
                                                      '(Table::template? h)
                                                      _%h481209%_))
                                                   '#!void)))
                                           _%changed481201%_)
                                         '#f)
                                     '#f))))))
                 (let ()
                   (declare (not safe))
                   (_%visit481035%_ _%ctx481011%_))))))
        (if (or (not _%val481249%_) (string? _%val481249%_))
            _%val481249%_
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/compiler/driver
                 '((lambda (val) (or (not val) (string? val))) val)
                 _%val481249%_))
              '#!void)))))
  (define gxc#module-stale-source
    (lambda (_%ctx480976%_
             _%path480977%_
             _%checked480978%_
             _%import-source480979%_)
      (let ((_%path480991%_
             (let ((_%val480988%_ _%path480977%_))
               (if (string? _%val480988%_)
                   _%val480988%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/driver.ss\"@160.32-160.36"
                        '(string? val)
                        _%val480988%_))
                     '#!void)))))
        (gxc#__module-stale-source
         _%ctx480976%_
         _%path480991%_
         _%checked480978%_
         _%import-source480979%_))))
  (define gxc#__module-build-dependencies__%
    (lambda (_%path480735%_ _%checked480736%_)
      (let* ((_%path480745%_ _%path480735%_)
             (_%checked480750%_ _%checked480736%_))
        (if (or (let* ((_%path480760%_ _%path480745%_)
                       (_%path480767%_
                        (let ((_%val480764%_ _%path480760%_)) _%val480764%_)))
                  (gxc#__module-source-file? _%path480767%_))
                (equal? (path-extension _%path480745%_) '".ssi"))
            (let ((_%import480777%_
                   (let ()
                     (declare (not safe))
                     (gx#current-expander-module-import)))
                  (_%imports480778%_
                   (let () (declare (not safe)) (make-hash-table-eq)))
                  (_%files480779%_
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
                      absent-value))))
              (letrec ((_%stale?480781%_
                        (lambda (_%ctx480938%_)
                          (let* ((_%ctx480940%_ _%ctx480938%_)
                                 (_%path480943%_ _%path480745%_)
                                 (_%checked480946%_ _%checked480750%_)
                                 (_%import-source480949%_ _%import480777%_)
                                 (_%path480956%_
                                  (let ((_%val480953%_ _%path480943%_))
                                    _%val480953%_)))
                            (gxc#__module-stale-source
                             _%ctx480940%_
                             _%path480956%_
                             _%checked480946%_
                             _%import-source480949%_))))
                       (_%fresh-import480782%_
                        (lambda (_%source480928%_ _%reload?480929%_)
                          (let ((_%ctx480931%_
                                 (_%import480777%_
                                  _%source480928%_
                                  _%reload?480929%_)))
                            (if (and (string? _%source480928%_)
                                     (if _%reload?480929%_
                                         '#f
                                         (let ()
                                           (declare (not safe))
                                           (_%stale?480781%_ _%ctx480931%_))))
                                (begin
                                  (let ((_%$%prelude480932480934%_
                                         (let ()
                                           (##fast-call
                                            gx#core-context-prelude__%
                                            _%ctx480931%_))))
                                    (if _%$%prelude480932480934%_
                                        (let ((_%prelude480936%_
                                               _%$%prelude480932480934%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (_%stale?480781%_
                                                 _%prelude480936%_))
                                              (let ((__tmp482030
                                                     (##unchecked-structure-ref
                                                      _%prelude480936%_
                                                      '6
                                                      '#f
                                                      '#f)))
                                                (declare (not safe))
                                                (_%fresh-import480782%_
                                                 __tmp482030
                                                 '#f))
                                              '#!void))
                                        '#f))
                                  (_%import480777%_ _%source480928%_ '#t))
                                _%ctx480931%_)))))
                (let ((_%id480888%_
                       (let ((__tmp482031
                              (lambda ()
                                (let ((_%ctx480785%_
                                       (let ()
                                         (##fast-call
                                          gx#import-module__0
                                          _%path480745%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%stale?480781%_ _%ctx480785%_))
                                  (gxc#for-each-module-dependency
                                   _%ctx480785%_
                                   (lambda (_%owner480787%_ _%_480788%_)
                                     (let* ((_%h480800%_ _%imports480778%_)
                                            (_%key480803%_ _%owner480787%_)
                                            (_%value480806%_ '#t)
                                            (_%key480828%_
                                             (let ((_%owner480820%_
                                                    _%h480800%_)
                                                   (_%candidate480822%_
                                                    _%key480803%_))
                                               _%candidate480822%_))
                                            (_%value480838%_
                                             (let ((_%owner480830%_
                                                    _%h480800%_)
                                                   (_%candidate480832%_
                                                    _%value480806%_))
                                               _%candidate480832%_)))
                                       (##fast-call
                                        __hash-put!
                                        _%h480800%_
                                        _%key480828%_
                                        _%value480838%_))))
                                  (for-each
                                   (lambda (_%input480840%_)
                                     (let* ((_%h480848%_ _%files480779%_)
                                            (_%key480851%_
                                             (car _%input480840%_))
                                            (_%value480854%_ '#t)
                                            (_%key480876%_
                                             (let ((_%owner480868%_
                                                    _%h480848%_)
                                                   (_%candidate480870%_
                                                    _%key480851%_))
                                               _%candidate480870%_))
                                            (_%value480886%_
                                             (let ((_%owner480878%_
                                                    _%h480848%_)
                                                   (_%candidate480880%_
                                                    _%value480854%_))
                                               _%candidate480880%_)))
                                       (##fast-call
                                        __hash-put!
                                        _%h480848%_
                                        _%key480876%_
                                        _%value480886%_)))
                                   (let ()
                                     (##fast-call
                                      gx#module-input-files
                                      _%ctx480785%_)))
                                  (##structure-ref
                                   _%ctx480785%_
                                   '1
                                   gx#expander-context::t
                                   '#f)))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp482031
                          gx#current-expander-module-import
                          _%fresh-import480782%_))))
                  (##structure
                   gxc#ModuleDependencies::t
                   _%id480888%_
                   (list-sort
                    (lambda (_%a480890%_ _%b480891%_)
                      (##string<?
                       (symbol->string _%a480890%_)
                       (symbol->string _%b480891%_)))
                    (let ((_%h480899%_ _%imports480778%_))
                      (##fast-call __hash-keys _%h480899%_)))
                   (list-sort
                    string<?
                    (let ((_%h480916%_ _%files480779%_))
                      (##fast-call __hash-keys _%h480916%_)))))))
            (##structure
             gxc#ModuleDependencies::t
             (let () (##fast-call make-symbol__0 _%path480745%_))
             '()
             '())))))
  (define gxc#__module-build-dependencies__0
    (lambda (_%path480969%_)
      (let ((_%checked480971%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#__module-build-dependencies__%
         _%path480969%_
         _%checked480971%_))))
  (define gxc#__module-build-dependencies
    (lambda (_g482032_ #!optional (_g482033_ '#!missing-argument))
      (cond ((##eq? _g482033_ '#!missing-argument)
             (gxc#__module-build-dependencies__0 _g482032_))
            (else (gxc#__module-build-dependencies__% _g482032_ _g482033_)))))
  (define gxc#module-build-dependencies__%
    (lambda (_%path480696%_ _%checked480697%_)
      (let* ((_%path480709%_
              (let ((_%val480706%_ _%path480696%_))
                (if (string? _%val480706%_)
                    _%val480706%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/driver.ss\"@182.34-182.38"
                         '(string? val)
                         _%val480706%_))
                      '#!void))))
             (_%checked480714%_
              (let ((_g482009_ _%checked480697%_))
                (if (##structure-direct-instance-of? _g482009_ 'HashTable::t)
                    _g482009_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g482009_))))))
        (gxc#__module-build-dependencies__%
         _%path480709%_
         _%checked480714%_))))
  (define gxc#module-build-dependencies__0
    (lambda (_%path480727%_)
      (let ((_%checked480729%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#module-build-dependencies__% _%path480727%_ _%checked480729%_))))
  (define gxc#module-build-dependencies
    (lambda (_g482034_ #!optional (_g482035_ '#!missing-argument))
      (cond ((##eq? _g482035_ '#!missing-argument)
             (gxc#module-build-dependencies__0 _g482034_))
            (else (gxc#module-build-dependencies__% _g482034_ _g482035_)))))
  (define gxc#__module-dependencies->datum
    (lambda (_%dependencies480664%_)
      (let ((_%dependencies480673%_ _%dependencies480664%_))
        (cons 'module-dependencies
              (cons '2
                    (cons (##unchecked-structure-ref
                           _%dependencies480673%_
                           '1
                           '#f
                           '#f)
                          (cons (##unchecked-structure-ref
                                 _%dependencies480673%_
                                 '2
                                 '#f
                                 '#f)
                                (cons (##unchecked-structure-ref
                                       _%dependencies480673%_
                                       '3
                                       '#f
                                       '#f)
                                      '()))))))))
  (define gxc#module-dependencies->datum
    (lambda (_%dependencies480635%_)
      (let ((_%dependencies480647%_
             (let ((_%val480644%_ _%dependencies480635%_))
               (if (##structure-direct-instance-of?
                    _%val480644%_
                    'gxc#ModuleDependencies::t)
                   _%val480644%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/driver.ss\"@208.35-208.47"
                        '(ModuleDependencies? val)
                        _%val480644%_))
                     '#!void)))))
        (gxc#__module-dependencies->datum _%dependencies480647%_))))
  (define gxc#datum->module-dependencies
    (lambda (_%datum480569%_)
      (let* ((_%$%datum480570480586%_ _%datum480569%_)
             (_%$%else480572480594%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid module dependencies" _%datum480569%_))))
             (_%$%K480574480601%_
              (lambda (_%files480597%_ _%imports480598%_ _%id480599%_)
                (if (and (let ()
                           (##fast-call andmap__0 symbol? _%imports480598%_))
                         (let ()
                           (##fast-call andmap__0 string? _%files480597%_)))
                    '#!void
                    (let ()
                      (declare (not safe))
                      (error '"invalid module dependencies" _%datum480569%_)))
                (##structure
                 gxc#ModuleDependencies::t
                 _%id480599%_
                 _%imports480598%_
                 _%files480597%_))))
        (if (pair? _%$%datum480570480586%_)
            (let ((_%$%hd480575480604%_ (##car _%$%datum480570480586%_))
                  (_%$%tl480576480606%_ (##cdr _%$%datum480570480586%_)))
              (if (##eq? _%$%hd480575480604%_ 'module-dependencies)
                  (if (pair? _%$%tl480576480606%_)
                      (let ((_%$%hd480577480609%_ (##car _%$%tl480576480606%_))
                            (_%$%tl480578480611%_
                             (##cdr _%$%tl480576480606%_)))
                        (if (##eq? _%$%hd480577480609%_ '2)
                            (if (pair? _%$%tl480578480611%_)
                                (let ((_%$%hd480579480614%_
                                       (##car _%$%tl480578480611%_))
                                      (_%$%tl480580480616%_
                                       (##cdr _%$%tl480578480611%_)))
                                  (if (symbol? _%$%hd480579480614%_)
                                      (let ((_%id480619%_
                                             _%$%hd480579480614%_))
                                        (if (pair? _%$%tl480580480616%_)
                                            (let ((_%$%hd480581480621%_
                                                   (##car _%$%tl480580480616%_))
                                                  (_%$%tl480582480623%_
                                                   (##cdr _%$%tl480580480616%_)))
                                              (if (list? _%$%hd480581480621%_)
                                                  (let ((_%imports480626%_
                                                         _%$%hd480581480621%_))
                                                    (if (pair? _%$%tl480582480623%_)
                                                        (let ((_%$%hd480583480628%_
                                                               (##car _%$%tl480582480623%_))
                                                              (_%$%tl480584480630%_
                                                               (##cdr _%$%tl480582480623%_)))
                                                          (if (list? _%$%hd480583480628%_)
                                                              (let ((_%files480633%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%hd480583480628%_))
                        (if (null? _%$%tl480584480630%_)
                            (let ()
                              (declare (not safe))
                              (_%$%K480574480601%_
                               _%files480633%_
                               _%imports480626%_
                               _%id480619%_))
                            (let ()
                              (declare (not safe))
                              (_%$%else480572480594%_))))
                      (let () (declare (not safe)) (_%$%else480572480594%_))))
                (let () (declare (not safe)) (_%$%else480572480594%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else480572480594%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else480572480594%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else480572480594%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else480572480594%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else480572480594%_))))
                      (let () (declare (not safe)) (_%$%else480572480594%_)))
                  (let () (declare (not safe)) (_%$%else480572480594%_))))
            (let () (declare (not safe)) (_%$%else480572480594%_))))))
  (define gxc#__compile-dependency-graph__%
    (lambda (_%paths480479%_ _%opts480480%_)
      (let ((_%paths480489%_ _%paths480479%_))
        (cons 'dependency-graph
              (cons '1
                    (cons (let ((__tmp482037
                                 (lambda ()
                                   (let ((__tmp482039
                                          (lambda ()
                                            (let ((__tmp482040
                                                   (lambda ()
                                                     (let ((_%checked480504%_
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (make-hash-table-eq))))
                                                       (map (lambda (_%path480506%_)
                                                              (let* ((_%dependencies480536%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (let* ((_%path480516%_ _%path480506%_)
                                     (_%checked480519%_ _%checked480504%_)
                                     (_%path480526%_
                                      (let ((_%val480523%_ _%path480516%_))
                                        (if (string? _%val480523%_)
                                            _%val480523%_
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (__raise-contract-violation
                                                 'gerbil/compiler/driver
                                                 '(string? val)
                                                 _%val480523%_))
                                              '#!void))))
                                     (_%checked480532%_ _%checked480519%_))
                                (gxc#__module-build-dependencies__%
                                 _%path480526%_
                                 _%checked480532%_)))
                             (_%dependencies480543%_
                              (let ((_%val480540%_ _%dependencies480536%_))
                                _%val480540%_)))
                        (gxc#__module-dependencies->datum
                         _%dependencies480543%_)))
                    _%paths480489%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp482040
                                               gx#current-expander-compiling?
                                               '#t))))
                                         (__tmp482038
                                          (gxc#option-portable-fixnums?
                                           _%opts480480%_)))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp482039
                                      gx#current-portable-fixnums?
                                      __tmp482038))))
                                (__tmp482036
                                 (gxc#option-compilation-target
                                  _%opts480480%_)))
                            (##fast-call
                             call-with-parameters__1
                             __tmp482037
                             gx#current-compilation-target
                             __tmp482036))
                          '()))))))
  (define gxc#__compile-dependency-graph__0
    (lambda (_%paths480562%_)
      (let ((_%opts480564%_ '()))
        (gxc#__compile-dependency-graph__% _%paths480562%_ _%opts480564%_))))
  (define gxc#__compile-dependency-graph
    (lambda (_g482041_ #!optional (_g482042_ '#!missing-argument))
      (cond ((##eq? _g482042_ '#!missing-argument)
             (gxc#__compile-dependency-graph__0 _g482041_))
            (else (gxc#__compile-dependency-graph__% _g482041_ _g482042_)))))
  (define gxc#compile-dependency-graph__%
    (lambda (_%paths480436%_ _%opts480437%_)
      (let ((_%paths480451%_
             (let ((_%val480446%_ _%paths480436%_))
               (if (let () (##fast-call list-of?__1 true _%val480446%_))
                   _%val480446%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/driver.ss\"@228.33-228.38"
                        '((lambda (val) (and (true val) (list-of? true val)))
                          val)
                        _%val480446%_))
                     '#!void)))))
        (gxc#__compile-dependency-graph__% _%paths480451%_ _%opts480437%_))))
  (define gxc#compile-dependency-graph__0
    (lambda (_%paths480471%_)
      (let ((_%opts480473%_ '()))
        (gxc#compile-dependency-graph__% _%paths480471%_ _%opts480473%_))))
  (define gxc#compile-dependency-graph
    (lambda (_g482043_ #!optional (_g482044_ '#!missing-argument))
      (cond ((##eq? _g482044_ '#!missing-argument)
             (gxc#compile-dependency-graph__0 _g482043_))
            (else (gxc#compile-dependency-graph__% _g482043_ _g482044_)))))
  (define gxc#dependency-graph-modules
    (lambda (_%packet480389%_)
      (let* ((_%$%packet480390480402%_ _%packet480389%_)
             (_%$%else480392480410%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid dependency graph from worker"
                         _%packet480389%_))))
             (_%$%K480394480415%_
              (lambda (_%records480413%_)
                (map gxc#datum->module-dependencies _%records480413%_))))
        (if (pair? _%$%packet480390480402%_)
            (let ((_%$%hd480395480418%_ (##car _%$%packet480390480402%_))
                  (_%$%tl480396480420%_ (##cdr _%$%packet480390480402%_)))
              (if (##eq? _%$%hd480395480418%_ 'dependency-graph)
                  (if (pair? _%$%tl480396480420%_)
                      (let ((_%$%hd480397480423%_ (##car _%$%tl480396480420%_))
                            (_%$%tl480398480425%_
                             (##cdr _%$%tl480396480420%_)))
                        (if (##eq? _%$%hd480397480423%_ '1)
                            (if (pair? _%$%tl480398480425%_)
                                (let ((_%$%hd480399480428%_
                                       (##car _%$%tl480398480425%_))
                                      (_%$%tl480400480430%_
                                       (##cdr _%$%tl480398480425%_)))
                                  (if (list? _%$%hd480399480428%_)
                                      (let ((_%records480433%_
                                             _%$%hd480399480428%_))
                                        (if (null? _%$%tl480400480430%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K480394480415%_
                                               _%records480433%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else480392480410%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else480392480410%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else480392480410%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else480392480410%_))))
                      (let () (declare (not safe)) (_%$%else480392480410%_)))
                  (let () (declare (not safe)) (_%$%else480392480410%_))))
            (let () (declare (not safe)) (_%$%else480392480410%_))))))
  (define gxc#__compile-module-source__%
    (lambda (_%srcpath480338%_ _%opts480339%_)
      (let ((_%val480369%_
             (let ((_%srcpath480348%_ _%srcpath480338%_))
               (let ((_%outputs480360%_ '()) (_%jobs480361%_ '()))
                 (let ((__tmp482046
                        (lambda ()
                          (let ((__tmp482048
                                 (lambda ()
                                   (gxc#compile-module__%
                                    _%srcpath480348%_
                                    (cons 'invoke-gsc:
                                          (cons '#f
                                                (cons 'keep-scm:
                                                      (cons '#t
                                                            _%opts480339%_)))))))
                                (__tmp482047
                                 (lambda (_%job480365%_)
                                   (set! _%jobs480361%_
                                         (cons _%job480365%_
                                               _%jobs480361%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp482048
                             gxc#current-compile-native-job-collector
                             __tmp482047))))
                       (__tmp482045
                        (lambda (_%path480367%_)
                          (set! _%outputs480360%_
                                (cons _%path480367%_ _%outputs480360%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp482046
                    gxc#current-compile-output-collector
                    __tmp482045))
                 (cons 'source-build
                       (cons '1
                             (cons (reverse _%outputs480360%_)
                                   (cons (reverse _%jobs480361%_) '()))))))))
        (if (let () (##fast-call list-of?__1 true _%val480369%_))
            _%val480369%_
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/compiler/driver
                 '((lambda (val) (and (true val) (list-of? true val))) val)
                 _%val480369%_))
              '#!void)))))
  (define gxc#__compile-module-source__0
    (lambda (_%srcpath480382%_)
      (let ((_%opts480384%_ '()))
        (gxc#__compile-module-source__% _%srcpath480382%_ _%opts480384%_))))
  (define gxc#__compile-module-source
    (lambda (_g482049_ #!optional (_g482050_ '#!missing-argument))
      (cond ((##eq? _g482050_ '#!missing-argument)
             (gxc#__compile-module-source__0 _g482049_))
            (else (gxc#__compile-module-source__% _g482049_ _g482050_)))))
  (define gxc#compile-module-source__%
    (lambda (_%srcpath480297%_ _%opts480298%_)
      (let ((_%srcpath480310%_
             (let ((_%val480307%_ _%srcpath480297%_))
               (if (string? _%val480307%_)
                   _%val480307%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/driver.ss\"@246.30-246.37"
                        '(string? val)
                        _%val480307%_))
                     '#!void)))))
        (gxc#__compile-module-source__% _%srcpath480310%_ _%opts480298%_))))
  (define gxc#compile-module-source__0
    (lambda (_%srcpath480330%_)
      (let ((_%opts480332%_ '()))
        (gxc#compile-module-source__% _%srcpath480330%_ _%opts480332%_))))
  (define gxc#compile-module-source
    (lambda (_g482051_ #!optional (_g482052_ '#!missing-argument))
      (cond ((##eq? _g482052_ '#!missing-argument)
             (gxc#compile-module-source__0 _g482051_))
            (else (gxc#compile-module-source__% _g482051_ _g482052_)))))
  (define gxc#source-build-outputs
    (lambda (_%result480240%_)
      (let* ((_%$%result480241480255%_ _%result480240%_)
             (_%$%else480243480263%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid source build result" _%result480240%_))))
             (_%$%K480245480273%_
              (lambda (_%outputs480266%_)
                (let ((_%val480268%_ _%outputs480266%_))
                  (if (let () (##fast-call list-of?__1 true _%val480268%_))
                      _%val480268%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (__raise-contract-violation
                           '"\"gerbil/compiler/driver.ss\"@256.37-256.44"
                           '((lambda (val)
                               (and (true val) (list-of? true val)))
                             val)
                           _%val480268%_))
                        '#!void))))))
        (if (pair? _%$%result480241480255%_)
            (let ((_%$%hd480246480276%_ (##car _%$%result480241480255%_))
                  (_%$%tl480247480278%_ (##cdr _%$%result480241480255%_)))
              (if (##eq? _%$%hd480246480276%_ 'source-build)
                  (if (pair? _%$%tl480247480278%_)
                      (let ((_%$%hd480248480281%_ (##car _%$%tl480247480278%_))
                            (_%$%tl480249480283%_
                             (##cdr _%$%tl480247480278%_)))
                        (if (##eq? _%$%hd480248480281%_ '1)
                            (if (pair? _%$%tl480249480283%_)
                                (let ((_%$%hd480250480286%_
                                       (##car _%$%tl480249480283%_))
                                      (_%$%tl480251480288%_
                                       (##cdr _%$%tl480249480283%_)))
                                  (let ((_%outputs480291%_
                                         _%$%hd480250480286%_))
                                    (if (pair? _%$%tl480251480288%_)
                                        (let ((_%$%tl480253480293%_
                                               (##cdr _%$%tl480251480288%_)))
                                          (if (null? _%$%tl480253480293%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K480245480273%_
                                                 _%outputs480291%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else480243480263%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else480243480263%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else480243480263%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else480243480263%_))))
                      (let () (declare (not safe)) (_%$%else480243480263%_)))
                  (let () (declare (not safe)) (_%$%else480243480263%_))))
            (let () (declare (not safe)) (_%$%else480243480263%_))))))
  (define gxc#source-build-native-jobs
    (lambda (_%result480184%_)
      (let* ((_%$%result480185480199%_ _%result480184%_)
             (_%$%else480187480207%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid source build result" _%result480184%_))))
             (_%$%K480189480217%_
              (lambda (_%jobs480210%_)
                (let ((_%val480212%_ _%jobs480210%_))
                  (if (let () (##fast-call list-of?__1 true _%val480212%_))
                      _%val480212%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (__raise-contract-violation
                           '"\"gerbil/compiler/driver.ss\"@261.34-261.38"
                           '((lambda (val)
                               (and (true val) (list-of? true val)))
                             val)
                           _%val480212%_))
                        '#!void))))))
        (if (pair? _%$%result480185480199%_)
            (let ((_%$%hd480190480220%_ (##car _%$%result480185480199%_))
                  (_%$%tl480191480222%_ (##cdr _%$%result480185480199%_)))
              (if (##eq? _%$%hd480190480220%_ 'source-build)
                  (if (pair? _%$%tl480191480222%_)
                      (let ((_%$%hd480192480225%_ (##car _%$%tl480191480222%_))
                            (_%$%tl480193480227%_
                             (##cdr _%$%tl480191480222%_)))
                        (if (##eq? _%$%hd480192480225%_ '1)
                            (if (pair? _%$%tl480193480227%_)
                                (let ((_%$%tl480195480230%_
                                       (##cdr _%$%tl480193480227%_)))
                                  (if (pair? _%$%tl480195480230%_)
                                      (let ((_%$%hd480196480233%_
                                             (##car _%$%tl480195480230%_))
                                            (_%$%tl480197480235%_
                                             (##cdr _%$%tl480195480230%_)))
                                        (let ((_%jobs480238%_
                                               _%$%hd480196480233%_))
                                          (if (null? _%$%tl480197480235%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K480189480217%_
                                                 _%jobs480238%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else480187480207%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else480187480207%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else480187480207%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else480187480207%_))))
                      (let () (declare (not safe)) (_%$%else480187480207%_)))
                  (let () (declare (not safe)) (_%$%else480187480207%_))))
            (let () (declare (not safe)) (_%$%else480187480207%_))))))
  (define gxc#+gerbil-gsc+ '#f)
  (define gxc#gerbil-gsc
    (lambda ()
      (if gxc#+gerbil-gsc+
          '#!void
          (set! gxc#+gerbil-gsc+
                (##getenv '"GERBIL_GSC" gxc#default-gerbil-gsc)))
      gxc#+gerbil-gsc+))
  (define gxc#+gerbil-gcc+ '#f)
  (define gxc#gerbil-gcc
    (lambda ()
      (if gxc#+gerbil-gcc+
          '#!void
          (set! gxc#+gerbil-gcc+
                (let ((_%$e480180%_ (##getenv '"GERBIL_GCC" '#f)))
                  (if _%$e480180%_ _%$e480180%_ (gxc#gambit-c-compiler__0)))))
      gxc#+gerbil-gcc+))
  (define gxc#gambit-c-compiler__%
    (lambda (_%gsc480166%_)
      (let ((_%$e480168%_
             (gxc#gambuild-c-compiler
              (path-expand '"gambuild-C" (path-directory _%gsc480166%_)))))
        (if _%$e480168%_ _%$e480168%_ '"gcc"))))
  (define gxc#gambit-c-compiler__0
    (lambda ()
      (let ((_%gsc480175%_ (gxc#gerbil-gsc)))
        (gxc#gambit-c-compiler__% _%gsc480175%_))))
  (define gxc#gambit-c-compiler
    (lambda (#!optional (_g482053_ '#!missing-argument))
      (cond ((##eq? _g482053_ '#!missing-argument) (gxc#gambit-c-compiler__0))
            (else (gxc#gambit-c-compiler__% _g482053_)))))
  (define gxc#gambuild-c-compiler
    (lambda (_%script480144%_)
      (letrec* ((_%prefix480146%_ '"C_COMPILER=\""))
        (if (file-exists? _%script480144%_)
            (##call-with-input-file
             _%script480144%_
             (lambda (_%port480148%_)
               (let _%lp480155%_ ()
                 (let ((_%line480158%_ (read-line _%port480148%_)))
                   (if (eof-object? _%line480158%_)
                       '#f
                       (if (and (string-prefix?
                                 _%prefix480146%_
                                 _%line480158%_)
                                (string-suffix? '"\"" _%line480158%_))
                           (let ((_%cc480162%_
                                  (substring
                                   _%line480158%_
                                   (##string-length _%prefix480146%_)
                                   (let ((_g481862_
                                          (string-length _%line480158%_))
                                         (_g481863_ '1))
                                     (let ((_g481864_
                                            (##fx-? _g481862_ _g481863_)))
                                       (if _g481864_
                                           _g481864_
                                           (fx- _g481862_ _g481863_)))))))
                             (if (let ()
                                   (##fast-call __string-empty? _%cc480162%_))
                                 '#f
                                 (if (let ()
                                       (##fast-call
                                        string-index__0
                                        _%cc480162%_
                                        '#\space))
                                     '#f
                                     _%cc480162%_)))
                           (let () (declare (not safe)) (_%lp480155%_))))))))
            '#f))))
  (define gxc#+gerbil-ar+ '#f)
  (define gxc#gerbil-ar
    (lambda ()
      (if gxc#+gerbil-ar+
          '#!void
          (set! gxc#+gerbil-ar+ (##getenv '"GERBIL_AR" gxc#default-gerbil-ar)))
      gxc#+gerbil-ar+))
  (define gxc#gerbil-rpath
    (lambda (_%gerbil-libdir480141%_)
      (string-append '"-Wl,-rpath=" _%gerbil-libdir480141%_)))
  (define gxc#gerbil-configured-ld-options__%
    (lambda (_%command480094%_)
      (let _%loop480096%_ ((_%parts480098%_
                            (let ()
                              (##fast-call
                               string-split
                               _%command480094%_
                               '#\'))))
        (let* ((_%$%parts480099480107%_ _%parts480098%_)
               (_%$%else480101480115%_ (lambda () '()))
               (_%$%K480103480121%_
                (lambda (_%rest480118%_ _%part480119%_)
                  (if (and (##fx> (string-length _%part480119%_) '8)
                           (##string=?
                            (substring _%part480119%_ '0 '8)
                            '"LDFLAGS="))
                      (filter gxc#not-string-empty?
                              (let ((__tmp482054
                                     (substring
                                      _%part480119%_
                                      '8
                                      (string-length _%part480119%_))))
                                (##fast-call
                                 __string-split
                                 __tmp482054
                                 '#\space)))
                      (let ()
                        (declare (not safe))
                        (_%loop480096%_ _%rest480118%_))))))
          (if (pair? _%$%parts480099480107%_)
              (let ((_%$%hd480104480124%_ (##car _%$%parts480099480107%_))
                    (_%$%tl480105480126%_ (##cdr _%$%parts480099480107%_)))
                (let* ((_%part480129%_ _%$%hd480104480124%_)
                       (_%rest480131%_ _%$%tl480105480126%_))
                  (declare (not safe))
                  (_%$%K480103480121%_ _%rest480131%_ _%part480129%_)))
              (let () (declare (not safe)) (_%$%else480101480115%_)))))))
  (define gxc#gerbil-configured-ld-options__0
    (lambda ()
      (let ((_%command480137%_ (configure-command-string)))
        (gxc#gerbil-configured-ld-options__% _%command480137%_))))
  (define gxc#gerbil-configured-ld-options
    (lambda (#!optional (_g482055_ '#!missing-argument))
      (cond ((##eq? _g482055_ '#!missing-argument)
             (gxc#gerbil-configured-ld-options__0))
            (else (gxc#gerbil-configured-ld-options__% _g482055_)))))
  (define gxc#compiler-obj-suffix '".o")
  (define gxc#include-source
    (lambda (_%path480091%_)
      (##string-append '"(include " (object->string _%path480091%_) '")")))
  (define gxc#gerbil-runtime-modules
    '("gerbil/runtime/gambit"
      "gerbil/runtime/util"
      "gerbil/runtime/table"
      "gerbil/runtime/control"
      "gerbil/runtime/system"
      "gerbil/runtime/c3"
      "gerbil/runtime/mop"
      "gerbil/runtime/mop-system-classes"
      "gerbil/runtime/error"
      "gerbil/runtime/interface"
      "gerbil/runtime/hash"
      "gerbil/runtime/thread"
      "gerbil/runtime/readtable"
      "gerbil/runtime/repl"
      "gerbil/runtime/loader"
      "gerbil/runtime/init"
      "gerbil/runtime"))
  (define gxc#delete-directory*
    (lambda (_%dir480089%_) (delete-file-or-directory _%dir480089%_ '#t)))
  (define gxc#compilation-targets '(C js))
  (define gxc#option-compilation-target
    (lambda (_%opts480082%_)
      (let ((_%target480087%_
             (let ((_%$e480084%_
                    (let () (##fast-call pgetq__0 'target: _%opts480082%_))))
               (if _%$e480084%_ _%$e480084%_ 'C))))
        (if (memq _%target480087%_ gxc#compilation-targets)
            _%target480087%_
            (let ()
              (declare (not safe))
              (gxc#raise-compile-error
               '"unsupported compilation target"
               _%target480087%_))))))
  (define gxc#option-portable-fixnums?
    (lambda (_%opts480077%_)
      (if (or (let () (##fast-call pgetq__0 'portable: _%opts480077%_))
              (let ()
                (##fast-call pgetq__0 'portable-fixnums: _%opts480077%_)))
          '#t
          '#f)))
  (define gxc#target-fixnum-bounds
    (lambda (_%target480071%_ _%opts480072%_)
      (if (and (eq? _%target480071%_ 'C)
               (not (or (let ()
                          (##fast-call pgetq__0 'portable: _%opts480072%_))
                        (let ()
                          (##fast-call
                           pgetq__0
                           'portable-fixnums:
                           _%opts480072%_)))))
          gxc#native-fixnum-bounds
          gxc#portable-fixnum-bounds)))
  (define gxc#compile-module__%
    (lambda (_%srcpath480012%_ _%opts480013%_)
      (if (string? _%srcpath480012%_)
          '#!void
          (let ()
            (declare (not safe))
            (gxc#raise-compile-error
             '"Invalid module source path"
             _%srcpath480012%_)))
      (let* ((_%outdir480015%_
              (let () (##fast-call pgetq__0 'output-dir: _%opts480013%_)))
             (_%invoke-gsc?480017%_
              (let () (##fast-call pgetq__0 'invoke-gsc: _%opts480013%_)))
             (_%target480019%_ (gxc#option-compilation-target _%opts480013%_))
             (_%gsc-options480024%_
              (append (cons '"-target"
                            (cons (symbol->string _%target480019%_) '()))
                      (let ((_%$e480021%_
                             (let ()
                               (##fast-call
                                pgetq__0
                                'gsc-options:
                                _%opts480013%_))))
                        (if _%$e480021%_ _%$e480021%_ '()))))
             (_%keep-scm?480026%_
              (let () (##fast-call pgetq__0 'keep-scm: _%opts480013%_)))
             (_%verbosity480028%_
              (let () (##fast-call pgetq__0 'verbose: _%opts480013%_)))
             (_%optimize480030%_
              (let ()
                (##fast-call pgetq__case1 'optimize: _%opts480013%_ '#t)))
             (_%fast-call480032%_
              (let ((__tmp482056
                     (let ()
                       (declare (not safe))
                       (gxc#current-compile-fast-call))))
                (##fast-call
                 pgetq__case1
                 'fast-call:
                 _%opts480013%_
                 __tmp482056)))
             (_%debug480034%_
              (let () (##fast-call pgetq__0 'debug: _%opts480013%_)))
             (_%parallel?480036%_
              (let () (##fast-call pgetq__0 'parallel: _%opts480013%_))))
        (if _%outdir480015%_
            (let ((__tmp482057
                   (lambda ()
                     (let ()
                       (##fast-call create-directory*__0 _%outdir480015%_)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp482057))
            '#!void)
        (if _%optimize480030%_
            (let ((__tmp482058
                   (lambda ()
                     (let () (##fast-call gxc#optimizer-info-init!)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp482058))
            '#!void)
        (let ((__tmp482059
               (lambda ()
                 (let ((__tmp482060
                        (lambda ()
                          (let ((__tmp482061
                                 (lambda ()
                                   (let ((__tmp482062
                                          (lambda ()
                                            (let ((__tmp482063
                                                   (lambda ()
                                                     (let ((__tmp482065
                                                            (lambda ()
                                                              (let ((__tmp482067
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda ()
                               (let ((__tmp482069
                                      (lambda ()
                                        (let ((__tmp482070
                                               (lambda ()
                                                 (let ((__tmp482071
                                                        (lambda ()
                                                          (let ((__tmp482073
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda ()
                           (let ((__tmp482074
                                  (lambda ()
                                    (let ((__tmp482076
                                           (lambda ()
                                             (let ((__tmp482078
                                                    (lambda ()
                                                      (let ((__tmp482080
                                                             (lambda ()
                                                               (let ((__tmp482081
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda ()
                                (let ((__tmp482082
                                       (lambda ()
                                         (let ((__tmp482084
                                                (lambda ()
                                                  (let ((__tmp482085
                                                         (lambda ()
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gxc#verbose
                                                              '"compile "
                                                              _%srcpath480012%_))
                                                           (gxc#compile-top-module
                                                            (let ((__tmp482086
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda ()
                             (let ()
                               (##fast-call
                                gx#import-module__0
                                _%srcpath480012%_)))))
                      (##fast-call with-lock gxc#+driver-mutex+ __tmp482086))
                    _%opts480013%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     call-with-parameters__1
                                                     __tmp482085
                                                     gx#current-expander-compiling?
                                                     '#t))))
                                               (__tmp482083
                                                (gxc#option-portable-fixnums?
                                                 _%opts480013%_)))
                                           (##fast-call
                                            call-with-parameters__1
                                            __tmp482084
                                            gx#current-portable-fixnums?
                                            __tmp482083)))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp482082
                                   gx#current-compilation-target
                                   _%target480019%_)))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp482081
                          gxc#current-compile-parallel
                          _%parallel?480036%_))))
                    (__tmp482079
                     (let () (##fast-call gxc#make-bound-identifier-table))))
                (##fast-call
                 call-with-parameters__1
                 __tmp482080
                 gxc#current-compile-identifiers
                 __tmp482079))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp482077
                                                    (list (list 'compile-module
                                                                _%srcpath480012%_))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp482078
                                                gxc#current-compile-context
                                                __tmp482077))))
                                          (__tmp482075
                                           (gxc#compile-timestamp)))
                                      (##fast-call
                                       call-with-parameters__1
                                       __tmp482076
                                       gxc#current-compile-timestamp
                                       __tmp482075)))))
                             (##fast-call
                              call-with-parameters__1
                              __tmp482074
                              gxc#current-compile-debug
                              _%debug480034%_))))
                        (__tmp482072
                         (gxc#target-fixnum-bounds
                          _%target480019%_
                          _%opts480013%_)))
                    (##fast-call
                     call-with-parameters__1
                     __tmp482073
                     gxc#current-compile-fixnum-bounds
                     __tmp482072)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    call-with-parameters__1
                                                    __tmp482071
                                                    gxc#current-compile-fast-call
                                                    _%fast-call480032%_)))))
                                          (##fast-call
                                           call-with-parameters__1
                                           __tmp482070
                                           gxc#current-compile-optimize
                                           _%optimize480030%_))))
                                     (__tmp482068
                                      (append (map gxc#compiler-warning-option
                                                   (let ()
                                                     (##fast-call
                                                      pgetq__case1
                                                      'warning-groups:
                                                      _%opts480013%_
                                                      '())))
                                              gxc#compiler-warning-groups)))
                                 (##fast-call
                                  call-with-parameters__1
                                  __tmp482069
                                  gxc#current-compile-warning-groups
                                  __tmp482068))))
                            (__tmp482066
                             (let ()
                               (##fast-call
                                pgetq__0
                                'warnings-as-errors:
                                _%opts480013%_))))
                        (##fast-call
                         call-with-parameters__1
                         __tmp482067
                         gxc#current-compile-warnings-as-errors
                         __tmp482066))))
                   (__tmp482064
                    (let ()
                      (##fast-call gxc#compiler-budgets _%opts480013%_))))
               (##fast-call
                call-with-parameters__1
                __tmp482065
                gxc#current-compile-budgets
                __tmp482064)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp482063
                                               gxc#current-compile-verbose
                                               _%verbosity480028%_)))))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp482062
                                      gxc#current-compile-keep-scm
                                      _%keep-scm?480026%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp482061
                             gxc#current-compile-gsc-options
                             _%gsc-options480024%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp482060
                    gxc#current-compile-invoke-gsc
                    _%invoke-gsc?480017%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp482059
           gxc#current-compile-output-dir
           _%outdir480015%_)))))
  (define gxc#compile-module__0
    (lambda (_%srcpath480064%_)
      (let ((_%opts480066%_ '()))
        (gxc#compile-module__% _%srcpath480064%_ _%opts480066%_))))
  (define gxc#compile-module
    (lambda (_g482087_ #!optional (_g482088_ '#!missing-argument))
      (cond ((##eq? _g482088_ '#!missing-argument)
             (gxc#compile-module__0 _g482087_))
            (else (gxc#compile-module__% _g482087_ _g482088_)))))
  (define gxc#compile-exe__%
    (lambda (_%srcpath479959%_ _%opts479960%_)
      (if (string? _%srcpath479959%_)
          '#!void
          (let ()
            (declare (not safe))
            (gxc#raise-compile-error
             '"Invalid module source path"
             _%srcpath479959%_)))
      (let* ((_%outdir479962%_
              (let () (##fast-call pgetq__0 'output-dir: _%opts479960%_)))
             (_%invoke-gsc?479964%_
              (let () (##fast-call pgetq__0 'invoke-gsc: _%opts479960%_)))
             (_%target479966%_ (gxc#option-compilation-target _%opts479960%_))
             (_%gsc-options479971%_
              (append (cons '"-target"
                            (cons (symbol->string _%target479966%_) '()))
                      (let ((_%$e479968%_
                             (let ()
                               (##fast-call
                                pgetq__0
                                'gsc-options:
                                _%opts479960%_))))
                        (if _%$e479968%_ _%$e479968%_ '()))))
             (_%keep-scm?479973%_
              (let () (##fast-call pgetq__0 'keep-scm: _%opts479960%_)))
             (_%verbosity479975%_
              (let () (##fast-call pgetq__0 'verbose: _%opts479960%_)))
             (_%debug479977%_
              (let () (##fast-call pgetq__0 'debug: _%opts479960%_)))
             (_%parallel?479979%_
              (let () (##fast-call pgetq__0 'parallel: _%opts479960%_))))
        (if _%outdir479962%_
            (let ((__tmp482089
                   (lambda ()
                     (let ()
                       (##fast-call create-directory*__0 _%outdir479962%_)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp482089))
            '#!void)
        (let ((__tmp482090
               (lambda ()
                 (let ((__tmp482091
                        (lambda ()
                          (let ((__tmp482092
                                 (lambda ()
                                   (let ((__tmp482094
                                          (lambda ()
                                            (let ((__tmp482096
                                                   (lambda ()
                                                     (let ((__tmp482097
                                                            (lambda ()
                                                              (let ((__tmp482098
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda ()
                               (let ((__tmp482099
                                      (lambda ()
                                        (let ((__tmp482101
                                               (lambda ()
                                                 (let ((__tmp482103
                                                        (lambda ()
                                                          (let ((__tmp482105
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda ()
                           (let ((__tmp482106
                                  (lambda ()
                                    (let ((__tmp482108
                                           (lambda ()
                                             (let ((__tmp482110
                                                    (lambda ()
                                                      (let ((__tmp482112
                                                             (lambda ()
                                                               (let ((__tmp482113
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda ()
                                (let ((__tmp482114
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gxc#verbose
                                            '"compile exe "
                                            _%srcpath479959%_))
                                         (gxc#compile-executable-module
                                          (let ((__tmp482115
                                                 (lambda ()
                                                   (let ()
                                                     (##fast-call
                                                      gx#import-module__0
                                                      _%srcpath479959%_)))))
                                            (##fast-call
                                             with-lock
                                             gxc#+driver-mutex+
                                             __tmp482115))
                                          _%opts479960%_))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp482114
                                   gx#current-expander-compiling?
                                   '#t)))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp482113
                          gxc#current-compile-parallel
                          _%parallel?479979%_))))
                    (__tmp482111
                     (let () (##fast-call gxc#make-bound-identifier-table))))
                (##fast-call
                 call-with-parameters__1
                 __tmp482112
                 gxc#current-compile-identifiers
                 __tmp482111))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp482109
                                                    (list (list 'compile-exe
                                                                _%srcpath479959%_))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp482110
                                                gxc#current-compile-context
                                                __tmp482109))))
                                          (__tmp482107
                                           (gxc#compile-timestamp)))
                                      (##fast-call
                                       call-with-parameters__1
                                       __tmp482108
                                       gxc#current-compile-timestamp
                                       __tmp482107)))))
                             (##fast-call
                              call-with-parameters__1
                              __tmp482106
                              gxc#current-compile-debug
                              _%debug479977%_))))
                        (__tmp482104
                         (append (map gxc#compiler-warning-option
                                      (let ()
                                        (##fast-call
                                         pgetq__case1
                                         'warning-groups:
                                         _%opts479960%_
                                         '())))
                                 gxc#compiler-warning-groups)))
                    (##fast-call
                     call-with-parameters__1
                     __tmp482105
                     gxc#current-compile-warning-groups
                     __tmp482104))))
               (__tmp482102
                (let ()
                  (##fast-call pgetq__0 'warnings-as-errors: _%opts479960%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    call-with-parameters__1
                                                    __tmp482103
                                                    gxc#current-compile-warnings-as-errors
                                                    __tmp482102))))
                                              (__tmp482100
                                               (let ()
                                                 (##fast-call
                                                  gxc#compiler-budgets
                                                  _%opts479960%_))))
                                          (##fast-call
                                           call-with-parameters__1
                                           __tmp482101
                                           gxc#current-compile-budgets
                                           __tmp482100)))))
                                 (##fast-call
                                  call-with-parameters__1
                                  __tmp482099
                                  gxc#current-compile-verbose
                                  _%verbosity479975%_)))))
                        (##fast-call
                         call-with-parameters__1
                         __tmp482098
                         gxc#current-compile-keep-scm
                         _%keep-scm?479973%_)))))
               (##fast-call
                call-with-parameters__1
                __tmp482097
                gxc#current-compile-gsc-options
                _%gsc-options479971%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp482095
                                                   (gxc#target-fixnum-bounds
                                                    _%target479966%_
                                                    _%opts479960%_)))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp482096
                                               gxc#current-compile-fixnum-bounds
                                               __tmp482095))))
                                         (__tmp482093
                                          (gxc#option-portable-fixnums?
                                           _%opts479960%_)))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp482094
                                      gx#current-portable-fixnums?
                                      __tmp482093)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp482092
                             gx#current-compilation-target
                             _%target479966%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp482091
                    gxc#current-compile-invoke-gsc
                    _%invoke-gsc?479964%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp482090
           gxc#current-compile-output-dir
           _%outdir479962%_)))))
  (define gxc#compile-exe__0
    (lambda (_%srcpath480004%_)
      (let ((_%opts480006%_ '()))
        (gxc#compile-exe__% _%srcpath480004%_ _%opts480006%_))))
  (define gxc#compile-exe
    (lambda (_g482116_ #!optional (_g482117_ '#!missing-argument))
      (cond ((##eq? _g482117_ '#!missing-argument)
             (gxc#compile-exe__0 _g482116_))
            (else (gxc#compile-exe__% _g482116_ _g482117_)))))
  (define gxc#compile-executable-module
    (lambda (_%ctx479955%_ _%opts479956%_)
      (if (let ()
            (##fast-call pgetq__0 'full-program-optimization: _%opts479956%_))
          (gxc#compile-executable-module/full-program-optimization
           _%ctx479955%_
           _%opts479956%_)
          (gxc#compile-executable-module/separate
           _%ctx479955%_
           _%opts479956%_))))
  (define gxc#__module-build-options
    (lambda (_%modules479856%_)
      (let ((_%modules479865%_ _%modules479856%_))
        (letrec* ((_%system-options479877%_ (cons '"-ldl" (cons '"-lm" '()))))
          (let _%loop479881%_ ((_%rest479883%_ _%modules479865%_)
                               (_%cc479884%_ '())
                               (_%ld479885%_ _%system-options479877%_))
            (let* ((_%$%rest479886479894%_ _%rest479883%_)
                   (_%$%else479888479922%_
                    (lambda ()
                      (values (reverse _%cc479884%_)
                              (let* ((_%options479902%_ _%ld479885%_)
                                     (_%options479911%_
                                      (let ((_%val479906%_ _%options479902%_))
                                        (if (let ()
                                              (##fast-call
                                               list-of?__1
                                               true
                                               _%val479906%_))
                                            _%val479906%_
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (__raise-contract-violation
                                                 'gerbil/compiler/driver
                                                 '((lambda (val)
                                                     (and (true val)
                                                          (list-of? true val)))
                                                   val)
                                                 _%val479906%_))
                                              '#!void)))))
                                (gxc#__order-link-options
                                 _%options479911%_)))))
                   (_%$%K479890479943%_
                    (lambda (_%rest479925%_ _%scm479926%_)
                      (let ((_%path479928%_
                             (##string-append
                              (path-strip-extension _%scm479926%_)
                              '".ldd")))
                        (if (##file-exists? _%path479928%_)
                            (let ((_g482118_
                                   (##call-with-input-file
                                    _%path479928%_
                                    (lambda (_%port479930%_)
                                      (let ((_%libs479938%_
                                             (read _%port479930%_)))
                                        (values _%libs479938%_
                                                (read _%port479930%_)))))))
                              (begin
                                #!void
                                (let ((_%libs479940%_
                                       (##values-ref _g482118_ 0))
                                      (_%flags479941%_
                                       (##values-ref _g482118_ 1)))
                                  (let ((__tmp482120
                                         (if (eof-object? _%flags479941%_)
                                             _%cc479884%_
                                             (cons _%flags479941%_
                                                   (cons '"-cc-options"
                                                         _%cc479884%_))))
                                        (__tmp482119
                                         (append _%libs479940%_ _%ld479885%_)))
                                    (declare (not safe))
                                    (_%loop479881%_
                                     _%rest479925%_
                                     __tmp482120
                                     __tmp482119)))))
                            (let ()
                              (declare (not safe))
                              (_%loop479881%_
                               _%rest479925%_
                               _%cc479884%_
                               _%ld479885%_)))))))
              (if (pair? _%$%rest479886479894%_)
                  (let ((_%$%hd479891479946%_ (##car _%$%rest479886479894%_))
                        (_%$%tl479892479948%_ (##cdr _%$%rest479886479894%_)))
                    (let* ((_%scm479951%_ _%$%hd479891479946%_)
                           (_%rest479953%_ _%$%tl479892479948%_))
                      (declare (not safe))
                      (_%$%K479890479943%_ _%rest479953%_ _%scm479951%_)))
                  (let () (declare (not safe)) (_%$%else479888479922%_)))))))))
  (define gxc#module-build-options
    (lambda (_%modules479830%_)
      (let ((_%modules479844%_
             (let ((_%val479839%_ _%modules479830%_))
               (if (let () (##fast-call list-of?__1 true _%val479839%_))
                   _%val479839%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/driver.ss\"@474.29-474.36"
                        '((lambda (val) (and (true val) (list-of? true val)))
                          val)
                        _%val479839%_))
                     '#!void)))))
        (gxc#__module-build-options _%modules479844%_))))
  (define gxc#module-link-options
    (lambda (_%modules479809%_)
      (let ((_g482121_
             (let* ((_%modules479811%_ _%modules479809%_)
                    (_%modules479820%_
                     (let ((_%val479815%_ _%modules479811%_))
                       (if (let ()
                             (##fast-call list-of?__1 true _%val479815%_))
                           _%val479815%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (__raise-contract-violation
                                'gerbil/compiler/driver
                                '((lambda (val)
                                    (and (true val) (list-of? true val)))
                                  val)
                                _%val479815%_))
                             '#!void)))))
               (gxc#__module-build-options _%modules479820%_))))
        (begin
          #!void
          (let ((_%cc479827%_ (##values-ref _g482121_ 0))
                (_%ld479828%_ (##values-ref _g482121_ 1)))
            _%ld479828%_)))))
  (define gxc#__order-link-options
    (lambda (_%options479718%_)
      (let ((_%options479727%_ _%options479718%_))
        (if (let ((__tmp482122
                   (lambda (_%opt479739%_)
                     (let ((_%opt479752%_
                            (let ((_%val479749%_ _%opt479739%_))
                              (if (string? _%val479749%_)
                                  _%val479749%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (__raise-contract-violation
                                       '"\"gerbil/compiler/driver.ss\"@505.25-505.28"
                                       '(string? val)
                                       _%val479749%_))
                                    '#!void)))))
                       (or (##string-prefix? '"-l" _%opt479752%_)
                           (##string-prefix? '"-L" _%opt479752%_))))))
              (##fast-call andmap__0 __tmp482122 _%options479727%_))
            (let _%loop479767%_ ((_%rest479769%_ _%options479727%_)
                                 (_%dirs479770%_ '())
                                 (_%result479771%_ '()))
              (let* ((_%$%rest479772479780%_ _%rest479769%_)
                     (_%$%else479774479788%_
                      (lambda () (reverse _%result479771%_)))
                     (_%$%K479776479797%_
                      (lambda (_%rest479791%_ _%opt479792%_)
                        (if (string-prefix? '"-L" _%opt479792%_)
                            (if (member _%opt479792%_ _%dirs479770%_)
                                (let ()
                                  (declare (not safe))
                                  (_%loop479767%_
                                   _%rest479791%_
                                   _%dirs479770%_
                                   _%result479771%_))
                                (let ((__tmp482124
                                       (cons _%opt479792%_ _%dirs479770%_))
                                      (__tmp482123
                                       (cons _%opt479792%_ _%result479771%_)))
                                  (declare (not safe))
                                  (_%loop479767%_
                                   _%rest479791%_
                                   __tmp482124
                                   __tmp482123)))
                            (if (member _%opt479792%_ _%rest479791%_)
                                (let ()
                                  (declare (not safe))
                                  (_%loop479767%_
                                   _%rest479791%_
                                   _%dirs479770%_
                                   _%result479771%_))
                                (let ((__tmp482125
                                       (cons _%opt479792%_ _%result479771%_)))
                                  (declare (not safe))
                                  (_%loop479767%_
                                   _%rest479791%_
                                   _%dirs479770%_
                                   __tmp482125)))))))
                (if (pair? _%$%rest479772479780%_)
                    (let ((_%$%hd479777479800%_ (##car _%$%rest479772479780%_))
                          (_%$%tl479778479802%_
                           (##cdr _%$%rest479772479780%_)))
                      (let* ((_%opt479805%_ _%$%hd479777479800%_)
                             (_%rest479807%_ _%$%tl479778479802%_))
                        (declare (not safe))
                        (_%$%K479776479797%_ _%rest479807%_ _%opt479805%_)))
                    (let () (declare (not safe)) (_%$%else479774479788%_)))))
            _%options479727%_))))
  (define gxc#order-link-options
    (lambda (_%options479692%_)
      (let ((_%options479706%_
             (let ((_%val479701%_ _%options479692%_))
               (if (let () (##fast-call list-of?__1 true _%val479701%_))
                   _%val479701%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/driver.ss\"@501.27-501.34"
                        '((lambda (val) (and (true val) (list-of? true val)))
                          val)
                        _%val479701%_))
                     '#!void)))))
        (gxc#__order-link-options _%options479706%_))))
  (define gxc#object-file-lock-command
    (let ((__tmp482126
           (lambda ()
             (if (zero? (##shell-command '"command -v flock >/dev/null 2>&1"))
                 '("flock")
                 (if (zero? (##shell-command
                             '"command -v lockf >/dev/null 2>&1"))
                     '("lockf" "-k")
                     (let ()
                       (declare (not safe))
                       (gxc#raise-compile-error
                        '"Object compilation requires flock or lockf on PATH"
                        '#f)))))))
      (##fast-call make-atomic-promise __tmp482126)))
  (define gxc#make-atomic-temp-path
    (lambda (_%target479686%_)
      (##string-append
       (path-strip-extension _%target479686%_)
       '".tmp."
       (number->string (##os-getpid))
       '"."
       (##symbol->string (##gensym))
       (path-extension _%target479686%_))))
  (define gxc#preserve-dyld-command (lambda (_%args479684%_) _%args479684%_))
  (define gxc#invoke-with-object-file-lock
    (lambda (_%lock-path479675%_
             _%target479676%_
             _%source479677%_
             _%program479678%_
             _%arguments479679%_)
      (let ((_%command479681%_ (force gxc#object-file-lock-command))
            (_%tmp479682%_ (gxc#make-atomic-temp-path _%target479676%_)))
        (gxc#invoke__%
         '#f
         absent-value
         absent-value
         (##car _%command479681%_)
         (append (##cdr _%command479681%_)
                 (cons _%lock-path479675%_
                       (cons '"/bin/sh"
                             (cons '"-c"
                                   (cons '"src=$1; dst=$2; tmp=$3; shift 3\n        [ ! -f \"$dst\" ] || [ \"$src\" -nt \"$dst\" ] || exit 0\n        trap 'rm -f \"$tmp\"' EXIT\n        \"$@\" && mv -f \"$tmp\" \"$dst\""
                                         (cons '"sh"
                                               (cons _%source479677%_
                                                     (cons _%target479676%_
                                                           (cons _%tmp479682%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gxc#preserve-dyld-command
                          (cons _%program479678%_
                                (_%arguments479679%_
                                 _%tmp479682%_))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gxc#writable-lock-path?
    (lambda (_%lock-path479646%_)
      (let* ((_%handler479660%_ (lambda (_%_479654%_) '#f))
             (_%thunk479668%_
              (lambda ()
                (let ((_%dir479664%_ (path-directory _%lock-path479646%_)))
                  (if (##fxzero?
                       (##fxand (##file-info-mode (##file-info _%dir479664%_))
                                '146))
                      '#f
                      (let ((_%port479666%_
                             (open-output-file
                              (cons 'path:
                                    (cons _%lock-path479646%_
                                          (cons 'append:
                                                (cons '#t
                                                      (cons 'create:
                                                            (cons 'maybe
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                        (close-output-port _%port479666%_)
                        '#t))))))
        (##fast-call __with-catch _%handler479660%_ _%thunk479668%_))))
  (define gxc#__delete-exe-stub-files
    (lambda (_%output-scm479614%_ _%keep-scm?479615%_ _%files479616%_)
      (let* ((_%output-scm479625%_ _%output-scm479614%_)
             (_%files479630%_ _%files479616%_))
        (for-each
         (lambda (_%file479640%_)
           (if (file-exists? _%file479640%_)
               (delete-file _%file479640%_)
               '#!void))
         _%files479630%_)
        (if _%keep-scm?479615%_
            '#!void
            (##delete-file _%output-scm479625%_)))))
  (define gxc#delete-exe-stub-files
    (lambda (_%output-scm479580%_ _%keep-scm?479581%_ _%files479582%_)
      (let* ((_%output-scm479594%_
              (let ((_%val479591%_ _%output-scm479580%_))
                (if (string? _%val479591%_)
                    _%val479591%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/driver.ss\"@589.30-589.40"
                         '(string? val)
                         _%val479591%_))
                      '#!void))))
             (_%files479604%_
              (let ((_%val479599%_ _%files479582%_))
                (if (let () (##fast-call list-of?__1 true _%val479599%_))
                    _%val479599%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/compiler/driver.ss\"@589.63-589.68"
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         _%val479599%_))
                      '#!void)))))
        (gxc#__delete-exe-stub-files
         _%output-scm479594%_
         _%keep-scm?479581%_
         _%files479604%_))))
  (define gxc#compile-executable-module/separate
    (lambda (_%ctx479354%_ _%opts479355%_)
      (letrec ((_%generate-stub479357%_
                (lambda (_%builtin-modules479576%_)
                  (let ((_%mod-main479578%_
                         (gxc#find-runtime-symbol _%ctx479354%_ 'main)))
                    (##write (list 'define
                                   'builtin-modules
                                   (list 'quote _%builtin-modules479576%_)))
                    (##write (list 'define
                                   '(gerbil-main)
                                   (cons 'with-unwind-protect
                                         (cons (list 'lambda
                                                     '()
                                                     '(gerbil-runtime-init!
                                                       builtin-modules)
                                                     (cons 'apply
                                                           (cons _%mod-main479578%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '((cdr (command-line))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '((lambda ()
                                                   (with-catch
                                                    void
                                                    (lambda ()
                                                      (force-output
                                                       (current-output-port))))
                                                   (with-catch
                                                    void
                                                    (lambda ()
                                                      (force-output
                                                       (current-error-port))))))))))
                    (##write '(gerbil-main))
                    (newline))))
               (_%replace-extension479358%_
                (lambda (_%path479573%_ _%ext479574%_)
                  (string-append
                   (path-strip-extension _%path479573%_)
                   _%ext479574%_)))
               (_%replace-extension-with-c479359%_
                (lambda (_%path479571%_)
                  (let ()
                    (declare (not safe))
                    (_%replace-extension479358%_ _%path479571%_ '".c"))))
               (_%replace-extension-with-object479360%_
                (lambda (_%path479569%_)
                  (let ()
                    (declare (not safe))
                    (_%replace-extension479358%_
                     _%path479569%_
                     gxc#compiler-obj-suffix))))
               (_%compile-stub479361%_
                (lambda (_%output-scm479368%_ _%output-bin479369%_)
                  (let* ((_%keep-scm?479371%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-keep-scm)))
                         (_%gerbil-home479373%_
                          (##getenv
                           '"GERBIL_BUILD_PREFIX"
                           (let () (##fast-call gerbil-home))))
                         (_%gerbil-libdir479375%_
                          (path-expand '"lib" _%gerbil-home479373%_))
                         (_%gerbil-staticdir479377%_
                          (path-expand '"static" _%gerbil-libdir479375%_))
                         (_%modules479379%_
                          (gxc#resolve-link-modules
                           _%ctx479354%_
                           _%gerbil-libdir479375%_
                           '#t))
                         (_%link-modules479381%_
                          (let ()
                            (##fast-call filter-map__0 cdr _%modules479379%_)))
                         (_%output-bin479383%_
                          (path-expand _%output-bin479369%_))
                         (_%output-scm479385%_
                          (path-expand _%output-scm479368%_))
                         (_%output-c479387%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-c479359%_
                             _%output-scm479385%_)))
                         (_%output-o479389%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-object479360%_
                             _%output-scm479385%_)))
                         (_%output_-c479391%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension479358%_
                             _%output-scm479385%_
                             '"_.c")))
                         (_%output_-o479393%_
                          (let ((__tmp482127
                                 (##string-append
                                  '"_"
                                  gxc#compiler-obj-suffix)))
                            (declare (not safe))
                            (_%replace-extension479358%_
                             _%output-scm479385%_
                             __tmp482127)))
                         (_%gsc-link-opts479395%_ (gxc#gsc-link-options__0))
                         (_%gambit-sharp479397%_
                          (path-expand
                           '"lib/_gambit#.scm"
                           _%gerbil-home479373%_))
                         (_%include-gambit-sharp479399%_
                          (gxc#include-source _%gambit-sharp479397%_))
                         (_%gsc-gx-macros479403%_
                          (let ((_%base479401%_
                                 (cons '"-e"
                                       (cons _%include-gambit-sharp479399%_
                                             (cons '"-e"
                                                   (cons '"(define-cond-expand-feature|gerbil-separate-compilation|)"
                                                         '()))))))
                            (if (let () (##fast-call gerbil-runtime-smp?))
                                (cons '"-e"
                                      (cons '"(define-cond-expand-feature|enable-smp|)"
                                            _%base479401%_))
                                _%base479401%_)))
                         (_%gsc-c-opts479405%_
                          (append _%gsc-link-opts479395%_
                                  _%gsc-gx-macros479403%_))
                         (_%gsc-cc-opts479407%_
                          (gxc#gsc-cc-options__%__0 '#f '#f))
                         (_%gsc-static-opts479409%_
                          (gxc#gsc-static-include-options
                           _%gerbil-staticdir479377%_))
                         (_%output-ld-opts479411%_ (gxc#gcc-ld-options))
                         (_%configured-ld-opts479413%_
                          (gxc#gerbil-configured-ld-options__0))
                         (_%rpath479415%_
                          (gxc#gerbil-rpath _%gerbil-libdir479375%_))
                         (_%builtin-modules479417%_
                          (map car _%modules479379%_)))
                    (letrec ((_%compile-stub-obj479420%_
                              (lambda (_%c-path479567%_)
                                (gxc#invoke__%
                                 '#f
                                 absent-value
                                 absent-value
                                 (gxc#gerbil-gsc)
                                 (cons '"-obj"
                                       (append _%gsc-cc-opts479407%_
                                               (append _%gsc-static-opts479409%_
                                                       (cons _%c-path479567%_
                                                             '()))))))))
                      (let ((__tmp482128
                             (lambda ()
                               (let ((__tmp482129
                                      (path-directory _%output-bin479383%_)))
                                 (##fast-call
                                  create-directory*__0
                                  __tmp482129)))))
                        (##fast-call with-lock gxc#+driver-mutex+ __tmp482128))
                      (gxc#with-output-to-scheme-file
                       _%output-scm479385%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (_%generate-stub479357%_
                            _%builtin-modules479417%_))))
                      (if (let ()
                            (declare (not safe))
                            (gxc#current-compile-invoke-gsc))
                          (let ((_%compile-it479565%_
                                 (lambda ()
                                   (let ((_%private479425%_ '#f))
                                     (letrec ((_%ensure-private!479457%_
                                               (lambda ()
                                                 (if _%private479425%_
                                                     '#!void
                                                     (set! _%private479425%_
                                                           (create-temporary-directory
                                                            (cons 'path:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (##string-append
                                 _%output-scm479385%_
                                 '".objects")
                                (cons 'permissions: (cons '448 '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%private479425%_))
                                              (_%prepare-module479458%_
                                               (lambda (_%scm479507%_)
                                                 (let* ((_%c479509%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%replace-extension-with-c479359%_
                                                            _%scm479507%_)))
                                                        (_%o479511%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%replace-extension-with-object479360%_
                                                            _%scm479507%_)))
                                                        (_%lock479513%_
                                                         (##string-append
                                                          _%o479511%_
                                                          '".lock"))
                                                        (_%ref479515%_
                                                         (path-strip-directory
                                                          (path-strip-extension
                                                           _%scm479507%_))))
                                                   (letrec ((_%compile-c479518%_
                                                             (lambda (_%output479562%_)
                                                               (cons '"-c"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons '"-o"
                                   (cons _%output479562%_
                                         (cons '"-module-ref"
                                               (cons _%ref479515%_
                                                     (cons '"-linker-name"
                                                           (cons _%ref479515%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (append _%gsc-c-opts479405%_
                                 (cons _%scm479507%_ '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    (_%compile-object479519%_
                     (lambda (_%input479533%_ _%output479534%_)
                       (let ((_g482130_
                              (let* ((_%modules479536%_
                                      (cons _%scm479507%_ '()))
                                     (_%modules479545%_ _%modules479536%_))
                                (gxc#__module-build-options
                                 _%modules479545%_))))
                         (begin
                           #!void
                           (let ((_%cc479559%_ (##values-ref _g482130_ 0))
                                 (_%_479560%_ (##values-ref _g482130_ 1)))
                             (cons '"-obj"
                                   (cons '"-o"
                                         (cons _%output479534%_
                                               (append _%cc479559%_
                                                       (append _%gsc-cc-opts479407%_
                                                               (append _%gsc-static-opts479409%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons _%input479533%_ '())))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (and (##file-exists?
                                                               _%c479509%_)
                                                              (##file-exists?
                                                               _%o479511%_)
                                                              (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##fast-call
                             file-newer?
                             _%scm479507%_
                             _%c479509%_))
                          '#f
                          (not (let ()
                                 (##fast-call
                                  __file-newer?
                                  _%c479509%_
                                  _%o479511%_)))))
                 (cons _%scm479507%_ (cons _%c479509%_ (cons _%o479511%_ '())))
                 (if (gxc#writable-lock-path? _%lock479513%_)
                     (let ()
                       (gxc#invoke-with-object-file-lock
                        _%lock479513%_
                        _%c479509%_
                        _%scm479507%_
                        (gxc#gerbil-gsc)
                        _%compile-c479518%_)
                       (gxc#invoke-with-object-file-lock
                        _%lock479513%_
                        _%o479511%_
                        _%c479509%_
                        (gxc#gerbil-gsc)
                        (lambda (_%$%g479522479524%_)
                          (let ()
                            (declare (not safe))
                            (_%compile-object479519%_
                             _%c479509%_
                             _%$%g479522479524%_))))
                       (cons _%scm479507%_
                             (cons _%c479509%_ (cons _%o479511%_ '()))))
                     (let* ((_%tmp479528%_
                             (path-expand
                              (path-strip-directory _%c479509%_)
                              (let ()
                                (declare (not safe))
                                (_%ensure-private!479457%_))))
                            (_%obj479530%_
                             (let ()
                               (declare (not safe))
                               (_%replace-extension-with-object479360%_
                                _%tmp479528%_))))
                       (gxc#invoke__%
                        '#f
                        absent-value
                        absent-value
                        (gxc#gerbil-gsc)
                        (let ()
                          (declare (not safe))
                          (_%compile-c479518%_ _%tmp479528%_)))
                       (gxc#invoke__%
                        '#f
                        absent-value
                        absent-value
                        (gxc#gerbil-gsc)
                        (let ()
                          (declare (not safe))
                          (_%compile-object479519%_
                           _%tmp479528%_
                           _%obj479530%_)))
                       (cons _%scm479507%_
                             (cons _%tmp479528%_
                                   (cons _%obj479530%_ '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ((__tmp482132
                                              (lambda ()
                                                (let* ((_%resolved479461%_
                                                        (map _%prepare-module479458%_
                                                             _%link-modules479381%_))
                                                       (_%all-scm479463%_
                                                        (map car
                                                             _%resolved479461%_))
                                                       (_%all-c479465%_
                                                        (map cadr
                                                             _%resolved479461%_))
                                                       (_%all-o479467%_
                                                        (map caddr
                                                             _%resolved479461%_)))
                                                  (gxc#invoke__%
                                                   '#f
                                                   absent-value
                                                   absent-value
                                                   (gxc#gerbil-gsc)
                                                   (cons '"-link"
                                                         (append _%gsc-link-opts479395%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (append _%all-c479465%_
                                 (cons _%output-scm479385%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (for-each
                                                   _%compile-stub-obj479420%_
                                                   (cons _%output-c479387%_
                                                         (cons _%output_-c479391%_
                                                               '())))
                                                  (gxc#invoke__%
                                                   '#f
                                                   absent-value
                                                   absent-value
                                                   (gxc#gerbil-gcc)
                                                   (cons '"-w"
                                                         (cons '"-o"
                                                               (cons _%output-bin479383%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (append _%all-o479467%_
                                     (cons _%output-o479389%_
                                           (cons _%output_-o479393%_
                                                 (append _%output-ld-opts479411%_
                                                         (append _%configured-ld-opts479413%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (append (if (gxc#gerbil-enable-shared?)
                                     (cons _%rpath479415%_ '())
                                     '())
                                 (cons '"-L"
                                       (cons _%gerbil-libdir479375%_
                                             (cons '"-lgambit"
                                                   (gxc#module-link-options
                                                    _%all-scm479463%_))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (for-each
                                                   delete-file
                                                   (cons _%output-c479387%_
                                                         (cons _%output_-c479391%_
                                                               (cons _%output-o479389%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%output_-o479393%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%output-scm479470%_
                                                          _%output-scm479385%_)
                                                         (_%keep-scm?479473%_
                                                          _%keep-scm?479371%_)
                                                         (_%files479476%_ '())
                                                         (_%output-scm479483%_
                                                          (let ((_%val479480%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%output-scm479470%_))
                    _%val479480%_))
                 (_%files479502%_ _%files479476%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (gxc#__delete-exe-stub-files
                                                     _%output-scm479483%_
                                                     _%keep-scm?479473%_
                                                     _%files479502%_)))))
                                             (__tmp482131
                                              (lambda ()
                                                (if (and _%private479425%_
                                                         (file-exists?
                                                          _%private479425%_))
                                                    (gxc#delete-directory*
                                                     _%private479425%_)
                                                    '#!void))))
                                         (##fast-call
                                          with-unwind-protect
                                          __tmp482132
                                          __tmp482131)))))))
                            (if (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-parallel))
                                (let ()
                                  (##fast-call
                                   gxc#add-compile-job!__0
                                   _%compile-it479565%_))
                                (let ()
                                  (declare (not safe))
                                  (_%compile-it479565%_))))
                          '#!void))))))
        (let* ((_%output-bin479363%_
                (gxc#compile-exe-output-file _%ctx479354%_ _%opts479355%_))
               (_%output-scm479365%_
                (string-append _%output-bin479363%_ '"__exe.scm")))
          (declare (not safe))
          (_%compile-stub479361%_
           _%output-scm479365%_
           _%output-bin479363%_)))))
  (define gxc#compile-executable-module/full-program-optimization
    (lambda (_%ctx479118%_ _%opts479119%_)
      (letrec ((_%reset-declare479121%_
                (lambda ()
                  '(declare
                     (gambit-scheme)
                     (block)
                     (core)
                     (inline)
                     (inline-primitives)
                     (inlining-limit 350)
                     (constant-fold)
                     (lambda-lift)
                     (standard-bindings)
                     (extended-bindings)
                     (run-time-bindings)
                     (safe)
                     (interrupts-enabled)
                     (proper-tail-calls)
                     (not generative-lambda)
                     (optimize-dead-local-variables)
                     (optimize-dead-definitions)
                     (generic)
                     (mostly-fixnum-flonum))))
               (_%generate-stub479122%_
                (lambda (_%deps479345%_)
                  (let ((_%mod-main479347%_
                         (gxc#find-runtime-symbol _%ctx479118%_ 'main))
                        (_%reset-decl479348%_
                         (let ()
                           (declare (not safe))
                           (_%reset-declare479121%_)))
                        (_%user-decl479349%_
                         (let ()
                           (declare (not safe))
                           (_%user-declare479123%_))))
                    (for-each
                     (lambda (_%dep479351%_)
                       (##write '(##namespace ("")))
                       (newline)
                       (##write _%reset-decl479348%_)
                       (newline)
                       (if _%user-decl479349%_
                           (begin (##write _%user-decl479349%_) (newline))
                           '#!void)
                       (##write (list 'include _%dep479351%_))
                       (newline))
                     _%deps479345%_)
                    (##write (list 'define
                                   '(gerbil-main)
                                   '(gerbil-runtime-init! '())
                                   (cons 'apply
                                         (cons _%mod-main479347%_
                                               '((cdr (command-line)))))))
                    (##write '(gerbil-main))
                    (newline))))
               (_%user-declare479123%_
                (lambda ()
                  (let* ((_%gsc-opts479250%_
                          (let ()
                            (##fast-call
                             pgetq__0
                             'gsc-options:
                             _%opts479119%_)))
                         (_%gsc-prelude479252%_
                          (if _%gsc-opts479250%_
                              (member '"-prelude" _%gsc-opts479250%_)
                              '#f))
                         (_%gsc-prelude479254%_
                          (if _%gsc-prelude479252%_
                              (read (open-input-string
                                     (cadr _%gsc-prelude479252%_)))
                              '#f)))
                    (let _%lp479257%_ ((_%rest479259%_
                                        (cons _%gsc-prelude479254%_ '()))
                                       (_%user-decls479260%_ '()))
                      (let* ((_%$%rest479261479269%_ _%rest479259%_)
                             (_%$%else479263479277%_
                              (lambda ()
                                (if (null? _%user-decls479260%_)
                                    '#f
                                    (cons 'declare
                                          (reverse _%user-decls479260%_)))))
                             (_%$%K479265479333%_
                              (lambda (_%rest479280%_ _%expr479281%_)
                                (let* ((_%$%expr479282479294%_ _%expr479281%_)
                                       (_%$%else479285479302%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (_%lp479257%_
                                             _%rest479280%_
                                             _%user-decls479260%_)))))
                                  (let ((_%$%K479290479323%_
                                         (lambda (_%decls479321%_)
                                           (let ((__tmp482133
                                                  (let ()
                                                    (##fast-call
                                                     foldl__0
                                                     cons
                                                     _%user-decls479260%_
                                                     _%decls479321%_))))
                                             (declare (not safe))
                                             (_%lp479257%_
                                              _%rest479280%_
                                              __tmp482133))))
                                        (_%$%K479287479308%_
                                         (lambda (_%exprs479306%_)
                                           (let ((__tmp482134
                                                  (append _%exprs479306%_
                                                          _%rest479280%_)))
                                             (declare (not safe))
                                             (_%lp479257%_
                                              __tmp482134
                                              _%user-decls479260%_)))))
                                    (if (pair? _%$%expr479282479294%_)
                                        (let ((_%$%tl479292479328%_
                                               (##cdr _%$%expr479282479294%_))
                                              (_%$%hd479291479326%_
                                               (##car _%$%expr479282479294%_)))
                                          (if (##eq? _%$%hd479291479326%_
                                                     'declare)
                                              (let ((_%decls479331%_
                                                     _%$%tl479292479328%_))
                                                (declare (not safe))
                                                (_%$%K479290479323%_
                                                 _%decls479331%_))
                                              (if (##eq? _%$%hd479291479326%_
                                                         'begin)
                                                  (let ((_%exprs479316%_
                                                         _%$%tl479292479328%_))
                                                    (declare (not safe))
                                                    (_%$%K479287479308%_
                                                     _%exprs479316%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else479285479302%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else479285479302%_))))))))
                        (if (pair? _%$%rest479261479269%_)
                            (let ((_%$%hd479266479336%_
                                   (##car _%$%rest479261479269%_))
                                  (_%$%tl479267479338%_
                                   (##cdr _%$%rest479261479269%_)))
                              (let* ((_%expr479341%_ _%$%hd479266479336%_)
                                     (_%rest479343%_ _%$%tl479267479338%_))
                                (declare (not safe))
                                (_%$%K479265479333%_
                                 _%rest479343%_
                                 _%expr479341%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else479263479277%_))))))))
               (_%compile-stub479124%_
                (lambda (_%output-scm479131%_ _%output-bin479132%_)
                  (let* ((_%keep-scm?479134%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-keep-scm)))
                         (_%gerbil-home479136%_
                          (##getenv
                           '"GERBIL_BUILD_PREFIX"
                           (let () (##fast-call gerbil-home))))
                         (_%gerbil-libdir479138%_
                          (path-expand '"lib" _%gerbil-home479136%_))
                         (_%sources479140%_
                          (let ((__tmp482135
                                 (gxc#resolve-link-modules
                                  _%ctx479118%_
                                  _%gerbil-libdir479138%_
                                  '#f)))
                            (##fast-call filter-map__0 cdr __tmp482135)))
                         (_%gambit-sharp479142%_
                          (path-expand
                           '"lib/_gambit#.scm"
                           _%gerbil-home479136%_))
                         (_%include-gambit-sharp479144%_
                          (gxc#include-source _%gambit-sharp479142%_))
                         (_%output-base479146%_
                          (##string-append
                           (path-strip-extension _%output-scm479131%_)))
                         (_%output-c479148%_
                          (##string-append _%output-base479146%_ '".c"))
                         (_%output-o479150%_
                          (##string-append
                           _%output-base479146%_
                           gxc#compiler-obj-suffix))
                         (_%output-c_479152%_
                          (##string-append _%output-base479146%_ '"_.c"))
                         (_%output-o_479154%_
                          (##string-append
                           _%output-base479146%_
                           (##string-append '"_" gxc#compiler-obj-suffix)))
                         (_%gsc-link-opts479156%_ (gxc#gsc-link-options__0))
                         (_%gsc-cc-opts479158%_
                          (gxc#gsc-cc-options__%__0 '#f '#t))
                         (_%gsc-static-opts479160%_
                          (gxc#gsc-static-include-options
                           (path-expand '"static" _%gerbil-libdir479138%_)))
                         (_%output-ld-opts479162%_ (gxc#gcc-ld-options))
                         (_%configured-ld-opts479164%_
                          (gxc#gerbil-configured-ld-options__0))
                         (_%gsc-gx-macros479166%_
                          (if (let () (##fast-call gerbil-runtime-smp?))
                              (cons '"-e"
                                    (cons '"(define-cond-expand-feature|enable-smp|)"
                                          (cons '"-e"
                                                (cons _%include-gambit-sharp479144%_
                                                      '()))))
                              (cons '"-e"
                                    (cons _%include-gambit-sharp479144%_
                                          '()))))
                         (_%gsc-link-opts479168%_
                          (append _%gsc-link-opts479156%_
                                  _%gsc-gx-macros479166%_))
                         (_%rpath479170%_
                          (gxc#gerbil-rpath _%gerbil-libdir479138%_)))
                    (let ((__tmp482136
                           (lambda ()
                             (let ((__tmp482137
                                    (path-directory _%output-bin479132%_)))
                               (##fast-call
                                create-directory*__0
                                __tmp482137)))))
                      (##fast-call with-lock gxc#+driver-mutex+ __tmp482136))
                    (gxc#with-output-to-scheme-file
                     _%output-scm479131%_
                     (lambda ()
                       (let ()
                         (declare (not safe))
                         (_%generate-stub479122%_ _%sources479140%_))))
                    (if (let ()
                          (declare (not safe))
                          (gxc#current-compile-invoke-gsc))
                        (let ((_%compile-it479247%_
                               (lambda ()
                                 (gxc#invoke__%
                                  '#f
                                  absent-value
                                  absent-value
                                  (gxc#gerbil-gsc)
                                  (cons '"-link"
                                        (cons '"-o"
                                              (cons _%output-c_479152%_
                                                    (append _%gsc-link-opts479168%_
                                                            (cons _%output-scm479131%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ((_g482138_
                                        (let* ((_%modules479176%_
                                                _%sources479140%_)
                                               (_%modules479185%_
                                                (let ((_%val479180%_
                                                       _%modules479176%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         list-of?__1
                                                         true
                                                         _%val479180%_))
                                                      _%val479180%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (__raise-contract-violation
                                                           'gerbil/compiler/driver
                                                           '((lambda (val)
                                                               (and (true val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (list-of? true val)))
                     val)
                   _%val479180%_))
                '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (gxc#__module-build-options
                                           _%modules479185%_))))
                                   (begin
                                     #!void
                                     (let ((_%cc479215%_
                                            (##values-ref _g482138_ 0))
                                           (_%ld479216%_
                                            (##values-ref _g482138_ 1)))
                                       (begin
                                         (gxc#invoke__%
                                          '#f
                                          absent-value
                                          absent-value
                                          (gxc#gerbil-gsc)
                                          (cons '"-obj"
                                                (append _%cc479215%_
                                                        (append _%gsc-cc-opts479158%_
                                                                (append _%gsc-static-opts479160%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons _%output-c479148%_
                                      (cons _%output-c_479152%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (gxc#invoke__%
                                          '#f
                                          absent-value
                                          absent-value
                                          (gxc#gerbil-gcc)
                                          (cons '"-w"
                                                (cons '"-o"
                                                      (cons _%output-bin479132%_
                                                            (cons _%output-o479150%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%output-o_479154%_
                                (append _%output-ld-opts479162%_
                                        (append _%configured-ld-opts479164%_
                                                (append (if (gxc#gerbil-enable-shared?)
                                                            (cons _%rpath479170%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())
                    '())
                (cons '"-L"
                      (cons _%gerbil-libdir479138%_
                            (cons '"-lgambit" _%ld479216%_))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let* ((_%output-scm479218%_
                                         _%output-scm479131%_)
                                        (_%keep-scm?479221%_
                                         _%keep-scm?479134%_)
                                        (_%files479224%_
                                         (cons _%output-c479148%_
                                               (cons _%output-c_479152%_
                                                     (cons _%output-o479150%_
                                                           (cons _%output-o_479154%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (_%output-scm479231%_
                                         (let ((_%val479228%_
                                                _%output-scm479218%_))
                                           (if (string? _%val479228%_)
                                               _%val479228%_
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (__raise-contract-violation
                                                    'gerbil/compiler/driver
                                                    '(string? val)
                                                    _%val479228%_))
                                                 '#!void))))
                                        (_%files479243%_ _%files479224%_))
                                   (gxc#__delete-exe-stub-files
                                    _%output-scm479231%_
                                    _%keep-scm?479221%_
                                    _%files479243%_)))))
                          (if (let ()
                                (declare (not safe))
                                (gxc#current-compile-parallel))
                              (let ()
                                (##fast-call
                                 gxc#add-compile-job!__0
                                 _%compile-it479247%_))
                              (let ()
                                (declare (not safe))
                                (_%compile-it479247%_))))
                        '#!void)))))
        (let* ((_%output-bin479126%_
                (gxc#compile-exe-output-file _%ctx479118%_ _%opts479119%_))
               (_%output-scm479128%_
                (string-append _%output-bin479126%_ '"__exe.scm")))
          (declare (not safe))
          (_%compile-stub479124%_
           _%output-scm479128%_
           _%output-bin479126%_)))))
  (define gxc#find-export-binding
    (lambda (_%ctx479067%_ _%id479068%_)
      (let ((_%$e479114%_
             (let ((__tmp482140
                    (lambda (_%$%e479069479071%_)
                      (let* ((_%$%$%e479069479073479083%_ _%$%e479069479071%_)
                             (_%$%else479075479091%_ (lambda () '#f))
                             (_%$%K479077479095%_ (lambda () '#t)))
                        (if (##structure-direct-instance-of?
                             _%$%$%e479069479073479083%_
                             'gx#module-export::t)
                            (let* ((_%$%e479078479098%_
                                    (##unchecked-structure-ref
                                     _%$%$%e479069479073479083%_
                                     '1
                                     '#f
                                     '#f))
                                   (_%$%e479079479101%_
                                    (##unchecked-structure-ref
                                     _%$%$%e479069479073479083%_
                                     '2
                                     '#f
                                     '#f))
                                   (_%$%e479080479104%_
                                    (##unchecked-structure-ref
                                     _%$%$%e479069479073479083%_
                                     '3
                                     '#f
                                     '#f)))
                              (if (##eq? _%$%e479080479104%_ '0)
                                  (let ((_%$%e479081479107%_
                                         (##unchecked-structure-ref
                                          _%$%$%e479069479073479083%_
                                          '4
                                          '#f
                                          '#f)))
                                    (if (eq? _%$%e479081479107%_ _%id479068%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K479077479095%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else479075479091%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else479075479091%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%else479075479091%_))))))
                   (__tmp482139
                    (##structure-ref
                     _%ctx479067%_
                     '9
                     gx#module-context::t
                     '#f)))
               (##fast-call find __tmp482140 __tmp482139))))
        (if _%$e479114%_
            (let () (##fast-call gx#core-resolve-module-export _%$e479114%_))
            '#f))))
  (define gxc#find-runtime-symbol
    (lambda (_%ctx479058%_ _%id479059%_)
      (let ((_%$e479061%_
             (gxc#find-export-binding _%ctx479058%_ _%id479059%_)))
        (if _%$e479061%_
            (let ((_%bind479064%_ _%$e479061%_))
              (if (##structure-instance-of?
                   _%bind479064%_
                   'gx#runtime-binding::t)
                  '#!void
                  (let ()
                    (declare (not safe))
                    (gxc#raise-compile-error
                     '"export is not a runtime binding"
                     _%id479059%_)))
              (##unchecked-structure-ref _%bind479064%_ '1 '#f '#f))
            (let ((__tmp482141
                   (##structure-ref
                    _%ctx479058%_
                    '1
                    gx#expander-context::t
                    '#f)))
              (declare (not safe))
              (gxc#raise-compile-error
               '"module does not export symbol"
               __tmp482141
               _%id479059%_))))))
  (define gxc#static-module-search-path
    (lambda (_%staticdir479031%_)
      (let* ((_%dirs479033%_ (let () (##fast-call load-path)))
             (_%dirs479039%_
              (let ((_%user-libpath479035%_ (##getenv '"GERBIL_PATH" '#f)))
                (if _%user-libpath479035%_
                    (let ((_%user-libpath479037%_
                           (path-expand '"lib" _%user-libpath479035%_)))
                      (if (member _%user-libpath479037%_ _%dirs479033%_)
                          _%dirs479033%_
                          (cons _%user-libpath479037%_ _%dirs479033%_)))
                    _%dirs479033%_)))
             (_%dirs479049%_
              (let ((_%$e479041%_
                     (let ()
                       (declare (not safe))
                       (gxc#current-compile-output-dir))))
                (if _%$e479041%_
                    (cons _%$e479041%_ _%dirs479039%_)
                    _%dirs479039%_)))
             (_%dirs479055%_
              (map (lambda (_%$%g479050479052%_)
                     (path-expand '"static" _%$%g479050479052%_))
                   _%dirs479049%_)))
        (if (member _%staticdir479031%_ _%dirs479055%_)
            _%dirs479055%_
            (append _%dirs479055%_ (cons _%staticdir479031%_ '()))))))
  (define gxc#resolve-link-modules
    (lambda (_%ctx478833%_ _%libdir478834%_ _%separate?478835%_)
      (letrec* ((_%staticdir478837%_ (path-expand '"static" _%libdir478834%_))
                (_%dirs478840%_
                 (gxc#static-module-search-path _%staticdir478837%_))
                (_%seen478841%_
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
                (_%result478842%_ '())
                (_%check-origin478843%_
                 (lambda (_%id479016%_ _%selected479017%_ _%installed479018%_)
                   (letrec ((_%same-file?479020%_
                             (lambda ()
                               (if (file-exists? _%installed479018%_)
                                   (equal? (path-normalize _%selected479017%_)
                                           (path-normalize
                                            _%installed479018%_))
                                   '#f))))
                     (if (equal? _%selected479017%_ _%installed479018%_)
                         '#!void
                         (if (or (equal? _%id479016%_ '"gerbil")
                                 (string-prefix? '"gerbil/" _%id479016%_))
                             (if (let ()
                                   (declare (not safe))
                                   (_%same-file?479020%_))
                                 '#!void
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"the :gerbil namespace is reserved"
                                    _%id479016%_
                                    _%selected479017%_
                                    _%installed479018%_)))
                             (if (or (equal? _%id479016%_ '"std")
                                     (string-prefix? '"std/" _%id479016%_))
                                 (if (and (file-exists? _%installed479018%_)
                                          (not (let ()
                                                 (declare (not safe))
                                                 (_%same-file?479020%_))))
                                     (let ()
                                       (declare (not safe))
                                       (gxc#raise-compile-error
                                        '"cannot replace an installed :std module"
                                        _%id479016%_
                                        _%selected479017%_
                                        _%installed479018%_))
                                     '#!void)
                                 '#!void))))))
                (_%resolve478844%_
                 (lambda (_%id478973%_)
                   (let ((_%file478975%_
                          (##string-append
                           (gxc#static-module-name _%id478973%_)
                           '".scm")))
                     (let _%lp478977%_ ((_%rest478979%_ _%dirs478840%_))
                       (let* ((_%$%rest478980478988%_ _%rest478979%_)
                              (_%$%else478982478996%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"cannot find static module"
                                    _%id478973%_
                                    _%file478975%_))))
                              (_%$%K478984479004%_
                               (lambda (_%rest478999%_ _%dir479000%_)
                                 (let ((_%path479002%_
                                        (path-expand
                                         _%file478975%_
                                         _%dir479000%_)))
                                   (if (##file-exists? _%path479002%_)
                                       (begin
                                         (let ((__tmp482142
                                                (path-expand
                                                 _%file478975%_
                                                 _%staticdir478837%_)))
                                           (declare (not safe))
                                           (_%check-origin478843%_
                                            _%id478973%_
                                            _%path479002%_
                                            __tmp482142))
                                         _%path479002%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%lp478977%_ _%rest478999%_)))))))
                         (if (pair? _%$%rest478980478988%_)
                             (let ((_%$%hd478985479007%_
                                    (##car _%$%rest478980478988%_))
                                   (_%$%tl478986479009%_
                                    (##cdr _%$%rest478980478988%_)))
                               (let* ((_%dir479012%_ _%$%hd478985479007%_)
                                      (_%rest479014%_ _%$%tl478986479009%_))
                                 (declare (not safe))
                                 (_%$%K478984479004%_
                                  _%rest479014%_
                                  _%dir479012%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else478982478996%_))))))))
                (_%add!478845%_
                 (lambda (_%mod478847%_)
                   (let* ((_%runtime?478849%_ (string? _%mod478847%_))
                          (_%id478851%_
                           (if _%runtime?478849%_
                               _%mod478847%_
                               (symbol->string
                                (##structure-ref
                                 _%mod478847%_
                                 '1
                                 gx#expander-context::t
                                 '#f)))))
                     (if (##structure-instance-of?
                          _%mod478847%_
                          'gx#module-context::t)
                         (let ((_%$%path478853478855%_
                                (let ()
                                  (##fast-call
                                   gx#module-source-path
                                   _%mod478847%_))))
                           (if _%$%path478853478855%_
                               (let ((_%path478857%_ _%$%path478853478855%_))
                                 (if (equal? (path-extension _%path478857%_)
                                             '".ssi")
                                     (let* ((_%owner478878%_
                                             (let* ((_%id478859%_
                                                     (##unchecked-structure-ref
                                                      _%mod478847%_
                                                      '1
                                                      '#f
                                                      '#f))
                                                    (_%id478866%_
                                                     (let ((_%val478863%_
                                                            _%id478859%_))
                                                       (if (symbol? _%val478863%_)
                                                           _%val478863%_
                                                           (begin
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (__raise-contract-violation
                        'gerbil/compiler/driver
                        '(symbol? val)
                        _%val478863%_))
                     '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (gxc#__module-file-id
                                                _%id478866%_)))
                                            (_%ssi478881%_
                                             (##string-append
                                              (let ()
                                                (##fast-call
                                                 gxc#module-id->path-string
                                                 _%owner478878%_))
                                              '".ssi"))
                                            (__tmp482143
                                             (path-expand
                                              _%ssi478881%_
                                              _%libdir478834%_)))
                                       (declare (not safe))
                                       (_%check-origin478843%_
                                        _%id478851%_
                                        _%path478857%_
                                        __tmp482143))
                                     '#!void))
                               '#f))
                         '#!void)
                     (if (let* ((_%h478889%_ _%seen478841%_)
                                (_%key478892%_ _%id478851%_)
                                (_%key478913%_
                                 (let ((_%owner478905%_ _%h478889%_)
                                       (_%candidate478907%_ _%key478892%_))
                                   _%candidate478907%_)))
                           (##fast-call __hash-get _%h478889%_ _%key478913%_))
                         '#!void
                         (begin
                           (let* ((_%h478920%_ _%seen478841%_)
                                  (_%key478923%_ _%id478851%_)
                                  (_%value478926%_ '#t)
                                  (_%key478948%_
                                   (let ((_%owner478940%_ _%h478920%_)
                                         (_%candidate478942%_ _%key478923%_))
                                     _%candidate478942%_))
                                  (_%value478958%_
                                   (let ((_%owner478950%_ _%h478920%_)
                                         (_%candidate478952%_ _%value478926%_))
                                     _%candidate478952%_)))
                             (##fast-call
                              __hash-put!
                              _%h478920%_
                              _%key478948%_
                              _%value478958%_))
                           (let* ((_%scm478960%_
                                   (let ()
                                     (declare (not safe))
                                     (_%resolve478844%_ _%id478851%_)))
                                  (_%core?478962%_
                                   (if _%separate?478835%_
                                       (string-prefix?
                                        '"gerbil/core"
                                        _%id478851%_)
                                       '#f))
                                  (_%source478970%_
                                   (if _%core?478962%_
                                       '#f
                                       (if (or _%runtime?478849%_
                                               (eq? _%ctx478833%_
                                                    _%mod478847%_)
                                               (not (gxc#file-empty?
                                                     _%scm478960%_)))
                                           _%scm478960%_
                                           '#f))))
                             (set! _%result478842%_
                                   (cons (cons _%id478851%_ _%source478970%_)
                                         _%result478842%_)))))))))
        (for-each _%add!478845%_ gxc#gerbil-runtime-modules)
        (for-each
         _%add!478845%_
         (let () (##fast-call gx#core-runtime-module-deps _%ctx478833%_)))
        (let () (declare (not safe)) (_%add!478845%_ _%ctx478833%_))
        (reverse! _%result478842%_))))
  (define gxc#file-empty?
    (lambda (_%path478831%_)
      (zero? (##file-info-size (file-info _%path478831%_ '#t)))))
  (define gxc#compile-top-module
    (lambda (_%ctx478745%_ _%opts478746%_)
      (let ((__tmp482144
             (lambda ()
               (let ((__tmp482145
                      (lambda ()
                        (let ((__tmp482147
                               (lambda ()
                                 (let ((__tmp482148
                                        (lambda ()
                                          (let ((__tmp482150
                                                 (lambda ()
                                                   (let ((__tmp482152
                                                          (lambda ()
                                                            (let ((__tmp482154
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda ()
                             (let ((__tmp482156
                                    (lambda ()
                                      (letrec* ((_%method-modules478756%_
                                                 (if (eq? (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#current-compilation-target))
                                                          'C)
                                                     (if gxc#hybrid-hosts?
                                                         (if (let ()
                                                               (##fast-call
                                                                pgetq__0
                                                                'portable:
                                                                _%opts478746%_))
                                                             '#f
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (make-hash-table-eq)))
                 '#f)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f))
                                                (_%source-records478767%_
                                                 (begin
                                                   (let ((__tmp482157
                                                          (##structure-ref
                                                           _%ctx478745%_
                                                           '1
                                                           gx#expander-context::t
                                                           '#f)))
                                                     (declare (not safe))
                                                     (gxc#verbose
                                                      '"compile "
                                                      __tmp482157))
                                                   (let ((__tmp482158
                                                          (lambda ()
                                                            (let ((__tmp482159
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gxc#current-compile-optimize))))
                      (##fast-call
                       gxc#optimize!__%
                       _%ctx478745%_
                       __tmp482159
                       _%method-modules478756%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      with-lock
                                                      gxc#+driver-mutex+
                                                      __tmp482158)))))
                                        (gxc#collect-bindings _%ctx478745%_)
                                        (gxc#compile-runtime-code
                                         _%ctx478745%_
                                         _%method-modules478756%_)
                                        (let ((_%path478769%_
                                               (gxc#compile-output-file
                                                _%ctx478745%_
                                                '#f
                                                '".ssxi")))
                                          (let* ((_%h478777%_
                                                  gxc#compiled-ssxi-sources)
                                                 (_%key478780%_
                                                  (path-expand _%path478769%_))
                                                 (_%key478801%_
                                                  (let ((_%owner478793%_
                                                         _%h478777%_)
                                                        (_%candidate478795%_
                                                         _%key478780%_))
                                                    _%candidate478795%_)))
                                            (##fast-call
                                             __hash-remove!
                                             _%h478777%_
                                             _%key478801%_))
                                          (let* ((_%path478803%_
                                                  _%path478769%_)
                                                 (_%path478810%_
                                                  (let ((_%val478807%_
                                                         _%path478803%_))
                                                    _%val478807%_)))
                                            (gxc#__remove-output-file
                                             _%path478810%_)))
                                        (gxc#compile-meta-code _%ctx478745%_)
                                        (let* ((_%ctx478816%_ _%ctx478745%_)
                                               (_%records478819%_
                                                (cons 'begin
                                                      (cons (let ((__tmp482160
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##structure-ref
                            _%ctx478745%_
                            '11
                            gx#module-context::t
                            '#f)))
                      (##fast-call gxc#apply-generate-ssxi __tmp482160))
                    _%source-records478767%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%ctx478823%_ _%ctx478816%_))
                                          (gxc#__compile-ssxi-code
                                           _%ctx478823%_
                                           _%records478819%_)))))
                                   (__tmp482155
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
                                       absent-value))))
                               (##fast-call
                                call-with-parameters__1
                                __tmp482156
                                gxc#current-compile-runtime-names
                                __tmp482155))))
                          (__tmp482153
                           (if (eq? (let ()
                                      (declare (not safe))
                                      (gx#current-compilation-target))
                                    'C)
                               (let ()
                                 (declare (not safe))
                                 (make-hash-table-eq))
                               '#f)))
                      (##fast-call
                       call-with-parameters__1
                       __tmp482154
                       gxc#current-compile-keyword-entries
                       __tmp482153))))
                 (__tmp482151
                  (let () (declare (not safe)) (make-hash-table-eq))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      call-with-parameters__1
                                                      __tmp482152
                                                      gxc#current-compile-runtime-sections
                                                      __tmp482151))))
                                                (__tmp482149
                                                 (let ((__obj482010
                                                        (##structure
                                                         gxc#symbol-table::t
                                                         '#f
                                                         '#f
                                                         '#f
                                                         '#f)))
                                                   (let ()
                                                     (##fast-call
                                                      gxc#symbol-table:::init!
                                                      __obj482010))
                                                   __obj482010)))
                                            (##fast-call
                                             call-with-parameters__1
                                             __tmp482150
                                             gxc#current-compile-symbol-table
                                             __tmp482149)))))
                                   (##fast-call
                                    call-with-parameters__1
                                    __tmp482148
                                    gx#current-expander-marks
                                    '()))))
                              (__tmp482146
                               (if (let ()
                                     (declare (not safe))
                                     (gxc#current-compile-optimize))
                                   (let ()
                                     (declare (not safe))
                                     (gxc#current-compile-optimizer-info))
                                   (let ((__obj482011
                                          (##structure
                                           gxc#optimizer-info::t
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f)))
                                     (let ()
                                       (##fast-call
                                        gxc#optimizer-info:::init!
                                        __obj482011))
                                     __obj482011))))
                          (##fast-call
                           call-with-parameters__1
                           __tmp482147
                           gxc#current-compile-optimizer-info
                           __tmp482146)))))
                 (##fast-call
                  call-with-parameters__1
                  __tmp482145
                  gx#current-expander-phi
                  '0)))))
        (##fast-call
         call-with-parameters__1
         __tmp482144
         gx#current-expander-context
         _%ctx478745%_))))
  (define gxc#collect-bindings
    (lambda (_%ctx478743%_)
      (let ((__tmp482161
             (##structure-ref _%ctx478743%_ '11 gx#module-context::t '#f)))
        (##fast-call gxc#apply-collect-bindings __tmp482161))))
  (define gxc#hybrid-hosts?
    (not (let ((__tmp482164
                (lambda (_%arg478735%_)
                  (let ((_%$e478737%_
                         (equal? _%arg478735%_ '"--disable-single-host")))
                    (if _%$e478737%_
                        _%$e478737%_
                        (let ((_%$e478740%_
                               (equal? _%arg478735%_ '"--enable-single-host")))
                          (if _%$e478740%_
                              _%$e478740%_
                              (##string-prefix?
                               '"--enable-single-host="
                               _%arg478735%_)))))))
               (__tmp482162
                (let ((__tmp482163 (configure-command-string)))
                  (##fast-call __string-split __tmp482163 '#\'))))
           (##fast-call find __tmp482164 __tmp482162))))
  (define gxc#single-entry-module?
    (lambda (_%ctx478687%_)
      (let _%lp478689%_ ((_%rest478691%_
                          (##structure-ref
                           _%ctx478687%_
                           '9
                           gx#module-context::t
                           '#f))
                         (_%entry478692%_ '#f))
        (let* ((_%$%rest478693478701%_ _%rest478691%_)
               (_%$%else478695478709%_ (lambda () '#t))
               (_%$%K478697478723%_
                (lambda (_%rest478712%_ _%out478713%_)
                  (let ((_%bind478715%_
                         (if (fxzero? (##direct-structure-ref
                                       _%out478713%_
                                       '3
                                       gx#module-export::t
                                       '#f))
                             (let ()
                               (##fast-call
                                gx#core-resolve-module-export
                                _%out478713%_))
                             '#f)))
                    (if (and (##structure-instance-of?
                              _%bind478715%_
                              'gx#module-binding::t)
                             (eq? _%ctx478687%_
                                  (##unchecked-structure-ref
                                   _%bind478715%_
                                   '8
                                   '#f
                                   '#f)))
                        (if (or (not _%entry478692%_)
                                (eq? _%entry478692%_ _%bind478715%_))
                            (let ()
                              (declare (not safe))
                              (_%lp478689%_ _%rest478712%_ _%bind478715%_))
                            '#f)
                        (let ()
                          (declare (not safe))
                          (_%lp478689%_ _%rest478712%_ _%entry478692%_)))))))
          (if (pair? _%$%rest478693478701%_)
              (let ((_%$%hd478698478726%_ (##car _%$%rest478693478701%_))
                    (_%$%tl478699478728%_ (##cdr _%$%rest478693478701%_)))
                (let* ((_%out478731%_ _%$%hd478698478726%_)
                       (_%rest478733%_ _%$%tl478699478728%_))
                  (declare (not safe))
                  (_%$%K478697478723%_ _%rest478733%_ _%out478731%_)))
              (let () (declare (not safe)) (_%$%else478695478709%_)))))))
  (define gxc#compile-runtime-code
    (lambda (_%ctx478515%_ _%method-modules478516%_)
      (letrec ((_%compile1478518%_
                (lambda (_%ctx478626%_)
                  (let* ((_%code478628%_
                          (##structure-ref
                           _%ctx478626%_
                           '11
                           gx#module-context::t
                           '#f))
                         (_%rtm478632%_
                          (let ((_%idstr478630%_
                                 (let ((__tmp482165
                                        (##structure-ref
                                         _%ctx478626%_
                                         '1
                                         gx#expander-context::t
                                         '#f)))
                                   (##fast-call
                                    gxc#module-id->path-string
                                    __tmp482165))))
                            (##string-append _%idstr478630%_ '"~0")))
                         (_%rtc?478634%_
                          (let ()
                            (##fast-call
                             gxc#apply-find-runtime-code
                             _%code478628%_))))
                    (if _%rtc?478634%_
                        (let* ((_%h478647%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-runtime-sections)))
                               (_%key478650%_ _%ctx478626%_)
                               (_%value478653%_ _%rtm478632%_))
                          (if (##structure-instance-of?
                               _%h478647%_
                               'Table::template::t)
                              (let* ((_%key478675%_
                                      (let ((_%owner478667%_ _%h478647%_)
                                            (_%candidate478669%_
                                             _%key478650%_))
                                        ((let* ((_%obj478672%_ _%owner478667%_)
                                                (__method482012
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%obj478672%_
                                                    '|[:0:]#Table::check-argument-0|))))
                                           (if __method482012
                                               (let ()
                                                 (declare (not safe))
                                                 (__method482012
                                                  _%obj478672%_))
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Missing method"
                                                          _%obj478672%_
                                                          '|[:0:]#Table::check-argument-0|))
                                                 '#!void)))
                                         _%candidate478669%_)))
                                     (_%value478685%_
                                      (let ((_%owner478677%_ _%h478647%_)
                                            (_%candidate478679%_
                                             _%value478653%_))
                                        ((let* ((_%obj478682%_ _%owner478677%_)
                                                (__method482013
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%obj478682%_
                                                    '|[:0:]#Table::check-argument-1|))))
                                           (if __method482013
                                               (let ()
                                                 (declare (not safe))
                                                 (__method482013
                                                  _%obj478682%_))
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Missing method"
                                                          _%obj478682%_
                                                          '|[:0:]#Table::check-argument-1|))
                                                 '#!void)))
                                         _%candidate478679%_))))
                                (##fast-call
                                 __hash-put!
                                 _%h478647%_
                                 _%key478675%_
                                 _%value478685%_))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/compiler/driver
                                   '(Table::template? h)
                                   _%h478647%_))
                                '#!void)))
                        '#!void)
                    (let ((__tmp482166 (if _%rtc?478634%_ _%rtm478632%_ '#f)))
                      (declare (not safe))
                      (_%generate-runtime-code478519%_
                       _%ctx478626%_
                       _%code478628%_
                       __tmp482166)))))
               (_%generate-runtime-code478519%_
                (lambda (_%ctx478526%_ _%code478527%_ _%rtm478528%_)
                  (let* ((_%runtime-code?478530%_ (if _%rtm478528%_ '#t '#f))
                         (_%lifts478532%_ (box '()))
                         (_%runtime-code478539%_
                          (if _%runtime-code?478530%_
                              (let ((__tmp482167
                                     (lambda ()
                                       (let ((__tmp482168
                                              (lambda ()
                                                (let ((__tmp482169
                                                       (lambda ()
                                                         (let ((__tmp482171
                                                                (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp482173
                                 (lambda ()
                                   (let ()
                                     (##fast-call
                                      gxc#apply-generate-runtime
                                      _%code478527%_))))
                                (__tmp482172
                                 (if (let ()
                                       (declare (not safe))
                                       (gxc#current-compile-optimize))
                                     (if (let ()
                                           (declare (not safe))
                                           (gxc#current-compile-fast-call))
                                         (if (eq? (let ()
                                                    (declare (not safe))
                                                    (gx#current-compilation-target))
                                                  'C)
                                             (##structure-ref
                                              (let ()
                                                (declare (not safe))
                                                (gxc#current-compile-optimizer-info))
                                              '8
                                              gxc#optimizer-info::t
                                              '#f)
                                             '#f)
                                         '#f)
                                     '#f)))
                            (##fast-call
                             call-with-parameters__1
                             __tmp482173
                             gxc#current-compile-fixed-entries
                             __tmp482172))))
                       (__tmp482170
                        (let () (declare (not safe)) (make-hash-table-eq))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp482171
                    gxc#current-compile-marks
                    __tmp482170)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   call-with-parameters__1
                                                   __tmp482169
                                                   gxc#current-compile-lift
                                                   _%lifts478532%_)))))
                                         (##fast-call
                                          call-with-parameters__1
                                          __tmp482168
                                          gx#current-expander-phi
                                          '0)))))
                                (##fast-call
                                 call-with-parameters__1
                                 __tmp482167
                                 gx#current-expander-context
                                 _%ctx478526%_))
                              '#f))
                         (_%runtime-code478541%_
                          (if _%runtime-code?478530%_
                              (if (null? (unbox _%lifts478532%_))
                                  _%runtime-code478539%_
                                  (cons 'begin
                                        (##append
                                         (reverse (unbox _%lifts478532%_))
                                         (cons _%runtime-code478539%_ '()))))
                              '#f))
                         (_%loader-code478544%_
                          (let ((__tmp482174
                                 (lambda ()
                                   (let ()
                                     (##fast-call
                                      gxc#apply-generate-loader
                                      _%code478527%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp482174
                             gx#current-expander-context
                             _%ctx478526%_)))
                         (_%loader-code478546%_
                          (cons 'begin
                                (cons _%loader-code478544%_
                                      (cons (if _%runtime-code?478530%_
                                                (cons 'load-module
                                                      (cons _%rtm478528%_ '()))
                                                '(begin))
                                            '()))))
                         (_%scm0478548%_
                          (gxc#compile-output-file _%ctx478526%_ '0 '".scm"))
                         (_%scmrt478550%_
                          (gxc#compile-output-file _%ctx478526%_ '#f '".scm"))
                         (_%scms478552%_
                          (gxc#compile-static-output-file _%ctx478526%_)))
                    (if _%runtime-code?478530%_
                        (gxc#compile-scm-file__0
                         _%scm0478548%_
                         (if (and _%method-modules478516%_
                                  (if (let* ((_%h478573%_
                                              _%method-modules478516%_)
                                             (_%key478576%_ _%ctx478526%_))
                                        (if (##structure-instance-of?
                                             _%h478573%_
                                             'Table::template::t)
                                            (let ((_%key478597%_
                                                   (let ((_%owner478589%_
                                                          _%h478573%_)
                                                         (_%candidate478591%_
                                                          _%key478576%_))
                                                     ((let* ((_%obj478594%_
                                                              _%owner478589%_)
                                                             (__method482014
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         method-ref
                         _%obj478594%_
                         '|[:0:]#Table::check-argument-0|))))
                (if __method482014
                    (let ()
                      (declare (not safe))
                      (__method482014 _%obj478594%_))
                    (begin
                      (let ()
                        (declare (not safe))
                        (error '"Missing method"
                               _%obj478594%_
                               '|[:0:]#Table::check-argument-0|))
                      '#!void)))
              _%candidate478591%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               __hash-get
                                               _%h478573%_
                                               _%key478597%_))
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (__raise-contract-violation
                                                 'gerbil/compiler/driver
                                                 '(Table::template? h)
                                                 _%h478573%_))
                                              '#!void)))
                                      '#f
                                      (gxc#single-entry-module?
                                       _%ctx478526%_)))
                             (cons 'begin
                                   (cons '(##meta-info
                                           cc-options
                                           "-D___SINGLE_HOST -D___SINGLE_HOST_LIMIT=4096")
                                         (cons _%runtime-code478541%_ '())))
                             _%runtime-code478541%_))
                        '#!void)
                    (let ((__tmp482175
                           (lambda ()
                             (let ((__tmp482176
                                    (lambda ()
                                      (gxc#compile-scm-file__0
                                       _%scmrt478550%_
                                       _%loader-code478546%_))))
                               (##fast-call
                                call-with-parameters__1
                                __tmp482176
                                gxc#current-compile-debug
                                '#f)))))
                      (##fast-call
                       call-with-parameters__1
                       __tmp482175
                       gxc#current-compile-gsc-options
                       '#f))
                    (let* ((_%path478601%_ _%scms478552%_)
                           (_%write-file478606%_
                            (lambda (_%tmp478604%_)
                              (if _%runtime-code?478530%_
                                  (copy-file _%scm0478548%_ _%tmp478604%_)
                                  (##call-with-output-file
                                   _%tmp478604%_
                                   void))))
                           (_%path478613%_
                            (let ((_%val478610%_ _%path478601%_))
                              _%val478610%_))
                           (_%write-file478622%_
                            (let ((_%val478619%_ _%write-file478606%_))
                              _%val478619%_)))
                      (gxc#__replace-output-file
                       _%path478613%_
                       _%write-file478622%_))
                    (gxc#collect-compile-output! _%scms478552%_)))))
        (let ((_%all-modules478521%_
               (cons _%ctx478515%_ (gxc#lift-nested-modules _%ctx478515%_))))
          (for-each
           (lambda (_%ctx478523%_)
             (let ((__tmp482177
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (_%compile1478518%_ _%ctx478523%_)))))
               (##fast-call
                call-with-parameters__1
                __tmp482177
                gxc#current-compile-decls
                '())))
           _%all-modules478521%_)))))
  (define gxc#compile-meta-code
    (lambda (_%ctx478372%_)
      (letrec ((_%compile-ssi478374%_
                (lambda (_%code478444%_)
                  (let* ((_%path478446%_
                          (gxc#compile-output-file _%ctx478372%_ '#f '".ssi"))
                         (_%prelude478458%_
                          (let* ((_%super478448%_
                                  (##structure-ref
                                   _%ctx478372%_
                                   '3
                                   gx#phi-context::t
                                   '#f))
                                 (_%$e478450%_
                                  (##structure-ref
                                   _%super478448%_
                                   '1
                                   gx#expander-context::t
                                   '#f)))
                            (if _%$e478450%_
                                (let ()
                                  (declare (not safe))
                                  (make-symbol__1 '":" _%$e478450%_))
                                ':<root>)))
                         (_%ns478460%_
                          (##structure-ref
                           _%ctx478372%_
                           '6
                           gx#module-context::t
                           '#f))
                         (_%idstr478462%_
                          (symbol->string
                           (##structure-ref
                            _%ctx478372%_
                            '1
                            gx#expander-context::t
                            '#f)))
                         (_%pkg478470%_
                          (let ((_%$e478464%_
                                 (let ()
                                   (##fast-call
                                    string-rindex__0
                                    _%idstr478462%_
                                    '#\/))))
                            (if _%$e478464%_
                                (let ((_%x478467%_ _%$e478464%_))
                                  (##string->symbol
                                   (substring _%idstr478462%_ '0 _%x478467%_)))
                                '#f)))
                         (_%rt478511%_
                          (let* ((_%h478485%_
                                  (let ()
                                    (declare (not safe))
                                    (gxc#current-compile-runtime-sections)))
                                 (_%key478488%_ _%ctx478372%_))
                            (if (##structure-instance-of?
                                 _%h478485%_
                                 'Table::template::t)
                                (let ((_%key478509%_
                                       (let ((_%owner478501%_ _%h478485%_)
                                             (_%candidate478503%_
                                              _%key478488%_))
                                         ((let* ((_%obj478506%_
                                                  _%owner478501%_)
                                                 (__method482015
                                                  (let ()
                                                    (##fast-call
                                                     method-ref
                                                     _%obj478506%_
                                                     '|[:0:]#Table::check-argument-0|))))
                                            (if __method482015
                                                (let ()
                                                  (declare (not safe))
                                                  (__method482015
                                                   _%obj478506%_))
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"Missing method"
                                                           _%obj478506%_
                                                           '|[:0:]#Table::check-argument-0|))
                                                  '#!void)))
                                          _%candidate478503%_))))
                                  (##fast-call
                                   __hash-get
                                   _%h478485%_
                                   _%key478509%_))
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (__raise-contract-violation
                                     'gerbil/compiler/driver
                                     '(Table::template? h)
                                     _%h478485%_))
                                  '#!void)))))
                    (let ()
                      (declare (not safe))
                      (gxc#verbose '"compile " _%path478446%_))
                    (gxc#with-output-to-scheme-file
                     _%path478446%_
                     (lambda ()
                       (let ()
                         (declare (not safe))
                         (displayln '"prelude:" '" " _%prelude478458%_))
                       (if _%pkg478470%_
                           (let ()
                             (declare (not safe))
                             (displayln '"package:" '" " _%pkg478470%_))
                           '#!void)
                       (let ()
                         (declare (not safe))
                         (displayln '"namespace:" '" " _%ns478460%_))
                       (newline)
                       (pretty-print _%code478444%_)
                       (if _%rt478511%_
                           (pretty-print
                            (cons '%#call
                                  (cons (cons '%#ref (cons 'load-module '()))
                                        (cons (cons '%#quote
                                                    (cons _%rt478511%_ '()))
                                              '()))))
                           '#!void))))))
               (_%compile-phi478375%_
                (lambda (_%part478380%_)
                  (let* ((_%$%part478381478394%_ _%part478380%_)
                         (_%$%E478383478398%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%part478381478394%_
                                     '([phi-ctx phi n code])))
                            '#!void))
                         (_%$%K478384478413%_
                          (lambda (_%code478401%_
                                   _%n478402%_
                                   _%phi478403%_
                                   _%phi-ctx478404%_)
                            (let ((_%code478408%_
                                   (let ((__tmp482178
                                          (lambda ()
                                            (let ((__tmp482179
                                                   (lambda ()
                                                     (let ((__tmp482180
                                                            (gxc#native-phase-section?)))
                                                       (##fast-call
                                                        gxc#generate-runtime-phi__%
                                                        _%code478401%_
                                                        __tmp482180)))))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp482179
                                               gx#current-expander-phi
                                               _%phi478403%_)))))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp482178
                                      gx#current-expander-context
                                      _%phi-ctx478404%_)))
                                  (_%types?478409%_ (string? _%n478402%_)))
                              (if _%types?478409%_
                                  (let ((__tmp482182
                                         (lambda ()
                                           (let ((__tmp482183
                                                  (lambda ()
                                                    (gxc#compile-scm-file__%
                                                     (gxc#compile-output-file
                                                      _%phi-ctx478404%_
                                                      _%n478402%_
                                                      '".scm")
                                                     _%code478408%_
                                                     '#t
                                                     '#f))))
                                             (##fast-call
                                              call-with-parameters__1
                                              __tmp482183
                                              gxc#current-compile-debug
                                              '#f))))
                                        (__tmp482181
                                         (cons '"-target"
                                               (cons (symbol->string
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#current-compilation-target)))
                                                     '()))))
                                    (##fast-call
                                     call-with-parameters__1
                                     __tmp482182
                                     gxc#current-compile-gsc-options
                                     __tmp482181))
                                  (gxc#compile-scm-file__1
                                   (gxc#compile-output-file
                                    _%ctx478372%_
                                    _%n478402%_
                                    '".scm")
                                   _%code478408%_
                                   '#t))))))
                    (if (pair? _%$%part478381478394%_)
                        (let ((_%$%hd478385478416%_
                               (##car _%$%part478381478394%_))
                              (_%$%tl478386478418%_
                               (##cdr _%$%part478381478394%_)))
                          (let ((_%phi-ctx478421%_ _%$%hd478385478416%_))
                            (if (pair? _%$%tl478386478418%_)
                                (let ((_%$%hd478387478423%_
                                       (##car _%$%tl478386478418%_))
                                      (_%$%tl478388478425%_
                                       (##cdr _%$%tl478386478418%_)))
                                  (let ((_%phi478428%_ _%$%hd478387478423%_))
                                    (if (pair? _%$%tl478388478425%_)
                                        (let ((_%$%hd478389478430%_
                                               (##car _%$%tl478388478425%_))
                                              (_%$%tl478390478432%_
                                               (##cdr _%$%tl478388478425%_)))
                                          (let ((_%n478435%_
                                                 _%$%hd478389478430%_))
                                            (if (pair? _%$%tl478390478432%_)
                                                (let ((_%$%hd478391478437%_
                                                       (##car _%$%tl478390478432%_))
                                                      (_%$%tl478392478439%_
                                                       (##cdr _%$%tl478390478432%_)))
                                                  (let ((_%code478442%_
                                                         _%$%hd478391478437%_))
                                                    (if (null? _%$%tl478392478439%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K478384478413%_
                                                           _%code478442%_
                                                           _%n478435%_
                                                           _%phi478428%_
                                                           _%phi-ctx478421%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%E478383478398%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%E478383478398%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E478383478398%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E478383478398%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%E478383478398%_)))))))
        (let ((_g482184_ (gxc#generate-meta-code _%ctx478372%_)))
          (begin
            #!void
            (let ((_%ssi-code478377%_ (##values-ref _g482184_ 0))
                  (_%phi-code478378%_ (##values-ref _g482184_ 1)))
              (begin
                (let ()
                  (declare (not safe))
                  (_%compile-ssi478374%_ _%ssi-code478377%_))
                (for-each _%compile-phi478375%_ _%phi-code478378%_))))))))
  (define gxc#__compile-ssxi-code
    (lambda (_%ctx478252%_ _%records478253%_)
      (let* ((_%ctx478262%_ _%ctx478252%_)
             (_%path478274%_
              (gxc#compile-output-file _%ctx478262%_ '#f '".ssxi")))
        (let () (declare (not safe)) (gxc#verbose '"compile " _%path478274%_))
        (let* ((_%path478276%_ _%path478274%_)
               (_%write-file478308%_
                (lambda (_%tmp478279%_)
                  (##call-with-output-file
                   (cons 'path: (cons _%tmp478279%_ gxc#scheme-file-settings))
                   (lambda (_%port478281%_)
                     (let* ((_%id478290%_
                             (##unchecked-structure-ref
                              _%ctx478262%_
                              '1
                              '#f
                              '#f))
                            (_%records478293%_ _%records478253%_)
                            (_%port478296%_ _%port478281%_)
                            (_%id478300%_ _%id478290%_))
                       (##fast-call
                        gxc#__write-ssxi
                        _%id478300%_
                        _%records478293%_
                        _%port478296%_))))))
               (_%path478315%_
                (let ((_%val478312%_ _%path478276%_)) _%val478312%_))
               (_%write-file478323%_
                (let ((_%val478320%_ _%write-file478308%_)) _%val478320%_)))
          (gxc#__replace-output-file _%path478315%_ _%write-file478323%_))
        (let* ((_%h478332%_ gxc#compiled-ssxi-sources)
               (_%key478335%_ (path-expand _%path478274%_))
               (_%value478338%_ _%ctx478262%_)
               (_%key478360%_
                (let ((_%owner478352%_ _%h478332%_)
                      (_%candidate478354%_ _%key478335%_))
                  _%candidate478354%_))
               (_%value478370%_
                (let ((_%owner478362%_ _%h478332%_)
                      (_%candidate478364%_ _%value478338%_))
                  _%candidate478364%_)))
          (##fast-call __hash-put! _%h478332%_ _%key478360%_ _%value478370%_))
        (gxc#collect-compile-output! _%path478274%_))))
  (define gxc#compile-ssxi-code
    (lambda (_%ctx478230%_ _%records478231%_)
      (let ((_%ctx478240%_ _%ctx478230%_))
        (gxc#__compile-ssxi-code _%ctx478240%_ _%records478231%_))))
  (define gxc#generate-meta-code
    (lambda (_%ctx478197%_)
      (let* ((_%state478199%_
              (let ((__obj482016
                     (##structure gxc#meta-state::t '#f '#f '#f '#f)))
                (let ()
                  (##fast-call
                   gxc#meta-state:::init!
                   __obj482016
                   _%ctx478197%_))
                __obj482016))
             (_%ssi-code478227%_
              (let* ((_%state478203%_ _%state478199%_)
                     (_%generate478207%_
                      (lambda ()
                        (let ((__tmp482185
                               (##structure-ref
                                _%ctx478197%_
                                '11
                                gx#module-context::t
                                '#f)))
                          (##fast-call
                           gxc#apply-generate-meta__%
                           '#f
                           _%state478199%_
                           __tmp482185))))
                     (_%state478214%_
                      (let ((_%val478211%_ _%state478203%_)) _%val478211%_))
                     (_%generate478223%_
                      (let ((_%val478220%_ _%generate478207%_))
                        _%val478220%_)))
                (##fast-call
                 gxc#__generate-meta-type-section
                 _%state478214%_
                 _%generate478223%_))))
        (values _%ssi-code478227%_
                (let () (##fast-call gxc#meta-state-end! _%state478199%_))))))
  (define gxc#lift-nested-modules
    (lambda (_%ctx478193%_)
      (let ((_%modules478195%_ (box '())))
        (let ((__tmp482186
               (##structure-ref _%ctx478193%_ '11 gx#module-context::t '#f)))
          (##fast-call
           gxc#apply-lift-modules__%
           '#f
           _%modules478195%_
           __tmp482186))
        (reverse (unbox _%modules478195%_)))))
  (define gxc#compile-scm-file__%
    (lambda (_%path478152%_ _%code478153%_ _%phi?478154%_ _%inline?478155%_)
      (let () (declare (not safe)) (gxc#verbose '"compile " _%path478152%_))
      (gxc#with-output-to-scheme-file
       _%path478152%_
       (lambda ()
         (pretty-print
          (cons 'declare
                (cons '(block)
                      (cons '(standard-bindings)
                            (cons '(extended-bindings)
                                  (if _%inline?478155%_
                                      '((inlining-limit 200))
                                      '()))))))
         (pretty-print _%code478153%_)))
      (if (or (let ()
                (declare (not safe))
                (gxc#current-compile-native-job-collector))
              (let () (declare (not safe)) (gxc#current-compile-invoke-gsc)))
          (let* ((_%job478161%_
                  (gxc#make-native-compile-job _%path478152%_ _%phi?478154%_))
                 (_%$e478163%_
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-native-job-collector))))
            (if _%$e478163%_
                (_%$e478163%_ _%job478161%_)
                (if (let ()
                      (declare (not safe))
                      (gxc#current-compile-parallel))
                    (gxc#queue-native-compile-job! _%job478161%_)
                    (gxc#execute-native-compile-job!__0 _%job478161%_))))
          '#!void)))
  (define gxc#compile-scm-file__0
    (lambda (_%path478175%_ _%code478176%_)
      (let* ((_%phi?478178%_ '#f) (_%inline?478180%_ _%phi?478178%_))
        (gxc#compile-scm-file__%
         _%path478175%_
         _%code478176%_
         _%phi?478178%_
         _%inline?478180%_))))
  (define gxc#compile-scm-file__1
    (lambda (_%path478182%_ _%code478183%_ _%phi?478184%_)
      (let ((_%inline?478186%_ _%phi?478184%_))
        (gxc#compile-scm-file__%
         _%path478182%_
         _%code478183%_
         _%phi?478184%_
         _%inline?478186%_))))
  (define gxc#compile-scm-file
    (lambda (_g482187_
             _g482188_
             #!optional
             (_g482189_ '#!missing-argument)
             (_g482190_ '#!missing-argument))
      (cond ((##eq? _g482189_ '#!missing-argument)
             (gxc#compile-scm-file__0 _g482187_ _g482188_))
            ((##eq? _g482190_ '#!missing-argument)
             (gxc#compile-scm-file__1 _g482187_ _g482188_ _g482189_))
            (else
             (gxc#compile-scm-file__%
              _g482187_
              _g482188_
              _g482189_
              _g482190_)))))
  (define gxc#gsc-link-options__%
    (lambda (_%phi?478053%_)
      (let _%lp478055%_ ((_%rest478057%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-gsc-options)))
                         (_%opts478058%_ '()))
        (let* ((_%$%rest478059478079%_ _%rest478057%_)
               (_%$%else478063478087%_
                (lambda ()
                  (if (let () (declare (not safe)) (gxc#current-compile-debug))
                      (cons '"-debug-source"
                            (cons '"-track-scheme" (reverse _%opts478058%_)))
                      (reverse _%opts478058%_)))))
          (let ((_%$%K478073478130%_
                 (lambda (_%rest478128%_)
                   (let ()
                     (declare (not safe))
                     (_%lp478055%_ _%rest478128%_ _%opts478058%_))))
                (_%$%K478068478112%_
                 (lambda (_%rest478110%_)
                   (let ()
                     (declare (not safe))
                     (_%lp478055%_ _%rest478110%_ _%opts478058%_))))
                (_%$%K478065478094%_
                 (lambda (_%rest478091%_ _%opt478092%_)
                   (let ((__tmp482191 (cons _%opt478092%_ _%opts478058%_)))
                     (declare (not safe))
                     (_%lp478055%_ _%rest478091%_ __tmp482191)))))
            (if (pair? _%$%rest478059478079%_)
                (let ((_%$%tl478075478135%_ (##cdr _%$%rest478059478079%_))
                      (_%$%hd478074478133%_ (##car _%$%rest478059478079%_)))
                  (if (equal? _%$%hd478074478133%_ '"-cc-options")
                      (if (pair? _%$%tl478075478135%_)
                          (let* ((_%$%tl478077478138%_
                                  (##cdr _%$%tl478075478135%_))
                                 (_%rest478141%_ _%$%tl478077478138%_))
                            (declare (not safe))
                            (_%$%K478073478130%_ _%rest478141%_))
                          (let ((_%opt478102%_ _%$%hd478074478133%_)
                                (_%rest478104%_ _%$%tl478075478135%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K478065478094%_
                               _%rest478104%_
                               _%opt478102%_))))
                      (if (equal? _%$%hd478074478133%_ '"-ld-options")
                          (if (pair? _%$%tl478075478135%_)
                              (let* ((_%$%tl478072478120%_
                                      (##cdr _%$%tl478075478135%_))
                                     (_%rest478123%_ _%$%tl478072478120%_))
                                (declare (not safe))
                                (_%$%K478068478112%_ _%rest478123%_))
                              (let ((_%opt478102%_ _%$%hd478074478133%_)
                                    (_%rest478104%_ _%$%tl478075478135%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K478065478094%_
                                   _%rest478104%_
                                   _%opt478102%_))))
                          (let ((_%opt478102%_ _%$%hd478074478133%_)
                                (_%rest478104%_ _%$%tl478075478135%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K478065478094%_
                               _%rest478104%_
                               _%opt478102%_))))))
                (let () (declare (not safe)) (_%$%else478063478087%_))))))))
  (define gxc#gsc-link-options__0
    (lambda ()
      (let ((_%phi?478147%_ '#f)) (gxc#gsc-link-options__% _%phi?478147%_))))
  (define gxc#gsc-link-options
    (lambda (#!optional (_g482192_ '#!missing-argument))
      (cond ((##eq? _g482192_ '#!missing-argument) (gxc#gsc-link-options__0))
            (else (gxc#gsc-link-options__% _g482192_)))))
  (define gxc#native-phase-section?
    (lambda ()
      (if (eq? (let () (declare (not safe)) (gx#current-compilation-target))
               'C)
          (if (or (let ()
                    (declare (not safe))
                    (gxc#current-compile-native-job-collector))
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-invoke-gsc)))
              '#t
              '#f)
          '#f)))
  (define gxc#gsc-cc-options__%__%
    (lambda (_%@@keywords477899%_ _%$%static?477895477900%_ _%phi?477901%_)
      (let ((_%static?477903%_
             (if (eq? _%$%static?477895477900%_ absent-value)
                 '#f
                 _%$%static?477895477900%_)))
        (if _%phi?477901%_
            (if (let () (declare (not safe)) (gxc#current-compile-debug))
                (cons '"-cc-options" (cons '"-g" '()))
                '())
            (let _%lp477905%_ ((_%rest477907%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-gsc-options)))
                               (_%opts477908%_ '()))
              (let* ((_%$%rest477909477935%_ _%rest477907%_)
                     (_%$%else477914477943%_
                      (lambda ()
                        (if (let ()
                              (declare (not safe))
                              (gxc#current-compile-debug))
                            (cons '"-cc-options"
                                  (cons '"-g" (reverse! _%opts477908%_)))
                            (reverse! _%opts477908%_)))))
                (let ((_%$%K477929478006%_
                       (lambda (_%rest478003%_ _%opt478004%_)
                         (if _%static?477903%_
                             (let ((__tmp482193
                                    (cons _%opt478004%_
                                          (cons '"-cc-options"
                                                _%opts477908%_))))
                               (declare (not safe))
                               (_%lp477905%_ _%rest478003%_ __tmp482193))
                             (let ()
                               (declare (not safe))
                               (_%lp477905%_ _%rest478003%_ _%opts477908%_)))))
                      (_%$%K477924477983%_
                       (lambda (_%rest477980%_ _%opt477981%_)
                         (let ((__tmp482194
                                (cons _%opt477981%_
                                      (cons '"-cc-options" _%opts477908%_))))
                           (declare (not safe))
                           (_%lp477905%_ _%rest477980%_ __tmp482194))))
                      (_%$%K477919477963%_
                       (lambda (_%rest477961%_)
                         (let ()
                           (declare (not safe))
                           (_%lp477905%_ _%rest477961%_ _%opts477908%_))))
                      (_%$%K477916477949%_
                       (lambda (_%rest477947%_)
                         (let ()
                           (declare (not safe))
                           (_%lp477905%_ _%rest477947%_ _%opts477908%_)))))
                  (if (pair? _%$%rest477909477935%_)
                      (let ((_%$%tl477931478011%_
                             (##cdr _%$%rest477909477935%_))
                            (_%$%hd477930478009%_
                             (##car _%$%rest477909477935%_)))
                        (if (equal? _%$%hd477930478009%_ '"-cc-options")
                            (if (pair? _%$%tl477931478011%_)
                                (let ((_%$%tl477933478016%_
                                       (##cdr _%$%tl477931478011%_))
                                      (_%$%hd477932478014%_
                                       (##car _%$%tl477931478011%_)))
                                  (if (equal? _%$%hd477932478014%_ '"-Bstatic")
                                      (let ((_%opt478019%_
                                             _%$%hd477932478014%_)
                                            (_%rest478021%_
                                             _%$%tl477933478016%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K477929478006%_
                                           _%rest478021%_
                                           _%opt478019%_)))
                                      (let ((_%opt477996%_
                                             _%$%hd477932478014%_)
                                            (_%rest477998%_
                                             _%$%tl477933478016%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K477924477983%_
                                           _%rest477998%_
                                           _%opt477996%_)))))
                                (let ((_%rest477955%_ _%$%tl477931478011%_))
                                  (declare (not safe))
                                  (_%$%K477916477949%_ _%rest477955%_)))
                            (if (equal? _%$%hd477930478009%_ '"-ld-options")
                                (if (pair? _%$%tl477931478011%_)
                                    (let* ((_%$%tl477923477971%_
                                            (##cdr _%$%tl477931478011%_))
                                           (_%rest477974%_
                                            _%$%tl477923477971%_))
                                      (declare (not safe))
                                      (_%$%K477919477963%_ _%rest477974%_))
                                    (let ((_%rest477955%_
                                           _%$%tl477931478011%_))
                                      (declare (not safe))
                                      (_%$%K477916477949%_ _%rest477955%_)))
                                (let ((_%rest477955%_ _%$%tl477931478011%_))
                                  (declare (not safe))
                                  (_%$%K477916477949%_ _%rest477955%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%else477914477943%_))))))))))
  (define gxc#gsc-cc-options__%__0
    (lambda (_%@@keywords478026%_ _%$%static?477895478027%_)
      (let ((_%phi?478029%_ '#f))
        (gxc#gsc-cc-options__%__%
         _%@@keywords478026%_
         _%$%static?477895478027%_
         _%phi?478029%_))))
  (define gxc#gsc-cc-options__%
    (lambda (_g482195_ _g482196_ #!optional (_g482197_ '#!missing-argument))
      (cond ((##eq? _g482197_ '#!missing-argument)
             (gxc#gsc-cc-options__%__0 _g482195_ _g482196_))
            (else (gxc#gsc-cc-options__%__% _g482195_ _g482196_ _g482197_)))))
  (define gxc#gsc-cc-options__@
    (letrec ((_g482199_
              (lambda (_g482200_
                       #!optional
                       (_g482202_ '#!missing-argument)
                       #!rest
                       _g482201_)
                (if (##vector? _g482200_)
                    (let _g482203_ ((_g482205_ _g482202_) (_g482206_ #f))
                      (cond ((##not (##pair? _g482205_))
                             (##apply gxc#gsc-cc-options__%
                                      #f
                                      absent-value
                                      _g482202_))
                            ((##keyword? (##car _g482205_))
                             (let _g482204_ ((_g482205_ _g482205_)
                                             (_g482198_ absent-value))
                               (if (##pair? _g482205_)
                                   (let ((_g482207_ (##car _g482205_))
                                         (_g482208_ (##cdr _g482205_)))
                                     (cond ((##not (##pair? _g482208_))
                                            (##apply keyword-dispatch
                                                     _g482200_
                                                     _g482199_
                                                     _g482202_))
                                           ((and (##eq? _g482207_ 'static:)
                                                 (##eq? _g482198_
                                                        absent-value))
                                            (_g482204_
                                             (##cdr _g482208_)
                                             (##car _g482208_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g482200_
                                                     _g482199_
                                                     _g482202_))))
                                   (if _g482206_
                                       (begin
                                         (##set-cdr! _g482206_ '())
                                         (##apply gxc#gsc-cc-options__%
                                                  #f
                                                  _g482198_
                                                  _g482202_))
                                       (gxc#gsc-cc-options__% #f _g482198_)))))
                            ((or (##eq? (##car _g482205_) '#!key)
                                 (##eq? (##car _g482205_) '#!rest))
                             (##apply keyword-dispatch
                                      _g482200_
                                      _g482199_
                                      _g482202_))
                            (else (_g482203_ (##cdr _g482205_) _g482205_))))
                    (##apply gxc#gsc-cc-options__%
                             _g482200_
                             (symbolic-table-ref
                              _g482200_
                              'static:
                              absent-value)
                             (if (##eq? _g482202_ '#!missing-argument)
                                 _g482201_
                                 (##cons _g482202_ _g482201_)))))))
      _g482199_))
  (define gxc#gsc-cc-options
    (lambda _%$%args477896478045%_
      (gxc#gsc-cc-options__@ '#(static:) _%$%args477896478045%_)))
  (define gxc#gsc-ld-options__%__%
    (lambda (_%@@keywords477745%_ _%$%static?477741477746%_ _%phi?477747%_)
      (let ((_%static?477749%_
             (if (eq? _%$%static?477741477746%_ absent-value)
                 '#f
                 _%$%static?477741477746%_)))
        (if _%phi?477747%_
            '()
            (let _%lp477751%_ ((_%rest477753%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-gsc-options)))
                               (_%opts477754%_ '()))
              (let* ((_%$%rest477755477781%_ _%rest477753%_)
                     (_%$%else477760477789%_
                      (lambda () (reverse! _%opts477754%_))))
                (let ((_%$%K477775477852%_
                       (lambda (_%rest477849%_ _%opt477850%_)
                         (if _%static?477749%_
                             (let ((__tmp482209
                                    (cons _%opt477850%_
                                          (cons '"-ld-options"
                                                _%opts477754%_))))
                               (declare (not safe))
                               (_%lp477751%_ _%rest477849%_ __tmp482209))
                             (let ()
                               (declare (not safe))
                               (_%lp477751%_ _%rest477849%_ _%opts477754%_)))))
                      (_%$%K477770477829%_
                       (lambda (_%rest477826%_ _%opt477827%_)
                         (let ((__tmp482210
                                (cons _%opt477827%_
                                      (cons '"-ld-options" _%opts477754%_))))
                           (declare (not safe))
                           (_%lp477751%_ _%rest477826%_ __tmp482210))))
                      (_%$%K477765477809%_
                       (lambda (_%rest477807%_)
                         (let ()
                           (declare (not safe))
                           (_%lp477751%_ _%rest477807%_ _%opts477754%_))))
                      (_%$%K477762477795%_
                       (lambda (_%rest477793%_)
                         (let ()
                           (declare (not safe))
                           (_%lp477751%_ _%rest477793%_ _%opts477754%_)))))
                  (if (pair? _%$%rest477755477781%_)
                      (let ((_%$%tl477777477857%_
                             (##cdr _%$%rest477755477781%_))
                            (_%$%hd477776477855%_
                             (##car _%$%rest477755477781%_)))
                        (if (equal? _%$%hd477776477855%_ '"-ld-options")
                            (if (pair? _%$%tl477777477857%_)
                                (let ((_%$%tl477779477862%_
                                       (##cdr _%$%tl477777477857%_))
                                      (_%$%hd477778477860%_
                                       (##car _%$%tl477777477857%_)))
                                  (if (equal? _%$%hd477778477860%_ '"-static")
                                      (let ((_%opt477865%_
                                             _%$%hd477778477860%_)
                                            (_%rest477867%_
                                             _%$%tl477779477862%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K477775477852%_
                                           _%rest477867%_
                                           _%opt477865%_)))
                                      (let ((_%opt477842%_
                                             _%$%hd477778477860%_)
                                            (_%rest477844%_
                                             _%$%tl477779477862%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K477770477829%_
                                           _%rest477844%_
                                           _%opt477842%_)))))
                                (let ((_%rest477801%_ _%$%tl477777477857%_))
                                  (declare (not safe))
                                  (_%$%K477762477795%_ _%rest477801%_)))
                            (if (equal? _%$%hd477776477855%_ '"-cc-options")
                                (if (pair? _%$%tl477777477857%_)
                                    (let* ((_%$%tl477769477817%_
                                            (##cdr _%$%tl477777477857%_))
                                           (_%rest477820%_
                                            _%$%tl477769477817%_))
                                      (declare (not safe))
                                      (_%$%K477765477809%_ _%rest477820%_))
                                    (let ((_%rest477801%_
                                           _%$%tl477777477857%_))
                                      (declare (not safe))
                                      (_%$%K477762477795%_ _%rest477801%_)))
                                (let ((_%rest477801%_ _%$%tl477777477857%_))
                                  (declare (not safe))
                                  (_%$%K477762477795%_ _%rest477801%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%else477760477789%_))))))))))
  (define gxc#gsc-ld-options__%__0
    (lambda (_%@@keywords477872%_ _%$%static?477741477873%_)
      (let ((_%phi?477875%_ '#f))
        (gxc#gsc-ld-options__%__%
         _%@@keywords477872%_
         _%$%static?477741477873%_
         _%phi?477875%_))))
  (define gxc#gsc-ld-options__%
    (lambda (_g482211_ _g482212_ #!optional (_g482213_ '#!missing-argument))
      (cond ((##eq? _g482213_ '#!missing-argument)
             (gxc#gsc-ld-options__%__0 _g482211_ _g482212_))
            (else (gxc#gsc-ld-options__%__% _g482211_ _g482212_ _g482213_)))))
  (define gxc#gsc-ld-options__@
    (letrec ((_g482215_
              (lambda (_g482216_
                       #!optional
                       (_g482218_ '#!missing-argument)
                       #!rest
                       _g482217_)
                (if (##vector? _g482216_)
                    (let _g482219_ ((_g482221_ _g482218_) (_g482222_ #f))
                      (cond ((##not (##pair? _g482221_))
                             (##apply gxc#gsc-ld-options__%
                                      #f
                                      absent-value
                                      _g482218_))
                            ((##keyword? (##car _g482221_))
                             (let _g482220_ ((_g482221_ _g482221_)
                                             (_g482214_ absent-value))
                               (if (##pair? _g482221_)
                                   (let ((_g482223_ (##car _g482221_))
                                         (_g482224_ (##cdr _g482221_)))
                                     (cond ((##not (##pair? _g482224_))
                                            (##apply keyword-dispatch
                                                     _g482216_
                                                     _g482215_
                                                     _g482218_))
                                           ((and (##eq? _g482223_ 'static:)
                                                 (##eq? _g482214_
                                                        absent-value))
                                            (_g482220_
                                             (##cdr _g482224_)
                                             (##car _g482224_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g482216_
                                                     _g482215_
                                                     _g482218_))))
                                   (if _g482222_
                                       (begin
                                         (##set-cdr! _g482222_ '())
                                         (##apply gxc#gsc-ld-options__%
                                                  #f
                                                  _g482214_
                                                  _g482218_))
                                       (gxc#gsc-ld-options__% #f _g482214_)))))
                            ((or (##eq? (##car _g482221_) '#!key)
                                 (##eq? (##car _g482221_) '#!rest))
                             (##apply keyword-dispatch
                                      _g482216_
                                      _g482215_
                                      _g482218_))
                            (else (_g482219_ (##cdr _g482221_) _g482221_))))
                    (##apply gxc#gsc-ld-options__%
                             _g482216_
                             (symbolic-table-ref
                              _g482216_
                              'static:
                              absent-value)
                             (if (##eq? _g482218_ '#!missing-argument)
                                 _g482217_
                                 (##cons _g482218_ _g482217_)))))))
      _g482215_))
  (define gxc#gsc-ld-options
    (lambda _%$%args477742477891%_
      (gxc#gsc-ld-options__@ '#(static:) _%$%args477742477891%_)))
  (define gxc#gsc-static-include-options
    (lambda (_%staticdir477708%_)
      (let ((_%user-staticdir477710%_
             (path-expand
              (path-expand '"lib/static" (let () (##fast-call gerbil-path))))))
        (cons '"-cc-options"
              (cons (##string-append
                     '"-I "
                     (let* ((_%str477712%_ _%staticdir477708%_)
                            (_%str477719%_
                             (let ((_%val477716%_ _%str477712%_))
                               (if (string? _%val477716%_)
                                   _%val477716%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (__raise-contract-violation
                                        'gerbil/compiler/driver
                                        '(string? val)
                                        _%val477716%_))
                                     '#!void)))))
                       (gxc#__shell-quote _%str477719%_))
                     '" -I "
                     (let* ((_%str477727%_ _%user-staticdir477710%_)
                            (_%str477734%_
                             (let ((_%val477731%_ _%str477727%_))
                               _%val477731%_)))
                       (gxc#__shell-quote _%str477734%_)))
                    '())))))
  (define gxc#__shell-quote
    (lambda (_%str477685%_)
      (let ((_%str477694%_ _%str477685%_))
        (##string-append
         '"'"
         (##apply string-append
                  (map (lambda (_%c477706%_)
                         (if (eqv? _%c477706%_ '#\')
                             '"'\\''"
                             (string _%c477706%_)))
                       (##string->list _%str477694%_)))
         '"'"))))
  (define gxc#shell-quote
    (lambda (_%str477661%_)
      (let ((_%str477673%_
             (let ((_%val477670%_ _%str477661%_))
               (if (string? _%val477670%_)
                   _%val477670%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/compiler/driver.ss\"@1260.20-1260.23"
                        '(string? val)
                        _%val477670%_))
                     '#!void)))))
        (gxc#__shell-quote _%str477673%_))))
  (define gxc#gcc-ld-options
    (lambda ()
      (let _%lp477573%_ ((_%rest477575%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-gsc-options)))
                         (_%opts477576%_ '()))
        (let* ((_%$%rest477577477597%_ _%rest477575%_)
               (_%$%else477581477605%_ (lambda () _%opts477576%_)))
          (let ((_%$%K477591477648%_
                 (lambda (_%rest477646%_)
                   (let ()
                     (declare (not safe))
                     (_%lp477573%_ _%rest477646%_ _%opts477576%_))))
                (_%$%K477586477626%_
                 (lambda (_%rest477623%_ _%opt477624%_)
                   (let ((__tmp482225
                          (append _%opts477576%_
                                  (filter gxc#not-string-empty?
                                          (let ()
                                            (##fast-call
                                             string-split
                                             _%opt477624%_
                                             '#\space))))))
                     (declare (not safe))
                     (_%lp477573%_ _%rest477623%_ __tmp482225))))
                (_%$%K477583477611%_
                 (lambda (_%rest477609%_)
                   (let ()
                     (declare (not safe))
                     (_%lp477573%_ _%rest477609%_ _%opts477576%_)))))
            (if (pair? _%$%rest477577477597%_)
                (let ((_%$%tl477593477653%_ (##cdr _%$%rest477577477597%_))
                      (_%$%hd477592477651%_ (##car _%$%rest477577477597%_)))
                  (if (equal? _%$%hd477592477651%_ '"-cc-options")
                      (if (pair? _%$%tl477593477653%_)
                          (let* ((_%$%tl477595477656%_
                                  (##cdr _%$%tl477593477653%_))
                                 (_%rest477659%_ _%$%tl477595477656%_))
                            (declare (not safe))
                            (_%$%K477591477648%_ _%rest477659%_))
                          (let ((_%rest477617%_ _%$%tl477593477653%_))
                            (declare (not safe))
                            (_%$%K477583477611%_ _%rest477617%_)))
                      (if (equal? _%$%hd477592477651%_ '"-ld-options")
                          (if (pair? _%$%tl477593477653%_)
                              (let ((_%$%tl477590477636%_
                                     (##cdr _%$%tl477593477653%_))
                                    (_%$%hd477589477634%_
                                     (##car _%$%tl477593477653%_)))
                                (let ((_%opt477639%_ _%$%hd477589477634%_)
                                      (_%rest477641%_ _%$%tl477590477636%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K477586477626%_
                                     _%rest477641%_
                                     _%opt477639%_))))
                              (let ((_%rest477617%_ _%$%tl477593477653%_))
                                (declare (not safe))
                                (_%$%K477583477611%_ _%rest477617%_)))
                          (let ((_%rest477617%_ _%$%tl477593477653%_))
                            (declare (not safe))
                            (_%$%K477583477611%_ _%rest477617%_)))))
                (let () (declare (not safe)) (_%$%else477581477605%_))))))))
  (define gxc#not-string-empty?
    (lambda (_%str477570%_)
      (not (let () (##fast-call string-empty? _%str477570%_)))))
  (define gxc#make-native-compile-job
    (lambda (_%path477563%_ _%phi?477564%_)
      (let ((_%gsc-link-opts477566%_ (gxc#gsc-link-options__% _%phi?477564%_))
            (_%gsc-cc-opts477567%_
             (gxc#gsc-cc-options__%__% '#f absent-value _%phi?477564%_))
            (_%gsc-ld-opts477568%_
             (gxc#gsc-ld-options__%__% '#f absent-value _%phi?477564%_)))
        (cons 'gsc
              (cons '1
                    (cons _%path477563%_
                          (cons (current-directory)
                                (cons (gxc#gerbil-gsc)
                                      (cons (append _%gsc-cc-opts477567%_
                                                    (append _%gsc-ld-opts477568%_
                                                            _%gsc-link-opts477566%_))
                                            '())))))))))
  (define gxc#execute-native-compile-job!__%
    (lambda (_%job477474%_ _%run477475%_)
      (let ()
        (let* ((_%$%job477477477495%_ _%job477474%_)
               (_%$%else477479477503%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"invalid native compile job" _%job477474%_))))
               (_%$%K477481477512%_
                (lambda (_%options477506%_
                         _%program477507%_
                         _%directory477508%_
                         _%path477509%_)
                  (let ((__tmp482226
                         (lambda ()
                           (_%run477475%_
                            _%program477507%_
                            (append _%options477506%_
                                    (cons _%path477509%_ '()))))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp482226
                     current-directory
                     _%directory477508%_)))))
          (if (pair? _%$%job477477477495%_)
              (let ((_%$%hd477482477515%_ (##car _%$%job477477477495%_))
                    (_%$%tl477483477517%_ (##cdr _%$%job477477477495%_)))
                (if (##eq? _%$%hd477482477515%_ 'gsc)
                    (if (pair? _%$%tl477483477517%_)
                        (let ((_%$%hd477484477520%_
                               (##car _%$%tl477483477517%_))
                              (_%$%tl477485477522%_
                               (##cdr _%$%tl477483477517%_)))
                          (if (##eq? _%$%hd477484477520%_ '1)
                              (if (pair? _%$%tl477485477522%_)
                                  (let ((_%$%hd477486477525%_
                                         (##car _%$%tl477485477522%_))
                                        (_%$%tl477487477527%_
                                         (##cdr _%$%tl477485477522%_)))
                                    (let ((_%path477530%_
                                           _%$%hd477486477525%_))
                                      (if (pair? _%$%tl477487477527%_)
                                          (let ((_%$%hd477488477532%_
                                                 (##car _%$%tl477487477527%_))
                                                (_%$%tl477489477534%_
                                                 (##cdr _%$%tl477487477527%_)))
                                            (let ((_%directory477537%_
                                                   _%$%hd477488477532%_))
                                              (if (pair? _%$%tl477489477534%_)
                                                  (let ((_%$%hd477490477539%_
                                                         (##car _%$%tl477489477534%_))
                                                        (_%$%tl477491477541%_
                                                         (##cdr _%$%tl477489477534%_)))
                                                    (let ((_%program477544%_
                                                           _%$%hd477490477539%_))
                                                      (if (pair? _%$%tl477491477541%_)
                                                          (let ((_%$%hd477492477546%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%tl477491477541%_))
                        (_%$%tl477493477548%_ (##cdr _%$%tl477491477541%_)))
                    (let ((_%options477551%_ _%$%hd477492477546%_))
                      (if (null? _%$%tl477493477548%_)
                          (let ()
                            (declare (not safe))
                            (_%$%K477481477512%_
                             _%options477551%_
                             _%program477544%_
                             _%directory477537%_
                             _%path477530%_))
                          (let ()
                            (declare (not safe))
                            (_%$%else477479477503%_)))))
                  (let () (declare (not safe)) (_%$%else477479477503%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else477479477503%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else477479477503%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else477479477503%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else477479477503%_))))
                        (let () (declare (not safe)) (_%$%else477479477503%_)))
                    (let () (declare (not safe)) (_%$%else477479477503%_))))
              (let () (declare (not safe)) (_%$%else477479477503%_))))
        '#!void)))
  (define gxc#execute-native-compile-job!__0
    (lambda (_%job477556%_)
      (let ((_%run477558%_ gxc#invoke))
        (gxc#execute-native-compile-job!__% _%job477556%_ _%run477558%_))))
  (define gxc#execute-native-compile-job!
    (lambda (_g482227_ #!optional (_g482228_ '#!missing-argument))
      (cond ((##eq? _g482228_ '#!missing-argument)
             (gxc#execute-native-compile-job!__0 _g482227_))
            (else (gxc#execute-native-compile-job!__% _g482227_ _g482228_)))))
  (define gxc#queue-native-compile-job!
    (lambda (_%job477405%_)
      (let ()
        (let* ((_%$%job477407477425%_ _%job477405%_)
               (_%$%else477409477433%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"invalid native compile job" _%job477405%_))))
               (_%$%K477411477440%_
                (lambda (_%directory477436%_ _%path477437%_)
                  (let ((__tmp482230
                         (lambda ()
                           (gxc#execute-native-compile-job!__0 _%job477405%_)))
                        (__tmp482229
                         (file-size
                          (path-expand _%path477437%_ _%directory477436%_))))
                    (##fast-call
                     gxc#queue-compile-job!
                     __tmp482230
                     _%job477405%_
                     __tmp482229)))))
          (if (pair? _%$%job477407477425%_)
              (let ((_%$%hd477412477443%_ (##car _%$%job477407477425%_))
                    (_%$%tl477413477445%_ (##cdr _%$%job477407477425%_)))
                (if (##eq? _%$%hd477412477443%_ 'gsc)
                    (if (pair? _%$%tl477413477445%_)
                        (let ((_%$%hd477414477448%_
                               (##car _%$%tl477413477445%_))
                              (_%$%tl477415477450%_
                               (##cdr _%$%tl477413477445%_)))
                          (if (##eq? _%$%hd477414477448%_ '1)
                              (if (pair? _%$%tl477415477450%_)
                                  (let ((_%$%hd477416477453%_
                                         (##car _%$%tl477415477450%_))
                                        (_%$%tl477417477455%_
                                         (##cdr _%$%tl477415477450%_)))
                                    (let ((_%path477458%_
                                           _%$%hd477416477453%_))
                                      (if (pair? _%$%tl477417477455%_)
                                          (let ((_%$%hd477418477460%_
                                                 (##car _%$%tl477417477455%_))
                                                (_%$%tl477419477462%_
                                                 (##cdr _%$%tl477417477455%_)))
                                            (let ((_%directory477465%_
                                                   _%$%hd477418477460%_))
                                              (if (pair? _%$%tl477419477462%_)
                                                  (let ((_%$%tl477421477467%_
                                                         (##cdr _%$%tl477419477462%_)))
                                                    (if (pair? _%$%tl477421477467%_)
                                                        (let ((_%$%tl477423477470%_
                                                               (##cdr _%$%tl477421477467%_)))
                                                          (if (null? _%$%tl477423477470%_)
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (_%$%K477411477440%_
                         _%directory477465%_
                         _%path477458%_))
                      (let () (declare (not safe)) (_%$%else477409477433%_))))
                (let () (declare (not safe)) (_%$%else477409477433%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else477409477433%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else477409477433%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else477409477433%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else477409477433%_))))
                        (let () (declare (not safe)) (_%$%else477409477433%_)))
                    (let () (declare (not safe)) (_%$%else477409477433%_))))
              (let () (declare (not safe)) (_%$%else477409477433%_))))
        '#!void)))
  (define gxc#gsc-compile-file
    (lambda (_%path477402%_ _%phi?477403%_)
      (gxc#execute-native-compile-job!__0
       (gxc#make-native-compile-job _%path477402%_ _%phi?477403%_))))
  (define gxc#compile-output-file
    (lambda (_%ctx477384%_ _%n477385%_ _%ext477386%_)
      (letrec ((_%section-string477388%_
                (lambda (_%n477396%_)
                  (if (number? _%n477396%_)
                      (##number->string _%n477396%_)
                      (if (symbol? _%n477396%_)
                          (##symbol->string _%n477396%_)
                          (if (string? _%n477396%_)
                              _%n477396%_
                              (let ()
                                (declare (not safe))
                                (gxc#raise-compile-error
                                 '"Unexpected section"
                                 _%n477396%_))))))))
        (let* ((_%base477390%_
                (let ()
                  (##fast-call gxc#compile-module-output-base _%ctx477384%_)))
               (_%path477392%_
                (if _%n477385%_
                    (string-append
                     _%base477390%_
                     '"~"
                     (let ()
                       (declare (not safe))
                       (_%section-string477388%_ _%n477385%_))
                     _%ext477386%_)
                    (string-append _%base477390%_ _%ext477386%_))))
          (let ((__tmp482231
                 (lambda ()
                   (let ((__tmp482232 (path-directory _%path477392%_)))
                     (##fast-call create-directory*__0 __tmp482232)))))
            (##fast-call with-lock gxc#+driver-mutex+ __tmp482231))
          _%path477392%_))))
  (define gxc#compile-static-output-file
    (lambda (_%ctx477365%_)
      (letrec ((_%file-name477367%_
                (lambda (_%id477382%_)
                  (##string-append
                   (gxc#static-module-name _%id477382%_)
                   '".scm")))
               (_%file-path477368%_
                (lambda ()
                  (let* ((_%file477374%_
                          (let ((__tmp482233
                                 (##structure-ref
                                  _%ctx477365%_
                                  '1
                                  gx#expander-context::t
                                  '#f)))
                            (declare (not safe))
                            (_%file-name477367%_ __tmp482233)))
                         (_%$e477376%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-output-dir))))
                    (if _%$e477376%_
                        (let ((_%outdir477379%_ _%$e477376%_))
                          (path-expand
                           _%file477374%_
                           (path-expand '"static" _%outdir477379%_)))
                        (path-expand _%file477374%_ '"static"))))))
        (let ((_%path477370%_
               (let () (declare (not safe)) (_%file-path477368%_))))
          (let ((__tmp482234
                 (lambda ()
                   (let ((__tmp482235 (path-directory _%path477370%_)))
                     (##fast-call create-directory*__0 __tmp482235)))))
            (##fast-call with-lock gxc#+driver-mutex+ __tmp482234))
          _%path477370%_))))
  (define gxc#compile-exe-output-file
    (lambda (_%ctx477358%_ _%opts477359%_)
      (let ((_%$e477361%_
             (let () (##fast-call pgetq__0 'output-file: _%opts477359%_))))
        (if _%$e477361%_
            _%$e477361%_
            (path-strip-directory
             (symbol->string
              (##structure-ref
               _%ctx477358%_
               '1
               gx#expander-context::t
               '#f)))))))
  (define gxc#static-module-name
    (lambda (_%idstr477348%_)
      (if (string? _%idstr477348%_)
          (let* ((_%str477351%_
                  (let ()
                    (##fast-call gxc#module-id->path-string _%idstr477348%_)))
                 (_%strs477353%_
                  (let () (##fast-call __string-split _%str477351%_ '#\/))))
            (##fast-call __string-join _%strs477353%_ '"__"))
          (if (symbol? _%idstr477348%_)
              (gxc#static-module-name (##symbol->string _%idstr477348%_))
              (let ()
                (declare (not safe))
                (error '"Bad module id" _%idstr477348%_))))))
  (define gxc#gerbil-enable-shared?
    (lambda ()
      (member '"--enable-shared"
              (let ((__tmp482236 (configure-command-string)))
                (##fast-call __string-split __tmp482236 '#\')))))
  (define gxc#invoke__%
    (lambda (_%@@keywords477314%_
             _%$%stdout-redirection477310477315%_
             _%$%stderr-redirection477311477316%_
             _%program477317%_
             _%args477318%_)
      (let* ((_%stdout-redirection477320%_
              (if (eq? _%$%stdout-redirection477310477315%_ absent-value)
                  '#f
                  _%$%stdout-redirection477310477315%_))
             (_%stderr-redirection477322%_
              (if (eq? _%$%stderr-redirection477311477316%_ absent-value)
                  '#f
                  _%$%stderr-redirection477311477316%_)))
        (let ((__tmp482237 (cons _%program477317%_ _%args477318%_)))
          (declare (not safe))
          (gxc#verbose '"invoke " __tmp482237))
        (let* ((_%proc477324%_
                (open-process
                 (cons 'path:
                       (cons _%program477317%_
                             (cons 'arguments:
                                   (cons _%args477318%_
                                         (cons 'stdout-redirection:
                                               (cons _%stdout-redirection477320%_
                                                     (cons 'stderr-redirection:
                                                           (cons _%stderr-redirection477322%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
               (_%output477329%_
                (if (or _%stdout-redirection477320%_
                        _%stderr-redirection477322%_)
                    (read-line _%proc477324%_ '#f)
                    '#f))
               (_%status477332%_ (process-status _%proc477324%_)))
          (##close-port _%proc477324%_)
          (if (##fxzero? _%status477332%_)
              '#!void
              (begin
                (display _%output477329%_)
                (let ((__tmp482238 (cons _%program477317%_ _%args477318%_)))
                  (declare (not safe))
                  (gxc#raise-compile-error
                   '"Compilation error; process exit with nonzero status"
                   __tmp482238
                   _%status477332%_))))))))
  (define gxc#invoke__@
    (letrec ((_g482241_
              (lambda (_g482242_
                       #!optional
                       (_g482244_ '#!missing-argument)
                       #!rest
                       _g482243_)
                (if (##vector? _g482242_)
                    (let _g482245_ ((_g482247_ _g482244_) (_g482248_ #f))
                      (cond ((##not (##pair? _g482247_))
                             (##apply gxc#invoke__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g482244_))
                            ((##keyword? (##car _g482247_))
                             (let _g482246_ ((_g482247_ _g482247_)
                                             (_g482239_ absent-value)
                                             (_g482240_ absent-value))
                               (if (##pair? _g482247_)
                                   (let ((_g482249_ (##car _g482247_))
                                         (_g482250_ (##cdr _g482247_)))
                                     (cond ((##not (##pair? _g482250_))
                                            (##apply keyword-dispatch
                                                     _g482242_
                                                     _g482241_
                                                     _g482244_))
                                           ((and (##eq? _g482249_
                                                        'stdout-redirection:)
                                                 (##eq? _g482239_
                                                        absent-value))
                                            (_g482246_
                                             (##cdr _g482250_)
                                             (##car _g482250_)
                                             _g482240_))
                                           ((and (##eq? _g482249_
                                                        'stderr-redirection:)
                                                 (##eq? _g482240_
                                                        absent-value))
                                            (_g482246_
                                             (##cdr _g482250_)
                                             _g482239_
                                             (##car _g482250_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g482242_
                                                     _g482241_
                                                     _g482244_))))
                                   (if _g482248_
                                       (begin
                                         (##set-cdr! _g482248_ '())
                                         (##apply gxc#invoke__%
                                                  #f
                                                  _g482239_
                                                  _g482240_
                                                  _g482244_))
                                       (gxc#invoke__%
                                        #f
                                        _g482239_
                                        _g482240_)))))
                            ((or (##eq? (##car _g482247_) '#!key)
                                 (##eq? (##car _g482247_) '#!rest))
                             (##apply keyword-dispatch
                                      _g482242_
                                      _g482241_
                                      _g482244_))
                            (else (_g482245_ (##cdr _g482247_) _g482247_))))
                    (##apply gxc#invoke__%
                             _g482242_
                             (symbolic-table-ref
                              _g482242_
                              'stdout-redirection:
                              absent-value)
                             (symbolic-table-ref
                              _g482242_
                              'stderr-redirection:
                              absent-value)
                             (if (##eq? _g482244_ '#!missing-argument)
                                 _g482243_
                                 (##cons _g482244_ _g482243_)))))))
      _g482241_))
  (define gxc#invoke
    (lambda _%$%args477312477344%_
      (gxc#invoke__@
       '#(stderr-redirection: stdout-redirection:)
       _%$%args477312477344%_))))
