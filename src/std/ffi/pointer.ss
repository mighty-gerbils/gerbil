;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; C functions, variables and values with checked arguments, and memory of C for their callers
;;;
;;; (import (c "header.h")) of :c/import makes these forms from a header.
namespace: std/ffi

(require ,(compilation-target? C))
(import (for-syntax :gerbil/expander)
        :std/error
        (only-in ./base %def-C-lambda C-ffi-macrology C-declare raise-allocation-error))
(export def-C-fun def-C-variable def-C-value def-C-values
        allocate free-pointer pointer? pointer-tags pointer-address pointer-cast
        pointer->bytes pointer->string bytes->pointer string->pointer
        make-cell cell? cell-ref cell-set!
        ;; for the code from the macros
        convert-argument convert-char real->flonum unsigned-value)

;;; the C side
;;;
;;; A pointer goes to C as the Scheme object, which `convert-argument` has checked: #f, a foreign
;;; object, or a u8vector. Nothing is allocated between here and the call, so a u8vector can't move.

(C-ffi-macrology)
(C-declare "#include <stdlib.h>" "#include <string.h>"
           "static ___SCMOBJ gerbil_c_free(void *p) { free(p); return ___FIX(___NO_ERR); }")

(begin-foreign
  (namespace ("std/ffi#" %allocate %free %address %copy-out %copy-in %string %at %tag %make-tags))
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
    (c-lambda (scheme-object) UTF-8-string "___return((char*)GERBIL_POINTER(___arg1));"))
  (define %at
    (c-lambda (unsigned-int64) (pointer "void" (void*)) "___return((void*)___arg1);"))
  (define %tag
    (c-lambda (scheme-object scheme-object) scheme-object
      "___FOREIGN_TAGS_FIELD(___arg1) = ___arg2; ___return(___arg1);"))
  (define %make-tags
    (c-lambda (scheme-object) scheme-object "___return(___EXT(___make_pair)(0, ___arg1, ___NUL));")))
(extern namespace: "std/ffi" %allocate %address %copy-out %copy-in %string %at %tag %make-tags)

;;; pointers

