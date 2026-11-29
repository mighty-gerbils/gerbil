;;; -*- Gerbil -*-
;;; © vyzo
;;; transient parallel workgroups (SMP lock-free MPMC queue + single-word packed parker)
(import :std/error
        :std/iter
        :gerbil/runtime/util
        ./atomic
        ./concurrent
        ./mutex-guard)
(export WG? make-wg wg-add! wg-wait!)

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    macro-mutex-unlock!
    ##mutex-signal-and-condvar-wait!
    ##condvar-signal-no-reschedule!)))

;; Packed fixnum park-state word (lives at state[16], 128B isolated from closed at state[0]):
;;   bits  0..11 : spinning worker count (+1, up to 4095 workers)
;;   bits 12..23 : sleeping worker count (+4096 = #x1000)
;;   bit  24     : waking latch (#x1000000)
;; Portable across 32-bit and 64-bit fixnums. Single atomic load in wg-wake-one!
;; replaces 3 separate cache-line loads.
(def %WG-SPIN-MASK    #xfff)
(def %WG-SLEEP-UNIT   #x1000)
(def %WG-SLEEP-MASK   #xfff000)
(def %WG-WAKING-BIT   #x1000000)
(def %WG-ACTIVE-MASK  (fxior %WG-SPIN-MASK %WG-WAKING-BIT))

(defstruct WG ((q     :- LFQueue)
               (state :- :vector)
               (mx    :- :mutex)
               (cv    :- :condvar)
               workers)
  final: #t)

(def (make-wg cores)
  (let* ((q (make-lf-queue))
         ;; state[0] = closed flag, state[16] = packed park-state (128B apart)
         (state (make-vector 32 0))
         (mx (make-mutex 'wg))
         (cv (make-condition-variable 'wg))
         (wg (WG q state mx cv #f))
         (threads (map (lambda (x) (spawn/name [worker x] worker wg)) (iota cores))))
    (set! (&WG-workers wg) threads)
    wg))

(def (wg-wake-one! (wg :- WG))
  ;; SeqCst fence orders prior enqueue before observing packed park-state.
  (__atomic-fence! 4)
  (let* ((state wg.state)
         (ps (:- (__atomic-fx-load state 16 0) :fixnum)))
    (when (and (fx> (fxand ps %WG-SLEEP-MASK) 0)
               (fx= (fxand ps %WG-ACTIVE-MASK) 0))
      (cond-expand
       (gerbil-smp
        (let ((mx wg.mx) (cv wg.cv))
          (with-internal-mutex-uninterruptible! mx
            (let ((wake?
                   (and (##fx= (:- (__atomic-fx-load state 0 1) :fixnum) 0)
                        (let ((ps2 (:- (__atomic-fx-load state 16 1) :fixnum)))
                          (and (##fx> (##fxand ps2 %WG-SLEEP-MASK) 0)
                               (##fx= (##fxand ps2 %WG-ACTIVE-MASK) 0)
                               (begin
                                 (__atomic-fx-fetch-ior! state 16 %WG-WAKING-BIT 2)
                                 #t))))))
              (macro-mutex-unlock! mx)
              (when wake?
                (##condvar-signal-no-reschedule! cv #f))))))
       (else
        (mutex-lock! wg.mx)
        (when (fx= (:- (__atomic-fx-load state 0 1) :fixnum) 0)
          (let ((ps2 (:- (__atomic-fx-load state 16 1) :fixnum)))
            (when (and (fx> (fxand ps2 %WG-SLEEP-MASK) 0)
                       (fx= (fxand ps2 %WG-ACTIVE-MASK) 0))
              (__atomic-fx-fetch-ior! state 16 %WG-WAKING-BIT 2)
              (condition-variable-signal! wg.cv))))
        (mutex-unlock! wg.mx))))))

;; Atomically transition sleeper -> spinning (+1 - sleep_unit) and clear waking bit
;; in a single SeqCst CAS.
(def (%wg-wake-to-spinning! (state :- :vector))
  (declare (not interrupts-enabled))
  (let loop ()
    (let* ((cur (:- (__atomic-fx-load state 16 0) :fixnum))
           (nxt (##fxand (##fx+ cur (##fx- 1 %WG-SLEEP-UNIT)) (##fxnot %WG-WAKING-BIT))))
      (unless (##fx= (:- (__atomic-fx-cas! state 16 cur nxt 4) :fixnum) cur)
        (__cpu-relax!)
        (loop)))))

;; Single slow-path park step: returns (values code thunk) where
;; code=0 woke/parked, code=1 dequeued thunk, code=2 closed, code=3 contended retry outside lock.
;; Uses %lf-queue-try-dequeue-ni! so wg.mx is never held across an interruptible call or thread-yield!.
(def (%wg-park-step! (q :- LFQueue) (state :- :vector) mx cv)
  (cond-expand
   (gerbil-smp
    (with-internal-mutex-cancellable! mx
      (__atomic-fx-fetch-add! state 16 %WG-SLEEP-UNIT 4)
      (let-values (((dq-rc thunk2) (%lf-queue-try-dequeue-ni! q)))
        (cond
         ((##fx= dq-rc 1)
          (__atomic-fx-fetch-sub! state 16 %WG-SLEEP-UNIT 2)
          (macro-mutex-unlock! mx)
          (values 1 thunk2))
         ((##fx= dq-rc 2)
          (__atomic-fx-fetch-sub! state 16 %WG-SLEEP-UNIT 2)
          (macro-mutex-unlock! mx)
          (values 3 #f))
         ((##fx> (:- (__atomic-fx-load state 0 1) :fixnum) 0)
          (__atomic-fx-fetch-sub! state 16 %WG-SLEEP-UNIT 2)
          (macro-mutex-unlock! mx)
          (values 2 #f))
         (else
          (##mutex-signal-and-condvar-wait! mx cv #t)
          (values 0 #f))))))
   (else
    (mutex-lock! mx)
    (__atomic-fx-fetch-add! state 16 %WG-SLEEP-UNIT 4)
    (let-values (((dq-rc thunk2) (%lf-queue-try-dequeue-ni! q)))
      (cond
       ((fx= dq-rc 1)
        (__atomic-fx-fetch-sub! state 16 %WG-SLEEP-UNIT 2)
        (mutex-unlock! mx)
        (values 1 thunk2))
       ((fx= dq-rc 2)
        (__atomic-fx-fetch-sub! state 16 %WG-SLEEP-UNIT 2)
        (mutex-unlock! mx)
        (values 3 #f))
       ((fx> (:- (__atomic-fx-load state 0 1) :fixnum) 0)
        (__atomic-fx-fetch-sub! state 16 %WG-SLEEP-UNIT 2)
        (mutex-unlock! mx)
        (values 2 #f))
       (else
        (mutex-unlock! mx cv)
        (values 0 #f)))))))

(def (%wg-spin-enter! (state :- :vector) spin-box)
  (declare (not interrupts-enabled))
  (unless (##vector-ref spin-box 0)
    (__atomic-fx-fetch-add! state 16 1 3)
    (##vector-set! spin-box 0 #t)))

(def (%wg-spin-leave! (state :- :vector) spin-box)
  (declare (not interrupts-enabled))
  (if (##vector-ref spin-box 0)
    (begin
      (##vector-set! spin-box 0 #f)
      (:- (__atomic-fx-fetch-sub! state 16 1 4) :fixnum))
    0))

(def (%wg-wake-to-spinning-record! (state :- :vector) spin-box)
  (declare (not interrupts-enabled))
  (%wg-wake-to-spinning! state)
  (##vector-set! spin-box 0 #t))

(def (worker (wg :- WG))
  (let ((q wg.q)
        (state wg.state)
        (mx wg.mx)
        (cv wg.cv)
        (spin-box (vector #f)))
    (unwind-protect
      (let loop ((spins 0))
        (let-values (((ok thunk) (lf-queue-try-dequeue! q)))
          (if ok
            (begin
              (when (##vector-ref spin-box 0)
                (let ((prev (:- (%wg-spin-leave! state spin-box) :fixnum)))
                  ;; If we were the last searching worker and more work is already queued,
                  ;; cascade-wake one sleeper for immediate multicore ramp-up.
                  (when (and (fx= (fxand prev %WG-SPIN-MASK) 1)
                             (fx> (fxand prev %WG-SLEEP-MASK) 0)
                             (not (lf-queue-empty? q)))
                    (wg-wake-one! wg))))
              (thunk)
              (loop 0))
            (cond
             ((fx> (:- (__atomic-fx-load state 0 1) :fixnum) 0)
              (when (##vector-ref spin-box 0)
                (%wg-spin-leave! state spin-box))
              ;; Drain any final item enqueued concurrently before close
              (let-values (((ok2 thunk2) (lf-queue-try-dequeue! q)))
                (when ok2
                  (thunk2)
                  (loop 0))))
             ((fx< spins 64)
              (unless (##vector-ref spin-box 0)
                (%wg-spin-enter! state spin-box))
              (__cpu-relax!)
              (loop (fx+ spins 1)))
             ((fx< spins 80)
              (thread-yield!)
              (loop (fx+ spins 1)))
             (else
              (when (##vector-ref spin-box 0)
                (%wg-spin-leave! state spin-box))
              (let-values (((rc thunk2) (%wg-park-step! q state mx cv)))
                (cond
                 ((fx= rc 1)
                  (when (not (lf-queue-empty? q))
                    (wg-wake-one! wg))
                  (thunk2)
                  (loop 0))
                 ((fx= rc 2)
                  (void))
                 ((fx= rc 3)
                  (thread-yield!)
                  (loop 0))
                 (else
                  (%wg-wake-to-spinning-record! state spin-box)
                  (loop 0)))))))))
      ;; Ensure async worker abort never leaks a stuck spinning bit that suppresses wakeups
      (when (##vector-ref spin-box 0)
        (%wg-spin-leave! state spin-box)))))

(def (wg-add! wg thunk)
  (if (WG? wg)
    (using (wg :- WG)
      (when (fx> (:- (__atomic-fx-load wg.state 0 1) :fixnum) 0)
        (raise-io-closed wg-add! "workgroup is closed" wg))
      (lf-queue-enqueue! wg.q thunk)
      (wg-wake-one! wg))
    (thunk)))

(def (wg-wait! wg)
  (if (WG? wg)
    (using (wg :- WG)
      (__atomic-fx-store! wg.state 0 1 4)
      (cond-expand
       (gerbil-smp
        (let ((mx wg.mx) (cv wg.cv))
          (with-internal-mutex-uninterruptible! mx
            (macro-mutex-unlock! mx)
            (##condvar-signal-no-reschedule! cv #t))))
       (else
        (mutex-lock! wg.mx)
        (condition-variable-broadcast! wg.cv)
        (mutex-unlock! wg.mx)))
      (for (w wg.workers)
        (with-catch
          (lambda (e) (raise (if (uncaught-exception? e) (uncaught-exception-reason e) e)))
          (cut thread-join! w))))
    (void)))
