;;; -*- Gerbil -*-
;;; © fare, vyzo
;;; Atoms in the style of clojure: shared, synchronous, independent state

;; NB: Compared to the Clojure atom API, we:
;; - Do not support the meta field and the functions alter-meta! reset-meta!
;; - Replace swap-vals! and reset-vals! by swap-values! and reset-values!
;;   returning values rather than vectors.
;; - Rename add-watch and remove-watch to add-watch! and remove-watch!
;; - Do not have generic functions that work on multiple kinds of "references"
;;   but only one set of functions for atoms.
;; - Also export atom-increment! and atomic-counter for the common case.

(import :std/error
        :gerbil/runtime/util
        ./atomic)

(export atom
        atom-deref
        (rename: Atom? atom?)
        (rename: swap! atom-swap!)
        (rename: swap-values! atom-swap-values!)
        (rename: reset! atom-reset!)
        (rename: reset-values! atom-reset-values!)
        (rename: compare-and-set! atom-compare-and-set!)
        atom-validator
        atom-validator-set!
        (rename: add-watch! atom-add-watch!)
        (rename: remove-watch! atom-remove-watch!)
        atom-increment!
        (struct-out AtomicCounter)
        atomic-counter-ref
        atomic-counter-set!
        increment-atomic-counter!
        increment-atomic-counter-by-1!)

