;;; -*- Gerbil -*-
;;; two modules with one namespace, and a hidden definition of the same name
namespace: hidden-name-shared

(export get-a)

(defrule (define-hidden getter value)
  (begin
    (def state value)
    (defrule (getter) state)))
(define-hidden get-a 'a)
