;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Foreign allocation failure regression
(import :std/test
        :std/error
        :std/ffi
        (prefix-in :std/ffi/base base-)
        ./ffi-test-support)
(export ffi-test)

(def ffi-test
  (test-suite "C foreign function interface"
    (test-case "the package and base module share the same types"
      (check (eq? AllocationError::t base-AllocationError::t) => #t)
      (check (eq? raw-c-struct::t base-raw-c-struct::t) => #t))
    (test-case "null allocation is not premature input or retryable I/O"
      (let (error (with-catch values (lambda () (check-pointer allocation-test #f))))
        (check error ? AllocationError?)
        (check error ? foreign-allocation-error?)
        (check (PrematureEndOfInput? error) => #f)
        (check (IOError? error) => #f)
        (check (car (Error-irritants error)) => 'allocation-test)
        (check (Error-where error) ? string?)))
    (test-case "the code of C-initialize runs when the module is loaded"
      (check (c-initialized) => 42))))
