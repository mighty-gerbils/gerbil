(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define make-scheme-readtable__%
    (lambda (_%brackets230457%_ _%braces230458%_)
      (let ((_%rt230460%_ (##make-standard-readtable)))
        (macro-readtable-bracket-handler-set! _%rt230460%_ _%brackets230457%_)
        (macro-readtable-brace-handler-set! _%rt230460%_ _%braces230458%_)
        _%rt230460%_)))
  (define make-scheme-readtable__0
    (lambda ()
      (let* ((_%brackets230466%_ '#f) (_%braces230468%_ '#f))
        (make-scheme-readtable__% _%brackets230466%_ _%braces230468%_))))
  (define make-scheme-readtable__1
    (lambda (_%brackets230470%_)
      (let ((_%braces230472%_ '#f))
        (make-scheme-readtable__% _%brackets230470%_ _%braces230472%_))))
  (define make-scheme-readtable
    (lambda (#!optional
             (_g230488_ '#!missing-argument)
             (_g230489_ '#!missing-argument))
      (cond ((##eq? _g230488_ '#!missing-argument) (make-scheme-readtable__0))
            ((##eq? _g230489_ '#!missing-argument)
             (make-scheme-readtable__1 _g230488_))
            (else (make-scheme-readtable__% _g230488_ _g230489_)))))
  (define __make-readtable
    (lambda ()
      (let ((_%rt230454%_ (make-scheme-readtable__% '@list '@method)))
        (macro-readtable-write-extended-read-macros?-set! _%rt230454%_ '#t)
        (##readtable-char-sharp-handler-set!
         _%rt230454%_
         '#\!
         __read-sharp-bang)
        (##readtable-char-sharp-handler-set!
         _%rt230454%_
         '#\"
         __read-sharp-template)
        (##readtable-char-sharp-handler-set!
         _%rt230454%_
         '#\$
         __read-sharp-template)
        _%rt230454%_)))
  (define __readtable-bracket-keyword-set!
    (lambda (_%rt230450%_ _%kw230451%_)
      (macro-readtable-bracket-handler-set! _%rt230450%_ _%kw230451%_)
      _%rt230450%_))
  (define __read-sharp-bang
    (lambda (_%re230441%_ _%next230442%_ _%start-pos230443%_)
      (if (eq? _%start-pos230443%_ '0)
          (let* ((_%line230445%_
                  (##read-line
                   (macro-readenv-port _%re230441%_)
                   '#\newline
                   '#f
                   (##greatest-fixnum)))
                 (_%script-line230447%_
                  (substring
                   _%line230445%_
                   '1
                   (string-length _%line230445%_))))
            (macro-readenv-script-line-set! _%re230441%_ _%script-line230447%_)
            (##script-marker))
          (##read-sharp-bang
           _%re230441%_
           _%next230442%_
           _%start-pos230443%_))))
  (define __read-sharp-template
    (lambda (_%re230300%_ _%next230301%_ _%start-pos230302%_)
      (letrec* ((_%port230304%_ (macro-readenv-port _%re230300%_))
                (_%rt230307%_ (macro-readenv-readtable _%re230300%_))
                (_%fail230308%_
                 (lambda (_%kind230438%_ . _%args230439%_)
                   (apply ##raise-datum-parsing-exception
                          _%kind230438%_
                          _%re230300%_
                          _%args230439%_)))
                (_%wrap-at230309%_
                 (lambda (_%pos230435%_ _%x230436%_)
                   (macro-readenv-filepos-set! _%re230300%_ _%pos230435%_)
                   (macro-readenv-wrap _%re230300%_ _%x230436%_)))
                (_%read-next230310%_
                 (lambda ()
                   (let ((_%c230433%_ (read-char _%port230304%_)))
                     (if (eof-object? _%c230433%_)
                         (begin
                           (_%fail230308%_ 'incomplete-form-eof-reached)
                           '#!eof)
                         _%c230433%_))))
                (_%code->char230311%_
                 (lambda (_%n230427%_)
                   (if (or (fx> _%n230427%_ '1114111)
                           (and (fx>= _%n230427%_ '55296)
                                (fx<= _%n230427%_ '57343)))
                       (begin (_%fail230308%_ 'character-out-of-range) '#\null)
                       (integer->char _%n230427%_))))
                (_%digit230312%_
                 (lambda (_%c230418%_ _%radix230419%_)
                   (if (char? _%c230418%_)
                       (let ((_%n230425%_
                              (if (and (##char>=? _%c230418%_ '#\0)
                                       (##char<=? _%c230418%_ '#\9))
                                  (let ((_g230477_
                                         (##char->integer _%c230418%_))
                                        (_g230478_ '48))
                                    (let ((_g230479_
                                           (##fx-? _g230477_ _g230478_)))
                                      (if _g230479_
                                          _g230479_
                                          (fx- _g230477_ _g230478_))))
                                  (if (and (##char>=? _%c230418%_ '#\a)
                                           (##char<=? _%c230418%_ '#\f))
                                      (let ((_g230481_
                                             (##char->integer _%c230418%_))
                                            (_g230482_ '87))
                                        (let ((_g230483_
                                               (##fx-? _g230481_ _g230482_)))
                                          (if _g230483_
                                              _g230483_
                                              (fx- _g230481_ _g230482_))))
                                      (if (and (##char>=? _%c230418%_ '#\A)
                                               (##char<=? _%c230418%_ '#\F))
                                          (let ((_g230485_
                                                 (##char->integer _%c230418%_))
                                                (_g230486_ '55))
                                            (let ((_g230487_
                                                   (##fx-? _g230485_
                                                           _g230486_)))
                                              (if _g230487_
                                                  _g230487_
                                                  (fx- _g230485_ _g230486_))))
                                          _%radix230419%_)))))
                         (if (fx< _%n230425%_ _%radix230419%_)
                             _%n230425%_
                             '#f))
                       '#f)))
                (_%read-number230313%_
                 (lambda (_%radix230407%_ _%count230408%_ _%n230409%_)
                   (let _%loop230411%_ ((_%i230413%_ '0)
                                        (_%n230414%_ _%n230409%_))
                     (let ((_%d230416%_
                            (if (fx< _%i230413%_ _%count230408%_)
                                (_%digit230312%_
                                 (peek-char _%port230304%_)
                                 _%radix230407%_)
                                '#f)))
                       (if _%d230416%_
                           (begin
                             (read-char _%port230304%_)
                             (_%loop230411%_
                              (fx+ _%i230413%_ '1)
                              (if (fx> _%n230414%_ '1114111)
                                  _%n230414%_
                                  (fx+ (fx* _%n230414%_ _%radix230407%_)
                                       _%d230416%_))))
                           (values _%i230413%_ _%n230414%_))))))
                (_%read-hex-semicolon230314%_
                 (lambda ()
                   (let ((_g230490_
                          (_%read-number230313%_ '16 (##greatest-fixnum) '0)))
                     (begin
                       #!void
                       (let ((_%count230400%_ (##values-ref _g230490_ 0))
                             (_%n230401%_ (##values-ref _g230490_ 1)))
                         (if (fx= _%count230400%_ '0)
                             (let ()
                               (_%fail230308%_ 'invalid-hex-escape)
                               '#\null)
                             (if (macro-readtable-r7rs-compatible-read?
                                  _%rt230307%_)
                                 (if (eqv? (peek-char _%port230304%_) '#\;)
                                     (let ()
                                       (read-char _%port230304%_)
                                       (_%code->char230311%_ _%n230401%_))
                                     (let ()
                                       (_%fail230308%_ 'invalid-hex-escape)
                                       '#\null))
                                 (_%code->char230311%_ _%n230401%_))))))))
                (_%read-hex230315%_
                 (lambda (_%count230394%_)
                   (let ((_g230491_
                          (_%read-number230313%_ '16 _%count230394%_ '0)))
                     (begin
                       #!void
                       (let ((_%i230396%_ (##values-ref _g230491_ 0))
                             (_%n230397%_ (##values-ref _g230491_ 1)))
                         (if (fx= _%i230396%_ _%count230394%_)
                             (_%code->char230311%_ _%n230397%_)
                             (begin
                               (_%fail230308%_ 'invalid-hex-escape)
                               '#\null)))))))
                (_%read-escape230316%_
                 (lambda ()
                   (let ((_%c230369%_ (_%read-next230310%_)))
                     (if (char? _%c230369%_)
                         (let ((_%$e230372%_ (_%digit230312%_ _%c230369%_ '8)))
                           (if _%$e230372%_
                               (let* ((_%d230375%_ _%$e230372%_)
                                      (_g230492_
                                       (_%read-number230313%_
                                        '8
                                        (if (fx< _%d230375%_ '4) '2 '1)
                                        _%d230375%_)))
                                 (begin
                                   #!void
                                   (let ((_%_230377%_
                                          (##values-ref _g230492_ 0))
                                         (_%n230378%_
                                          (##values-ref _g230492_ 1)))
                                     (_%code->char230311%_ _%n230378%_))))
                               (if (eqv? _%c230369%_ '#\x)
                                   (_%read-hex-semicolon230314%_)
                                   (if (eqv? _%c230369%_ '#\u)
                                       (_%read-hex230315%_ '4)
                                       (if (eqv? _%c230369%_ '#\U)
                                           (_%read-hex230315%_ '8)
                                           (if (eqv? _%c230369%_ '#\$)
                                               '#\$
                                               (if (eqv? _%c230369%_
                                                         '#\newline)
                                                   (let ()
                                                     (let _%skip230385%_ ()
                                                       (let ((_%c230388%_
                                                              (peek-char
                                                               _%port230304%_)))
                                                         (if (and (char? _%c230388%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (char-whitespace? _%c230388%_)
                          (not (eqv? _%c230388%_ '#\newline)))
                     (begin (read-char _%port230304%_) (_%skip230385%_))
                     '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f)
                                                   (let ((_%$e230390%_
                                                          (assq _%c230369%_
                                                                (macro-readtable-escaped-char-table
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%rt230307%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if _%$e230390%_
                                                         (##cdr _%$e230390%_)
                                                         (let ()
                                                           (_%fail230308%_
                                                            'invalid-escaped-character
                                                            _%c230369%_)
                                                           '#\null))))))))))
                         '#\null))))
                (_%read-datum230317%_
                 (lambda ()
                   (let ((_%pos230364%_
                          (##readenv-current-filepos _%re230300%_)))
                     (macro-readenv-filepos-set! _%re230300%_ _%pos230364%_)
                     (let ((_%datum230366%_
                            (##read-datum-or-label _%re230300%_)))
                       (macro-readenv-filepos-set!
                        _%re230300%_
                        (##readenv-current-filepos _%re230300%_))
                       (if (and (eq? (##read-datum-or-label-or-none
                                      _%re230300%_)
                                     (##none-marker))
                                (eqv? (peek-char _%port230304%_) '#\}))
                           '#!void
                           (_%fail230308%_ 'invalid-token))
                       (read-char _%port230304%_)
                       _%datum230366%_))))
                (_%read-parts230318%_
                 (lambda ()
                   (let _%loop230337%_ ((_%pos230339%_
                                         (##readenv-current-filepos
                                          _%re230300%_))
                                        (_%chars230340%_ '())
                                        (_%texts230341%_ '())
                                        (_%data230342%_ '()))
                     (letrec ((_%text230344%_
                               (lambda ()
                                 (_%wrap-at230309%_
                                  _%pos230339%_
                                  (list->string (reverse _%chars230340%_))))))
                       (let ((_%c230346%_ (_%read-next230310%_)))
                         (if (or (eof-object? _%c230346%_)
                                 (eqv? _%c230346%_ '#\"))
                             (values (reverse (cons (_%text230344%_)
                                                    _%texts230341%_))
                                     (reverse _%data230342%_))
                             (if (eqv? _%c230346%_ '#\\)
                                 (let ((_%c230353%_ (_%read-escape230316%_)))
                                   (_%loop230337%_
                                    _%pos230339%_
                                    (if (char? _%c230353%_)
                                        (cons _%c230353%_ _%chars230340%_)
                                        _%chars230340%_)
                                    _%texts230341%_
                                    _%data230342%_))
                                 (if (and (eqv? _%c230346%_ '#\$)
                                          (eqv? (peek-char _%port230304%_)
                                                '#\{))
                                     (let ()
                                       (read-char _%port230304%_)
                                       (let* ((_%texts230356%_
                                               (cons (_%text230344%_)
                                                     _%texts230341%_))
                                              (_%datum230358%_
                                               (_%read-datum230317%_)))
                                         (_%loop230337%_
                                          (##readenv-current-filepos
                                           _%re230300%_)
                                          '()
                                          _%texts230356%_
                                          (cons _%datum230358%_
                                                _%data230342%_))))
                                     (_%loop230337%_
                                      _%pos230339%_
                                      (cons _%c230346%_ _%chars230340%_)
                                      _%texts230341%_
                                      _%data230342%_)))))))))
                (_%old-pos230319%_ (macro-readenv-filepos _%re230300%_)))
        (let* ((_%tagged?230321%_ (eqv? (read-char _%port230304%_) '#\$))
               (_%tag230323%_
                (if _%tagged?230321%_
                    (begin
                      (macro-readenv-filepos-set!
                       _%re230300%_
                       (##readenv-current-filepos _%re230300%_))
                      (##read-datum-or-label _%re230300%_))
                    (_%wrap-at230309%_ _%start-pos230302%_ '#f))))
          (macro-readenv-filepos-set! _%re230300%_ _%start-pos230302%_)
          (if (or (not _%tagged?230321%_)
                  (eqv? (read-char _%port230304%_) '#\"))
              (let ((_g230493_ (_%read-parts230318%_)))
                (begin
                  #!void
                  (let ((_%texts230329%_ (##values-ref _g230493_ 0))
                        (_%data230330%_ (##values-ref _g230493_ 1)))
                    (letrec ((_%wrap230332%_
                              (lambda (_%x230334%_)
                                (_%wrap-at230309%_
                                 _%start-pos230302%_
                                 _%x230334%_))))
                      (_%wrap230332%_
                       (cons (_%wrap230332%_ '@template)
                             (cons _%tag230323%_
                                   (cons (_%wrap230332%_ _%texts230329%_)
                                         _%data230330%_))))))))
              (begin
                (_%fail230308%_ 'invalid-token)
                (macro-readenv-filepos-set! _%re230300%_ _%old-pos230319%_)
                (##read-datum-or-label-or-none-or-dot _%re230300%_)))))))
  (##readtable-setup-for-language-set! void)
  (define __*readtable* (__make-readtable)))
