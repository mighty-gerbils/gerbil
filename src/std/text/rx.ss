;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Regular expressions with linear matching by default
;;;
;;; Thompson automaton with lazy deterministic transitions for predicates and
;;; a Pike VM for captures. Both machines step by Unicode scalar in text mode
;;; and by byte in binary mode. Positions are always byte offsets.
;;; Lookaround doesn't backtrack either: each lookahead and lookbehind is a
;;; pattern of its own, run once over the subject to find where it holds. Only
;;; patterns that have one pay for it.
;;; Backreferences in general do need backtracking. Who asks for them gets a
;;; matcher of their own, which counts its steps and gives up with an error.
(import :std/error)
(export compile-rx rx? rx-source rx-groups rx-match? rx-match rx-search
        rx-match-all rx-search-all rx-replace rx-replace-all rx-split rx-quote
        rx-match-octets? rx-match-octets rx-state-count
        rx-match-here rx-match-octets-here rx-match-characters-here
        RxLimitExceeded RxLimitExceeded? rx-limit-exceeded?)

;; a search with backreferences took more steps than it may: whether there is a match isn't known
(deferror-class RxLimitExceeded () rx-limit-exceeded?)
(defraise/context (raise-rx-limit-exceeded where message irritants ...)
  (RxLimitExceeded message irritants: [irritants ...]))

