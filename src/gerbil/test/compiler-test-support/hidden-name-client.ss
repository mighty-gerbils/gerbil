;;; -*- Gerbil -*-
;;; Strings import the sources again. The first import makes this compilation
;;; differ from those of the providers.
(import :std/iter
        "hidden-name-provider"
        "hidden-name-shared-a"
        "hidden-name-shared-b")
(export main)

;; The interfaces are two, although they have the same namespace and method
(defclass both ())
(define-method-a both 'method-a)
(define-method-b both 'method-b)

(def (type-id obj)
  (##type-id (##structure-type obj)))

(def (main)
  (def box (make-box 3))
  (write [(get-first) (get-second) (get-state) (get-inner) (get-a) (get-b)
          (get-temporary) (get-generated) (get-derived)
          (call-generated 1) (call-generated 1 z: 4) (call-generated 1 5 z: 6)
          (box-value box) (box-of? box) (box-of? 3) (box-area box)
          (call-method 1) (hidden-value (hidden-instance 'object))
          cost$%usd cost$%usd2 (price$%tag-value (make-price$%tag 44))
          (a? (make-a 1)) (b? (make-b 1))
          (a? (make-b 1)) (b? (make-a 1)) (a? (make-$%1 1))
          (eq? (type-id (make-a 1)) (type-id (make-b 1)))
          (eq? (type-id (make-a 1)) (type-id (make-$%1 1)))
          (call-method-a (make-both)) (call-method-b (make-both))]))
