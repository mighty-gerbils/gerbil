;;; -*- Gerbil -*-
;;; © vyzo
;;; asynchronous completions (4-state inline atomic lock-free fast path +
;;; lazy sync + raw-flonum owned-mutex Dekker SeqCst slow path)
(import :std/error
        :gerbil/runtime/util
        ./atomic
        ./mutex-guard)
(export Completion
        Completion?
        (rename: make-Completion make-completion)
        completion-ready?
        completion-wait!
        completion-post!
        completion-try-post!
        completion-reset!
        completion-error!
        completion-try-error!
        completion-try-abandon!
        %completion-fast-reset!
        %completion-wait-deadline!
        with-completion-error)

;; Inline atomic state protocol (`sync`, `state`, `waiters`):
;;   sync:
;;     #f until a waiter actually enters the slow path (or completion-reset! locks),
;;     lazily CAS-installed to `(mx . cv)` so uncontended make+post+wait allocates
;;     zero mutexes and zero condvars.
;;   state:
;;     0 = PENDING    (awaiting unique winner)
;;     1 = CLAIMED    (winning poster writing val/exn)
;;     2 = POSTED     (val published via SeqCst store)
;;     3 = ERRORED    (exn published via SeqCst store)
;;     4 = ABANDONED  (timed-out / detached one-shot completion; late posts ignored)
;;   waiters:
;;     SeqCst count of threads entering or parked in slow-path wait.
;;     Uncontended posts (waiters == 0) skip mutex lock and condvar broadcast completely.
(defstruct Completion ((sync    :- :t)
                       (name    :- :t)
                       (state   :- :fixnum)
                       (waiters :- :fixnum)
                       ready? val exn)
  final: #t
  constructor: :init!
  print: (ready?))

