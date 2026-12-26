;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Markdown inlines, as md nodes. A parsec grammar turns the text into tokens:
;;; nodes, and the runs of * _ ~ that may become emphasis. The "process emphasis"
;;; algorithm of CommonMark (https://spec.commonmark.org/0.31.2/#emphasis-and-strong-emphasis)
;;; then pairs up those runs.
(import (only-in :gerbil/core/runtime char-set:punctuation char-set-contains?)
        :std/text/parsec
        (only-in :std/text/parsec/stream input-advance input-xoff)
        (only-in :std/string/misc string-concatenate/shared string-concatenate-reverse)
        (only-in ../base/text normalize-reference-label)
        ./ast
        ./dialect)
(export md-inlines
        md-label
        (struct-out md-link-target))

;;; Where a reference definition points.
(defstruct md-link-target
  ((destination : :string)
   (title       :? :string))
  final: #t)

;;; The text being parsed, the link reference definitions of the document, from
;;; md-label to md-link-target, and the dialect. depth: how many links this text is in.
;;; The rest is what is known of the text, so that no part of it is read again and
;;; again: brackets and destinations are made at the first [, see bracket-ends and
;;; destination-ends; stops is from a key to a pair of positions, see next-stop.
(defstruct inline-context
  ((text         : :string)
   (references   : :t)
   (dialect      : md-dialect)
   (depth        : :fixnum)
   (brackets     : :t)
   (destinations : :t)
   (stops        :? HashTable))
  final: #t)

(def (new-inline-context (text       : :string)
                         (references : :t)
                         (dialect    : md-dialect)
                         (depth      : :fixnum)) => inline-context
  (make-inline-context text references dialect depth #f #f #f))

;;; Plain text needs no lookup table.
(def (inline-stops (ctx : inline-context)) => HashTable
  (or ctx.stops
      (let (stops (make-hash-table))
        (set! ctx.stops stops)
        stops)))

;;; Links and images in the text of others, deeper than this, stay text.
(def deepest-link 32)
;;; The longest label of a reference, as in CommonMark.
(def longest-label 999)

;;; A run of delimiters. count goes down as they are used.
(defstruct delimiter-run
  ((char   : :char)
   (count  : :fixnum)
   (length : :fixnum)
   (open?  : :boolean)
   (close? : :boolean))
  final: #t)

;;; An opener on the stack, with the nodes after it, last first.
(defstruct opener
  ((run   : delimiter-run)
   (nodes : List))
  final: #t)

;;; A link label as CommonMark matches them: case folded, with white space as one space.
(def (md-label (label : :string)) => :string
  (let loop ((p 0) (space? #f) (chars [])) => :string
    (if (fx= p (string-length label))
      (list->string (reverse chars))
      (let (c (string-ref label p))
        (if (char-whitespace? c)
          (loop (fx+ p 1) (pair? chars) chars)
          (loop (fx+ p 1) #f
                (cons (char-foldcase c) (if space? (cons #\space chars) chars))))))))

(def (text-node (str : :string)) => markup-text
  (make-md-text [] [] #f str))

(def (ascii-punctuation? (c : :char)) => :boolean
  (let (n (char->integer c))
    (or (fx<= 33 n 47) (fx<= 58 n 64) (fx<= 91 n 96) (fx<= 123 n 126))))

(def (punctuation? (c : :char)) => :boolean
  (or (ascii-punctuation? c) (char-set-contains? char-set:punctuation c)))

(def (alnum? (c : :char)) => :boolean
  (or (char-alphabetic? c) (char-numeric? c)))

(def (ordinary? (c : :char)) => :boolean
  (case c
    ((#\\ #\` #\* #\_ #\~ #\^ #\= #\$ #\[ #\] #\! #\< #\& #\newline) #f)
    (else #t)))

;;; Keep spaces within a line in the same text run as the surrounding words.
;;; At a line boundary the spaces belong to the break, not the text.
(def (trim-end-spaces (str : :string)) => :string
  (let (n (string-length str))
    (let loop ((end n))
      (cond
       ((and (> end 0) (char=? (string-ref str (1- end)) #\space)) (loop (1- end)))
       ((= end n) str)
       (else (substring str 0 end))))))

(def (line-break (text : :string)
                 (pos  : :fixnum))
  (if (and (>= pos 2)
           (char=? (string-ref text (- pos 1)) #\space)
           (char=? (string-ref text (- pos 2)) #\space))
    (make-md-hard-break [] [] #f)
    (make-md-soft-break [] [] #f)))

;;; Named entities that the docs use; others stay as they are.
(def entities
  '(("amp" . "&") ("lt" . "<") ("gt" . ">") ("quot" . "\"") ("apos" . "'")
    ("nbsp" . "\xa0;") ("copy" . "©") ("reg" . "®") ("mdash" . "—") ("ndash" . "–")
    ("hellip" . "…") ("larr" . "←") ("rarr" . "→") ("times" . "×")))

(def (scheme-char? (c : :char)) => :boolean
  (or (char-alphabetic? c) (char-numeric? c) (and (memv c '(#\+ #\. #\-)) #t)))

(def (url-char? (c : :char)) => :boolean
  (not (or (char-whitespace? c) (memv c '(#\< #\>)))))

(def (email? (str : :string)) => :boolean
  (let (at (let loop ((i 0)) (cond ((fx= i (string-length str)) #f)
                                     ((char=? (string-ref str i) #\@) i)
                                     (else (loop (fx+ i 1))))))
    (and at (fx> at 0) (fx< (fx+ at 1) (string-length str)))))

(def (uri? (str : :string)) => :boolean
  (let (colon (let loop ((i 0)) (cond ((fx= i (string-length str)) #f)
                                        ((char=? (string-ref str i) #\:) i)
                                        ((scheme-char? (string-ref str i)) (loop (fx+ i 1)))
                                        (else #f))))
    (and colon (fx<= 2 colon 32) (char-alphabetic? (string-ref str 0)))))

;;; The runs of delimiters, flanking as in CommonMark. The runs of ~ ^ = are only
;;; delimiters in a dialect that has strikethrough or subscript, superscript or mark.
(def (delimiter-token (text    : :string)
                      (start   : :fixnum)
                      (end     : :fixnum)
                      (dialect : md-dialect)) => delimiter-run
  (let* ((c (string-ref text start))
         (before (if (fx= start 0) #\space (string-ref text (fx- start 1))))
         (after (if (fx= end (string-length text)) #\space (string-ref text end)))
         (left? (and (not (char-whitespace? after))
                     (or (not (punctuation? after))
                         (char-whitespace? before) (punctuation? before))))
         (right? (and (not (char-whitespace? before))
                      (or (not (punctuation? before))
                          (char-whitespace? after) (punctuation? after))))
         (n (fx- end start)))
    (cond
     ((char=? c #\_)
      (make-delimiter-run c n n
                          (and left? (or (not right?) (punctuation? before)))
                          (and right? (or (not left?) (punctuation? after)))))
     ((char=? c #\*) (make-delimiter-run c n n left? right?))
     ((case c
        ((#\~) (or (and (fx= n 2) (md-dialect-strikethrough? dialect))
                   (and (fx= n 1) (or (md-dialect-subscript? dialect)
                                      (md-dialect-strikethrough? dialect)))))
        ((#\^) (and (fx= n 1) (md-dialect-superscript? dialect)))
        ((#\=) (and (fx= n 2) (md-dialect-mark? dialect)))
        (else #f))
      (make-delimiter-run c n n left? right?))
     (else (make-delimiter-run c n n #f #f)))))

(def-parsec-bnf
  INLINES ::= (.many INLINE)

  INLINE ::=
    ctx <- (.user)
    c <- (.peek-token)
    (let (dialect (inline-context-dialect ctx))
      (case c
        ((#\\) ESCAPE)
        ((#\`) (do-parsec
                 pos <- (.xoff)
                 (if (code-at? ctx pos) CODE BACKTICKS)))
        ((#\* #\_ #\~ #\^ #\=) DELIMITERS)
        ((#\$) (if (md-dialect-math? dialect) (.or (.try MATH) (one-char "$")) (one-char "$")))
        ((#\[) (do-parsec
                 pos <- (.xoff)
                 (.choice (if (and (md-dialect-wiki-links? dialect) (wiki-link-at? ctx pos))
                            (.try WIKI-LINK)
                            (.zero))
                          (if (md-dialect-footnotes? dialect) (.try FOOTNOTE-REFERENCE) (.zero))
                          (link-or-text (link-at ctx (fx+ pos 1) #f) "["))))
        ((#\!) (do-parsec
                 pos <- (.xoff)
                 (link-or-text (and (char-at? ctx (fx+ pos 1) #\[) (link-at ctx (fx+ pos 2) #t))
                               "!")))
        ((#\<) (.choice (.try AUTOLINK)
                        (if (md-dialect-raw-html? dialect) (.try HTML) (.zero))
                        (one-char "<")))
        ((#\&) (.or (.try ENTITY) (one-char "&")))
        ((#\newline)
         (do-parsec
           pos <- (.xoff)
           (.any-token)
           (.return (line-break (inline-context-text ctx) pos))))
        ((#\]) (one-char "]"))
        (else TEXT)))

  ;; A character that is only text here.
  (one-char str) ::= (.>> (.any-token) (.return (text-node str)))

  ;; found: a pair of the link's end and its node, or #f.
  (link-or-text found str) ::=
    (if found
      (.>> (skip-to (car found)) (.return (cdr found)))
      (one-char str))

  ;; Consume the opener to signal progress to .many. The matching end
  ;; is known, so advance the stream without a parser call per character.
  (skip-to end) ::=
    (.any-token)
    input <- (.input)
    (.input-set! (let loop ((in input))
                   (if (fx>= (input-xoff in) end) in (loop (input-advance in)))))

  TEXT ::=
    str <- (.take-while1 ordinary?)
    next <- (.peek-token)
    (.return (text-node (if (or (eof-object? next) (eqv? next #\newline))
                          (trim-end-spaces str)
                          str)))

  ESCAPE ::=
    (.char #\\)
    c <- (.peek-token)
    (cond
     ((eof-object? c) (.return (text-node "\\")))
     ((char=? c #\newline) (.>> (.any-token) (.return (make-md-hard-break [] [] #f))))
     ((ascii-punctuation? c) (.>> (.any-token) (.return (text-node (string c)))))
     (else (.return (text-node "\\"))))

  BACKTICKS ::= (.liftM text-node (.take-while1 (cut char=? <> #\`)))

  ;; A code span ends with a run of exactly as many backticks.
  CODE ::=
    open <- (.take-while1 (cut char=? <> #\`))
    chunks <- (code-chunks (string-length open) [])
    (.return (make-md-verbatim [] [] #f (code-span-text chunks)))

  (code-chunks n chunks) ::=
    c <- (.peek-token)
    (cond
     ((eof-object? c) (.fail "unterminated code span"))
     ((char=? c #\`)
      (do-parsec
        run <- (.take-while1 (cut char=? <> #\`))
        (if (fx= (string-length run) n)
          (.return (reverse chunks))
          (code-chunks n (cons run chunks)))))
     (else
      (do-parsec
        str <- (.take-while1 (lambda (c) (not (char=? c #\`))))
        (code-chunks n (cons str chunks)))))

  DELIMITERS ::=
    ctx <- (.user)
    start <- (.xoff)
    c <- (.peek-token)
    (.take-while1 (cut char=? <> c))
    end <- (.xoff)
    (.return (delimiter-token (inline-context-text ctx) start end (inline-context-dialect ctx)))

  ;; $inline$, without space inside the $ or a digit after it, and $$display$$.
  MATH ::=
    (.char #\$)
    (.or (do-parsec
           (.char #\$)
           chars <- (.many-till (.any-token) (.try (.string "$$")))
           (.return (make-md-display-math [] [] #f (list->string chars))))
         (do-parsec
           c <- (.peek-token)
           (if (or (eof-object? c) (char-whitespace? c)) (.fail "not math") (.return #t))
           str <- (.take-while1 (lambda (c) (not (char=? c #\$))))
           (if (char-whitespace? (string-ref str (fx- (string-length str) 1)))
             (.fail "not math")
             (.return #t))
           (.char #\$)
           (.not (.digit))
           (.return (make-md-inline-math [] [] #f str))))

  ;; [[Page]] and [[Page|text]], to the page as it is named.
  WIKI-LINK ::=
    (.string "[[")
    target <- (.take-while1 (lambda (c) (not (memv c '(#\] #\| #\newline)))))
    text <- (.option #f (.>> (.char #\|) (.take-while1 (lambda (c) (not (memv c '(#\] #\newline)))))))
    (.string "]]")
    (.return (make-md-link [] [] #f [(text-node (or text target))] target #f))

  FOOTNOTE-REFERENCE ::=
    (.string "[^")
    label <- (.take-while1 (lambda (c) (not (or (char-whitespace? c) (memv c '(#\] #\[))))))
    (.char #\])
    (.return (make-md-footnote-reference [] [] #f (normalize-reference-label label)))

  ENTITY ::=
    (.char #\&)
    name <- (.or (.>> (.char #\#) (.liftM (cut string-append "#" <>) (.take-while1 alnum?)))
                 (.take-while1 alnum?))
    (.char #\;)
    (let (str (entity-string name))
      (if str (.return (text-node str)) (.fail "unknown entity")))

  AUTOLINK ::=
    (.char #\<)
    str <- (.take-while1 url-char?)
    (.char #\>)
    (cond
     ((uri? str) (.return (make-md-url [] [] #f str)))
     ((email? str) (.return (make-md-email [] [] #f str)))
     (else (.fail "not an autolink")))

  ;; A tag, a closing tag or a comment, as raw HTML.
  HTML ::=
    (.char #\<)
    body <- (.or (do-parsec
                   (.try (.string "!--"))
                   ctx <- (.user)
                   pos <- (.xoff)
                   (if (next-stop ctx "-->" comment-end? pos) (.return #t) (.fail "open comment"))
                   chars <- (.many-till (.any-token) (.try (.string "-->")))
                   (.return (string-append "!--" (list->string chars) "-->")))
                 (do-parsec
                   slash <- (.option "" (.string "/"))
                   name <- (.take-while1 (lambda (c) (or (alnum? c) (char=? c #\-))))
                   (if (char-alphabetic? (string-ref name 0)) (.return #t) (.fail "not a tag"))
                   rest <- (.take-while (lambda (c) (not (memv c '(#\< #\>)))))
                   (.char #\>)
                   (.return (string-append slash name rest ">"))))
    (.return (make-md-raw-inline [] [] #f (string-append "<" body) "html")))

;;; What brackets, backticks and comments lead to is found out before they are parsed. Each
;;; of these looks at a character of the text a fixed number of times at most, however
;;; many openers have no closer: a text of nothing but [ takes no longer than another.

(def (char-at? (ctx : inline-context)
               (pos : :fixnum)
               (c   : :char)) => :boolean
  (let (text (inline-context-text ctx))
    (and (fx< pos (string-length text)) (char=? (string-ref text pos) c))))

;;; The first position from pos on where (stop? text i) is true, or #f. key names stop?.
(def (next-stop (ctx   : inline-context)
                (key   : :t)
                (stop? : :procedure)
                (pos   : :fixnum)) => :t
  (let* ((stops (inline-stops ctx)) (known (hash-get stops key)))
    (if (and known (fx<= (car known) pos) (or (not (cdr known)) (fx<= pos (cdr known))))
      (cdr known)
      (let* ((text (inline-context-text ctx))
             (n (string-length text))
             (found (let loop ((i pos)) => :t
                      (cond ((fx>= i n) #f) ((stop? text i) i) (else (loop (fx+ i 1)))))))
        (hash-put! stops key (cons pos found))
        found))))

(def (char-stop (ctx   : inline-context)
                (chars : List)
                (pos   : :fixnum)) => :t
  (next-stop ctx chars
             (lambda ((text : :string) (i : :fixnum)) (and (memv (string-ref text i) chars) #t))
             pos))

(def (comment-end? (text : :string)
                   (i    : :fixnum)) => :boolean
  (and (fx<= (fx+ i 3) (string-length text))
       (char=? (string-ref text i) #\-)
       (char=? (string-ref text (fx+ i 1)) #\-)
       (char=? (string-ref text (fx+ i 2)) #\>)))

;;; Whether the backticks at pos are closed by a run of as many. The first time, the
;;; last run of each length is noted.
(def (code-at? (ctx : inline-context)
               (pos : :fixnum)) => :boolean
  (let* ((stops (inline-stops ctx))
         (text (inline-context-text ctx))
         (n (string-length text)))
    (def (run-end (i : :fixnum)) => :fixnum
      (if (and (fx< i n) (char=? (string-ref text i) #\`)) (run-end (fx+ i 1)) i))
    (unless (hash-get stops 'backticks)
      (hash-put! stops 'backticks #t)
      (let loop ((i 0))
        (when (fx< i n)
          (let (end (run-end i))
            (if (fx= end i)
              (loop (fx+ i 1))
              (begin (hash-put! stops (fx- end i) i) (loop end)))))))
    (let (last (hash-get stops (fx- (run-end pos) pos)))
      (and last (fx> last pos)))))

;;; [[Page]] or [[Page|text]] at pos
(def (wiki-link-at? (ctx : inline-context)
                    (pos : :fixnum)) => :boolean
  (and (char-at? ctx (fx+ pos 1) #\[)
       (let* ((stop (char-stop ctx '(#\] #\| #\newline) (fx+ pos 2)))
              (stop (if (and stop (char-at? ctx stop #\|))
                      (char-stop ctx '(#\] #\newline) (fx+ stop 1))
                      stop)))
         (and stop (char-at? ctx stop #\]) (char-at? ctx (fx+ stop 1) #\])))))

;;; For each position of the text, where the first ] is from there on that closes a [
;;; before it, or #f. What follows a \ closes nothing.
(def (bracket-ends (text : :string)) => :vector
  (let* ((n (string-length text)) (ends (make-vector (fx+ n 2) #f)))
    (let loop ((i (fx- n 1)))
      (when (fx>= i 0)
        (vector-set! ends i
                     (case (string-ref text i)
                       ((#\\) (vector-ref ends (fx+ i 2)))
                       ((#\]) i)
                       ((#\[) (let (inner (vector-ref ends (fx+ i 1)))
                               (and inner (vector-ref ends (fx+ inner 1)))))
                       (else (vector-ref ends (fx+ i 1)))))
        (loop (fx- i 1))))
    ends))

;;; For each position, where a destination ends that begins there: at white space, at a )
;;; that closes a ( before it, or at the end of the text. #f if that is right after a \.
(def (destination-ends (text : :string)) => :vector
  (let* ((n (string-length text)) (ends (make-vector (fx+ n 2) #f)))
    (vector-set! ends n n)
    (let loop ((i (fx- n 1)))
      (when (fx>= i 0)
        (let (c (string-ref text i))
          (vector-set! ends i
                       (cond
                        ((or (char=? c #\)) (char-whitespace? c)) i)
                        ((char=? c #\\) (vector-ref ends (fx+ i 2)))
                        ((char=? c #\()
                         (let (inner (vector-ref ends (fx+ i 1)))
                           (if (and inner (fx< inner n) (char=? (string-ref text inner) #\)))
                             (vector-ref ends (fx+ inner 1))
                             inner)))
                        (else (vector-ref ends (fx+ i 1))))))
        (loop (fx- i 1))))
    ends))

;;; The link or image whose label begins at start, after its [, as a pair of its end and
;;; its node, or #f if there is none.
(def (link-at (ctx    : inline-context)
              (start  : :fixnum)
              (image? : :boolean)) => :t
  (let* ((text (inline-context-text ctx))
         (n (string-length text))
         (close (and (fx< (inline-context-depth ctx) deepest-link)
                     (begin
                       (unless (inline-context-brackets ctx)
                         (inline-context-brackets-set! ctx (bracket-ends text)))
                       (vector-ref (inline-context-brackets ctx) start)))))
    (def (made end target)
      (cons end (link-node ctx (substring text start close) target image?)))
    ;; a label with a [ in it is none, and is not read to its end
    (def (reference from to end)
      (and (fx<= (fx- to from) longest-label)
           (let loop ((i from))
             (cond
              ((fx>= i to)
               (alet (target (lookup-reference ctx (substring text from to)))
                 (made end target)))
              ((char=? (string-ref text i) #\[) #f)
              ((char=? (string-ref text i) #\\) (loop (fx+ i 2)))
              (else (loop (fx+ i 1)))))))
    (and close
         (let (after (fx+ close 1))
           (cond
            ((char-at? ctx after #\()
             (let (found (link-target-at ctx (fx+ after 1)))
               (and found (made (car found) (cdr found)))))
            ((char-at? ctx after #\[)
             (let loop ((i (fx+ after 1))) => :t
               (cond
                ((or (fx= i n) (char=? (string-ref text i) #\[)) #f)
                ((not (char=? (string-ref text i) #\])) (loop (fx+ i 1)))
                ((fx= i (fx+ after 1)) (reference start close (fx+ i 1)))
                (else (reference (fx+ after 1) i (fx+ i 1))))))
            (else (reference start close after)))))))

;;; The destination and title that begin at start, after the (, as a pair of the position
;;; after the ) and a md-link-target, or #f.
(def (link-target-at (ctx   : inline-context)
                     (start : :fixnum)) => :t
  (let* ((text (inline-context-text ctx)) (n (string-length text)))
    (def (after-spaces (i : :fixnum)) => :fixnum
      (if (and (fx< i n) (char-whitespace? (string-ref text i))) (after-spaces (fx+ i 1)) i))
    ;; the end and the title, by where the destination ended: that is the same for many
    (def (title-at (i : :fixnum)) => :t
      (let* ((i (after-spaces i)) (c (and (fx< i n) (string-ref text i))))
        (cond
         ((eqv? c #\)) (cons (fx+ i 1) #f))
         ((memv c '(#\" #\' #\())
          (let* ((close (char-stop ctx [(if (eqv? c #\() #\) c)] (fx+ i 1)))
                 (end (and close (after-spaces (fx+ close 1)))))
            (and end (char-at? ctx end #\))
                 (cons (fx+ end 1) (substring text (fx+ i 1) close)))))
         (else #f))))
    ;; destination: a procedure, called when it is a link
    (def (target destination after)
      (let* ((stops (inline-stops ctx))
             (known (hash-get stops 'title))
             (found (if (and known (eqv? (car known) after))
                      (cdr known)
                      (let (found (title-at after))
                        (hash-put! stops 'title (cons after found))
                        found))))
        (and found (cons (car found) (make-md-link-target (destination) (cdr found))))))
    (let (from (after-spaces start))
      (if (char-at? ctx from #\<)
        (let (close (char-stop ctx '(#\> #\newline) (fx+ from 1)))
          (and close (char-at? ctx close #\>)
               (target (lambda () (substring text (fx+ from 1) close)) (fx+ close 1))))
        (begin
          (unless (inline-context-destinations ctx)
            (inline-context-destinations-set! ctx (destination-ends text)))
          (let (end (vector-ref (inline-context-destinations ctx) from))
            (and end (target (lambda () (unescaped text from end)) end))))))))

;;; Part of a text, without the \ that are before other characters.
(def (unescaped (text  : :string)
                (start : :fixnum)
                (end   : :fixnum)) => :string
  (let loop ((i start) (chars [])) => :string
    (cond
     ((fx>= i end) (list->string (reverse chars)))
     ((char=? (string-ref text i) #\\)
      (loop (fx+ i 2) (cons (string-ref text (fx+ i 1)) chars)))
     (else (loop (fx+ i 1) (cons (string-ref text i) chars))))))

(def (entity-string (name : :string)) => :t
  (if (and (fx> (string-length name) 1) (char=? (string-ref name 0) #\#))
    (let* ((hex? (memv (string-ref name 1) '(#\x #\X)))
           (n (string->number (substring name (if hex? 2 1) (string-length name))
                              (if hex? 16 10))))
      (and n (fx< 0 n #x110000) (string (integer->char n))))
    (let (entry (assoc name entities))
      (and entry (cdr entry)))))

(def (lookup-reference (ctx   : inline-context)
                       (label : :string)) => :t
  (let (references (inline-context-references ctx))
    (and references (hash-get references (md-label label)))))

(def (link-node (ctx    : inline-context)
                (label  : :string)
                (target : md-link-target)
                (image? : :boolean)) => markup-node
  (let ((children (inlines-at label (inline-context-references ctx) (inline-context-dialect ctx)
                              #t (fx+ (inline-context-depth ctx) 1)))
        (attributes (if (md-link-target-title target)
                      [(make-markup-attribute "title" (md-link-target-title target))]
                      [])))
    (if image?
      (make-md-image attributes [] #f children (md-link-target-destination target) #f)
      (make-md-link attributes [] #f children (md-link-target-destination target) #f))))

;;; Spaces at both ends go when there are some at both, and line ends are spaces.
(def (code-span-text (chunks : List)) => :string
  (let* ((str (string-concatenate/shared chunks))
         (str (list->string (map (lambda (c) (if (char=? c #\newline) #\space c))
                                 (string->list str))))
         (n (string-length str)))
    (if (and (fx>= n 2)
             (char=? (string-ref str 0) #\space)
             (char=? (string-ref str (fx- n 1)) #\space)
             (not (string-every-space? str)))
      (substring str 1 (fx- n 1))
      str)))

(def (string-every-space? (str : :string)) => :boolean
  (let loop ((i 0)) => :boolean
    (or (fx= i (string-length str))
        (and (char=? (string-ref str i) #\space) (loop (fx+ i 1))))))

;;; process emphasis

(def (run-text (run : delimiter-run)) => markup-text
  (text-node (make-string (delimiter-run-count run) (delimiter-run-char run))))

;;; Whether a closer may close an opener, by the rule of 3.
(def (matches? (open  : delimiter-run)
               (close : delimiter-run)) => :boolean
  (and (char=? (delimiter-run-char open) (delimiter-run-char close))
       (if (memv (delimiter-run-char open) '(#\~ #\^ #\=))
         (fx= (delimiter-run-count open) (delimiter-run-count close))
         (not (and (or (delimiter-run-close? open) (delimiter-run-open? close))
                   (fx= 0 (fxmodulo (fx+ (delimiter-run-length open) (delimiter-run-length close)) 3))
                   (not (and (fx= 0 (fxmodulo (delimiter-run-length open) 3))
                             (fx= 0 (fxmodulo (delimiter-run-length close) 3)))))))))

(def (wrap (char     : :char)
           (n        : :fixnum)
           (children : List)
           (dialect  : md-dialect)) => markup-node
  (cond
   ((char=? char #\~)
    (if (and (fx= n 1) (md-dialect-subscript? dialect))
      (make-md-subscript [] [] #f children)
      (make-md-delete [] [] #f children)))
   ((char=? char #\^) (make-md-superscript [] [] #f children))
   ((char=? char #\=) (make-md-mark [] [] #f children))
   ((fx= n 2) (make-md-strong [] [] #f children))
   (else (make-md-emph [] [] #f children))))

;;; The nodes of the tokens, with the delimiters made into emphasis or text.
(def (process-emphasis (tokens  : List)
                          (dialect : md-dialect)) => List
  (let ((bottom []) (stack []))
    (def (add! node)
      (if (null? stack)
        (set! bottom (cons node bottom))
        (let (top (car stack))
          (opener-nodes-set! top (cons node (opener-nodes top))))))
    ;; Pops the openers above target, which are text now.
    (def (pop-above! target)
      (let loop ((popped []))
        (if (eq? (car stack) target)
          (for-each
            (lambda (o)
              (add! (run-text (opener-run o)))
              (for-each add! (reverse (opener-nodes o))))
            popped)
          (let (o (car stack))
            (set! stack (cdr stack))
            (loop (cons o popped))))))
    (def (close! run)
      (let (target (let find ((rest stack))
                     (cond ((null? rest) #f)
                           ((matches? (opener-run (car rest)) run) (car rest))
                           (else (find (cdr rest))))))
        (when target
          (pop-above! target)
          (let* ((open (opener-run target))
                 (n (if (memv (delimiter-run-char run) '(#\~ #\^ #\=))
                      (delimiter-run-count run)
                      (if (and (fx>= (delimiter-run-count open) 2)
                               (fx>= (delimiter-run-count run) 2))
                        2 1)))
                 (node (wrap (delimiter-run-char run) n (reverse (opener-nodes target)) dialect)))
            (delimiter-run-count-set! open (fx- (delimiter-run-count open) n))
            (delimiter-run-count-set! run (fx- (delimiter-run-count run) n))
            (if (fx= 0 (delimiter-run-count open))
              (begin (set! stack (cdr stack)) (add! node))
              (opener-nodes-set! target [node]))
            (when (fx> (delimiter-run-count run) 0)
              (close! run))))))
    (for-each
      (lambda (token)
        (if (delimiter-run? token)
          (begin
            (when (delimiter-run-close? token) (close! token))
            (when (fx> (delimiter-run-count token) 0)
              (if (and (delimiter-run-open? token)
                       (not (and (char=? (delimiter-run-char token) #\~)
                                 (fx> (delimiter-run-count token) 2))))
                (set! stack (cons (make-opener token []) stack))
                (add! (run-text token)))))
          (add! token)))
      tokens)
    ;; Openers that are left are text, the lowest first.
    (for-each
      (lambda (o)
        (set! bottom (cons (run-text (opener-run o)) bottom))
        (set! bottom (append (opener-nodes o) bottom)))
      (reverse stack))
    (merge-text (reverse bottom))))

;;; Adjacent text is one node, and the empty text of trailing spaces goes.
(def (merge-text (nodes : List)) => List
  ;; Reuse an isolated node. Only collect strings for adjacent text.
  (let loop ((rest nodes) (result []))
    (cond
     ((null? rest) (reverse result))
     ((not (markup-text? (car rest))) (loop (cdr rest) (cons (car rest) result)))
     ((string=? "" (markup-textual-text (car rest))) (loop (cdr rest) result))
     ((and (pair? (cdr rest)) (markup-text? (cadr rest)))
      (let gather ((tail rest) (strings []))
        (if (and (pair? tail) (markup-text? (car tail)))
          (gather (cdr tail) (cons (markup-textual-text (car tail)) strings))
          (loop tail (cons (text-node (string-concatenate-reverse strings)) result)))))
     (else (loop (cdr rest) (cons (car rest) result))))))

;;; The inline nodes of Markdown text. references is a hash table from md-label to
;;; md-link-target, or #f. link? is for the text of a link, which has no links.
(def (md-inlines (text       : :string)
                 (references : :t)
                 (dialect    : md-dialect)
                 link?: (link? : :boolean := #f)) => List
  (inlines-at text references dialect link? 0))

;;; The same, in the text of so many links.
(def (inlines-at (text       : :string)
                 (references : :t)
                 (dialect    : md-dialect)
                 (link?      : :boolean)
                 (depth      : :fixnum)) => List
  (text-extensions
   (process-emphasis
    (parse INLINES text user: (new-inline-context text references dialect depth))
    dialect)
   dialect
   link?))

;;; The extensions in text: autolinks without < >, and smart punctuation. They go
;;; through the text of containers, such as emphasis, but not of code.
(def (text-extensions (nodes   : List)
                      (dialect : md-dialect)
                      (link?   : :boolean)) => List
  (let ((autolinks? (and (md-dialect-autolinks? dialect) (not link?)))
        (smart? (md-dialect-smart-punctuation? dialect))
        (before #\space))
    (def (visit nodes links?)
      (append-map
       (lambda (node)
         (cond
          ((markup-text? node)
           (let* ((str (markup-textual-text node))
                  (pieces (split-text str before links? smart?)))
             (unless (string=? str "")
               (set! before (string-ref str (fx- (string-length str) 1))))
             pieces))
          ((markup-container? node)
           (set! before #\a)
           (markup-container-children-set!
            node (visit (markup-container-children node)
                        (and links? (not (markup-link? node)) (not (markup-image? node)))))
           [node])
          (else
           (set! before (if (or (markup-soft-break? node) (markup-hard-break? node)) #\space #\a))
           [node])))
       nodes))
    (if (or autolinks? smart?) (visit nodes autolinks?) nodes)))

(def (append-map (f : :procedure) (lst : List)) => List
  (foldr append [] (map f lst)))

;;; The text as nodes: text, URLs and smart punctuation. before is the character before it.
(def (split-text (str     : :string)
                 (before  : :char)
                 (links?  : :boolean)
                 (smart?  : :boolean)) => List
  (let ((n (string-length str)) (result []) (start 0))
    (def (previous i) (if (fx= i 0) before (string-ref str (fx- i 1))))
    (def (flush! i)
      (when (fx> i start) (set! result (cons (text-node (substring str start i)) result))))
    (def (emit! i end node)
      (flush! i) (set! result (cons node result)) (set! start end))
    (def (opening? i)
      (let (c (previous i)) (or (char-whitespace? c) (and (memv c '(#\( #\[ #\{ #\- #\—)) #t))))
    (let loop ((i 0))
      (when (fx< i n)
        (let (c (string-ref str i))
          (cond
           ((and links? (url-at str i (previous i)))
            => (lambda (end)
                 (let (url (substring str i end))
                   (emit! i end (if (string-prefix? "www." url)
                                  (make-md-link [] [] #f [(text-node url)] (string-append "http://" url) #f)
                                  (make-md-url [] [] #f url)))
                   (loop end))))
           ((and smart? (char=? c #\-) (string-at? str i "---"))
            (emit! i (fx+ i 3) (make-md-smart-punctuation [] [] #f "---" 'em-dash)) (loop (fx+ i 3)))
           ((and smart? (char=? c #\-) (string-at? str i "--"))
            (emit! i (fx+ i 2) (make-md-smart-punctuation [] [] #f "--" 'en-dash)) (loop (fx+ i 2)))
           ((and smart? (char=? c #\.) (string-at? str i "..."))
            (emit! i (fx+ i 3) (make-md-smart-punctuation [] [] #f "..." 'ellipses)) (loop (fx+ i 3)))
           ((and smart? (char=? c #\"))
            (emit! i (fx+ i 1) (make-md-smart-punctuation [] [] #f "\""
                                                          (if (opening? i) 'left-double-quote 'right-double-quote)))
            (loop (fx+ i 1)))
           ((and smart? (char=? c #\'))
            (emit! i (fx+ i 1) (make-md-smart-punctuation [] [] #f "'"
                                                          (if (opening? i) 'left-single-quote 'right-single-quote)))
            (loop (fx+ i 1)))
           (else (loop (fx+ i 1)))))))
    (flush! n)
    (reverse result)))

(def (string-at? (str : :string) (i : :fixnum) (sub : :string)) => :boolean
  (let (m (string-length sub))
    (and (fx<= (fx+ i m) (string-length str))
         (string=? (substring str i (fx+ i m)) sub))))

;;; The end of a URL of GitHub's extended autolinks at i, or #f: http://, https:// or
;;; www., after the start of the text, a space or ( * _ ~. The punctuation at its end
;;; and a ) that isn't matched are not in it.
(def (url-at (str : :string) (i : :fixnum) (before : :char)) => :t
  (and (or (char-whitespace? before) (memv before '(#\( #\* #\_ #\~)))
       (let (prefix (find (cut string-at? str i <>) '("https://" "http://" "www.")))
         ;; What follows the prefix is looked at first: a URL is scanned to its end only
         ;; when there is one, and then the text goes on after it.
         (and prefix
              (fx< (fx+ i (string-length prefix)) (string-length str))
              (alnum? (string-ref str (fx+ i (string-length prefix))))
              (let (end (let scan ((j i))
                          (if (and (fx< j (string-length str))
                                   (not (char-whitespace? (string-ref str j)))
                                   (not (char=? (string-ref str j) #\<)))
                            (scan (fx+ j 1)) j)))
                ;; more: how many ) there are more than (, up to end
                (let trim ((end  end)
                           (more (fx- (count-char str i end #\)) (count-char str i end #\())))
                  (let (last (string-ref str (fx- end 1)))
                    (cond
                     ((memv last '(#\? #\! #\. #\, #\: #\* #\_ #\~ #\' #\"))
                      (trim (fx- end 1) more))
                     ((and (char=? last #\)) (fx> more 0))
                      (trim (fx- end 1) (fx- more 1)))
                     (else end)))))))))

(def (count-char (str : :string) (start : :fixnum) (end : :fixnum) (c : :char)) => :fixnum
  (let loop ((i start : :fixnum) (k 0 : :fixnum)) => :fixnum
    (if (fx= i end) k (loop (fx+ i 1) (if (char=? (string-ref str i) c) (fx+ k 1) k)))))
