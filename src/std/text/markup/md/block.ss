;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Markdown blocks, as md nodes. The lines of a container are gathered first, without
;;; their prefix, and then parsed again as the blocks inside it. The inlines of
;;; paragraphs, headings and cells are parsed at the end, when all the link reference
;;; definitions are known.
(import (only-in :std/string/misc string-trim string-subst)
        (only-in ../base/text normalize-reference-label)
        ./ast
        ./dialect
        ./inline)
(export md-blocks)

;;; The link reference definitions, from md-label to md-link-target, and the containers
;;; that still need their inlines, with the text of those.
(defstruct block-context
  ((references : :t)
   (pending    : List))
  final: #t)

;;; The lines, each with a line end. However many they are: a procedure takes only so
;;; many arguments.
(def (lines->string (lines : List)) => :string
  (let (port (open-output-string))
    (for-each (lambda (line) (write-string line port) (newline port)) lines)
    (get-output-string port)))

;;; The dialect being parsed; md-blocks sets it.
(def current-dialect (make-parameter commonmark))

(def (dialect-has? (extension : :procedure)) => :boolean
  (and (extension (current-dialect)) #t))

;;; Lines

(def (whitespace? (c : :char)) => :boolean
  (if (char-whitespace? c) #t #f))

(def (expand-tabs (line : :string)) => :string
  (if (not (string-index-of line #\tab)) line
      (let loop ((i 0) (column 0) (chars []))
        (if (fx= i (string-length line))
          (list->string (reverse chars))
          (let (c (string-ref line i))
            (if (char=? c #\tab)
              (let (n (fx- 4 (fxmodulo column 4)))
                (loop (fx+ i 1) (fx+ column n) (append (make-list n #\space) chars)))
              (loop (fx+ i 1) (fx+ column 1) (cons c chars))))))))

(def (string-index-of (str : :string)
                      (c   : :char)) => :t
  (let loop ((i 0))
    (cond ((fx= i (string-length str)) #f)
          ((char=? (string-ref str i) c) i)
          (else (loop (fx+ i 1))))))

(def (blank? (line : :string)) => :boolean
  (let loop ((i 0)) => :boolean
    (or (fx= i (string-length line))
        (and (whitespace? (string-ref line i)) (loop (fx+ i 1))))))

(def (indent (line : :string)) => :fixnum
  (let loop ((i 0 : :fixnum)) => :fixnum
    (if (and (fx< i (string-length line)) (char=? (string-ref line i) #\space))
      (loop (fx+ i 1)) i)))

;;; The line without n spaces at the start, or as many as there are.
(def (unindent (line : :string)
               (n    : :fixnum)) => :string
  (substring line (fxmin n (indent line)) (string-length line)))

(def (trim-left (line : :string)) => :string
  (substring line (indent line) (string-length line)))

(def (run-length (str   : :string)
                 (start : :fixnum)
                 (c     : :char)) => :fixnum
  (let loop ((i start : :fixnum)) => :fixnum
    (if (and (fx< i (string-length str)) (char=? (string-ref str i) c))
      (loop (fx+ i 1)) (fx- i start))))

(def (rest-of (str   : :string)
              (start : :fixnum)) => :string
  (substring str (fxmin start (string-length str)) (string-length str)))

;;; The content of a line that starts a block, or #f if it's indented as code.
(def (block-content (line : :string)) => :t
  (and (fx< (indent line) 4) (trim-left line)))

;;; Recognizers. Each takes the content of a line without its indentation.

;;; A fence: the character, its length and the info string.
(def (fence (content : :string)) => :t
  (and (fx> (string-length content) 2)
       (memv (string-ref content 0) '(#\` #\~))
       (let* ((c (string-ref content 0))
              (n (run-length content 0 c))
              (info (string-trim (rest-of content n))))
         (and (fx>= n 3)
              (not (and (char=? c #\`) (string-index-of info #\`)))
              [c n info]))))

(def (closing-fence? (content : :string)
                     (c       : :char)
                     (n       : :fixnum)) => :boolean
  (let (m (run-length content 0 c))
    (and (fx>= m n) (blank? (rest-of content m)))))

;;; The level and text of an ATX heading.
(def (atx-heading (content : :string)) => :t
  (let (n (run-length content 0 #\#))
    (and (fx<= 1 n 6)
         (or (fx= n (string-length content))
             (memv (string-ref content n) '(#\space #\tab)))
         [n (atx-text (string-trim (rest-of content n)))])))

;;; Without the closing #s, if there are spaces before them.
(def (atx-text (text : :string)) => :string
  (let loop ((end (string-length text)))
    (cond
     ((fx= end 0) "")
     ((char=? (string-ref text (fx- end 1)) #\#) (loop (fx- end 1)))
     ((fx= end (string-length text)) text)
     ((char=? (string-ref text (fx- end 1)) #\space) (string-trim (substring text 0 end)))
     (else text))))

(def (thematic-break? (content : :string)) => :boolean
  (and (fx> (string-length content) 0)
       (memv (string-ref content 0) '(#\* #\- #\_))
       (let ((c (string-ref content 0)))
         (let loop ((i 0) (n 0)) => :boolean
           (if (fx= i (string-length content))
             (fx>= n 3)
             (let (d (string-ref content i))
               (cond ((char=? d c) (loop (fx+ i 1) (fx+ n 1)))
                     ((memv d '(#\space #\tab)) (loop (fx+ i 1) n))
                     (else #f))))))))

;;; The level of a setext underline.
(def (setext-level (content : :string)) => :t
  (and (fx> (string-length content) 0)
       (memv (string-ref content 0) '(#\= #\-))
       (let* ((c (string-ref content 0))
              (n (run-length content 0 c)))
         (and (blank? (rest-of content n))
              (if (char=? c #\=) 1 2)))))

(def (quote-line? (content : :string)) => :boolean
  (and (fx> (string-length content) 0) (char=? (string-ref content 0) #\>)))

;;; The line without its > and the space after it.
(def (unquote-line (line : :string)) => :string
  (let* ((content (trim-left line))
         (rest (rest-of content 1)))
    (if (and (fx> (string-length rest) 0) (char=? (string-ref rest 0) #\space))
      (rest-of rest 1) rest)))

;;; A container of VuePress, ::: name title
(def (container-open (content : :string)) => :t
  (let (n (run-length content 0 #\:))
    (and (fx>= n 3)
         (let (rest (string-trim (rest-of content n)))
           (and (not (string=? rest ""))
                (let (space (string-index-of rest #\space))
                  (if space
                    [(substring rest 0 space) (string-trim (rest-of rest space))]
                    [rest ""])))))))

(def (container-close? (content : :string)) => :boolean
  (let (n (run-length content 0 #\:))
    (and (fx>= n 3) (blank? (rest-of content n)))))

;;; A list marker: [ordered? char start width], where width is to the content.
(def (list-marker (content : :string)) => :t
  (let* ((digits (let loop ((i 0)) (if (and (fx< i (string-length content)) (fx< i 9)
                                            (char-numeric? (string-ref content i)))
                                     (loop (fx+ i 1)) i)))
         (ordered? (fx> digits 0))
         (end (if ordered? (fx+ digits 1) 1)))
    (and (fx<= end (string-length content))
         (let (c (string-ref content (fx- end 1)))
           (and (if ordered? (memv c '(#\. #\))) (memv c '(#\- #\* #\+)))
                (or (fx= end (string-length content))
                    (char=? (string-ref content end) #\space))
                (let* ((spaces (indent (rest-of content end)))
                       (spaces (if (or (fx> spaces 4) (blank? (rest-of content end))) 1 spaces)))
                  [ordered? c
                   (if ordered? (string->number (substring content 0 digits)) 1)
                   (fx+ end spaces)]))))))

(def html-block-tags
  '("address" "article" "aside" "base" "basefont" "blockquote" "body" "caption" "center"
    "col" "colgroup" "dd" "details" "dialog" "dir" "div" "dl" "dt" "fieldset" "figcaption"
    "figure" "footer" "form" "frame" "frameset" "h1" "h2" "h3" "h4" "h5" "h6" "head"
    "header" "hr" "html" "iframe" "legend" "li" "link" "main" "menu" "menuitem" "nav"
    "noframes" "ol" "optgroup" "option" "p" "param" "search" "section" "summary" "table"
    "tbody" "td" "tfoot" "th" "thead" "title" "tr" "track" "ul"))

(def html-raw-tags '("pre" "script" "style" "textarea"))

(def (tag-name (content : :string)) => :t
  (and (fx> (string-length content) 1)
       (char=? (string-ref content 0) #\<)
       (let* ((start (if (char=? (string-ref content 1) #\/) 2 1))
              (end (let loop ((i start))
                     (if (and (fx< i (string-length content))
                              (let (c (string-ref content i))
                                (or (char-alphabetic? c) (char-numeric? c) (char=? c #\-))))
                       (loop (fx+ i 1)) i))))
         (and (fx> end start)
              (char-alphabetic? (string-ref content start))
              (or (fx= end (string-length content))
                  (memv (string-ref content end) '(#\space #\> #\/)))
              (string-downcase (substring content start end))))))

;;; The end of the complete open or closing tag at the start of content, or #f: <name>,
;;; with attributes, each name, name=value, name='value' or name="value", and an optional
;;; / before the >, or </name>.
(def (complete-tag-end (content : :string)) => :t
  (let* ((n (string-length content))
         (closing? (and (fx> n 1) (char=? (string-ref content 1) #\/)))
         (start (if closing? 2 1)))
    (def (at i) (and (fx< i n) (string-ref content i)))
    (def (skip ok? i) (let loop ((i i)) (let (c (at i)) (if (and c (ok? c)) (loop (fx+ i 1)) i))))
    (def (name-char? c) (or (char-alphabetic? c) (char-numeric? c) (char=? c #\-)))
    (def (attribute-start? c) (or (char-alphabetic? c) (memv c '(#\_ #\:))))
    (def (attribute-char? c) (or (name-char? c) (memv c '(#\_ #\. #\:))))
    (def (unquoted-char? c) (not (or (char-whitespace? c) (memv c '(#\" #\' #\= #\< #\> #\`)))))
    (def (value-end i)
      (let (c (at i))
        (cond
         ((not c) #f)
         ((memv c '(#\" #\'))
          (let (close (let loop ((j (fx+ i 1)))
                        (let (d (at j)) (cond ((not d) #f) ((char=? d c) j) (else (loop (fx+ j 1)))))))
            (and close (fx+ close 1))))
         (else (let (end (skip unquoted-char? i)) (and (fx> end i) end))))))
    (and (eqv? (at 0) #\<)
         (let (c (at start)) (and c (char-alphabetic? c)))
         (let (i (skip name-char? start))
           (if closing?
             (let (j (skip char-whitespace? i)) (and (eqv? (at j) #\>) (fx+ j 1)))
             (let loop ((i i))
               (let* ((j (skip char-whitespace? i)) (c (at j)))
                 (cond
                  ((eqv? c #\>) (fx+ j 1))
                  ((and (eqv? c #\/) (eqv? (at (fx+ j 1)) #\>)) (fx+ j 2))
                  ;; an attribute follows whitespace
                  ((and c (fx> j i) (attribute-start? c))
                   (let* ((k (skip attribute-char? j)) (m (skip char-whitespace? k)))
                     (if (eqv? (at m) #\=)
                       (let (v (value-end (skip char-whitespace? (fx+ m 1)))) (and v (loop v)))
                       (loop k))))
                  (else #f)))))))))

;;; How an HTML block ends: 'comment, a closing tag, or 'blank. With paragraph? true,
;;; only those that may interrupt a paragraph.
(def (html-block (content    : :string)
                 (paragraph? : :boolean)) => :t
  (cond
   ((string-prefix? "<!--" content) 'comment)
   ((tag-name content)
    => (lambda (name)
         (cond
          ((and (member name html-raw-tags) (not (char=? (string-ref content 1) #\/)))
           (string-append "</" name ">"))
          ((member name html-block-tags) 'blank)
          ;; CommonMark's condition 7: a complete tag, other than a raw one, alone on its line
          ((and (not paragraph?)
                (not (member name html-raw-tags))
                (let (end (complete-tag-end content))
                  (and end (string=? (string-trim (substring content end (string-length content))) ""))))
           'blank)
          (else #f))))
   (else #f)))

(def (contains? (str : :string)
                (sub : :string)) => :boolean
  (let ((n (string-length str)) (m (string-length sub)))
    (let loop ((i 0)) => :boolean
      (and (fx<= (fx+ i m) n)
           (or (string=? (substring str i (fx+ i m)) sub)
               (loop (fx+ i 1)))))))

;;; Whether a line starts a block that ends a paragraph.
(def (interrupts-paragraph? (line : :string)) => :boolean
  (let (content (block-content line))
    (and content
         (or (blank? line)
             (fence content)
             (atx-heading content)
             (thematic-break? content)
             (quote-line? content)
             (and (dialect-has? md-dialect-containers?)
                  (or (container-open content) (container-close? content)))
             (and (dialect-has? md-dialect-raw-html?) (html-block content #t))
             ;; as in cmark-gfm, so that definitions one under another are separate
             (and (dialect-has? md-dialect-footnotes?) (footnote-definition content))
             (let (marker (list-marker content))
               (and marker
                    (not (blank? (rest-of content (cadddr marker))))
                    (or (not (car marker)) (eqv? (caddr marker) 1))))
             #f)
         #t)))

;;; Tables

;;; The text of a cell: a \| in it is a |, in code too, as GitHub Flavored Markdown says.
;;; Any other \ is left to the inlines.
(def (cell-text (content : :string) (start : :fixnum) (end : :fixnum)) => :string
  (let (cell (string-trim (substring content start end)))
    (if (string-contains cell "\\|")
      (string-subst cell "\\|" "|")
      cell)))

;;; The splitter already skips escapes in pairs. Recognize a trailing
;;; delimiter here too, so an even run of backslashes leaves it visible.
(def (table-cells (line : :string)) => List
  (let* ((content (string-trim line))
         (start (if (string-prefix? "|" content) 1 0))
         (end (string-length content)))
    (let loop ((i start) (cell-start start) (code? #f) (cells []))
      (cond
       ((fx>= i end)
        (reverse (cons (cell-text content cell-start end) cells)))
       ((char=? (string-ref content i) #\\) (loop (fx+ i 2) cell-start code? cells))
       ((char=? (string-ref content i) #\`) (loop (fx+ i 1) cell-start (not code?) cells))
       ((and (char=? (string-ref content i) #\|) (not code?))
        (let (cells (cons (cell-text content cell-start i) cells))
          (if (fx= (fx1+ i) end)
            (reverse cells)
            (loop (fx1+ i) (fx1+ i) #f cells))))
       (else (loop (fx+ i 1) cell-start code? cells))))))

;;; The alignments of a delimiter row, or #f if it isn't one.
(def (table-alignments (line : :string)) => :t
  (and (string-index-of line #\|)
       (let (cells (table-cells line))
         (and (pair? cells)
              (andmap delimiter-cell? cells)
              (map (lambda (cell)
                     (let ((left? (char=? (string-ref cell 0) #\:))
                           (right? (char=? (string-ref cell (fx- (string-length cell) 1)) #\:)))
                       (cond ((and left? right?) 'center) (left? 'left) (right? 'right)
                             (else 'default))))
                   cells)))))

(def (delimiter-cell? (cell : :string)) => :boolean
  (let (n (string-length cell))
    (and (fx> n 0)
         (let loop ((i 0) (dashes 0)) => :boolean
           (if (fx= i n) (fx> dashes 0)
               (let (c (string-ref cell i))
                 (cond ((char=? c #\-) (loop (fx+ i 1) (fx+ dashes 1)))
                       ((and (char=? c #\:) (or (fx= i 0) (fx= i (fx- n 1)))) (loop (fx+ i 1) dashes))
                       (else #f))))))))

;;; Nodes

(def (attribute (name  : :string)
                (value : :string)) => markup-attribute
  (make-markup-attribute name value))

;;; A container whose inlines are text, parsed at the end.
(def (inline-container! (ctx  : block-context)
                        (node : markup-container)
                        (text : :string)) => markup-container
  (block-context-pending-set! ctx (cons (cons node text) (block-context-pending ctx)))
  node)

(def (paragraph (ctx  : block-context)
                (text : :string)) => markup-node
  (inline-container! ctx (make-md-paragraph [] [] #f []) text))

(def (heading (ctx   : block-context)
              (level : :fixnum)
              (text  : :string)) => markup-node
  (let ((values attributes text) (if (dialect-has? md-dialect-heading-attributes?)
                                   (heading-attributes text)
                                   (values [] text)))
    (inline-container! ctx (make-md-heading attributes [] #f [] level) text)))

;;; The attributes {#id .class key=value} at the end of the text of a heading, and the
;;; text without them. If there are none, or they aren't all attributes, the text is
;;; as it is.
(def (heading-attributes (text : :string))
  (let ((n (string-length text))
        (open (let loop ((i (fx- (string-length text) 1)))
                (cond ((fx< i 0) #f)
                      ((char=? (string-ref text i) #\{) i)
                      (else (loop (fx- i 1)))))))
    (if (and open (fx> n 0) (char=? (string-ref text (fx- n 1)) #\})
             (or (fx= open 0) (whitespace? (string-ref text (fx- open 1)))))
      (let* ((words (filter (lambda (w) (not (string=? w "")))
                            (string-split (substring text (fx+ open 1) (fx- n 1)) #\space)))
             (attributes (map word-attribute words)))
        (if (andmap identity attributes)
          (values (merge-classes attributes) (string-trim (substring text 0 open)))
          (values [] text)))
      (values [] text))))

(def (word-attribute (word : :string)) => :t
  (cond
   ((and (fx> (string-length word) 1) (char=? (string-ref word 0) #\#))
    (attribute "id" (rest-of word 1)))
   ((and (fx> (string-length word) 1) (char=? (string-ref word 0) #\.))
    (attribute "class" (rest-of word 1)))
   ((string-index-of word #\=)
    => (lambda (i)
         (let (value (rest-of word (fx+ i 1)))
           (attribute (substring word 0 i)
                      (if (and (fx>= (string-length value) 2) (char=? (string-ref value 0) #\"))
                        (substring value 1 (fx- (string-length value) 1))
                        value)))))
   (else #f)))

;;; The classes as one attribute, where the first was.
(def (merge-classes (attributes : List)) => List
  (let (classes (filter (lambda (a) (string=? (markup-attribute-name a) "class")) attributes))
    (if (fx< (length classes) 2) attributes
        (let (class (attribute "class" (string-join (map markup-attribute-value classes) " ")))
          (let loop ((rest attributes) (result []) (done? #f))
            (cond
             ((null? rest) (reverse result))
             ((string=? (markup-attribute-name (car rest)) "class")
              (loop (cdr rest) (if done? result (cons class result)) #t))
             (else (loop (cdr rest) (cons (car rest) result) done?))))))))

(def (string-join (strings : List) (separator : :string)) => :string
  (if (null? strings) ""
      (: (foldl (lambda (s acc) (string-append acc separator s)) (car strings) (cdr strings))
         :string)))

(def (code-block (lines    : List)
                 (language :? :string)) => markup-node
  (make-md-code-block [] [] #f
                        (lines->string lines)
                        language))

(def (join-lines (lines : List)) => :string
  (if (null? lines) ""
      (: (foldl (lambda (line text) (string-append text "\n" line)) (car lines) (cdr lines))
         :string)))

;;; The parser. Each takes the lines from where a block starts, and returns its node and
;;; the lines after it.

(def (drop-trailing-blanks (lines : List)) => List
  (reverse (let loop ((rest (reverse lines)))
             (if (and (pair? rest) (blank? (car rest))) (loop (cdr rest)) rest))))

(def (indented-code (lines : List))
  (let loop ((rest lines) (code []))
    (if (and (pair? rest) (or (blank? (car rest)) (fx>= (indent (car rest)) 4)))
      (loop (cdr rest) (cons (unindent (car rest) 4) code))
      (values (code-block (drop-trailing-blanks (reverse code)) #f) rest))))

(def (fenced-code (lines : List)
                  (info  : List))
  (let* ((width (indent (car lines)))
         (c (car info)) (n (cadr info))
         (language (let (words (string-trim (caddr info)))
                     (and (not (string=? words ""))
                          (let (space (string-index-of words #\space))
                            (if space (substring words 0 space) words))))))
    (let loop ((rest (cdr lines)) (code []))
      (cond
       ((null? rest) (values (code-block (reverse code) language) rest))
       ((let (content (block-content (car rest)))
          (and content (closing-fence? content c n)))
        (values (code-block (reverse code) language) (cdr rest)))
       (else (loop (cdr rest) (cons (unindent (car rest) width) code)))))))

(def (html-lines (lines : List)
                 (end   : :t))
  (let loop ((rest lines) (html []))
    (cond
     ((null? rest) (values (join-lines (reverse html)) rest))
     ((and (eq? end 'blank) (blank? (car rest))) (values (join-lines (reverse html)) rest))
     ((and (string? end) (contains? (string-downcase (car rest)) end))
      (values (join-lines (reverse (cons (car rest) html))) (cdr rest)))
     ((and (eq? end 'comment) (contains? (car rest) "-->"))
      (values (join-lines (reverse (cons (car rest) html))) (cdr rest)))
     (else (loop (cdr rest) (cons (car rest) html))))))

(def (block-quote (ctx   : block-context)
                  (lines : List))
  (let loop ((rest lines) (inner []) (paragraph? #f))
    (let (content (and (pair? rest) (block-content (car rest))))
      (cond
       ((and content (quote-line? content))
        (let (line (unquote-line (car rest)))
          (loop (cdr rest) (cons line inner)
                (and (not (blank? line)) (not (interrupts-paragraph? line))
                     (fx< (indent line) 4)))))
       ((and paragraph? (pair? rest) (not (interrupts-paragraph? (car rest))))
        (loop (cdr rest) (cons (car rest) inner) #t))
       (else
        (values (make-md-block-quote [] [] #f (parse-blocks ctx (reverse inner))) rest))))))

(def (container (ctx   : block-context)
                (lines : List)
                (open  : List))
  (let loop ((rest (cdr lines)) (inner []) (depth 0))
    (let (content (and (pair? rest) (block-content (car rest))))
      (cond
       ((null? rest) (values (container-node ctx open (reverse inner)) rest))
       ((and content (container-close? content))
        (if (fx= depth 0)
          (values (container-node ctx open (reverse inner)) (cdr rest))
          (loop (cdr rest) (cons (car rest) inner) (fx- depth 1))))
       ((and content (container-open content))
        (loop (cdr rest) (cons (car rest) inner) (fx+ depth 1)))
       (else (loop (cdr rest) (cons (car rest) inner) depth))))))

;;; A div with the name as its class, and the title in a paragraph of its own.
(def (container-node (ctx   : block-context)
                     (open  : List)
                     (lines : List)) => markup-node
  (let ((title (cadr open))
        (children (parse-blocks ctx lines)))
    (make-md-div [(attribute "class" (string-append "custom-block " (car open)))] [] #f
                   (if (string=? title "") children
                       (cons (inline-container!
                              ctx
                              (make-md-paragraph [(attribute "class" "custom-block-title")] [] #f [])
                              title)
                             children)))))

(def (table (ctx    : block-context)
             (lines  : List)
             (aligns : List))
  (def (row cells head?)
    (make-md-row [] [] #f
                   (let loop ((cells cells) (aligns aligns) (result []))
                     (if (null? aligns) (reverse result)
                         (loop (if (pair? cells) (cdr cells) [])
                               (cdr aligns)
                               (cons (inline-container!
                                      ctx (make-md-cell [] [] #f [] head? (car aligns))
                                      (if (pair? cells) (car cells) ""))
                                     result))))
                   head?))
  (let loop ((rest (cddr lines)) (rows [(row (table-cells (car lines)) #t)]))
    (if (and (pair? rest) (not (blank? (car rest)))
             (string-index-of (car rest) #\|)
             (not (let (content (block-content (car rest)))
                    (and content (or (fence content) (quote-line? content)
                                     (atx-heading content))))))
      (loop (cdr rest) (cons (row (table-cells (car rest)) #f) rows))
      (values (make-md-table [] [] #f (reverse rows)) rest))))

;;; A link reference definition on one line: [label]: destination "title"
(def (reference-definition (content : :string)) => :t
  (and (string-prefix? "[" content)
       (let (close (string-index-of content #\]))
         (and close (fx> close 1)
              (fx< (fx+ close 1) (string-length content))
              (char=? (string-ref content (fx+ close 1)) #\:)
              (let* ((label (substring content 1 close))
                     (rest (string-trim (rest-of content (fx+ close 2))))
                     (space (string-index-of rest #\space))
                     (destination (if space (substring rest 0 space) rest))
                     (destination (if (and (string-prefix? "<" destination)
                                           (fx> (string-length destination) 1))
                                    (substring destination 1 (fx- (string-length destination) 1))
                                    destination))
                     (title (and space (title-of (string-trim (rest-of rest space))))))
                (and (not (string=? destination ""))
                     (or (not space) title)
                     [label destination (and (string? title) title)]))))))

;;; The title of a definition: #t if there is none, #f if it isn't one.
(def (title-of (str : :string)) => :t
  (cond
   ((string=? str "") #t)
   ((and (fx>= (string-length str) 2)
         (memv (string-ref str 0) '(#\" #\' #\())
         (char=? (string-ref str (fx- (string-length str) 1))
                 (if (char=? (string-ref str 0) #\() #\) (string-ref str 0))))
    (substring str 1 (fx- (string-length str) 1)))
   (else #f)))

(def (paragraph-or-heading (ctx   : block-context)
                           (lines : List))
  (let loop ((rest (cdr lines)) (text [(trim-left (car lines))]))
    (cond
     ((null? rest) (values (paragraph ctx (paragraph-text text)) rest))
     ((let (content (block-content (car rest)))
        (and content (setext-level content)))
      => (lambda (level)
           (values (heading ctx level (paragraph-text text)) (cdr rest))))
     ((interrupts-paragraph? (car rest))
      (values (paragraph ctx (paragraph-text text)) rest))
     (else (loop (cdr rest) (cons (trim-left (car rest)) text))))))

(def (paragraph-text (reversed : List)) => :string
  (let* ((text (join-lines (reverse reversed)))
         (end (let loop ((end (string-length text)))
                (if (and (fx> end 0) (whitespace? (string-ref text (fx- end 1))))
                  (loop (fx- end 1)) end))))
    (substring text 0 end)))

;;; Lists

;;; The lines of one item, without their indentation, and the lines after it. A line
;;; that isn't indented enough continues a paragraph, lazily.
(def (list-item-lines (lines : List)
                      (width : :fixnum))
  => (Values List List)
  (let* ((first (car lines))
         (start (fx+ (indent first) width)))
    (item-body (rest-of first start) (cdr lines) start)))

;;; Footnotes already have the first line without a marker.
(def (item-body (first : :string)
                (lines : List)
                (start : :fixnum))
  => (Values List List)
  (let loop ((rest lines) (inner [first]) (paragraph? (not (blank? first))))
    (cond
     ((null? rest) (values (reverse inner) rest))
     ((blank? (car rest)) (loop (cdr rest) (cons "" inner) #f))
     ((fx>= (indent (car rest)) start)
      (let (line (unindent (car rest) start))
        (loop (cdr rest) (cons line inner)
              (and (not (interrupts-paragraph? line)) (fx< (indent line) 4)))))
     ;; a line that isn't indented enough continues a paragraph, unless it starts
     ;; another item: any list marker does, not only those that may interrupt a paragraph
     ((and paragraph? (not (interrupts-paragraph? (car rest)))
           (not (thematic-break? (trim-left (car rest))))
           (not (and (fx< (indent (car rest)) 4) (list-marker (trim-left (car rest))))))
      (loop (cdr rest) (cons (car rest) inner) #t))
     (else
      ;; the blank lines at the end are between the items, not in this one
      (let blanks ((inner inner) (rest rest))
        (if (and (pair? inner) (string=? (car inner) ""))
          (blanks (cdr inner) (cons "" rest))
          (values (reverse inner) rest)))))))

;;; Footnotes

;;; The label and the first text of a footnote definition: [^label]: text
(def (footnote-definition (content : :string)) => :t
  (and (string-prefix? "[^" content)
       (let (close (string-index-of content #\]))
         (and close (fx> close 2)
              (fx< (fx+ close 1) (string-length content))
              (char=? (string-ref content (fx+ close 1)) #\:)
              (let (label (substring content 2 close))
                (and (not (string-index-of label #\space))
                     [label (trim-left (rest-of content (fx+ close 2)))]))))))

;;; A footnote, whose other lines are indented by 4, or continue its paragraph.
(def (footnote (ctx        : block-context)
               (lines      : List)
               (definition : List))
  (let ((values inner after)
        (item-body (cadr definition) (cdr lines) 4))
    (values (make-md-footnote [] [] #f (parse-blocks ctx inner)
                              (normalize-reference-label (car definition)))
            after)))

;;; Definition lists

;;; The width of the marker of a definition, : or ~, with the space after it, or #f.
(def (definition-marker (line : :string)) => :t
  (let (content (block-content line))
    (and content
         (fx>= (string-length content) 2)
         (memv (string-ref content 0) '(#\: #\~))
         (whitespace? (string-ref content 1))
         (fx+ (indent line) 2))))

;;; Whether a line is a term: there is a definition after it, after a blank line or not.
(def (term? (lines : List)) => :boolean
  (and (pair? lines) (pair? (cdr lines))
       (not (blank? (car lines)))
       (or (and (definition-marker (cadr lines)) #t)
           (and (blank? (cadr lines)) (pair? (cddr lines))
                (definition-marker (caddr lines)) #t))))

(def (skip-blanks (lines : List)) => (Values List :boolean)
  (let loop ((rest lines))
    (if (and (pair? rest) (blank? (car rest)))
      (loop (cdr rest))
      (values rest (not (eq? rest lines))))))

(def (definition-list (ctx   : block-context)
                      (lines : List))
  (let items ((rest lines) (result []))
    (if (term? rest)
      (let ((term (inline-container! ctx (make-md-term [] [] #f []) (trim-left (car rest)))))
        (let more ((pending (cdr rest)) (definitions []))
          (let* (((values next _) (skip-blanks pending))
                 (width (and (pair? next) (definition-marker (car next)))))
            (if width
              (let ((values inner after) (list-item-lines next width))
                (more after (cons (make-md-definition [] [] #f (parse-blocks ctx inner))
                                  definitions)))
              (items next
                     (cons (make-md-definition-list-item [] [] #f
                                                         (cons term (reverse definitions)))
                           result))))))
      (values (make-md-definition-list [] [] #f (reverse result)) rest))))

;;; Whether a blank line in an item is between two of its blocks.
(def (loose-item? (lines : List)) => :boolean
  (let loop ((rest lines) (fence-info #f) (blank? #f)) => :boolean
    (if (null? rest) #f
        (let* ((line (car rest))
               (content (block-content line)))
          (cond
           (fence-info
            (loop (cdr rest)
                  (if (and content (closing-fence? content (car fence-info) (cadr fence-info)))
                    #f fence-info)
                  #f))
           ((string=? line "") (loop (cdr rest) #f #t))
           ((and blank? (fx= (indent line) 0)) #t)
           ((and content (fence content)) => (lambda (f) (loop (cdr rest) f #f)))
           (else (loop (cdr rest) #f #f)))))))

(def (same-list? (marker : List)
                 (next   : List)) => :boolean
  (and (eq? (car marker) (car next)) (char=? (cadr marker) (cadr next))))

(def (task-box (line : :string)) => :t
  (and (fx>= (string-length line) 3)
       (char=? (string-ref line 0) #\[)
       (char=? (string-ref line 2) #\])
       (or (fx= (string-length line) 3) (char=? (string-ref line 3) #\space))
       (case (string-ref line 1)
         ((#\space) 'open)
         ((#\x #\X) 'checked)
         (else #f))))

(def (md-list (ctx    : block-context)
              (lines  : List)
              (marker : List))
  => (Values markup-node List)
  (let loop ((rest lines) (width (cadddr marker)) (items []) (loose? #f))
    (let* (((values inner after) (list-item-lines rest width))
           (items (cons inner items))
           (loose? (or loose? (loose-item? inner)))
           ((values next separated?) (skip-blanks after))
           (next-marker (and (pair? next)
                             (let (content (block-content (car next)))
                               (and content (not (thematic-break? content))
                                    (list-marker content))))))
      (if (and next-marker (same-list? marker next-marker))
        (loop next (cadddr next-marker) items (or loose? separated?))
        (values (list-node ctx (reverse items) marker (not loose?)) after)))))

(def (list-node (ctx    : block-context)
                (items  : List)
                (marker : List)
                (tight? : :boolean)) => markup-node
  (let ((ordered? (car marker))
        (box (lambda (lines)
               (and (dialect-has? md-dialect-task-lists?) (pair? lines) (task-box (car lines))))))
    ;; an item with a box is a task, in any list; a bullet list of tasks only is a task list
    (def (item lines)
      (let (box (box lines))
        (if box
          (make-md-task-list-item [] [] #f
                                    (parse-blocks ctx (cons (rest-of (car lines) 4) (cdr lines)))
                                    (eq? box 'checked))
          (make-md-list-item [] [] #f (parse-blocks ctx lines)))))
    (let (children (map item items))
      (cond
       ((and (not ordered?) (pair? items) (andmap box items))
        (make-md-task-list [] [] #f children tight?))
       (ordered? (make-md-ordered-list [] [] #f children tight?
                                         (string #\1 (cadr marker)) (caddr marker)))
       (else (make-md-bullet-list [] [] #f children tight? (string (cadr marker))))))))

;;; The blocks of lines.
(def (parse-blocks (ctx   : block-context)
                   (lines : List)) => List
  (let loop ((rest lines) (blocks []))
    (if (null? rest) (reverse blocks)
        (let* ((line (car rest))
               (content (block-content line)))
          (def (next node after) (loop after (cons node blocks)))
          (cond
           ((blank? line) (loop (cdr rest) blocks))
           ((not content)
            (let ((values node after) (indented-code rest)) (next node after)))
           ((fence content)
            => (lambda (info) (let ((values node after) (fenced-code rest info)) (next node after))))
           ((atx-heading content)
            => (lambda (h) (next (heading ctx (car h) (cadr h)) (cdr rest))))
           ((thematic-break? content)
            (next (make-md-thematic-break [] [] #f) (cdr rest)))
           ((quote-line? content)
            (let ((values node after) (block-quote ctx rest)) (next node after)))
           ((and (dialect-has? md-dialect-containers?) (container-open content))
            => (lambda (open) (let ((values node after) (container ctx rest open)) (next node after))))
           ((and (dialect-has? md-dialect-raw-html?) (html-block content #f))
            => (lambda (end)
                 (let ((values html after) (html-lines rest end))
                   (next (make-md-raw-block [] [] #f (string-append html "\n") "html") after))))
           ((list-marker content)
            => (lambda (marker) (let ((values node after) (md-list ctx rest marker)) (next node after))))
           ((and (dialect-has? md-dialect-footnotes?) (footnote-definition content))
            => (lambda (definition)
                 (let ((values node after) (footnote ctx rest definition)) (next node after))))
           ((reference-definition content)
            => (lambda (ref)
                 (let (label (md-label (car ref)))
                   (unless (hash-get (block-context-references ctx) label)
                     (hash-put! (block-context-references ctx) label
                                (make-md-link-target (cadr ref) (caddr ref))))
                   (loop (cdr rest) blocks))))
           ((and (dialect-has? md-dialect-tables?)
                 (string-index-of line #\|) (pair? (cdr rest)) (table-alignments (cadr rest)))
            => (lambda (aligns) (let ((values node after) (table ctx rest aligns)) (next node after))))
           ((and (dialect-has? md-dialect-definition-lists?) (term? rest))
            (let ((values node after) (definition-list ctx rest)) (next node after)))
           (else
            (let ((values node after) (paragraph-or-heading ctx rest)) (next node after))))))))

;;; The YAML front matter, or #f, and the lines after it.
(def (front-matter (lines : List))
  (if (and (pair? lines) (string=? (car lines) "---"))
    (let loop ((rest (cdr lines)) (yaml []))
      (cond ((null? rest) (values #f lines))
            ((member (car rest) '("---" "..."))
             (values (lines->string (reverse yaml))
                     (cdr rest)))
            (else (loop (cdr rest) (cons (car rest) yaml)))))
    (values #f lines)))

;;; The blocks of a Markdown text in a dialect, with all their inlines, and its front
;;; matter.
(def (md-blocks (text    : :string)
                (dialect : md-dialect))
  (parameterize ((current-dialect dialect))
    (let* ((ctx (make-block-context (make-hash-table) []))
           (lines (map expand-tabs (string-split (strip-cr text) #\newline)))
           ((values yaml body) (if (md-dialect-front-matter? dialect)
                                 (front-matter lines)
                                 (values #f lines)))
           (blocks (parse-blocks ctx body)))
      (for-each
        (lambda (entry)
          (markup-container-children-set! (car entry)
                                          (md-inlines (cdr entry) (block-context-references ctx)
                                                      dialect)))
        (block-context-pending ctx))
      (values blocks yaml))))

(def (strip-cr (text : :string)) => :string
  (if (string-index-of text #\return)
    (list->string (filter (lambda (c) (not (char=? c #\return))) (string->list text)))
    text))
