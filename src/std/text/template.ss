;;; -*- Gerbil -*-
;;; © vyzo
;;; string templates
(export write-template)
(import :std/error
        :std/io
        (only-in :std/string/misc reverse!))

(definstance TemplateVariables (Table :string :string))

;; The writer now comes first. Use #f to return a string as v0.18 apply-template did.
(def (write-template writer
                     (template : :string) . args)
  => :t
  (with-buffered-writer writer
    (def vars (:> TemplateVariables (make-hash-table-string)))

    (let lp ((rest args))
      (match rest
        ([(? keyword? key) val . rest]
         (vars.set! (keyword->string key) val)
         (lp rest))
        ([] (void))))

    (let lp ((rest (string->list template)))
      (match rest
        ([char . rest]
         (cond
          ((eqv? char #\\)
           (match rest
             ([escape . rest]
              (writer.write-char-utf8 escape)
              (lp rest))
             (else
              (BUG 'apply-template "incomplete character escape" template))))
          ((eqv? char #\$)
           (match rest
             ([char . rest]
              (cond
               ((eqv? char #\\)
                (match rest
                  ([escape . rest]
                   (writer.write-char-utf8 #\$)
                   (writer.write-char-utf8 escape)
                   (lp rest))))
               ((eqv? char #\{)
                (let lp-inner ((rest rest) (var []))
                  (match rest
                    ([char . rest]
                     (cond
                      ((eqv? char #\})
                       (let (var (list->string (reverse! var)))
                         (cond
                          ((vars.ref var #f)
                           => (lambda (val)
                                (writer.write-string-utf8 val)))
                          (else
                             (BUG 'apply-template "undefined template variable" template var))))
                       (lp rest))
                      (else
                       (lp-inner rest (cons char var)))))
                    (else
                     (BUG 'apply-template "incomplete variable substitution" template)))))
               (else
                (writer.write-char-utf8 #\$)
                (writer.write-char-utf8 char)
                (lp rest))))
             (else
              (writer.write-char-utf8 #\$)
              (lp rest))))
          (else
           (writer.write-char-utf8 char)
           (lp rest))))
        (else (void))))))
