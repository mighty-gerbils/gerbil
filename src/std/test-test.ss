;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; tests for :std/test itself
(import :std/error
        ./test
        ./test/base)
(export test-test)

;; run a check in a test case of its own, out of sight of this one
(def (check-ok? thunk)
  (parameterize ((current-test-config
                  (TestConfig verbosity: VERBOSITY-QUIET capture-output?: #f)))
    (test-result-ok?
     (let/cc E
       (parameterize ((current-test-exit E))
         (test-case! (TestCase "check" thunk)))))))

(def (always _) #t)

(def test-test
  (test-suite "std/test"
    (test-case "check-exception accepts an exception that satisfies the predicate"
      (check (check-ok? (lambda () (check-exception (error "oops") Error?))) => #t)
      (check (check-ok? (lambda () (check (error "oops") =>! Error?))) => #t)
      (check (check-ok? (lambda () (check-exception (raise #f) not))) => #t))

    (test-case "check-exception rejects any other exception"
      (check (check-ok? (lambda () (check-exception (raise 'oops) Error?))) => #f))

    ;; the predicate must not see the error of the check itself
    (test-case "check-exception fails when nothing is raised"
      (check (check-ok? (lambda () (check-exception 'fine symbol?))) => #f)
      (check (check-ok? (lambda () (check-exception 'fine Error?))) => #f)
      (check (check-ok? (lambda () (check-exception 'fine always))) => #f)
      (check (check-ok? (lambda () (check 'fine =>! Error?))) => #f))))