(defmethod {:init! Completion}
  (lambda (self (name 'completion)) ;; name is for debugging
    (set! self.sync #f)
    (set! self.name name)
    (set! self.state 0)
    (set! self.waiters 0)
    (set! self.ready? #f)))

(def (%compl-ensure-sync! (c :- Completion))
  (let ((s (struct-atomic-ref Completion c sync acquire)))
    (if s
      s
      (let* ((nm c.name)
             (cand (cons (make-mutex nm) (make-condition-variable nm)))
             (prev (struct-atomic-cas! Completion c sync #f cand acquire-release)))
        (if prev prev cand)))))

(def (%compl-waiters-add! (c :- Completion) (delta :- :fixnum))
  (declare (not interrupts-enabled))
  (let loop ()
    (let ((cur (:- (struct-atomic-ref Completion c waiters sequentially-consistent) :fixnum)))
      (unless (##fx= (:- (struct-atomic-cas! Completion c waiters cur (##fx+ cur delta) sequentially-consistent) :fixnum) cur)
        (__cpu-relax!)
        (loop)))))

(def (%compl-waiter-register! (c :- Completion) reg-box)
  (declare (not interrupts-enabled))
  (unless (##vector-ref reg-box 0)
    (%compl-waiters-add! c 1)
    (##vector-set! reg-box 0 #t)))

(def (%compl-waiter-unregister! (c :- Completion) reg-box)
  (declare (not interrupts-enabled))
  (when (##vector-ref reg-box 0)
    (##vector-set! reg-box 0 #f)
    (%compl-waiters-add! c -1)))

(def (%compl-spin-published (c :- Completion))
  (let spin ()
    (let ((s (:- (struct-atomic-ref Completion c state acquire) :fixnum)))
      (cond
       ((fx= s 2) c.val)
       ((fx= s 3) (raise c.exn))
       ((fx= s 4) (raise-context-error completion-wait! "Completion has been abandoned" c))
       (else
        (__cpu-relax!)
        (spin))))))

(def (%compl-signal-waiters! (c :- Completion))
  (let ((sync (struct-atomic-ref Completion c sync acquire)))
    (when sync
      (let ((mx (##car sync))
            (cv (##cdr sync)))
        (with-internal-mutex-uninterruptible! mx
          (%mx-unlock! mx)
          (%cv-broadcast! cv))))))

;; Single park step on raw Gambit timeout (`#t` = infinite, flonum = abs Unix time).
;; Returns fixnum: 0=woke/retry, 1=timed-out, 2=POSTED, 3=ERRORED, 4=ABANDONED, 5=CLAIMED.
(def (%compl-wait-park-step! (c :- Completion) mx cv tm)
  (with-internal-mutex-cancellable! mx
    (let ((s (:- (struct-atomic-ref Completion c state sequentially-consistent) :fixnum)))
      (cond
       ((##fx= s 2) (%mx-unlock! mx) 2)
       ((##fx= s 3) (%mx-unlock! mx) 3)
       ((##fx= s 4) (%mx-unlock! mx) 4)
       ((##fx= s 1) (%mx-unlock! mx) 5)
       (else
        (let ((wait-tm (if (##flonum? tm)
                         (if (##fl< (##current-time-point) tm) tm #f)
                         tm)))
          (if (##not wait-tm)
            (begin
              (%mx-unlock! mx)
              1)
            (let ((woke? (%cv-wait! mx cv wait-tm)))
              ;; Lock-free state check immediately after wakeup/timeout:
              ;; avoids a redundant second mutex lock/unlock on every signal!
              (let ((s2 (:- (struct-atomic-ref Completion c state sequentially-consistent) :fixnum)))
                (cond
                 ((##fx= s2 2) 2)
                 ((##fx= s2 3) 3)
                 ((##fx= s2 1) 5)
                 ((##fx= s2 4) 4)
                 (woke? 0)
                 (else 1)))))))))))

(def (completion-ready? (c : Completion))
  => :boolean
  (let ((s (:- (struct-atomic-ref Completion c state acquire) :fixnum)))
    (or (fx= s 2) (fx= s 3))))

(def (completion-reset! (c : Completion))
  (let* ((sync (%compl-ensure-sync! c))
         (mx (##car sync)))
    (with-internal-mutex-uninterruptible! mx
      (let spin ()
        (when (##fx= (:- (struct-atomic-ref Completion c state acquire) :fixnum) 1)
          (__cpu-relax!)
          (spin)))
      (set! c.ready? #f)
      (set! c.val #f)
      (set! c.exn #f)
      (struct-atomic-set! Completion c state 0 sequentially-consistent)
      (%mx-unlock! mx))
    (void)))

;; Zero-mutex reset for single-owner reusable completions after completion-wait! returns.
(def (%completion-fast-reset! (c : Completion))
  (if (fx= (:- (struct-atomic-ref Completion c waiters acquire) :fixnum) 0)
    (begin
      (set! c.ready? #f)
      (set! c.val #f)
      (set! c.exn #f)
      (struct-atomic-set! Completion c state 0 release)
      (void))
    (completion-reset! c)))

;; Atomically transition 0 -> 4 (ABANDONED) via SeqCst CAS so late posts become
;; harmless no-ops AND any parked waiters are woken immediately via Dekker check.
;; Returns #t if abandoned before any poster claimed it; #f if a poster already won.
(def (completion-try-abandon! (c : Completion))
  => :boolean
  (if (fx= (:- (struct-atomic-cas! Completion c state 0 4 sequentially-consistent) :fixnum) 0)
    (begin
      (when (fx> (:- (struct-atomic-ref Completion c waiters sequentially-consistent) :fixnum) 0)
        (%compl-signal-waiters! c))
      #t)
    #f))

;; Zero-allocation, non-throwing raw-flonum deadline wait for single-owner RPC (`actor-call`):
;; skips `seconds->time` and `with-catch` on the fast spin path, and guards waiter
;; registration with `unwind-protect` on the parking path so async interrupts never leak waiters.
;; Returns posted value directly, raises `c.exn` on ERRORED, or returns `timeout-tag` on timeout.
(def (%completion-wait-deadline! (c : Completion) dl-fl timeout-tag)
  ;; Brief cross-core poll (16 relax iterations <100ns) catches fast local replies with 0 lock
  (let poll ((k 16))
    (let ((st (:- (struct-atomic-ref Completion c state acquire) :fixnum)))
      (cond
       ((fx= st 2) c.val)
       ((fx= st 3) (raise c.exn))
       ((fx= st 1) (%compl-spin-published c))
       ((fx= st 4) (raise-context-error completion-wait! "Completion has been abandoned" c))
       ((fx> k 0)
        (__cpu-relax!)
        (poll (fx- k 1)))
       (else
        (let* ((sync (%compl-ensure-sync! c))
               (mx (##car sync))
               (cv (##cdr sync))
               (tm (or dl-fl #t))
               (reg-box (vector #f)))
          (unwind-protect
            (begin
              (%compl-waiter-register! c reg-box)
              (let lp ()
                (let ((rc (:- (%compl-wait-park-step! c mx cv tm) :fixnum)))
                  (cond
                   ((fx= rc 0) (lp))
                   ((fx= rc 2) c.val)
                   ((fx= rc 1) timeout-tag)
                   ((fx= rc 5) (%compl-spin-published c))
                   ((fx= rc 3) (raise c.exn))
                   (else
                    (raise-context-error completion-wait! "Completion has been abandoned" c))))))
            (%compl-waiter-unregister! c reg-box))))))))

(def (%completion-wait-slow! (c :- Completion) tm orig-timeout)
  ;; Ensure (mx . cv) is published BEFORE incrementing waiters (SeqCst) so any
  ;; poster observing waiters > 0 is guaranteed to see non-#f sync.
  (let* ((sync (%compl-ensure-sync! c))
         (mx (##car sync))
         (cv (##cdr sync))
         (reg-box (vector #f)))
    (unwind-protect
      (begin
        (%compl-waiter-register! c reg-box)
        (let lp ()
          (let ((rc (:- (%compl-wait-park-step! c mx cv tm) :fixnum)))
            (cond
             ((fx= rc 0) (lp))
             ((fx= rc 2) c.val)
             ((fx= rc 3) (raise c.exn))
             ((fx= rc 5) (%compl-spin-published c))
             ((fx= rc 1)
              (raise-timeout completion-wait! "completion wait timeout" c orig-timeout))
             (else
              (raise-context-error completion-wait! "Completion has been abandoned" c))))))
      (%compl-waiter-unregister! c reg-box))))

(def* completion-wait!
  (((c : Completion))
   (let ((st (:- (struct-atomic-ref Completion c state acquire) :fixnum)))
     (cond
      ((fx= st 2) c.val)
      ((fx= st 3) (raise c.exn))
      ((fx= st 1) (%compl-spin-published c))
      ((fx= st 4) (raise-context-error completion-wait! "Completion has been abandoned" c))
      (else (%completion-wait-slow! c #t #f)))))
  (((c : Completion) timeout)
   (let ((st (:- (struct-atomic-ref Completion c state acquire) :fixnum)))
     (cond
      ((fx= st 2) c.val)
      ((fx= st 3) (raise c.exn))
      ((fx= st 1) (%compl-spin-published c))
      ((fx= st 4) (raise-context-error completion-wait! "Completion has been abandoned" c))
      ((not timeout)
       (%completion-wait-slow! c #t #f))
      ((time? timeout)
       (let* ((s (time->seconds timeout))
              (dl (if (##flonum? s) s (exact->inexact s))))
         (%completion-wait-slow! c dl timeout)))
      ((real? timeout)
       (if (<= timeout 0)
         (raise-timeout completion-wait! "completion wait timeout" c timeout)
         (let ((dl (if (##flonum? timeout)
                     (##fl+ (##current-time-point) timeout)
                     (##fl+ (##current-time-point) (exact->inexact timeout)))))
           (%completion-wait-slow! c dl timeout))))
      (else
       (raise-bad-argument completion-wait! "time, real, or #f" timeout))))))

(defrule (do-completion-try-post! compl val set-e state-code)
  (using (c compl :- Completion)
    (if (fx= (:- (struct-atomic-cas! Completion c state 0 1 acquire-release) :fixnum) 0)
      (begin
        (set-e c val)
        (set! c.ready? #t)
        ;; SeqCst store orders val/exn publication before Dekker waiters load.
        (struct-atomic-set! Completion c state state-code sequentially-consistent)
        (when (fx> (:- (struct-atomic-ref Completion c waiters sequentially-consistent) :fixnum) 0)
          (%compl-signal-waiters! c))
        #t)
      #f)))

(def (completion-try-post! (compl : Completion) val)
  => :boolean
  (do-completion-try-post! compl val &Completion-val-set! 2))

(def (completion-try-error! (compl : Completion) exn)
  => :boolean
  (do-completion-try-post! compl exn &Completion-exn-set! 3))

(def (completion-post! (compl : Completion) val)
  (unless (completion-try-post! compl val)
    (raise-context-error completion-post! "Completion has already been posted" compl))
  (void))

(def (completion-error! (compl : Completion) exn)
  (unless (completion-try-error! compl exn)
    (raise-context-error completion-error! "Completion has already been posted" compl))
  (void))

(defrules with-completion-error ()
  ((_ compl expr rest ...)
   (try
    expr rest ...
    (catch (e)
      (completion-error! compl e)
      (raise e)))))