;; Inline atomic struct layout (zero mutex/hash-table allocation on fast path):
;;   sync          = lazy `(mx . watchers)` pair; #f until slow path / watch / validator runs
;;   val           = C23 atomic slot via struct-atomic-{ref,set!,swap!,cas!}
;;   validator     = atomic acquire/release visibility
;;   has-watchers? = 0 (lock-free fast path eligible) / 1 (mutex+notify)
(defstruct Atom
  (sync val validator (has-watchers? :- :fixnum))
  final: #t)

(def (atom (initial-value (void)) validator: (validator #f))
  (Atom #f initial-value validator 0))

(def (%atom-ensure-sync! (a :- Atom))
  (let ((s (struct-atomic-ref Atom a sync acquire)))
    (if s
      s
      (let* ((cand (cons (make-mutex 'atom) (make-hash-table)))
             (prev (struct-atomic-cas! Atom a sync #f cand acquire-release)))
        (if prev prev cand)))))

;; Lock-free SRFI-230 acquire load ensures weak-memory SMP (ARM64) visibility
;; of objects published by swap!/reset!/compare-and-set!.
(def (atom-deref (a : Atom))
  (struct-atomic-ref Atom a val acquire))

(defrule (&deref a)
  (struct-atomic-ref Atom a val acquire))

(def (atom-validator (a : Atom))
  (struct-atomic-ref Atom a validator acquire))

(def (atom-validator-set! (a : Atom) v)
  (struct-atomic-set! Atom a validator v release))

(defrule (%atom-lock-free? a)
  (and (##not (struct-atomic-ref Atom a validator acquire))
       (##fx= (:- (struct-atomic-ref Atom a has-watchers? acquire) :fixnum) 0)))

;; Internal helper to ensure atomicity on validator/watcher slow path
(defrule (with-atom-lock a ws-var body ...)
  (let* ((sync (%atom-ensure-sync! a))
         (ws-var (##cdr sync)))
    (with-lock (##car sync) (lambda () body ...))))

;; Internal helper to be called inside with-atom-lock
(def (update-atom! a watchers new-val (values? #t))
  (let ((validator (struct-atomic-ref Atom a validator acquire)))
    (when validator
      (unless (validator new-val)
        (raise-bad-argument update-atom! "valid atom value" new-val)))
    (let ((old-val (struct-atomic-swap! Atom a val new-val release)))
      (when (##fx> (:- (struct-atomic-ref Atom a has-watchers? acquire) :fixnum) 0)
        (hash-for-each (lambda (key watch) (watch key a old-val new-val))
                       watchers))
      (if values?
        (values old-val new-val)
        new-val))))

;; analog to Clojure swap-values!, but returning (values old-val new-val) rather than [old-val new-val]
(def* swap-values!
  ((a f)
   (let ((a (:- a Atom)))
     (let loop ()
       (if (%atom-lock-free? a)
         (let* ((old (struct-atomic-ref Atom a val acquire))
                (new (f old)))
           (if (and (%atom-lock-free? a)
                    (##eq? (struct-atomic-cas! Atom a val old new acquire-release) old))
             (values old new)
             (begin (__cpu-relax!) (loop))))
         (with-atom-lock a ws (update-atom! a ws (f (&deref a))))))))
  ((a f val)
   (let ((a (:- a Atom)))
     (let loop ()
       (if (%atom-lock-free? a)
         (let* ((old (struct-atomic-ref Atom a val acquire))
                (new (f old val)))
           (if (and (%atom-lock-free? a)
                    (##eq? (struct-atomic-cas! Atom a val old new acquire-release) old))
             (values old new)
             (begin (__cpu-relax!) (loop))))
         (with-atom-lock a ws (update-atom! a ws (f (&deref a) val)))))))
  ((a f val . rest)
   (let ((a (:- a Atom)))
     (let loop ()
       (if (%atom-lock-free? a)
         (let* ((old (struct-atomic-ref Atom a val acquire))
                (new (apply f old val rest)))
           (if (and (%atom-lock-free? a)
                    (##eq? (struct-atomic-cas! Atom a val old new acquire-release) old))
             (values old new)
             (begin (__cpu-relax!) (loop))))
         (with-atom-lock a ws (update-atom! a ws (apply f (&deref a) val rest))))))))

(def* swap-value!
  ((a f)
   (let ((a (:- a Atom)))
     (let loop ()
       (if (%atom-lock-free? a)
         (let* ((old (struct-atomic-ref Atom a val acquire))
                (new (f old)))
           (if (and (%atom-lock-free? a)
                    (##eq? (struct-atomic-cas! Atom a val old new acquire-release) old))
             new
             (begin (__cpu-relax!) (loop))))
         (with-atom-lock a ws (update-atom! a ws (f (&deref a)) #f))))))
  ((a f val)
   (let ((a (:- a Atom)))
     (let loop ()
       (if (%atom-lock-free? a)
         (let* ((old (struct-atomic-ref Atom a val acquire))
                (new (f old val)))
           (if (and (%atom-lock-free? a)
                    (##eq? (struct-atomic-cas! Atom a val old new acquire-release) old))
             new
             (begin (__cpu-relax!) (loop))))
         (with-atom-lock a ws (update-atom! a ws (f (&deref a) val) #f))))))
  ((a f val . rest)
   (let ((a (:- a Atom)))
     (let loop ()
       (if (%atom-lock-free? a)
         (let* ((old (struct-atomic-ref Atom a val acquire))
                (new (apply f old val rest)))
           (if (and (%atom-lock-free? a)
                    (##eq? (struct-atomic-cas! Atom a val old new acquire-release) old))
             new
             (begin (__cpu-relax!) (loop))))
         (with-atom-lock a ws (update-atom! a ws (apply f (&deref a) val rest) #f)))))))

;; same as Clojure swap!
(def* swap!
  ((a f)
   (swap-value! a f))
  ((a f val)
   (swap-value! a f val))
  ((a f val . rest)
   (apply swap-value! a f val rest)))

;; analog to Clojure reset-values!, but returning (values old-val new-val) rather than [old-val new-val]
(def (reset-values! a new-val)
  (let ((a (:- a Atom)))
    (if (%atom-lock-free? a)
      (let ((old (struct-atomic-swap! Atom a val new-val release)))
        (values old new-val))
      (with-atom-lock a ws (update-atom! a ws new-val)))))

;; same as Clojure reset!
(def (reset! a new-val)
  (let ((a (:- a Atom)))
    (if (%atom-lock-free? a)
      (begin
        (struct-atomic-set! Atom a val new-val release)
        new-val)
      (with-atom-lock a ws (update-atom! a ws new-val #f)))))

;; same as Clojure compare-and-set!
(def (compare-and-set! a old-val new-val)
  (let ((a (:- a Atom)))
    (if (%atom-lock-free? a)
      (##eq? (struct-atomic-cas! Atom a val old-val new-val acquire-release) old-val)
      (with-atom-lock a ws
        (and (eq? (&deref a) old-val)
             (update-atom! a ws new-val #f)
             #t)))))

;; same as Clojure add-watch
(def (add-watch! a key fn)
  (let ((a (:- a Atom)))
    (with-atom-lock a ws
      (hash-put! ws key fn)
      (struct-atomic-set! Atom a has-watchers? 1 release))))

;; same as Clojure remove-watch
(def (remove-watch! a key)
  (let ((a (:- a Atom)))
    (let ((sync (struct-atomic-ref Atom a sync acquire)))
      (when sync
        (with-lock (##car sync)
          (lambda ()
            (let ((ws (##cdr sync)))
              (hash-remove! ws key)
              (when (##fx= (hash-length ws) 0)
                (struct-atomic-set! Atom a has-watchers? 0 release)))))))))

(def (atom-increment! a (increment 1))
  (let ((a (:- a Atom)))
    (let loop ()
      (if (%atom-lock-free? a)
        (let* ((old (struct-atomic-ref Atom a val acquire))
               (new (+ old increment)))
          (if (and (%atom-lock-free? a)
                   (##eq? (struct-atomic-cas! Atom a val old new acquire-release) old))
            new
            (begin (__cpu-relax!) (loop))))
        (swap! a + increment)))))

(defstruct AtomicCounter (v) final: #t constructor: :init!)
(defmethod {:init! AtomicCounter}
  (lambda (self (initial-value : :fixnum := 0))
    (struct-instance-init! self (vector initial-value))))

(def (atomic-counter-ref (counter : AtomicCounter)) => :fixnum
  (:- (__atomic-fx-load (AtomicCounter-v counter) 0 1) :fixnum))

(def (atomic-counter-set! (counter : AtomicCounter) (val : :fixnum)) => :void
  (__atomic-fx-store! (AtomicCounter-v counter) 0 val 2)
  (void))

;; Single-instruction hardware atomic fetch-add (ldaddal / lock xadd) via C23 SRFI-230.
(def (increment-atomic-counter! (counter : AtomicCounter) (increment : :fixnum := 1)) => :fixnum
  (:- (__atomic-fx-fetch-add! (AtomicCounter-v counter) 0 increment 3) :fixnum))

(def (increment-atomic-counter-by-1! (counter : AtomicCounter)) => :fixnum
  (:- (__atomic-fx-fetch-add! (AtomicCounter-v counter) 0 1 3) :fixnum))
