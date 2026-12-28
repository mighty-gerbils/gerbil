;;; -*- Gerbil -*-
;;; phase sections written as data: types, interfaces, marks and other phases
package: test

(export #t)

(def (hidden-greeting name)
  (string-append "hello " name))

(interface Speaker
  (say (word : :string)) => :string
  (repeat (count : :fixnum) loud: (loud? : :boolean := #f)) => :string)

(defclass Person
  ((name : :string)
   (age :~ (lambda (x) (and (fixnum? x) (fx>= x 0))) :- :fixnum := 3)
   (tags : :list := []))
  final: #t)

(defmethod {say Person}
  (lambda (self word) (string-append self.name ": " word))
  interface: Speaker)
(defmethod {repeat Person}
  (lambda (self count loud: (loud? : :boolean := #f)) (string-append self.name (if loud? "!" "?") (number->string count)))
  interface: Speaker)

;; The template refers to a binding that isn't exported to the client's scope.
(defrule (greet who)
  (let (tmp who) (hidden-greeting tmp)))

;; The names that this macro generates carry its marks to other modules.
(defrules define-accessor ()
  ((_ getter state value)
   (begin
     (def state value)
     (defrule (getter) state))))
(define-accessor get-answer answer 42)
(define-accessor get-other other 'other)

;; Here only the marks tell the bindings apart: every use of the macro defines
;; its own `state`, and another one is in the scope of the module.
(def state 'module)
(defrules define-hidden-state ()
  ((_ getter value)
   (begin
     (def state value)
     (defrule (getter) state))))
(define-hidden-state get-first 'first)
(define-hidden-state get-second 'second)
(defrule (get-module-state) state)

;; Mutable data has to be allocated each time, and stay shared.
(begin-syntax
  (def seen (list 'start #f))
  (def names (list (list 'a "b" #\c 1.5 -7) (cons 'x 'y) (vector 'v 1) seen))
  (def (note! x) (set-cdr! seen [x (cdr seen) ...]))
  (defrule (quote-phase x) (quote x)))

(defsyntax (note stx)
  (syntax-case stx ()
    ((_ x)
     (begin
       (note! (stx-e #'x))
       (with-syntax ((count (length seen))
                     (same? (eq? seen (list-ref names 3)))
                     (word (quote-phase word)))
         #''(word count same?))))))

(module Inner
  (export #t)
  (defstruct point (x y))
  (defrule (origin) (make-point 0 0)))
(import Inner)
(export (import: Inner))

;; A call can change a global that the rest of the expression reads.
(module Settings
  (export #t)
  (def setting 'old)
  (def (change-setting!) (set! setting 'new) 'changed))
(import (for-syntax Settings))
(begin-syntax
  (def own-setting 'old)
  (def (change-own-setting!) (set! own-setting 'new))
  (def (collect . args) args)
  (def settings-in-body
    (let (x (collect 'x))
      (change-own-setting!)
      (collect (collect own-setting) x)))
  (def settings-after-binding
    (let (x (collect (change-setting!)))
      (collect (collect setting) x))))
(defsyntax (get-settings stx)
  (with-syntax ((settings [settings-in-body settings-after-binding]))
    #''settings))
