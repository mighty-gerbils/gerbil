;;; -*- Gerbil -*-
;;; © vyzo
;;; thread barriers
(import :std/error
        :gerbil/runtime/util
        ./mutex-guard)
(export Barrier? Barrier
        (rename: make-Barrier make-barrier)
        barrier-wait!
        barrier-post!
        barrier-error!
        with-barrier-error)

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    macro-mutex-unlock!
    ##mutex-signal-and-condvar-wait!
    ##condvar-signal-no-reschedule!)))

;; Scheme can raise #f; failure presence must not depend on payload truth.
;; Inline atomic layout (zero mutex/condvar allocation on uncontended trips):
;;   slot 1 = sync    (#f until slow path / error needed, lazily CAS-installed (mx . cv))
;;   slot 2 = tripped (0=open, 1=passed, 2=failed)
;;   slot 3 = count   (atomic posted count)
;;   slot 4 = limit   (target post count)
;;   slot 5 = exn     (first failure payload)
;;   slot 6 = failed? (boolean guarded by sync mx)
;;   slot 7 = waiters (Dekker SeqCst parked waiter count)
(defstruct Barrier ((sync    :- :t)
                    (tripped :- :fixnum)
                    (count   :- :fixnum)
                    (limit   :- :fixnum)
                    exn
                    (failed? :- :boolean)
                    (waiters :- :fixnum))
  constructor: :init! final: #t)

(defmethod {:init! Barrier}
  (lambda (self (limit :~ nonnegative-fixnum? :- :fixnum))
    (set! self.sync #f)
    (set! self.tripped (if (fx= limit 0) 1 0))
    (set! self.count 0)
    (set! self.limit limit)
    (set! self.failed? #f)
    (set! self.waiters 0)))

(def (%barrier-ensure-sync! (b :- Barrier))
  (let ((cur (__atomic-struct-ref b 1 1)))
    (if cur
      cur
      (let* ((cand (cons (make-mutex 'barrier) (make-condition-variable 'barrier)))
             (prev (__atomic-struct-cas! b 1 #f cand 3)))
        (if prev prev cand)))))

(def (%barrier-waiters-add! (b :- Barrier) (delta :- :fixnum))
  (declare (not interrupts-enabled))
  (let loop ()
    (let ((cur (:- (__atomic-struct-ref b 7 4) :fixnum)))
      (unless (##fx= (:- (__atomic-struct-cas! b 7 cur (##fx+ cur delta) 4) :fixnum) cur)
        (__cpu-relax!)
        (loop)))))

(def (%barrier-waiter-register! (b :- Barrier) reg-box)
  (declare (not interrupts-enabled))
  (unless (##vector-ref reg-box 0)
    (%barrier-waiters-add! b 1)
    (##vector-set! reg-box 0 #t)))

(def (%barrier-waiter-unregister! (b :- Barrier) reg-box)
  (declare (not interrupts-enabled))
  (when (##vector-ref reg-box 0)
    (##vector-set! reg-box 0 #f)
    (%barrier-waiters-add! b -1)))

(def (%barrier-broadcast! (b :- Barrier))
  (let ((sync (__atomic-struct-ref b 1 1)))
    (when sync
      (let ((mx (##car sync))
            (cv (##cdr sync)))
        (cond-expand
         (gerbil-smp
          (with-internal-mutex-uninterruptible! mx
            (macro-mutex-unlock! mx)
            (##condvar-signal-no-reschedule! cv #t)))
         (else
          (mutex-lock! mx)
          (condition-variable-broadcast! cv)
          (mutex-unlock! mx)))))))

;; Single slow-path park step: returns tripped state (0=spurious/retry, 1=passed, 2=failed).
(def (%barrier-park-step! (b :- Barrier) mx cv)
  => :fixnum
  (cond-expand
   (gerbil-smp
    (with-internal-mutex-cancellable! mx
      (let ((st (:- (__atomic-struct-ref b 2 4) :fixnum)))
        (if (##fx= st 0)
          (begin
            (##mutex-signal-and-condvar-wait! mx cv #t)
            (:- (__atomic-struct-ref b 2 4) :fixnum))
          (begin
            (macro-mutex-unlock! mx)
            st)))))
   (else
    (mutex-lock! mx)
    (let ((st (:- (__atomic-struct-ref b 2 4) :fixnum)))
      (if (fx= st 0)
        (begin
          (mutex-unlock! mx cv)
          (:- (__atomic-struct-ref b 2 4) :fixnum))
        (begin
          (mutex-unlock! mx)
          st))))))

(def (barrier-wait! (b : Barrier))
  => :void
  ;; Brief adaptive spin catches near-simultaneous arrivals without allocating sync or parking
  (let poll ((k 16))
    (let ((st (:- (__atomic-struct-ref b 2 1) :fixnum)))
      (cond
       ((fx= st 1) (void))
       ((fx= st 2) (abort! (raise b.exn)))
       ((fx> k 0)
        (__cpu-relax!)
        (poll (fx- k 1)))
       (else
        (let* ((sync (%barrier-ensure-sync! b))
               (mx (##car sync))
               (cv (##cdr sync))
               (reg-box (vector #f)))
          (unwind-protect
            (begin
              (%barrier-waiter-register! b reg-box)
              (let loop ()
                => :void
                (let ((st2 (%barrier-park-step! b mx cv)))
                  (cond
                   ((fx= st2 1) (void))
                   ((fx= st2 2) (abort! (raise b.exn)))
                   (else (loop))))))
            (%barrier-waiter-unregister! b reg-box))))))))

(def (barrier-post! (b : Barrier))
  => :void
  (let ((next
         (let loop ()
           (let* ((cur (:- (__atomic-struct-ref b 3 1) :fixnum))
                  (nxt (fx+ cur 1)))
             (if (eq? (__atomic-struct-cas! b 3 cur nxt 3) cur)
               nxt
               (begin
                 (__cpu-relax!)
                 (loop)))))))
    (unless (fx< next b.limit)
      ;; Publish tripped=1 via SeqCst CAS (preserving failed=2) before Dekker waiters load.
      (__atomic-struct-cas! b 2 0 1 4)
      (when (fx> (:- (__atomic-struct-ref b 7 4) :fixnum) 0)
        (%barrier-broadcast! b)))
    (void)))

;; Preserve the first failure even when its value is #f.
(def (barrier-error! (b : Barrier) exn)
  => :void
  (let* ((sync (%barrier-ensure-sync! b))
         (mx (##car sync))
         (cv (##cdr sync)))
    (cond-expand
     (gerbil-smp
      (with-internal-mutex-uninterruptible! mx
        (unless b.failed?
          (set! b.failed? #t)
          (set! b.exn exn)
          (__atomic-struct-set! b 2 2 4))
        (let ((wake? (##fx> (:- (__atomic-struct-ref b 7 4) :fixnum) 0)))
          (macro-mutex-unlock! mx)
          (when wake?
            (##condvar-signal-no-reschedule! cv #t)))))
     (else
      (mutex-lock! mx)
      (unless b.failed?
        (set! b.failed? #t)
        (set! b.exn exn)
        (__atomic-struct-set! b 2 2 4))
      (when (fx> (:- (__atomic-struct-ref b 7 4) :fixnum) 0)
        (condition-variable-broadcast! cv))
      (mutex-unlock! mx))))
  (void))

(defrules with-barrier-error ()
  ((_ b expr rest ...)
   (try
    expr rest ...
    (catch (e)
      (barrier-error! b e)
      (raise e)))))
