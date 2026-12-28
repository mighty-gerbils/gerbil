;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; :std/ffi/pointer unit-tests
(import :std/test
        :std/error
        :std/iter
        :std/ffi/pointer
        (prefix-in ./pointer-test-support c-))
(export pointer-test pointer-view-test)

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
        (check [(c-get-x p) (c-get-y p) (c-get-x #f)] => [3 4 -1])
        (check (c-get-x (pointer-cast p 'void*)) => 3)
        (check (message (cut c-get-x (pointer-cast p 'other*))) => "argument 1 has to be a pointer (point*) or #f")
        (check (message (cut c-get-x (u8vector 1 0 0 0))) => "argument 1 has to be a pointer (point*) or #f")))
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
      (check [c-AN_ENUM c-BIG c-INT_MIN c-minus-one c-size-of-point]
             => [7 (1- (expt 2 64)) (- (expt 2 31)) -1 8])
      (check [c-RATIO c-GREETING c-NOWHERE] => [1.5 "héllo" #f]))
    (test-case "members of a struct"
      (let (p (c-make-person))
        (check [c-point::size (pointer-tags p) (c-person-name p) (c-person-height p) (c-person-next p)]
               => [8 '(person*) #f 0. #f])
        (c-person-initial-set! p 65)
        (c-person-flag-set! p 9)                    ; it has 3 bits
        (c-person-below-set! p -3)
        (c-person-height-set! p 3/2)
        (c-person-large-set! p (1- (expt 2 64)))
        (c-person-whole-set! p 258)
        (check [(c-person-initial p) (c-person-flag p) (c-person-below p) (c-person-height p) (c-person-large p)]
               => [65 1 -3 1.5 (1- (expt 2 64))])
        (check [(c-person-whole p) (u8vector-length (pointer->bytes (c-person-parts p) 4)) (c-person-fixed p)] => [258 4 0])
        (c-point-x-set! (c-person-at p) 7)
        (check [(c-point-x (c-person-at p)) (c-sum-x p)] => [7 7])
        (pointer-copy! (c-person-scores p) (u8vector 1 2 3 4) 4)
        (check (pointer->bytes (pointer+ (c-person-scores p) 4) 4) => (u8vector 1 2 3 4))
        (check (message (cut c-person-name #f)) => "argument 1 has to be a pointer (person*), and is NULL")
        (check (message (cut c-person-name (c-shared))) => "argument 1 has to be a pointer (person*) or #f")
        (check (message (cut c-person-next-set! p (c-shared))) => "argument 2 has to be a pointer (person*) or #f")
        (check (message (cut c-person-initial-set! p 300)) => "argument 2 has to be an integer in the range of char")))
    (test-case "a struct keeps what is stored in it"
      (let ((p (c-make-person)) (n (c-make-person)))
        (c-person-name-set! p "zoë")
        (c-person-next-set! p n)
        (c-remember p)
        (for (_ (in-range 5)) (##gc) (make-u8vector 100000 255))
        (check [(c-person-name p) (c-remembered-name)] => ["zoë" "zoë"])
        (check (eq? (c-person-next p) n) => #t)
        ;; and what was stored there isn't kept any more after this
        (c-person-next-set! n p)
        (c-person-next-set! n #f)
        (check [(c-person-next n) (pointer-tags p)] => [#f '(person*)])
        (c-person-name-set! p #f)
        (check (c-person-name p) => #f)))
    (test-case "a pointer into memory keeps that alive"
      (let ((at (c-person-at (let (p (c-make-person)) (c-point-y-set! (c-person-at p) 12) p)))
            (cast (pointer-cast (bytes->pointer (u8vector 1 2 3)) 'char*)))
        (for (_ (in-range 5)) (##gc) (make-u8vector 100000 255))
        (check [(c-point-y at) (pointer->bytes cast 3)] => [12 (u8vector 1 2 3)]))
      ;; unless it's freed by hand
      (let* ((p (c-make-person)) (at (c-person-at p)))
        (free-pointer p)
        (check (message (cut c-point-x at)) => "this pointer was freed")))))

(def pointer-view-test
  (test-suite "C struct views"
    (test-case "a fresh view sees the pointer stored through another view"
      (let ((team (c-make-team)) (p (c-make-person)))
        (c-person-next-set! (c-team-left team) p)
        (check (eq? (c-person-next (c-team-left team)) p) => #t)
        (check (c-person-next (c-team-right team)) => #f)))
    (test-case "the owner keeps each embedded field until it is replaced or cleared"
      (let ((team (c-make-team)) (seen (make-hash-table-eq weak-values: #t)))
        ;; Observe reachability without reading a possibly expired C pointer.
        (def (store! view key)
          (let (p (c-make-person))
            (hash-put! seen key p)
            (c-person-next-set! view p)))
        (def (live)
          (for (_ (in-range 5)) (##gc))
          (filter (cut hash-key? seen <>) '(left right replacement)))
        (store! (c-team-left team) 'left)
        (store! (c-team-right team) 'right)
        (check (live) => '(left right))
        (store! (c-team-left team) 'replacement)
        (check (live) => '(right replacement))
        (c-person-next-set! (c-team-right team) #f)
        (check (live) => '(replacement))
        (c-person-next-set! (c-team-left team) #f)
        (check (live) => [])
        (check (c-person-next (c-team-left team)) => #f)))
    (test-case "a string field keeps the supplied C string alive"
      (let ((team (c-make-team)) (seen (make-hash-table-eq weak-values: #t)))
        (def (store!)
          (let (text (string->pointer "Ada"))
            (hash-put! seen 'name text)
            (c-person-name-set! (c-team-left team) text)))
        (store!)
        (for (_ (in-range 5)) (##gc))
        (check (hash-key? seen 'name) => #t)
        (c-person-name-set! (c-team-left team) #f)))
    (test-case "casts and offsets share the owner's pointer fields"
      (let ((people (allocate (* 2 c-person::size))) (next (c-make-person)))
        (c-person-next-set! (pointer-cast (pointer+ people c-person::size) 'person*) next)
        (check (eq? (c-person-next (pointer+ people c-person::size 'person*)) next) => #t)))
    (test-case "a field that points into its own memory doesn't keep that alive"
      (let (seen (make-hash-table-eq weak-values: #t))
        (def (linked)
          (let* ((team (c-make-team)) (right (c-team-right team)))
            (hash-put! seen 'team team)
            (c-person-height-set! right 1.5)
            (c-person-next-set! (c-team-left team) right)
            (check (eq? (c-person-next (c-team-left team)) right) => #t)
            team))
        (def (collect) (for (_ (in-range 5)) (##gc) (make-u8vector 100000 255)))
        ;; what the field gives does keep it, also when the pointer that was stored is gone
        (let (next (let (team (linked)) (collect) (c-person-next (c-team-left team))))
          (collect)
          (check [(hash-key? seen 'team) (pointer-tags next) (c-person-height next)] => [#t '(person*) 1.5]))
        (collect)
        (check (hash-key? seen 'team) => #f)))
    (test-case "free-pointer of the owner releases what its fields keep"
      (let ((seen (make-hash-table-eq weak-values: #t)) (team (c-make-team)))
        (let (p (c-make-person))
          (hash-put! seen 'p p)
          (c-person-next-set! (c-team-right team) p))
        (free-pointer team)
        (for (_ (in-range 5)) (##gc))
        (check (hash-key? seen 'p) => #f)))))
