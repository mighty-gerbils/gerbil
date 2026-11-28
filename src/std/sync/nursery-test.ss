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
       (lambda (e) (and (Error? e) (equal? (error-message e) "preduce-fault")))))))
