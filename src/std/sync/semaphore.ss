;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Lock-free fast-path counting semaphore on unified N:M Gambit threads
;;; (inline atomic CAS permit fast path + lazy sync + Dekker SeqCst slow path)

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

(def (%sem-acquire-slow! (s :- Semaphore) deadline orig-timeout)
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
          (begin
            (mutex-lock! mx)
            (cond
             ((semaphore-try-acquire! s)
              (mutex-unlock! mx)
              (set! acquired? #t))
             (deadline
              (let ((woke? (mutex-unlock! mx cv deadline)))
                (if woke?
                  (lp)
                  ;; Final check at deadline so a concurrent release is never lost
                  (if (semaphore-try-acquire! s)
                    (set! acquired? #t)
                    (raise-timeout semaphore-acquire! "semaphore acquire timeout" s orig-timeout)))))
             (else
              (mutex-unlock! mx cv)
              (lp))))))
      (finally
        (%sem-waiters-add! s -1)
        ;; Relay wakeup if timed out / terminated while permits and other waiters remain
        (when (and (not acquired?)
                   (fx> (:- (__atomic-struct-ref s 3 4) :fixnum) 0)
                   (fx> (:- (__atomic-struct-ref s 4 4) :fixnum) 0))
          (mutex-lock! mx)
          (condition-variable-signal! cv)
          (mutex-unlock! mx))))
    (void)))

(def* semaphore-acquire!
  (((s : Semaphore))
   (unless (semaphore-try-acquire! s)
     (%sem-acquire-slow! s #f #f))
   (void))
  (((s : Semaphore) timeout)
   (unless (semaphore-try-acquire! s)
     (cond
      ((not timeout)
       (%sem-acquire-slow! s #f #f))
      ((time? timeout)
       (%sem-acquire-slow! s timeout timeout))
      ((real? timeout)
       (if (<= timeout 0)
         (raise-timeout semaphore-acquire! "semaphore acquire timeout" s timeout)
         (let ((dl (seconds->time
                    (if (##flonum? timeout)
                      (##fl+ (##current-time-point) timeout)
                      (+ (##current-time-point) timeout)))))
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
          (let ((mx (##car sync))
                (cv (##cdr sync)))
            (mutex-lock! mx)
            (if (fx= n 1)
              (condition-variable-signal! cv)
              (condition-variable-broadcast! cv))
            (mutex-unlock! mx))))))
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
