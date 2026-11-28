;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; True-multicore SMP tests for lock-free fast-path counting :std/sync/semaphore

(import :std/test
        :std/error
        :std/iter
        :std/sync/atomic
        :std/sync/nursery
        ./semaphore)
(export semaphore-test)

(def semaphore-test
  (test-suite "Lock-free fast-path counting semaphore (:std/sync/semaphore)"
    (test-case "Uncontended lock-free acquire, try-acquire, release, count & with-semaphore"
      (def s (make-semaphore 2 'basic))
      (check (semaphore? s) => #t)
      (check (Semaphore? s) => #t)
      (check (semaphore-count s) => 2)
      (check (semaphore-try-acquire! s) => #t)
      (check (semaphore-count s) => 1)
      (check (semaphore-try-acquire! s) => #t)
      (check (semaphore-count s) => 0)
      (check (semaphore-try-acquire! s) => #f)
      (semaphore-release! s)
      (check (semaphore-count s) => 1)
      (check (with-semaphore s (lambda () (check (semaphore-count s) => 0) 'ok)) => 'ok)
      (check (semaphore-count s) => 1)
      ;; Exception inside with-semaphore MUST release permit
      (check-exception
       (with-semaphore s (lambda () (error "sem-boom")))
       (lambda (e) (and (Error? e) (equal? (error-message e) "sem-boom"))))
      (check (semaphore-count s) => 1)
      ;; Multi-value return preserved through with-semaphore
      (check (call-with-values (lambda () (with-semaphore s (lambda () (values 10 20 30)))) list)
             => '(10 20 30))
      (check (semaphore-count s) => 1)
      ;; Invalid initial / negative release rejected
      (check-exception (make-semaphore -1) ContractViolation?)
      (check-exception (semaphore-release! s -1) ContractViolation?))

    (test-case "Timeout acquire (relative, absolute, zero) and concurrent release wakeup"
      (def s (make-semaphore 0 'timeout))
      (check-exception (semaphore-acquire! s 0) Timeout?)
      (check-exception (semaphore-acquire! s 0.02) Timeout?)
      (check-exception (semaphore-acquire! s (seconds->time (+ (##current-time-point) 0.02))) Timeout?)
      ;; Permit arrives before deadline -> succeeds
      (let ((releaser (spawn (lambda ()
                               (thread-sleep! 0.02)
                               (semaphore-release! s)))))
        (semaphore-acquire! s 2.0)
        (thread-join! releaser))
      (check (semaphore-count s) => 0))

    (test-case "All-core SMP bounded-concurrency invariant (max K=4 simultaneous holders across 32 threads)"
      (def k 4)
      (def sem (make-semaphore k 'smp-limit))
      (def in-flight (make-atomic-fxbox 0))
      (def max-seen (make-atomic-fxbox 0))
      (def total-ops (make-atomic-fxbox 0))
      (with-nursery
       (lambda (n)
         (for (_ (in-range 32))
           (nursery-spawn n
             (lambda ()
               (for (_ (in-range 80))
                 (with-semaphore sem
                   (lambda ()
                     (let ((cur (fx+ (atomic-fxbox-fetch-add! in-flight 1 (memory-order acquire-release)) 1)))
                       (let upd ()
                         (let ((m (atomic-fxbox-ref max-seen (memory-order acquire))))
                           (when (fx> cur m)
                             (unless (fx= (atomic-fxbox-compare-and-swap! max-seen m cur (memory-order acquire-release)) m)
                               (upd)))))
                       (when (fx= (fxand cur 1) 0)
                         (thread-yield!))
                       (atomic-fxbox-fetch-add! total-ops 1 (memory-order relaxed))
                       (atomic-fxbox-fetch-sub! in-flight 1 (memory-order acquire-release)))))))))))
      (check (atomic-fxbox-ref total-ops (memory-order acquire)) => (* 32 80))
      (check (atomic-fxbox-ref in-flight (memory-order acquire)) => 0)
      (check (<= (atomic-fxbox-ref max-seen (memory-order acquire)) k) => #t)
      (check (semaphore-count sem) => k))

    (test-case "Batch release (n > 1) and mid-wait thread-terminate! wakeup relay safety"
      (def sem (make-semaphore 0 'batch))
      (def done (make-atomic-fxbox 0))
      (with-nursery
       (lambda (n)
         (for (_ (in-range 16))
           (nursery-spawn n
             (lambda ()
               (semaphore-acquire! sem 5.0)
               (atomic-fxbox-fetch-add! done 1 (memory-order relaxed)))))
         (thread-sleep! 0.02)
         ;; Release 16 permits in 2 batches of 8
         (semaphore-release! sem 8)
         (semaphore-release! sem 8)))
      (check (atomic-fxbox-ref done (memory-order acquire)) => 16)
      (check (semaphore-count sem) => 0)

      ;; Terminate a waiting thread, then verify another waiter still wakes cleanly on single release
      (def sem2 (make-semaphore 0 'term-relay))
      (def w1 (spawn (lambda () (semaphore-acquire! sem2))))
      (def w2 (spawn (lambda () (semaphore-acquire! sem2 3.0) 'w2-ok)))
      (thread-sleep! 0.02)
      (thread-terminate! w1)
      (ignore-errors (thread-join! w1))
      (semaphore-release! sem2)
      (check (thread-join! w2 5.0) => 'w2-ok))))
