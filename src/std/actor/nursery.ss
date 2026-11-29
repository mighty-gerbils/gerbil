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

(defstruct ActorNursery
  ((tgroup    :- :thread-group)
   (active    :- AtomicFxBox)
   (cancelled :- AtomicFxBox)
   (mx        :- :mutex)
   (cv        :- :condvar)
   first-err
   (has-err?  :- :boolean))
  final: #t)

(defalias actor-nursery? ActorNursery?)

(def (actor-nursery-cancelled? (n : ActorNursery))
  => :boolean
  (fx> (atomic-fxbox-ref n.cancelled (memory-order acquire)) 0))

(def (%actor-nursery-record-error! (n :- ActorNursery) exc)
  (atomic-fxbox-set! n.cancelled 1 (memory-order release))
  (mutex-lock! n.mx)
  (unless n.has-err?
    (set! n.has-err? #t)
    (set! n.first-err exc))
  (condition-variable-broadcast! n.cv)
  (mutex-unlock! n.mx))

(def (actor-nursery-cancel! (n : ActorNursery))
  => :void
  (atomic-fxbox-set! n.cancelled 1 (memory-order release))
  (mutex-lock! n.mx)
  (condition-variable-broadcast! n.cv)
  (mutex-unlock! n.mx)
  (void))

(def (%actor-nursery-child-done! (n :- ActorNursery))
  (let ((prev (atomic-fxbox-fetch-sub! n.active 1 (memory-order acquire-release))))
    (when (fx= prev 1)
      (mutex-lock! n.mx)
      (condition-variable-broadcast! n.cv)
      (mutex-unlock! n.mx))))

(def (nursery-spawn-actor/name (n : ActorNursery) name (f : :procedure) . args)
  => LocalActor
  (let ((inherited-ctx (current-actor-context)))
    (atomic-fxbox-fetch-add! n.active 1 (memory-order acquire-release))
    (let ((thr
           (spawn-actor
            (lambda ()
              (with-catch
               (lambda (e)
                 (%actor-nursery-record-error! n e)
                 (%actor-nursery-child-done! n))
               (lambda ()
                 (let ((run (lambda ()
                              (if (null? args) (f) (apply f args)))))
                   (if inherited-ctx
                     (call-with-continuation-mark actor-context-key inherited-ctx run)
                     (run)))
                 (%actor-nursery-child-done! n))))
            '()
            name
            n.tgroup)))
      (LocalActor thr))))

(def (nursery-spawn-actor (n : ActorNursery) (f : :procedure) . args)
  => LocalActor
  (:- (apply nursery-spawn-actor/name n 'nursery-actor f args) LocalActor))

(def (with-actor-nursery (proc : :procedure) name: (name : :t := 'actor-nursery))
  (let* ((tgroup (make-thread-group name (current-thread-group)))
         (n (ActorNursery tgroup
                          (make-atomic-fxbox 1)
                          (make-atomic-fxbox 0)
                          (make-mutex 'actor-nursery)
                          (make-condition-variable 'actor-nursery)
                          #f
                          #f))
         (parent-res #f))
    (with-catch
     (lambda (e) (%actor-nursery-record-error! n e))
     (lambda () (set! parent-res (proc n))))
    ;; Decrement parent scope count
    (atomic-fxbox-fetch-sub! (&ActorNursery-active n) 1 (memory-order acquire-release))
    ;; Wait until all children finish OR an error / explicit cancel triggers teardown
    (let wait-loop ()
      (mutex-lock! (&ActorNursery-mx n))
      (cond
       ((or (&ActorNursery-has-err? n)
            (fx> (atomic-fxbox-ref (&ActorNursery-cancelled n) (memory-order acquire)) 0))
        (mutex-unlock! (&ActorNursery-mx n))
        (thread-group-kill! tgroup))
       ((fx> (atomic-fxbox-ref (&ActorNursery-active n) (memory-order acquire)) 0)
        (mutex-unlock! (&ActorNursery-mx n) (&ActorNursery-cv n))
        (wait-loop))
       (else
        (mutex-unlock! (&ActorNursery-mx n)))))
    ;; Ensure zero orphaned threads remain in child thread-group
    (thread-group-kill! tgroup)
    (if (&ActorNursery-has-err? n)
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
