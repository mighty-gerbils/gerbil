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
      (check (thread-join! w2 5.0) => 'w2-ok))

    (test-case "Property: dynamic oversubscribed permit conservation & async-abort wakeup relay"
      ;; Dynamic sizing from active VM processors (`-:pN`), falling back to official
      ;; `GERBIL_BUILD_CORES` on a single-VP VM, with a 4-core CI floor and 2x oversubscription.
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (pcount (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nwait (fx* pcount 2))
             (kill-n (fxquotient nwait 2))
             (surv-n (fx- nwait kill-n)))
        ;; 1. Async-abort half of parked waiters right as surv-n permits are released.
        ;; Victims use with-semaphore so even a victim that wins a permit right before
        ;; its async interrupt lands returns the permit cleanly without leaking it.
        (for (_ (in-range 6))
          (let* ((sem (make-semaphore 0 'prop-relay))
                 (waiters
                  (for/collect (idx (in-range nwait))
                    (if (fx< idx kill-n)
                      (spawn (lambda ()
                               (with-catch (lambda (_) 'aborted)
                                 (lambda ()
                                   (with-semaphore sem (lambda () 'victim-ok))))))
                      (spawn (lambda ()
                               (with-catch (lambda (_) 'aborted)
                                 (lambda ()
                                   (semaphore-acquire! sem 10.0)
                                   'ok))))))))
            (thread-sleep! 0.005)
            (let lp ((k 0) (ws waiters))
              (when (fx< k kill-n)
                (ignore-errors (##thread-intr! (car ws) #t (lambda () (raise 'aborted))))
                (lp (fx+ k 1) (cdr ws))))
            (for (_ (in-range surv-n))
              (semaphore-release! sem))
            (for-each (lambda (t) (ignore-errors (thread-join! t 5.0)))
                      (take waiters kill-n))
            (for-each (lambda (t) (check (thread-join! t 10.0 'hung) => 'ok))
                      (list-tail waiters kill-n))
            (check (semaphore-count sem) => 0)
            (check (using (sem :- Semaphore) sem.waiters) => 0)))
        ;; 2. Oversubscribed bounded concurrency check with dynamic K = max(2, pcount/2)
        (let* ((k (max 2 (fxquotient pcount 2)))
               (sem (make-semaphore k 'prop-bound))
               (in-flight (make-atomic-fxbox 0))
               (max-seen (make-atomic-fxbox 0))
               (ops (make-atomic-fxbox 0))
               (workers
                (for/collect (_ (in-range nwait))
                  (spawn (lambda ()
                           (for (_ (in-range 50))
                             (with-semaphore sem
                               (lambda ()
                                 (let ((cur (fx+ 1 (atomic-fxbox-fetch-add! in-flight 1 (memory-order acquire-release)))))
                                   (let upd ()
                                     (let ((m (atomic-fxbox-ref max-seen (memory-order acquire))))
                                       (when (and (fx> cur m)
                                                  (not (fx= (atomic-fxbox-compare-and-swap! max-seen m cur (memory-order acquire-release)) m)))
                                         (upd))))
                                   (atomic-fxbox-fetch-add! ops 1 (memory-order relaxed))
                                   (atomic-fxbox-fetch-sub! in-flight 1 (memory-order acquire-release)))))))))))
          (for-each (lambda (t) (thread-join! t 30.0)) workers)
          (check (atomic-fxbox-ref ops (memory-order acquire)) => (fx* nwait 50))
          (check (atomic-fxbox-ref in-flight (memory-order acquire)) => 0)
          (check (fx<= (atomic-fxbox-ref max-seen (memory-order acquire)) k) => #t)
          (check (semaphore-count sem) => k)
          (check (using (sem :- Semaphore) sem.waiters) => 0))))))
