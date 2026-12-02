;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Structured Actor Concurrency, SRFI-226 Actor Context Marks &
;;; Direct Zero-Hop Local/Remote Actor RPC on Unified Native Gambit Threads

(import :std/error
        :std/control
        :std/time/time
        :std/time/precise
        :std/sync/atomic
        :std/sync/completion
        :std/sync/mutex-guard
        :std/sync/threads
        :gerbil/runtime/thread
        :gerbil/runtime/util
        ./message
        ./host
        ./state
        ./interaction)
(export
  ActorNursery
  ActorNursery-tgroup
  actor-nursery?
  with-actor-nursery
  nursery-spawn-actor
  nursery-spawn-actor/name
  actor-nursery-cancel!
  actor-nursery-cancelled?

  ;; SRFI-226 Continuation-Mark Actor Context
  actor-context-key
  with-actor-context
  actor-context-ref
  current-actor-context

  ;; Direct Zero-Hop Local/Remote Actor RPC (Unified Native-Thread Model)
  actor-call
  actor-call-async)

;;;----------------------------------------------------------------------------
;;; SRFI-226 Actor Context Marks (Zero-Allocation Structured Context Propagation)

(def actor-context-key (list 'gerbil-actor-context))

(def (current-actor-context)
  (continuation-mark-set-first (current-continuation-marks) actor-context-key #f))

(def (actor-context-ref key (default #f))
  (let ((ctx (current-actor-context)))
    (if (and ctx (pair? ctx))
      (let ((entry (assq key ctx)))
        (if entry (##cdr entry) default))
      default)))

(def (with-actor-context bindings (thunk : :procedure))
  (let* ((parent (current-actor-context))
         (merged (if (pair? parent)
                   (append bindings parent)
                   bindings)))
    (call-with-continuation-mark actor-context-key merged thunk)))

;;;----------------------------------------------------------------------------
;;; Structured Actor Nursery (Zero Orphaned Actors + Deterministic Cancellation)

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    macro-lock-tgroup!
    macro-unlock-tgroup!
    macro-tgroup-tgroups
    macro-tgroups-tgroups-deq-next-set!
    macro-tgroups-tgroups-deq-prev-set!
    macro-tgroup-tgroups-deq-next
    macro-tgroup-tgroups-deq-prev
    macro-tgroup-tgroups-deq-next-set!
    macro-tgroup-tgroups-deq-prev-set!)))

(def (%actor-tgroup-detach-from-parent! (tgroup :- :thread-group) parent)
  (cond-expand
   (gerbil-smp
    (when (and parent (##not (##eq? tgroup parent)))
      (let ()
        (declare (not interrupts-enabled) (not safe))
        (macro-lock-tgroup! parent)
        (let ((deq (macro-tgroup-tgroups parent))
              (nxt (macro-tgroup-tgroups-deq-next tgroup))
              (prv (macro-tgroup-tgroups-deq-prev tgroup)))
          (when (and nxt prv)
            (if (##eq? prv deq)
              (macro-tgroups-tgroups-deq-next-set! deq nxt)
              (macro-tgroup-tgroups-deq-next-set! prv nxt))
            (if (##eq? nxt deq)
              (macro-tgroups-tgroups-deq-prev-set! deq prv)
              (macro-tgroup-tgroups-deq-prev-set! nxt prv))
            (macro-tgroup-tgroups-deq-next-set! tgroup #f)
            (macro-tgroup-tgroups-deq-prev-set! tgroup #f)))
        (macro-unlock-tgroup! parent))))
   (else (void))))

;; Inline atomic slots on ActorNursery (zero eager AtomicFxBox/mutex/condvar):
;;   slot 1 = tgroup    (:thread-group)
;;   slot 2 = active    (live actor tasks + 1 for parent scope; SeqCst CAS)
;;   slot 3 = cancelled (0 = live, 1 = cancelled/faulted; SeqCst)
;;   slot 4 = sync      (#f until parent parks; CAS-installed to `(mx . cv)`)
;;   slot 5 = waiters   (0/1; SeqCst Dekker flag)
;;   slot 6 = err-state (0=none, 1=claiming, 2=published)
;;   slot 7 = first-err
(defstruct ActorNursery
  ((tgroup    :- :thread-group)
   (active    :- :fixnum)
   (cancelled :- :fixnum)
   sync
   (waiters   :- :fixnum)
   (err-state :- :fixnum)
   first-err)
  final: #t)

(defalias actor-nursery? ActorNursery?)

(def (%actor-nursery-ensure-sync! (n :- ActorNursery))
  (let ((s (struct-atomic-ref ActorNursery n sync acquire)))
    (if s
      s
      (let* ((cand (cons (make-mutex 'actor-nursery)
                         (make-condition-variable 'actor-nursery)))
             (prev (struct-atomic-cas! ActorNursery n sync #f cand acquire-release)))
        (if prev prev cand)))))

(def (%actor-nursery-wake! (n :- ActorNursery))
  (let ((sync (struct-atomic-ref ActorNursery n sync acquire)))
    (when sync
      (let ((mx (##car sync))
            (cv (##cdr sync)))
        (with-internal-mutex-uninterruptible! mx
          (%mx-unlock! mx)
          (%cv-broadcast! cv))))))

(def (%actor-nursery-park-step! (n :- ActorNursery) mx cv)
  (with-internal-mutex-cancellable! mx
    (if (or (##fx> (:- (struct-atomic-ref ActorNursery n cancelled sequentially-consistent) :fixnum) 0)
            (##fx> (:- (struct-atomic-ref ActorNursery n err-state sequentially-consistent) :fixnum) 0)
            (##fx<= (:- (struct-atomic-ref ActorNursery n active sequentially-consistent) :fixnum) 0))
      (begin
        (%mx-unlock! mx)
        #t)
      (begin
        (%cv-wait! mx cv)
        #f))))

(def (%actor-nursery-active-add! (n :- ActorNursery) (delta :- :fixnum))
  => :fixnum
  (let loop ()
    (let ((cur (:- (struct-atomic-ref ActorNursery n active sequentially-consistent) :fixnum)))
      (if (fx= (:- (struct-atomic-cas! ActorNursery n active cur (fx+ cur delta) sequentially-consistent) :fixnum) cur)
        cur
        (begin
          (__cpu-relax!)
          (loop))))))

(def (actor-nursery-cancelled? (n : ActorNursery))
  => :boolean
  (fx> (:- (struct-atomic-ref ActorNursery n cancelled acquire) :fixnum) 0))

(def (%actor-nursery-record-error! (n :- ActorNursery) exc)
  (let ()
    (declare (not interrupts-enabled))
    (when (##fx= (:- (struct-atomic-cas! ActorNursery n err-state 0 1 acquire-release) :fixnum) 0)
      (set! n.first-err exc)
      (struct-atomic-set! ActorNursery n err-state 2 sequentially-consistent)))
  (struct-atomic-set! ActorNursery n cancelled 1 sequentially-consistent)
  (when (fx> (:- (struct-atomic-ref ActorNursery n waiters sequentially-consistent) :fixnum) 0)
    (%actor-nursery-wake! n)))

(def (actor-nursery-cancel! (n : ActorNursery))
  => :void
  (struct-atomic-set! ActorNursery n cancelled 1 sequentially-consistent)
  (when (fx> (:- (struct-atomic-ref ActorNursery n waiters sequentially-consistent) :fixnum) 0)
    (%actor-nursery-wake! n))
  (void))

(def (%actor-nursery-active-inc-into! (n :- ActorNursery) (done-box :- :vector))
  (declare (not safe) (not interrupts-enabled))
  (let loop ()
    (let ((cur (:- (struct-atomic-ref ActorNursery n active sequentially-consistent) :fixnum)))
      (if (##fx= (:- (struct-atomic-cas! ActorNursery n active cur (##fx+ cur 1) sequentially-consistent) :fixnum) cur)
        (__atomic-fx-store! done-box 0 0 2)
        (begin
          (__cpu-relax!)
          (loop))))))

(def (%actor-nursery-child-done! (n :- ActorNursery))
  (let ((prev (%actor-nursery-active-add! n -1)))
    (when (and (fx= prev 1)
               (fx> (:- (struct-atomic-ref ActorNursery n waiters sequentially-consistent) :fixnum) 0))
      (%actor-nursery-wake! n))))

;; Atomic exactly-once completion token: done-box[0] transitions 1 (not added) ->
;; 0 (active incremented) -> 2 (decremented once), eliminating both spawn-failure
;; active leaks and double-decrement on async interrupt during actor exit.
(def (%actor-nursery-child-done-once! (n :- ActorNursery) (done-box :- :vector))
  (when (##fx= (:- (__atomic-fx-cas! done-box 0 0 2 3) :fixnum) 0)
    (%actor-nursery-child-done! n)))

(def (nursery-spawn-actor/name (n : ActorNursery) name (f : :procedure) . args)
  => LocalActor
  (let ((inherited-ctx (current-actor-context))
        (done-box (##vector 1))
        (started? #f))
    (with-catch
     (lambda (e)
       (unless started?
         (%actor-nursery-child-done-once! n done-box))
       (raise e))
     (lambda ()
       (%actor-nursery-active-inc-into! n done-box)
       (let ((thr
              (spawn-actor
               (lambda ()
                 (unwind-protect
                   (with-catch
                    (lambda (e) (%actor-nursery-record-error! n e))
                    (lambda ()
                      (let ((run (lambda ()
                                   (if (null? args) (f) (apply f args)))))
                        (if inherited-ctx
                          (call-with-continuation-mark actor-context-key inherited-ctx run)
                          (run)))))
                   (%actor-nursery-child-done-once! n done-box)))
               '()
               name
               n.tgroup)))
         (set! started? #t)
         (LocalActor thr))))))

(def (nursery-spawn-actor (n : ActorNursery) (f : :procedure) . args)
  => LocalActor
  (:- (apply nursery-spawn-actor/name n 'nursery-actor f args) LocalActor))

(def (with-actor-nursery (proc : :procedure) name: (name : :t := 'actor-nursery))
  (let* ((parent-tg (current-thread-group))
         (tgroup (make-thread-group name parent-tg))
         (n (ActorNursery tgroup 1 0 #f 0 0 #f))
         (parent-res #f))
    ;; Single-site unwind-protect teardown guarantees thread-group-kill! and
    ;; %actor-tgroup-detach-from-parent! each run at most once on all exits.
    (unwind-protect
      (begin
        (with-catch
         (lambda (e) (%actor-nursery-record-error! n e))
         (lambda () (set! parent-res (proc n))))
        ;; Decrement parent scope count
        (%actor-nursery-active-add! n -1)
        (let spin ((k 32))
          (cond
           ((or (fx> (:- (struct-atomic-ref ActorNursery n cancelled sequentially-consistent) :fixnum) 0)
                (fx> (:- (struct-atomic-ref ActorNursery n err-state sequentially-consistent) :fixnum) 0)
                (fx<= (:- (struct-atomic-ref ActorNursery n active sequentially-consistent) :fixnum) 0))
            (void))
           ((fx> k 0)
            (__cpu-relax!)
            (spin (fx- k 1)))
           (else
            (let* ((sync (%actor-nursery-ensure-sync! n))
                   (mx (##car sync))
                   (cv (##cdr sync)))
              (struct-atomic-set! ActorNursery n waiters 1 sequentially-consistent)
              (let wait-loop ()
                (unless (%actor-nursery-park-step! n mx cv)
                  (wait-loop)))
              (struct-atomic-set! ActorNursery n waiters 0 release))))))
      (unwind-protect
        (thread-group-kill! tgroup)
        (%actor-tgroup-detach-from-parent! tgroup parent-tg)))
    (let spin-err ()
      (when (fx= (:- (struct-atomic-ref ActorNursery n err-state acquire) :fixnum) 1)
        (__cpu-relax!)
        (spin-err)))
    (if (fx= (:- (struct-atomic-ref ActorNursery n err-state acquire) :fixnum) 2)
      (raise (&ActorNursery-first-err n))
      parent-res)))

;;;----------------------------------------------------------------------------
;;; Direct Zero-Hop Local/Remote Actor RPC (Unified Native-Thread Model)
;;;
;;; Local actor RPCs embed a `DirectReplyPeer` as `Envelope.source` pointing
;;; directly at `completion-try-post!` + a lock-free `Completion`:
;;;   - `(--> reply)` / `send-reply!` resolves the caller's `Completion` directly
;;;     from the actor server thread with ZERO reply Envelope allocation, ZERO
;;;     caller mailbox lock/scan, ZERO seqno atomics, and ZERO background timer
;;;     threads.
;;;   - Synchronous `actor-call` borrows a reusable thread-local `Completion`
;;;     from `ActorState` and detaches + atomically abandons (`0 -> 4`) it on
;;;     timeout or exception, making late replies 100% ABA-free.
;;;   - Non-blocking `actor-call-async` returns a fresh lazy-sync `Completion`
;;;     immediately for arbitrary single-thread or multi-thread fan-out.
;;;   - Existing `->>` / `->>>` remain 100% `@source = LocalActor`-compatible.

(def %direct-reply-option (ReplyOption seqno: 0))
(def %actor-call-timeout '#(actor-call-timeout))

(defrule (%fl->fixnum-ceiling x)
  (let ((fl x))
    (if (and (##fl> fl -1e15) (##fl< fl 1e15))
      (##flonum->fixnum (##flceiling fl))
      (exact (ceiling fl)))))

(def (%compute-deadline-and-expire now timeo expire)
  (let* ((deadline
          (cond
           (expire (if (##flonum? expire) expire (exact->inexact expire)))
           ((##flonum? timeo) (##fl+ now timeo))
           ((##fixnum? timeo) (##fl+ now (##fixnum->flonum timeo)))
           (else (let ((d (+ now timeo))) (if (##flonum? d) d (exact->inexact d))))))
         (exp
          (cond
           (expire expire)
           ((##flonum? deadline) (%fl->fixnum-ceiling deadline))
           (else (exact (ceiling deadline))))))
    (values deadline exp)))

(def (actor-call (dest : Peer)
                 msg
                 (protocol : :string)
                 timeout: (timeo : :real := default-reply-timeout)
                 expire: (expire :? :integer := #f))
  (if (LocalActor? dest)
    (let ((now (##current-time-point)))
      (let-values (((deadline exp) (%compute-deadline-and-expire now timeo expire)))
        (when (or (##fl<= deadline now)
                  (if (##fixnum? exp)
                    (##fl<= (##fixnum->flonum exp) now)
                    (<= exp now)))
          (raise-timeout actor-call "actor call already expired" dest protocol deadline))
        (let* ((st (actor-local-state))
               (cached-compl (&ActorState-direct-compl st))
               (cached-peer (&ActorState-direct-peer st))
               (compl (if cached-compl
                        (begin
                          ;; Borrow out of ActorState so nested calls & timeouts never alias
                          (set! (&ActorState-direct-compl st) #f)
                          (set! (&ActorState-direct-peer st) #f)
                          (:- cached-compl Completion))
                        (make-completion 'actor-call)))
               (reply-peer (if (and cached-compl cached-peer
                                    (##eq? (&DirectReplyPeer-protocol (:- cached-peer DirectReplyPeer))
                                           protocol))
                             (:- cached-peer DirectReplyPeer)
                             (DirectReplyPeer completion-try-post! compl protocol 0)))
               (env (Envelope source: reply-peer
                              dest: dest
                              message: msg
                              protocol: protocol
                              options: (Options expire: exp
                                                continue: %direct-reply-option))))
          (using (d dest :- LocalActor)
            (thread-send-fast! d.thread env))
          ;; Zero-allocation raw-flonum wait: 0 seconds->time, 0 with-catch, 0 continuation-capture!
          (let ((res (%completion-wait-deadline! compl deadline %actor-call-timeout)))
            (if (##eq? res %actor-call-timeout)
              (begin
                ;; Atomically mark ABANDONED (0 -> 4) and leave detached from ActorState
                ;; so any late server reply is dropped harmlessly (ABA-free).
                (completion-try-abandon! compl)
                (raise-timeout actor-call "actor call timeout" dest protocol deadline))
              (begin
                (%completion-fast-reset! compl)
                (set! (&ActorState-direct-compl st) compl)
                (set! (&ActorState-direct-peer st) reply-peer)
                res))))))
    ;; Remote ensemble Handle / ActorGroup: delegate directly to standard ->>
    (->> dest msg protocol timeout: timeo expire: expire)))

(def (actor-call-async (dest : Peer)
                       msg
                       (protocol : :string)
                       timeout: (timeo : :real := default-reply-timeout)
                       expire: (expire :? :integer := #f))
  => Completion
  (let ((now (##current-time-point)))
    (let-values (((deadline exp) (%compute-deadline-and-expire now timeo expire)))
      (let ((compl (:- (make-completion 'actor-call-async) Completion)))
        (cond
         ((or (##fl<= deadline now)
              (if (##fixnum? exp)
                (##fl<= (##fixnum->flonum exp) now)
                (<= exp now)))
          (completion-try-error!
           compl
           (Timeout "actor call already expired"
                    where: 'actor-call-async
                    irritants: [dest protocol deadline]))
          compl)
         ((LocalActor? dest)
          (let* ((reply-peer (DirectReplyPeer completion-try-post! compl protocol 0))
                 (env (Envelope source: reply-peer
                                dest: dest
                                message: msg
                                protocol: protocol
                                options: (Options expire: exp
                                                  continue: %direct-reply-option))))
            (using (d dest :- LocalActor)
              (thread-send-fast! d.thread env))
            compl))
         (else
          ;; Remote ensemble Handle / ActorGroup: async native thread preserving
          ;; current-actor-host and SRFI-226 actor-context marks
          (let ((host (current-actor-host))
                (ctx (current-actor-context)))
            (spawn/name 'actor-call-async
              (lambda ()
                (parameterize ((current-actor-host host))
                  (let ((run (lambda ()
                               (with-catch
                                (lambda (e) (completion-try-error! compl e))
                                (lambda ()
                                  (let ((res (->> dest msg protocol timeout: timeo expire: expire)))
                                    (completion-try-post! compl res)))))))
                    (if ctx
                      (call-with-continuation-mark actor-context-key ctx run)
                      (run))))))
            compl)))))))
