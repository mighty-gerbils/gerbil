;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; std/text/rx tests
(import :std/error
        :std/test
        :std/text/rx)
(export rx-test)

(def (m? pattern subject . options)
  (rx-match? (apply compile-rx pattern options) subject))

(def (where pattern subject)
  (rx-match (compile-rx pattern) subject))

(def (refused? pattern)
  (with-catch (lambda (e) #t) (lambda () (compile-rx pattern) #f)))

(def rx-test
  (test-suite "test :std/text/rx"
    (test-case "literals, classes and repeats"
      (check (m? "abc" "xxabcxx") => #t)
      (check (m? "abc" "xxabxcx") => #f)
      (check (m? "a[0-9]+b" "a123b") => #t)
      (check (m? "a[0-9]+b" "ab") => #f)
      (check (m? "a[^0-9]b" "a-b") => #t)
      (check (m? "a[^0-9]b" "a5b") => #f)
      (check (m? "x{2,3}y" "axxy") => #t)
      (check (m? "^x{2,3}y" "xy") => #f)
      (check (m? "^x{2}$" "xxx") => #f)
      (check (m? "a{,2}" "a{,2}") => #t)
      (check (m? "(?:ab|cd)+e" "zcdabe") => #t)
      (check (m? "[[:digit:]]{3}" "a12b") => #f)
      (check (m? "[[:alpha:]_]+=" "my_var=") => #t)
      (check (m? "\\d\\s\\w" "1 a") => #t)
      (check (m? "\\x41\\x{42}\\103" "ABC") => #t)
      (check (m? "a\\.b" "axb") => #f)
      (check (m? "\\Q.*\\E" "a.*b") => #t)
      (check (m? "\\Q.*\\E" "ab") => #f))

    (test-case "anchors and word boundaries"
      (check (m? "^abc$" "abc") => #t)
      (check (m? "^abc$" "abc\n") => #f)
      (check (m? "^b" "a\nb") => #f)
      (check (m? "^b" "a\nb" multiline: #t) => #t)
      (check (m? "(?m)a$" "a\nb") => #t)
      (check (m? "\\bselect\\b" "a select b") => #t)
      (check (m? "\\bselect\\b" "selected") => #f)
      (check (m? "\\bselect\\b" "select") => #t)
      (check (m? "\\Bect" "select") => #t)
      (check (m? "\\Aab\\z" "ab") => #t)
      (check (m? "\\Aab\\z" "xab") => #f))

    (test-case "flags"
      (check (m? "select" "SELECT") => #f)
      (check (m? "select" "SELECT" caseless: #t) => #t)
      (check (m? "(?i)sel[a-e]ct" "SELECT") => #t)
      (check (m? "a(?i:b)c" "aBc") => #t)
      (check (m? "a(?i:b)c" "aBC") => #f)
      (check (m? "a.b" "a\nb") => #f)
      (check (m? "(?s)a.b" "a\nb") => #t)
      (check (m? "a.b" "a\nb" dotall: #t) => #t))

    (test-case "bytes and UTF-8"
      (check (m? "caf." "café") => #t)
      (check (m? "^.{4}$" "café") => #t)
      (check (m? "é+" "cafééé") => #t)
      (check (m? "[\\x7f-\\x{ff}]" "naïve") => #t)
      (check (m? "[\\x7f-\\x{ff}]" "naive") => #f)
      (check (m? "x" (u8vector #xff #xfe 120)) => #t)
      (check (m? "a" (string->utf8 "bab") ) => #t)
      (check (rx-match? (compile-rx "b") "abc" 2) => #f)
      (check (rx-match? (compile-rx "b") "abc" 0 1) => #f))

    (test-case "text matches advance by whole characters and report byte offsets"
      ;; U+0100 and U+0180 have the same low seven bits. The cache
      ;; must discriminate them even after replacing an existing entry.
      (let (re (compile-rx "^[Ā]$"))
        (check (rx-match? re "Ā") => #t)
        (check (rx-match? re "ƀ") => #f)
        (check (rx-match? re "Ā") => #t))
      (check (refused? "\\x{110000}") => #t)
      (check (m? "^..$" "é") => #f)
      (check (m? "^[é]$" "λ") => #f)
      (check (m? "^[^é]$" "é") => #f)
      (check (m? "^[α-ω]+$" "λπ") => #t)
      (check (m? "^[^α-ω]+$" "λπ") => #f)
      (check (m? "^[α-ω]+$" "λπ🙂") => #f)
      (check (m? "^[é-λ]$" "Ā") => #t)
      (check (m? "^[^\\W]$" "λ") => #f)
      (check (m? "^[\\W]$" "λ") => #t)
      (let (re (compile-rx "(.)(.)(.)"))
        (check (rx-match re "é日🙂") => #(0 9 0 2 2 5 5 9))
        (check (rx-search re "é日🙂") => ["é日🙂" "é" "日" "🙂"])
        (check (rx-search re "é日") => #f))
      (check (rx-search (compile-rx "([α-ω]+)") "abcλβ!") => ["λβ" "λβ"])
      (check (rx-search (compile-rx "^(.)(.)$") "é") => #f)
      (check (rx-match (compile-rx "^.$") #u8(255)) => #(0 1))
      (check (rx-match (compile-rx "^..$") #u8(226 130)) => #(0 2))
      (check (rx-match (compile-rx "^.$") #u8(192 128)) => #f)
      (check (rx-match (compile-rx "^.$") #u8(237 160 128)) => #f)
      (check (rx-match (compile-rx "^.$") #u8(244 144 128 128)) => #f))

    (test-case "capture representation is independent of the pattern's units"
      (let ((text (compile-rx "(.)"))
            (binary (compile-rx "(.)" bytes: #t)))
        (check (rx-search text "é" bytes: #t) => [#u8(195 169) #u8(195 169)])
        (check (rx-search text #u8(195 169) bytes: #f) => ["é" "é"])
        (check (rx-search binary "é") => [#u8(195) #u8(195)])
        (check (rx-search binary "a" bytes: #f) => ["a" "a"])
        (check (rx-search text "abé" 2 4 bytes: #t) => [#u8(195 169) #u8(195 169)])
        (check (rx-search text "é" 1 2 bytes: #t) => [#u8(169) #u8(169)])
        (check-exception (rx-search text "é" 1 2) ContractViolation?)
        (check-exception (rx-search binary "é" bytes: #f) ContractViolation?)
        (check-exception (rx-search text #u8(255) bytes: #f) ContractViolation?)))

    (test-case "groups, as Perl and Go choose them"
      (check (rx-match (compile-rx "(\\w+)@(\\w+)(x)?") "mail drew@example now")
             => #(5 17 5 9 10 17 #f #f))
      (check (rx-search (compile-rx "(\\w+)@(\\w+)(x)?") "mail drew@example now")
             => ["drew@example" "drew" "example" #f])
      (check (rx-search (compile-rx "a(b*)") "xabbb") => ["abbb" "bbb"])
      (check (rx-search (compile-rx "a(b*?)") "xabbb") => ["a" ""])
      (check (rx-search (compile-rx "a(b+?)b") "xabbb") => ["abb" "b"])
      (check (rx-search (compile-rx "(a|ab)(c|bcd)") "abcd") => ["abcd" "a" "bcd"])
      (check (rx-search (compile-rx "(?:x(y))+") "xyxy") => ["xyxy" "y"])
      (check (rx-search (compile-rx "(?P<name>b)") "abc") => ["b" "b"])
      (check (rx-search (compile-rx "\\bon(e)") "gone one") => ["one" "e"])
      (check (rx-match (compile-rx "z") "abc") => #f)
      (check (rx-match (compile-rx "^b") "abc" 1) => #(1 2))
      (check (rx-match? (compile-rx "^b") "abc" 1) => #t)
      (check (rx-match (compile-rx "\\bb") "abc" 1) => #(1 2))
      (check (rx-groups (compile-rx "(a)(?:b)(?<c>d)")) => 2))

    (test-case "cached capture steps preserve priority and local offsets"
      ;; The second alternative wins provisionally. A higher-priority
      ;; thread can still displace it, or fail after consuming more input.
      (let (re (compile-rx "(a+b)|(a)"))
        (check (rx-match re "aaa!") => #(0 1 #f #f 0 1))
        (check (rx-match re "xaaab") => #(1 5 1 5 #f #f))
        (check (rx-match re "xaaab" 2 4) => #(2 3 #f #f 2 3))
        (check (rx-match-octets re "aaab") => #(0 4 0 4 #f #f))
        (check (rx-match re "aaa!") => #(0 1 #f #f 0 1)))
      ;; Same transition index, different capture actions.
      (let (re (compile-rx "(Ā)|(ƀ)"))
        (check (rx-match re "Ā") => #(0 2 0 2 #f #f))
        (check (rx-match re "ƀ") => #(0 2 #f #f 0 2))
        (check (rx-match re "Ā") => #(0 2 0 2 #f #f)))
      (let (re (compile-rx "([a-z]*)(.*)"))
        (check (rx-search re "ab12") => ["ab12" "ab" "12"])
        (check (rx-search re "abc") => ["abc" "abc" ""])
        (check (rx-match re "") => #(0 0 0 0 0 0))))

    (test-case "octet strings, and patterns of bytes"
      (def (octets str) (list->string (map integer->char (u8vector->list (string->utf8 str)))))
      (def (bytes . codes) (list->string (map integer->char codes)))
      (check (rx-match-octets? (compile-rx "é") (octets "café")) => #t)
      (check (rx-match-octets? (compile-rx "^caf.$") (octets "café")) => #t)
      (check (rx-match-octets (compile-rx "(b+)") "abbc") => #(1 3 1 3))
      (check (rx-match-octets? (compile-rx "^.$" bytes: #t) (octets "é")) => #f)
      (check (rx-match-octets? (compile-rx "^..$" bytes: #t) (octets "é")) => #t)
      (check (rx-match-octets? (compile-rx "[\\x80-\\xff]" bytes: #t) (bytes #xe9)) => #t)
      (check (rx-match-octets? (compile-rx "[^a]" bytes: #t) (bytes #xff)) => #t)
      (check (rx-match-octets? (compile-rx "\\xe9" bytes: #t caseless: #t) (bytes #xc9)) => #t)
      (check (rx-match-octets? (compile-rx "\\xf7" bytes: #t caseless: #t) (bytes #xd7)) => #f)
      (check (rx-match-octets? (compile-rx "\\x{ff}" bytes: #t) (bytes #xff)) => #t)
      (check (refused? "\\x{100}" ) => #f)
      (check (with-catch (lambda (e) 'refused) (lambda () (compile-rx "[\\x{100}]" bytes: #t)))
             => 'refused))

    (test-case "no backtracking: a pattern that would take forever takes a moment"
      (let ((re (compile-rx "(a+)+$"))
            (subject (string-append (make-string 100000 #\a) "b")))
        (check (rx-match? re subject) => #f)
        (check (fx< (rx-state-count re) 10) => #t)))

    (test-case "lookahead and lookbehind"
      (check (where "foo(?=bar)" "foofoobar") => #(3 6))
      (check (where "foo(?!bar)" "foobarfoo") => #(6 9))
      (check (where "(?<=\\$)[0-9]+" "a12 $34") => #(5 7))
      (check (where "(?<!\\$)\\b[0-9]+" "$34 12") => #(4 6))
      (check (where "(?=a)" "ba") => #(1 1))
      (check (where "(?!a)" "a") => #(1 1))
      (check (where "x(?=$)" "xx") => #(1 2))
      (check (where "x(?=\\b)" "xax") => #(2 3))
      (check (where "(?<=^|,)x" "a,x") => #(2 3))
      (check (where "(?:(?=a)a)+b" "aaab") => #(0 4))
      (check (where "^(?=.*[0-9])(?=.*[a-z])[a-z0-9]{3,}$" "abc1") => #(0 4))
      (check (where "^(?=.*[0-9])(?=.*[a-z])[a-z0-9]{3,}$" "abcd") => #f)
      (check (m? "^(?=.*[0-9])(?=.*[a-z])[a-z0-9]{3,}$" "abcd") => #f)
      ;; one in another, one after another, and an assertion after one
      (check (where "a(?=b(?!c))" "abc ab") => #(4 5))
      (check (where "(?<!a)(?<!b)c" "acbcc") => #(4 5))
      (check (where "(?<=a)(?=..)\\bb" "ab a.b") => #f)
      (check (where "(?=b..)\\bb(.)" "abbb bcd") => #(5 7 6 7))
      ;; offsets are bytes, also where a subject isn't UTF-8
      (check (where "(?<=é)(.)(?=日)" "é日é語日") => #(7 10 7 10))
      (check (rx-match (compile-rx "(?<=\\x{fffd}).(?!\\x{fffd})") #u8(97 255 98 255 99)) => #(4 5))
      (check (rx-match (compile-rx "(?<=\\xff)." bytes: #t) #u8(1 255 3)) => #(2 3))
      (check (rx-match-octets (compile-rx "b(?=c)") "abbc") => #(2 3))
      ;; only what lies between the bounds is there
      (check (rx-match (compile-rx "(?<!a)b") "ab" 1) => #(1 2))
      (check (rx-match (compile-rx "a(?!b)") "ab" 0 1) => #(0 1))
      (check (rx-search (compile-rx "(\\w+)(?=@)") "to drew@example") => '("drew" "drew"))
      (check (refused? "(?=(a))") => #t)
      (check (refused? "(?=a") => #t))

    (test-case "all lookaround bits fit in a transition key"
      (let* ((limit (- (+ 1 (integer-length (##greatest-fixnum))) 21))
             (prefix (apply string-append (make-list limit "(?=xy)")))
             (re (compile-rx (string-append prefix "(x)"))))
        (check (rx-match? re "xy") => #t)
        (check (rx-match re "xy") => #(0 1 0 1))
        (check (rx-match? re "xz") => #f)
        (check (refused? (string-append prefix "(?=xy)")) => #t)))

    (test-case "lookaround takes linear time too"
      (let ((re (compile-rx "(?=(?:a+)+$)(?<!(?:a+)+b)c|(?=.*z)a"))
            (subject (make-string 100000 #\a)))
        (check (rx-match? re subject) => #f)
        (check (rx-match re subject) => #f)))

    (test-case "a backreference to a group of few texts"
      (check (where "(['\"])(.*?)\\1" "say \"it's\" now") => #(4 10 4 5 5 9))
      (check (where "<(b|i|em)>(.*?)</\\1>" "<b><i>x</b></i>") => #(0 11 1 2 3 7))
      (check (where "(a?)b\\1" "bab") => #(0 1 0 0))
      (check (where "(a|ab)(c|bcd)(d*)\\1" "abcdab") => #(0 5 0 1 1 4 4 4))
      (check (where "([ab])([cd])(?:\\2|\\1)+" "xadadd") => #(1 6 1 2 2 3))
      ;; Crossing, nested and disjoint capture lifetimes.
      (check (where "([ab])([cd])\\1\\2" "acac") => #(0 4 0 1 1 2))
      (check (where "([ab])([cd])\\1\\2" "acad") => #f)
      (check (where "([ab])([cd])\\1([ef])\\2\\3" "bdbfdf") => #(0 6 0 1 1 2 3 4))
      (check (where "([ab])([cd])\\2\\1" "acca") => #(0 4 0 1 1 2))
      (check (where "([a-z])\\1([a-z])\\2([a-z])\\3([a-z])\\4" "aabbccdd")
             => #(0 8 0 1 2 3 4 5 6 7))
      (check-exception (compile-rx "([a-z])([a-z])([a-z])([a-z])\\1\\2\\3\\4") ContractViolation?)
      (check (where "(?i)(a)x\\1" "AxA") => #(0 3 0 1))
      (check (refused? "(.*)\\1") => #t)
      (check (refused? "(a+)\\1") => #t)
      (check (refused? "(a)|b\\1") => #t)
      (check (refused? "(a\\1)") => #t))

    (test-case "a backreference to any group, when asked for"
      (def (where-any p s . options) (rx-match (apply compile-rx p backreferences: #t options) s))
      (check (refused? "(\\w+) \\1") => #t)
      (check (where-any "\\b(\\w+) \\1\\b" "it is is so") => #(3 8 3 5))
      (check (where-any "\\b(\\w+) \\1\\b" "it is so") => #f)
      (check (where-any "(a+)b\\1" "aaabaa") => #(1 6 1 3))
      (check (where-any "(a+?)\\1" "aaaa") => #(0 2 0 1))
      (check (where-any "^(.+)(.+)\\2\\1$" "abcccab") => #f)
      (check (where-any "^(.+)(.+)\\2\\1$" "abccab") => #(0 6 0 2 2 3))
      ;; the last text of a group in a repetition, and one that took no part
      (check (where-any "(?:(\\w+),)+\\1" "a,bc,bc") => #(0 7 2 4))
      (check (where-any "(?:(a+)|b)\\1" "b") => #f)
      (check (where-any "(?:(a+)|b)*\\1c" "aabaac") => #(0 6 3 4))
      ;; nothing goes round for ever
      (check (where-any "(a*)(?:\\1)*b" "aaab") => #(0 4 0 3))
      (check (where-any "(b*)(?:\\1|a)*c" "aac") => #(0 3 0 0))
      ;; with lookaround, case, bytes and characters beyond ASCII
      (check (where-any "(\\w+)-(?!\\w*z)\\1" "ab-abz cd-cd") => #(7 12 7 9))
      (check (where-any "(?i)(\\w+)-\\1" "aB-Ab") => #(0 5 0 2))
      (check (where-any "(\\w+)-\\1" "aB-Ab") => #f)
      (check (where-any "(.+)-\\1" "日é-日é") => #(0 11 0 5))
      (check (rx-match (compile-rx "([^-]+)-\\1" backreferences: #t bytes: #t) #u8(255 200 45 255 200)) => #(0 5 0 2))
      (check (rx-match (compile-rx "(\\w+)-\\1" backreferences: #t) "ab-abab" 1 5) => #f)
      (check (rx-search (compile-rx "(\\w+)-\\1" backreferences: #t) "ab-ab") => '("ab-ab" "ab"))
      (check (rx-match? (compile-rx "(\\w+)-\\1" backreferences: #t) "ab-ab") => #t)
      ;; the option changes nothing for others
      (check (where-any "(a|b)+c" "xabc") => #(1 4 2 3)))

    (test-case "a search with backreferences may take so many steps only"
      (let ((re (compile-rx "^(a+)+\\1b" backreferences: 100000)) (many (make-string 60 #\a)))
        (check (rx-match? re "aaab") => #t)
        (check-exception (rx-match? re many) RxLimitExceeded?)
        (check-exception (rx-match re many) rx-limit-exceeded?)
        ;; it can be used again after that
        (check (rx-match re "aaab") => #(0 4 1 2)))
      ;; Charge each character comparison, including the ones before a mismatch.
      (let ((re (compile-rx "^(.{256})\\1$" backreferences: 300))
            (text (make-string 512 #\a)))
        (check-exception (rx-match? re text) RxLimitExceeded?)
        (check (rx-match? (compile-rx "^(.{256})\\1$" backreferences: 600) text) => #t)
        (string-set! text 511 #\b)
        (check-exception (rx-match? re text) RxLimitExceeded?))
      (check-exception (compile-rx "(a\\1)" backreferences: #t) ContractViolation?)
      ;; Finite crossing references stay on the automaton even when opted in.
      (check (rx-match? (compile-rx "([ab])([cd])\\1\\2" backreferences: 1) "acac") => #t)
      ;; what needs none has no limit
      (check (rx-match? (compile-rx "^(a+)+b" backreferences: 10) (make-string 100000 #\a)) => #f)
      (check-exception (compile-rx "(a+)\\1" backreferences: 0) ContractViolation?)
      (check-exception (compile-rx "(a+)\\1" backreferences: "x") ContractViolation?))

    (test-case "a match right here"
      ;; from each place, the same as rx-match with \\A, in bytes, octets and characters
      (def (octets s) (list->string (map integer->char (u8vector->list (string->utf8 s)))))
      (def (same? pattern text . options)
        (let* ((re (apply compile-rx pattern options))
               (reference (apply compile-rx (string-append "\\A(?:" pattern ")") options))
               (bytes (string->utf8 text)))
          (let loop ((i 0))
            (or (> i (string-length text))
                (let* ((at (lambda (i) (and i (u8vector-length (string->utf8 (substring text 0 i))))))
                       (want (rx-match reference bytes (at i)))
                       (found (rx-match-characters-here re text i)))
                  (and (equal? want (rx-match-here re bytes (at i)))
                       (equal? want (rx-match-octets-here re (octets text) (at i)))
                       (equal? want (and found (vector-map at found)))
                       (loop (+ i 1))))))))
      (for-each
       (lambda (pattern)
         (check (same? pattern "") => #t)
         (check (same? pattern "abbé aab\nb日日x aa") => #t))
       '("a" "a+b" "(a+)(b)?" "(a|ab)(b*)" "a*?" "a+?b" "(?:a|)*" "b$" "(?m)b$" "^b" "\\bb" "\\Bb" "é|日+" "[^a-z]+" ""
         "b(?= )" "a(?!a*b)" "(?<!b)b" "(?=.*x)(.)"))
      (check (same? "(a+|b)\\1" "aaaabbab" backreferences: #t) => #t)
      (check (rx-match-here (compile-rx "b") "ab") => #f)
      (check (rx-match-here (compile-rx "b") "ab" 1) => #(1 2))
      (check (rx-match-here (compile-rx "b+") "abbb" 1 3) => #(1 3))
      (check (rx-match-characters-here (compile-rx "é+") "caféé!" 3) => #(3 5))
      ;; a pattern keeps nothing of one kind of match for the other
      (let (re (compile-rx "(b)c?"))
        (check (rx-match re "abc") => #(1 3 1 2))
        (check (rx-match-here re "abc") => #f)
        (check (rx-match-here re "abc" 1) => #(1 3 1 2))
        (check (rx-match re "abc") => #(1 3 1 2)))
      (check-exception (rx-match-characters-here (compile-rx "a" bytes: #t) "a") ContractViolation?)
      (check-exception (rx-match-characters-here (compile-rx "a") "a" 2) ContractViolation?))

    (test-case "the anchored start is released when the state cache is cleared"
      (let (re (compile-rx "^x{10000}$"))
        (check (rx-match-here re (make-string 10000 #\x)) => #(0 10000))
        ;; After the 10000-state reset, a short prefix must build fresh transitions.
        (let (remaining (rx-state-count re))
          (check (rx-match-here re "x") => #f)
          (check (> (rx-state-count re) remaining) => #t))))

    (test-case "a count up to 10000"
      (check (where "^x{3000}$" (make-string 3000 #\x)) => #(0 3000))
      (check (m? "^x{3000}$" (make-string 2999 #\x)) => #f)
      (check (refused? "x{10001}") => #t))

    (test-case "what RE2 can't do is refused"
      (check (refused? "a(b") => #t)
      (check (refused? "a)b") => #t)
      (check (refused? "*a") => #t)
      (check (refused? "[b-a]") => #t)
      (check (refused? "\\1") => #t)
      (check (m? "\\12" "\n") => #t))

    (test-case "every match"
      (def (all pattern subject . options) (apply rx-match-all (compile-rx pattern) subject options))
      (def (texts pattern subject) (map car (rx-search-all (compile-rx pattern) subject)))
      (check (all "a(b)?" "ab a") => [#(0 2 1 2) #(3 4 #f #f)])
      (check (all "x" "abc") => [])
      (check (all "aa" "aaaaa") => [#(0 2) #(2 4)])
      ;; a match of nothing: at every place, but not right behind another
      (check (all "" "ab") => [#(0 0) #(1 1) #(2 2)])
      (check (all "" "") => [#(0 0)])
      (check (all "a*" "baaac") => [#(0 0) #(1 4) #(5 5)])
      (check (all "x*" "é日") => [#(0 0) #(2 2) #(5 5)])
      (check (map (cut vector-ref <> 0) (rx-match-all (compile-rx "" bytes: #t) "é")) => [0 1 2])
      ;; what is before the place where a search goes on
      (check (texts "^a" "aaa") => ["a"])
      (check (texts "\\Aa" "aaa") => ["a"])
      (check (texts "(?m)^a" "aa\na") => ["a" "a"])
      (check (texts "\\ba" "aa a") => ["a" "a"])
      (check (texts "\\Ba" "aaa") => ["a" "a"])
      (check (texts "a\\b|b" "ab a") => ["b" "a"])
      (check (texts "(?<=a)b" "ab b") => ["b"])
      (check (texts "(?<=a)a" "aaa") => ["a" "a"])
      (check (texts "(?<!a)a" "aa ba") => ["a" "a"])
      (check (texts "(?<![a-z]{2})x|ab" "abx x") => ["ab" "x"])
      (check (texts "a(?=b)" "abaab") => ["a" "a"])
      (check (map (cut vector-ref <> 0) (all "(?=a)" "aba")) => [0 2])
      ;; the text begins at `start`, as for rx-match
      (check (all "^b" "abb" 1) => [#(1 2)])
      (check (all "b$" "abb" 0 2) => [#(1 2)])
      (check-exception (all "b" "abb" 4) ContractViolation?)
      ;; with backreferences to any group
      (check (rx-match-all (compile-rx "\\b(a+)\\1" backreferences: #t) "aa aaaa") => [#(0 2 0 1) #(3 7 3 5)]))

    (test-case "places in characters"
      (def (places pattern subject . options)
        (apply rx-match-all (compile-rx pattern) subject characters: #t options))
      (check (places "(日)|b" "é日b") => [#(1 2 1 2) #(2 3 #f #f)])
      (check (places "b" "ab") => [#(1 2)])
      (check (places "(?<=é).(.)" "é日b") => [#(1 3 2 3)])
      (check (places "$" "é😀") => [#(2 2)])
      ;; the range is in bytes, and begins and ends between characters
      (check (places "." "é日b" 2) => [#(1 2) #(2 3)])
      (check (places "." "é日b" 2 5) => [#(1 2)])
      (check (places "." "é日b" 6) => [])
      (check-exception (places "." "é" 1 2) ContractViolation?)
      (check-exception (places "." "é" 0 1) ContractViolation?)
      (check-exception (places "." "é日b" 2 4) ContractViolation?)
      (check (rx-match-all (compile-rx ".") "é" 1 2) => [#(1 2)])
      (check-exception (rx-match-all (compile-rx "." bytes: #t) "é" characters: #t) ContractViolation?)
      (check-exception (places "a" (string->utf8 "a")) ContractViolation?))

    (test-case "replacing, splitting and quoting"
      (def (re pattern) (compile-rx pattern))
      (check (rx-replace (re "b+") "abbabb" "x") => "axabb")
      (check (rx-replace-all (re "b+") "abbabb" "x") => "axax")
      (check (rx-replace-all (re "é") "aéb日é" "") => "ab日")
      (check (rx-replace-all (re "") "ab" "-") => "-a-b-")
      (check (rx-replace-all (re "x") "ab" "-") => "ab")
      ;; what is put there means nothing by itself
      (check (rx-replace-all (re "(a)") "aa" "\\1$&") => "\\1$&\\1$&")
      (check (rx-replace-all (re "(\\w+)@(\\w+)?") "me@home you@" (lambda (all name place) (string-append (or place "?") ":" name)))
             => "home:me ?:you")
      (check (rx-replace-all (re "b") #u8(97 98 98) #u8(0)) => #u8(97 0 0))
      (check-exception (rx-replace-all (re "b") "abb" #u8(0)) ContractViolation?)
      (check-exception (rx-replace (re "b") "abb" (lambda (_) 1)) ContractViolation?)
      (check (rx-split (re ",\\s*") "a, b,,é,") => ["a" "b" "" "é" ""])
      (check (rx-split (re ",") "") => [""])
      (check (rx-split (re "x*") "axxb") => ["a" "b"])
      (check (rx-split (re "b") #u8(97 98 99)) => [#u8(97) #u8(99)])
      (let (odd "\\.?*+|^$[]{}()-a é/#")
        (check (rx-match (re (rx-quote odd)) odd) => (vector 0 (u8vector-length (string->utf8 odd))))
        (check (rx-match? (re (string-append "^[" (rx-quote "]^-\\") "]+$")) "-]\\^") => #t)))

    (test-case "stepping through a long text takes time in proportion to it"
      (let (text (string-concatenate (make-list 20000 "é ab ")))
        (for-each
         (lambda (pattern)
           (check (length (rx-match-all (compile-rx pattern) text characters: #t)) => 20000))
         ["ab" "\\bab\\b" "(?<=é )a(b)" "a(?=b)"])))

    (test-case "a subject and its bounds are checked"
      (let (re (compile-rx "b"))
        (check-exception (rx-match? re 'abc) ContractViolation?)
        (check-exception (rx-match re "abc" 2 1) ContractViolation?)
        (check-exception (rx-search re "abc" 0 9) ContractViolation?)
        (check-exception (rx-match-octets? re "abc" -1) ContractViolation?)
        (check (rx-match? re (string->utf8 "abc") 1 2) => #t)
        (check (rx-match? re "abc" 2) => #f)
        (check (rx-search re "abc" 2) => #f)))))
