;;; -*- Gerbil -*-
;;; Invariant test for compact syntax-quote and mark vector tables:
;;; - multiple structs sharing field names (deduplication)
;;; - hygienic macros with self and external module marks (mark order & context)
;;; - nested module syntax-quote context isolation
;;; - shadowing standard `vector` / `list` bindings at phi=1
package: test

(import :std/test
        :std/iter)
(export main
        sqt-a sqt-a? make-sqt-a sqt-a-x sqt-a-y
        sqt-b sqt-b? make-sqt-b sqt-b-x sqt-b-y
        sqt-c sqt-c? make-sqt-c sqt-c-x sqt-c-y
        sqt-d sqt-d? make-sqt-d sqt-d-x sqt-d-y
        with-hidden-secret
        nested-hygiene-macro)

(begin-syntax
  ;; Shadow Scheme vector/list at phi=1 to verify emitted table initializers
  ;; only rely on unshadowable ##vector / ##cons primitives.
  (def (vector . _) (error "shadowed phi=1 vector must not be called"))
  (def (list . _) (error "shadowed phi=1 list must not be called")))

(defstruct sqt-a (x y) transparent: #t)
(defstruct sqt-b (x y) transparent: #t)
(defstruct sqt-c (x y) transparent: #t)
(defstruct sqt-d (x y) transparent: #t)

(def secret 100)

(defsyntax (with-hidden-secret stx)
  (syntax-case stx ()
    ((_ body)
     #'(let (secret 1)
         (+ secret body)))))

(defsyntax (nested-hygiene-macro stx)
  (syntax-case stx ()
    ((_ val)
     #'(for/fold (acc 0) (n (in-range 1 3))
         (+ acc (with-hidden-secret (+ secret val n)))))))

(module Sub
  (export sub-tag sub-struct sub-struct? make-sub-struct sub-struct-v)
  (defstruct sub-struct (v) transparent: #t)
  (defsyntax (sub-tag stx)
    (syntax-case stx ()
      ((_ x) #'(sub-struct-v (make-sub-struct x))))))

(import Sub)

(def (main)
  (check (sqt-a-x (make-sqt-a 1 2)) => 1)
  (check (sqt-b-y (make-sqt-b 3 4)) => 4)
  (check (sqt-c-x (make-sqt-c 5 6)) => 5)
  (check (sqt-d-y (make-sqt-d 7 8)) => 8)
  ;; Hygienic macro must bind its own `secret` (1) without capturing caller's `secret` (100).
  (check (let (secret 40) (with-hidden-secret secret)) => 41)
  ;; Nested hygienic macro combining external :std/iter `for/fold` + local `with-hidden-secret` + top-level `secret`.
  ;; n=1: 1 + (100 + 7 + 1) = 109; n=2: 1 + (100 + 7 + 2) = 110; total = 219.
  (check (let (secret 999) (nested-hygiene-macro 7)) => 219)
  ;; Nested module macro resolves its own Sub context independently.
  (check (sub-tag 42) => 42))
