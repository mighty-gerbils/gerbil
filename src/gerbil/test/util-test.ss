;; -*- Gerbil -*-
;;; © fare@tunes.org
;;;; Testing the runtime utilities

(export util-test)

(import
  :gerbil/runtime
  :std/text/parser/char-set
  (only-in :std/io/tempfile call-with-temporary-directory)
  (only-in :std/test test-suite test-case check check-exception check-function))

(def (slash? c)
  (eqv? c #\/))

(def (not-slash? c)
  (not (slash? c)))

(def (vowel? c)
  (memv c '(#\a #\e #\i #\o #\u)))

(def util-test
  (test-suite "test :gerbil/runtime/util"
    (test-case "create-directory* accepts a directory that another process creates first"
      (call-with-temporary-directory "create-directory-"
        (lambda (dir)
          ;; Each process waits for the others, then they create the same directories.
          (def (program n)
            (object->string
             `(begin
                (call-with-output-file ,(path-expand (string-append "ready" (number->string n)) dir) void)
                (let wait ((remaining 3000))
                  (unless (andmap (lambda (n) (file-exists? (string-append ,dir "/ready" (number->string n)))) '(0 1 2 3))
                    (when (zero? remaining)
                      (error "Timed out waiting for directory creators"))
                    (thread-sleep! 0.01)
                    (wait (- remaining 1))))
                (let loop ((i 0))
                  (when (< i 300)
                    (create-directory* (string-append ,dir "/" (number->string i) "/a/b"))
                    (loop (+ i 1)))))))
          (def processes
            (map (lambda (n)
                   (open-process [path: "gxi" arguments: ["-e" (program n)]
                                  stdin-redirection: #f stdout-redirection: #f stderr-redirection: #f]))
                 '(0 1 2 3)))
          (check (map process-status processes) => '(0 0 0 0))
          (for-each close-port processes)
          (check (file-exists? (path-expand "299/a/b" dir)) => #t)
          (call-with-output-file (path-expand "file" dir) void)
          (check-exception (create-directory* (path-expand "file/a" dir)) true))))
    (test-case "box-of? checks the boxed value"
      (check ((box-of? symbol?) (box 'key)) => #t)
      (check (box-of? symbol? (box 1)) => #f)
      (check (box-of? (lambda (_) (error "not a box")) #f) => #f))
    (test-case "pair-of? constructs a predicate or checks a value directly"
      (def entry? (pair-of? symbol? fixnum?))
      (check (entry? '(key . 3)) => #t)
      (check (entry? '(key . wrong)) => #f)
      (check (entry? '()) => #f)
      (check (pair-of? symbol? fixnum? '(key . 3)) => #t)
      (check (list-of? entry? '((a . 1) (b . 2))) => #t))
    (test-case "list-of? checks a finite spine and short-circuits in order"
      (def seen [])
      (def (positive-number? x)
        (set! seen (cons x seen))
        (and (number? x) (> x 0)))
      (def positive-list? (list-of? positive-number?))
      (check (apply list-of? [symbol? '(a b c)]) => #t)
      (check (positive-list? []) => #t)
      (check (positive-list? [1 2 3]) => #t)
      (check (reverse seen) => [1 2 3])
      (set! seen [])
      (check (positive-list? [1 -2 3]) => #f)
      (check (reverse seen) => [1 -2])
      (set! seen [])
      (check (list-of? positive-number? (cons 1 2)) => #f)
      (check seen => [1])
      (check (positive-list? 1) => #f)
      (let (cycle (list 1 2 3))
        (set-cdr! (cddr cycle) cycle)
        (check (positive-list? (cons 4 cycle)) => #f)
        (set-cdr! cycle cycle)
        (check (positive-list? cycle) => #f)))
    (test-case "vector-of? checks boxed elements in order and stops at the first failure"
      (def seen [])
      (def symbols? (vector-of? (lambda (x) (set! seen (cons x seen)) (symbol? x))))
      (check (symbols? '#()) => #t)
      (check (symbols? (u8vector 1)) => #f)
      (check seen => [])
      (check (symbols? '#(a 1 b)) => #f)
      (check (reverse seen) => '(a 1))
      (check (vector-of? symbol? '#(a b)) => #t))
    (test-case "plist-of? checks alternating fields on finite even spines"
      (def properties? (plist-of? symbol? fixnum?))
      (check (plist-of? symbol? fixnum? []) => #t)
      (check (properties? '(a 1 b 2)) => #t)
      (for-each (lambda (xs) (check (properties? xs) => #f))
        '(a (a) (a 1 b) (a 1 . b) (1 2) (a b)))
      (let (cycle (list 'a 1 'b 2))
        (set-cdr! (cdddr cycle) cycle)
        (check (properties? cycle) => #f))
      (let (cycle (list #t #t #t))
        (set-cdr! (cddr cycle) cycle)
        (check (plist-of? true true cycle) => #f)))
    (test-case "remove1 variants preserve the suffix and the original on a miss"
      (let* ((tail (list 'a 'b))
             (xs (cons 'a tail)))
        (for-each
         (lambda (remove)
           (check (eq? (remove 'a xs) tail) => #t)
           (check (eq? (remove 42 xs) xs) => #t)
           (check (remove 'a '(a . end)) => 'end))
         [remove1 remq1 remv1])
        (check (eq? (remf symbol? xs) tail) => #t)
        (check (eq? (remf number? xs) xs) => #t)
        (check (remf number? '(a 1 . end)) => '(a . end))))
    (test-case "lookup can return before visiting a malformed tail"
      (def entries (cons (cons 'found 7) 'unvisited))
      (def properties (cons 'found (cons 7 'unvisited)))
      (check (car (assq 'found entries)) => 'found)
      (check (cdr (assv 'found entries)) => 7)
      (check (cdr (assoc 'found entries)) => 7)
      (check (agetq 'found entries) => 7)
      (check (pgetq 'found properties) => 7)
      (check (cadr properties) => 7))
    (test-case "alist and plist lookup defaults"
      (def (check-getter get get/else entries)
        (let (calls 0)
          (def (on-miss)
            (set! calls (1+ calls))
            'absent)
          (check (get 'missing entries) => #f)
          (check (eq? (get 'missing entries on-miss) on-miss) => #t)
          (check (get/else 'found entries on-miss) => #f)
          (check calls => 0)
          (check (get/else 'missing entries on-miss) => 'absent)
          (check calls => 1)))
      (for-each (lambda (get get/else)
                  (check-getter get get/else '((found . #f))))
        [agetq agetv aget] [agetq/else agetv/else aget/else])
      (for-each (lambda (get get/else)
                  (check-getter get get/else '(found #f)))
        [pgetq pgetv pget] [pgetq/else pgetv/else pget/else]))
    (test-case "folds accept a distinct seed and stop at the shortest spine"
      (def (collect item acc)
        (cons item (if (eq? acc 'empty) [] acc)))
      (check (foldl collect 'empty []) => 'empty)
      (check (foldr collect 'empty []) => 'empty)
      (check (foldl collect 'empty '(a b . tail)) => '(b a))
      (check (foldr collect 'empty '(a b . tail)) => '(a b))
      (check (foldl (lambda (k v acc) (cons (cons k v) acc))
                    [] '(a b c) '(1 2))
             => '((b . 2) (a . 1)))
      (check (foldr (lambda (k v flag acc) (cons [k v flag] acc))
                    [] '(a b) '(1 2) '(#t))
             => '((a 1 #t))))
    (test-case "string-join accepts both separator types and checks elements"
      (check (string-join [] #\/) => "")
      (check (string-join '("a" "b" "") #\/) => "a/b/")
      (check (string-join '("a" "b") "::") => "a::b")
      (check-exception (string-join '("a" 2) ",") true))
    (test-case "read-u8vector and write-u8vector need a port of bytes"
      (check (call-with-output-u8vector (lambda (p) (write-u8vector (u8vector 65 66) p)))
             => (u8vector 65 66))
      (check (let (bytes (make-u8vector 2 0))
               (read-u8vector bytes (open-input-u8vector (u8vector 1 2)))
               bytes)
             => (u8vector 1 2))
      (check-exception (call-with-output-string
                        (lambda (p) (write-u8vector (u8vector 65 66) p)))
                       true)
      (check-exception (read-u8vector (make-u8vector 2) (open-input-string "ab")) true))
    (test-case "string-index"
      (check-function string-index
        "abcde" #\c => 2
        "chronos" vowel? => 3
        "chronos" vowel? 4 => 5
        "chronos" vowel? 4 6 => 5
        "chronos" vowel? 4 5 => #f
        "chronos" vowel? 4 4 => #f
        "chronos" vowel? 4 #f => 5
        "" vowel? => #f
        "" 42 =>! true
        ;; border conditions
        "chronos" vowel? 10 3 => #f
        "chronos" vowel? 0 -1 => #f
        "chronos" vowel? 4 8 =>! true
        "chronos" vowel? 8 8 =>! true
        "chronos" vowel? -1 =>! true))
    (test-case "string-rindex"
      (check-function string-rindex
        "abcde" #\c => 2
        "chronos" vowel? => 5
        "chronos" vowel? 6 => 5
        "chronos" vowel? 5 => 5
        "chronos" vowel? 4 => 3
        "chronos" vowel? 3 => 3
        "chronos" vowel? 2 => #f
        "chronos" vowel? 6 6 => #f
        "chronos" vowel? 6 5 => 5
        "chronos" vowel? 6 5 => 5
        "chronos" vowel? 4 4 => #f
        "chronos" vowel? 4 3 => 3
        "chronos" vowel? 4 2 => 3
        ;; border conditions
        "" vowel? => #f
        "" 42 =>! true
        "chronos" vowel? -2 0 => #f
        "chronos" vowel? 7 =>! true
        "chronos" vowel? 7 4 =>! true
        "chronos" vowel? 0 -1 =>! true
        "chronos" vowel? 0 8 => #f
        "chronos" vowel? -1 => #f))))
