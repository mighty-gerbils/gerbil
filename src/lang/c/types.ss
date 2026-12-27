;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; the types of C while it's compiled: sizes, layout, and conversions
;;;
;;; The sizes are those of LP64, as on Linux and macOS, and the layout is the one of the System V ABI.
;;; A long double is a double here, with the size of a long double.
;;;
;;; A type is a symbol for void, bool and numbers, or one of the structs. An enum is an int or an unsigned
;;; int, as in GCC. Qualifiers don't matter for what code does, so they're gone.
(export #t)

(defstruct Ptr (to) final: #t)
;; `length` is an integer, #f for [], or the name of the variable with the size in bytes
(defstruct Arr (of length) final: #t)
;; `parameters` is a list of types, or #f for ()
(defstruct Fun (result parameters variadic?) final: #t)
;; `fields` is #f for a type that isn't complete yet
(defstruct Rec (kind tag fields size align) final: #t)
;; `bits` is the width of a bit-field, whose first bit is `shift` in the byte at `offset`. `align` is what _Alignof says, and
;; `type-align` that of its type
(defstruct Field (name type offset bits shift align type-align) final: #t)
;; what `lay-out!` makes a Field of. `align` is from `aligned` and _Alignas, or #f
(defstruct Part (name type type-align bits align packed?) final: #t)

;; (name size bits signed?)
(def integer-types
  '((bool 1 1 #f)
    (char 1 8 #t) (schar 1 8 #t) (uchar 1 8 #f)
    (short 2 16 #t) (ushort 2 16 #f)
    (int 4 32 #t) (uint 4 32 #f)
    (long 8 64 #t) (ulong 8 64 #f)
    (llong 8 64 #t) (ullong 8 64 #f)
    (int128 16 128 #t) (uint128 16 128 #f)))

(def (integer-type? t) (and (symbol? t) (assq t integer-types) #t))
(def (float-type? t) (and (memq t '(float double ldouble)) #t))
(def (number-type? t) (or (integer-type? t) (float-type? t)))
(def (scalar-type? t) (or (number-type? t) (Ptr? t)))
(def (signed-type? t) (cadddr (assq t integer-types)))
(def (type-bits t) (caddr (assq t integer-types)))

;; types whose values are always fixnums, with room for a sum
(def (small-type? t) (and (integer-type? t) (fx<= (type-bits t) 32)))

(def (align-up n align) (* align (quotient (+ n align -1) align)))

;; The size in bytes, or #f if it isn't known when this is compiled
(def (type-size t)
  (cond
   ((and (symbol? t) (assq t integer-types)) => cadr)
   ((symbol? t)
    (case t
      ((float) 4) ((double) 8) ((ldouble) 16)
      ;; as in GCC, for the arithmetic of a void*
      ((void) 1)
      ((va-list) 24)
      (else #f)))
   ((Ptr? t) 8)
   ((Fun? t) 1)
   ((Arr? t)
    (let (size (type-size (Arr-of t)))
      (and size (exact-integer? (Arr-length t)) (* size (Arr-length t)))))
   ((Rec? t) (and (Rec-fields t) (Rec-size t)))
   (else #f)))

(def (type-align t)
  (cond
   ((Arr? t) (type-align (Arr-of t)))
   ((Rec? t) (or (Rec-align t) 1))
   ((eq? t 'va-list) 8)
   (else (or (type-size t) 1))))

(def (complete-type? t)
  (cond
   ((eq? t 'void) #f)
   ((Fun? t) #f)
   (else (and (type-size t) #t))))

;; 6.7.3.2, with the layout of bit-fields in the System V ABI, and what GCC does for its attributes. `parts` is a list of Part. The
;; last one can be an array without a size. `rec-align` is from `aligned`, or #f, and `limit` from #pragma pack, or #f.
(def (lay-out! rec parts packed? rec-align limit)
  (def (limited align) (if limit (min align limit) align))
  ;; `at` is in bits
  (let loop ((rest parts) (at 0) (size 0) (align (or rec-align 1)) (fields []))
    (match rest
      ([part . rest]
       (using (part :- Part)
         (let* ((start (if (eq? (Rec-kind rec) 'union) 0 at))
                (type-bytes (or (type-size part.type) 0))
                (type-align part.type-align)
                (bits part.bits)
                (packed? (or packed? part.packed?)))
           (def (field offset shift field-align)
             (make-Field part.name part.type offset bits shift field-align type-align))
           (cond
            ((eqv? bits 0)
             ;; this isn't packed or limited
             (let (start (align-up start (* 8 (max type-align (or part.align 1)))))
               (loop rest start (max size (quotient start 8)) align fields)))
            (bits
             (let* ((integer? (and (or (not packed?) (eqv? bits 8)) (memv bits '(8 16 32 64)) (eqv? (modulo start bits) 0)))
                    (start (if part.align (align-up start (* 8 (limited part.align))) start))
                    (start (if (and (not packed?) (not limit) (not integer?) (spans? start bits type-bytes type-align))
                             (align-up start (* 8 type-align))
                             start))
                    (end (+ start bits))
                    (field-align (max (limited (max (or part.align 1) (if integer? (quotient bits 8) 1)))
                                      (cond (limit (limited type-align)) (packed? 1) (else type-align)))))
               (loop rest end (max size (quotient (+ end 7) 8)) (if part.name (max align field-align) align)
                     (if part.name (cons (field (quotient start 8) (modulo start 8) field-align) fields) fields))))
            (else
             (let* ((field-align (limited (if packed? (or part.align 1) (max type-align (or part.align 1)))))
                    (offset (align-up (quotient (+ start 7) 8) field-align))
                    (end (+ offset type-bytes)))
               (loop rest (* 8 end) (max size end) (max align field-align)
                     (cons (field offset #f field-align) fields))))))))
      (else
       (set! (Rec-fields rec) (reverse fields))
       (set! (Rec-align rec) align)
       (set! (Rec-size rec) (align-up size align))))))

;; Whether a bit-field that starts there is in more units of `align` than its type. All are if that is `aligned` to more than its
;; size, so `lay-out!` doesn't ask for one that is an `integer?`, with the width of one and right after a place for it. That one is
;; aligned as an integer too, also if its type is `aligned` to less.
(def (spans? start bits type-bytes align)
  (let (unit (* 8 align))
    (> (quotient (+ (modulo start unit) bits unit -1) unit) (quotient type-bytes align))))

;; The field, with the offset from the start of `rec`: it can be in a member without a name. Or #f
(def (find-field rec name)
  (let loop ((fields (or (Rec-fields rec) [])))
    (match fields
      ([f . rest]
       (cond
        ((eq? (Field-name f) name) f)
        ((and (not (Field-name f)) (Rec? (Field-type f)) (find-field (Field-type f) name))
         => (lambda (inner)
              (make-Field name (Field-type inner) (+ (Field-offset f) (Field-offset inner))
                          (Field-bits inner) (Field-shift inner) (Field-align inner) (Field-type-align inner))))
        (else (loop rest))))
      (else #f))))

;;; 6.3 Conversions

(def (wrap-bits n bits signed?)
  (let (n (bitwise-and n (- (expt 2 bits) 1)))
    (if (and signed? (>= n (expt 2 (- bits 1)))) (- n (expt 2 bits)) n)))

;; the value of an exact integer in this type
(def (wrap-integer n t)
  (if (eq? t 'bool)
    (if (eqv? n 0) 0 1)
    (wrap-bits n (type-bits t) (signed-type? t))))

;; whether each value of integer type `a` is one of `b` too
(def (fits? a b)
  (or (eq? a b)
      (let ((a-bits (type-bits a)) (b-bits (type-bits b)))
        (cond
         ((eq? b 'bool) #f)
         ((eq? (signed-type? a) (signed-type? b)) (<= a-bits b-bits))
         ((signed-type? b) (< a-bits b-bits))
         (else #f)))))

(def (promote t)
  (if (and (integer-type? t) (< (type-bits t) 32)) 'int t))

(def (integer-rank t)
  (case t
    ((int uint) 1) ((long ulong) 2) ((llong ullong) 3) ((int128 uint128) 4) (else 0)))

(def (unsigned-of t)
  (case t ((int) 'uint) ((long) 'ulong) ((llong) 'ullong) ((int128) 'uint128) (else t)))

;; 6.3.1.8 Usual arithmetic conversions
(def (common-type a b)
  (cond
   ((or (eq? a 'ldouble) (eq? b 'ldouble)) 'ldouble)
   ((or (eq? a 'double) (eq? b 'double)) 'double)
   ((or (eq? a 'float) (eq? b 'float)) 'float)
   (else
    (let ((a (promote a)) (b (promote b)))
      (cond
       ((eq? a b) a)
       ((eq? (signed-type? a) (signed-type? b))
        (if (>= (integer-rank a) (integer-rank b)) a b))
       (else
        (let ((s (if (signed-type? a) a b)) (u (if (signed-type? a) b a)))
          (cond
           ((>= (integer-rank u) (integer-rank s)) u)
           ((fits? u s) s)
           (else (unsigned-of s))))))))))

;; for _Generic and the like
(def (type=? a b)
  (cond
   ((eq? a b) #t)
   ((and (Ptr? a) (Ptr? b)) (type=? (Ptr-to a) (Ptr-to b)))
   ((and (Arr? a) (Arr? b))
    (and (type=? (Arr-of a) (Arr-of b))
         (or (not (Arr-length a)) (not (Arr-length b)) (eqv? (Arr-length a) (Arr-length b)))))
   ((and (Fun? a) (Fun? b))
    (and (type=? (Fun-result a) (Fun-result b))
         (let ((p (Fun-parameters a)) (q (Fun-parameters b)))
           (or (not p) (not q)
               (and (= (length p) (length q)) (andmap type=? p q)
                    (eq? (Fun-variadic? a) (Fun-variadic? b)))))))
   (else #f)))

(def (type->string t)
  (cond
   ((symbol? t)
    (case t
      ((schar) "signed char") ((uchar) "unsigned char") ((ushort) "unsigned short") ((uint) "unsigned int")
      ((ulong) "unsigned long") ((llong) "long long") ((ullong) "unsigned long long")
      ((ldouble) "long double") (else (symbol->string t))))
   ((Ptr? t) (string-append (type->string (Ptr-to t)) "*"))
   ((Arr? t) (string-append (type->string (Arr-of t)) "[]"))
   ((Fun? t) (string-append (type->string (Fun-result t)) "()"))
   ((Rec? t) (string-append (symbol->string (Rec-kind t)) " " (if (Rec-tag t) (symbol->string (Rec-tag t)) "{...}")))
   (else "?")))
