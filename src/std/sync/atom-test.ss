;;; -*- Gerbil -*-
;;; :std/misc/atom test

(import :std/list/list
        :std/iter
        :std/test
        :std/sync/atom)
(export atom-test)

(def atom-test
  (test-suite  "test :std/misc/atom"
    (test-case "test concurrent swap!"
      (def a (atom 0))
      (def workers (for/collect (i (in-range 100)) (spawn atom-swap! a 1+)))
      (for-each thread-join! workers)
      (check-equal? (atom-deref a) 100))
    (test-case "simple changes"
      (def a (atom 3))
      (check-equal? (atom-swap! a (cut * 2 <>)) 6)
      (check-equal? (values->list (atom-swap-values! a (cut * 2 <>))) [6 12])
      (check-equal? (atom-increment! a) 13)
      (check-equal? (atom-increment! a 3) 16)
      (check-equal? (atom-reset! a 23) 23)
      (check-equal? (atom-reset-values! a 42) (values 23 42))
      (check-equal? (atom-compare-and-set! a 42 23) #t)
      (check-equal? (atom-deref a) 23)
      (check-equal? (atom-compare-and-set! a 42 24) #f)
      (check-equal? (atom-deref a) 23)
      (def transitions [])
      (atom-add-watch! a 'record-transitions
                       (lambda (_k _a old new) (push! [new old] transitions)))
      (check-equal? (atom-swap! a (cut + 2 <>)) 25)
      (check-equal? (atom-swap! a (cut + 2 <>)) 27)
      (atom-remove-watch! a 'record-transitions)
      (check-equal? (atom-swap! a (cut + 2 <>)) 29)
      (check-equal? transitions [[27 25][25 23]])
      (def my-counter (AtomicCounter))
      (check-equal? (increment-atomic-counter! my-counter) 0)
      (check-equal? (increment-atomic-counter! my-counter) 1)
      (check-equal? (increment-atomic-counter! my-counter 4) 2)
      (check-equal? (increment-atomic-counter! my-counter) 6)
      (check-equal? (increment-atomic-counter! my-counter -1) 7)
      (def other-counter (AtomicCounter 42))
      (check-equal? (increment-atomic-counter! other-counter 3) 42)
      (check-equal? (increment-atomic-counter! other-counter) 45)
      (check-equal? (increment-atomic-counter-by-1! other-counter) 46))

    (test-case "SMP all-core lock-free Atom CAS, swap!, increment!, watch transition, and AtomicCounter"
      (let* ((w (max 4 (##current-vm-processor-count)))
             (iters 2500)
             (a (atom 0))
             (cnt (AtomicCounter 0))
             (cas-wins (AtomicCounter 0)))
        ;; 1. All-core lock-free atom-increment! + atom-swap! + AtomicCounter conservation
        (let ((ts
               (for/collect (tid (in-range w))
                 (spawn
                  (lambda ()
                    (let lp ((i 0))
                      (when (fx< i iters)
                        (if (fx= (fxand i 1) 0)
                          (atom-increment! a 1)
                          (atom-swap! a (lambda (x) (fx+ x 1))))
                        (increment-atomic-counter-by-1! cnt)
                        (lp (fx+ i 1)))))))))
          (for-each thread-join! ts)
          (check-equal? (atom-deref a) (* w iters))
          (check-equal? (atomic-counter-ref cnt) (* w iters)))

        ;; 2. All-core racing compare-and-set! (strictly 1 winner per round across 500 rounds)
        (let ((race (atom 0)))
          (let ((ts
                 (for/collect (tid (in-range w))
                   (spawn
                    (lambda ()
                      (let lp ((r 0))
                        (when (fx< r 500)
                          (when (atom-compare-and-set! race r (fx+ r 1))
                            (increment-atomic-counter-by-1! cas-wins))
                          ;; Spin until someone advances round r
                          (let wait ()
                            (when (fx<= (atom-deref race) r)
                              (thread-yield!)
                              (wait)))
                          (lp (fx+ r 1)))))))))
            (for-each thread-join! ts)
            (check-equal? (atom-deref race) 500)
            (check-equal? (atomic-counter-ref cas-wins) 500)))

        ;; 3. Validator + watcher hot-attach/detach transitions under concurrency
        (let ((wa (atom 0))
              (watch-calls (AtomicCounter 0)))
          (atom-add-watch! wa 'w1 (lambda (_k _a _o _n) (increment-atomic-counter-by-1! watch-calls)))
          (atom-validator-set! wa (lambda (v) (and (fixnum? v) (fx>= v 0))))
          (check-exception (atom-reset! wa -1) true)
          (check-equal? (atom-deref wa) 0)
          (let ((ts
                 (for/collect (_ (in-range w))
                   (spawn
                    (lambda ()
                      (let lp ((i 0))
                        (when (fx< i 200)
                          (atom-increment! wa 1)
                          (lp (fx+ i 1)))))))))
            (for-each thread-join! ts)
            (check-equal? (atom-deref wa) (* w 200))
            (check-equal? (atomic-counter-ref watch-calls) (* w 200)))
          (atom-remove-watch! wa 'w1)
          (atom-validator-set! wa #f)
          ;; Back on lock-free fast path
          (check-equal? (values->list (atom-reset-values! wa 999)) [(* w 200) 999])
          (check-equal? (atom-deref wa) 999))

        ;; 4. Multi-arg swap! and concurrent lazy-sync initialization race
        (let ((ma (atom 10)))
          ;; Removing watch from fresh atom without sync is a clean no-op
          (atom-remove-watch! ma 'nonexistent)
          (check-equal? (atom-swap! ma + 1 2 3) 16)
          (check-equal? (atom-deref ma) 16))
        (let ((la (atom 0))
              (seen (AtomicCounter 0)))
          (let ((ts
                 (for/collect (tid (in-range w))
                   (spawn
                    (lambda ()
                      (if (fx< tid (fxquotient w 2))
                        (begin
                          (atom-add-watch! la tid (lambda (_k _a _o _n) (increment-atomic-counter-by-1! seen)))
                          (let lp ((i 0))
                            (when (fx< i 100)
                              (atom-swap! la + 1 0)
                              (lp (fx+ i 1))))
                          (atom-remove-watch! la tid))
                        (let lp ((i 0))
                          (when (fx< i 100)
                            (atom-increment! la 1)
                            (lp (fx+ i 1))))))))))
            (for-each thread-join! ts)
            (check-equal? (atom-deref la) (* w 100))
            (check-equal? (fx> (atomic-counter-ref seen) 0) #t)))))))
