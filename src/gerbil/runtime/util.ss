;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil runtime assorted utilities
prelude: "../core"
package: gerbil/runtime
namespace: #f

(import "gambit")
(export #t)

;; predefine this so that we can raise it before it is defined (bootstrap)
;; it also needs to be a runtime binding, so we don't defmutable
(def raise-contract-violation-error error)
(set! raise-contract-violation-error raise-contract-violation-error)

(defrules declare-inline ()
  ((_ proc inline-rules)
   (begin-annotation (@inline proc) 'inline-rules)))

;;; low level C23 SMP atomics & CPU pause primitives
;; Memory order codes match Gambit modern-c SRFI-230 / C23 runtime_protocols.h:
;;   0 = relaxed, 1 = acquire, 2 = release, 3 = acquire-release, 4 = sequentially-consistent
(cond-expand
  (,(compilation-target? C)
   (def (__cpu-relax!)
     (declare (not interrupts-enabled))
     (##c-code "___CPU_RELAX(); ___RESULT = ___VOID;"))

   (def (__atomic-fence! code)
     (declare (not interrupts-enabled))
     (##c-code "___atomic_fence_order((int)___INT(___ARG1)); ___RESULT = ___VOID;"
               code))

   (def (__atomic-slot-load vec idx code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tVECTOR), ___ARG2);
       ___RESULT = ___gc_atomic_slot_load(___s, (int)___INT(___ARG3));"
      vec idx code))

   (def (__atomic-slot-exchange! vec idx newval code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tVECTOR), ___ARG2);
       ___RESULT = ___gc_atomic_slot_exchange(
         ___ps, ___ARG1, ___s, ___ARG3, (int)___INT(___ARG4),
         ___EXT(___gc_write_barrier_slow), ___EXT(___gc_satb_barrier_val));"
      vec idx newval code))

   (def (__atomic-slot-cas! vec idx expected desired code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tVECTOR), ___ARG2);
       ___RESULT = ___gc_atomic_slot_cas(
         ___ps, ___ARG1, ___s, ___ARG3, ___ARG4, (int)___INT(___ARG5),
         ___EXT(___gc_write_barrier_slow), ___EXT(___gc_satb_barrier_val));"
      vec idx expected desired code))

   ;; GC-barriered C23 atomic structure-field operations (slot 0 = type, 1..N = fields)
   ;; Eliminates ARM64 weak-memory publication races on MOP/interface caches.
   (def (__atomic-struct-ref obj idx code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tSTRUCTURE), ___ARG2);
       ___RESULT = ___gc_atomic_slot_load(___s, (int)___INT(___ARG3));"
      obj idx code))

   (def (__atomic-struct-set! obj idx newval code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tSTRUCTURE), ___ARG2);
       ___RESULT = ___gc_atomic_slot_exchange(
         ___ps, ___ARG1, ___s, ___ARG3, (int)___INT(___ARG4),
         ___EXT(___gc_write_barrier_slow), ___EXT(___gc_satb_barrier_val));"
      obj idx newval code))

   (def (__atomic-struct-cas! obj idx expected desired code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tSTRUCTURE), ___ARG2);
       ___RESULT = ___gc_atomic_slot_cas(
         ___ps, ___ARG1, ___s, ___ARG3, ___ARG4, (int)___INT(___ARG5),
         ___EXT(___gc_write_barrier_slow), ___EXT(___gc_satb_barrier_val));"
      obj idx expected desired code))

   (def (__atomic-fx-load vec idx code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tVECTOR), ___ARG2);
       ___RESULT = ___CAST(___SCMOBJ,
         ___atomic_word_load(___CAST(___VOLATILE ___WORD*, ___s), (int)___INT(___ARG3)));"
      vec idx code))

   (def (__atomic-fx-store! vec idx val code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tVECTOR), ___ARG2);
       ___atomic_word_store(___CAST(___VOLATILE ___WORD*, ___s),
                            ___CAST(___WORD, ___ARG3), (int)___INT(___ARG4));
       ___RESULT = ___VOID;"
      vec idx val code))

   (def (__atomic-fx-exchange! vec idx val code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tVECTOR), ___ARG2);
       ___RESULT = ___CAST(___SCMOBJ,
         ___atomic_word_exchange(___CAST(___VOLATILE ___WORD*, ___s),
                                 ___CAST(___WORD, ___ARG3), (int)___INT(___ARG4)));"
      vec idx val code))

   (def (__atomic-fx-cas! vec idx expected desired code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tVECTOR), ___ARG2);
       ___RESULT = ___CAST(___SCMOBJ,
         ___atomic_word_cas(___CAST(___VOLATILE ___WORD*, ___s),
                            ___CAST(___WORD, ___ARG3),
                            ___CAST(___WORD, ___ARG4), (int)___INT(___ARG5)));"
      vec idx expected desired code))

   (def (__atomic-fx-fetch-add! vec idx delta code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tVECTOR), ___ARG2);
       ___RESULT = ___CAST(___SCMOBJ,
         ___atomic_uword_fetch_add(___CAST(___VOLATILE ___WORD*, ___s),
                                   ___CAST(___WORD, ___ARG3), (int)___INT(___ARG4)));"
      vec idx delta code))

   (def (__atomic-fx-fetch-sub! vec idx delta code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tVECTOR), ___ARG2);
       ___RESULT = ___CAST(___SCMOBJ,
         ___atomic_uword_fetch_sub(___CAST(___VOLATILE ___WORD*, ___s),
                                   ___CAST(___WORD, ___ARG3), (int)___INT(___ARG4)));"
      vec idx delta code))

   (def (__atomic-fx-fetch-and! vec idx mask code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tVECTOR), ___ARG2);
       ___RESULT = ___CAST(___SCMOBJ,
         ___atomic_uword_fetch_and(___CAST(___VOLATILE ___WORD*, ___s),
                                   ___CAST(___WORD, ___ARG3), (int)___INT(___ARG4)));"
      vec idx mask code))

   (def (__atomic-fx-fetch-ior! vec idx mask code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tVECTOR), ___ARG2);
       ___RESULT = ___CAST(___SCMOBJ,
         ___atomic_uword_fetch_ior(___CAST(___VOLATILE ___WORD*, ___s),
                                   ___CAST(___WORD, ___ARG3), (int)___INT(___ARG4)));"
      vec idx mask code))

   (def (__atomic-fx-fetch-xor! vec idx mask code)
     (declare (not interrupts-enabled))
     (##c-code
      "___WORD *___s = ___FXINDX_WORD(___BODY_AS(___ARG1, ___tVECTOR), ___ARG2);
       ___RESULT = ___CAST(___SCMOBJ,
         ___atomic_uword_fetch_xor(___CAST(___VOLATILE ___WORD*, ___s),
                                   ___CAST(___WORD, ___ARG3), (int)___INT(___ARG4)));"
      vec idx mask code)))
  (else
   (def (__cpu-relax!) (void))
   (def (__atomic-fence! code) (void))
   (def (__atomic-slot-load vec idx code) (##vector-cas! vec idx #!unbound #!unbound))
   (def (__atomic-slot-exchange! vec idx newval code)
     (let loop ((old (##vector-cas! vec idx #!unbound #!unbound)))
       (let ((prev (##vector-cas! vec idx newval old)))
         (if (eq? prev old) old (loop prev)))))
   (def (__atomic-slot-cas! vec idx expected desired code)
     (##vector-cas! vec idx desired expected))
   (def (__atomic-struct-ref obj idx code)
     (##unchecked-structure-ref obj idx #f #f))
   (def (__atomic-struct-set! obj idx newval code)
     (let ((old (##unchecked-structure-ref obj idx #f #f)))
       (##unchecked-structure-set! obj newval idx #f #f)
       old))
   (def (__atomic-struct-cas! obj idx expected desired code)
     (let ((old (##unchecked-structure-ref obj idx #f #f)))
       (when (eq? old expected)
         (##unchecked-structure-set! obj desired idx #f #f))
       old))
   (def (__atomic-fx-load vec idx code) (##vector-cas! vec idx #!unbound #!unbound))
   (def (__atomic-fx-store! vec idx val code)
     (__atomic-slot-exchange! vec idx val code)
     (void))
   (def (__atomic-fx-exchange! vec idx val code)
     (__atomic-slot-exchange! vec idx val code))
   (def (__atomic-fx-cas! vec idx expected desired code)
     (##vector-cas! vec idx desired expected))
   (def (__atomic-fx-fetch-add! vec idx delta code)
     (##vector-inc! vec idx delta))
   (def (__atomic-fx-fetch-sub! vec idx delta code)
     (let loop ((old (##vector-cas! vec idx #!unbound #!unbound)))
       (let* ((nxt (##fxwrap- old delta))
              (prev (##vector-cas! vec idx nxt old)))
         (if (eq? prev old) old (loop prev)))))
   (def (__atomic-fx-fetch-and! vec idx mask code)
     (let loop ((old (##vector-cas! vec idx #!unbound #!unbound)))
       (let* ((nxt (##fxand old mask))
              (prev (##vector-cas! vec idx nxt old)))
         (if (eq? prev old) old (loop prev)))))
   (def (__atomic-fx-fetch-ior! vec idx mask code)
     (let loop ((old (##vector-cas! vec idx #!unbound #!unbound)))
       (let* ((nxt (##fxior old mask))
              (prev (##vector-cas! vec idx nxt old)))
         (if (eq? prev old) old (loop prev)))))
   (def (__atomic-fx-fetch-xor! vec idx mask code)
     (let loop ((old (##vector-cas! vec idx #!unbound #!unbound)))
       (let* ((nxt (##fxxor old mask))
              (prev (##vector-cas! vec idx nxt old)))
         (if (eq? prev old) old (loop prev)))))))

;;; low level locks
;; Single-slot atomic owner CAS lock with TTAS acquire-load + CPU relax backoff:
;; slot 0 holds #f (unlocked) or the owning Gambit thread (##current-thread).
;; Eliminates the 2-slot non-atomic SMP window where a contender could observe
;; owner=#f and pass #f to macro-thread-end-condvar.
(def (__inline-lock-owner-dead? mx owner)
  (declare (not interrupts-enabled))
  ;; Re-check mx[0] via atomic RMW strictly AFTER observing owner's termination
  ;; (macro-thread-end-condvar == #f). A dead thread can never re-acquire mx, so
  ;; observing mx[0] != owner rules out the SMP TOCTOU race where owner unlocked
  ;; cleanly and exited before the contender ran this slow-path check.
  (and (macro-thread? owner)
       (##not (macro-thread-end-condvar owner))
       (##eq? (__atomic-slot-cas! mx 0 owner owner 3) owner)))

(defrules __make-inline-lock ()
  ((_) (vector #f)))

;; Interruptible STW-GC safepoint executed strictly when NOT holding any inline lock.
;; Non-leaf call to ##thread-yield! ensures Gambit emits a real ___POLL checkpoint so
;; a spinning VP joins STW-GC even when the local run queue is empty and the lock
;; holder is allocating inside __do-inline-lock! (eliminates AB-BA STW-GC deadlock).
(def (__inline-safepoint!)
  (declare (interrupts-enabled))
  (##thread-yield!))

;; Zero-___POLL uncontended fast-path acquire recording ownership into `held-box`.
(def (__inline-trylock-into! mx held-box)
  (declare (not safe) (not interrupts-enabled))
  (if (and (##not (__atomic-slot-load mx 0 1))
           (##not (__atomic-slot-cas! mx 0 #f (##current-thread) 1)))
    (begin
      (##vector-set! held-box 0 #t)
      #t)
    #f))

;; Zero-___POLL bounded TTAS spin burst; returns #t with `held-box[0] = #t` on
;; acquisition, or #f when the burst expires so caller hits `__inline-safepoint!`.
(def (__inline-burst-into! mx held-box max-spin)
  (declare (not safe) (not interrupts-enabled))
  (let ((self (##current-thread)))
    (let again ((spin 0))
      (let ((cur (__atomic-slot-load mx 0 1)))
        (cond
         ((##not cur)
          (let ((owner (__atomic-slot-cas! mx 0 #f self 1)))
            (if (##not owner)
              (begin
                (##vector-set! held-box 0 #t)
                #t)
              (if (##fx< spin max-spin)
                (begin
                  (__cpu-relax!)
                  (again (##fx+ spin 1)))
                (begin
                  (when (or (##eq? owner self)
                            (__inline-lock-owner-dead? mx owner))
                    (##thread-deadlock-action!))
                  #f)))))
         ((##fx< spin max-spin)
          (__cpu-relax!)
          (cond-expand
            ((not gerbil-smp)
             (##thread-yield!)))
          (again (##fx+ spin 1)))
         ((or (##eq? cur self)
              (__inline-lock-owner-dead? mx cur))
          (##thread-deadlock-action!)
          #f)
         (else #f))))))

;; Contended slow path: alternates non-interruptible bursts with unlocked
;; `__inline-safepoint!` polls; the acquired return path is 100% ___POLL-free.
(def (__inline-lock-slow! mx held-box max-spin)
  (declare (not safe) (not interrupts-enabled))
  (let loop ()
    (if (__inline-burst-into! mx held-box max-spin)
      #!void
      (begin
        (__inline-safepoint!)
        (loop)))))

;; Zero-___POLL idempotent release keyed on `held-box`.
(def (__inline-unlock-if-held! mx held-box)
  (declare (not safe) (not interrupts-enabled))
  (when (##vector-ref held-box 0)
    (##vector-set! held-box 0 #f)
    (__atomic-slot-cas! mx 0 (##current-thread) #f 2)
    #!void))

(def (__inline-lock-direct! mx max-spin)
  (declare (not safe) (not interrupts-enabled))
  (let ((held-box (##vector #f)))
    (unless (__inline-trylock-into! mx held-box)
      (__inline-lock-slow! mx held-box max-spin))))

(defrules __lock-inline! ()
  ((_ mx max-spin)
   (__inline-lock-direct! mx max-spin))
  ((_ mx)
   (__inline-lock-direct! mx 10)))

(defrules __unlock-inline! ()
  ((_ mx)
   (let ()
     (declare (not interrupts-enabled))
     (__atomic-slot-cas! mx 0 (##current-thread) #f 2))))

;; Handler-first atomic-scoped inline lock: prevents both STW-GC AB-BA deadlock
;; and async ##thread-intr! lock leaks or post-unlock double-unlocks.
(defrule (__do-inline-lock! lock expr)
  (let ((__lock lock)
        (__held (##vector #f))
        (__eh (##current-exception-handler)))
    (##with-exception-handler
     (lambda (__exn)
       (declare (not interrupts-enabled))
       (__inline-unlock-if-held! __lock __held)
       (__eh __exn))
     (lambda ()
       (unless (__inline-trylock-into! __lock __held)
         (__inline-lock-slow! __lock __held 10))
       (let ((__res expr))
         (__inline-unlock-if-held! __lock __held)
         __res)))))

;;; Async-interrupt-safe runtime owned-mutex helpers
;; Shared by runtime `with-lock`, `with-dynamic-lock`, `make-atomic-promise`,
;; `locked-hash-table`, `load-module`, and `__eval-import`.
;;
;; State encoding in 1-slot vector `state`:
;;   0 = idle (not yet acquiring)
;;   1 = acquiring (self did NOT own mx before entry; unwind checks exact ownership
;;       so an async interrupt during contended handoff releases mx without leaking)
;;   2 = held (this scope acquired mx; release once on normal exit or unwind)
;;   3 = released (this scope already released mx; never unlock again)
(cond-expand
 (gerbil-smp
  (def __runtime-abandoned-mutex-exc-type
    (##structure-type
     (##continuation-capture
      (lambda (k)
        (##with-exception-handler
         (lambda (e) (##continuation-return k e))
         (lambda () (##thread-abandoned-mutex-action!)))))))

  (def (__runtime-abandoned-mutex-exc? e)
    (declare (not safe) (not interrupts-enabled))
    (and (##structure? e)
         (##eq? (##structure-type e) __runtime-abandoned-mutex-exc-type)))

  ;; Exact lock-synchronized ownership check (0 ___POLL, safe on weak-memory ARM64).
  (def (__runtime-mx-owned-by? mx self)
    (declare (not safe) (not interrupts-enabled))
    (macro-lock-mutex! mx)
    (let ((owned? (##eq? (macro-btq-owner mx) self)))
      (macro-unlock-mutex! mx)
      owned?))

  ;; Non-blocking inline owned trylock into `state` (0 ___POLL, zero allocation).
  (def (__runtime-mx-trylock-into! mx self state)
    (declare (not safe) (not interrupts-enabled))
    (##check-heap-limit)
    (macro-lock-mutex! mx)
    (if (##eq? (macro-btq-owner mx) (macro-mutex-state-not-abandoned))
      (begin
        (macro-lock-thread! self)
        (macro-btq-link! mx self)
        (macro-unlock-thread! self)
        (macro-unlock-mutex! mx)
        (##vector-set! state 0 2)
        #t)
      (begin
        (macro-unlock-mutex! mx)
        #f)))

  ;; Contended owned acquire into `state` (0 ___POLL before/after macro-mutex-lock!).
  (def (__runtime-mx-lock-slow! mx self state)
    (declare (not safe) (not interrupts-enabled))
    (unless (__runtime-mx-owned-by? mx self)
      (##vector-set! state 0 1))
    (macro-mutex-lock! mx #f self)
    (##vector-set! state 0 2)
    #t)

  (def (__runtime-mx-lock-into! mx self state)
    (declare (not safe) (not interrupts-enabled))
    (unless (__runtime-mx-trylock-into! mx self state)
      (__runtime-mx-lock-slow! mx self state)))

  ;; Idempotent, ownership-verified release (0 ___POLL).
  ;; Prevents post-unlock double-unlock from stealing a peer thread's mutex and
  ;; releases handoff-acquired mutexes when interrupted in state 1.
  (def (__runtime-mx-unlock-if-held! mx self state)
    (declare (not safe) (not interrupts-enabled))
    (let ((st (##vector-ref state 0)))
      (when (or (##fx= st 2) (##fx= st 1))
        (##vector-set! state 0 3)
        (when (__runtime-mx-owned-by? mx self)
          (macro-mutex-unlock! mx))
        #!void)))

  ;; Acquire `mx` while deferring async interrupts during acquisition so critical
  ;; state transitions (e.g. loader single-flight finalize/error publication)
  ;; cannot be cancelled before publishing state and broadcasting waiters.
  (def (__runtime-mx-call-uninterruptible! mx thunk)
    (declare (not interrupts-enabled))
    (let ((self (##current-thread))
          (state (##vector 0))
          (has-err? #f)
          (err-val #f))
      (unless (__runtime-mx-trylock-into! mx self state)
        (let acquire ()
          (##continuation-capture
           (lambda (cont)
             (##with-exception-handler
              (lambda (e)
                (declare (not interrupts-enabled))
                (unless (or has-err? (__runtime-abandoned-mutex-exc? e))
                  (set! has-err? #t)
                  (set! err-val e))
                (##continuation-return cont #f))
              (lambda ()
                (declare (not interrupts-enabled))
                (unless (__runtime-mx-owned-by? mx self)
                  (macro-mutex-lock! mx #f self))
                (##vector-set! state 0 2)
                #t))))
          (unless (##fx= (##vector-ref state 0) 2)
            (if (__runtime-mx-owned-by? mx self)
              (##vector-set! state 0 2)
              (acquire)))))
      (let* ((eh (##current-exception-handler))
             (res
              (##with-exception-handler
               (lambda (e)
                 (declare (not interrupts-enabled))
                 (__runtime-mx-unlock-if-held! mx self state)
                 (eh e))
               (lambda ()
                 (let ((r (thunk)))
                   (__runtime-mx-unlock-if-held! mx self state)
                   r)))))
        (when has-err?
          (raise err-val))
        res))))
 (else
  (def (__runtime-mx-owned-by? mx self)
    (eq? (mutex-state mx) self))
  (def (__runtime-mx-trylock-into! mx self state)
    #f)
  (def (__runtime-mx-lock-into! mx self state)
    (unless (eq? (mutex-state mx) self)
      (##vector-set! state 0 1))
    (mutex-lock! mx)
    (##vector-set! state 0 2)
    #t)
  (def (__runtime-mx-unlock-if-held! mx self state)
    (let ((st (##vector-ref state 0)))
      (when (or (##fx= st 2) (##fx= st 1))
        (##vector-set! state 0 3)
        (when (eq? (mutex-state mx) self)
          (mutex-unlock! mx))
        #!void)))
  (def (__runtime-mx-call-uninterruptible! mx thunk)
    (let ((self (##current-thread))
          (state (##vector 0))
          (eh (##current-exception-handler)))
      (##with-exception-handler
       (lambda (e)
         (__runtime-mx-unlock-if-held! mx self state)
         (eh e))
       (lambda ()
         (__runtime-mx-lock-into! mx self state)
         (let ((r (thunk)))
           (__runtime-mx-unlock-if-held! mx self state)
           r)))))))

;; Dynamic-wind mutex guard preserving continuation escape/re-entry while closing
;; the contended-handoff and pre-frame-push leak windows in `before`.
(def (__with-dynamic-mutex-lock mx proc)
  (let ((self (##current-thread))
        (state (##vector 0)))
    (dynamic-wind
      (lambda ()
        (declare (not interrupts-enabled))
        (let ((eh (##current-exception-handler)))
          (##vector-set! state 0 0)
          (##with-exception-handler
           (lambda (e)
             (declare (not interrupts-enabled))
             (__runtime-mx-unlock-if-held! mx self state)
             (eh e))
           (lambda ()
             (declare (not interrupts-enabled))
             (__runtime-mx-lock-into! mx self state)))))
      proc
      (lambda ()
        (declare (not interrupts-enabled))
        (__runtime-mx-unlock-if-held! mx self state)))))

;;;

(def (displayln . args)
  => :void
  (for-each display args)
  (newline))

(def (display* . args)
  => :void
  (for-each display args))

(def (file-newer? (file1 : :string)
                  (file2 : :string))
  => :boolean
  (def (modification-time (file :- :string)) => :flonum
    (time->seconds
     (file-info-last-modification-time
      (file-info file #t))))

  (fl> (modification-time file1)
       (modification-time file2)))

(def (create-directory* (dir   : :string)
                        (perms : :fixnum := #o755 ))
  => :void
  (def (create1 (path :- :string))
    (cond
     ((file-exists? path)
      (unless (eq? (file-type path) 'directory)
        (abort! (raise-contract-violation-error "Path component is not a directory"
                                                value: path))))
     (perms
      (create-directory [path: path permissions: perms]))
     (else
      (create-directory path))))

  (unless (file-exists? dir)
    (let lp ((start 0))
      (cond
       ((string-index dir #\/ start)
        => (lambda (x)
             (when (fx> x 0)
               (create1 (substring dir 0 x)))
             (lp (fx+ x 1))))
       (else
        (create1 dir)))))
  (void))

(def (move-file (src : :string) (dest : :string) (replace? : :boolean := #t))
  => :void
  (def (force-move-it)
    (let (tmp (and replace?
                   (file-exists? dest)
                   (string-append dest "." (number->string (##current-time-point)))))
      (when tmp
        (rename-file dest tmp))
      (with-exception-catcher
       (lambda (e)
         (when tmp
           (rename-file tmp dest #t))
         (raise e))
       (lambda ()
         (let (fi (file-info src #f))
           (if (eq? (file-info-type fi) 'symbolic-link)
             ;; there is no portable way to get the immediate link, so the
             ;; best we can do is to normalize the path
             (create-symbolic-link (path-normalize src) dest)
             (copy-file src dest)))
         (delete-file src)
         (when tmp
           (with-exception-catcher void (cut delete-file tmp)))))))

  (with-exception-catcher
   (lambda (e)
     ;; ideally we would check the exception for errno=EXDEV, but this is
     ;; not portable, so we just try to force move it if it exists
     (if (file-exists? src)
       (force-move-it)
       (raise e)))
   (cut rename-file src dest replace?))
  (void))

(def absent-obj
  (##absent-object))

(def absent-value
  '#(#!void))

(def (true . ignore)
  => :true
  #t)

(declare-inline true
  (ast-rules (%#call %#ref)
    ((%#call _ (%#ref arg) ...)
     (%#quote #t))
    ((%#call _ arg ...)
     (%#begin arg ... (%#quote #t)))))

(def (true? obj)
  => :boolean
  (eq? obj #t))

(declare-inline true?
  (ast-rules (%#call)
    ((%#call _ arg)
     (%#call (%#ref eq?) arg (%#quote #t)))))

(def (false . ignore)
  => :false
  #f)

(declare-inline false
  (ast-rules (%#call %#ref)
    ((%#call _ (%#ref arg) ...)
     (%#quote #f))
    ((%#call _ arg ...)
     (%#begin arg ... (%#quote #f)))))

(def (void . ignore)
  => :void
  #!void)

(declare-inline void
  (ast-rules (%#call %#ref)
    ((%#call _ (%#ref arg) ...)
     (%#quote #!void))
    ((%#call _ arg ...)
     (%#begin arg ... (%#quote #!void)))))

(def (void? obj)
  => :boolean
  (eq? obj #!void))

(declare-inline void?
  (ast-rules (%#call)
    ((%#call _ arg)
     (%#call (%#ref eq?) arg (%#quote #!void)))))

(def (dssl-object? obj)
  => :boolean
  (and (memq obj '(#!key #!rest #!optional)) #t))
(def (dssl-key-object? obj)
  => :boolean
  (eq? obj #!key))
(def (dssl-rest-object? obj)
  => :boolean
  (eq? obj #!rest))
(def (dssl-optional-object? obj)
  => :boolean
  (eq? obj #!optional))

(def (immediate? obj)
  => :boolean
  (not (##mem-allocated? obj)))

(def (nonnegative-fixnum? obj)
  => :boolean
  (and (fixnum? obj) (##fx>= obj 0)))

(def (pair-or-null? obj)
  => :boolean
  (or (pair? obj) (null? obj)))

(def (values-count obj)
  => :fixnum
  (if (##values? obj)
    (:- (##values-length obj) :fixnum)
    1))

(declare-inline values-count
  (lambda (ast)
    (ast-case ast (%#call %#ref)
      ((%#call _ (%#ref var))
       #'(%#if (%#call (%#ref ##values?) (%#ref var))
               (%#call (%#ref ##values-length) (%#ref var))
               (%#quote 1)))
      ((%#call recur expr)
       (with-syntax (($values (make-symbol (gensym '__values))))
         #'(%#let-values ((($values) expr))
                         (%#call recur (%#ref $values))))))))

(def (values-ref obj (k : :fixnum))
  (if (##values? obj)
    (##values-ref obj k)
    obj))

(def (values->list obj)
  => :list
  (if (##values? obj)
    (:- (##values->list obj) :list)
    (list obj)))

(declare-inline values->list
  (lambda (ast)
    (ast-case ast (%#call %#ref)
      ((%#call _ (%#ref var))
       #'(%#if (%#call (%#ref ##values?) (%#ref var))
               (%#call (%#ref ##values->list) (%#ref var))
               (%#call (%#ref list) (%#ref var))))
      ((%#call recur expr)
       (with-syntax (($values (make-symbol (gensym '__values))))
         #'(%#let-values ((($values) expr))
                         (%#call recur (%#ref $values))))))))

(def (foldl1 (f : :procedure) iv lst)
  (let lp ((rest lst) (r iv))
    (match rest
      ([x . rest]
       (lp rest (f x r)))
      (else r))))

(def (foldl2 (f : :procedure) iv lst1 lst2)
  (let lp ((rest1 lst1) (rest2 lst2) (r iv))
    (match rest1
      ([x1 . rest1]
       (match rest2
         ([x2 . rest2]
          (lp rest1 rest2 (f x1 x2 r)))
         (else r)))
      (else r))))

(def* foldl
  ((f iv lst)
   (foldl1 f iv lst))
  ((f iv lst1 lst2)
   (foldl2 f iv lst1 lst2))
  ((f iv lst1 lst2 . rest)
   (apply foldl* f iv lst1 lst2 rest)))

(def (foldl* (f : :procedure) iv . rest)
  (let recur ((iv iv) (rest rest))
    (if (andmap1 pair? rest)
      (recur (apply f
               (:- (foldr1 (lambda (xs r) (cons (car xs) r))
                           (list iv) rest)
                   :list))
             (map cdr rest))
      iv)))

(def (foldr1 (f : :procedure) iv lst)
  (let recur ((rest lst))
    (match rest
      ([x . rest]
       (f x (recur rest)))
      (else iv))))

(def (foldr2 (f : :procedure) iv lst1 lst2)
  (let recur ((rest1 lst1) (rest2 lst2))
    (match rest1
      ([x1 . rest1]
       (match rest2
         ([x2 . rest2]
          (f x1 x2 (recur rest1 rest2)))
         (else iv)))
      (else iv))))

(def* foldr
  ((f iv lst)
   (foldr1 f iv lst))
  ((f iv lst1 lst2)
   (foldr2 f iv lst1 lst2))
  ((f iv lst1 lst2 . rest)
   (apply foldr* f iv lst1 lst2 rest)))

(def (foldr* (f : :procedure) iv . rest)
  (let recur ((rest rest))
    (if (andmap1 pair? rest)
      (apply f
        (:- (foldr1 (lambda (xs r) (cons (car xs) r))
                    (list (recur (map cdr rest)))
                    rest)
            :list))
      iv)))

;; Destructively remove the empty lists from a list of lists, returns the list.
;; : (List (List X)) -> (List (NonEmptyList X))
(def (remove-nulls! lists)
  (def (process-tails! previous-cell rest)
    (match rest
      ([[] . r] (set-cdr! (:- previous-cell :pair) (remove-nulls! r)))
      ([_ . r] (process-tails! rest r))
      (_ (void))))
  (match lists
    ([[] . r] (remove-nulls! r))
    ([_ . r] (process-tails! lists r) lists)
    (_ lists))) ;; []

;; : (List X) X -> (NonEmptyList X)
(def (append1! l x)
  => :list
  (let (l2 [x])
    (if (pair? l)
      (using (l :- :pair)
        (begin (set-cdr! (##last-pair l) l2) l))
      l2)))

;; Append the elements of the list in the first argument to the front of the list
;; in second argument until an element satisfies a predicate.
;; Return two values, the rest of the first list including the element
;; satisfying the predicate if any (or the empty list if none exists),
;; and the tail with the reverse of the rhead up till then appended in front.
;; : (X -> Bool) (List X) (List X) -> (List X) (List X)
(def (append-reverse-until (pred : :procedure) rhead tail)
  => :values
  (let loop ((rhead rhead) (tail tail))
    => :values
    (match rhead
      ([] (values [] tail))
      ([a :: r]
       (if (pred a)
         (values rhead tail)
         (loop r (cons a tail)))))))

(def (andmap1 (f : :procedure) lst)
  => :boolean
  (let lp ((rest lst))
    => :boolean
    (match rest
      ([x . rest]
       (and (f x) (lp rest)))
      (else #t))))

(def (andmap2 (f : :procedure) lst1 lst2)
  => :boolean
  (let lp ((rest1 lst1) (rest2 lst2))
    => :boolean
    (match rest1
      ([x1 . rest1]
       (match rest2
         ([x2 . rest2]
          (and (f x1 x2) (lp rest1 rest2)))
         (else #t)))
      (else #t))))

(def* andmap
  ((f lst)
   (andmap1 f lst))
  ((f lst1 lst2)
   (andmap2 f lst1 lst2))
  ((f lst1 lst2 . rest)
   (apply andmap* f lst1 lst2 rest)))

(def (andmap* (f : :procedure) . rest)
  => :boolean
  (let recur ((rest rest))
    => :boolean
    (if (andmap1 pair? rest)
      (and (apply f (map car rest))
           (recur (map cdr rest)))
      #t)))

(def (ormap1 (f : :procedure) lst)
  (let lp ((rest lst))
    (match rest
      ([x . rest]
       (or (f x) (lp rest)))
      (else #f))))

(def (ormap2 (f : :procedure) lst1 lst2)
  (let lp ((rest1 lst1) (rest2 lst2))
    (match rest1
      ([x1 . rest1]
       (match rest2
         ([x2 . rest2]
          (or (f x1 x2) (lp rest1 rest2)))
         (else #f)))
      (else #f))))

(def* ormap
  ((f lst)
   (ormap1 f lst))
  ((f lst1 lst2)
   (ormap2 f lst1 lst2))
  ((f lst1 lst2 . rest)
   (apply ormap* f lst1 lst2 rest)))

(def (ormap* (f : :procedure) . rest)
  (let recur ((rest rest))
    (if (andmap1 pair? rest)
      (or (apply f (map car rest))
          (recur (map cdr rest)))
      #f)))

(def (filter-map1 (f : :procedure) lst)
  => :list
  (let recur ((rest lst))
    => :list
    (match rest
      ([x . rest]
       (cond
        ((f x) => (lambda (r) (cons r (recur rest))))
        (else (recur rest))))
      (else []))))

(def (filter-map2 (f : :procedure) lst1 lst2)
  => :list
  (let recur ((rest1 lst1) (rest2 lst2))
    => :list
    (match rest1
      ([x1 . rest1]
       (match rest2
         ([x2 . rest2]
          (cond
           ((f x1 x2) => (lambda (r) (cons r (recur rest1 rest2))))
           (else (recur rest1 rest2))))
         (else [])))
      (else []))))

(def* filter-map
  ((f lst)
   (filter-map1 f lst))
  ((f lst1 lst2)
   (filter-map2 f lst1 lst2))
  ((f lst1 lst2 . rest)
   (apply filter-map* f lst1 lst2 rest)))

(def (filter-map* (f : :procedure) . rest)
  => :list
  (let recur ((rest rest))
    => :list
    (if (andmap1 pair? rest)
      (cond
       ((apply f (map car rest))
        => (lambda (r) (cons r (recur (map cdr rest)))))
       (else
        (recur (map cdr rest))))
      [])))

(defrules defaget ()
  ((_ aget assf)
   (def (aget key lst (default #f))
     (cond
      ((and (pair? lst) (assf key lst)) => cdr)
      ((procedure? default)
       ((:- default :procedure) key))
      (else default)))))

(defaget agetq assq)
(defaget agetv assv)
(defaget aget assoc)

;; backwards compatibility aliases until we switch to the new name
(def assgetq agetq)
(def assgetv agetv)
(def assget  aget)

(defrules defpget ()
  ((_ pget cmp)
   (def (pget key lst (default #f))
     (let lp ((rest lst))
       (match rest
         ([k v . rest]
          (if (cmp k key) v (lp rest)))
         (else
          (if (procedure? default)
            ((:- default :procedure) key)
            default)))))))

(defpget pgetq eq?)
(defpget pgetv eqv?)
(defpget pget equal?)

(def (find (pred : :procedure) lst)
  (cond
   ((memf pred lst) => ##car)
   (else #f)))

(def (memf (proc : :procedure) lst)
  (let lp ((rest lst))
    (match rest
      ([hd . tl]
       (if (proc hd) rest (lp tl)))
      (else #f))))

(defrules defremove1 ()
  ((_ remove cmp)
   (def (remove el lst)
     (let lp ((rest lst) (r []))
       (match rest
         ([hd . rest]
          (if (cmp el hd)
            (foldl1 cons rest r)
            (lp rest (cons hd r))))
         (else lst))))))

(defremove1 remove1 equal?)
(defremove1 remv1 eqv?)
(defremove1 remq1 eq?)

(def (remf (proc : :procedure) lst)
  (let lp ((rest lst) (r []))
    (match rest
      ([hd . rest]
       (if (proc hd)
         (foldl1 cons rest r)
         (lp rest (cons hd r))))
      (else lst))))

(def (1+ (x : :number)) => :number
  (+ x 1))

(declare-inline 1+
  (ast-rules (%#call)
    ((%#call _ arg)
     (%#call (%#ref +) arg (%#quote 1)))))

(def (1- (x : :number)) => :number
  (- x 1))

(declare-inline 1-
  (ast-rules (%#call)
    ((%#call _ arg)
     (%#call (%#ref -) arg (%#quote 1)))))

(def (fx1+ (x : :fixnum)) => :fixnum
  (fx+ x 1))

(declare-inline fx1+
  (ast-rules (%#call)
    ((%#call _ arg)
     (%#call (%#ref fx+) arg (%#quote 1)))))

(def (fx1- (x : :fixnum)) => :fixnum
  (fx- x 1))

(declare-inline fx1-
  (ast-rules (%#call)
    ((%#call _ arg)
     (%#call (%#ref fx-) arg (%#quote 1)))))

(def fxshift
  fxarithmetic-shift)
(def fx/
  fxquotient)
(def fx%
  fxremainder)
(def (fx>=0? x) => :boolean
  (and (fixnum? x) (##fx>= x 0)))
(def (fx>0? x) => :boolean
  (and (fixnum? x) (##fx> x 0)))
(def (fx=0? x) => :boolean
  (##fx= x 0))
(def (fx<0? x) => :boolean
  (and (fixnum? x) (##fx< x 0)))
(def (fx<=0? x) => :boolean
  (and (fixnum? x) (##fx<= x 0)))

(def (interned-symbol? x)
  => :boolean
  (and (symbol? x)
       (not (uninterned-symbol? x))))

(def (display-as-string x (port :~ output-port? :- :port))
  => :void
  (cond
   ((or (string? x) (symbol? x) (keyword? x) (number? x) (char? x))
    (display x port))
   ((pair? x)
    (display-as-string (car x) port)
    (display-as-string (cdr x) port))
   ((vector? x)
    (vector-for-each (cut display-as-string <> port) x))
   ((or (null? x) (void? x) (eof-object? x) (boolean? x))
    (void))
   (else
    (abort! (raise-contract-violation-error "cannot convert as string"
                                            value: x)))))

(def* as-string
  ((x)
   (cond
    ((string? x) x)
    ((symbol? x)
     (symbol->string x))
    ((keyword? x)
     (keyword->string x))
    ((number? x)
     (number->string x))
    (else
     (call-with-output-string [] (cut display-as-string x <>)))))
  (args
   (call-with-output-string [] (cut display-as-string args <>))))

(def* make-symbol
  ((x) (if (interned-symbol? x) x (string->symbol (as-string x))))
  (args (string->symbol (apply as-string args))))

(def* make-keyword
  ((x) (if (interned-keyword? x) x (string->keyword (as-string x))))
  (args (string->keyword (apply as-string args))))

(def (interned-keyword? x)
  => :boolean
  (and (keyword? x)
       (not (uninterned-keyword? x))))

(def (symbol->keyword (sym : :symbol))
  => :keyword
  (if (uninterned-symbol? sym)
    (string->uninterned-keyword (symbol->string sym))
    (string->keyword (symbol->string sym))))

(def (keyword->symbol (sym : :keyword))
  => :symbol
  (if (uninterned-keyword? sym)
    (string->uninterned-symbol (keyword->string sym))
    (string->symbol (keyword->string sym))))

(def (bytes->string (bstr : :u8vector)
                       (enc  : :symbol := 'UTF-8))
  => :string
  (if (eq? enc 'UTF-8)
    (utf8->string bstr)
    (let* ((in (open-input-u8vector `(char-encoding: ,enc init: ,bstr)))
           (len (u8vector-length bstr))
           (out (make-string len))
           (n (read-substring out 0 len in)))
      (string-shrink! out n)
      out)))

(def (string->bytes (str : :string)
                       (enc : :symbol := 'UTF-8))
  => :u8vector
  (if (eq? enc 'UTF-8)
    (string->utf8 str)
    (substring->bytes str 0 (string-length str) enc)))

(def (substring->bytes (str : :string)
                       (start :~ nonnegative-fixnum? :- :fixnum)
                       (end :~ nonnegative-fixnum? :- :fixnum)
                       (enc 'UTF-8))
  => :u8vector
  (if (eq? enc 'UTF-8)
    (string->utf8 str start end)
    (let ((out (open-output-u8vector `(char-encoding: ,enc))))
      (write-substring str start end out)
      (get-output-u8vector out))))

(def (string-empty? (str : :string))
  => :boolean
  (fxzero? (string-length str)))

;; start is inclusive, end is exclusive, start < end, as per SRFI-13
;; Like in SRFI-13, criterion can be a character or predicate,
;; but it cannot be a "char-set" (no such notion here yet).
(def (string-index (str : :string)
                   criterion
                   (start :~ nonnegative-fixnum? :- :fixnum :=  0)
                   (end :? :fixnum := #f))
  (let (end (or end (string-length str)))
    (cond
     ((< start 0)
      (abort! (raise-contract-violation-error "invalid start for string-index"
                                              value: [str start])))
     ((> end (string-length str))
      (abort! (raise-contract-violation-error "invalid end for string-index"
                                              value: [str end])))
     ((char? criterion)
      (__string-index/char str criterion start end))
     ((procedure? criterion)
      (__string-index/pred str criterion start end))
     (else
      (abort! (raise-contract-violation-error "string-index criterion must be char or procedure"
                                              value: criterion))))))

(def (__string-index/char (str :- :string)
                          (char :- :char)
                          (start :- :fixnum)
                          (end :- :fixnum))
  (let lp ((k start))
    (using (k :- :fixnum)
      (and (fx< k end)
           (if (eq? char (##string-ref str k))
             k
             (lp (fx+ k 1)))))))

(def (__string-index/pred (str :- :string)
                          (pred? :- :procedure)
                          (start :- :fixnum)
                          (end :- :fixnum))
  (let lp ((k start))
    (using (k :- :fixnum)
      (and (fx< k end)
           (if (pred? (##string-ref str k))
             k
             (lp (fx+ k 1)))))))

;; NB: API different from string-index or SRFI-13's string-index-right
;; start and end are both inclusive, start >= end, and #f not accepted for the start or end
(def (string-rindex (str : :string)
                    criterion
                    (start : :fixnum := (fx- (string-length str) 1))
                    (end : :fixnum := 0))
  (cond
   ((>= start (string-length str))
    (abort! (raise-contract-violation-error "invalid start for string-rindex"
                                            value: [str start])))
   ((< end 0)
    (abort! (raise-contract-violation-error "invalid end for string-rindex"
                                            value: [str end])))
   ((char? criterion)
    (__string-rindex/char str criterion start end))
   ((procedure? criterion)
    (__string-rindex/pred str criterion start end))
   (else
    (abort! (raise-contract-violation-error "string-rindex criterion must be char or procedure"
                                            value: criterion)))))

(def (__string-rindex/char (str :- :string)
                           (char :- :char)
                           (start :- :fixnum)
                           (end :- :fixnum))
  (let lp ((k start))
    (using (k :- :fixnum)
      (and (fx>= k end)
           (if (eq? char (##string-ref str k))
             k
             (lp (fx- k 1)))))))

(def (__string-rindex/pred (str :- :string)
                           (pred? :- :procedure)
                           (start :- :fixnum)
                           (end :- :fixnum))
  (let lp ((k start))
    (using (k :- :fixnum)
      (and (fx>= k end)
           (if (pred? (##string-ref str k))
             k
             (lp (fx- k 1)))))))

(def (string-split (str : :string) (char : :char))
  => :list
  (let ((len (string-length str)))
    (let lp ((start 0) (r '()))
      => :list
      (using (start :- :fixnum)
        (cond
         ((string-index str char start)
          => (lambda (end)
               (using (end :- :fixnum)
                 (lp (fx+ end 1) (cons (##substring str start end) r)))))
         ((fx< start len)
          (:- (foldl cons (list (##substring str start len)) r) :list))
         (else
          (reverse! r)))))))

(def (string-join strs join)
  => :string
  (def (join-length strs jlen)
    (let lp ((rest strs) (len 0))
      (using (len :- :fixnum)
        (match rest
          ([hd . rest]
           (if (string? hd)
             (using (hd :- :string)
               (if (pair? rest)
                 (lp rest
                     (fx+ (string-length hd)
                          jlen len))
                 (fx+ (string-length hd)
                      len)))
             (abort! (raise-contract-violation-error "expected string"
                                                     value: hd))))
          (else 0)))))

  (let* ((join
          (:- (cond
               ((char? join)
                (string join))
               ((string? join)
                join)
               (else
                (abort! (raise-contract-violation-error "expected string or char"
                                                        value: join))))
              :string))
          (jlen (string-length join))
          (olen (:- (join-length strs jlen) :fixnum))
          (ostr (make-string olen)))
    (let lp ((rest strs) (k 0))
      => :string
      (using (k :- :fixnum)
        (match rest
          ([hd . rest]
           (using (hd :- :string)
             (let ((hdlen (string-length hd)))
               (if (pair? rest)
                 (begin
                   (##substring-move! hd 0 hdlen ostr k)
                   (##substring-move! join 0 jlen ostr (##fx+ k hdlen))
                   (lp rest (fx+ k hdlen jlen)))
                 (begin
                   (##substring-move! hd 0 hdlen ostr k)
                   ostr)))))
          (else "")))))) ; empty

(def (read-u8vector (bytes : :u8vector)
                    (port  :~ input-port? :- :port)
                    (start :~ (in-range? 0 (u8vector-length bytes)) :- :fixnum
                           := 0)
                    (end   :~ (in-range-inclusive? start (u8vector-length bytes))  :- :fixnum
                           := (u8vector-length bytes)))
  => :fixnum
  (:- (##read-subu8vector bytes start end port)
      :fixnum))

(def (write-u8vector (bytes : :u8vector)
                     (port  :~ output-port? :- :port)
                     (start :- :fixnum := 0)
                     (end   :~ (in-range-inclusive? start (u8vector-length bytes)) :- :fixnum
                            := (u8vector-length bytes)))
  => :void
  (:- (##write-subu8vector bytes start end port)
      :void))

(defrules DBG ()
  ((_ . a) (DBG/1 1 . a)))

(defrules DBG/1 (quote)
  ;; Each expr can be optionally prefixed by a quoted name, which defaults to the quoted expr
  ;; 1. Specially recognize the last expression and its name (if any)
  ((d 1 tag exprs ... 'name expr)
   (d 2 () (exprs ...) tag name expr))
  ((d 1 tag exprs ... expr)
   (d 2 () (exprs ...) tag expr expr))
  ((_ 1 tag)
   (DBG-helper tag '() '() #f #f))
  ;; 2. Process each intermediate expr and its name, accumulating (name expr) in reverse
  ((d 2 l ('name expr . r) . a)
   (d 2 ((name expr) . l) r . a))
  ((d 2 l (expr . r) . a)
   (d 2 ((expr expr) . l) r . a))
  ((d 2 l () . a)
   (d 3 () l . a))
  ;; 3. reverse intermediate exprs back in order, then expand to DBG-helper
  ((d 3 l (h . r) . a)
   (d 3 (h . l) r . a))
  ((d 3 ((names exprs) ...) () tag name expr)
   (let ((tagval tag)
         (thunk (lambda () expr)))
     (if tagval
       (DBG-helper tagval '(names ...) (list (lambda () exprs) ...) 'name thunk)
       (thunk)))))

(def DBG-printer (make-parameter write))

(def (DBG-helper tag dbg-exprs dbg-thunks expr thunk)
  (letrec
      ((o (current-output-port))
       (e (current-error-port))
       (p (DBG-printer))
       (f (lambda () (force-output o) (force-output e)))
       (d (lambda (x) (display x e)))
       (w (lambda (x) (p x e)))
       (n (lambda () (newline e)))
       (v (lambda (l) (for-each (lambda (x) (d " ") (w x)) l) (n)))
       (x (lambda (expr thunk)
            (call-with-values thunk
              (lambda x (f) (d "  ") (w expr) (d " =>") (v x) (f) (apply values x))))))
    (if tag
      (begin
        (unless (void? tag) (f) (d tag) (n))
        (for-each x dbg-exprs dbg-thunks)
        (if thunk (x expr thunk) (void)))
      (if thunk (thunk) (void)))))
