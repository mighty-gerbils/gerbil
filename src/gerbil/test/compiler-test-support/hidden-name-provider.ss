;;; -*- Gerbil -*-
;;; definitions that a macro hides from the rest of the module
(export get-first get-second get-state get-inner)

(defrule (define-hidden getter value)
  (begin
    (def state value)
    (defrule (getter) state)))

(def state 'plain)
(defrule (get-state) state)
(define-hidden get-first 'first)
(define-hidden get-second 'second)

(module Inner
  (export get-inner)
  (defrule (define-hidden getter value)
    (begin
      (def state value)
      (defrule (getter) state)))
  (define-hidden get-inner 'inner))
(import Inner)
