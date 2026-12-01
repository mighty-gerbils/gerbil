;;; -*- Gerbil -*-
;;; Adversarial invariant tests for:
;;; 1. Compact constant syntax template encoding (core-build-syntax-template):
;;;    - literal vectors colliding with internal opcodes 0..5
;;;    - nested vectors, boxes, improper pairs, empty vectors
;;;    - hygiene separation of same-named syntax-quotes from distinct modules
;;;    - macro-generating macro (multi-mark identifier-wrap vs unmarked vs quote)
;;; 2. Shared lazy defdispatch-rule closure factory (make-dispatch-rule):
;;;    - zero-arg, positional, optional, keyword, rest typed functions
;;;    - struct constructors/accessors/setters
;;;    - first-class identifier lift
;;;    - macro-wrapped call sites preserving hygiene marks on arguments
;;;    - phi=1 shadowing of vector/list
package: test

(import :std/test
        :std/interface)
(export main
        AdvDispatch AdvDispatch?
        AdvDispatch-zero AdvDispatch-rich AdvDispatch-variadic
        &AdvDispatch-zero &AdvDispatch-rich &AdvDispatch-variadic
        zero-typed
        rich-typed
        adv-box adv-box? make-adv-box
        adv-box-a adv-box-b adv-box-c
        adv-box-a-set! adv-box-b-set! adv-box-c-set!
        opcode-collision-template
        make-hygienic-adder
        invoke-rich-from-macro)

(begin-syntax
  ;; Shadow Scheme vector/list at phi=1 to ensure generated code only calls
  ;; unshadowable ##vector primitives.
  (def (vector . _) (error "shadowed phi=1 vector must not be called"))
  (def (list . _) (error "shadowed phi=1 list must not be called")))

