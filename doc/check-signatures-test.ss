;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Run check-signatures.ss on the pages in doc/testdata and check what it reports.
;;; Run it in the checkout, after make stdlib:
;;;   ./run.sh gxi doc/check-signatures-test.ss
(import :std/misc/process
        :std/format)
(export main)

;; (page expected-exit-code expected-output ...)
(def cases
  '(("doc/testdata/match/src/std/log/level.md" 0 "OK 1,")
    ("doc/testdata/mismatch/src/std/log/level.md" 1 "level.md:3: MISMATCH user-log-level")
    ("doc/testdata/malformed/src/std/log/level.md" 1 "level.md:5: MALFORMED user-log-level" "OK 1,")
    ("doc/testdata/method/src/std/encoding/json/io.md" 0 "OK 1,")
    ("doc/testdata/method-mismatch/src/std/encoding/json/io.md" 1
     "io.md:3: MISMATCH BufferedWriter-write-json"
     "binding: (BufferedWriter-write-json (writer : BufferedWriter) obj (ctx : JSONWriteContext)) => :fixnum")
    ("doc/testdata/union/src/std/serde/serialize.md" 0 "OK 1,")
    ("doc/testdata/union-both/src/std/serde/serialize.md" 0 "OK 1,")
    ("doc/testdata/generated/src/std/format/ioutil.md" 0 "OK 1,")
    ("doc/testdata/syntax/src/std/misc/ports.md" 0 "ports.md:3: SYNTAX with-output")
    ("doc/testdata/overview/src/std/struct.md" 0 "SKIPPED 1,")
    ("doc/testdata/no-such-page.md" 1 "no-such-page.md:0: ERROR" "no such page")))

;; whether sub appears in str
(def (contains? str sub)
  (let ((n (string-length str)) (m (string-length sub)))
    (let loop ((i 0))
      (cond ((> (+ i m) n) #f)
            ((string=? (substring str i (+ i m)) sub) #t)
            (else (loop (1+ i)))))))

(def (run-check page)
  (let* ((code 0)
         (output (run-process ["gxi" "doc/check-signatures.ss" page]
                              stderr-redirection: #t
                              check-status: (lambda (status settings) (set! code status)))))
    (values (quotient code 256) output)))

(def (main)
  (let (failures
        (filter
         (lambda (c)
           (let ((page (car c)) (expected (cadr c)) (strings (cddr c)))
             (let ((values code output) (run-check page))
               (let (ok? (and (= code expected) (andmap (cut contains? output <>) strings)))
                 (printf "%a %a\n" (if ok? "PASS" "FAIL") page)
                 (unless ok? (printf "  exit %a, expected %a; output:\n%a" code expected output))
                 (not ok?)))))
         cases))
    (exit (if (null? failures) 0 1))))
