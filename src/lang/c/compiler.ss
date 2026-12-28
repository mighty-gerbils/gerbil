;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; from the structs of :std/C/parser to the code of a Gerbil module
;;;
;;; Names
;;;
;;; A name of C is the same one in Gerbil, or has a % if it was taken. The forms and procedures in the result start with c%, as the
;;; prelude exports them, and those of the C library with c%lib- . None of these can be names in C.
;;;
;;; Variables
;;;
;;; A variable is in memory if it's an array, a struct or a union, or if there's a & before it. The memory of a function is one
;;; `frame`. All others are variables of Gerbil. Gambit puts one that is assigned with set! in a box, so that is only done for a
;;; variable that is assigned within an expression. The rest, the `pure` ones, have a new binding for each assignment:
;;; `i++;` is (let ((i (+ i 1))) next).
;;;
;;; Statements
;;;
;;; As in :javascript/compiler, there are no continuations. A statement is compiled together with `next`, the code for what comes
;;; after it, in tail position. It's a procedure that makes the code, and is called once, after the statement was compiled, as
;;; that is the order of the declarations. Or it's the code itself, which is small and can be there more than once: the call of a
;;; procedure with the pure variables that the statement assigns. So a loop, what is after an `if` with two ways to it,
;;; and a label are procedures, and `goto` is a call.
(import :std/error
        (only-in :gerbil/expander raise-syntax-error)
        (only-in :gerbil/expander/ast make-AST)
        (only-in :std/list/list append-map)
        (only-in :std/text/parser/base location location-port location-line location-col)
        :std/C/parser
        ./types
        ./common)
(export compile-module check-attributes at-location c-source-path)

;;; errors and places

