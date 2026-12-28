;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        (only-in :std/list/list unique)
        ./hash)
(export hash-test)

(def hash-test
  (test-suite "the hash for the cache of C headers"
    (test-case "32 digits, that change with the text"
      (let (texts ["" "\x0;" "\x0;\x0;" "a" "b" "ab" "ba" "é" "e" (make-string 100000 #\a) (make-string 100001 #\a)])
        (let (hashes (map text-hash texts))
          (check (andmap (lambda (h) (= (string-length h) 32)) hashes) => #t)
          (check (length (unique hashes)) => (length texts))
          (check (map text-hash texts) => hashes))))
    (test-case "one character in a long text"
      (let* ((text (make-string 50000 #\x)) (before (text-hash text)))
        (for-each (lambda (i)
                    (string-set! text i #\y)
                    (check (equal? (text-hash text) before) => #f)
                    (string-set! text i #\x))
                  [0 1 24999 49998 49999])
        (check (text-hash text) => before)))))
