;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Markdown, as markup documents: CommonMark, and the extensions of a dialect, such as
;;; those of GitHub, VuePress or Pandoc. See md/dialect.ss.
(import (only-in :gerbil/core/runtime char-set:punctuation char-set-contains?)
        :std/io/interface/base
        :std/io/util
        ./md/ast
        ./md/dialect
        ./base/render
        ./base/document
        ./md/block)
(export (import: ./md/ast)
        (import: ./md/dialect)
        string->md
        read-md
        md->html
        md->html-fragment
        md-front-matter-ref)

;;; The id of a heading as GitHub makes them, so that links such as [try](#try) work:
;;; in lower case, without punctuation but - and _, and with each space a -.
(def (github-heading-id (text : :string)) => :string
  (let (port (open-output-string))
    (string-for-each
     (lambda ((c : :char)) => :void
       (cond
        ((char=? c #\space) (write-char #\- port))
        ((memv c '(#\- #\_)) (write-char c port))
        ((or (char-set-contains? char-set:punctuation c)
             (and (char<? c #\x80) (not (char-alphabetic? c)) (not (char-numeric? c))))
         (void))
        (else (write-char (char-downcase c) port))))
     (string-trim-spaces text))
    (get-output-string port)))

;;; The id of a heading as Pandoc makes them: in lower case, without punctuation but
;;; - _ and ., with each space a -, and from the first letter on; "section" if that is
;;; nothing.
(def (pandoc-heading-id (text : :string)) => :string
  (let ((port (open-output-string)) (letter? #f))
    (string-for-each
     (lambda ((c : :char)) => :void
       (when (char-alphabetic? c) (set! letter? #t))
       (when letter?
         (cond
          ((char-whitespace? c) (write-char #\- port))
          ((or (char-alphabetic? c) (char-numeric? c) (memv c '(#\- #\_ #\.)))
           (write-char (char-downcase c) port))
          (else (void)))))
     (string-trim-spaces text))
    (let (id (get-output-string port))
      (if (string=? id "") "section" id))))

(def (string-trim-spaces (text : :string)) => :string
  (let* ((n (string-length text))
         (start (let loop ((i 0)) (if (and (fx< i n) (char-whitespace? (string-ref text i))) (loop (fx+ i 1)) i)))
         (end (let loop ((i n)) (if (and (fx> i start) (char-whitespace? (string-ref text (fx- i 1)))) (loop (fx- i 1)) i))))
    (substring text start end)))

;;; The document of a Markdown string, in a dialect.
(def (string->md (input : :string)
                 dialect: (dialect : md-dialect := gerbil-docs)) => md-document
  (let* (((values blocks yaml) (md-blocks input dialect))
         (document (make-md-document [] [] #f blocks [] [] [] yaml)))
    (check-document-nesting! (markup-container-children document) 0)
    (collect-definitions! document)
    (case (md-dialect-heading-ids dialect)
      ((github) (finalize-headings! document make-md-reference github-heading-id))
      ((pandoc) (finalize-headings! document make-md-reference pandoc-heading-id))
      (else (void)))
    (when (md-dialect-sections? dialect)
      (sectionize! document make-md-section))
    document))

;;; Reads all of input with :std/io.
(def (read-md (input : :t)
              dialect: (dialect : md-dialect := gerbil-docs)) => md-document
  (with-buffered-reader (reader input)
    (string->md (utf8->string (read-all-from-reader (Reader reader))) dialect: dialect)))

(def (md->html (document : md-document)) => :string
  (markup->html document))

(def (md->html-fragment (document : md-document)) => List
  (markup->html-fragment document))

;;; The value of key in the front matter of a document, from the first of its lines that
;;; starts with key and a colon: the rest of the line, without the spaces around it and
;;; the quotes around that; or #f. It reads only such lines, not the rest of YAML.
(def (md-front-matter-ref (document : md-document) (key : :string)) => (Maybe :string)
  (let ((yaml document.front-matter) (prefix (string-append key ":")))
    (and yaml
         (let loop ((lines (string-split yaml #\newline))) => (Maybe :string)
           (cond
            ((null? lines) #f)
            ((string-prefix? prefix (car lines))
             (let* ((line (:- (car lines) :string))
                    (value (string-trim-spaces (substring line (string-length prefix) (string-length line))))
                    (n (string-length value)))
               (if (and (fx>= n 2)
                        (memv (string-ref value 0) '(#\" #\'))
                        (char=? (string-ref value 0) (string-ref value (fx- n 1))))
                 (substring value 1 (fx- n 1))
                 value)))
            (else (loop (cdr lines))))))))
