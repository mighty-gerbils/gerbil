;;; -*- Gerbil -*-
;;; two modules with one namespace, and hidden definitions of the same names
namespace: hidden-name-shared

(export get-b make-b b? define-method-b call-method-b)

(defrule (define-hidden getter value)
  (begin
    (def state value)
    (defrule (getter) state)))
(define-hidden get-b 'b)

(defsyntax (define-generated-types stx)
  (syntax-case stx ()
    ((_ make is? define-method call)
     (with-syntax* ((name (genident 'point))
                    (make-name (stx-identifier #'name "make-" #'name))
                    (name? (stx-identifier #'name #'name "?"))
                    (Interface (genident 'Interface)))
       #'(begin
           (defstruct name (value) final: #t)
           (def (make x) (make-name x))
           (defrule (is? x) (name? x))
           (interface Interface (method))
           (defrule (define-method class value)
             (defmethod {method class} (lambda (self) value) interface: Interface))
           (defrule (call x) (let (obj x : Interface) (obj.method))))))))
(define-generated-types make-b b? define-method-b call-method-b)
