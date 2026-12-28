;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; what is in a header, but not in the module made from it: an error that says why, where the name is used
(import (for-syntax :gerbil/expander))
(export C-unbound (phi: +1 raise-unbound))

(begin-syntax
  (def (raise-unbound stx name reason)
    (raise-syntax-error #f (string-append "C: " (symbol->string name) " can't be used: " reason) stx)))

(defrules C-unbound ()
  ((_ (name reason) ...)
   (begin
     (defsyntax name
       (lambda (stx) (raise-unbound stx 'name reason)))
     ...)))
