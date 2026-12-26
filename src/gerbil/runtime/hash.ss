;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil hash table interface
prelude: "../core"
package: gerbil/runtime
namespace: #f

(import "gambit" "util" "table" "mop" "error" "interface")
(export #t)

(defclass (UnboundKeyError Error) ()
  constructor: :init!)

(defmethod {:init! UnboundKeyError}
  Error:::init!)

(def (raise-unbound-key-error where message . irritants)
  (raise
   (UnboundKeyError message  where: where irritants: irritants)))

(def unbound-key-error? UnboundKeyError?)

(deftemplate {K V} Table
  (interface ()
    (ref {D} (key : K) (default : D)) => (U V D)
    (set! (key : K) (value : V)) => :void
    (update! {D} (key : K) (proc : (Fn ((U V D)) V)) (default : D)) => :void
    (delete! (key : K)) => :void
    (for-each (proc : (Fn (K V) :t))) => :void
    (copy) => :t
    (new (size-hint :? :fixnum := #f)) => :t
    (clear!) => :void
    (length) => :fixnum))

(definstance HashTable (Table :t :t))
(definstance StringTable (Table :string :t))
(definstance SymbolicTable (Table :symbolic :t))

(interface Locker
  (read-lock!) => :void
  (read-unlock!) => :void
  (write-lock!) => :void
  (write-unlock!) => :void)

;; raw/builtin table methods
(bind-method! __table::t 'Table::template::ref raw-table-ref)
(bind-method! __table::t 'Table::template::set! raw-table-set!)
(bind-method! __table::t 'Table::template::update! raw-table-update!)
(bind-method! __table::t 'Table::template::delete! raw-table-delete!)
(bind-method! __table::t 'Table::template::for-each raw-table-for-each)
(bind-method! __table::t 'Table::template::length &raw-table-count)
(bind-method! __table::t 'Table::template::copy raw-table-copy)
(bind-method! __table::t 'Table::template::new raw-table-new)
(bind-method! __table::t 'Table::template::clear! raw-table-clear!)

(bind-method! __gc-table::t 'Table::template::ref gc-table-ref)
(bind-method! __gc-table::t 'Table::template::set! gc-table-set!)
(bind-method! __gc-table::t 'Table::template::update! gc-table-update!)
(bind-method! __gc-table::t 'Table::template::delete! gc-table-delete!)
(bind-method! __gc-table::t 'Table::template::for-each gc-table-for-each)
(bind-method! __gc-table::t 'Table::template::length gc-table-length)
(bind-method! __gc-table::t 'Table::template::copy gc-table-copy)
(bind-method! __gc-table::t 'Table::template::new gc-table-new)
(bind-method! __gc-table::t 'Table::template::clear! gc-table-clear!)

(def (gambit-table-update! table key update default)
  (let (result (table-ref table key default))
    (table-set! table key (update result))))

(def (gambit-table-for-each table proc)
  (table-for-each proc table))

(def (gambit-table-clear! table)
  (##unchecked-structure-set! table 0 5 #f #f))

(bind-method! (macro-type-table) 'Table::template::ref table-ref)
(bind-method! (macro-type-table) 'Table::template::set! table-set!)
(bind-method! (macro-type-table) 'Table::template::update! gambit-table-update!)
(bind-method! (macro-type-table) 'Table::template::delete! table-set!)
(bind-method! (macro-type-table) 'Table::template::for-each gambit-table-for-each)
(bind-method! (macro-type-table) 'Table::template::length table-length)
(bind-method! (macro-type-table) 'Table::template::copy table-copy)
(bind-method! (macro-type-table) 'Table::template::new table-new)
(bind-method! (macro-type-table) 'Table::template::clear! gambit-table-clear!)

;; immediate hash-table class; reifies the raw-table type
(def hash-table::t
  (begin-annotation
      (@mop.class hash-table::t                     ; type-id
                  (object::t)                       ; super
                  (table count free hash test seed lock) ; slots
                  #f                                ; constructor
                  #t                                ; struct?
                  #f                                ; final?
                  #f)                               ; metaclass
    (let* ((slots '(table count free hash test seed lock))
           (slot-vector
            (list->vector (cons #f slots)))
           (slot-table
            (let (slot-table (make-symbolic-table #f 0))
              (for-each
                (lambda (slot field)
                  (symbolic-table-set! slot-table slot field)
                  (symbolic-table-set! slot-table (symbol->keyword slot) field))
                slots
                (iota (length slots) 1))
              slot-table))
           (flags
            (##fxior type-flag-extensible type-flag-concrete type-flag-id
                     class-type-flag-struct))
           (fields '#())
           (properties
            `((direct-slots: ,@slots)
              (struct: . #t))))
      (##structure
       class::t                      ; type
       'hash-table::t                ; type-id
       'hash-table                   ; type-name
       flags                         ; type-flags
       __table::t                    ; type-super
       fields                        ; type-fields
       [object::t t::t]              ; class-type-precedence-list
       slot-vector                   ; class-type-slot-vector
       slot-table                    ; class-type-slot-table
       properties                    ; class-type-properties
       #f                            ; class-type-constructor
       #f                            ; class-type-methods
       #f                            ; class-type-specializer
       #f                            ; class-type-interface
       #f                            ; class-type-initializer
       ))))

;; immediate gc-hash-table class; reifies the gc-table type
(def gc-hash-table::t
  (begin-annotation
      (@mop.class gc-hash-table::t        ; type-id
                  (object::t)             ; super
                  (gcht immediate)        ; slots
                  #f                      ; constructor
                  #t                      ; struct?
                  #f                      ; final?
                  #f)                     ; metaclass
    (let* ((slots '(gcht immediate))
           (slot-vector
            (list->vector (cons #f slots)))
           (slot-table
            (let (slot-table (make-symbolic-table #f 0))
              (for-each
                (lambda (slot field)
                  (symbolic-table-set! slot-table slot field)
                  (symbolic-table-set! slot-table (symbol->keyword slot) field))
                slots
                (iota (length slots) 1))
              slot-table))
           (flags
            (##fxior type-flag-extensible type-flag-concrete type-flag-id
                     class-type-flag-struct))
           (fields '#())
           (properties
            `((direct-slots: ,@slots)
              (struct: . #t))))
      (##structure
       class::t                         ; type
       'gc-hash-table::t                ; type-id
       'gc-hash-table                   ; type-name
       flags                            ; type-flags
       __gc-table::t                    ; type-super
       fields                           ; type-fields
       [object::t t::t]                 ; class-type-precedence-list
       slot-vector                      ; class-type-slot-vector
       slot-table                       ; class-type-slot-table
       properties                       ; class-type-properties
       #f                               ; class-type-constructor
       #f                               ; class-type-methods
       #f                               ; class-type-specializer
       #f                               ; class-type-interface
       #f                               ; class-type-initializer
       ))))

;; locked hash table; wraps a HashTable instance to lock on primitive operations
(defstruct locked-hash-table
  ((table :~ Table::instance?)
   (lock  : Locker))
  final: #t)

;; specializer types
(defstruct-type eq-hash-table::t (hash-table::t)
  make-eq-hash-table eq-hash-table?
  id: eq-hash-table::t
  name: eq-hash-table)
(defstruct-type eqv-hash-table::t (hash-table::t)
  make-eqv-hash-table eqv-hash-table?
  id: eqv-hash-table::t
  name: eqv-hash-table)
(defstruct-type symbol-hash-table::t (hash-table::t)
  make-symbol-hash-table symbol-hash-table?
  id: symbol-hash-table::t
  name: symbol-hash-table)
(defstruct-type string-hash-table::t (hash-table::t)
  make-string-hash-table string-hash-table?
  id: string-hash-table::t
  name: string-hash-table)
(defstruct-type immediate-hash-table::t (hash-table::t)
  make-immediate-hash-table immediate-hash-table?
  id: immediate-hash-table::t
  name: immediate-hash-table)

(bind-method! hash-table::t 'Table::template::ref raw-table-ref)
(bind-method! hash-table::t 'Table::template::set! raw-table-set!)
(bind-method! hash-table::t 'Table::template::update! raw-table-update!)
(bind-method! hash-table::t 'Table::template::delete! raw-table-delete!)
(bind-method! hash-table::t 'Table::template::for-each raw-table-for-each)
(bind-method! hash-table::t 'Table::template::length &raw-table-count)
(bind-method! hash-table::t 'Table::template::copy raw-table-copy)
(bind-method! hash-table::t 'Table::template::new raw-table-new)
(bind-method! hash-table::t 'Table::template::clear! raw-table-clear!)

(bind-method! eq-hash-table::t 'Table::template::ref eq-table-ref)
(bind-method! eq-hash-table::t 'Table::template::set! eq-table-set!)
(bind-method! eq-hash-table::t 'Table::template::update! eq-table-update!)
(bind-method! eq-hash-table::t 'Table::template::delete! eq-table-delete!)

(bind-method! eqv-hash-table::t 'Table::template::ref eqv-table-ref)
(bind-method! eqv-hash-table::t 'Table::template::set! eqv-table-set!)
(bind-method! eqv-hash-table::t 'Table::template::update! eqv-table-update!)
(bind-method! eqv-hash-table::t 'Table::template::delete! eqv-table-delete!)

(bind-method! symbol-hash-table::t 'Table::template::ref symbolic-table-ref)
(bind-method! symbol-hash-table::t 'Table::template::set! symbolic-table-set!)
(bind-method! symbol-hash-table::t 'Table::template::update! symbolic-table-update!)
(bind-method! symbol-hash-table::t 'Table::template::delete! symbolic-table-delete!)

(bind-method! string-hash-table::t 'Table::template::ref string-table-ref)
(bind-method! string-hash-table::t 'Table::template::set! string-table-set!)
(bind-method! string-hash-table::t 'Table::template::update! string-table-update!)
(bind-method! string-hash-table::t 'Table::template::delete! string-table-delete!)

(bind-method! immediate-hash-table::t 'Table::template::ref immediate-table-ref)
(bind-method! immediate-hash-table::t 'Table::template::set! immediate-table-set!)
(bind-method! immediate-hash-table::t 'Table::template::update! immediate-table-update!)
(bind-method! immediate-hash-table::t 'Table::template::delete! immediate-table-delete!)

(bind-method! gc-hash-table::t 'Table::template::ref gc-table-ref)
(bind-method! gc-hash-table::t 'Table::template::set! gc-table-set!)
(bind-method! gc-hash-table::t 'Table::template::update! gc-table-update!)
(bind-method! gc-hash-table::t 'Table::template::delete! gc-table-delete!)
(bind-method! gc-hash-table::t 'Table::template::for-each gc-table-for-each)
(bind-method! gc-hash-table::t 'Table::template::length gc-table-length)
(bind-method! gc-hash-table::t 'Table::template::copy gc-table-copy)
(bind-method! gc-hash-table::t 'Table::template::new gc-table-new)
(bind-method! gc-hash-table::t 'Table::template::clear! gc-table-clear!)

;; HashTable interface methods
(def hash-table? Table::instance?)

(def (is-hash-table? obj)
  (or (hash-table? obj) (is-Table::template? obj)))

;; locked hash table methods
(defrules deflocked-hash-method ()
  ((_ (method self arg ...) lock! unlock! body ...)
   (defmethod {method locked-hash-table}
     (lambda (self arg ...)
       (let (lock (&locked-hash-table-lock self))
         (dynamic-wind (cut lock! lock) (lambda () body ...) (cut unlock! lock))))
     interface: Table)))

;; The explicit Table view supplies K and V for this erased delegate.
(def {K V D} (locked-table-ref (self :- locked-hash-table) (key : K) (default : D))
  => (:- (U V D))
  (let (lock self.lock)
    (dynamic-wind (cut &Locker-read-lock! lock)
                  (cut &Table::template-ref self.table key default)
                  (cut &Locker-read-unlock! lock))))

(defmethod {ref locked-hash-table} locked-table-ref interface: Table)

(deflocked-hash-method (set! self key value) &Locker-write-lock! &Locker-write-unlock!
  (&Table::template-set! self.table key value)
  (void))

(deflocked-hash-method (update! self key update default) &Locker-write-lock! &Locker-write-unlock!
  (&Table::template-update! self.table key update default)
  (void))

(deflocked-hash-method (delete! self key) &Locker-write-lock! &Locker-write-unlock!
  (&Table::template-delete! self.table key)
  (void))

(deflocked-hash-method (for-each self proc) &Locker-read-lock! &Locker-read-unlock!
  (&Table::template-for-each self.table proc)
  (void))

(deflocked-hash-method (length self) &Locker-read-lock! &Locker-read-unlock!
  (&Table::template-length self.table))

(deflocked-hash-method (copy self) &Locker-read-lock! &Locker-read-unlock!
  (make-locked-hash-table (__hash-copy self.table) self.lock))

(deflocked-hash-method (new self size-hint) &Locker-read-lock! &Locker-read-unlock!
  (make-locked-hash-table (cast-to self.table (&Table::template-new self.table size-hint)) self.lock))

(deflocked-hash-method (clear! self) &Locker-write-lock! &Locker-write-unlock!
  (&Table::template-clear! self.table)
  (void))

;; make mutexes implement the hash table lock interface
(bind-method! (macro-type-mutex) 'Locker::read-lock! mutex-lock!)
(bind-method! (macro-type-mutex) 'Locker::read-unlock! mutex-unlock!)
(bind-method! (macro-type-mutex) 'Locker::write-lock! mutex-lock!)
(bind-method! (macro-type-mutex) 'Locker::write-unlock! mutex-unlock!)

(def (make-generic-hash-table table count free hash test seed (lock #f))
  (##structure hash-table::t table count free hash test seed (ensure-lock lock)))

(def (make-raw-hash-storage size-hint kons hash test seed)
  (let* ((size (raw-table-size-hint->size size-hint))
         (table (make-vector size (macro-unused-obj))))
    (kons table 0 (fxquotient size 2) hash test
          (if (fixnum? seed) seed (random-integer (macro-max-fixnum32))) #f)))

(def (make-hash-storage size: (size-hint #f)
                        seed: (seed #f)
                        test: (test equal?)
                        hash: (hash #f)
                        lock: (lock #f)
                        ;; these two force gambit hash tables
                        weak-keys: (weak-keys #f)
                        weak-values: (weak-values #f))

  (def (finish raw)
    (if lock (make-locked-hash-table (HashTable raw) lock) raw))

  (def (make kons hash test)
    (finish (make-raw-hash-storage size-hint kons hash test seed)))

  (def (make-gc-hash-table)
    (finish (make-gc-table size-hint gc-hash-table::t)))

  (def (make-gambit-table)
    (let* ((size (or size-hint (macro-absent-obj)))
           (test (or test equal?))
           (hash (cond
                  (hash)
                  ((eq? test eq?)
                   eq?-hash)
                  ((eq? test eqv?)
                   eqv?-hash)
                  (else
                   equal?-hash)))
           (ht (make-table size: size test: test hash: hash
                           weak-keys: weak-keys weak-values: weak-values)))
      (finish ht)))

  (cond
   ((or weak-keys weak-values)
    (make-gambit-table))
   ((and (or (eq? test eq?) (eq? test ##eq?))
         (or (not hash) (eq? hash eq?-hash) (eq? hash eq-hash))
         (not seed))
    (make-gc-hash-table))
   ((and (or (eq? test eq?) (eq? test ##eq?))
         (or (not hash) (eq? hash eq?-hash) (eq? hash eq-hash)))
    (make make-eq-hash-table eq-hash eq?))
   ((and (or (eq? test eqv?) (eq? test ##eqv?))
         (or (not hash) (eq? hash eqv?-hash) (eq? hash eqv-hash)))
    (make make-eqv-hash-table eqv-hash eqv?))
   ((and (or (eq? test eq?) (eq? test ##eq?))
         (or (eq? hash symbolic-hash) (eq? hash ##symbol-hash)))
    (make make-symbol-hash-table symbolic-hash eq?))
   ((and (or (eq? test eq?) (eq? test ##eq?))
         (eq? hash immediate-hash))
    (make make-immediate-hash-table immediate-hash eq?))
   ((and (or (eq? test equal?) (eq? test ##equal?) (eq? test string=?) (eq? test ##string=?))
         (or (eq? hash string-hash) (eq? hash ##string=?-hash)))
    (make make-string-hash-table string-hash ##string=?))
   ((and (eq? test equal?) (not hash))
    (make make-generic-hash-table equal?-hash equal?))
   ((not (procedure? test))
    (abort!
     (error "bad hash table test function; expected procedure" test)))
   ((not (procedure? hash))
    (abort!
     (error "bad hash table hash function; expected procedure" hash)))
   (else
    (make make-generic-hash-table hash test))))

(def (fast-hash-size-arg args)
  (and (pair? args)
       (eq? (car args) size:)
       (pair? (cdr args))
       (null? (cddr args))
       (let (v (cadr args))
         (and (fixnum? v) (fx> v 0) v))))

(def {K V :> Result : (Table K V) := HashTable}
  (make-hash-table size: (size #f) seed: (seed #f) test: (test equal?) hash: (hash #f)
                   lock: (lock #f) weak-keys: (weak-keys #f) weak-values: (weak-values #f))
  => Result
  (Result (make-hash-storage size: size seed: seed test: test hash: hash lock: lock
                             weak-keys: weak-keys weak-values: weak-values)))

(defrules defhash-constructor ()
  ((_ name (param ...) family default (fast-expr size-hint) options ...)
   (def {param ... :> Result : family := default} (name . args)
     => Result
     (Result
      (cond
       ((null? args)
        (let (size-hint #f) fast-expr))
       ((fast-hash-size-arg args)
        => (lambda (size-hint) fast-expr))
       (else
        (apply make-hash-storage options ... args)))))))

(defhash-constructor make-hash-table-eq (K V) (Table K V) HashTable
  ((make-gc-table size-hint gc-hash-table::t) size-hint)
  test: eq?)
(defhash-constructor make-hash-table-eqv (K V) (Table K V) HashTable
  ((make-raw-hash-storage size-hint make-eqv-hash-table eqv-hash eqv? #f) size-hint)
  test: eqv?)
(defhash-constructor make-hash-table-immediate (K V) (Table K V) HashTable
  ((make-raw-hash-storage size-hint make-immediate-hash-table immediate-hash eq? #f) size-hint)
  test: eq? hash: immediate-hash)
(defhash-constructor make-hash-table-symbolic (V) (Table :symbolic V) SymbolicTable
  ((make-raw-hash-storage size-hint make-symbol-hash-table symbolic-hash eq? #f) size-hint)
  test: eq? hash: symbolic-hash)
(defhash-constructor make-hash-table-string (V) (Table :string V) StringTable
  ((make-raw-hash-storage size-hint make-string-hash-table string-hash ##string=? #f) size-hint)
  test: string=? hash: string-hash)

(defrule (fill-alist! lst h (key value) store)
  (begin
    (for-each (lambda (el) (with ([key . value] el) store)) lst)
    h))

(defrule (fill-plist! lst h (key value) store)
  (let loop ((rest lst))
    (match rest
      ([key value . rest] store (loop rest))
      ([] h)
      (else (error "bad property list -- uneven list" lst)))))

(def {K V} (list->hash-table! (lst :^ (AList K V)) (h : (Table K V)))
  (fill-alist! lst h (k v) (h.set! k v)))

(defspecializer {K V} (fill-typed-alist! (lst : (AList K V)) (h : (Table K V)))
  for: list->hash-table!
  => (:- (Table K V))
  (fill-alist! lst h (k v) (__Table::template-set! h k v)))

(def {K V} (plist->hash-table! (lst :^ (PList K V)) (h : (Table K V)))
  (fill-plist! lst h (k v) (h.set! k v)))

(defspecializer {K V} (fill-typed-plist! (lst : (PList K V)) (h : (Table K V)))
  for: plist->hash-table!
  => (:- (Table K V))
  (fill-plist! lst h (k v) (__Table::template-set! h k v)))

(defrules defhash-list-constructor ()
  ((_ name fill spine (param ...) key value default options ...)
   (definline {param ... :> Result : (Table key value) := default} (name (lst :^ (spine key value)) . args)
     => Result
     (let (h (Result (apply make-hash-storage options ... args)))
       (fill lst h)
       h))))

(defhash-list-constructor list->hash-table list->hash-table! AList
  (K V) K V HashTable)
(defhash-list-constructor list->hash-table-eq list->hash-table! AList
  (K V) K V HashTable test: eq?)
(defhash-list-constructor list->hash-table-eqv list->hash-table! AList
  (K V) K V HashTable test: eqv?)
(defhash-list-constructor list->hash-table-symbolic list->hash-table! AList
  (V) :symbolic V SymbolicTable test: eq? hash: symbolic-hash)
(defhash-list-constructor list->hash-table-string list->hash-table! AList
  (V) :string V StringTable test: string=? hash: string-hash)
(defhash-list-constructor list->hash-table-immediate list->hash-table! AList
  (K V) K V HashTable test: eq? hash: immediate-hash)
(defhash-list-constructor plist->hash-table plist->hash-table! PList
  (K V) K V HashTable)
(defhash-list-constructor plist->hash-table-eq plist->hash-table! PList
  (K V) K V HashTable test: eq?)
(defhash-list-constructor plist->hash-table-eqv plist->hash-table! PList
  (K V) K V HashTable test: eqv?)
(defhash-list-constructor plist->hash-table-symbolic plist->hash-table! PList
  (V) :symbolic V SymbolicTable test: eq? hash: symbolic-hash)
(defhash-list-constructor plist->hash-table-string plist->hash-table! PList
  (V) :string V StringTable test: string=? hash: string-hash)
(defhash-list-constructor plist->hash-table-immediate plist->hash-table! PList
  (K V) K V HashTable test: eq? hash: immediate-hash)

(def {K V} (hash-length (h : (Table K V)))
  => :fixnum
  (h.length))

(def* {K V D} hash-ref
  (((h : (Table K V)) (key : K))
   => (:- V)
   (let (result (h.ref key absent-obj))
     (if (eq? result (macro-absent-obj))
       (raise-unbound-key-error 'hash-ref "unknown hash key" hash: h key: key)
       result)))
  (((h : (Table K V)) (key : K) (default : D))
   => (:- (U V D))
   (let (value (h.ref key default))
     (if (eq? value (macro-absent-obj))
       (raise-unbound-key-error 'hash-ref "unknown hash key" hash: h key: key)
       value))))

(def {K V} (hash-get (h : (Table K V)) (key : K))
  => (:- (Maybe V))
  (h.ref key #f))

(def {K V} (hash-put! (h : (Table K V)) (key : K) (value : V))
  => :void
  (h.set! key value)
  (void))

(def* {K V D} hash-update!
  (((h : (Table K V)) (key : K) (update : (Fn ((U V :void)) V)))
   => :void
   (h.update! key update #!void)
   (void))
  (((h : (Table K V)) (key : K) (update : (Fn ((U V D)) V)) (default : D))
   => :void
   (h.update! key update default)
   (void)))

(def {K V} (hash-remove! (h : (Table K V)) (key : K))
  => :void
  (h.delete! key)
  (void))

(def {K V} (hash-key? (h : (Table K V)) (key : K))
  => :boolean
  (not (eq? (h.ref key absent-value) absent-value)))

(def {K V} (hash->list (h : (Table K V)))
  => (:- (AList K V))
  (let (lst [])
    (h.for-each (lambda (k v) (set! lst (cons (cons k v) lst))))
    lst))

(def {K V} (hash->plist (h : (Table K V)))
  => (:- (PList K V))
  (let (lst [])
    (h.for-each (lambda (k v) (set! lst (cons* k v lst))))
    lst))

(def {K V} (hash-for-each (proc : (Fn (K V) :t)) (h : (Table K V)))
  => :void
  (h.for-each proc)
  (void))

(def {K V R} (hash-map (proc : (Fn (K V) R)) (h : (Table K V)))
  => (:- (List R))
  (let (result [])
    (h.for-each (lambda (k v) (set! result (cons (proc k v) result))))
    result))

(def {K V I R} (hash-fold (proc : (Fn (K V (U I R)) R)) (iv : I) (h : (Table K V)))
  => (:- (U I R))
  (let (result iv)
    (h.for-each (lambda (k v) (set! result (proc k v result))))
    result))

(def* {K V R D} hash-find
  (((proc : (Fn (K V) R)) (h : (Table K V)))
   => (:- (Maybe R))
   (hash-find proc h #f))
  (((proc : (Fn (K V) R)) (h : (Table K V)) (default-value : D))
   => (:- (U R D))
   (let/cc return
     (h.for-each (lambda (k v) (cond ((proc k v) => return))))
     default-value)))

(def {K V} (hash-keys (h : (Table K V)))
  => (:- (List K))
  (let (result [])
    (h.for-each (lambda (k v) (set! result (cons k result))))
    result))

(def {K V} (hash-values (h : (Table K V)))
  => (:- (List V))
  (let (result [])
    (h.for-each (lambda (k v) (set! result (cons v result))))
    result))

(definterface-extension-method Table find   hash-find receiver: 1)
(definterface-extension-method Table fold   hash-fold receiver: 2)
(definterface-extension-method Table get    hash-get)
(definterface-extension-method Table key?   hash-key?)
(definterface-extension-method Table keys   hash-keys)
(definterface-extension-method Table map    hash-map receiver: 1)
(definterface-extension-method Table values hash-values)

;; Preserve the concrete interface, even when two instances have the same K and V.
(def {H} (hash-copy (h :~ Table::instance? :- H))
  => (:- H)
  (__cast-to h (&Table::template-copy h)))

(def {H} (hash-new (h :~ Table::instance? :- H))
  => (:- H)
  (__cast-to h (&Table::template-new h #f)))

(def {K V} (hash-clear! (h : (Table K V)))
  => :void
  (h.clear!)
  (void))

(def {K V} (hash-merge (h : (Table K V)) . rest)
  => (:- (Table K V))
  (let (copy (__hash-copy h))
    (apply hash-merge! copy rest)
    copy))

(def {K V} (hash-merge-right (h : (Table K V)) . rest)
  => (:- (Table K V))
  (let (copy (__hash-copy h))
    (apply hash-merge-right! copy rest)
    copy))

(def {K V} (hash-merge! (h : (Table K V)) . rest)
  => (:- (Table K V))
  (for-each
    (lambda (source)
      (hash-for-each
       (lambda (k v)
         (unless (hash-key? h k) (h.set! k v)))
       source))
    rest)
  h)

(def {K V} (hash-merge-right! (h : (Table K V)) . rest)
  => (:- (Table K V))
  (for-each
    (lambda (source)
      (hash-for-each (lambda (k v) (h.set! k v)) source))
    rest)
  h)
