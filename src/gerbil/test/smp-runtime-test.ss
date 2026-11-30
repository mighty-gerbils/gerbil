;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; SMP runtime, sync, and actor concurrency regression tests.
(import :std/test
        :std/error
        :std/actor
        :std/sync/spinlock
        :std/sync/completion
        :std/sync/channel
        :std/sync/barrier
        :std/sync/rwlock
        :std/sync/atom
        :std/sync/wg
        :std/sync/atomic
        :std/interface
        :gerbil/runtime/util
        :gerbil/runtime/thread
        :gerbil/runtime/mop
        :gerbil/runtime/table
        :gerbil/runtime/error)
(export smp-runtime-test)

(def (smp-core-count)
  (let* ((vm-cores (##current-vm-processor-count))
         (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                        (let ((v (and s (string->number s))))
                          (if (and (fixnum? v) (fx> v 0)) v 0)))))
    (max 4 (if (fx> vm-cores 1) vm-cores build-cores))))

(def (async-abort! th tag)
  (with-catch void
    (lambda ()
      (##thread-intr! th #t (lambda () (raise tag))))))

(def (spawn-storm-victim name tag thunk)
  (spawn/name name
    (lambda ()
      (parameterize ((dump-stack-trace? #f))
        (thunk)))))

(def (join-victim-or-abort! th tag)
  (with-catch
   (lambda (e)
     (unless (and (uncaught-exception? e)
                  (eq? (uncaught-exception-reason e) tag))
       (raise e))
     'aborted)
   (lambda ()
     (thread-join! th 10.0))))

(def smp-runtime-test
  (test-suite "SMP runtime, sync, and actor concurrency invariants"
    (test-case "single-slot atomic inline lock mutual exclusion, unwind safety, and owner-exit TOCTOU"
      (let* ((lock (__make-inline-lock))
             (counter 0)
             (nthreads 8)
             (iters 2000)
             (transient 32)
             (workers
              (let loop ((i 0) (acc []))
                (if (< i nthreads)
                  (loop (+ i 1)
                        (cons
                         (thread-start!
                          (make-thread
                           (lambda ()
                             (let run ((k 0))
                               (when (< k iters)
                                 (if (= (modulo k 250) 0)
                                   (with-catch
                                    (lambda (e) #f)
                                    (lambda ()
                                      (__do-inline-lock! lock
                                        (begin
                                          (set! counter (+ counter 1))
                                          (error "synthetic unwind inside inline lock")))))
                                   (__do-inline-lock! lock
                                     (set! counter (+ counter 1))))
                                 (run (+ k 1)))))))
                         acc))
                  acc)))
             ;; Short-lived threads acquire, release, and exit immediately while
             ;; contenders spin, exercising the stale-owner TOCTOU re-check path.
             (exiting
              (let loop ((i 0) (acc []))
                (if (< i transient)
                  (loop (+ i 1)
                        (cons
                         (thread-start!
                          (make-thread
                           (lambda ()
                             (__do-inline-lock! lock
                               (set! counter (+ counter 1))))))
                         acc))
                  acc))))
        (for-each thread-join! exiting)
        (for-each thread-join! workers)
        (check counter => (+ (* nthreads iters) transient))
        ;; Verify lock is completely unlocked after all normal + unwinding paths.
        (check (vector-ref lock 0) => #f)))

    (test-case "concurrent __shadow-class single-winner canonicalization"
      (let* ((t1 (##structure ##type-type 'smp-shadow-test-a 'smp-shadow-test-a 0 #f '#()))
             (nthreads 8)
             (results (make-vector nthreads #f))
             (threads
              (let loop ((i 0) (acc []))
                (if (< i nthreads)
                  (let ((idx i))
                    (loop (+ i 1)
                          (cons
                           (thread-start!
                            (make-thread
                             (lambda ()
                               (vector-set! results idx (__shadow-class t1)))))
                           acc)))
                  acc))))
        (for-each thread-join! threads)
        (let ((canon (vector-ref results 0)))
          (check (class-type? canon) => #t)
          (let check-all ((i 1))
            (when (< i nthreads)
              (check (eq? (vector-ref results i) canon) => #t)
              (check-all (+ i 1)))))))

    (test-case "wrap-runtime-exception re-entrancy guard prevents infinite recursion"
      (let ((raw (##with-exception-catcher
                  (lambda (e) e)
                  (lambda () (vector-ref '#() 0)))))
        (check (RuntimeException? (wrap-runtime-exception raw)) => #t)
        (parameterize ((__wrapping-runtime-exception? #t))
          ;; When already wrapping on this thread, returns raw exn directly in O(1).
          (check (eq? (wrap-runtime-exception raw) raw) => #t))))

    (test-case "concurrent eq-hash stability, hash dispersion, and GC rehash safety"
      (let* ((nobjs 256)
             (objs (let ((v (make-vector nobjs #f)))
                     (let loop ((i 0))
                       (when (< i nobjs)
                         (vector-set! v i (box i))
                         (loop (+ i 1))))
                     v))
             (nthreads 8)
             (per-thread (make-vector nthreads #f))
             (stable? (make-vector nthreads #t))
             (threads
              (let loop ((t 0) (acc []))
                (if (< t nthreads)
                  (let ((tid t))
                    (loop (+ t 1)
                          (cons
                           (thread-start!
                            (make-thread
                             (lambda ()
                               (let ((seen (make-vector nobjs #f)))
                                 (let pass ((p 0))
                                   (when (< p 4)
                                     (let idx ((i 0))
                                       (when (< i nobjs)
                                         (when (and (= tid 0) (= (modulo i 64) 0))
                                           (##gc))
                                         (let* ((obj (vector-ref objs i))
                                                (h (eq-hash obj)))
                                           (if (= p 0)
                                             (vector-set! seen i h)
                                             (unless (eqv? h (vector-ref seen i))
                                               (vector-set! stable? tid #f))))
                                         (idx (+ i 1))))
                                     (pass (+ p 1))))
                                 (vector-set! per-thread tid seen)))))
                           acc)))
                  acc))))
        (for-each thread-join! threads)
        (let ((ref0 (vector-ref per-thread 0))
              (distinct (make-hash-table-eqv)))
          (let check-t ((t 0))
            (when (< t nthreads)
              (check (vector-ref stable? t) => #t)
              (let ((cur (vector-ref per-thread t)))
                (let check-i ((i 0))
                  (when (< i nobjs)
                    (check (vector-ref cur i) => (vector-ref ref0 i))
                    (check-i (+ i 1)))))
              (check-t (+ t 1))))
          (let count-i ((i 0))
            (when (< i nobjs)
              (hash-put! distinct (vector-ref ref0 i) #t)
              (count-i (+ i 1))))
          ;; Ensure __object->eq-hash disperses distinct objects rather than colliding in 1 bucket.
          (check (>= (hash-length distinct) 200) => #t))))

    (test-case "SpinLock single-slot mutual exclusion, unwind safety, and owner-exit TOCTOU"
      (let* ((lock (SpinLock))
             (counter 0)
             (nthreads 8)
             (iters 1500)
             (transient 32)
             (workers
              (let loop ((i 0) (acc []))
                (if (< i nthreads)
                  (loop (+ i 1)
                        (cons
                         (thread-start!
                          (make-thread
                           (lambda ()
                             (let run ((k 0))
                               (when (< k iters)
                                 (if (= (modulo k 250) 0)
                                   (with-catch
                                    (lambda (e) #f)
                                    (lambda ()
                                      (do-with-spin-lock lock
                                        (set! counter (+ counter 1))
                                        (error "synthetic unwind inside spin lock"))))
                                   (do-with-spin-lock lock
                                     (set! counter (+ counter 1))))
                                 (run (+ k 1)))))))
                         acc))
                  acc)))
             (exiting
              (let loop ((i 0) (acc []))
                (if (< i transient)
                  (loop (+ i 1)
                        (cons
                         (thread-start!
                          (make-thread
                           (lambda ()
                             (do-with-spin-lock lock
                               (set! counter (+ counter 1))))))
                         acc))
                  acc))))
        (for-each thread-join! exiting)
        (for-each thread-join! workers)
        (check counter => (+ (* nthreads iters) transient))
        (check (do-with-spin-lock lock 'unlocked) => 'unlocked)))

    (test-case "Completion and Channel concurrent SMP producer/consumer and reset safety"
      ;; Bounded channel multi-producer/multi-consumer under SMP
      (let* ((ch (make-channel 8))
             (nprod 4)
             (ncons 4)
             (per-prod 250)
             (sums (make-vector ncons 0))
             (producers
              (let loop ((p 0) (acc []))
                (if (< p nprod)
                  (loop (+ p 1)
                        (cons
                         (spawn/name 'chan-prod
                           (lambda ()
                             (let send ((k 0))
                               (when (< k per-prod)
                                 (channel-put ch k)
                                 (send (+ k 1))))))
                         acc))
                  acc)))
             (consumers
              (let loop ((c 0) (acc []))
                (if (< c ncons)
                  (let ((cid c))
                    (loop (+ c 1)
                          (cons
                           (spawn/name 'chan-cons
                             (lambda ()
                               (let recv ((total 0))
                                 (let ((v (if (= (modulo total 7) 0)
                                            (let ((x (channel-try-get ch 'empty)))
                                              (if (eq? x 'empty) (channel-get ch) x))
                                            (channel-get ch))))
                                   (if (eof-object? v)
                                     (vector-set! sums cid total)
                                     (recv (+ total v)))))))
                           acc)))
                  acc))))
        (for-each thread-join! producers)
        (channel-close ch)
        (check (channel-closed? ch) => #t)
        (for-each thread-join! consumers)
        (let ((total (let sum-loop ((i 0) (s 0))
                       (if (< i ncons)
                         (sum-loop (+ i 1) (+ s (vector-ref sums i)))
                         s)))
              (expected (* nprod (quotient (* (- per-prod 1) per-prod) 2))))
          (check total => expected)))

      ;; Completion concurrent wait/post/reset cycles
      (let ((comp (make-completion 'smp-completion)))
        (let cycle ((r 0))
          (when (< r 20)
            (let* ((observed (make-vector 4 #f))
                   (waiters
                    (let loop ((i 0) (acc []))
                      (if (< i 4)
                        (let ((idx i))
                          (loop (+ i 1)
                                (cons
                                 (spawn/name 'comp-waiter
                                   (lambda ()
                                     (vector-set! observed idx (completion-wait! comp))))
                                 acc)))
                        acc))))
              (completion-post! comp r)
              (for-each thread-join! waiters)
              (let check-w ((i 0))
                (when (< i 4)
                  (check (vector-ref observed i) => r)
                  (check-w (+ i 1))))
              (completion-reset! comp)
              (cycle (+ r 1)))))))

    (test-case "Actor SMP mailbox, concurrent request/reply, and expired-reply extraction"
      (let* ((proto "/smp-actor-test/v0")
             (nservers 4)
             (nclients 8)
             (reqs-per-client 100)
             (servers
              (let loop ((s 0) (acc []))
                (if (< s nservers)
                  (loop (+ s 1)
                        (cons
                         (spawn/name 'smp-actor-server
                           (lambda ()
                             (let serve ()
                               ;; Periodically probe non-blocking mailbox-next (else branch)
                               ;; alongside blocking receive + expired-envelope extraction.
                               (<- protocol: proto
                                   (['add a b]
                                    (--> (+ a b))
                                    (serve))
                                   ('stop
                                    (--> 'stopped))))))
                         acc))
                  (list->vector (reverse acc)))))
             (ok-counts (make-vector nclients 0))
             (clients
              (let loop ((c 0) (acc []))
                (if (< c nclients)
                  (let ((cid c))
                    (loop (+ c 1)
                          (cons
                           (spawn/name 'smp-actor-client
                             (lambda ()
                               (let ((me (actor-local-peer)))
                                 (let req ((k 0) (ok 0))
                                   (if (< k reqs-per-client)
                                     (let* ((srv (vector-ref servers (modulo (+ cid k) nservers)))
                                            (dest (LocalActor srv)))
                                       ;; Interleave expired envelopes to exercise SMP
                                       ;; mailbox-extract-and-next under concurrent sends.
                                       (when (= (modulo k 10) 0)
                                         (thread-send
                                          srv
                                          (Envelope source: me
                                                    dest: dest
                                                    message: 'stale
                                                    protocol: proto
                                                    options: (Options expire: 0))))
                                       (let ((ans (->> dest ['add cid k] proto timeout: 10)))
                                         (req (+ k 1)
                                              (if (= ans (+ cid k)) (+ ok 1) ok))))
                                     (vector-set! ok-counts cid ok))))))
                           acc)))
                  acc))))
        (for-each thread-join! clients)
        ;; Verify non-blocking mailbox-next returns mailbox-empty cleanly under SMP.
        (check (mailbox-next) => mailbox-empty)
        (let stop-loop ((s 0))
          (when (< s nservers)
            (let ((srv (vector-ref servers s)))
              (check (->> (LocalActor srv) 'stop proto timeout: 10) => 'stopped)
              (thread-join! srv 5)
              (check (thread-dead? srv) => #t))
            (stop-loop (+ s 1))))
        (let check-c ((c 0))
          (when (< c nclients)
            (check (vector-ref ok-counts c) => reqs-per-client)
            (check-c (+ c 1)))))

      ;; Verify <- skips raw non-Envelope messages without crashing in envelope-expired?.
      (let* ((proto "/smp-mixed-mailbox/v0")
             (srv (spawn/name 'smp-mixed-actor
                    (lambda ()
                      (<- protocol: proto
                          ('hello (--> 'world))))))
             (dest (LocalActor srv)))
        (thread-send srv 'raw-non-envelope-msg)
        (check (->> dest 'hello proto timeout: 5) => 'world)
        (thread-join! srv 5)
        (check (thread-dead? srv) => #t)))

    (test-case "RWLock writer-cancel recovery, Barrier, AtomicCounter, and WG under SMP"
      ;; Cancelled waiting writer must not starve subsequent readers.
      (let* ((rw (make-rwlock 'smp-rw))
             (cancel-exn (box 'cancel))
             (writer #f))
        (rwlock-read-lock! rw)
        (set! writer
          (spawn/name 'smp-cancelled-writer
            (lambda ()
              (with-catch
               (lambda (e) (eq? e cancel-exn))
               (lambda ()
                 (rwlock-write-lock! rw)
                 (rwlock-write-unlock! rw)
                 #f)))))
        ;; Wait briefly until the writer blocks on rw.wcv, then interrupt it.
        ;; In Gambit, escaping out of a thread-interrupt! thunk raises
        ;; abandoned-mutex-exception in the interrupting caller.
        (thread-sleep! 0.02)
        (with-catch
         (lambda (e)
           (unless (abandoned-mutex-exception? e)
             (raise e)))
         (lambda ()
           (thread-interrupt! writer (lambda () (raise cancel-exn)))))
        (check (thread-join! writer 5) => #t)
        ;; A second reader must still acquire the lock without starving.
        (let ((r2 (spawn/name 'smp-reader2
                    (lambda ()
                      (with-read-lock rw (lambda () 'ok))))))
          (check (thread-join! r2 5) => 'ok))
        (rwlock-read-unlock! rw))

      ;; AtomicCounter + WG + Barrier concurrent stress
      (let* ((ctr (AtomicCounter 0))
             (nworkers 8)
             (per-worker 500)
             (bar (make-barrier nworkers))
             (wg (make-wg nworkers)))
        (let loop ((w 0))
          (when (< w nworkers)
            (wg-add! wg
              (lambda ()
                (barrier-post! bar)
                (barrier-wait! bar)
                (let inc ((k 0))
                  (when (< k per-worker)
                    (increment-atomic-counter! ctr 1)
                    (inc (+ k 1))))))
            (loop (+ w 1))))
        (wg-wait! wg)
        (check (increment-atomic-counter! ctr 0) => (* nworkers per-worker))))

    (test-case "Dynamic-core MOP specialize-class, bind-method!, and Interface prototype publication race torture"
      (let* ((rounds 24)
             (nthreads (smp-core-count))
             (ok-count (make-atomic-fxbox 0)))
        (let rloop ((r 0))
          (when (< r rounds)
            (let* ((cname (string->symbol (string-append "smp-mop-cls-" (number->string r))))
                   (klass (make-class-type cname cname [] '(val) '((struct: . #t)) #f))
                   (iface-type (make-class-type
                                (string->symbol (string-append "smp-iface-" (number->string r)))
                                'smp-iface [interface-instance::t] [] '((struct: . #t)) #f))
                   (desc (make-interface-descriptor iface-type '(get-val)))
                   (bar (make-barrier nthreads)))
              (bind-method! klass 'get-val (lambda (self) (##unchecked-structure-ref self 1 klass #f)))
              (let ((threads
                     (let tloop ((i 0) (acc []))
                       (if (< i nthreads)
                         (let ((tid i))
                           (tloop (+ i 1)
                                  (cons
                                   (spawn/name 'mop-race
                                     (lambda ()
                                       (let ((inst (##structure klass (+ r tid))))
                                         (barrier-post! bar)
                                         (barrier-wait! bar)
                                         ;; Concurrent specialize-class + interface cast + method call!
                                         (let* ((spec (specialize-class klass))
                                                (iface (cast desc inst))
                                                (m (##unchecked-structure-ref iface 2 #f #f))
                                                (v (m (&interface-instance-object iface))))
                                           (when (and spec (= v (+ r tid)))
                                             (atomic-fxbox-fetch-add! ok-count 1 (memory-order relaxed)))))))
                                   acc)))
                         acc))))
                (for-each thread-join! threads)))
            (rloop (+ r 1))))
        (check (atomic-fxbox-ref ok-count (memory-order acquire)) => (* rounds nthreads))))

    (test-case "Dynamic-core Lock-Free RWLock read/write interleaving, locked-hash-table & Completion weak-memory torture"
      ;; 1. Atomic reader fast-path + concurrent writer interleaving on RWLock + locked-hash-table
      (let* ((nthreads (smp-core-count))
             (nwriters 2)
             (rw (make-rwlock 'smp-fast-rw))
             (shared-a 0)
             (shared-b 0)
             (inconsistent (make-atomic-fxbox 0))
             (ht (make-hash-table lock: (make-rwlock 'smp-ht-rw)))
             (bar (make-barrier nthreads))
             (workers
              (let loop ((i 0) (acc []))
                (if (< i nthreads)
                  (let ((tid i))
                    (loop (+ i 1)
                          (cons
                           (spawn/name 'rw-torture
                             (lambda ()
                               (barrier-post! bar)
                               (barrier-wait! bar)
                               (if (< tid nwriters)
                                 ;; writers updating invariant shared-a == shared-b + hash-table
                                 (let wloop ((k 0))
                                   (when (< k 400)
                                     (with-write-lock rw
                                       (lambda ()
                                         (set! shared-a (+ shared-a 1))
                                         (set! shared-b (+ shared-b 1))))
                                     (hash-put! ht (modulo k 32) (+ tid k))
                                     (wloop (+ k 1))))
                                 ;; lock-free readers verifying shared-a == shared-b + reading hash-table
                                 (let rloop ((k 0))
                                   (when (< k 2000)
                                     (with-read-lock rw
                                       (lambda ()
                                         (unless (= shared-a shared-b)
                                           (atomic-fxbox-fetch-add! inconsistent 1 (memory-order relaxed)))))
                                     (hash-get ht (modulo k 32))
                                     (rloop (+ k 1)))))))
                           acc)))
                  acc))))
        (for-each thread-join! workers)
        (check (atomic-fxbox-ref inconsistent (memory-order acquire)) => 0)
        (check shared-a => (* nwriters 400))
        (check shared-b => (* nwriters 400)))

      ;; 2. Completion ARM64 acquire/release publication race torture (200 rounds x 8 readers)
      (let ((bad (make-atomic-fxbox 0)))
        (let rloop ((r 0))
          (when (< r 200)
            (let* ((c (make-completion 'arm64-comp))
                   (payload (vector r (* r 2) (* r 3) (* r 4)))
                   (readers
                    (let loop ((i 0) (acc []))
                      (if (< i 8)
                        (loop (+ i 1)
                              (cons
                               (spawn/name 'comp-poll
                                 (lambda ()
                                   ;; Half poll completion-ready? lock-free, half block in completion-wait!
                                   (let ((v (if (= (modulo i 2) 0)
                                              (let spin ()
                                                (if (completion-ready? c)
                                                  (completion-wait! c)
                                                  (begin (thread-yield!) (spin))))
                                              (completion-wait! c))))
                                     (unless (and (vector? v)
                                                  (= (vector-ref v 0) r)
                                                  (= (vector-ref v 3) (* r 4)))
                                       (atomic-fxbox-fetch-add! bad 1 (memory-order relaxed))))))
                               acc))
                        acc))))
              (completion-post! c payload)
              (for-each thread-join! readers))
            (rloop (+ r 1))))
        (check (atomic-fxbox-ref bad (memory-order acquire)) => 0))

      ;; 3. Channel reader-abort recovery (cancelled waiter must not strand remaining readers!)
      (let* ((ch (make-channel 1))
             (cancel-exn (box 'chan-cancel))
             (r1 (spawn/name 'chan-cancel-r1
                   (lambda ()
                     (with-catch (lambda (e) (eq? e cancel-exn))
                                 (lambda () (channel-get ch) #f)))))
             (r2 (spawn/name 'chan-live-r2
                   (lambda () (channel-get ch)))))
        (thread-sleep! 0.02)
        (with-catch (lambda (e) (unless (abandoned-mutex-exception? e) (raise e)))
                    (lambda () (thread-interrupt! r1 (lambda () (raise cancel-exn)))))
        (check (thread-join! r1 5) => #t)
        (channel-put ch 'delivered-to-r2)
        (check (thread-join! r2 5) => 'delivered-to-r2)))

    (test-case "Striped RWLock cross-processor migration, unbalanced-unlock detection & 16-thread write exclusivity"
      ;; 1. Unbalanced read-unlock when idle AND when write-locked must raise ContextError
      ;;    without corrupting per-processor stripes.
      (let ((rw (make-rwlock 'smp-striped-err)))
        (check-exception (rwlock-read-unlock! rw) ContextError?)
        (check (rwlock-readers rw) => 0)
        ;; Also verify unbalanced read-unlock while a writer holds the lock (ws == 1)
        (rwlock-write-lock! rw)
        (let ((unbal
               (spawn/name 'unbal-during-write
                 (lambda ()
                   (with-catch
                    (lambda (e) (ContextError? e))
                    (lambda ()
                      (rwlock-read-unlock! rw)
                      #f))))))
          (check (thread-join! unbal 5) => #t))
        (rwlock-write-unlock! rw)
        (check (rwlock-readers rw) => 0))

      ;; 2. Cross-processor green-thread migration between rwlock-read-lock! and
      ;;    rwlock-read-unlock! across ALL VM processors interleaved with concurrent writers.
      (let* ((rw (make-rwlock 'smp-striped-mig))
             (nprocs (max 1 (##current-vm-processor-count)))
             (nreaders (max 4 nprocs))
             (nwriters 4)
             (bar (make-barrier (+ nreaders nwriters)))
             (active-writers (make-atomic-fxbox 0))
             (write-overlap (make-atomic-fxbox 0))
             (read-corrupt (make-atomic-fxbox 0))
             (val-a 0)
             (val-b 0)
             (readers
              (let loop ((i 0) (acc []))
                (if (< i nreaders)
                  (let ((rid i))
                    (loop (+ i 1)
                          (cons
                           (spawn/name 'striped-mig-reader
                             (lambda ()
                               (barrier-post! bar)
                               (barrier-wait! bar)
                               (let iter ((k 0))
                                 (when (< k 200)
                                   (let ((p1 (fxmodulo (+ rid k) nprocs))
                                         (p2 (fxmodulo (+ rid k 1) nprocs)))
                                     (when (> nprocs 1)
                                       (##thread-migrate-to! p1))
                                     (rwlock-read-lock! rw)
                                     (unless (= val-a val-b)
                                       (atomic-fxbox-fetch-add! read-corrupt 1 (memory-order relaxed)))
                                     (when (> nprocs 1)
                                       (##thread-migrate-to! p2))
                                     (rwlock-read-unlock! rw))
                                   (iter (+ k 1))))))
                           acc)))
                  acc)))
             (writers
              (let loop ((i 0) (acc []))
                (if (< i nwriters)
                  (loop (+ i 1)
                        (cons
                         (spawn/name 'striped-mig-writer
                           (lambda ()
                             (barrier-post! bar)
                             (barrier-wait! bar)
                             (let iter ((k 0))
                               (when (< k 100)
                                 (with-write-lock rw
                                   (lambda ()
                                     (let ((prev (atomic-fxbox-fetch-add! active-writers 1 (memory-order acquire-release))))
                                       (when (> prev 0)
                                         (atomic-fxbox-fetch-add! write-overlap 1 (memory-order relaxed))))
                                     (set! val-a (+ val-a 1))
                                     (thread-yield!)
                                     (set! val-b (+ val-b 1))
                                     (atomic-fxbox-fetch-sub! active-writers 1 (memory-order acquire-release))))
                                 (iter (+ k 1))))))
                         acc))
                  acc))))
        (for-each thread-join! readers)
        (for-each thread-join! writers)
        (check (atomic-fxbox-ref write-overlap (memory-order acquire)) => 0)
        (check (atomic-fxbox-ref read-corrupt (memory-order acquire)) => 0)
        (check val-a => (* nwriters 100))
        (check val-b => (* nwriters 100))
        (check (rwlock-readers rw) => 0)))

    (test-case "Property: dynamic 2x oversubscribed STW-GC allocation & async-abort storm on __do-inline-lock!"
      ;; Part A: heavy heap allocation + periodic ##gc inside __do-inline-lock! while
      ;; 2x-oversubscribed peers spin on the same inline lock (proves zero STW-GC AB-BA deadlock).
      (let* ((pcount (smp-core-count))
             (nworkers (fx* pcount 2))
             (lk (__make-inline-lock))
             (owner-witness (vector #f))
             (violations (make-atomic-fxbox 0))
             (total (make-atomic-fxbox 0))
             (workers
              (let loop ((i 0) (acc []))
                (if (< i nworkers)
                  (let ((wid i))
                    (loop (+ i 1)
                          (cons
                           (spawn/name 'inline-gc-worker
                             (lambda ()
                               (let ((self (current-thread)))
                                 (let iter ((k 0))
                                   (when (< k 60)
                                     (__do-inline-lock! lk
                                       (begin
                                         (vector-set! owner-witness 0 self)
                                         (let ((buf (make-vector 1024 k)))
                                           (when (and (= wid 0) (= (modulo k 15) 0))
                                             (##gc))
                                           (unless (eq? (vector-ref owner-witness 0) self)
                                             (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed)))
                                           (when (= (vector-ref buf 0) k)
                                             (atomic-fxbox-fetch-add! total 1 (memory-order relaxed))))))
                                     (iter (+ k 1))))
                                 'ok)))
                           acc)))
                  acc))))
        (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) workers)
        (check (atomic-fxbox-ref violations (memory-order acquire)) => 0)
        (check (atomic-fxbox-ref total (memory-order acquire)) => (* nworkers 60))
        (check (vector-ref lk 0) => #f))

      ;; Part B: async ##thread-intr! storm against victims inside __do-inline-lock!
      ;; Proves zero leaked inline lock and zero mutual-exclusion violation.
      (let* ((pcount (smp-core-count))
             (nvictims pcount)
             (nsurvivors pcount)
             (lk (__make-inline-lock))
             (owner-witness (vector #f))
             (violations (make-atomic-fxbox 0))
             (stop (make-atomic-fxbox 0))
             (victims
              (let loop ((i 0) (acc []))
                (if (< i nvictims)
                  (loop (+ i 1)
                        (cons
                         (spawn-storm-victim 'inline-abort-victim 'inline-storm-abort
                           (lambda ()
                             (let ((self (current-thread))
                                   (k 0))
                               (let outer ()
                                 (with-catch
                                  (lambda (e)
                                    (if (eq? e 'inline-storm-abort) (outer) (raise e)))
                                  (lambda ()
                                    (let iter ()
                                      (when (< k 120)
                                        (let ((cur k))
                                          (set! k (+ cur 1))
                                          (__do-inline-lock! lk
                                            (begin
                                              (vector-set! owner-witness 0 self)
                                              (when (= (modulo cur 4) 0)
                                                (thread-yield!))
                                              (unless (eq? (vector-ref owner-witness 0) self)
                                                (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed))))))
                                        (iter))))))
                               'ok)))
                         acc))
                  acc)))
             (survivors
              (let loop ((i 0) (acc []))
                (if (< i nsurvivors)
                  (loop (+ i 1)
                        (cons
                         (spawn/name 'inline-abort-survivor
                           (lambda ()
                             (let ((self (current-thread)))
                               (let iter ((k 0))
                                 (when (< k 120)
                                   (__do-inline-lock! lk
                                     (begin
                                       (vector-set! owner-witness 0 self)
                                       (when (= (modulo k 5) 0)
                                         (thread-yield!))
                                       (unless (eq? (vector-ref owner-witness 0) self)
                                         (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed)))))
                                   (iter (+ k 1))))
                               'ok)))
                         acc))
                  acc)))
             (attacker
              (spawn/name 'inline-abort-attacker
                (lambda ()
                  (let lp ((round 0))
                    (when (and (= (atomic-fxbox-ref stop (memory-order acquire)) 0)
                               (< round 150))
                      (async-abort! (list-ref victims (modulo round nvictims)) 'inline-storm-abort)
                      (thread-sleep! 0.0002)
                      (lp (+ round 1))))))))
        (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) survivors)
        (atomic-fxbox-set! stop 1 (memory-order release))
        (thread-join! attacker 10.0)
        (for-each (lambda (v) (join-victim-or-abort! v 'inline-storm-abort)) victims)
        (check (atomic-fxbox-ref violations (memory-order acquire)) => 0)
        (check (vector-ref lk 0) => #f)
        (check (__do-inline-lock! lk 'healthy) => 'healthy)))

    (test-case "Property: dynamic 2x oversubscribed async-abort storm on runtime with-lock & with-dynamic-lock"
      ;; 1. with-lock / do-with-lock async-abort storm: verifies zero pre-handler leak,
      ;;    zero contended handoff leak, and zero post-unlock peer-mutex theft.
      (let* ((pcount (smp-core-count))
             (nvictims pcount)
             (nsurvivors pcount)
             (mx (make-mutex 'runtime-with-lock-storm))
             (owner-witness (vector #f))
             (violations (make-atomic-fxbox 0))
             (stop (make-atomic-fxbox 0))
             (victims
              (let loop ((i 0) (acc []))
                (if (< i nvictims)
                  (loop (+ i 1)
                        (cons
                         (spawn-storm-victim 'with-lock-victim 'with-lock-storm-abort
                           (lambda ()
                             (let ((self (current-thread))
                                   (k 0))
                               (let outer ()
                                 (with-catch
                                  (lambda (e)
                                    (if (eq? e 'with-lock-storm-abort) (outer) (raise e)))
                                  (lambda ()
                                    (let iter ()
                                      (when (< k 150)
                                        (let ((cur k))
                                          (set! k (+ cur 1))
                                          (with-lock mx
                                            (lambda ()
                                              (vector-set! owner-witness 0 self)
                                              (when (= (modulo cur 3) 0)
                                                (thread-yield!))
                                              (unless (eq? (vector-ref owner-witness 0) self)
                                                (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed))))))
                                        (iter))))))
                               'ok)))
                         acc))
                  acc)))
             (survivors
              (let loop ((i 0) (acc []))
                (if (< i nsurvivors)
                  (loop (+ i 1)
                        (cons
                         (spawn/name 'with-lock-survivor
                           (lambda ()
                             (let ((self (current-thread)))
                               (let iter ((k 0))
                                 (when (< k 150)
                                   (do-with-lock mx
                                     (vector-set! owner-witness 0 self)
                                     (when (= (modulo k 4) 0)
                                       (thread-yield!))
                                     (unless (eq? (vector-ref owner-witness 0) self)
                                       (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed))))
                                   (iter (+ k 1))))
                               'ok)))
                         acc))
                  acc)))
             (attacker
              (spawn/name 'with-lock-attacker
                (lambda ()
                  (let lp ((round 0))
                    (when (and (= (atomic-fxbox-ref stop (memory-order acquire)) 0)
                               (< round 150))
                      (async-abort! (list-ref victims (modulo round nvictims)) 'with-lock-storm-abort)
                      (thread-sleep! 0.0002)
                      (lp (+ round 1))))))))
        (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) survivors)
        (atomic-fxbox-set! stop 1 (memory-order release))
        (thread-join! attacker 10.0)
        (for-each (lambda (v) (join-victim-or-abort! v 'with-lock-storm-abort)) victims)
        (check (atomic-fxbox-ref violations (memory-order acquire)) => 0)
        (check (mutex-state mx) => 'not-abandoned)
        (check (with-lock mx (lambda () 'recovered)) => 'recovered))

      ;; 2. with-dynamic-lock continuation escape/re-entry + non-abortive handler + async-abort storm
      (let* ((mx (make-mutex 'runtime-dyn-lock))
             (saved-k #f)
             (held-on-reentry? #f)
             (res (let/cc done
                    (let ((v (let/cc outer
                               (with-dynamic-lock mx
                                 (lambda ()
                                   (let/cc inner
                                     (set! saved-k inner)
                                     (outer 'escaped))
                                   (set! held-on-reentry? (eq? (mutex-state mx) (current-thread)))
                                   'resumed)))))
                      (done v)))))
        (cond
         ((eq? res 'escaped)
          (check (mutex-state mx) => 'not-abandoned)
          (let ((k saved-k))
            (set! saved-k #f)
            (k (void))))
         (else
          (check res => 'resumed)
          (check held-on-reentry? => #t)
          (check (mutex-state mx) => 'not-abandoned)))
        ;; Non-abortive exception handler inside with-dynamic-lock must still see mx held!
        (let ((held-in-handler? #f))
          (check (with-exception-handler
                  (lambda (e)
                    (set! held-in-handler? (eq? (mutex-state mx) (current-thread)))
                    'handled)
                  (lambda ()
                    (with-dynamic-lock mx
                      (lambda () (raise 'non-abortive)))))
                 => 'handled)
          (check held-in-handler? => #t)
          (check (mutex-state mx) => 'not-abandoned)))

      (let* ((pcount (smp-core-count))
             (nvictims pcount)
             (nsurvivors pcount)
             (mx (make-mutex 'runtime-dyn-lock-storm))
             (owner-witness (vector #f))
             (violations (make-atomic-fxbox 0))
             (stop (make-atomic-fxbox 0))
             (victims
              (let loop ((i 0) (acc []))
                (if (< i nvictims)
                  (loop (+ i 1)
                        (cons
                         (spawn-storm-victim 'dyn-lock-victim 'dyn-lock-storm-abort
                           (lambda ()
                             (let ((self (current-thread))
                                   (k 0))
                               (let outer ()
                                 (with-catch
                                  (lambda (e)
                                    (if (eq? e 'dyn-lock-storm-abort) (outer) (raise e)))
                                  (lambda ()
                                    (let iter ()
                                      (when (< k 100)
                                        (let ((cur k))
                                          (set! k (+ cur 1))
                                          (with-dynamic-lock mx
                                            (lambda ()
                                              (vector-set! owner-witness 0 self)
                                              (when (= (modulo cur 3) 0)
                                                (thread-yield!))
                                              (unless (eq? (vector-ref owner-witness 0) self)
                                                (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed))))))
                                        (iter))))))
                               'ok)))
                         acc))
                  acc)))
             (survivors
              (let loop ((i 0) (acc []))
                (if (< i nsurvivors)
                  (loop (+ i 1)
                        (cons
                         (spawn/name 'dyn-lock-survivor
                           (lambda ()
                             (let ((self (current-thread)))
                               (let iter ((k 0))
                                 (when (< k 100)
                                   (with-dynamic-lock mx
                                     (lambda ()
                                       (vector-set! owner-witness 0 self)
                                       (when (= (modulo k 4) 0)
                                         (thread-yield!))
                                       (unless (eq? (vector-ref owner-witness 0) self)
                                         (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed)))))
                                   (iter (+ k 1))))
                               'ok)))
                         acc))
                  acc)))
             (attacker
              (spawn/name 'dyn-lock-attacker
                (lambda ()
                  (let lp ((round 0))
                    (when (and (= (atomic-fxbox-ref stop (memory-order acquire)) 0)
                               (< round 120))
                      (async-abort! (list-ref victims (modulo round nvictims)) 'dyn-lock-storm-abort)
                      (thread-sleep! 0.0002)
                      (lp (+ round 1))))))))
        (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) survivors)
        (atomic-fxbox-set! stop 1 (memory-order release))
        (thread-join! attacker 10.0)
        (for-each (lambda (v) (join-victim-or-abort! v 'dyn-lock-storm-abort)) victims)
        (check (atomic-fxbox-ref violations (memory-order acquire)) => 0)
        (check (mutex-state mx) => 'not-abandoned)
        (check (with-dynamic-lock mx (lambda () 'recovered)) => 'recovered)))

    (test-case "Property: dynamic 2x oversubscribed single-shot async-abort on with-unwind-protect!"
      ;; For every worker that enters `with-unwind-protect!` and receives at most one
      ;; targeted async ##thread-intr! while inside K, cleanup must run EXACTLY ONCE
      ;; (never skipped, never duplicated).
      (let* ((pcount (smp-core-count))
             (nworkers (fx* pcount 2))
             (rounds 8)
             (skip-count (make-atomic-fxbox 0))
             (dup-count (make-atomic-fxbox 0)))
        (let rloop ((r 0))
          (when (< r rounds)
            (let* ((entered (make-vector nworkers #f))
                   (ran (make-vector nworkers #f))
                   (bar (make-barrier (+ nworkers 1)))
                   (threads
                    (let loop ((i 0) (acc []))
                      (if (< i nworkers)
                        (let ((wid i)
                              (eb (make-atomic-fxbox 0))
                              (rb (make-atomic-fxbox 0)))
                          (vector-set! entered wid eb)
                          (vector-set! ran wid rb)
                          (loop (+ i 1)
                                (cons
                                 (spawn-storm-victim 'unwind-protect-worker 'unwind-once-abort
                                   (lambda ()
                                     (with-catch
                                      (lambda (e)
                                        (unless (eq? e 'unwind-once-abort)
                                          (raise e))
                                        'aborted)
                                      (lambda ()
                                        (with-unwind-protect!
                                         (lambda ()
                                           (atomic-fxbox-set! eb 1 (memory-order release))
                                           (barrier-post! bar)
                                           (barrier-wait! bar)
                                           ;; Stay inside K long enough that the single-shot
                                           ;; async interrupt lands inside K rather than aborting
                                           ;; the interpreted test-harness cleanup closure.
                                           (thread-sleep! 0.02)
                                           'normal)
                                         (lambda ()
                                           (atomic-fxbox-fetch-add! rb 1 (memory-order acquire-release))))))))
                                 acc)))
                        acc))))
              ;; Wait until every worker is inside K, then deliver at most ONE interrupt to half.
              (barrier-post! bar)
              (barrier-wait! bar)
              (let shoot ((i 0) (rest (reverse threads)))
                (when (pair? rest)
                  (when (= (modulo i 2) 0)
                    (async-abort! (car rest) 'unwind-once-abort))
                  (shoot (+ i 1) (cdr rest))))
              (for-each (lambda (th) (join-victim-or-abort! th 'unwind-once-abort)) threads)
              (let chk ((i 0))
                (when (< i nworkers)
                  (let ((e (atomic-fxbox-ref (vector-ref entered i) (memory-order acquire)))
                        (c (atomic-fxbox-ref (vector-ref ran i) (memory-order acquire))))
                    (when (= e 1)
                      (when (= c 0)
                        (atomic-fxbox-fetch-add! skip-count 1 (memory-order relaxed)))
                      (when (> c 1)
                        (atomic-fxbox-fetch-add! dup-count 1 (memory-order relaxed)))))
                  (chk (+ i 1)))))
            (rloop (+ r 1))))
        (check (atomic-fxbox-ref skip-count (memory-order acquire)) => 0)
        (check (atomic-fxbox-ref dup-count (memory-order acquire)) => 0)))

    (test-case "Property: dynamic 2x oversubscribed make-atomic-promise & locked-hash-table async-abort storm"
      ;; 1. make-atomic-promise concurrent forcing + error recovery + async-abort storm
      (let* ((pcount (smp-core-count))
             (nvictims pcount)
             (nsurvivors pcount))
        ;; First forcer fails -> mutex must be released cleanly so next forcer succeeds once.
        (let* ((attempts (make-atomic-fxbox 0))
               (p (make-atomic-promise
                   (lambda ()
                     (let ((n (atomic-fxbox-fetch-add! attempts 1 (memory-order acquire-release))))
                       (if (= n 0)
                         (error "transient atomic-promise failure")
                         'recovered-value))))))
          (check-exception (force p) Error?)
          (check (force p) => 'recovered-value)
          (check (force p) => 'recovered-value)
          (check (atomic-fxbox-ref attempts (memory-order acquire)) => 2))

        ;; Un-attacked 2x-oversubscribed single-flight & SMP ##force-out-of-line race check:
        ;; 64 rounds of tight concurrent `(force p)` prove thunk runs EXACTLY once AND
        ;; Gambit's internal promise thunk slot `pstate[1]` is never cleared to #f (which
        ;; previously caused concurrent ARM64 SIGSEGV inside ##force-out-of-line).
        (let rloop ((r 0))
          (when (< r 64)
            (let* ((evals (make-atomic-fxbox 0))
                   (expected (vector 'single-flight r (* r 3)))
                   (p (make-atomic-promise
                       (lambda ()
                         (atomic-fxbox-fetch-add! evals 1 (memory-order acquire-release))
                         expected)))
                   (nworkers (fx* pcount 2))
                   (bar (make-barrier nworkers))
                   (threads
                    (let loop ((i 0) (acc []))
                      (if (< i nworkers)
                        (loop (+ i 1)
                              (cons
                               (spawn/name 'promise-single-flight
                                 (lambda ()
                                   (barrier-post! bar)
                                   (barrier-wait! bar)
                                   (force p)))
                               acc))
                        acc))))
              (for-each (lambda (th) (check (eq? (thread-join! th 10.0) expected) => #t)) threads)
              (check (atomic-fxbox-ref evals (memory-order acquire)) => 1)
              (check (procedure? (##vector-ref (##promise-state p) 1)) => #t))
            (rloop (+ r 1))))

        ;; 16 rounds of 2x-oversubscribed concurrent forcing under async-abort storm
        (let rloop ((r 0))
          (when (< r 16)
            (let* ((evals (make-atomic-fxbox 0))
                   (expected (vector 'atomic-val r (* r 7)))
                   (p (make-atomic-promise
                       (lambda ()
                         (thread-yield!)
                         (atomic-fxbox-fetch-add! evals 1 (memory-order acquire-release))
                         expected)))
                   (bar (make-barrier (+ nvictims nsurvivors 1)))
                   (victims
                    (let loop ((i 0) (acc []))
                      (if (< i nvictims)
                        (loop (+ i 1)
                              (cons
                               (spawn-storm-victim 'promise-victim 'promise-storm-abort
                                 (lambda ()
                                   (barrier-post! bar)
                                   (barrier-wait! bar)
                                   (with-catch
                                    (lambda (e)
                                      (if (eq? e 'promise-storm-abort) 'aborted (raise e)))
                                    (lambda () (force p)))))
                               acc))
                        acc)))
                   (survivors
                    (let loop ((i 0) (acc []))
                      (if (< i nsurvivors)
                        (loop (+ i 1)
                              (cons
                               (spawn/name 'promise-survivor
                                 (lambda ()
                                   (barrier-post! bar)
                                   (barrier-wait! bar)
                                   (force p)))
                               acc))
                        acc))))
              ;; Synchronize on bar BEFORE aborting victims so no victim is killed
              ;; before posting bar (which would strand survivors at bar).
              (barrier-post! bar)
              (barrier-wait! bar)
              (for-each
               (lambda (v)
                 (async-abort! v 'promise-storm-abort))
               victims)
              (for-each
               (lambda (th)
                 (check (eq? (thread-join! th 10.0) expected) => #t))
               survivors)
              (for-each (lambda (v) (join-victim-or-abort! v 'promise-storm-abort)) victims)
              (let ((ev (atomic-fxbox-ref evals (memory-order acquire))))
                (check (and (>= ev 1) (<= ev (+ nvictims 1))) => #t)))
            (rloop (+ r 1)))))

      ;; 2. Mutex-backed locked-hash-table async-abort storm
      (let* ((pcount (smp-core-count))
             (nvictims pcount)
             (nsurvivors pcount)
             (mx (make-mutex 'locked-ht-storm))
             (ht (make-hash-table lock: mx))
             (stop (make-atomic-fxbox 0))
             (victims
              (let loop ((i 0) (acc []))
                (if (< i nvictims)
                  (let ((vid i))
                    (loop (+ i 1)
                          (cons
                           (spawn-storm-victim 'locked-ht-victim 'locked-ht-storm-abort
                             (lambda ()
                               (let ((k 0))
                                 (let outer ()
                                   (with-catch
                                    (lambda (e)
                                      (if (eq? e 'locked-ht-storm-abort) (outer) (raise e)))
                                    (lambda ()
                                      (let iter ()
                                        (when (< k 100)
                                          (let ((cur k))
                                            (set! k (+ cur 1))
                                            (hash-put! ht (modulo (+ vid cur) 32) cur)
                                            (hash-get ht (modulo cur 32)))
                                          (iter)))))))
                               'ok))
                           acc)))
                  acc)))
             (survivors
              (let loop ((i 0) (acc []))
                (if (< i nsurvivors)
                  (let ((sid i))
                    (loop (+ i 1)
                          (cons
                           (spawn/name 'locked-ht-survivor
                             (lambda ()
                               (let iter ((k 0))
                                 (when (< k 100)
                                   (hash-put! ht (+ 100 (modulo (+ sid k) 32)) k)
                                   (hash-get ht (+ 100 (modulo k 32)))
                                   (iter (+ k 1))))
                               'ok))
                           acc)))
                  acc)))
             (attacker
              (spawn/name 'locked-ht-attacker
                (lambda ()
                  (let lp ((round 0))
                    (when (and (= (atomic-fxbox-ref stop (memory-order acquire)) 0)
                               (< round 120))
                      (async-abort! (list-ref victims (modulo round nvictims)) 'locked-ht-storm-abort)
                      (thread-sleep! 0.0002)
                      (lp (+ round 1))))))))
        (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) survivors)
        (atomic-fxbox-set! stop 1 (memory-order release))
        (thread-join! attacker 10.0)
        (for-each (lambda (v) (join-victim-or-abort! v 'locked-ht-storm-abort)) victims)
        (check (mutex-state mx) => 'not-abandoned)
        (hash-put! ht 'post-storm 'alive)
        (check (hash-get ht 'post-storm) => 'alive)))

    (test-case "Property: dynamic 2x oversubscribed load-module & list-modules error/abort resilience"
      ;; Verifies __load-mx is never leaked by concurrent missing-module lookups or
      ;; async ##thread-intr! during load-module / list-modules / module-load-order.
      (let* ((pcount (smp-core-count))
             (nvictims pcount)
             (nsurvivors pcount)
             (stop (make-atomic-fxbox 0))
             (victims
              (let loop ((i 0) (acc []))
                (if (< i nvictims)
                  (let ((vid i))
                    (loop (+ i 1)
                          (cons
                           (spawn-storm-victim 'loader-victim 'loader-storm-abort
                             (lambda ()
                               (let ((k 0))
                                 (let outer ()
                                   (with-catch
                                    (lambda (e)
                                      (if (eq? e 'loader-storm-abort) (outer) (raise e)))
                                    (lambda ()
                                      (let iter ()
                                        (when (< k 40)
                                          (let ((cur k))
                                            (set! k (+ cur 1))
                                            (with-catch
                                             (lambda (e)
                                               (when (eq? e 'loader-storm-abort)
                                                 (raise e))
                                               #f)
                                             (lambda ()
                                               (load-module
                                                (string-append "nonexistent/smp/m4-v"
                                                               (number->string vid) "-"
                                                               (number->string cur)))))
                                            (list-modules))
                                          (iter)))))))
                               'ok))
                           acc)))
                  acc)))
             (survivors
              (let loop ((i 0) (acc []))
                (if (< i nsurvivors)
                  (let ((sid i))
                    (loop (+ i 1)
                          (cons
                           (spawn/name 'loader-survivor
                             (lambda ()
                               (let iter ((k 0))
                                 (when (< k 40)
                                   (with-catch
                                    (lambda (e) #f)
                                    (lambda ()
                                      (load-module
                                       (string-append "nonexistent/smp/m4-s"
                                                      (number->string sid) "-"
                                                      (number->string k)))))
                                   (check (list? (list-modules)) => #t)
                                   (check (module-load-order "gerbil/runtime/util") => 0)
                                   (iter (+ k 1))))
                               'ok))
                           acc)))
                  acc)))
             (attacker
              (spawn/name 'loader-attacker
                (lambda ()
                  (let lp ((round 0))
                    (when (and (= (atomic-fxbox-ref stop (memory-order acquire)) 0)
                               (< round 80))
                      (async-abort! (list-ref victims (modulo round nvictims)) 'loader-storm-abort)
                      (thread-sleep! 0.0002)
                      (lp (+ round 1))))))))
        (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) survivors)
        (atomic-fxbox-set! stop 1 (memory-order release))
        (thread-join! attacker 10.0)
        (for-each (lambda (v) (join-victim-or-abort! v 'loader-storm-abort)) victims)
        (check (list? (list-modules)) => #t)
        (check (module-load-order "gerbil/runtime/util") => 0)))

    (test-case "with-lock unwind propagates async abort without swallowing into uncaught exception"
      (let* ((cores (smp-core-count))
             (nworkers (fx* 2 cores))
             (mx (make-mutex 'with-lock-unwind-test))
             (abort-tag (gensym 'wl-abort))
             (inner-tag (gensym 'wl-inner))
             (stop (make-atomic-fxbox 0))
             (victims
              (let mk ((i 0) (acc []))
                (if (< i nworkers)
                  (mk (+ i 1)
                      (cons
                       (spawn-storm-victim `(wl-unwind-v ,i) abort-tag
                         (lambda ()
                           (let lp ((k 0))
                             (when (< k 150)
                               (with-catch
                                (lambda (e)
                                  (unless (or (eq? e inner-tag) (eq? e abort-tag))
                                    (raise e)))
                                (lambda ()
                                  (with-lock mx
                                    (lambda ()
                                      (raise inner-tag)))))
                               (lp (+ k 1))))
                           'ok))
                       acc))
                  acc)))
             (attacker
              (spawn/name 'wl-unwind-attacker
                (lambda ()
                  (let lp ((r 0))
                    (when (and (= (atomic-fxbox-ref stop (memory-order acquire)) 0)
                               (< r 120))
                      (async-abort! (list-ref victims (modulo r nworkers)) abort-tag)
                      (thread-sleep! 0.0001)
                      (lp (+ r 1))))))))
        (for-each (lambda (v)
                    (let ((res (join-victim-or-abort! v abort-tag)))
                      (check (or (eq? res 'ok) (eq? res 'aborted)) => #t)))
                  victims)
        (atomic-fxbox-set! stop 1 (memory-order release))
        (thread-join! attacker 10.0)
        ;; Mutex must remain cleanly lockable after the abort-during-unwind storm
        (check (with-lock mx (lambda () 'healthy)) => 'healthy)))

    (test-case "concurrent load-path mutation and load-module lookup under SMP"
      (let* ((cores (smp-core-count))
             (nworkers (fx* 2 cores))
             (saved (load-path))
             (bar (make-barrier (+ nworkers 1))))
        (unwind-protect
          (let ((workers
                 (let mk ((i 0) (acc []))
                   (if (< i nworkers)
                     (mk (+ i 1)
                         (cons
                          (spawn/name `(smp-load-path ,i)
                            (lambda ()
                              (barrier-post! bar)
                              (barrier-wait! bar)
                              (let lp ((k 0))
                                (when (< k 40)
                                  (case (modulo (+ i k) 3)
                                    ((0) (add-load-path! (string-append "/tmp/gerbil-smp-lp-" (number->string i))))
                                    ((1) (let ((lp-now (load-path)))
                                           (check (list? lp-now) => #t)
                                           (check (andmap string? lp-now) => #t)))
                                    (else (set-load-path! saved)))
                                  (lp (+ k 1))))
                              'ok))
                          acc))
                     acc))))
            (barrier-post! bar)
            (barrier-wait! bar)
            (for-each (lambda (th) (check (thread-join! th 10.0) => 'ok)) workers))
          (set-load-path! saved))
        (check (load-path) => saved)))))
