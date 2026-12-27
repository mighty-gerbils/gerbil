;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; what the code from compiler.ss is made of, besides memory.ss
;;;
;;; An integer of C is always an exact integer in the range of its type, and a floating number a flonum. The types with up to 32
;;; bits are `small`: these are fixnums, and so are their sums. The `wide` ones, with 64 bits, can be bignums.
(import (for-syntax :gerbil/expander)
        :std/error
        ./memory)
(export #t)

;;; pointers, inline

(defrules pm ()
  ((_ p) (if (pointer? p) (or (&pointer-memory p) invalid-memory) (memory-of p))))
(defrules po ()
  ((_ p) (if (pointer? p) (&pointer-offset p) 0)))

;;; the operators on small integers. Fixnums have 62 bits when this is for C, but not in JavaScript

(cond-expand
  (,(compilation-target? C)
   (defrules small+ () ((_ a b) (##fx+ a b)))
   (defrules small- () ((_ a b) (##fx- a b)))
   (defrules small* () ((_ a b) (let ((x a) (y b)) (or (##fx*? x y) (* x y)))))
   (defrules small-and () ((_ a b) (##fxand a b)))
   (defrules small-or () ((_ a b) (##fxior a b)))
   (defrules small-xor () ((_ a b) (##fxxor a b)))
   (defrules small-shl () ((_ a mask n) (##fxarithmetic-shift-left (##fxand a mask) n)))
   (defrules small-shr () ((_ a n) (##fxarithmetic-shift-right a n)))
   (defrules small-mask () ((_ bits n) (##fx- (##fxarithmetic-shift-left 1 (##fx- bits n)) 1)))
   (defrules small< () ((_ a b) (##fx< a b)))
   (defrules small<= () ((_ a b) (##fx<= a b)))
   (defrules small= () ((_ a b) (##fx= a b)))
   (defrules small->float () ((_ x) (##fixnum->flonum x)))
   (defrules wrap-int () ((_ x) (##fx- (##fxand (##fx+ x #x80000000) #xffffffff) #x80000000)))
   (defrules wrap-uint () ((_ x) (##fxand x #xffffffff)))
   (defrules ->f32 () ((_ x) (round-to-float x)))
   (def (round-to-float x)
     (declare (not safe))
     (##c-code "___RESULT = ___F64BOX(___CAST(double, ___CAST(float, ___F64UNBOX(___ARG1))));" x)))
  (else
   (defrules small+ () ((_ a b) (+ a b)))
   (defrules small- () ((_ a b) (- a b)))
   (defrules small* () ((_ a b) (* a b)))
   (defrules small-and () ((_ a b) (bitwise-and a b)))
   (defrules small-or () ((_ a b) (bitwise-ior a b)))
   (defrules small-xor () ((_ a b) (bitwise-xor a b)))
   (defrules small-shl () ((_ a mask n) (arithmetic-shift (bitwise-and a mask) n)))
   (defrules small-shr () ((_ a n) (arithmetic-shift a (- n))))
   (defrules small-mask () ((_ bits n) (- (arithmetic-shift 1 (- bits n)) 1)))
   (defrules small< () ((_ a b) (< a b)))
   (defrules small<= () ((_ a b) (<= a b)))
   (defrules small= () ((_ a b) (= a b)))
   (defrules small->float () ((_ x) (exact->inexact x)))
   (defrules wrap-int () ((_ x) (- (bitwise-and (+ x #x80000000) #xffffffff) #x80000000)))
   (defrules wrap-uint () ((_ x) (bitwise-and x #xffffffff)))
   (def (->f32 x)
     (let (m (new-memory 4))
       (store-float! m 0 x)
       (load-float m 0)))))

(defrules wrap-schar () ((_ x) (small- (small-and (small+ x 128) 255) 128)))
(defrules wrap-char () ((_ x) (wrap-schar x)))
(defrules wrap-uchar () ((_ x) (small-and x 255)))
(defrules wrap-short () ((_ x) (small- (small-and (small+ x 32768) 65535) 32768)))
(defrules wrap-ushort () ((_ x) (small-and x 65535)))

;; the lower bits of any integer, as a fixnum for the ones above
(defrules low-bits () ((_ x) (let (v x) (if (fixnum? v) v (bitwise-and v #xffffffff)))))

(defrules wrap-long () ((_ x) (let (v x) (if (fixnum? v) v (wrap-signed v 64)))))
(defrules wrap-llong () ((_ x) (wrap-long x)))
(defrules wrap-ulong () ((_ x) (let (v x) (if (and (fixnum? v) (fx>= v 0)) v (bitwise-and v #xffffffffffffffff)))))
(defrules wrap-ullong () ((_ x) (wrap-ulong x)))
(defrules wrap-int128 () ((_ x) (let (v x) (if (fixnum? v) v (wrap-signed v 128)))))
(defrules wrap-uint128 () ((_ x) (bitwise-and x #xffffffffffffffffffffffffffffffff)))

(def (wrap-signed n bits)
  (let (n (bitwise-and n (- (arithmetic-shift 1 bits) 1)))
    (if (bit-set? (fx1- bits) n) (- n (arithmetic-shift 1 bits)) n)))

(defrules bool () ((_ test) (if test 1 0)))
(defrules nonzero? () ((_ x) (not (eqv? x 0))))
(defrules float-nonzero? () ((_ x) (not (fl= x 0.))))
(defrules wide= () ((_ a b) (= a b)))
(defrules wide< () ((_ a b) (< a b)))
(defrules wide<= () ((_ a b) (<= a b)))
(defrules offset+ () ((_ a b) (+ a b)))
(defrules offset* () ((_ a b) (* a b)))

(def (division-by-zero)
  (raise-memory-error "division by zero"))
(def (divide a b) (if (eqv? b 0) (division-by-zero) (quotient a b)))
(def (modulus a b) (if (eqv? b 0) (division-by-zero) (remainder a b)))
(def (small-divide a b) (if (eqv? b 0) (division-by-zero) (fxquotient a b)))
(def (small-modulus a b) (if (eqv? b 0) (division-by-zero) (fxremainder a b)))

(def (wide-shl a n bits) (arithmetic-shift a (bitwise-and n (fx1- bits))))
(def (wide-shr a n bits)
  (let (n (bitwise-and n (fx1- bits)))
    (if (fixnum? a)
      (if (fx> n 60) (if (fx< a 0) -1 0) (fxarithmetic-shift-right a n))
      (arithmetic-shift a (- n)))))

(def (float->integer x)
  (if (and (fl= x x) (fl< (flabs x) 1e40))
    (inexact->exact (truncate x))
    (- (expt 2 63))))
(def (integer->float x) (exact->inexact x))

(def (float-compare< a b) (fl< a b))

;; for the parameters of a function that Gerbil can call
(def (bad-argument what x)
  (raise-bad-argument c what x))
(defrules defargs ()
  ((_ (name wrap) ...)
   (begin
     (defrules name ()
       ((_ x) (if (fixnum? x) (wrap x) (bad-argument "an integer" x)))) ...)))
(defargs (arg-char wrap-char) (arg-schar wrap-schar) (arg-uchar wrap-uchar) (arg-short wrap-short) (arg-ushort wrap-ushort)
         (arg-int wrap-int) (arg-uint wrap-uint))
(defrules defwide-args ()
  ((_ (name wrap) ...)
   (begin
     (defrules name ()
       ((_ x) (let (v x) (if (exact-integer? v) (wrap v) (bad-argument "an integer" v))))) ...)))
(defwide-args (arg-long wrap-long) (arg-ulong wrap-ulong) (arg-llong wrap-llong) (arg-ullong wrap-ullong)
  (arg-int128 wrap-int128) (arg-uint128 wrap-uint128))
(def (arg-bool x)
  (cond ((or (not x) (eqv? x 0)) 0) (else 1)))
(def (arg-double x)
  (cond ((flonum? x) x) ((real? x) (exact->inexact x)) (else (bad-argument "a number" x))))
(def (arg-ldouble x) (arg-double x))
(def (arg-float x) (->f32 (arg-double x)))
(defrules arg-pointer () ((_ x) (let (v x) (if (pointer? v) v (->pointer v)))))
(defrules arg-va-list () ((_ x) x))

;;; the memory for the variables of a function. It's freed when the function returns, also by an exception from what it calls

(defrules with-frame ()
  ((_ (m size) body)
   (let (m (new-memory size))
     (unwind-protect body (release! m)))))

;;; 7.16 Variable arguments. A va_list is the arguments that are left

(defstruct va-list (rest) final: #t)
(def (va-start rest) (make-va-list rest))
(def (va-copy ap) (make-va-list (va-list-rest ap)))
(def (va-next! ap)
  (match (va-list-rest ap)
    ([x . rest] (set! (va-list-rest ap) rest) x)
    (else (raise-memory-error "va_arg without an argument"))))

;;; names of other modules

;; A function that is only declared has to come from a module that is imported
(defsyntax (external stx)
  (syntax-case stx ()
    ((_ name message)
     (if (resolve-identifier #'name)
       #'name
       (raise-syntax-error #f (stx-e #'message) #'name)))))

;; Runs the `main` of C with the arguments of Gerbil's. The value is the status, if it's 0.
(def (run-main main arguments)
  (let* ((strings (cons (path-strip-directory (car (command-line))) arguments))
         (argv (new-memory (* 8 (1+ (length strings))))))
    (let loop ((rest strings) (i 0))
      (match rest
        ([s . rest] (store-pointer! argv i (string->pointer s)) (loop rest (+ i 8)))
        (else (void))))
    (main (length strings) (make-pointer argv 0))))
