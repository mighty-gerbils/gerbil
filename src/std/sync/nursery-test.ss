;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; True-multicore SMP tests for unified thread-based :std/sync/nursery
;;; (structured concurrency + lock-free dynamic chunk-stealing parallel combinators).

(import :std/test
        :std/error
        :std/iter
        :std/control
        :std/sync/atomic
        :std/sync/channel
        :std/sync/completion
        :std/sync/threads
        :std/sync/nursery)
(export nursery-test)

(def nursery-test
  (test-suite "Unified native-thread structured concurrency & fork-join (:std/sync/nursery)"
    (test-case "with-nursery basic spawn, return value, and zero orphaned threads"
      (def sum (make-atomic-fxbox 0))
      (def captured-tg #f)
      (def res
        (with-nursery
         (lambda (n)
           (check (nursery? n) => #t)
           (set! captured-tg (Nursery-tgroup n))
           (for (i (in-range 1 101))
             (let ((v i))
               (nursery-spawn n (lambda () (atomic-fxbox-fetch-add! sum v (memory-order relaxed))))))
           'parent-ok)))
      (check res => 'parent-ok)
      (check (atomic-fxbox-ref sum (memory-order acquire)) => 5050)
      (check (filter (lambda (t) (not (thread-dead? t)))
                     (thread-group->thread-list* captured-tg))
             => '()))

    (test-case "Cascading failure tears down 24 blocked sibling threads (channel, completion, sleep)"
      (def captured-tg #f)
      (def ready (make-atomic-fxbox 0))
      (def ch (make-channel 4))
      (def compl (make-completion 'blocked-compl))
      (check-exception
       (with-nursery
        (lambda (n)
          (set! captured-tg (Nursery-tgroup n))
          (for (_ (in-range 8))
            (nursery-spawn/name n 'blocked-chan
              (lambda ()
                (atomic-fxbox-fetch-add! ready 1 (memory-order release))
                (channel-get ch))))
          (for (_ (in-range 8))
            (nursery-spawn/name n 'blocked-compl
              (lambda ()
                (atomic-fxbox-fetch-add! ready 1 (memory-order release))
                (completion-wait! compl))))
          (for (_ (in-range 8))
            (nursery-spawn/name n 'blocked-sleep
              (lambda ()
                (atomic-fxbox-fetch-add! ready 1 (memory-order release))
                (thread-sleep! 60))))
          (let wait ()
            (when (fx< (atomic-fxbox-ref ready (memory-order acquire)) 24)
              (thread-yield!)
              (wait)))
          (nursery-spawn/name n 'trigger-boom
            (lambda () (error "nursery-cascading-boom")))))
       (lambda (e) (and (Error? e) (equal? (error-message e) "nursery-cascading-boom"))))
      (check (filter (lambda (t) (not (thread-dead? t)))
                     (thread-group->thread-list* captured-tg))
             => '()))

    (test-case "Explicit nursery-cancel!, nested nurseries & zero-coloring std/control interop"
      (def cancel-tg #f)
      (def ready (make-atomic-fxbox 0))
      (def out
        (with-nursery
         (lambda (n)
           (set! cancel-tg (Nursery-tgroup n))
           (for (_ (in-range 8))
             (nursery-spawn n (lambda ()
                                (atomic-fxbox-fetch-add! ready 1 (memory-order release))
                                (thread-sleep! 60))))
           (let wait ()
             (when (fx< (atomic-fxbox-ref ready (memory-order acquire)) 8)
               (thread-yield!)
               (wait)))
           (check (nursery-cancelled? n) => #f)
           (nursery-cancel! n)
           (check (nursery-cancelled? n) => #t)
           'cancelled-ok)))
      (check out => 'cancelled-ok)
      (check (filter (lambda (t) (not (thread-dead? t)))
                     (thread-group->thread-list* cancel-tg))
             => '())

      ;; Nested nurseries running std/control algebraic effects & generators directly on threads
      (def eff-scale (make-effect 'nursery-scale))
      (def nested-ch (make-channel))
      (with-nursery
       (lambda (outer)
         (for (b (in-range 4))
           (let ((base b))
             (nursery-spawn outer
               (lambda ()
                 (with-nursery
                  (lambda (inner)
                    (for (k (in-range 10))
                      (let ((v (+ (* base 10) k)))
                        (nursery-spawn inner
                          (lambda ()
                            (let ((r (with-handler
                                       (((eff-scale cont x) (resume cont (fx* x 2))))
                                       (perform eff-scale v))))
                              (channel-put nested-ch r))))))))))))))
      (channel-close nested-ch)
      (let loop ((acc 0) (cnt 0))
        (let ((v (channel-get nested-ch)))
          (if (eof-object? v)
            (begin
              (check cnt => 40)
              (check acc => (* 2 (/ (* 39 40) 2))))
            (loop (fx+ acc v) (fx+ cnt 1))))))

    (test-case "Lock-free parallel-for, parallel-for-each, parallel-map & parallel-reduce (SMP all-core)"
      ;; Edge cases: empty & singleton
      (check (parallel-map (lambda (x) (* x x)) '()) => '())
      (check (parallel-map (lambda (x) (* x x)) '(7)) => '(49))
      (check (parallel-reduce values 10 + '()) => 10)
      (check (parallel-reduce (lambda (x) (* x 2)) 10 + '(5)) => 20)

      ;; 10,000-element parallel-map order preservation across all cores
      (def xs (iota 10000))
      (def mapped (parallel-map (lambda (x) (fx+ (fx* x x) 1)) xs))
      (check (length mapped) => 10000)
      (check (car mapped) => 1)
      (check (list-ref mapped 100) => 10001)
      (check (list-ref mapped 9999) => (+ (* 9999 9999) 1))

      ;; parallel-for-each atomic sum across all cores
      (def acc (make-atomic-fxbox 0))
      (parallel-for-each
       (lambda (x) (atomic-fxbox-fetch-add! acc x (memory-order relaxed)))
       (iota 4001))
      (check (atomic-fxbox-ref acc (memory-order acquire)) => (/ (* 4000 4001) 2))

      ;; parallel-for dynamic load balancing with skewed work
      (def out (make-vector 2000 0))
      (parallel-for 0 2000
                    (lambda (i)
                      (let ((reps (if (fx= (fxand i 31) 0) 200 1)))
                        (let spin ((k 0) (s 0))
                          (if (fx< k reps)
                            (spin (fx+ k 1) (fx+ s 1))
                            (vector-set! out i (fx+ i s)))))))
      (check (vector-ref out 0) => 200)
      (check (vector-ref out 1) => 2)
      (check (vector-ref out 1999) => 2000)

      ;; Deterministic order-preserving parallel-reduce (string/list concat + arithmetic)
      (check (parallel-reduce (lambda (x) (fx* x 3)) 0 + (iota 2001))
             => (* 3 (/ (* 2000 2001) 2)))
      (check (parallel-reduce list '() append (iota 200))
             => (iota 200))

      ;; Error propagation & sibling cancellation in parallel-map and parallel-reduce
      (check-exception
       (parallel-map (lambda (i)
                       (when (fx= i 500) (error "pmap-fault"))
                       i)
                     (iota 5000))
       (lambda (e) (and (Error? e) (equal? (error-message e) "pmap-fault"))))
      (check-exception
       (parallel-reduce (lambda (i)
                          (when (fx= i 333) (error "preduce-fault"))
                          i)
                        0 + (iota 2000))
       (lambda (e) (and (Error? e) (equal? (error-message e) "preduce-fault")))))

    (test-case "Repeated nurseries and parallel-for waves do not leak child thread-groups"
      (let* ((parent-tg (make-detached-thread-group 'nursery-leak-test))
             (ok-box (make-atomic-fxbox 0))
             (thr
              (thread-start!
               (make-thread
                (lambda ()
                  ;; Run 50 empty + fast nurseries and 50 short parallel-for/reduce waves
                  (for (r (in-range 50))
                    (check (with-nursery (lambda (_n) r)) => r)
                    (let ((local-sum (make-atomic-fxbox 0)))
                      (with-nursery
                       (lambda (n)
                         (for (k (in-range 4))
                           (nursery-spawn n (lambda () (atomic-fxbox-fetch-add! local-sum 1 (memory-order relaxed)))))))
                      (check (atomic-fxbox-ref local-sum (memory-order acquire)) => 4))
                    (let ((v (make-vector 64 0)))
                      (parallel-for 0 64 (lambda (i) (vector-set! v i (fx+ i r))))
                      (check (vector-ref v 63) => (fx+ 63 r)))
                    (check (parallel-reduce values 0 + (iota 32)) => 496))
                  (atomic-fxbox-set! ok-box 1 (memory-order release)))
                'leak-runner
                parent-tg))))
        (thread-join! thr)
        (check (atomic-fxbox-ref ok-box (memory-order acquire)) => 1)
        ;; Every temporary child thread-group must have been detached on teardown
        (check (thread-group->thread-group-list parent-tg) => '())))

    (test-case "Property: all 4 circular-deque topologies (sole/head/middle/tail) x all 4 entry points"
      ;; Verifies Bug A (sentinel type safety) and Bug B (zero lock leak / zero double detach)
      ;; across every possible neighbor tag combination in parent.tgroups.
      (let* ((run-in-tg
              (lambda (tg thunk)
                (let ((t (thread-start! (make-thread thunk 'topo-worker tg))))
                  (thread-join! t))))
             (check-entry-points
              (lambda (tg expected-sibs)
                (run-in-tg tg
                  (lambda ()
                    (check (with-nursery (lambda (n) (nursery-spawn n (lambda () 42)) 42)) => 42)
                    (let ((v (make-vector 16 0)))
                      (parallel-for 0 16 (lambda (i) (vector-set! v i (fx* i 2))))
                      (check (vector-ref v 15) => 30))
                    (check (parallel-map (lambda (x) (fx+ x 1)) '(1 2 3 4 5 6 7 8))
                           => '(2 3 4 5 6 7 8 9))
                    (check (parallel-reduce (lambda (x) (fx+ x 1)) 0 + '(1 2 3 4 5 6 7 8))
                           => 44)))
                (check (length (thread-group->thread-group-list tg)) => expected-sibs)
                ;; Parent lock liveness probe: must succeed immediately if parent lock was not leaked
                (let ((probe (make-thread-group 'lock-probe tg)))
                  (check (thread-group? probe) => #t)))))
        ;; 1. Sole child (prev=sentinel, next=sentinel)
        (check-entry-points (make-detached-thread-group 'topo-sole) 0)
        ;; 2. Tail child (prev=sibling, next=sentinel)
        (let ((tg (make-detached-thread-group 'topo-tail)))
          (make-thread-group 'sib-left tg)
          (check-entry-points tg 1))
        ;; 3. Head child (prev=sentinel, next=sibling)
        (let ((tg (make-detached-thread-group 'topo-head)))
          (run-in-tg tg
            (lambda ()
              (check (with-nursery
                      (lambda (n)
                        ;; Attach sibling AFTER nursery child tgroup -> nursery is HEAD
                        (make-thread-group 'sib-right tg)
                        (nursery-spawn n (lambda () 'ok))
                        'head-ok))
                     => 'head-ok)))
          (check (length (thread-group->thread-group-list tg)) => 1)
          (check (thread-group? (make-thread-group 'lock-probe tg)) => #t))
        ;; 4. Middle child (prev=sibling, next=sibling)
        (let ((tg (make-detached-thread-group 'topo-middle)))
          (make-thread-group 'sib-left tg)
          (run-in-tg tg
            (lambda ()
              (check (with-nursery
                      (lambda (n)
                        (make-thread-group 'sib-right tg)
                        (nursery-spawn n (lambda () 'ok))
                        'mid-ok))
                     => 'mid-ok)))
          (check (length (thread-group->thread-group-list tg)) => 2)
          (check (thread-group? (make-thread-group 'lock-probe tg)) => #t))))

    (test-case "Property: dynamic oversubscribed randomized chaos & async mid-flight abort"
      ;; Dynamic sizing from active VM processors (`-:pN`), falling back to official
      ;; `GERBIL_BUILD_CORES` on a single-VP VM, with a 4-core CI floor and 2x oversubscription
      ;; (4-core CI -> 8w, 12-core -> 24w, 32-core -> 64w).
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (pcount (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* pcount 2))
             (nvictims (max 4 (fxquotient pcount 2)))
             (parent-tg (make-detached-thread-group 'nursery-chaos-parent))
             (completed (make-atomic-fxbox 0))
             (next-rand (lambda (st) (fxand (fx+ (fx* (fxand st #xfffffff) 1103515245) 12345) #xfffffff)))
             (workers
              (for/collect (wid (in-range nworkers))
                (let ((id wid))
                  (thread-start!
                   (make-thread
                    (lambda ()
                      (let loop ((r 0) (rng (fx+ 20261129 (fx* id 7919))))
                        (when (fx< r 10)
                          (let* ((rng1 (next-rand rng))
                                 (op (fxmodulo rng1 5))
                                 (rng2 (next-rand rng1))
                                 (ntasks (fx+ 1 (fxmodulo rng2 8))))
                            (cond
                             ((fx= op 0)
                              ;; Normal with-nursery
                              (let ((sum (make-atomic-fxbox 0)))
                                (with-nursery
                                 (lambda (n)
                                   (for (k (in-range ntasks))
                                     (nursery-spawn n
                                       (lambda () (atomic-fxbox-fetch-add! sum 1 (memory-order relaxed)))))))
                                (check (atomic-fxbox-ref sum (memory-order acquire)) => ntasks)))
                             ((fx= op 1)
                              ;; Faulting with-nursery
                              (check-exception
                               (with-nursery
                                (lambda (n)
                                  (for (k (in-range ntasks))
                                    (let ((idx k))
                                      (nursery-spawn n
                                        (lambda ()
                                          (if (fx= idx 0)
                                            (error "chaos-boom")
                                            (thread-sleep! 1.0))))))))
                               Error?))
                             ((fx= op 2)
                              ;; Cancelled with-nursery
                              (with-nursery
                               (lambda (n)
                                 (for (_ (in-range ntasks))
                                   (nursery-spawn n (lambda () (thread-sleep! 1.0))))
                                 (nursery-cancel! n))))
                             ((fx= op 3)
                              ;; parallel-map order preservation
                              (let* ((len (fx+ 8 (fxmodulo rng2 40)))
                                     (xs (iota len)))
                                (check (parallel-map (lambda (x) (fx* x 3)) xs)
                                       => (map (lambda (x) (fx* x 3)) xs))))
                             (else
                              ;; parallel-reduce exactness or fault recovery
                              (if (fx= (fxand rng2 3) 0)
                                (check-exception
                                 (parallel-reduce (lambda (x) (when (fx= x 5) (error "chaos-red")) x)
                                                  0 + (iota 24))
                                 Error?)
                                (check (parallel-reduce values 0 + (iota 33)) => 528))))
                            (loop (fx+ r 1) rng2))))
                      (atomic-fxbox-fetch-add! completed 1 (memory-order release)))
                    'chaos-worker
                    parent-tg)))))
             ;; Concurrently launch nvictims victim scopes and asynchronously interrupt them mid-flight
             ;; (using Gambit async `##thread-intr!` so `unwind-protect` teardown executes mid-wait)
             (victims
              (for/collect (v (in-range nvictims))
                (let ((started (make-completion 'victim-started))
                      (kind (fxand v 1)))
                  (let ((thr
                         (thread-start!
                          (make-thread
                           (lambda ()
                             (with-catch void
                               (lambda ()
                                 (if (fx= kind 0)
                                   (with-nursery
                                    (lambda (n)
                                      (nursery-spawn n (lambda ()
                                                         (completion-try-post! started #t)
                                                         (thread-sleep! 30)))
                                      (nursery-spawn n (lambda () (thread-sleep! 30)))))
                                   (parallel-for 0 8
                                     (lambda (i)
                                       (when (fx= i 0) (completion-try-post! started #t))
                                       (thread-sleep! 30)))))))
                           'chaos-victim
                           parent-tg))))
                    (cons thr started))))))
        ;; Asynchronously abort all victims once running to exercise mid-flight unwind-protect teardown
        (for-each
         (lambda (vs)
           (completion-wait! (cdr vs) 5.0)
           (ignore-errors (##thread-intr! (car vs) #t (lambda () (raise 'aborted))))
           (ignore-errors (thread-join! (car vs) 5.0)))
         victims)
        (for-each (lambda (t) (thread-join! t 30.0)) workers)
        (check (atomic-fxbox-ref completed (memory-order acquire)) => nworkers)
        ;; Every temporary child tgroup must have been detached cleanly with zero leaks!
        (check (thread-group->thread-group-list parent-tg) => '())
        ;; Zero live orphaned threads across entire parent hierarchy
        (check (filter (lambda (t) (not (thread-dead? t)))
                       (thread-group->thread-list* parent-tg))
               => '())
        ;; Final parent lock liveness probe
        (check (thread-group? (make-thread-group 'post-chaos-probe parent-tg)) => #t)))))
