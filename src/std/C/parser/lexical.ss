;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; from the text that a C preprocessor makes to tokens
;;;
;;; This is translation phase 7 of C23 (ISO/IEC 9899:2024), 5.1.1.2. The phases before it are for
;;; `cc -E`, which leaves its line markers in the text: # 12 "/usr/include/stdio.h" 1 3. With
;;; -dD, it leaves the #defines too, and those are tokens here.
(import :std/instance
        :std/text/parsec
        (only-in :std/text/parsec/transformer error-at)
        (only-in :std/error Error-message)
        (only-in :std/list/list append-map)
        (only-in :std/text/parser/base
                 location make-location location-line location-col location-off location-xoff)
        (only-in :std/text/parsec/stream input-peek input-advance))
(export Token Token? Token-type Token-value Token-raw Token-start Token-end Token-previous-end
        Token-attributes Token-pack
        (struct-out Found) found-attributes
        open-c)

;; `type` is name, punctuator, number, character, string, define or eof.
;;
;; `value` is a symbol for a name and for a punctuator, and an integer or a flonum for a number. For
;; a string it's a list of integers: the bytes in UTF-8, or the code points if it has a prefix other
;; than u8. For a define it's a list of the arguments of MacroDefinition. `raw` is the source text
;; for a number and a character, and `extra` its suffix or prefix.
;;
;; `attributes` is a list of what was Found right before this token, and `pack` what #pragma pack says there.
(defstruct Token (type value raw extra start end previous-end attributes pack))
(export Token-extra)

