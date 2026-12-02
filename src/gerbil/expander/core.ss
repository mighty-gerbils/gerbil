;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil/expander driver
prelude: "../core"
package: gerbil/expander
namespace: gx

(export #t)
(import "common" "stx" (only-in "../runtime/util" __atomic-fence-release!))
(extern namespace: #f __compile-top __compile-top-source __eval-import)
(declare (not safe))

;;; expander environment
(def current-expander-context
  (make-parameter #f))
(def current-expander-marks
  (make-parameter []))
(def current-expander-phi
  (make-parameter 0))
(def current-expander-path
  (make-parameter []))
(def current-expander-included-files
  (make-parameter #f))

(def current-expander-eval
  (make-parameter #f))
(def current-expander-compile
  (make-parameter #f))

(def current-expander-module-eval
  (make-parameter #f))
(def current-expander-module-import
  (make-parameter #f))
(def current-expander-module-prelude
  (make-parameter #f))

(def current-expander-allow-rebind?
  (make-parameter #f))

(def current-expander-compiling?
  (make-parameter #f))

(def current-compilation-target
  (make-parameter #f))

;; expander context
(defstruct expander-context (id table)
  constructor: :init!
  print: (id))

(defstruct (root-context expander-context) ())
(defstruct (phi-context  expander-context) (super up down)
  print: ())
(defstruct (top-context phi-context) ())
(defstruct (module-context top-context) (ns path import export e code)
  print: ())
(defstruct (prelude-context top-context) (path import e)
  print: ())
(defstruct (local-context phi-context) ())

(defmethod {:init! phi-context}
  (lambda (self id (super (current-expander-context)))
    (struct-instance-init! self id (make-hash-table-eq) super)))

(defmethod {:init! local-context}
  (lambda (self (super (current-expander-context)))
    (struct-instance-init! self (gensym 'L) (make-hash-table-eq size: 4) super)))

;; bindings
(defstruct binding (id key phi properties)
  print: (id)
  constructor: :init!)

(defmethod {:init! binding}
  (lambda (self id key phi)
    (set! self.id id)
    (set! self.key key)
    (set! self.phi phi)))

;; runtime bindings
(defstruct (runtime-binding binding) (type macro)
  print: ())
(defstruct (local-binding runtime-binding) ())
(defstruct (top-binding runtime-binding) ())
(defstruct (module-binding top-binding) (context)
  print: ())
(defstruct (extern-binding top-binding) ())

(defmethod {:init! runtime-binding}
  binding:::init!)
(defmethod {:init! local-binding}
  binding:::init!)
(defmethod {:init! top-binding}
  binding:::init!)
(defmethod {:init! module-binding}
  (lambda (self id key phi ctx)
    (binding:::init! self id key phi)
    (set! self.context ctx)))
(defmethod {:init! extern-binding}
  binding:::init!)

;; compile time bindings
(defstruct (syntax-binding binding) (e)
  final: #t print: ())
(defstruct (import-binding binding) (e context weak?)
  final: #t print: ())
(defstruct (alias-binding binding) (e)
  final: #t print: (e))

(defmethod {:init! syntax-binding}
  (lambda (self id key phi e)
    (binding:::init! self id key phi)
    (set! self.e e)))
(defmethod {:init! import-binding}
  (lambda (self id key phi e ctx weak?)
    (binding:::init! self id key phi)
    (set! self.e e)
    (set! self.context ctx)
    (set! self.weak? weak?)))
(defmethod {:init! alias-binding}
  (lambda (self id key phi e)
    (binding:::init! self id key phi)
    (set! self.e e)))

;; expanders [syntax-binding-e]
(defstruct expander (e)
  print: ())

;; core syntax
(defstruct (core-expander expander) (id compile-top)
  print: (id))
;; expressions
(defstruct (expression-form core-expander) ())
;; special forms
(defstruct (special-form core-expander) ())
(defstruct (definition-form special-form) ())
(defstruct (top-special-form special-form) ())
(defstruct (module-special-form top-special-form) ())

;; cond-expand features
(defstruct (feature-expander expander) ())
(defstruct (private-feature-expander feature-expander) ())
;; sugar-reserved
(defstruct (reserved-expander expander) ())

;; raw macros
(defstruct (macro-expander expander) ())
(defstruct (rename-macro-expander macro-expander) ())

;; user macros  -- [phi displaced] mark algebra
(defstruct (user-expander macro-expander) (context phi)
  print: ())
(defstruct expander-mark (subst context phi trace)
  print: ())

;; syntax errors
(extern namespace: #f make-syntax-error)
(def (raise-syntax-error ctx message stx . details)
  (let (ctx (cond
             (ctx)
             ((core-context-top)
              => (lambda (ctx)
                   `(expand ,(expander-context-id ctx))))
             (else #f)))
    (raise
     (make-syntax-error message (cons stx details) ctx
                        (current-expander-context)
                        (current-expander-marks)
                        (current-expander-phi)))))

;;; expander driver
(def (eval-syntax stx (expression? #f))
  (eval-syntax* (core-expand stx expression?)))

(def (eval-syntax+1 stx (expression? #f))
  (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
    (eval-syntax stx expression?)))

(def (eval-expression+1 stx)
  (eval-syntax+1 stx #t))

(def (core-fast-eval-ignored? hd)
  (and (memq hd '(%#begin-syntax %#module %#export %#provide %#define-syntax
                  %#define-alias %#define-runtime %#extern %#declare))
       #t))

(def (core-fast-eval-ref-symbol id)
  (and (identifier? id)
       (let (sym (cond
                  ((resolve-identifier id) => &binding-id)
                  (else (stx-e id))))
         (and (symbol? sym) sym))))

;; Pure zero-side-effect pre-check: verify an expanded core expression can be
;; evaluated directly without Gambit's ##eval compiler (every %#ref is bound
;; and every %#call head resolves to a bound procedure). Rejecting up front
;; guarantees fallback to ##eval never double-executes argument side effects.
(def (core-fast-eval-expr-ready? stx)
  (and (stx-pair? stx)
       (let ((hd (stx-e (stx-car stx)))
             (rest (stx-cdr stx)))
         (cond
          ((eq? hd '%#begin-annotation)
           (and (stx-pair? rest)
                (let (r2 (stx-cdr rest))
                  (and (stx-pair? r2)
                       (stx-null? (stx-cdr r2))
                       (core-fast-eval-expr-ready? (stx-car r2))))))
          ((or (eq? hd '%#quote) (eq? hd '%#quote-syntax))
           (and (stx-pair? rest)
                (stx-null? (stx-cdr rest))))
          ((eq? hd '%#ref)
           (and (stx-pair? rest)
                (stx-null? (stx-cdr rest))
                (let (sym (core-fast-eval-ref-symbol (stx-car rest)))
                  (and sym
                       (not (##unbound? (##global-var-ref (##make-global-var sym))))))))
          ((eq? hd '%#call)
           (and (stx-pair? rest)
                (let ((rator (stx-car rest))
                      (args (stx-cdr rest)))
                  (and (stx-pair? rator)
                       (eq? (stx-e (stx-car rator)) '%#ref)
                       (let (r1 (stx-cdr rator))
                         (and (stx-pair? r1)
                              (stx-null? (stx-cdr r1))
                              (let (sym (core-fast-eval-ref-symbol (stx-car r1)))
                                (and sym
                                     (let (fn (##global-var-ref (##make-global-var sym)))
                                       (and (not (##unbound? fn))
                                            (procedure? fn)))))))
                       (let lp ((r args))
                         (cond
                          ((stx-null? r) #t)
                          ((stx-pair? r)
                           (and (core-fast-eval-expr-ready? (stx-car r))
                                (lp (stx-cdr r))))
                          (else #f)))))))
          (else #f)))))

(def (core-fast-eval-expr! stx)
  (let ((hd (stx-e (stx-car stx)))
        (rest (stx-cdr stx)))
    (cond
     ((eq? hd '%#begin-annotation)
      (core-fast-eval-expr! (stx-car (stx-cdr rest))))
     ((eq? hd '%#quote)
      (syntax->datum (stx-car rest)))
     ((eq? hd '%#quote-syntax)
      (core-quote-syntax (stx-car rest)))
     ((eq? hd '%#ref)
      (##global-var-ref (##make-global-var (core-fast-eval-ref-symbol (stx-car rest)))))
     ((eq? hd '%#call)
      (let* ((rator (stx-car rest))
             (fn (##global-var-ref
                  (##make-global-var (core-fast-eval-ref-symbol (stx-car (stx-cdr rator))))))
             (args (let lp ((r (stx-cdr rest)) (acc []))
                     (if (stx-null? r)
                       (reverse acc)
                       (lp (stx-cdr r) (cons (core-fast-eval-expr! (stx-car r)) acc))))))
        (apply fn args))))))

;; Evaluate top-level forms sequentially so %#begin subforms (e.g. load-module
;; or define-values) make new global bindings visible to subsequent subforms.
(def (core-fast-eval-top stx compile)
  (if (stx-pair? stx)
    (let ((hd (stx-e (stx-car stx)))
          (rest (stx-cdr stx)))
      (cond
       ((core-fast-eval-ignored? hd) #!void)
       ((and (eq? hd '%#import) (list? (stx-e rest)))
        (__eval-import (stx-e rest)))
       ((and (eq? hd '%#begin) (stx-list? rest))
        (if (stx-null? rest)
          #!void
          (let lp ((body rest))
            (let ((form (stx-car body))
                  (tail (stx-cdr body)))
              (if (stx-null? tail)
                (core-fast-eval-top form compile)
                (begin
                  (core-fast-eval-top form compile)
                  (lp tail)))))))
       ((core-fast-eval-expr-ready? stx)
        (core-fast-eval-expr! stx))
       (else
        (##eval (compile stx)))))
    (##eval (compile stx))))

(def (eval-syntax* stx)
  (let (compile (current-expander-compile))
    (if (and (eq? (current-expander-eval) ##eval)
             (or (eq? compile __compile-top)
                 (eq? compile __compile-top-source)))
      (core-fast-eval-top stx compile)
      ((current-expander-eval)
       (compile stx)))))

(def (core-expand stx (expression? #f))
  (if expression?
    (core-expand-expression stx)
    (core-expand-top stx)))

(def (core-expand-top stx)
  (let (stx (core-expand* stx))
    (core-syntax-case stx ()
      ((form . _)
       (core-bound-identifier? form)
       stx)
      (else
       (core-expand-expression stx)))))

(def (core-expand-expression stx)
  (def (sealed-expression? hd)
    (and (sealed-syntax? hd)
         (core-syntax-case hd ()
           ((form . _)
            (core-bound-identifier? form expression-form-binding?))
           (else #f))))

  (def (illegal-expression hd . _)
    (raise-syntax-error #f "Bad syntax; illegal expression" stx hd))

  (def (expand-e form hd)
    (let (bind (if (binding? form) form (resolve-identifier form)))
      (cond
       ((core-expander-binding? bind)
        (core-apply-expander (&syntax-binding-e bind)
          (stx-wrap-source hd (stx-source stx))))
       ((syntax-binding? bind)
        (core-expand-expression
         (core-apply-expander (&syntax-binding-e bind)
           (stx-wrap-source hd (stx-source stx)))))
       (else
        (raise-syntax-error #f "Bad syntax; missing expander" stx form)))))

  (let (hd (core-expand-head stx))
    (cond
     ((sealed-expression? hd) hd)
     ((stx-pair? hd)
      (let* ((form (stx-car hd))
             (bind (and (identifier? form) (resolve-identifier form))))
        (cond
         ((or (not bind)
              (not (core-expander-binding? bind)))
          (expand-e '%%app ['%%app . hd]))
         ((eq? (&binding-id bind) '%#begin)
          (core-expand-block* hd illegal-expression))
         ((expression-form-binding? bind)
          (expand-e bind hd))
         ((direct-special-form-binding? bind)
          (core-expand-expression
           (expand-e bind hd)))
         (else
          (illegal-expression hd)))))
     ((core-bound-identifier? hd)
      (illegal-expression hd))
     ((identifier? hd)
      (expand-e '%%ref ['%%ref hd]))
     ((stx-datum? hd)
      (expand-e '%#quote ['%#quote hd]))
     (else
      (illegal-expression hd)))))

(def (core-expand-expression+1 stx)
  (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
    (let (stx (core-expand-expression stx))
      (values stx (eval-syntax* stx)))))

(def (core-expand* stx (stop? false))
  (let lp ((stx stx))
    (if (stop? stx) stx
        (let (rstx (core-expand1 stx))
          (if (eq? stx rstx) stx
              (lp rstx))))))

(def (core-expand1 stx)
  (def (step hd)
    (let (bind (resolve-identifier hd))
      (cond
       ((runtime-binding? bind) stx)
       ((syntax-binding? bind)
        (core-apply-expander (&syntax-binding-e bind) stx))
       ((not bind) stx)
       (else
        (raise-syntax-error #f "Bad syntax; no binding for head" stx)))))

  (core-syntax-case stx ()
    ((hd . _)
     (identifier? hd)
     (step hd))
    (hd
     (identifier? hd)
     (step hd))
    (else stx)))

(def (core-expand-head stx)
  (def (stop? stx)
    (core-syntax-case stx ()
      ((hd . _)
       (core-bound-identifier? hd))
      (else #f)))
  (core-expand* stx stop?))

;; block loop driver
;;  expand-special:  lambda (stx K rest rbody) =>> K
;;  expand-e:        lambda (stx) => stx ; expression expansion step
;;  begin-form: symbol?/#f
;;   if symbol?
;;      => syntax-quote; wrap begin-form
;;      => left-folded expanded body
(def (core-expand-block stx expand-special
                        (begin-form '%#begin)
                        (expand-e core-expand-expression))
  (def (expand-splice hd body rest r)
    (if (stx-list? body)
      (K (stx-foldr cons rest body) r)
      (raise-syntax-error #f "Bad syntax; splice body isn't a list" stx hd)))

  (def (expand-cond-expand hd rest r)
    (K (cons (core-expand-cond-expand% hd) rest) r))

  (def (expand-include hd rest r)
    (core-syntax-case hd ()
      ((_ path)
       (stx-string? path)
       (let* ((rpath
               (core-resolve-path path (stx-source hd)))
              (block
               (core-expand-include% hd rpath))
              (rbody
               (parameterize ((current-expander-path
                               (cons rpath (current-expander-path))))
                 (core-expand-block block expand-special #f expand-e))))
         (K rest (append rbody r))))))

  (def (expand-expression hd rest r)
    (K rest (cons (expand-e hd) r)))

  (def (K rest r)
    (core-syntax-case rest ()
      ((hd . rest)
       (let (hd (core-expand-head hd))
         (core-syntax-case hd ()
           ((form . body)
            (let (bind (and (identifier? form) (resolve-identifier form)))
              (if (special-form-binding? bind)
                (case (&binding-id bind)
                  ((%#begin)
                   (expand-splice hd body rest r))
                  ((%#cond-expand)
                   (expand-cond-expand hd rest r))
                  ((%#include)
                   (expand-include hd rest r))
                  (else
                   (expand-special hd K rest r)))
                (expand-expression hd rest r))))
           (else
            (expand-expression hd rest r)))))
      (else
       (if begin-form
         (core-quote-syntax
          (core-cons begin-form
            (reverse r))
          (stx-source stx))
         r))))

  (core-syntax-case stx ()
    ((_ . body)
     (stx-list? body)
     (K body []))))

(def (core-expand-block* stx expand-special)
  (match (core-expand-block stx expand-special #f)
    ([] (raise-syntax-error #f "Bad syntax; empty block" stx))
    ([expr] expr)
    (body
     (core-quote-syntax
      (core-cons '%#begin
        (reverse body))
      (stx-source stx)))))

;; block [transient] special forms:
;;  (%#cond-expand ...)
;;  (%#include ...)

;; (%#cond-expand (<condition> form ...) ...)
(def (core-expand-cond-expand% stx)
  (def (satisfied? condition)
    (core-syntax-case condition (unquote)
      (id
       (identifier? id)
       (core-bound-identifier? id feature-binding?))
      ((unquote expr)
       (eval-syntax+1 expr))
      ((combinator . body)
       (stx-list? body)
       (case (stx-e combinator)
         ((not)     (not (stx-ormap satisfied? body)))
         ((and)     (stx-andmap satisfied? body))
         ((or)      (stx-ormap satisfied? body))
         ((defined) (stx-andmap core-resolve-identifier body))
         (else
          (raise-syntax-error #f "Bad syntax; bad cond-expannd combinator" stx combinator))))))

  (def (loop rest)
    (core-syntax-case rest ()
      ((hd . rest)
       (core-syntax-case hd ()
         ((condition . body)
          (cond
           ((stx-eq? condition 'else)
            (if (stx-null? rest) body
                (raise-syntax-error #f "Bad syntax; clauses after else" stx hd)))
           ((satisfied? condition)
            body)
           (else
            (loop rest))))))
      (() [])))

  (core-syntax-case stx ()
    ((_ . clauses)
     (stx-list? clauses)
      (core-cons 'begin
        (loop clauses)))))

;; (%#include path)
(def (core-expand-include% stx (rpath #f))
  (core-syntax-case stx ()
    ((_ path)
     (stx-string? path)
     (let (rpath
           (or rpath
               (core-resolve-path path (stx-source stx))))
       (if (member rpath (current-expander-path))
         (raise-syntax-error #f "Bad syntax; cyclic expansion" stx
                             (append (member rpath (reverse (current-expander-path))) [rpath]))
         (begin
           (alet (inc-box (current-expander-included-files))
             (set-box! inc-box (cons rpath (unbox inc-box))))
           (syntax-local-rewrap
            (stx-wrap-source
             (core-cons 'begin
               (read-syntax-from-file rpath))
             (stx-source stx)))))))))


;;; expander application
(def (core-apply-expander K stx (method 'apply-macro-expander))
  (cond
   ((procedure? K)
    (cond
     ((stx-source stx) => (cut stx-wrap-source (K stx) <>))
     (else (K stx))))
   ((bound-method-ref K method) => (cut core-apply-expander <> stx method))
   (else
    (raise-syntax-error #f "Bad syntax; no expander method" stx method))))

(defmethod {apply-macro-expander expander}
  (lambda (self stx)
    (raise-syntax-error #f "Bad syntax; no applicable expander" stx)))

(defmethod {apply-macro-expander macro-expander}
  (lambda (self stx)
    (with ((macro-expander K) self)
      (core-apply-expander K stx))))

(defmethod {apply-macro-expander core-expander}
  (lambda (self stx)
    (if (sealed-syntax? stx) stx
        (with ((core-expander K) self)
          (core-apply-expander K stx)))))

(defmethod {apply-macro-expander top-special-form}
  (lambda (self stx (top? top-context?))
    (when (and __DEBUG-EXPANDER __DEBUG-VERBOSE)
      (displayln "@expand " (syntax->datum stx))
      (force-output))

    (if (top? (current-expander-context))
      (core-expander::apply-macro-expander self stx)
      (raise-syntax-error #f "Bad syntax; illegal context" stx))))

(defmethod {apply-macro-expander module-special-form}
  (lambda (self stx)
    (top-special-form::apply-macro-expander self stx module-context?)))

(defmethod {apply-macro-expander rename-macro-expander}
  (lambda (self stx)
    (with ((rename-macro-expander id) self)
      (core-syntax-case stx ()
        ((_ . body)
         (core-cons id body))))))

(def (core-apply-user-expander self stx (method 'apply-macro-expander))
  (when __DEBUG-EXPANDER
    (displayln "@expand " (syntax->datum stx))
    (force-output))

  (with ((user-expander K ctx phi) self)
    (core-apply-user-macro K stx ctx phi method)))

(def (core-apply-user-macro K stx ctx phi method)
  (let (mark (make-expander-mark #f ctx phi stx))
    (parameterize ((current-expander-marks
                    (cons mark (current-expander-marks))))
      (stx-apply-mark
       (core-apply-expander K (stx-apply-mark stx mark) method)
       mark))))

(defmethod {apply-macro-expander user-expander}
  core-apply-user-expander)

;;; identifier bindings
(def (resolve-identifier stx
                         (phi (current-expander-phi))
                         (ctx (current-expander-context)))
  (let lp ((bind (core-resolve-identifier stx phi ctx)))
    (cond
     ((import-binding? bind)
      (lp (&import-binding-e bind)))
     ((alias-binding? bind)
      (lp (core-resolve-identifier (&alias-binding-e bind) phi ctx)))
     (else bind))))

(def (bind-identifier! stx val
                       (rebind? #f)
                       (phi (current-expander-phi))
                       (ctx (current-expander-context)))
  (let (rebind?
        (cond
         ((not rebind?) core-context-rebind?)
         ((procedure? rebind?) rebind?)
         (else true)))
    (core-bind! (core-identifier-key stx) val rebind? phi ctx)))

(def (core-resolve-identifier stx
                              (phi (current-expander-phi))
                              (ctx (current-expander-context)))
  (let lp ((e stx) (marks (current-expander-marks)))
    (cond
     ((symbol? e)
      (core-resolve-binding
       e phi phi ctx
       (if (or (null? marks) (null? (cdr marks))) marks (reverse marks))))
     ((##structure? e)
      (case (##type-id (##structure-type e))
        ((gx#syntax-quote::t)
         (let (sym (&AST-e e))
           (if (symbol? sym)
             (core-resolve-binding sym phi 0
                                   (&syntax-quote-context e)
                                   (&syntax-quote-marks e))
             (raise-syntax-error #f "Bad identifier" stx))))
        ((gx#identifier-wrap::t)
         (core-resolve-binding (&AST-e e) phi phi ctx
                               (if (null? marks)
                                 (&identifier-wrap-marks e)
                                 (foldl apply-mark (&identifier-wrap-marks e) marks))))
        ((gx#syntax-wrap::t)
         (lp (&AST-e e) (apply-mark (&syntax-wrap-mark e) marks)))
        ((gerbil#AST::t)
         (lp (&AST-e e) marks))
        (else
         (if (AST? e)
           (lp (&AST-e e) marks)
           (raise-syntax-error #f "Bad identifier" stx)))))
     (else
      (raise-syntax-error #f "Bad identifier" stx)))))

(def (core-resolve-binding-in ctx phi src-phi key)
  (let lp ((ctx (core-context-shift ctx phi)) (dphi (fx- phi src-phi)))
    (cond
     ((core-context-resolve ctx key))
     ((fxzero? dphi) #f)
     ;; phi-displaced macro
     ((fxpositive? dphi)
      (lp (core-context-shift ctx -1) (fx1- dphi)))
     (else
      (lp (core-context-shift ctx +1) (fx1+ dphi))))))

;; identifier key:
;;  original source: id
;;  macro introduced: [id . top-mark] => subst => eid
(def (core-resolve-binding id phi src-phi ctx marks)
  (let lp ((ctx ctx) (src-phi src-phi) (rest marks))
    (if (pair? rest)
      (let* ((hd (car rest))
             (subst (&expander-mark-subst hd)))
        (or (let (key (and subst (hash-get subst id)))
              (and key (core-resolve-binding-in ctx phi src-phi key)))
            (lp (&expander-mark-context hd)
                (&expander-mark-phi hd)
                (cdr rest))))
      (core-resolve-binding-in ctx phi src-phi id))))

(def (core-bind! key val
                 (rebind? false)
                 (phi (current-expander-phi))
                 (ctx (current-expander-context)))
  (def (update-binding xval)
    (cond
     ((or (rebind? ctx xval val)
          (and (import-binding? xval)
               (or (&import-binding-weak? xval)
                   (and (binding? val)
                        (not (import-binding? val)))))
          (and (extern-binding? xval)
               (runtime-binding? val)
               (eq? (&binding-id val) (&binding-id xval))))
      val)
     ((and (import-binding? val)
           (or (&import-binding-weak? val)
               (and (binding? xval)
                    (eq? (&binding-id val) (&binding-id xval)))))
      xval)
     ((and (import-binding? val)
           (binding? xval))
      ;; common case: be somewhat more friendly to the user at fault
      (raise-syntax-error #f "Bad binding; import conflict" key
                          [(&binding-id val) (expander-context-id (&import-binding-context val))]
                          [(&binding-id xval)
                           (if (import-binding? xval)
                             (expander-context-id (&import-binding-context xval))
                             xval)]))
     (else
      (raise-syntax-error #f "Bad binding; rebind conflict" key val xval))))

  (def (gensubst subst id)
    (let (eid (core-module-gensym (if (uninterned-symbol? id) '% id)))
      (hash-put! subst id eid)
      eid))

  (def (subst! key)
    (match key
      ([id . mark]
       (with ((expander-mark subst) mark)
         (cond
          ((not subst)
           (let (subst (make-hash-table-eq size: 4))
             (set! (&expander-mark-subst mark) subst)
             (gensubst subst id)))
          ((hash-get subst id))
          (else
           (gensubst subst id)))))
      (else key)))

  (when (and __DEBUG-EXPANDER __DEBUG-VERBOSE)
    (displayln "@bind " key)
    (force-output))

  (core-context-bind! (core-context-shift ctx phi)
                      (subst! key) val
                      update-binding))

(def (core-identifier-key stx)
  (cond
   ((symbol? stx)
    (match (current-expander-marks)
      ([hd . _] (cons stx hd))
      (else stx)))
   ((identifier? stx)
    (let* ((id (syntax-local-unwrap stx))
           (eid (stx-e id))
           (marks (stx-identifier-marks* id)))
      (match marks
        ([hd . _]
         (cons eid hd))
        (else eid))))
   (else
    (raise-syntax-error #f "Bad identifier" stx))))

;;; context ops
(cond-expand
  (gerbil-core
   (defrules &phi-context? ()
     ((_ ctx)
      (fx> (##structure-length ctx) 3))))
  (else
   (def &phi-context? phi-context?)))

(def __phi-shift-mutex (make-mutex 'expander/phi-shift))

(def (core-context-shift-up ctx super)
  (or (&phi-context-up ctx)
      (let (ctx+1 (make-phi-context (gensym 'phi) super))
        (set! (&phi-context-down ctx+1) ctx)
        ;; Native C23 release fence before publishing ctx+1 so lock-free readers on
        ;; weak-memory SMP cores never observe a partially initialized phi-context.
        (__atomic-fence-release!)
        (set! (&phi-context-up ctx) ctx+1)
        ctx+1)))

(def (core-context-shift-down ctx super)
  (or (&phi-context-down ctx)
      (let (ctx-1 (make-phi-context (gensym 'phi) super))
        (set! (&phi-context-up ctx-1) ctx)
        (__atomic-fence-release!)
        (set! (&phi-context-down ctx) ctx-1)
        ctx-1)))

(def (core-context-shift-alloc ctx delta make-delta-context phi)
  (let (super (&phi-context-super ctx))
    (if super
      ;; Shift super outside __phi-shift-mutex to avoid recursive self-deadlock.
      (let* ((super (core-context-shift super delta))
             (ctx+d (with-lock __phi-shift-mutex
                      (lambda ()
                        (make-delta-context ctx super)))))
        (core-context-shift ctx+d (fx- phi delta)))
      (error "Bad context" ctx))))

(def (core-context-shift ctx phi)
  (let K ((ctx ctx) (phi phi))
    (cond
     ((fxzero? phi) ctx)
     ((&phi-context? ctx)
      (if (fxpositive? phi)
        (let (up (&phi-context-up ctx))
          (if up
            (K up (fx1- phi))
            (core-context-shift-alloc ctx +1 core-context-shift-up phi)))
        (let (down (&phi-context-down ctx))
          (if down
            (K down (fx1+ phi))
            (core-context-shift-alloc ctx -1 core-context-shift-down phi)))))
     (else ctx))))

(def (core-context-get ctx key)
  (hash-get (&expander-context-table ctx) key))

(def (core-context-put! ctx key val)
  ;;(displayln `(core-context-put! ,(expander-context-id ctx) ,key ,val))
  (hash-put! (&expander-context-table ctx) key val)
  val)

(def (core-context-resolve ctx key)
  (let lp ((ctx ctx))
    (cond
     ((core-context-get ctx key))
     ((and (&phi-context? ctx) (&phi-context-super ctx)) => lp)
     (else #f))))

(def (core-context-bind! ctx key val rebind)
  (cond
   ((core-context-get ctx key)
    => (lambda (xval) (core-context-put! ctx key (rebind xval))))
   (else
    (core-context-put! ctx key val))))

(def (core-context-top (ctx (current-expander-context))
                       (stop? top-context?))
  (let lp ((ctx ctx))
    (cond
     ((stop? ctx) ctx)
     ((phi-context? ctx)
      (lp (&phi-context-super ctx)))
     (else #f))))

(def (core-context-root (ctx (current-expander-context)))
  (let lp ((ctx ctx))
    (if (phi-context? ctx)
      (lp (&phi-context-super ctx))
      ctx)))

(def (core-context-rebind? (ctx (current-expander-context)) . ignore)
  (or (current-expander-allow-rebind?)
      (and (top-context? ctx)
           (not (module-context? ctx))
           (not (prelude-context? ctx)))))

(def (core-context-namespace (ctx (current-expander-context)))
  (cond
   ((core-context-top ctx)
    => (lambda (ctx)
         (and (module-context? ctx)
              (&module-context-ns ctx))))
   (else #f)))

;;; etc
(def (expander-binding? bind (is? expander?))
  (and (syntax-binding? bind)
       (is? (&syntax-binding-e bind))))

(def (core-expander-binding? bind)
  (expander-binding? bind core-expander?))
(def (expression-form-binding? bind)
  (expander-binding? bind expression-form?))
(def (direct-special-form-binding? bind)
  (def (direct-special-form? obj)
    (direct-instance? special-form::t obj))
  (expander-binding? bind direct-special-form?))

(def (special-form-binding? bind)
  (expander-binding? bind special-form?))


(def (feature-binding? bind)
  (def (feature? e)
    (or (feature-expander? e)
        (module-context? e)))
  (expander-binding? bind feature?))

(def (private-feature-binding? bind)
  (expander-binding? bind private-feature-expander?))

(def (core-bound-identifier? id (bound? core-expander-binding?))
  (and (identifier? id)
       (bound? (resolve-identifier id))))

(def (core-identifier=? x y)
  (def (y=? xid)
    ((if (list? y) memq eq?) xid y))

  (let (bind (resolve-identifier x))
    (if (binding? bind)
      (y=? (&binding-id bind))
      (y=? (stx-e x)))))

(def (core-extern-symbol? e)
  (and (interned-symbol? e)
       (string-index (symbol->string e) #\#)))

(def (core-quote-syntax stx
                        (src #f)
                        (ctx (current-expander-context))
                        (marks (current-expander-marks)))
  (if (##structure? stx)
    (cond
     ((sealed-syntax-unwrap stx))
     ((identifier? stx)
      (let (id (stx-unwrap stx marks))
        (make-syntax-quote (&AST-e id) (or (&AST-source id) src)
                           ctx (&identifier-wrap-marks id))))
     (else
      (make-syntax-quote (stx-e stx) (or (stx-source stx) src)
                         ctx (reverse marks))))
    (make-syntax-quote stx src ctx (reverse marks))))

(def (core-cons hd tl)
  (cons (core-quote-syntax hd) tl))

(def (core-list hd . rest)
  (cons (core-quote-syntax hd) rest))

(def (core-cons* hd . rest)
  (apply cons* (core-quote-syntax hd) rest))

(def (core-resolve-path stx-path (rel #f))
  (let ((path (stx-e stx-path))
        (reldir
         (let lp ((relsrc (or (stx-source stx-path) rel)))
            (cond
             ((AST? relsrc)
              (lp (or (stx-source relsrc)
                      (stx-e relsrc))))
             ((source-location-path? relsrc)
              (path-directory (source-location-path relsrc)))
             ((string? relsrc)
              (path-directory relsrc))
             ((not (null? (current-expander-path)))
              (path-directory (car (current-expander-path))))
             (else
              (current-directory))))))
    (path-expand path (path-normalize reldir))))

(def (core-deserialize-mark repr (ctx (current-expander-context)))
  (match repr
    ([phi . subs]
     (let (subst (and (not (null? subs)) (list->hash-table-eq subs)))
       (make-expander-mark subst ctx phi #f)))))

(def (syntax-local-rewrap stx)
  (stx-rewrap stx (current-expander-marks)))
(def (syntax-local-unwrap stx)
  (stx-unwrap stx (current-expander-marks)))
(def (syntax-local-introduce stx)
  (match (current-expander-marks)
    ([hd . _]
     (stx-apply-mark stx hd))
    (else stx)))
(def (syntax-local-temp sym)
  (syntax-local-introduce
   (let (det (core-module-next-gensym-suffix! sym))
     (if det
       (string->symbol det)
       (make-symbol (gensym sym))))))

(def (syntax-local-e stx (E raise-syntax-ref-error))
  (let (bind (resolve-identifier stx))
    (if (syntax-binding? bind)
      (&syntax-binding-e bind)
      (E stx))))

(def (syntax-local-value stx (E raise-syntax-ref-error))
  (let (e (syntax-local-e stx E))
    (if (expander? e)
      (expander-e e)
      e)))

(def (raise-syntax-ref-error stx)
  (raise-syntax-error #f "Bad syntax; not a syntax binding" stx))
