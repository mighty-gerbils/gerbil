;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil.expander initialization
prelude: "../core"
package: gerbil/expander
namespace: #f

(export gerbil-load-expander!)

(import "../runtime" "ast" "core" "module" "top" "root" "bootstrap")

(current-expander-context (make-top-context))
(current-expander-module-import core-import-module)
(current-expander-module-eval   core-eval-module)
(current-expander-compile       bootstrap-compile)
(current-expander-eval          ##eval)
(core-bind-root-syntax! ':<root> (make-prelude-context #f) #t)

(def __load-expander-promise (delay-atomic (__load-gxi)))

(def (gerbil-load-expander!)
  (unless __runtime-initialized
    (error "runtime has not been initialized"))
  (force __load-expander-promise))

(def (__load-gxi)
  (def +readtable+ __*readtable*)
  ;; do this here so that import failures can report friendly error messages
  (let* ((core (import-module ':gerbil/core))
         (pre  (make-prelude-context core)))
    (current-expander-module-prelude pre)
    (core-bind-root-syntax! ':<core> pre #t)
    (eval-syntax '(import :gerbil/core)))
  ;; Both entry points compile expanded syntax through current-expander-compile.
  ;; Only eval re-enters the Gambit expansion hook with the generated source.
  (current-expander-eval (lambda (src) (##eval (cons __noexpand: src))))
  ;; hook the expander
  (##expand-source-set! __expand-source)
  (##macro-descr-set! __macro-descr)
  ;; hook the readtables
  (##main-readtable-set! __*readtable*)
  (for-each
    (lambda (port)
      (input-port-readtable-set! port +readtable+))
    (list ##stdin-port ##console-port))
  (for-each
    (lambda (port)
      (output-port-readtable-set! port
        (readtable-sharing-allowed?-set (output-port-readtable port) #t)))
    (list ##stdout-port ##console-port)))

(def (__expand-source src)
  (def (expand src)
    ((current-expander-compile) (core-expand (__source->syntax src))))

  (def (no-expand src)
    (cond
     ((__scheme-source)
      src)
     ((##source? src)
      (let (code (##source-code src))
        (and (pair? code)
             (eq? __noexpand: (car code))
             (cdr code))))
     (else #f)))

  (cond
   ((no-expand src))
   (else
    (expand src))))

;; hook to make gambit macro expansion work with a hooked expander
;; ##macro-descr recurses into the expander through ##eval-top,
;; which breaks begin-foreign
(def (__macro-descr src def-syntax?)
  (def (fail!)
    (##raise-expression-parsing-exception
     'ill-formed-macro-transformer
     src))

  (def (make-descr size)
    (let (expander
          (parameterize ((__scheme-source 'macro))
            (##eval-top src ##interaction-cte)))
      (if (procedure? expander)
        (##make-macro-descr def-syntax? size expander src)
        (fail!))))

  (if def-syntax?
    (make-descr -1)
    (let (code (##source-code src))
      (if (and (##pair? code)
               (##memq (##source-code (##sourcify (##car code) src))
                       '(##lambda lambda)))
        (begin
          (##shape src src -3)
          (make-descr (##form-size (##sourcify (##cadr code) src))))
        (fail!)))))

(def (__source->syntax src)
  (let recur ((e src))
    (cond
     ((##source? e)
      (make-AST (recur (##source-code e)) (##source-locat e)))
     ((pair? e)
      (cons (recur (car e))
            (recur (cdr e))))
     ((vector? e)
      (vector-map recur e))
     ((box? e)
      (box (recur (unbox e))))
     (else e))))

(def __modstate (make-hash-table-eq))
(def __modstate-mx (make-mutex 'import))
(def __modstate-cv (make-condition-variable 'import))

(def (__eval-import in)
  (def first-visit? (make-import-visitor))
  (def (import1 in phi)
    (cond
     ((module-import? in)
      (let (iphi (fx+ phi (module-import-phi in)))
        (when (fxzero? iphi)
          (eval1
           (module-export-context
            (module-import-source in))))))
     ((module-context? in)
      (when (fxzero? phi)
        (eval1 in)))
     ((import-set? in)
      (let (iphi (fx+ phi (import-set-phi in)))
        (cond
         ((fxzero? iphi)
          (eval1 (import-set-source in)))
         ((and (fxpositive? iphi) (first-visit? (import-set-source in) iphi))
          (for-each (lambda (in) (import1 in iphi))
                    (module-context-import (import-set-source in)))))))
     (else
      (error "Unexpected import" in))))

  (def (eval1 ctx)
    (mutex-lock! __modstate-mx)
    (cond
     ((hash-get __modstate ctx)
      => (lambda (state)
           (case (car state)
             ((forcing)
              (mutex-unlock! __modstate-mx __modstate-cv)
              (eval1 ctx))
             ((ready)
              (mutex-unlock! __modstate-mx)
              (cadr state))
             ((error)
              (mutex-unlock! __modstate-mx)
              (raise (cadr state)))
             (else
              (mutex-unlock! __modstate-mx)
              (error "internal error; unexpected module state" state)))))
     (else
      (hash-put! __modstate ctx '(forcing))
      (mutex-unlock! __modstate-mx)
      (with-catch
          (lambda (exn)
            (mutex-lock! __modstate-mx)
            (hash-put! __modstate ctx `(error ,exn))
            (condition-variable-broadcast! __modstate-cv)
            (mutex-unlock! __modstate-mx)
            (raise exn))
        (lambda ()
          (let (result (core-eval-module ctx))
            (mutex-lock! __modstate-mx)
            (hash-put! __modstate ctx `(ready, result))
            (condition-variable-broadcast! __modstate-cv)
            (mutex-unlock! __modstate-mx)
            result))))))

  ;; an empty (import) is a no-op, as in compiled modules
  (if (list? in)
    (for-each (lambda (in) (import1 in 0)) in)
    (import1 in 0)))
