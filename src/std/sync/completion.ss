;;; -*- Gerbil -*-
;;; © vyzo
;;; asynchronous completions (4-state inline atomic lock-free fast path + lazy sync + Dekker SeqCst wait)
(import :std/error
        :gerbil/runtime/util)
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
        with-completion-error)

;; Inline atomic state protocol (slot 1 = lazy sync pair, slot 3 = state, slot 4 = waiters):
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
  (let ((s (__atomic-struct-ref c 1 1)))
    (if s
      s
      (let* ((nm c.name)
             (cand (cons (make-mutex nm) (make-condition-variable nm)))
             (prev (__atomic-struct-cas! c 1 #f cand 3)))
        (if prev prev cand)))))

(def (%compl-waiters-add! (c :- Completion) (delta :- :fixnum))
  (let loop ()
    (let ((cur (:- (__atomic-struct-ref c 4 4) :fixnum)))
      (unless (fx= (:- (__atomic-struct-cas! c 4 cur (fx+ cur delta) 4) :fixnum) cur)
        (loop)))))

(def (%compl-spin-published (c :- Completion))
  (let spin ()
    (let ((s (:- (__atomic-struct-ref c 3 1) :fixnum)))
      (cond
       ((fx= s 2) c.val)
       ((fx= s 3) (raise c.exn))
       ((fx= s 4) (raise-context-error completion-wait! "Completion has been abandoned" c))
       (else
        (__cpu-relax!)
        (spin))))))

(def (completion-ready? (c : Completion))
  => :boolean
  (let ((s (:- (__atomic-struct-ref c 3 1) :fixnum)))
    (or (fx= s 2) (fx= s 3))))

(def (completion-reset! (c : Completion))
  (let* ((sync (%compl-ensure-sync! c))
         (mx (##car sync)))
    (mutex-lock! mx)
    ;; Wait if an in-flight poster is mid-write (state == 1)
    (let spin ()
      (when (fx= (:- (__atomic-struct-ref c 3 1) :fixnum) 1)
        (__cpu-relax!)
        (spin)))
    (set! c.ready? #f)
    (set! c.val #f)
    (set! c.exn #f)
    (__atomic-struct-set! c 3 0 4)
    (mutex-unlock! mx)
    (void)))

;; Zero-mutex reset for single-owner reusable completions after completion-wait! returns.
(def (%completion-fast-reset! (c : Completion))
  (if (fx= (:- (__atomic-struct-ref c 4 1) :fixnum) 0)
    (begin
      (set! c.ready? #f)
      (set! c.val #f)
      (set! c.exn #f)
      (__atomic-struct-set! c 3 0 2)
      (void))
    (completion-reset! c)))

;; Atomically transition 0 -> 4 (ABANDONED) so late posts become harmless no-ops.
;; Returns #t if abandoned before any poster claimed it; #f if a poster already won.
(def (completion-try-abandon! (c : Completion))
  => :boolean
  (fx= (:- (__atomic-struct-cas! c 3 0 4 3) :fixnum) 0))

(def (%completion-wait-slow! (c :- Completion) deadline orig-timeout)
  ;; Ensure (mx . cv) is published BEFORE incrementing waiters (SeqCst) so any
  ;; poster observing waiters > 0 is guaranteed to see non-#f sync.
  (let* ((sync (%compl-ensure-sync! c))
         (mx (##car sync))
         (cv (##cdr sync)))
    (%compl-waiters-add! c 1)
    (try
      (let lp ()
        (mutex-lock! mx)
        (let ((s (:- (__atomic-struct-ref c 3 4) :fixnum)))
          (cond
           ((fx= s 2)
            (let ((val c.val))
              (mutex-unlock! mx)
              val))
           ((fx= s 3)
            (let ((exn c.exn))
              (mutex-unlock! mx)
              (raise exn)))
           ((fx= s 4)
            (mutex-unlock! mx)
            (raise-context-error completion-wait! "Completion has been abandoned" c))
           ((fx= s 1)
            (mutex-unlock! mx)
            (%compl-spin-published c))
           (deadline
            (let ((woke? (mutex-unlock! mx cv deadline)))
              (if woke?
                (lp)
                ;; Re-check once after timeout so a concurrent winning poster is never lost
                (let ((s2 (:- (__atomic-struct-ref c 3 4) :fixnum)))
                  (cond
                   ((fx= s2 2) c.val)
                   ((fx= s2 3) (raise c.exn))
                   ((fx= s2 1) (%compl-spin-published c))
                   (else
                    (raise-timeout completion-wait! "completion wait timeout" c orig-timeout)))))))
           (else
            (mutex-unlock! mx cv)
            (lp)))))
      (finally
        (%compl-waiters-add! c -1)))))

(def* completion-wait!
  (((c : Completion))
   (let ((st (:- (__atomic-struct-ref c 3 1) :fixnum)))
     (cond
      ((fx= st 2) c.val)
      ((fx= st 3) (raise c.exn))
      ((fx= st 1) (%compl-spin-published c))
      ((fx= st 4) (raise-context-error completion-wait! "Completion has been abandoned" c))
      (else (%completion-wait-slow! c #f #f)))))
  (((c : Completion) timeout)
   (let ((st (:- (__atomic-struct-ref c 3 1) :fixnum)))
     (cond
      ((fx= st 2) c.val)
      ((fx= st 3) (raise c.exn))
      ((fx= st 1) (%compl-spin-published c))
      ((fx= st 4) (raise-context-error completion-wait! "Completion has been abandoned" c))
      ((not timeout)
       (%completion-wait-slow! c #f #f))
      ((time? timeout)
       (%completion-wait-slow! c timeout timeout))
      ((real? timeout)
       (if (<= timeout 0)
         (raise-timeout completion-wait! "completion wait timeout" c timeout)
         (let ((dl (seconds->time
                    (if (##flonum? timeout)
                      (##fl+ (##current-time-point) timeout)
                      (+ (##current-time-point) timeout)))))
           (%completion-wait-slow! c dl timeout))))
      (else
       (raise-bad-argument completion-wait! "time, real, or #f" timeout))))))

(defrule (do-completion-try-post! compl val set-e state-code)
  (using (c compl :- Completion)
    (if (fx= (:- (__atomic-struct-cas! c 3 0 1 3) :fixnum) 0)
      (begin
        (set-e c val)
        (set! c.ready? #t)
        ;; SeqCst store orders val/exn publication before Dekker waiters load.
        (__atomic-struct-set! c 3 state-code 4)
        (when (fx> (:- (__atomic-struct-ref c 4 4) :fixnum) 0)
          (let ((sync (__atomic-struct-ref c 1 1)))
            (when sync
              (let ((mx (##car sync))
                    (cv (##cdr sync)))
                (mutex-lock! mx)
                (condition-variable-broadcast! cv)
                (mutex-unlock! mx)))))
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
