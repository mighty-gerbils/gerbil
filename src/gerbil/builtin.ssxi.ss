;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; :gerbil/core prelude ssxi
prelude: :gerbil/compiler/ssxi
package: gerbil

;; declare builtin classes in case they are not there
;; this is necessary to recursively bootstrap from unoptimized stage1 builds
;; NOTE this must match :gerbil/runtime/mop-system-classess
(declare-builtin-classes
 (system: t::t ())
 (struct: class::t (t::t)
   (id name flags super fields precedence-list slot-vector slot-table properties
       constructor methods specializer interface initializer))
 (system: object::t (t::t))
 (system: immediate::t (t::t))
 (system: char::t (immediate::t))
 (system: boolean::t (immediate::t))
 (system: atom::t (immediate::t))
 (system: void::t (atom::t))
 (system: eof::t (atom::t))
 (system: true::t (boolean::t atom::t))
 (system: false::t (boolean::t atom::t))
 (system: special::t (atom::t))
 (system: number::t (t::t))
 (system: real::t (number::t))
 (system: integer::t (real::t))
 (system: fixnum::t (integer::t immediate::t))
 (system: bignum::t (integer::t))
 (system: ratnum::t (real::t))
 (system: flonum::t (real::t))
 (system: cpxnum::t (number::t))
 (system: symbolic::t (t::t))
 (system: symbol::t (symbolic::t))
 (system: keyword::t (symbolic::t))
 (system: pair::t (t::t))
 (system: null::t (atom::t))
 (system: sequence::t (t::t))
 (system: vector::t (sequence::t))
 (system: string::t (sequence::t))
 (system: hvector::t (sequence::t))
 (system: u8vector::t (hvector::t))
 (system: s8vector::t (hvector::t))
 (system: u16vector::t (hvector::t))
 (system: s16vector::t (hvector::t))
 (system: u32vector::t (hvector::t))
 (system: s32vector::t (hvector::t))
 (system: u64vector::t (hvector::t))
 (system: s64vector::t (hvector::t))
 (system: f32vector::t (hvector::t))
 (system: f64vector::t (hvector::t))
 (system: values::t (t::t))
 (system: box::t (t::t))
 (system: frame::t (t::t))
 (system: continuation::t (t::t))
 (system: promise::t (t::t))
 (system: weak::t (t::t))
 (system: foreign::t (t::t))
 (system: procedure::t (t::t))
 (system: return::t (t::t))
 (system: time::t (t::t))
 (system: thread::t (t::t))
 (system: thread-group::t (t::t))
 (system: mutex::t (t::t))
 (system: condvar::t (t::t))
 (system: port::t (t::t))
 (system: object-port::t (port::t))
 (system: character-port::t (object-port::t))
 (system: byte-port::t (character-port::t))
 (system: device-port::t (byte-port::t))
 (system: vector-port::t (object-port::t))
 (system: string-port::t (character-port::t))
 (system: u8vector-port::t (byte-port::t))
 (system: raw-device-port::t (port::t))
 (system: tcp-server-port::t (object-port::t))
 (system: udp-port::t (object-port::t))
 (system: directory-port::t (object-port::t))
 (system: event-queue-port::t (object-port::t))
 (system: table::t (t::t))
 (system: readenv::t (t::t))
 (system: writeenv::t (t::t))
 (system: readtable::t (t::t))
 (system: processor::t (t::t))
 (system: vm::t (t::t))
 (system: file-info::t (t::t))
 (system: socket-info::t (t::t))
 (system: address-info::t (t::t)))

;;; signatures for (gambit) scheme primitives
(declare-primitive-predicates
 ;; R5RS
 (boolean? boolean::t)
 (char? char::t)
 (eof-object? eof::t)
 (not false::t)
 (null? null::t)
 (number? number::t)
 (real? real::t)
 (pair? pair::t)
 (procedure? procedure::t)
 (string? string::t)
 (symbol? symbol::t)
 (vector? vector::t)

 ;; R7RS
 (bytevector? u8vector::t)
 (port? port::t)
 (promise? promise::t)
 (exact-integer? integer::t)

 ;; Gambit
 (address-info? address-info::t)
 (box? box::t)
 (condition-variable? condvar::t)
 (continuation? continuation::t)
 (f32vector? f32vector::t)
 (f64vector? f64vector::t)
 (file-info? file-info::t)
 (fixnum? fixnum::t)
 (flonum? flonum::t)
 (foreign? foreign::t)
 (keyword? keyword::t)
 (mutex? mutex::t)
 (processor? processor::t)
 (readtable? readtable::t)
 (s16vector? s16vector::t)
 (s32vector? s32vector::t)
 (s8vector? s8vector::t)
 (table? table::t)
 (thread-group? thread-group::t)
 (time? time::t)
 (thread? thread::t)
 (u16vector? u16vector::t)
 (u32vector? u32vector::t)
 (u8vector? u8vector::t))

