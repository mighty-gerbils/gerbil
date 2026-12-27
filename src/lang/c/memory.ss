;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; pointers and memory
;;;
;;; What can have an address is in a Memory, which has a u8vector. A pointer is a Memory and an offset in it, so
;;; the garbage collector finds what a pointer in a variable needs, and each access checks the bounds. NULL is #f, and a
;;; pointer to a function is a procedure.
;;;
;;; In memory, a pointer has to be 8 bytes that memcpy can copy. So the first time a pointer to a Memory is
;;; stored there, or converted to an integer, the Memory gets a number, and `addressed` finds it from that. The upper bits of
;;; an address are the number, and the lower 32 the offset. The table keeps the Memory alive until `free`, or until the
;;; function returns that it was a variable of. Procedures have addresses in the same way.
(import (for-syntax :gerbil/expander)
        :std/error
        (only-in ./common load-bytes store-bytes)
        (only-in :std/vector/u8vector little u8vector-float-ref u8vector-float-set! u8vector-double-ref u8vector-double-set!))
(export #t)

(defstruct Memory (bytes number)
  final: #t)

;; With `memory` #f, this is an integer that was made a pointer, and isn't one to anything
(defstruct pointer (memory offset)
  final: #t)

(deferror-class CMemoryError () c-memory-error?)
(def (raise-memory-error message . irritants)
  (raise (CMemoryError message where: 'c irritants: irritants)))

(def no-bytes (u8vector))
(def null-memory (make-Memory no-bytes 0))
(def invalid-memory (make-Memory no-bytes 0))

(def (new-memory size)
  (make-Memory (make-u8vector size 0) 0))

(def (literal-memory bytes)
  (make-Memory (u8vector-copy bytes) 0))

(def (allocate size)
  (make-pointer (new-memory size) 0))

;;; the parts of a pointer

(def (memory-of p)
  (cond
   ((pointer? p) (or (&pointer-memory p) invalid-memory))
   ((not p) null-memory)
   (else invalid-memory)))
(def (offset-of p)
  (if (pointer? p) (&pointer-offset p) 0))

(def (bad-access m offset size)
  (cond
   ((eq? m null-memory) (raise-memory-error "a NULL pointer is used" offset))
   ((eq? m invalid-memory) (raise-memory-error "this isn't a pointer to memory" offset))
   ((eq? (Memory-bytes m) no-bytes) (raise-memory-error "this memory was freed" offset))
   (else
    (raise-memory-error "out of bounds" offset: offset size: size of: (u8vector-length (Memory-bytes m))))))

;;; addresses

(def addressed (make-hash-table-eqv))
(def procedures (make-hash-table-eq))
(def next-number 1)

(def (new-number! x)
  (let (n next-number)
    (set! next-number (fx1+ n))
    (hash-put! addressed n x)
    n))

(def (number-of m)
  (let (n (&Memory-number m))
    (if (eqv? n 0)
      (let (n (new-number! m))
        (set! (Memory-number m) n)
        n)
      n)))

;; in the middle, as an offset can also be before the start
(def bias 65536)

(def (pointer->integer p)
  (cond
   ((not p) 0)
   ((pointer? p)
    (let (m (&pointer-memory p))
      (if m
        (+ (arithmetic-shift (number-of m) 32) bias (&pointer-offset p))
        (&pointer-offset p))))
   ((procedure? p)
    (+ (arithmetic-shift
        (or (hash-get procedures p)
            (let (n (new-number! p))
              (hash-put! procedures p n)
              n))
        32)
       bias))
   (else (raise-memory-error "this can't be a pointer" p))))

(def (integer->pointer n)
  (if (eqv? n 0)
    #f
    (let (m (and (> n #xffffffff) (hash-get addressed (arithmetic-shift n -32))))
      (cond
       ((not m) (make-pointer #f n))
       ((procedure? m) m)
       (else (make-pointer m (- (bitwise-and n #xffffffff) bias)))))))

;; For the variables of a function that returns
(def (release! m)
  (let (n (&Memory-number m))
    (unless (eqv? n 0) (hash-remove! addressed n))
    (set! (Memory-bytes m) no-bytes)))

(def (free p)
  (when p
    (unless (and (pointer? p) (&pointer-memory p) (eqv? (&pointer-offset p) 0)
                 (not (eq? (Memory-bytes (&pointer-memory p)) no-bytes)))
      (raise-memory-error "free of a pointer that isn't from malloc, or was freed before"))
    (let (m (&pointer-memory p))
      (hash-remove! addressed (&Memory-number m))
      (set! (Memory-bytes m) no-bytes)))
  (void))

;;; pointer arithmetic. The offsets are in bytes

(def (pointer+ p n)
  (cond
   ((pointer? p) (make-pointer (&pointer-memory p) (+ (&pointer-offset p) n)))
   ((eqv? n 0) p)
   ((not p) (make-pointer #f n))
   (else (raise-memory-error "arithmetic with a pointer to a function"))))

(def (pointer- p q)
  (if (and (pointer? p) (pointer? q) (eq? (&pointer-memory p) (&pointer-memory q)))
    (- (&pointer-offset p) (&pointer-offset q))
    (- (pointer->integer p) (pointer->integer q))))

(def (pointer=? p q)
  (or (eq? p q)
      (and (pointer? p) (pointer? q)
           (eq? (&pointer-memory p) (&pointer-memory q))
           (eqv? (&pointer-offset p) (&pointer-offset q)))))

;;; loading and storing. `m` is a Memory and `i` an offset

(defrule (checked m i size (bytes) body)
  (let ((bytes (&Memory-bytes m)))
    (if (and (fixnum? i) (##fx>= i 0) (##fx<= i (##fx- (##u8vector-length bytes) size)))
      body
      (bad-access m i size))))

(cond-expand
  (,(compilation-target? C)
   (begin-foreign (c-declare "#include <string.h>"))
   (defrule (native code generic) code))
  (else
   (defrule (native code generic) generic)))

(defsyntax (deffixnum-access stx)
  (syntax-case stx ()
    ((_ load store! size c-type signed?)
     (let* ((address "___CAST(char*, ___BODY_AS(___ARG1, ___tSUBTYPED)) + ___INT(___ARG2)")
            (type (stx-e #'c-type)))
       (with-syntax ((read (string-append "{ " type " v; memcpy(&v, " address ", sizeof(v)); ___RESULT = ___FIX(v); }"))
                     (write (string-append "{ " type " v = (" type ")___INT(___ARG3); memcpy(" address ", &v, sizeof(v)); ___RESULT = ___ARG3; }")))
         #'(begin
             (def (load m i)
               (checked m i size (bytes)
                 (native (##c-code read bytes i) (load-bytes bytes i size signed?))))
             (def (store! m i x)
               (checked m i size (bytes)
                 (native (##c-code write bytes i x) (store-bytes bytes i size x))))))))))

(deffixnum-access load-schar store-schar! 1 "signed char" #t)
(deffixnum-access load-uchar store-uchar! 1 "unsigned char" #f)
(deffixnum-access load-short store-short! 2 "short" #t)
(deffixnum-access load-ushort store-ushort! 2 "unsigned short" #f)
(deffixnum-access load-int store-int! 4 "int" #t)
(deffixnum-access load-uint store-uint! 4 "unsigned int" #f)

(defalias load-char load-schar)
(defalias store-char! store-schar!)
(defalias load-bool load-uchar)
(defalias store-bool! store-uchar!)

;; most are fixnums, for which two halves are enough
(defrules defwide-access ()
  ((_ load store! high signed?)
   (begin
     (def (load m i)
       (let ((lo (load-uint m i)) (hi (high m (fx+ i 4))))
         (if (and (fx< hi #x10000000) (fx>= hi #x-10000000))
           (fx+ (fxarithmetic-shift-left hi 32) lo)
           (+ (* hi #x100000000) lo))))
     (def (store! m i x)
       (checked m i 8 (bytes)
         (if (fixnum? x)
           (begin
             (store-uint! m i (fxand x #xffffffff))
             (store-int! m (fx+ i 4) (fxarithmetic-shift-right x 32))
             x)
           (store-bytes bytes i 8 x)))))))

(defwide-access load-long store-long! load-int #t)
(defwide-access load-ulong store-ulong! load-uint #f)
(defalias load-llong load-long)
(defalias store-llong! store-long!)
(defalias load-ullong load-ulong)
(defalias store-ullong! store-ulong!)

(def (load-int128 m i) (checked m i 16 (bytes) (load-bytes bytes i 16 #t)))
(def (load-uint128 m i) (checked m i 16 (bytes) (load-bytes bytes i 16 #f)))
(def (store-int128! m i x) (checked m i 16 (bytes) (store-bytes bytes i 16 x)))
(defalias store-uint128! store-int128!)

;; the pieces of a flonum are in the byte order of the machine, which is little-endian where C runs with these sizes
(def (load-float m i)
  (checked m i 4 (bytes) (u8vector-float-ref bytes i little)))
(def (store-float! m i x)
  (checked m i 4 (bytes) (begin (u8vector-float-set! bytes i x little) x)))
(def (load-double m i)
  (checked m i 8 (bytes) (u8vector-double-ref bytes i little)))
(def (store-double! m i x)
  (checked m i 8 (bytes) (begin (u8vector-double-set! bytes i x little) x)))
(defalias load-ldouble load-double)
(defalias store-ldouble! store-double!)

(def (load-pointer m i) (integer->pointer (load-ulong m i)))
(def (store-pointer! m i p) (store-ulong! m i (pointer->integer p)) p)

;; `n` bytes as an unsigned integer
(def (load-unit m i n) (checked m i n (bytes) (load-bytes bytes i n #f)))
(def (store-unit! m i n x) (checked m i n (bytes) (store-bytes bytes i n x)))

;;; blocks of memory

(def (copy! to i from j n)
  (unless (eqv? n 0)
    (checked to i n (a)
      (checked from j n (b)
        (subu8vector-move! b j (fx+ j n) a i))))
  (void))

(def (fill! m i n byte)
  (unless (eqv? n 0)
    (checked m i n (bytes)
      (subu8vector-fill! bytes i (fx+ i n) byte)))
  (void))

(def (store-literal! m i literal)
  (let (n (u8vector-length literal))
    (checked m i n (bytes)
      (subu8vector-move! literal 0 n bytes i))
    (void)))

;; for a struct as a value
(def (copied p size)
  (let (m (new-memory size))
    (copy! m 0 (memory-of p) (offset-of p) size)
    (make-pointer m 0)))

;;; for Gerbil

;; how many bytes there are before the 0
(def (string-length-of p)
  (let* ((m (memory-of p)) (start (offset-of p)) (bytes (&Memory-bytes m)) (end (u8vector-length bytes)))
    (unless (and (fixnum? start) (fx>= start 0) (fx< start end)) (bad-access m start 1))
    (let loop ((i start))
      (cond
       ((fx>= i end) (bad-access m i 1))
       ((eqv? (##u8vector-ref bytes i) 0) (fx- i start))
       (else (loop (fx1+ i)))))))

(def (pointer->bytes p n)
  (let ((m (memory-of p)) (i (offset-of p)))
    (if (eqv? n 0)
      (u8vector)
      (checked m i n (bytes) (subu8vector bytes i (fx+ i n))))))

;; the text up to the 0. If the bytes aren't UTF-8, each is a character in Latin-1
(def (pointer->string p)
  (bytes->text (pointer->bytes p (string-length-of p))))

(def (bytes->text bytes)
  (with-catch (lambda (_) (list->string (map integer->char (u8vector->list bytes))))
              (lambda () (utf8->string bytes))))

(def (string->pointer str)
  (make-pointer (make-Memory (u8vector-append (string->utf8 str) (u8vector 0)) 0) 0))

;; the pointer shares the u8vector
(def (bytes->pointer bytes)
  (make-pointer (make-Memory bytes 0) 0))

;; For a parameter that is a pointer: Gerbil can give a string or a u8vector too
(def (->pointer x)
  (cond
   ((or (not x) (pointer? x) (procedure? x)) x)
   ((string? x) (string->pointer x))
   ((u8vector? x) (bytes->pointer x))
   (else (raise-bad-argument c "a pointer, string, u8vector, procedure or #f" x))))
