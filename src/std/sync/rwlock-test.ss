;;; -*- Gerbil -*-
;;; © vyzo
;;; read-write lock test
(import :std/test
        :std/iter
        :std/sync/atomic
        :std/sync/threads
        :gerbil/runtime/util
        ./rwlock)
(export rwlock-cooperative-test)

;; Inspect the real lock through its type metadata, without exporting internals.
(def (rwlock-test-state (rw : RWLock))
  => :list
  (unless (mutex-lock! rw.mx 2)
    (error "Timed out inspecting RWLock"))
  (unwind-protect!
    [(rwlock-readers rw) rw.writer rw.writers-waiting]
    (mutex-unlock! rw.mx)))

;; Wait for an exact blocking boundary, not a scheduling delay.
(def (rwlock-test-wait! (worker : :thread)
                        (object : :t))
  => :void
  (let (deadline (+ (time->seconds (current-time)) 2))
    (let loop ()
      (let (state (thread-state worker))
        (cond
         ((and (thread-state-waiting? state)
               (eq? (thread-state-waiting-for state) object))
          (void))
         ((>= (time->seconds (current-time)) deadline)
          (error "Thread did not reach RWLock wait" worker object state))
         (else
          (thread-sleep! .001)
          (loop)))))))

(def (rwlock-test-progress! (rw : RWLock))
  => :void
  (let (worker
        (spawn-thread
         (lambda ()
           [(with-read-lock rw (lambda () 'read))
            (with-write-lock rw (lambda () 'write))])))
    (check (thread-join! worker 2 'timeout) => '(read write))))

(def rwlock-cooperative-test
  (test-suite "RWLock cooperative locking"
    (test-case "readers share the lock and queued writers precede new readers"
      (using (rw (make-rwlock) :- RWLock)
        (let ((writers []) (reader #f) (order []))
          (rwlock-read-lock! rw)
          (unwind-protect
            (begin
              (let (other
                    (spawn-thread
                     (lambda ()
                       (with-read-lock rw (lambda () (rwlock-test-state rw))))))
                (check (thread-join! other 2 'timeout) => [2 #f 0]))
              (check (rwlock-test-state rw) => [1 #f 0])
              (set! writers
                (map (lambda (_)
                       (spawn-thread
                        (lambda ()
                          (with-write-lock rw
                            (lambda ()
                              (set! order (cons 'write order))
                              (rwlock-test-state rw))))))
                     '(1 2)))
              (for-each (cut rwlock-test-wait! <> rw.wcv) writers)
              (check (rwlock-test-state rw) => [1 #f 2])
              (set! reader
                (spawn-thread
                 (lambda ()
                   (with-read-lock rw
                     (lambda ()
                       (set! order (cons 'read order))
                       (rwlock-test-state rw))))))
              (rwlock-test-wait! reader rw.rcv)
              (check (rwlock-test-state rw) => [1 #f 2]))
            (rwlock-read-unlock! rw))
          (let (states (map (lambda (writer) (thread-join! writer 2 'timeout)) writers))
            (for-each (lambda (writer state)
                        (check (car state) => 0)
                        (check-eq? (cadr state) writer))
                      writers states)
            ;; Both writers register once and leave the queue when acquiring.
            (check (map caddr states) ?
                   (lambda (counts)
                     (or (equal? counts '(0 1))
                         (equal? counts '(1 0))))))
          (check (thread-join! reader 2 'timeout) => [1 #f 0])
          (check (reverse order) => '(write write read))
          (check (rwlock-test-state rw) => [0 #f 0])
          (rwlock-test-progress! rw))))

    (test-case "body exceptions unlock before the outer handler and propagate unchanged"
      (for-each
        (lambda (scope)
          (let* ((rw (make-rwlock))
                 (failure [body-error:])
                 (observed #f)
                 (finalized? #f)
                 (worker
                  (spawn-thread
                   (lambda ()
                     (let (handler (current-exception-handler))
                       (with-exception-handler
                        (lambda (e)
                          (set! observed (rwlock-test-state rw))
                          (handler e))
                        (lambda ()
                          (unwind-protect
                            (scope rw (lambda () (raise failure)))
                            (set! finalized? #t)))))))))
            (check-exception (thread-join!/error worker 2) (cut eq? <> failure))
            (check observed => [0 #f 0])
            (check finalized? => #t)
            (rwlock-test-progress! rw)))
        [with-read-lock with-write-lock]))

    (test-case "inverse read scope restores the lock on return and body exception"
      (for-each
        (lambda (fail?)
          (let* ((rw (make-rwlock))
                 (failure [body-error:])
                 (observed #f)
                 (worker
                  (spawn-thread
                   (lambda ()
                     (with-read-lock rw
                       (lambda ()
                         (let (handler (current-exception-handler))
                           (with-exception-handler
                            (lambda (e)
                              (set! observed (rwlock-test-state rw))
                              (handler e))
                            (lambda ()
                              (let (result
                                    (do-with-rwlock rw
                                      (begin
                                        (check (rwlock-test-state rw) => [0 #f 0])
                                        (if fail? (raise failure) 'resume))
                                      rwlock-read-unlock!
                                      rwlock-read-lock!))
                                (set! observed (rwlock-test-state rw))
                                result))))))))))
            (if fail?
              (check-exception (thread-join!/error worker 2) (cut eq? <> failure))
              (check (thread-join! worker 2 'timeout) => 'resume))
            (check observed => [1 #f 0])
            (check (rwlock-test-state rw) => [0 #f 0])
            (rwlock-test-progress! rw)))
        '(#f #t)))

    (test-case "Property: dynamic oversubscribed writer-abort wakeup forwarding & mutual exclusion"
      ;; Dynamic sizing from active VM processors (`-:pN`), falling back to official
      ;; `GERBIL_BUILD_CORES` on a single-VP VM, with a 4-core CI floor and 2x oversubscription.
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (pcount (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nwriters (fx* pcount 2))
             (kill-n (fxquotient nwriters 2))
             (surv-n (fx- nwriters kill-n)))
        ;; 1. Multi-writer async-abort wakeup forwarding (Bug 1A regression)
        (for (_ (in-range 6))
          (using (rw (make-rwlock 'abort-fwd) :- RWLock)
            (let ((w-done (make-atomic-fxbox 0))
                  (r-done (make-atomic-fxbox 0)))
              (rwlock-read-lock! rw)
              (let ((writers
                     (for/collect (_ (in-range nwriters))
                       (spawn (lambda ()
                                (with-catch (lambda (_) 'aborted)
                                  (lambda ()
                                    (with-write-lock rw
                                      (lambda ()
                                        (atomic-fxbox-fetch-add! w-done 1 (memory-order acquire-release))
                                        'w-ok))))))))
                    (readers
                     (for/collect (_ (in-range pcount))
                       (spawn (lambda ()
                                (with-read-lock rw
                                  (lambda ()
                                    (atomic-fxbox-fetch-add! r-done 1 (memory-order acquire-release))
                                    'r-ok)))))))
                (thread-sleep! 0.005)
                ;; Asynchronously abort half the queued writers right as read lock releases
                (let lp ((k 0) (ws writers))
                  (when (fx< k kill-n)
                    (with-catch void (lambda () (##thread-intr! (car ws) #t (lambda () (raise 'aborted)))))
                    (lp (fx+ k 1) (cdr ws))))
                (rwlock-read-unlock! rw)
                (let lp ((k 0) (ws writers))
                  (when (fx< k kill-n)
                    (with-catch void (lambda () (thread-join! (car ws) 10.0)))
                    (lp (fx+ k 1) (cdr ws))))
                (for-each (lambda (t) (check (thread-join! t 10.0 'hung) => 'w-ok))
                          (list-tail writers kill-n))
                (for-each (lambda (t) (check (thread-join! t 10.0 'hung) => 'r-ok))
                          readers)
                (check (fx>= (atomic-fxbox-ref w-done (memory-order acquire)) surv-n) => #t)
                (check (atomic-fxbox-ref r-done (memory-order acquire)) => pcount)
                (check (rwlock-test-state rw) => [0 #f 0])))))
        ;; 2. Oversubscribed reader/writer mutual-exclusion fuzzing
        (let* ((rw (make-rwlock 'prop-mutex))
               (active-r (make-atomic-fxbox 0))
               (active-w (make-atomic-fxbox 0))
               (violations (make-atomic-fxbox 0))
               (shared 0)
               (expected-writes 0)
               (nworkers (fx* pcount 2))
               (workers
                (for/collect (wid (in-range nworkers))
                  (let ((id wid))
                    (spawn
                     (lambda ()
                       (for (step (in-range 40))
                         (if (fx= (fxmodulo (fx+ id step) 5) 0)
                           (with-write-lock rw
                             (lambda ()
                               (let ((w (fx+ 1 (atomic-fxbox-fetch-add! active-w 1 (memory-order acquire-release))))
                                     (r (atomic-fxbox-ref active-r (memory-order acquire))))
                                 (when (or (fx> w 1) (fx> r 0))
                                   (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed)))
                                 (set! shared (fx+ shared 1))
                                 (atomic-fxbox-fetch-sub! active-w 1 (memory-order acquire-release)))))
                           (with-read-lock rw
                             (lambda ()
                               (atomic-fxbox-fetch-add! active-r 1 (memory-order acquire-release))
                               (when (fx> (atomic-fxbox-ref active-w (memory-order acquire)) 0)
                                 (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed)))
                               (atomic-fxbox-fetch-sub! active-r 1 (memory-order acquire-release))))))))))))
          (for-each (lambda (t) (thread-join! t 30.0)) workers)
          (check (atomic-fxbox-ref violations (memory-order acquire)) => 0)
          (check (rwlock-test-state rw) => [0 #f 0])
          (check (fx> shared 0) => #t))
        ;; 3. Oversubscribed do-with-read-lock / do-with-write-lock / inverse do-with-rwlock
        ;;    async-abort storm (models concurrent socket I/O wait + close + cancellation).
        (let* ((rw (make-rwlock 'prop-inverse-abort))
               ;; Cleanup-free mutual-exclusion witnesses (immune to interpreter poll races):
               ;; writers stamp `w-witness[0] = self` and check readers==0; readers stamp
               ;; `r-epoch` and check `rw.writer == #f` before and after inverse release.
               (w-witness (vector #f))
               (violations (vector 0))
               (stop (make-atomic-fxbox 0))
               (nreaders (fx* pcount 2))
               (readers
                (for/collect (rid (in-range nreaders))
                  (spawn
                   (lambda ()
                     (let ((i 0))
                       (let outer ()
                         (with-catch
                          (lambda (_) (outer))
                          (lambda ()
                            (let lp ()
                              (when (fx< i 60)
                                (set! i (fx+ i 1))
                                (do-with-read-lock rw
                                  (using (r rw :- RWLock)
                                    (when r.writer
                                      (__atomic-fx-fetch-add! violations 0 1 0))
                                    (do-with-rwlock rw
                                      (thread-yield!)
                                      rwlock-read-unlock!
                                      rwlock-read-lock!)
                                    (when r.writer
                                      (__atomic-fx-fetch-add! violations 0 1 0))))
                                (lp)))))))
                     'r-done))))
               (writers
                (for/collect (_ (in-range pcount))
                  (spawn
                   (lambda ()
                     (let ((self (current-thread))
                           (i 0))
                       (let outer ()
                         (with-catch
                          (lambda (_) (outer))
                          (lambda ()
                            (let lp ()
                              (when (fx< i 40)
                                (set! i (fx+ i 1))
                                (do-with-write-lock rw
                                  (begin
                                    (vector-set! w-witness 0 self)
                                    (thread-yield!)
                                    (unless (eq? (vector-ref w-witness 0) self)
                                      (__atomic-fx-fetch-add! violations 0 1 0))
                                    (when (not (fx= (rwlock-readers rw) 0))
                                      (__atomic-fx-fetch-add! violations 0 1 0))))
                                (lp)))))))
                     'w-done))))
               (all-threads (append readers writers))
               (ntotal (length all-threads))
               (attacker
                (spawn
                 (lambda ()
                   (let lp ((k 0))
                     (when (and (fx< k 150)
                                (fx= (atomic-fxbox-ref stop (memory-order acquire)) 0))
                       (let ((target (list-ref all-threads (fxmodulo k ntotal))))
                         (with-catch void
                           (lambda ()
                             (##thread-intr! target #t (lambda () (raise 'rw-macro-aborted))))))
                       (thread-sleep! 0.0002)
                       (lp (fx+ k 1))))
                   'att-done))))
          (for-each (lambda (t)
                      (let ((r (with-catch
                                (lambda (e)
                                  (if (and (uncaught-exception? e)
                                           (eq? (uncaught-exception-reason e) 'rw-macro-aborted))
                                    'aborted
                                    (raise e)))
                                (lambda () (thread-join! t 30.0 'hung)))))
                        (check (or (eq? r 'r-done) (eq? r 'aborted)) => #t)))
                    readers)
          (for-each (lambda (t)
                      (let ((r (with-catch
                                (lambda (e)
                                  (if (and (uncaught-exception? e)
                                           (eq? (uncaught-exception-reason e) 'rw-macro-aborted))
                                    'aborted
                                    (raise e)))
                                (lambda () (thread-join! t 30.0 'hung)))))
                        (check (or (eq? r 'w-done) (eq? r 'aborted)) => #t)))
                    writers)
          (atomic-fxbox-set! stop 1 (memory-order release))
          (check (thread-join! attacker 10.0 'hung) => 'att-done)
          (check (:- (__atomic-fx-load violations 0 1) :fixnum) => 0)
          (check (rwlock-test-state rw) => [0 #f 0])
          (rwlock-test-progress! rw))))))

(cond-expand
  ;; this test is quite flaky on CI (it is a race condition after all)
  ;; so it is not enabled by default.
  (enable-rwlock-test
   (import :std/iter
           ./barrier)
   (export rwlock-test)

   (def rwlock-test
     (test-suite "read/write locks"
       (test-case "many readers"
         (let* ((readers 100)
                (threads [])
                (barrier (make-barrier readers))
                (rwlock (make-rwlock))
                (wait-time .1)
                (start (current-time)))
           (for (i (in-range readers))
             (let (thread (spawn-thread (lambda ()
                                          (rwlock-read-lock! rwlock)
                                          (barrier-post! barrier)
                                          ;; wait till everyone has read locked
                                          (barrier-wait! barrier)
                                          (thread-sleep! wait-time)
                                          (rwlock-read-unlock! rwlock))))
               (set! threads (cons thread threads))))
           (for (thread threads)
             (check (thread-join! thread 30) => #!void))
           (let (end (current-time))
             ;; if it successfully parrelized the reader access it must have taken
             ;; at most  wait-time with some fuzz.
             (check (- (time->seconds end) (time->seconds start))
                    ? (lambda (dt) (<= dt (* 1.2 wait-time)))))))
       (test-case "many writers"
         (let* ((writers 100)
                (threads [])
                (barrier (make-barrier writers))
                (rwlock (make-rwlock))
                (wait-time .1)
                (start (current-time)))
           (for (i (in-range writers))
             (let (thread (spawn-thread (lambda ()
                                          (barrier-post! barrier)
                                          ;; wait till everyone has started
                                          (barrier-wait! barrier)
                                          ;; lock
                                          (rwlock-write-lock! rwlock)
                                          ;; wait a little and unlock
                                          (thread-sleep! wait-time)
                                          (rwlock-write-unlock! rwlock))))
               (set! threads (cons thread threads))))
           (for (thread threads)
             (check (thread-join! thread 30) => #!void))
           (let (end (current-time))
             ;; if it successfully serialized the writer access it must have taken
             ;; at least writers * wait-time.
             (check (- (time->seconds end) (time->seconds start))
                    ? (lambda (dt) (>= dt (* writers wait-time)))))))
       (test-case "many readers and one writer"
         (let* ((readers 100)
                (reader-threads [])
                (writer-thread #f)
                (rwlock (make-rwlock))
                (reader-wait-time .1)
                (writer-wait-time .5)
                (start (current-time)))
           ;; spawn half the readers before the writer and the other half after
           (for (i (in-range (/ readers 2)))
             (let (thread (spawn-thread (lambda ()
                                          (rwlock-read-lock! rwlock)
                                          (thread-sleep! reader-wait-time)
                                          (rwlock-read-unlock! rwlock))))
               (set! reader-threads (cons thread reader-threads))))
           (set! writer-thread
             (spawn-thread (lambda ()
                             (rwlock-write-lock! rwlock)
                             (thread-sleep! writer-wait-time)
                             (rwlock-write-unlock! rwlock))))
           (for (i (in-range (/ readers 2)))
             (let (thread (spawn-thread (lambda ()
                                          (rwlock-read-lock! rwlock)
                                          (thread-sleep! reader-wait-time)
                                          (rwlock-read-unlock! rwlock))))
               (set! reader-threads (cons thread reader-threads))))
           ;; wait for the writer
           (check (thread-join! writer-thread 30) => #!void)
           (let (end (current-time))
             ;; it must have taken about reader-wait-time + writer-wait-time (with some fuzz)
             (check (- (time->seconds end) (time->seconds start))
                    ? (lambda (dt) (and (>= dt (+ reader-wait-time writer-wait-time))
                                        <= dt (* 1.2 (+ reader-wait-time writer-wait-time))))))
           ;; wait for the readers
           (for (thread reader-threads)
             (check (thread-join! thread 30) => #!void))
           (let (end (current-time))
             ;; it must have taken at most 2*reader-wait-time + writer-wait-time, with some
             ;; fuzee
             (check (- (time->seconds end) (time->seconds start))
                    ? (lambda (dt) (and (>= dt (+ (* 2 reader-wait-time) writer-wait-time))
                                        <= dt (* 1.2 (+ (* 2 reader-wait-time) writer-wait-time))))))))))))
