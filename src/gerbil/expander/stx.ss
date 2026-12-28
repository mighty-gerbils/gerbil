;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil.expander syntax objects
prelude: "../core"
package: gerbil/expander
namespace: gx

(import "common")
(export #t)

(declare (not safe))

;; ASTs -- syntactic context
(defstruct (identifier-wrap AST) (marks)
  name:  syntax
  final: #t
  print: ())
(defstruct (syntax-wrap AST) (mark)
  name:  syntax
  final: #t
  print: ())
(defstruct (syntax-quote AST) (context marks binding)
  name:  syntax
  final: #t
  print: ())

;; primitive operations
(def (identifier? stx)
  (symbol? (stx-e stx)))

(def (identifier-quote? stx)
  (and (syntax-quote? stx)
       (symbol? (&AST-e stx))))

(def (sealed-syntax? stx)
  (cond
   ((syntax-quote? stx) #t)
   ((syntax-wrap? stx)
    (sealed-syntax? (&AST-e stx)))
   (else #f)))

(def (sealed-syntax-unwrap stx)
  (cond
   ((syntax-quote? stx) stx)
   ((syntax-wrap? stx)
    (sealed-syntax-unwrap (&AST-e stx)))
   (else #f)))

(def (syntax-e stx)
  (if (##structure? stx)
    (case (##type-id (##structure-type stx))
      ((gx#syntax-wrap::t)
       (let lp ((e (&AST-e stx)) (marks [(&syntax-wrap-mark stx)]))
         (cond
          ((##structure? e)
           (case (##type-id (##structure-type e))
             ((gx#syntax-wrap::t)
              (lp (&AST-e e) (apply-mark (&syntax-wrap-mark e) marks)))
             ((gx#syntax-quote::t gx#identifier-wrap::t)
              (&AST-e e))
             ((AST::t)
              (lp (&AST-e e) marks))
             ;; A mark opens a plain AST. A custom node is opaque here.
             (else e)))
          ((null? marks) e)
          ((pair? e)
           (cons (stx-wrap (car e) marks)
                 (stx-wrap (cdr e) marks)))
          ((vector? e)
           (vector-map (lambda (x) (stx-wrap x marks)) e))
          ((box? e)
           (box (stx-wrap (unbox e) marks)))
          (else e))))
      ((AST::t gx#identifier-wrap::t gx#syntax-quote::t)
       (&AST-e stx))
      (else
       (if (AST? stx) (&AST-e stx) stx)))
    stx))

(def (syntax->datum stx)
  (cond
   ((##structure? stx)
    (case (##type-id (##structure-type stx))
      ((AST::t gx#syntax-wrap::t gx#identifier-wrap::t gx#syntax-quote::t)
       (syntax->datum (&AST-e stx)))
      (else
       (if (AST? stx) (syntax->datum (&AST-e stx)) stx))))
   ((pair? stx)
    (cons
     (syntax->datum (car stx))
     (syntax->datum (cdr stx))))
   ((vector? stx)
    (vector-map syntax->datum stx))
   ((box? stx)
    (box (syntax->datum (unbox stx))))
   (else stx)))

(def (datum->syntax stx datum (src #f) (quote? #t))
  (def (wrap-datum e marks)
    (wrap-inner e (cut make-identifier-wrap <> src marks)))

  (def (wrap-quote e ctx marks)
    (wrap-inner e (cut make-syntax-quote <> src ctx marks #f)))

  (def (wrap-inner e wrap-e)
    (let recur ((e e))
      (cond
       ((symbol? e)
        (wrap-e e))
       ((pair? e)
        (cons (recur (car e))
              (recur (cdr e))))
       ((vector? e)
        (vector-map recur e))
       ((box? e)
        (box (recur (unbox e))))
       (else e))))

  (def (wrap-outer e)
    (if (AST? e) e
        (make-AST e src)))

  (cond
   ((AST? datum) datum)
   ((not stx)
    (make-AST datum src))
   ((identifier? stx)
    (let (stx (stx-unwrap stx))
      (wrap-outer
       (if (syntax-quote? stx)
         (if quote?
           (wrap-quote datum (&syntax-quote-context stx) (&syntax-quote-marks stx))
           (wrap-datum datum (&syntax-quote-marks stx)))
         (wrap-datum datum (&identifier-wrap-marks stx))))))
   (else
    (error "Bad template syntax; expected identifier" stx))))

;; marks
(def (stx-unwrap stx (marks []))
  (let lp ((e stx) (marks marks) (src (stx-source stx)))
    (cond
     ((##structure? e)
      (case (##type-id (##structure-type e))
        ((gx#syntax-wrap::t)
         (lp (&AST-e e)
             (apply-mark (&syntax-wrap-mark e) marks)
             (&AST-source e)))
        ((gx#identifier-wrap::t)
         (if (null? marks) e
             (make-identifier-wrap
              (&AST-e e)
              (&AST-source e)
              (foldl apply-mark (&identifier-wrap-marks e) marks))))
        ((gx#syntax-quote::t) e)
        ((AST::t)
         (lp (&AST-e e) marks (&AST-source e)))
        (else
         (if (AST? e)
           (lp (&AST-e e) marks (&AST-source e))
           e))))
     ((symbol? e)
      (make-identifier-wrap
       e src
       (if (or (null? marks) (null? (cdr marks))) marks (reverse marks))))
     ((null? marks) e)
     ((pair? e)
      (cons (stx-wrap (car e) marks)
            (stx-wrap (cdr e) marks)))
     ((vector? e)
      (vector-map (lambda (x) (stx-wrap x marks)) e))
     ((box? e)
      (box (stx-wrap (unbox e) marks)))
     (else e))))

(def (stx-wrap stx marks)
  (let lp ((rest marks) (stx stx))
    (if (null? rest)
      stx
      (lp (cdr rest) (stx-apply-mark stx (car rest))))))

(def (stx-rewrap stx marks)
  (let recur ((rest marks))
    (if (null? rest)
      stx
      (stx-apply-mark (recur (cdr rest)) (car rest)))))

(def (stx-apply-mark stx mark)
  (if (##structure? stx)
    (case (##type-id (##structure-type stx))
      ((gx#syntax-quote::t) stx)
      ((gx#syntax-wrap::t)
       (if (eq? mark (&syntax-wrap-mark stx))
         (&AST-e stx)
         (make-syntax-wrap stx (&AST-source stx) mark)))
      ((AST::t gx#identifier-wrap::t)
       (make-syntax-wrap stx (&AST-source stx) mark))
      (else
       (make-syntax-wrap stx (and (AST? stx) (&AST-source stx)) mark)))
    (make-syntax-wrap stx #f mark)))

(def (apply-mark mark marks)
  (if (and (pair? marks) (eq? mark (car marks)))
    (cdr marks)
    (cons mark marks)))

;; utilities
(def (stx-e stx)
  (let lp ((e stx))
    (if (##structure? e)
      (case (##type-id (##structure-type e))
        ((gx#syntax-wrap::t)
         (lp (&AST-e e)))
        ((AST::t gx#identifier-wrap::t gx#syntax-quote::t)
         (&AST-e e))
        (else
         (if (AST? e) (&AST-e e) e)))
      e)))

(def (stx-source stx)
  (and (##structure? stx)
       (case (##type-id (##structure-type stx))
         ((AST::t gx#syntax-wrap::t gx#identifier-wrap::t gx#syntax-quote::t)
          (&AST-source stx))
         (else
          (and (AST? stx) (&AST-source stx))))))

(def (stx-wrap-source stx src)
  (if (or (AST? stx) (not src)) stx
      (make-AST stx src)))

(def (stx-datum? stx)
  (self-quoting? (stx-e stx)))

(def (self-quoting? x)
  (or (immediate? x)
      (number? x)
      (keyword? x)
      (string? x)
      (vector? x)
      (u8vector? x)))

(def (stx-boolean? e)
  (boolean? (stx-e e)))

(def (stx-keyword? e)
  (keyword? (stx-e e)))

(def (stx-char? e)
  (char? (stx-e e)))

(def (stx-number? e)
  (number? (stx-e e)))

(def (stx-fixnum? e)
  (fixnum? (stx-e e)))

(def (stx-string? e)
  (string? (stx-e e)))

(def (stx-null? e)
  (null? (stx-e e)))

(def (stx-pair? e)
  (pair? (stx-e e)))

(def (stx-list? e)
  (match (stx-e e)
    ([_ . rest] (stx-list? rest))
    (tail (null? tail))))

(def (stx-pair/null? e)
  (let (e (stx-e e))
    (or (pair? e)
        (null? e))))

(def (stx-vector? e)
  (vector? (stx-e e)))

(def (stx-box? e)
  (box? (stx-e e)))

(def (stx-eq? x y)
  (eq? (stx-e x) (stx-e y)))

(def (stx-eqv? x y)
  (eqv? (stx-e x) (stx-e y)))

(def (stx-equal? x y)
  (equal? (stx-e x) (stx-e y)))

(def (stx-false? x)
  (not (stx-e x)))

;; identifier utils
;; The names that genident and syntax-local-temp made, and the names that
;; stx-identifier made of those. They have a number from a counter of the process,
;; which is another one in every compilation. A name in the source can look the same.
(def generated-names
  (make-hash-table-eq weak-keys: #t))

(def (generated-name? name)
  (hash-get generated-names name))

(def (make-generated-name hint)
  (let (name (make-symbol "$%" (gensym hint)))
    (hash-put! generated-names name #t)
    name))

(def (stx-identifier template . args)
  (let* ((parts (syntax->datum args))
         (name (apply make-symbol parts)))
    (when (generated-part? parts)
      (hash-put! generated-names name #t))
    (datum->syntax template name (stx-source template))))

;; make-symbol accepts nested lists, and with-id gives one
(def (generated-part? part)
  (cond
   ((symbol? part) (generated-name? part))
   ((pair? part) (or (generated-part? (car part)) (generated-part? (cdr part))))
   (else #f)))

(def (stx-identifier-marks stx)
  (stx-identifier-marks* (stx-unwrap stx)))

(def (stx-identifier-marks* stx)
  (cond
   ((identifier-wrap? stx)
    (&identifier-wrap-marks stx))
   ((syntax-quote? stx)
    (&syntax-quote-marks stx))
   (else
    (error "Bad wrap; expected unwrapped identifier" stx))))

(def (stx-identifier-context stx)
  (let (stx (stx-unwrap stx))
    (and (identifier-quote? stx)
         (&syntax-quote-context stx))))

(def (identifier-list? stx)
  (match (stx-e stx)
    ([hd . rest]
     (and (identifier? hd)
          (identifier-list? rest)))
    ([] #t)
    (else #f)))

(def (genident (e 'g) (src #f))
  (datum->syntax (and (identifier? src) src)
    (make-generated-name (let (e (stx-e e)) (if (symbol? e) e 'g)))
    src))

(def (gentemps stx-lst)
  (stx-map (lambda (x) (genident x x)) stx-lst))

;; foldings
(def (syntax->list stx)
  (stx-map values stx))

(def (stx-car stx)
  (declare (safe))
  (car (syntax-e stx)))

(def (stx-cdr stx)
  (declare (safe))
  (cdr (syntax-e stx)))

(def (stx-length stx)
  (let lp ((rest stx) (n 0))
    (match (stx-e rest)
      ([_ . rest]
       (lp rest (fx1+ n)))
      (else n))))

(def* stx-for-each
  ((f stx)
   (stx-for-each1 f stx))
  ((f xstx ystx)
   (stx-for-each2 f xstx ystx)))

(def (stx-for-each1 f stx)
  (check-procedure f)
  (let lp ((rest stx))
    (match (syntax-e rest)
      ([hd . rest]
       (f hd)
       (lp rest))
      ([] #!void)
      (else (f rest)))))

(def (stx-for-each2 f xstx ystx)
  (check-procedure f)
  (let lp ((xrest xstx) (yrest ystx))
    (match (syntax-e xrest)
      ([xhd . xrest]
       (match (syntax-e yrest)
         ([yhd . yrest]
          (f xhd yhd)
          (lp xrest yrest))))
      ((? (not null?))
       (match yrest
         ((? (not stx-null?))
          (f xrest yrest))))
      (else #!void))))

(def* stx-map
  ((f stx)
   (stx-map1 f stx))
  ((f xstx ystx)
   (stx-map2 f xstx ystx)))

(def (stx-map1 f stx)
  (check-procedure f)
  (let recur ((rest stx))
    (match (syntax-e rest)
      ([hd . rest]
       (cons (f hd)
             (recur rest)))
      ([] [])
      (else (f rest)))))

(def (stx-map2 f xstx ystx)
  (check-procedure f)
  (let recur ((xrest xstx) (yrest ystx))
    (match (syntax-e xrest)
      ([xhd . xrest]
       (match (syntax-e yrest)
         ([yhd . yrest]
          (cons (f xhd yhd)
                (recur xrest yrest)))))
      ((? (not null?))
       (match yrest
         ((? (not stx-null?))
          (f xrest yrest))))
      (else []))))

(def (stx-andmap f stx)
  (check-procedure f)
  (let lp ((rest stx))
    (match (syntax-e rest)
      ([hd . rest]
       (and (f hd)
            (lp rest)))
      ([] #t)
      (else (f rest)))))

(def (stx-ormap f stx)
  (check-procedure f)
  (let lp ((rest stx))
    (match (syntax-e rest)
      ([hd . rest]
       (or (f hd)
           (lp rest)))
      ([] #f)
      (else (f rest)))))

(def (stx-foldl f iv stx)
  (check-procedure f)
  (let lp ((r iv) (rest stx))
    (match (syntax-e rest)
      ([hd . rest]
       (lp (f hd r) rest))
      ([] r)
      (else (f rest r)))))

(def (stx-foldr f iv stx)
  (check-procedure f)
  (let recur ((rest stx))
    (match (syntax-e rest)
      ([hd . rest]
       (f hd (recur rest)))
      ([] iv)
      (else (f rest iv)))))

(def (stx-reverse stx)
  (stx-foldl cons [] stx))

(def (stx-last stx)
  (let lp ((rest stx))
    (match (syntax-e rest)
      ([hd . rest]
       (if (stx-null? rest) hd
           (lp rest)))
      (else rest))))

(def (stx-last-pair stx)
  (let lp ((hd stx))
    (match (syntax-e hd)
      ([_ . rest]
       (if (stx-pair? rest)
         (lp rest)
         hd)))))

(def (stx-list-tail stx k)
  (let lp ((rest stx) (k k))
    (if (fxpositive? k)
      (match (syntax-e rest)
        ([_ . rest]
         (lp rest (fx1- k))))
      rest)))

(def (stx-list-ref stx k)
  (stx-car (stx-list-tail stx k)))

;; plists
(def (stx-plist? stx (key? stx-keyword?))
  (check-procedure key?)
  (let lp ((rest stx))
    (match (stx-e rest)
      ([hd . rest]
       (and (key? hd)
            (match (stx-e rest)
              ([_ . rest] (lp rest))
              (else #f))))
      ([] #t)
      (else #f))))

(def (stx-getq key stx (key=? stx-eq?))
  (check-procedure key=?)
  (let lp ((rest stx))
    (match (syntax-e rest)
      ([hd . rest]
       (match (syntax-e rest)
         ([val . rest]
          (if (key=? hd key) val
              (lp rest)))))
      (else #f))))

(def (stx-plist-assq key stx (key=? stx-eq?))
  (check-procedure key=?)
  (let lp ((rest stx))
    (match (syntax-e rest)
      ([hd . rest]
       (match (syntax-e rest)
         ([val . rest]
          (if (key=? hd key) [hd . val]
              (lp rest)))))
      (else #f))))
