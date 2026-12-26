;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; what the grammar of C is written with
(import (for-syntax :gerbil/expander)
        :std/text/parsec
        ./ast
        ./lexical)
(export #t)

;;; 6.4.1, 6.7.9: “T * a;” and “(T) + a” depend on whether T is a typedef. So the parser has to know
;;; the names that are, and this is the state of the user, which goes back together with the input.
;;;
;;; `globals` is a table of the typedefs outside of functions. It's mutated, as headers have thousands, and as a
;;; declaration there is never parsed twice. `locals` is a list of (name . typedef?), or #f outside of functions.
(defstruct Scope (globals locals) final: #t)

(def (new-scope (typedefs []))
  => Scope
  (make-Scope (list->hash-table-eq (map (cut cons <> #t) ['__builtin_va_list typedefs ...])) #f))

(def (typedef-name? name (scope : Scope))
  => :boolean
  (cond
   ((assq name (or scope.locals [])) => (lambda (local) (and (cdr local) #t)))
   (else (hash-key? scope.globals name))))

(def-parsec (declare-name name typedef?)
  scope <- (.user)
  (using (scope :- Scope)
    (cond
     ((and (not typedef?) (or (not name) (not (typedef-name? name scope))))
      (.return #f))
     ((not scope.locals)
      (when typedef? (hash-put! scope.globals name #t))
      (.return #f))
     (else
      (.user-set! (make-Scope scope.globals (cons (cons name typedef?) scope.locals)))))))

;; `p`, where names that it declares are gone after it
(def-parsec (in-scope p)
  scope <- (.user)
  (using (scope :- Scope)
    (.user-set! (make-Scope scope.globals (or scope.locals []))))
  x <- p
  (.user-set! scope)
  (.return x))

;;; terminals

;; (at? token "if" ...): is this token one of these?
(defsyntax (at? stx)
  (syntax-case stx ()
    ((_ tok str ...)
     (with-syntax (((sym ...) (stx-map (lambda (s) (string->symbol (stx-e s))) #'(str ...))))
       #'(and (memq (Token-value tok) '(sym ...)) #t)))))

;; ($ "if"): the parser of this token
(defsyntax ($ stx)
  (syntax-case stx ()
    ((_ str)
     (let (s (stx-e #'str))
       (with-syntax ((sym (string->symbol s))
                     (what (string-append "`" s "`")))
         #'(terminal 'sym 'what))))))

(def (terminal (sym : :symbol) (what : :string))
  (do-parsec
    (.label (.satisfy (lambda (tok) (eq? (Token-value tok) sym))) what)))

(def (expected (what : :string))
  (do-parsec
    (.label (.zero) what)))

(def-parsec <second-token>
  (.look-ahead (.>> (.any-token) (.peek-token))))

(def-parsec (parens p)
  ($ "(")
  x <- p
  ($ ")")
  (.return x))

;;; nodes

(def-parsec <here>
  tok <- (.peek-token)
  (.return (Token-start tok)))

;; (node start Struct arg ...): a Struct from `start` to the end of the last token
(defrule (node start make arg ...)
  (finish-node (lambda (end) (make start end arg ...))))

(def-parsec (finish-node make)
  tok <- (.peek-token)
  (.return (make (Token-previous-end tok))))

;; a node that is this one token
(defrule (token-node tok make arg ...)
  (make (Token-start tok) (Token-end tok) arg ...))
