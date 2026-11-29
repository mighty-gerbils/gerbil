;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Lock-free fast-path counting semaphore on unified N:M Gambit threads
;;; (inline atomic CAS permit fast path + lazy sync + raw-flonum anonymous-mutex Dekker slow path)

(import :std/error
        :gerbil/runtime/util)
(export Semaphore
        Semaphore?
        semaphore?
        make-semaphore
        semaphore-count
        semaphore-try-acquire!
        semaphore-acquire!
        semaphore-release!
        with-semaphore)

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    macro-mutex-lock-anonymously!
    macro-mutex-unlock!
    ##mutex-signal-and-condvar-wait!
    ##condvar-signal-no-reschedule!)))

;; Inline atomic layout (slot 0 = type descriptor):
;;   slot 1 = sync    (#f until slow path needed, lazily CAS-installed (mx . cv))
;;   slot 2 = name    (debug name)
;;   slot 3 = permits (available permits >= 0, updated via atomic CAS)
;;   slot 4 = waiters (SeqCst count of threads entering or parked in slow path)
(defstruct Semaphore ((sync    :- :t)
                      (name    :- :t)
                      (permits :- :fixnum)
                      (waiters :- :fixnum))
  final: #t
  constructor: :init!)

(defalias semaphore? Semaphore?)

(defmethod {:init! Semaphore}
  (lambda (self (initial 0) (name 'semaphore))
    (unless (and (fixnum? initial) (fx>= initial 0))
      (raise-bad-argument make-semaphore "non-negative fixnum" initial))
    (set! self.sync #f)
    (set! self.name name)
    (set! self.permits (:- initial :fixnum))
    (set! self.waiters 0)))

(def (make-semaphore (initial : :fixnum := 0) (name : :t := 'semaphore))
  => Semaphore
  (Semaphore initial name))

(def (%sem-ensure-sync! (s :- Semaphore))
  (let ((cur (__atomic-struct-ref s 1 1)))
    (if cur
      cur
      (let* ((nm s.name)
             (cand (cons (make-mutex nm) (make-condition-variable nm)))
             (prev (__atomic-struct-cas! s 1 #f cand 3)))
        (if prev prev cand)))))

(def (%sem-waiters-add! (s :- Semaphore) (delta :- :fixnum))
  (let loop ()
    (let ((cur (:- (__atomic-struct-ref s 4 4) :fixnum)))
      (unless (fx= (:- (__atomic-struct-cas! s 4 cur (fx+ cur delta) 4) :fixnum) cur)
        (loop)))))

(def (%sem-signal! mx cv broadcast?)
  (cond-expand
   (gerbil-smp
    (let ()
      (declare (not interrupts-enabled))
      (##check-heap-limit)
      (macro-mutex-lock-anonymously! mx #f)
      (macro-mutex-unlock! mx)
      (##condvar-signal-no-reschedule! cv broadcast?)))
   (else
    (mutex-lock! mx)
    (if broadcast?
      (condition-variable-broadcast! cv)
      (condition-variable-signal! cv))
    (mutex-unlock! mx))))

(def (semaphore-count (s : Semaphore))
  => :fixnum
  (:- (__atomic-struct-ref s 3 1) :fixnum))

;; Lock-free non-blocking permit acquisition (0 mutex, 0 condvar).
(def (semaphore-try-acquire! (s : Semaphore))
  => :boolean
  (let loop ()
    (let ((p (:- (__atomic-struct-ref s 3 1) :fixnum)))
      (if (fx> p 0)
        (if (fx= (:- (__atomic-struct-cas! s 3 p (fx- p 1) 3) :fixnum) p)
          #t
          (loop))
        #f))))

;; Single park step on raw Gambit timeout (`#t` = infinite, flonum = abs Unix time).
;; Returns fixnum: 0=woke/retry, 1=timed-out, 2=acquired.
(def (%sem-park-step! (s :- Semaphore) mx cv tm)
  (cond-expand
   (gerbil-smp
    (let ()
      (declare (not interrupts-enabled))
      (##check-heap-limit)
      (macro-mutex-lock-anonymously! mx #f)
      (if (semaphore-try-acquire! s)
        (begin
          (macro-mutex-unlock! mx)
          2)
        (let ((wait-tm (if (##flonum? tm)
                         (if (##fl< (##current-time-point) tm) tm #f)
                         tm)))
          (if (##not wait-tm)
            (begin
              (macro-mutex-unlock! mx)
              1)
            (let ((woke? (##mutex-signal-and-condvar-wait! mx cv wait-tm)))
              ;; Lock-free immediate try-acquire on wakeup/timeout avoids second mutex lock
              (cond
               ((semaphore-try-acquire! s) 2)
               (woke? 0)
               (else 1))))))))
   (else
    (mutex-lock! mx)
    (cond
     ((semaphore-try-acquire! s)
      (mutex-unlock! mx)
      2)
     ((flonum? tm)
      (if (mutex-unlock! mx cv (seconds->time tm))
        0
        (if (semaphore-try-acquire! s) 2 1)))
     (else
      (mutex-unlock! mx cv)
      0)))))

(def (%sem-acquire-slow! (s :- Semaphore) tm orig-timeout)
  ;; Ensure (mx . cv) is published BEFORE incrementing waiters (SeqCst) so any
  ;; releaser observing waiters > 0 is guaranteed to see non-#f sync.
  (let* ((sync (%sem-ensure-sync! s))
         (mx (##car sync))
         (cv (##cdr sync))
         (acquired? #f))
    (%sem-waiters-add! s 1)
    (try
      (let lp ()
        (if (semaphore-try-acquire! s)
          (set! acquired? #t)
          (let ((rc (:- (%sem-park-step! s mx cv tm) :fixnum)))
            (cond
             ((fx= rc 2) (set! acquired? #t))
             ((fx= rc 0) (lp))
             (else
              (raise-timeout semaphore-acquire! "semaphore acquire timeout" s orig-timeout))))))
      (finally
        (%sem-waiters-add! s -1)
        ;; Relay wakeup if timed out / terminated while permits and other waiters remain
        (when (and (not acquired?)
                   (fx> (:- (__atomic-struct-ref s 3 4) :fixnum) 0)
                   (fx> (:- (__atomic-struct-ref s 4 4) :fixnum) 0))
          (%sem-signal! mx cv #f))))
    (void)))

(def* semaphore-acquire!
  (((s : Semaphore))
   (unless (semaphore-try-acquire! s)
     (%sem-acquire-slow! s #t #f))
   (void))
  (((s : Semaphore) timeout)
   (unless (semaphore-try-acquire! s)
     (cond
      ((not timeout)
       (%sem-acquire-slow! s #t #f))
      ((time? timeout)
       (let* ((sec (time->seconds timeout))
              (dl (if (##flonum? sec) sec (exact->inexact sec))))
         (%sem-acquire-slow! s dl timeout)))
      ((real? timeout)
       (if (<= timeout 0)
         (raise-timeout semaphore-acquire! "semaphore acquire timeout" s timeout)
         (let ((dl (if (##flonum? timeout)
                     (##fl+ (##current-time-point) timeout)
                     (##fl+ (##current-time-point) (exact->inexact timeout)))))
           (%sem-acquire-slow! s dl timeout))))
      (else
       (raise-bad-argument semaphore-acquire! "time, real, or #f" timeout))))
   (void)))

(def (%sem-release-n! (s :- Semaphore) (n :- :fixnum))
  (unless (fx>= n 0)
    (raise-bad-argument semaphore-release! "non-negative fixnum" n))
  (when (fx> n 0)
    ;; SeqCst CAS orders permit publication before Dekker waiters load
    (let loop ()
      (let ((p (:- (__atomic-struct-ref s 3 4) :fixnum)))
        (unless (fx= (:- (__atomic-struct-cas! s 3 p (fx+ p n) 4) :fixnum) p)
          (loop))))
    (when (fx> (:- (__atomic-struct-ref s 4 4) :fixnum) 0)
      (let ((sync (__atomic-struct-ref s 1 1)))
        (when sync
          (%sem-signal! (##car sync) (##cdr sync) (fx> n 1))))))
  (void))

(def* semaphore-release!
  (((s : Semaphore))
   (%sem-release-n! s 1))
  (((s : Semaphore) (n : :fixnum))
   (%sem-release-n! s n)))

(def (with-semaphore (s : Semaphore) (proc : :procedure))
  (semaphore-acquire! s)
  (try
    (proc)
    (finally
      (semaphore-release! s))))