(defsyntax (declare-product-rules stx)
  (def (product-rules row)
    (syntax-case row ()
      ((family effect make get ...)
       (with-syntax (((arg ...) (stx-map (lambda (_) #':t) #'(get ...))))
         (let* ((type (resolve-type stx #'(family arg ...)))
                (base (resolve-type->type-descriptor stx (call-method type ':runtime-type))))
           (with-syntax ((name (binding-id (resolve-identifier #'family)))
                         (runtime (binding-id (resolve-identifier base)))
                         (builder (binding-id (resolve-identifier #'make)))
                         ((getter ...) (stx-map (lambda (id) (binding-id (resolve-identifier id))) #'(get ...)))
                         ((index ...) (iota (stx-length #'(get ...))))
                         (arity (stx-length #'(get ...))))
             #'(declare-inference-rules
                (name (name traversal-writes effect))
                (builder (product-builder builder name runtime arity))
                (getter (product-projection getter builder arity index)) ...)))))))
  (syntax-case stx ()
    ((_ row ...)
     (with-syntax (((rules ...) (stx-map product-rules #'(row ...))))
       #'(begin rules ...)))))

(declare-product-rules (Pair write-pair cons car cdr) (Box write-box box unbox))

;; These rules describe result types only. Observing a delayed computation
;; still executes it, and dynamic-wind still executes all three thunks.
(declare-inference-rules
 (identity-result (identity call-result 1 argument 0))
 (force (force observe-or-self promise::t))
 (dynamic-wind (dynamic-wind thunk-result 3 1))
 (with-unwind-protect (with-unwind-protect thunk-result 2 0))
 (with-unwind-protect! (with-unwind-protect! thunk-result 2 0)))

;; The second argument supplies the result, including multiple values.
;; In-memory output ports instead return the accumulated buffer.
(defrules declare-port-results ()
  ((_ (op input ...) ...)
   (declare-inference-rules (op (op call-result 2 invoke 1 input ...)) ...)))

(declare-port-results
 (call-with-port port::t)
 (call-with-input-file port::t)
 (call-with-output-file port::t)
 (call-with-input-process port::t)
 (call-with-output-process port::t)
 (call-with-input-string string-port::t)
 (call-with-input-u8vector u8vector-port::t)
 (call-with-input-vector vector-port::t)
 (with-input-from-port)
 (with-output-to-port)
 (with-input-from-file)
 (with-output-to-file)
 (with-input-from-process)
 (with-output-to-process)
 (with-input-from-string)
 (with-input-from-u8vector)
 (with-input-from-vector))

;; The protected thunk runs once, before either procedure can invoke the
;; handler. The handler itself cannot assume the caller's entry facts.
(declare-inference-rules
 (catch-body (with-catch immediate-thunk 2 1))
 (exception-body (with-exception-handler immediate-thunk 2 1)))

;; Index these rules by the public operation. The path is in access order:
;; cadr follows the cdr (field 1) and then the car (field 0).
(defsyntax (declare-list-rules stx)
  (syntax-case stx ()
    ((_ product ((sequence width) ...) (lookup ...))
     (let ()
       ;; Build each composition from its innermost projection outwards.
       (def (paths prefix fields)
         (let (n (length fields))
           (append
            (if (zero? n) []
              (let (op (stx-identifier #'product "c" prefix "r"))
                [[op (stx-identifier op "##" op) fields]]))
            (if (= n 4) []
              (append (paths (string-append "a" prefix) (append fields [0]))
                      (paths (string-append "d" prefix) (append fields [1])))))))
       (with-syntax ((pair-id (binding-id (resolve-identifier #'product)))
                     ((sequence-id ...) (stx-map (lambda (id) (binding-id (resolve-identifier id))) #'(sequence ...)))
                     (list-id (binding-id (resolve-identifier (stx-car #'(sequence ...)))))
                     ((raw-lookup ...) (stx-map (lambda (id) (stx-identifier id "##" id)) #'(lookup ...)))
                     (((op raw (field ...)) ...) (paths "" [])))
         #'(declare-inference-rules
            (sequence-id (sequence-id spine-shape pair-id pair::t null::t t::t width))
            ...
            (list-extension (pair-id spine-extension list-id))
            ;; Match projects a guarded pair through the native operators.
            (raw-head (##car project-path ##car pair-id pair::t 0))
            (raw-tail (##cdr project-path ##cdr pair-id pair::t 1))
            (proper-list-domain (predicate-domain list? application list-id t::t t::t))
            (length-native (length unchecked-entry ##length) (arity 1) (args-have 0 list-id))
            ;; Only copied prefixes are traversed. A proper final tail makes
            ;; the result proper, with elements drawn from all the operands.
            (append-native (append unchecked-entry ##append) (args-have prefix list-id))
            (append-empty (append call-result 0 type null::t))
            (append-single (append call-result 1 argument 0))
            (append-list (append call-result element-union list-id all) (args-have last list-id))
            ;; On normal return, checking the result's element contract is
            ;; equivalent to checking the same contract on every operand.
            (append-elements (append check-result-elements list-id all))
            ;; These return proper lists on success. Only the element type
            ;; depends on the input, so no separate list premise is needed.
            (list-sort-list (list-sort call-result element-union list-id 1))
            (list-sort!-list (list-sort! call-result element-union list-id 1))
            (filter-list (filter call-result element-union list-id 1))
            (filter!-list (filter! call-result element-union list-id 1))
            (remove-list (remove call-result element-union list-id 1))
            (remove!-list (remove! call-result element-union list-id 1))
            (partition-lists (partition call-result values 2 element-union list-id 1))
            (partition!-lists (partition! call-result values 2 element-union list-id 1))
            (reverse-list (reverse call-result element-union list-id 0))
            (reverse!-list (reverse! call-result element-union list-id 0))
            (lookup (lookup lookup-entry raw-lookup list-id pair-id)) ...
            (op (op project-path raw pair-id pair::t field ...)) ...))))))

(declare-list-rules Pair ((List 1) (PList 2)) (assoc assq assv))

;; The procedure takes one element from each trailing operand unless the
;; rule specifies a fixed call arity and the source of each argument.
(defsyntax (declare-traversal-rules stx)
  (syntax-case stx ()
    ((_ list-type vector-type (visit ...) (reduce ...))
     (with-syntax ((lst (binding-id (resolve-identifier #'list-type)))
                   (vec (binding-id (resolve-identifier #'vector-type))))
       #'(declare-inference-rules
          (list-writers (lst traversal-writes write-pair))
          (vector-fill (vec filled-storage make-vector vector-set! ##vector-set!))
          (vector-writers (vec traversal-writes write-vector))
          (visit (visit element-arguments 0 lst)) ...
          (reduce (reduce traversal-arguments 0 lst 3 elements 2 accumulator 1)) ...
          (map-elements (map element-result 2 0 lst t::t))
          ;; The list cells are fresh even when the elements are shared.
          (map-spine (map fresh-spine lst))
          (list-sort-inputs (list-sort traversal-arguments 0 lst 2 1 1))
          (list-sort!-inputs (list-sort! traversal-arguments 0 lst 2 1 1))
          (vector-map-inputs (vector-map element-arguments 0 vec))
          (vector-map-elements (vector-map element-result 2 0 vec vector::t))
          (vector-for-each-inputs (vector-for-each element-arguments 0 vec))
          (vector-any-inputs (vector-any element-arguments 0 vec))
          (vector-every-inputs (vector-every element-arguments 0 vec))
          (vector-fold-inputs (vector-fold traversal-arguments 0 vec 3 accumulator 1 elements 2))
          (vector-fold-right-inputs (vector-fold-right traversal-arguments 0 vec 3 accumulator 1 elements 2)))))))

(declare-traversal-rules List Vector
  (map for-each filter filter! remove remove! partition partition! any every
   find __find memf __memf remf __remf
   filter-map filter-map1 __filter-map1 filter-map2 __filter-map2
   andmap andmap1 __andmap1 andmap2 __andmap2
   ormap ormap1 __ormap1 ormap2 __ormap2)
  (fold fold-right foldl foldl1 __foldl1 foldl2 __foldl2
   foldr foldr1 __foldr1 foldr2 __foldr2))

;; A car write changes elements. A cdr write may change the entire spine.
;; A successful store also establishes the newly observed field on its receiver.
(declare-inference-rules
 (splice-tail (spine-splice set-cdr! 2 0 1))
 (changed-pair-shape (invalidates write-pair product-shape))
 (changed-box-shape (invalidates write-box product-shape))
 (changed-vector-shape (invalidates write-vector product-shape))
 (changed-template-pair (invalidates write-pair template-shape))
 (changed-template-box (invalidates write-box template-shape))
 (changed-template-vector (invalidates write-vector template-shape))
 (changed-template-pair-input (invalidates write-pair template-input))
 (changed-template-box-input (invalidates write-box template-input))
 (changed-template-vector-input (invalidates write-vector template-input))
 (list-membership (field-query list? proper-spine))
 (car-write (field-store set-car! pair-car))
 (raw-car-write (field-store ##set-car! pair-car))
 (cdr-write (field-store set-cdr! pair-cdr))
 (raw-cdr-write (field-store ##set-cdr! pair-cdr))
 (truncated-spine (proper-spine ?pair) (pair-cdr ?pair ()))
 (cyclic-spine (refutes proper-spine ?pair) (pair-cdr ?pair ?pair)))

(defrules declare-writers ()
  ((_ effect position: i proc ...)
   (declare-inference-rules
    (proc (procedure-effect proc effect)) ...
    (proc (proc writes-argument i)) ...))
  ((_ effect proc ...)
   (declare-inference-rules (proc (procedure-effect proc effect)) ...)))

(declare-writers write-box position: 0 set-box! ##set-box!)
(declare-writers write-pair position: 0
 set-car! ##set-car! set-cdr! ##set-cdr! list-set! ##list-set! reverse! ##reverse! take!)
(declare-writers write-pair position: 1
 filter! partition! remove! delete!)
(declare-writers write-pair
 append! append-reverse! ##append-reverse! concatenate! list-sort! ##list-sort!)

;; Element writes can change the component type without changing the extent.
(declare-writers write-vector position: 0
 vector-set! ##vector-set! vector-cas! ##vector-cas! vector-inc! ##vector-inc!
 vector-fill! ##vector-fill! vector-copy! ##vector-copy!
 subvector-fill! ##subvector-fill!)
(declare-writers write-vector position: 3 subvector-move! ##subvector-move!)

;; For the purpose of writes, the storage is either new or reachable
;; through the indicated argument. A cons shares its tail, not its head.
(declare-inference-rules
 (list-storage (list storage new))
 (cons-storage (cons storage 1))
 (raw-cons-storage (##cons storage 1))
 (tail-storage (cdr storage 0))
 (raw-tail-storage (##cdr storage 0))
 (identity-storage (identity storage 0))
 (box-storage (box storage new))
 (vector-storage (vector storage new))
 (make-vector-storage (make-vector storage new)))

;; Method lookup and interface adaptation write the MOP's caches. Keyword
;; dispatch builds its own argument spine and keyword table. None of these
;; writes affect the caller's containers.
;; Effects of the selected procedure are separate dependencies.
(declare-inference-rules
 (method-caches (__find-method local-effects write-pair write-vector))
 (initializer-cache (__resolve-class-initializer local-effects write-vector))
 (interface-prototype (create-prototype local-effects write-pair write-vector))
 (optional-interface-prototype (try-create-prototype local-effects write-pair write-vector))
 (keyword-arguments (keyword-dispatch local-effects write-pair write-vector)))

;; Success facts refer to the values observed at the check. Comparisons share
;; the same order relation; fixnum comparisons additionally establish the
;; operand representation. A failed generic comparison could involve NaN.
(declare-inference-rules
 ;; These calls observe a procedure value without retaining or invoking it.
 (observe-eq (procedure-observer eq? 2))
 (observe-native-eq (procedure-observer ##eq? 2))
 (observe-eqv (procedure-observer eqv? 2))
 (observe-procedure (procedure-observer procedure? 1))
 (list-predicate-constructor (predicate-constructor list-of? 1))
 (not-test (stable-predicate not))
 (identity-test (stable-predicate eq?))
 (eof-test (stable-predicate eof-object?))
 (fixnum-test (stable-predicate fixnum?))
 (integer-test (stable-predicate integer?))
 (exact-integer-test (stable-predicate exact-integer?))
 (flonum-test (stable-predicate flonum?))
 (native-fixnum-ge-test (stable-predicate ##fx>=))
 (integer-from-fixnum (exact-integer ?x) (fixnum ?x))
 (is-exact-integer (exact-integer ?x) (true exact-integer? ?x))
 (is-flonum (flonum ?x) (true flonum? ?x))
 (native-fixnum-lower-bound (at-most ?y ?x) (fixnum ?x) (true ##fx>= ?x ?y))
 (nonnegative-lower-bound (at-most 0 ?x) (nonnegative ?x))
 (numeric-upper-bound (at-most ?x ?y) (true <= ?x ?y))
 (fixnum-upper-bound (at-most ?x ?y) (true fx<= ?x ?y))
 (numeric-lower-bound (at-most ?x ?y) (true >= ?y ?x))
 (fixnum-lower-bound (at-most ?x ?y) (true fx>= ?y ?x))
 (numeric-chain-left (at-most ?a ?b) (true <= ?a ?b ?c))
 (numeric-chain-right (at-most ?b ?c) (true <= ?a ?b ?c))
 (fixnum-chain-left (at-most ?a ?b) (true fx<= ?a ?b ?c))
 (fixnum-chain-right (at-most ?b ?c) (true fx<= ?a ?b ?c))
 (fixnum-chain-middle (fixnum ?b) (true fx<= ?a ?b ?c))
 (numeric-less (stable-predicate <))
 (numeric-less-equal (stable-predicate <=))
 (numeric-greater-equal (stable-predicate >=))
 (fixnum-greater-equal (stable-predicate fx>=))
 (fixnum-difference (stable-value fx-))
 (fixnum-less (stable-predicate fx<))
 (fixnum-less-equal (stable-predicate fx<=))
 (shrink-extent (invalidates shrink extent))
 (shrink-upper-bound (invalidates shrink before-end))
 (f32vector-shrink!-native (procedure-effect ##f32vector-shrink! shrink))
 (f64vector-shrink!-native (procedure-effect ##f64vector-shrink! shrink))
 (s16vector-shrink!-native (procedure-effect ##s16vector-shrink! shrink))
 (s32vector-shrink!-native (procedure-effect ##s32vector-shrink! shrink))
 (s64vector-shrink!-native (procedure-effect ##s64vector-shrink! shrink))
 (s8vector-shrink!-native (procedure-effect ##s8vector-shrink! shrink))
 (string-shrink!-native (procedure-effect ##string-shrink! shrink))
 (u16vector-shrink!-native (procedure-effect ##u16vector-shrink! shrink))
 (u32vector-shrink!-native (procedure-effect ##u32vector-shrink! shrink))
 (u64vector-shrink!-native (procedure-effect ##u64vector-shrink! shrink))
 (u8vector-shrink!-native (procedure-effect ##u8vector-shrink! shrink))
 (vector-shrink!-native (procedure-effect ##vector-shrink! shrink))
 (is-fixnum (fixnum ?i) (true fixnum? ?i))
 (is-vector (vector ?v) (true vector? ?v))
 (less-from-< (less ?i ?n) (true < ?i ?n))
 (less-from-fx< (less ?i ?n) (true fx< ?i ?n))
 (fx<-left (fixnum ?i) (true fx< ?i ?n))
 (fx<-right (fixnum ?n) (true fx< ?i ?n))
 (fx<=-left (fixnum ?i) (true fx<= ?i ?n))
 (fx<=-right (fixnum ?n) (true fx<= ?i ?n))
 (fx>=-left (fixnum ?x) (true fx>= ?x ?y))
 (fx>=-right (fixnum ?y) (true fx>= ?x ?y))
 (satisfies-fixnum (satisfies fixnum? ?x) (fixnum ?x))
 (satisfies-lower-bound (satisfies >= ?x ?y) (at-most ?y ?x))
 (satisfies-fixnum-range (satisfies fx<= ?a ?b ?c)
   (at-most ?a ?b) (at-most ?b ?c) (fixnum ?a) (fixnum ?b) (fixnum ?c))
 (nonnegative-bound (nonnegative ?i) (at-most 0 ?i))
 (index-before-end (before-end ?v ?i) (extent ?v ?n) (less ?i ?n))
 (index-before-subrange-end (before-end ?v ?i) (extent ?v ?n) (at-most ?end ?n) (less ?i ?end))
 (index-after-subrange-start (nonnegative ?i) (at-most 0 ?start) (at-most ?start ?i))
 (negative-index (refutes nonnegative ?i) (negative ?i))
 (past-end (refutes before-end ?v ?i) (extent ?v ?n) (at-least ?i ?n)))

;; Arithmetic specializations give the accepted arities, homogeneous operand
;; representation, and direct entry. #f for the maximum admits a rest argument.
;; With an obligation, reduce left to right with a binary entry. Its guarded
;; variant returns #f on overflow. Without that variant each step needs proof.
;; An entry without an obligation implements the declared arities directly.
(declare-inference-rules
 ;; The first common domain wins. Flonum arithmetic stays inexact, while
 ;; exact arithmetic can overflow a fixnum. Extrema select an operand.
 (add-result (+ call-result closed-over integer::t flonum::t real::t))
 (subtract-result (- call-result closed-over integer::t flonum::t real::t))
 (multiply-result (* call-result closed-over integer::t flonum::t real::t))
 (modulo-result (modulo call-result closed-over integer::t))
 (quotient-result (quotient call-result closed-over integer::t))
 (floor-quotient-result (floor-quotient call-result closed-over integer::t))
 (abs-result (abs call-result closed-over integer::t flonum::t real::t))
 (sin-result (sin call-result closed-over flonum::t))
 (cos-result (cos call-result closed-over flonum::t))
 (exp-result (exp call-result closed-over flonum::t))
 (atan-result (atan call-result closed-over flonum::t))
 (min-result (min call-result closed-over fixnum::t integer::t flonum::t real::t))
 (max-result (max call-result closed-over fixnum::t integer::t flonum::t real::t))
 (inexact-real-result (inexact call-result maps-domain real::t flonum::t))
 (exact->inexact-real-result (exact->inexact call-result maps-domain real::t flonum::t))
 (struct-copy-result (struct-copy call-result 1 argument 0))
 (unchecked-struct-copy-result (__struct-copy call-result 1 argument 0))
 (fixnum-add (arithmetic-operation + 2 #f fixnum ##fx+ ##fx+? fixnum sum-fits))
 (fixnum-subtract (arithmetic-operation - 2 #f fixnum ##fx- ##fx-? fixnum difference-fits))
 (fixnum-multiply (arithmetic-operation * 2 #f fixnum ##fx* ##fx*? fixnum product-fits))
 (fixnum-divide (arithmetic-operation / 2 #f fixnum ##fxquotient #f fixnum exact-quotient-fits))
 (fixnum-inexact (arithmetic-operation inexact 1 1 fixnum ##fixnum->flonum #f flonum #f))
 (fixnum-exact->inexact (arithmetic-operation exact->inexact 1 1 fixnum ##fixnum->flonum #f flonum #f))
 (flonum-add (arithmetic-operation + 2 #f flonum ##fl+ #f flonum #f))
 (flonum-subtract (arithmetic-operation - 1 #f flonum ##fl- #f flonum #f))
 (flonum-multiply (arithmetic-operation * 2 #f flonum ##fl* #f flonum #f))
 (flonum-divide (arithmetic-operation / 1 #f flonum ##fl/ #f flonum #f))
 (flonum-abs (arithmetic-operation abs 1 1 flonum ##flabs #f flonum #f))
 (flonum-sin (arithmetic-operation sin 1 1 flonum ##flsin #f flonum #f))
 (flonum-cos (arithmetic-operation cos 1 1 flonum ##flcos #f flonum #f))
 (flonum-exp (arithmetic-operation exp 1 1 flonum ##flexp #f flonum #f))
 (flonum-atan (arithmetic-operation atan 1 2 flonum ##flatan #f flonum #f))
 (fixnum-min (arithmetic-operation min 1 #f fixnum ##fxmin #f fixnum #f))
 (fixnum-max (arithmetic-operation max 1 #f fixnum ##fxmax #f fixnum #f))
 (flonum-min (arithmetic-operation min 1 #f flonum ##flmin #f flonum #f))
 (flonum-max (arithmetic-operation max 1 #f flonum ##flmax #f flonum #f))
 (fx+ (arithmetic-variant fx+ + fixnum))
 (fx- (arithmetic-variant fx- - fixnum))
 (fx* (arithmetic-variant fx* * fixnum))
 (fl+ (arithmetic-variant fl+ + flonum))
 (fl- (arithmetic-variant fl- - flonum))
 (fl* (arithmetic-variant fl* * flonum))
 (fl/ (arithmetic-variant fl/ / flonum))
 (fxmin (arithmetic-variant fxmin min fixnum))
 (fxmax (arithmetic-variant fxmax max fixnum))
 (flmin (arithmetic-variant flmin min flonum))
 (flmax (arithmetic-variant flmax max flonum))
 (quotient (arithmetic-operation fxquotient 2 2 fixnum ##fxquotient #f fixnum quotient-fits))
 (remainder (arithmetic-operation fxremainder 2 2 fixnum ##fxremainder #f fixnum divisor-nonzero))
 (modulo (arithmetic-operation fxmodulo 2 2 fixnum ##fxmodulo #f fixnum divisor-nonzero))
 (generic-quotient (arithmetic-variant quotient fxquotient fixnum))
 (generic-remainder (arithmetic-variant remainder fxremainder fixnum))
 (generic-modulo (arithmetic-variant modulo fxmodulo fixnum))
 ;; For an exact dividend and a positive fixnum modulus, even a bignum
 ;; dividend produces a fixnum index in [0, modulus).
 (modulo-result (result-operation modulo exact-modulo))
 (fixnum-modulo-result (result-operation fxmodulo fixnum-modulo))
 (native-modulo-result (result-operation ##fxmodulo fixnum-modulo))
 (exact-modulo-bounds (index-below ?r ?n)
   (exact-modulo ?r ?x ?n) (exact-integer ?x) (fixnum ?n) (less 0 ?n))
 (fixnum-modulo-bounds (index-below ?r ?n) (fixnum-modulo ?r ?x ?n) (less 0 ?n))
 (bounded-index-type (fixnum ?r) (index-below ?r ?n))
 (bounded-index-floor (nonnegative ?r) (index-below ?r ?n))
 (bounded-index-ceiling (less ?r ?n) (index-below ?r ?n))
 (fxwrapquotient (arithmetic-operation fxwrapquotient 2 2 fixnum ##fxwrapquotient #f fixnum divisor-nonzero))
 (fixnum-positive-test (arithmetic-operation positive? 1 1 fixnum ##fxpositive? #f boolean #f))
 (flonum-positive-test (arithmetic-operation positive? 1 1 flonum ##flpositive? #f boolean #f))
 (fixnum-negative-test (arithmetic-operation negative? 1 1 fixnum ##fxnegative? #f boolean #f))
 (flonum-negative-test (arithmetic-operation negative? 1 1 flonum ##flnegative? #f boolean #f))
 (fixnum-zero-test (arithmetic-operation zero? 1 1 fixnum ##fxzero? #f boolean #f))
 (flonum-zero-test (arithmetic-operation zero? 1 1 flonum ##flzero? #f boolean #f))
 (fixnum-even-test (arithmetic-operation even? 1 1 fixnum ##fxeven? #f boolean #f))
 (fixnum-odd-test (arithmetic-operation odd? 1 1 fixnum ##fxodd? #f boolean #f))
 (positive-test (stable-predicate positive?))
 (negative-test (stable-predicate negative?))
 (zero-test (stable-predicate zero?))
 (positive-bound (less 0 ?x) (true positive? ?x))
 (negative-bound (less ?x 0) (true negative? ?x))
 (zero-lower-bound (at-most 0 ?x) (true zero? ?x))
 (zero-upper-bound (at-most ?x 0) (true zero? ?x))
 (positive-fixnum (less 0 ?x) (true fxpositive? ?x))
 (negative-fixnum (less ?x 0) (true fxnegative? ?x))
 (fxzero-lower-bound (at-most 0 ?x) (true fxzero? ?x))
 (fxzero-upper-bound (at-most ?x 0) (true fxzero? ?x))
 (fxpositive-test (stable-predicate fxpositive?))
 (fxnegative-test (stable-predicate fxnegative?))
 (fxzero-test (stable-predicate fxzero?))
 (fixnum-greater (stable-predicate fx>))
 (less-from-fx> (less ?x ?y) (true fx> ?y ?x))
 (positive-divisor (quotient-divisor ?y) (less 0 ?y))
 (below-negative-one (quotient-divisor ?y) (less ?y -1))
 (positive-lower-bound (quotient-divisor ?y) (at-most ?a ?y) (integer< 0 ?a))
 (negative-upper-bound (quotient-divisor ?y) (at-most ?y ?b) (integer< ?b -1))
 (ordinary-quotient (quotient-fits ?x ?y) (binary-operands ?x ?y) (quotient-divisor ?y))
 (exact-quotient (quotient-fits ?x ?y) (exact-quotient-fits ?x ?y))
 (ordinary-remainder (divisor-nonzero ?x ?y) (binary-operands ?x ?y) (quotient-divisor ?y))
 (negative-remainder (divisor-nonzero ?x ?y) (binary-operands ?x ?y) (less ?y 0))
 (minus-one-remainder (divisor-nonzero ?x -1) (fixnum ?x))
 (increment (sum-fits ?x 1) (less ?x ?n) (fixnum ?n))
 (decrement (sum-fits ?x -1) (less ?n ?x) (fixnum ?n))
 (add-zero (sum-fits ?x 0) (fixnum ?x))
 (opposite-signs (sum-fits ?x ?y)
   (binary-operands ?x ?y) (at-most ?x 0) (at-most 0 ?y))
 (ordered-bound (at-most ?x ?y) (less ?x ?y))
 (bounded-sum (sum-fits ?x ?y)
   (binary-operands ?x ?y) (target-fixnum-range ?lo ?hi)
   (at-most ?a ?x) (at-most ?b ?y)
   (integer-result-in-range + ?lo ?a ?b ?hi)
   (at-most ?x ?c) (at-most ?y ?d)
   (integer-result-in-range + ?lo ?c ?d ?hi))
 (sum-commutes (sum-fits ?y ?x) (sum-fits ?x ?y))
 (subtract-one (difference-fits ?x 1) (less ?n ?x) (fixnum ?n))
 (subtract-one-nonnegative (difference-fits ?x 1) (fixnum ?x) (nonnegative ?x))
 (subtract-zero (difference-fits ?x 0) (fixnum ?x))
 (bounded-difference (difference-fits ?x ?y)
   (binary-operands ?x ?y) (target-fixnum-range ?lo ?hi)
   (at-most ?a ?x) (at-most ?y ?d) (integer-result-in-range - ?lo ?a ?d ?hi)
   (at-most ?x ?c) (at-most ?b ?y) (integer-result-in-range - ?lo ?c ?b ?hi))
 (multiply-by-zero (product-fits ?x 0) (fixnum ?x))
 (multiply-by-one (product-fits ?x 1) (fixnum ?x))
 (product-commutes (product-fits ?y ?x) (product-fits ?x ?y))
 (constant-product (product-fits ?x ?y)
   (binary-operands ?x ?y) (target-fixnum-range ?lo ?hi)
   (integer-result-in-range * ?lo ?x ?y ?hi))
 (divide-by-one (exact-quotient-fits ?x 1) (fixnum ?x))
 (constant-quotient (exact-quotient-fits ?x ?y)
   (binary-operands ?x ?y) (target-fixnum-range ?lo ?hi)
   (integer-result-in-range / ?lo ?x ?y ?hi))
 (less-from-> (less ?x ?y) (true > ?y ?x))
 (greater-test (stable-predicate >)))

;; Bitwise operations are closed over fixnums. These rules also apply to
;; operands whose representation was learned from a predicate or a loop.
(defrules declare-fixnum-bitwise ()
  ((_ op fx raw min max)
   (declare-inference-rules
    (op (arithmetic-operation op min max fixnum raw #f fixnum #f))
    (fx (arithmetic-variant fx op fixnum)))))

(declare-fixnum-bitwise bitwise-not  fxnot  ##fxnot  1 1)
(declare-fixnum-bitwise bitwise-and  fxand  ##fxand  1 #f)
(declare-fixnum-bitwise bitwise-ior  fxior  ##fxior  1 #f)
(declare-fixnum-bitwise bitwise-xor  fxxor  ##fxxor  1 #f)
(declare-fixnum-bitwise bitwise-eqv  fxeqv  ##fxeqv  1 #f)
(declare-fixnum-bitwise bitwise-nand fxnand ##fxnand 2 2)
(declare-fixnum-bitwise bitwise-nor  fxnor  ##fxnor  2 2)
(declare-fixnum-bitwise bitwise-andc1 fxandc1 ##fxandc1 2 2)
(declare-fixnum-bitwise bitwise-andc2 fxandc2 ##fxandc2 2 2)
(declare-fixnum-bitwise bitwise-orc1 fxorc1 ##fxorc1 2 2)
(declare-fixnum-bitwise bitwise-orc2 fxorc2 ##fxorc2 2 2)
(declare-fixnum-bitwise bitwise-if fxif ##fxif 3 3)

;; A count in range is enough for a right or wrapping shift. A left
;; arithmetic shift also has to preserve the value, including its sign.
(declare-inference-rules
 (signed-shift-count (signed-shift-count ?k)
   (target-fixnum-range ?lo ?hi) (at-most ?a ?k) (at-most ?k ?b)
   (shift-count-range ?a ?b ?hi))
 (unsigned-shift-count (unsigned-shift-count ?k)
   (signed-shift-count ?k) (at-most ?a ?k) (integer<= 0 ?a))
 (raw-unsigned-count (unsigned-count ?x ?k) (binary-operands ?x ?k) (unsigned-shift-count ?k))
 (signed-count (wrapping-shift ?x ?k) (binary-operands ?x ?k) (signed-shift-count ?k))
 (bit-index (valid-bit-index ?k ?x) (binary-operands ?k ?x) (unsigned-shift-count ?k))
 (shift-zero (left-shift ?x 0) (fixnum ?x))
 (bounded-left-shift (left-shift ?x ?k)
   (binary-operands ?x ?k) (unsigned-shift-count ?k) (target-fixnum-range ?lo ?hi)
   (at-most ?k ?n)
   (at-most ?a ?x) (left-shift-fits ?a ?n ?hi)
   (at-most ?x ?b) (left-shift-fits ?b ?n ?hi))
 (shift-left (signed-shift ?x ?k) (left-shift ?x ?k))
 (shift-right (signed-shift ?x ?k)
   (binary-operands ?x ?k) (signed-shift-count ?k) (at-most ?k ?b) (integer<= ?b 0))
 (arithmetic-shift (arithmetic-operation arithmetic-shift 2 2 fixnum ##fxarithmetic-shift #f fixnum signed-shift))
 (fxarithmetic-shift (arithmetic-variant fxarithmetic-shift arithmetic-shift fixnum))
 (fxarithmetic-shift-left (arithmetic-operation fxarithmetic-shift-left 2 2 fixnum ##fxarithmetic-shift-left #f fixnum left-shift))
 (fxarithmetic-shift-right (arithmetic-operation fxarithmetic-shift-right 2 2 fixnum ##fxarithmetic-shift-right #f fixnum unsigned-count))
 (fxwraparithmetic-shift (arithmetic-operation fxwraparithmetic-shift 2 2 fixnum ##fxwraparithmetic-shift #f fixnum wrapping-shift))
 (fxwraparithmetic-shift-left (arithmetic-operation fxwraparithmetic-shift-left 2 2 fixnum ##fxwraparithmetic-shift-left #f fixnum unsigned-count))
 (fxwraplogical-shift-right (arithmetic-operation fxwraplogical-shift-right 2 2 fixnum ##fxwraplogical-shift-right #f fixnum unsigned-count))
 (fxbit-set? (arithmetic-operation fxbit-set? 2 2 fixnum ##fxbit-set? #f boolean valid-bit-index)))

(defrules declare-arithmetic-comparison ()
  ((_ op fx raw-fx fl raw-fl)
   (declare-inference-rules
    (raw-fx (arithmetic-operation op 2 #f fixnum raw-fx #f boolean #f))
    (raw-fl (arithmetic-operation op 2 #f flonum raw-fl #f boolean #f))
    (fx (arithmetic-variant fx op fixnum))
    (fl (arithmetic-variant fl op flonum)))))

(declare-arithmetic-comparison <  fx<  ##fx<  fl<  ##fl<)
(declare-arithmetic-comparison <= fx<= ##fx<= fl<= ##fl<=)
(declare-arithmetic-comparison =  fx=  ##fx=  fl=  ##fl=)
(declare-arithmetic-comparison >= fx>= ##fx>= fl>= ##fl>=)
(declare-arithmetic-comparison >  fx>  ##fx>  fl>  ##fl>)

;; Base cases use facts from loop entry. Step obligations are queried
;; separately on the path that actually takes the back edge.
(declare-inference-rules
 ;; Ordered natural indices can share a strict bound. A generic step may
 ;; widen, so recover the fixnum representation only inside a live extent.
 ;; Local offsets within an iteration preserve the same ordering. A
 ;; successful bound check on the last index covers the earlier ones.
 (numeric-index-offset (result-operation + index-sum))
 (fixnum-index-offset (result-operation fx+ index-sum))
 (forward-index (index-ordered ?i ?r)
   (index-natural ?i) (index-sum ?r ?i ?d) (integer<= 0 ?d))
 (forward-natural (index-natural ?r) (index-ordered ?i ?r))
 (natural-index-floor (nonnegative ?i) (index-natural ?i))
 (ordered-index-limit (less ?j ?n) (index-ordered ?j ?i) (less ?i ?n))
 (natural-index-type (fixnum ?i) (index-natural ?i) (extent ?v ?n) (less ?i ?n))
 ;; An equality exit bounds an ascending index only if every step is
 ;; exactly one. Keep the tests separate from general comparisons.
 (numeric-index-equality (index-equality =))
 (fixnum-index-equality (index-equality fx=))
 (increment-step (index-step + 1 up))
 (decrement-step (index-step - 1 down))
 (fx-increment-step (index-step fx+ 1 up))
 (fx-decrement-step (index-step fx- 1 down))
 (index-floor-base (index-floor-base ?i)
   (index-start ?i ?s) (fixnum ?s) (nonnegative ?s))
 (index-ceiling-base (index-ceiling-base ?i ?v)
   (index-start ?i ?s) (fixnum ?s) (before-end ?v ?s))
 (index-last-base (index-ceiling-base ?i ?v)
   (index-start-call ?i ?op ?n ?d) (index-step ?op ?d down) (extent ?v ?n))
 (index-floor-step (index-floor-step ?i)
   (index-update ?i ?op ?d) (index-step ?op ?d up) (less ?i ?n) (fixnum ?n))
 (index-ceiling-step (index-ceiling-step ?i)
   (index-update ?i ?op ?d) (index-step ?op ?d down) (nonnegative ?i)))

;; Facts that may cross a local call. A unit step preserves the bound
;; behind it. To keep the other bound we need a strict comparison against
;; an index already inside the same extent. A failed comparison orders
;; its operands only when both are fixnums (in particular, neither is NaN).
(declare-inference-rules
 (failed-upper (less ?y ?x) (false <= ?x ?y) (fixnum ?x) (fixnum ?y))
 (failed-lower (less ?x ?y) (false >= ?x ?y) (fixnum ?x) (fixnum ?y))
 (failed-less (at-most ?y ?x) (false < ?x ?y) (fixnum ?x) (fixnum ?y))
 (failed-greater (at-most ?x ?y) (false > ?x ?y) (fixnum ?x) (fixnum ?y))
 (failed-fx-less (at-most ?y ?x) (false fx< ?x ?y) (fixnum ?x) (fixnum ?y))
 (failed-fx-greater (at-most ?x ?y) (false fx> ?x ?y) (fixnum ?x) (fixnum ?y))
 (failed-eq-at-most (less ?x ?y) (at-most ?x ?y) (false = ?x ?y) (fixnum ?x) (fixnum ?y))
 (failed-eq-at-most-sym (less ?x ?y) (at-most ?x ?y) (false = ?y ?x) (fixnum ?x) (fixnum ?y))
 (failed-fx-eq-at-most (less ?x ?y) (at-most ?x ?y) (false fx= ?x ?y) (fixnum ?x) (fixnum ?y))
 (failed-fx-eq-at-most-sym (less ?x ?y) (at-most ?x ?y) (false fx= ?y ?x) (fixnum ?x) (fixnum ?y))
 (local-fixnum (local-fact fixnum ?i) (fixnum ?i))
 (local-floor (local-fact nonnegative ?i) (nonnegative ?i))
 (local-ceiling (local-fact before-end ?v ?i) (before-end ?v ?i))
 (local-mutable (local-fact mutable ?v) (mutable ?v))
 (local-zero (local-fact before-end ?v ?i)
   (integer-literal ?i 0) (before-end ?v ?last) (nonnegative ?last))
 (local-advance (successor ?r ?i)
   (local-update ?r ?op ?i ?d) (index-step ?op ?d up) (fixnum ?i))
 (local-retreat (predecessor ?r ?i)
   (local-update ?r ?op ?i ?d) (index-step ?op ?d down) (fixnum ?i))
 (successor-type (local-fact fixnum ?r) (successor ?r ?i) (less ?i ?n) (fixnum ?n))
 (predecessor-type (local-fact fixnum ?r) (predecessor ?r ?i) (nonnegative ?i))
 (successor-floor (local-fact nonnegative ?r) (successor ?r ?i) (nonnegative ?i))
 (successor-ceiling (local-fact before-end ?v ?r)
   (successor ?r ?i) (less ?i ?n) (fixnum ?n) (before-end ?v ?n))
 (predecessor-floor (local-fact nonnegative ?r)
   (predecessor ?r ?i) (less ?n ?i) (nonnegative ?n))
 (predecessor-ceiling (local-fact before-end ?v ?r)
   (predecessor ?r ?i) (before-end ?v ?i)))

;; A successful read establishes the element domain of its result. A setter
;; must prove this same domain independently of the receiver and index.
(defsyntax (declare-indexed-family stx)
  (syntax-case stx ()
    ((_ kind element)
     (let (id (lambda parts (apply stx-identifier #'kind parts)))
       (with-syntax ((make (id "make-" #'kind))
                     (pred (id #'kind "?"))
                     (len (id #'kind "-length"))
                     (get (id #'kind "-ref"))
                     (put (id #'kind "-set!"))
                     (raw-len (id "##" #'kind "-length"))
                     (raw-get (id "##" #'kind "-ref"))
                     (raw-put (id "##" #'kind "-set!"))
                     (element-rule (id #'kind "-element"))
                     (read-rule (id #'kind "-read"))
                     (write-rule (id #'kind "-write")))
         #'(declare-inference-rules
            (pred (stable-predicate pred))
            (kind (kind ?v) (true pred ?v))
            (kind (local-fact kind ?v) (kind ?v))
            (make (indexed-constructor make kind))
            (len (indexed-length len raw-len kind))
            (get (indexed-operation get raw-get len ref))
            (put (indexed-operation put raw-put len set!))
            (element-rule (indexed-elements kind pred element))
            (read-rule (public-call get ?v ?i)
              (kind ?v) (fixnum ?i) (nonnegative ?i) (before-end ?v ?i))
            (raw-get (can-lower get raw-get ?v ?i) (public-call get ?v ?i))
            (write-rule (public-call put ?v ?i ?x)
              (kind ?v) (mutable ?v) (fixnum ?i) (nonnegative ?i) (before-end ?v ?i) (element ?x))
            (raw-put (can-lower put raw-put ?v ?i ?x) (public-call put ?v ?i ?x))))))))

;; Width is independent of the target fixnum representation.
(defrules declare-integer-vector ()
  ((_ kind element pred type lo hi)
   (begin
     (declare-indexed-family kind element)
     (declare-inference-rules
      (pred (stable-predicate pred))
      (pred (predicate-domain pred type))
      (kind (element ?x) (true pred ?x))
      (pred (true pred ?x) (element ?x))
      (pred (refutes true pred ?x) (integer-literal ?x ?n) (integer< ?n lo))
      (pred (refutes true pred ?x) (integer-literal ?x ?n) (integer< hi ?n))
      (element (element ?x)
        (exact-integer ?x) (at-most ?a ?x) (at-most ?x ?b)
        (integer<= lo ?a) (integer<= ?b hi))))))

;; Unsigned words are closed under AND, OR and XOR. A left shift needs
;; an upper bound on the significant bits before shifting. Wrapping shifts
;; can change the sign, so only exact shifts supply this relation.
(declare-inference-rules
 (bitwise-and (result-operation bitwise-and bitwise-merge))
 (fxand (result-operation fxand bitwise-merge))
 (bitwise-ior (result-operation bitwise-ior bitwise-union))
 (fxior (result-operation fxior bitwise-union))
 (or-merge (bitwise-merge ?r ?x ?y) (bitwise-union ?r ?x ?y))
 ;; OR cannot clear a set bit. A single bound on the result therefore
 ;; bounds both operands when neither has its sign bit set.
 (or-left (at-most ?x ?n)
   (bitwise-union ?r ?x ?y) (at-most ?r ?n) (nonnegative ?x) (nonnegative ?y))
 (or-right (at-most ?y ?n)
   (bitwise-union ?r ?x ?y) (at-most ?r ?n) (nonnegative ?x) (nonnegative ?y))
 (bitwise-xor (result-operation bitwise-xor bitwise-merge))
 (fxxor (result-operation fxxor bitwise-merge))
 (arithmetic-shift (result-operation arithmetic-shift exact-shift))
 (fxarithmetic-shift (result-operation fxarithmetic-shift exact-shift))
 (fxarithmetic-shift-left (result-operation fxarithmetic-shift-left exact-shift)))

(defrules declare-unsigned-vector ()
  ((_ kind element pred type hi)
   (begin
     (declare-integer-vector kind element pred type 0 hi)
     (declare-inference-rules
      (element (before-end ?v ?i) (extent ?v ?n) (integer< hi ?n) (element ?i))
      (element (element ?r) (bitwise-merge ?r ?x ?y) (element ?x) (element ?y))
      (element (element ?r) (exact-shift ?r ?x ?k) (element ?x)
        (at-most ?x ?b) (left-shift-fits ?b ?k hi))))))

(declare-indexed-family vector operand)
(declare-indexed-family string char)
(declare-inference-rules
 (char-test (stable-predicate char?))
 (is-char (char ?x) (true char? ?x))
 (char->integer (result-operation char->integer character-code))
 (character-code (nonnegative ?i) (character-code ?i ?c)))
(declare-unsigned-vector u8vector  u8 u8? fixnum::t 255)
(declare-integer-vector s8vector  s8 s8? fixnum::t  -128 127)
(declare-unsigned-vector u16vector u16 u16? fixnum::t 65535)
(declare-integer-vector s16vector s16 s16? fixnum::t -32768 32767)
(declare-unsigned-vector u32vector u32 u32? integer::t #xffffffff)
(declare-integer-vector s32vector s32 s32? integer::t #x-80000000 #x7fffffff)
(declare-unsigned-vector u64vector u64 u64? integer::t #xffffffffffffffff)
(declare-integer-vector s64vector s64 s64? integer::t #x-8000000000000000 #x7fffffffffffffff)
(declare-indexed-family f32vector flonum)
(declare-indexed-family f64vector flonum)

(declare-primitive-procedures
 ;; R5RS
 (* number::t number::t effect: (pure))
 (+ number::t number::t effect: (pure))
 (- number::t number::t effect: (pure))
 (/ (number::t . number::t) number::t effect: (pure))
 (< number::t boolean::t effect: (pure))
 (<= number::t boolean::t effect: (pure))
 (= number::t boolean::t effect: (pure))
 (> number::t boolean::t effect: (pure))
 (>= number::t boolean::t effect: (pure))
 (abs (number::t) number::t effect: (pure))
 (acos (number::t) number::t effect: (pure))
 (angle (number::t) number::t effect: (pure))
 (append (:^ List) (:^ List) effect: (alloc))
 (apply [((procedure::t List) t::t unchecked:)
         ((procedure::t t::t . t::t) t::t)])
 (asin (number::t) number::t effect: (pure))
 (assoc [((t::t List) (Maybe :pair) effect: (pure))
         ((t::t List procedure::t) (Maybe :pair))])
 (assq (t::t List) (Maybe :pair) effect: (pure))
 (assv (t::t List) (Maybe :pair) effect: (pure))
 (atan [((number::t) number::t effect: (pure))
        ((number::t number::t) number::t effect: (pure))])
 (caaaar (pair::t) t::t effect: (pure))
 (caaadr (pair::t) t::t effect: (pure))
 (caaar (pair::t) t::t effect: (pure))
 (caadar (pair::t) t::t effect: (pure))
 (caaddr (pair::t) t::t effect: (pure))
 (caadr (pair::t) t::t effect: (pure))
 (caar (pair::t) t::t effect: (pure))
 (cadaar (pair::t) t::t effect: (pure))
 (cadadr (pair::t) t::t effect: (pure))
 (cadar (pair::t) t::t effect: (pure))
 (caddar (pair::t) t::t effect: (pure))
 (cadddr (pair::t) t::t effect: (pure))
 (caddr (pair::t) t::t effect: (pure))
 (cadr (pair::t) t::t effect: (pure))
 (call-with-current-continuation (procedure::t) t::t effect: (continuation-capture) unchecked:)
 (call-with-input-file (t::t procedure::t) t::t effect: (io) unchecked:)
 (call-with-output-file (t::t procedure::t) t::t effect: (io) unchecked:)
 (car (pair::t) t::t effect: (pure) unchecked:)
 (cdaaar (pair::t) t::t effect: (pure))
 (cdaadr (pair::t) t::t effect: (pure))
 (cdaar (pair::t) t::t effect: (pure))
 (cdadar (pair::t) t::t effect: (pure))
 (cdaddr (pair::t) t::t effect: (pure))
 (cdadr (pair::t) t::t effect: (pure))
 (cdar (pair::t) t::t effect: (pure))
 (cddaar (pair::t) t::t effect: (pure))
 (cddadr (pair::t) t::t effect: (pure))
 (cddar (pair::t) t::t effect: (pure))
 (cdddar (pair::t) t::t effect: (pure))
 (cddddr (pair::t) t::t effect: (pure))
 (cdddr (pair::t) t::t effect: (pure))
 (cddr (pair::t) t::t effect: (pure))
 (cdr (pair::t) t::t effect: (pure) unchecked:)
 (ceiling (number::t) number::t effect: (pure))
 (char->integer (char::t) fixnum::t effect: (pure) unchecked:)
 (char-alphabetic? (char::t) boolean::t effect: (pure))
 (char-ci<=? (char::t char::t . char::t) boolean::t effect: (pure) unchecked:)
 (char-ci<? (char::t char::t . char::t) boolean::t effect: (pure) unchecked:)
 (char-ci=? (char::t char::t . char::t) boolean::t effect: (pure) unchecked:)
 (char-ci>=? (char::t char::t . char::t) boolean::t effect: (pure) unchecked:)
 (char-ci>? (char::t char::t . char::t) boolean::t effect: (pure) unchecked:)
 (char-downcase (char::t) char::t effect: (pure))
 (char-lower-case? (char::t) boolean::t effect: (pure))
 (char-numeric? (char::t) boolean::t effect: (pure))
 (char-ready? (char::t) boolean::t effect: (pure))
 (char-upcase (char::t) char::t effect: (pure))
 (char-upper-case? (char::t) boolean::t effect: (pure))
 (char-whitespace? (char::t) boolean::t effect: (pure))
 (char<=? (char::t char::t . char::t) boolean::t effect: (pure) unchecked:)
 (char<? (char::t char::t . char::t) boolean::t effect: (pure) unchecked:)
 (char=? (char::t char::t . char::t) boolean::t effect: (pure) unchecked:)
 (char>=? (char::t char::t . char::t) boolean::t effect: (pure) unchecked:)
 (char>? (char::t char::t . char::t) boolean::t effect: (pure) unchecked:)
 (close-input-port (port::t) void::t effect: (io))
 (close-output-port (port::t) void::t effect: (io))
 (complex? (t::t) boolean::t effect: (pure))
 (cons (t::t t::t) pair::t effect: (alloc))
 (cos (number::t) number::t effect: (pure))
 (current-input-port [(() port::t)
                      ((port::t) void::t)])
 (current-output-port [(() port::t)
                       ((port::t) void::t)])
 (denominator (number::t) number::t effect: (pure))
 (display [((t::t) void::t effect: (io))
           ((t::t port::t) void::t effect: (io))])
 (eq? (t::t t::t) boolean::t effect: (pure))
 (equal? (t::t t::t) boolean::t effect: (pure))
 (eqv? (t::t t::t) boolean::t effect: (pure))
 (even? (number::t) boolean::t effect: (pure))
 (exact->inexact (number::t) number::t effect: (pure))
 (exact? (number::t) boolean::t effect: (pure))
 (exp (number::t) number::t effect: (pure))
 (expt (number::t number::t) number::t effect: (pure))
 (floor (number::t) number::t effect: (pure))
 (for-each [((procedure::t List) void::t unchecked:)
            ((procedure::t List . List) void::t unchecked:)])
 (force (t::t) t::t)
 (gcd number::t number::t effect: (pure))
 (imag-part (number::t) number::t effect: (pure))
 (inexact->exact (number::t) number::t effect: (pure))
 (inexact? (number::t) boolean::t effect: (pure))
 (integer? (t::t) boolean::t effect: (pure))
 (input-port? (t::t) boolean::t effect: (pure))
 (integer->char (fixnum::t) char::t effect: (pure))
 (lcm number::t number::t effect: (pure))
 (length (List) fixnum::t effect: (pure) unchecked:)
 (list? (t::t) boolean::t effect: (pure))
 (list t::t List effect: (alloc))
 (list->string (List) string::t effect: (alloc))
 (list->vector (List) vector::t effect: (alloc))
 (list-ref (List fixnum::t) t::t effect: (pure))
 (list-tail (List fixnum::t) t::t effect: (pure))
 (load (string::t) void::t)
 (log [((number::t) number::t effect: (pure))
       ((number::t number::t) number::t effect: (pure))])
 (magnitude (number::t) number::t effect: (pure))
 (make-polar (number::t number::t) number::t effect: (pure))
 (make-rectangular (number::t number::t) number::t effect: (pure))
 (make-string [((fixnum::t) string::t unchecked:)
               ((fixnum::t char::t) string::t unchecked:)])
 (make-vector [((fixnum::t) vector::t unchecked:)
               ((fixnum::t t::t) vector::t unchecked:)])
 (map [((procedure::t List) List unchecked:)
       ((procedure::t List . List) List unchecked:)])
 (max (number::t . number::t) number::t effect: (pure))
 (member [((t::t List) t::t effect: (pure) unchecked:)
          ((t::t List procedure::t) t::t unchecked:)])
 (memq (t::t List) t::t effect: (pure) unchecked:)
 (memv (t::t List) t::t effect: (pure) unchecked:)
 (min (number::t . number::t) number::t effect: (pure))
 (modulo (number::t number::t) number::t effect: (pure))
 (negative? (number::t) boolean::t effect: (pure))
 (newline [(() void::t effect: (io))
           ((port::t) void::t effect: (io))])
 (number->string [((number::t) string::t effect: (alloc) unchecked:)
                  ((number::t fixnum::t) string::t effect: (alloc) unchecked:)])
 (numerator (number::t) number::t effect: (pure))
 (odd? (number::t) boolean::t effect: (pure))
 (open-input-file (t::t) port::t effect: (io))
 (open-output-file (t::t) port::t effect: (io))
 (output-port? (t::t) boolean::t effect: (pure))
 (peek-char [(() t::t effect: (io))
             ((port::t) t::t effect: (io))])
 (positive? (number::t) boolean::t effect: (pure))
 (quotient (number::t number::t) number::t effect: (pure))
 (rational? (number::t) boolean::t effect: (pure))
 (rationalize (number::t) number::t effect: (pure))
 (read [(() t::t effect: (io) unchecked:)
        ((port::t) t::t effect: (io))])
 (read-char [(() t::t effect: (io) unchecked:)
             ((port::t) t::t effect: (io))])
 (real-part (number::t) number::t effect: (pure))
 (remainder (number::t number::t) number::t effect: (pure))
 (reverse (List) List effect: (alloc) unchecked:)
 (round (number::t) number::t effect: (pure))
 (set-car! (pair::t t::t) void::t effect: (mut) unchecked:)
 (set-cdr! (pair::t t::t) void::t effect: (mut) unchecked:)
 (sin (number::t) number::t effect: (pure))
 (sqrt (number::t) number::t effect: (pure))
 (string char::t string::t effect: (alloc) unchecked:)
 (string->list [((string::t) List effect: (alloc) unchecked:)
                ((string::t fixnum::t) List effect: (alloc))
                ((string::t fixnum::t fixnum::t) List effect: (alloc))])
 (string->number [((string::t) (Maybe :number) effect: (pure) unchecked:)
                  ((string::t fixnum::t) (Maybe :number) effect: (pure) unchecked:)])
 (string->symbol (string::t) symbol::t effect: (pure) unchecked:)
 (string-append string::t string::t effect: (alloc) unchecked:)
 (string-ci<=? (string::t string::t . string::t) boolean::t effect: (pure) unchecked:)
 (string-ci<? (string::t string::t . string::t) boolean::t effect: (pure) unchecked:)
 (string-ci=? (string::t string::t . string::t) boolean::t effect: (pure) unchecked:)
 (string-ci>=? (string::t string::t . string::t) boolean::t effect: (pure) unchecked:)
 (string-ci>? (string::t string::t . string::t) boolean::t effect: (pure) unchecked:)
 (string-copy [((string::t) string::t effect: (alloc) unchecked:)
               ((string::t fixnum::t) string::t effect: (alloc))
               ((string::t fixnum::t fixnum::t) string::t effect: (alloc))])
 (string-fill! [((string::t char::t) string::t effect: (mut) unchecked:)
                ((string::t char::t fixnum::t) string::t effect: (mut))
                ((string::t char::t fixnum::t fixnum::t) string::t effect: (mut))])
 (string-length (string::t) fixnum::t effect: (pure) unchecked:)
 (string-ref (string::t fixnum::t) char::t effect: (pure))
 (##string-ref (string::t fixnum::t) char::t effect: (pure))
 (string-set! (string::t fixnum::t char::t) void::t effect: (mut))
 (string<=? (string::t string::t . string::t) boolean::t effect: (pure) unchecked:)
 (string<? (string::t string::t . string::t) boolean::t effect: (pure) unchecked:)
 (string=? (string::t string::t . string::t) boolean::t effect: (pure) unchecked:)
 (string>=? (string::t string::t . string::t) boolean::t effect: (pure) unchecked:)
 (string>? (string::t string::t . string::t) boolean::t effect: (pure) unchecked:)
 (substring (string::t fixnum::t fixnum::t) string::t effect: (alloc))
 (symbol->string (symbol::t) string::t effect: (pure) unchecked:)
 (tan (number::t number::t) number::t)
 (truncate (number::t) number::t)
 (vector t::t vector::t)
 (vector->list [((vector::t) List effect: (alloc) unchecked:)
                ((vector::t fixnum::t) List effect: (alloc))
                ((vector::t fixnum::t fixnum::t) List effect: (alloc))])
 (vector-fill! [((vector::t t::t) vector::t effect: (mut) unchecked:)
                ((vector::t t::t fixnum::t) vector::t effect: (mut))
                ((vector::t t::t fixnum::t fixnum::t) vector::t effect: (mut))])
 (vector-length (vector::t) fixnum::t effect: (pure) unchecked:)
 (vector-ref (vector::t fixnum::t) t::t effect: (pure))
 (vector-set! (vector::t fixnum::t t::t) void::t effect: (mut))
 (with-input-from-file (t::t procedure::t) t::t effect: (io) unchecked:)
 (with-output-to-file (t::t procedure::t) t::t effect: (io) unchecked:)
 (write [((t::t) void::t effect: (io) unchecked:)
         ((t::t port::t) void::t effect: (io))])
 (write-char [((char::t) void::t effect: (io) unchecked:)
              ((char::t port::t) void::t effect: (io))])
 (zero? (number::t) boolean::t effect: (pure))
 (call-with-values (procedure::t procedure::t) t::t unchecked:)
 (dynamic-wind (procedure::t procedure::t procedure::t) t::t unchecked:)
 (eval [((t::t) t::t effect: (io))
        ((t::t t::t) t::t effect: (io))])
 (values [(() t::t effect: (pure))
          ((t::t) t::t effect: (pure))
          ((t::t . t::t) values::t effect: (pure))])

 ;; R7RS
 (balanced-quotient (number::t number::t) number::t effect: (pure))
 (balanced-remainder (number::t number::t) number::t effect: (pure))
 (balanced/ (number::t number::t) number::t effect: (pure))
 (binary-port? (t::t) boolean::t effect: (pure))
 (boolean=? (boolean::t boolean::t) boolean::t effect: (pure))
 (bytevector fixnum::t u8vector::t effect: (alloc))
 (bytevector-append u8vector::t u8vector::t effect: (alloc) unchecked: ##u8vector-append)
 (bytevector-copy [((u8vector::t) u8vector::t effect: (alloc) unchecked: ##u8vector-copy)
                   ((u8vector::t fixnum::t) u8vector::t effect: (alloc))
                   ((u8vector::t fixnum::t fixnum::t) u8vector::t effect: (alloc))])
 (bytevector-copy! [((u8vector::t fixnum::t u8vector::t) void::t effect: (mut))
                    ((u8vector::t fixnum::t u8vector::t fixnum::t) void::t effect: (mut))
                    ((u8vector::t fixnum::t u8vector::t fixnum::t fixnum::t) void::t effect: (mut))])
 (bytevector-length (u8vector::t) fixnum::t effect: (pure) unchecked: ##u8vector-length)
 (bytevector-u8-ref (u8vector::t fixnum::t) fixnum::t effect: (pure))
 (bytevector-u8-set! (u8vector::t fixnum::t fixnum::t) void::t effect: (mut))

 (call-with-port (port::t procedure::t) t::t effect: (io) unchecked:)
 (ceiling-quotient (number::t number::t) number::t effect: (pure))
 (ceiling-remainder (number::t number::t) number::t effect: (pure))
 (ceiling/ (number::t number::t) (Values :real :real) effect: (pure))
 (char-foldcase (char::t) char::t effect: (pure) unchecked:)
 (close-port (port::t) void::t effect: (io) unchecked:)
 (command-line () List effect: (pure))
 (current-error-port [(() port::t)
                      ((port::t) void::t)])
 (current-jiffy () fixnum::t)
 (current-second () fixnum::t )
 (delete-file (string::t) void::t unchecked:)
 (digit-value (char::t) (Maybe :fixnum) unchecked:)
 (emergency-exit [(() void::t effect: (abort))
                  ((t::t) void::t effect: (abort))])
 (eof-object () eof::t effect: (pure))
 (error-object-irritants (t::t) List effect: (pure))
 (error-object-message (t::t) string::t effect: (pure))
 (error-object? (t::t) boolean::t effect: (pure))
 (euclidean-quotient (number::t number::t) number::t effect: (pure))
 (euclidean-remainder (number::t number::t) number::t effect: (pure))
 (euclidean/ (number::t number::t) number::t effect: (pure))
 (exact (number::t) number::t effect: (pure))
 (exact-integer-sqrt (number::t) number::t effect: (pure))
 (exit [(() void::t effect: (abort))
        ((t::t) void::t effect: (abort))])
 (features () List)
 (file-error? (t::t) boolean::t effect: (pure))
 (file-exists? [((string::t) boolean::t effect: (io) unchecked:)
                ((string::t boolean::t) boolean::t effect: (io) unchecked:)])
 (finite? (number::t) boolean::t effect: (pure))
 (floor-quotient (number::t number::t) number::t effect: (pure))
 (floor-remainder (number::t number::t) number::t effect: (pure))
 (floor/ (number::t number::t) (Values :real :real) effect: (pure))
 (flush-output-port [(() void::t effect: (io))
                     ((port::t) void::t effect: (io))])
 (get-environment-variable (string::t) (Maybe :string))
 (get-environment-variables () List)
 (get-output-bytevector (port::t) u8vector::t effect: (io))
 (get-output-string (port::t) string::t effect: (io))
 (inexact (number::t) number::t effect: (pure))
 (infinite? (number::t) boolean::t effect: (pure))
 (input-port-open? (port::t) boolean::t effect: (io))
 (jiffies-per-second () fixnum::t effect: (pure))
 (list-copy (List) t::t effect: (alloc) unchecked:)
 (list-set! (List fixnum::t t::t) void::t effect: (mut))
 (make-bytevector [((fixnum::t) u8vector::t unchecked: ##make-u8vector)
                   ((fixnum::t char::t) u8vector::t unchecked: ##make-u8vector)])
 (make-list [((fixnum::t) List)
             ((fixnum::t t::t) List)])
 (make-parameter [((t::t) procedure::t)
                  ((t::t procedure::t) procedure::t)
                  ((t::t procedure::t procedure::t) procedure::t)])
 ;;make-promise ; incompatible semantics between r7rs and Gerbil
 (nan? (number::t) boolean::t effect: (pure))
 (open-binary-input-file (string::t) port::t effect: (io))
 (open-binary-output-file (string::t) port::t effect: (io))
 (open-input-bytevector (u8vector::t) port::t effect: (io))
 (open-input-string [(() port::t effect: (io))
                     ((t::t) port::t effect: (io))])
 (open-output-bytevector [(() port::t effect: (io))
                          ((t::t) port::t effect: (io))])
 (open-output-string [(() port::t effect: (io))
                      ((t::t) port::t effect: (io))])
 (output-port-open? (port::t) boolean::t effect: (io))
 (peek-u8 [(() (U :fixnum :eof) effect: (io))
           ((port::t) (U :fixnum :eof) effect: (io))])
 (read-bytevector [((fixnum::t) (U :u8vector :eof) effect: (io))
                   ((fixnum::t port::t) (U :u8vector :eof) effect: (io))])
 (read-bytevector! [((u8vector::t) (U :fixnum :eof) effect: (io mut))
                    ((u8vector::t port::t) (U :fixnum :eof) effect: (io mut))
                    ((u8vector::t port::t fixnum::t) (U :fixnum :eof) effect: (io mut))
                    ((u8vector::t port::t fixnum::t fixnum::t) (U :fixnum :eof) effect: (io mut))])
 (read-error? (t::t) boolean::t effect: (pure))
 (read-line [(() t::t effect: (io))
             ((port::t) t::t effect: (io))
             ((port::t t::t) t::t effect: (io))
             ((port::t t::t boolean::t) t::t effect: (io))
             ((port::t t::t boolean::t fixnum::t) t::t effect: (io))])
 (read-string [((fixnum::t) (U :string :eof) effect: (io))
               ((fixnum::t port::t) (U :string :eof) effect: (io))])
 (read-u8 [(() (U :fixnum :eof) effect: (io))
           ((port::t) (U :fixnum :eof) effect: (io))])
 (round-quotient (number::t number::t) number::t effect: (pure))
 (round-remainder (number::t number::t) number::t effect: (pure))
 (round/ (number::t number::t) (Values :real :real) effect: (pure))
 (square (number::t) number::t effect: (pure))
 (string->utf8 [((string::t) u8vector::t effect: (alloc) unchecked:)
                ((string::t fixnum::t) u8vector::t effect: (alloc))
                ((string::t fixnum::t fixnum::t) u8vector::t effect: (alloc))])
 (string->vector [((string::t) vector::t effect: (alloc))
                  ((string::t fixnum::t) vector::t effect: (alloc))
                  ((string::t fixnum::t fixnum::t) vector::t effect: (alloc))])
 (string-copy! [((string::t fixnum::t string::t) void::t effect: (mut))
                ((string::t fixnum::t string::t fixnum::t) void::t effect: (mut))
                ((string::t fixnum::t string::t fixnum::t fixnum::t) void::t effect: (mut))])
 (string-downcase (string::t) string::t effect: (alloc) unchecked:)
 (string-foldcase (string::t) string::t effect: (alloc) unchecked:)
 (string-for-each (procedure::t string::t . string::t) void::t)
 (string-map (procedure::t string::t . string::t) string::t)
 (string-upcase (string::t) string::t effect: (alloc) unchecked:)
 (symbol=? (symbol::t symbol::t) boolean::t effect: (pure) unchecked:)
 (textual-port? (t::t) boolean::t effect: (pure))
 (truncate-quotient (number::t number::t) number::t effect: (pure))
 (truncate-remainder (number::t number::t) number::t effect: (pure))
 (truncate/ (number::t number::t) (Values :real :real) effect: (pure))
 (u8-ready? [(() boolean::t effect: (io))
             ((port::t) boolean::t effect: (io))])
 (utf8->string [((u8vector::t) string::t effect: (alloc) unchecked:)
                ((u8vector::t fixnum::t) string::t effect: (alloc))
                ((u8vector::t fixnum::t fixnum::t) string::t effect: (alloc))])
 (vector->string [((vector::t) string::t effect: (alloc))
                  ((vector::t fixnum::t) string::t effect: (alloc))
                  ((vector::t fixnum::t fixnum::t) string::t effect: (alloc))])
 (vector-append vector::t vector::t effect: (alloc) unchecked:)
 (vector-copy [((vector::t) vector::t effect: (alloc) unchecked:)
               ((vector::t fixnum::t) vector::t effect: (alloc))
               ((vector::t fixnum::t fixnum::t) vector::t effect: (alloc))])
 (vector-copy! [((vector::t fixnum::t vector::t) void::t effect: (mut))
                ((vector::t fixnum::t vector::t fixnum::t) void::t effect: (mut))
                ((vector::t fixnum::t vector::t fixnum::t fixnum::t) void::t effect: (mut))])
 (vector-for-each (procedure::t vector::t . vector::t) void::t)
 (vector-map (procedure::t vector::t . vector::t) vector::t)
 (write-bytevector [((u8vector::t) void::t effect: (io))
                    ((u8vector::t port::t) void::t effect: (io))
                    ((u8vector::t port::t fixnum::t) void::t effect: (io))
                    ((u8vector::t port::t fixnum::t fixnum::t) void::t effect: (io))])
 (write-shared [((t::t) void::t effect: (io))
                ((t::t port::t) void::t effect: (io))])
 (write-simple [((t::t) void::t effect: (io))
                ((t::t port::t) void::t effect: (io))])
 (write-string [((string::t) void::t effect: (io))
                ((string::t port::t) void::t effect: (io))
                ((string::t port::t fixnum::t) void::t effect: (io))
                ((string::t port::t fixnum::t fixnum::t) void::t effect: (io))])
 (write-u8 [((fixnum::t) void::t effect: (io))
            ((fixnum::t port::t) void::t effect: (io))])
 ;; Gambit
 (##find-interned-keyword (string::t) (Maybe :keyword))
 (##thread-end-with-uncaught-exception! (t::t) void::t effect: (abort))
 (##fifo->string (pair::t fixnum::t fixnum::t) string::t)
 (##fifo->u8vector (pair::t fixnum::t fixnum::t) u8vector::t)
 (##find-interned-symbol (string::t) (Maybe :symbol))
 (abort (t::t) void::t effect: (abort))
 (acosh (number::t) number::t effect: (pure))
 (address-info-family (address-info::t) symbol::t effect: (pure))
 (address-info-protocol (address-info::t) symbol::t effect: (pure))
 (address-info-socket-info (address-info::t) socket-info::t effect: (pure))
 (address-info-socket-type (address-info::t) symbol::t effect: (pure))
 (address-infos t::t List effect: (io))
 (all-bits-set? (integer::t integer::t) boolean::t effect: (pure))
 (any [((procedure::t List) t::t unchecked:)
       ((procedure::t List . List) t::t unchecked:)])
 (any-bit-set? (integer::t integer::t) boolean::t effect: (pure))
 (any-bits-set?  (integer::t integer::t) boolean::t effect: (pure))
 (append! t::t t::t effect: (mut))
 (append-reverse (List List) t::t effect: (alloc) unchecked:)
 (append-reverse! (List List) t::t effect: (mut) unchecked:)
 (apropos [((string::t) void::t effect: (io))
           ((string::t port::t) void::t effect: (io))])
 (arithmetic-shift (integer::t integer::t) integer::t effect: (pure))
 (asinh (number::t) number::t effect: (pure))
 (atanh (number::t) number::t effect: (pure))
 (bit-count (integer::t) fixnum::t effect: (pure))
 (bit-field (integer::t fixnum::t fixnum::t) integer::t effect: (pure))
 (bit-field-any? (integer::t fixnum::t fixnum::t) boolean::t effect: (pure))
 (bit-field-clear (integer::t fixnum::t fixnum::t) integer::t effect: (pure))
 (bit-field-every? (integer::t fixnum::t fixnum::t) boolean::t effect: (pure))
 (bit-field-replace (integer::t integer::t fixnum::t fixnum::t) integer::t effect: (pure))
 (bit-field-replace-same (integer::t integer::t fixnum::t fixnum::t) integer::t effect: (pure))
 (bit-field-reverse (integer::t fixnum::t fixnum::t) integer::t effect: (pure))
 (bit-field-rotate (integer::t integer::t fixnum::t fixnum::t) integer::t effect: (pure))
 (bit-field-set (integer::t fixnum::t fixnum::t) integer::t effect: (pure))
 (bit-set? (integer::t integer::t) boolean::t effect: (pure))
 (bit-swap (fixnum::t fixnum::t integer::t) integer::t effect: (pure))
 (bits boolean::t integer::t effect: (pure))
 (bits->list [((integer::t) List effect: (alloc))
              ((integer::t fixnum::t) List effect: (alloc))])
 (bits->vector [((integer::t) vector::t effect: (alloc))
                ((integer::t fixnum::t) vector::t effect: (alloc))])
 (bitwise-and integer::t integer::t effect: (pure))
 (bitwise-andc1 (integer::t integer::t) integer::t effect: (pure))
 (bitwise-andc2 (integer::t integer::t) integer::t effect: (pure))
 (bitwise-eqv integer::t integer::t effect: (pure))
 (bitwise-fold (procedure::t t::t integer::t) t::t)
 (bitwise-for-each (procedure::t integer::t) t::t)
 (bitwise-if (integer::t integer::t integer::t) integer::t effect: (pure))
 (bitwise-ior integer::t integer::t effect: (pure))
 (bitwise-merge (integer::t integer::t integer::t) integer::t effect: (pure))
 (bitwise-nand (integer::t integer::t) integer::t effect: (pure))
 (bitwise-nor (integer::t integer::t) integer::t effect: (pure))
 (bitwise-not (integer::t) integer::t effect: (pure))
 (bitwise-orc1 (integer::t integer::t) integer::t effect: (pure))
 (bitwise-orc2 (integer::t integer::t) integer::t effect: (pure))
 (bitwise-unfold (procedure::t procedure::t procedure::t t::t) List effect: (pure))
 (bitwise-xor integer::t integer::t effect: (pure))
 (box (t::t) box::t effect: (alloc))
 ;;break
 (call-with-input-process (t::t procedure::t) t::t effect: (io))
 (call-with-input-string (t::t procedure::t) t::t effect: (io))
 (call-with-input-u8vector (t::t procedure::t) t::t effect: (io))
 (call-with-input-vector (t::t procedure::t) t::t effect: (io))
 (call-with-output-process (t::t procedure::t) t::t effect: (io))
 (call-with-output-string [((t::t procedure::t) string::t effect: (io))
                           ((procedure::t) string::t effect: (io))])
 (call-with-output-u8vector [((t::t procedure::t) u8vector::t effect: (io))
                             ((procedure::t) u8vector::t effect: (io))])
 (call-with-output-vector [((t::t procedure::t) vector::t effect: (io))
                           ((procedure::t) vector::t effect: (io))])
 (call/cc (procedure::t) t::t effect: (continuation-capture) unchecked: ##call-with-current-continuation)
 (car+cdr (pair::t) values::t effect: (pure))
 ;;cfun-conversion-exception-arguments
 ;;cfun-conversion-exception-code
 ;;cfun-conversion-exception-message
 ;;cfun-conversion-exception-procedure
 ;;cfun-conversion-exception?
 ;; TODO uncomment these for char-set support [needs system class too]
 ;; char-set
 ;; char-set->list
 ;; char-set->string
 ;; char-set-adjoin
 ;; char-set-adjoin!
 ;; char-set-any
 ;; char-set-complement
 ;; char-set-complement!
 ;; Keep Gambit's checked entry point: character sets have no system class yet.
 (char-set-contains? (t::t char::t) boolean::t effect: (pure))
 ;; char-set-copy
 ;; char-set-count
 ;; char-set-cursor
 ;; char-set-cursor-next
 ;; char-set-delete
 ;; char-set-delete!
 ;; char-set-diff+intersection
 ;; char-set-diff+intersection!
 ;; char-set-difference
 ;; char-set-difference!
 ;; char-set-every
 ;; char-set-filter
 ;; char-set-filter!
 ;; char-set-fold
 ;; char-set-for-each
 ;; char-set-hash
 ;; char-set-intersection
 ;; char-set-intersection!
 ;; char-set-map
 ;; char-set-ref
 ;; char-set-size
 ;; char-set-unfold
 ;; char-set-unfold!
 ;; char-set-union
 ;; char-set-union!
 ;; char-set-xor
 ;; char-set-xor!
 ;; char-set<=
 ;; char-set=
 ;; char-set?
 (circular-list t::t pair::t)
 (circular-list? (t::t) boolean::t effect: (pure))
 (clear-bit-field (fixnum::t fixnum::t integer::t) integer::t effect: (pure))
 ;; command-args
 ;; command-name
 ;; compilation-target
 ;; compile-file
 ;; compile-file-to-target
 (concatenate [((List) t::t effect: (alloc))
               ((List List) t::t effect: (alloc))])
 (concatenate! [((List) t::t effect: (mut))
                ((List List) t::t effect: (mut))])
 (condition-variable-broadcast! (condvar::t) void::t effect: (io))
 (condition-variable-name (condvar::t) t::t effect: (pure))
 (condition-variable-signal! (condvar::t) void::t effect: (io))
 (condition-variable-specific (condvar::t) t::t effect: (pure))
 (condition-variable-specific-set! (condvar::t t::t) void::t effect: (mut))
 (configure-command-string () string::t effect: (pure))
 (conjugate (number::t) number::t effect: (pure))
 (cons* (t::t t::t . t::t) pair::t effect: (alloc))
 (console-port () port::t)
 (continuation-capture (procedure::t) t::t effect: (continuation-capture) unchecked: ##continuation-capture)
 (continuation-graft (continuation::t procedure::t . t::t) t::t effect: (abort) unchecked:)
 (continuation-return (continuation::t . t::t) t::t effect: (abort) unchecked:)
 (copy-bit (fixnum::t integer::t boolean::t) integer::t effect: (pure))
 (copy-bit-field (fixnum::t fixnum::t integer::t integer::t) integer::t effect: (pure))
 (copy-file (string::t string::t) void::t effect: (io) unchecked:)
 (cosh (number::t) number::t effect: (pure))
 (cpu-time () flonum::t effect: (io))
 (create-directory (t::t) void::t effect: (io))
 (create-fifo (t::t) void::t effect: (io))
 (create-link (string::t string::t) void::t effect: (io) unchecked:)
 (create-symbolic-link (string::t string::t) void::t effect: (io) unchecked:)
 (create-temporary-directory [(() string::t effect: (io))
                              ((t::t) string::t effect: (io))])
 (current-directory [(() string::t effect: (io))
                     ((string::t) void::t effect: (io))])
 (current-exception-handler [(() procedure::t)
                             ((procedure::t) void::t)])
 (current-processor () processor::t)
 (current-readtable [(() readtable::t)
                     ((readtable::t) void::t)])
 (current-thread () thread::t)
 (current-time () time::t effect: (io))
 (current-user-interrupt-handler [(() procedure::t)
                                  ((procedure::t) void::t)])
 ;; datum->syntax
 ;;datum-parsing-exception-kind
 ;;datum-parsing-exception-parameters
 ;;datum-parsing-exception-readenv
 ;;datum-parsing-exception?
 ;;dead-end
 ;;deadlock-exception?
 ;;default-user-interrupt-handler
 ;;defer-user-interrupts
 (delete [((t::t List) t::t effect: (alloc))
          ((t::t List procedure::t) t::t effect: (alloc))])
 (delete! [((t::t List) t::t effect: (mut))
           ((t::t List procedure::t) t::t effect: (mut))])
 (delete-directory (string::t) void::t effect: (io) unchecked:)
 (delete-file-or-directory [((string::t) void::t effect: (io) unchecked:)
                            ((string::t boolean::t) void::t effect: (io) unchecked:)])
 (directory-files [(() List effect: (io))
                   ((t::t) List effect: (io))])
 ;;display-continuation-backtrace
 ;;display-continuation-dynamic-environment
 ;;display-continuation-environment
 (display-exception [((t::t) void::t effect: (io))
                     ((t::t port::t) void::t effect: (io))])
 ;;display-exception-in-context
 ;;display-procedure-environment
 ;;divide-by-zero-exception-arguments
 ;;divide-by-zero-exception-procedure
 ;;divide-by-zero-exception?
 (dotted-list? (t::t) boolean::t effect: (pure))
 (drop (t::t fixnum::t) t::t effect: (pure))
 (drop-right (t::t fixnum::t) t::t effect: (alloc))
 (drop-right! (t::t fixnum::t) t::t effect: (mut))
 (eighth (List) t::t effect: (pure))
 ;;end-of-char-set?
 (eq?-hash (t::t) fixnum::t effect: (io))
 (equal?-hash (t::t) fixnum::t effect: (pure))
 (eqv?-hash (t::t) fixnum::t effect: (io))
 ;;err-code->string
 ;;error
 ;;error-exception-message
 ;;error-exception-parameters
 ;;error-exception?
 (every (procedure::t List . List) t::t unchecked:)
 (every-bit-set? (integer::t integer::t) boolean::t effect: (pure))
 ;;executable-path
 ;;expression-parsing-exception-kind
 ;;expression-parsing-exception-parameters
 ;;expression-parsing-exception-source
 ;;expression-parsing-exception?
 (extract-bit-field (fixnum::t fixnum::t integer::t) integer::t effect: (pure))
 (f32vector flonum::t f32vector::t effect: (alloc))
 (f32vector->list [((f32vector::t) List effect: (alloc))
                   ((f32vector::t fixnum::t) List effect: (alloc))
                   ((f32vector::t fixnum::t fixnum::t) List effect: (alloc))])
 (f32vector-append f32vector::t f32vector::t effect: (alloc))
 (f32vector-concatenate [((List) f32vector::t effect: (alloc))
                         ((List f32vector::t) f32vector::t effect: (alloc))])
 (f32vector-copy [((f32vector::t) f32vector::t effect: (alloc) unchecked:)
                  ((f32vector::t fixnum::t) f32vector::t effect: (alloc))
                  ((f32vector::t fixnum::t fixnum::t) f32vector::t effect: (alloc))])
 (f32vector-copy! [((f32vector::t fixnum::t f32vector::t) void::t effect: (mut))
                   ((f32vector::t fixnum::t f32vector::t fixnum::t) void::t effect: (mut))
                   ((f32vector::t fixnum::t f32vector::t fixnum::t fixnum::t) void::t effect: (mut))])
 (f32vector-fill! [((f32vector::t flonum::t) void::t effect: (mut) unchecked:)
                   ((f32vector::t flonum::t fixnum::t) void::t effect: (mut))
                   ((f32vector::t flonum::t fixnum::t fixnum::t) void::t effect: (mut))])
 (f32vector-length (f32vector::t) fixnum::t effect: (pure) unchecked:)
 (f32vector-ref (f32vector::t fixnum::t) flonum::t effect: (pure))
 (f32vector-set (f32vector::t fixnum::t flonum::t) f32vector::t effect: (alloc))
 (f32vector-set! (f32vector::t fixnum::t flonum::t) void::t effect: (mut))
 (f32vector-shrink! (f32vector::t fixnum::t) void::t effect: (mut shrink))
 (f32vector-swap! (f32vector::t fixnum::t fixnum::t) void::t effect: (mut))
 (f64vector flonum::t f64vector::t effect: (alloc))
 (f64vector->list [((f64vector::t) List effect: (alloc))
                   ((f64vector::t fixnum::t) List effect: (alloc))
                   ((f64vector::t fixnum::t fixnum::t) List effect: (alloc))])
 (f64vector-append f64vector::t f64vector::t effect: (alloc))
 (f64vector-concatenate [((List) f64vector::t effect: (alloc))
                         ((List f64vector::t) f64vector::t effect: (alloc))])
 (f64vector-copy [((f64vector::t) f64vector::t effect: (alloc) unchecked:)
                  ((f64vector::t fixnum::t) f64vector::t effect: (alloc))
                  ((f64vector::t fixnum::t fixnum::t) f64vector::t effect: (alloc))])
 (f64vector-copy! [((f64vector::t fixnum::t f64vector::t) void::t effect: (mut))
                   ((f64vector::t fixnum::t f64vector::t fixnum::t) void::t effect: (mut))
                   ((f64vector::t fixnum::t f64vector::t fixnum::t fixnum::t) void::t effect: (mut))])
 (f64vector-fill! [((f64vector::t flonum::t) void::t effect: (mut) unchecked:)
                   ((f64vector::t flonum::t fixnum::t) void::t effect: (mut))
                   ((f64vector::t flonum::t fixnum::t fixnum::t) void::t effect: (mut))])
 (f64vector-length (f64vector::t) fixnum::t effect: (pure) unchecked:)
 (f64vector-ref (f64vector::t fixnum::t) flonum::t effect: (pure))
 (f64vector-set (f64vector::t fixnum::t flonum::t) f64vector::t effect: (alloc))
 (f64vector-set! (f64vector::t fixnum::t flonum::t) void::t effect: (mut))
 (f64vector-shrink! (f64vector::t fixnum::t) void::t effect: (mut shrink))
 (f64vector-swap! (f64vector::t fixnum::t fixnum::t) void::t effect: (mut))
 (fifth (List) t::t effect: (pure))
 (file-attributes (string::t) fixnum::t effect: (io))
 (file-creation-time (string::t) time::t effect: (io))
 (file-device (string::t) integer::t effect: (io))
 ;;file-exists-exception-arguments
 ;;file-exists-exception-procedure
 ;;file-exists-exception?
 (file-group (string::t) fixnum::t effect: (io))
 (file-info [((string::t) file-info::t effect: (io) unchecked:)
             ((string::t boolean::t) file-info::t effect: (io) unchecked:)])
 (file-info-attributes (file-info::t) fixnum::t effect: (pure) unchecked:)
 (file-info-creation-time (file-info::t) time::t effect: (pure) unchecked:)
 (file-info-device (file-info::t) integer::t effect: (pure) unchecked:)
 (file-info-group (file-info::t) fixnum::t effect: (pure) unchecked:)
 (file-info-inode (file-info::t) integer::t effect: (pure) unchecked:)
 (file-info-last-access-time (file-info::t) time::t effect: (pure) unchecked:)
 (file-info-last-change-time (file-info::t) time::t effect: (pure) unchecked:)
 (file-info-last-modification-time (file-info::t) time::t effect: (pure) unchecked:)
 (file-info-mode (file-info::t) fixnum::t effect: (pure) unchecked:)
 (file-info-number-of-links (file-info::t) fixnum::t effect: (pure) unchecked:)
 (file-info-owner (file-info::t) fixnum::t effect: (pure) unchecked:)
 (file-info-size (file-info::t) integer::t effect: (pure) unchecked:)
 (file-info-type (file-info::t) fixnum::t effect: (pure) unchecked:)
 (file-inode (string::t) integer::t effect: (io))
 (file-last-access-and-modification-times-set! [((string::t) void::t effect: (io))
                                                ((string::t t::t) void::t effect: (io))
                                                ((string::t t::t t::t) void::t effect: (io))])
 (file-last-access-time (string::t) time::t effect: (io))
 (file-last-change-time (string::t) time::t effect: (io))
 (file-last-modification-time (string::t) time::t effect: (io))
 (file-mode (string::t) fixnum::t effect: (io))
 (file-number-of-links (string::t) fixnum::t effect: (io))
 (file-owner (string::t) fixnum::t effect: (io))
 (file-size (string::t) integer::t effect: (io))
 (file-type (string::t) fixnum::t effect: (io))
 (filter (procedure::t List) List effect: (alloc) unchecked:)
 (filter! (procedure::t List) List effect: (mut))
 (first (List) t::t effect: (pure))
 (first-set-bit (integer::t) fixnum::t effect: (pure) unchecked:)
 (fixnum->flonum (fixnum::t) flonum::t effect: (pure) unchecked:)
 ;;fixnum-overflow-exception-arguments
 ;;fixnum-overflow-exception-procedure
 ;;fixnum-overflow-exception?

 (fl* flonum::t flonum::t effect: (pure) unchecked:)
 (fl+ flonum::t flonum::t effect: (pure) unchecked:)
 (fl* flonum::t flonum::t effect: (pure) unchecked:)
 (fl- flonum::t flonum::t effect: (pure) unchecked:)
 (fl/ flonum::t flonum::t effect: (pure) unchecked:)
 (fl< flonum::t boolean::t effect: (pure) unchecked:)
 (fl<= flonum::t boolean::t effect: (pure) unchecked:)
 (fl= flonum::t boolean::t effect: (pure) unchecked:)
 (fl> flonum::t boolean::t effect: (pure) unchecked:)
 (fl>= flonum::t boolean::t effect: (pure) unchecked:)
 (flabs (flonum::t) flonum::t effect: (pure) unchecked:)
 (flacos (flonum::t) flonum::t effect: (pure) unchecked:)
 (flacosh (flonum::t) flonum::t effect: (pure) unchecked:)
 (flasin (flonum::t) flonum::t effect: (pure) unchecked:)
 (flasinh (flonum::t) flonum::t effect: (pure) unchecked:)
 (flatan [((flonum::t) flonum::t effect: (pure) unchecked:)
          ((flonum::t flonum::t) flonum::t effect: (pure) unchecked:)])
 (flatanh (flonum::t) flonum::t effect: (pure) unchecked:)
 (flceiling (flonum::t) flonum::t effect: (pure) unchecked:)
 (flcos (flonum::t) flonum::t effect: (pure) unchecked:)
 (flcosh (flonum::t) flonum::t effect: (pure) unchecked:)
 (fldenominator (flonum::t) flonum::t effect: (pure) unchecked:)
 (fleven? (flonum::t) boolean::t effect: (pure) unchecked:)
 (flexp (flonum::t) flonum::t effect: (pure) unchecked:)
 (flexpm1 (flonum::t) flonum::t effect: (pure) unchecked:)
 (flexpt (flonum::t flonum::t) flonum::t effect: (pure) unchecked:)
 (flfinite? (flonum::t) boolean::t effect: (pure) unchecked:)
 (flfloor (flonum::t) flonum::t effect: (pure) unchecked:)
 (flhypot (flonum::t flonum::t) flonum::t effect: (pure) unchecked:)
 (flilogb (flonum::t) flonum::t effect: (pure) unchecked:)
 (flinfinite? (flonum::t) boolean::t effect: (pure) unchecked:)
 (flinteger? (flonum::t) boolean::t effect: (pure) unchecked:)
 (fllog (flonum::t) flonum::t effect: (pure) unchecked:)
 (fllog1p (flonum::t) flonum::t effect: (pure) unchecked:)
 (flmax (flonum::t . flonum::t) flonum::t effect: (pure) unchecked:)
 (flmin (flonum::t . flonum::t) flonum::t effect: (pure) unchecked:)
 (flnan? (flonum::t) boolean::t effect: (pure) unchecked:)
 (flnegative? (flonum::t) boolean::t effect: (pure) unchecked:)
 (flnumerator (flonum::t) flonum::t effect: (pure) unchecked:)
 (flodd? (flonum::t) boolean::t effect: (pure) unchecked:)
 (flpositive? (flonum::t) boolean::t effect: (pure) unchecked:)
 (flround (flonum::t) flonum::t effect: (pure) unchecked:)
 (flscalbn (flonum::t) flonum::t effect: (pure) unchecked:)
 (flsin (flonum::t) flonum::t effect: (pure) unchecked:)
 (flsinh (flonum::t) flonum::t effect: (pure) unchecked:)
 (flsqrt (flonum::t) flonum::t effect: (pure) unchecked:)
 (flsquare (flonum::t) flonum::t effect: (pure) unchecked:)
 (fltan (flonum::t) flonum::t effect: (pure) unchecked:)
 (fltanh (flonum::t) flonum::t effect: (pure) unchecked:)
 (fltruncate (flonum::t) flonum::t effect: (pure) unchecked:)
 (flzero? (flonum::t) boolean::t effect: (pure) unchecked:)
 (fold (procedure::t t::t List . List) t::t)
 (fold-right (procedure::t t::t List . List) t::t)
 (force-output [(() void::t effect: (io))
                ((port::t) void::t effect: (io))
                ((port::t fixnum::t) void::t effect: (io))])
 (foreign-address (foreign::t) integer::t effect: (pure))
 (foreign-release! (foreign::t) void::t effect: (io))
 (foreign-released? (foreign::t) boolean::t effect: (pure))
 (foreign-tags (foreign::t) List effect: (pure))
 (fourth (List) t::t effect: (pure))
 ;; Checked fixnum arithmetic raises on overflow or division by zero. The
 ;; arithmetic rules select these entries after proving their preconditions.
 (fx* fixnum::t fixnum::t effect: (pure))
 (fx+ fixnum::t fixnum::t effect: (pure))
 (fx- (fixnum::t . fixnum::t) fixnum::t effect: (pure))
 (##fx* fixnum::t fixnum::t effect: (pure))
 (##fx+ fixnum::t fixnum::t effect: (pure))
 (##fx- (fixnum::t . fixnum::t) fixnum::t effect: (pure))
 (fx< fixnum::t boolean::t effect: (pure) unchecked:)
 (fx<= fixnum::t boolean::t effect: (pure) unchecked:)
 (fx= fixnum::t boolean::t effect: (pure) unchecked:)
 (fx> fixnum::t boolean::t effect: (pure) unchecked:)
 (fx>= fixnum::t boolean::t effect: (pure) unchecked:)
 (fxabs (fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxand fixnum::t fixnum::t effect: (pure) unchecked:)
 (fxandc1 (fixnum::t fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxandc2 (fixnum::t fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxarithmetic-shift (fixnum::t fixnum::t) fixnum::t effect: (pure))
 (fxarithmetic-shift-left (fixnum::t fixnum::t) fixnum::t effect: (pure))
 (fxarithmetic-shift-right (fixnum::t fixnum::t) fixnum::t effect: (pure))
 (fxbit-count (fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxbit-set? (fixnum::t fixnum::t) boolean::t effect: (pure))
 (fxeqv fixnum::t fixnum::t effect: (pure) unchecked:)
 (fxeven? (fixnum::t) boolean::t effect: (pure) unchecked:)
 (fxfirst-set-bit (fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxif (fixnum::t fixnum::t fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxior fixnum::t fixnum::t effect: (pure) unchecked:)
 (fxlength (fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxmax (fixnum::t . fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxmin (fixnum::t . fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxmodulo (fixnum::t fixnum::t) fixnum::t effect: (pure))
 (##fxmodulo (fixnum::t fixnum::t) fixnum::t effect: (pure))
 (fxnand (fixnum::t fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxnegative? (fixnum::t) boolean::t effect: (pure) unchecked:)
 (fxnor (fixnum::t fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxnot (fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxodd? (fixnum::t) boolean::t effect: (pure) unchecked:)
 (fxorc1 (fixnum::t fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxorc2 (fixnum::t fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxpositive? (fixnum::t) boolean::t effect: (pure) unchecked:)
 (fxquotient (fixnum::t fixnum::t) fixnum::t effect: (pure))
 (##fxquotient (fixnum::t fixnum::t) fixnum::t effect: (pure))
 (fxremainder (fixnum::t fixnum::t) fixnum::t effect: (pure))
 (##fxremainder (fixnum::t fixnum::t) fixnum::t effect: (pure))
 (fxsquare (fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxwrap* fixnum::t fixnum::t effect: (pure) unchecked:)
 (fxwrap+ fixnum::t fixnum::t effect: (pure) unchecked:)
 (fxwrap- fixnum::t fixnum::t effect: (pure) unchecked:)
 (fxwrapabs (fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxwraparithmetic-shift (fixnum::t fixnum::t) fixnum::t effect: (pure))
 (fxwraparithmetic-shift-left (fixnum::t fixnum::t) fixnum::t effect: (pure))
 (fxwraplogical-shift-right (fixnum::t fixnum::t) fixnum::t effect: (pure))
 (fxwrapquotient (fixnum::t fixnum::t) fixnum::t effect: (pure))
 (fxwrapsquare (fixnum::t) fixnum::t effect: (pure) unchecked:)
 (fxxor fixnum::t fixnum::t effect: (pure) unchecked:)
 (fxzero? (fixnum::t) boolean::t effect: (pure) unchecked:)

 ;;gc-report-set!
 ;;generate-proper-tail-calls

 (gensym [(() symbol::t effect: (alloc) unchecked:)
          ((symbol::t) symbol::t effect: (alloc) unchecked:)])
 (get-output-u8vector (port::t) u8vector::t effect: (io))
 (get-output-vector (port::t) vector::t effect: (io))
 (getenv [((string::t) string::t effect: (pure) unchecked:)
          ((string::t t::t) t::t effect: (pure) unchecked:)])

 ;; TODO add group-info::t
 ;;group-info
 ;;group-info-gid
 ;;group-info-members
 ;;group-info-name
 ;;group-info?

 ;;heap-overflow-exception?
 ;;help
 ;;help-browser

 ;;TODO add host-info::t
 ;;host-info
 ;;host-info-addresses
 ;;host-info-aliases
 ;;host-info-name
 ;;host-info?

 (host-name () string::t effect: (pure) unchecked:)
 (identity (t::t) t::t effect: (pure))

 ;;inactive-thread-exception-arguments
 ;;inactive-thread-exception-procedure
 ;;inactive-thread-exception?

 ;;nitial-current-directory

 ;;initialized-thread-exception-arguments
 ;;initialized-thread-exception-procedure
 ;;initialized-thread-exception?

 (input-port-byte-position [((port::t) integer::t effect: (io))
                            ((port::t integer::t) integer::t effect: (io))
                            ((port::t integer::t fixnum::t) integer::t effect: (io))])
 (input-port-bytes-buffered (port::t) integer::t effect: (io))
 (input-port-char-position (port::t) integer::t effect: (io))
 (input-port-characters-buffered (port::t) integer::t effect: (io))
 (input-port-column (port::t) integer::t effect: (io))
 (input-port-line (port::t) integer::t effect: (io))
 (input-port-readtable (port::t) integer::t effect: (io))
 (input-port-readtable-set! (port::t readtable::t) void::t effect: (mut io))
 (input-port-timeout-set! [((port::t t::t) void::t effect: (mut io))
                           ((port::t t::t procedure::t) void::t effect: (mut io))])
 (integer-length (integer::t) fixnum::t effect: (pure))
 (integer-nth-root (integer::t integer::t) integer::t effect: (pure))
 (integer-sqrt (integer::t) integer::t effect: (pure))

 ;;invalid-hash-number-exception-arguments
 ;;invalid-hash-number-exception-procedure
 ;;invalid-hash-number-exception?
 ;;invalid-utf8-encoding-exception-arguments
 ;;invalid-utf8-encoding-exception-procedure
 ;;invalid-utf8-encoding-exception?

 (iota [((fixnum::t) List effect: (alloc) unchecked:)
        ((fixnum::t number::t) List effect: (alloc) unchecked:)
        ((fixnum::t number::t number::t) List effect: (alloc) unchecked:)])

 ;;join-timeout-exception-arguments
 ;;join-timeout-exception-procedure
 ;;join-timeout-exception?

 (keyword->string (keyword::t) string::t effect: (pure) unchecked:)

 ;;keyword-expected-exception-arguments
 ;;keyword-expected-exception-procedure
 ;;keyword-expected-exception?

 ;; Gambit uses the low 29 bits for both keyword and symbol hashes.
 (keyword-hash (keyword::t) (:~ u32? : fixnum::t) effect: (pure) unchecked:)

 (last (pair::t) t::t effect: (pure) unchecked:)
 (last-pair (pair::t) pair::t effect: (pure) unchecked:)
 (length+ (List) fixnum::t effect: (pure) unchecked:)

 ;;length-mismatch-exception-arg-id
 ;;length-mismatch-exception-arguments
 ;;length-mismatch-exception-procedure
 ;;length-mismatch-exception?
 ;;link-flat
 ;;link-incremental

 (list->bits (List) integer::t effect: (pure))

 ;; TODO char-set::t
 ;;list->char-set
 ;;list->char-set!

 (list->f32vector (List) f32vector::t effect: (alloc))
 (list->f64vector (List) f64vector::t effect: (alloc))
 (list->s16vector (List) s16vector::t effect: (alloc))
 (list->s32vector (List) s32vector::t effect: (alloc))
 (list->s64vector (List) s64vector::t effect: (alloc))
 (list->s8vector (List) s8vector::t effect: (alloc))
 (list->table (List . t::t) table::t effect: (alloc))
 (list->u16vector (List) u16vector::t effect: (alloc))
 (list->u32vector (List) u32vector::t effect: (alloc))
 (list->u64vector (List) u64vector::t effect: (alloc))
 (list->u8vector (List) u8vector::t effect: (alloc))
 (list-set (List fixnum::t t::t) t::t effect: (alloc))
 (list-sort (procedure::t List) List effect: (alloc) unchecked:)
 (list-sort! (procedure::t List) List effect: (mut) unchecked:)
 (list-tabulate (fixnum::t procedure::t) List effect: (alloc) unchecked:)
 (list= (procedure::t . List) boolean::t)

 ;;mailbox-receive-timeout-exception-arguments
 ;;mailbox-receive-timeout-exception-procedure
 ;;mailbox-receive-timeout-exception?
 ;;main
 ;;make-bitwise-generator

 (make-condition-variable [(() condvar::t effect: (alloc))
                           ((t::t) condvar::t effect: (alloc))])
 (make-f32vector [((fixnum::t) f32vector::t unchecked:)
                  ((fixnum::t flonum::t) f32vector::t unchecked:)])
 (make-f64vector [((fixnum::t) f64vector::t unchecked:)
                  ((fixnum::t flonum::t) f64vector::t unchecked:)])
 (make-mutex [(() mutex::t effect: (alloc))
              ((t::t) mutex::t effect: (alloc))])
 ;; TODO random-source::t
 ;;make-random-source

 (make-root-thread [((procedure::t) thread::t effect: (io))
                    ((procedure::t t::t) thread::t effect: (io))
                    ((procedure::t t::t thread-group::t) thread::t effect: (io))
                    ((procedure::t t::t thread-group::t port::t) thread::t effect: (io))
                    ((procedure::t t::t thread-group::t port::t port::t) thread::t effect: (io))])
 (make-s16vector [((fixnum::t) s16vector::t effect: (alloc) unchecked:)
                  ((fixnum::t fixnum::t) s16vector::t effect: (alloc) unchecked:)])
 (make-s32vector [((fixnum::t) s32vector::t effect: (alloc) unchecked:)
                  ((fixnum::t fixnum::t) s32vector::t effect: (alloc) unchecked:)])
 (make-s64vector [((fixnum::t) s64vector::t effect: (alloc) unchecked:)
                  ((fixnum::t fixnum::t) s64vector::t effect: (alloc) unchecked:)])
 (make-s8vector [((fixnum::t) s8vector::t effect: (alloc) unchecked:)
                 ((fixnum::t fixnum::t) s8vector::t effect: (alloc) unchecked:)])
 (make-table t::t table::t effect: (alloc))
 (make-thread [((procedure::t) thread::t effect: (alloc))
               ((procedure::t t::t) thread::t effect: (alloc))
               ((procedure::t t::t thread-group::t) thread::t effect: (alloc))])
 (make-thread-group [(() thread-group::t effect: (io))
                     ((t::t) thread-group::t effect: (io))
                     ;; Parent can be a thread group or #f (detached).
                     ((t::t t::t) thread-group::t effect: (io))])
 ;;make-tls-context
 (make-u16vector [((fixnum::t) u16vector::t effect: (alloc) unchecked:)
                  ((fixnum::t fixnum::t) u16vector::t effect: (alloc) unchecked:)])
 (make-u32vector [((fixnum::t) u32vector::t effect: (alloc) unchecked:)
                  ((fixnum::t integer::t) u32vector::t effect: (alloc) unchecked:)])
 (make-u64vector [((fixnum::t) u64vector::t effect: (alloc) unchecked:)
                  ((fixnum::t integer::t) u64vector::t effect: (alloc) unchecked:)])
 (make-u8vector [((fixnum::t) u8vector::t effect: (alloc) unchecked:)
                 ((fixnum::t fixnum::t) u8vector::t effect: (alloc) unchecked:)])
 (make-will (t::t procedure::t) weak::t effect: (io))

 ;;module-not-found-exception-arguments
 ;;module-not-found-exception-procedure
 ;;module-not-found-exception?

 ;; TODO loader integration
 ;;module-search-order-add!
 ;;module-search-order-reset!
 ;;module-whitelist-add!
 ;;module-whitelist-reset!

 ;;multiple-c-return-exception?

 (mutex-lock! [((mutex::t) void::t effect: (io))
               ((mutex::t t::t) void::t effect: (io))
               ((mutex::t t::t thread::t) void::t effect: (io))])
 (mutex-name (mutex::t) t::t effect: (pure))
 (mutex-specific (mutex::t) t::t effect: (pure))
 (mutex-specific-set! (mutex::t t::t) void::t effect: (mut))
 (mutex-state (mutex::t) t::t effect: (pure))
 (mutex-unlock! [((mutex::t) void::t effect: (io))
                 ((mutex::t condvar::t) void::t effect: (io))
                 ((mutex::t condvar::t t::t) void::t effect: (io))])

 ;; TODO network-info::t
 ;;network-info
 ;;network-info-aliases
 ;;network-info-name
 ;;network-info-number
 ;;network-info?

 (ninth (List) t::t effect: (pure))

 ;;no-such-file-or-directory-exception-arguments
 ;;no-such-file-or-directory-exception-procedure
 ;;no-such-file-or-directory-exception?
 ;;noncontinuable-exception-reason
 ;;noncontinuable-exception?
 ;;nonempty-input-port-character-buffer-exception-arguments
 ;;nonempty-input-port-character-buffer-exception-procedure
 ;;nonempty-input-port-character-buffer-exception?
 ;;nonprocedure-operator-exception-arguments
 ;;nonprocedure-operator-exception-code
 ;;nonprocedure-operator-exception-operator
 ;;nonprocedure-operator-exception-rte
 ;;nonprocedure-operator-exception?
 ;;not-in-compilation-context-exception-arguments
 ;;not-in-compilation-context-exception-procedure
 ;;not-in-compilation-context-exception?

 (not-pair? (t::t) boolean::t effect: (pure))
 (null-list? (t::t) boolean::t effect: (pure))


 ;;number-of-arguments-limit-exception-arguments
 ;;number-of-arguments-limit-exception-procedure
 ;;number-of-arguments-limit-exception?

 (object->serial-number (t::t) fixnum::t effect: (io))
 (object->string [((t::t) string::t effect: (pure))
                  ((t::t fixnum::t) string::t effect: (pure))])
 (object->u8vector [((t::t) u8vector::t effect: (pure))
                    ((t::t procedure::t) u8vector::t effect: (io))])
 (open-directory (t::t) port::t effect: (io))
 (open-dummy (t::t) port::t effect: (io))
 (open-event-queue (t::t) port::t effect: (io))
 (open-file (t::t) port::t effect: (io))
 (open-input-process (t::t) port::t effect: (io))
 (open-input-u8vector [(() port::t effect: (io))
                       ((t::t) port::t effect: (io))])
 (open-input-vector [(() port::t effect: (io))
                     ((t::t) port::t effect: (io))])
 (open-output-bytevector [(() port::t effect: (io))
                          ((t::t) port::t effect: (io))])
 (open-output-process (t::t) port::t effect: (io))
 (open-output-u8vector [(() port::t effect: (io))
                        ((t::t) port::t effect: (io))])
 (open-output-vector [(() port::t effect: (io))
                      ((t::t) port::t effect: (io))])
 (open-process (t::t) port::t effect: (io))
 (open-string [(() port::t effect: (io))
               ((t::t) port::t effect: (io))])
 (open-string-pipe [(() (Values :port :port) effect: (io))
                    ((t::t) (Values :port :port) effect: (io))
                    ((t::t t::t) (Values :port :port) effect: (io))])
 (open-tcp-client (t::t) port::t effect: (io))
 (open-tcp-server (t::t) port::t effect: (io))
 (open-u8vector [(() port::t effect: (io))
                 ((t::t) port::t effect: (io))])
 (open-u8vector-pipe [(() (Values :port :port) effect: (io))
                      ((t::t) (Values :port :port) effect: (io))
                      ((t::t t::t) (Values :port :port) effect: (io))])
 (open-udp (t::t) port::t effect: (io))
 (open-vector [(() port::t effect: (io))
               ((t::t) port::t effect: (io))])
 (open-vector-pipe [(() (Values :port :port) effect: (io))
                    ((t::t) (Values :port :port) effect: (io))
                    ((t::t t::t) (Values :port :port) effect: (io))])

 ;;os-exception-arguments
 ;;os-exception-code
 ;;os-exception-message
 ;;os-exception-procedure
 ;;os-exception?

 (output-port-byte-position [((port::t) integer::t effect: (io))
                             ((port::t integer::t) integer::t effect: (io))
                             ((port::t integer::t fixnum::t) integer::t effect: (io))])
 (output-port-char-position (port::t) integer::t effect: (io))
 (output-port-column (port::t) integer::t effect: (io))
 (output-port-line (port::t) integer::t effect: (io))
 (output-port-readtable (port::t) readtable::t effect: (io))
 (output-port-readtable-set! (port::t readtable::t) void::t effect: (mut io))
 (output-port-timeout-set! [((port::t t::t) void::t effect: (mut io))
                            ((port::t t::t procedure::t) void::t effect: (mut io))])
 (output-port-width (port::t) fixnum::t effect: (pure))
 (partition (procedure::t List) values::t effect: (alloc))
 (partition!(procedure::t List) values::t effect: (mut))
 (path-directory (string::t) string::t effect: (alloc))
 (path-expand [((string::t) string::t effect: (io))
               ((string::t string::t) string::t effect: (alloc))])
 (path-extension (string::t) string::t effect: (alloc))
 (path-normalize [((string::t) string::t effect: (io))
                  ((string::t boolean::t) string::t effect: (io))
                  ((string::t boolean::t string::t) string::t effect: (io))])
 (path-strip-directory (string::t) string::t effect: (alloc))
 (path-strip-extension (string::t) string::t effect: (alloc))
 (path-strip-trailing-directory-separator (string::t) string::t effect: (alloc))
 (path-strip-volume (string::t) string::t effect: (alloc))
 (path-volume (string::t) string::t effect: (alloc))

 ;;permission-denied-exception-arguments
 ;;permission-denied-exception-procedure
 ;;permission-denied-exception?
 ;;poll-point
 ;;port-io-exception-handler-set!
 ;;port-settings-set!

 (pp [((t::t) void::t effect: (io))
      ((t::t port::t) void::t effect: (io))])
 (pretty-print [((t::t) void::t effect: (io))
                ((t::t port::t) void::t effect: (io))])
 ;;primordial-exception-handler
 (print t::t void::t effect: (io))
 (println t::t void::t effect: (io))
 (process-pid (port::t) fixnum::t effect: (pure))
 (process-status [((port::t) fixnum::t effect: (io))
                  ((port::t t::t) fixnum::t effect: (io))
                  ((port::t t::t t::t) fixnum::t effect: (io))])
 (process-times () f64vector::t effect: (io))
 (processor-id (processor::t) fixnum::t effect: (pure))
 (proper-list? (t::t) boolean::t effect: (pure))

 ;; TODO protocol-info::t
 ;;protocol-info
 ;;protocol-info-aliases
 ;;protocol-info-name
 ;;protocol-info-number
 ;;protocol-info?

 ;;r7rs-raise
 ;;r7rs-raise-continuable
 ;;r7rs-with-exception-handler
 ;; raise

 (random-f64vector (fixnum::t) f64vector::t effect: (io))
 (random-integer (integer::t) integer::t effect: (io))
 (random-real () flonum::t effect: (io))

 ;; TODO random-source::t
 ;;random-source-make-f64vectors
 ;;random-source-make-integers
 ;;random-source-make-reals
 ;;random-source-make-u8vectors
 ;;random-source-pseudo-randomize!
 ;;random-source-randomize!
 ;;random-source-state-ref
 ;;random-source-state-set!
 ;;random-source?
 ;;random-u8vector

 ;;range-exception-arg-id
 ;;range-exception-arguments
 ;;range-exception-procedure
 ;;range-exception?

 (read-all [(() List effect: (io))
            ((t::t) List effect: (io))
            ((t::t procedure::t) List effect: (io))])
 (read-file-string (t::t) string::t effect: (io))
 (read-file-string-list (t::t) List effect: (io))
 (read-file-u8vector (t::t) u8vector::t effect: (io))
 (read-substring [((string::t fixnum::t fixnum::t) fixnum::t effect: (io mut))
                  ((string::t fixnum::t fixnum::t port::t) fixnum::t effect: (io mut))
                  ((string::t fixnum::t fixnum::t port::t fixnum::t) fixnum::t effect: (io mut))])
 (read-subu8vector [((u8vector::t fixnum::t fixnum::t) fixnum::t effect: (io mut))
                    ((u8vector::t fixnum::t fixnum::t port::t) fixnum::t effect: (io mut))
                    ((u8vector::t fixnum::t fixnum::t port::t fixnum::t) fixnum::t effect: (io mut))])
 (readtable-case-conversion? (readtable::t) boolean::t effect: (pure))
 (readtable-case-conversion?-set (readtable::t boolean::t) readtable::t effect: (alloc))
 (readtable-comment-handler (readtable::t) t::t effect: (pure))
 (readtable-comment-handler-set (readtable::t procedure::t) readtable::t effect: (alloc))
 (readtable-eval-allowed? (readtable::t) boolean::t effect: (pure))
 (readtable-eval-allowed?-set (readtable::t boolean::t) readtable::t effect: (alloc))
 (readtable-keywords-allowed? (readtable::t) boolean::t effect: (pure))
 (readtable-keywords-allowed?-set (readtable::t boolean::t) readtable::t effect: (alloc))
 (readtable-max-unescaped-char (readtable::t) t::t effect: (pure))
 (readtable-max-unescaped-char-set (readtable::t t::t) readtable::t effect: (alloc))
 (readtable-max-write-length (readtable::t) t::t effect: (pure))
 (readtable-max-write-length-set (readtable::t integer::t) readtable::t effect: (alloc))
 (readtable-max-write-level (readtable::t) t::t effect: (pure))
 (readtable-max-write-level-set (readtable::t integer::t) readtable::t effect: (alloc))
 (readtable-sharing-allowed? (readtable::t) boolean::t effect: (pure))
 (readtable-sharing-allowed?-set (readtable::t boolean::t) readtable::t effect: (alloc))
 (readtable-start-syntax (readtable::t) t::t effect: (pure))
 (readtable-start-syntax-set (readtable::t t::t) readtable::t effect: (alloc))
 (readtable-write-cdr-read-macros? (readtable::t) boolean::t effect: (pure))
 (readtable-write-cdr-read-macros?-set (readtable::t boolean::t) readtable::t effect: (alloc))
 (readtable-write-extended-read-macros? (readtable::t) boolean::t effect: (pure))
 (readtable-write-extended-read-macros?-set (readtable::t boolean::t) readtable::t effect: (alloc))
 (real-time () flonum::t effect: (io))
 (remove (procedure::t List) List effect: (alloc))
 (remove! (procedure::t List) List effect: (mut))
 (remq (t::t List) t::t effect: (alloc))
 (rename-file [((string::t string::t) void::t effect: (io) unchecked:)
               ((string::t string::t boolean::t) void::t effect: (io) unchecked:)])

 ;;repl-backtrace-detail-level
 ;;repl-highlight-source-level
 ;;repl-error-port
 ;;repl-input-port
 ;;repl-output-port
 ;;repl-result-history-max-length-set!
 ;;repl-result-history-ref

 (replace-bit-field (fixnum::t fixnum::t integer::t integer::t) integer::t effect: (pure))
 (reverse! (List) List effect: (mut))

 ;;rpc-remote-error-exception-arguments
 ;;rpc-remote-error-exception-message
 ;;rpc-remote-error-exception-procedure
 ;;rpc-remote-error-exception?

 (s16vector fixnum::t s16vector::t effect: (alloc))
 (s16vector->list [((s16vector::t) List effect: (alloc))
                   ((s16vector::t fixnum::t) List effect: (alloc))
                   ((s16vector::t fixnum::t fixnum::t) List effect: (alloc))])
 (s16vector-append s16vector::t s16vector::t effect: (alloc))
 (s16vector-concatenate [((List) s16vector::t effect: (alloc))
                         ((List s16vector::t) s16vector::t effect: (alloc))])
 (s16vector-copy [((s16vector::t) s16vector::t effect: (alloc) unchecked:)
                  ((s16vector::t fixnum::t) s16vector::t effect: (alloc))
                  ((s16vector::t fixnum::t fixnum::t) s16vector::t effect: (alloc))])
 (s16vector-copy! [((s16vector::t fixnum::t s16vector::t) void::t effect: (mut))
                   ((s16vector::t fixnum::t s16vector::t fixnum::t) void::t effect: (mut))
                   ((s16vector::t fixnum::t s16vector::t fixnum::t fixnum::t) void::t effect: (mut))])
 (s16vector-fill! [((s16vector::t fixnum::t) void::t effect: (mut) unchecked:)
                   ((s16vector::t fixnum::t fixnum::t) void::t effect: (mut))
                   ((s16vector::t fixnum::t fixnum::t fixnum::t) void::t effect: (mut))])
 (s16vector-length (s16vector::t) fixnum::t effect: (pure) unchecked:)
 (s16vector-ref (s16vector::t fixnum::t) (:~ s16?) effect: (pure))
 (s16vector-set (s16vector::t fixnum::t (:~ s16?)) s16vector::t effect: (alloc))
 (s16vector-set! (s16vector::t fixnum::t (:~ s16?)) void::t effect: (mut))
 (s16vector-shrink! (s16vector::t fixnum::t) void::t effect: (mut shrink))
 (s16vector-swap! (s16vector::t fixnum::t fixnum::t) void::t effect: (mut))

 (s32vector fixnum::t s32vector::t effect: (alloc))
 (s32vector->list [((s32vector::t) List effect: (alloc))
                   ((s32vector::t fixnum::t) List effect: (alloc))
                   ((s32vector::t fixnum::t fixnum::t) List effect: (alloc))])
 (s32vector-append s32vector::t s32vector::t effect: (alloc))
 (s32vector-concatenate [((List) s32vector::t effect: (alloc))
                         ((List s32vector::t) s32vector::t effect: (alloc))])
 (s32vector-copy [((s32vector::t) s32vector::t effect: (alloc) unchecked:)
                  ((s32vector::t fixnum::t) s32vector::t effect: (alloc))
                  ((s32vector::t fixnum::t fixnum::t) s32vector::t effect: (alloc))])
 (s32vector-copy! [((s32vector::t fixnum::t s32vector::t) void::t effect: (mut))
                   ((s32vector::t fixnum::t s32vector::t fixnum::t) void::t effect: (mut))
                   ((s32vector::t fixnum::t s32vector::t fixnum::t fixnum::t) void::t effect: (mut))])
 (s32vector-fill! [((s32vector::t integer::t) void::t effect: (mut) unchecked:)
                   ((s32vector::t integer::t fixnum::t) void::t effect: (mut))
                   ((s32vector::t integer::t fixnum::t fixnum::t) void::t effect: (mut))])
 (s32vector-length (s32vector::t) fixnum::t effect: (pure) unchecked:)
 (s32vector-ref (s32vector::t fixnum::t) (:~ s32?) effect: (pure))
 (s32vector-set (s32vector::t fixnum::t (:~ s32?)) s32vector::t effect: (alloc))
 (s32vector-set! (s32vector::t fixnum::t (:~ s32?)) void::t effect: (mut))
 (s32vector-shrink! (s32vector::t fixnum::t) void::t effect: (mut shrink))
 (s32vector-swap! (s32vector::t fixnum::t fixnum::t) void::t effect: (mut))

 (s64vector integer::t s64vector::t effect: (alloc))
 (s64vector->list [((s64vector::t) List effect: (alloc))
                   ((s64vector::t fixnum::t) List effect: (alloc))
                   ((s64vector::t fixnum::t fixnum::t) List effect: (alloc))])
 (s64vector-append s64vector::t s64vector::t effect: (alloc))
 (s64vector-concatenate [((List) s64vector::t effect: (alloc))
                         ((List s64vector::t) s64vector::t effect: (alloc))])
 (s64vector-copy [((s64vector::t) s64vector::t effect: (alloc) unchecked:)
                  ((s64vector::t fixnum::t) s64vector::t effect: (alloc))
                  ((s64vector::t fixnum::t integer::t) s64vector::t effect: (alloc))])
 (s64vector-copy! [((s64vector::t fixnum::t s64vector::t) void::t effect: (mut))
                   ((s64vector::t fixnum::t s64vector::t fixnum::t) void::t effect: (mut))
                   ((s64vector::t fixnum::t s64vector::t fixnum::t fixnum::t) void::t effect: (mut))])
 (s64vector-fill! [((s64vector::t integer::t) void::t effect: (mut) unchecked:)
                   ((s64vector::t integer::t fixnum::t) void::t effect: (mut))
                   ((s64vector::t integer::t fixnum::t fixnum::t) void::t effect: (mut))])
 (s64vector-length (s64vector::t) fixnum::t effect: (pure) unchecked:)
 (s64vector-ref (s64vector::t fixnum::t) (:~ s64?) effect: (pure))
 (s64vector-set (s64vector::t fixnum::t (:~ s64?)) s64vector::t effect: (alloc))
 (s64vector-set! (s64vector::t fixnum::t (:~ s64?)) void::t effect: (mut))
 (s64vector-shrink! (s64vector::t fixnum::t) void::t effect: (mut shrink))
 (s64vector-swap! (s64vector::t fixnum::t fixnum::t) void::t effect: (mut))

 (s8vector fixnum::t s8vector::t effect: (alloc))
 (s8vector->list [((s8vector::t) List effect: (alloc))
                  ((s8vector::t fixnum::t) List effect: (alloc))
                  ((s8vector::t fixnum::t fixnum::t) List effect: (alloc))])
 (s8vector-append s8vector::t s8vector::t effect: (alloc))
 (s8vector-concatenate [((List) s8vector::t effect: (alloc))
                        ((List s8vector::t) s8vector::t effect: (alloc))])
 (s8vector-copy [((s8vector::t) s8vector::t effect: (alloc) unchecked:)
                 ((s8vector::t fixnum::t) s8vector::t effect: (alloc))
                 ((s8vector::t fixnum::t fixnum::t) s8vector::t effect: (alloc))])
 (s8vector-copy! [((s8vector::t fixnum::t s8vector::t) void::t effect: (mut))
                  ((s8vector::t fixnum::t s8vector::t fixnum::t) void::t effect: (mut))
                  ((s8vector::t fixnum::t s8vector::t fixnum::t fixnum::t) void::t effect: (mut))])
 (s8vector-fill! [((s8vector::t fixnum::t) void::t effect: (mut) unchecked:)
                  ((s8vector::t fixnum::t fixnum::t) void::t effect: (mut))
                  ((s8vector::t fixnum::t fixnum::t fixnum::t) void::t effect: (mut))])
 (s8vector-length (s8vector::t) fixnum::t effect: (pure) unchecked:)
 (s8vector-ref (s8vector::t fixnum::t) (:~ s8?) effect: (pure))
 (s8vector-set (s8vector::t fixnum::t (:~ s8?)) s8vector::t effect: (alloc))
 (s8vector-set! (s8vector::t fixnum::t (:~ s8?)) void::t effect: (mut))
 (s8vector-shrink! (s8vector::t fixnum::t) void::t effect: (mut shrink))
 (s8vector-swap! (s8vector::t fixnum::t fixnum::t) void::t effect: (mut))

 ;;scheduler-exception-reason
 ;;scheduler-exception?
 ;;script-directory
 ;;script-file

 (second (List) t::t effect: (pure))
 (seconds->time (real::t) time::t effect: (alloc) unchecked:)
 (serial-number->object [((fixnum::t) t::t effect: (io) unchecked:)
                         ((fixnum::t t::t) t::t effect: (io) unchecked:)])

 ;; TODO service-info::t
 ;;service-info
 ;;service-info-aliases
 ;;service-info-name
 ;;service-info-port-number
 ;;service-info-protocol
 ;;service-info?

 (set-box! (box::t t::t) void::t effect: (mut) unchecked:)
 (setenv [((string::t) void::t effect: (io) unchecked:)
          ((string::t string::t) void::t effect: (io) unchecked:)])
 (seventh (List) t::t effect: (pure))

 ;;sfun-conversion-exception-arguments
 ;;sfun-conversion-exception-code
 ;;sfun-conversion-exception-message
 ;;sfun-conversion-exception-procedure
 ;;sfun-conversion-exception?

 (shell-command [((string::t) t::t effect: (io) unchecked:)
                 ((string::t boolean::t) t::t effect: (io) unchecked:)])
 (sinh (number::t) number::t effect: (pure))
 (sixth (List) t::t effect: (pure))

 ;; TODO socket-info::t
 ;;socket-info-address
 ;;socket-info-family
 ;;socket-info-port-number
 ;;socket-info?

 (split-at (t::t fixnum::t) values::t effect: (pure))
 (split-at! (t::t fixnum::t) values::t effect: (mut))

 ;;stack-overflow-exception?
 ;;started-thread-exception-arguments
 ;;started-thread-exception-procedure
 ;;started-thread-exception?
 ;;step
 ;;step-level-set!

 ;; TODO char-set
 ;;string->char-set
 ;;string->char-set!

 (string->keyword (string::t) keyword::t effect: (pure) unchecked:)
 (string->uninterned-keyword [((string::t) keyword::t effect: (pure) unchecked:)
                              ((string::t fixnum::t) keyword::t effect: (pure) unchecked:)])
 (string->uninterned-symbol [((string::t) symbol::t effect: (pure) unchecked:)
                             ((string::t fixnum::t) symbol::t effect: (pure) unchecked:)])
 (string-ci=?-hash (string::t) fixnum::t effect: (pure) unchecked:)
 (string-concatenate [((List) string::t effect: (alloc) unchecked:)
                      ((List string::t) string::t effect: (alloc) unchecked:)])
 (string-contains [((string::t string::t) (Maybe :fixnum) effect: (pure) unchecked:)
                   ((string::t string::t fixnum::t) (Maybe :fixnum) effect: (pure))
                   ((string::t string::t fixnum::t fixnum::t) (Maybe :fixnum) effect: (pure))
                   ((string::t string::t fixnum::t fixnum::t fixnum::t) (Maybe :fixnum) effect: (pure))
                   ((string::t string::t fixnum::t fixnum::t fixnum::t fixnum::t) (Maybe :fixnum) effect: (pure))])
 (string-contains-ci [((string::t string::t) (Maybe :fixnum) effect: (pure) unchecked:)
                      ((string::t string::t fixnum::t) (Maybe :fixnum) effect: (pure))
                      ((string::t string::t fixnum::t fixnum::t) (Maybe :fixnum) effect: (pure))
                      ((string::t string::t fixnum::t fixnum::t fixnum::t) (Maybe :fixnum) effect: (pure))
                      ((string::t string::t fixnum::t fixnum::t fixnum::t fixnum::t) (Maybe :fixnum) effect: (pure))])
 (string-prefix-ci? [((string::t string::t) boolean::t effect: (pure) unchecked:)
                     ((string::t string::t fixnum::t) boolean::t effect: (pure) unchecked:)
                     ((string::t string::t fixnum::t fixnum::t) boolean::t effect: (pure) unchecked:)
                     ((string::t string::t fixnum::t fixnum::t fixnum::t) boolean::t effect: (pure) unchecked:)
                     ((string::t string::t fixnum::t fixnum::t fixnum::t fixnum::t) boolean::t effect: (pure) unchecked:)])
 (string-prefix-length [((string::t string::t) fixnum::t effect: (pure) unchecked:)
                        ((string::t string::t fixnum::t) fixnum::t effect: (pure))
                        ((string::t string::t fixnum::t fixnum::t) fixnum::t effect: (pure))
                        ((string::t string::t fixnum::t fixnum::t fixnum::t) fixnum::t effect: (pure))
                        ((string::t string::t fixnum::t fixnum::t fixnum::t fixnum::t) fixnum::t effect: (pure))])
 (string-prefix-length-ci [((string::t string::t) fixnum::t effect: (pure) unchecked:)
                           ((string::t string::t fixnum::t) fixnum::t effect: (pure))
                           ((string::t string::t fixnum::t fixnum::t) fixnum::t effect: (pure))
                           ((string::t string::t fixnum::t fixnum::t fixnum::t) fixnum::t effect: (pure))
                           ((string::t string::t fixnum::t fixnum::t fixnum::t fixnum::t) fixnum::t effect: (pure))])
 (string-prefix? [((string::t string::t) boolean::t effect: (pure) unchecked:)
                  ((string::t string::t fixnum::t) boolean::t effect: (pure) unchecked:)
                  ((string::t string::t fixnum::t fixnum::t) boolean::t effect: (pure) unchecked:)
                  ((string::t string::t fixnum::t fixnum::t fixnum::t) boolean::t effect: (pure) unchecked:)
                  ((string::t string::t fixnum::t fixnum::t fixnum::t fixnum::t) boolean::t effect: (pure) unchecked:)])
 (string-set (string::t fixnum::t char::t) string::t effect: (alloc))
 (string-shrink! (string::t fixnum::t) string::t effect: (mut shrink))
 (string-suffix-ci? [((string::t string::t) boolean::t effect: (pure) unchecked:)
                     ((string::t string::t fixnum::t) boolean::t effect: (pure) unchecked:)
                     ((string::t string::t fixnum::t fixnum::t) boolean::t effect: (pure) unchecked:)
                     ((string::t string::t fixnum::t fixnum::t fixnum::t) boolean::t effect: (pure) unchecked:)
                     ((string::t string::t fixnum::t fixnum::t fixnum::t fixnum::t) boolean::t effect: (pure) unchecked:)])
 (string-suffix-length [((string::t string::t) fixnum::t effect: (pure) unchecked:)
                        ((string::t string::t fixnum::t) fixnum::t effect: (pure))
                        ((string::t string::t fixnum::t fixnum::t) fixnum::t effect: (pure))
                        ((string::t string::t fixnum::t fixnum::t fixnum::t) fixnum::t effect: (pure))
                        ((string::t string::t fixnum::t fixnum::t fixnum::t fixnum::t) fixnum::t effect: (pure))])
 (string-suffix-length-ci [((string::t string::t) fixnum::t effect: (pure) unchecked:)
                           ((string::t string::t fixnum::t) fixnum::t effect: (pure))
                           ((string::t string::t fixnum::t fixnum::t) fixnum::t effect: (pure))
                           ((string::t string::t fixnum::t fixnum::t fixnum::t) fixnum::t effect: (pure))
                           ((string::t string::t fixnum::t fixnum::t fixnum::t fixnum::t) fixnum::t effect: (pure))])
 (string-suffix? [((string::t string::t) boolean::t effect: (pure) unchecked:)
                  ((string::t string::t fixnum::t) boolean::t effect: (pure) unchecked:)
                  ((string::t string::t fixnum::t fixnum::t) boolean::t effect: (pure) unchecked:)
                  ((string::t string::t fixnum::t fixnum::t fixnum::t) boolean::t effect: (pure) unchecked:)
                  ((string::t string::t fixnum::t fixnum::t fixnum::t fixnum::t) boolean::t effect: (pure) unchecked:)])
 (string-swap! (string::t fixnum::t fixnum::t) void::t effect: (mut))
 (string=?-hash (string::t) fixnum::t effect: (pure) unchecked:)

 (subf32vector (f32vector::t fixnum::t fixnum::t) f32vector::t effect: (alloc))
 (subf32vector-fill! [((f32vector::t flonum::t) void::t effect: (mut))
                      ((f32vector::t flonum::t fixnum::t) void::t effect: (mut))
                      ((f32vector::t flonum::t fixnum::t fixnum::t) void::t effect: (mut))])
 (subf32vector-move! (f32vector::t fixnum::t fixnum::t f32vector::t fixnum::t) void::t effect: (mut))

 (subf64vector (f64vector::t fixnum::t fixnum::t) f64vector::t effect: (alloc))
 (subf64vector-fill! [((f64vector::t flonum::t) void::t effect: (mut))
                      ((f64vector::t flonum::t fixnum::t) void::t effect: (mut))
                      ((f64vector::t flonum::t fixnum::t fixnum::t) void::t effect: (mut))])
 (subf64vector-move! (f64vector::t fixnum::t fixnum::t f64vector::t fixnum::t) void::t effect: (mut))

 (subs16vector (s16vector::t fixnum::t fixnum::t) s16vector::t effect: (alloc))
 (subs16vector-fill! [((s16vector::t fixnum::t) void::t effect: (mut))
                      ((s16vector::t fixnum::t fixnum::t) void::t effect: (mut))
                      ((s16vector::t fixnum::t fixnum::t fixnum::t) void::t effect: (mut))])
 (subs16vector-move! (s16vector::t fixnum::t fixnum::t s16vector::t fixnum::t) void::t effect: (mut))

 (subs32vector (s32vector::t fixnum::t fixnum::t) s32vector::t effect: (alloc))
 (subs32vector-fill! [((s32vector::t integer::t) void::t effect: (mut))
                      ((s32vector::t integer::t fixnum::t) void::t effect: (mut))
                      ((s32vector::t integer::t fixnum::t fixnum::t) void::t effect: (mut))])
 (subs32vector-move! (s32vector::t fixnum::t fixnum::t s32vector::t fixnum::t) void::t effect: (mut))

 (subs64vector (s64vector::t fixnum::t fixnum::t) s64vector::t effect: (alloc))
 (subs64vector-fill! [((s64vector::t integer::t) void::t effect: (mut))
                      ((s64vector::t integer::t fixnum::t) void::t effect: (mut))
                      ((s64vector::t integer::t fixnum::t fixnum::t) void::t effect: (mut))])
 (subs64vector-move! (s64vector::t fixnum::t fixnum::t s64vector::t fixnum::t) void::t effect: (mut))


 (subs8vector (s8vector::t fixnum::t fixnum::t) s8vector::t effect: (alloc))
 (subs8vector-fill! [((s8vector::t fixnum::t) void::t effect: (mut))
                     ((s8vector::t fixnum::t fixnum::t) void::t effect: (mut))
                     ((s8vector::t fixnum::t fixnum::t fixnum::t) void::t effect: (mut))])
 (subs8vector-move! (s8vector::t fixnum::t fixnum::t s8vector::t fixnum::t) void::t effect: (mut))


 (substring-fill! [((string::t char::t) void::t effect: (mut))
                   ((string::t char::t fixnum::t) void::t effect: (mut))
                   ((string::t char::t fixnum::t fixnum::t) void::t effect: (mut))])
 (substring-move! (string::t fixnum::t fixnum::t string::t fixnum::t) void::t effect: (mut))

 (subu16vector (u16vector::t fixnum::t fixnum::t) u16vector::t effect: (alloc))
 (subu16vector-fill! [((u16vector::t fixnum::t) void::t effect: (mut))
                      ((u16vector::t fixnum::t fixnum::t) void::t effect: (mut))
                      ((u16vector::t fixnum::t fixnum::t fixnum::t) void::t effect: (mut))])
 (subu16vector-move! (u16vector::t fixnum::t fixnum::t u16vector::t fixnum::t) void::t effect: (mut))

 (subu32vector (u32vector::t fixnum::t fixnum::t) u32vector::t effect: (alloc))
 (subu32vector-fill! [((u32vector::t integer::t) void::t effect: (mut))
                      ((u32vector::t integer::t fixnum::t) void::t effect: (mut))
                      ((u32vector::t integer::t fixnum::t fixnum::t) void::t effect: (mut))])
 (subu32vector-move! (u32vector::t fixnum::t fixnum::t u32vector::t fixnum::t) void::t effect: (mut))


 (subu64vector (u64vector::t fixnum::t fixnum::t) u64vector::t effect: (alloc))
 (subu64vector-fill! [((u64vector::t integer::t) void::t effect: (mut))
                      ((u64vector::t integer::t fixnum::t) void::t effect: (mut))
                      ((u64vector::t integer::t fixnum::t fixnum::t) void::t effect: (mut))])
 (subu64vector-move! (u64vector::t fixnum::t fixnum::t u64vector::t fixnum::t) void::t effect: (mut))

 (subu8vector (u8vector::t fixnum::t fixnum::t) u8vector::t effect: (alloc))
 (subu8vector-fill! [((u8vector::t fixnum::t) void::t effect: (mut))
                     ((u8vector::t fixnum::t fixnum::t) void::t effect: (mut))
                     ((u8vector::t fixnum::t fixnum::t fixnum::t) void::t effect: (mut))])
 (subu8vector-move! (u8vector::t fixnum::t fixnum::t u8vector::t fixnum::t) void::t effect: (mut))


 (subvector (vector::t fixnum::t fixnum::t) vector::t effect: (alloc))
 (subvector-fill! [((vector::t t::t) void::t effect: (mut))
                   ((vector::t t::t fixnum::t) void::t effect: (mut))
                   ((vector::t t::t fixnum::t fixnum::t) void::t effect: (mut))])
 (subvector-move! (vector::t fixnum::t fixnum::t vector::t fixnum::t) void::t effect: (mut))

 (symbol-hash (symbol::t) (:~ u32? : fixnum::t) effect: (pure) unchecked:)

 ;; syntax->datum
 ;; syntax->list
 ;; syntax->vector

 (system-stamp () integer::t effect: (pure))
 (system-type () List effect: (pure))
 (system-type-string () string::t effect: (pure))
 (system-version () fixnum::t effect: (pure))
 (system-version-string () string::t effect: (pure))
 (table->list (table::t) List effect: (alloc) unchecked:)
 (table-copy (table::t) table::t effect: (pure) unchecked:)
 (table-for-each (procedure::t table::t) void::t unchecked:)
 (table-length (table::t) fixnum::t effect: (pure) unchecked:)
 (table-merge [((table::t table::t) table::t effect: (alloc) unchecked:)
               ((table::t table::t boolean::t) table::t effect: (alloc) unchecked:)])
 (table-merge! [((table::t table::t) table::t effect: (mut) unchecked:)
                ((table::t table::t boolean::t) table::t effect: (mut) unchecked:)])
 (table-ref [((table::t t::t) t::t effect: (pure) unchecked:)
             ((table::t t::t t::t) t::t effect: (pure) unchecked:)])
 (table-search (procedure::t table::t) t::t unchecked:)
 (table-set! [((table::t t::t) t::t effect: (mut) unchecked:)
              ((table::t t::t t::t) t::t effect: (mut) unchecked:)])

 (take (List fixnum::t) List effect: (pure))
 (take! (List fixnum::t) List effect: (mut))
 (take-right (List fixnum::t) t::t effect: (alloc))
 (tanh (number::t) number::t)

 ;; TODO socket-info::t
 ;;tcp-client-local-socket-info
 ;;tcp-client-peer-socket-info
 ;;tcp-client-self-socket-info
 ;;tcp-server-socket-info

 ;;tcp-service-register!
 ;;tcp-service-unregister!

 (tenth (List) t::t effect: (pure))

 ;;terminated-thread-exception-arguments
 ;;terminated-thread-exception-procedure
 ;;terminated-thread-exception?

 (test-bit-field? (fixnum::t fixnum::t integer::t) integer::t)
 (third (List) t::t effect: (pure))
 (thread (procedure::t) thread::t effect: (io))
 (thread-base-priority (thread::t) real::t effect: (pure))
 (thread-base-priority-set! (thread::t real::t) void::t effect: (mut io))
 (thread-group->thread-group-list (thread-group::t) List effect: (io))
 (thread-group->thread-group-vector (thread-group::t) vector::t effect: (io))
 (thread-group->thread-list (thread-group::t) List effect: (io))
 (thread-group->thread-vector (thread-group::t) vector::t effect: (io))
 (thread-group-name (thread-group::t) t::t effect: (pure))
 ;; A detached thread group has no parent and returns #f.
 (thread-group-parent (thread-group::t) t::t effect: (pure))
 (thread-group-resume! (thread-group::t) void::t effect: (io))
 (thread-group-specific (thread-group::t) t::t effect: (pure))
 (thread-group-specific-set! (thread-group::t t::t) void::t effect: (mut))
 (thread-group-suspend! (thread-group::t) void::t effect: (io))
 (thread-group-terminate! (thread-group::t) void::t effect: (io))

 (thread-init! [((thread::t procedure::t) thread::t effect: (mut))
                ((thread::t procedure::t t::t) thread::t effect: (mut))
                ((thread::t procedure::t t::t thread-group::t) thread::t effect: (mut))])
 (thread-interrupt! [((thread::t) void::t effect: (io))
                     ((thread::t procedure::t) void::t effect: (io))])
 (thread-join! [((thread::t) t::t effect: (io))
                ((thread::t t::t) t::t effect: (io))
                ((thread::t t::t t::t) t::t effect: (io))])
 (thread-mailbox-extract-and-rewind () void::t effect: (io))
 (thread-mailbox-next [(() t::t effect: (io))
                       ((t::t) t::t effect: (io))
                       ((t::t t::t) t::t effect: (io))])
 (thread-mailbox-rewind () void::t effect: (io))
 (thread-name (thread::t) t::t effect: (pure))
 (thread-priority-boost (thread::t) real::t effect: (pure))
 (thread-priority-boost-set! (thread::t real::t) t::t effect: (io mut))
 (thread-quantum (thread::t) real::t effect: (pure))
 (thread-quantum-set! (thread::t real::t) void::t effect: (io mut))
 (thread-receive  [(() t::t effect: (io))
                   ((t::t) t::t effect: (io))
                   ((t::t t::t) t::t effect: (io))])
 (thread-resume! (thread::t) void::t effect: (io))
 (thread-send (thread::t t::t) void::t effect: (io) unchecked:)
 (thread-sleep! (t::t) void::t effect: (io))
 (thread-specific (thread::t) t::t effect: (pure))
 (thread-specific-set! (thread::t t::t) void::t effect: (mut))
 (thread-start! (thread::t) thread::t effect: (io))
 (thread-state (thread::t) t::t effect: (io))
 (thread-state-abnormally-terminated-reason (t::t) t::t effect: (pure))
 (thread-state-abnormally-terminated? (t::t) boolean::t effect: (pure))
 (thread-state-initialized? (t::t) boolean::t effect: (pure))
 (thread-state-normally-terminated-result (t::t) t::t effect: (pure))
 (thread-state-normally-terminated? (t::t) boolean::t effect: (pure))
 (thread-state-running-processor (t::t) processor::t  effect: (pure))
 (thread-state-running? (t::t) boolean::t effect: (pure))
 (thread-state-uninitialized? (t::t) boolean::t effect: (pure))
 (thread-state-waiting-for (t::t) t::t effect: (pure))
 (thread-state-waiting-timeout (t::t) t::t effect: (pure))
 (thread-state-waiting? (t::t) boolean::t effect: (pure))
 (thread-suspend! (thread::t) void::t effect: (io))
 (thread-terminate! (thread::t) void::t effect: (io))
 (thread-thread-group (thread::t) thread-group::t effect: (pure))
 (thread-yield! () void::t effect: (io))
 (time->seconds (time::t) flonum::t effect: (pure) unchecked:)
 (timeout->time (t::t) time::t effect: (pure))

 ;;top
 ;;touch
 ;;trace
 ;;tty-history
 ;;tty-history-max-length-set!
 ;;tty-history-set!
 (tty-mode-set! [((port::t boolean::t boolean::t boolean::t boolean::t) void::t effect: (io))
                 ((port::t boolean::t boolean::t boolean::t boolean::t t::t) void::t effect: (io))])
 ;;tty-paren-balance-duration-set!
 (tty-text-attributes-set! (port::t fixnum::t fixnum::t) void::t effect: (io))
 (tty-type-set! (port::t string::t t::t) void::t effect: (io))
 (tty? (port::t) boolean::t effect: (pure))

 ;;type-exception-arg-id
 ;;type-exception-arguments
 ;;type-exception-procedure
 ;;type-exception-type-id
 ;;type-exception?

 (u16vector fixnum::t u16vector::t effect: (alloc))
 (u16vector->list [((u16vector::t) List effect: (alloc))
                   ((u16vector::t fixnum::t) List effect: (alloc))
                   ((u16vector::t fixnum::t fixnum::t) List effect: (alloc))])
 (u16vector-append u16vector::t u16vector::t effect: (alloc))
 (u16vector-concatenate [((List) u16vector::t effect: (alloc))
                         ((List u16vector::t) u16vector::t effect: (alloc))])
 (u16vector-copy [((u16vector::t) u16vector::t effect: (alloc) unchecked:)
                  ((u16vector::t fixnum::t) u16vector::t effect: (alloc))
                  ((u16vector::t fixnum::t fixnum::t) u16vector::t effect: (alloc))])
 (u16vector-copy! [((u16vector::t fixnum::t u16vector::t) void::t effect: (mut))
                   ((u16vector::t fixnum::t u16vector::t fixnum::t) void::t effect: (mut))
                   ((u16vector::t fixnum::t u16vector::t fixnum::t fixnum::t) void::t effect: (mut))])
 (u16vector-fill! [((u16vector::t fixnum::t) void::t effect: (mut) unchecked:)
                   ((u16vector::t fixnum::t fixnum::t) void::t effect: (mut))
                   ((u16vector::t fixnum::t fixnum::t fixnum::t) void::t effect: (mut))])
 (u16vector-length (u16vector::t) fixnum::t effect: (pure) unchecked:)
 (u16vector-ref (u16vector::t fixnum::t) (:~ u16?) effect: (pure))
 (u16vector-set (u16vector::t fixnum::t (:~ u16?)) u16vector::t effect: (alloc))
 (u16vector-set! (u16vector::t fixnum::t (:~ u16?)) void::t effect: (mut))
 (u16vector-shrink! (u16vector::t fixnum::t) void::t effect: (mut shrink))
 (u16vector-swap! (u16vector::t fixnum::t fixnum::t) void::t effect: (mut))

 (u32vector fixnum::t u32vector::t effect: (alloc))
 (u32vector->list [((u32vector::t) List effect: (alloc))
                   ((u32vector::t fixnum::t) List effect: (alloc))
                   ((u32vector::t fixnum::t fixnum::t) List effect: (alloc))])
 (u32vector-append u32vector::t u32vector::t effect: (alloc))
 (u32vector-concatenate [((List) u32vector::t effect: (alloc))
                         ((List u32vector::t) u32vector::t effect: (alloc))])
 (u32vector-copy [((u32vector::t) u32vector::t effect: (alloc) unchecked:)
                  ((u32vector::t fixnum::t) u32vector::t effect: (alloc))
                  ((u32vector::t fixnum::t fixnum::t) u32vector::t effect: (alloc))])
 (u32vector-copy! [((u32vector::t fixnum::t u32vector::t) void::t effect: (mut))
                   ((u32vector::t fixnum::t u32vector::t fixnum::t) void::t effect: (mut))
                   ((u32vector::t fixnum::t u32vector::t fixnum::t fixnum::t) void::t effect: (mut))])
 (u32vector-fill! [((u32vector::t integer::t) void::t effect: (mut) unchecked:)
                   ((u32vector::t integer::t fixnum::t) void::t effect: (mut))
                   ((u32vector::t integer::t fixnum::t fixnum::t) void::t effect: (mut))])
 (u32vector-length (u32vector::t) fixnum::t effect: (pure) unchecked:)
 (u32vector-ref (u32vector::t fixnum::t) (:~ u32?) effect: (pure))
 (u32vector-set (u32vector::t fixnum::t (:~ u32?)) u32vector::t effect: (alloc))
 (u32vector-set! (u32vector::t fixnum::t (:~ u32?)) void::t effect: (mut))
 (u32vector-shrink! (u32vector::t fixnum::t) void::t effect: (mut shrink))
 (u32vector-swap! (u32vector::t fixnum::t fixnum::t) void::t effect: (mut))

 (u64vector integer::t u64vector::t effect: (alloc))
 (u64vector->list [((u64vector::t) List effect: (alloc))
                   ((u64vector::t fixnum::t) List effect: (alloc))
                   ((u64vector::t fixnum::t fixnum::t) List effect: (alloc))])
 (u64vector-append u64vector::t u64vector::t effect: (alloc))
 (u64vector-concatenate [((List) u64vector::t effect: (alloc))
                         ((List u64vector::t) u64vector::t effect: (alloc))])
 (u64vector-copy [((u64vector::t) u64vector::t effect: (alloc) unchecked:)
                  ((u64vector::t fixnum::t) u64vector::t effect: (alloc))
                  ((u64vector::t fixnum::t integer::t) u64vector::t effect: (alloc))])
 (u64vector-copy! [((u64vector::t fixnum::t u64vector::t) void::t effect: (mut))
                   ((u64vector::t fixnum::t u64vector::t fixnum::t) void::t effect: (mut))
                   ((u64vector::t fixnum::t u64vector::t fixnum::t fixnum::t) void::t effect: (mut))])
 (u64vector-fill! [((u64vector::t integer::t) void::t effect: (mut) unchecked:)
                   ((u64vector::t integer::t fixnum::t) void::t effect: (mut))
                   ((u64vector::t integer::t fixnum::t fixnum::t) void::t effect: (mut))])
 (u64vector-length (u64vector::t) fixnum::t effect: (pure) unchecked:)
 (u64vector-ref (u64vector::t fixnum::t) (:~ u64?) effect: (pure))
 (u64vector-set (u64vector::t fixnum::t (:~ u64?)) u64vector::t effect: (alloc))
 (u64vector-set! (u64vector::t fixnum::t (:~ u64?)) void::t effect: (mut))
 (u64vector-shrink! (u64vector::t fixnum::t) void::t effect: (mut shrink))
 (u64vector-swap! (u64vector::t fixnum::t fixnum::t) void::t effect: (mut))

 (u8vector fixnum::t u8vector::t effect: (alloc))
 (u8vector->list [((u8vector::t) List effect: (alloc))
                  ((u8vector::t fixnum::t) List effect: (alloc))
                  ((u8vector::t fixnum::t fixnum::t) List effect: (alloc))])
 (u8vector-append u8vector::t u8vector::t effect: (alloc))
 (u8vector-concatenate [((List) u8vector::t effect: (alloc))
                        ((List u8vector::t) u8vector::t effect: (alloc))])
 (u8vector-copy [((u8vector::t) u8vector::t effect: (alloc) unchecked:)
                 ((u8vector::t fixnum::t) u8vector::t effect: (alloc))
                 ((u8vector::t fixnum::t fixnum::t) u8vector::t effect: (alloc))])
 (u8vector-copy! [((u8vector::t fixnum::t u8vector::t) void::t effect: (mut))
                  ((u8vector::t fixnum::t u8vector::t fixnum::t) void::t effect: (mut))
                  ((u8vector::t fixnum::t u8vector::t fixnum::t fixnum::t) void::t effect: (mut))])
 (u8vector-fill! [((u8vector::t fixnum::t) void::t effect: (mut) unchecked:)
                  ((u8vector::t fixnum::t fixnum::t) void::t effect: (mut))
                  ((u8vector::t fixnum::t fixnum::t fixnum::t) void::t effect: (mut))])
 (u8vector-length (u8vector::t) fixnum::t effect: (pure) unchecked:)
 (u8vector-ref (u8vector::t fixnum::t) (:~ u8?) effect: (pure))
 (##u8vector-ref (u8vector::t fixnum::t) (:~ u8?) effect: (pure))
 (##u16vector-ref (u16vector::t fixnum::t) (:~ u16?) effect: (pure))
 (u8vector-set (u8vector::t fixnum::t (:~ u8?)) u8vector::t effect: (alloc))
 (u8vector-set! (u8vector::t fixnum::t (:~ u8?)) void::t effect: (mut))
 (u8vector-shrink! (u8vector::t fixnum::t) void::t effect: (mut shrink))
 (u8vector-swap! (u8vector::t fixnum::t fixnum::t) void::t effect: (mut))

 ;; TODO char-set::t
 ;;ucs-range->char-set
 ;;ucs-range->char-set!

 (udp-destination-set! [((string::t fixnum::t) void::t effect: (io))
                        ((string::t fixnum::t port::t) void::t effect: (io))])
 ;; TODO socket-info::t
 ;;udp-local-socket-info
 (udp-read-subu8vector [((u8vector::t fixnum::t fixnum::t) fixnum::t effect: (io))
                        ((u8vector::t fixnum::t fixnum::t port::t) fixnum::t effect: (io))])
 (udp-read-u8vector [(() u8vector::t effect: (io))
                     ((port::t) u8vector::t effect: (io))])
 ;; TODO socket-info::t
 ;;udp-source-socket-info

 (udp-write-subu8vector [((u8vector::t fixnum::t fixnum::t) fixnum::t effect: (io))
                         ((u8vector::t fixnum::t fixnum::t port::t) fixnum::t effect: (io))])
 (udp-write-u8vector [((u8vector::t) void::t effect: (io))
                      ((u8vector::t port::t) void::t effect: (io))])

 ;;unbound-global-exception-code
 ;;unbound-global-exception-rte
 ;;unbound-global-exception-variable
 ;;unbound-global-exception?
 ;;unbound-key-exception-arguments
 ;;unbound-key-exception-procedure
 ;;unbound-key-exception?
 ;;unbound-os-environment-variable-exception-arguments
 ;;unbound-os-environment-variable-exception-procedure
 ;;unbound-os-environment-variable-exception?
 ;;unbound-serial-number-exception-arguments
 ;;unbound-serial-number-exception-procedure
 ;;unbound-serial-number-exception?

 (unbox (box::t) t::t effect: (pure))

 ;;unbreak
 ;;uncaught-exception-arguments
 ;;uncaught-exception-procedure
 ;;uncaught-exception-reason
 ;;uncaught-exception?
 ;;uninitialized-thread-exception-arguments
 ;;uninitialized-thread-exception-procedure
 ;;uninitialized-thread-exception?
 ;;uninterned-keyword?

 (uninterned-symbol? (t::t) boolean::t effect: (pure))

 ;;unknown-keyword-argument-exception-arguments
 ;;unknown-keyword-argument-exception-procedure
 ;;unknown-keyword-argument-exception?
 ;;unterminated-process-exception-arguments
 ;;unterminated-process-exception-procedure
 ;;unterminated-process-exception?
 ;;untrace

 ;; TODO user-info::t
 ;;user-info
 ;;user-info-gid
 ;;user-info-home
 ;;user-info-name
 ;;user-info-shell
 ;;user-info-uid
 ;;user-info?

 (user-name () string::t)
 (vector->bits (vector::t) integer::t effect: (pure))
 (vector-any (procedure::t vector::t . vector::t) t::t)
 (vector-cas! (vector::t fixnum::t t::t t::t) t::t effect: (io mut))
 (vector-concatenate [((List) vector::t effect: (alloc))
                      ((List vector::t) vector::t effect: (alloc))])
 (vector-cumulate (procedure::t t::t vector::t) vector::t effect: (alloc))
 (vector-every (procedure::t vector::t . vector::t) t::t)
 (vector-fold (procedure::t t::t vector::t . vector::t) t::t)
 (vector-fold-right (procedure::t t::t vector::t . vector::t) t::t)
 (vector-inc! [((vector::t fixnum::t) fixnum::t effect: (io mut))
               ((vector::t fixnum::t fixnum::t) fixnum::t effect: (io mut))])
 (vector-set (vector::t fixnum::t t::t) vector::t effect: (alloc))
 (vector-shrink! (vector::t fixnum::t) void::t effect: (mut shrink))
 (vector-swap! (vector::t fixnum::t fixnum::t) void::t effect: (mut))
 (vector-unfold (procedure::t fixnum::t . t::t) vector::t)
 (vector-unfold-right (procedure::t fixnum::t . t::t) vector::t)

 ;; gerbil redefines to be variadic
 ;; void

 (will-execute! (weak::t) void::t)
 (will-testator (weak::t) t::t effect: (pure))
 (will? (t::t) boolean::t effect: (pure))

 ;; redefined by gerbil runtime
 ;;with-exception-catcher
 ;;with-exception-handler

 (with-input-from-port (port::t procedure::t) t::t effect: (io))
 (with-input-from-process (t::t procedure::t) t::t effect: (io))
 (with-input-from-string (t::t procedure::t) t::t effect: (io))
 (with-input-from-u8vector (t::t procedure::t) t::t effect: (io))
 (with-input-from-vector (t::t procedure::t) t::t effect: (io))
 (with-output-to-port (port::t procedure::t) t::t effect: (io))
 (with-output-to-process (t::t procedure::t) t::t effect: (io))
 (with-output-to-string [((t::t procedure::t) string::t effect: (io))
                         ((procedure::t) string::t effect: (io))])
 (with-output-to-u8vector [((t::t procedure::t) u8vector::t effect: (io))
                           ((procedure::t) u8vector::t effect: (io))])
 (with-output-to-vector [((t::t procedure::t) vector::t effect: (io))
                         ((procedure::t) vector::t effect: (io))])
 (write-file-string (t::t string::t) void::t effect: (io))
 (write-file-string-list (t::t List) void::t effect: (io))
 (write-file-u8vector (t::t u8vector::t) void::t effect: (io))
 (write-substring [((string::t fixnum::t fixnum::t) void::t effect: (io))
                   ((string::t fixnum::t fixnum::t port::t) void::t effect: (io))])
 (write-subu8vector [((u8vector::t fixnum::t fixnum::t) fixnum::t effect: (io))
                     ((u8vector::t fixnum::t fixnum::t port::t) fixnum::t effect: (io))])

 ;;wrong-number-of-arguments-exception-arguments
 ;;wrong-number-of-arguments-exception-procedure
 ;;wrong-number-of-arguments-exception?
 ;;wrong-number-of-values-exception-vals
 ;;wrong-number-of-values-exception?
 ;;wrong-processor-c-return-exception?

 (xcons (t::t t::t) pair::t effect: (alloc)))