(def (token type value (raw #f) (extra #f))
  => Token
  (make-Token type value raw extra #f #f #f [] #f))

(defmethod {describe Token}
  (lambda (self)
    (using (self :- Token)
      (case self.type
        ((eof) "the end of the input")
        ((string) "a string")
        ((define) "a #define")
        (else
         (string-append "`" (or self.raw (symbol->string self.value)) "`"))))))

;;; white space, comments and directives

(def (blank? (c : :char))
  => :boolean
  (or (char<=? c #\space) (eqv? c #\xa0) (eqv? c #\xfeff)))

(def (not-newline? (c : :char))
  => :boolean
  (not (eqv? c #\newline)))

;; Where we are in the files. `delta` is what to add to a line of the text.
;; It's #f if there was no line marker yet. `pack` is from the last #pragma pack: an integer, #f, or a string that isn't a number.
;; `packs` are the ones that a `pop` goes back to, as (name . pack).
;; This is the state of the user.
(defstruct Place (file delta pack packs) final: #t)

(def-parsec-bnf
  <Comment> ::=
    (.char #\/)
    (.or (.>> (.char #\/) (.take-while not-newline?))
         (.>> (.char #\*) <CommentRest>))

  <CommentRest> ::=
    (.take-while (lambda (c) (not (eqv? c #\*))))
    (.or (.char #\*) (.throw "unterminated comment"))
    (.or (.char #\/) <CommentRest>)

  ;; Skips everything that isn't a token
  <Trivia> ::=
    (.take-while blank?)
    cursor <- (.input)
    (if (and (eqv? (input-peek cursor) #\/)
             (memv (input-peek (input-advance cursor)) '(#\/ #\*)))
      (.>> <Comment> <Trivia>)
      (.return #f))

  <Blanks> ::=
    (.take-while (lambda (c) (memv c '(#\space #\tab))))

  ;; The text after `#`, to the end of the line
  <Directive> ::=
    (.char #\#)
    <Blanks>
    here <- (.location)
    word <- (.take-while name-char?)
    <Blanks>
    (cond
     ((equal? word "define") <Define>)
     ((equal? word "undef")  <Undefine>)
     ((or (equal? word "line") (string->number word))
      (line-marker here (string->number word)))
     ((equal? word "pragma") <Pragma>)
     (else
      (.>> (.take-while not-newline?) (.return #f))))

  <Define> ::=
    name <- (.take-while1 name-char?)
    next <- (.peek-token)
    body <- (.take-while not-newline?)
    (.return (token 'define [(string->symbol name) (eqv? next #\() (trim body) #f]))

  <Undefine> ::=
    name <- (.take-while1 name-char?)
    (.take-while not-newline?)
    (.return (token 'define [(string->symbol name) #f "" #t]))

  <Pragma> ::=
    word <- (.take-while name-char?)
    text <- (.take-while not-newline?)
    place <- (.user)
    (.user-set! (if (equal? word "pack") (packed-place text place) place))
    (.return #f)

  ;; # 12 "file" flags, or #line 12 "file". The next line is line 12.
  (line-marker here number) ::=
    number <- (if number
                (.return number)
                (.liftM string->number (.take-while1 digit?)))
    <Blanks>
    place <- (.user)
    file <- (.or (.between (.char #\") (.char #\") (.liftM list->string (.many <FileCharacter>)))
                 (.return (and place (Place-file place))))
    (.take-while not-newline?)
    (.user-set! (make-Place file (fx- number (location-line here) 2)
                            (and place (Place-pack place)) (if place (Place-packs place) [])))
    (.return #f)

  <FileCharacter> ::=
    (.or (.>> (.char #\\) (.any-token))
         (.none-of "\"")))

;; after #pragma pack with `text`: (), (n), (push), (push, n), (push, name, n), (pop), (pop, name) or (pop, n)
(def (packed-place (text : :string) place)
  => Place
  (let* ((place (or place (make-Place #f #f #f [])))
         (words (filter (lambda (word) (not (string-empty? word)))
                        (string-split (string-map (lambda (c) (if (memv c '(#\( #\) #\, #\tab)) #\space c)) text) #\space))))
    (using (place :- Place)
      (def (value word)
        (let (n (string->number word)) (if n (and (> n 0) n) word)))
      (def (to pack packs) (make-Place place.file place.delta pack packs))
      (match words
        ([] (to #f place.packs))
        (["push"] (to place.pack [(cons #f place.pack) . place.packs]))
        (["push" word]
         (if (string->number word)
           (to (value word) [(cons #f place.pack) . place.packs])
           (to place.pack [(cons word place.pack) . place.packs])))
        (["push" name word]
         (to (value word) [(cons name place.pack) . place.packs]))
        (["pop" . words]
         (let* ((n (and (pair? words) (string->number (car words)) (value (car words))))
                (name (and (pair? words) (not (string->number (car words))) (car words)))
                (packs (if name (memf (lambda (entry) (equal? (car entry) name)) place.packs) place.packs)))
           (if (pair? packs)
             (to (or n (cdar packs)) (cdr packs))
             (to (or n place.pack) place.packs))))
        ([word] (to (value word) place.packs))
        (else place)))))

(def (trim (str : :string))
  => :string
  (let* ((end (let loop ((i (string-length str)))
                (if (and (fx> i 0) (blank? (string-ref str (fx1- i)))) (loop (fx1- i)) i)))
         (start (let loop ((i 0))
                  (if (and (fx< i end) (blank? (string-ref str i))) (loop (fx1+ i)) i))))
    (substring str start end)))

;;; 6.4.2 Identifiers

(def (name-start? (c : :char))
  => :boolean
  (or (char<=? #\a c #\z) (char<=? #\A c #\Z) (eqv? c #\_) (eqv? c #\$)
      (and (char>? c #\x7f) (char-alphabetic? c))))

(def (digit? (c : :char))
  => :boolean
  (char<=? #\0 c #\9))

(def (name-char? (c : :char))
  => :boolean
  (or (name-start? c) (digit? c)))

(def (octal? (c : :char))
  => :boolean
  (char<=? #\0 c #\7))

(def (hex? (c : :char))
  => :boolean
  (or (digit? c) (char<=? #\a c #\f) (char<=? #\A c #\F)))

;;; 6.4.4 Constants

;; “pp-number: a digit, or . and a digit, and then digits, letters, _ and ., and a sign after
;; e, E, p or P”. What it means is only looked at then.
(def-parsec-bnf
  <Number> ::=
    raw <- (number-text [])
    ;; 10.12.1 is a pp-number, and can be in an attribute. The grammar has no use for a token of this type
    (.return (or (number-token raw) (token 'pp-number #f raw)))

  (number-text pieces) ::=
    str <- (.take-while (lambda (c) (or (name-char? c) (eqv? c #\.) (eqv? c #\'))))
    sign <- (if (and (fx> (string-length str) 0)
                     (memv (string-ref str (fx1- (string-length str)))
                           (if (hex-prefix? (if (null? pieces) str (last pieces)))
                             '(#\p #\P)
                             '(#\e #\E #\p #\P))))
              (.option #f (.one-of "+-"))
              (.return #f))
    (if sign
      (number-text [(string sign) str . pieces])
      (.return (apply string-append (reverse [str . pieces])))))

(def (hex-prefix? (str : :string))
  => :boolean
  (and (fx> (string-length str) 1)
       (eqv? (string-ref str 0) #\0)
       (memv (string-ref str 1) '(#\x #\X))
       #t))

;; the token for the text of a number, or #f
(def (number-token (raw : :string))
  (let* ((str (list->string (filter (lambda (c) (not (eqv? c #\'))) (string->list raw))))
         (hexadecimal? (hex-prefix? str))
         (binary? (and (fx> (string-length str) 1) (eqv? (string-ref str 0) #\0)
                       (memv (string-ref str 1) '(#\b #\B))))
         (floating? (string-any? (if hexadecimal? '(#\. #\p #\P) '(#\. #\e #\E)) str))
         (end (number-end str hexadecimal? floating?))
         (digits (substring str 0 end))
         (suffix (string-downcase (substring str end (string-length str)))))
    (and
      (member suffix (if (and floating? (not binary?))
                       '("" "f" "l" "f16" "f32" "f64" "f128" "f32x" "f64x" "q" "w" "i" "j" "fi" "li" "bf16"
                         "df" "dd" "dl")
                       '("" "u" "l" "ul" "lu" "ll" "ull" "llu" "z" "uz" "zu" "wb" "uwb" "i" "j")))
      (let (value
            (cond
             (binary? (string->number (substring digits 2 end) 2))
             ((and hexadecimal? floating?) (hexadecimal-float (substring digits 2 end)))
             (hexadecimal? (string->number (substring digits 2 end) 16))
             (floating?
              (let (n (string->number (string-append "#i" (if (eqv? (string-ref digits 0) #\.) "0" "") digits)))
                (and n (exact->inexact n))))
             ((and (fx> end 1) (eqv? (string-ref digits 0) #\0)) (string->number digits 8))
             (else (string->number digits 10))))
        (and value (token 'number value raw suffix))))))

(def (string-any? (chars : List) (str : :string))
  => :boolean
  (let loop ((i 0))
    (and (fx< i (string-length str))
         (or (and (memv (string-ref str i) chars) #t) (loop (fx1+ i))))))

;; where the suffix starts
(def (number-end (str : :string) hexadecimal? floating?)
  (let ((len (string-length str)))
    (let loop ((i (if (and (fx> len 1) (memv (string-ref str 1) '(#\x #\X #\b #\B))) 2 0)) (exponent? #f))
      (if (fx= i len)
        i
        (let (c (string-ref str i))
          (cond
           ((or (digit? c) (eqv? c #\.)) (loop (fx1+ i) exponent?))
           ((and hexadecimal? (not exponent?) (hex? c)) (loop (fx1+ i) #f))
           ((and floating? (not exponent?) (memv c (if hexadecimal? '(#\p #\P) '(#\e #\E))))
            (loop (if (and (fx< (fx1+ i) len) (memv (string-ref str (fx1+ i)) '(#\+ #\-)))
                    (fx+ i 2)
                    (fx1+ i))
                  #t))
           (else i)))))))

;; 1.8p-3, without the 0x
(def (hexadecimal-float (str : :string))
  (let loop ((i 0) (n 0) (scale 0) (point? #f))
    (if (fx= i (string-length str))
      #f  ; there has to be an exponent
      (let (c (string-ref str i))
        (cond
         ((eqv? c #\.) (loop (fx1+ i) n scale #t))
         ((memv c '(#\p #\P))
          (let (exponent (string->number (substring str (fx1+ i) (string-length str))))
            (and exponent (exact->inexact (* n (expt 2 (- exponent (* 4 scale))))))))
         (else
          (loop (fx1+ i) (+ (* n 16) (string->number (string c) 16)) (if point? (1+ scale) scale) point?)))))))

;; the characters between the quotes, as a list of integers. With `wide?` these are code points, and
;; otherwise bytes: a character that isn't an escape sequence is in UTF-8
(def-parsec-bnf
  (quoted quote wide?) ::=
    (.char quote)
    pieces <- (.many (.or (.>> (.char #\\) (escape-sequence wide?))
                          (.liftM (cut encode <> wide?)
                                  (.satisfy (lambda (c) (not (or (eqv? c quote) (eqv? c #\newline))))))))
    (.or (.char quote) (.throw "this has no quote at the end"))
    (.return (foldr append [] pieces))

  (escape-sequence wide?) ::=
    c <- (.any-token)
    (case c
      ((#\n) (.return [10]))
      ((#\t) (.return [9]))
      ((#\r) (.return [13]))
      ((#\a) (.return [7]))
      ((#\b) (.return [8]))
      ((#\f) (.return [12]))
      ((#\v) (.return [11]))
      ((#\e #\E) (.return [27]))
      ((#\\ #\" #\' #\?) (.return [(char->integer c)]))
      ((#\x)
       (do-parsec
         digits <- (.take-while1 hex?)
         (.return [(string->number digits 16)])))
      ((#\u) (universal-character 4 wide?))
      ((#\U) (universal-character 8 wide?))
      (else
       (if (octal? c)
         (do-parsec
           b <- (.option #f (.satisfy octal?))
           c3 <- (if b (.option #f (.satisfy octal?)) (.return #f))
           (.return [(string->number (list->string (filter values [c b c3])) 8)]))
         (.throw "invalid escape sequence"))))

  (universal-character n wide?) ::=
    digits <- (.count n (.satisfy hex?))
    (let (code (string->number (list->string digits) 16))
      (if (or (<= #xd800 code #xdfff) (> code #x10ffff))
        (.throw "this isn't a character")
        (.return (encode (integer->char code) wide?)))))

(def (encode (c : :char) wide?)
  (if (or wide? (char<=? c #\x7f))
    [(char->integer c)]
    (u8vector->list (string->utf8 (string c)))))

(def-parsec-bnf
  (string-token prefix) ::=
    value <- (quoted #\" (wide? prefix))
    (.return (token 'string value #f prefix))

  ;; A character with several bytes, as 'ab', is an int with these bytes in GCC and Clang.
  (character-token prefix) ::=
    value <- (quoted #\' (wide? prefix))
    (if (null? value)
      (.throw "there's no character here")
      (.return (token 'character (character-value value prefix) "a character" prefix))))

(def (wide? prefix)
  (and (memq prefix '(L u U)) #t))

(def (character-value (value : List) prefix)
  (cond
   (prefix (last value))
   ;; a char has a sign on most machines
   ((null? (cdr value)) (let (n (car value)) (if (> n 127) (- n 256) n)))
   (else (foldl (lambda (byte n) (+ (* n 256) byte)) 0 value))))

;;; 6.4.6 Punctuators

(def punctuators
  (list->hash-table-eq
   (map (lambda (str) (cons (string->symbol str) #t))
        '("[" "]" "(" ")" "{" "}" "." "->" "++" "--" "&" "*" "+" "-" "~" "!" "/" "%" "<<" ">>"
          "<" ">" "<=" ">=" "==" "!=" "^" "|" "&&" "||" "?" ":" "::" ";" "..." "=" "*=" "/=" "%="
          "+=" "-=" "<<=" ">>=" "&=" "^=" "|=" "," ".."))))

(def-parsec-bnf
  <Punctuator> ::=
    c <- (.any-token)
    (longer (string c))

  ;; `..` is in the table for this to get to `...`; it's no token of C
  (longer str) ::=
    c <- (.peek-token)
    (let (next (and (char? c) (string-append str (string c))))
      (cond
       ((and next (fx< (string-length next) 4) (hash-get punctuators (string->symbol next)))
        (.>> (.any-token) (longer next)))
       ((hash-get punctuators (string->symbol str))
        (.return (token 'punctuator (string->symbol str))))
       (else
        (.throw "this character can't be here")))))

;;; 6.4 Tokens

(def-parsec-bnf
  <Word> ::=
    name <- (.take-while1 name-char?)
    next <- (.peek-token)
    (let (sym (string->symbol name))
      (cond
       ((and (eqv? next #\") (memq sym '(L u U u8))) (string-token sym))
       ((and (eqv? next #\') (memq sym '(L u U u8))) (character-token sym))
       (else (.return (token 'name sym)))))

  <Token> ::=
    cursor <- (.input)
    (let (c (input-peek cursor))
      (cond
       ((eof-object? c) (.return (token 'eof #f)))
       ((name-start? c) <Word>)
       ((digit? c) <Number>)
       ((eqv? c #\") (string-token #f))
       ((eqv? c #\') (character-token #f))
       ((and (eqv? c #\.)
             (let (next (input-peek (input-advance cursor)))
               (and (char? next) (digit? next))))
        <Number>)
       (else <Punctuator>)))

  ;; The next token, with where it is
  (next-token previous-end) ::=
    <Trivia>
    here <- (.location)
    c <- (.peek-token)
    tok <- (if (eqv? c #\#) <Directive> <Token>)
    there <- (.location)
    place <- (.user)
    (if tok
      (.return
       (using (tok : Token)
         (set! tok.start (in-file here place))
         (set! tok.end (in-file there place))
         (set! tok.previous-end (or previous-end tok.start))
         (set! tok.pack (and place (Place-pack place)))
         [tok . place]))
      (next-token previous-end)))

(def (in-file (loc : location) place)
  => location
  (using (loc : location)
    (if (and place (Place-delta place))
      (make-location (Place-file place) (fx+ loc.line (Place-delta place)) loc.col loc.off loc.xoff)
      loc)))

;;; the tokens as the input of a parser

;; `token` is the one here, `cursor` the input after it, and `next` the
;; token-input after this one, or #f if the parser hasn't been there yet. `depth` is how many brackets
;; are open after this token, and `defines` are the #defines that wait for the end of the declaration. `ends?` says if the
;; bracket that was opened last at depth 0 is the end of the declaration when it's closed.
(defstruct token-input (token cursor place depth defines ends? next)
  final: #t)

(instance Stream (self token-input)
  ((peek)     self.token)
  ((advance)  (Stream (advance self)))
  ((xoff)     (: (location-xoff (Token-start self.token)) :fixnum))
  ((location) (: (Token-start self.token) location)))

(def (advance (self : token-input))
  => token-input
  (:- (or self.next
          (let (next (if (eq? (Token-type self.token) 'eof)
                       self
                       (settle (read-next self) self.token self.depth self.defines self.ends?)))
            (set! self.next next)
            next))
      token-input))

(def (read-token cursor previous-end place)
  => token-input
  (let ((values result rest)
        (with-catch
         (lambda (e)
           (raise (if (ParsecError? e)
                    (error-at (in-file (ParsecError-location e) place) (Error-message e))
                    e)))
         (cut parse/rest (next-token previous-end) cursor user: place)))
    (with ([tok . place] result)
      (make-token-input tok rest place 0 [] #t #f))))

(def (read-next (input : token-input))
  => token-input
  (read-token input.cursor (Token-end input.token) input.place))

;; A #define can be anywhere, such as in an enum with the same names. The grammar only gets it between
;; declarations: one that is in the middle of something waits until after the next `;` that isn't in brackets.
;; A `}` is the end too, of a function or extern "C", but not of a struct: its name can follow.
;; `previous` is the token before `input`, or #f, and `depth`, `defines` and `ends?` are as after that one.
(def (settle (input : token-input) previous (depth : :fixnum) defines ends?)
  => token-input
  (let* ((input (skip-attributes input))
         (tok input.token)
         (between? (and (fx= depth 0)
                        (or (not previous)
                            (eq? (Token-type previous) 'define)
                            (eq? (Token-value previous) '|;|)
                            (and ends? (eq? (Token-value previous) '|}|))))))
    (cond
     ((not (eq? (Token-type tok) 'define))
      (let (emit? (and (pair? defines)
                       (or (eq? (Token-type tok) 'eof)
                           (and (fx= depth 0) previous (eq? (Token-value previous) '|;|)))))
        (set! input.depth (depth-after tok depth))
        (set! input.ends?
          (if (and (fx= depth 0) (eq? (Token-value tok) '|{|))
            (or (not previous) (eq? (Token-type previous) 'string) (and (memq (Token-value previous) '(|)| |;|)) #t))
            ends?))
        (set! input.defines (if emit? [] defines))
        (if emit?
          (foldl (lambda (define next) (make-token-input define #f #f 0 [] #t next)) input defines)
          input)))
     (between?
      (set! input.defines defines)
      input)
     (else
      (settle (read-next input) previous depth [tok . defines] ends?)))))

(def (depth-after (tok : Token) (depth : :fixnum))
  => :fixnum
  (if (eq? tok.type 'punctuator)
    (case tok.value
      ((|(| |[| |{|) (fx1+ depth))
      ((|)| |]| |}|) (fx1- depth))
      (else depth))
    depth))

;; Attributes can be nearly anywhere, and few of them matter here. So these aren't tokens for the grammar:
;; __attribute__((...)), [[...]], __declspec(...), and __extension__. In C, there's no other
;; way to have two [ next to each other. What was Found in them is in the token after them.
(def (skip-attributes (input : token-input) (found []))
  => token-input
  (let (tok input.token)
    (def (skip input (depth : :fixnum) standard?)
      (let ((values after more) (scan-attributes input depth standard?))
        (skip-attributes (without-previous after tok) (append found more))))
    (case (Token-value tok)
      ((__extension__)
       (skip-attributes (without-previous (read-next input) tok) found))
      ((__attribute__ __attribute __declspec)
       (skip (read-next input) 0 #f))
      (else
       (cond
        ((and (eq? (Token-value tok) '|[|) (eq? (Token-value (token-input-token (read-next input))) '|[|))
         (skip input 0 #t))
        (else
         (when (memq (Token-value tok) '(_Alignas alignas))
           (note-found! (make-Found '_Alignas (Token-start tok) #f #f)))
         (unless (null? found)
           (set! (Token-attributes tok) found))
         input))))))

;; the end of the token before is the one before the attribute
(def (without-previous (input : token-input) (skipped : Token))
  => token-input
  (set! (Token-previous-end input.token) skipped.previous-end)
  input)

;; An attribute that changes what a program does. `name` is packed, aligned or _Alignas, or the word that was there for others.
;; `standard?` is for [[ ]]. `arguments` is the input after the `(`, or #f.
(defstruct Found (name start standard? arguments) final: #t)

(def attribute-words
  (list->hash-table-eq
   (append-map (lambda (name)
                 (let (str (symbol->string name))
                   [(cons name name) (cons (string->symbol (string-append "__" str "__")) name)]))
               '(packed aligned vector_size constructor destructor cleanup mode ms_struct scalar_storage_order))))

;; When this is a box, all that are Found in the input go in its list
(def found-attributes (make-parameter #f))
(def (note-found! found)
  (let (b (found-attributes))
    (when b (set-box! b (cons found (unbox b))))))

;; The input after the bracket that closes the first one, and what is Found before it. The attributes are within two brackets, and
;; in [[ ]] they're those of gnu::
(def (scan-attributes input depth standard?)
  (let loop ((input input) (depth depth) (previous #f) (found []))
    (using (input :- token-input)
      (let* ((tok input.token) (value (Token-value tok)) (depth (depth-after tok depth)))
        (cond
         ((eq? (Token-type tok) 'eof) (values input (reverse found)))
         ((fx= depth 0) (values (read-next input) (reverse found)))
         (else
          (let* ((next (read-next input))
                 (word (and (fx= depth 2) (eq? (Token-type tok) 'name)
                            (memq previous (if standard? '(gnu) '(|(| |,|)))
                            (hash-get attribute-words value)))
                 (this (and word
                            (make-Found word (Token-start tok) standard?
                                        (and (eq? (Token-value (token-input-token next)) '|(|) (read-next next))))))
            (when this (note-found! this))
            (loop next depth
                  (if (eq? value '|::|) (and (memq previous '(gnu __gnu__)) 'gnu) value)
                  (if this [this . found] found)))))))))

;; The tokens of `input`, which is a string or an input port
(def (open-c input)
  => token-input
  (settle (read-token input #f #f) #f 0 [] #t))
