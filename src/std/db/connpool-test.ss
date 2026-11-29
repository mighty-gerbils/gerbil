;;; -*- Gerbil -*-
;;; © vyzo
;;; :std/db/connpool test
(import :std/error
        :std/interface
        :std/iter
        :std/sync/atomic
        :std/sync/completion
        :std/test
        ./connpool
        ./interface)
(export connpool-test)

(defstruct TestConnection
  ((id          :- :fixnum)
   (close-count :- :fixnum))
  transparent: #t
  final: #t)

(implement Driver TestConnection
  (prepare
   (lambda (self sql)
     (error "test driver does not prepare statements")))
  (close
   (lambda (self)
     (set! self.close-count (fx1+ self.close-count)))))

(defstruct TestConnectionFactory
  ((count :- :fixnum))
  transparent: #t
  final: #t)

(def (test-connection-connect (factory : TestConnectionFactory))
  => Driver
  (set! factory.count (fx1+ factory.count))
  (Driver (TestConnection factory.count 0)))

(def (test-connection-closed? (conn : Driver))
  => :boolean
  (fxpositive?
   (TestConnection-close-count
    (:- (&interface-instance-object conn) TestConnection))))

(def connpool-test
  (test-suite "test :std/db/connpool"
    (test-case "reuse returned connections"
      (def reuse-factory (TestConnectionFactory 0))
      (def reuse-pool
        (make-connection-pool
         (lambda () (test-connection-connect reuse-factory))
         2))
      (check (ConnectionPool? reuse-pool) => #t)
      (def reuse-first (connection-pool-get reuse-pool))
      (check (Driver? reuse-first) => #t)
      (check (TestConnectionFactory-count reuse-factory) => 1)
      (connection-pool-put reuse-pool reuse-first)
      (def reuse-second (connection-pool-get reuse-pool))
      (check (eq? reuse-first reuse-second) => #t)
      (check (TestConnectionFactory-count reuse-factory) => 1)
      (connection-pool-put reuse-pool reuse-second)
      (connection-pool-close reuse-pool)
      (check (test-connection-closed? reuse-first) => #t))

    (test-case "timeout at capacity"
      (def timeout-factory (TestConnectionFactory 0))
      (def timeout-pool
        (make-connection-pool
         (lambda () (test-connection-connect timeout-factory))
         1))
      (def timeout-conn (connection-pool-get timeout-pool))
      (check-exception (connection-pool-get timeout-pool 0) Timeout?)
      (connection-pool-put timeout-pool timeout-conn)
      (connection-pool-close timeout-pool))

    (test-case "release discards a connection"
      (def release-factory (TestConnectionFactory 0))
      (def release-pool
        (make-connection-pool
         (lambda () (test-connection-connect release-factory))
         1))
      (def released-conn (connection-pool-get release-pool))
      (connection-pool-release release-pool released-conn)
      (check (test-connection-closed? released-conn) => #t)
      (def replacement-conn (connection-pool-get release-pool))
      (check (eq? released-conn replacement-conn) => #f)
      (check (TestConnectionFactory-count release-factory) => 2)
      (connection-pool-put release-pool replacement-conn)
      (connection-pool-close release-pool))

    (test-case "close closes idle and checked-out connections"
      (def close-factory (TestConnectionFactory 0))
      (def close-pool
        (make-connection-pool
         (lambda () (test-connection-connect close-factory))
         2))
      (def idle (connection-pool-get close-pool))
      (def checked-out (connection-pool-get close-pool))
      (connection-pool-put close-pool idle)
      (connection-pool-close close-pool)
      (check (test-connection-closed? idle) => #t)
      (check (test-connection-closed? checked-out) => #t)
      (connection-pool-put close-pool checked-out)
      (check-exception (connection-pool-get close-pool) io-closed-error?))

    (test-case "SMP parallel connect executes outside pool mutex"
      (def active (make-atomic-fxbox 0))
      (def max-seen (make-atomic-fxbox 0))
      (def next-id (make-atomic-fxbox 0))
      (def gate (make-completion 'connect-gate))
      (def pool
        (make-connection-pool
         (lambda ()
           (let ((cur (fx+ 1 (atomic-fxbox-fetch-add! active 1 (memory-order acquire-release)))))
             ;; Track peak concurrent in-flight connect calls
             (let loop ()
               (let ((m (atomic-fxbox-ref max-seen (memory-order acquire))))
                 (when (and (fx> cur m)
                            (not (fx= (atomic-fxbox-compare-and-swap! max-seen m cur (memory-order acquire-release)) m)))
                   (loop))))
             (when (fx>= cur 4)
               (completion-try-post! gate #t))
             (completion-wait! gate 5.0)
             (atomic-fxbox-fetch-sub! active 1 (memory-order acquire-release))
             (Driver (TestConnection (atomic-fxbox-fetch-add! next-id 1 (memory-order relaxed)) 0))))
         8))
      ;; If connect held cp.mx, all 4 threads would deadlock waiting for cur >= 4!
      (def workers
        (for/collect (_ (in-range 4))
          (spawn (lambda ()
                   (let ((c (connection-pool-get pool 5.0)))
                     (connection-pool-put pool c)
                     c)))))
      (def conns (map thread-join! workers))
      (check (fx>= (atomic-fxbox-ref max-seen (memory-order acquire)) 4) => #t)
      (check (length conns) => 4)
      (connection-pool-close pool)
      (for-each (lambda (c) (check (test-connection-closed? c) => #t)) conns))

    (test-case "SMP max capacity enforcement, failed connect release, and concurrent close"
      (def attempts (make-atomic-fxbox 0))
      (def created (make-atomic-fxbox 0))
      (def live (make-atomic-fxbox 0))
      (def max-live (make-atomic-fxbox 0))
      ;; First 2 connect calls fail; subsequent ones succeed, strictly bounded by max=3
      (def cap-pool
        (make-connection-pool
         (lambda ()
           (let ((n (atomic-fxbox-fetch-add! attempts 1 (memory-order acquire-release))))
             (when (fx< n 2)
               (error "transient-connect-failure"))
             (let ((id (fx+ 1 (atomic-fxbox-fetch-add! created 1 (memory-order acquire-release)))))
               (Driver (TestConnection id 0)))))
         3))
      (check-exception (connection-pool-get cap-pool) true)
      (check-exception (connection-pool-get cap-pool) true)
      ;; 12 concurrent threads hammering 3-slot pool 50 times each (600 checkouts)
      (def ts
        (for/collect (_ (in-range 12))
          (spawn
           (lambda ()
             (for (_ (in-range 50))
               (let* ((c (connection-pool-get cap-pool 5.0))
                      (cur (fx+ 1 (atomic-fxbox-fetch-add! live 1 (memory-order acquire-release)))))
                 (let loop ()
                   (let ((m (atomic-fxbox-ref max-live (memory-order acquire))))
                     (when (and (fx> cur m)
                                (not (fx= (atomic-fxbox-compare-and-swap! max-live m cur (memory-order acquire-release)) m)))
                       (loop))))
                 (thread-yield!)
                 (atomic-fxbox-fetch-sub! live 1 (memory-order acquire-release))
                 (connection-pool-put cap-pool c)))))))
      (for-each thread-join! ts)
      (check (fx<= (atomic-fxbox-ref created (memory-order acquire)) 3) => #t)
      (check (fx<= (atomic-fxbox-ref max-live (memory-order acquire)) 3) => #t)
      (connection-pool-close cap-pool)

      ;; Concurrent close while a slow connect is in-flight must close the late connection
      ;; and raise io-closed-error? to the connecting thread.
      (def entered (make-completion 'entered))
      (def resume-connect (make-completion 'resume))
      (def late-conn-box (vector #f))
      (def race-pool
        (make-connection-pool
         (lambda ()
           (completion-post! entered #t)
           (completion-wait! resume-connect 5.0)
           (let ((c (Driver (TestConnection 99 0))))
             (vector-set! late-conn-box 0 c)
             c))
         2))
      (def t-connect
        (spawn (lambda ()
                 (with-catch
                  (lambda (e) e)
                  (lambda () (connection-pool-get race-pool))))))
      (completion-wait! entered 5.0)
      (connection-pool-close race-pool)
      (completion-post! resume-connect #t)
      (def race-res (thread-join! t-connect))
      (check (io-closed-error? race-res) => #t)
      (check (test-connection-closed? (vector-ref late-conn-box 0)) => #t))

    (test-case "Property: dynamic oversubscribed randomized state-machine fuzzing (capacity, exclusivity, zero leak)"
      ;; Dynamic sizing from active VM processors (`-:pN`), falling back to official
      ;; `GERBIL_BUILD_CORES` on a single-VP VM, with a 4-core CI floor and 2x oversubscription
      ;; (4-core CI -> 8w, 12-core -> 24w, 32-core -> 64w).
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (pcount (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* pcount 2))
             (caps (list 1 2 (max 4 (fxquotient pcount 2)) pcount))
             (next-rand (lambda (st) (fxand (fx+ (fx* (fxand st #xfffffff) 1103515245) 12345) #xfffffff))))
        (for-each
         (lambda (cap)
           (let* ((created-list-mx (make-mutex 'prop-created))
                  (all-conns '())
                  (live (make-atomic-fxbox 0))
                  (max-live (make-atomic-fxbox 0))
                  (double-checkout (make-atomic-fxbox 0))
                  (connect-seq (make-atomic-fxbox 0))
                  ;; Track per-connection in-use flag via atomic fxbox table
                  (in-use-tbl (make-hash-table-eq))
                  (pool
                   (make-connection-pool
                    (lambda ()
                      (let ((seq (atomic-fxbox-fetch-add! connect-seq 1 (memory-order acquire-release))))
                        ;; 15% transient connect failures + brief yield to maximize parallel connect overlap
                        (when (fx= (fxmodulo seq 7) 1)
                          (thread-yield!)
                          (error "prop-transient-connect-fail"))
                        (when (fx= (fxmodulo seq 3) 0)
                          (thread-yield!))
                        (let ((c (Driver (TestConnection seq 0))))
                          (mutex-lock! created-list-mx)
                          (set! all-conns (cons c all-conns))
                          (hash-put! in-use-tbl c (make-atomic-fxbox 0))
                          (mutex-unlock! created-list-mx)
                          c)))
                    cap))
                  (workers
                   (for/collect (wid (in-range nworkers))
                     (let ((id wid))
                       (spawn
                        (lambda ()
                          (let loop ((step 0) (rng (fx+ 9876543 (fx* id 1009) (fx* cap 31))))
                            (when (fx< step 25)
                              (let* ((r1 (next-rand rng))
                                     (use-short-to? (fx= (fxmodulo r1 5) 0))
                                     (r2 (next-rand r1))
                                     (release? (fx= (fxmodulo r2 4) 0)))
                                (with-catch
                                 (lambda (e)
                                   (unless (or (Timeout? e)
                                               (io-closed-error? e)
                                               (and (Error? e) (equal? (error-message e) "prop-transient-connect-fail")))
                                     (raise e)))
                                 (lambda ()
                                   (let ((c (connection-pool-get pool (if use-short-to? 0.002 5.0))))
                                     (unwind-protect
                                       (begin
                                         ;; Assert exclusive ownership of this Driver
                                         (mutex-lock! created-list-mx)
                                         (let ((flag (hash-ref in-use-tbl c)))
                                           (mutex-unlock! created-list-mx)
                                           (unless (fx= (atomic-fxbox-compare-and-swap! flag 0 1 (memory-order acquire-release)) 0)
                                             (atomic-fxbox-fetch-add! double-checkout 1 (memory-order relaxed))))
                                         ;; Track peak concurrent live checkouts
                                         (let ((cur (fx+ 1 (atomic-fxbox-fetch-add! live 1 (memory-order acquire-release)))))
                                           (let upd ()
                                             (let ((m (atomic-fxbox-ref max-live (memory-order acquire))))
                                               (when (and (fx> cur m)
                                                          (not (fx= (atomic-fxbox-compare-and-swap! max-live m cur (memory-order acquire-release)) m)))
                                                 (upd)))))
                                         (when (fx= (fxand r2 1) 0) (thread-yield!)))
                                       (begin
                                         (atomic-fxbox-fetch-sub! live 1 (memory-order acquire-release))
                                         (mutex-lock! created-list-mx)
                                         (let ((flag (hash-ref in-use-tbl c)))
                                           (mutex-unlock! created-list-mx)
                                           (atomic-fxbox-set! flag 0 (memory-order release)))
                                         (if release?
                                           (connection-pool-release pool c)
                                           (connection-pool-put pool c)))))))
                                (loop (fx+ step 1) r2))))))))))
             (for-each (lambda (t) (thread-join! t 30.0)) workers)
             (connection-pool-close pool)
             (check (atomic-fxbox-ref double-checkout (memory-order acquire)) => 0)
             (check (fx<= (atomic-fxbox-ref max-live (memory-order acquire)) cap) => #t)
             ;; Every single created connection must be closed after connection-pool-close (zero leak!)
             (for-each (lambda (c) (check (test-connection-closed? c) => #t)) all-conns)
             (check-exception (connection-pool-get pool) io-closed-error?)))
         caps)
        ;; Dedicated deterministic async-abort forwarding & mid-connect pending-recovery checks
        ;; 1. Parked / freshly-woken waiter abort-forwarding storm (no stranded sibling waiters)
        (let* ((cap 2)
               (f (TestConnectionFactory 0))
               (pool (make-connection-pool (cut test-connection-connect f) cap))
               (held1 (connection-pool-get pool))
               (held2 (connection-pool-get pool))
               (kill-n pcount)
               (surv-n pcount)
               (waiters
                (for/collect (_ (in-range (fx+ kill-n surv-n)))
                  (spawn (lambda ()
                           (with-catch (lambda (_) 'aborted)
                             (lambda ()
                               (let ((c (connection-pool-get pool 10.0)))
                                 (connection-pool-put pool c)
                                 'ok))))))))
          ;; Wait until all kill-n + surv-n waiters have actually registered on cp.cv
          ;; (even under heavy host CPU load) before firing async aborts and returning held conns.
          (let ((target (fx+ kill-n surv-n))
                (dl (+ (##current-time-point) 5.0)))
            (let wait-parked ()
              (let ((w (using (p pool :- ConnectionPool)
                         (mutex-lock! p.mx)
                         (let ((n p.waiters))
                           (mutex-unlock! p.mx)
                           n))))
                (when (and (fx< w target) (< (##current-time-point) dl))
                  (thread-sleep! 0.002)
                  (wait-parked)))))
          ;; Abort kill-n waiters asynchronously right as held connections are returned
          (let lp ((k 0) (ws waiters))
            (when (fx< k kill-n)
              (ignore-errors (##thread-intr! (car ws) #t (lambda () (raise 'aborted))))
              (lp (fx+ k 1) (cdr ws))))
          (connection-pool-put pool held1)
          (connection-pool-put pool held2)
          (for-each (lambda (t) (ignore-errors (thread-join! t 5.0)))
                    (take waiters kill-n))
          (for-each (lambda (t) (check (thread-join! t 10.0 'hung) => 'ok))
                    (list-tail waiters kill-n))
          (connection-pool-close pool))
        ;; 2. Mid-connect async abort pending-slot recovery (zero leaked pending slots or conns)
        (let* ((cap pcount)
               (entered (make-atomic-fxbox 0))
               (all-entered (make-completion 'cp-abort-entered))
               (release-gate (make-completion 'cp-abort-release))
               (created-mx (make-mutex 'cp-abort-created))
               (created '())
               (seq (make-atomic-fxbox 0))
               (pool (make-connection-pool
                      (lambda ()
                        (let ((id (atomic-fxbox-fetch-add! seq 1 (memory-order acquire-release))))
                          (when (fx= (fx+ 1 (atomic-fxbox-fetch-add! entered 1 (memory-order acquire-release))) cap)
                            (completion-try-post! all-entered #t))
                          (completion-wait! release-gate 10.0)
                          (let ((c (Driver (TestConnection id 0))))
                            (mutex-lock! created-mx)
                            (unwind-protect
                              (set! created (cons c created))
                              (mutex-unlock! created-mx))
                            c)))
                      cap))
               (half (fxquotient cap 2))
               (callers
                (for/collect (idx (in-range cap))
                  (spawn (lambda ()
                           (with-catch (lambda (_) 'aborted)
                             (lambda ()
                               (let ((c (connection-pool-get pool 10.0)))
                                 (connection-pool-put pool c)
                                 'ok))))))))
          (completion-wait! all-entered 5.0)
          ;; Asynchronously abort half the callers while parked mid-connect on release-gate,
          ;; and wait for aborted callers to unwind before releasing survivors so no victim
          ;; can acquire after release and get interrupted between get and put.
          (let lp ((k 0) (cs callers))
            (when (fx< k half)
              (ignore-errors (##thread-intr! (car cs) #t (lambda () (raise 'aborted))))
              (lp (fx+ k 1) (cdr cs))))
          (let lp ((k 0) (cs callers))
            (when (fx< k half)
              (ignore-errors (thread-join! (car cs) 5.0))
              (lp (fx+ k 1) (cdr cs))))
          (completion-post! release-gate #t)
          (for-each (lambda (t) (check (thread-join! t 10.0 'hung) => 'ok))
                    (list-tail callers half))
          ;; All cap slots must now be cleanly available!
          (let ((fresh (for/collect (_ (in-range cap))
                         (connection-pool-get pool 5.0))))
            (check (length fresh) => cap)
            (for-each (lambda (c) (connection-pool-put pool c)) fresh))
          (connection-pool-close pool)
          (for-each (lambda (c) (check (test-connection-closed? c) => #t)) created))))))