;; the path of the file with #lang, for tokens before the first line marker
(def c-source-path (make-parameter #f))

(def (at-location loc code)
  (using (loc :- location)
    (let (path (or (and (string? loc.port) loc.port) (c-source-path)))
      (if path
        (make-AST code (##make-locat (##path->container path) (##make-filepos (max loc.line 0) loc.col 0) #f))
        code))))
(def (at node code)
  (at-location (Node-start node) code))

(def (fail node message (what 'C))
  (raise-syntax-error #f message (at node what)))
(def (unsupported node what)
  (fail node (string-append what " isn't supported") (string->symbol (car (string-split what #\space)))))

(def (append-map* f . lists) (apply append (apply map f lists)))

;;; walking a tree

(def (children x)
  (cond
   ((Node? x) (cdddr (struct->list x)))
   ((CType? x) (cdr (struct->list x)))
   ((pair? x) [(car x) (cdr x)])
   (else [])))
;; calls `visit` for each node. It returns whether to go on to what is in there
(def (walk visit x)
  (cond
   ((Node? x) (when (visit x) (for-each (cut walk visit <>) (children x))))
   ((or (CType? x) (pair? x)) (for-each (cut walk visit <>) (children x)))
   (else (void))))

(def (strip x) (if (Parenthesized? x) (strip (Parenthesized-expression x)) x))

;; If `x` assigns a variable: its name. That's for = and the like, ++ and --
(def (assigned-name x)
  (let (target (cond
                ((Assignment? x) (strip (Assignment-target x)))
                ((Postfix? x) (strip (Postfix-argument x)))
                ((and (Unary? x) (memq (Unary-operator x) '(++ --))) (strip (Unary-argument x)))
                (else #f)))
    (and (Identifier? target) (Identifier-name target))))

;; the names of variables that a statement assigns, more than once if they are
(def assigned-cache (make-parameter #f))
(def (assigned-names x)
  (or (hash-get (assigned-cache) x)
      (let (names (make-hash-table-eq))
        (walk (lambda (node)
                (let (name (assigned-name node))
                  (when name (hash-put! names name #t)))
                #t)
              x)
        (let (result (map car (hash->list names)))
          (hash-put! (assigned-cache) x result)
          result))))

;;; what is known where some code is

;; `kind` is
;;   typedef               `value` is nothing
;;   constant              of an enum; the value
;;   function              `code` is what to call. `value` is defined, library or external
;;   pure, set             a variable of Gerbil: see the top
;;   memory                `code` is a variable with a Memory, and `value` the offset
;;   value                 `code` is the value of something that can't be assigned
;;   external              `code` is a pointer
(defstruct Binding (kind name type code value) final: #t)

;; `alignments` is #f, or a table of names whose alignment isn't that of their type: the values are pairs of what the type in
;; the declaration has, as an `aligned` typedef does, and what _Alignof says
(defstruct Scope (names tags parent alignments) final: #t)
(def (new-scope parent) (make-Scope (make-hash-table-eq) (make-hash-table-eq) parent #f))

(def (lookup name sc)
  (and sc (or (hash-get (Scope-names sc) name) (lookup name (Scope-parent sc)))))
(def (lookup-tag name sc)
  (and sc (or (hash-get (Scope-tags sc) name) (lookup-tag name (Scope-parent sc)))))
(def (bind! sc name binding)
  (hash-put! (Scope-names sc) name binding)
  binding)

(def (lookup-alignment name sc)
  (and sc
       (if (hash-key? (Scope-names sc) name)
         (and (Scope-alignments sc) (hash-get (Scope-alignments sc) name))
         (lookup-alignment name (Scope-parent sc)))))
(def (set-alignment! sc name alignment)
  (unless (Scope-alignments sc) (set! (Scope-alignments sc) (make-hash-table-eq)))
  (hash-put! (Scope-alignments sc) name alignment))

;; the function that is being compiled. `size` is that of the frame. `impure` are the names that are assigned within expressions, and
;; `addressed` those with a & before them. `used` are the names of Gerbil variables.
(defstruct Fn (name result size impure addressed used variadic?) final: #t)
(def current-fn (make-parameter #f))

;; the module. `out` are the forms, last first. `literals` are the variables for strings, by their bytes. `resolved` are the types that a
;; struct { ... } or enum { ... } in the tree became. `functions` are the definitions by name, until they're compiled, and `queue` the
;; static ones that are used
(defstruct Unit (memory forms initial literals resolved functions queue) final: #t)
(def current-unit (make-parameter #f))
(defrule (push! unit slot x) (let (u unit) (slot-set! u 'slot (cons x (slot-ref u 'slot)))))
(def (emit-memory! form) (push! (current-unit) memory form))
(def (emit-form! form) (push! (current-unit) forms form))
(def (emit-initial! form) (push! (current-unit) initial form))

(def counter 0)
(def (fresh prefix)
  (set! counter (1+ counter))
  (string->symbol (string-append "%" prefix (number->string counter))))
(def (join-name . parts)
  (string->symbol (apply string-append (map (lambda (x) (if (symbol? x) (symbol->string x) x)) parts))))

;; what `break`, `continue`, `goto` and `return` are. `labels` is a list of (name . code). `last` is #f, or for ({ ... }) a procedure that
;; takes its last expression
(defstruct Flow (break continue labels return last) final: #t)
(defrule (flow-with flow (slot value) ...)
  (let (new (##structure-copy flow))
    (slot-set! new 'slot value) ...
    new))

;;; types

(def (resolve t sc)
  (cond
   ((VoidType? t) 'void)
   ((BoolType? t) 'bool)
   ((IntegerType? t)
    (let (unsigned? (eq? (IntegerType-sign t) 'unsigned))
      (case (IntegerType-kind t)
        ((char) (case (IntegerType-sign t) ((signed) 'schar) ((unsigned) 'uchar) (else 'char)))
        ((short) (if unsigned? 'ushort 'short))
        ((int) (if unsigned? 'uint 'int))
        ((long) (if unsigned? 'ulong 'long))
        ((long-long) (if unsigned? 'ullong 'llong))
        ((int128) (if unsigned? 'uint128 'int128)))))
   ((FloatingType? t)
    (if (FloatingType-complex? t)
      'complex
      (case (FloatingType-kind t)
        ((float _Float32) 'float)
        ((double _Float64 _Float32x) 'double)
        ((long-double _Float64x) 'ldouble)
        (else (FloatingType-kind t)))))
   ((PointerType? t) (make-Ptr (resolve (PointerType-to t) sc)))
   ((ArrayType? t)
    (let ((of (resolve (ArrayType-of t) sc)) (size (ArrayType-size t)))
      (make-Arr of
                (cond
                 ((Node? size)
                  (let (e (rv size sc))
                    ;; the length of the others is computed at the declaration
                    (if (exact-integer? (E-const e)) (E-const e) size)))
                 (else #f)))))
   ((FunctionType? t)
    (make-Fun (resolve (FunctionType-result t) sc)
              (and (FunctionType-parameters t)
                   (map (lambda (p) (resolve-parameter (Parameter-type p) sc)) (FunctionType-parameters t)))
              (FunctionType-variadic? t)))
   ((RecordType? t) (resolve-record t sc))
   ((EnumType? t) (resolve-enum t sc))
   ((NamedType? t)
    (let (b (lookup (NamedType-name t) sc))
      (cond
       ((and b (eq? (Binding-kind b) 'typedef)) (Binding-type b))
       ((eq? (NamedType-name t) '__builtin_va_list) 'va-list)
       (else (error "a type isn't known" (NamedType-name t))))))
   ((TypeofType? t)
    (let (of (TypeofType-of t))
      (if (CType? of) (resolve of sc) (type-of of sc))))
   (else (error "auto needs an initializer"))))

;; 6.7.7.4: an array is “adjusted” to a pointer, so its length doesn't matter
(def (resolve-parameter t sc)
  (if (ArrayType? t)
    (make-Ptr (resolve (ArrayType-of t) sc))
    (parameter-type (resolve t sc))))
(def (parameter-type t)
  (cond ((Arr? t) (make-Ptr (Arr-of t))) ((Fun? t) (make-Ptr t)) (else t)))

(def (resolve-record t sc)
  (let ((tag (RecordType-tag t)) (members (RecordType-members t)) (resolved (Unit-resolved (current-unit))))
    (cond
     ((not members)
      (or (lookup-tag tag sc)
          (let (rec (make-Rec (RecordType-kind t) tag #f #f #f))
            (hash-put! (Scope-tags sc) tag rec)
            rec)))
     ((hash-get resolved (if (pair? members) members t)))
     (else
      (let* ((known (and tag (hash-get (Scope-tags sc) tag)))
             (rec (if (and (Rec? known) (not (Rec-fields known))) known (make-Rec (RecordType-kind t) tag #f #f #f))))
        (hash-put! resolved (if (pair? members) members t) rec)
        (when tag (hash-put! (Scope-tags sc) tag rec))
        (let (attributes (RecordType-attributes t))
          (lay-out! rec (map (cut record-part <> sc) members)
                    (packed? attributes) (last-alignment attributes sc) (pack-limit attributes)))
        rec)))))

(def (record-part m sc)
  (let* ((attributes (Member-attributes m))
         (type (resolve (Member-type m) sc))
         (type-align (ctype-alignment (Member-type m) sc))
         (bits (and (Member-bits m) (constant-integer (Member-bits m) sc)))
         (align (declared-alignment attributes type-align sc)))
    (when bits
      (let (a (find (lambda (a) (eq? (Attribute-name a) '_Alignas)) attributes))
        (when a (unsupported a "`_Alignas` for a bit-field"))))
    (if (or (complete-type? type) (and (Arr? type) (not (Arr-length type))))
      (make-Part (Member-name m) type type-align bits align (packed? attributes))
      ;; a struct in a header that nothing uses can have such a member
      (make-Part (Member-name m) (make-Arr 'char 0) 1 bits align #f))))

;;; packed, aligned and _Alignas. These are as in GCC: for a struct and a typedef the last `aligned` counts, and for a variable or a
;;; member the largest. `aligned` in a typedef is that of the typedef only: it can also be less than that of the type, and doesn't
;;; change the size.

(def (packed? attributes)
  (ormap (lambda (a) (eq? (Attribute-name a) 'packed)) attributes))

(def (pack-limit attributes)
  (let (a (find (lambda (a) (eq? (Attribute-name a) 'pack)) attributes))
    (and a
         (let (n (Attribute-argument a))
           (cond
            ((not (exact-integer? n)) (unsupported a (string-append "`#pragma pack` with `" n "`")))
            ;; GCC ignores others
            ((memv n '(1 2 4 8 16)) n)
            (else (fail a "the number of `#pragma pack` has to be 1, 2, 4, 8 or 16")))))))

;; the integer, or #f for _Alignas(0)
(def (attribute-alignment a sc)
  (let* ((x (Attribute-argument a)) (standard? (eq? (Attribute-name a) '_Alignas))
         (n (cond
             ;; the largest one that any type needs
             ((not x) 16)
             ((CType? x) (ctype-alignment x sc))
             (else (constant-integer x sc)))))
    (cond
     ((and standard? (eqv? n 0)) #f)
     ((and (> n 0) (eqv? (bitwise-and n (1- n)) 0) (<= n (expt 2 28))) n)
     (else (fail a "an alignment has to be a power of 2, up to 2^28" n)))))

(def (alignments name attributes sc)
  (filter-map (lambda (a) (and (eq? (Attribute-name a) name) (attribute-alignment a sc))) attributes))

(def (last-alignment attributes sc)
  (let (all (alignments 'aligned attributes sc))
    (and (pair? all) (last all))))

;; for a variable or a member, or #f
(def (declared-alignment attributes type-align sc)
  (let ((aligned (alignments 'aligned attributes sc)) (standard (alignments '_Alignas attributes sc)))
    (when (and (pair? standard) (< (apply max standard) type-align))
      (fail (find (lambda (a) (eq? (Attribute-name a) '_Alignas)) attributes) "`_Alignas` can't be less than what the type has"))
    (let (all (append aligned standard))
      (and (pair? all) (apply max all)))))

;; of a type in the tree, which can have the name of a typedef with another alignment
(def (ctype-alignment t sc)
  (cond
   ((NamedType? t)
    (cond ((lookup-alignment (NamedType-name t) sc) => car) (else (type-align (resolve t sc)))))
   ((ArrayType? t) (ctype-alignment (ArrayType-of t) sc))
   ((PointerType? t) 8)
   ((TypeofType? t)
    (let (of (TypeofType-of t))
      (if (CType? of) (ctype-alignment of sc) (car (expression-alignments of sc)))))
   (else (type-align (resolve t sc)))))

;; a pair, as in a Scope
(def (expression-alignments x sc)
  (let (x (strip x))
    (or (and (Identifier? x) (lookup-alignment (Identifier-name x) sc))
        (and (MemberAccess? x)
             (let* ((object (type-of (MemberAccess-object x) sc)) (rec (if (Ptr? object) (Ptr-to object) object))
                    (f (and (Rec? rec) (find-field rec (MemberAccess-name x)))))
               (and f (cons (Field-type-align f) (Field-align f)))))
        (let (align (if (CompoundLiteral? x) (ctype-alignment (CompoundLiteral-type x) sc) (type-align (type-of x sc))))
          (cons align align)))))

;; Puts the alignment of what `d` declares in the scope, if it isn't that of the type
(def (note-alignment! d type sc)
  (let* ((name (Declaration-name d)) (attributes (Declaration-attributes d)) (natural (type-align type))
         (of-type (if (AutoType? (Declaration-type d)) natural (ctype-alignment (Declaration-type d) sc))))
    (cond
     ((storage? d 'typedef)
      (let (a (find (lambda (a) (eq? (Attribute-name a) '_Alignas)) attributes))
        (when a (fail a "`_Alignas` can't be in a typedef")))
      (let (align (or (last-alignment attributes sc) of-type))
        (unless (eqv? align natural) (set-alignment! sc name (cons align align)))))
     (else
      (let* ((align (or (declared-alignment attributes of-type sc) of-type))
             ;; from a declaration before this one
             (known (and (or (eq? sc (global-scope)) (storage? d 'extern)) (Scope-alignments (global-scope))
                         (hash-get (Scope-alignments (global-scope)) name)))
             (align (if known (max align (cdr known)) align)))
        (when (> align 65536)
          (fail d "a variable can't have an alignment of more than 65536" align))
        (unless (and (eqv? align natural) (eqv? of-type natural))
          (set-alignment! sc name (cons of-type align))))))))

;; for one that was declared in this scope
(def (alignment-of-variable name type sc)
  (let (known (and (Scope-alignments sc) (hash-get (Scope-alignments sc) name)))
    (if known (cdr known) (type-align type))))

;; `found` is what the lexer Found. What isn't in the tree is where it isn't supported. Those with other names are only errors
;; in the file itself, as headers have them for what a program doesn't use.
(def (check-attributes unit found)
  (when (pair? found)
    (let (used (make-hash-table-eq))
      (walk (lambda (node)
              (when (Attribute? node) (hash-put! used (Node-start node) #t))
              #t)
            (TranslationUnit-declarations unit))
      (for-each
        (lambda (f)
          (let ((name (Found-name f)) (start (Found-start f)))
            (def (wrong message)
              (raise-syntax-error #f (string-append "`" (symbol->string name) "` " message) (at-location start name)))
            (cond
             ((hash-key? used start))
             ((memq name '(packed aligned _Alignas)) (wrong "isn't supported here"))
             ((equal? (location-port start) (c-source-path)) (wrong "isn't supported")))))
        (reverse found)))))

(def (resolve-enum t sc)
  (let ((tag (EnumType-tag t)) (enumerators (EnumType-enumerators t)) (resolved (Unit-resolved (current-unit))))
    (cond
     ((not enumerators) (or (lookup-tag tag sc) 'uint))
     ((hash-get resolved enumerators))
     (else
      (let loop ((rest enumerators) (next 0) (low 0) (high 0))
        (match rest
          ([e . rest]
           (let* ((n (if (Enumerator-value e) (constant-integer (Enumerator-value e) sc) next))
                  (type (cond ((eqv? n (wrap-integer n 'int)) 'int) ((eqv? n (wrap-integer n 'uint)) 'uint) (else 'long))))
             (bind! sc (Enumerator-name e) (make-Binding 'constant (Enumerator-name e) type n n))
             (loop rest (1+ n) (min low n) (max high n))))
          (else
           (let (type (if (packed? (EnumType-attributes t))
                        (find (lambda (type) (and (eqv? low (wrap-integer low type)) (eqv? high (wrap-integer high type))))
                              (if (< low 0) '(schar short int long) '(uchar ushort uint ulong)))
                        (cond ((and (>= low 0) (<= high #xffffffff)) 'uint) ((<= high #x7fffffff) 'int) ((< low 0) 'long) (else 'ulong))))
             (let (a (find (lambda (a) (eq? (Attribute-name a) 'aligned)) (EnumType-attributes t)))
               (when a (unsupported a "`aligned` for an enum")))
             (hash-put! resolved enumerators type)
             (when tag (hash-put! (Scope-tags sc) tag type))
             type))))))))

(def (constant-integer x sc)
  (let (n (E-const (rv x sc)))
    (if (exact-integer? n) n (fail x "this has to be a constant integer"))))

(def (size-of t node)
  (or (type-size t) (fail node (string-append "the size of " (type->string t) " isn't known"))))

;;; the value of an expression

;; `const` is the value if it's known now: an integer, a flonum, or 0 for NULL
(defstruct E (code type const) final: #t)

(def (constant n type) (make-E n type n))
(def (integer-constant n type) (constant (wrap-integer n type) type))
(def (E* code type) (make-E code type #f))

(def (load-name prefix type suffix)
  (join-name prefix (cond ((Ptr? type) "pointer") (else type)) suffix))

(def (convert e to node)
  (let ((from (E-type e)) (code (E-code e)) (n (E-const e)))
    (cond
     ((eq? from to) e)
     ((eq? to 'void) (E* code 'void))
     ((integer-type? to)
      (cond
       ((exact-integer? n) (integer-constant n to))
       ((flonum? n)
        (if (eq? to 'bool) (constant (if (= n 0.) 0 1) 'bool)
            (if (and (= n n) (< (abs n) 1e40)) (integer-constant (inexact->exact (truncate n)) to) (convert (E* code from) to node))))
       ((eq? to 'bool) (E* (as-bool (test-of e node)) 'bool))
       ((integer-type? from)
        (E* (cond
             ((or (fits? from to) (match code (['c%bool _] #t) (else #f))) code)
             ((or (small-type? from) (not (small-type? to))) [(join-name "c%wrap-" to) code])
             (else [(join-name "c%wrap-" to) ['c%low-bits code]]))
            to))
       ((float-type? from)
        (E* [(join-name "c%wrap-" to) (if (small-type? to) ['c%low-bits ['c%float->integer code]] ['c%float->integer code])] to))
       ((Ptr? from)
        (E* (if (small-type? to)
              [(join-name "c%wrap-" to) ['c%low-bits ['c%pointer->integer code]]]
              ['c%pointer->integer code])
            to))
       (else (cannot-convert from to node))))
     ((float-type? to)
      (cond
       ((exact-integer? n) (let (x (exact->inexact n)) (constant (if (eq? to 'float) (nearest-float x) x) to)))
       ((flonum? n) (constant (if (eq? to 'float) (nearest-float n) n) to))
       ((float-type? from) (E* (if (eq? to 'float) ['c%->f32 code] code) to))
       ((integer-type? from)
        (let (x (if (small-type? from) ['c%small->float code] ['c%integer->float code]))
          (E* (if (and (eq? to 'float) (> (type-bits from) 24)) ['c%->f32 x] x) to)))
       (else (cannot-convert from to node))))
     ((Ptr? to)
      (cond
       ((Ptr? from) (make-E code to n))
       ((eqv? n 0) (make-E #f to 0))
       ((integer-type? from) (E* ['c%integer->pointer code] to))
       (else (cannot-convert from to node))))
     ((and (Rec? from) (Rec? to) (eq? (Rec-kind from) (Rec-kind to)) (eq? (Rec-tag from) (Rec-tag to))) e)
     (else (cannot-convert from to node)))))

(def (cannot-convert from to node)
  (fail node (string-append "can't convert " (type->string from) " to " (type->string to))))

;; for an argument without a parameter
(def (convert-default e node)
  (let (t (E-type e))
    (cond ((eq? t 'float) (convert e 'double node)) ((integer-type? t) (convert e (promote t) node)) (else e))))

;; code of a boolean of Gerbil
(def (test-of e node)
  (let ((t (E-type e)) (n (E-const e)))
    (cond
     (n (not (= n 0)))
     ((integer-type? t)
      (match (E-code e)
        (['c%bool test] test)
        (code ['c%nonzero? code])))
     ((float-type? t) ['c%float-nonzero? (E-code e)])
     ((Ptr? t) (E-code e))
     (else (fail node (string-append "this can't be a condition, as it's " (type->string t)))))))
(def (test x sc) (test-of (rv x sc) x))
(def (as-bool test)
  (case test ((#t) 1) ((#f) 0) (else ['c%bool test])))
(def (boolean test)
  (if (boolean? test) (constant (if test 1 0) 'int) (E* ['c%bool test] 'int)))
(def (negated test)
  (match test
    ((? boolean?) (not test))
    (['c%not x] x)
    (else ['c%not test])))

(def (sequence . codes)
  (let (codes (append-map (lambda (code) (match code (['c%begin . rest] rest) (['c%void] []) (else [code]))) codes))
    (match codes
      ([] '(c%void))
      ([code] code)
      (else ['c%begin codes ...]))))
;; `effect` and then the value
(def (then effect value)
  (match value
    (['c%begin . rest] ['c%begin effect rest ...])
    (else ['c%begin effect value])))

;;; things in memory, and variables

(defstruct Var (name type) final: #t)
;; At `base`, plus the code `index`, or #f, and the integer `at`. `base` is a variable: with a Memory if `memory?`, and with a pointer
;; otherwise. `bindings` are around the code that uses it.
(defstruct Mem (bindings memory? base index at type bits shift) final: #t)

(def (offset+ a b)
  (cond
   ((eqv? a 0) b)
   ((eqv? b 0) a)
   ((and (number? a) (number? b)) (+ a b))
   ((number? a) (offset+ b a))
   (else
    (match a
      (['c%offset+ x (? number? n)]
       (if (number? b) (offset+ x (+ n b)) ['c%offset+ ['c%offset+ x b] n]))
      (else ['c%offset+ a b])))))
(def (offset* code size)
  (cond ((number? code) (* code size)) ((eqv? size 1) code) (else ['c%offset* code size])))
(def (split-offset o)
  (match o
    ((? number?) (values #f o))
    (['c%offset+ x (? number? n)] (values x n))
    (else (values o 0))))

(def (pointer+ p n)
  (cond
   ((eqv? n 0) p)
   (else
    (match p
      (['c%make-pointer m o] ['c%make-pointer m (offset+ o n)])
      (['c%pointer+ q o] ['c%pointer+ q (offset+ o n)])
      (else ['c%pointer+ p n])))))

;; what the pointer in `code` is to
(def (dereference code type)
  (match code
    (['c%make-pointer m o]
     (let ((values index at) (split-offset o)) (make-Mem [] #t m index at type #f #f)))
    (['c%pointer+ q o]
     (let (((values index at) (split-offset o))
           (inner (dereference q type)))
       (make-Mem (Mem-bindings inner) #f (Mem-base inner) index at type #f #f)))
    ((? symbol?) (make-Mem [] #f code #f 0 type #f #f))
    (else
     (let (p (fresh "p")) (make-Mem [[p code]] #f p #f 0 type #f #f)))))

(def (mem-memory m) (if (Mem-memory? m) (Mem-base m) ['c%pm (Mem-base m)]))
(def (mem-offset m)
  (let (o (offset+ (or (Mem-index m) 0) (Mem-at m)))
    (if (Mem-memory? m) o (offset+ ['c%po (Mem-base m)] o))))
(def (with-bindings m code)
  (if (null? (Mem-bindings m)) code ['c%let* (Mem-bindings m) code]))
(def (mem-address m)
  (let (o (offset+ (or (Mem-index m) 0) (Mem-at m)))
    (with-bindings m (if (Mem-memory? m) ['c%make-pointer (Mem-base m) o] (pointer+ (Mem-base m) o)))))

(def (address lv node)
  (cond
   ((Var? lv) (fail node "there's no address of this variable"))
   ((Mem-bits lv) (fail node "a bit-field has no address"))
   (else (E* (mem-address lv) (make-Ptr (Mem-type lv))))))

(def (field-of m f)
  (make-Mem (Mem-bindings m) (Mem-memory? m) (Mem-base m) (Mem-index m) (+ (Mem-at m) (Field-offset f))
            (Field-type f) (Field-bits f) (Field-shift f)))

;; the code that is in there twice, for an assignment that also reads
(def (stable m)
  (if (or (Var? m) (not (pair? (Mem-index m)))) m
      (let (i (fresh "i"))
        (make-Mem (append (Mem-bindings m) [[i (Mem-index m)]]) (Mem-memory? m) (Mem-base m) i (Mem-at m)
                  (Mem-type m) (Mem-bits m) (Mem-shift m)))))

(def (check-in-memory type node)
  (unless (or (scalar-type? type))
    (unsupported node (string-append "`" (type->string type) "` in memory"))))

;; the value, without the bindings
(def (load-code m node)
  (let (type (Mem-type m))
    (check-in-memory type node)
    (if (Mem-bits m)
      ['c%extract (load-unit-code m) (Mem-bits m) (Mem-shift m) (signed-type? type)]
      [(load-name "c%load-" type "") (mem-memory m) (mem-offset m)])))

;; A bit-field is read and written with the bytes that it's in, and no others: a packed struct can end after them
(def (unit-size bits shift) (quotient (+ bits shift 7) 8))
(def (unit-type size)
  (case size ((1) 'uchar) ((2) 'ushort) ((4) 'uint) ((8) 'ulong) (else #f)))
(def (load-unit-code m)
  (let* ((size (unit-size (Mem-bits m) (Mem-shift m))) (type (unit-type size)))
    (if type
      [(load-name "c%load-" type "") (mem-memory m) (mem-offset m)]
      ['c%load-unit (mem-memory m) (mem-offset m) size])))
(def (store-unit-code m code)
  (let* ((size (unit-size (Mem-bits m) (Mem-shift m))) (type (unit-type size)))
    (if type
      [(load-name "c%store-" type "!") (mem-memory m) (mem-offset m) code]
      ['c%store-unit! (mem-memory m) (mem-offset m) size code])))

(def (load lv node)
  (if (Var? lv)
    (E* (Var-name lv) (Var-type lv))
    (let (type (Mem-type lv))
      (cond
       ((Arr? type) (E* (mem-address lv) (make-Ptr (Arr-of type))))
       ((Rec? type) (E* (mem-address lv) type))
       ((Fun? type) (E* (mem-address lv) (make-Ptr type)))
       ((eq? type 'void) (E* (mem-address lv) 'void))
       (else (E* (with-bindings lv (load-code lv node)) (value-type lv)))))))

;; 6.3.1.1: an int has all values of a small bit-field, so that's what it becomes, also if it's unsigned
(def (value-type m)
  (let ((type (Mem-type m)) (bits (Mem-bits m)))
    (if (and bits (< bits 32) (not (eq? type 'bool))) 'int type)))

(def (lv-type lv) (if (Var? lv) (Var-type lv) (Mem-type lv)))

;; code that stores `code`, a value of the type of `m`, without the bindings. Its value is what was stored
(def (store-code m code node)
  (let (type (Mem-type m))
    (cond
     ((Rec? type)
      (let (p (fresh "p"))
        `(c%let ((,p ,code))
           (c%copy! ,(mem-memory m) ,(mem-offset m) (c%pm ,p) (c%po ,p) ,(size-of type node)))))
     (else
      (check-in-memory type node)
      (if (Mem-bits m)
        (let (v (fresh "v"))
          `(c%let ((,v ,code))
             ,(store-unit-code m `(c%insert ,(load-unit-code m) ,v ,(Mem-bits m) ,(Mem-shift m)))
             ,(if (eq? type 'bool) v `(c%extract ,v ,(Mem-bits m) 0 ,(signed-type? type)))))
        [(load-name "c%store-" type "!") (mem-memory m) (mem-offset m) code])))))

;; An assignment, for its value
(def (store lv e node)
  (let* ((type (lv-type lv)) (code (E-code (convert e type node))))
    (cond
     ((Var? lv) (E* ['c%begin ['c%set! (Var-name lv) code] (Var-name lv)] type))
     ((Rec? type) (E* (with-bindings lv (sequence (store-code lv code node) (mem-address (without-bindings lv)))) type))
     ((Arr? type) (fail node "an array can't be assigned"))
     (else (E* (with-bindings lv (store-code lv code node)) (value-type lv))))))
(def (without-bindings m)
  (make-Mem [] (Mem-memory? m) (Mem-base m) (Mem-index m) (Mem-at m) (Mem-type m) (Mem-bits m) (Mem-shift m)))

;;; expressions that are the place of something

(def (place? x)
  (or (Subscript? x) (MemberAccess? x) (StringLiteral? x) (CompoundLiteral? x)
      (and (Unary? x) (eq? (Unary-operator x) '*))
      (and (Parenthesized? x) (place? (Parenthesized-expression x)))))

(def (binding-of x sc)
  (let (name (Identifier-name x))
    (or (lookup name sc)
        (fail x "this name isn't declared" name))))

(def (place x sc)
  (cond
   ((Parenthesized? x) (place (Parenthesized-expression x) sc))
   ((Identifier? x)
    (let (b (binding-of x sc))
      (case (Binding-kind b)
        ((pure set) (make-Var (Binding-code b) (Binding-type b)))
        ((memory) (make-Mem [] #t (Binding-code b) #f (Binding-value b) (Binding-type b) #f #f))
        ((external) (dereference (Binding-code b) (Binding-type b)))
        (else (fail x "this isn't a variable" (Identifier-name x))))))
   ((Unary? x)
    (let (e (rv (Unary-argument x) sc))
      (unless (and (eq? (Unary-operator x) '*) (Ptr? (E-type e))) (fail x "this isn't a pointer"))
      (dereference (E-code e) (Ptr-to (E-type e)))))
   ((Subscript? x)
    (let (e (add (rv (Subscript-array x) sc) (rv (Subscript-index x) sc) x))
      (unless (Ptr? (E-type e)) (fail x "this isn't an array or a pointer"))
      (dereference (E-code e) (Ptr-to (E-type e)))))
   ((MemberAccess? x)
    (let* ((object (MemberAccess-object x))
           (m (if (or (MemberAccess-arrow? x) (not (or (place? object) (Identifier? (strip object)))))
                (let (e (rv object sc))
                  (dereference (E-code e) (if (Ptr? (E-type e)) (Ptr-to (E-type e)) (E-type e))))
                (place object sc)))
           (rec (lv-type m)))
      (unless (Rec? rec) (fail x "this isn't a struct or a union" (MemberAccess-name x)))
      (unless (Rec-fields rec) (fail x "this struct isn't complete" (MemberAccess-name x)))
      (let (f (find-field rec (MemberAccess-name x)))
        (unless f (fail x (string-append "there's no such member in " (type->string rec)) (MemberAccess-name x)))
        (field-of m f))))
   ((StringLiteral? x)
    (let ((values bytes of n) (literal-bytes x))
      (make-Mem [] #t (literal-variable bytes) #f 0 (make-Arr of n) #f #f)))
   ((CompoundLiteral? x)
    (let* ((type (resolve (CompoundLiteral-type x) sc)) (value (CompoundLiteral-initializer x)))
      (let* (((values type image stores) (initializer-parts type value sc x))
             (m (if (current-fn)
                  (make-Mem [] #t 'frame% #f (allocate-slot! type (ctype-alignment (CompoundLiteral-type x) sc) x) type #f #f)
                  (let (name (fresh "literal"))
                    (emit-memory! `(c%def ,name (c%new-memory ,(size-of type x))))
                    (make-Mem [] #t name #f 0 type #f #f))))
             (code (fill-code m type image stores x)))
        (if (current-fn)
          (let (p (fresh "p"))
            (make-Mem [[p (then code (mem-address m))]] #f p #f 0 type #f #f))
          (begin (emit-initial! code) m)))))
   ((or (Assignment? x) (Conditional? x) (Call? x))
    (let (e (rv x sc))
      (if (Rec? (E-type e)) (dereference (E-code e) (E-type e)) (fail x "this can't be assigned"))))
   (else (fail x "this can't be assigned, and has no address"))))

;; the bytes with the 0, the type of an element, and how many there are
(def (literal-bytes x)
  (let ((value (StringLiteral-value x)))
    (if (u8vector? value)
      (values (u8vector-append value (u8vector 0)) 'char (1+ (u8vector-length value)))
      (let* ((type (case (StringLiteral-prefix x) ((L) 'int) ((U) 'uint) (else 'ushort)))
             (codes (append (if (eq? type 'ushort) (append-map utf16 value) value) [0]))
             (size (type-size type)) (bytes (make-u8vector (* size (length codes)) 0)))
        (let loop ((rest codes) (i 0))
          (match rest
            ([c . rest] (store-bytes bytes i size c) (loop rest (+ i size)))
            (else (values bytes type (length codes)))))))))
(def (utf16 c)
  (if (< c #x10000) [c]
      (let (c (- c #x10000)) [(+ #xd800 (arithmetic-shift c -10)) (+ #xdc00 (bitwise-and c 1023))])))

(def (literal-variable bytes)
  (let (literals (Unit-literals (current-unit)))
    (or (hash-get literals bytes)
        (let (name (fresh "s"))
          (hash-put! literals bytes name)
          (emit-memory! `(c%def ,name (c%literal-memory ',bytes)))
          name))))

(def (allocate-slot! type align node)
  (let* ((fn (current-fn)) (at (align-up (Fn-size fn) align)))
    (set! (Fn-size fn) (+ at (size-of type node)))
    at))

;; the type without the conversion of an array to a pointer
(def (type-of x sc)
  (cond
   ((Parenthesized? x) (type-of (Parenthesized-expression x) sc))
   ((place? x) (lv-type (place x sc)))
   ((and (Identifier? x) (lookup (Identifier-name x) sc))
    => (lambda (b)
         (case (Binding-kind b)
           ((pure set memory external) (lv-type (place x sc)))
           ((function) (Binding-type b))
           (else (E-type (rv x sc))))))
   (else (E-type (rv x sc)))))

;;; expressions for their value

(def (rv x sc)
  (cond
   ((Parenthesized? x) (rv (Parenthesized-expression x) sc))
   ((NumericConstant? x) (numeric-constant x))
   ((CharacterConstant? x)
    (integer-constant (CharacterConstant-value x)
                      (case (CharacterConstant-prefix x) ((#f L) 'int) ((U) 'uint) ((u) 'ushort) (else 'uchar))))
   ((Identifier? x) (identifier x sc))
   ((place? x) (load (place x sc) x))
   ((Unary? x) (unary x sc))
   ((Binary? x) (binary x sc))
   ((Assignment? x) (assignment x sc))
   ((Postfix? x)
    (let* ((m (stable (place (Postfix-argument x) sc))) (old (load-inside m x)) (v (fresh "v"))
           (new (step (E* v (E-type old)) (Postfix-operator x) x)))
      (E* (around m `(c%let ((,v ,(E-code old))) ,(store-inside m new x) ,v)) (E-type old))))
   ((Conditional? x) (conditional x sc))
   ((Comma? x)
    (let loop ((rest (Comma-expressions x)) (codes []))
      (match rest
        ([last] (let (e (rv last sc)) (E* (then ['c%begin (reverse codes) ...] (E-code e)) (E-type e))))
        ([e . rest] (loop rest [(effect e sc) . codes])))))
   ((Call? x) (call x sc))
   ((Cast? x)
    (let (to (resolve (Cast-type x) sc))
      (if (eq? to 'void)
        (E* (sequence (effect (Cast-argument x) sc) '(c%void)) 'void)
        (convert (rv (Cast-argument x) sc) to x))))
   ((SizeOf? x)
    (let (type (operand-type (SizeOf-argument x) sc))
      (if (and (Arr? type) (symbol? (Arr-length type)))
        (E* (Arr-length type) 'ulong)
        (constant (size-of type x) 'ulong))))
   ((AlignOf? x)
    (let (of (AlignOf-argument x))
      (constant (if (CType? of) (ctype-alignment of sc) (cdr (expression-alignments of sc))) 'ulong)))
   ((OffsetOf? x) (offset-of x sc))
   ((GenericSelection? x) (generic-selection x sc))
   ((TypesCompatible? x)
    (constant (if (type=? (resolve (TypesCompatible-a x) sc) (resolve (TypesCompatible-b x) sc)) 1 0) 'int))
   ((StatementExpression? x) (statement-expression x sc))
   ((VaArg? x)
    (let* ((type (resolve (VaArg-type x) sc)) (code ['c%va-next! (E-code (rv (VaArg-list x) sc))]))
      (cond
       ((small-type? type) (E* [(join-name "c%wrap-" type) ['c%low-bits code]] type))
       ((integer-type? type) (E* [(join-name "c%wrap-" type) code] type))
       (else (E* code type)))))
   (else (unsupported x (symbol->string (##type-name (##structure-type x)))))))

(def (operand-type x sc) (if (CType? x) (resolve x sc) (type-of x sc)))

;; 6.4.4.2: the first type that has the value
(def (numeric-constant x)
  (let* ((n (NumericConstant-value x)) (suffix (NumericConstant-suffix x)) (raw (NumericConstant-raw x)))
    (if (flonum? n)
      (cond
       ((member suffix '("" "f64" "f32x")) (constant n 'double))
       ((member suffix '("f" "f32")) (constant (nearest-float n) 'float))
       ((member suffix '("l" "f64x")) (constant n 'ldouble))
       (else (unsupported x (string-append "`" raw "`"))))
      (let* ((unsigned? (string-index suffix #\u))
             (decimal? (or (not (eqv? (string-ref raw 0) #\0)) (eqv? n 0)))
             (long? (string-index suffix #\l))
             (candidates (append (if (or long? (string-index suffix #\z)) [] '(int uint))
                                 (if (member suffix '("ll" "ull" "llu")) '(llong ullong) '(long ulong))))
             (candidates (filter (lambda (t)
                                   (cond (unsigned? (not (signed-type? t))) (decimal? (signed-type? t)) (else #t)))
                                 candidates))
             (type (find (lambda (t) (eqv? n (wrap-integer n t))) candidates)))
        (when (or (string-index suffix #\w) (string-index suffix #\i) (string-index suffix #\j))
          (unsupported x (string-append "`" raw "`")))
        (cond
         (type (constant n type))
         ((eqv? n (wrap-integer n 'ullong)) (constant n 'ullong))
         (else (fail x "this number is too large")))))))

(def (identifier x sc)
  (let* ((name (Identifier-name x)) (b (lookup name sc)))
    (cond
     ((not b)
      (case name
        ((__func__ __FUNCTION__ __PRETTY_FUNCTION__)
         (E* ['c%make-pointer
              (literal-variable (u8vector-append (string->utf8 (if (current-fn) (symbol->string (Fn-name (current-fn))) "")) (u8vector 0)))
              0]
             (make-Ptr 'char)))
        ((true) (constant 1 'bool))
        ((false) (constant 0 'bool))
        ((nullptr) (make-E #f (make-Ptr 'void) 0))
        (else (fail x "this name isn't declared" name))))
     (else
      (case (Binding-kind b)
        ((constant) (constant (Binding-value b) (Binding-type b)))
        ((function) (E* (function-code b x) (make-Ptr (Binding-type b))))
        ((value) (E* (Binding-code b) (Binding-type b)))
        ((typedef) (fail x "this is a type" name))
        (else (load (place x sc) x)))))))

;; The code for a function, which is then used
(def (function-code b node)
  (let (name (Binding-name b))
    (cond
     ((hash-key? (Unit-functions (current-unit)) name)
      (let (f (hash-ref (Unit-functions (current-unit)) name))
        (when f (push! (current-unit) queue name)))
      (Binding-code b))
     ((library-name name) => (cut join-name "c%lib-" <>))
     (else
      (at node
          ['c%external name
           "this function is only declared. It has to be in this file, in a module from #pragma gerbil (import ...), or one that :c has"])))))

(def (unary x sc)
  (let ((op (Unary-operator x)) (argument (Unary-argument x)))
    (def (number)
      (let (e (rv argument sc))
        (unless (number-type? (E-type e)) (fail x "this isn't a number"))
        (convert e (promote (E-type e)) x)))
    (case op
      ((&)
       (let (inner (strip argument))
         (cond
          ((and (Identifier? inner) (eq? (Binding-kind (binding-of inner sc)) 'function)) (rv inner sc))
          ;; &*p is p, also if it's NULL
          ((and (Unary? inner) (eq? (Unary-operator inner) '*)) (rv (Unary-argument inner) sc))
          (else (address (place argument sc) x)))))
      ((!) (boolean (negated (test argument sc))))
      ((++ --)
       (let (m (stable (place argument sc)))
         (let (e (store-inside* m (step (load-inside m x) op x) x))
           (E* (around m (E-code e)) (E-type e)))))
      ((+) (number))
      ((-)
       (let* ((e (number)) (type (E-type e)))
         (cond
          ((E-const e) => (lambda (n) (if (flonum? n) (constant (- n) type) (integer-constant (- n) type))))
          ((float-type? type) (E* ['c%fl- (E-code e)] type))
          (else (arithmetic '- (constant 0 type) e x)))))
      ((~)
       (let* ((e (number)) (type (E-type e)))
         (cond
          ((not (integer-type? type)) (fail x "this isn't an integer"))
          ((E-const e) => (lambda (n) (integer-constant (- -1 n) type)))
          (else (arithmetic '- (constant (if (signed-type? type) -1 (wrap-integer -1 type)) type) e x)))))
      (else (unsupported x (string-append "`" (symbol->string op) "` before an expression"))))))

;; for code where the bindings of `m` are there already
(def (load-inside m node)
  (if (Var? m) (load m node) (load (without-bindings m) node)))
(def (store-inside* m e node)
  (if (Var? m) (store m e node) (store (without-bindings m) e node)))
(def (store-inside m e node)
  (if (Var? m)
    ['c%set! (Var-name m) (E-code (convert e (Var-type m) node))]
    (E-code (store-inside* m e node))))
(def (around m code) (if (Var? m) code (with-bindings m code)))

(def (step e op node)
  (if (eq? op '++) (add e (constant 1 'int) node) (subtract e (constant 1 'int) node)))

(def (binary x sc)
  (let (op (Binary-operator x))
    (case op
      ((&&)
       (let ((a (test (Binary-left x) sc)) (b (test (Binary-right x) sc)))
         (boolean (cond ((eq? a #f) #f) ((eq? a #t) b) (else ['c%and a (truth b)])))))
      ((|\|\||)
       (let ((a (test (Binary-left x) sc)) (b (test (Binary-right x) sc)))
         (boolean (cond ((eq? a #t) #t) ((eq? a #f) b) (else ['c%or a (truth b)])))))
      (else
       (operate op (rv (Binary-left x) sc) (rv (Binary-right x) sc) x)))))
(def (truth code) code)

(def (operate op a b node)
  (case op
    ((+) (add a b node))
    ((-) (subtract a b node))
    ((<< >>) (shift op a b node))
    ((== != < > <= >=) (compare op a b node))
    (else (arithmetic op a b node))))

(def (element-size type node)
  (let (to (Ptr-to type))
    (or (type-size to) (fail node (string-append "the size of " (type->string to) " isn't known")))))

(def (add a b node)
  (cond
   ((and (Ptr? (E-type a)) (integer-type? (E-type b)))
    (E* (pointer+ (E-code a) (offset* (E-code b) (element-size (E-type a) node))) (E-type a)))
   ((and (Ptr? (E-type b)) (integer-type? (E-type a))) (add b a node))
   (else (arithmetic '+ a b node))))

(def (subtract a b node)
  (cond
   ((and (Ptr? (E-type a)) (Ptr? (E-type b)))
    (let ((size (element-size (E-type a) node)) (code ['c%pointer- (E-code a) (E-code b)]))
      (E* (if (eqv? size 1) code ['c%quotient code size]) 'long)))
   ((and (Ptr? (E-type a)) (integer-type? (E-type b)))
    (let (size (element-size (E-type a) node))
      (E* (pointer+ (E-code a) (if (E-const b) (- (* size (E-const b))) ['c%- (offset* (E-code b) size)])) (E-type a))))
   (else (arithmetic '- a b node))))

(def (arithmetic op a b node)
  (unless (and (number-type? (E-type a)) (number-type? (E-type b)))
    (fail node (string-append "`" (symbol->string op) "` can't have " (type->string (E-type a)) " and " (type->string (E-type b)))))
  (let* ((type (common-type (E-type a) (E-type b)))
         (a (convert a type node)) (b (convert b type node))
         (m (E-const a)) (n (E-const b)) (x (E-code a)) (y (E-code b)))
    (def (wrapped code) [(join-name "c%wrap-" type) code])
    (cond
     ((float-type? type)
      (let (name (case op ((+) 'c%fl+) ((-) 'c%fl-) ((*) 'c%fl*) ((/) 'c%fl/)
                       (else (fail node (string-append "`" (symbol->string op) "` needs integers")))))
        (if (and m n)
          (let (r (case op ((+) (fl+ m n)) ((-) (fl- m n)) ((*) (fl* m n)) (else (fl/ m n))))
            (constant (if (eq? type 'float) (nearest-float r) r) type))
          (E* (if (eq? type 'float) ['c%->f32 [name x y]] [name x y]) type))))
     ((and m n (not (and (memq op '(/ %)) (eqv? n 0))))
      (integer-constant
       (case op ((+) (+ m n)) ((-) (- m n)) ((*) (* m n)) ((/) (quotient m n)) ((%) (remainder m n))
             ((&) (bitwise-and m n)) ((^) (bitwise-xor m n)) (else (bitwise-ior m n)))
       type))
     ((small-type? type)
      (E* (case op
            ((+) (wrapped ['c%small+ x y]))
            ((-) (wrapped ['c%small- x y]))
            ((*) (wrapped ['c%low-bits ['c%small* x y]]))
            ((/) (if (and n (not (memv n '(0 -1)))) ['c%fxquotient x y] (wrapped ['c%small-divide x y])))
            ((%) (if (and n (not (eqv? n 0))) ['c%fxremainder x y] ['c%small-modulus x y]))
            ((&) ['c%small-and x y])
            ((^) ['c%small-xor x y])
            (else ['c%small-or x y]))
          type))
     (else
      (E* (case op
            ((+) (wrapped ['c%+ x y]))
            ((-) (wrapped ['c%- x y]))
            ((*) (wrapped ['c%* x y]))
            ((/) (wrapped ['c%divide x y]))
            ((%) ['c%modulus x y])
            ((&) ['c%bitwise-and x y])
            ((^) ['c%bitwise-xor x y])
            (else ['c%bitwise-ior x y]))
          type)))))

(def (shift op a b node)
  (unless (and (integer-type? (E-type a)) (integer-type? (E-type b))) (fail node "a shift needs integers"))
  (let* ((type (promote (E-type a))) (bits (type-bits type)) (a (convert a type node))
         (m (E-const a)) (n (E-const b)) (n (and n (bitwise-and n (1- bits)))) (x (E-code a)))
    (def (wrapped code) [(join-name "c%wrap-" type) code])
    (cond
     ((and m n)
      (integer-constant (arithmetic-shift m (if (eq? op '<<) n (- n))) type))
     ((small-type? type)
      (E* (cond
           (n
            (if (eq? op '<<)
              (let (code ['c%small-shl x (1- (expt 2 (- bits n))) n])
                (if (signed-type? type) (wrapped code) code))
              ['c%small-shr x n]))
           (else
            (let (count (fresh "n"))
              `(c%let ((,count (c%low-bits ,(E-code b))))
                 (c%let ((,count (c%small-and ,count 31)))
                   ,(if (eq? op '<<)
                      (let (code `(c%small-shl ,x (c%small-mask 32 ,count) ,count))
                        (if (signed-type? type) (wrapped code) code))
                      `(c%small-shr ,x ,count)))))))
          type))
     (else
      (E* (if (eq? op '<<) (wrapped ['c%wide-shl x (E-code b) bits]) ['c%wide-shr x (E-code b) bits]) type)))))

(def (compare op a b node)
  (let ((s (E-type a)) (t (E-type b)))
    (def (finish less less-or-equal equal x y)
      (boolean
       (case op
         ((==) [equal x y]) ((!=) ['c%not [equal x y]]) ((<) [less x y]) ((>) [less y x])
         ((<=) [less-or-equal x y]) (else [less-or-equal y x]))))
    (cond
     ((and (number-type? s) (number-type? t))
      (let* ((type (common-type s t)) (a (convert a type node)) (b (convert b type node))
             (m (E-const a)) (n (E-const b)) (x (E-code a)) (y (E-code b)))
        (cond
         ((and m n)
          (boolean (case op ((==) (= m n)) ((!=) (not (= m n))) ((<) (< m n)) ((>) (> m n)) ((<=) (<= m n)) (else (>= m n)))))
         ((float-type? type) (finish 'c%fl< 'c%fl<= 'c%fl= x y))
         ((small-type? type) (finish 'c%small< 'c%small<= 'c%small= x y))
         (else (finish 'c%< 'c%<= 'c%= x y)))))
     ((and (or (Ptr? s) (eqv? (E-const a) 0) (integer-type? s)) (or (Ptr? t) (eqv? (E-const b) 0) (integer-type? t)))
      (let* ((a (if (Ptr? s) a (convert a t node))) (b (if (Ptr? t) b (convert b s node))) (x (E-code a)) (y (E-code b)))
        (case op
          ((== !=)
           (let (equal (cond ((eqv? (E-const b) 0) ['c%not x]) ((eqv? (E-const a) 0) ['c%not y]) (else ['c%pointer=? x y])))
             (boolean (if (eq? op '==) equal (negated equal)))))
          (else
           (let (difference ['c%pointer- x y])
             (boolean [(case op ((<) 'c%<) ((>) 'c%>) ((<=) 'c%<=) (else 'c%>=)) difference 0]))))))
     (else (fail node (string-append "can't compare " (type->string s) " and " (type->string t)))))))

(def (compound-operator op)
  (let (str (symbol->string op)) (string->symbol (substring str 0 (1- (string-length str))))))

;; the new value of what is in `m`, for op=
(def (compound m op value node)
  (operate (compound-operator op) (load-inside m node) value node))

(def (assignment x sc)
  (let* ((op (Assignment-operator x)) (m (place (Assignment-target x) sc)))
    (if (eq? op '=)
      (store m (rv (Assignment-value x) sc) x)
      (let* ((m (stable m)) (e (store-inside* m (compound m op (rv (Assignment-value x) sc) x) x)))
        (E* (around m (E-code e)) (E-type e))))))

(def (conditional x sc)
  (let* ((gnu? (not (Conditional-consequent x)))
         (test-value (rv (Conditional-test x) sc))
         (v (fresh "v"))
         (condition (test-of (if (and gnu? (not (E-const test-value))) (E* v (E-type test-value)) test-value) x))
         (a (if gnu? (if (E-const test-value) test-value (E* v (E-type test-value))) (rv (Conditional-consequent x) sc)))
         (b (rv (Conditional-alternate x) sc))
         (type (conditional-type a b x))
         (a (convert a type x)) (b (convert b type x)))
    (cond
     ((eq? condition #t) a)
     ((eq? condition #f) b)
     (else
      (let (code ['c%if condition (E-code a) (E-code b)])
        (E* (if gnu? `(c%let ((,v ,(E-code test-value))) ,code) code) type))))))
(def (conditional-type a b node)
  (let ((s (E-type a)) (t (E-type b)))
    (cond
     ((and (number-type? s) (number-type? t)) (common-type s t))
     ((and (Ptr? s) (Ptr? t))
      (cond ((eqv? (E-const a) 0) t) ((eqv? (E-const b) 0) s) ((eq? (Ptr-to s) 'void) s) ((eq? (Ptr-to t) 'void) t) (else s)))
     ((Ptr? s) s)
     ((Ptr? t) t)
     ((or (eq? s 'void) (eq? t 'void)) 'void)
     (else s))))

(def (offset-of x sc)
  (let loop ((rest (OffsetOf-designator x)) (type (resolve (OffsetOf-type x) sc)) (at 0))
    (match rest
      ([d . rest]
       (cond
        ((and (Identifier? d) (Rec? type))
         (let (f (or (find-field type (Identifier-name d)) (fail d "there's no such member" (Identifier-name d))))
           (loop rest (Field-type f) (+ at (Field-offset f)))))
        ((Arr? type) (loop rest (Arr-of type) (+ at (* (size-of (Arr-of type) x) (constant-integer d sc)))))
        (else (fail x "offsetof isn't about a member"))))
      (else (constant at 'ulong)))))

(def (generic-selection x sc)
  (let* ((type (E-type (rv (GenericSelection-control x) sc)))
         (found (or (find (lambda (a) (and (car a) (type=? (resolve (car a) sc) type))) (GenericSelection-associations x))
                    (find (lambda (a) (not (car a))) (GenericSelection-associations x)))))
    (if found (rv (cdr found) sc) (fail x (string-append "_Generic has nothing for " (type->string type))))))

(def (statement-expression x sc)
  (let* ((type 'void)
         (no (lambda _ (unsupported x "`return` or another way out of ({ ... })")))
         (flow (make-Flow no no [] no
                          (lambda (last sc)
                            (let (e (rv last sc))
                              (set! type (E-type e))
                              (E-code e)))))
         (code (block-items (Block-items (StatementExpression-block x)) (new-scope sc) flow '(c%void))))
    (E* code type)))

;;; calls

(def (call x sc)
  (let* ((f (strip (Call-function x)))
         (name (and (Identifier? f) (Identifier-name f)))
         (b (and name (lookup name sc))))
    (cond
     ((and name (builtin-call name x sc)))
     ((and name (not b))
      (fail x "this function isn't declared" name))
     (else
      (let* ((e (rv f sc)) (type (and (Ptr? (E-type e)) (Ptr-to (E-type e)))))
        (unless (Fun? type) (fail x "this isn't a function"))
        (E* (at x [(E-code e) (call-arguments (Call-arguments x) type sc x) ...])
            (Fun-result type)))))))

(def (call-arguments arguments type sc node)
  (let loop ((rest arguments) (types (Fun-parameters type)))
    (match rest
      ([x . rest]
       (match types
         ([type . types] (cons (E-code (convert (rv x sc) type x)) (loop rest types)))
         (else
          (when (and types (not (Fun-variadic? type))) (fail x "there are too many arguments"))
          (let (e (convert-default (rv x sc) x))
            ;; the function gets a copy
            (cons (if (Rec? (E-type e)) ['c%copied (E-code e) (size-of (E-type e) x)] (E-code e))
                  (loop rest types))))))
      (else
       (when (pair? types) (fail node "there are too few arguments"))
       []))))

;; name, types of the parameters, type of the result, procedure, more arguments
(def builtins
  '((__builtin_popcount (uint) int popcount) (__builtin_popcountl (ulong) int popcount) (__builtin_popcountll (ullong) int popcount)
    (__builtin_ctz (uint) int count-trailing) (__builtin_ctzl (ulong) int count-trailing) (__builtin_ctzll (ullong) int count-trailing)
    (__builtin_clz (uint) int count-leading 32) (__builtin_clzl (ulong) int count-leading 64) (__builtin_clzll (ullong) int count-leading 64)
    (__builtin_bswap16 (ushort) ushort byte-swap 2) (__builtin_bswap32 (uint) uint byte-swap 4) (__builtin_bswap64 (ulong) ulong byte-swap 8)
    (__builtin_isnan (double) int is-nan) (__builtin_isinf_sign (double) int is-inf) (__builtin_isinf (double) int is-inf)
    (__builtin_isfinite (double) int is-finite) (__builtin_finite (double) int is-finite)
    (__builtin_signbit (double) int sign-bit) (__builtin_signbitf (float) int sign-bit) (__builtin_signbitl (ldouble) int sign-bit)
    (__builtin_unreachable () void unreachable) (__builtin_trap () void unreachable)
    (__builtin_fabs (double) double fabs) (__builtin_fabsf (float) float fabs) (__builtin_sqrt (double) double sqrt*)))

(def (builtin-call name x sc)
  (let (arguments (Call-arguments x))
    (def (argument i) (list-ref arguments i))
    (case name
      ((__builtin_expect __builtin_expect_with_probability) (rv (argument 0) sc))
      ((__builtin_constant_p) (constant (if (E-const (rv (argument 0) sc)) 1 0) 'int))
      ((__builtin_choose_expr) (rv (if (eqv? 0 (constant-integer (argument 0) sc)) (argument 2) (argument 1)) sc))
      ((__builtin_huge_val __builtin_inf) (constant +inf.0 'double))
      ((__builtin_huge_valf __builtin_inff) (constant +inf.0 'float))
      ((__builtin_huge_vall __builtin_infl) (constant +inf.0 'ldouble))
      ((__builtin_nan) (E* '+nan.0 'double))
      ((__builtin_nanf) (E* '+nan.0 'float))
      ((__builtin_nanl) (E* '+nan.0 'ldouble))
      ((__builtin_va_start __builtin_c23_va_start)
       (unless (and (current-fn) (Fn-variadic? (current-fn))) (fail x "va_start is only for a function with ..."))
       (E* (E-code (store (place (argument 0) sc) (E* '(c%va-start rest%) 'va-list) x)) 'void))
      ((__builtin_va_copy)
       (E* (E-code (store (place (argument 0) sc) (E* ['c%va-copy (E-code (rv (argument 1) sc))] 'va-list) x)) 'void))
      ((__builtin_va_end) (E* '(c%void) 'void))
      ((__builtin_alloca) (E* ['c%lib-alloca (E-code (convert (rv (argument 0) sc) 'ulong x))] (make-Ptr 'void)))
      (else
       (cond
        ((assq name builtins)
         => (match <>
              ([_ parameters result procedure . more]
               (E* [(join-name "c%lib-" procedure) (call-arguments arguments (make-Fun result parameters #f) sc x) ... more ...]
                   result))))
        ;; __builtin_memcpy is memcpy, if that's declared
        ((string-prefix? "__builtin_" (symbol->string name))
         (let* ((str (symbol->string name)) (plain (string->symbol (substring str 10 (string-length str)))) (b (lookup plain sc)))
           (if (and b (eq? (Binding-kind b) 'function))
             (E* (at x [(function-code b x) (call-arguments arguments (Binding-type b) sc x) ...]) (Fun-result (Binding-type b)))
             (unsupported x (string-append "`" str "`")))))
        (else #f))))))

;;; an expression for what it does

(def (effect x sc)
  (let (x (strip x))
    (cond
     ((Postfix? x) (update (Postfix-argument x) (Postfix-operator x) x sc))
     ((and (Unary? x) (memq (Unary-operator x) '(++ --))) (update (Unary-argument x) (Unary-operator x) x sc))
     ((and (Assignment? x) (assigned-name x))
      (let (m (place (Assignment-target x) sc))
        (if (Var? m)
          ['c%set! (Var-name m) (assigned-value x m sc)]
          (E-code (assignment x sc)))))
     ((and (Cast? x) (VoidType? (Cast-type x))) (effect (Cast-argument x) sc))
     ((Comma? x) (apply sequence (map (cut effect <> sc) (Comma-expressions x))))
     (else (E-code (rv x sc))))))
(def (update argument op x sc)
  (let (m (stable (place argument sc)))
    (around m (store-inside m (step (load-inside m x) op x) x))))
;; for a variable of Gerbil
(def (assigned-value x m sc)
  (E-code
   (convert (if (eq? (Assignment-operator x) '=)
              (rv (Assignment-value x) sc)
              (compound m (Assignment-operator x) (rv (Assignment-value x) sc) x))
            (Var-type m) x)))

;; An expression that is a statement, and what comes after it. The assignments that make new bindings are here. `scan` has to
;; find the same ones.
(def (effect-then x sc next)
  (let* ((x (strip x)) (name (assigned-name x)) (b (and name (lookup name sc))))
    (def (go-on)
      (if (and b (eq? (Binding-kind b) 'pure))
        (let* ((m (place (Identifier* x name) sc))
               (code (cond
                      ((Assignment? x) (assigned-value (without-chain x) m sc))
                      (else (E-code (convert (step (load m x) (if (Unary? x) (Unary-operator x) (Postfix-operator x)) x) (Var-type m) x))))))
          (let* ((name (Var-name m)) (rest (use next)))
            `(c%let ((,name ,code)) ,rest)))
        (let* ((code (effect (if (and name (Assignment? x)) (without-chain x) x) sc)) (rest (use next)))
          (sequence* code rest))))
    (cond
     ((Comma? x)
      (let loop ((rest (Comma-expressions x)))
        (match rest
          ([] (use next))
          ([e . rest] (effect-then e sc (lambda () (loop rest)))))))
     ((chained x) => (lambda (inner) (effect-then inner sc go-on)))
     (else (go-on)))))
(def (sequence* code rest)
  (match rest
    (['c%begin . rest] ['c%begin code rest ...])
    (else ['c%begin code rest])))
(def (Identifier* node name) (make-Identifier (Node-start node) (Node-end node) name))

;; a = b = c is b = c, and then a = b
(def (chained x)
  (and (Assignment? x) (assigned-name x)
       (let (inner (strip (Assignment-value x)))
         (and (Assignment? inner) (assigned-name inner) inner))))
(def (without-chain x)
  (let (inner (chained x))
    (if inner
      (make-Assignment (Node-start x) (Node-end x) (Assignment-operator x) (Assignment-target x)
                       (Identifier* inner (assigned-name inner)))
      x)))

;; Finds which names are assigned within expressions, and which have a &, for a Fn
(def (scan x impure addressed)
  (def (top x)
    (let (x (strip x))
      (cond
       ((Comma? x) (for-each top (Comma-expressions x)))
       ((chained x) => top)
       ((and (Assignment? x) (assigned-name x)) (nested (Assignment-value x)))
       ((assigned-name x) (void))
       (else (nested x)))))
  (def (nested x)
    (walk (lambda (node)
            (let (name (assigned-name node))
              (when name (hash-put! impure name #t)))
            (cond
             ((and (Unary? node) (eq? (Unary-operator node) '&) (Identifier? (strip (Unary-argument node))))
              (hash-put! addressed (Identifier-name (strip (Unary-argument node))) #t))
             ((and (Call? node) (Identifier? (strip (Call-function node)))
                   (memq (Identifier-name (strip (Call-function node)))
                         '(__builtin_va_start __builtin_c23_va_start __builtin_va_copy))
                   (pair? (Call-arguments node)) (Identifier? (strip (car (Call-arguments node)))))
              (hash-put! impure (Identifier-name (strip (car (Call-arguments node)))) #t)))
            #t)
          x))
  (def (visit node)
    (cond
     ((ExpressionStatement? node)
      (when (ExpressionStatement-expression node) (top (ExpressionStatement-expression node)))
      #f)
     ((For? node)
      (let ((init (For-init node)) (step (For-step node)))
        (cond ((Node? init) (top init)) (init (walk visit init)))
        (when (For-test node) (nested (For-test node)))
        (when step (top step))
        (walk visit (For-body node))
        #f))
     ((If? node) (nested (If-test node)) (walk visit [(If-consequent node) (If-alternate node)]) #f)
     ((While? node) (nested (While-test node)) (walk visit (While-body node)) #f)
     ((DoWhile? node) (nested (DoWhile-test node)) (walk visit (DoWhile-body node)) #f)
     ((Switch? node) (nested (Switch-value node)) (walk visit (Switch-body node)) #f)
     ((or (Block? node) (Labeled? node) (Case? node) (Default? node)) #t)
     (else (nested node) #f)))
  (walk visit x))

;;; initializers

;; For an object of `type`: the type, where [] has a length now, the bytes that are known, and a list of (place-type offset bits shift value)
;; for the others
(def (initializer-parts type value sc node)
  (let ((constants []) (stores []) (length 0))
    (def (put! at type bits shift e)
      (let (e (convert e type node))
        (if (and (number? (E-const e)) (not (Rec? type)))
          (set! constants [[at type bits shift (E-const e)] . constants])
          (set! stores [[type at bits shift e] . stores]))))
    (def (put-bytes! at bytes n)
      (let loop ((i 0))
        (when (< i (min n (u8vector-length bytes)))
          (set! constants [[(+ at i) 'uchar #f #f (u8vector-ref bytes i)] . constants])
          (loop (1+ i)))))
    (def (string-for? type x)
      (and (Arr? type) (StringLiteral? (strip x))
           (let ((values _ of n) (literal-bytes (strip x)))
             (and (integer-type? (Arr-of type)) (eqv? (type-size of) (type-size (Arr-of type)))))))
    (def (put-string! type x at)
      (let ((values bytes of n) (literal-bytes (strip x)))
        (put-bytes! at bytes (if (Arr-length type) (type-size type) (u8vector-length bytes)))
        n))
    ;; The value is the length, for an array
    (def (one type x at bits shift)
      (cond
       ((string-for? type x) (put-string! type x at))
       ((InitializerList? x)
        (let (items (InitializerList-items x))
          (cond
           ((and (pair? items) (null? (cdr items)) (null? (InitializerItem-designators (car items)))
                 (string-for? type (InitializerItem-value (car items))))
            (put-string! type (InitializerItem-value (car items)) at))
           ((or (Arr? type) (Rec? type))
            (let ((values rest n) (aggregate type items at #t))
              (when (pair? rest) (fail (car rest) "there are too many values"))
              n))
           ((null? items) (void))
           (else (one type (InitializerItem-value (car items)) at bits shift)))))
       ((Arr? type) (fail x "an array needs { }"))
       (else (put! at type bits shift (rv x sc)))))
    ;; the value of the first item is for an object of `type`. The rest of the items
    (def (next-one type items at bits shift)
      (let (x (InitializerItem-value (car items)))
        (cond
         ((or (InitializerList? x) (string-for? type x) (not (or (Arr? type) (Rec? type))))
          (one type x at bits shift)
          (cdr items))
         ((and (Rec? type) (not (NumericConstant? (strip x))) (Rec? (type-of x sc)))
          (one type x at bits shift)
          (cdr items))
         ;; the braces were left out
         (else (let ((values rest _) (aggregate type items at #f)) rest)))))
    (def (designated? items) (pair? (InitializerItem-designators (car items))))
    ;; one item with designators, where the first is done
    (def (designated type designators item at bits shift)
      (match designators
        ([] (one type (InitializerItem-value item) at bits shift))
        ([d . rest]
         (cond
          ((and (Identifier? d) (Rec? type))
           (let (f (or (find-field type (Identifier-name d)) (fail d "there's no such member" (Identifier-name d))))
             (designated (Field-type f) rest item (+ at (Field-offset f)) (Field-bits f) (Field-shift f))))
          ((and (Arr? type) (Node? d) (not (Identifier? d)))
           (designated (Arr-of type) rest item (+ at (* (constant-integer d sc) (size-of (Arr-of type) item))) #f #f))
          (else (unsupported item "this designator"))))))
    (def (aggregate type items at braces?)
      (if (Arr? type)
        (let ((size (size-of (Arr-of type) node)) (end (Arr-length type)))
          (let loop ((items items) (i 0) (n 0))
            (cond
             ((null? items) (values items n))
             ((designated? items)
              (if (not braces?) (values items n)
                  (let* ((item (car items)) (ds (InitializerItem-designators item)) (d (car ds)))
                    (when (Identifier? d) (fail item "this isn't a member" (Identifier-name d)))
                    (let ((from (constant-integer (if (pair? d) (car d) d) sc)) (to (constant-integer (if (pair? d) (cdr d) d) sc)))
                      (when (and end (>= to end)) (fail item "this index is after the end of the array"))
                      (when (and (pair? (cdr ds)) (pair? (cdr items)) (null? (InitializerItem-designators (cadr items))))
                        (unsupported (cadr items) "a value without a designator after one with two"))
                      (let each ((k from))
                        (when (<= k to)
                          (designated (Arr-of type) (cdr ds) item (+ at (* k size)) #f #f)
                          (each (1+ k))))
                      (loop (cdr items) (1+ to) (max n (1+ to)))))))
             ((and end (>= i end)) (values items n))
             (else
              (loop (next-one (Arr-of type) items (+ at (* i size)) #f #f) (1+ i) (max n (1+ i)))))))
        (let loop ((items items) (fields (or (Rec-fields type) (fail node "this struct isn't complete"))))
          (cond
           ((null? items) (values items 0))
           ((designated? items)
            (if (not braces?) (values items 0)
                (let* ((item (car items)) (ds (InitializerItem-designators item)) (d (car ds))
                       (after (and (Identifier? d)
                                   (let find ((fields (Rec-fields type)))
                                     (match fields
                                       ([f . rest] (if (eq? (Field-name f) (Identifier-name d)) rest (find rest)))
                                       (else #f))))))
                  (when (and (pair? (cdr items)) (null? (InitializerItem-designators (cadr items)))
                             (or (pair? (cdr ds)) (not after)))
                    (unsupported (cadr items) "a value without a designator after one with two"))
                  (designated type ds item at #f #f)
                  (loop (cdr items) (if (or (not after) (eq? (Rec-kind type) 'union)) [] after)))))
           ((null? fields) (values items 0))
           (else
            (let* ((f (car fields))
                   (rest (next-one (Field-type f) items (+ at (Field-offset f)) (Field-bits f) (Field-shift f))))
              (loop rest (if (eq? (Rec-kind type) 'union) [] (cdr fields)))))))))
    (let* ((n (one type value 0 #f #f))
           (type (if (and (Arr? type) (not (Arr-length type))) (make-Arr (Arr-of type) n) type)))
      (values type (make-image (size-of type node) (reverse constants)) (reverse stores)))))

;; the bytes, or #f if all are 0
(def (make-image size constants)
  (if (andmap (lambda (c) (eqv? (last c) 0)) constants)
    #f
    (let* ((bytes (make-u8vector size 0)))
      (for-each
        (match <>
          ([at type bits shift n]
           (cond
            ((Ptr? type) (void))
            ((eq? type 'float) (store-float-bytes! bytes at n))
            ((float-type? type) (store-double-bytes! bytes at n))
            (bits
             (let (size (unit-size bits shift))
               (store-bytes bytes at size (insert (load-bytes bytes at size #f) n bits shift))))
            (else (store-bytes bytes at (type-size type) n)))))
        constants)
      bytes)))

;; code that writes them to `m`, which has no bindings
(def (fill-code m type image stores node)
  (def (part type at bits shift)
    (make-Mem [] (Mem-memory? m) (Mem-base m) (Mem-index m) (+ (Mem-at m) at) type bits shift))
  (apply sequence
    (if image
      ['c%store-literal! (mem-memory m) (mem-offset m) ['c%quote image]]
      ['c%fill! (mem-memory m) (mem-offset m) (size-of type node) 0])
    (map (match <> ([type at bits shift e] (store-code (part type at bits shift) (E-code e) node))) stores)))

;;; declarations in a function

(def (storage? d word) (memq word (Declaration-storage d)))

(def (declared-type d sc)
  (let* ((t (Declaration-type d))
         (type (if (AutoType? t)
                 (E-type (rv (or (Declaration-initializer d) (fail d "auto needs an initializer")) sc))
                 (resolve t sc))))
    (note-alignment! d type sc)
    type))

;; a name for a variable of Gerbil that isn't in use
(def (variable-name name)
  (let (used (Fn-used (current-fn)))
    (let loop ((new (if (eq? name '_) '_% name)) (i 1))
      (if (or (hash-key? used new) (lookup new (global-scope)))
        (loop (join-name name "%" (number->string i)) (1+ i))
        (begin (hash-put! used new #t) new)))))
(def global-scope (make-parameter #f))

(def (zero-of type node)
  (cond ((integer-type? type) 0) ((float-type? type) 0.) ((Rec? type) ['c%allocate (size-of type node)])
        ((eq? type 'void) '(c%void)) (else #f)))

(def (in-memory? name type)
  (or (Arr? type) (Rec? type) (hash-key? (Fn-addressed (current-fn)) name)))
(def (variable-kind name)
  (if (hash-key? (Fn-impure (current-fn)) name) 'set 'pure))

(def (check-variable type node)
  (unless (or (complete-type? type) (eq? type 'va-list) (and (Arr? type) (not (type-size type))))
    (fail node (string-append "a variable can't be " (type->string type)))))

;; Declares, and gives a procedure from `next` to the code that initializes and goes on. With `hoisted?` the variable is bound
;; already, by the caller, with the bindings in the second result.
(def (local-declaration d sc hoisted?)
  (let ((name (Declaration-name d)) (init (Declaration-initializer d)))
    (cond
     ((storage? d 'typedef)
      (bind! sc name (make-Binding 'typedef name (declared-type d sc) #f #f))
      (values use #f))
     ((or (storage? d 'extern) (FunctionType? (Declaration-type d)))
      (declare-global d sc)
      (values use #f))
     ((storage? d 'static)
      (declare-static d sc)
      (values use #f))
     (else
      (let (type (declared-type d sc))
        (check-variable type d)
        (cond
         ((Fun? type) (declare-global d sc) (values use #f))
         ((and (Arr? type) (Node? (Arr-length type)))
          (let* ((new (variable-name name)) (size (fresh "size")) (p (fresh "n"))
                 (n (E-code (convert (rv (Arr-length type) sc) 'long d))))
            (bind! sc name (make-Binding 'memory name (make-Arr (Arr-of type) size) new 0))
            (let (bytes `(c%* ,n ,(size-of (Arr-of type) d)))
              (if hoisted?
                (values (lambda (next)
                          (sequence* `(c%begin (c%set! ,size ,bytes) (c%set! ,new (c%new-memory ,size))) (use next)))
                        [[size 0] [new #f]])
                (values (lambda (next)
                          `(c%let* ((,size ,bytes) (,new (c%new-memory ,size))) ,(use next)))
                        #f)))))
         ((in-memory? name type)
          (when (eq? type 'va-list) (unsupported d "the address of a va_list"))
          ;; the name is known in its own initializer
          (let* ((sized? (type-size type))
                 (align (alignment-of-variable name type sc))
                 (at (and sized? (allocate-slot! type align d))))
            (when sized? (bind! sc name (make-Binding 'memory name type 'frame% at)))
            (cond
             ((not init)
              (unless sized? (fail d "the size of this isn't known" name))
              (values use #f))
             ((and (Rec? type) (not (InitializerList? init)))
              (values (lambda (next)
                        (let* ((m (make-Mem [] #t 'frame% #f at type #f #f))
                               (code (store-code m (E-code (convert (rv init sc) type d)) d)))
                          (sequence* code (use next))))
                      #f))
             (else
              (let* (((values type image stores) (initializer-parts type init sc d))
                     (at (or at (allocate-slot! type align d)))
                     (m (make-Mem [] #t 'frame% #f at type #f #f)))
                (bind! sc name (make-Binding 'memory name type 'frame% at))
                (values (lambda (next) (sequence* (fill-code m type image stores d) (use next))) #f))))))
         (else
          (let* ((new (variable-name name)) (kind (variable-kind name)) (binding (make-Binding kind name type new #f)))
            (bind! sc name binding)
            (let (value (and (not hoisted?) (initial-value init type sc d)))
              (values (lambda (next)
                        (cond
                         ((not hoisted?) `(c%let ((,new ,value)) ,(use next)))
                         ((not init) (use next))
                         (else
                          (let (value (initial-value init type sc d))
                            (if (eq? kind 'pure)
                              `(c%let ((,new ,value)) ,(use next))
                              (sequence* `(c%set! ,new ,value) (use next)))))))
                      [[new (zero-of type d)]]))))))))))

(def (initial-value init type sc node)
  (let (init (let loop ((init init))
               (if (InitializerList? init)
                 (match (InitializerList-items init)
                   ([] #f)
                   ([item . _] (loop (InitializerItem-value item))))
                 init)))
    (if init (E-code (convert (rv init sc) type node)) (zero-of type node))))

;;; statements

(def (use next) (if (procedure? next) (next) next))

;; the variables of Gerbil that these names are now, if they're pure
(def (pure-variables names sc)
  (let loop ((names names) (found []))
    (match names
      ([name . names]
       (let (b (lookup name sc))
         (loop names
               (if (and b (eq? (Binding-kind b) 'pure) (not (memq (Binding-code b) found))) [(Binding-code b) . found] found))))
      (else (reverse found)))))

;; `body` gets code for `next` that can be there more than once. `x` is what is before it
(def (join next x sc body)
  (if (procedure? next)
    (let* ((k (fresh "k")) (vars (pure-variables (assigned-names x) sc))
           (code (body [k vars ...])))
      `(c%let ((,k (c%lambda ,vars ,(next)))) ,code))
    (body next)))

(def (contains? test x)
  (let/cc return
    (walk (lambda (node) (when (test node) (return #t)) #t) x)
    #f))
;; whether there's a `break` for this loop, or a `continue`
(def (breaks? x)
  (let/cc return
    (walk (lambda (node)
            (when (Break? node) (return #t))
            (not (or (While? node) (DoWhile? node) (For? node) (Switch? node))))
          x)
    #f))

(def (statement x sc flow next)
  (cond
   ((Block? x) (block-items (Block-items x) (new-scope sc) flow next))
   ((ExpressionStatement? x)
    (if (ExpressionStatement-expression x)
      (effect-then (ExpressionStatement-expression x) sc next)
      (use next)))
   ((If? x) (if-statement x sc flow next))
   ((While? x)
    (loop-statement x (While-body x) sc flow next
      (lambda (again leave body)
        (let* ((test (test (While-test x) sc)) (code (body again)))
          (branch test code leave)))))
   ((DoWhile? x)
    (loop-statement x (DoWhile-body x) sc flow next
      (lambda (again leave body)
        (body (lambda () (branch (test (DoWhile-test x) sc) again leave))))))
   ((For? x) (for-statement x (new-scope sc) flow next))
   ((Switch? x) (switch-statement x sc flow next))
   ((Break? x) (exit-code (Flow-break flow) x "`break` that is in no loop or switch"))
   ((Continue? x) (exit-code (Flow-continue flow) x "`continue` that is in no loop"))
   ((Return? x) ((Flow-return flow) (Return-value x) sc x))
   ((Goto? x)
    (cond
     ((assq (Goto-label x) (Flow-labels flow)) => cdr)
     (else (fail x "this goto isn't supported: its label has to be in a block around it" (Goto-label x)))))
   ((or (Labeled? x) (Case? x) (Default? x)) (block-items [x] (new-scope sc) flow next))
   ((Declaration? x) (block-items [x] (new-scope sc) flow next))
   ((Asm? x) (unsupported x "`asm`"))
   ((ComputedGoto? x) (unsupported x "`goto *`"))
   ((or (StaticAssertion? x) (TypeDeclaration? x) (MacroDefinition? x)) (block-items [x] sc flow next))
   (else (unsupported x (symbol->string (##type-name (##structure-type x)))))))

(def (exit-code code x message)
  (cond ((procedure? code) (code)) (code code) (else (fail x message))))

;; `leave` is only made if it can be reached
(def (branch test code leave)
  (cond
   ((eq? test #t) code)
   ((eq? test #f) (use leave))
   (else (let (rest (use leave)) `(c%if ,test ,code ,rest)))))

(def (if-statement x sc flow next)
  (let* ((test (test (If-test x) sc)) (alternate (If-alternate x)))
    (join next x sc
      (lambda (next)
        (let* ((a (statement (If-consequent x) sc flow next))
               (b (if alternate (statement alternate sc flow next) next)))
          ;; both were compiled, for their errors
          (cond ((eq? test #t) a) ((eq? test #f) b) (else `(c%if ,test ,a ,b))))))))

;; `make` gets the code for the next round, for leaving, and a procedure for the body, which takes what comes after it
(def (loop-statement x body sc flow next make)
  (let ((again (fresh "loop")) (vars (pure-variables (assigned-names x) sc)))
    (def (finish leave)
      (let* ((again-code [again vars ...])
             (code (make again-code leave
                     (lambda (after)
                       (join* after (contains? Continue? body) x sc
                         (lambda (after)
                           (statement body sc
                                      (flow-with flow (break (if (procedure? leave) #f leave))
                                                 (continue (if (procedure? after) #f after)) (last #f))
                                      after)))))))
        `(c%let ,again ,(map (lambda (v) [v v]) vars) ,code)))
    (join* next (breaks? body) x sc finish)))
(def (join* next needed? x sc body)
  (if needed? (join next x sc body) (body next)))

(def (for-statement x sc flow next)
  (let* ((init (For-init x)) (step (For-step x))
         (go (lambda ()
               (loop-statement x (For-body x) sc flow next
                 (lambda (again leave body)
                   (let* ((test (if (For-test x) (test (For-test x) sc) #t))
                          (code (body (if step (lambda () (effect-then step sc again)) again))))
                     (branch test code leave)))))))
    (cond
     ((not init) (go))
     ((Node? init) (effect-then init sc go))
     (else (items-then init sc flow go)))))

;; the items of a block, one after the other
(def (items-then items sc flow next)
  (match items
    ([] (use next))
    ([x . rest]
     (let (go-on (lambda () (items-then rest sc flow next)))
       (cond
        ((Declaration? x)
         (let ((values initialize _) (local-declaration x sc #f)) (initialize go-on)))
        ((TypeDeclaration? x) (resolve (TypeDeclaration-type x) sc) (go-on))
        ((MacroDefinition? x) (go-on))
        ((StaticAssertion? x) (check-assertion x sc) (go-on))
        ((FunctionDefinition? x) (unsupported x "a function in a function"))
        ((and (null? rest) (Flow-last flow) (ExpressionStatement? x) (ExpressionStatement-expression x))
         ((Flow-last flow) (ExpressionStatement-expression x) sc))
        ((null? rest) (statement x sc (inner-flow flow) next))
        (else (statement x sc (inner-flow flow) go-on)))))))
(def (inner-flow flow) (if (Flow-last flow) (flow-with flow (last #f)) flow))

(def (check-assertion x sc)
  (when (eqv? 0 (constant-integer (StaticAssertion-test x) sc))
    (let (message (StaticAssertion-message x))
      (fail x (string-append "static assertion failed"
                             (if message (string-append ": " (utf8->string (StringLiteral-value message))) ""))))))

(def (label-item? x) (or (Labeled? x) (Case? x) (Default? x)))

(def (block-items items sc flow next)
  (if (find label-item? items)
    (labeled-items items sc flow next #f #f)
    (items-then items sc flow next)))

;; Parts of a block, each after its labels: a list of (labels . items). Labels are a symbol, a Case, or a Default
(def (split-labels items)
  (let loop ((items items) (labels []) (current []) (parts []))
    (def (finish) [(cons (reverse labels) (reverse current)) . parts])
    (match items
      ([] (reverse (finish)))
      ([x . rest]
       (if (label-item? x)
         (let ((label (if (Labeled? x) (Labeled-label x) x))
               (inner (cond ((Labeled? x) (Labeled-statement x)) ((Case? x) (Case-statement x)) (else (Default-statement x)))))
           (if (null? current)
             (loop [inner . rest] [label . labels] [] parts)
             (loop [inner . rest] [label] [] (finish))))
         (loop rest labels [x . current] parts))))))

;; A block with labels: each part is a procedure, so that `goto` can be a call. The variables of the block are bound around them.
;; In a switch, `dispatch` gets a list of (Case or Default . code), and returns the code that is first
(def (labeled-items items sc flow next dispatch switch)
  (join next (or switch items) sc
    (lambda (next)
      (let* ((parts (split-labels items))
             (names []) (bindings [])
             ;; all declarations are first, so that each part knows the variables
             (parts
              (map (lambda (part)
                     (cons (car part)
                           (map (lambda (x)
                                  (if (Declaration? x)
                                    (let ((values initialize new) (local-declaration x sc #t))
                                      (when new
                                        (set! names [(Declaration-name x) . names])
                                        (set! bindings (append new bindings)))
                                      initialize)
                                    x))
                                (cdr part))))
                   parts))
             (vars (pure-variables (append names (append-map assigned-names (filter Node? items))) sc))
             (procedures (map (lambda (part) (fresh "label")) parts))
             (labels (append-map* (lambda (part procedure)
                                   (map (lambda (label) (cons label [procedure vars ...])) (car part)))
                                 parts procedures))
             (flow (flow-with (inner-flow flow) (labels (append (filter (lambda (l) (symbol? (car l))) labels) (Flow-labels flow)))))
             (codes
              (let loop ((rest parts) (after (append (cdr procedures) [#f])))
                (match rest
                  ([] [])
                  ([part . rest]
                   (let (code (part-code (cdr part) sc flow (if (car after) [(car after) vars ...] next)))
                     (cons code (loop rest (cdr after))))))))
             (start (if dispatch
                      (dispatch (filter (lambda (l) (not (symbol? (car l)))) labels) next)
                      [(car procedures) vars ...]))
             (code `(c%letrec ,(map (lambda (p code) `(,p (c%lambda ,vars ,code))) procedures codes) ,start)))
        (if (null? bindings) code `(c%let ,bindings ,code))))))

;; the items here are statements, or procedures for the declarations
(def (part-code items sc flow next)
  (match items
    ([] (use next))
    ([(? procedure? initialize) . rest] (initialize (lambda () (part-code rest sc flow next))))
    ([x . rest] (items-then [x] sc flow (lambda () (part-code rest sc flow next))))))

(def (switch-statement x sc flow next)
  (let* ((e (rv (Switch-value x) sc)) (type (promote (E-type e))) (value (E-code (convert e type x))) (body (Switch-body x))
         (items (if (Block? body) (Block-items body) [body])) (inner (new-scope sc)))
    (unless (integer-type? type) (fail x "a switch needs an integer"))
    (when (contains? label-in-block? (filter (lambda (i) (not (label-item? i))) items))
      (unsupported x "`case` within another statement of the switch"))
    (join next x sc
      (lambda (next)
        (labeled-items items inner (flow-with flow (break next)) next
          (lambda (labels next)
            (let* ((default (find (lambda (l) (Default? (car l))) labels))
                   (cases (filter (lambda (l) (Case? (car l))) labels))
                   (ranges (filter (lambda (l) (Case-to (car l))) cases))
                   (v (fresh "v")))
              (def (value-of x) (wrap-integer (constant-integer x inner) type))
              `(c%let ((,v ,value))
                 (c%case ,v
                   ,@(map (lambda (l) [[(value-of (Case-value (car l)))] (cdr l)])
                          (filter (lambda (l) (not (Case-to (car l)))) cases))
                   (c%else
                    ,(let loop ((ranges ranges))
                       (match ranges
                         ([] (if default (cdr default) next))
                         ([r . rest]
                          `(c%if (c%<= ,(value-of (Case-value (car r))) ,v ,(value-of (Case-to (car r)))) ,(cdr r) ,(loop rest))))))))))
          x)))))
;; whether there's a case for the switch around it: not one of another switch
(def (label-in-block? node)
  (and (or (Block? node) (If? node) (While? node) (DoWhile? node) (For? node) (Labeled? node))
       (let/cc return
         (walk (lambda (node)
                 (when (or (Case? node) (Default? node)) (return #t))
                 (not (Switch? node)))
               node)
         #f)))

;;; functions

(def (compile-function f)
  (let* ((name (FunctionDefinition-name f)) (sc (global-scope)) (ast (FunctionDefinition-type f))
         (type (resolve ast sc)) (result (Fun-result type))
         (fn (make-Fn name result 0 (make-hash-table-eq) (make-hash-table-eq) (make-hash-table-eq) (FunctionType-variadic? ast)))
         (code-name (Binding-code (lookup name sc)))
         (static? (memq 'static (FunctionDefinition-storage f))))
    (scan (FunctionDefinition-body f) (Fn-impure fn) (Fn-addressed fn))
    (parameterize ((current-fn fn))
      (let* ((inner (new-scope sc))
             (parameters (or (FunctionType-parameters ast) []))
             (types (or (Fun-parameters type) []))
             (names (map (lambda (p) (variable-name (or (Parameter-name p) (fresh "p")))) parameters))
             ;; from the caller to a value of the type
             (checks (if static? []
                         (append-map* (lambda (name type p)
                                       (cond
                                        ((or (scalar-type? type) (eq? type 'va-list)) [[name [(load-name "c%arg-" type "") name]]])
                                        ((Rec? type) [])
                                        (else (fail p (string-append "a parameter can't be " (type->string type))))))
                                     names types parameters)))
             (copies (append-map*
                      (lambda (p name type)
                        (cond
                         ((not (Parameter-name p)) [])
                         ((in-memory? (Parameter-name p) type)
                          (let* ((at (allocate-slot! type (ctype-alignment (Parameter-type p) sc) p)) (m (make-Mem [] #t 'frame% #f at type #f #f)))
                            (bind! inner (Parameter-name p) (make-Binding 'memory (Parameter-name p) type 'frame% at))
                            [(store-code m name p)]))
                         (else
                          (bind! inner (Parameter-name p)
                                 (make-Binding (variable-kind (Parameter-name p)) (Parameter-name p) type name #f))
                          [])))
                      parameters names types))
             (return (lambda (value sc node)
                       (cond
                        ((not value)
                         (if (eq? result 'void) '(c%void) (zero-of result node)))
                        ((eq? result 'void) (sequence* (effect value sc) '(c%void)))
                        (else
                         (let (code (E-code (convert (rv value sc) result node)))
                           (if (Rec? result) ['c%copied code (size-of result node)] code))))))
             (flow (make-Flow #f #f [] return #f))
             (end (if (eq? name 'main) 0 (zero-of result f)))
             (body (block-items (Block-items (FunctionDefinition-body f)) inner flow end))
             (body (if (null? copies) body ['c%begin copies ... body]))
             (body (if (eqv? (Fn-size fn) 0) body `(c%with-frame (frame% ,(align-up (Fn-size fn) 16)) ,body)))
             (body (if (null? checks) body `(c%let ,checks ,body)))
             (formals (cond
                       ((Fn-variadic? fn) (append names 'rest%))
                       ;; int f() can be called with anything
                       ((not (FunctionType-parameters ast)) 'rest%)
                       (else names))))
        (at f `(c%def (,code-name . ,formals) ,body))))))

;;; declarations of the file

(def (declare-global d sc)
  (let* ((name (Declaration-name d)) (type (declared-type d sc)) (known (lookup name (global-scope))))
    (cond
     ((Fun? type)
      (let (binding (if (and known (eq? (Binding-kind known) 'function))
                      ;; the one with the types of the parameters
                      (if (Fun-parameters type) (make-Binding 'function name type (Binding-code known) #f) known)
                      (make-Binding 'function name type (function-name name) #f)))
        (bind! (global-scope) name binding)
        (bind! sc name binding)))
     ((and known (memq (Binding-kind known) '(memory set value))) (bind! sc name known))
     ((memq name library-variables)
      (bind! sc name (make-Binding 'value name type (join-name "c%lib-" name) #f)))
     (else
      (bind! sc name
             (make-Binding 'external name type
                           (at d ['c%external name "this variable is only declared. It has to be in this file, or in a module from #pragma gerbil (import ...)"])
                           #f))))))

(def (function-name name) (if (eq? name 'main) '%main name))

;; A variable that stays. It's one of Gerbil only if nothing else can see it: when it's static, and no & is before it. `addressed` are the
;; names with a & in the whole file
(def addressed-names (make-parameter #f))
(def (declare-static d sc)
  (let* ((name (Declaration-name d)) (type (declared-type d sc)) (init (Declaration-initializer d))
         (static? (storage? d 'static))
         (code (if (current-fn) (join-name (Fn-name (current-fn)) "%" name (fresh "")) name)))
    (parameterize ((current-fn #f))
      (cond
       ((and static? (scalar-type? type) (not (hash-key? (addressed-names) name)))
        (let (binding (bind! sc name (make-Binding 'set name type code #f)))
          (let* ((value (initial-value init type sc d)) (simple? (or (number? value) (not value))))
            (emit-memory! `(c%def ,code ,(if simple? value (zero-of type d))))
            (unless simple? (emit-initial! `(c%set! ,code ,value))))
          binding))
       (else
        (let* ((memory (join-name code "%m")) (place (lambda (type) (make-Mem [] #t memory #f 0 type #f #f))))
          (when (type-size type) (bind! sc name (make-Binding 'memory name type memory 0)))
          (let* (((values type image stores)
                  (cond
                   ((not init)
                    (values (if (and (Arr? type) (not (Arr-length type))) (make-Arr (Arr-of type) 1) type) #f []))
                   (else (initializer-parts type init sc d))))
                 (binding (make-Binding 'memory name type memory 0)))
            (check-variable type d)
            (emit-memory! `(c%def ,memory ,(if image `(c%literal-memory ',image) `(c%new-memory ,(size-of type d)))))
            (for-each
              (match <>
                ([type at bits shift e]
                 (emit-initial! (store-code (make-Mem [] #t memory #f at type bits shift) (E-code e) d))))
              stores)
            (unless (or static? (not (eq? sc (global-scope))))
              (emit-memory! `(c%def ,code (c%make-pointer ,memory 0))))
            (bind! sc name binding))))))))

;; The forms of a module. `imports` are forms from #pragma gerbil
(def (compile-module unit-ast imports)
  (parameterize ((current-unit (make-Unit [] [] [] (make-hash-table) (make-hash-table-eq) (make-hash-table-eq) []))
                 (assigned-cache (make-hash-table-eq))
                 (addressed-names (make-hash-table-eq))
                 (global-scope (new-scope #f)))
    (let* ((declarations (TranslationUnit-declarations unit-ast)) (sc (global-scope)) (unit (current-unit))
           (exports []) (main #f) (variables (final-variables declarations)))
      (walk (lambda (node)
              (when (and (Unary? node) (eq? (Unary-operator node) '&) (Identifier? (strip (Unary-argument node))))
                (hash-put! (addressed-names) (Identifier-name (strip (Unary-argument node))) #t))
              #t)
            declarations)
      (for-each
        (lambda (d)
          (when (and (FunctionDefinition? d) (not (inline-only? d)))
            (hash-put! (Unit-functions unit) (FunctionDefinition-name d) d)))
        declarations)
      (for-each
        (lambda (d)
          (cond
           ((TypeDeclaration? d) (resolve (TypeDeclaration-type d) sc))
           ((FunctionDefinition? d)
            (let (name (FunctionDefinition-name d))
              (bind! sc name (make-Binding 'function name (resolve (FunctionDefinition-type d) sc) (function-name name) #f))
              (unless (or (memq 'static (FunctionDefinition-storage d)) (inline-only? d) (header-inline? d))
                (if (eq? name 'main) (set! main d) (set! exports [name . exports]))
                (push! unit queue name))))
           ((StaticAssertion? d) (check-assertion d sc))
           ((AsmDeclaration? d) (unsupported d "`asm`"))
           ((MacroDefinition? d) (void))
           ((storage? d 'typedef)
            (bind! sc (Declaration-name d) (make-Binding 'typedef (Declaration-name d) (declared-type d sc) #f #f)))
           ((or (FunctionType? (Declaration-type d)) (and (storage? d 'extern) (not (Declaration-initializer d))))
            (declare-global d sc))
           ((Fun? (declared-type d sc)) (declare-global d sc))
           ((eq? (hash-ref variables (Declaration-name d)) d)
            (declare-static d sc)
            (unless (storage? d 'static) (set! exports [(Declaration-name d) . exports])))
           ;; `int a;` before `int a = 1;`
           (else
            (let (type (declared-type d sc))
              (declare-early d type sc)))))
        declarations)
      (let loop ()
        (match (Unit-queue unit)
          ([name . rest]
           (set! (Unit-queue unit) rest)
           (let (f (hash-get (Unit-functions unit) name))
             (when f
               (hash-put! (Unit-functions unit) name #f)
               (emit-form! (compile-function f))))
           (loop))
          (else (void))))
      (append imports
              [`(c%export ,@(reverse exports) ,@(if main ['main] []))]
              (reverse (Unit-memory unit))
              (reverse (Unit-forms unit))
              (reverse (Unit-initial unit))
              (if main [(main-form main)] [])))))

;; The definition of each variable: the one with a value, or the last one
(def (final-variables declarations)
  (let (table (make-hash-table-eq))
    (for-each
      (lambda (d)
        (when (and (Declaration? d) (not (storage? d 'typedef)))
          (let (known (hash-get table (Declaration-name d)))
            (unless (or (and known (Declaration-initializer known)) (and (storage? d 'extern) (not (Declaration-initializer d))))
              (hash-put! table (Declaration-name d) d)))))
      declarations)
    table))
;; what comes between can use the name already
(def (declare-early d type sc)
  (let* ((name (Declaration-name d)) (plain? (and (storage? d 'static) (scalar-type? type) (not (hash-key? (addressed-names) name)))))
    (bind! sc name (if plain? (make-Binding 'set name type name #f) (make-Binding 'memory name type (join-name name "%m") 0)))))

;; An `inline` function that isn't static can have another definition, and C can use either. If the library has it, that one is
;; used: those in the headers of glibc and macOS call what is within their library
(def (inline-only? f)
  (let (storage (FunctionDefinition-storage f))
    (and (or (header-inline? f) (and (memq 'inline storage) (memq 'extern storage)))
         (library-name (FunctionDefinition-name f))
         #t)))

;; Such a function in a header isn't one of this module: it's only compiled if something uses it, like a static one
(def (header-inline? f)
  (let (storage (FunctionDefinition-storage f))
    (and (memq 'inline storage) (not (memq 'static storage))
         (not (equal? (location-port (Node-start f)) (c-source-path))))))

;; the `main` of Gerbil takes strings
(def (main-form f)
  (let (n (length (or (FunctionType-parameters (FunctionDefinition-type f)) [])))
    `(c%def (main . args%)
       (c%lib-finish-main
        (c%run-main ,(case n
                       ((0) '(c%lambda (argc argv) (%main)))
                       ((1) '(c%lambda (argc argv) (%main argc)))
                       ((2) '%main)
                       (else (unsupported f "`main` with more than two parameters")))
                    args%)))))