(def (pointer? obj) => :boolean (foreign? obj))
(def (pointer-tags (p : :foreign)) => (Maybe :list) (:- (foreign-tags p) (Maybe :list)))
(def (freed? p) (foreign-released? p))
(def (pointer-address p)
  => :integer
  (if p (:- (%address (require-pointer 'pointer-address p)) :integer) 0))

(def (star-type? tag)
  (let (str (symbol->string tag))
    (eqv? (string-ref str (fx1- (string-length str))) #\*)))

;; `p` as another type, as in C. It's a new object, so keep `p` if its memory is freed with it
(def (pointer-cast p (tag : :symbol))
  => (Maybe :foreign)
  (and p (tagged (%at (%address (require-pointer 'pointer-cast p))) tag)))

;; The garbage collector doesn't look into a foreign object, so its tags have to be an object that is never moved or freed: a
;; constant of a compiled module, or one of these. There is one for each tag, for good
(def tag-lists (make-hash-table-eq))
(def tag-lists-mutex (make-mutex 'tag-lists))

(def (permanent-tags (tag : :symbol))
  (with-lock tag-lists-mutex
    (lambda ()
      (or (hash-get tag-lists tag)
          (let* ((tag (string->symbol (symbol->string tag)))
                 (tags (%make-tags tag)))
            (when (fixnum? tags) (raise-allocation-error permanent-tags 'make_pair))
            (hash-put! tag-lists tag tags)
            tags)))))

(def (tagged p tag) => :foreign
  (:- (%tag p (permanent-tags tag)) :foreign))

;; `size` bytes, which are 0. They are freed when nothing has the pointer any more, or by free-pointer
(def (allocate (size : :fixnum) (tag : :symbol := 'void*))
  => :foreign
  (unless (fx>= size 0) (raise-bad-argument allocate "a size" size))
  (tagged (check-allocation (%allocate size)) tag))

(def (check-allocation p)
  (or p (raise-allocation-error allocate 'calloc)))

;; Only for what comes from `allocate` and the procedures here
(def (free-pointer (p : :foreign))
  => :void
  (foreign-release! p)
  (void))

(def (bytes->pointer (bytes : :u8vector) (tag : :symbol := 'void*))
  => :foreign
  (let (p (allocate (u8vector-length bytes) tag))
    (%copy-in p bytes 0 (u8vector-length bytes))
    p))

(def (string->pointer (str : :string))
  => :foreign
  (bytes->pointer (c-string 'string->pointer str) 'char*))

(def (pointer->bytes p (size : :fixnum) (offset : :fixnum := 0))
  => :u8vector
  (require-pointer 'pointer->bytes p)
  (unless (fx>= size 0) (raise-bad-argument pointer->bytes "a size" size))
  (let (bytes (make-u8vector size))
    (%copy-out p bytes offset size)
    bytes))

;; The text up to a 0, in UTF-8, from a pointer of any type
(def (pointer->string p)
  => (Maybe :string)
  (and p (:- (%string (require-pointer 'pointer->string p)) (Maybe :string))))

(def (require-pointer who p)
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
  (namespace ("std/ffi#" %long-size %size-size))
  (define %long-size ((c-lambda () int "___return(sizeof(long));")))
  (define %size-size ((c-lambda () int "___return(sizeof(void*));"))))
(extern namespace: "std/ffi" %long-size %size-size)

(def (cell-layout type)
  (case type
    ((long) (cons %long-size #t))
    ((unsigned-long) (cons %long-size #f))
    ((size_t uintptr_t) (cons %size-size #f))
    ((ssize_t ptrdiff_t intptr_t) (cons %size-size #t))
    (else (hash-get cell-types type))))

;; `type` is the name of a type, such as unsigned-long, size_t, double, or sqlite3* for a pointer
(def (make-cell (type : :symbol) (value #f))
  => Cell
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
       (else (tagged (%at address) c.type)))))
   (else
    (with ([size . signed?] (cell-layout c.type))
      (read-integer c.bytes size signed?)))))

(def (cell-set! (c : Cell) value)
  => :void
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
(def (unsigned-value n signed?)
  (if (and (< n 0) (not signed?)) (+ n 18446744073709551616) n))

;;; the forms
;;;
;;; The type of an argument, a result or a value is one of:
;;;  - a type of c-lambda, such as int, size_t or double. A char is an integer
;;;  - string: const char*, as a string
;;;  - (pointer tag ...): a foreign object with these tags, or #f for NULL
;;; and for an argument also (string tag ...), (bytes tag ...), (memory tag ...) or (object tag ...), see convert-argument.

(begin-syntax
  (def (full-name name (prefix "%"))
    (stx-identifier name (or (core-context-namespace) "ffi") "#" prefix name))

  (def (pointer-spec? spec) (stx-pair? spec))
  (def (string-spec? spec) (eq? (stx-e spec) 'string))

  (def (spec? spec)
    (or (identifier? spec)
        (and (stx-list? spec) (fx> (stx-length spec) 1) (stx-andmap identifier? spec))))
  (def (result-spec? spec)
    (and (spec? spec) (or (identifier? spec) (eq? (stx-e (stx-car spec)) 'pointer))))
  (def (argument-spec? spec)
    (and (spec? spec)
         (or (identifier? spec) (and (memq (stx-e (stx-car spec)) '(string bytes memory object pointer)) #t))))

  ;; string is short for (string char*), and only a pointer goes to (pointer tag ...)
  (def (argument-kind spec)
    (cond
     ((string-spec? spec) '(string char*))
     ((not (pointer-spec? spec)) #f)
     ((eq? (stx-e (stx-car spec)) 'pointer) (cons 'object (syntax->datum (stx-cdr spec))))
     (else (syntax->datum spec))))

  ;; the type of an argument or a result for c-lambda
  (def (argument-type spec)
    (if (argument-kind spec) 'scheme-object (number-type spec)))
  (def (result-type spec)
    (cond
     ((pointer-spec? spec) ['pointer "void" (syntax->datum (stx-cdr spec))])
     ((string-spec? spec) 'UTF-8-string)
     (else (number-type spec))))
  ;; for c-lambda, a char is a character of Scheme
  (def (number-type spec)
    (if (eq? (stx-e spec) 'char) 'int spec))

  (def (return-code spec code)
    (cond
     ((pointer-spec? spec) (string-append "___return((void*)(" code "));"))
     ((string-spec? spec) (string-append "___return((char*)(" code "));"))
     ((eq? (stx-e spec) 'void) (string-append code "; ___return;"))
     (else (string-append "___return(" code ");"))))

  ;; In parentheses, it's the function and not a macro with the same name
  (def (call-code name specs)
    (string-append
     "(" name ")("
     (string-join (map (lambda (spec i)
                         (let (arg (string-append "___arg" (number->string i)))
                           (if (argument-kind spec) (string-append "GERBIL_POINTER(" arg ")") arg)))
                       specs (iota (length specs) 1))
                  ", ")
     ")"))

  (def (c-name? str)
    (and (fx> (string-length str) 0)
         (not (char-numeric? (string-ref str 0)))
         (andmap (lambda (c) (or (char-alphabetic? c) (char-numeric? c) (eqv? c #\_))) (string->list str))))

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

;; (def-C-fun name (type ...) result ["code"])
;; (def-C-fun (name (argument : type) ...) => result ["code"])
;; The code is the name of the function in C, if that isn't the same, or the body as for c-lambda.
(defsyntax (def-C-fun stx)
  (def (generate name args specs result code)
    ;; #f means Gambit already accepts the argument as supplied. Only
    ;; introduce a Gerbil procedure if a conversion has to run before C.
    (def (conversion spec arg index)
      (with-syntax ((proc name) (arg arg) (index index))
        (cond
         ((argument-kind spec)
          => (lambda (kind+tags)
               (with-syntax (((kind . tags) kind+tags))
                 #'(convert-argument arg 'proc index 'kind 'tags))))
         ((memq (stx-e spec) '(double float)) #'(real->flonum arg))
         ((eq? (stx-e spec) 'char) #'(convert-char arg 'proc index))
         (else #f))))
    (let (conversions (map conversion specs args (iota (length args) 1)))
      (with-syntax ((proc name)
                    ((arg ...) args)
                    ((type ...) (map argument-type specs))
                    (return-type (result-type result))
                    (helpers (if (ormap argument-kind specs) #'(C-ffi-macrology) #'(begin)))
                    (body (if (c-name? code) (return-code result (call-code code specs)) code)))
        (if (ormap values conversions)
          (with-syntax ((full (full-name name))
                        (raw (car (gentemps [name])))
                        ((value ...) (map (lambda (expr arg) (or expr arg)) conversions args)))
            #'(begin
                helpers
                (%def-C-lambda raw full ((arg type) ...) return-type body)
                (def (proc arg ...) (raw value ...))))
          (with-syntax ((full (full-name name "")))
            #'(begin
                helpers
                (%def-C-lambda proc full ((arg type) ...) return-type body)))))))

  (syntax-case stx (=> :)
    ((_ (name (arg : spec) ...) => result code)
     (and (identifier? #'name) (stx-andmap identifier? #'(arg ...)) (stx-andmap argument-spec? #'(spec ...))
          (result-spec? #'result) (stx-string? #'code))
     (generate #'name #'(arg ...) #'(spec ...) #'result (stx-e #'code)))
    ((_ (name (arg : spec) ...) => result)
     (identifier? #'name)
     (with-syntax ((code (symbol->string (stx-e #'name))))
       #'(def-C-fun (name (arg : spec) ...) => result code)))
    ((_ name (spec ...) result code)
     (and (identifier? #'name) (stx-andmap argument-spec? #'(spec ...))
          (result-spec? #'result) (stx-string? #'code))
     (generate #'name (gentemps #'(spec ...)) #'(spec ...) #'result (stx-e #'code)))
    ((_ name (spec ...) result)
     (identifier? #'name)
     (with-syntax ((code (symbol->string (stx-e #'name))))
       #'(def-C-fun name (spec ...) result code)))))

;; (def-C-variable name type ["expression"]): a variable of C, which is read each time it's used
(defsyntax (def-C-variable stx)
  (syntax-case stx ()
    ((_ name type code)
     (and (identifier? #'name) (result-spec? #'type) (stx-string? #'code))
     (with-syntax ((full (full-name #'name))
                   (raw (stx-identifier #'name "%" #'name))
                   (return-type (result-type #'type))
                   (body (return-code #'type (stx-e #'code))))
       #'(begin
           (%def-C-lambda raw full () return-type body)
           (defsyntax name
             (lambda (stx)
               (syntax-case stx ()
                 (id (identifier? #'id) #'(raw))
                 ((_ arg (... ...)) #'((raw) arg (... ...)))))))))
    ((_ name type)
     (identifier? #'name)
     (with-syntax ((code (symbol->string (stx-e #'name))))
       #'(def-C-variable name type code)))))

;; (def-C-value name type ["expression"]): a value that C has when the module is loaded. The type can also be
;; integer, for one of any size and sign.
(defrules def-C-value ()
  ((_ name type) (def-C-values type name))
  ((_ name type code) (def-C-values type (name code))))

;; (def-C-values type name ... (name "expression") ...). There is one function in C for all of them, as a header can have
;; thousands.
(defsyntax (def-C-values stx)
  (def (entry x)
    (syntax-case x ()
      (name (identifier? #'name) [#'name (symbol->string (stx-e #'name))])
      ((name code) (and (identifier? #'name) (stx-string? #'code)) [#'name (stx-e #'code)])))

  (syntax-case stx ()
    ((_ type x ...)
     (and (result-spec? #'type) (not (eq? (stx-e #'type) 'void)))
     (with-syntax* (((entry ...) (map entry #'(x ...)))
                    (((name code) ...) #'(entry ...))
                    ((i ...) (iota (length #'(name ...))))
                    (value-name (table-name stx)))
       (if (eq? (stx-e #'type) 'integer)
         (with-syntax ((sign-name (table-name stx))
                       (value-code (string-append
                                    (switch #'(code ...) (lambda (c) (string-append "___return((long long)(" c "));")))
                                    "___return(0);"))
                       ;; whether the type has a sign. This doesn't evaluate the expression again: -1 gets its type
                       (sign-code (string-append
                                   (switch #'(code ...) (lambda (c) (string-append "___return((0 ? (" c ") : -1) < 0);")))
                                   "___return(0);")))
           #'(begin
               (%def-C-lambda get value-name ((index int)) long-long value-code)
               (%def-C-lambda signed-value? sign-name ((index int)) bool sign-code)
               (def name (unsigned-value (get i) (signed-value? i))) ...))
         (with-syntax ((return-type (result-type #'type))
                       (value-code (string-append
                                    (switch #'(code ...) (cut return-code #'type <>))
                                    "___return(0);")))
           #'(begin
               (%def-C-lambda get value-name ((index int)) return-type value-code)
               (def name (get i)) ...)))))))
