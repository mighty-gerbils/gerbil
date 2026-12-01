;;; -*- Gerbil -*-
;;; © vyzo
;;; :std/misc/barrier test

(import :std/test
        :std/iter
        :std/sync/atomic
        ./barrier)
(export barrier-test)

(def barrier-test
  (test-suite "test :std/misc/barrier"
    (test-case "test barrier wait"
      (def b (make-barrier 2))
      (def thr1 (spawn barrier-post! b))
      (def thr2 (spawn barrier-post! b))
      (check (barrier-wait! b) => (void)))
    (test-case "test barrier error"
      (def b (make-barrier 2))
      (def thr (spawn barrier-error! b 'fail))
      (check-exception (barrier-wait! b) (cut eq? <> 'fail)))
    (test-case "test barrier false error"
      (def b (make-barrier 2))
      (barrier-error! b #f)
      (barrier-error! b 'second)
      (check-exception (barrier-wait! b) not))
    (test-case "SMP all-core barrier synchronization & concurrent post/error race"
      (def n (max 4 (##current-vm-processor-count)))
      ;; 1. 20 rounds of all-core barrier-post! + barrier-wait! + post-trip fast-path wait
      (for (_ (in-range 20))
        (let ((b (make-barrier n))
              (arrived (make-atomic-fxbox 0)))
          (let ((ts (for/collect (_ (in-range n))
                      (spawn (lambda ()
                               (atomic-fxbox-fetch-add! arrived 1 (memory-order acquire-release))
                               (barrier-post! b)
                               (barrier-wait! b))))))
            (for-each thread-join! ts)
            (check (atomic-fxbox-ref arrived (memory-order acquire)) => n)
            ;; Post-trip zero-mutex fast-path must return immediately
            (check (barrier-wait! b) => (void)))))
      ;; 2. Concurrent barrier-post! racing against barrier-error! across all cores
      (for (_ (in-range 20))
        (let* ((b (make-barrier n))
               (waiters
                (for/collect (_ (in-range n))
                  (spawn (lambda ()
                           (with-catch
                            (lambda (e) (if (eq? e 'race-err) 'err 'other))
                            (lambda () (barrier-wait! b) 'ok))))))
               (posters
                (for/collect (i (in-range n))
                  (spawn (lambda ()
                           (if (fx= i 0)
                             (barrier-error! b 'race-err)
                             (barrier-post! b)))))))
          (for-each thread-join! posters)
          (let ((outcomes (map thread-join! waiters)))
            (for-each (lambda (o)
                        (check (or (eq? o 'ok) (eq? o 'err)) => #t))
                      outcomes)))))

    (test-case "Property: lazy-sync uncontended trip & async-abort waiter cleanup"
      ;; Dynamic sizing from active VM processors (`-:pN`), falling back to official
      ;; `GERBIL_BUILD_CORES` on a single-VP VM, with a 4-core CI floor and 2x oversubscription.
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (pcount (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nwait (fx* pcount 2))
             (kill-n (fxquotient nwait 2)))
        ;; 1. Uncontended trip never allocates lazy sync pair
        (let ((b0 (make-barrier 2)))
          (barrier-post! b0)
          (barrier-post! b0)
          (check (barrier-wait! b0) => (void))
          (check (using (b0 :- Barrier) b0.sync) => #f))
        ;; 2. Async-aborting half of parked waiters must clean waiters cleanly & wake survivors
        (for (_ (in-range 6))
          (let* ((b (make-barrier 2))
                 (waiters
                  (for/collect (_ (in-range nwait))
                    (spawn (lambda ()
                             (with-catch (lambda (_) 'aborted)
                               (lambda () (barrier-wait! b) 'ok)))))))
            (thread-sleep! 0.005)
            (let lp ((k 0) (ws waiters))
              (when (fx< k kill-n)
                (with-catch void (lambda () (##thread-intr! (car ws) #t (lambda () (raise 'aborted)))))
                (lp (fx+ k 1) (cdr ws))))
            (barrier-post! b)
            (barrier-post! b)
            (let lp ((k 0) (ws waiters))
              (when (fx< k kill-n)
                (with-catch void (lambda () (thread-join! (car ws) 5.0)))
                (lp (fx+ k 1) (cdr ws))))
            (for-each (lambda (t) (check (thread-join! t 5.0 'hung) => 'ok))
                      (list-tail waiters kill-n))
            (check (using (b :- Barrier) b.waiters) => 0)))))))
