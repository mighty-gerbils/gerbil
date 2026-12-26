;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; what a module made from a C header needs: its macros, and memory of C for its callers
(require ,(compilation-target? C))
(import (for-syntax :gerbil/expander)
        :std/error
        (only-in :std/ffi C-declare))
(export allocate free-pointer pointer? pointer-tags pointer-address pointer-cast
        pointer->bytes pointer->string bytes->pointer string->pointer
        make-cell cell? cell-ref cell-set!
        ;; for the code from ffi.ss
        C-headers C-function C-variable C-integers C-floats C-strings C-pointers C-unbound
        convert-argument convert-char real->flonum unsigned-value
        (phi: +1 raise-unbound))

;;; the C side
;;;
;;; A pointer goes to C as the Scheme object, which `convert-argument` has checked: #f, a foreign
;;; object, or a u8vector. Nothing is allocated between here and the call, so a u8vector can't move.

(defrules C-pointer-support ()
  ((_)
   (C-declare
    #<<END-C
#ifndef GERBIL_C_POINTER
#define GERBIL_C_POINTER
#define GERBIL_POINTER(o) \
  ((o) == ___FAL ? ___CAST(void*, 0) : \
   (___HD_SUBTYPE(___SUBTYPED_HEADER(o)) == ___sFOREIGN \
    ? ___CAST(void*, ___FOREIGN_PTR_FIELD(o)) \
    : ___CAST(void*, ___BODY_AS(o, ___tSUBTYPED))))

#include <stdlib.h>
#include <string.h>
/* Text of C can be in any encoding, and a string from bytes that aren't UTF-8 would end there. So what isn't is U+FFFD,
   in a copy that is there until the next one. */
static char *gerbil_c_text(const char *text) {
  static char *copy = 0;
  const unsigned char *s = (const unsigned char *)text;
  size_t i = 0, n = 0, bad = 0;
  int pass;
  if (!text) return 0;
  for (pass = 0; pass < 2; pass++) {
    for (i = 0, n = 0; s[i];) {
      unsigned char c = s[i];
      int size = c < 0x80 ? 1 : c >= 0xc2 && c < 0xe0 ? 2 : c >= 0xe0 && c < 0xf0 ? 3 : c >= 0xf0 && c < 0xf5 ? 4 : 0, k;
      for (k = 1; k < size; k++)
        if ((s[i + k] & 0xc0) != 0x80) size = 0;
      if ((c == 0xe0 && s[i + 1] < 0xa0) || (c == 0xed && s[i + 1] >= 0xa0) ||
          (c == 0xf0 && s[i + 1] < 0x90) || (c == 0xf4 && s[i + 1] >= 0x90)) size = 0;
      if (size) {
        if (pass) memcpy(copy + n, s + i, size);
        n += size;
        i += size;
      } else {
        if (pass) memcpy(copy + n, "\xef\xbf\xbd", 3);
        n += 3;
        i++;
        bad = 1;
      }
    }
    if (pass) copy[n] = 0;
    else {
      if (!bad) return (char *)text;
      free(copy);
      if (!(copy = malloc(n + 1))) return 0;
    }
  }
  return copy;
}
#endif
END-C
    )))

(C-pointer-support)
(C-declare "#include <stdlib.h>" "#include <string.h>"
           "static ___SCMOBJ gerbil_c_free(void *p) { free(p); return ___FIX(___NO_ERR); }")

(begin-foreign
  (namespace ("c/pointer#" %allocate %free %address %copy-out %copy-in %string %at %tag))
  (define %allocate
    (c-lambda (size_t) (pointer "void" (void*) "gerbil_c_free") "___return(calloc(1, ___arg1 ? ___arg1 : 1));"))
  (define %address
    (c-lambda (scheme-object) unsigned-int64 "___return((___U64)GERBIL_POINTER(___arg1));"))
  (define %copy-out
    (c-lambda (scheme-object scheme-object size_t size_t) void
      "memcpy(GERBIL_POINTER(___arg2), (char*)GERBIL_POINTER(___arg1) + ___arg3, ___arg4); ___return;"))
  (define %copy-in
    (c-lambda (scheme-object scheme-object size_t size_t) void
      "memcpy((char*)GERBIL_POINTER(___arg1) + ___arg3, GERBIL_POINTER(___arg2), ___arg4); ___return;"))
  (define %string
    (c-lambda (scheme-object) UTF-8-string "___return(gerbil_c_text((char*)GERBIL_POINTER(___arg1)));"))
  (define %at
    (c-lambda (unsigned-int64) (pointer "void" (void*)) "___return((void*)___arg1);"))
  (define %tag
    (c-lambda (scheme-object scheme-object) scheme-object
      "___FOREIGN_TAGS_FIELD(___arg1) = ___arg2; ___return(___arg1);")))
