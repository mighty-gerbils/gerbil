;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; :std/ffi/pointer unit-tests
(import :std/test
        :std/error
        :std/ffi/pointer
        (prefix-in ./pointer-test-support c-))
(export pointer-test)

(def (message thunk)
  (with-catch (lambda (e) (if (Error? e) (Error-message e) (call-with-output-string "" (cut display-exception e <>))))
              (lambda () (thunk) "no error")))
(def (message-has? text thunk)
  (let (str (message thunk))
    (or (and (string-contains str text) #t) str)))

(def pointer-test
  (test-suite "C functions with checked arguments"
    (test-case "numbers"
      (check (c-add 2 3) => 5)
      (check (c-half 3) => 1.5)
      (check (c-code 65) => 65)
      (check (message (cut c-code 300)) => "argument 1 has to be an integer in the range of char")
      (check (message-has? "contract violation" (cut c-half 'x)) => #t))
    (test-case "pointers"
      (let (p (c-shared))
        (check (pointer-tags p) => '(point*))
        (check [(c-point-x p) (c-point-y p) (c-point-x #f)] => [3 4 -1])
        (check (c-point-x (pointer-cast p 'void*)) => 3)
        (check (message (cut c-point-x (pointer-cast p 'other*))) => "argument 1 has to be a pointer (point*) or #f")
        (check (message (cut c-point-x (u8vector 1 0 0 0))) => "argument 1 has to be a pointer (point*) or #f")))
    (test-case "tags stay when the garbage collector runs"
      (let* ((pointers (map (lambda (i) (allocate 8 (if (even? i) 'even* 'odd*))) (iota 100)))
             (cast (pointer-cast (car pointers) 'cast*)))
        (for-each (lambda (_) (##gc) (map list (iota 100000))) (iota 4))
        (check (map (lambda (p) (car (pointer-tags p))) pointers) => (map (lambda (i) (if (even? i) 'even* 'odd*)) (iota 100)))
        (check (pointer-tags cast) => '(cast*))))
    (test-case "bytes and cells"
      (check (c-sum (u8vector 1 2 3) 3) => 6)
      (check (c-sum (bytes->pointer (u8vector 1 2 3)) 2) => 3)
      (check (message-has? "argument 1 has to be a u8vector" (cut c-sum "abc" 3)) => #t)
      (let ((i (make-cell 'int)) (d (make-cell 'double)))
        (c-fill i d)
        (check [(cell-ref i) (cell-ref d)] => [-7 .25])))
    (test-case "strings"
      (check (c-string-size "héllo") => 6)
      (check (message-has? "#\\nul" (cut c-string-size "a\x0;b")) => #t)
      (check [(c-name 0) (c-name 1)] => [#f "caf\xfffd;"])
      (let (p (bytes->pointer #u8(65 255 66 0)))
        (unwind-protect
          (check (pointer->string p) => "A\xfffd;B")
          (free-pointer p)))
      (let (text (string->pointer "a needle"))
        (check (pointer->string (c-find-text text "need")) => "needle")
        (free-pointer text)
        (check (message (cut c-string-size text)) => "this pointer was freed")))
    (test-case "variables are read each time"
      (let (before c-counter)
        (c-bump)
        (check [c-counter c-next-counter] => [(+ before 1) (+ before 2)])))
    (test-case "values of any size"
      ;; an expression is evaluated once
      (check [c-once c-big-once c-below-once c-byte-once c-evaluations] => [1 (1- (expt 2 64)) -5 255 4])
      (check [c-AN_ENUM c-BIG c-INT_MIN c-minus-one c-point-size]
             => [7 (1- (expt 2 64)) (- (expt 2 31)) -1 8])
      (check [c-RATIO c-GREETING c-NOWHERE] => [1.5 "héllo" #f]))))
