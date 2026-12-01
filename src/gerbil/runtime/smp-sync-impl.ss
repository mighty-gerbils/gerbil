;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Single-authority async-interrupt-safe owned-mutex & condvar SMP helpers.
;;;
;;; Included by:
;;;   - `src/gerbil/runtime/util.ss` (`namespace: #f`) for runtime modules
;;;     (`thread.ss`, `control.ss`, `loader.ss`, `init.ss`, `eval.ss`, `hash.ss`).
;;;   - `src/gerbil/compiler/base.ss` (`namespace: gxc`) so stage1 `gerbil/compiler`
;;;     loads cleanly inside the frozen stage0 `boot-gxi` during `build-bach.ss`
;;;     without duplicating mutex/condvar code or modifying `src/bootstrap/*`.
;;;
;;; State encoding in 1-slot vector `state`:
;;;   0 = idle (not yet acquiring)
;;;   1 = acquiring (self did NOT own mx before entry; unwind checks exact ownership
;;;       so an async interrupt during contended handoff releases mx without leaking)
;;;   2 = held (this scope acquired mx; release once on normal exit or unwind)
;;;   3 = released (this scope already released mx; never unlock again)
(cond-expand
 (gerbil-smp
  (extern namespace: #f
    ##mutex-signal-and-condvar-wait!
    ##condvar-signal-no-reschedule!)

  (def (__runtime-cv-wait! mx cv)
    (declare (not safe) (not interrupts-enabled))
    (##mutex-signal-and-condvar-wait! mx cv #t))

  (def (__runtime-cv-wait-timeout! mx cv tm)
    (declare (not safe) (not interrupts-enabled))
    (##mutex-signal-and-condvar-wait! mx cv tm))

  (def (__runtime-cv-signal! cv)
    (declare (not safe) (not interrupts-enabled))
    (##condvar-signal-no-reschedule! cv #f))

  (def (__runtime-cv-broadcast! cv)
    (declare (not safe) (not interrupts-enabled))
    (##condvar-signal-no-reschedule! cv #t))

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
  ;; state transitions (e.g. loader single-flight finalize/error publication and
  ;; compile-executor job completion) cannot be cancelled before publishing state
  ;; and broadcasting waiters.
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
  (def (__runtime-cv-wait! mx cv)
    (mutex-unlock! mx cv))
  (def (__runtime-cv-wait-timeout! mx cv tm)
    (if (eq? tm #t)
      (mutex-unlock! mx cv)
      (mutex-unlock! mx cv tm)))
  (def (__runtime-cv-signal! cv)
    (condition-variable-signal! cv))
  (def (__runtime-cv-broadcast! cv)
    (condition-variable-broadcast! cv))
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
