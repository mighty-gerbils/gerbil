;;; -*- Gerbil -*-
;;; two modules with one namespace, and hidden definitions of the same names
namespace: hidden-name-shared

(export get-a make-a a? define-method-a call-method-a make-$%1)

(defrule (define-hidden getter value)
  (begin
    (def state value)
    (defrule (getter) state)))
(define-hidden get-a 'a)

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
(define-generated-types make-a a? define-method-a call-method-a)
;; This is the only type here with the name in the source
(defstruct $%1 (value) final: #t)
