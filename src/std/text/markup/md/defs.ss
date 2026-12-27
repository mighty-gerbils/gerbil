;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; The signature blocks of Markdown pages that document Scheme, as the Gerbil docs write
;;; them: a block whose fence says scheme and def (```scheme def) has the signatures of
;;; its section, and the names that it documents are the heads of its forms. This reads
;;; the lines of the page, as the parser keeps only the language of a fence.
(import (only-in :std/text/rx compile-rx rx-match?)
        (only-in :std/string/misc string-trim))
(export md-line-kinds
        md-fence
        md-scheme-info?
        md-def-info?
        md-heading-topic
        md-signature-names
        md-signature-blocks
        scheme-definition-line)

;;; The fence of a line, as (character count info), or #f.
(def (md-fence (line : :string)) => (Maybe List)
  (let* ((text (string-trim line))
         (n (string-length text)))
    (and (fx>= n 3)
         (let (c (string-ref text 0))
           (and (memv c '(#\` #\~))
                (let loop ((i 0 : :fixnum)) => (Maybe List)
                  (if (and (fx< i n) (char=? (string-ref text i) c))
                    (loop (fx+ i 1))
                    (and (fx>= i 3) [c i (string-trim (substring text i n))]))))))))

;;; The level of the heading of a line, or #f.
(def (heading-level (line : :string)) => (Maybe :fixnum)
  (let ((n (string-length line)))
    (let loop ((i 0 : :fixnum)) => (Maybe :fixnum)
      (cond
       ((and (fx< i n) (char=? (string-ref line i) #\#)) (loop (fx+ i 1)))
       ((and (fx>= i 1) (fx<= i 6) (fx< i n) (char=? (string-ref line i) #\space)) i)
       (else #f)))))

;;; Each line with its kind: (heading . level), (open . info), close, or text.
(def (md-line-kinds (lines : List)) => List
  (let loop ((lines lines) (open #f) (result []))
    (if (null? lines)
      (reverse result)
      (let* ((line (car lines)) (f (md-fence line)))
        (cond
         (open
          (if (and f (char=? (car f) (car open)) (fx>= (cadr f) (cadr open)) (string-empty? (caddr f)))
            (loop (cdr lines) #f (cons 'close result))
            (loop (cdr lines) open (cons 'text result))))
         (f (loop (cdr lines) f (cons (cons 'open (caddr f)) result)))
         ((heading-level line) => (lambda (level) (loop (cdr lines) #f (cons (cons 'heading level) result))))
         (else (loop (cdr lines) #f (cons 'text result))))))))

(def (info-words (info : :string)) => List
  (filter (lambda (w) (not (string-empty? w))) (string-split info #\space)))

;;; The info of a fence is that of a block of Scheme: its first word is scheme.
(def (md-scheme-info? (info : :string)) => :boolean
  (let (w (info-words info)) (and (pair? w) (string=? (car w) "scheme"))))

;;; The info of a fence is that of a signature block: one of its words is def.
(def (md-def-info? (info : :string)) => :boolean
  (and (member "def" (info-words info)) #t))

;;; The forms whose second token is the name that they define.
(def definers '("def" "def*" "definline" "define" "defclass" "defstruct" "defrule" "defrules" "defsyntax" "defsyntax-case"
                "defmethod" "definterface" "interface" "deftemplate" "definstance" "deftype" "deferror-class"
                "defconst" "defalias" "defsyntax-call" "defparameter" "defvalues"
                "def-C" "def-C-lambda" "def-C-struct" "def-C-union"))

;;; The text after the type parameters, such as {K V}, if it starts with them.
(def (skip-parameters (text : :string)) => :string
  (let (end (and (string-prefix? "{" text) (string-index text #\})))
    (if end
      (string-trim (substring text (fx+ end 1) (string-length text)))
      text)))

(def (token (text : :string) (start : :fixnum)) => :string
  (let loop ((i start : :fixnum)) => :string
    (if (and (fx< i (string-length text))
             (not (memv (string-ref text i) '(#\space #\tab #\( #\) #\[ #\]))))
      (loop (fx+ i 1))
      (substring text start i))))

;;; The topic of a heading line of a level: its first word, such as the name it documents.
(def (md-heading-topic (line : :string) (level : :fixnum)) => :string
  (token line (fx+ level 1)))

(def (line-name (line : :string) (topic : :string)) => (Maybe :string)
  (let (n (string-length line))
    (cond
     ((fx= n 0) #f)
     ((char=? (string-ref line 0) #\()
      (let (head (token line 1))
        ;; In a section about the defining macro itself, the next token
        ;; is a pattern variable, not a binding introduced by the library.
        (if (and (member head definers) (not (string=? head topic)))
          (let* ((rest (skip-parameters (string-trim (substring line (fx+ 1 (string-length head)) n))))
                 (rest (if (string-prefix? "(" rest) (substring rest 1 (string-length rest)) rest))
                 (name (token rest 0)))
            (and (not (string-empty? name)) name))
          (and (not (string-empty? head)) (not (member head '("import" "export"))) head))))
     ((and (not (memv (string-ref line 0) '(#\space #\tab #\; #\>)))
           (not (string-index line #\space)))
      line)
     (else #f))))

;;; The names that a signature block documents, under a heading whose topic is topic: of
;;; each line that starts with a form, its head, or the name that a definition form
;;; defines; and lines that are a bare name. A block of examples, whose lines start with
;;; >, has none.
(def (md-signature-names (text : :string) (topic : :string)) => List
  (let (lines (string-split text #\newline))
    (if (string-prefix? ">" (string-trim text))
      []
      (let loop ((lines lines) (names []))
        (if (null? lines)
          (reverse names)
          (let (line (car lines))
            ;; A declaration can put the procedure head on the line after {T ...}.
            (if (and (string-prefix? "(def" line)
                     (string-suffix? "}" line)
                     (pair? (cdr lines))
                     (or (string-prefix? " " (cadr lines))
                         (string-prefix? "\t" (cadr lines))))
              (loop (cons (string-append line " " (string-trim (cadr lines))) (cddr lines)) names)
              (let (name (line-name line topic))
                (loop (cdr lines)
                      (if (and name (not (member name names))) (cons name names) names))))))))))

;;; The signature blocks of the Markdown text of a page, as (text . names): the text of
;;; each block, a line ending with a newline, as a parser gives it, and the names that it
;;; documents. Those of the last block come first.
(def (md-signature-blocks (page : :string)) => List
  (let* ((lines (string-split page #\newline))
         (kinds (md-line-kinds lines)))
    (let loop ((lines lines) (kinds kinds) (topic "") (block #f) (result []))
      (if (null? lines)
        result
        (let ((line (car lines)) (kind (car kinds)))
          (cond
           ((and (pair? kind) (eq? (car kind) 'heading))
            (loop (cdr lines) (cdr kinds) (md-heading-topic line (cdr kind)) #f result))
           ((and (pair? kind) (eq? (car kind) 'open))
            (loop (cdr lines) (cdr kinds) topic
                  (and (md-scheme-info? (cdr kind)) (md-def-info? (cdr kind)) [])
                  result))
           ((eq? kind 'close)
            (loop (cdr lines) (cdr kinds) topic #f
                  (if block
                    (let (text (apply string-append
                                 (map (cut string-append <> "\n") (reverse block))))
                      (cons (cons text (md-signature-names text topic)) result))
                    result)))
           (block (loop (cdr lines) (cdr kinds) topic (cons line block) result))
           (else (loop (cdr lines) (cdr kinds) topic #f result))))))))

;;; text matched literally in an rx pattern: each ASCII punctuation character escaped
(def (rx-quote (text : :string)) => :string
  (call-with-output-string
    (lambda (port)
      (string-for-each
       (lambda (c)
         (when (and (char<? c #\x80) (not (char-alphabetic? c)) (not (char-numeric? c)))
           (write-char #\\ port))
         (write-char c port))
       text))))

;;; The number of the line, from 1, of the form that defines name in the lines of the
;;; source of a module, or #f.
(def (scheme-definition-line (lines : List) (name : :string)) => (Maybe :fixnum)
  (let (rx (compile-rx
            (string-append "^\\s*\\((?:" (string-join (map rx-quote definers) "|")
                           ")\\s+(?:\\{[^}]*\\}\\s*)?[(\\[]?" (rx-quote name)
                           "(?:[\\s)\\]]|$)")))
    (let loop ((lines lines) (n 1 : :fixnum)) => (Maybe :fixnum)
      (cond
       ((null? lines) #f)
       ((rx-match? rx (car lines)) n)
       (else (loop (cdr lines) (fx+ n 1)))))))
