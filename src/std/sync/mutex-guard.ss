;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Async-interrupt-safe internal owned-mutex guards for SMP synchronization primitives.
;;;
;;; Why owned mutexes instead of `macro-mutex-lock-anonymously!`:
;;; Under Gambit SMP, when a contended mutex transfers ownership in
;;; `##mutex-unlock-out-of-line!`, the mutex state is updated BEFORE the woken
;;; waiter runs `##thread-resume-execution!`. If an async `##thread-intr!` arrives
;;; during that run-queue handoff window, Gambit dispatches the interrupt before
;;; `##thread-locked-mutex-action!`. For an anonymous (`not-owned`) mutex, the
;;; interrupted thread cannot detect ownership and Gambit never abandons it,
;;; permanently deadlocking the mutex.
;;;
;;; Using owned mutexes (`macro-mutex-lock! mx #f self`) lets us:
;;;   1. Keep an inline, zero-allocation fast path (`%mx-trylock-owned!`) for
;;;      uncontended critical sections.
;;;   2. Detect and release handoff-owned mutexes on cancellable wait paths
;;;      (`with-internal-mutex-cancellable!`), or defer async interrupts across
;;;      short unlock/cleanup/wakeup critical sections until `mx` is unlocked and
;;;      any condvar signal has been issued (`with-internal-mutex-uninterruptible!`).
;;;   3. Self-heal transparently if a peer is hard-terminated during mutex handoff
;;;      (Gambit marks the owned mutex `abandoned`, never deadlocking survivors).

