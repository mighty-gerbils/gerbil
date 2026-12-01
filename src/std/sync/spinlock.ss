;;; -*- Gerbil -*-
;;; © vyzo
;;; spin locks (TTAS acquire/release with CPU relax backoff & SRFI-226 barrier)
(import :gerbil/runtime/util
        :gerbil/runtime/control
        ./atomic)
(export SpinLock SpinLock?
        spin-lock!
        spin-unlock!
        %spin-trylock-into!
        %spin-lock-slow!
        %spin-lock-into!
        %spin-unlock-if-held!
        do-with-spin-lock)


;; Inline atomic owner slot (slot 1, zero extra vector box per SpinLock).
(defstruct SpinLock (lk (max :- :fixnum))
  constructor: :init!
  final: #t)

(defmethod {:init! SpinLock}
  (lambda (self (max-spin 10 : :fixnum))
    (set! self.lk #f)
    (set! self.max max-spin)))

;; Explicit interrupt & STW-GC safepoint executed ONLY while the spinlock is NOT held.
;; Calling `##thread-yield!` inside `(declare (interrupts-enabled))` makes this a
;; non-leaf procedure so Gambit emits a real `___POLL(...)` checkpoint (acknowledging
;; STW-GC sync barriers and pending async `##thread-intr!`) before yielding.
(def (%spin-safepoint!)
  (declare (interrupts-enabled))
  (##thread-yield!))

;; Non-interruptible single-CAS fast acquire (zero ___POLL, zero allocation).
;; When `held-box` is non-#f, sets `held-box[0] = #t` atomically inside the same
;; non-interruptible region so async `##thread-intr!` can never leak the spinlock.
(def (%spin-trylock-into! lock self held-box)
  (declare (not safe) (not interrupts-enabled))
  (if (##not (struct-atomic-cas! SpinLock lock lk #f self acquire))
    (begin
      (when held-box
        (##vector-set! held-box 0 #t))
      #t)
    #f))

;; Bounded TTAS burst without interrupts; returns #t if acquired (with held-box set),
;; or the observed owner value if still contended after `max-spin` pauses.
(def (%spin-burst-into! lock self held-box max-spin)
  (declare (not safe) (not interrupts-enabled))
  (let again ((spin 0))
    (let ((cur (struct-atomic-ref SpinLock lock lk acquire)))
      (cond
       ((##not cur)
        (let ((owner (struct-atomic-cas! SpinLock lock lk #f self acquire)))
          (if (##not owner)
            (begin
              (when held-box
                (##vector-set! held-box 0 #t))
              #t)
            (if (##fx< spin max-spin)
              (begin
                (__cpu-relax!)
                (again (##fx+ spin 1)))
              owner))))
       ((##fx< spin max-spin)
        (__cpu-relax!)
        (cond-expand
          ((not gerbil-smp)
           (##thread-yield!)))
        (again (##fx+ spin 1)))
       (else cur)))))

;; Contended slow path: zero ___POLL after acquire; executes `__check-spin-deadlock!`
;; and `%spin-safepoint!` (___POLL + ##thread-yield!) ONLY while the lock is NOT held.
(def (%spin-lock-slow! lock self held-box)
  (declare (not safe) (not interrupts-enabled) (not inline))
  (let ((max-spin (&SpinLock-max lock)))
    (let retry ()
      (let ((res (%spin-burst-into! lock self held-box max-spin)))
        (unless (##eq? res #t)
          (__check-spin-deadlock! lock res self)
          (%spin-safepoint!)
          (retry))))))

;; Non-interruptible check-and-release for `do-with-spin-lock` (zero ___POLL).
;; Prevents both leaked spinlocks and double-unlock on async `##thread-intr!`.
(def (%spin-unlock-if-held! lock held-box)
  (declare (not safe) (not interrupts-enabled))
  (when (##vector-ref held-box 0)
    (##vector-set! held-box 0 #f)
    (struct-atomic-cas! SpinLock lock lk (##current-thread) #f release)))

(definline (%spin-lock-into! (lock : SpinLock) held-box)
  (let ((self (##current-thread)))
    (declare (not interrupts-enabled))
    (unless (%spin-trylock-into! lock self held-box)
      (%spin-lock-slow! lock self held-box))))

(definline (spin-lock! (lock : SpinLock))
  (let ((self (##current-thread)))
    (declare (not interrupts-enabled))
    (unless (%spin-trylock-into! lock self #f)
      (%spin-lock-slow! lock self #f))))

(def (__check-spin-deadlock! lock owner self)
  (declare (not interrupts-enabled))
  (when (thread? owner)
    (cond
     ((eq? owner self)
      (##thread-deadlock-action!))
     ;; Re-verify lk == owner via atomic RMW after observing termination
     ;; so a thread that unlocked cleanly before exiting cannot trigger a
     ;; false abandoned-mutex exception under SMP.
     ((and (thread-dead? owner)
           (eq? (struct-atomic-cas! SpinLock lock lk owner owner acquire-release) owner))
      (##thread-abandoned-mutex-action!)))))

(definline (spin-unlock! (lock : SpinLock))
  (declare (not interrupts-enabled))
  (struct-atomic-cas! SpinLock lock lk (##current-thread) #f release))

(defrules do-with-spin-lock ()
  ((_ lock-expr ~ klass body rest ...)
   (signature-contract? #'(~ klass))
   (~ (do-with-spin-lock lock-expr body rest ...)
      klass))
  ((_ lock-expr body rest ...)
   (let ((__lock lock-expr)
         (__eh (##current-exception-handler))
         (__held-box (##vector #f)))
     (##with-exception-handler
      (lambda (__exn)
        (declare (not interrupts-enabled))
        (%spin-unlock-if-held! __lock __held-box)
        (__eh __exn)
        ;; if a non-abortive handler returns here the state is inconsistent -- we need to bail
        (##thread-end-with-uncaught-exception! __exn))
      (lambda ()
        (%spin-lock-into! __lock __held-box)
        (let ((__res (__call-with-runtime-barrier (lambda () body rest ...))))
          (%spin-unlock-if-held! __lock __held-box)
          __res))))))
