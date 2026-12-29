(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define AST::t
    (##fast-call
     make-class-type
     'AST::t
     'syntax
     (list)
     '(e source)
     (cons (cons 'struct: '#t) '((print: e)))
     '#f))
  (define AST? (##fast-call __make-class-predicate AST::t))
  (define make-AST
    (lambda _%$args232643%_ (##apply make-instance AST::t _%$args232643%_)))
  (define AST-e (##fast-call __make-class-slot-accessor AST::t 'e))
  (define AST-source (##fast-call __make-class-slot-accessor AST::t 'source))
  (define AST-e-set! (##fast-call __make-class-slot-mutator AST::t 'e))
  (define AST-source-set!
    (##fast-call __make-class-slot-mutator AST::t 'source))
  (define &AST-e (##fast-call __make-class-slot-unchecked-accessor AST::t 'e))
  (define &AST-source
    (##fast-call __make-class-slot-unchecked-accessor AST::t 'source))
  (define &AST-e-set!
    (##fast-call __make-class-slot-unchecked-mutator AST::t 'e))
  (define &AST-source-set!
    (##fast-call __make-class-slot-unchecked-mutator AST::t 'source))
  (define __AST-e
    (lambda (_%stx232641%_)
      (if (##structure-instance-of? _%stx232641%_ 'AST::t)
          (##unchecked-structure-ref _%stx232641%_ '1 '#f '#f)
          _%stx232641%_)))
  (define AST-locat
    (lambda (_%stx232639%_)
      (if (##structure-instance-of? _%stx232639%_ 'AST::t)
          (__AST-source (##unchecked-structure-ref _%stx232639%_ '2 '#f '#f))
          '#f)))
  (define __AST-source
    (lambda (_%stx232630%_)
      (let _%lp232632%_ ((_%src232634%_ _%stx232630%_))
        (if (##structure-instance-of? _%src232634%_ 'AST::t)
            (_%lp232632%_ (##unchecked-structure-ref _%src232634%_ '2 '#f '#f))
            (if (##locat? _%src232634%_) _%src232634%_ '#f)))))
  (define __AST->datum
    (lambda (_%stx232623%_)
      (if (##structure-instance-of? _%stx232623%_ 'AST::t)
          (__AST->datum (__AST-e _%stx232623%_))
          (if (pair? _%stx232623%_)
              (cons (__AST->datum (##car _%stx232623%_))
                    (__AST->datum (##cdr _%stx232623%_)))
              (if (vector? _%stx232623%_)
                  (vector-map __AST->datum _%stx232623%_)
                  (if (box? _%stx232623%_)
                      (box (__AST->datum (unbox _%stx232623%_)))
                      _%stx232623%_))))))
  (define get-readenv
    (lambda (_%port232621%_)
      (##make-readenv
       _%port232621%_
       (current-readtable)
       __wrap-syntax
       __unwrap-syntax
       '#f
       '()
       '#f)))
  (define read-syntax__%
    (lambda (_%in232609%_)
      (let ((_%e232611%_ (##read-datum-or-eof (get-readenv _%in232609%_))))
        (if (eof-object? (__AST-e _%e232611%_))
            (__AST-e _%e232611%_)
            _%e232611%_))))
  (define read-syntax__0
    (lambda ()
      (let ((_%in232617%_ (current-input-port)))
        (read-syntax__% _%in232617%_))))
  (define read-syntax
    (lambda (#!optional (_g232648_ '#!missing-argument))
      (cond ((##eq? _g232648_ '#!missing-argument) (read-syntax__0))
            (else (read-syntax__% _g232648_)))))
  (define read-syntax-from-file
    (lambda (_%path232601%_)
      (let* ((_%$e232603%_ '#f)
             (_%r232606%_
              (##read-all-as-a-begin-expr-from-path
               (path-normalize _%path232601%_)
               (current-readtable)
               __wrap-syntax
               __unwrap-syntax)))
        (if (vector? _%r232606%_)
            (cdr (__AST-e (if (##fx< '1 (##vector-length _%r232606%_))
                              (##vector-ref _%r232606%_ '1)
                              (vector-ref _%r232606%_ '1))))
            (error (err-code->string _%r232606%_) _%path232601%_)))))
  (define __wrap-syntax
    (lambda (_%re232598%_ _%e232599%_)
      (if (eof-object? _%e232599%_)
          _%e232599%_
          (##structure AST::t _%e232599%_ (##readenv->locat _%re232598%_)))))
  (define __unwrap-syntax
    (lambda (_%re232595%_ _%e232596%_) (__AST-e _%e232596%_)))
  (define __pp-syntax
    (lambda (_%stx232593%_)
      (pp (__AST->datum _%stx232593%_) (current-output-port))))
  (define source-location? ##locat?)
  (define source-location-path?
    (lambda (_%obj232591%_)
      (if (source-location? _%obj232591%_)
          (string? (##locat-container _%obj232591%_))
          '#f)))
  (define source-location-path
    (lambda (_%obj232589%_)
      (if (##locat? _%obj232589%_)
          (##container->path (##locat-container _%obj232589%_))
          '#f)))
  (define SyntaxError::t
    (##fast-call
     make-class-type
     'SyntaxError::t
     'SyntaxError
     (list Exception::t StackTrace::t)
     '(message irritants where context phi marks)
     (cons (cons 'final: '#t) '())
     '#f))
  (define SyntaxError? (##fast-call __make-class-predicate SyntaxError::t))
  (define make-SyntaxError
    (lambda _%$args232586%_
      (##apply make-instance SyntaxError::t _%$args232586%_)))
  (define SyntaxError-message
    (##fast-call __make-class-slot-accessor SyntaxError::t 'message))
  (define SyntaxError-irritants
    (##fast-call __make-class-slot-accessor SyntaxError::t 'irritants))
  (define SyntaxError-where
    (##fast-call __make-class-slot-accessor SyntaxError::t 'where))
  (define SyntaxError-context
    (##fast-call __make-class-slot-accessor SyntaxError::t 'context))
  (define SyntaxError-phi
    (##fast-call __make-class-slot-accessor SyntaxError::t 'phi))
  (define SyntaxError-marks
    (##fast-call __make-class-slot-accessor SyntaxError::t 'marks))
  (define SyntaxError-continuation
    (##fast-call __make-class-slot-accessor SyntaxError::t 'continuation))
  (define SyntaxError-message-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'message))
  (define SyntaxError-irritants-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'irritants))
  (define SyntaxError-where-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'where))
  (define SyntaxError-context-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'context))
  (define SyntaxError-phi-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'phi))
  (define SyntaxError-marks-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'marks))
  (define SyntaxError-continuation-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'continuation))
  (define &SyntaxError-message
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'message))
  (define &SyntaxError-irritants
    (##fast-call
     __make-class-slot-unchecked-accessor
     SyntaxError::t
     'irritants))
  (define &SyntaxError-where
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'where))
  (define &SyntaxError-context
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'context))
  (define &SyntaxError-phi
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'phi))
  (define &SyntaxError-marks
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'marks))
  (define &SyntaxError-continuation
    (##fast-call
     __make-class-slot-unchecked-accessor
     SyntaxError::t
     'continuation))
  (define &SyntaxError-message-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'message))
  (define &SyntaxError-irritants-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     SyntaxError::t
     'irritants))
  (define &SyntaxError-where-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'where))
  (define &SyntaxError-context-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'context))
  (define &SyntaxError-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'phi))
  (define &SyntaxError-marks-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'marks))
  (define &SyntaxError-continuation-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     SyntaxError::t
     'continuation))
  (define SyntaxError::display-exception
    (lambda (_%self232296%_ _%port232297%_)
      (let ((_%self232307%_ _%self232296%_))
        (letrec ((_%location232320%_
                  (lambda ()
                    (letrec ((_%from-irritants232461%_
                              (lambda ()
                                (let _%lp232546%_ ((_%rest232548%_
                                                    (##unchecked-structure-ref
                                                     _%self232307%_
                                                     '3
                                                     '#f
                                                     '#f)))
                                  (let* ((_%$%rest232549232557%_
                                          _%rest232548%_)
                                         (_%$%else232551232565%_
                                          (lambda () '#f))
                                         (_%$%K232553232574%_
                                          (lambda (_%rest232568%_ _%hd232569%_)
                                            (let ((_%$e232571%_
                                                   (__AST-source
                                                    _%hd232569%_)))
                                              (if _%$e232571%_
                                                  _%$e232571%_
                                                  (_%lp232546%_
                                                   _%rest232568%_))))))
                                    (if (pair? _%$%rest232549232557%_)
                                        (let ((_%$%hd232554232577%_
                                               (##car _%$%rest232549232557%_))
                                              (_%$%tl232555232579%_
                                               (##cdr _%$%rest232549232557%_)))
                                          (let* ((_%hd232582%_
                                                  _%$%hd232554232577%_)
                                                 (_%rest232584%_
                                                  _%$%tl232555232579%_))
                                            (_%$%K232553232574%_
                                             _%rest232584%_
                                             _%hd232582%_)))
                                        (_%$%else232551232565%_))))))
                             (_%from-context232462%_
                              (lambda ()
                                (let _%lp232468%_ ((_%rest232470%_
                                                    (##unchecked-structure-ref
                                                     _%self232307%_
                                                     '4
                                                     '#f
                                                     '#f)))
                                  (let* ((_%$%rest232471232479%_
                                          _%rest232470%_)
                                         (_%$%else232473232487%_
                                          (lambda () '#f))
                                         (_%$%K232475232533%_
                                          (lambda (_%rest232490%_ _%hd232491%_)
                                            (let* ((_%$%hd232492232502%_
                                                    _%hd232491%_)
                                                   (_%$%else232494232510%_
                                                    (lambda ()
                                                      (_%lp232468%_
                                                       _%rest232490%_)))
                                                   (_%$%K232496232518%_
                                                    (lambda (_%loc232513%_)
                                                      (let ((_%$e232515%_
                                                             (__AST-source
                                                              _%loc232513%_)))
                                                        (if _%$e232515%_
                                                            _%$e232515%_
                                                            (_%lp232468%_
                                                             _%rest232490%_))))))
                                              (if (pair? _%$%hd232492232502%_)
                                                  (let ((_%$%hd232497232521%_
                                                         (##car _%$%hd232492232502%_))
                                                        (_%$%tl232498232523%_
                                                         (##cdr _%$%hd232492232502%_)))
                                                    (if (##eq? _%$%hd232497232521%_
                                                               '@)
                                                        (if (pair? _%$%tl232498232523%_)
                                                            (let ((_%$%hd232499232526%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##car _%$%tl232498232523%_))
                          (_%$%tl232500232528%_ (##cdr _%$%tl232498232523%_)))
                      (let ((_%loc232531%_ _%$%hd232499232526%_))
                        (if (null? _%$%tl232500232528%_)
                            (_%$%K232496232518%_ _%loc232531%_)
                            (_%$%else232494232510%_))))
                    (_%$%else232494232510%_))
                (_%$%else232494232510%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%else232494232510%_))))))
                                    (if (pair? _%$%rest232471232479%_)
                                        (let ((_%$%hd232476232536%_
                                               (##car _%$%rest232471232479%_))
                                              (_%$%tl232477232538%_
                                               (##cdr _%$%rest232471232479%_)))
                                          (let* ((_%hd232541%_
                                                  _%$%hd232476232536%_)
                                                 (_%rest232543%_
                                                  _%$%tl232477232538%_))
                                            (_%$%K232475232533%_
                                             _%rest232543%_
                                             _%hd232541%_)))
                                        (_%$%else232473232487%_)))))))
                      (let ((_%$e232464%_ (_%from-irritants232461%_)))
                        (if _%$e232464%_
                            _%$e232464%_
                            (_%from-context232462%_)))))))
          (##fast-call
           call-with-parameters__1
           (lambda ()
             (newline)
             (display '"*** ERROR IN ")
             (let ((_%$e232323%_ (_%location232320%_)))
               (if _%$e232323%_
                   (let ((_%loc232326%_ _%$e232323%_))
                     (##display-locat _%loc232326%_ '#t _%port232297%_))
                   (display '"?")))
             (newline)
             (displayln
              '"--- Syntax Error: "
              (##unchecked-structure-ref _%self232307%_ '2 '#f '#f))
             (let ((_%$e232329%_
                    (##unchecked-structure-ref _%self232307%_ '4 '#f '#f)))
               (if _%$e232329%_
                   (let ((_%where232332%_ _%$e232329%_))
                     (displayln '"--- Context: ")
                     (let _%lp232334%_ ((_%rest232336%_ _%where232332%_))
                       (let* ((_%$%rest232337232345%_ _%rest232336%_)
                              (_%$%else232339232353%_ (lambda () '#!void))
                              (_%$%K232341232403%_
                               (lambda (_%rest232356%_ _%hd232357%_)
                                 (let* ((_%$%hd232358232368%_ _%hd232357%_)
                                        (_%$%else232360232376%_
                                         (lambda ()
                                           (displayln '" at " _%hd232357%_)
                                           (_%lp232334%_ _%rest232356%_)))
                                        (_%$%K232362232388%_
                                         (lambda (_%ctx232379%_)
                                           (let ((_%$e232381%_
                                                  (__AST-source
                                                   _%ctx232379%_)))
                                             (if _%$e232381%_
                                                 (let ((_%loc232384%_
                                                        _%$e232381%_))
                                                   (display '" at ")
                                                   (##display-locat
                                                    _%loc232384%_
                                                    '#t
                                                    _%port232297%_)
                                                   (newline)
                                                   (_%lp232334%_
                                                    _%rest232356%_))
                                                 (if (##structure-instance-of?
                                                      _%ctx232379%_
                                                      'AST::t)
                                                     (let ()
                                                       (display '" at ")
                                                       (__pp-syntax
                                                        _%ctx232379%_)
                                                       (_%lp232334%_
                                                        _%rest232356%_))
                                                     (_%lp232334%_
                                                      _%rest232356%_)))))))
                                   (if (pair? _%$%hd232358232368%_)
                                       (let ((_%$%hd232363232391%_
                                              (##car _%$%hd232358232368%_))
                                             (_%$%tl232364232393%_
                                              (##cdr _%$%hd232358232368%_)))
                                         (if (##eq? _%$%hd232363232391%_ '@)
                                             (if (pair? _%$%tl232364232393%_)
                                                 (let ((_%$%hd232365232396%_
                                                        (##car _%$%tl232364232393%_))
                                                       (_%$%tl232366232398%_
                                                        (##cdr _%$%tl232364232393%_)))
                                                   (let ((_%ctx232401%_
                                                          _%$%hd232365232396%_))
                                                     (if (null? _%$%tl232366232398%_)
                                                         (_%$%K232362232388%_
                                                          _%ctx232401%_)
                                                         (_%$%else232360232376%_))))
                                                 (_%$%else232360232376%_))
                                             (_%$%else232360232376%_)))
                                       (_%$%else232360232376%_))))))
                         (if (pair? _%$%rest232337232345%_)
                             (let ((_%$%hd232342232406%_
                                    (##car _%$%rest232337232345%_))
                                   (_%$%tl232343232408%_
                                    (##cdr _%$%rest232337232345%_)))
                               (let* ((_%hd232411%_ _%$%hd232342232406%_)
                                      (_%rest232413%_ _%$%tl232343232408%_))
                                 (_%$%K232341232403%_
                                  _%rest232413%_
                                  _%hd232411%_)))
                             '#!void))))
                   '#!void))
             (let* ((_%$%self.irritants232414232422%_
                     (##unchecked-structure-ref _%self232307%_ '3 '#f '#f))
                    (_%$%else232416232430%_ (lambda () '#!void))
                    (_%$%K232418232443%_
                     (lambda (_%rest232433%_ _%stx232434%_)
                       (display '"... form:   ")
                       (__pp-syntax _%stx232434%_)
                       (for-each
                        (lambda (_%detail232436%_)
                          (display '"... detail: ")
                          (##write (__AST->datum _%detail232436%_))
                          (let ((_%$e232438%_ (__AST-source _%detail232436%_)))
                            (if _%$e232438%_
                                (let ((_%loc232441%_ _%$e232438%_))
                                  (display '" at ")
                                  (##display-locat
                                   _%loc232441%_
                                   '#t
                                   _%port232297%_))
                                '#!void))
                          (newline))
                        _%rest232433%_))))
               (if (pair? _%$%self.irritants232414232422%_)
                   (let ((_%$%hd232419232446%_
                          (##car _%$%self.irritants232414232422%_))
                         (_%$%tl232420232448%_
                          (##cdr _%$%self.irritants232414232422%_)))
                     (let* ((_%stx232451%_ _%$%hd232419232446%_)
                            (_%rest232453%_ _%$%tl232420232448%_))
                       (_%$%K232418232443%_ _%rest232453%_ _%stx232451%_)))
                   '#!void))
             (if __DEBUG
                 (let ((_%$%cont232454232456%_
                        (##unchecked-structure-ref _%self232307%_ '1 '#f '#f)))
                   (if _%$%cont232454232456%_
                       (let ((_%cont232458%_ _%$%cont232454232456%_))
                         (display '"--- continuation backtrace:")
                         (newline)
                         (display-continuation-backtrace _%cont232458%_))
                       '#f))
                 '#!void))
           current-output-port
           _%port232297%_)))))
  (##fast-call
   bind-method!__%
   SyntaxError::t
   'display-exception
   SyntaxError::display-exception
   '#f)
  (let* ((_%klass232161%_ SyntaxError::t)
         (_%klass232168%_
          (let ((_%val232165%_ _%klass232161%_)) _%val232165%_)))
    (##fast-call __seal-class! _%klass232168%_))
  (define make-syntax-error
    (lambda (_%message232154%_
             _%irritants232155%_
             _%where232156%_
             _%context232157%_
             _%marks232158%_
             _%phi232159%_)
      (let ((__obj232647
             (##structure SyntaxError::t '#f '#f '#f '#f '#f '#f '#f)))
        (##unchecked-structure-set! __obj232647 _%message232154%_ '2 '#f '#f)
        (##unchecked-structure-set! __obj232647 _%irritants232155%_ '3 '#f '#f)
        (##unchecked-structure-set! __obj232647 _%where232156%_ '4 '#f '#f)
        (##unchecked-structure-set! __obj232647 _%context232157%_ '5 '#f '#f)
        (##unchecked-structure-set! __obj232647 _%marks232158%_ '7 '#f '#f)
        (##unchecked-structure-set! __obj232647 _%phi232159%_ '6 '#f '#f)
        __obj232647)))
  (define syntax-error? SyntaxError?))
