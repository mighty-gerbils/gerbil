;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Torture-grade true-multicore SMP tests for Gerbil Actors, ActorNursery,
;;; SRFI-226 actor-context propagation, selective mailbox extraction, and
;;; zero-hop DirectReplyPeer actor-call / actor-call-async under p4 & full host cores.

(import :std/test
        :std/error
        :std/iter
        :std/control
        :std/sync/atomic
        :std/sync/barrier
        :std/sync/completion
        :std/sync/nursery
        :std/sync/threads
        :std/actor)
(export nursery-test)

(def proto:/torture-a "/gerbil/smp-actor-torture/a/v0")
(def proto:/torture-b "/gerbil/smp-actor-torture/b/v0")

(def nursery-test
  (test-suite "True-multicore SMP Actor, ActorNursery & DirectReplyPeer RPC Torture"
    (test-case "ActorNursery cascading failure teardown, explicit cancel, and nested nurseries"
      ;; 1. Cascading failure kills 24 blocked sibling actors (in <-, ->>, thread-sleep!)
      ;;    with zero leaked threads in the nursery's thread-group.
      (def captured-tg #f)
      (def ready (make-atomic-fxbox 0))
      (check-exception
       (with-actor-nursery
        (lambda (n)
          (set! captured-tg (ActorNursery-tgroup n))
          ;; 8 actors blocked in <-
          (for (_ (in-range 8))
            (nursery-spawn-actor/name n 'blocked-recv
              (lambda ()
                (atomic-fxbox-fetch-add! ready 1 (memory-order release))
                (<- protocol: proto:/torture-a ('never (--> 'ok))))))
          ;; 8 actors blocked in thread-sleep!
          (for (_ (in-range 8))
            (nursery-spawn-actor/name n 'blocked-sleep
              (lambda ()
                (atomic-fxbox-fetch-add! ready 1 (memory-order release))
                (thread-sleep! 60))))
          ;; 8 actors blocked in ->> against a silent target
          (let ((sink (nursery-spawn-actor/name n 'silent-sink
                        (lambda () (thread-sleep! 60)))))
            (for (_ (in-range 8))
              (nursery-spawn-actor/name n 'blocked-rpc
                (lambda ()
                  (atomic-fxbox-fetch-add! ready 1 (memory-order release))
                  (->> sink 'ping proto:/torture-a timeout: 60)))))
          ;; Wait for all 24 siblings to enter their blocked states, then trigger failure
          (let wait ()
            (when (fx< (atomic-fxbox-ref ready (memory-order acquire)) 24)
              (thread-yield!)
              (wait)))
          (nursery-spawn-actor/name n 'trigger-boom
            (lambda () (error "cascading-actor-failure")))))
       (lambda (e) (and (Error? e) (equal? (error-message e) "cascading-actor-failure"))))
      ;; Every single thread in the nursery thread-group must be dead/reaped!
      (let ((survivors (filter (lambda (t) (not (thread-dead? t)))
                               (thread-group->thread-list* captured-tg))))
        (check survivors => '()))

      ;; 2. Explicit actor-nursery-cancel! deterministically tears down blocking siblings
      (def cancel-tg #f)
      (def cancel-ready (make-atomic-fxbox 0))
      (def cancel-res
        (with-actor-nursery
         (lambda (n)
           (set! cancel-tg (ActorNursery-tgroup n))
           (for (_ (in-range 8))
             (nursery-spawn-actor/name n 'cancel-waiter
               (lambda ()
                 (atomic-fxbox-fetch-add! cancel-ready 1 (memory-order release))
                 (<- protocol: proto:/torture-a ('never (--> 'ok))))))
           (let wait ()
             (when (fx< (atomic-fxbox-ref cancel-ready (memory-order acquire)) 8)
               (thread-yield!)
               (wait)))
           (check (actor-nursery-cancelled? n) => #f)
           (actor-nursery-cancel! n)
           (check (actor-nursery-cancelled? n) => #t)
           'cancelled-cleanly)))
      (check cancel-res => 'cancelled-cleanly)
      (check (filter (lambda (t) (not (thread-dead? t)))
                     (thread-group->thread-list* cancel-tg))
             => '())

      ;; 3. Nested ActorNursery + multi-hop SRFI-226 actor-context inheritance & override
      (def nested-out
        (with-actor-context '((req . "root-1") (role . "outer"))
          (lambda ()
            (with-actor-nursery
             (lambda (outer)
               (let ((parent-srv
                      (nursery-spawn-actor/name outer 'outer-actor
                        (lambda ()
                          (with-actor-context '((role . "inner") (hop . 2))
                            (lambda ()
                              (with-actor-nursery
                               (lambda (inner)
                                 (let ((leaf
                                        (nursery-spawn-actor/name inner 'leaf-actor
                                          (lambda ()
                                            (<- protocol: proto:/torture-a
                                                ('whoami
                                                 (--> (list (actor-context-ref 'req)
                                                            (actor-context-ref 'role)
                                                            (actor-context-ref 'hop)
                                                            (actor-context-ref 'missing 'none)))))))))
                                   (let ((ans (actor-call leaf 'whoami proto:/torture-a timeout: 5)))
                                     (<- protocol: proto:/torture-a
                                         ('fetch (--> ans)))))))))))))
                 (actor-call parent-srv 'fetch proto:/torture-a timeout: 5)))))))
      (check nested-out => '("root-1" "inner" 2 none)))

    (test-case "Zero-hop actor-call 500-thread SMP storm, concurrent non-blocking wait & exact timeouts"
      (with-actor-nursery
       (lambda (an)
         ;; 12 concurrent Actor servers handling 500 concurrent native-thread callers via DirectReplyPeer
         (def nservers 12)
         (def servers
           (list->vector
            (map (lambda (sid)
                   (nursery-spawn-actor/name an (list 'direct-srv sid)
                     (lambda ()
                       (let serve ()
                         (<- protocol: proto:/torture-a
                             (['mul x y]
                              (--> (* x y))
                              (serve))
                             (['slow ms val]
                              (thread-sleep! (/ ms 1000.0))
                              (--> val)
                              (serve))
                             ('blackhole
                              ;; Intentionally never replies to exercise exact timeout!
                              (serve))
                             ('stop
                              (--> 'stopped)))))))
                 (iota nservers))))
         ;; 1. 500 concurrent nursery threads RPC 12 servers + verify SRFI-226 actor-context survives
         ;;    suspension and cross-processor migration!
         (def acc (make-atomic-fxbox 0))
         (def ctx-ok (make-atomic-fxbox 0))
         (with-nursery
          (lambda (tn)
            (for (i (in-range 1 501))
              (let ((v i)
                    (srv (vector-ref servers (fxmodulo i nservers))))
                (nursery-spawn tn
                  (lambda ()
                    (with-actor-context (list (cons 'tid v))
                      (lambda ()
                        (let ((rep (actor-call srv ['mul v 3] proto:/torture-a timeout: 10)))
                          (atomic-fxbox-fetch-add! acc rep (memory-order relaxed))
                          (when (eqv? (actor-context-ref 'tid) v)
                            (atomic-fxbox-fetch-add! ctx-ok 1 (memory-order relaxed))))))))))))
         (check (atomic-fxbox-ref ctx-ok (memory-order acquire)) => 500)
         (check (atomic-fxbox-ref acc (memory-order acquire)) => (* 3 (/ (* 500 501) 2)))

         ;; 2. Concurrent slow RPCs + 200 compute tasks run in parallel on N:M Gambit threads:
         ;;    16 calls sleeping 50ms across 12 servers + 200 compute tasks finish well under 0.7s!
         (def t0 (##current-time-point))
         (def slow-sum (make-atomic-fxbox 0))
         (def fast-sum (make-atomic-fxbox 0))
         (with-nursery
          (lambda (tn)
            (for (i (in-range 16))
              (let ((v i)
                    (srv (vector-ref servers (fxmodulo i nservers))))
                (nursery-spawn tn
                  (lambda ()
                    (let ((r (actor-call srv ['slow 50 v] proto:/torture-a timeout: 5)))
                      (atomic-fxbox-fetch-add! slow-sum r (memory-order relaxed)))))))
            (for (j (in-range 200))
              (let ((v j))
                (nursery-spawn tn
                  (lambda ()
                    (thread-yield!)
                    (atomic-fxbox-fetch-add! fast-sum v (memory-order relaxed))))))))
         (def elapsed (- (##current-time-point) t0))
         (check (cons (atomic-fxbox-ref slow-sum) (atomic-fxbox-ref fast-sum))
                => (cons (/ (* 15 16) 2) (/ (* 199 200) 2)))
         (check (< elapsed 0.7) => #t)

         ;; 3. Exact timeout semantics when actor never replies (Timeout exception, zero hang!)
         (def timed-out (make-atomic-fxbox 0))
         (with-nursery
          (lambda (tn)
            (for (i (in-range 8))
              (let ((srv (vector-ref servers (fxmodulo i nservers))))
                (nursery-spawn tn
                  (lambda ()
                    (with-catch
                     (lambda (e)
                       (when (Timeout? e)
                         (atomic-fxbox-fetch-add! timed-out 1 (memory-order relaxed))))
                     (lambda ()
                       (actor-call srv 'blackhole proto:/torture-a timeout: 0.04)))))))))
         (check (atomic-fxbox-ref timed-out) => 8)

         (for (s (in-range nservers))
           (check (->> (vector-ref servers s) 'stop proto:/torture-a timeout: 5) => 'stopped)))))

    (test-case "12-to-1 Actor selective receive, multi-step ->>>/-->>, expired envelopes & concurrent sender storm"
      (with-actor-nursery
       (lambda (an)
         ;; Multi-step threaded conversation server (->>> / -->>) + mixed protocols + raw noise
         (def hub
           (nursery-spawn-actor/name an 'multi-proto-hub
             (lambda ()
               (let serve ((done-a 0) (done-b 0))
                 (if (and (fx= done-a 120) (fx= done-b 120))
                   (<- protocol: proto:/torture-a
                       ('summary (--> (cons done-a done-b))))
                   (<- protocol: proto:/torture-a
                       (['step1 x]
                        (-->> (+ x 10)
                              (['step2 y]
                               (--> (* y 2))))
                        (serve (fx+ done-a 1) done-b))
                       protocol: proto:/torture-b
                       (['ping z]
                        (--> (+ z 1))
                        (serve done-a (fx+ done-b 1)))))))))
         ;; 12 concurrent producers sending interleaved proto-a (->>>/-->>), proto-b (->>),
         ;; expired envelopes, and raw noise messages simultaneously!
         (def start-bar (make-barrier 12))
         (def ok-cnt (make-atomic-fxbox 0))
         (def senders
           (map (lambda (tid)
                  (nursery-spawn-actor/name an (list 'storm-sender tid)
                    (lambda ()
                      (let ((me (actor-local-peer)))
                        (barrier-post! start-bar)
                        (barrier-wait! start-bar)
                        (for (k (in-range 10))
                          ;; Inject expired envelope + raw noise
                          (when (fx= (fxand k 3) 0)
                            (thread-send (&LocalActor-thread hub)
                                         (Envelope source: me dest: hub message: 'expired
                                                   protocol: proto:/torture-a
                                                   options: (Options expire: 0)))
                            (thread-send (&LocalActor-thread hub) 'raw-noise-token))
                          ;; Multi-step threaded RPC (->>> + send-reply! + <- continue:)
                          (let* ((seed (+ (* tid 100) k))
                                 (e1 (->>> hub ['step1 seed] proto:/torture-a timeout: 10))
                                 (v1 (Envelope-message e1))
                                 (seq2 (actor-next-seqno!)))
                            (send-reply! ['step2 (+ v1 5)] e1 continue: (ReplyOption seqno: seq2))
                            (let ((v2 (<- continue: seq2 protocol: proto:/torture-a timeout: 10
                                          (r r))))
                              (when (= v2 (* (+ (+ seed 10) 5) 2))
                                (atomic-fxbox-fetch-add! ok-cnt 1 (memory-order relaxed)))))
                          ;; Concurrent protocol B RPC
                          (let ((b-ans (->> hub ['ping k] proto:/torture-b timeout: 10)))
                            (when (= b-ans (+ k 1))
                              (atomic-fxbox-fetch-add! ok-cnt 1 (memory-order relaxed)))))))))
                (iota 12)))
         (for-each (lambda (p) (thread-join! (&LocalActor-thread p) 15)) senders)
         (check (atomic-fxbox-ref ok-cnt (memory-order acquire)) => 240)
         (check (->> hub 'summary proto:/torture-a timeout: 5) => '(120 . 120))))

    (test-case "DirectReplyPeer actor-call-async 1200-RPC fan-out, manual send-message!, continue:, expire: 0 & ABA late-reply safety"
      (with-actor-nursery
       (lambda (an)
         (def burst-srv
           (nursery-spawn-actor/name an 'burst-direct-srv
             (lambda ()
               (let serve ()
                 (<- protocol: proto:/torture-a
                     (['ok x]
                      (--> (fx+ x 1))
                      (serve))
                     (['manual x]
                      ;; Manual reply using send-message! to @source (DirectReplyPeer!)
                      (let ((src @source)
                            (me (actor-local-peer))
                            (seq (ReplyOption-seqno (Options-continue (Envelope-options @envelope)))))
                        ;; Wrong protocol must be ignored; matching protocol + seqno must resolve!
                        (send-message! (Envelope source: me dest: src message: 'wrong-proto
                                                 protocol: proto:/torture-b continue: seq))
                        (send-message! (Envelope source: me dest: src message: (fx* x 10)
                                                 protocol: proto:/torture-a continue: seq)))
                      (serve))
                     (['cont x]
                      ;; Multi-step send-reply! with continue option: actor-call receives first reply like ->>
                      (send-reply! (fx+ x 100) @envelope continue: (ReplyOption seqno: 999))
                      (serve))
                     ('blackhole
                      (serve))
                     ('stop
                      (--> 'stopped)))))))

         ;; 1. Immediate expired deadline checks (actor-call & actor-call-async)
         (check-exception
          (actor-call burst-srv ['ok 1] proto:/torture-a expire: 0)
          Timeout?)
         (check-exception
          (actor-call burst-srv ['ok 1] proto:/torture-a timeout: 0)
          Timeout?)
         (let ((expired-c (actor-call-async burst-srv ['ok 1] proto:/torture-a expire: 0)))
           (check (Completion? expired-c) => #t)
           (check-exception (completion-wait! expired-c) Timeout?))

         ;; 2. Manual send-message! reply + continue: reply semantics
         (check (actor-call burst-srv ['manual 7] proto:/torture-a timeout: 5) => 70)
         (check (actor-call burst-srv ['cont 23] proto:/torture-a timeout: 5) => 123)

         ;; 3. Single-thread non-blocking fan-out of 1,200 concurrent actor-call-async RPCs
         ;;    + 16 blackhole timeouts with atomic completion-try-abandon!
         (def async-cs
           (let lp ((i 1) (acc '()))
             (if (fx<= i 1200)
               (lp (fx+ i 1)
                   (cons (actor-call-async burst-srv ['ok i] proto:/torture-a timeout: 10) acc))
               acc)))
         (def bh-cs
           (let lp ((i 0) (acc '()))
             (if (fx< i 16)
               (lp (fx+ i 1)
                   (cons (actor-call-async burst-srv 'blackhole proto:/torture-a timeout: 5) acc))
               acc)))
         (def ok-sum
           (let lp ((xs async-cs) (s 0))
             (if (pair? xs)
               (lp (cdr xs) (fx+ s (completion-wait! (car xs) 10)))
               s)))
         (check ok-sum => (+ (/ (* 1200 1201) 2) 1200))
         (def bh-to 0)
         (for-each
          (lambda (c)
            (with-catch
             (lambda (e)
               (when (Timeout? e)
                 (completion-try-abandon! c)
                 (set! bh-to (fx+ bh-to 1))))
             (lambda ()
               (completion-wait! c 0.005))))
          bh-cs)
         (check bh-to => 16)

         ;; 4. Late-reply ABA safety torture on reusable thread-local Completion:
         ;;    Time out 15 slow RPCs whose replies arrive AFTER timeout, while immediately
         ;;    issuing fast RPCs on the SAME thread — late replies must NEVER poison fast replies!
         (def aba-srv
           (nursery-spawn-actor/name an 'aba-late-srv
             (lambda ()
               (let serve ()
                 (<- protocol: proto:/torture-a
                     (['late tag]
                      (let ((env @envelope))
                        ;; Spawn delayed replier so server stays responsive for immediate fast RPCs
                        (nursery-spawn-actor/name an 'late-replier
                          (lambda ()
                            (thread-sleep! 0.04)
                            (send-reply! ['stale tag] env))))
                      (serve))
                     (['fast tag]
                      (--> ['fresh tag])
                      (serve))
                     ('stop
                      (--> 'stopped)))))))
         (for (r (in-range 15))
           (check-exception
            (actor-call aba-srv ['late r] proto:/torture-a timeout: 0.008)
            Timeout?)
           ;; Immediate reuse on the same thread while stale replier is still in flight
           (check (actor-call aba-srv ['fast r] proto:/torture-a timeout: 5)
                  => ['fresh r]))
         ;; Let all delayed late repliers finish firing against abandoned completions
         (thread-sleep! 0.08)
         (check (actor-call aba-srv ['fast 'final] proto:/torture-a timeout: 5)
                => ['fresh 'final])

         (check (->> aba-srv 'stop proto:/torture-a timeout: 5) => 'stopped)
         (check (->> burst-srv 'stop proto:/torture-a timeout: 5) => 'stopped))))

    (test-case "Property: ActorNursery 4-deque topologies + dynamic oversubscribed chaos & abort"
      ;; Dynamic sizing from active VM processors (`-:pN`), falling back to official
      ;; `GERBIL_BUILD_CORES` on a single-VP VM, with a 4-core CI floor and 2x oversubscription.
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (pcount (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* pcount 2))
             (nvictims (max 2 (fxquotient pcount 3)))
             (parent-tg (make-detached-thread-group 'actor-nursery-chaos))
             (done (make-atomic-fxbox 0)))
        ;; 1. Verify sole / tail / head / middle detach topologies on ActorNursery
        (let ((run-in (lambda (tg th) (thread-join! (thread-start! (make-thread th 'an-topo tg))))))
          (let ((tg (make-detached-thread-group 'an-sole)))
            (run-in tg (lambda () (check (with-actor-nursery (lambda (an) (nursery-spawn-actor an (lambda () 1)) 'sole)) => 'sole)))
            (check (thread-group->thread-group-list tg) => '())
            (check (thread-group? (make-thread-group 'probe tg)) => #t))
          (let ((tg (make-detached-thread-group 'an-middle)))
            (make-thread-group 'sib-a tg)
            (run-in tg (lambda ()
                         (check (with-actor-nursery
                                 (lambda (an)
                                   (make-thread-group 'sib-b tg)
                                   (nursery-spawn-actor an (lambda () 2))
                                   'mid))
                                => 'mid)))
            (check (length (thread-group->thread-group-list tg)) => 2)
            (check (thread-group? (make-thread-group 'probe tg)) => #t)))
        ;; 2. Oversubscribed concurrent ActorNursery workers (normal + fault + cancel) + external abort
        (let ((ts
               (for/collect (wid (in-range nworkers))
                 (let ((id wid))
                   (thread-start!
                    (make-thread
                     (lambda ()
                       (for (r (in-range 6))
                         (let ((mode (fxmodulo (fx+ id r) 3)))
                           (cond
                            ((fx= mode 0)
                             (let ((acc (make-atomic-fxbox 0)))
                               (with-actor-nursery
                                (lambda (an)
                                  (for (_ (in-range 4))
                                    (nursery-spawn-actor an (lambda () (atomic-fxbox-fetch-add! acc 1 (memory-order relaxed)))))))
                               (check (atomic-fxbox-ref acc (memory-order acquire)) => 4)))
                            ((fx= mode 1)
                             (check-exception
                              (with-actor-nursery
                               (lambda (an)
                                 (nursery-spawn-actor an (lambda () (thread-sleep! 1.0)))
                                 (nursery-spawn-actor an (lambda () (error "actor-chaos-boom")))))
                              Error?))
                            (else
                             (with-actor-nursery
                              (lambda (an)
                                (nursery-spawn-actor an (lambda () (thread-sleep! 1.0)))
                                (actor-nursery-cancel! an)))))))
                       (atomic-fxbox-fetch-add! done 1 (memory-order release)))
                     'an-chaos
                     parent-tg)))))
              (victims
               (for/collect (_ (in-range nvictims))
                 (let ((started (make-completion 'an-v-start)))
                   (cons (thread-start!
                          (make-thread
                           (lambda ()
                             (with-catch void
                               (lambda ()
                                 (with-actor-nursery
                                  (lambda (an)
                                    (nursery-spawn-actor an (lambda ()
                                                              (completion-try-post! started #t)
                                                              (thread-sleep! 30)))
                                    (nursery-spawn-actor an (lambda () (thread-sleep! 30))))))))
                           'an-victim
                           parent-tg))
                         started)))))
          (for-each (lambda (vs)
                      (completion-wait! (cdr vs) 5.0)
                      (ignore-errors (##thread-intr! (car vs) #t (lambda () (raise 'aborted))))
                      (ignore-errors (thread-join! (car vs) 5.0)))
                    victims)
          (for-each (lambda (t) (thread-join! t 30.0)) ts)
          (check (atomic-fxbox-ref done (memory-order acquire)) => nworkers)
          (check (thread-group->thread-group-list parent-tg) => '())
          (check (filter (lambda (t) (not (thread-dead? t)))
                         (thread-group->thread-list* parent-tg))
                 => '())
          (check (thread-group? (make-thread-group 'post-an-chaos parent-tg)) => #t)))))))
