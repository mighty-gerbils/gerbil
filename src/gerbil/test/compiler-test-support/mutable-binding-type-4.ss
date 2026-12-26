(import :std/test)
(def later (void))
(set! later (lambda () 1))

(def other 5)
(set! other (lambda () 2))

(def (get-local)
  (let (local (void))
    (set! local (lambda () 3))
    (local)))

;; The common type of a procedure and null is builtin. With a pair
;; instead of null it is subtyped. Both still permit a checked call.
(def (call-local first? xs)
  (let (f '())
    (set! f (if first? car cdr))
    (when (null? xs) (error "empty list"))
    (f xs)))

(def (call-expression which xs)
  (let (f '(pending))
    ((begin
       (when which (set! f (if (eq? which 'first) car cdr)))
       f)
     xs)))

(def (main)
  (check (later) => 1)
  (check (other) => 2)
  (check (get-local) => 3)
  (check (call-local #t '(1 . 2)) => 1)
  (check (call-local #f '(1 . 2)) => 2)
  (check (call-expression 'first '(1 . 2)) => 1)
  (check (call-expression 'second '(1 . 2)) => 2)
  (check-exception (call-expression #f '(1 . 2)) nonprocedure-operator-exception?))