(export %mx-trylock-owned!
        %mx-owned-by?
        %mx-unlock-if-owned!
        %mx-unlock!
        %cv-wait!
        %cv-signal!
        %cv-broadcast!
        %cv-notify!
        %mx-call-uninterruptible!
        %mx-call-cancellable!
        with-internal-mutex-uninterruptible!
        with-internal-mutex-cancellable!)

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    macro-lock-mutex!
    macro-unlock-mutex!
    macro-lock-thread!
    macro-unlock-thread!
    macro-btq-owner
    macro-btq-link!
    macro-mutex-state-not-abandoned
    macro-mutex-lock!
    macro-mutex-unlock!
    ##mutex-signal-and-condvar-wait!
    ##condvar-signal-no-reschedule!
    ##thread-abandoned-mutex-action!)

  ;; Capture the runtime type descriptor of Gambit's abandoned-mutex-exception
  ;; once at load time so non-interruptible handlers can identify it with zero
  ;; allocation and zero ___POLL checks.
  (def %abandoned-mutex-exc-type
    (##structure-type
     (##continuation-capture
      (lambda (k)
        (##with-exception-handler
         (lambda (e) (##continuation-return k e))
         (lambda () (##thread-abandoned-mutex-action!)))))))

  (def (%abandoned-mutex-exc? e)
    (declare (not safe) (not interrupts-enabled))
    (and (##structure? e)
         (##eq? (##structure-type e) %abandoned-mutex-exc-type)))

  ;; Non-blocking inline owned trylock (zero allocation, zero ___POLL).
  ;; Succeeds iff `mx` is unlocked/not-abandoned; otherwise returns #f so the
  ;; caller enters the contended owned-lock slow path.
  (def (%mx-trylock-owned! mx self)
    (declare (not safe) (not interrupts-enabled))
    (##check-heap-limit)
    (macro-lock-mutex! mx)
    (if (##eq? (macro-btq-owner mx) (macro-mutex-state-not-abandoned))
      (begin
        (macro-lock-thread! self)
        (macro-btq-link! mx self)
        (macro-unlock-thread! self)
        (macro-unlock-mutex! mx)
        #t)
      (begin
        (macro-unlock-mutex! mx)
        #f)))

  ;; Exact lock-synchronized ownership check (safe on weak-memory ARM64).
  (def (%mx-owned-by? mx self)
    (declare (not safe) (not interrupts-enabled))
    (macro-lock-mutex! mx)
    (let ((owned? (##eq? (macro-btq-owner mx) self)))
      (macro-unlock-mutex! mx)
      owned?))

  ;; Release `mx` iff currently owned by `self` (used on interrupt unwind).
  (def (%mx-unlock-if-owned! mx self)
    (declare (not safe) (not interrupts-enabled))
    (when (%mx-owned-by? mx self)
      (macro-mutex-unlock! mx)))

  ;; Contended slow path for unlock/cleanup/wakeup critical sections.
  ;; Defers any async ##thread-intr! until `mx` is acquired and `thunk` finishes
  ;; (unlocking `mx` and issuing any condvar wakeup), then re-raises the first
  ;; deferred interrupt cleanly. Declared (not interrupts-enabled) at entry so
  ;; callers like `%rwlock-read-unlock-if-held!` have zero ___POLL window between
  ;; atomic state mutation and acquiring `mx`.
  (def (%mx-call-uninterruptible! mx self thunk)
    (declare (not interrupts-enabled))
    (let ((has-err? #f)
          (err-val #f)
          (done? #f)
          (res #!void))
      (let loop ()
        (##continuation-capture
         (lambda (cont)
           (##with-exception-handler
            (lambda (e)
              (declare (not interrupts-enabled))
              (unless (or has-err? (%abandoned-mutex-exc? e))
                (set! has-err? #t)
                (set! err-val e))
              (##continuation-return cont #f))
            (lambda ()
              (declare (not interrupts-enabled))
              (unless (%mx-owned-by? mx self)
                (macro-mutex-lock! mx #f self))
              (set! res (thunk))
              (set! done? #t)
              #t))))
        (unless done?
          (loop)))
      (when has-err?
        (raise err-val))
      res))

  ;; Contended slow path for cancellable wait/acquire steps.
  ;; If an async ##thread-intr! arrives during contended wait or right after
  ;; `##mutex-unlock-out-of-line!` handed `mx` to `self`, releases `mx` if owned
  ;; and propagates the interrupt without executing `thunk`.
  (def (%mx-call-cancellable! mx self thunk)
    (declare (not interrupts-enabled))
    (let ((has-err? #f)
          (err-val #f)
          (done? #f)
          (res #!void))
      (let loop ()
        (##continuation-capture
         (lambda (cont)
           (##with-exception-handler
            (lambda (e)
              (declare (not interrupts-enabled))
              (if (%abandoned-mutex-exc? e)
                (##continuation-return cont #f)
                (begin
                  (%mx-unlock-if-owned! mx self)
                  (set! has-err? #t)
                  (set! err-val e)
                  (##continuation-return cont #f))))
            (lambda ()
              (declare (not interrupts-enabled))
              (unless (%mx-owned-by? mx self)
                (macro-mutex-lock! mx #f self))
              (set! res (thunk))
              (set! done? #t)
              #t))))
        (unless (or done? has-err?)
          (loop)))
      (when has-err?
        (raise err-val))
      res))

  ;; Execute `body ...` under owned internal mutex `mx`, deferring async
  ;; interrupts on contention until `body ...` has unlocked `mx` and signaled.
  ;; Zero closure allocation on the uncontended fast path, and zero ___POLL
  ;; between caller state mutation and mutex acquisition.
  ;; Contract: `body ...` MUST release `mx` via `(%mx-unlock! mx)`.
  (defrule (with-internal-mutex-uninterruptible! mx-expr body ...)
    (let ((__mx mx-expr)
          (__self (##current-thread)))
      (declare (not interrupts-enabled))
      (if (%mx-trylock-owned! __mx __self)
        (begin body ...)
        (%mx-call-uninterruptible!
         __mx __self
         (lambda ()
           (declare (not interrupts-enabled))
           body ...)))))

  ;; Inline SMP mutex unlock and condvar wait/signal primitives.
  ;; Centralizes `##mutex-signal-and-condvar-wait!` and `##condvar-signal-no-reschedule!`
  ;; so stdlib synchronization modules never duplicate externs or cond-expand boilerplate.
  (defrule (%mx-unlock! mx)
    (macro-mutex-unlock! mx))

  (defrules %cv-wait! ()
    ((_ mx cv)
     (##mutex-signal-and-condvar-wait! mx cv #t))
    ((_ mx cv tm)
     (##mutex-signal-and-condvar-wait! mx cv tm)))

  (defrule (%cv-signal! cv)
    (##condvar-signal-no-reschedule! cv #f))

  (defrule (%cv-broadcast! cv)
    (##condvar-signal-no-reschedule! cv #t))

  (defrule (%cv-notify! cv broadcast?)
    (##condvar-signal-no-reschedule! cv broadcast?))

  ;; Execute `body ...` under owned internal mutex `mx`, releasing `mx` cleanly
  ;; if an async interrupt cancels a contended wait or handoff.
  ;; Zero closure allocation on the uncontended fast path.
  ;; Contract: `body ...` MUST release `mx` via `(%mx-unlock! mx)` or
  ;; `(%cv-wait! mx cv [tm])`.
  (defrule (with-internal-mutex-cancellable! mx-expr body ...)
    (let ((__mx mx-expr)
          (__self (##current-thread)))
      (declare (not interrupts-enabled))
      (if (%mx-trylock-owned! __mx __self)
        (begin body ...)
        (%mx-call-cancellable!
         __mx __self
         (lambda ()
           (declare (not interrupts-enabled))
           body ...))))))

 (else
  (def (%mx-trylock-owned! mx self) #f)
  (def (%mx-owned-by? mx self) (eq? (mutex-state mx) self))
  (def (%mx-unlock-if-owned! mx self)
    (when (eq? (mutex-state mx) self)
      (mutex-unlock! mx)))
  (defrule (%mx-unlock! mx)
    (mutex-unlock! mx))
  (defrules %cv-wait! ()
    ((_ mx cv)
     (mutex-unlock! mx cv))
    ((_ mx cv tm)
     (let ((__tm tm))
       (cond
        ((eq? __tm #t) (mutex-unlock! mx cv))
        ((flonum? __tm) (mutex-unlock! mx cv (seconds->time __tm)))
        (else (mutex-unlock! mx cv __tm))))))
  (defrule (%cv-signal! cv)
    (condition-variable-signal! cv))
  (defrule (%cv-broadcast! cv)
    (condition-variable-broadcast! cv))
  (defrule (%cv-notify! cv broadcast?)
    (if broadcast?
      (condition-variable-broadcast! cv)
      (condition-variable-signal! cv)))
  (def (%mx-call-uninterruptible! mx self thunk)
    (mutex-lock! mx)
    (thunk))
  (def (%mx-call-cancellable! mx self thunk)
    (mutex-lock! mx)
    (thunk))
  (defrule (with-internal-mutex-uninterruptible! mx-expr body ...)
    (begin
      (mutex-lock! mx-expr)
      body ...))
  (defrule (with-internal-mutex-cancellable! mx-expr body ...)
    (begin
      (mutex-lock! mx-expr)
      body ...))))
