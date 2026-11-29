;;; -*- Gerbil -*-
;;; © vyzo
;;; thread barriers
(import :std/error
        :gerbil/runtime/util)
(export Barrier? Barrier
        (rename: make-Barrier make-barrier)
        barrier-wait!
        barrier-post!
        barrier-error!
        with-barrier-error)

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    macro-mutex-lock-anonymously!
    macro-mutex-unlock!
    ##mutex-signal-and-condvar-wait!
    ##condvar-signal-no-reschedule!)))

;; Scheme can raise #f; failure presence must not depend on payload truth.
;; Inline atomic tripped state (slot 3: 0=open, 1=passed, 2=failed), atomic
;; count (slot 4), and Dekker SeqCst waiters count (slot 8) give zero-mutex
;; barrier-wait! after trip and lock-free barrier-post! even on the final post
;; when no waiter is parked.
(defstruct Barrier ((mx      :- :mutex)
                    (cv      :- :condvar)
                    (tripped :- :fixnum)
                    (count   :- :fixnum)
                    (limit   :- :fixnum)
                    exn
                    (failed? :- :boolean)
                    (waiters :- :fixnum))
  constructor: :init! final: #t)

(defmethod {:init! Barrier}
  (lambda (self (limit :~ nonnegative-fixnum? :- :fixnum))
    (set! self.mx (make-mutex 'barrier))
    (set! self.cv (make-condition-variable 'barrier))
    (set! self.tripped (if (fx= limit 0) 1 0))
    (set! self.count 0)
    (set! self.limit limit)
    (set! self.failed? #f)
    (set! self.waiters 0)))

(def (%barrier-waiters-add! (b :- Barrier) (delta :- :fixnum))
  (let loop ()
    (let ((cur (:- (__atomic-struct-ref b 8 4) :fixnum)))
      (unless (fx= (:- (__atomic-struct-cas! b 8 cur (fx+ cur delta) 4) :fixnum) cur)
        (loop)))))

(def (%barrier-broadcast! (b :- Barrier))
  (cond-expand
   (gerbil-smp
    (let ((mx b.mx) (cv b.cv))
      (declare (not interrupts-enabled))
      (##check-heap-limit)
      (macro-mutex-lock-anonymously! mx #f)
      (macro-mutex-unlock! mx)
      (##condvar-signal-no-reschedule! cv #t)))
   (else
    (mutex-lock! b.mx)
    (condition-variable-broadcast! b.cv)
    (mutex-unlock! b.mx))))

;; Single slow-path park step: returns tripped state (0=spurious/retry, 1=passed, 2=failed).
(def (%barrier-park-step! (b :- Barrier))
  => :fixnum
  (let ((mx b.mx) (cv b.cv))
    (cond-expand
     (gerbil-smp
      (let ()
        (declare (not interrupts-enabled))
        (##check-heap-limit)
        (macro-mutex-lock-anonymously! mx #f)
        (let ((st (:- (__atomic-struct-ref b 3 4) :fixnum)))
          (if (##fx= st 0)
            (begin
              (##mutex-signal-and-condvar-wait! mx cv #t)
              (:- (__atomic-struct-ref b 3 4) :fixnum))
            (begin
              (macro-mutex-unlock! mx)
              st)))))
     (else
      (mutex-lock! mx)
      (let ((st (:- (__atomic-struct-ref b 3 4) :fixnum)))
        (if (fx= st 0)
          (begin
            (mutex-unlock! mx cv)
            (:- (__atomic-struct-ref b 3 4) :fixnum))
          (begin
            (mutex-unlock! mx)
            st)))))))

(def (barrier-wait! (b : Barrier))
  => :void
  (let ((st (:- (__atomic-struct-ref b 3 1) :fixnum)))
    (cond
     ((fx= st 1) (void))
     ((fx= st 2) (abort! (raise b.exn)))
     (else
      (%barrier-waiters-add! b 1)
      (try
        (let loop ()
          => :void
          (let ((st2 (%barrier-park-step! b)))
            (cond
             ((fx= st2 1) (void))
             ((fx= st2 2) (abort! (raise b.exn)))
             (else (loop)))))
        (finally
          (%barrier-waiters-add! b -1)))))))

(def (barrier-post! (b : Barrier))
  => :void
  (let ((next
         (let loop ()
           (let* ((cur (:- (__atomic-struct-ref b 4 1) :fixnum))
                  (nxt (fx+ cur 1)))
             (if (eq? (__atomic-struct-cas! b 4 cur nxt 3) cur)
               nxt
               (loop))))))
    (unless (fx< next b.limit)
      ;; Publish tripped=1 via SeqCst CAS (preserving failed=2) before Dekker waiters load.
      (__atomic-struct-cas! b 3 0 1 4)
      (when (fx> (:- (__atomic-struct-ref b 8 4) :fixnum) 0)
        (%barrier-broadcast! b)))
    (void)))

;; Preserve the first failure even when its value is #f.
(def (barrier-error! (b : Barrier) exn)
  => :void
  (cond-expand
   (gerbil-smp
    (let ((mx b.mx) (cv b.cv))
      (declare (not interrupts-enabled))
      (##check-heap-limit)
      (macro-mutex-lock-anonymously! mx #f)
      (unless b.failed?
        (set! b.failed? #t)
        (set! b.exn exn)
        (__atomic-struct-set! b 3 2 4))
      (let ((wake? (##fx> (:- (__atomic-struct-ref b 8 4) :fixnum) 0)))
        (macro-mutex-unlock! mx)
        (when wake?
          (##condvar-signal-no-reschedule! cv #t)))))
   (else
    (mutex-lock! b.mx)
    (unless b.failed?
      (set! b.failed? #t)
      (set! b.exn exn)
      (__atomic-struct-set! b 3 2 4))
    (when (fx> (:- (__atomic-struct-ref b 8 4) :fixnum) 0)
      (condition-variable-broadcast! b.cv))
    (mutex-unlock! b.mx)))
  (void))

(defrules with-barrier-error ()
  ((_ b expr rest ...)
   (try
    expr rest ...
    (catch (e)
      (barrier-error! b e)
      (raise e)))))