;;; Syntax tree
;; ['set bits ranges negated?]   direct membership up to 255, ranges above
;; ['cat node ...]       ['alt node ...]
;; ['rep node min max greedy?]   max #f: no limit
;; ['group n node]       the nth capturing group, 0 the whole match
;; ['assert kind]        kind: 'bot 'eot 'bol 'eol 'word 'not-word
;; ['look look negated?] lookahead or lookbehind
;; ['ref n flags]        what group n matched; `expand-refs` leaves only those that need backtracking
;; ['empty]

(def caseless-flag 1)
(def dotall-flag 2)
(def multiline-flag 4)
;; the pattern's characters are bytes, as Go's binaryregexp: no UTF-8
(def bytes-flag 8)

(def (flag? flags flag) (fx= (fxand flags flag) flag))

;; A lookahead or lookbehind: the pattern inside, and once something needs it, its number and its
;; own automaton, which reads the subject backwards for a lookahead (see `compile-look!`).
(defstruct look
  ((tree    :- :t)
   (ahead?  :- :boolean)
   (number  :- :t)
   (machine :- :t))
  final: #t)

(def (make-set) (make-u8vector 256 0))

(def (set-add! (set : :u8vector) (lo : :fixnum) (hi : :fixnum))
  (let loop ((b lo))
    (when (fx<= b hi)
      (u8vector-set! set b 1)
      (loop (fx+ b 1)))))

(def (set-has? (set : :u8vector) (b : :fixnum))
  (fx= (u8vector-ref set b) 1))

(def (set-union! (set : :u8vector) (other : :u8vector))
  (let loop ((b 0))
    (when (fx< b 256)
      (when (set-has? other b) (u8vector-set! set b 1))
      (loop (fx+ b 1)))))

;; the other case of each ASCII letter in the set; with `latin1?`, of Latin-1's letters too
(def (set-fold-case! (set : :u8vector) (latin1? #f))
  (def (fold! lo hi)
    (let loop ((b lo))
      (when (fx<= b hi)
        (when (and (not (fx= b #xD7))
                   (or (set-has? set b) (set-has? set (fx+ b 32))))
          (u8vector-set! set b 1)
          (u8vector-set! set (fx+ b 32) 1))
        (loop (fx+ b 1)))))
  (fold! 65 90)
  (when latin1? (fold! #xC0 #xDE)))

;; Keep the common case a table lookup. Negation is folded into the table
;; for the first 256 codes, and applied after range membership for the rest.
(defstruct class
  ((set      :- :u8vector)
   (ranges   :- (List (Pair :fixnum :fixnum)))
   (negated? :- :boolean))
  final: #t)

(def (class-node (c : class) flags)
  (let (set c.set)
    (when (flag? flags caseless-flag)
      (set-fold-case! set (flag? flags bytes-flag)))
    (when c.negated?
      (let loop ((i 0))
        (when (fx< i 256)
          (u8vector-set! set i (fx- 1 (u8vector-ref set i)))
          (loop (fx+ i 1)))))
    ['set set c.ranges c.negated?]))

(def (char-node (code : :fixnum) flags)
  (let (set (make-set))
    (cond
     ((fx< code 256)
      (set-add! set code code)
      (class-node (make-class set [] #f) flags))
     ((flag? flags bytes-flag)
      (raise-bad-argument compile-rx "a byte, up to 255" code))
     (else ['set set [(cons code code)] #f]))))

(def (ascii-class ranges negated?)
  (let (set (make-set))
    (for-each (lambda (r) (set-add! set (car r) (cdr r))) ranges)
    (make-class set [] negated?)))

(def digit-ranges '((48 . 57)))
(def word-ranges '((48 . 57) (65 . 90) (97 . 122) (95 . 95)))
(def space-ranges '((9 . 10) (12 . 13) (32 . 32)))

(def posix-classes
  '(("alnum" (48 . 57) (65 . 90) (97 . 122))
    ("alpha" (65 . 90) (97 . 122))
    ("ascii" (0 . 127))
    ("blank" (9 . 9) (32 . 32))
    ("cntrl" (0 . 31) (127 . 127))
    ("digit" (48 . 57))
    ("graph" (33 . 126))
    ("lower" (97 . 122))
    ("print" (32 . 126))
    ("punct" (33 . 47) (58 . 64) (91 . 96) (123 . 126))
    ("space" (9 . 13) (32 . 32))
    ("upper" (65 . 90))
    ("word" (48 . 57) (65 . 90) (97 . 122) (95 . 95))
    ("xdigit" (48 . 57) (65 . 70) (97 . 102))))

;;; Parser
;; any-refs?: a backreference may be to any group
(def (parse-rx (str : :string) (flags : :fixnum) (any-refs? #f))
  (def size (string-length str))
  (def i 0)
  (def groups 0)
  (def open-groups [])
  (def bytes? (flag? flags bytes-flag))
  (def looking? #f)                     ; inside lookaround
  (def refs? #f)
  (def (fail what)
    (raise-bad-argument compile-rx what str i))
  (def (peek (k 0))
    (let (j (fx+ i k))
      (and (fx< j size) (string-ref str j))))
  (def (next!)
    (unless (fx< i size) (fail "more pattern"))
    (let (c (string-ref str i))
      (set! i (fx+ i 1))
      c))
  (def (eat? c)
    (and (eqv? (peek) c) (begin (set! i (fx+ i 1)) #t)))
  (def (expect! c)
    (unless (eat? c) (fail (string #\" c #\"))))

  (def (hex-value!)
    (if (eat? #\{)
      (let loop ((n 0))
        (when (fx> n #x10ffff) (fail "a Unicode code point"))
        (if (eat? #\})
          n
          (loop (fx+ (fx* n 16) (hex-digit! (next!))))))
      (let* ((a (hex-digit! (next!))) (b (hex-digit! (next!))))
        (fx+ (fx* a 16) b))))
  (def (hex-digit! c)
    (or (string->number (string c) 16) (fail "a hexadecimal digit")))

  (def (octal-value! first)
    (let loop ((n (fx- (char->integer first) 48)) (k 1))
      (let (c (peek))
        (if (and (fx< k 3) c (char<=? #\0 c #\7))
          (begin (next!) (loop (fx+ (fx* n 8) (fx- (char->integer c) 48)) (fx+ k 1)))
          n))))

  ;; after a backslash: a character code, a class or an assertion, as [kind value]
  (def (escape!)
    (let (c (next!))
      (case c
        ((#\d) ['class (ascii-class digit-ranges #f)])
        ((#\D) ['class (ascii-class digit-ranges #t)])
        ((#\w) ['class (ascii-class word-ranges #f)])
        ((#\W) ['class (ascii-class word-ranges #t)])
        ((#\s) ['class (ascii-class space-ranges #f)])
        ((#\S) ['class (ascii-class space-ranges #t)])
        ((#\b) ['assert 'word])
        ((#\B) ['assert 'not-word])
        ((#\A) ['assert 'bot])
        ((#\z #\Z) ['assert 'eot])
        ((#\n) ['char 10])
        ((#\r) ['char 13])
        ((#\t) ['char 9])
        ((#\f) ['char 12])
        ((#\v) ['char 11])
        ((#\a) ['char 7])
        ((#\e) ['char 27])
        ((#\x) ['char (hex-value!)])
        ((#\0) ['char (octal-value! c)])
        ;; one digit is a backreference, two or three a character
        ((#\1 #\2 #\3 #\4 #\5 #\6 #\7 #\8 #\9)
         (let (d (peek))
           (if (and d (char<=? #\0 d #\7) (char<=? c #\7))
             ['char (octal-value! c)]
             ['ref (fx- (char->integer c) 48)])))
        ((#\Q) ['quote (quoted!)])
        (else
         (if (or (char-alphabetic? c) (char-numeric? c))
           (fail (string-append "a known escape, not \\" (string c)))
           ['char (char->integer c)])))))

  ;; \Q...\E: the characters up to \E or the end
  (def (quoted!)
    (let loop ((chars []))
      (cond
       ((fx>= i size) (reverse chars))
       ((and (eqv? (peek) #\\) (eqv? (peek 1) #\E)) (set! i (fx+ i 2)) (reverse chars))
       (else (loop (cons (char->integer (next!)) chars))))))

  ;; a character of a class: its code, or a class for \d and the like
  (def (class-member!)
    (let (c (next!))
      (if (eqv? c #\\)
        (with ([kind value] (escape!))
          (case kind
            ((char) value)
            ((class) value)
            ((assert) (if (eq? value 'word) 8 (fail "a class member")))
            (else (fail "a class member"))))
        (char->integer c))))

  (def (class!)
    (let* ((negated? (eat? #\^))
           (set (make-set))
           (ranges []))
      (def (add-range! lo hi)
        (when (fx> lo hi) (fail "a range in order"))
        (when (and bytes? (fx> hi 255)) (fail "a byte, up to \\xff"))
        (when (fx< lo 256) (set-add! set lo (fxmin hi 255)))
        (when (fx>= hi 256)
          (set! ranges (cons (cons (fxmax 256 lo) hi) ranges))))
      ;; Embedded classes are ASCII shorthands or their complements.
      (def (add-class! (c : class))
        (if c.negated?
          (let loop ((b 0))
            (if (fx< b 256)
              (begin
                (unless (set-has? c.set b) (u8vector-set! set b 1))
                (loop (fx+ b 1)))
              (unless bytes? (add-range! 256 #x10ffff))))
          (set-union! set c.set)))
      (let loop ((first? #t))
        (cond
         ((and (not first?) (eat? #\])) (make-class set ranges negated?))
         ((and (eqv? (peek) #\[) (eqv? (peek 1) #\:))
          (let* ((end (or (string-index-from str #\] i) (fail "\":]\"")))
                 (name (substring str (fx+ i 2) (fx- end 1)))
                 (negate? (and (fx> (string-length name) 0) (eqv? (string-ref name 0) #\^)))
                 (name (if negate? (substring name 1 (string-length name)) name))
                 (ranges (or (assoc name posix-classes) (fail "a POSIX class"))))
            (set! i (fx+ end 1))
            (add-class! (ascii-class (cdr ranges) negate?))
            (loop #f)))
         (else
          (let (lo (class-member!))
            (cond
             ((class? lo) (add-class! lo))
             ((and (eqv? (peek) #\-) (peek 1) (not (eqv? (peek 1) #\])))
              (next!)
              (let (hi (class-member!))
                (if (class? hi) (fail "a range's end") (add-range! lo hi))))
             (else (add-range! lo lo)))
            (loop #f)))))))

  (def (string-index-from str c start)
    (let loop ((j start))
      (cond ((fx>= j size) #f)
            ((and (eqv? (string-ref str j) c) (fx> j (fx+ start 2))) j)
            (else (loop (fx+ j 1))))))

  ;; {n}, {n,} or {n,m}: [min max], or #f and nothing read if it isn't one
  (def (counted!)
    (let ((start i))
      (def (number!)
        (let loop ((n #f))
          (let (c (peek))
            (if (and c (char-numeric? c))
              (begin (next!) (loop (fx+ (fx* (or n 0) 10) (fx- (char->integer c) 48))))
              n))))
      (next!)
      (let* ((lo (number!))
             (comma? (eat? #\,))
             (hi (if comma? (number!) lo)))
        (if (and lo (eat? #\}))
          [lo hi]
          (begin (set! i start) #f)))))

  (def (quantified! node)
    (let loop ((node node))
      (let* ((c (peek))
             (bounds (case c
                       ((#\*) (next!) [0 #f])
                       ((#\+) (next!) [1 #f])
                       ((#\?) (next!) [0 1])
                       ((#\{) (counted!))
                       (else #f))))
        (if bounds
          (with ([lo hi] bounds)
            (when (and hi (fx> lo hi)) (fail "a count in order"))
            (when (fx> (or hi lo) max-count) (fail (string-append "a count up to " (number->string max-count))))
            ;; lazy takes as little as it can; possessive is greedy here, nothing backtracks
            (let (greedy? (not (eat? #\?)))
              (when greedy? (eat? #\+))
              (loop ['rep node lo hi greedy?])))
          node))))

  ;; (?flags) or (?flags:...): the flags, and #t if a group follows
  (def (group-flags! flags)
    (let loop ((flags flags) (on? #t))
      (let (c (next!))
        (def (with-flag f)
          (loop (if on? (fxior flags f) (fxand flags (fxnot f))) on?))
        (case c
          ((#\i) (with-flag caseless-flag))
          ((#\s) (with-flag dotall-flag))
          ((#\m) (with-flag multiline-flag))
          ((#\U) (loop flags on?))
          ((#\-) (loop flags #f))
          ((#\)) (values flags #f))
          ((#\:) (values flags #t))
          (else (fail "a group RE2 knows"))))))

  ;; what a lookahead or lookbehind holds, after its opening
  (def (look! ahead? negated? flags)
    (let (outer? looking?)
      (set! looking? #t)
      (let (tree (alternation! flags))
        (expect! #\))
        (set! looking? outer?)
        ['look (make-look tree ahead? #f #f) negated?])))

  (def (group! flags)
    (cond
     ((eat? #\?)
      (cond
       ((eat? #\=) (look! #t #f flags))
       ((eat? #\!) (look! #t #t flags))
       ((and (eqv? (peek) #\<) (memv (peek 1) '(#\= #\!)))
        (next!)
        (look! #f (eqv? (next!) #\!) flags))
       ((or (eqv? (peek) #\<) (and (eqv? (peek) #\P) (eqv? (peek 1) #\<)))
        (when (eqv? (peek) #\P) (next!))
        (next!)
        (let loop () (unless (eqv? (next!) #\>) (loop)))
        (capture! flags))
       (else
        (let-values (((inner group?) (group-flags! flags)))
          (if group?
            (begin0 (alternation! inner) (expect! #\)))
            ['flags inner])))))
     (else (capture! flags))))

  (def (capture! flags)
    (when looking? (fail "a group that doesn't capture, (?:...), inside lookaround"))
    (set! groups (fx+ groups 1))
    (let (n groups)
      (set! open-groups (cons n open-groups))
      (begin0 ['group n (alternation! flags)]
        (expect! #\))
        (set! open-groups (cdr open-groups)))))

  (def (atom! flags)
    (let (c (next!))
      (case c
        ((#\() (group! flags))
        ((#\[) (class-node (class!) flags))
        ((#\.)
         (class-node (ascii-class (if (flag? flags dotall-flag) '() '((10 . 10))) #t)
                     (fxand flags bytes-flag)))
        ((#\^) ['assert (if (fx= (fxand flags multiline-flag) 0) 'bot 'bol)])
        ((#\$) ['assert (if (fx= (fxand flags multiline-flag) 0) 'eot 'eol)])
        ((#\\)
         (with ([kind value] (escape!))
           (case kind
             ((char) (char-node value flags))
             ((class) (class-node value flags))
             ((assert) ['assert value])
             ((ref)
              (when looking? (fail "no backreference inside lookaround"))
              (unless (and (fx<= value groups) (not (memv value open-groups)))
                (fail "a backreference to a completed group before it"))
              (set! refs? #t)
              ['ref value flags])
             ((quote) (cons 'cat (map (cut char-node <> flags) value))))))
        ((#\* #\+ #\?) (fail "something to repeat"))
        (else (char-node (char->integer c) flags)))))

  (def (sequence! flags)
    (let loop ((nodes []) (flags flags))
      (let (c (peek))
        (if (or (not c) (eqv? c #\|) (eqv? c #\)))
          (values (cons 'cat (reverse nodes)) flags)
          (let (node (atom! flags))
            (if (eq? (car node) 'flags)
              (loop nodes (cadr node))
              (loop (cons (quantified! node) nodes) flags)))))))

  (def (alternation! flags)
    (let loop ((branches []) (flags flags))
      (let-values (((node flags) (sequence! flags)))
        (if (eat? #\|)
          (loop (cons node branches) flags)
          (cons 'alt (reverse (cons node branches)))))))

  (let (tree (alternation! flags))
    (when (fx< i size) (fail "a balanced \")\""))
    (values (if refs? (expand-refs tree str any-refs?) tree) groups)))

;;; Backreferences
;; What a backreference matches depends on the subject, which no automaton can follow; but if its
;; group can only match a few texts, such as a quote or a tag's name out of a list, what follows
;; the group is compiled once for each: (['"])x\1 is as (?:(')x'|(")x"). Texts in the order the
;; group prefers them, so the match is the one Perl finds.
(def max-texts 64)
(def max-text 256)

(def (append-map f lst) (apply append (map f lst)))

;; the texts a node matches, each a list of codes, or #f: they are too many, or can't be listed
(def (node-texts node)
  (def (few texts) (and (fx<= (length texts) max-texts) texts))
  (def (both a b) (few (foldr (lambda (x out) (foldr (lambda (y out) (cons (append x y) out)) out b)) [] a)))
  (def (without-doubles texts)
    (let loop ((rest texts) (out []))
      (cond ((null? rest) (reverse out))
            ((member (car rest) out) (loop (cdr rest) out))
            (else (loop (cdr rest) (cons (car rest) out))))))
  (let (texts
        (case (car node)
          ((empty) [[]])
          ((set)
           (with (['set set ranges negated?] node)
             (and (not negated?)
                  (let loop ((b 255) (out (append-map (lambda (r) (if (fx> (fx- (cdr r) (car r)) max-texts) (iota (fx+ max-texts 1)) (iota (fx+ 1 (fx- (cdr r) (car r))) (car r)))) ranges)))
                    (if (fx< b 0) (few (map list out)) (loop (fx- b 1) (if (set-has? set b) (cons b out) out)))))))
          ((cat)
           (let loop ((rest (cdr node)) (texts [[]]))
             (if (or (not texts) (null? rest)) texts
               (let (more (node-texts (car rest))) (loop (cdr rest) (and more (both texts more)))))))
          ((alt)
           (let (all (map node-texts (cdr node))) (and (andmap values all) (few (append-map values all)))))
          ((rep)
           (with (['rep x lo hi greedy?] node)
             (let (once (and hi (fx<= hi max-text) (node-texts x)))
               (and once
                    (let more ((k 0))      ; the texts of k repetitions or more
                      (let* ((next (if (fx< k hi) (more (fx+ k 1)) []))
                             (longer (and next (if (fx< k hi) (both once next) [])))
                             (here (if (fx>= k lo) [[]] [])))
                        (and longer (few (if greedy? (append longer here) (append here longer))))))))))
          (else #f)))
    (and texts (andmap (lambda (t) (fx<= (length t) max-text)) texts) (few (without-doubles texts)))))

;; any?: what can't be expanded stays as it is
(def (expand-refs tree source any?)
  (def (fail n)
    (raise-bad-argument compile-rx "a backreference only to a group that can match no more than a few short texts, before it in the same group" source n))
  ;; Overlapping references can multiply the tree before the NFA emitter
  ;; sees it. Bound the work of copying branches and materializing literals.
  (def remaining max-instructions)
  (def (charge! n)
    (set! remaining (fx- remaining n))
    (when (fxnegative? remaining)
      (raise-bad-argument compile-rx "a smaller backreference expansion" source)))
  (def (text-node codes flags)
    (charge! (fx+ 1 (length codes)))
    (cons 'cat (map (cut char-node <> flags) codes)))
  (def (refers? node n)
    (case (car node)
      ((ref) (fx= (cadr node) n))
      ((cat alt) (ormap (cut refers? <> n) (cdr node)))
      ((rep) (refers? (cadr node) n))
      ((group) (refers? (caddr node) n))
      (else #f)))
  ;; Include the last use of every capture opened before the end of
  ;; the current span. In (a)(b)\1\2 the second capture crosses \1.
  ;; The suffix after that span can be compiled once for all alternatives.
  (def (last-use nodes n)
    (if (fx> n 9) 0
      (let loop ((rest nodes) (k 1) (last 0))
        (if (null? rest) last
          (loop (cdr rest) (fx+ k 1) (if (refers? (car rest) n) k last))))))
  (def (split-span nodes count)
    (let loop ((rest nodes) (left count) (inside []))
      (if (fxzero? left)
        (values (reverse inside) rest)
        (let* ((node (car rest))
               (more (if (eq? (car node) 'group) (last-use (cdr rest) (cadr node)) 0)))
          (loop (cdr rest) (max (fx- left 1) more) (cons node inside))))))
  (def (instead node n codes)           ; the references to group n in the node, as this text
    (charge! 1)
    (case (car node)
      ((ref) (if (fx= (cadr node) n) (text-node codes (caddr node)) node))
      ((cat alt) (cons (car node) (map (cut instead <> n codes) (cdr node))))
      ((rep) (cons* 'rep (instead (cadr node) n codes) (cddr node)))
      ((group) ['group (cadr node) (instead (caddr node) n codes)])
      (else node)))
  (def (sequence nodes)                 ; the nodes of a 'cat, as others
    (if (null? nodes) []
      (let* ((node (car nodes))
             (rest (cdr nodes))
             (n (and (eq? (car node) 'group) (cadr node)))
             (count (if n (last-use rest n) 0))
             (texts (and (fxpositive? count) (node-texts (caddr node)))))
        (if texts
          (let-values (((inside after) (split-span rest count)))
            (def (branch codes)
              (let (body (map (cut instead <> n codes) inside))
                (cons* 'cat ['group n (text-node codes 0)] (sequence body))))
            (cons (cons 'alt (map branch texts)) (sequence after)))
          (cons (expand node) (sequence rest))))))
  (def (expand node)
    (case (car node)
      ((ref) (if any? node (fail (cadr node))))
      ((cat) (cons 'cat (sequence (cdr node))))
      ((alt) (cons 'alt (map expand (cdr node))))
      ((rep) (cons* 'rep (expand (cadr node)) (cddr node)))
      ((group) ['group (cadr node) (expand (caddr node))])
      (else node)))
  (expand tree))

;;; Automaton: a vector of instructions
;; #(set bits next ranges negated?) #(split a b) #(assert kind next) #(save slot next) #(match)
;; #(peek bits next ranges negated? no?): the next character is one of the set (no?: isn't)
;; #(look mask next no?): the lookaround of that bit holds here (no?: doesn't)
;; #(ref n next flags): what group n matched comes again; only `backtrack` knows it
;; A split prefers a: what a match with groups takes first.
(def max-instructions 100000)
(def max-count 10000)
;; A transition key packs the scalar (or end marker) and the lookaround
;; bits into one fixnum, including its sign bit.
(def max-looks (- (+ 1 (integer-length (##greatest-fixnum))) 21))

;; the same pattern for a subject read from its end
(def (backwards node)
  (case (car node)
    ((cat) (cons 'cat (reverse (map backwards (cdr node)))))
    ((alt) (cons 'alt (map backwards (cdr node))))
    ((rep) (cons* 'rep (backwards (cadr node)) (cddr node)))
    ((assert) ['assert (case (cadr node) ((bot) 'eot) ((eot) 'bot) ((bol) 'eol) ((eol) 'bol) (else (cadr node)))])
    (else node)))

;; the one character a lookaround asks for, as its 'set node, or #f
(def (single node)
  (case (car node)
    ((set) node)
    ((cat alt) (and (pair? (cdr node)) (null? (cddr node)) (single (cadr node))))
    (else #f)))

;; number-look!: (lambda (look)), gives a lookaround its number and automaton; backwards?: the subject is read from its end
(def (compile-nfa tree number-look! (backwards? #f))
  (def code [])
  (def count 0)
  (def (emit! instruction)
    (set! code (cons instruction code))
    (set! count (fx+ count 1))
    (when (fx> count max-instructions)
      (raise-bad-argument compile-rx "a smaller pattern" count))
    (fx- count 1))
  ;; the entry of `node`, which goes on to `next`
  (def (compile node next)
    (case (car node)
      ((set) (emit! (vector 'set (cadr node) next (caddr node) (cadddr node))))
      ((cat) (let loop ((nodes (reverse (cdr node))) (next next))
               (if (null? nodes) next (loop (cdr nodes) (compile (car nodes) next)))))
      ((alt) (let (entries (map (cut compile <> next) (cdr node)))
               (let fold ((rest (reverse entries)) (acc #f))
                 (cond ((null? rest) acc)
                       ((not acc) (fold (cdr rest) (car rest)))
                       (else (fold (cdr rest) (emit! (vector 'split (car rest) acc))))))))
      ((assert) (emit! (vector 'assert (cadr node) next)))
      ((look)
       (with (['look this negated?] node)
         (let* ((this (:- this look)) (set (and (not (eq? this.ahead? backwards?)) (single this.tree))))
           (if set                      ; only what is read next: no more than \b costs
             (emit! (vector 'peek (cadr set) next (caddr set) (cadddr set) negated?))
             (emit! (vector 'look (fxarithmetic-shift-left 1 (number-look! this)) next negated?))))))
      ((ref) (emit! (vector 'ref (cadr node) next (caddr node))))
      ((empty) next)
      ((group) (with (['group n x] node)
                 (let* ((close (emit! (vector 'save (fx+ (fx* 2 n) 1) next)))
                        (body (compile x close)))
                   (emit! (vector 'save (fx* 2 n) body)))))
      ((rep) (with (['rep x lo hi greedy?] node) (compile-repeat x lo hi greedy? next)))))
  (def (choice greedy? more done)
    (if greedy? (vector 'split more done) (vector 'split done more)))
  (def (compile-repeat x lo hi greedy? next)
    (let (tail
          (if hi
            (let loop ((k (fx- hi lo)) (tail next))
              (if (fx= k 0)
                tail
                (loop (fx- k 1) (emit! (choice greedy? (compile x tail) next)))))
            (let* ((split (choice greedy? #f next))
                   (pc (emit! split)))
              (vector-set! split (if greedy? 1 2) (compile x pc))
              pc)))
      (let loop ((k lo) (tail tail))
        (if (fx= k 0) tail (loop (fx- k 1) (compile x tail))))))
  (let* ((done (emit! (vector 'match)))
         (start (compile ['group 0 tree] done)))
    (values (list->vector (reverse code)) start)))

;; Code points above 255 only occur in text mode.
(def (in-ranges? ranges (code : :fixnum))
  => :boolean
  (let loop ((rest ranges))
    (and (pair? rest)
         (let (r (car rest))
           (or (fx<= (car r) code (cdr r)) (loop (cdr rest)))))))

(defrule (accepts? ins b)
  (if (fx< b 256)
    (set-has? (:- (vector-ref ins 1) :u8vector) b)
    (not (eq? (in-ranges? (vector-ref ins 3) b) (vector-ref ins 4)))))

;;; Deterministic states, made on demand
;; `pcs` the instructions the state is at (sets, matches and asserts still to be decided),
;; `before` the kind of byte before it: 0 none, 1 newline, 2 word, 3 other.
;; `next` caches a state or #t for a match, with #f for a miss. In text
;; mode the upper half is free for (code . result) pairs. A collision
;; replaces one pair and the reader always checks its full code point.
(defstruct dstate
  ((pcs    :- (List :fixnum))
   (before :- :fixnum)
   (next   :- :vector)
   (end    :- :t))
  final: #t)

(defstruct rx
  ((source   :- :string)
   (binary?  :- :boolean)
   (code     :- :vector)
   (start    :- :fixnum)
   (groups   :- :fixnum)
   (states   :- HashTable)
   ;; what a search begins with, by the kind of byte before its start (0: the text begins there);
   ;; #f until it's needed
   (initial  :- :vector)
   (captures :- :vector)
   ;; as `captures`, for a match that has to begin at the start
   (here     :- :t)
   (mutex    :- :mutex)
   ;; closure's marks, one per instruction, and the current one; used under the mutex
   (marks    :- :vector)
   (mark     :- :fixnum)
   ;; its lookarounds in the order they are worked out in, those inside another first; #f: none,
   ;; the ordinary searches do
   (looks    :- :t)
   ;; how many steps a search may take that has to backtrack; #f: none does
   (limit    :- :t))
  final: #t)

(def max-states 10000)

(def (byte-kind (b : :fixnum))
  (cond ((fx= b 10) 1)
        ((or (fx<= 48 b 57) (fx<= 65 b 90) (fx<= 97 b 122) (fx= b 95)) 2)
        (else 3)))

;; does an assertion hold between a byte of kind `before` and `after` (a byte, or #f at the end)
(def (assert-holds? kind (before : :fixnum) after)
  (case kind
    ((bot) (fx= before 0))
    ((eot) (not after))
    ((bol) (fx<= before 1))
    ((eol) (or (not after) (fx= after 10)))
    ((word) (not (eq? (fx= before 2) (and after (fx= (byte-kind after) 2)))))
    ((not-word) (eq? (fx= before 2) (and after (fx= (byte-kind after) 2))))
    (else #f)))

;; is the next character (#f at the end) what a 'peek asks for
(def (peek-holds? (ins :- :vector) after)
  (if (and after (let (b (:- after :fixnum)) (accepts? ins b)))
    (not (vector-ref ins 5))
    (vector-ref ins 5)))
;; bits: the lookarounds that hold here
(def (look-holds? (ins :- :vector) (bits :- :fixnum))
  (eq? (fx= 0 (fxand bits (vector-ref ins 1))) (vector-ref ins 3)))

;; The instructions reached from `pcs` without reading: splits are followed, and asserts too if
;; `decide?`, between `before` and `after`. A sorted list. Called under the mutex.
(def (closure (re :- rx) (pcs :- (List :fixnum)) decide? (before :- :fixnum) after (bits :- :fixnum := 0))
  => (:- (List :fixnum))
  (let* ((code re.code)
         (marks re.marks)
         (mark (fx+ re.mark 1))
         (out []))
    (set! re.mark mark)
    (let visit ((pcs pcs :- (List :fixnum)))
      (when (pair? pcs)
        (let (pc (:- (car pcs) :fixnum))
          (unless (fx= (:- (##vector-ref marks pc) :fixnum) mark)
            (##vector-set! marks pc mark)
            (let (ins (:- (vector-ref code pc) :vector))
              (case (vector-ref ins 0)
                ((split) (visit [(vector-ref ins 1) (vector-ref ins 2)]))
                ((save) (visit [(vector-ref ins 2)]))
                ((assert)
                 (if decide?
                   (when (assert-holds? (vector-ref ins 1) before after)
                     (visit [(vector-ref ins 2)]))
                   (set! out (cons pc out))))
                ((peek)
                 (if decide?
                   (when (peek-holds? ins after) (visit [(vector-ref ins 2)]))
                   (set! out (cons pc out))))
                ((look)
                 (if decide?
                   (when (look-holds? ins bits) (visit [(vector-ref ins 2)]))
                   (set! out (cons pc out))))
                (else (set! out (cons pc out))))))
          (visit (cdr pcs)))))
    (sort-fixnums out)))

(def (sort-fixnums lst)
  (def (merge a b)
    (cond ((null? a) b)
          ((null? b) a)
          ((fx< (car b) (car a)) (cons (car b) (merge a (cdr b))))
          (else (cons (car a) (merge (cdr a) b)))))
  (let split ((lst lst))
    (if (or (null? lst) (null? (cdr lst)))
      lst
      (let loop ((rest lst) (a []) (b []))
        (if (null? rest)
          (merge (split a) (split b))
          (loop (cdr rest) (cons (car rest) b) a))))))

(def (has-op? (code :- :vector) (pcs :- (List :fixnum)) op)
  => :boolean
  (let loop ((pcs pcs :- (List :fixnum)))
    => :boolean
    (and (pair? pcs)
         (or (eq? (vector-ref (:- (vector-ref code (car pcs)) :vector) 0) op)
             (loop (cdr pcs))))))

(def (has-match? (code :- :vector) (pcs :- (List :fixnum)))
  => :boolean
  (has-op? code pcs 'match))

(def (has-assert? (code :- :vector) (pcs :- (List :fixnum)))
  => :boolean
  (or (has-op? code pcs 'assert)
      ;; an assert may follow these
      (has-op? code pcs 'peek)
      (has-op? code pcs 'look)))

(def (cache-state! (re :- rx) key state)
  (let (states re.states)
    (when (fx>= (states.length) max-states)
      (states.clear!)
      (vector-fill! re.initial #f)
      (vector-fill! re.captures #f)
      (set! re.here #f))
    (states.set! key state)
    state))

;; the state for `pcs` after a byte of kind `before`, made if it's new; #t if it matches.
;; Called under the mutex.
(def (intern-state! (re :- rx) (pcs :- (List :fixnum)) (before :- :fixnum))
  (let ((code re.code))
    (if (has-match? code pcs)
      #t
      (let* ((before (if (has-assert? code pcs) before 3))
             (key (cons before pcs))
             (states re.states))
        (or (states.ref key #f)
            (cache-state! re key (make-dstate pcs before (make-vector 256 #f) 'unknown)))))))

(def (initial-state (re :- rx) (before :- :fixnum))
  (or (vector-ref re.initial before)
      (with-lock re.mutex
        (lambda ()
          (or (vector-ref re.initial before)
              (let (state (intern-state! re (closure re [re.start] #f 0 #f) before))
                (vector-set! re.initial before state)
                state))))))

(defrule (wide-index code) (fxior #x80 (fxand code #x7f)))

;; the state after `state` reads `b`, or #t for a match
(def (step! (re :- rx) (state :- dstate) (b :- :fixnum))
  (with-lock re.mutex
    (lambda ()
      (def (remember! next)
        (if (or (fx< b 128) re.binary?)
          (vector-set! state.next b next)
          (vector-set! state.next (wide-index b) (cons b next)))
        next)
      (let* ((code re.code)
             (here (closure re state.pcs #t state.before b)))
        (if (has-match? code here)
          (remember! #t)
          (let* ((moved (let loop ((pcs here :- (List :fixnum)) (out [] :- (List :fixnum)))
                          => (:- (List :fixnum))
                          (if (null? pcs)
                            out
                            (let (ins (:- (vector-ref code (car pcs)) :vector))
                              (loop (cdr pcs)
                                    (if (and (eq? (vector-ref ins 0) 'set)
                                             (accepts? ins b))
                                      (cons (vector-ref ins 2) out)
                                      out))))))
                 (pcs (closure re (cons re.start moved) #f 0 #f)))
            (remember! (intern-state! re pcs (byte-kind b)))))))))

(def (end-match? (re :- rx) (state :- dstate))
  => :boolean
  (let (end state.end)
    (if (eq? end 'unknown)
      (with-lock re.mutex
        (lambda ()
          (let (end (has-match? re.code (closure re state.pcs #t state.before #f)))
            (set! state.end end)
            end)))
      (:- end :boolean))))

;;; Interface
;; Options: `caseless:`, `dotall:` (`.` matches a newline), `multiline:` (`^` and `$` at each
;; line); a pattern may set them too, as (?i), (?s) and (?m), for all or part of it. `bytes:` reads
;; the pattern's characters as bytes (up to \xff), with no UTF-8: `.` and classes take one byte,
;; and caseless folds Latin-1's letters too, as Go's binaryregexp. `backreferences:` allows \\1 to
;; any group: such a pattern backtracks, for so many steps at most (#t: default-limit).
(def default-limit 10000000)
(def (compile-rx (pattern : :string)
                 caseless: (caseless? #f)
                 dotall: (dotall? #f)
                 multiline: (multiline? #f)
                 bytes: (bytes? #f)
                 backreferences: (backreferences #f))
  => rx
  (let (flags (fxior (if caseless? caseless-flag 0)
                     (if dotall? dotall-flag 0)
                     (if multiline? multiline-flag 0)
                     (if bytes? bytes-flag 0)))
    (let ((looks []) (count 0))
      (def (automaton tree groups backwards?)
        (let-values (((code start) (compile-nfa tree number-look! backwards?)))
          (make-rx pattern (and bytes? #t) code start groups (make-hash-table) (make-vector 4 #f) (make-vector 4 #f) #f (make-mutex 'rx)
                   (make-vector (vector-length code) 0) 0 #f #f)))
      ;; those inside it get theirs first
      (def (number-look! (this :- look))
        (or this.number
            (let* ((tree (if this.ahead? (backwards this.tree) this.tree))
                   (machine (automaton tree 0 this.ahead?))
                   (n count))
              (when (fx>= n max-looks)
                (raise-bad-argument compile-rx (string-append "no more than " (number->string max-looks) " lookarounds") pattern))
              (set! count (fx+ n 1))
              (set! this.machine machine)
              (set! this.number n)
              (set! looks (cons this looks))
              n)))
      (unless (or (boolean? backreferences) (and (fixnum? backreferences) (fxpositive? backreferences)))
        (raise-bad-argument compile-rx "a boolean or a number of steps for backreferences:" backreferences))
      (let*-values (((tree groups) (parse-rx pattern flags (and backreferences #t)))
                    ((re) (automaton tree groups #f)))
        (when (let (code (rx-code re)) (let loop ((k 0)) (and (fx< k (vector-length code)) (or (eq? 'ref (vector-ref (vector-ref code k) 0)) (loop (fx+ k 1))))))
          (set! (rx-limit re) (if (fixnum? backreferences) backreferences default-limit)))
        ;; the search for one with either isn't the ordinary one
        (when (or (pair? looks) (rx-limit re)) (set! (rx-looks re) (reverse looks)))
        re))))

;; Decode only on the non-ASCII path. An ill-formed byte represents one
;; replacement character and consumes exactly one byte. Both machines must
;; start threads, test assertions and record captures at the same boundaries.
(defrules define-decoder ()
  ((_ name type ref)
   (def (name (s :- type) (i :- :fixnum) (end :- :fixnum) (first :- :fixnum))
     (def (invalid) (values #xfffd (fx+ i 1)))
     (def (decode width initial minimum)
       (let (stop (fx+ i width))
         (if (fx> stop end)
           (invalid)
           (let loop ((j (fx+ i 1)) (n initial))
             (if (fx= j stop)
               (if (or (fx< n minimum) (fx<= #xd800 n #xdfff) (fx> n #x10ffff))
                 (invalid)
                 (values n stop))
               (let (b (ref s j))
                 (if (fx<= #x80 b #xbf)
                   (loop (fx+ j 1) (fx+ (fx* n 64) (fx- b #x80)))
                   (invalid))))))))
     (cond
      ((fx< first #xc2) (invalid))
      ((fx< first #xe0) (decode 2 (fxand first #x1f) #x80))
      ((fx< first #xf0) (decode 3 (fxand first #x0f) #x800))
      ((fx< first #xf5) (decode 4 (fxand first 7) #x10000))
      (else (invalid))))))

;; ASCII and byte-mode transitions are a direct table lookup. Keep the
;; decoder and its multiple values off that path.
(defrules define-search ()
  ((_ name type ref decode)
   (def (name (re :- rx) (subject :- type) (start :- :fixnum) (end :- :fixnum) (before :- :fixnum))
     => :boolean
     (let ((state (initial-state re before)) (binary? re.binary?))
       (or (eq? state #t)
           (let loop ((state (:- state dstate) :- dstate) (i start :- :fixnum))
             => :boolean
             (if (fx= i end)
               (end-match? re state)
               (let (b (ref subject i))
                 (if (or (fx< b 128) binary?)
                   ;; b is a byte and next has 256 entries
                   (let (next (or (##vector-ref state.next b) (step! re state b)))
                     (or (eq? next #t) (loop (:- next dstate) (fx+ i 1))))
                   (let-values (((code j) (decode subject i end b)))
                     (let* ((entry (vector-ref state.next (wide-index code)))
                            (next (if (and entry (eq? code (car entry)))
                                    (cdr entry)
                                    (step! re state code))))
                       (or (eq? next #t) (loop (:- next dstate) j)))))))))))))

;; the searches' own: their callers check `start` and `end` against the subject
(defrules unchecked-octet-ref ()
  ((_ s i) (fxand 255 (##char->integer (##string-ref s i)))))
(defrules unchecked-u8vector-ref ()
  ((_ v i) (##u8vector-ref v i)))

(define-decoder decode-bytes :u8vector unchecked-u8vector-ref)
(define-decoder decode-octets :string unchecked-octet-ref)
;; the characters of a string: whatever there is, is one
(defrules unchecked-character-ref ()
  ((_ s i) (##char->integer (##string-ref s i))))
(defrules decode-character ()
  ((_ s i end code) (values code (fx+ i 1))))
(define-search search-bytes :u8vector unchecked-u8vector-ref decode-bytes)
(define-search search-octets :string unchecked-octet-ref decode-octets)

(def (check-range who start end size)
  (unless (and (fx<= 0 start) (fx<= start end) (fx<= end size))
    (raise-bad-argument who "start and end within the subject" start end)))

;; a subject's bytes: a u8vector as it is, a string as its UTF-8
(def (subject-bytes who subject)
  => :u8vector
  (cond
   ((u8vector? subject) subject)
   ((string? subject) (string->utf8 subject))
   (else (raise-bad-argument who "a string or a u8vector" subject))))

;; #t if the pattern matches anywhere in the subject between `start` and `end`
(def (rx-match? (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => :boolean
  (let* ((bytes (subject-bytes rx-match? subject))
         (end (or end (u8vector-length bytes))))
    (check-range rx-match? start end (u8vector-length bytes))
    (if re.looks
      (look-match? re (place-bytes re bytes start end))
      (search-bytes re bytes start end 0))))

;; As rx-match?, for an octet string: a string whose characters are bytes (codes up to 255)
(def (rx-match-octets? (re : rx) (subject : :string) (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => :boolean
  (let (end (or end (string-length subject)))
    (check-range rx-match-octets? start end (string-length subject))
    (if re.looks
      (look-match? re (place-octets re subject start end))
      (search-octets re subject start end 0))))

;; how many states the pattern has made so far
(def (rx-state-count (re : rx))
  => :fixnum
  (let (states re.states) (states.length)))

;;; Groups: a Pike machine, run once the automaton has found a match
;; The leftmost match, and in it the groups Perl would choose: a vector of the start and end of
;; the match and of each group, #f for a group that took no part. #f without a match.
(def (rx-match (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => (Maybe :vector)
  (let* ((bytes (subject-bytes rx-match subject))
         (end (or end (u8vector-length bytes))))
    (check-range rx-match start end (u8vector-length bytes))
    (if re.looks
      (look-match re (place-bytes re bytes start end))
      (and (search-bytes re bytes start end 0)
           (pike-bytes re bytes start end (initial-captures re 0) #())))))

;; As rx-match, for an octet string
(def (rx-match-octets (re : rx) (subject : :string) (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => (Maybe :vector)
  (let (end (or end (string-length subject)))
    (check-range rx-match-octets start end (string-length subject))
    (if re.looks
      (look-match re (place-octets re subject start end))
      (and (search-octets re subject start end 0)
           (pike-octets re subject start end (initial-captures re 0) #())))))

;; As rx-match, but the match has to begin at `start`. It stops where no match is possible any more,
;; so a miss doesn't search the rest of the subject.
(def (rx-match-here (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => (Maybe :vector)
  (let* ((bytes (subject-bytes rx-match-here subject))
         (end (or end (u8vector-length bytes))))
    (check-range rx-match-here start end (u8vector-length bytes))
    (if re.looks
      (look-match re (place-bytes re bytes start end) #t)
      (pike-bytes re bytes start end (here-captures re) (vector #f)))))

;; As rx-match-here, for an octet string
(def (rx-match-octets-here (re : rx) (subject : :string) (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => (Maybe :vector)
  (let (end (or end (string-length subject)))
    (check-range rx-match-octets-here start end (string-length subject))
    (if re.looks
      (look-match re (place-octets re subject start end) #t)
      (pike-octets re subject start end (here-captures re) (vector #f)))))

;; As rx-match-here, for the characters of a string: positions count characters, and nothing is
;; converted. The machine steps by character in any case, so there is no UTF-8 to make first.
(def (rx-match-characters-here (re : rx) (subject : :string) (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => (Maybe :vector)
  (let (end (or end (string-length subject)))
    (check-range rx-match-characters-here start end (string-length subject))
    (when re.binary?
      (raise-bad-argument rx-match-characters-here "a pattern of characters, without bytes: #t" re.source))
    (if re.looks
      (look-match re (place-characters re subject start end) #t)
      (pike-characters re subject start end (here-captures re) (vector #f)))))

;; Match units and result representation are independent. Byte patterns
;; may split a character, so they default to byte vectors even on strings.
(def (capture-text part)
  (with-catch
   (lambda (e)
     (if (invalid-utf8-encoding-exception? e)
       (raise-bad-argument rx-search "UTF-8 captures for bytes: #f" part)
       (raise e)))
   (lambda () (utf8->string part))))

;; A group that took no part contributes #f. A failed search returns #f.
(def (rx-search (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f)
                bytes: (raw? (or (rx-binary? re) (u8vector? subject))))
  => (:- (Maybe (List :t)))
  (let* ((bytes (subject-bytes rx-search subject))
         (positions (rx-match re bytes start end)))
    (and positions
         (match-texts positions (part-of re subject bytes start end raw?)))))

;; => (lambda (from to)), what is between two offsets of the subject: bytes if raw?, or a string
(def (part-of (re :- rx) subject (bytes :- :u8vector) start end raw?)
  (cond
   (raw? (lambda (from to) (subu8vector bytes from to)))
   ;; For ASCII subjects byte offsets already index the original string.
   ((and (string? subject) (fx= (string-length subject) (u8vector-length bytes)))
    (lambda (from to) (substring subject from to)))
   ;; A whole text subject cannot have a partial character in a capture.
   ((and (string? subject) (not re.binary?) (fxzero? start) (not end))
    (lambda (from to) (utf8->string (subu8vector bytes from to))))
   (else (lambda (from to) (capture-text (subu8vector bytes from to))))))

(def (match-texts (positions :- :vector) part)
  => (:- (List :t))
  (let loop ((i (fx- (vector-length positions) 2)) (out []))
    (if (fx< i 0)
      out
      (let (from (vector-ref positions i))
        (loop (fx- i 2)
              (cons (and from (part from (vector-ref positions (fx+ i 1)))) out))))))

;; Memoize one step of the ordered Pike machine. A state names the active
;; instructions in priority order, never their subject-specific captures.
;; Each move (source . saves) takes a thread's captures and sets the listed
;; slots to the current byte position. Source #f starts a fresh thread.
(defstruct capture-state
  ((pcs     :- (List :fixnum))
   (before  :- :fixnum)
   (search? :- :boolean)
   (next    :- :vector))
  final: #t)

(defstruct capture-step
  ((moves  :- :t)                  ; #f for an identity transfer
   (winner :- :t)                  ; the winning move, if any
   (next   :- (Maybe capture-state)))
  final: #t)

;; Share the state budget with the predicate, but keep the keys distinct.
;; The last transition in a capture state is for end of input.
(def (capture-state! (re :- rx) pcs before search?)
  (let ((key (cons 'capture (cons before (cons search? pcs))))
        (states re.states))
    (or (states.ref key #f)
        (cache-state! re key (make-capture-state pcs before search? (make-vector 257 #f))))))

(def (initial-captures (re :- rx) (before :- :fixnum))
  (or (vector-ref re.captures before)
      (with-lock re.mutex
        (lambda ()
          (or (vector-ref re.captures before)
              (let (state (capture-state! re [] before #t))
                (vector-set! re.captures before state)
                state))))))

;; One thread, whose captures are the only ones in the queue, and none that start later
(def (here-captures (re :- rx))
  (or re.here
      (with-lock re.mutex
        (lambda ()
          (or re.here
              (let (state (capture-state! re [re.start] 0 #f))
                (set! re.here state)
                state))))))

;; Visit each instruction once, keeping the first path to it. A match
;; cuts off lower priorities and further starts. Higher-priority threads
;; already queued can still improve it, as in a greedy repetition.
(def (capture-step! (re :- rx) (state :- capture-state) b (bits :- :fixnum := 0))
  (with-lock re.mutex
    (lambda ()
      (let* ((code re.code)
             (marks re.marks)
             (mark (fx+ re.mark 1))
             (pcs [])
             (moves [])
             (identity? #t)
             (count 0))
        (def (visit pc source saves)
          (and (not (eq? (vector-ref marks pc) mark))
               (let (ins (vector-ref code pc) :- :vector)
                 (vector-set! marks pc mark)
                 (case (vector-ref ins 0)
                   ((split)
                    (or (visit (vector-ref ins 1) source saves)
                        (visit (vector-ref ins 2) source saves)))
                   ((save)
                    (visit (vector-ref ins 2) source (cons (vector-ref ins 1) saves)))
                   ((assert)
                    (and (assert-holds? (vector-ref ins 1) state.before b)
                         (visit (vector-ref ins 2) source saves)))
                   ((peek)
                    (and (peek-holds? ins b) (visit (vector-ref ins 2) source saves)))
                   ((look)
                    (and (look-holds? ins bits) (visit (vector-ref ins 2) source saves)))
                   ((set)
                    (when (and b (accepts? ins b))
                      (unless (and (eq? count source) (null? saves))
                        (set! identity? #f))
                      (set! count (fx+ count 1))
                      (set! pcs (cons (vector-ref ins 2) pcs))
                      (set! moves (cons (cons source saves) moves)))
                    #f)
                   (else (cons source saves))))))
        (set! re.mark mark)
        (let* ((winner (let loop ((rest state.pcs) (k 0))
                         (if (pair? rest)
                           (or (visit (car rest) k []) (loop (cdr rest) (fx+ k 1)))
                           (and state.search? (visit re.start #f [])))))
               (search? (and state.search? (not winner)))
               (next (and b (or search? (pair? pcs))
                          (capture-state! re (reverse pcs) (byte-kind b) search?)))
               (step (make-capture-step (and (not identity?) (list->vector (reverse moves))) winner next)))
          (cond
           (re.looks (let (key (look-key b bits)) (vector-set! state.next (look-index key) (cons key step))))
           ((not b) (vector-set! state.next 256 step))
           ((or (fx< b 128) re.binary?) (vector-set! state.next b step))
           (else (vector-set! state.next (wide-index b) (cons b step))))
          step)))))

;; Only changed threads need a private copy. Plain transitions through
;; literals and character runs usually leave the entire queue untouched.
(def (move-captures (current :- :vector) move (i :- :fixnum) (slots :- :fixnum))
  (let (source (car move))
    (save-captures (and source (vector-ref current source)) (cdr move) i slots)))

(def (save-captures caps saves (i :- :fixnum) (slots :- :fixnum))
  (if (null? saves)
    caps
    (let (out (if caps (vector-copy caps) (make-vector slots #f)))
      (let loop ((rest saves))
        (when (pair? rest)
          (vector-set! out (car rest) i)
          (loop (cdr rest))))
      out)))

;; how each goes on from the state it is in: `advance` gets the step and where the next character is
(defrules read-step ()
  ((_ ref decode re state bytes i end binary? advance)
   (if (fx= i end)
     (advance (or (##vector-ref (capture-state-next state) 256) (capture-step! re state #f)) i)
     (let (b (ref bytes i))
       (if (or (fx< b 128) binary?)
         (advance (or (##vector-ref (capture-state-next state) b) (capture-step! re state b)) (fx+ i 1))
         (let-values (((code j) (decode bytes i end b)))
           (let (entry (vector-ref (capture-state-next state) (wide-index code)))
             (advance (if (and entry (eq? code (car entry)))
                        (cdr entry)
                        (capture-step! re state code))
                      j))))))))

;; `first` is the state to begin in, and `queue` the captures of its threads
(defrules define-pike ()
  ((_ name type (proceed arg ...))
   (def (name (re :- rx) (bytes :- type) (start :- :fixnum) (end :- :fixnum) first (queue :- :vector))
     (let ((slots (fx* 2 (fx+ re.groups 1)))
           (binary? re.binary?))
       (let loop ((i start :- :fixnum)
                  (state first :- capture-state)
                  (current queue :- :vector)
                  (next #() :- :vector)
                  (best #f) (pending #f) (at start))
         (def (advance (step :- capture-step) j)
           (let* ((winner step.winner)
                  ;; A greedy loop may replace the winner on every byte.
                  ;; Keep its source and apply its saves only once, at the end.
                  (best (if winner (and (car winner) (vector-ref current (car winner))) best))
                  (pending (or winner pending))
                  (at (if winner i at))
                  (dest step.next)
                  (moves step.moves))
             (cond
              ((not dest)
               (and pending (save-captures best (cdr pending) at slots)))
              ((not moves) (loop j dest current next best pending at))
              (else
               ;; Size the queues by simultaneous threads, not program length.
               (let* ((moves moves :- :vector)
                      (n (vector-length moves))
                      (next (if (fx< (vector-length next) n) (make-vector n) next)))
                 (let fill ((k 0))
                   (when (fx< k n)
                     (vector-set! next k (move-captures current (vector-ref moves k) i slots))
                     (fill (fx+ k 1))))
                 (loop j dest next current best pending at))))))
         (proceed arg ... re state bytes i end binary? advance))))))

(define-pike pike-bytes :u8vector (read-step unchecked-u8vector-ref decode-bytes))
(define-pike pike-octets :string (read-step unchecked-octet-ref decode-octets))
(define-pike pike-characters :string (read-step unchecked-character-ref decode-character))

;;; Lookaround
;; A subject for a pattern with lookaround: its characters, where each begins (and the last ends),
;; and for each place a bit for each lookaround that holds there.
(defstruct placed
  ((codes   :- :vector)
   (offsets :- :vector)
   (size    :- :fixnum)
   (bits    :- :vector))
  final: #t)

;; Whatever is known of a character at a place with these lookarounds is kept under both
(def (look-key b (bits :- :fixnum)) => :fixnum
  (fxior (fxwraparithmetic-shift-left bits 21) (or b #x110000)))
(def (look-index (key :- :fixnum)) => :fixnum
  (fxand 255 (fxxor key (fxarithmetic-shift-right key 21))))

(defrules define-placer ()
  ((_ name type ref decode)
   (def (name (re :- rx) (subject :- type) (start :- :fixnum) (end :- :fixnum))
     (let ((codes (make-vector (fx- end start) 0))
           (offsets (make-vector (fx+ 1 (fx- end start)) end))
           (binary? re.binary?))
       (let loop ((i start :- :fixnum) (n 0 :- :fixnum))
         (vector-set! offsets n i)
         (if (fx< i end)
           (let (b (ref subject i))
             (if (or (fx< b 128) binary?)
               (begin (vector-set! codes n b) (loop (fx+ i 1) (fx+ n 1)))
               (let-values (((code j) (decode subject i end b)))
                 (vector-set! codes n code)
                 (loop j (fx+ n 1)))))
           (let (p (make-placed codes offsets n (make-vector (fx+ n 1) 0)))
             (for-each (lambda (look) (mark-look! look p)) re.looks)
             p)))))))
(define-placer place-bytes :u8vector unchecked-u8vector-ref decode-bytes)
(define-placer place-octets :string unchecked-octet-ref decode-octets)
(define-placer place-characters :string unchecked-character-ref decode-character)

;; A state of the predicate for these, unlike the ordinary one's, goes on after a match: to know
;; every place where there is one. `next` holds #(key match? state).
(def (look-state! (re :- rx) (pcs :- (List :fixnum)) (before :- :fixnum))
  (let* ((before (if (has-assert? re.code pcs) before 3))
         (key (cons before pcs))
         (states re.states))
    (or (states.ref key #f)
        (cache-state! re key (make-dstate pcs before (make-vector 256 #f) 'unknown)))))

(def (look-start! (re :- rx) (before :- :fixnum))
  (or (vector-ref re.initial before)
      (with-lock re.mutex
        (lambda ()
          (or (vector-ref re.initial before)
              (let (state (look-state! re (closure re [re.start] #f 0 #f) before))
                (vector-set! re.initial before state)
                state))))))

(def (look-step! (re :- rx) (state :- dstate) b (bits :- :fixnum) (key :- :fixnum))
  (with-lock re.mutex
    (lambda ()
      (let* ((code re.code)
             (here (closure re state.pcs #t state.before b bits))
             (next (and b
                        (let (moved (filter-map (lambda (pc)
                                                  (let (ins (:- (vector-ref code pc) :vector))
                                                    (and (eq? (vector-ref ins 0) 'set)
                                                         (let (b (:- b :fixnum)) (accepts? ins b))
                                                         (vector-ref ins 2))))
                                                here))
                          (look-state! re (closure re (cons re.start moved) #f 0 #f) (byte-kind b)))))
             (entry (vector key (has-match? code here) next)))
        (vector-set! state.next (look-index key) entry)
        entry))))

(defrule (look-next re state b bits)
  (let* ((key (look-key b bits))
         (entry (vector-ref (dstate-next state) (look-index key))))
    (if (and entry (eq? key (vector-ref entry 0))) entry (look-step! re state b bits key))))

;; Marks where a lookaround holds. A lookbehind matches up to a place; so does a lookahead, for who
;; reads from the end.
(def (mark-look! (this :- look) (p :- placed))
  (let* ((re this.machine :- rx) (codes p.codes) (bits p.bits) (n p.size)
         (mask (fxarithmetic-shift-left 1 this.number)))
    (defrule (run from to place read)
      (let loop ((k 0 :- :fixnum) (state (look-start! re 0) :- dstate))
        (let* ((at (place k))
               (entry (look-next re state (and (fx< k n) (vector-ref codes (read k))) (vector-ref bits at))))
          (when (vector-ref entry 1)
            (vector-set! bits at (fxior mask (vector-ref bits at))))
          (when (fx< k n)
            (loop (fx+ k 1) (vector-ref entry 2))))))
    (if this.ahead?
      (run n 0 (lambda (k) (fx- n k)) (lambda (k) (fx- n (fx+ k 1))))
      (run 0 n (lambda (k) k) (lambda (k) k)))))

(def (look-match? (re :- rx) (p :- placed))
  => :boolean
  (if re.limit
    (and (backtrack re p 0) #t)
    (look-search? re p 0)))
(def (look-search? (re :- rx) (p :- placed) (start :- :fixnum))
  => :boolean
  (let ((codes p.codes) (bits p.bits) (n p.size))
    (let loop ((k start :- :fixnum) (state (look-start! re (kind-before p start)) :- dstate))
      => :boolean
      (let (entry (look-next re state (and (fx< k n) (vector-ref codes k)) (vector-ref bits k)))
        (cond ((vector-ref entry 1) #t)
              ((fx< k n) (loop (fx+ k 1) (vector-ref entry 2)))
              (else #f))))))

(defrules placed-step ()
  ((_ re state p i end binary? advance)
   (let* ((b (and (fx< i end) (vector-ref (placed-codes p) i)))
          (bits (vector-ref (placed-bits p) i))
          (key (look-key b bits))
          (entry (vector-ref (capture-state-next state) (look-index key))))
     (advance (if (and entry (eq? key (car entry))) (cdr entry) (capture-step! re state b bits))
              (fx+ i 1)))))
(define-pike pike-placed placed (placed-step))

;; as `rx-match`: the places the machine counts in are characters
(def (look-match (re :- rx) (p :- placed) (here? #f))
  (let (slots (cond
               (re.limit (backtrack re p 0 here?))
               (here? (pike-placed re p 0 p.size (here-captures re) (vector #f)))
               (else (look-slots re p 0))))
    (when slots (slots->offsets! slots p))
    slots))
;; the first match from a place on, in places. What is before `start` counts for assertions
(def (look-slots (re :- rx) (p :- placed) (start :- :fixnum))
  (if re.limit
    (backtrack re p start)
    (and (look-search? re p start) (pike-placed re p start p.size (initial-captures re (kind-before p start)) #()))))
(def (slots->offsets! (slots :- :vector) (p :- placed))
  (let loop ((k 0))
    (when (fx< k (vector-length slots))
      (let (at (vector-ref slots k))
        (when at (vector-set! slots k (vector-ref p.offsets at))))
      (loop (fx+ k 1)))))
(def (kind-before (p :- placed) (k :- :fixnum)) => :fixnum
  (if (fx= k 0) 0 (byte-kind (vector-ref p.codes (fx- k 1)))))

;;; Backreferences to any group
;; Follows one path at a time through the same instructions, as Perl does, and goes back to the
;; last split when it ends. `trail` holds what to go back to: (pc . place), or what to undo
;; on the way: #(captures-or-loops slot old).
(def (backtrack (re :- rx) (p :- placed) (from :- :fixnum) (here? #f))
  (let* ((code re.code)
         (codes p.codes) (bits p.bits) (n p.size)
         (limit (:- re.limit :fixnum))
         (slots (fx* 2 (fx+ re.groups 1)))
         ;; where a split was last come to: at the same place again, a repetition of nothing goes round
         (loops (make-vector (vector-length code) -1))
         (caps (make-vector slots #f)))
    ;; Share the budget across all start positions and alternatives. A ref
    ;; instruction can compare an entire capture before it succeeds or fails.
    (def remaining limit)
    (def (step!)
      (when (fxzero? remaining)
        (raise-rx-limit-exceeded rx-match "backreferences took too many steps" re.source limit))
      (set! remaining (fx- remaining 1)))
    (def (fold (c :- :fixnum) (flags :- :fixnum)) => :fixnum
      (if (and (flag? flags caseless-flag)
               (or (fx<= 65 c 90)
                   (and (flag? flags bytes-flag) (fx<= #xC0 c #xDE) (not (fx= c #xD7)))))
        (fx+ c 32)
        c))
    ;; the place after the text of the captured group, when that is at i; or #f
    (def (again group (i :- :fixnum) (flags :- :fixnum))
      (let ((from (vector-ref caps (fx* 2 group))) (to (vector-ref caps (fx+ (fx* 2 group) 1))))
        (and from to
             (let* ((from (:- from :fixnum)) (to (:- to :fixnum)) (size (fx- to from)))
               (and (fx<= (fx+ i size) n)
                    (let loop ((k 0))
                      (cond
                       ((fx= k size) (fx+ i size))
                       (else
                        (step!)
                        (and (fx= (fold (vector-ref codes (fx+ from k)) flags)
                                  (fold (vector-ref codes (fx+ i k)) flags))
                             (loop (fx+ k 1)))))))))))
    ;; a path that ends undoes all it did: the next start finds both vectors as new
    (let search ((start from))
      (if (or (fx> start n) (and here? (fx> start from)))
        #f
        (let ()
          (let go ((pc re.start :- :fixnum) (i start :- :fixnum) (trail []))
            (def (back trail)
              (if (null? trail)
                (search (fx+ start 1))
                (let (last (car trail))
                  (if (pair? last)
                    (go (car last) (cdr last) (cdr trail))
                    (begin
                      (vector-set! (vector-ref last 0) (vector-ref last 1) (vector-ref last 2))
                      (back (cdr trail)))))))
            (step!)
            (let (ins (:- (vector-ref code pc) :vector))
              (case (vector-ref ins 0)
                ((set)
                 (if (and (fx< i n) (let (b (:- (vector-ref codes i) :fixnum)) (accepts? ins b)))
                   (go (vector-ref ins 2) (fx+ i 1) trail)
                   (back trail)))
                ((split)
                 (if (eq? (vector-ref loops pc) i)
                   (back trail)
                   (let (undo (vector loops pc (vector-ref loops pc)))
                     (vector-set! loops pc i)
                     (go (vector-ref ins 1) i (cons* (cons (vector-ref ins 2) i) undo trail)))))
                ((save)
                 (let* ((slot (vector-ref ins 1)) (undo (vector caps slot (vector-ref caps slot))))
                   (vector-set! caps slot i)
                   (go (vector-ref ins 2) i (cons undo trail))))
                ((ref)
                 (let (next (again (vector-ref ins 1) i (vector-ref ins 3)))
                   (if next (go (vector-ref ins 2) next trail) (back trail))))
                ((match) caps)
                (else
                 (let (after (and (fx< i n) (vector-ref codes i)))
                   (if (case (vector-ref ins 0)
                         ((assert) (assert-holds? (vector-ref ins 1) (if (fx= i 0) 0 (byte-kind (vector-ref codes (fx- i 1)))) after))
                         ((peek) (peek-holds? ins after))
                         (else (look-holds? ins (vector-ref bits i))))
                     (go (vector-ref ins 2) i trail)
                     (back trail))))))))))))

;;; Every match
;; Each search goes on where the last match ended, and sees what is before it: `^` and `\A` hold
;; at `start` only, and `\b` and a lookbehind know the character before. After a match of nothing
;; the next search begins one character further. A match of nothing right behind another match is
;; none, as in Go.

;; find: (lambda (at)), the first match from a place on, or #f; next: the place a character further
(def (matches find next (start :- :fixnum) (end :- :fixnum))
  (let loop ((at start :- :fixnum) (last -1 :- :fixnum) (out []))
    (let (m (and (fx<= at end) (find at)))
      (if (not m)
        (reverse out)
        (let* ((m (:- m :vector))
               (from (:- (vector-ref m 0) :fixnum))
               (to (:- (vector-ref m 1) :fixnum)))
          (if (fx= to at)
            (loop (next at) to (if (fx= from last) out (cons m out)))
            (loop to to (cons m out))))))))

(def (all-matches (re :- rx) (bytes :- :u8vector) (start :- :fixnum) (end :- :fixnum))
  (if re.looks
    (let* ((p (:- (place-bytes re bytes start end) placed))
           (all (matches (lambda (k) (look-slots re p k)) (lambda (k) (fx+ k 1)) 0 p.size)))
      (for-each (lambda (slots) (slots->offsets! slots p)) all)
      all)
    (matches (lambda (i)
               (let (before (if (fx= i start) 0 (byte-kind (u8vector-ref bytes (fx- i 1)))))
                 (and (search-bytes re bytes i end before)
                      (pike-bytes re bytes i end (initial-captures re before) #()))))
             (lambda (i)
               (if (or re.binary? (fx>= i end) (fx< (u8vector-ref bytes i) 128))
                 (fx+ i 1)
                 (let-values (((_ next) (decode-bytes bytes i end (u8vector-ref bytes i))))
                   next)))
             start end)))

;; A list of what `rx-match` gives, for every match. characters?: places in the string itself,
;; not in its UTF-8
(def (rx-match-all (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f)
                   characters: (characters? #f))
  => (:- (List :vector))
  (let* ((bytes (subject-bytes rx-match-all subject))
         (stop (or end (u8vector-length bytes))))
    (check-range rx-match-all start stop (u8vector-length bytes))
    (when (and characters? (or re.binary? (not (string? subject))))
      (raise-bad-argument rx-match-all "a string and a pattern of text for characters:" subject))
    ;; half a character has no place in the string
    (when characters?
      (for-each
       (lambda (at)
         (when (and (fx< at (u8vector-length bytes))
                    (fx= (fxand (u8vector-ref bytes at) #xc0) #x80))
           (raise-bad-argument rx-match-all "a start and end between characters for characters:" at)))
       [start stop]))
    (let (all (all-matches re bytes start stop))
      (when (and characters? (not (fx= (string-length subject) (u8vector-length bytes))))
        (offsets->characters! all bytes))
      all)))

(def (offsets->characters! all (bytes :- :u8vector))
  ;; how many characters begin between two offsets
  (def (count (from :- :fixnum) (to :- :fixnum))
    => :fixnum
    (let loop ((i from :- :fixnum) (n 0 :- :fixnum))
      => :fixnum
      (if (fx>= i to)
        n
        (loop (fx+ i 1) (if (fx= (fxand (u8vector-ref bytes i) #xc0) #x80) n (fx+ n 1))))))
  (let loop ((all all) (offset 0) (characters 0))
    (when (pair? all)
      (let* ((m (:- (car all) :vector))
             (from (:- (vector-ref m 0) :fixnum))
             (at (fx+ characters (count offset from))))
        (let each ((k 0))
          (when (fx< k (vector-length m))
            (let (o (vector-ref m k))
              (when o (vector-set! m k (fx+ at (count from o)))))
            (each (fx+ k 1))))
        (loop (cdr all) from at)))))

;; A list of what `rx-search` gives, for every match
(def (rx-search-all (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f)
                    bytes: (raw? (or (rx-binary? re) (u8vector? subject))))
  => (:- (List :t))
  (let* ((bytes (subject-bytes rx-search-all subject))
         (part (part-of re subject bytes start end raw?)))
    (map (cut match-texts <> part) (rx-match-all re bytes start end))))

;; The subject with something else in place of the first match, or of every one. `new` is that,
;; put there as it is, or a procedure that returns it and gets the match's text and its groups', as
;; `rx-search` has them. All are what the subject is: strings or u8vectors.
(def (rx-replace (re : rx) subject new)
  (let* ((bytes (subject-bytes rx-replace subject))
         (m (rx-match re bytes)))
    (replaced rx-replace re subject bytes new (if m [m] []))))

(def (rx-replace-all (re : rx) subject new)
  (let (bytes (subject-bytes rx-replace-all subject))
    (replaced rx-replace-all re subject bytes new
              (all-matches re bytes 0 (u8vector-length bytes)))))

(def (replaced who (re :- rx) subject (bytes :- :u8vector) new all)
  (let* ((text? (string? subject))
         (same? (if text? string? u8vector?))
         (part (part-of re subject bytes 0 #f (not text?))))
    (def (instead m)
      (if (procedure? new)
        (let (it (apply new (match-texts m part)))
          (unless (same? it)
            (raise-bad-argument who "a procedure that returns what the subject is" it))
          it)
        new))
    (unless (or (procedure? new) (same? new))
      (raise-bad-argument who "a procedure, or a replacement of the subject's type" new))
    (if (null? all)
      subject
      (let loop ((rest all) (at 0) (out []))
        (if (null? rest)
          (let (parts (reverse (cons (part at (u8vector-length bytes)) out)))
            (if text? (string-concatenate parts) (u8vector-concatenate parts)))
          (let (m (:- (car rest) :vector))
            (loop (cdr rest)
                  (vector-ref m 1)
                  (cons* (instead m) (part at (vector-ref m 0)) out))))))))

;; What is between the matches, the empty parts too: n matches make n + 1 parts. A match of nothing
;; separates nothing.
(def (rx-split (re : rx) subject)
  => (:- (List :t))
  (let* ((bytes (subject-bytes rx-split subject))
         (part (part-of re subject bytes 0 #f (u8vector? subject))))
    (let loop ((rest (all-matches re bytes 0 (u8vector-length bytes))) (at 0) (out []))
      (if (null? rest)
        (reverse (cons (part at (u8vector-length bytes)) out))
        (let* ((m (:- (car rest) :vector))
               (from (vector-ref m 0))
               (to (vector-ref m 1)))
          (if (fx= from to)
            (loop (cdr rest) at out)
            (loop (cdr rest) to (cons (part at from) out))))))))

;; a pattern that matches just this text
(def (rx-quote (str : :string))
  => :string
  (call-with-output-string
    (lambda (port)
      (string-for-each
       (lambda (c)
         (when (memv c '(#\\ #\. #\? #\* #\+ #\| #\^ #\$ #\[ #\] #\{ #\} #\( #\) #\-))
           (write-char #\\ port))
         (write-char c port))
       str))))
