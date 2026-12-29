(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define raise-contract-violation-error
    (let ((_%val179758%_ error))
      (if (procedure? _%val179758%_)
          _%val179758%_
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@13.37-13.42"
               '(procedure? val)
               _%val179758%_))
            '#!void))))
  (set! raise-contract-violation-error
        (let ((_%val179755%_ raise-contract-violation-error)) _%val179755%_))
  (define __raise-contract-violation
    (let ((_%val179752%_
           (lambda (_%ctx179748%_ _%contract-expr179749%_ _%value179750%_)
             (error '"contract violation"
                    'context:
                    _%ctx179748%_
                    'contract:
                    _%contract-expr179749%_
                    'value:
                    _%value179750%_))))
      _%val179752%_))
  (set! __raise-contract-violation
        (let ((_%val179745%_ __raise-contract-violation)) _%val179745%_))
  (define displayln
    (lambda _%args179742%_
      (let () (for-each display _%args179742%_) (newline))))
  (define display* (lambda _%args179739%_ (for-each display _%args179739%_)))
  (define __file-newer?
    (lambda (_%file1179646%_ _%file2179647%_)
      (let* ((_%file1179656%_ _%file1179646%_)
             (_%file2179661%_ _%file2179647%_))
        (letrec ((_%__modification-time179674%_
                  (lambda (_%file179718%_)
                    (let ((_%file179727%_ _%file179718%_))
                      (##time->seconds
                       (##file-info-last-modification-time
                        (##file-info _%file179727%_ '#t))))))
                 (_%modification-time179675%_
                  (lambda (_%file179697%_)
                    (let ((_%file179706%_ _%file179697%_))
                      (declare (not safe))
                      (_%__modification-time179674%_ _%file179706%_)))))
          (##fl> (let* ((_%file179677%_ _%file1179656%_)
                        (_%file179681%_ _%file179677%_))
                   (declare (not safe))
                   (_%__modification-time179674%_ _%file179681%_))
                 (let* ((_%file179687%_ _%file2179661%_)
                        (_%file179691%_ _%file179687%_))
                   (declare (not safe))
                   (_%__modification-time179674%_ _%file179691%_)))))))
  (define file-newer?
    (lambda (_%file1179615%_ _%file2179616%_)
      (let* ((_%file1179628%_
              (let ((_%val179625%_ _%file1179615%_))
                (if (string? _%val179625%_)
                    _%val179625%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@81.20-81.25"
                         '(string? val)
                         _%val179625%_))
                      '#!void))))
             (_%file2179636%_
              (let ((_%val179633%_ _%file2179616%_))
                (if (string? _%val179633%_)
                    _%val179633%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@82.20-82.25"
                         '(string? val)
                         _%val179633%_))
                      '#!void)))))
        (__file-newer? _%file1179628%_ _%file2179636%_))))
  (define __create-directory*__%
    (lambda (_%dir179399%_ _%perms179400%_)
      (let* ((_%dir179409%_ _%dir179399%_) (_%perms179414%_ _%perms179400%_))
        (letrec ((_%__create1179427%_
                  (lambda (_%path179579%_)
                    (let ((_%path179588%_ _%path179579%_))
                      (if (##file-exists? _%path179588%_)
                          (if (eq? (file-type _%path179588%_) 'directory)
                              '#!void
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"Path component is not a directory"
                                   'value:
                                   _%path179588%_))
                                '#!void))
                          (with-exception-catcher
                           (lambda (_%exn179602%_)
                             (if (and (##file-exists? _%path179588%_)
                                      (eq? (file-type _%path179588%_)
                                           'directory))
                                 '#!void
                                 (raise _%exn179602%_)))
                           (lambda ()
                             (create-directory
                              (if _%perms179414%_
                                  (cons 'path:
                                        (cons _%path179588%_
                                              (cons 'permissions:
                                                    (cons _%perms179414%_
                                                          '()))))
                                  _%path179588%_))))))))
                 (_%create1179428%_
                  (lambda (_%path179558%_)
                    (let ((_%path179567%_ _%path179558%_))
                      (declare (not safe))
                      (_%__create1179427%_ _%path179567%_)))))
          (if (##file-exists? _%dir179409%_)
              '#!void
              (let _%lp179430%_ ((_%start179432%_ '0))
                (let* ((_%start179442%_ _%start179432%_)
                       (_%$e179510%_
                        (let* ((_%str179454%_ _%dir179409%_)
                               (_%criterion179457%_ '#\/)
                               (_%start179460%_ _%start179442%_)
                               (_%end179463%_ '#f)
                               (_%str179470%_
                                (let ((_%val179467%_ _%str179454%_))
                                  _%val179467%_)))
                          (if (let ((_%$e179482%_ '#t))
                                (and _%$e179482%_ _%$e179482%_))
                              (let ((_%criterion179486%_ _%criterion179457%_))
                                (if (fx>=0? _%start179460%_)
                                    (let ((_%start179491%_ _%start179460%_))
                                      (if (let ((_%$e179498%_ '#t))
                                            (and _%$e179498%_ _%$e179498%_))
                                          (let ((_%end179505%_ _%end179463%_))
                                            (__string-index__%
                                             _%str179470%_
                                             _%criterion179486%_
                                             _%start179491%_
                                             _%end179505%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (__raise-contract-violation
                                               'gerbil/runtime/util
                                               '(maybe (in-range-inclusive?
                                                        #f
                                                        (string-length str)))
                                               _%end179463%_))
                                            '#!void)))
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         'gerbil/runtime/util
                                         'fx>=0?
                                         _%start179460%_))
                                      '#!void)))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/runtime/util
                                   '(? (or char? procedure?))
                                   _%criterion179457%_))
                                '#!void)))))
                  (if _%$e179510%_
                      (let ((_%x179523%_ _%$e179510%_))
                        (if (##fx> _%x179523%_ '0)
                            (let* ((_%path179535%_
                                    (substring _%dir179409%_ '0 _%x179523%_))
                                   (_%path179539%_ _%path179535%_))
                              (declare (not safe))
                              (_%__create1179427%_ _%path179539%_))
                            '#!void)
                        (let ((__tmp183443 (##fx+ _%x179523%_ '1)))
                          (declare (not safe))
                          (_%lp179430%_ __tmp183443)))
                      (let* ((_%path179547%_ _%dir179409%_)
                             (_%path179551%_ _%path179547%_))
                        (declare (not safe))
                        (_%__create1179427%_ _%path179551%_))))))
          '#!void))))
  (define __create-directory*__0
    (lambda (_%dir179608%_)
      (let ((_%perms179610%_ '493))
        (__create-directory*__% _%dir179608%_ _%perms179610%_))))
  (define __create-directory*
    (lambda (_g183444_ #!optional (_g183445_ '#!missing-argument))
      (cond ((##eq? _g183445_ '#!missing-argument)
             (__create-directory*__0 _g183444_))
            (else (__create-directory*__% _g183444_ _g183445_)))))
  (define create-directory*__%
    (lambda (_%dir179357%_ _%perms179358%_)
      (let* ((_%dir179370%_
              (let ((_%val179367%_ _%dir179357%_))
                (if (string? _%val179367%_)
                    _%val179367%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@92.26-92.29"
                         '(string? val)
                         _%val179367%_))
                      '#!void))))
             (_%perms179378%_
              (let ((_%val179375%_ _%perms179358%_))
                (if (fixnum? _%val179375%_)
                    _%val179375%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@93.26-93.31"
                         '(fixnum? val)
                         _%val179375%_))
                      '#!void)))))
        (__create-directory*__% _%dir179370%_ _%perms179378%_))))
  (define create-directory*__0
    (lambda (_%dir179391%_)
      (let ((_%perms179393%_ '493))
        (create-directory*__% _%dir179391%_ _%perms179393%_))))
  (define create-directory*
    (lambda (_g183446_ #!optional (_g183447_ '#!missing-argument))
      (cond ((##eq? _g183447_ '#!missing-argument)
             (create-directory*__0 _g183446_))
            (else (create-directory*__% _g183446_ _g183447_)))))
  (define __move-file__%
    (lambda (_%src179301%_ _%dest179302%_ _%replace?179303%_)
      (let* ((_%src179312%_ _%src179301%_)
             (_%dest179317%_ _%dest179302%_)
             (_%replace?179320%_ _%replace?179303%_))
        (letrec ((_%force-move-it179330%_
                  (lambda ()
                    (let ((_%tmp179336%_
                           (if _%replace?179320%_
                               (if (##file-exists? _%dest179317%_)
                                   (##string-append
                                    _%dest179317%_
                                    '"."
                                    (number->string (##current-time-point)))
                                   '#f)
                               '#f)))
                      (if _%tmp179336%_
                          (##rename-file _%dest179317%_ _%tmp179336%_)
                          '#!void)
                      (with-exception-catcher
                       (lambda (_%e179338%_)
                         (if _%tmp179336%_
                             (##rename-file _%tmp179336%_ _%dest179317%_ '#t)
                             '#!void)
                         (raise _%e179338%_))
                       (lambda ()
                         (let ((_%fi179341%_ (##file-info _%src179312%_ '#f)))
                           (if (eq? (##file-info-type _%fi179341%_)
                                    'symbolic-link)
                               (##create-symbolic-link
                                (path-normalize _%src179312%_)
                                _%dest179317%_)
                               (##copy-file _%src179312%_ _%dest179317%_)))
                         (##delete-file _%src179312%_)
                         (if _%tmp179336%_
                             (with-exception-catcher
                              void
                              (lambda () (##delete-file _%tmp179336%_)))
                             '#!void)))))))
          (with-exception-catcher
           (lambda (_%e179332%_)
             (if (##file-exists? _%src179312%_)
                 (let () (declare (not safe)) (_%force-move-it179330%_))
                 (raise _%e179332%_)))
           (lambda ()
             (##rename-file _%src179312%_ _%dest179317%_ _%replace?179320%_)))
          '#!void))))
  (define __move-file__0
    (lambda (_%src179347%_ _%dest179348%_)
      (let ((_%replace?179350%_ '#t))
        (__move-file__% _%src179347%_ _%dest179348%_ _%replace?179350%_))))
  (define __move-file
    (lambda (_g183448_ _g183449_ #!optional (_g183450_ '#!missing-argument))
      (cond ((##eq? _g183450_ '#!missing-argument)
             (__move-file__0 _g183448_ _g183449_))
            (else (__move-file__% _g183448_ _g183449_ _g183450_)))))
  (define move-file__%
    (lambda (_%src179250%_ _%dest179251%_ _%replace?179252%_)
      (let* ((_%src179264%_
              (let ((_%val179261%_ _%src179250%_))
                (if (string? _%val179261%_)
                    _%val179261%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@122.18-122.21"
                         '(string? val)
                         _%val179261%_))
                      '#!void))))
             (_%dest179272%_
              (let ((_%val179269%_ _%dest179251%_))
                (if (string? _%val179269%_)
                    _%val179269%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@122.34-122.38"
                         '(string? val)
                         _%val179269%_))
                      '#!void))))
             (_%replace?179278%_
              (let ((_%val179275%_ _%replace?179252%_))
                (if (boolean? _%val179275%_)
                    _%val179275%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@122.51-122.59"
                         '(boolean? val)
                         _%val179275%_))
                      '#!void)))))
        (__move-file__% _%src179264%_ _%dest179272%_ _%replace?179278%_))))
  (define move-file__0
    (lambda (_%src179291%_ _%dest179292%_)
      (let ((_%replace?179294%_ '#t))
        (move-file__% _%src179291%_ _%dest179292%_ _%replace?179294%_))))
  (define move-file
    (lambda (_g183451_ _g183452_ #!optional (_g183453_ '#!missing-argument))
      (cond ((##eq? _g183453_ '#!missing-argument)
             (move-file__0 _g183451_ _g183452_))
            (else (move-file__% _g183451_ _g183452_ _g183453_)))))
  (define absent-obj (##absent-object))
  (define absent-value '#(#!void))
  (define true (lambda _%ignore179246%_ '#t))
  (define true? (lambda (_%obj179243%_) (eq? _%obj179243%_ '#t)))
  (define false (lambda _%ignore179240%_ '#f))
  (define void (lambda _%ignore179237%_ '#!void))
  (define void? (lambda (_%obj179234%_) (eq? _%obj179234%_ '#!void)))
  (define dssl-object?
    (lambda (_%obj179231%_)
      (if (memq _%obj179231%_ '(#!key #!rest #!optional)) '#t '#f)))
  (define dssl-key-object? (lambda (_%obj179228%_) (eq? _%obj179228%_ '#!key)))
  (define dssl-rest-object?
    (lambda (_%obj179225%_) (eq? _%obj179225%_ '#!rest)))
  (define dssl-optional-object?
    (lambda (_%obj179222%_) (eq? _%obj179222%_ '#!optional)))
  (define immediate?
    (lambda (_%obj179219%_) (not (##mem-allocated? _%obj179219%_))))
  (define u8?
    (lambda (_%x179216%_)
      (if (fixnum? _%x179216%_) (##fx<= '0 _%x179216%_ '255) '#f)))
  (define s8?
    (lambda (_%x179213%_)
      (if (fixnum? _%x179213%_) (##fx<= '-128 _%x179213%_ '127) '#f)))
  (define u16?
    (lambda (_%x179210%_)
      (if (fixnum? _%x179210%_) (##fx<= '0 _%x179210%_ '65535) '#f)))
  (define s16?
    (lambda (_%x179206%_)
      (if (fixnum? _%x179206%_) (##fx<= '-32768 _%x179206%_ '32767) '#f)))
  (define u32?
    (lambda (_%x179203%_)
      (if (exact-integer? _%x179203%_) (<= '0 _%x179203%_ '4294967295) '#f)))
  (define s32?
    (lambda (_%x179200%_)
      (if (exact-integer? _%x179200%_)
          (<= '-2147483648 _%x179200%_ '2147483647)
          '#f)))
  (define u64?
    (lambda (_%x179197%_)
      (if (exact-integer? _%x179197%_)
          (<= '0 _%x179197%_ '18446744073709551615)
          '#f)))
  (define s64?
    (lambda (_%x179193%_)
      (if (exact-integer? _%x179193%_)
          (<= '-9223372036854775808 _%x179193%_ '9223372036854775807)
          '#f)))
  (define pair-or-null?
    (lambda (_%obj179187%_)
      (let ((_%$e179190%_ (pair? _%obj179187%_)))
        (if _%$e179190%_ _%$e179190%_ (null? _%obj179187%_)))))
  (define values-count
    (lambda (_%obj179184%_)
      (if (##values? _%obj179184%_) (##values-length _%obj179184%_) '1)))
  (define __values-ref
    (lambda (_%obj179162%_ _%k179163%_)
      (let ((_%k179172%_ _%k179163%_))
        (if (##values? _%obj179162%_)
            (##values-ref _%obj179162%_ _%k179172%_)
            _%obj179162%_))))
  (define values-ref
    (lambda (_%obj179137%_ _%k179138%_)
      (let ((_%k179150%_
             (let ((_%val179147%_ _%k179138%_))
               (if (fixnum? _%val179147%_)
                   _%val179147%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@279.23-279.24"
                        '(fixnum? val)
                        _%val179147%_))
                     '#!void)))))
        (__values-ref _%obj179137%_ _%k179150%_))))
  (define values->list
    (lambda (_%obj179134%_)
      (if (##values? _%obj179134%_)
          (##values->list _%obj179134%_)
          (list _%obj179134%_))))
  (define __foldl1
    (lambda (_%f179068%_ _%iv179069%_ _%lst179070%_)
      (let* ((_%f179080%_ _%f179068%_) (_%iv179085%_ _%iv179069%_))
        (let _%lp179096%_ ((_%rest179098%_ _%lst179070%_)
                           (_%r179099%_ _%iv179085%_))
          (let* ((_%$%rest179100179108%_ _%rest179098%_)
                 (_%$%else179102179116%_ (lambda () _%r179099%_))
                 (_%$%K179104179122%_
                  (lambda (_%rest179119%_ _%x179120%_)
                    (let ((__tmp183454
                           (let ()
                             (declare (not safe))
                             (_%f179080%_ _%x179120%_ _%r179099%_))))
                      (declare (not safe))
                      (_%lp179096%_ _%rest179119%_ __tmp183454)))))
            (if (pair? _%$%rest179100179108%_)
                (let ((_%$%hd179105179125%_ (##car _%$%rest179100179108%_))
                      (_%$%tl179106179127%_ (##cdr _%$%rest179100179108%_)))
                  (let* ((_%x179130%_ _%$%hd179105179125%_)
                         (_%rest179132%_ _%$%tl179106179127%_))
                    (declare (not safe))
                    (_%$%K179104179122%_ _%rest179132%_ _%x179130%_)))
                (let () (declare (not safe)) (_%$%else179102179116%_))))))))
  (define foldl1
    (lambda (_%f179035%_ _%iv179036%_ _%lst179037%_)
      (if (procedure? _%f179035%_)
          (let* ((_%f179048%_ _%f179035%_) (_%iv179054%_ _%iv179036%_))
            (declare (not safe))
            (__foldl1 _%f179048%_ _%iv179054%_ _%lst179037%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@302.23-302.24"
               'procedure?
               _%f179035%_))
            '#!void))))
  (define __foldl2
    (lambda (_%f178930%_ _%iv178931%_ _%lst1178932%_ _%lst2178933%_)
      (let* ((_%f178943%_ _%f178930%_) (_%iv178948%_ _%iv178931%_))
        (let _%lp178959%_ ((_%rest1178961%_ _%lst1178932%_)
                           (_%rest2178962%_ _%lst2178933%_)
                           (_%r178963%_ _%iv178948%_))
          (let* ((_%$%rest1178964178972%_ _%rest1178961%_)
                 (_%$%else178966178980%_ (lambda () _%r178963%_))
                 (_%$%K178968179019%_
                  (lambda (_%rest1178983%_ _%x1178984%_)
                    (let* ((_%$%rest2178985178993%_ _%rest2178962%_)
                           (_%$%else178987179001%_ (lambda () _%r178963%_))
                           (_%$%K178989179007%_
                            (lambda (_%rest2179004%_ _%x2179005%_)
                              (let ((__tmp183455
                                     (let ()
                                       (declare (not safe))
                                       (_%f178943%_
                                        _%x1178984%_
                                        _%x2179005%_
                                        _%r178963%_))))
                                (declare (not safe))
                                (_%lp178959%_
                                 _%rest1178983%_
                                 _%rest2179004%_
                                 __tmp183455)))))
                      (if (pair? _%$%rest2178985178993%_)
                          (let ((_%$%hd178990179010%_
                                 (##car _%$%rest2178985178993%_))
                                (_%$%tl178991179012%_
                                 (##cdr _%$%rest2178985178993%_)))
                            (let* ((_%x2179015%_ _%$%hd178990179010%_)
                                   (_%rest2179017%_ _%$%tl178991179012%_))
                              (declare (not safe))
                              (_%$%K178989179007%_
                               _%rest2179017%_
                               _%x2179015%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else178987179001%_)))))))
            (if (pair? _%$%rest1178964178972%_)
                (let ((_%$%hd178969179022%_ (##car _%$%rest1178964178972%_))
                      (_%$%tl178970179024%_ (##cdr _%$%rest1178964178972%_)))
                  (let* ((_%x1179027%_ _%$%hd178969179022%_)
                         (_%rest1179029%_ _%$%tl178970179024%_))
                    (declare (not safe))
                    (_%$%K178968179019%_ _%rest1179029%_ _%x1179027%_)))
                (let () (declare (not safe)) (_%$%else178966178980%_))))))))
  (define foldl2
    (lambda (_%f178895%_ _%iv178896%_ _%lst1178897%_ _%lst2178898%_)
      (if (procedure? _%f178895%_)
          (let* ((_%f178909%_ _%f178895%_) (_%iv178915%_ _%iv178896%_))
            (declare (not safe))
            (__foldl2 _%f178909%_ _%iv178915%_ _%lst1178897%_ _%lst2178898%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@312.27-312.28"
               'procedure?
               _%f178895%_))
            '#!void))))
  (define __foldl__case0
    (lambda (_%f178862%_ _%iv178863%_ _%lst178864%_)
      (let* ((_%f178874%_ _%f178862%_) (_%iv178879%_ _%iv178863%_))
        (declare (not safe))
        (__foldl1 _%f178874%_ _%iv178879%_ _%lst178864%_))))
  (define foldl__case0
    (lambda (_%f178826%_ _%iv178827%_ _%lst178828%_)
      (if (procedure? _%f178826%_)
          (let* ((_%f178839%_ _%f178826%_) (_%iv178845%_ _%iv178827%_))
            (declare (not safe))
            (__foldl__case0 _%f178839%_ _%iv178845%_ _%lst178828%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@327.6-327.7"
               'procedure?
               _%f178826%_))
            '#!void))))
  (define __foldl__case1
    (lambda (_%f178790%_ _%iv178791%_ _%lst1178792%_ _%lst2178793%_)
      (let* ((_%f178803%_ _%f178790%_) (_%iv178808%_ _%iv178791%_))
        (declare (not safe))
        (__foldl2 _%f178803%_ _%iv178808%_ _%lst1178792%_ _%lst2178793%_))))
  (define foldl__case1
    (lambda (_%f178753%_ _%iv178754%_ _%lst1178755%_ _%lst2178756%_)
      (if (procedure? _%f178753%_)
          (let* ((_%f178767%_ _%f178753%_) (_%iv178773%_ _%iv178754%_))
            (declare (not safe))
            (__foldl__case1
             _%f178767%_
             _%iv178773%_
             _%lst1178755%_
             _%lst2178756%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@332.6-332.7"
               'procedure?
               _%f178753%_))
            '#!void))))
  (define foldl__0
    (lambda (_%$%arg164171178621%_ _%$%arg164172178622%_ _%$%arg164173178623%_)
      (let* ((_%f178640%_ _%$%arg164171178621%_)
             (_%iv178643%_ _%$%arg164172178622%_)
             (_%lst178646%_ _%$%arg164173178623%_))
        (if (procedure? _%f178640%_)
            (let ()
              (declare (not safe))
              (__foldl__case0 _%f178640%_ _%iv178643%_ _%lst178646%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/util
                 'procedure?
                 _%f178640%_))
              '#!void)))))
  (define foldl__1
    (lambda (_%$%arg164174178652%_
             _%$%arg164175178653%_
             _%$%arg164176178654%_
             _%$%arg164177178655%_)
      (let* ((_%f178671%_ _%$%arg164174178652%_)
             (_%iv178674%_ _%$%arg164175178653%_)
             (_%lst1178677%_ _%$%arg164176178654%_)
             (_%lst2178680%_ _%$%arg164177178655%_))
        (if (procedure? _%f178671%_)
            (let ()
              (declare (not safe))
              (__foldl__case1
               _%f178671%_
               _%iv178674%_
               _%lst1178677%_
               _%lst2178680%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/util
                 'procedure?
                 _%f178671%_))
              '#!void)))))
  (define foldl__2
    (lambda (_%f178686%_
             _%iv178687%_
             _%lst1178688%_
             _%lst2178689%_
             _%lst3178690%_
             .
             _%rest178691%_)
      (if (procedure? _%f178686%_)
          (let* ((_%f178701%_ _%f178686%_) (_%iv178707%_ _%iv178687%_))
            (##apply __foldl*
                     _%f178701%_
                     _%iv178707%_
                     _%lst1178688%_
                     _%lst2178689%_
                     _%lst3178690%_
                     _%rest178691%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@338.6-338.7"
               'procedure?
               _%f178686%_))
            '#!void))))
  (define foldl
    (lambda (_g183456_
             _g183457_
             _g183458_
             #!optional
             (_g183459_ '#!missing-argument)
             (_g183460_ '#!missing-argument)
             #!rest
             _g183461_)
      (cond ((##eq? _g183459_ '#!missing-argument)
             (foldl__0 _g183456_ _g183457_ _g183458_))
            ((##eq? _g183460_ '#!missing-argument)
             (foldl__1 _g183456_ _g183457_ _g183458_ _g183459_))
            (else
             ((lambda (_%f178686%_
                       _%iv178687%_
                       _%lst1178688%_
                       _%lst2178689%_
                       _%lst3178690%_
                       _%rest178691%_)
                (##apply foldl__2
                         _%f178686%_
                         _%iv178687%_
                         _%lst1178688%_
                         _%lst2178689%_
                         _%lst3178690%_
                         _%rest178691%_))
              _g183456_
              _g183457_
              _g183458_
              _g183459_
              _g183460_
              _g183461_)))))
  (define __foldl*
    (lambda (_%f178549%_ _%iv178550%_ . _%rest178551%_)
      (let ((_%f178560%_ _%f178549%_))
        (let _%recur178572%_ ((_%iv178574%_ _%iv178550%_)
                              (_%rest178575%_ _%rest178551%_))
          (if (let* ((_%f178583%_ pair?) (_%lst178586%_ _%rest178575%_))
                (declare (not safe))
                (__andmap1 _%f178583%_ _%lst178586%_))
              (let ((__tmp183463
                     (let ((_g183437_ _%f178560%_)
                           (_g183438_
                            (let* ((_%f178602%_
                                    (lambda (_%xs178599%_ _%r178600%_)
                                      (cons (car _%xs178599%_) _%r178600%_)))
                                   (_%iv178605%_ (list _%iv178574%_))
                                   (_%lst178608%_ _%rest178575%_))
                              (declare (not safe))
                              (__foldr1
                               _%f178602%_
                               _%iv178605%_
                               _%lst178608%_))))
                       (if (list? _g183438_)
                           (##apply _g183437_ _g183438_)
                           (apply _g183437_ _g183438_))))
                    (__tmp183462 (map cdr _%rest178575%_)))
                (declare (not safe))
                (_%recur178572%_ __tmp183463 __tmp183462))
              _%iv178574%_)))))
  (define foldl*
    (lambda (_%f178523%_ _%iv178524%_ . _%rest178525%_)
      (let ((_%f178537%_
             (let ((_%val178534%_ _%f178523%_))
               (if (procedure? _%val178534%_)
                   _%val178534%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@347.15-347.16"
                        '(procedure? val)
                        _%val178534%_))
                     '#!void)))))
        (##apply __foldl* _%f178537%_ _%iv178524%_ _%rest178525%_))))
  (define __foldr1
    (lambda (_%f178458%_ _%iv178459%_ _%lst178460%_)
      (let* ((_%f178470%_ _%f178458%_) (_%iv178475%_ _%iv178459%_))
        (let _%recur178486%_ ((_%rest178488%_ _%lst178460%_))
          (let* ((_%$%rest178489178497%_ _%rest178488%_)
                 (_%$%else178491178505%_ (lambda () _%iv178475%_))
                 (_%$%K178493178511%_
                  (lambda (_%rest178508%_ _%x178509%_)
                    (let ((__tmp183464
                           (let ()
                             (declare (not safe))
                             (_%recur178486%_ _%rest178508%_))))
                      (declare (not safe))
                      (_%f178470%_ _%x178509%_ __tmp183464)))))
            (if (pair? _%$%rest178489178497%_)
                (let ((_%$%hd178494178514%_ (##car _%$%rest178489178497%_))
                      (_%$%tl178495178516%_ (##cdr _%$%rest178489178497%_)))
                  (let* ((_%x178519%_ _%$%hd178494178514%_)
                         (_%rest178521%_ _%$%tl178495178516%_))
                    (declare (not safe))
                    (_%$%K178493178511%_ _%rest178521%_ _%x178519%_)))
                (let () (declare (not safe)) (_%$%else178491178505%_))))))))
  (define foldr1
    (lambda (_%f178425%_ _%iv178426%_ _%lst178427%_)
      (if (procedure? _%f178425%_)
          (let* ((_%f178438%_ _%f178425%_) (_%iv178444%_ _%iv178426%_))
            (declare (not safe))
            (__foldr1 _%f178438%_ _%iv178444%_ _%lst178427%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@357.23-357.24"
               'procedure?
               _%f178425%_))
            '#!void))))
  (define __foldr2
    (lambda (_%f178321%_ _%iv178322%_ _%lst1178323%_ _%lst2178324%_)
      (let* ((_%f178334%_ _%f178321%_) (_%iv178339%_ _%iv178322%_))
        (let _%recur178350%_ ((_%rest1178352%_ _%lst1178323%_)
                              (_%rest2178353%_ _%lst2178324%_))
          (let* ((_%$%rest1178354178362%_ _%rest1178352%_)
                 (_%$%else178356178370%_ (lambda () _%iv178339%_))
                 (_%$%K178358178409%_
                  (lambda (_%rest1178373%_ _%x1178374%_)
                    (let* ((_%$%rest2178375178383%_ _%rest2178353%_)
                           (_%$%else178377178391%_ (lambda () _%iv178339%_))
                           (_%$%K178379178397%_
                            (lambda (_%rest2178394%_ _%x2178395%_)
                              (let ((__tmp183465
                                     (let ()
                                       (declare (not safe))
                                       (_%recur178350%_
                                        _%rest1178373%_
                                        _%rest2178394%_))))
                                (declare (not safe))
                                (_%f178334%_
                                 _%x1178374%_
                                 _%x2178395%_
                                 __tmp183465)))))
                      (if (pair? _%$%rest2178375178383%_)
                          (let ((_%$%hd178380178400%_
                                 (##car _%$%rest2178375178383%_))
                                (_%$%tl178381178402%_
                                 (##cdr _%$%rest2178375178383%_)))
                            (let* ((_%x2178405%_ _%$%hd178380178400%_)
                                   (_%rest2178407%_ _%$%tl178381178402%_))
                              (declare (not safe))
                              (_%$%K178379178397%_
                               _%rest2178407%_
                               _%x2178405%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else178377178391%_)))))))
            (if (pair? _%$%rest1178354178362%_)
                (let ((_%$%hd178359178412%_ (##car _%$%rest1178354178362%_))
                      (_%$%tl178360178414%_ (##cdr _%$%rest1178354178362%_)))
                  (let* ((_%x1178417%_ _%$%hd178359178412%_)
                         (_%rest1178419%_ _%$%tl178360178414%_))
                    (declare (not safe))
                    (_%$%K178358178409%_ _%rest1178419%_ _%x1178417%_)))
                (let () (declare (not safe)) (_%$%else178356178370%_))))))))
  (define foldr2
    (lambda (_%f178286%_ _%iv178287%_ _%lst1178288%_ _%lst2178289%_)
      (if (procedure? _%f178286%_)
          (let* ((_%f178300%_ _%f178286%_) (_%iv178306%_ _%iv178287%_))
            (declare (not safe))
            (__foldr2 _%f178300%_ _%iv178306%_ _%lst1178288%_ _%lst2178289%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@367.27-367.28"
               'procedure?
               _%f178286%_))
            '#!void))))
  (define __foldr__case0
    (lambda (_%f178253%_ _%iv178254%_ _%lst178255%_)
      (let* ((_%f178265%_ _%f178253%_) (_%iv178270%_ _%iv178254%_))
        (declare (not safe))
        (__foldr1 _%f178265%_ _%iv178270%_ _%lst178255%_))))
  (define foldr__case0
    (lambda (_%f178217%_ _%iv178218%_ _%lst178219%_)
      (if (procedure? _%f178217%_)
          (let* ((_%f178230%_ _%f178217%_) (_%iv178236%_ _%iv178218%_))
            (declare (not safe))
            (__foldr__case0 _%f178230%_ _%iv178236%_ _%lst178219%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@382.6-382.7"
               'procedure?
               _%f178217%_))
            '#!void))))
  (define __foldr__case1
    (lambda (_%f178181%_ _%iv178182%_ _%lst1178183%_ _%lst2178184%_)
      (let* ((_%f178194%_ _%f178181%_) (_%iv178199%_ _%iv178182%_))
        (declare (not safe))
        (__foldr2 _%f178194%_ _%iv178199%_ _%lst1178183%_ _%lst2178184%_))))
  (define foldr__case1
    (lambda (_%f178144%_ _%iv178145%_ _%lst1178146%_ _%lst2178147%_)
      (if (procedure? _%f178144%_)
          (let* ((_%f178158%_ _%f178144%_) (_%iv178164%_ _%iv178145%_))
            (declare (not safe))
            (__foldr__case1
             _%f178158%_
             _%iv178164%_
             _%lst1178146%_
             _%lst2178147%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@387.6-387.7"
               'procedure?
               _%f178144%_))
            '#!void))))
  (define foldr__0
    (lambda (_%$%arg164625178012%_ _%$%arg164626178013%_ _%$%arg164627178014%_)
      (let* ((_%f178031%_ _%$%arg164625178012%_)
             (_%iv178034%_ _%$%arg164626178013%_)
             (_%lst178037%_ _%$%arg164627178014%_))
        (if (procedure? _%f178031%_)
            (let ()
              (declare (not safe))
              (__foldr__case0 _%f178031%_ _%iv178034%_ _%lst178037%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/util
                 'procedure?
                 _%f178031%_))
              '#!void)))))
  (define foldr__1
    (lambda (_%$%arg164628178043%_
             _%$%arg164629178044%_
             _%$%arg164630178045%_
             _%$%arg164631178046%_)
      (let* ((_%f178062%_ _%$%arg164628178043%_)
             (_%iv178065%_ _%$%arg164629178044%_)
             (_%lst1178068%_ _%$%arg164630178045%_)
             (_%lst2178071%_ _%$%arg164631178046%_))
        (if (procedure? _%f178062%_)
            (let ()
              (declare (not safe))
              (__foldr__case1
               _%f178062%_
               _%iv178065%_
               _%lst1178068%_
               _%lst2178071%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/util
                 'procedure?
                 _%f178062%_))
              '#!void)))))
  (define foldr__2
    (lambda (_%f178077%_
             _%iv178078%_
             _%lst1178079%_
             _%lst2178080%_
             _%lst3178081%_
             .
             _%rest178082%_)
      (if (procedure? _%f178077%_)
          (let* ((_%f178092%_ _%f178077%_) (_%iv178098%_ _%iv178078%_))
            (##apply __foldr*
                     _%f178092%_
                     _%iv178098%_
                     _%lst1178079%_
                     _%lst2178080%_
                     _%lst3178081%_
                     _%rest178082%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@393.6-393.7"
               'procedure?
               _%f178077%_))
            '#!void))))
  (define foldr
    (lambda (_g183466_
             _g183467_
             _g183468_
             #!optional
             (_g183469_ '#!missing-argument)
             (_g183470_ '#!missing-argument)
             #!rest
             _g183471_)
      (cond ((##eq? _g183469_ '#!missing-argument)
             (foldr__0 _g183466_ _g183467_ _g183468_))
            ((##eq? _g183470_ '#!missing-argument)
             (foldr__1 _g183466_ _g183467_ _g183468_ _g183469_))
            (else
             ((lambda (_%f178077%_
                       _%iv178078%_
                       _%lst1178079%_
                       _%lst2178080%_
                       _%lst3178081%_
                       _%rest178082%_)
                (##apply foldr__2
                         _%f178077%_
                         _%iv178078%_
                         _%lst1178079%_
                         _%lst2178080%_
                         _%lst3178081%_
                         _%rest178082%_))
              _g183466_
              _g183467_
              _g183468_
              _g183469_
              _g183470_
              _g183471_)))))
  (define __foldr*
    (lambda (_%f177941%_ _%iv177942%_ . _%rest177943%_)
      (let ((_%f177952%_ _%f177941%_))
        (let _%recur177964%_ ((_%rest177966%_ _%rest177943%_))
          (if (let* ((_%f177974%_ pair?) (_%lst177977%_ _%rest177966%_))
                (declare (not safe))
                (__andmap1 _%f177974%_ _%lst177977%_))
              (let ((_g183439_ _%f177952%_)
                    (_g183440_
                     (let* ((_%f177993%_
                             (lambda (_%xs177990%_ _%r177991%_)
                               (cons (car _%xs177990%_) _%r177991%_)))
                            (_%iv177996%_
                             (list (let ((__tmp183472
                                          (map cdr _%rest177966%_)))
                                     (declare (not safe))
                                     (_%recur177964%_ __tmp183472))))
                            (_%lst177999%_ _%rest177966%_))
                       (declare (not safe))
                       (__foldr1 _%f177993%_ _%iv177996%_ _%lst177999%_))))
                (if (list? _g183440_)
                    (##apply _g183439_ _g183440_)
                    (apply _g183439_ _g183440_)))
              _%iv177942%_)))))
  (define foldr*
    (lambda (_%f177915%_ _%iv177916%_ . _%rest177917%_)
      (let ((_%f177929%_
             (let ((_%val177926%_ _%f177915%_))
               (if (procedure? _%val177926%_)
                   _%val177926%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@402.15-402.16"
                        '(procedure? val)
                        _%val177926%_))
                     '#!void)))))
        (##apply __foldr* _%f177929%_ _%iv177916%_ _%rest177917%_))))
  (define remove-nulls!
    (lambda (_%lists177802%_)
      (letrec ((_%process-tails!177804%_
                (lambda (_%previous-cell177859%_ _%rest177860%_)
                  (let* ((_%$%rest177861177874%_ _%rest177860%_)
                         (_%$%E177865177878%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%rest177861177874%_
                                   '([[] . r])
                                   '([_ . r])
                                   '(_))
                            '#!void)))
                    (let ((_%$%K177870177905%_
                           (lambda (_%r177903%_)
                             (##set-cdr!
                              _%previous-cell177859%_
                              (remove-nulls! _%r177903%_))))
                          (_%$%K177867177892%_
                           (lambda (_%r177890%_)
                             (let ()
                               (declare (not safe))
                               (_%process-tails!177804%_
                                _%rest177860%_
                                _%r177890%_))))
                          (_%$%K177866177883%_ (lambda () '#!void)))
                      (if (pair? _%$%rest177861177874%_)
                          (let ((_%$%tl177872177910%_
                                 (##cdr _%$%rest177861177874%_))
                                (_%$%hd177871177908%_
                                 (##car _%$%rest177861177874%_)))
                            (if (null? _%$%hd177871177908%_)
                                (let ((_%r177913%_ _%$%tl177872177910%_))
                                  (declare (not safe))
                                  (_%$%K177870177905%_ _%r177913%_))
                                (let ((_%r177898%_ _%$%tl177872177910%_))
                                  (declare (not safe))
                                  (_%$%K177867177892%_ _%r177898%_))))
                          '#!void))))))
        (let* ((_%$%lists177805177818%_ _%lists177802%_)
               (_%$%E177809177822%_
                (lambda ()
                  (error '"No clause matching"
                         _%$%lists177805177818%_
                         '([[] . r])
                         '([_ . r])
                         '(_))
                  '#!void)))
          (let ((_%$%K177814177849%_
                 (lambda (_%r177847%_) (remove-nulls! _%r177847%_)))
                (_%$%K177811177836%_
                 (lambda (_%r177834%_)
                   (let ()
                     (declare (not safe))
                     (_%process-tails!177804%_ _%lists177802%_ _%r177834%_))
                   _%lists177802%_))
                (_%$%K177810177827%_ (lambda () _%lists177802%_)))
            (if (pair? _%$%lists177805177818%_)
                (let ((_%$%tl177816177854%_ (##cdr _%$%lists177805177818%_))
                      (_%$%hd177815177852%_ (##car _%$%lists177805177818%_)))
                  (if (null? _%$%hd177815177852%_)
                      (let ((_%r177857%_ _%$%tl177816177854%_))
                        (remove-nulls! _%r177857%_))
                      (let ((_%r177842%_ _%$%tl177816177854%_))
                        (declare (not safe))
                        (_%$%K177811177836%_ _%r177842%_))))
                (let () (declare (not safe)) (_%$%K177810177827%_))))))))
  (define append1!
    (lambda (_%l177796%_ _%x177797%_)
      (let ((_%l2177800%_ (cons _%x177797%_ '())))
        (if (pair? _%l177796%_)
            (begin
              (##set-cdr! (##last-pair _%l177796%_) _%l2177800%_)
              _%l177796%_)
            _%l2177800%_))))
  (define __append-reverse-until
    (lambda (_%pred177729%_ _%rhead177730%_ _%tail177731%_)
      (let ((_%pred177740%_ _%pred177729%_))
        (let _%loop177752%_ ((_%rhead177754%_ _%rhead177730%_)
                             (_%tail177755%_ _%tail177731%_))
          (let* ((_%$%rhead177757177766%_ _%rhead177754%_)
                 (_%$%E177760177770%_
                  (lambda ()
                    (error '"No clause matching"
                           _%$%rhead177757177766%_
                           '([])
                           '([a :: r]))
                    '#!void)))
            (let ((_%$%K177764177793%_ (lambda () (values '() _%tail177755%_)))
                  (_%$%K177761177777%_
                   (lambda (_%r177774%_ _%a177775%_)
                     (if (let ()
                           (declare (not safe))
                           (_%pred177740%_ _%a177775%_))
                         (values _%rhead177754%_ _%tail177755%_)
                         (let ((__tmp183473 (cons _%a177775%_ _%tail177755%_)))
                           (declare (not safe))
                           (_%loop177752%_ _%r177774%_ __tmp183473))))))
              (let ((_%$%try-match177759177789%_
                     (lambda ()
                       (if (pair? _%$%rhead177757177766%_)
                           (let ((_%$%tl177763177782%_
                                  (##cdr _%$%rhead177757177766%_))
                                 (_%$%hd177762177780%_
                                  (##car _%$%rhead177757177766%_)))
                             (let ((_%a177785%_ _%$%hd177762177780%_)
                                   (_%r177787%_ _%$%tl177763177782%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%K177761177777%_
                                  _%r177787%_
                                  _%a177785%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%E177760177770%_))))))
                (if (null? _%$%rhead177757177766%_)
                    (let () (declare (not safe)) (_%$%K177764177793%_))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match177759177789%_))))))))))
  (define append-reverse-until
    (lambda (_%pred177703%_ _%rhead177704%_ _%tail177705%_)
      (let ((_%pred177717%_
             (let ((_%val177714%_ _%pred177703%_))
               (if (procedure? _%val177714%_)
                   _%val177714%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@441.29-441.33"
                        '(procedure? val)
                        _%val177714%_))
                     '#!void)))))
        (__append-reverse-until
         _%pred177717%_
         _%rhead177704%_
         _%tail177705%_))))
  (define __box-of?__case0
    (lambda (_%pred177661%_)
      (let ((_%pred177670%_ _%pred177661%_))
        (lambda (_%value177682%_)
          (let* ((_%pred177684%_ _%pred177670%_)
                 (_%value177687%_ _%value177682%_)
                 (_%pred177694%_
                  (let ((_%val177691%_ _%pred177684%_)) _%val177691%_)))
            (__box-of?__case1 _%pred177694%_ _%value177687%_))))))
  (define box-of?__case0
    (lambda (_%pred177637%_)
      (let ((_%pred177649%_
             (let ((_%val177646%_ _%pred177637%_))
               (if (procedure? _%val177646%_)
                   _%val177646%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@453.6-453.10"
                        '(procedure? val)
                        _%val177646%_))
                     '#!void)))))
        (__box-of?__case0 _%pred177649%_))))
  (define __box-of?__case1
    (lambda (_%pred177615%_ _%value177616%_)
      (let ((_%pred177625%_ _%pred177615%_))
        (if (box? _%value177616%_)
            (if (let ((__tmp183474 (unbox _%value177616%_)))
                  (declare (not safe))
                  (_%pred177625%_ __tmp183474))
                '#t
                '#f)
            '#f))))
  (define box-of?__case1
    (lambda (_%pred177590%_ _%value177591%_)
      (let ((_%pred177603%_
             (let ((_%val177600%_ _%pred177590%_))
               (if (procedure? _%val177600%_)
                   _%val177600%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@455.6-455.10"
                        '(procedure? val)
                        _%val177600%_))
                     '#!void)))))
        (__box-of?__case1 _%pred177603%_ _%value177591%_))))
  (define box-of?__0
    (lambda (_%$%arg165079177553%_)
      (let* ((_%pred177555%_ _%$%arg165079177553%_)
             (_%pred177562%_
              (let ((_%val177559%_ _%pred177555%_))
                (if (procedure? _%val177559%_)
                    _%val177559%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/util
                         '(procedure? val)
                         _%val177559%_))
                      '#!void)))))
        (__box-of?__case0 _%pred177562%_))))
  (define box-of?__1
    (lambda (_%$%arg165080177569%_ _%$%arg165081177570%_)
      (let* ((_%pred177572%_ _%$%arg165080177569%_)
             (_%value177575%_ _%$%arg165081177570%_)
             (_%pred177582%_
              (let ((_%val177579%_ _%pred177572%_))
                (if (procedure? _%val177579%_)
                    _%val177579%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/util
                         '(procedure? val)
                         _%val177579%_))
                      '#!void)))))
        (__box-of?__case1 _%pred177582%_ _%value177575%_))))
  (define box-of?
    (lambda (_g183475_ #!optional (_g183476_ '#!missing-argument))
      (cond ((##eq? _g183476_ '#!missing-argument) (box-of?__0 _g183475_))
            (else (box-of?__1 _g183475_ _g183476_)))))
  (define __pair-of?__case0
    (lambda (_%head?177497%_ _%tail?177498%_)
      (let* ((_%head?177507%_ _%head?177497%_)
             (_%tail?177512%_ _%tail?177498%_))
        (lambda (_%val177522%_)
          (let* ((_%head?177524%_ _%head?177507%_)
                 (_%tail?177527%_ _%tail?177512%_)
                 (_%val177530%_ _%val177522%_)
                 (_%head?177537%_
                  (let ((_%val177534%_ _%head?177524%_)) _%val177534%_))
                 (_%tail?177549%_
                  (let ((_%val177546%_ _%tail?177527%_)) _%val177546%_)))
            (__pair-of?__case1
             _%head?177537%_
             _%tail?177549%_
             _%val177530%_))))))
  (define pair-of?__case0
    (lambda (_%head?177466%_ _%tail?177467%_)
      (let* ((_%head?177479%_
              (let ((_%val177476%_ _%head?177466%_))
                (if (procedure? _%val177476%_)
                    _%val177476%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@460.6-460.11"
                         '(procedure? val)
                         _%val177476%_))
                      '#!void))))
             (_%tail?177487%_
              (let ((_%val177484%_ _%tail?177467%_))
                (if (procedure? _%val177484%_)
                    _%val177484%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@460.27-460.32"
                         '(procedure? val)
                         _%val177484%_))
                      '#!void)))))
        (__pair-of?__case0 _%head?177479%_ _%tail?177487%_))))
  (define __pair-of?__case1
    (lambda (_%head?177440%_ _%tail?177441%_ _%val177442%_)
      (let* ((_%head?177451%_ _%head?177440%_)
             (_%tail?177456%_ _%tail?177441%_))
        (if (pair? _%val177442%_)
            (if (let ((__tmp183477 (##car _%val177442%_)))
                  (declare (not safe))
                  (_%head?177451%_ __tmp183477))
                (if (let ((__tmp183478 (##cdr _%val177442%_)))
                      (declare (not safe))
                      (_%tail?177456%_ __tmp183478))
                    '#t
                    '#f)
                '#f)
            '#f))))
  (define pair-of?__case1
    (lambda (_%head?177408%_ _%tail?177409%_ _%val177410%_)
      (let* ((_%head?177422%_
              (let ((_%val177419%_ _%head?177408%_))
                (if (procedure? _%val177419%_)
                    _%val177419%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@462.6-462.11"
                         '(procedure? val)
                         _%val177419%_))
                      '#!void))))
             (_%tail?177430%_
              (let ((_%val177427%_ _%tail?177409%_))
                (if (procedure? _%val177427%_)
                    _%val177427%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@462.27-462.32"
                         '(procedure? val)
                         _%val177427%_))
                      '#!void)))))
        (__pair-of?__case1 _%head?177422%_ _%tail?177430%_ _%val177410%_))))
  (define pair-of?__0
    (lambda (_%$%arg165267177349%_ _%$%arg165268177350%_)
      (let* ((_%head?177352%_ _%$%arg165267177349%_)
             (_%tail?177355%_ _%$%arg165268177350%_)
             (_%head?177362%_
              (let ((_%val177359%_ _%head?177352%_))
                (if (procedure? _%val177359%_)
                    _%val177359%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/util
                         '(procedure? val)
                         _%val177359%_))
                      '#!void))))
             (_%tail?177372%_
              (let ((_%val177369%_ _%tail?177355%_))
                (if (procedure? _%val177369%_)
                    _%val177369%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/util
                         '(procedure? val)
                         _%val177369%_))
                      '#!void)))))
        (__pair-of?__case0 _%head?177362%_ _%tail?177372%_))))
  (define pair-of?__1
    (lambda (_%$%arg165269177376%_ _%$%arg165270177377%_ _%$%arg165271177378%_)
      (let* ((_%head?177380%_ _%$%arg165269177376%_)
             (_%tail?177383%_ _%$%arg165270177377%_)
             (_%val177386%_ _%$%arg165271177378%_)
             (_%head?177393%_
              (let ((_%val177390%_ _%head?177380%_))
                (if (procedure? _%val177390%_)
                    _%val177390%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/util
                         '(procedure? val)
                         _%val177390%_))
                      '#!void))))
             (_%tail?177404%_
              (let ((_%val177401%_ _%tail?177383%_))
                (if (procedure? _%val177401%_)
                    _%val177401%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/util
                         '(procedure? val)
                         _%val177401%_))
                      '#!void)))))
        (__pair-of?__case1 _%head?177393%_ _%tail?177404%_ _%val177386%_))))
  (define pair-of?
    (lambda (_g183479_ _g183480_ #!optional (_g183481_ '#!missing-argument))
      (cond ((##eq? _g183481_ '#!missing-argument)
             (pair-of?__0 _g183479_ _g183480_))
            (else (pair-of?__1 _g183479_ _g183480_ _g183481_)))))
  (define __list-of?__case0
    (lambda (_%pred177307%_)
      (let ((_%pred177316%_ _%pred177307%_))
        (lambda (_%xs177328%_)
          (let* ((_%pred177330%_ _%pred177316%_)
                 (_%xs177333%_ _%xs177328%_)
                 (_%pred177340%_
                  (let ((_%val177337%_ _%pred177330%_)) _%val177337%_)))
            (__list-of?__case1 _%pred177340%_ _%xs177333%_))))))
  (define list-of?__case0
    (lambda (_%pred177283%_)
      (let ((_%pred177295%_
             (let ((_%val177292%_ _%pred177283%_))
               (if (procedure? _%val177292%_)
                   _%val177292%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@469.6-469.10"
                        '(procedure? val)
                        _%val177292%_))
                     '#!void)))))
        (__list-of?__case0 _%pred177295%_))))
  (define __list-of?__case1
    (lambda (_%pred177249%_ _%xs177250%_)
      (let ((_%pred177259%_ _%pred177249%_))
        (let _%loop177271%_ ((_%rest177273%_ _%xs177250%_)
                             (_%slow177274%_ _%xs177250%_)
                             (_%advance?177275%_ '#f))
          (if (pair? _%rest177273%_)
              (if (let ((__tmp183482 (##car _%rest177273%_)))
                    (declare (not safe))
                    (_%pred177259%_ __tmp183482))
                  (let ((_%next177279%_ (##cdr _%rest177273%_))
                        (_%slow177280%_
                         (if _%advance?177275%_
                             (cdr _%slow177274%_)
                             _%slow177274%_)))
                    (if (eq? _%next177279%_ _%slow177280%_)
                        '#f
                        (let ((__tmp183483 (not _%advance?177275%_)))
                          (declare (not safe))
                          (_%loop177271%_
                           _%next177279%_
                           _%slow177280%_
                           __tmp183483))))
                  '#f)
              (null? _%rest177273%_))))))
  (define list-of?__case1
    (lambda (_%pred177224%_ _%xs177225%_)
      (let ((_%pred177237%_
             (let ((_%val177234%_ _%pred177224%_))
               (if (procedure? _%val177234%_)
                   _%val177234%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@471.6-471.10"
                        '(procedure? val)
                        _%val177234%_))
                     '#!void)))))
        (__list-of?__case1 _%pred177237%_ _%xs177225%_))))
  (define list-of?__0
    (lambda (_%$%arg165495177187%_)
      (let* ((_%pred177189%_ _%$%arg165495177187%_)
             (_%pred177196%_
              (let ((_%val177193%_ _%pred177189%_))
                (if (procedure? _%val177193%_)
                    _%val177193%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/util
                         '(procedure? val)
                         _%val177193%_))
                      '#!void)))))
        (__list-of?__case0 _%pred177196%_))))
  (define list-of?__1
    (lambda (_%$%arg165496177203%_ _%$%arg165497177204%_)
      (let* ((_%pred177206%_ _%$%arg165496177203%_)
             (_%xs177209%_ _%$%arg165497177204%_)
             (_%pred177216%_
              (let ((_%val177213%_ _%pred177206%_))
                (if (procedure? _%val177213%_)
                    _%val177213%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/util
                         '(procedure? val)
                         _%val177213%_))
                      '#!void)))))
        (__list-of?__case1 _%pred177216%_ _%xs177209%_))))
  (define list-of?
    (lambda (_g183484_ #!optional (_g183485_ '#!missing-argument))
      (cond ((##eq? _g183485_ '#!missing-argument) (list-of?__0 _g183484_))
            (else (list-of?__1 _g183484_ _g183485_)))))
  (define __vector-of?__case0
    (lambda (_%pred177145%_)
      (let ((_%pred177154%_ _%pred177145%_))
        (lambda (_%v177166%_)
          (let* ((_%pred177168%_ _%pred177154%_)
                 (_%v177171%_ _%v177166%_)
                 (_%pred177178%_
                  (let ((_%val177175%_ _%pred177168%_)) _%val177175%_)))
            (__vector-of?__case1 _%pred177178%_ _%v177171%_))))))
  (define vector-of?__case0
    (lambda (_%pred177121%_)
      (let ((_%pred177133%_
             (let ((_%val177130%_ _%pred177121%_))
               (if (procedure? _%val177130%_)
                   _%val177130%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@485.6-485.10"
                        '(procedure? val)
                        _%val177130%_))
                     '#!void)))))
        (__vector-of?__case0 _%pred177133%_))))
  (define __vector-of?__case1
    (lambda (_%pred177090%_ _%v177091%_)
      (let ((_%pred177100%_ _%pred177090%_))
        (if (vector? _%v177091%_)
            (let ((_%n177112%_ (##vector-length _%v177091%_)))
              (let _%loop177114%_ ((_%i177116%_ '0))
                (let ((_%$e177118%_ (= _%i177116%_ _%n177112%_)))
                  (if _%$e177118%_
                      _%$e177118%_
                      (if (let ((__tmp183486
                                 (vector-ref _%v177091%_ _%i177116%_)))
                            (declare (not safe))
                            (_%pred177100%_ __tmp183486))
                          (let ((__tmp183487 (+ _%i177116%_ '1)))
                            (declare (not safe))
                            (_%loop177114%_ __tmp183487))
                          '#f)))))
            '#f))))
  (define vector-of?__case1
    (lambda (_%pred177065%_ _%v177066%_)
      (let ((_%pred177078%_
             (let ((_%val177075%_ _%pred177065%_))
               (if (procedure? _%val177075%_)
                   _%val177075%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@487.6-487.10"
                        '(procedure? val)
                        _%val177075%_))
                     '#!void)))))
        (__vector-of?__case1 _%pred177078%_ _%v177066%_))))
  (define vector-of?__0
    (lambda (_%$%arg165683177028%_)
      (let* ((_%pred177030%_ _%$%arg165683177028%_)
             (_%pred177037%_
              (let ((_%val177034%_ _%pred177030%_))
                (if (procedure? _%val177034%_)
                    _%val177034%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/util
                         '(procedure? val)
                         _%val177034%_))
                      '#!void)))))
        (__vector-of?__case0 _%pred177037%_))))
  (define vector-of?__1
    (lambda (_%$%arg165684177044%_ _%$%arg165685177045%_)
      (let* ((_%pred177047%_ _%$%arg165684177044%_)
             (_%v177050%_ _%$%arg165685177045%_)
             (_%pred177057%_
              (let ((_%val177054%_ _%pred177047%_))
                (if (procedure? _%val177054%_)
                    _%val177054%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/util
                         '(procedure? val)
                         _%val177054%_))
                      '#!void)))))
        (__vector-of?__case1 _%pred177057%_ _%v177050%_))))
  (define vector-of?
    (lambda (_g183488_ #!optional (_g183489_ '#!missing-argument))
      (cond ((##eq? _g183489_ '#!missing-argument) (vector-of?__0 _g183488_))
            (else (vector-of?__1 _g183488_ _g183489_)))))
  (define __plist-of?__case0
    (lambda (_%key?176972%_ _%value?176973%_)
      (let* ((_%key?176982%_ _%key?176972%_)
             (_%value?176987%_ _%value?176973%_))
        (lambda (_%xs176997%_)
          (let* ((_%key?176999%_ _%key?176982%_)
                 (_%value?177002%_ _%value?176987%_)
                 (_%xs177005%_ _%xs176997%_)
                 (_%key?177012%_
                  (let ((_%val177009%_ _%key?176999%_)) _%val177009%_))
                 (_%value?177024%_
                  (let ((_%val177021%_ _%value?177002%_)) _%val177021%_)))
            (__plist-of?__case1
             _%key?177012%_
             _%value?177024%_
             _%xs177005%_))))))
  (define plist-of?__case0
    (lambda (_%key?176941%_ _%value?176942%_)
      (let* ((_%key?176954%_
              (let ((_%val176951%_ _%key?176941%_))
                (if (procedure? _%val176951%_)
                    _%val176951%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@497.6-497.10"
                         '(procedure? val)
                         _%val176951%_))
                      '#!void))))
             (_%value?176962%_
              (let ((_%val176959%_ _%value?176942%_))
                (if (procedure? _%val176959%_)
                    _%val176959%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@497.26-497.32"
                         '(procedure? val)
                         _%val176959%_))
                      '#!void)))))
        (__plist-of?__case0 _%key?176954%_ _%value?176962%_))))
  (define __plist-of?__case1
    (lambda (_%key?176902%_ _%value?176903%_ _%xs176904%_)
      (let* ((_%key?176913%_ _%key?176902%_)
             (_%value?176918%_ _%value?176903%_))
        (let _%loop176928%_ ((_%rest176930%_ _%xs176904%_)
                             (_%slow176931%_ _%xs176904%_))
          (if (pair? _%rest176930%_)
              (if (let ((__tmp183490 (##car _%rest176930%_)))
                    (declare (not safe))
                    (_%key?176913%_ __tmp183490))
                  (let ((_%entry176935%_ (##cdr _%rest176930%_)))
                    (if (pair? _%entry176935%_)
                        (if (let ((__tmp183491 (##car _%entry176935%_)))
                              (declare (not safe))
                              (_%value?176918%_ __tmp183491))
                            (let ((_%next176937%_ (##cdr _%entry176935%_))
                                  (_%slow176938%_ (cdr _%slow176931%_)))
                              (if (eq? _%next176937%_ _%slow176938%_)
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%loop176928%_
                                     _%next176937%_
                                     _%slow176938%_))))
                            '#f)
                        '#f))
                  '#f)
              (null? _%rest176930%_))))))
  (define plist-of?__case1
    (lambda (_%key?176870%_ _%value?176871%_ _%xs176872%_)
      (let* ((_%key?176884%_
              (let ((_%val176881%_ _%key?176870%_))
                (if (procedure? _%val176881%_)
                    _%val176881%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@499.6-499.10"
                         '(procedure? val)
                         _%val176881%_))
                      '#!void))))
             (_%value?176892%_
              (let ((_%val176889%_ _%value?176871%_))
                (if (procedure? _%val176889%_)
                    _%val176889%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@499.26-499.32"
                         '(procedure? val)
                         _%val176889%_))
                      '#!void)))))
        (__plist-of?__case1 _%key?176884%_ _%value?176892%_ _%xs176872%_))))
  (define plist-of?__0
    (lambda (_%$%arg165871176811%_ _%$%arg165872176812%_)
      (let* ((_%key?176814%_ _%$%arg165871176811%_)
             (_%value?176817%_ _%$%arg165872176812%_)
             (_%key?176824%_
              (let ((_%val176821%_ _%key?176814%_))
                (if (procedure? _%val176821%_)
                    _%val176821%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/util
                         '(procedure? val)
                         _%val176821%_))
                      '#!void))))
             (_%value?176834%_
              (let ((_%val176831%_ _%value?176817%_))
                (if (procedure? _%val176831%_)
                    _%val176831%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/util
                         '(procedure? val)
                         _%val176831%_))
                      '#!void)))))
        (__plist-of?__case0 _%key?176824%_ _%value?176834%_))))
  (define plist-of?__1
    (lambda (_%$%arg165873176838%_ _%$%arg165874176839%_ _%$%arg165875176840%_)
      (let* ((_%key?176842%_ _%$%arg165873176838%_)
             (_%value?176845%_ _%$%arg165874176839%_)
             (_%xs176848%_ _%$%arg165875176840%_)
             (_%key?176855%_
              (let ((_%val176852%_ _%key?176842%_))
                (if (procedure? _%val176852%_)
                    _%val176852%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/util
                         '(procedure? val)
                         _%val176852%_))
                      '#!void))))
             (_%value?176866%_
              (let ((_%val176863%_ _%value?176845%_))
                (if (procedure? _%val176863%_)
                    _%val176863%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         'gerbil/runtime/util
                         '(procedure? val)
                         _%val176863%_))
                      '#!void)))))
        (__plist-of?__case1 _%key?176855%_ _%value?176866%_ _%xs176848%_))))
  (define plist-of?
    (lambda (_g183492_ _g183493_ #!optional (_g183494_ '#!missing-argument))
      (cond ((##eq? _g183494_ '#!missing-argument)
             (plist-of?__0 _g183492_ _g183493_))
            (else (plist-of?__1 _g183492_ _g183493_ _g183494_)))))
  (define __andmap1
    (lambda (_%f176749%_ _%lst176750%_)
      (let ((_%f176760%_ _%f176749%_))
        (let _%lp176773%_ ((_%rest176775%_ _%lst176750%_))
          (let* ((_%$%rest176777176785%_ _%rest176775%_)
                 (_%$%else176779176793%_ (lambda () '#t))
                 (_%$%K176781176799%_
                  (lambda (_%rest176796%_ _%x176797%_)
                    (if (let () (declare (not safe)) (_%f176760%_ _%x176797%_))
                        (let ()
                          (declare (not safe))
                          (_%lp176773%_ _%rest176796%_))
                        '#f))))
            (if (pair? _%$%rest176777176785%_)
                (let ((_%$%hd176782176802%_ (##car _%$%rest176777176785%_))
                      (_%$%tl176783176804%_ (##cdr _%$%rest176777176785%_)))
                  (let* ((_%x176807%_ _%$%hd176782176802%_)
                         (_%rest176809%_ _%$%tl176783176804%_))
                    (declare (not safe))
                    (_%$%K176781176799%_ _%rest176809%_ _%x176807%_)))
                (let () (declare (not safe)) (_%$%else176779176793%_))))))))
  (define andmap1
    (lambda (_%f176722%_ _%lst176723%_)
      (if (procedure? _%f176722%_)
          (let ((_%f176734%_ _%f176722%_))
            (declare (not safe))
            (__andmap1 _%f176734%_ _%lst176723%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@512.20-512.21"
               'procedure?
               _%f176722%_))
            '#!void))))
  (define __andmap2
    (lambda (_%f176623%_ _%lst1176624%_ _%lst2176625%_)
      (let ((_%f176635%_ _%f176623%_))
        (let _%lp176648%_ ((_%rest1176650%_ _%lst1176624%_)
                           (_%rest2176651%_ _%lst2176625%_))
          (let* ((_%$%rest1176653176661%_ _%rest1176650%_)
                 (_%$%else176655176669%_ (lambda () '#t))
                 (_%$%K176657176708%_
                  (lambda (_%rest1176672%_ _%x1176673%_)
                    (let* ((_%$%rest2176674176682%_ _%rest2176651%_)
                           (_%$%else176676176690%_ (lambda () '#t))
                           (_%$%K176678176696%_
                            (lambda (_%rest2176693%_ _%x2176694%_)
                              (if (let ()
                                    (declare (not safe))
                                    (_%f176635%_ _%x1176673%_ _%x2176694%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%lp176648%_
                                     _%rest1176672%_
                                     _%rest2176693%_))
                                  '#f))))
                      (if (pair? _%$%rest2176674176682%_)
                          (let ((_%$%hd176679176699%_
                                 (##car _%$%rest2176674176682%_))
                                (_%$%tl176680176701%_
                                 (##cdr _%$%rest2176674176682%_)))
                            (let* ((_%x2176704%_ _%$%hd176679176699%_)
                                   (_%rest2176706%_ _%$%tl176680176701%_))
                              (declare (not safe))
                              (_%$%K176678176696%_
                               _%rest2176706%_
                               _%x2176704%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else176676176690%_)))))))
            (if (pair? _%$%rest1176653176661%_)
                (let ((_%$%hd176658176711%_ (##car _%$%rest1176653176661%_))
                      (_%$%tl176659176713%_ (##cdr _%$%rest1176653176661%_)))
                  (let* ((_%x1176716%_ _%$%hd176658176711%_)
                         (_%rest1176718%_ _%$%tl176659176713%_))
                    (declare (not safe))
                    (_%$%K176657176708%_ _%rest1176718%_ _%x1176716%_)))
                (let () (declare (not safe)) (_%$%else176655176669%_))))))))
  (define andmap2
    (lambda (_%f176594%_ _%lst1176595%_ _%lst2176596%_)
      (if (procedure? _%f176594%_)
          (let ((_%f176607%_ _%f176594%_))
            (declare (not safe))
            (__andmap2 _%f176607%_ _%lst1176595%_ _%lst2176596%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@522.24-522.25"
               'procedure?
               _%f176594%_))
            '#!void))))
  (define __andmap__case0
    (lambda (_%f176567%_ _%lst176568%_)
      (let ((_%f176578%_ _%f176567%_))
        (declare (not safe))
        (__andmap1 _%f176578%_ _%lst176568%_))))
  (define andmap__case0
    (lambda (_%f176537%_ _%lst176538%_)
      (if (procedure? _%f176537%_)
          (let ((_%f176549%_ _%f176537%_))
            (declare (not safe))
            (__andmap__case0 _%f176549%_ _%lst176538%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@537.6-537.7"
               'procedure?
               _%f176537%_))
            '#!void))))
  (define __andmap__case1
    (lambda (_%f176507%_ _%lst1176508%_ _%lst2176509%_)
      (let ((_%f176519%_ _%f176507%_))
        (declare (not safe))
        (__andmap2 _%f176519%_ _%lst1176508%_ _%lst2176509%_))))
  (define andmap__case1
    (lambda (_%f176476%_ _%lst1176477%_ _%lst2176478%_)
      (if (procedure? _%f176476%_)
          (let ((_%f176489%_ _%f176476%_))
            (declare (not safe))
            (__andmap__case1 _%f176489%_ _%lst1176477%_ _%lst2176478%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@541.6-541.7"
               'procedure?
               _%f176476%_))
            '#!void))))
  (define andmap__0
    (lambda (_%$%arg166099176366%_ _%$%arg166100176367%_)
      (let* ((_%f176380%_ _%$%arg166099176366%_)
             (_%lst176383%_ _%$%arg166100176367%_))
        (if (procedure? _%f176380%_)
            (let ()
              (declare (not safe))
              (__andmap__case0 _%f176380%_ _%lst176383%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/util
                 'procedure?
                 _%f176380%_))
              '#!void)))))
  (define andmap__1
    (lambda (_%$%arg166101176389%_ _%$%arg166102176390%_ _%$%arg166103176391%_)
      (let* ((_%f176403%_ _%$%arg166101176389%_)
             (_%lst1176406%_ _%$%arg166102176390%_)
             (_%lst2176409%_ _%$%arg166103176391%_))
        (if (procedure? _%f176403%_)
            (let ()
              (declare (not safe))
              (__andmap__case1 _%f176403%_ _%lst1176406%_ _%lst2176409%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/util
                 'procedure?
                 _%f176403%_))
              '#!void)))))
  (define andmap__2
    (lambda (_%f176415%_
             _%lst1176416%_
             _%lst2176417%_
             _%lst3176418%_
             .
             _%rest176419%_)
      (if (procedure? _%f176415%_)
          (let ((_%f176429%_ _%f176415%_))
            (##apply __andmap*
                     _%f176429%_
                     _%lst1176416%_
                     _%lst2176417%_
                     _%lst3176418%_
                     _%rest176419%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@546.6-546.7"
               'procedure?
               _%f176415%_))
            '#!void))))
  (define andmap
    (lambda (_g183495_
             _g183496_
             #!optional
             (_g183497_ '#!missing-argument)
             (_g183498_ '#!missing-argument)
             #!rest
             _g183499_)
      (cond ((##eq? _g183497_ '#!missing-argument)
             (andmap__0 _g183495_ _g183496_))
            ((##eq? _g183498_ '#!missing-argument)
             (andmap__1 _g183495_ _g183496_ _g183497_))
            (else
             ((lambda (_%f176415%_
                       _%lst1176416%_
                       _%lst2176417%_
                       _%lst3176418%_
                       _%rest176419%_)
                (##apply andmap__2
                         _%f176415%_
                         _%lst1176416%_
                         _%lst2176417%_
                         _%lst3176418%_
                         _%rest176419%_))
              _g183495_
              _g183496_
              _g183497_
              _g183498_
              _g183499_)))))
  (define __andmap*
    (lambda (_%f176318%_ . _%rest176319%_)
      (let ((_%f176328%_ _%f176318%_))
        (let _%recur176340%_ ((_%rest176342%_ _%rest176319%_))
          (if (let* ((_%f176352%_ pair?) (_%lst176355%_ _%rest176342%_))
                (declare (not safe))
                (__andmap1 _%f176352%_ _%lst176355%_))
              (if (##apply _%f176328%_ (map car _%rest176342%_))
                  (let ((__tmp183500 (map cdr _%rest176342%_)))
                    (declare (not safe))
                    (_%recur176340%_ __tmp183500))
                  '#f)
              '#t)))))
  (define andmap*
    (lambda (_%f176293%_ . _%rest176294%_)
      (let ((_%f176306%_
             (let ((_%val176303%_ _%f176293%_))
               (if (procedure? _%val176303%_)
                   _%val176303%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@554.16-554.17"
                        '(procedure? val)
                        _%val176303%_))
                     '#!void)))))
        (##apply __andmap* _%f176306%_ _%rest176294%_))))
  (define __ormap1
    (lambda (_%f176229%_ _%lst176230%_)
      (let ((_%f176240%_ _%f176229%_))
        (let _%lp176253%_ ((_%rest176255%_ _%lst176230%_))
          (let* ((_%$%rest176256176264%_ _%rest176255%_)
                 (_%$%else176258176272%_ (lambda () '#f))
                 (_%$%K176260176281%_
                  (lambda (_%rest176275%_ _%x176276%_)
                    (let ((_%$e176278%_
                           (let ()
                             (declare (not safe))
                             (_%f176240%_ _%x176276%_))))
                      (if _%$e176278%_
                          _%$e176278%_
                          (let ()
                            (declare (not safe))
                            (_%lp176253%_ _%rest176275%_)))))))
            (if (pair? _%$%rest176256176264%_)
                (let ((_%$%hd176261176284%_ (##car _%$%rest176256176264%_))
                      (_%$%tl176262176286%_ (##cdr _%$%rest176256176264%_)))
                  (let* ((_%x176289%_ _%$%hd176261176284%_)
                         (_%rest176291%_ _%$%tl176262176286%_))
                    (declare (not safe))
                    (_%$%K176260176281%_ _%rest176291%_ _%x176289%_)))
                (let () (declare (not safe)) (_%$%else176258176272%_))))))))
  (define ormap1
    (lambda (_%f176201%_ _%lst176202%_)
      (if (procedure? _%f176201%_)
          (let ((_%f176213%_ _%f176201%_))
            (declare (not safe))
            (__ormap1 _%f176213%_ _%lst176202%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@563.21-563.22"
               'procedure?
               _%f176201%_))
            '#!void))))
  (define __ormap2
    (lambda (_%f176099%_ _%lst1176100%_ _%lst2176101%_)
      (let ((_%f176111%_ _%f176099%_))
        (let _%lp176124%_ ((_%rest1176126%_ _%lst1176100%_)
                           (_%rest2176127%_ _%lst2176101%_))
          (let* ((_%$%rest1176128176136%_ _%rest1176126%_)
                 (_%$%else176130176144%_ (lambda () '#f))
                 (_%$%K176132176186%_
                  (lambda (_%rest1176147%_ _%x1176148%_)
                    (let* ((_%$%rest2176149176157%_ _%rest2176127%_)
                           (_%$%else176151176165%_ (lambda () '#f))
                           (_%$%K176153176174%_
                            (lambda (_%rest2176168%_ _%x2176169%_)
                              (let ((_%$e176171%_
                                     (let ()
                                       (declare (not safe))
                                       (_%f176111%_
                                        _%x1176148%_
                                        _%x2176169%_))))
                                (if _%$e176171%_
                                    _%$e176171%_
                                    (let ()
                                      (declare (not safe))
                                      (_%lp176124%_
                                       _%rest1176147%_
                                       _%rest2176168%_)))))))
                      (if (pair? _%$%rest2176149176157%_)
                          (let ((_%$%hd176154176177%_
                                 (##car _%$%rest2176149176157%_))
                                (_%$%tl176155176179%_
                                 (##cdr _%$%rest2176149176157%_)))
                            (let* ((_%x2176182%_ _%$%hd176154176177%_)
                                   (_%rest2176184%_ _%$%tl176155176179%_))
                              (declare (not safe))
                              (_%$%K176153176174%_
                               _%rest2176184%_
                               _%x2176182%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else176151176165%_)))))))
            (if (pair? _%$%rest1176128176136%_)
                (let ((_%$%hd176133176189%_ (##car _%$%rest1176128176136%_))
                      (_%$%tl176134176191%_ (##cdr _%$%rest1176128176136%_)))
                  (let* ((_%x1176194%_ _%$%hd176133176189%_)
                         (_%rest1176196%_ _%$%tl176134176191%_))
                    (declare (not safe))
                    (_%$%K176132176186%_ _%rest1176196%_ _%x1176194%_)))
                (let () (declare (not safe)) (_%$%else176130176144%_))))))))
  (define ormap2
    (lambda (_%f176069%_ _%lst1176070%_ _%lst2176071%_)
      (if (procedure? _%f176069%_)
          (let ((_%f176082%_ _%f176069%_))
            (declare (not safe))
            (__ormap2 _%f176082%_ _%lst1176070%_ _%lst2176071%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@572.25-572.26"
               'procedure?
               _%f176069%_))
            '#!void))))
  (define __ormap__case0
    (lambda (_%f176041%_ _%lst176042%_)
      (let ((_%f176052%_ _%f176041%_))
        (declare (not safe))
        (__ormap1 _%f176052%_ _%lst176042%_))))
  (define ormap__case0
    (lambda (_%f176010%_ _%lst176011%_)
      (if (procedure? _%f176010%_)
          (let ((_%f176022%_ _%f176010%_))
            (declare (not safe))
            (__ormap__case0 _%f176022%_ _%lst176011%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@586.6-586.7"
               'procedure?
               _%f176010%_))
            '#!void))))
  (define __ormap__case1
    (lambda (_%f175979%_ _%lst1175980%_ _%lst2175981%_)
      (let ((_%f175991%_ _%f175979%_))
        (declare (not safe))
        (__ormap2 _%f175991%_ _%lst1175980%_ _%lst2175981%_))))
  (define ormap__case1
    (lambda (_%f175947%_ _%lst1175948%_ _%lst2175949%_)
      (if (procedure? _%f175947%_)
          (let ((_%f175960%_ _%f175947%_))
            (declare (not safe))
            (__ormap__case1 _%f175960%_ _%lst1175948%_ _%lst2175949%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@590.6-590.7"
               'procedure?
               _%f175947%_))
            '#!void))))
  (define ormap__0
    (lambda (_%$%arg166493175832%_ _%$%arg166494175833%_)
      (let* ((_%f175848%_ _%$%arg166493175832%_)
             (_%lst175851%_ _%$%arg166494175833%_))
        (if (procedure? _%f175848%_)
            (let ()
              (declare (not safe))
              (__ormap__case0 _%f175848%_ _%lst175851%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/util
                 'procedure?
                 _%f175848%_))
              '#!void)))))
  (define ormap__1
    (lambda (_%$%arg166495175857%_ _%$%arg166496175858%_ _%$%arg166497175859%_)
      (let* ((_%f175873%_ _%$%arg166495175857%_)
             (_%lst1175876%_ _%$%arg166496175858%_)
             (_%lst2175879%_ _%$%arg166497175859%_))
        (if (procedure? _%f175873%_)
            (let ()
              (declare (not safe))
              (__ormap__case1 _%f175873%_ _%lst1175876%_ _%lst2175879%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/util
                 'procedure?
                 _%f175873%_))
              '#!void)))))
  (define ormap__2
    (lambda (_%f175885%_
             _%lst1175886%_
             _%lst2175887%_
             _%lst3175888%_
             .
             _%rest175889%_)
      (if (procedure? _%f175885%_)
          (let ((_%f175899%_ _%f175885%_))
            (##apply __ormap*
                     _%f175899%_
                     _%lst1175886%_
                     _%lst2175887%_
                     _%lst3175888%_
                     _%rest175889%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@595.6-595.7"
               'procedure?
               _%f175885%_))
            '#!void))))
  (define ormap
    (lambda (_g183501_
             _g183502_
             #!optional
             (_g183503_ '#!missing-argument)
             (_g183504_ '#!missing-argument)
             #!rest
             _g183505_)
      (cond ((##eq? _g183503_ '#!missing-argument)
             (ormap__0 _g183501_ _g183502_))
            ((##eq? _g183504_ '#!missing-argument)
             (ormap__1 _g183501_ _g183502_ _g183503_))
            (else
             ((lambda (_%f175885%_
                       _%lst1175886%_
                       _%lst2175887%_
                       _%lst3175888%_
                       _%rest175889%_)
                (##apply ormap__2
                         _%f175885%_
                         _%lst1175886%_
                         _%lst2175887%_
                         _%lst3175888%_
                         _%rest175889%_))
              _g183501_
              _g183502_
              _g183503_
              _g183504_
              _g183505_)))))
  (define __ormap*
    (lambda (_%f175782%_ . _%rest175783%_)
      (let ((_%f175792%_ _%f175782%_))
        (let _%recur175804%_ ((_%rest175806%_ _%rest175783%_))
          (if (let* ((_%f175814%_ pair?) (_%lst175817%_ _%rest175806%_))
                (declare (not safe))
                (__andmap1 _%f175814%_ _%lst175817%_))
              (let ((_%$e175823%_
                     (##apply _%f175792%_ (map car _%rest175806%_))))
                (if _%$e175823%_
                    _%$e175823%_
                    (let ((__tmp183506 (map cdr _%rest175806%_)))
                      (declare (not safe))
                      (_%recur175804%_ __tmp183506))))
              '#f)))))
  (define ormap*
    (lambda (_%f175757%_ . _%rest175758%_)
      (let ((_%f175770%_
             (let ((_%val175767%_ _%f175757%_))
               (if (procedure? _%val175767%_)
                   _%val175767%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@603.15-603.16"
                        '(procedure? val)
                        _%val175767%_))
                     '#!void)))))
        (##apply __ormap* _%f175770%_ _%rest175758%_))))
  (define __filter-map1
    (lambda (_%f175680%_ _%lst175681%_)
      (let ((_%f175691%_ _%f175680%_))
        (let _%recur175704%_ ((_%rest175706%_ _%lst175681%_))
          (let* ((_%$%rest175707175715%_ _%rest175706%_)
                 (_%$%else175709175723%_ (lambda () '()))
                 (_%$%K175711175745%_
                  (lambda (_%rest175726%_ _%x175727%_)
                    (let ((_%$e175729%_
                           (let ()
                             (declare (not safe))
                             (_%f175691%_ _%x175727%_))))
                      (if _%$e175729%_
                          (let ((_%r175741%_ _%$e175729%_))
                            (cons _%r175741%_
                                  (let ()
                                    (declare (not safe))
                                    (_%recur175704%_ _%rest175726%_))))
                          (let ()
                            (declare (not safe))
                            (_%recur175704%_ _%rest175726%_)))))))
            (if (pair? _%$%rest175707175715%_)
                (let ((_%$%hd175712175748%_ (##car _%$%rest175707175715%_))
                      (_%$%tl175713175750%_ (##cdr _%$%rest175707175715%_)))
                  (let* ((_%x175753%_ _%$%hd175712175748%_)
                         (_%rest175755%_ _%$%tl175713175750%_))
                    (declare (not safe))
                    (_%$%K175711175745%_ _%rest175755%_ _%x175753%_)))
                (let () (declare (not safe)) (_%$%else175709175723%_))))))))
  (define filter-map1
    (lambda (_%f175652%_ _%lst175653%_)
      (if (procedure? _%f175652%_)
          (let ((_%f175664%_ _%f175652%_))
            (declare (not safe))
            (__filter-map1 _%f175664%_ _%lst175653%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@610.26-610.27"
               'procedure?
               _%f175652%_))
            '#!void))))
  (define __filter-map2
    (lambda (_%f175533%_ _%lst1175534%_ _%lst2175535%_)
      (let ((_%f175545%_ _%f175533%_))
        (let _%recur175558%_ ((_%rest1175560%_ _%lst1175534%_)
                              (_%rest2175561%_ _%lst2175535%_))
          (let* ((_%$%rest1175562175570%_ _%rest1175560%_)
                 (_%$%else175564175578%_ (lambda () '()))
                 (_%$%K175566175637%_
                  (lambda (_%rest1175581%_ _%x1175582%_)
                    (let* ((_%$%rest2175583175591%_ _%rest2175561%_)
                           (_%$%else175585175599%_ (lambda () '()))
                           (_%$%K175587175625%_
                            (lambda (_%rest2175602%_ _%x2175603%_)
                              (let ((_%$e175605%_
                                     (let ()
                                       (declare (not safe))
                                       (_%f175545%_
                                        _%x1175582%_
                                        _%x2175603%_))))
                                (if _%$e175605%_
                                    (let ((_%r175621%_ _%$e175605%_))
                                      (cons _%r175621%_
                                            (let ()
                                              (declare (not safe))
                                              (_%recur175558%_
                                               _%rest1175581%_
                                               _%rest2175602%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%recur175558%_
                                       _%rest1175581%_
                                       _%rest2175602%_)))))))
                      (if (pair? _%$%rest2175583175591%_)
                          (let ((_%$%hd175588175628%_
                                 (##car _%$%rest2175583175591%_))
                                (_%$%tl175589175630%_
                                 (##cdr _%$%rest2175583175591%_)))
                            (let* ((_%x2175633%_ _%$%hd175588175628%_)
                                   (_%rest2175635%_ _%$%tl175589175630%_))
                              (declare (not safe))
                              (_%$%K175587175625%_
                               _%rest2175635%_
                               _%x2175633%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else175585175599%_)))))))
            (if (pair? _%$%rest1175562175570%_)
                (let ((_%$%hd175567175640%_ (##car _%$%rest1175562175570%_))
                      (_%$%tl175568175642%_ (##cdr _%$%rest1175562175570%_)))
                  (let* ((_%x1175645%_ _%$%hd175567175640%_)
                         (_%rest1175647%_ _%$%tl175568175642%_))
                    (declare (not safe))
                    (_%$%K175566175637%_ _%rest1175647%_ _%x1175645%_)))
                (let () (declare (not safe)) (_%$%else175564175578%_))))))))
  (define filter-map2
    (lambda (_%f175503%_ _%lst1175504%_ _%lst2175505%_)
      (if (procedure? _%f175503%_)
          (let ((_%f175516%_ _%f175503%_))
            (declare (not safe))
            (__filter-map2 _%f175516%_ _%lst1175504%_ _%lst2175505%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@621.30-621.31"
               'procedure?
               _%f175503%_))
            '#!void))))
  (define __filter-map__case0
    (lambda (_%f175475%_ _%lst175476%_)
      (let ((_%f175486%_ _%f175475%_))
        (declare (not safe))
        (__filter-map1 _%f175486%_ _%lst175476%_))))
  (define filter-map__case0
    (lambda (_%f175444%_ _%lst175445%_)
      (if (procedure? _%f175444%_)
          (let ((_%f175456%_ _%f175444%_))
            (declare (not safe))
            (__filter-map__case0 _%f175456%_ _%lst175445%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@637.6-637.7"
               'procedure?
               _%f175444%_))
            '#!void))))
  (define __filter-map__case1
    (lambda (_%f175413%_ _%lst1175414%_ _%lst2175415%_)
      (let ((_%f175425%_ _%f175413%_))
        (declare (not safe))
        (__filter-map2 _%f175425%_ _%lst1175414%_ _%lst2175415%_))))
  (define filter-map__case1
    (lambda (_%f175381%_ _%lst1175382%_ _%lst2175383%_)
      (if (procedure? _%f175381%_)
          (let ((_%f175394%_ _%f175381%_))
            (declare (not safe))
            (__filter-map__case1 _%f175394%_ _%lst1175382%_ _%lst2175383%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@641.6-641.7"
               'procedure?
               _%f175381%_))
            '#!void))))
  (define filter-map__0
    (lambda (_%$%arg166887175266%_ _%$%arg166888175267%_)
      (let* ((_%f175282%_ _%$%arg166887175266%_)
             (_%lst175285%_ _%$%arg166888175267%_))
        (if (procedure? _%f175282%_)
            (let ()
              (declare (not safe))
              (__filter-map__case0 _%f175282%_ _%lst175285%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/util
                 'procedure?
                 _%f175282%_))
              '#!void)))))
  (define filter-map__1
    (lambda (_%$%arg166889175291%_ _%$%arg166890175292%_ _%$%arg166891175293%_)
      (let* ((_%f175307%_ _%$%arg166889175291%_)
             (_%lst1175310%_ _%$%arg166890175292%_)
             (_%lst2175313%_ _%$%arg166891175293%_))
        (if (procedure? _%f175307%_)
            (let ()
              (declare (not safe))
              (__filter-map__case1 _%f175307%_ _%lst1175310%_ _%lst2175313%_))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 'gerbil/runtime/util
                 'procedure?
                 _%f175307%_))
              '#!void)))))
  (define filter-map__2
    (lambda (_%f175319%_
             _%lst1175320%_
             _%lst2175321%_
             _%lst3175322%_
             .
             _%rest175323%_)
      (if (procedure? _%f175319%_)
          (let ((_%f175333%_ _%f175319%_))
            (##apply __filter-map*
                     _%f175333%_
                     _%lst1175320%_
                     _%lst2175321%_
                     _%lst3175322%_
                     _%rest175323%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@646.6-646.7"
               'procedure?
               _%f175319%_))
            '#!void))))
  (define filter-map
    (lambda (_g183507_
             _g183508_
             #!optional
             (_g183509_ '#!missing-argument)
             (_g183510_ '#!missing-argument)
             #!rest
             _g183511_)
      (cond ((##eq? _g183509_ '#!missing-argument)
             (filter-map__0 _g183507_ _g183508_))
            ((##eq? _g183510_ '#!missing-argument)
             (filter-map__1 _g183507_ _g183508_ _g183509_))
            (else
             ((lambda (_%f175319%_
                       _%lst1175320%_
                       _%lst2175321%_
                       _%lst3175322%_
                       _%rest175323%_)
                (##apply filter-map__2
                         _%f175319%_
                         _%lst1175320%_
                         _%lst2175321%_
                         _%lst3175322%_
                         _%rest175323%_))
              _g183507_
              _g183508_
              _g183509_
              _g183510_
              _g183511_)))))
  (define __filter-map*
    (lambda (_%f175213%_ . _%rest175214%_)
      (let ((_%f175223%_ _%f175213%_))
        (let _%recur175235%_ ((_%rest175237%_ _%rest175214%_))
          (if (let* ((_%f175245%_ pair?) (_%lst175248%_ _%rest175237%_))
                (declare (not safe))
                (__andmap1 _%f175245%_ _%lst175248%_))
              (let ((_%$e175254%_
                     (##apply _%f175223%_ (map car _%rest175237%_))))
                (if _%$e175254%_
                    (let ((_%r175257%_ _%$e175254%_))
                      (cons _%r175257%_
                            (let ((__tmp183512 (map cdr _%rest175237%_)))
                              (declare (not safe))
                              (_%recur175235%_ __tmp183512))))
                    (let ((__tmp183513 (map cdr _%rest175237%_)))
                      (declare (not safe))
                      (_%recur175235%_ __tmp183513))))
              '())))))
  (define filter-map*
    (lambda (_%f175188%_ . _%rest175189%_)
      (let ((_%f175201%_
             (let ((_%val175198%_ _%f175188%_))
               (if (procedure? _%val175198%_)
                   _%val175198%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@654.20-654.21"
                        '(procedure? val)
                        _%val175198%_))
                     '#!void)))))
        (##apply __filter-map* _%f175201%_ _%rest175189%_))))
  (define agetq__case1
    (lambda (_%key175159%_ _%lst175160%_ _%default175161%_)
      (let* ((_%default175172%_ _%default175161%_)
             (_%$e175184%_
              (if (pair? _%lst175160%_)
                  (assq _%key175159%_ _%lst175160%_)
                  '#f)))
        (if _%$e175184%_ (##cdr _%$e175184%_) _%default175172%_))))
  (define agetq__0
    (lambda (_%key175127%_ _%lst175128%_)
      (let ((_%$e175147%_
             (if (pair? _%lst175128%_)
                 (assq _%key175127%_ _%lst175128%_)
                 '#f)))
        (if _%$e175147%_ (##cdr _%$e175147%_) '#f))))
  (define agetq
    (lambda (_g183514_ _g183515_ #!optional (_g183516_ '#!missing-argument))
      (cond ((##eq? _g183516_ '#!missing-argument)
             (agetq__0 _g183514_ _g183515_))
            (else
             ((lambda (_%$%arg167505175151%_
                       _%$%arg167506175152%_
                       _%$%arg167507175153%_)
                (let ()
                  (declare (not safe))
                  (agetq__case1
                   _%$%arg167505175151%_
                   _%$%arg167506175152%_
                   _%$%arg167507175153%_)))
              _g183514_
              _g183515_
              _g183516_)))))
  (define agetq/else
    (lambda (_%key175090%_ _%lst175092%_ _%on-miss175094%_)
      (if (procedure? _%on-miss175094%_)
          (let* ((_%on-miss175106%_ _%on-miss175094%_)
                 (_%$e175119%_
                  (if (pair? _%lst175092%_)
                      (assq _%key175090%_ _%lst175092%_)
                      '#f)))
            (if _%$e175119%_
                (##cdr _%$e175119%_)
                (let () (declare (not safe)) (_%on-miss175106%_))))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               'gerbil/runtime/util
               'procedure?
               _%on-miss175094%_))
            '#!void))))
  (define agetv__case1
    (lambda (_%key175054%_ _%lst175055%_ _%default175056%_)
      (let* ((_%default175067%_ _%default175056%_)
             (_%$e175079%_
              (if (pair? _%lst175055%_)
                  (assv _%key175054%_ _%lst175055%_)
                  '#f)))
        (if _%$e175079%_ (##cdr _%$e175079%_) _%default175067%_))))
  (define agetv__0
    (lambda (_%key175022%_ _%lst175023%_)
      (let ((_%$e175042%_
             (if (pair? _%lst175023%_)
                 (assv _%key175022%_ _%lst175023%_)
                 '#f)))
        (if _%$e175042%_ (##cdr _%$e175042%_) '#f))))
  (define agetv
    (lambda (_g183517_ _g183518_ #!optional (_g183519_ '#!missing-argument))
      (cond ((##eq? _g183519_ '#!missing-argument)
             (agetv__0 _g183517_ _g183518_))
            (else
             ((lambda (_%$%arg167733175046%_
                       _%$%arg167734175047%_
                       _%$%arg167735175048%_)
                (let ()
                  (declare (not safe))
                  (agetv__case1
                   _%$%arg167733175046%_
                   _%$%arg167734175047%_
                   _%$%arg167735175048%_)))
              _g183517_
              _g183518_
              _g183519_)))))
  (define agetv/else
    (lambda (_%key174985%_ _%lst174987%_ _%on-miss174989%_)
      (if (procedure? _%on-miss174989%_)
          (let* ((_%on-miss175001%_ _%on-miss174989%_)
                 (_%$e175014%_
                  (if (pair? _%lst174987%_)
                      (assv _%key174985%_ _%lst174987%_)
                      '#f)))
            (if _%$e175014%_
                (##cdr _%$e175014%_)
                (let () (declare (not safe)) (_%on-miss175001%_))))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               'gerbil/runtime/util
               'procedure?
               _%on-miss174989%_))
            '#!void))))
  (define aget__case1
    (lambda (_%key174949%_ _%lst174950%_ _%default174951%_)
      (let* ((_%default174962%_ _%default174951%_)
             (_%$e174974%_
              (if (pair? _%lst174950%_)
                  (assoc _%key174949%_ _%lst174950%_)
                  '#f)))
        (if _%$e174974%_ (##cdr _%$e174974%_) _%default174962%_))))
  (define aget__0
    (lambda (_%key174917%_ _%lst174918%_)
      (let ((_%$e174937%_
             (if (pair? _%lst174918%_)
                 (assoc _%key174917%_ _%lst174918%_)
                 '#f)))
        (if _%$e174937%_ (##cdr _%$e174937%_) '#f))))
  (define aget
    (lambda (_g183520_ _g183521_ #!optional (_g183522_ '#!missing-argument))
      (cond ((##eq? _g183522_ '#!missing-argument)
             (aget__0 _g183520_ _g183521_))
            (else
             ((lambda (_%$%arg167961174941%_
                       _%$%arg167962174942%_
                       _%$%arg167963174943%_)
                (let ()
                  (declare (not safe))
                  (aget__case1
                   _%$%arg167961174941%_
                   _%$%arg167962174942%_
                   _%$%arg167963174943%_)))
              _g183520_
              _g183521_
              _g183522_)))))
  (define aget/else
    (lambda (_%key174880%_ _%lst174882%_ _%on-miss174884%_)
      (if (procedure? _%on-miss174884%_)
          (let* ((_%on-miss174896%_ _%on-miss174884%_)
                 (_%$e174909%_
                  (if (pair? _%lst174882%_)
                      (assoc _%key174880%_ _%lst174882%_)
                      '#f)))
            (if _%$e174909%_
                (##cdr _%$e174909%_)
                (let () (declare (not safe)) (_%on-miss174896%_))))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               'gerbil/runtime/util
               'procedure?
               _%on-miss174884%_))
            '#!void))))
  (define assgetq agetq)
  (define assgetv agetv)
  (define assget aget)
  (define pgetq__case1
    (lambda (_%key174797%_ _%lst174798%_ _%default174799%_)
      (let ((_%default174810%_ _%default174799%_))
        (let _%lp174822%_ ((_%rest174825%_ _%lst174798%_))
          (let* ((_%$%rest174827174837%_ _%rest174825%_)
                 (_%$%else174829174845%_ (lambda () _%default174810%_))
                 (_%$%K174831174854%_
                  (lambda (_%rest174848%_ _%v174849%_ _%k174851%_)
                    (if (eq? _%k174851%_ _%key174797%_)
                        _%v174849%_
                        (let ()
                          (declare (not safe))
                          (_%lp174822%_ _%rest174848%_))))))
            (if (pair? _%$%rest174827174837%_)
                (let ((_%$%hd174832174857%_ (##car _%$%rest174827174837%_))
                      (_%$%tl174833174859%_ (##cdr _%$%rest174827174837%_)))
                  (let ((_%k174862%_ _%$%hd174832174857%_))
                    (if (pair? _%$%tl174833174859%_)
                        (let ((_%$%hd174834174864%_
                               (##car _%$%tl174833174859%_))
                              (_%$%tl174835174866%_
                               (##cdr _%$%tl174833174859%_)))
                          (let* ((_%v174869%_ _%$%hd174834174864%_)
                                 (_%rest174871%_ _%$%tl174835174866%_))
                            (declare (not safe))
                            (_%$%K174831174854%_
                             _%rest174871%_
                             _%v174869%_
                             _%k174862%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else174829174845%_)))))
                (let () (declare (not safe)) (_%$%else174829174845%_))))))))
  (define pgetq__0
    (lambda (_%key174718%_ _%lst174719%_)
      (let _%lp174738%_ ((_%rest174741%_ _%lst174719%_))
        (let* ((_%$%rest174743174753%_ _%rest174741%_)
               (_%$%else174745174761%_ (lambda () '#f))
               (_%$%K174747174770%_
                (lambda (_%rest174764%_ _%v174765%_ _%k174767%_)
                  (if (eq? _%k174767%_ _%key174718%_)
                      _%v174765%_
                      (let ()
                        (declare (not safe))
                        (_%lp174738%_ _%rest174764%_))))))
          (if (pair? _%$%rest174743174753%_)
              (let ((_%$%hd174748174773%_ (##car _%$%rest174743174753%_))
                    (_%$%tl174749174775%_ (##cdr _%$%rest174743174753%_)))
                (let ((_%k174778%_ _%$%hd174748174773%_))
                  (if (pair? _%$%tl174749174775%_)
                      (let ((_%$%hd174750174780%_ (##car _%$%tl174749174775%_))
                            (_%$%tl174751174782%_
                             (##cdr _%$%tl174749174775%_)))
                        (let* ((_%v174785%_ _%$%hd174750174780%_)
                               (_%rest174787%_ _%$%tl174751174782%_))
                          (declare (not safe))
                          (_%$%K174747174770%_
                           _%rest174787%_
                           _%v174785%_
                           _%k174778%_)))
                      (let () (declare (not safe)) (_%$%else174745174761%_)))))
              (let () (declare (not safe)) (_%$%else174745174761%_)))))))
  (define pgetq
    (lambda (_g183523_ _g183524_ #!optional (_g183525_ '#!missing-argument))
      (cond ((##eq? _g183525_ '#!missing-argument)
             (pgetq__0 _g183523_ _g183524_))
            (else
             ((lambda (_%$%arg168411174789%_
                       _%$%arg168412174790%_
                       _%$%arg168413174791%_)
                (let ()
                  (declare (not safe))
                  (pgetq__case1
                   _%$%arg168411174789%_
                   _%$%arg168412174790%_
                   _%$%arg168413174791%_)))
              _g183523_
              _g183524_
              _g183525_)))))
  (define pgetq/else
    (lambda (_%key174634%_ _%lst174636%_ _%on-miss174638%_)
      (if (procedure? _%on-miss174638%_)
          (let ((_%on-miss174650%_ _%on-miss174638%_))
            (let _%lp174663%_ ((_%rest174666%_ _%lst174636%_))
              (let* ((_%$%rest174668174678%_ _%rest174666%_)
                     (_%$%else174670174686%_
                      (lambda ()
                        (let () (declare (not safe)) (_%on-miss174650%_))))
                     (_%$%K174672174695%_
                      (lambda (_%rest174689%_ _%v174690%_ _%k174692%_)
                        (if (eq? _%k174692%_ _%key174634%_)
                            _%v174690%_
                            (let ()
                              (declare (not safe))
                              (_%lp174663%_ _%rest174689%_))))))
                (if (pair? _%$%rest174668174678%_)
                    (let ((_%$%hd174673174698%_ (##car _%$%rest174668174678%_))
                          (_%$%tl174674174700%_
                           (##cdr _%$%rest174668174678%_)))
                      (let ((_%k174703%_ _%$%hd174673174698%_))
                        (if (pair? _%$%tl174674174700%_)
                            (let ((_%$%hd174675174705%_
                                   (##car _%$%tl174674174700%_))
                                  (_%$%tl174676174707%_
                                   (##cdr _%$%tl174674174700%_)))
                              (let* ((_%v174710%_ _%$%hd174675174705%_)
                                     (_%rest174712%_ _%$%tl174676174707%_))
                                (declare (not safe))
                                (_%$%K174672174695%_
                                 _%rest174712%_
                                 _%v174710%_
                                 _%k174703%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else174670174686%_)))))
                    (let () (declare (not safe)) (_%$%else174670174686%_))))))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               'gerbil/runtime/util
               'procedure?
               _%on-miss174638%_))
            '#!void))))
  (define pgetv__case1
    (lambda (_%key174551%_ _%lst174552%_ _%default174553%_)
      (let ((_%default174564%_ _%default174553%_))
        (let _%lp174576%_ ((_%rest174579%_ _%lst174552%_))
          (let* ((_%$%rest174581174591%_ _%rest174579%_)
                 (_%$%else174583174599%_ (lambda () _%default174564%_))
                 (_%$%K174585174608%_
                  (lambda (_%rest174602%_ _%v174603%_ _%k174605%_)
                    (if (eqv? _%k174605%_ _%key174551%_)
                        _%v174603%_
                        (let ()
                          (declare (not safe))
                          (_%lp174576%_ _%rest174602%_))))))
            (if (pair? _%$%rest174581174591%_)
                (let ((_%$%hd174586174611%_ (##car _%$%rest174581174591%_))
                      (_%$%tl174587174613%_ (##cdr _%$%rest174581174591%_)))
                  (let ((_%k174616%_ _%$%hd174586174611%_))
                    (if (pair? _%$%tl174587174613%_)
                        (let ((_%$%hd174588174618%_
                               (##car _%$%tl174587174613%_))
                              (_%$%tl174589174620%_
                               (##cdr _%$%tl174587174613%_)))
                          (let* ((_%v174623%_ _%$%hd174588174618%_)
                                 (_%rest174625%_ _%$%tl174589174620%_))
                            (declare (not safe))
                            (_%$%K174585174608%_
                             _%rest174625%_
                             _%v174623%_
                             _%k174616%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else174583174599%_)))))
                (let () (declare (not safe)) (_%$%else174583174599%_))))))))
  (define pgetv__0
    (lambda (_%key174472%_ _%lst174473%_)
      (let _%lp174492%_ ((_%rest174495%_ _%lst174473%_))
        (let* ((_%$%rest174497174507%_ _%rest174495%_)
               (_%$%else174499174515%_ (lambda () '#f))
               (_%$%K174501174524%_
                (lambda (_%rest174518%_ _%v174519%_ _%k174521%_)
                  (if (eqv? _%k174521%_ _%key174472%_)
                      _%v174519%_
                      (let ()
                        (declare (not safe))
                        (_%lp174492%_ _%rest174518%_))))))
          (if (pair? _%$%rest174497174507%_)
              (let ((_%$%hd174502174527%_ (##car _%$%rest174497174507%_))
                    (_%$%tl174503174529%_ (##cdr _%$%rest174497174507%_)))
                (let ((_%k174532%_ _%$%hd174502174527%_))
                  (if (pair? _%$%tl174503174529%_)
                      (let ((_%$%hd174504174534%_ (##car _%$%tl174503174529%_))
                            (_%$%tl174505174536%_
                             (##cdr _%$%tl174503174529%_)))
                        (let* ((_%v174539%_ _%$%hd174504174534%_)
                               (_%rest174541%_ _%$%tl174505174536%_))
                          (declare (not safe))
                          (_%$%K174501174524%_
                           _%rest174541%_
                           _%v174539%_
                           _%k174532%_)))
                      (let () (declare (not safe)) (_%$%else174499174515%_)))))
              (let () (declare (not safe)) (_%$%else174499174515%_)))))))
  (define pgetv
    (lambda (_g183526_ _g183527_ #!optional (_g183528_ '#!missing-argument))
      (cond ((##eq? _g183528_ '#!missing-argument)
             (pgetv__0 _g183526_ _g183527_))
            (else
             ((lambda (_%$%arg168639174543%_
                       _%$%arg168640174544%_
                       _%$%arg168641174545%_)
                (let ()
                  (declare (not safe))
                  (pgetv__case1
                   _%$%arg168639174543%_
                   _%$%arg168640174544%_
                   _%$%arg168641174545%_)))
              _g183526_
              _g183527_
              _g183528_)))))
  (define pgetv/else
    (lambda (_%key174388%_ _%lst174390%_ _%on-miss174392%_)
      (if (procedure? _%on-miss174392%_)
          (let ((_%on-miss174404%_ _%on-miss174392%_))
            (let _%lp174417%_ ((_%rest174420%_ _%lst174390%_))
              (let* ((_%$%rest174422174432%_ _%rest174420%_)
                     (_%$%else174424174440%_
                      (lambda ()
                        (let () (declare (not safe)) (_%on-miss174404%_))))
                     (_%$%K174426174449%_
                      (lambda (_%rest174443%_ _%v174444%_ _%k174446%_)
                        (if (eqv? _%k174446%_ _%key174388%_)
                            _%v174444%_
                            (let ()
                              (declare (not safe))
                              (_%lp174417%_ _%rest174443%_))))))
                (if (pair? _%$%rest174422174432%_)
                    (let ((_%$%hd174427174452%_ (##car _%$%rest174422174432%_))
                          (_%$%tl174428174454%_
                           (##cdr _%$%rest174422174432%_)))
                      (let ((_%k174457%_ _%$%hd174427174452%_))
                        (if (pair? _%$%tl174428174454%_)
                            (let ((_%$%hd174429174459%_
                                   (##car _%$%tl174428174454%_))
                                  (_%$%tl174430174461%_
                                   (##cdr _%$%tl174428174454%_)))
                              (let* ((_%v174464%_ _%$%hd174429174459%_)
                                     (_%rest174466%_ _%$%tl174430174461%_))
                                (declare (not safe))
                                (_%$%K174426174449%_
                                 _%rest174466%_
                                 _%v174464%_
                                 _%k174457%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else174424174440%_)))))
                    (let () (declare (not safe)) (_%$%else174424174440%_))))))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               'gerbil/runtime/util
               'procedure?
               _%on-miss174392%_))
            '#!void))))
  (define pget__case1
    (lambda (_%key174305%_ _%lst174306%_ _%default174307%_)
      (let ((_%default174318%_ _%default174307%_))
        (let _%lp174330%_ ((_%rest174333%_ _%lst174306%_))
          (let* ((_%$%rest174335174345%_ _%rest174333%_)
                 (_%$%else174337174353%_ (lambda () _%default174318%_))
                 (_%$%K174339174362%_
                  (lambda (_%rest174356%_ _%v174357%_ _%k174359%_)
                    (if (equal? _%k174359%_ _%key174305%_)
                        _%v174357%_
                        (let ()
                          (declare (not safe))
                          (_%lp174330%_ _%rest174356%_))))))
            (if (pair? _%$%rest174335174345%_)
                (let ((_%$%hd174340174365%_ (##car _%$%rest174335174345%_))
                      (_%$%tl174341174367%_ (##cdr _%$%rest174335174345%_)))
                  (let ((_%k174370%_ _%$%hd174340174365%_))
                    (if (pair? _%$%tl174341174367%_)
                        (let ((_%$%hd174342174372%_
                               (##car _%$%tl174341174367%_))
                              (_%$%tl174343174374%_
                               (##cdr _%$%tl174341174367%_)))
                          (let* ((_%v174377%_ _%$%hd174342174372%_)
                                 (_%rest174379%_ _%$%tl174343174374%_))
                            (declare (not safe))
                            (_%$%K174339174362%_
                             _%rest174379%_
                             _%v174377%_
                             _%k174370%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else174337174353%_)))))
                (let () (declare (not safe)) (_%$%else174337174353%_))))))))
  (define pget__0
    (lambda (_%key174226%_ _%lst174227%_)
      (let _%lp174246%_ ((_%rest174249%_ _%lst174227%_))
        (let* ((_%$%rest174251174261%_ _%rest174249%_)
               (_%$%else174253174269%_ (lambda () '#f))
               (_%$%K174255174278%_
                (lambda (_%rest174272%_ _%v174273%_ _%k174275%_)
                  (if (equal? _%k174275%_ _%key174226%_)
                      _%v174273%_
                      (let ()
                        (declare (not safe))
                        (_%lp174246%_ _%rest174272%_))))))
          (if (pair? _%$%rest174251174261%_)
              (let ((_%$%hd174256174281%_ (##car _%$%rest174251174261%_))
                    (_%$%tl174257174283%_ (##cdr _%$%rest174251174261%_)))
                (let ((_%k174286%_ _%$%hd174256174281%_))
                  (if (pair? _%$%tl174257174283%_)
                      (let ((_%$%hd174258174288%_ (##car _%$%tl174257174283%_))
                            (_%$%tl174259174290%_
                             (##cdr _%$%tl174257174283%_)))
                        (let* ((_%v174293%_ _%$%hd174258174288%_)
                               (_%rest174295%_ _%$%tl174259174290%_))
                          (declare (not safe))
                          (_%$%K174255174278%_
                           _%rest174295%_
                           _%v174293%_
                           _%k174286%_)))
                      (let () (declare (not safe)) (_%$%else174253174269%_)))))
              (let () (declare (not safe)) (_%$%else174253174269%_)))))))
  (define pget
    (lambda (_g183529_ _g183530_ #!optional (_g183531_ '#!missing-argument))
      (cond ((##eq? _g183531_ '#!missing-argument)
             (pget__0 _g183529_ _g183530_))
            (else
             ((lambda (_%$%arg168867174297%_
                       _%$%arg168868174298%_
                       _%$%arg168869174299%_)
                (let ()
                  (declare (not safe))
                  (pget__case1
                   _%$%arg168867174297%_
                   _%$%arg168868174298%_
                   _%$%arg168869174299%_)))
              _g183529_
              _g183530_
              _g183531_)))))
  (define pget/else
    (lambda (_%key174142%_ _%lst174144%_ _%on-miss174146%_)
      (if (procedure? _%on-miss174146%_)
          (let ((_%on-miss174158%_ _%on-miss174146%_))
            (let _%lp174171%_ ((_%rest174174%_ _%lst174144%_))
              (let* ((_%$%rest174176174186%_ _%rest174174%_)
                     (_%$%else174178174194%_
                      (lambda ()
                        (let () (declare (not safe)) (_%on-miss174158%_))))
                     (_%$%K174180174203%_
                      (lambda (_%rest174197%_ _%v174198%_ _%k174200%_)
                        (if (equal? _%k174200%_ _%key174142%_)
                            _%v174198%_
                            (let ()
                              (declare (not safe))
                              (_%lp174171%_ _%rest174197%_))))))
                (if (pair? _%$%rest174176174186%_)
                    (let ((_%$%hd174181174206%_ (##car _%$%rest174176174186%_))
                          (_%$%tl174182174208%_
                           (##cdr _%$%rest174176174186%_)))
                      (let ((_%k174211%_ _%$%hd174181174206%_))
                        (if (pair? _%$%tl174182174208%_)
                            (let ((_%$%hd174183174213%_
                                   (##car _%$%tl174182174208%_))
                                  (_%$%tl174184174215%_
                                   (##cdr _%$%tl174182174208%_)))
                              (let* ((_%v174218%_ _%$%hd174183174213%_)
                                     (_%rest174220%_ _%$%tl174184174215%_))
                                (declare (not safe))
                                (_%$%K174180174203%_
                                 _%rest174220%_
                                 _%v174218%_
                                 _%k174211%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else174178174194%_)))))
                    (let () (declare (not safe)) (_%$%else174178174194%_))))))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               'gerbil/runtime/util
               'procedure?
               _%on-miss174146%_))
            '#!void))))
  (define __find
    (lambda (_%pred174093%_ _%lst174094%_)
      (let* ((_%pred174104%_ _%pred174093%_)
             (_%$e174131%_
              (let* ((_%proc174122%_ _%pred174104%_)
                     (_%lst174125%_ _%lst174094%_))
                (declare (not safe))
                (__memf _%proc174122%_ _%lst174125%_))))
        (if _%$e174131%_ (##car _%$e174131%_) '#f))))
  (define find
    (lambda (_%pred174066%_ _%lst174067%_)
      (if (procedure? _%pred174066%_)
          (let ((_%pred174078%_ _%pred174066%_))
            (declare (not safe))
            (__find _%pred174078%_ _%lst174067%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@726.17-726.21"
               'procedure?
               _%pred174066%_))
            '#!void))))
  (define __memf
    (lambda (_%proc174003%_ _%lst174004%_)
      (let ((_%proc174014%_ _%proc174003%_))
        (let _%lp174027%_ ((_%rest174029%_ _%lst174004%_))
          (let* ((_%$%rest174030174038%_ _%rest174029%_)
                 (_%$%else174032174046%_ (lambda () '#f))
                 (_%$%K174034174052%_
                  (lambda (_%tl174049%_ _%hd174050%_)
                    (if (let ()
                          (declare (not safe))
                          (_%proc174014%_ _%hd174050%_))
                        _%rest174029%_
                        (let ()
                          (declare (not safe))
                          (_%lp174027%_ _%tl174049%_))))))
            (if (pair? _%$%rest174030174038%_)
                (let ((_%$%hd174035174055%_ (##car _%$%rest174030174038%_))
                      (_%$%tl174036174057%_ (##cdr _%$%rest174030174038%_)))
                  (let* ((_%hd174060%_ _%$%hd174035174055%_)
                         (_%tl174062%_ _%$%tl174036174057%_))
                    (declare (not safe))
                    (_%$%K174034174052%_ _%tl174062%_ _%hd174060%_)))
                (let () (declare (not safe)) (_%$%else174032174046%_))))))))
  (define memf
    (lambda (_%proc173976%_ _%lst173977%_)
      (if (procedure? _%proc173976%_)
          (let ((_%proc173988%_ _%proc173976%_))
            (declare (not safe))
            (__memf _%proc173988%_ _%lst173977%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@732.17-732.21"
               'procedure?
               _%proc173976%_))
            '#!void))))
  (define remove1
    (lambda (_%el173884%_ _%lst173886%_)
      (let _%lp173906%_ ((_%rest173909%_ _%lst173886%_) (_%r173911%_ '()))
        (let* ((_%$%rest173913173921%_ _%rest173909%_)
               (_%$%else173915173929%_ (lambda () _%lst173886%_))
               (_%$%K173917173962%_
                (lambda (_%rest173932%_ _%hd173933%_)
                  (if (equal? _%el173884%_ _%hd173933%_)
                      (let* ((_%f173950%_ cons)
                             (_%iv173953%_ _%rest173932%_)
                             (_%lst173956%_ _%r173911%_))
                        (declare (not safe))
                        (__foldl1 _%f173950%_ _%iv173953%_ _%lst173956%_))
                      (let ((__tmp183532 (cons _%hd173933%_ _%r173911%_)))
                        (declare (not safe))
                        (_%lp173906%_ _%rest173932%_ __tmp183532))))))
          (if (pair? _%$%rest173913173921%_)
              (let ((_%$%hd173918173965%_ (##car _%$%rest173913173921%_))
                    (_%$%tl173919173967%_ (##cdr _%$%rest173913173921%_)))
                (let* ((_%hd173970%_ _%$%hd173918173965%_)
                       (_%rest173972%_ _%$%tl173919173967%_))
                  (declare (not safe))
                  (_%$%K173917173962%_ _%rest173972%_ _%hd173970%_)))
              (let () (declare (not safe)) (_%$%else173915173929%_)))))))
  (define remv1
    (lambda (_%el173791%_ _%lst173793%_)
      (let _%lp173813%_ ((_%rest173816%_ _%lst173793%_) (_%r173818%_ '()))
        (let* ((_%$%rest173820173828%_ _%rest173816%_)
               (_%$%else173822173836%_ (lambda () _%lst173793%_))
               (_%$%K173824173869%_
                (lambda (_%rest173839%_ _%hd173840%_)
                  (if (eqv? _%el173791%_ _%hd173840%_)
                      (let* ((_%f173857%_ cons)
                             (_%iv173860%_ _%rest173839%_)
                             (_%lst173863%_ _%r173818%_))
                        (declare (not safe))
                        (__foldl1 _%f173857%_ _%iv173860%_ _%lst173863%_))
                      (let ((__tmp183533 (cons _%hd173840%_ _%r173818%_)))
                        (declare (not safe))
                        (_%lp173813%_ _%rest173839%_ __tmp183533))))))
          (if (pair? _%$%rest173820173828%_)
              (let ((_%$%hd173825173872%_ (##car _%$%rest173820173828%_))
                    (_%$%tl173826173874%_ (##cdr _%$%rest173820173828%_)))
                (let* ((_%hd173877%_ _%$%hd173825173872%_)
                       (_%rest173879%_ _%$%tl173826173874%_))
                  (declare (not safe))
                  (_%$%K173824173869%_ _%rest173879%_ _%hd173877%_)))
              (let () (declare (not safe)) (_%$%else173822173836%_)))))))
  (define remq1
    (lambda (_%el173698%_ _%lst173700%_)
      (let _%lp173720%_ ((_%rest173723%_ _%lst173700%_) (_%r173725%_ '()))
        (let* ((_%$%rest173727173735%_ _%rest173723%_)
               (_%$%else173729173743%_ (lambda () _%lst173700%_))
               (_%$%K173731173776%_
                (lambda (_%rest173746%_ _%hd173747%_)
                  (if (eq? _%el173698%_ _%hd173747%_)
                      (let* ((_%f173764%_ cons)
                             (_%iv173767%_ _%rest173746%_)
                             (_%lst173770%_ _%r173725%_))
                        (declare (not safe))
                        (__foldl1 _%f173764%_ _%iv173767%_ _%lst173770%_))
                      (let ((__tmp183534 (cons _%hd173747%_ _%r173725%_)))
                        (declare (not safe))
                        (_%lp173720%_ _%rest173746%_ __tmp183534))))))
          (if (pair? _%$%rest173727173735%_)
              (let ((_%$%hd173732173779%_ (##car _%$%rest173727173735%_))
                    (_%$%tl173733173781%_ (##cdr _%$%rest173727173735%_)))
                (let* ((_%hd173784%_ _%$%hd173732173779%_)
                       (_%rest173786%_ _%$%tl173733173781%_))
                  (declare (not safe))
                  (_%$%K173731173776%_ _%rest173786%_ _%hd173784%_)))
              (let () (declare (not safe)) (_%$%else173729173743%_)))))))
  (define remf
    (lambda (_%proc173606%_ _%lst173607%_)
      (if (procedure? _%proc173606%_)
          (let ((_%proc173618%_ _%proc173606%_))
            (let _%lp173631%_ ((_%rest173633%_ _%lst173607%_)
                               (_%r173634%_ '()))
              (let* ((_%$%rest173635173643%_ _%rest173633%_)
                     (_%$%else173637173651%_ (lambda () _%lst173607%_))
                     (_%$%K173639173683%_
                      (lambda (_%rest173654%_ _%hd173655%_)
                        (if (let ()
                              (declare (not safe))
                              (_%proc173618%_ _%hd173655%_))
                            (let* ((_%f173671%_ cons)
                                   (_%iv173674%_ _%rest173654%_)
                                   (_%lst173677%_ _%r173634%_))
                              (declare (not safe))
                              (__foldl1
                               _%f173671%_
                               _%iv173674%_
                               _%lst173677%_))
                            (let ((__tmp183535
                                   (cons _%hd173655%_ _%r173634%_)))
                              (declare (not safe))
                              (_%lp173631%_ _%rest173654%_ __tmp183535))))))
                (if (pair? _%$%rest173635173643%_)
                    (let ((_%$%hd173640173686%_ (##car _%$%rest173635173643%_))
                          (_%$%tl173641173688%_
                           (##cdr _%$%rest173635173643%_)))
                      (let* ((_%hd173691%_ _%$%hd173640173686%_)
                             (_%rest173693%_ _%$%tl173641173688%_))
                        (declare (not safe))
                        (_%$%K173639173683%_ _%rest173693%_ _%hd173691%_)))
                    (let () (declare (not safe)) (_%$%else173637173651%_))))))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@758.17-758.21"
               'procedure?
               _%proc173606%_))
            '#!void))))
  (define __1+
    (lambda (_%x173583%_)
      (let ((_%x173592%_ _%x173583%_)) (+ _%x173592%_ '1))))
  (define 1+
    (lambda (_%x173559%_)
      (let ((_%x173571%_
             (let ((_%val173568%_ _%x173559%_))
               (if (number? _%val173568%_)
                   _%val173568%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@770.11-770.12"
                        '(number? val)
                        _%val173568%_))
                     '#!void)))))
        (__1+ _%x173571%_))))
  (define __1-
    (lambda (_%x173538%_)
      (let ((_%x173547%_ _%x173538%_)) (- _%x173547%_ '1))))
  (define 1-
    (lambda (_%x173514%_)
      (let ((_%x173526%_
             (let ((_%val173523%_ _%x173514%_))
               (if (number? _%val173523%_)
                   _%val173523%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@778.11-778.12"
                        '(number? val)
                        _%val173523%_))
                     '#!void)))))
        (__1- _%x173526%_))))
  (define __fx1+
    (lambda (_%x173493%_)
      (let ((_%x173502%_ _%x173493%_))
        (let ((_g180179_ _%x173502%_) (_g180180_ '1))
          (let ((_g180181_ (##fx+? _g180179_ _g180180_)))
            (if _g180181_ _g180181_ (fx+ _g180179_ _g180180_)))))))
  (define fx1+
    (lambda (_%x173469%_)
      (let ((_%x173481%_
             (let ((_%val173478%_ _%x173469%_))
               (if (fixnum? _%val173478%_)
                   _%val173478%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@786.13-786.14"
                        '(fixnum? val)
                        _%val173478%_))
                     '#!void)))))
        (__fx1+ _%x173481%_))))
  (define __fx1-
    (lambda (_%x173448%_)
      (let ((_%x173457%_ _%x173448%_))
        (let ((_g180182_ _%x173457%_) (_g180183_ '1))
          (let ((_g180184_ (##fx-? _g180182_ _g180183_)))
            (if _g180184_ _g180184_ (fx- _g180182_ _g180183_)))))))
  (define fx1-
    (lambda (_%x173424%_)
      (let ((_%x173436%_
             (let ((_%val173433%_ _%x173424%_))
               (if (fixnum? _%val173433%_)
                   _%val173433%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@794.13-794.14"
                        '(fixnum? val)
                        _%val173433%_))
                     '#!void)))))
        (__fx1- _%x173436%_))))
  (define fxshift fxarithmetic-shift)
  (define fx/ fxquotient)
  (define fx% fxremainder)
  (define fx>=0?
    (lambda (_%x173421%_)
      (if (fixnum? _%x173421%_) (##fx>= _%x173421%_ '0) '#f)))
  (define nonnegative-fixnum? fx>=0?)
  (define fx>0?
    (lambda (_%x173418%_)
      (if (fixnum? _%x173418%_) (##fx> _%x173418%_ '0) '#f)))
  (define fx=0? (lambda (_%x173415%_) (##fx= _%x173415%_ '0)))
  (define fx<0?
    (lambda (_%x173412%_)
      (if (fixnum? _%x173412%_) (##fx< _%x173412%_ '0) '#f)))
  (define fx<=0?
    (lambda (_%x173409%_)
      (if (fixnum? _%x173409%_) (##fx<= _%x173409%_ '0) '#f)))
  (define interned-symbol?
    (lambda (_%x173406%_)
      (if (symbol? _%x173406%_) (not (uninterned-symbol? _%x173406%_)) '#f)))
  (define @contract-display-as-string-port-1
    (lambda (_%x173403%_ _%port173404%_) (output-port? _%port173404%_)))
  (define __display-as-string
    (lambda (_%x173268%_ _%port173269%_)
      (let ((_%port173278%_ _%port173269%_))
        (if (or (string? _%x173268%_)
                (symbol? _%x173268%_)
                (keyword? _%x173268%_)
                (number? _%x173268%_)
                (char? _%x173268%_))
            (display _%x173268%_ _%port173278%_)
            (if (pair? _%x173268%_)
                (let ()
                  (let* ((_%x173334%_ (##car _%x173268%_))
                         (_%port173337%_ _%port173278%_))
                    (if (output-port? _%port173337%_)
                        (let ((_%port173342%_ _%port173337%_))
                          (__display-as-string _%x173334%_ _%port173342%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (__raise-contract-violation
                             'gerbil/runtime/util
                             'output-port?
                             _%port173337%_))
                          '#!void)))
                  (let* ((_%x173353%_ (##cdr _%x173268%_))
                         (_%port173356%_ _%port173278%_))
                    (if (output-port? _%port173356%_)
                        (let ((_%port173361%_ _%port173356%_))
                          (__display-as-string _%x173353%_ _%port173361%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (__raise-contract-violation
                             'gerbil/runtime/util
                             'output-port?
                             _%port173356%_))
                          '#!void))))
                (if (vector? _%x173268%_)
                    (vector-for-each
                     (lambda (_%$%g173369173371%_)
                       (let* ((_%x173374%_ _%$%g173369173371%_)
                              (_%port173377%_ _%port173278%_))
                         (if (output-port? _%port173377%_)
                             (let ((_%port173382%_ _%port173377%_))
                               (__display-as-string
                                _%x173374%_
                                _%port173382%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (__raise-contract-violation
                                  'gerbil/runtime/util
                                  'output-port?
                                  _%port173377%_))
                               '#!void))))
                     _%x173268%_)
                    (if (or (null? _%x173268%_)
                            (eq? _%x173268%_ '#!void)
                            (eof-object? _%x173268%_)
                            (boolean? _%x173268%_))
                        '#!void
                        (let ()
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"cannot convert as string"
                             'value:
                             _%x173268%_))
                          '#!void))))))))
  (define display-as-string
    (lambda (_%x173215%_ _%port173216%_)
      (if (output-port? _%port173216%_)
          (let ((_%port173226%_ _%port173216%_))
            (__display-as-string _%x173215%_ _%port173226%_))
          (begin
            (let ()
              (declare (not safe))
              (__raise-contract-violation
               '"\"gerbil/runtime/util.ss\"@825.28-825.32"
               'output-port?
               _%port173216%_))
            '#!void))))
  (define as-string__0
    (lambda (_%x173157%_)
      (if (string? _%x173157%_)
          _%x173157%_
          (if (symbol? _%x173157%_)
              (##symbol->string _%x173157%_)
              (if (keyword? _%x173157%_)
                  (##keyword->string _%x173157%_)
                  (if (number? _%x173157%_)
                      (##number->string _%x173157%_)
                      (call-with-output-string
                       '()
                       (lambda (_%$%g173164173166%_)
                         (let* ((_%x173169%_ _%x173157%_)
                                (_%port173172%_ _%$%g173164173166%_))
                           (if (output-port? _%port173172%_)
                               (let ((_%port173177%_ _%port173172%_))
                                 (__display-as-string
                                  _%x173169%_
                                  _%port173177%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (__raise-contract-violation
                                    'gerbil/runtime/util
                                    'output-port?
                                    _%port173172%_))
                                 '#!void)))))))))))
  (define as-string__1
    (lambda _%args173189%_
      (call-with-output-string
       '()
       (lambda (_%$%g173191173193%_)
         (let* ((_%x173196%_ _%args173189%_)
                (_%port173199%_ _%$%g173191173193%_))
           (if (output-port? _%port173199%_)
               (let ((_%port173204%_ _%port173199%_))
                 (__display-as-string _%x173196%_ _%port173204%_))
               (begin
                 (let ()
                   (declare (not safe))
                   (__raise-contract-violation
                    'gerbil/runtime/util
                    'output-port?
                    _%port173199%_))
                 '#!void)))))))
  (define as-string
    (lambda _g183536_
      (let ((_g183537_ (##length _g183536_)))
        (cond ((##fx= _g183537_ 1) (apply as-string__0 _g183536_))
              (#t
               (apply (lambda _%args173189%_
                        (##apply as-string__1 _%args173189%_))
                      _g183536_))
              (else
               (##raise-wrong-number-of-arguments-exception
                as-string
                _g183536_))))))
  (define string-template
    (lambda _%parts173143%_
      (let _%loop173146%_ ((_%rest173148%_ _%parts173143%_)
                           (_%strings173149%_ '()))
        (if (pair? _%rest173148%_)
            (let ((_%x173151%_ (##car _%rest173148%_)))
              (let ((__tmp183539 (##cdr _%rest173148%_))
                    (__tmp183538
                     (cons (if (string? _%x173151%_)
                               _%x173151%_
                               (call-with-output-string
                                '()
                                (lambda (_%$%g173152173154%_)
                                  (display _%x173151%_ _%$%g173152173154%_))))
                           _%strings173149%_)))
                (declare (not safe))
                (_%loop173146%_ __tmp183539 __tmp183538)))
            (##apply string-append (reverse! _%strings173149%_))))))
  (define make-symbol__0
    (lambda (_%x173134%_)
      (if (symbol? _%x173134%_)
          (if (uninterned-symbol? _%x173134%_)
              (##string->symbol (##symbol->string _%x173134%_))
              _%x173134%_)
          (##string->symbol (as-string__0 _%x173134%_)))))
  (define make-symbol__1
    (lambda _%args173140%_
      (##string->symbol (##apply as-string _%args173140%_))))
  (define make-symbol
    (lambda _g183540_
      (let ((_g183541_ (##length _g183540_)))
        (cond ((##fx= _g183541_ 1) (apply make-symbol__0 _g183540_))
              (#t
               (apply (lambda _%args173140%_
                        (##apply make-symbol__1 _%args173140%_))
                      _g183540_))
              (else
               (##raise-wrong-number-of-arguments-exception
                make-symbol
                _g183540_))))))
  (define make-keyword__0
    (lambda (_%x173125%_)
      (if (keyword? _%x173125%_)
          (if (uninterned-keyword? _%x173125%_)
              (##string->keyword (##keyword->string _%x173125%_))
              _%x173125%_)
          (##string->keyword (as-string__0 _%x173125%_)))))
  (define make-keyword__1
    (lambda _%args173131%_
      (##string->keyword (##apply as-string _%args173131%_))))
  (define make-keyword
    (lambda _g183542_
      (let ((_g183543_ (##length _g183542_)))
        (cond ((##fx= _g183543_ 1) (apply make-keyword__0 _g183542_))
              (#t
               (apply (lambda _%args173131%_
                        (##apply make-keyword__1 _%args173131%_))
                      _g183542_))
              (else
               (##raise-wrong-number-of-arguments-exception
                make-keyword
                _g183542_))))))
  (define interned-keyword?
    (lambda (_%x173122%_)
      (if (keyword? _%x173122%_) (not (uninterned-keyword? _%x173122%_)) '#f)))
  (define __symbol->keyword
    (lambda (_%sym173101%_)
      (let ((_%sym173110%_ _%sym173101%_))
        (if (uninterned-symbol? _%sym173110%_)
            (##string->uninterned-keyword (##symbol->string _%sym173110%_))
            (##string->keyword (##symbol->string _%sym173110%_))))))
  (define symbol->keyword
    (lambda (_%sym173077%_)
      (let ((_%sym173089%_
             (let ((_%val173086%_ _%sym173077%_))
               (if (symbol? _%val173086%_)
                   _%val173086%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@891.24-891.27"
                        '(symbol? val)
                        _%val173086%_))
                     '#!void)))))
        (__symbol->keyword _%sym173089%_))))
  (define __keyword->symbol
    (lambda (_%sym173056%_)
      (let ((_%sym173065%_ _%sym173056%_))
        (if (uninterned-keyword? _%sym173065%_)
            (##string->uninterned-symbol (##keyword->string _%sym173065%_))
            (##string->symbol (##keyword->string _%sym173065%_))))))
  (define keyword->symbol
    (lambda (_%sym173032%_)
      (let ((_%sym173044%_
             (let ((_%val173041%_ _%sym173032%_))
               (if (keyword? _%val173041%_)
                   _%val173041%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@897.24-897.27"
                        '(keyword? val)
                        _%val173041%_))
                     '#!void)))))
        (__keyword->symbol _%sym173044%_))))
  (define __bytes->string__%
    (lambda (_%bstr172988%_ _%enc172989%_)
      (let* ((_%bstr172998%_ _%bstr172988%_) (_%enc173003%_ _%enc172989%_))
        (if (eq? _%enc173003%_ 'UTF-8)
            (##utf8->string _%bstr172998%_)
            (let* ((_%in173013%_
                    (open-input-u8vector
                     (list 'char-encoding:
                           _%enc173003%_
                           'init:
                           _%bstr172998%_)))
                   (_%len173015%_ (##u8vector-length _%bstr172998%_))
                   (_%out173017%_ (##make-string _%len173015%_))
                   (_%n173019%_
                    (read-substring
                     _%out173017%_
                     '0
                     _%len173015%_
                     _%in173013%_)))
              (string-shrink! _%out173017%_ _%n173019%_)
              _%out173017%_)))))
  (define __bytes->string__0
    (lambda (_%bstr173025%_)
      (let ((_%enc173027%_ 'UTF-8))
        (__bytes->string__% _%bstr173025%_ _%enc173027%_))))
  (define __bytes->string
    (lambda (_g183544_ #!optional (_g183545_ '#!missing-argument))
      (cond ((##eq? _g183545_ '#!missing-argument)
             (__bytes->string__0 _g183544_))
            (else (__bytes->string__% _g183544_ _g183545_)))))
  (define bytes->string__%
    (lambda (_%bstr172946%_ _%enc172947%_)
      (let* ((_%bstr172959%_
              (let ((_%val172956%_ _%bstr172946%_))
                (if (u8vector? _%val172956%_)
                    _%val172956%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@903.22-903.26"
                         '(u8vector? val)
                         _%val172956%_))
                      '#!void))))
             (_%enc172967%_
              (let ((_%val172964%_ _%enc172947%_))
                (if (symbol? _%val172964%_)
                    _%val172964%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@904.25-904.28"
                         '(symbol? val)
                         _%val172964%_))
                      '#!void)))))
        (__bytes->string__% _%bstr172959%_ _%enc172967%_))))
  (define bytes->string__0
    (lambda (_%bstr172980%_)
      (let ((_%enc172982%_ 'UTF-8))
        (bytes->string__% _%bstr172980%_ _%enc172982%_))))
  (define bytes->string
    (lambda (_g183546_ #!optional (_g183547_ '#!missing-argument))
      (cond ((##eq? _g183547_ '#!missing-argument)
             (bytes->string__0 _g183546_))
            (else (bytes->string__% _g183546_ _g183547_)))))
  (define __string->bytes__%
    (lambda (_%str172874%_ _%enc172875%_)
      (let* ((_%str172884%_ _%str172874%_) (_%enc172889%_ _%enc172875%_))
        (if (eq? _%enc172889%_ 'UTF-8)
            (##string->utf8 _%str172884%_)
            (let* ((_%str172899%_ _%str172884%_)
                   (_%start172902%_ '0)
                   (_%end172905%_ (##string-length _%str172884%_))
                   (_%enc172908%_ _%enc172889%_)
                   (_%str172915%_
                    (let ((_%val172912%_ _%str172899%_)) _%val172912%_)))
              (if (fx>=0? _%start172902%_)
                  (let ((_%start172925%_ _%start172902%_))
                    (if (fx>=0? _%end172905%_)
                        (let ((_%end172930%_ _%end172905%_))
                          (__substring->bytes__%
                           _%str172915%_
                           _%start172925%_
                           _%end172930%_
                           _%enc172908%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (__raise-contract-violation
                             'gerbil/runtime/util
                             'fx>=0?
                             _%end172905%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (__raise-contract-violation
                       'gerbil/runtime/util
                       'fx>=0?
                       _%start172902%_))
                    '#!void)))))))
  (define __string->bytes__0
    (lambda (_%str172938%_)
      (let ((_%enc172940%_ 'UTF-8))
        (__string->bytes__% _%str172938%_ _%enc172940%_))))
  (define __string->bytes
    (lambda (_g183548_ #!optional (_g183549_ '#!missing-argument))
      (cond ((##eq? _g183549_ '#!missing-argument)
             (__string->bytes__0 _g183548_))
            (else (__string->bytes__% _g183548_ _g183549_)))))
  (define string->bytes__%
    (lambda (_%str172832%_ _%enc172833%_)
      (let* ((_%str172845%_
              (let ((_%val172842%_ _%str172832%_))
                (if (string? _%val172842%_)
                    _%val172842%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@915.22-915.25"
                         '(string? val)
                         _%val172842%_))
                      '#!void))))
             (_%enc172853%_
              (let ((_%val172850%_ _%enc172833%_))
                (if (symbol? _%val172850%_)
                    _%val172850%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@916.25-916.28"
                         '(symbol? val)
                         _%val172850%_))
                      '#!void)))))
        (__string->bytes__% _%str172845%_ _%enc172853%_))))
  (define string->bytes__0
    (lambda (_%str172866%_)
      (let ((_%enc172868%_ 'UTF-8))
        (string->bytes__% _%str172866%_ _%enc172868%_))))
  (define string->bytes
    (lambda (_g183550_ #!optional (_g183551_ '#!missing-argument))
      (cond ((##eq? _g183551_ '#!missing-argument)
             (string->bytes__0 _g183550_))
            (else (string->bytes__% _g183550_ _g183551_)))))
  (define @contract-substring->bytes-start-1
    (lambda (_%str172823%_ _%start172824%_)
      (let ((_%str172826%_ _%str172823%_)) (fx>=0? _%start172824%_))))
  (define @contract-substring->bytes-end-2
    (lambda (_%str172811%_ _%start172812%_ _%end172813%_)
      (let* ((_%str172815%_ _%str172811%_) (_%start172819%_ _%start172812%_))
        (fx>=0? _%end172813%_))))
  (define __substring->bytes__%
    (lambda (_%str172706%_ _%start172707%_ _%end172708%_ _%enc172709%_)
      (let* ((_%str172718%_ _%str172706%_)
             (_%start172723%_ _%start172707%_)
             (_%end172726%_ _%end172708%_))
        (if (eq? _%enc172709%_ 'UTF-8)
            (string->utf8 _%str172718%_ _%start172723%_ _%end172726%_)
            (let ((_%out172795%_
                   (open-output-u8vector
                    (list 'char-encoding: _%enc172709%_))))
              (write-substring
               _%str172718%_
               _%start172723%_
               _%end172726%_
               _%out172795%_)
              (get-output-u8vector _%out172795%_))))))
  (define __substring->bytes__0
    (lambda (_%str172800%_ _%start172801%_ _%end172802%_)
      (let ((_%enc172804%_ 'UTF-8))
        (__substring->bytes__%
         _%str172800%_
         _%start172801%_
         _%end172802%_
         _%enc172804%_))))
  (define __substring->bytes
    (lambda (_g183552_
             _g183553_
             _g183554_
             #!optional
             (_g183555_ '#!missing-argument))
      (cond ((##eq? _g183555_ '#!missing-argument)
             (__substring->bytes__0 _g183552_ _g183553_ _g183554_))
            (else
             (__substring->bytes__%
              _g183552_
              _g183553_
              _g183554_
              _g183555_)))))
  (define substring->bytes__%
    (lambda (_%str172596%_ _%start172597%_ _%end172598%_ _%enc172599%_)
      (let ((_%str172611%_
             (let ((_%val172608%_ _%str172596%_))
               (if (string? _%val172608%_)
                   _%val172608%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@922.25-922.28"
                        '(string? val)
                        _%val172608%_))
                     '#!void)))))
        (if (fx>=0? _%start172597%_)
            (let ((_%start172617%_ _%start172597%_))
              (if (fx>=0? _%end172598%_)
                  (let ((_%end172622%_ _%end172598%_))
                    (__substring->bytes__%
                     _%str172611%_
                     _%start172617%_
                     _%end172622%_
                     _%enc172599%_))
                  (begin
                    (let ()
                      (declare (not safe))
                      (__raise-contract-violation
                       '"\"gerbil/runtime/util.ss\"@924.25-924.28"
                       'fx>=0?
                       _%end172598%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 '"\"gerbil/runtime/util.ss\"@923.25-923.30"
                 'fx>=0?
                 _%start172597%_))
              '#!void)))))
  (define substring->bytes__0
    (lambda (_%str172694%_ _%start172695%_ _%end172696%_)
      (let ((_%enc172698%_ 'UTF-8))
        (substring->bytes__%
         _%str172694%_
         _%start172695%_
         _%end172696%_
         _%enc172698%_))))
  (define substring->bytes
    (lambda (_g183556_
             _g183557_
             _g183558_
             #!optional
             (_g183559_ '#!missing-argument))
      (cond ((##eq? _g183559_ '#!missing-argument)
             (substring->bytes__0 _g183556_ _g183557_ _g183558_))
            (else
             (substring->bytes__% _g183556_ _g183557_ _g183558_ _g183559_)))))
  (define __string-empty?
    (lambda (_%str172574%_)
      (let ((_%str172583%_ _%str172574%_))
        (##fxzero? (##string-length _%str172583%_)))))
  (define string-empty?
    (lambda (_%str172550%_)
      (let ((_%str172562%_
             (let ((_%val172559%_ _%str172550%_))
               (if (string? _%val172559%_)
                   _%val172559%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@933.22-933.25"
                        '(string? val)
                        _%val172559%_))
                     '#!void)))))
        (__string-empty? _%str172562%_))))
  (define @contract-string-index-criterion-1
    (lambda (_%str172536%_ _%criterion172537%_)
      (let* ((_%str172539%_ _%str172536%_)
             (_%$e172547%_ (char? _%criterion172537%_)))
        (if _%$e172547%_ _%$e172547%_ (procedure? _%criterion172537%_)))))
  (define @contract-string-index-start-2
    (lambda (_%str172524%_ _%criterion172525%_ _%start172526%_)
      (let* ((_%str172528%_ _%str172524%_)
             (_%criterion172532%_ _%criterion172525%_))
        (fx>=0? _%start172526%_))))
  (define @contract-string-index-end-3
    (lambda (_%str172499%_ _%criterion172500%_ _%start172501%_ _%end172502%_)
      (let* ((_%str172504%_ _%str172499%_)
             (_%criterion172508%_ _%criterion172500%_)
             (_%start172511%_ _%start172501%_)
             (_%$e172518%_ (not _%end172502%_)))
        (if _%$e172518%_
            _%$e172518%_
            (if (fixnum? _%end172502%_)
                (##fx<= _%end172502%_ (##string-length _%str172504%_))
                '#f)))))
  (define __string-index__%
    (lambda (_%str172287%_ _%criterion172288%_ _%start172289%_ _%end172290%_)
      (let* ((_%str172299%_ _%str172287%_)
             (_%criterion172304%_ _%criterion172288%_)
             (_%start172307%_ _%start172289%_)
             (_%end172310%_ _%end172290%_)
             (_%end172411%_
              (let ((_%$e172408%_ _%end172310%_))
                (if _%$e172408%_
                    _%$e172408%_
                    (##string-length _%str172299%_)))))
        (if (char? _%criterion172304%_)
            (let* ((_%str172413%_ _%str172299%_)
                   (_%char172416%_ _%criterion172304%_)
                   (_%start172419%_ _%start172307%_)
                   (_%end172422%_ _%end172411%_)
                   (_%str172426%_ _%str172413%_)
                   (_%char172437%_ _%char172416%_)
                   (_%start172440%_ _%start172419%_)
                   (_%end172443%_ _%end172422%_))
              (____string-index/char
               _%str172426%_
               _%char172437%_
               _%start172440%_
               _%end172443%_))
            (let* ((_%str172447%_ _%str172299%_)
                   (_%pred?172450%_ _%criterion172304%_)
                   (_%start172453%_ _%start172307%_)
                   (_%end172456%_ _%end172411%_)
                   (_%str172460%_ _%str172447%_)
                   (_%pred?172468%_ _%pred?172450%_)
                   (_%start172471%_ _%start172453%_)
                   (_%end172474%_ _%end172456%_))
              (____string-index/pred
               _%str172460%_
               _%pred?172468%_
               _%start172471%_
               _%end172474%_))))))
  (define __string-index__0
    (lambda (_%str172481%_ _%criterion172482%_)
      (let* ((_%start172484%_ '0) (_%end172486%_ '#f))
        (__string-index__%
         _%str172481%_
         _%criterion172482%_
         _%start172484%_
         _%end172486%_))))
  (define __string-index__1
    (lambda (_%str172488%_ _%criterion172489%_ _%start172490%_)
      (let ((_%end172492%_ '#f))
        (__string-index__%
         _%str172488%_
         _%criterion172489%_
         _%start172490%_
         _%end172492%_))))
  (define __string-index
    (lambda (_g183560_
             _g183561_
             #!optional
             (_g183562_ '#!missing-argument)
             (_g183563_ '#!missing-argument))
      (cond ((##eq? _g183562_ '#!missing-argument)
             (__string-index__0 _g183560_ _g183561_))
            ((##eq? _g183563_ '#!missing-argument)
             (__string-index__1 _g183560_ _g183561_ _g183562_))
            (else
             (__string-index__% _g183560_ _g183561_ _g183562_ _g183563_)))))
  (define string-index__%
    (lambda (_%str172121%_ _%criterion172122%_ _%start172123%_ _%end172124%_)
      (let ((_%str172136%_
             (let ((_%val172133%_ _%str172121%_))
               (if (string? _%val172133%_)
                   _%val172133%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@938.21-938.24"
                        '(string? val)
                        _%val172133%_))
                     '#!void)))))
        (if (or (char? _%criterion172122%_) (procedure? _%criterion172122%_))
            (let ((_%criterion172148%_ _%criterion172122%_))
              (if (fx>=0? _%start172123%_)
                  (let ((_%start172153%_ _%start172123%_))
                    (if (or (not _%end172124%_)
                            (and (fixnum? _%end172124%_)
                                 (##fx<= _%end172124%_
                                         (##string-length _%str172136%_))))
                        (let ((_%end172167%_ _%end172124%_))
                          (__string-index__%
                           _%str172136%_
                           _%criterion172148%_
                           _%start172153%_
                           _%end172167%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (__raise-contract-violation
                             '"\"gerbil/runtime/util.ss\"@941.21-941.24"
                             '(maybe (in-range-inclusive?
                                      #f
                                      (string-length str)))
                             _%end172124%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (__raise-contract-violation
                       '"\"gerbil/runtime/util.ss\"@940.21-940.26"
                       'fx>=0?
                       _%start172123%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 '"\"gerbil/runtime/util.ss\"@939.21-939.30"
                 '(? (or char? procedure?))
                 _%criterion172122%_))
              '#!void)))))
  (define string-index__0
    (lambda (_%str172268%_ _%criterion172269%_)
      (let* ((_%start172271%_ '0) (_%end172273%_ '#f))
        (string-index__%
         _%str172268%_
         _%criterion172269%_
         _%start172271%_
         _%end172273%_))))
  (define string-index__1
    (lambda (_%str172275%_ _%criterion172276%_ _%start172277%_)
      (let ((_%end172279%_ '#f))
        (string-index__%
         _%str172275%_
         _%criterion172276%_
         _%start172277%_
         _%end172279%_))))
  (define string-index
    (lambda (_g183564_
             _g183565_
             #!optional
             (_g183566_ '#!missing-argument)
             (_g183567_ '#!missing-argument))
      (cond ((##eq? _g183566_ '#!missing-argument)
             (string-index__0 _g183564_ _g183565_))
            ((##eq? _g183567_ '#!missing-argument)
             (string-index__1 _g183564_ _g183565_ _g183566_))
            (else (string-index__% _g183564_ _g183565_ _g183566_ _g183567_)))))
  (define ____string-index/char
    (lambda (_%str172083%_ _%char172084%_ _%start172085%_ _%end172086%_)
      (let* ((_%str172095%_ _%str172083%_)
             (_%char172100%_ _%char172084%_)
             (_%start172103%_ _%start172085%_)
             (_%end172106%_ _%end172086%_))
        (let _%lp172116%_ ((_%k172118%_ _%start172103%_))
          (if (##fx< _%k172118%_ _%end172106%_)
              (if (eq? _%char172100%_ (##string-ref _%str172095%_ _%k172118%_))
                  _%k172118%_
                  (let ((__tmp183568 (##fx+ _%k172118%_ '1)))
                    (declare (not safe))
                    (_%lp172116%_ __tmp183568)))
              '#f)))))
  (define __string-index/char
    (lambda (_%str172050%_ _%char172051%_ _%start172052%_ _%end172053%_)
      (let* ((_%str172062%_ _%str172050%_)
             (_%char172067%_ _%char172051%_)
             (_%start172070%_ _%start172052%_)
             (_%end172073%_ _%end172053%_))
        (____string-index/char
         _%str172062%_
         _%char172067%_
         _%start172070%_
         _%end172073%_))))
  (define ____string-index/pred
    (lambda (_%str172013%_ _%pred?172014%_ _%start172015%_ _%end172016%_)
      (let* ((_%str172025%_ _%str172013%_)
             (_%pred?172030%_ _%pred?172014%_)
             (_%start172033%_ _%start172015%_)
             (_%end172036%_ _%end172016%_))
        (let _%lp172046%_ ((_%k172048%_ _%start172033%_))
          (if (##fx< _%k172048%_ _%end172036%_)
              (if (let ((__tmp183569 (##string-ref _%str172025%_ _%k172048%_)))
                    (declare (not safe))
                    (_%pred?172030%_ __tmp183569))
                  _%k172048%_
                  (let ((__tmp183570 (##fx+ _%k172048%_ '1)))
                    (declare (not safe))
                    (_%lp172046%_ __tmp183570)))
              '#f)))))
  (define __string-index/pred
    (lambda (_%str171980%_ _%pred?171981%_ _%start171982%_ _%end171983%_)
      (let* ((_%str171992%_ _%str171980%_)
             (_%pred?171997%_ _%pred?171981%_)
             (_%start172000%_ _%start171982%_)
             (_%end172003%_ _%end171983%_))
        (____string-index/pred
         _%str171992%_
         _%pred?171997%_
         _%start172000%_
         _%end172003%_))))
  (define @contract-string-rindex-criterion-1
    (lambda (_%str171966%_ _%criterion171967%_)
      (let* ((_%str171969%_ _%str171966%_)
             (_%$e171977%_ (char? _%criterion171967%_)))
        (if _%$e171977%_ _%$e171977%_ (procedure? _%criterion171967%_)))))
  (define @contract-string-rindex-start-2
    (lambda (_%str171951%_ _%criterion171952%_ _%start171953%_)
      (let* ((_%str171955%_ _%str171951%_)
             (_%criterion171959%_ _%criterion171952%_))
        (if (fixnum? _%start171953%_)
            (##fx< _%start171953%_ (##string-length _%str171955%_))
            '#f))))
  (define @contract-string-rindex-end-3
    (lambda (_%str171935%_ _%criterion171936%_ _%start171937%_ _%end171938%_)
      (let* ((_%str171940%_ _%str171935%_)
             (_%criterion171944%_ _%criterion171936%_)
             (_%start171947%_ _%start171937%_))
        (fx>=0? _%end171938%_))))
  (define __string-rindex__%
    (lambda (_%str171729%_ _%criterion171730%_ _%start171731%_ _%end171732%_)
      (let* ((_%str171741%_ _%str171729%_)
             (_%criterion171746%_ _%criterion171730%_)
             (_%start171749%_ _%start171731%_)
             (_%end171752%_ _%end171732%_))
        (if (char? _%criterion171746%_)
            (let* ((_%str171850%_ _%str171741%_)
                   (_%char171853%_ _%criterion171746%_)
                   (_%start171856%_ _%start171749%_)
                   (_%end171859%_ _%end171752%_)
                   (_%str171863%_ _%str171850%_)
                   (_%char171873%_ _%char171853%_)
                   (_%start171876%_ _%start171856%_)
                   (_%end171879%_ _%end171859%_))
              (____string-rindex/char
               _%str171863%_
               _%char171873%_
               _%start171876%_
               _%end171879%_))
            (let* ((_%str171883%_ _%str171741%_)
                   (_%pred?171886%_ _%criterion171746%_)
                   (_%start171889%_ _%start171749%_)
                   (_%end171892%_ _%end171752%_)
                   (_%str171896%_ _%str171883%_)
                   (_%pred?171904%_ _%pred?171886%_)
                   (_%start171907%_ _%start171889%_)
                   (_%end171910%_ _%end171892%_))
              (____string-rindex/pred
               _%str171896%_
               _%pred?171904%_
               _%start171907%_
               _%end171910%_))))))
  (define __string-rindex__0
    (lambda (_%str171917%_ _%criterion171918%_)
      (let* ((_%start171920%_ (##fx- (string-length _%str171917%_) '1))
             (_%end171922%_ '0))
        (__string-rindex__%
         _%str171917%_
         _%criterion171918%_
         _%start171920%_
         _%end171922%_))))
  (define __string-rindex__1
    (lambda (_%str171924%_ _%criterion171925%_ _%start171926%_)
      (let ((_%end171928%_ '0))
        (__string-rindex__%
         _%str171924%_
         _%criterion171925%_
         _%start171926%_
         _%end171928%_))))
  (define __string-rindex
    (lambda (_g183571_
             _g183572_
             #!optional
             (_g183573_ '#!missing-argument)
             (_g183574_ '#!missing-argument))
      (cond ((##eq? _g183573_ '#!missing-argument)
             (__string-rindex__0 _g183571_ _g183572_))
            ((##eq? _g183574_ '#!missing-argument)
             (__string-rindex__1 _g183571_ _g183572_ _g183573_))
            (else
             (__string-rindex__% _g183571_ _g183572_ _g183573_ _g183574_)))))
  (define string-rindex__%
    (lambda (_%str171569%_ _%criterion171570%_ _%start171571%_ _%end171572%_)
      (let ((_%str171584%_
             (let ((_%val171581%_ _%str171569%_))
               (if (string? _%val171581%_)
                   _%val171581%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@970.22-970.25"
                        '(string? val)
                        _%val171581%_))
                     '#!void)))))
        (if (or (char? _%criterion171570%_) (procedure? _%criterion171570%_))
            (let ((_%criterion171596%_ _%criterion171570%_))
              (if (and (fixnum? _%start171571%_)
                       (##fx< _%start171571%_ (##string-length _%str171584%_)))
                  (let ((_%start171604%_ _%start171571%_))
                    (if (fx>=0? _%end171572%_)
                        (let ((_%end171609%_ _%end171572%_))
                          (__string-rindex__%
                           _%str171584%_
                           _%criterion171596%_
                           _%start171604%_
                           _%end171609%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (__raise-contract-violation
                             '"\"gerbil/runtime/util.ss\"@974.22-974.25"
                             'fx>=0?
                             _%end171572%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (__raise-contract-violation
                       '"\"gerbil/runtime/util.ss\"@972.22-972.27"
                       '(in-range? #f (string-length str))
                       _%start171571%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 '"\"gerbil/runtime/util.ss\"@971.22-971.31"
                 '(? (or char? procedure?))
                 _%criterion171570%_))
              '#!void)))))
  (define string-rindex__0
    (lambda (_%str171710%_ _%criterion171711%_)
      (let* ((_%start171713%_ (##fx- (string-length _%str171710%_) '1))
             (_%end171715%_ '0))
        (string-rindex__%
         _%str171710%_
         _%criterion171711%_
         _%start171713%_
         _%end171715%_))))
  (define string-rindex__1
    (lambda (_%str171717%_ _%criterion171718%_ _%start171719%_)
      (let ((_%end171721%_ '0))
        (string-rindex__%
         _%str171717%_
         _%criterion171718%_
         _%start171719%_
         _%end171721%_))))
  (define string-rindex
    (lambda (_g183575_
             _g183576_
             #!optional
             (_g183577_ '#!missing-argument)
             (_g183578_ '#!missing-argument))
      (cond ((##eq? _g183577_ '#!missing-argument)
             (string-rindex__0 _g183575_ _g183576_))
            ((##eq? _g183578_ '#!missing-argument)
             (string-rindex__1 _g183575_ _g183576_ _g183577_))
            (else
             (string-rindex__% _g183575_ _g183576_ _g183577_ _g183578_)))))
  (define ____string-rindex/char
    (lambda (_%str171510%_ _%char171511%_ _%start171512%_ _%end171513%_)
      (let* ((_%str171522%_ _%str171510%_)
             (_%char171527%_ _%char171511%_)
             (_%start171530%_ _%start171512%_)
             (_%end171533%_ _%end171513%_))
        (let _%lp171543%_ ((_%k171545%_ _%start171530%_))
          (let ((_%k171556%_ _%k171545%_))
            (if (##fx>= _%k171556%_ _%end171533%_)
                (if (eq? _%char171527%_
                         (##string-ref _%str171522%_ _%k171556%_))
                    _%k171556%_
                    (let ((__tmp183579 (##fx- _%k171556%_ '1)))
                      (declare (not safe))
                      (_%lp171543%_ __tmp183579)))
                '#f))))))
  (define __string-rindex/char
    (lambda (_%str171477%_ _%char171478%_ _%start171479%_ _%end171480%_)
      (let* ((_%str171489%_ _%str171477%_)
             (_%char171494%_ _%char171478%_)
             (_%start171497%_ _%start171479%_)
             (_%end171500%_ _%end171480%_))
        (____string-rindex/char
         _%str171489%_
         _%char171494%_
         _%start171497%_
         _%end171500%_))))
  (define ____string-rindex/pred
    (lambda (_%str171419%_ _%pred?171420%_ _%start171421%_ _%end171422%_)
      (let* ((_%str171431%_ _%str171419%_)
             (_%pred?171436%_ _%pred?171420%_)
             (_%start171439%_ _%start171421%_)
             (_%end171442%_ _%end171422%_))
        (let _%lp171452%_ ((_%k171454%_ _%start171439%_))
          (let ((_%k171465%_ _%k171454%_))
            (if (##fx>= _%k171465%_ _%end171442%_)
                (if (let ((__tmp183580
                           (##string-ref _%str171431%_ _%k171465%_)))
                      (declare (not safe))
                      (_%pred?171436%_ __tmp183580))
                    _%k171465%_
                    (let ((__tmp183581 (##fx- _%k171465%_ '1)))
                      (declare (not safe))
                      (_%lp171452%_ __tmp183581)))
                '#f))))))
  (define __string-rindex/pred
    (lambda (_%str171386%_ _%pred?171387%_ _%start171388%_ _%end171389%_)
      (let* ((_%str171398%_ _%str171386%_)
             (_%pred?171403%_ _%pred?171387%_)
             (_%start171406%_ _%start171388%_)
             (_%end171409%_ _%end171389%_))
        (____string-rindex/pred
         _%str171398%_
         _%pred?171403%_
         _%start171406%_
         _%end171409%_))))
  (define __string-split
    (lambda (_%str171223%_ _%char171224%_)
      (let* ((_%str171233%_ _%str171223%_)
             (_%char171238%_ _%char171224%_)
             (_%len171248%_ (##string-length _%str171233%_)))
        (let _%lp171250%_ ((_%start171252%_ '0) (_%r171253%_ '()))
          (let* ((_%start171265%_ _%start171252%_)
                 (_%$e171333%_
                  (let* ((_%str171277%_ _%str171233%_)
                         (_%criterion171280%_ _%char171238%_)
                         (_%start171283%_ _%start171265%_)
                         (_%end171286%_ '#f)
                         (_%str171293%_
                          (let ((_%val171290%_ _%str171277%_)) _%val171290%_)))
                    (if (let ((_%$e171305%_ '#t))
                          (and _%$e171305%_ _%$e171305%_))
                        (let ((_%criterion171309%_ _%criterion171280%_))
                          (if (fx>=0? _%start171283%_)
                              (let ((_%start171314%_ _%start171283%_))
                                (if (let ((_%$e171321%_ '#t))
                                      (and _%$e171321%_ _%$e171321%_))
                                    (let ((_%end171328%_ _%end171286%_))
                                      (__string-index__%
                                       _%str171293%_
                                       _%criterion171309%_
                                       _%start171314%_
                                       _%end171328%_))
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (__raise-contract-violation
                                         'gerbil/runtime/util
                                         '(maybe (in-range-inclusive?
                                                  #f
                                                  (string-length str)))
                                         _%end171286%_))
                                      '#!void)))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (__raise-contract-violation
                                   'gerbil/runtime/util
                                   'fx>=0?
                                   _%start171283%_))
                                '#!void)))
                        (begin
                          (let ()
                            (declare (not safe))
                            (__raise-contract-violation
                             'gerbil/runtime/util
                             '(? (or char? procedure?))
                             _%criterion171280%_))
                          '#!void)))))
            (if _%$e171333%_
                (let ((_%end171346%_ _%$e171333%_))
                  (let ((__tmp183583 (##fx+ _%end171346%_ '1))
                        (__tmp183582
                         (cons (##substring
                                _%str171233%_
                                _%start171265%_
                                _%end171346%_)
                               _%r171253%_)))
                    (declare (not safe))
                    (_%lp171250%_ __tmp183583 __tmp183582)))
                (if (##fx< _%start171265%_ _%len171248%_)
                    (let* ((_%f171373%_ cons)
                           (_%iv171376%_
                            (list (##substring
                                   _%str171233%_
                                   _%start171265%_
                                   _%len171248%_)))
                           (_%lst171379%_ _%r171253%_))
                      (declare (not safe))
                      (__foldl__case0 _%f171373%_ _%iv171376%_ _%lst171379%_))
                    (reverse! _%r171253%_))))))))
  (define string-split
    (lambda (_%str171192%_ _%char171193%_)
      (let* ((_%str171205%_
              (let ((_%val171202%_ _%str171192%_))
                (if (string? _%val171202%_)
                    _%val171202%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@1000.21-1000.24"
                         '(string? val)
                         _%val171202%_))
                      '#!void))))
             (_%char171213%_
              (let ((_%val171210%_ _%char171193%_))
                (if (char? _%val171210%_)
                    _%val171210%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (__raise-contract-violation
                         '"\"gerbil/runtime/util.ss\"@1000.37-1000.41"
                         '(char? val)
                         _%val171210%_))
                      '#!void)))))
        (__string-split _%str171205%_ _%char171213%_))))
  (define __string-join
    (lambda (_%strs171019%_ _%join171020%_)
      (let ((_%join171029%_ _%join171020%_))
        (letrec ((_%join-length171041%_
                  (lambda (_%strs171128%_ _%jlen171129%_)
                    (let _%lp171132%_ ((_%len171134%_ '0)
                                       (_%rest171135%_ _%strs171128%_))
                      (let* ((_%len171147%_ _%len171134%_)
                             (_%$%rest171158171166%_ _%rest171135%_)
                             (_%$%else171160171174%_ (lambda () '0))
                             (_%$%K171162171180%_
                              (lambda (_%rest171177%_ _%hd171178%_)
                                (if (string? _%hd171178%_)
                                    (if (pair? _%rest171177%_)
                                        (let ((__tmp183584
                                               (fx+ (##string-length
                                                     _%hd171178%_)
                                                    _%jlen171129%_
                                                    _%len171147%_)))
                                          (declare (not safe))
                                          (_%lp171132%_
                                           __tmp183584
                                           _%rest171177%_))
                                        (let ((_g180188_
                                               (##string-length _%hd171178%_))
                                              (_g180189_ _%len171147%_))
                                          (let ((_g180190_
                                                 (##fx+? _g180188_ _g180189_)))
                                            (if _g180190_
                                                _g180190_
                                                (fx+ _g180188_ _g180189_)))))
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"expected string"
                                         'value:
                                         _%hd171178%_))
                                      '#!void)))))
                        (if (pair? _%$%rest171158171166%_)
                            (let ((_%$%hd171163171183%_
                                   (##car _%$%rest171158171166%_))
                                  (_%$%tl171164171185%_
                                   (##cdr _%$%rest171158171166%_)))
                              (let* ((_%hd171188%_ _%$%hd171163171183%_)
                                     (_%rest171190%_ _%$%tl171164171185%_))
                                (declare (not safe))
                                (_%$%K171162171180%_
                                 _%rest171190%_
                                 _%hd171188%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else171160171174%_))))))))
          (let* ((_%join171045%_
                  (if (char? _%join171029%_)
                      (##string _%join171029%_)
                      _%join171029%_))
                 (_%jlen171047%_ (##string-length _%join171045%_))
                 (_%olen171049%_
                  (let ()
                    (declare (not safe))
                    (_%join-length171041%_ _%strs171019%_ _%jlen171047%_)))
                 (_%ostr171054%_ (##make-string _%olen171049%_)))
            (let _%lp171057%_ ((_%rest171059%_ _%strs171019%_)
                               (_%k171060%_ '0))
              (let* ((_%k171072%_ _%k171060%_)
                     (_%$%rest171083171091%_ _%rest171059%_)
                     (_%$%else171085171099%_ (lambda () '""))
                     (_%$%K171087171116%_
                      (lambda (_%rest171102%_ _%hd171103%_)
                        (let ((_%hdlen171105%_ (##string-length _%hd171103%_)))
                          (if (pair? _%rest171102%_)
                              (let ((_%end171107%_
                                     (##fx+ _%k171072%_ _%hdlen171105%_)))
                                (##substring-move!
                                 _%hd171103%_
                                 '0
                                 _%hdlen171105%_
                                 _%ostr171054%_
                                 _%k171072%_)
                                (##substring-move!
                                 _%join171045%_
                                 '0
                                 _%jlen171047%_
                                 _%ostr171054%_
                                 _%end171107%_)
                                (let ((__tmp183585
                                       (##fx+ _%end171107%_ _%jlen171047%_)))
                                  (declare (not safe))
                                  (_%lp171057%_ _%rest171102%_ __tmp183585)))
                              (begin
                                (##substring-move!
                                 _%hd171103%_
                                 '0
                                 _%hdlen171105%_
                                 _%ostr171054%_
                                 _%k171072%_)
                                _%ostr171054%_))))))
                (if (pair? _%$%rest171083171091%_)
                    (let ((_%$%hd171088171119%_ (##car _%$%rest171083171091%_))
                          (_%$%tl171089171121%_
                           (##cdr _%$%rest171083171091%_)))
                      (let* ((_%hd171124%_ _%$%hd171088171119%_)
                             (_%rest171126%_ _%$%tl171089171121%_))
                        (declare (not safe))
                        (_%$%K171087171116%_ _%rest171126%_ _%hd171124%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%else171085171099%_))))))))))
  (define string-join
    (lambda (_%strs170989%_ _%join170990%_)
      (let ((_%join171007%_
             (let ((_%val170999%_ _%join170990%_))
               (if (or (char? _%val170999%_) (string? _%val170999%_))
                   _%val170999%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@1014.20-1014.24"
                        '((lambda (val) (or (char? val) (string? val))) val)
                        _%val170999%_))
                     '#!void)))))
        (__string-join _%strs170989%_ _%join171007%_))))
  (define __byte-input-port?
    (lambda (_%obj170987%_)
      (if (input-port? _%obj170987%_) (binary-port? _%obj170987%_) '#f)))
  (define __byte-output-port?
    (lambda (_%obj170985%_)
      (if (output-port? _%obj170985%_) (binary-port? _%obj170985%_) '#f)))
  (define @contract-read-u8vector-port-1
    (lambda (_%bytes170977%_ _%port170978%_)
      (let ((_%bytes170980%_ _%bytes170977%_))
        (__byte-input-port? _%port170978%_))))
  (define @contract-read-u8vector-start-2
    (lambda (_%bytes170962%_ _%port170963%_ _%start170964%_)
      (let* ((_%bytes170966%_ _%bytes170962%_) (_%port170970%_ _%port170963%_))
        (if (fixnum? _%start170964%_)
            (if (##fx>= _%start170964%_ '0)
                (##fx< _%start170964%_ (##u8vector-length _%bytes170966%_))
                '#f)
            '#f))))
  (define @contract-read-u8vector-end-3
    (lambda (_%bytes170943%_ _%port170944%_ _%start170945%_ _%end170946%_)
      (let* ((_%bytes170948%_ _%bytes170943%_)
             (_%port170952%_ _%port170944%_)
             (_%start170955%_ _%start170945%_))
        (if (fixnum? _%end170946%_)
            (##fx<= _%start170955%_
                    _%end170946%_
                    (##u8vector-length _%bytes170948%_))
            '#f))))
  (define __read-u8vector__%
    (lambda (_%bytes170801%_ _%port170802%_ _%start170803%_ _%end170804%_)
      (let* ((_%bytes170813%_ _%bytes170801%_)
             (_%port170818%_ _%port170802%_)
             (_%start170821%_ _%start170803%_)
             (_%end170824%_ _%end170804%_))
        (##read-subu8vector
         _%bytes170813%_
         _%start170821%_
         _%end170824%_
         _%port170818%_))))
  (define __read-u8vector__0
    (lambda (_%bytes170925%_ _%port170926%_)
      (let* ((_%start170928%_ '0)
             (_%end170930%_ (u8vector-length _%bytes170925%_)))
        (__read-u8vector__%
         _%bytes170925%_
         _%port170926%_
         _%start170928%_
         _%end170930%_))))
  (define __read-u8vector__1
    (lambda (_%bytes170932%_ _%port170933%_ _%start170934%_)
      (let ((_%end170936%_ (u8vector-length _%bytes170932%_)))
        (__read-u8vector__%
         _%bytes170932%_
         _%port170933%_
         _%start170934%_
         _%end170936%_))))
  (define __read-u8vector
    (lambda (_g183586_
             _g183587_
             #!optional
             (_g183588_ '#!missing-argument)
             (_g183589_ '#!missing-argument))
      (cond ((##eq? _g183588_ '#!missing-argument)
             (__read-u8vector__0 _g183586_ _g183587_))
            ((##eq? _g183589_ '#!missing-argument)
             (__read-u8vector__1 _g183586_ _g183587_ _g183588_))
            (else
             (__read-u8vector__% _g183586_ _g183587_ _g183588_ _g183589_)))))
  (define read-u8vector__%
    (lambda (_%bytes170644%_ _%port170645%_ _%start170646%_ _%end170647%_)
      (let ((_%bytes170659%_
             (let ((_%val170656%_ _%bytes170644%_))
               (if (u8vector? _%val170656%_)
                   _%val170656%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@1057.22-1057.27"
                        '(u8vector? val)
                        _%val170656%_))
                     '#!void)))))
        (if (__byte-input-port? _%port170645%_)
            (let ((_%port170665%_ _%port170645%_))
              (if (and (fixnum? _%start170646%_)
                       (##fx>= _%start170646%_ '0)
                       (##fx< _%start170646%_
                              (##u8vector-length _%bytes170659%_)))
                  (let ((_%start170673%_ _%start170646%_))
                    (if (and (fixnum? _%end170647%_)
                             (##fx<= _%start170673%_
                                     _%end170647%_
                                     (##u8vector-length _%bytes170659%_)))
                        (let ((_%end170681%_ _%end170647%_))
                          (__read-u8vector__%
                           _%bytes170659%_
                           _%port170665%_
                           _%start170673%_
                           _%end170681%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (__raise-contract-violation
                             '"\"gerbil/runtime/util.ss\"@1061.22-1061.25"
                             '(in-range-inclusive?
                               start
                               (u8vector-length bytes))
                             _%end170647%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (__raise-contract-violation
                       '"\"gerbil/runtime/util.ss\"@1059.22-1059.27"
                       '(in-range? 0 (u8vector-length bytes))
                       _%start170646%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 '"\"gerbil/runtime/util.ss\"@1058.22-1058.26"
                 '__byte-input-port?
                 _%port170645%_))
              '#!void)))))
  (define read-u8vector__0
    (lambda (_%bytes170782%_ _%port170783%_)
      (let* ((_%start170785%_ '0)
             (_%end170787%_ (u8vector-length _%bytes170782%_)))
        (read-u8vector__%
         _%bytes170782%_
         _%port170783%_
         _%start170785%_
         _%end170787%_))))
  (define read-u8vector__1
    (lambda (_%bytes170789%_ _%port170790%_ _%start170791%_)
      (let ((_%end170793%_ (u8vector-length _%bytes170789%_)))
        (read-u8vector__%
         _%bytes170789%_
         _%port170790%_
         _%start170791%_
         _%end170793%_))))
  (define read-u8vector
    (lambda (_g183590_
             _g183591_
             #!optional
             (_g183592_ '#!missing-argument)
             (_g183593_ '#!missing-argument))
      (cond ((##eq? _g183592_ '#!missing-argument)
             (read-u8vector__0 _g183590_ _g183591_))
            ((##eq? _g183593_ '#!missing-argument)
             (read-u8vector__1 _g183590_ _g183591_ _g183592_))
            (else
             (read-u8vector__% _g183590_ _g183591_ _g183592_ _g183593_)))))
  (define @contract-write-u8vector-port-1
    (lambda (_%bytes170635%_ _%port170636%_)
      (let ((_%bytes170638%_ _%bytes170635%_))
        (__byte-output-port? _%port170636%_))))
  (define @contract-write-u8vector-end-2
    (lambda (_%bytes170616%_ _%port170617%_ _%start170618%_ _%end170619%_)
      (let* ((_%bytes170621%_ _%bytes170616%_)
             (_%port170625%_ _%port170617%_)
             (_%start170628%_ _%start170618%_))
        (if (fixnum? _%end170619%_)
            (##fx<= _%start170628%_
                    _%end170619%_
                    (##u8vector-length _%bytes170621%_))
            '#f))))
  (define __write-u8vector__%
    (lambda (_%bytes170503%_ _%port170504%_ _%start170505%_ _%end170506%_)
      (let* ((_%bytes170515%_ _%bytes170503%_)
             (_%port170520%_ _%port170504%_)
             (_%start170523%_ _%start170505%_)
             (_%end170526%_ _%end170506%_))
        (##write-subu8vector
         _%bytes170515%_
         _%start170523%_
         _%end170526%_
         _%port170520%_))))
  (define __write-u8vector__0
    (lambda (_%bytes170598%_ _%port170599%_)
      (let* ((_%start170601%_ '0)
             (_%end170603%_ (u8vector-length _%bytes170598%_)))
        (__write-u8vector__%
         _%bytes170598%_
         _%port170599%_
         _%start170601%_
         _%end170603%_))))
  (define __write-u8vector__1
    (lambda (_%bytes170605%_ _%port170606%_ _%start170607%_)
      (let ((_%end170609%_ (u8vector-length _%bytes170605%_)))
        (__write-u8vector__%
         _%bytes170605%_
         _%port170606%_
         _%start170607%_
         _%end170609%_))))
  (define __write-u8vector
    (lambda (_g183594_
             _g183595_
             #!optional
             (_g183596_ '#!missing-argument)
             (_g183597_ '#!missing-argument))
      (cond ((##eq? _g183596_ '#!missing-argument)
             (__write-u8vector__0 _g183594_ _g183595_))
            ((##eq? _g183597_ '#!missing-argument)
             (__write-u8vector__1 _g183594_ _g183595_ _g183596_))
            (else
             (__write-u8vector__% _g183594_ _g183595_ _g183596_ _g183597_)))))
  (define write-u8vector__%
    (lambda (_%bytes170380%_ _%port170381%_ _%start170382%_ _%end170383%_)
      (let ((_%bytes170395%_
             (let ((_%val170392%_ _%bytes170380%_))
               (if (u8vector? _%val170392%_)
                   _%val170392%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (__raise-contract-violation
                        '"\"gerbil/runtime/util.ss\"@1066.23-1066.28"
                        '(u8vector? val)
                        _%val170392%_))
                     '#!void)))))
        (if (__byte-output-port? _%port170381%_)
            (let* ((_%port170401%_ _%port170381%_)
                   (_%start170405%_ _%start170382%_))
              (if (and (fixnum? _%end170383%_)
                       (##fx<= _%start170405%_
                               _%end170383%_
                               (##u8vector-length _%bytes170395%_)))
                  (let ((_%end170412%_ _%end170383%_))
                    (__write-u8vector__%
                     _%bytes170395%_
                     _%port170401%_
                     _%start170405%_
                     _%end170412%_))
                  (begin
                    (let ()
                      (declare (not safe))
                      (__raise-contract-violation
                       '"\"gerbil/runtime/util.ss\"@1069.23-1069.26"
                       '(in-range-inclusive? start (u8vector-length bytes))
                       _%end170383%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (__raise-contract-violation
                 '"\"gerbil/runtime/util.ss\"@1067.23-1067.27"
                 '__byte-output-port?
                 _%port170381%_))
              '#!void)))))
  (define write-u8vector__0
    (lambda (_%bytes170484%_ _%port170485%_)
      (let* ((_%start170487%_ '0)
             (_%end170489%_ (u8vector-length _%bytes170484%_)))
        (write-u8vector__%
         _%bytes170484%_
         _%port170485%_
         _%start170487%_
         _%end170489%_))))
  (define write-u8vector__1
    (lambda (_%bytes170491%_ _%port170492%_ _%start170493%_)
      (let ((_%end170495%_ (u8vector-length _%bytes170491%_)))
        (write-u8vector__%
         _%bytes170491%_
         _%port170492%_
         _%start170493%_
         _%end170495%_))))
  (define write-u8vector
    (lambda (_g183598_
             _g183599_
             #!optional
             (_g183600_ '#!missing-argument)
             (_g183601_ '#!missing-argument))
      (cond ((##eq? _g183600_ '#!missing-argument)
             (write-u8vector__0 _g183598_ _g183599_))
            ((##eq? _g183601_ '#!missing-argument)
             (write-u8vector__1 _g183598_ _g183599_ _g183600_))
            (else
             (write-u8vector__% _g183598_ _g183599_ _g183600_ _g183601_)))))
  (define DBG-printer (make-parameter write))
  (define DBG-helper
    (lambda (_%tag170348%_
             _%dbg-exprs170349%_
             _%dbg-thunks170350%_
             _%expr170351%_
             _%thunk170352%_)
      (letrec ((_%o170354%_ (current-output-port))
               (_%e170355%_ (current-error-port))
               (_%p170356%_ (let () (declare (not safe)) (DBG-printer)))
               (_%f170357%_
                (lambda ()
                  (force-output _%o170354%_)
                  (force-output _%e170355%_)))
               (_%d170358%_
                (lambda (_%x170365%_) (display _%x170365%_ _%e170355%_)))
               (_%w170359%_
                (lambda (_%x170367%_) (_%p170356%_ _%x170367%_ _%e170355%_)))
               (_%n170360%_ (lambda () (newline _%e170355%_)))
               (_%v170361%_
                (lambda (_%l170370%_)
                  (for-each
                   (lambda (_%x170372%_)
                     (let () (declare (not safe)) (_%d170358%_ '" "))
                     (let () (declare (not safe)) (_%w170359%_ _%x170372%_)))
                   _%l170370%_)
                  (let () (declare (not safe)) (_%n170360%_))))
               (_%x170362%_
                (lambda (_%expr170374%_ _%thunk170375%_)
                  (call-with-values
                   _%thunk170375%_
                   (lambda _%x170377%_
                     (let () (declare (not safe)) (_%f170357%_))
                     (let () (declare (not safe)) (_%d170358%_ '"  "))
                     (let () (declare (not safe)) (_%w170359%_ _%expr170374%_))
                     (let () (declare (not safe)) (_%d170358%_ '" =>"))
                     (let () (declare (not safe)) (_%v170361%_ _%x170377%_))
                     (let () (declare (not safe)) (_%f170357%_))
                     (let ((_g183441_ values) (_g183442_ _%x170377%_))
                       (if (list? _g183442_)
                           (##apply _g183441_ _g183442_)
                           (apply _g183441_ _g183442_))))))))
        (if _%tag170348%_
            (begin
              (if (eq? _%tag170348%_ '#!void)
                  '#!void
                  (begin
                    (let () (declare (not safe)) (_%f170357%_))
                    (let () (declare (not safe)) (_%d170358%_ _%tag170348%_))
                    (let () (declare (not safe)) (_%n170360%_))))
              (for-each _%x170362%_ _%dbg-exprs170349%_ _%dbg-thunks170350%_)
              (if _%thunk170352%_
                  (let ()
                    (declare (not safe))
                    (_%x170362%_ _%expr170351%_ _%thunk170352%_))
                  '#!void))
            (if _%thunk170352%_ (_%thunk170352%_) '#!void))))))