;; 1. Adversarial opcode-collision template: embeds vectors matching every
;;    internal opcode tag (0..5), nested vectors, boxes, and improper pairs
;;    inside a large variable-free syntax template.
(defsyntax (opcode-collision-template stx)
  (syntax-case stx ()
    ((_)
     #'(quote
        (#(0 foo)
         #(1 0 bar)
         #(2 0)
         #(3 (a b))
         #(4 x)
         #(5 99)
         #()
         #(#(0 nested-a) #(1 0 nested-b) #(5 nested-c))
         #&42
         #&#(0 boxed-op)
         (head . #(5 tail-op)))))))

;; 2. Hygiene & distinct-context syntax-quote isolation:
;;    ModA and ModB both bind `secret`, and a single large constant template
;;    combines identifiers from both modules plus local bindings.
(module ModA
  (export with-a-secret define-combo-with-a-secret)
  (def secret 100)
  (defsyntax (with-a-secret stx)
    (syntax-case stx ()
      ((_ body)
       #'(let ((a1 1) (a2 2) (a3 3))
           (+ secret a1 a2 a3 body)))))
  ;; Splices ModA's syntax-quote `secret` directly into caller's template alongside
  ;; caller's own same-named `secret` identifier in one compacted constant template.
  (defsyntax (define-combo-with-a-secret stx)
    (syntax-case stx ()
      ((_ name other-secret)
       #'(defsyntax (name s)
           (syntax-case s ()
             ((_)
              #'(list secret other-secret 1 2 3))))))))

(module ModB
  (import ModA)
  (export with-b-secret both-secrets-same-template)
  (def secret 200)
  (defsyntax (with-b-secret stx)
    (syntax-case stx ()
      ((_ body)
       #'(let ((b1 10) (b2 20) (b3 30))
           (+ secret b1 b2 b3 body)))))
  (define-combo-with-a-secret both-secrets-same-template secret))

(import ModA ModB)

;; 3. Macro-generating macro: mixes 2-mark identifier-wrap, 1-mark identifier-wrap,
;;    unmarked identifiers, and syntax-quote in one compacted template.
(defsyntax (define-hygienic-adder stx)
  (syntax-case stx ()
    ((_ name delta)
     #'(defsyntax (name ist)
         (syntax-case ist ()
           ((_ x)
            #'(let ((tmp1 1) (tmp2 2) (tmp3 3))
                (+ tmp1 tmp2 tmp3 delta x))))))))

(define-hygienic-adder make-hygienic-adder 10)

;; 4. Adversarial defdispatch-rule targets: interface methods (checked & unchecked),
;;    zero-arg, optional, keyword, rest typed functions, and typed defstruct fields.
(interface AdvDispatch
  (zero) => :fixnum
  (rich (a : :fixnum) (b : :fixnum := 10)) => :fixnum
  (variadic (a : :fixnum) . rest) => :fixnum)

(def (zero-typed) => :fixnum
  42)

(def (rich-typed (a : :fixnum)
                 (b : :fixnum := 10)
                 k: (k : :fixnum := 1)
                 . rest)
  => :fixnum
  (+ a b k (length rest)))

(defstruct adv-box ((a : :fixnum) (b : :fixnum) (c : :fixnum)) transparent: #t)

(defmethod {zero adv-box}
  (lambda (self) (adv-box-a self)))

(defmethod {rich adv-box}
  (lambda (self a (b 10))
    (+ (adv-box-a self) a b)))

(defmethod {variadic adv-box}
  (lambda (self a . rest)
    (+ (adv-box-a self) a (length rest))))

;; Macro invoking interface & typed dispatch rules so `args` carries macro marks.
(defsyntax (invoke-rich-from-macro stx)
  (syntax-case stx ()
    ((_ iface x)
     #'(let ((k-val 5) (extra1 7) (extra2 8))
         (+ (rich-typed x 20 k: k-val extra1 extra2)
            (AdvDispatch-rich iface x 20)
            (AdvDispatch-variadic iface x extra1 extra2))))))

(def (main)
  ;; Verify exact round-trip of opcode-colliding vectors, boxes, and improper pairs.
  (let (v (opcode-collision-template))
    (check (list-ref v 0) => '#(0 foo))
    (check (list-ref v 1) => '#(1 0 bar))
    (check (list-ref v 2) => '#(2 0))
    (check (list-ref v 3) => '#(3 (a b)))
    (check (list-ref v 4) => '#(4 x))
    (check (list-ref v 5) => '#(5 99))
    (check (list-ref v 6) => '#())
    (check (list-ref v 7) => '#(#(0 nested-a) #(1 0 nested-b) #(5 nested-c)))
    (check (unbox (list-ref v 8)) => 42)
    (check (unbox (list-ref v 9)) => '#(0 boxed-op))
    (check (list-ref v 10) => '(head . #(5 tail-op))))

  ;; Distinct module contexts for identical symbol `secret` must never conflate,
  ;; even when both appear inside a single compacted constant template.
  (check (let (secret 999) (with-a-secret (with-b-secret secret)))
         => (+ 100 1 2 3 (+ 200 10 20 30 999)))
  (check (let (secret 999) (both-secrets-same-template))
         => '(100 200 1 2 3))

  ;; Nested macro-generated hygienic bindings must not capture caller's tmp1..3.
  (check (let ((tmp1 1000) (tmp2 2000) (tmp3 3000))
           (make-hygienic-adder (+ tmp1 tmp2 tmp3)))
         => (+ 1 2 3 10 6000))

  ;; Typed dispatch rules: direct calls across all arity/keyword/rest shapes.
  (let (iface (AdvDispatch (make-adv-box 10 20 30)))
    (check (zero-typed) => 42)
    (check (rich-typed 3) => 14)
    (check (rich-typed 3 4) => 8)
    (check (rich-typed 3 4 k: 5) => 12)
    (check (rich-typed 3 4 k: 5 'x 'y 'z) => 15)
    (check (AdvDispatch-zero iface) => 10)
    (check (AdvDispatch-rich iface 3) => 23)
    (check (AdvDispatch-rich iface 3 4) => 17)
    (check (AdvDispatch-variadic iface 3 'x 'y) => 15)
    (check (invoke-rich-from-macro iface 2) => (+ (+ 2 20 5 2) (+ 10 2 20) (+ 10 2 2)))

    ;; First-class identifier lift for interface dispatchers, typed functions, and struct accessors.
    (let ((f0 zero-typed)
          (fr rich-typed)
          (iz AdvDispatch-zero)
          (ir AdvDispatch-rich)
          (iv AdvDispatch-variadic)
          (mk make-adv-box)
          (get-a adv-box-a)
          (set-b! adv-box-b-set!))
      (check (f0) => 42)
      (check (fr 3 4 k: 5 'p) => 13)
      (check (iz iface) => 10)
      (check (ir iface 3 4) => 17)
      (check (iv iface 3 'p) => 14)
      (let (b (mk 1 2 3))
        (check (get-a b) => 1)
        (set-b! b 99)
        (check (adv-box-b b) => 99)
        (check (adv-box-c b) => 3)))))
