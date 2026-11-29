;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; SpinLock mutual exclusion, STW-GC safepoint & async-abort tests
(import :std/error
        :std/iter
        :std/test
        :std/sync/atomic
        :gerbil/runtime/util
        ./spinlock)
(export spinlock-test)

(def (smp-core-count)
  (let* ((vm-cores (##current-vm-processor-count))
         (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                        (let ((v (and s (string->number s))))
                          (if (and (fixnum? v) (fx> v 0)) v 0)))))
    (max 4 (if (fx> vm-cores 1) vm-cores build-cores))))

(def spinlock-test
  (test-suite "test :std/sync/spinlock"
    (test-case "basic mutual exclusion and body exception unwind"
      (let ((lk (SpinLock))
            (n 0))
        (check (do-with-spin-lock lk
                 (set! n (fx+ n 1))
                 n)
               => 1)
        (check-exception
         (do-with-spin-lock lk
           (set! n (fx+ n 1))
           (error "spinlock body failure"))
         Error?)
        ;; Lock must have been released cleanly on exception
        (check (do-with-spin-lock lk
                 (set! n (fx+ n 1))
                 n)
               => 3)))

    (test-case "recursive deadlock and abandoned-owner detection"
      (let ((lk (SpinLock 4)))
        (check-exception
         (do-with-spin-lock lk
           (spin-lock! lk))
         deadlock-exception?)
        ;; Ensure lock was released by outer do-with-spin-lock on deadlock exception
        (check (do-with-spin-lock lk 'recovered) => 'recovered))
      (let ((lk (SpinLock 4)))
        (let ((t (spawn (lambda () (spin-lock! lk) 'leaked))))
          (check (thread-join! t 5.0) => 'leaked)
          (check-exception (spin-lock! lk) abandoned-mutex-exception?))))

    (test-case "Property: dynamic 2x oversubscribed STW-GC allocation inside do-with-spin-lock"
      ;; Regression test for STW-GC AB-BA deadlock: holders allocate heavily inside
      ;; `do-with-spin-lock` while 2x-oversubscribed peer VPs spin for the same lock.
      (let* ((pcount (smp-core-count))
             (nworkers (fx* pcount 2))
             (iters 80)
             (lk (SpinLock 8))
             (active (make-atomic-fxbox 0))
             (violations (make-atomic-fxbox 0))
             (counter 0)
             (sink #f)
             (workers
              (for/collect (wid (in-range nworkers))
                (spawn
                 (lambda ()
                   (let lp ((i 0))
                     (when (fx< i iters)
                       (do-with-spin-lock lk
                         (let ((a (fx+ 1 (atomic-fxbox-fetch-add! active 1 (memory-order acquire-release)))))
                           (when (fx> a 1)
                             (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed)))
                           ;; Trigger real heap allocations and periodic STW-GC under the spinlock
                           (let ((buf (make-u8vector 2048 (fxand (fx+ wid i) #xff)))
                                 (vec (make-vector 64 i)))
                             (set! sink (cons buf vec)))
                           (when (and (fx= wid 0) (fx= (fxmodulo i 20) 0))
                             (##gc))
                           (set! counter (fx+ counter 1))
                           (atomic-fxbox-fetch-sub! active 1 (memory-order acquire-release))))
                       (lp (fx+ i 1))))
                   'ok)))))
        (for-each (lambda (t) (check (thread-join! t 30.0 'hung) => 'ok)) workers)
        (check (atomic-fxbox-ref violations (memory-order acquire)) => 0)
        (check counter => (fx* nworkers iters))
        (check (do-with-spin-lock lk 'clean) => 'clean)))

    (test-case "Property: dynamic 2x oversubscribed async-abort storm never leaks or double-unlocks SpinLock"
      (let* ((pcount (smp-core-count))
             (nworkers (fx* pcount 2))
             (nvictims (fxquotient nworkers 2))
             (lk (SpinLock 6))
             ;; Cleanup-free mutual-exclusion witness (immune to interpreter poll races):
             ;; each holder stamps `self`, does work/allocation, and verifies `witness[0] == self`.
             (witness (vector #f))
             (violations (vector 0))
             (done (make-atomic-fxbox 0))
             (stop (make-atomic-fxbox 0))
             (workers
              (for/collect (wid (in-range nworkers))
                (spawn
                 (lambda ()
                   (let ((self (current-thread))
                         (i 0))
                     (let outer ()
                       (with-catch
                        (lambda (_) (outer))
                        (lambda ()
                          (let lp ()
                            (when (fx< i 200)
                              (let ((cur i))
                                (set! i (fx+ cur 1))
                                (do-with-spin-lock lk
                                  (vector-set! witness 0 self)
                                  (when (fx= (fxand cur 7) 0)
                                    (let ((tmp (make-vector 32 cur)))
                                      (vector-set! tmp 0 wid)))
                                  (unless (eq? (vector-ref witness 0) self)
                                    (__atomic-fx-fetch-add! violations 0 1 0))))
                              (lp))))))
                     (atomic-fxbox-fetch-add! done 1 (memory-order release))
                     'ok)))))
             (attacker
              (spawn
               (lambda ()
                 (let lp ((k 0))
                   (when (and (fx< k 150)
                              (fx= (atomic-fxbox-ref stop (memory-order acquire)) 0))
                     (let ((target (list-ref workers (fxmodulo k nvictims))))
                       (with-catch void
                         (lambda ()
                           (##thread-intr! target #t (lambda () (raise 'spin-aborted))))))
                     (thread-sleep! 0.0002)
                     (lp (fx+ k 1))))
                 'done))))
        (let lp ((idx 0) (ws workers))
          (when (pair? ws)
            (let ((r (with-catch
                      (lambda (e)
                        (if (and (fx< idx nvictims)
                                 (uncaught-exception? e)
                                 (eq? (uncaught-exception-reason e) 'spin-aborted))
                          'aborted
                          (raise e)))
                      (lambda () (thread-join! (car ws) 30.0 'hung)))))
              (if (fx< idx nvictims)
                (check (or (eq? r 'ok) (eq? r 'aborted)) => #t)
                (check r => 'ok)))
            (lp (fx+ idx 1) (cdr ws))))
        (atomic-fxbox-set! stop 1 (memory-order release))
        (check (thread-join! attacker 10.0 'hung) => 'done)
        (check (:- (__atomic-fx-load violations 0 1) :fixnum) => 0)
        (check (fx>= (atomic-fxbox-ref done (memory-order acquire)) (fx- nworkers nvictims)) => #t)
        (check (do-with-spin-lock lk 'post-storm-ok) => 'post-storm-ok)))))
