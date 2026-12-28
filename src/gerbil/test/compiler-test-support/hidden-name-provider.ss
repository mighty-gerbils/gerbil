;;; -*- Gerbil -*-
;;; definitions that a macro hides from the rest of the module
(export get-first get-second get-state get-inner
        get-temporary get-generated get-derived call-generated
        make-box box-value box-of? box-area call-method
        hidden-instance hidden-value
        cost$%usd cost$%usd2 (struct-out price$%tag))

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

;; Names that have a number of the expander's counter
(defrule (define-temporary getter value)
  (with-id ((name 'state))
    (def name value)
    (defrule (getter) name)))
(define-temporary get-temporary 'temporary)

(defsyntax (define-generated stx)
  (syntax-case stx ()
    ((_ getter value)
     (with-syntax ((name (genident (genident 'state))))
       #'(begin
           (def name value)
           (defrule (getter) name))))))
(define-generated get-generated 'generated)

(defsyntax (define-derived stx)
  (syntax-case stx ()
    ((_ getter value)
     (with-syntax ((base (genident 'base)))
       #'(define-derived-from base getter value)))))
(defrule (define-derived-from base getter value)
  (with-id ((name base "derived-" base))
    (def name value)
    (defrule (getter) name)))
(define-derived get-derived 'derived)

(defsyntax (define-generated-function stx)
  (syntax-case stx ()
    ((_ call)
     (with-syntax ((name (genident 'function)))
       #'(begin
           (def (name x (y 2) z: (z 3)) (list x y z))
           (defrules call () ((_ . args) (name . args))))))))
(define-generated-function call-generated)

(defsyntax (define-generated-class stx)
  (syntax-case stx ()
    ((_ make get is? using)
     (with-syntax* ((name (genident 'box))
                    (make-name (stx-identifier #'name "make-" #'name))
                    (name? (stx-identifier #'name #'name "?"))
                    (name-value (stx-identifier #'name #'name "-value")))
       #'(begin
           (defstruct name (value) final: #t)
           (defrule (make x) (make-name x))
           (defrule (get x) (name-value x))
           (defrule (is? x) (name? x))
           (defrule (using x) (let (obj x :- name) (* obj.value obj.value))))))))
(define-generated-class make-box box-value box-of? box-area)

(defsyntax (define-generated-interface stx)
  (syntax-case stx ()
    ((_ call)
     (with-syntax* ((name (genident 'Interface))
                    (class (genident 'implementation))
                    (make-class (stx-identifier #'class "make-" #'class)))
       #'(begin
           (interface name (method x))
           (defclass class ())
           (defmethod {method class} (lambda (self x) [x 'method]) interface: name)
           (defrule (call x) (let (obj (make-class) : name) (obj.method x))))))))
(define-generated-interface call-method)

;; The module itself makes an instance of a hidden class
(defrule (define-hidden-class make value)
  (begin
    (defclass hidden (slot) final: #t)
    (def (make x) (make-hidden slot: x))
    (defrule (value obj) (hidden-slot obj))))
(define-hidden-class hidden-instance hidden-value)

;; These only look like generated names, and keep the names that they have here
(def cost$%usd 42)
(def cost$%usd2 43)
(defstruct price$%tag (value) final: #t)