(extern namespace: "c/pointer" %allocate %address %copy-out %copy-in %string %at %tag)

;;; pointers

(def (pointer? obj) => :boolean (foreign? obj))
(def (pointer-tags p) (foreign-tags p))
(def (freed? p) (foreign-released? p))
(def (pointer-address p) (if p (%address (check-pointer 'pointer-address p)) 0))

(def (star-type? tag)
  (let (str (symbol->string tag))
    (eqv? (string-ref str (fx1- (string-length str))) #\*)))

;; `p` as another type, as in C. It's a new object, so keep `p` if its memory is freed with it
(def (pointer-cast p (tag : :symbol))
  (and p (%tag (%at (%address (check-pointer 'pointer-cast p))) [tag])))

;; `size` bytes, which are 0. They are freed when nothing has the pointer any more, or by free-pointer
(def (allocate (size : :fixnum) (tag 'void*))
  (unless (fx>= size 0) (raise-bad-argument allocate "a size" size))
  (%tag (check-allocation (%allocate size)) [tag]))

(def (check-allocation p)
  (or p (error "there's no memory for C")))

;; Only for what comes from `allocate` and the procedures here
(def (free-pointer p)
  (foreign-release! p))

(def (bytes->pointer (bytes : :u8vector) (tag 'void*))
  (let (p (allocate (u8vector-length bytes) tag))
    (%copy-in p bytes 0 (u8vector-length bytes))
    p))

(def (string->pointer (str : :string))
  (bytes->pointer (c-string 'string->pointer str) 'char*))

(def (pointer->bytes p (size : :fixnum) (offset : :fixnum := 0))
  => :u8vector
  (check-pointer 'pointer->bytes p)
  (unless (fx>= size 0) (raise-bad-argument pointer->bytes "a size" size))
  (let (bytes (make-u8vector size))
    (%copy-out p bytes offset size)
    bytes))

;; The text up to a 0, in UTF-8, from a pointer of any type
(def (pointer->string p)
  (and p (%string (check-pointer 'pointer->string p))))

(def (check-pointer who p)
  (if (foreign? p) (check-live p)
      (raise (ContractViolation "expected a pointer" where: who irritants: [p]))))

;; not after free-pointer, when its address is 0
(def (check-live p)
  (if (freed? p) (error "this pointer was freed") p))

;;; cells: memory for one value, for what C writes through a pointer
;;;
;;; They have 16 bytes, whatever the type, so C can't write past the end because of a wrong one.
(defstruct Cell (type bytes value) final: #t)

(def (cell? obj) => :boolean (Cell? obj))

(def cell-types
  (list->hash-table-eq
   '((char . (1 . #t)) (signed-char . (1 . #t)) (unsigned-char . (1 . #f)) (short . (2 . #t)) (unsigned-short . (2 . #f))
     (int . (4 . #t)) (unsigned-int . (4 . #f)) (long-long . (8 . #t)) (unsigned-long-long . (8 . #f))
     (int8 . (1 . #t)) (uint8 . (1 . #f)) (int16 . (2 . #t)) (uint16 . (2 . #f))
     (int32 . (4 . #t)) (uint32 . (4 . #f)) (int64 . (8 . #t)) (uint64 . (8 . #f)))))

(begin-foreign
  (namespace ("c/pointer#" %long-size %size-size))
  (define %long-size ((c-lambda () int "___return(sizeof(long));")))
  (define %size-size ((c-lambda () int "___return(sizeof(void*));"))))
(extern namespace: "c/pointer" %long-size %size-size)

(def (cell-layout type)
  (case type
    ((long) (cons %long-size #t))
    ((unsigned-long) (cons %long-size #f))
    ((size_t uintptr_t) (cons %size-size #f))
    ((ssize_t ptrdiff_t intptr_t) (cons %size-size #t))
    (else (hash-get cell-types type))))

;; `type` is the name of a type, such as unsigned-long, size_t, double, or sqlite3* for a pointer
(def (make-cell (type : :symbol) (value #f))
  (unless (or (memq type '(float double)) (star-type? type) (cell-layout type))
    (raise-bad-argument make-cell "a type of C" type))
  (let (c (Cell type (make-u8vector 16 0) #f))
    (when value (cell-set! c value))
    c))

(def (cell-ref (c : Cell))
  (cond
   ((eq? c.type 'float) (##f32vector-ref c.bytes 0))
   ((eq? c.type 'double) (##f64vector-ref c.bytes 0))
   ((star-type? c.type)
    (let (address (read-integer c.bytes %size-size #f))
      (cond
       ((eqv? address 0) #f)
       ;; the same object, if C didn't change it, so that its memory stays
       ((and c.value (eqv? address (%address c.value))) c.value)
       (else (%tag (%at address) [c.type])))))
   (else
    (with ([size . signed?] (cell-layout c.type))
      (read-integer c.bytes size signed?)))))

(def (cell-set! (c : Cell) value)
  (cond
   ((eq? c.type 'float) (##f32vector-set! c.bytes 0 (real->flonum value)))
   ((eq? c.type 'double) (##f64vector-set! c.bytes 0 (real->flonum value)))
   ((star-type? c.type)
    (unless (or (not value) (foreign? value))
      (raise-bad-argument cell-set! "a pointer or #f" value))
    ;; the cell keeps the memory of the pointer alive
    (set! c.value value)
    (write-integer! c.bytes %size-size (pointer-address value)))
   (else
    (with ([size . signed?] (cell-layout c.type))
      (let (limit (expt 2 (* 8 size)))
        (unless (and (exact-integer? value)
                     (if signed? (<= (- (quotient limit 2)) value (1- (quotient limit 2))) (< -1 value limit)))
          (raise-bad-argument cell-set! "an integer of this type" c.type value))
        (write-integer! c.bytes size (modulo value limit)))))))

(def little-endian?
  (eq? (cond-expand (big-endian 'big) (else 'little)) 'little))

(def (byte-index (i : :fixnum) (size : :fixnum))
  => :fixnum
  (if little-endian? i (fx- size i 1)))

(def (read-integer (bytes : :u8vector) (size : :fixnum) signed?)
  (let loop ((i (fx1- size)) (n 0))
    (if (fx< i 0)
      (if (and signed? (>= n (expt 2 (1- (* 8 size))))) (- n (expt 2 (* 8 size))) n)
      (loop (fx1- i) (+ (* n 256) (u8vector-ref bytes (byte-index i size)))))))

(def (write-integer! (bytes : :u8vector) (size : :fixnum) value)
  (let loop ((i 0) (n value))
    (when (fx< i size)
      (u8vector-set! bytes (byte-index i size) (modulo n 256))
      (loop (fx1+ i) (quotient n 256)))))

;;; arguments

(def (c-string who (str : :string))
  => :u8vector
  (when (string-index-of-nul str)
    (raise (ContractViolation "a string for C can't have a #\\nul in it" where: who irritants: [str])))
  (##u8vector-append (string->utf8 str) '#u8(0)))

(def (string-index-of-nul (str : :string))
  (let loop ((i 0))
    (and (fx< i (string-length str))
         (or (eqv? (string-ref str i) #\nul) (loop (fx1+ i))))))

;; `kind` says what else than a pointer with one of `tags` it can be:
;;  - string: a string or a u8vector, for const char*
;;  - bytes: a u8vector, for void* and pointers to char
;;  - memory: a u8vector or a cell, for a pointer to a number or to another pointer
;;  - object: nothing, for a struct and a function
(def (convert-argument obj who index kind tags)
  (cond
   ((not obj) #f)
   ((foreign? obj)
    (if (compatible-tags? (foreign-tags obj) tags)
      (check-live obj)
      (raise-argument-error obj who index kind tags)))
   ((and (u8vector? obj) (not (eq? kind 'object))) obj)
   ((and (cell? obj) (memq kind '(memory bytes))) (Cell-bytes obj))
   ((and (string? obj) (eq? kind 'string)) (c-string who obj))
   (else (raise-argument-error obj who index kind tags))))

;; As in C, a void* is compatible with every pointer. A type can have several names, and
;; one that is the same is enough
(def (compatible-tags? has wants)
  (or (not has)
      (null? has)
      (memq 'void* wants)
      (memq 'void* has)
      (and (ormap (lambda (tag) (memq tag wants)) has) #t)))

(def (raise-argument-error obj who index kind tags)
  (raise
   (ContractViolation
    (string-append "argument " (number->string index) " has to be "
                   (case kind
                     ((string) "a string, a u8vector, ")
                     ((bytes) "a u8vector, ")
                     ((memory) "a cell, a u8vector, ")
                     (else ""))
                   "a pointer (" (symbol->string (car tags)) ") or #f")
    where: who irritants: [(if (foreign? obj) (foreign-tags obj) obj)])))

;; It has a sign or not, which depends on the machine
(def (convert-char n who index)
  (if (and (fixnum? n) (fx<= -128 n 255)) n
      (raise (ContractViolation
              (string-append "argument " (number->string index) " has to be an integer in the range of char")
              where: who irritants: [n]))))

(def (real->flonum x)
  (if (flonum? x) x
      (if (real? x) (exact->inexact x) (raise-bad-argument real->flonum "a real number" x))))

;; C returns everything as a long long
(def (unsigned-value n negative?)
  (if (and (< n 0) (not negative?)) (+ n 18446744073709551616) n))

;;; the forms in a generated module

(defsyntax (C-headers stx)
  (syntax-case stx ()
    ((_ header ...)
     (with-syntax (((line ...) (stx-map (lambda (h) (string-append "#include " (stx-e h))) #'(header ...))))
       #'(begin (C-declare line ...) (C-pointer-support))))))

(begin-syntax
  (def (raise-unbound stx name reason)
    (raise-syntax-error #f (string-append "C: " (symbol->string name) " can't be used: " reason) stx))

  (def (full-name name (prefix "%"))
    (stx-identifier name (or (core-context-namespace) "c") "#" prefix name))

  (def (pointer-spec? spec) (stx-pair? spec))

  ;; the type of an argument or a result for c-lambda
  (def (argument-type spec)
    (if (pointer-spec? spec) 'scheme-object (number-type spec)))
  (def (result-type spec)
    (if (pointer-spec? spec)
      ['pointer "void" (syntax->datum (stx-cdr spec))]
      (if (eq? (stx-e spec) 'string) 'UTF-8-string (number-type spec))))
  ;; for c-lambda, a char is a character of Scheme
  (def (number-type spec)
    (if (eq? (stx-e spec) 'char) 'int spec)))

;; (C-function name (argument ...) result "code"). An argument is a type of c-lambda, or (kind tag ...), and a result is
;; a type, string, or (pointer tag ...)
(defsyntax (C-function stx)
  (syntax-case stx ()
    ((_ name (spec ...) result code)
     (let* ((specs #'(spec ...))
            (args (gentemps specs)))
       (with-syntax* ((full (full-name #'name))
                      (raw (car (gentemps [#'name])))
                      ((arg ...) args)
                      ((type ...) (map argument-type specs))
                      (return-type (result-type #'result))
                      ((value ...)
                       (map (lambda (spec arg index)
                              (cond
                               ((pointer-spec? spec)
                                (with-syntax ((arg arg) (index index) (kind (stx-car spec)) (tags (stx-cdr spec)))
                                  #'(convert-argument arg 'name index 'kind 'tags)))
                               ((memq (stx-e spec) '(double float))
                                (with-syntax ((arg arg)) #'(real->flonum arg)))
                               ((eq? (stx-e spec) 'char)
                                (with-syntax ((arg arg) (index index)) #'(convert-char arg 'name index)))
                               (else arg)))
                            specs args (iota (length args) 1))))
         #'(begin
             (define-runtime raw full)
             (begin-foreign
               (define full (c-lambda (type ...) return-type code)))
             (def (name arg ...) (raw value ...))))))))

;; a variable of C is read each time it's used
(defsyntax (C-variable stx)
  (syntax-case stx ()
    ((_ name result code)
     (with-syntax ((full (full-name #'name))
                   (raw (stx-identifier #'name "%" #'name))
                   (return-type (result-type #'result)))
       #'(begin
           (define-runtime raw full)
           (begin-foreign
             (define full (c-lambda () return-type code)))
           (defsyntax name
             (lambda (stx)
               (syntax-case stx ()
                 (id (identifier? #'id) #'(raw))
                 ((_ arg (... ...)) #'((raw) arg (... ...)))))))))))

(begin-syntax
  ;; a C function with a case for each of the values
  (def (switch codes statement)
    (string-append
     "switch (___arg1) {\n"
     (apply string-append
       (map (lambda (code i)
              (string-append "case " (number->string i) ": " (statement (stx-e code)) "\n"))
            codes (iota (length codes))))
     "default: break; }\n"))

  ;; a new name for a function in C, in the scope of `stx`
  (def (table-name stx)
    (set! table-counter (1+ table-counter))
    (full-name (stx-car stx) (string-append "%table" (number->string table-counter) "-")))
  (def table-counter 0))

(defsyntax (C-integers stx)
  (syntax-case stx ()
    ((_ (name code) ...)
     (with-syntax ((value-name (table-name stx))
                   (sign-name (table-name stx))
                   ((i ...) (iota (length #'(name ...))))
                   (value-code (string-append
                                (switch #'(code ...) (lambda (c) (string-append "___return((long long)(" c "));")))
                                "___return(0);"))
                   (sign-code (string-append
                               (switch #'(code ...) (lambda (c) (string-append "___return((" c ") < 0);")))
                               "___return(0);")))
       #'(begin
           (define-runtime get value-name)
           (define-runtime negative-value? sign-name)
           (begin-foreign
             (define value-name (c-lambda (int) long-long value-code))
             (define sign-name (c-lambda (int) bool sign-code)))
           (def name (unsigned-value (get i) (negative-value? i))) ...)))))

(defsyntax (C-floats stx)
  (syntax-case stx ()
    ((_ (name code) ...)
     (with-syntax ((value-name (table-name stx))
                   ((i ...) (iota (length #'(name ...))))
                   (value-code (string-append
                                (switch #'(code ...) (lambda (c) (string-append "___return(" c ");")))
                                "___return(0);")))
       #'(begin
           (define-runtime get value-name)
           (begin-foreign (define value-name (c-lambda (int) double value-code)))
           (def name (get i)) ...)))))

(defsyntax (C-strings stx)
  (syntax-case stx ()
    ((_ (name code) ...)
     (with-syntax ((value-name (table-name stx))
                   ((i ...) (iota (length #'(name ...))))
                   (value-code (string-append
                                (switch #'(code ...) (lambda (c) (string-append "___return(gerbil_c_text((const char*)(" c ")));")))
                                "___return(0);")))
       #'(begin
           (define-runtime get value-name)
           (begin-foreign (define value-name (c-lambda (int) UTF-8-string value-code)))
           (def name (get i)) ...)))))

(defsyntax (C-pointers stx)
  (syntax-case stx ()
    ((_ (name tags code) ...)
     (with-syntax ((((value-name raw type c) ...)
                    (map (lambda (name tags code)
                               [(table-name stx) (car (gentemps [name]))
                                ['pointer "void" (syntax->datum tags)]
                                (string-append "___return((void*)(" (stx-e code) "));")])
                             #'(name ...) #'(tags ...) #'(code ...))))
       #'(begin
           (begin
             (define-runtime raw value-name)
             (begin-foreign (define value-name (c-lambda () type c)))
             (def name (raw))) ...)))))

;; what is in the header, but not here
(defrules C-unbound ()
  ((_ (name reason) ...)
   (begin
     (defsyntax name
       (lambda (stx) (raise-unbound stx 'name reason)))
     ...)))
