;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Structured Concurrency & Data-Parallel Fork-Join on Unified N:M Gambit Threads
;;;
;;; Unifies structured nurseries (`with-nursery`) and lock-free dynamic chunk-stealing
;;; data-parallel combinators (`parallel-for`, `parallel-for-each`, `parallel-map`,
;;; `parallel-reduce`) directly on standard Gambit threads + `thread-group`:
;;;   - Zero function coloring: nursery tasks are ordinary Gambit threads and seamlessly
;;;     call `:std/net`, `:std/actor`, `:std/sync/channel`, `:std/sync/completion`,
;;;     `:std/control`, and blocking FFI/IO.
;;;   - Deterministic teardown: first uncaught error or explicit `nursery-cancel!` cancels
;;;     and reaps every sibling thread in `Nursery-tgroup` with zero orphaned threads.
;;;   - Lock-free dynamic chunk stealing across all SMP cores (`parallel-*`) with
;;;     caller participation as worker 0 and structured cancellation on error.

(import :std/error
        :gerbil/runtime/thread
        :gerbil/runtime/util
        ./atomic
        ./mutex-guard
        ./threads)
(export
  ;; Structured Thread Nursery
  Nursery
  Nursery-tgroup
  nursery?
  with-nursery
  nursery-spawn
  nursery-spawn/name
  nursery-cancel!
  nursery-cancelled?

  ;; Lock-Free Dynamic Work-Stealing Parallel Combinators
  parallel-for
  parallel-for-each
  parallel-map
  parallel-reduce)

;;;============================================================================
;;; 0. Low-Level Gambit SMP Primitives (Owned Mutex Guard + Thread-Group Detach)

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    macro-mutex-unlock!
    ##mutex-signal-and-condvar-wait!
    ##condvar-signal-no-reschedule!
    macro-lock-tgroup!
    macro-unlock-tgroup!
    macro-tgroup-tgroups-deq-next
    macro-tgroup-tgroups-deq-prev
    macro-tgroup-tgroups-deq-next-set!
    macro-tgroup-tgroups-deq-prev-set!
    macro-tgroup-tgroups-deq-remove!)))

;; Unlink a finished/empty child thread-group from its parent's tgroups deque so
;; repeated with-nursery / parallel-* calls never leak dead thread-groups.
;; Infallible under (not interrupts-enabled) (not safe): zero type checks against
;; Gambit's #<thread-groups> deque sentinel head, zero allocations, zero poll points.
(def (%tgroup-detach-from-parent! (tgroup :- :thread-group) parent)
  (cond-expand
   (gerbil-smp
    (when (and parent (##not (##eq? tgroup parent)))
      (let ()
        (declare (not interrupts-enabled) (not safe))
        (macro-lock-tgroup! parent)
        (let ((nxt (macro-tgroup-tgroups-deq-next tgroup))
              (prv (macro-tgroup-tgroups-deq-prev tgroup)))
          (when (and nxt prv)
            (macro-tgroup-tgroups-deq-remove! tgroup)
            (macro-tgroup-tgroups-deq-next-set! tgroup #f)
            (macro-tgroup-tgroups-deq-prev-set! tgroup #f)))
        (macro-unlock-tgroup! parent))))
   (else (void))))

;;;============================================================================
;;; 1. Structured Thread Nursery (Zero Orphaned Threads + First-Error Teardown)

;; Inline atomic slots on Nursery (zero eager mutex/condvar allocation):
;;   slot 1 = tgroup    (:thread-group)
;;   slot 2 = active    (count of live tasks + 1 for parent scope; SeqCst CAS)
;;   slot 3 = cancelled (0 = live, 1 = cancelled/faulted; SeqCst)
;;   slot 4 = sync      (#f until parent parks; CAS-installed to `(mx . cv)`)
;;   slot 5 = waiters   (0 = parent not parking, 1 = parent entering/parked; SeqCst)
;;   slot 6 = err-state (0 = none, 1 = claiming, 2 = published; CAS latch)
;;   slot 7 = first-err (written with interrupts disabled before err-state = 2)
(defstruct Nursery
  ((tgroup    :- :thread-group)
   (active    :- :fixnum)
   (cancelled :- :fixnum)
   sync
   (waiters   :- :fixnum)
   (err-state :- :fixnum)
   first-err)
  final: #t)

(defalias nursery? Nursery?)

(def (%nursery-ensure-sync! (n :- Nursery))
  (let ((s (__atomic-struct-ref n 4 1)))
    (if s
      s
      (let* ((cand (cons (make-mutex 'nursery) (make-condition-variable 'nursery)))
             (prev (__atomic-struct-cas! n 4 #f cand 3)))
        (if prev prev cand)))))

(def (%nursery-wake! (n :- Nursery))
  (let ((sync (__atomic-struct-ref n 4 1)))
    (when sync
      (let ((mx (##car sync))
            (cv (##cdr sync)))
        (cond-expand
         (gerbil-smp
          (with-internal-mutex-uninterruptible! mx
            (macro-mutex-unlock! mx)
            (##condvar-signal-no-reschedule! cv #t)))
         (else
          (mutex-lock! mx)
          (condition-variable-broadcast! cv)
          (mutex-unlock! mx)))))))

(def (%nursery-park-step! (n :- Nursery) mx cv)
  (cond-expand
   (gerbil-smp
    (with-internal-mutex-cancellable! mx
      (if (or (##fx> (:- (__atomic-struct-ref n 3 4) :fixnum) 0)
              (##fx> (:- (__atomic-struct-ref n 6 4) :fixnum) 0)
              (##fx<= (:- (__atomic-struct-ref n 2 4) :fixnum) 0))
        (begin
          (macro-mutex-unlock! mx)
          #t)
        (begin
          (##mutex-signal-and-condvar-wait! mx cv #t)
          #f))))
   (else
    (mutex-lock! mx)
    (if (or (fx> (:- (__atomic-struct-ref n 3 4) :fixnum) 0)
            (fx> (:- (__atomic-struct-ref n 6 4) :fixnum) 0)
            (fx<= (:- (__atomic-struct-ref n 2 4) :fixnum) 0))
      (begin
        (mutex-unlock! mx)
        #t)
      (begin
        (mutex-unlock! mx cv)
        #f)))))

(def (%nursery-active-add! (n :- Nursery) (delta :- :fixnum))
  => :fixnum
  (let loop ()
    (let ((cur (:- (__atomic-struct-ref n 2 4) :fixnum)))
      (if (fx= (:- (__atomic-struct-cas! n 2 cur (fx+ cur delta) 4) :fixnum) cur)
        cur
        (begin
          (__cpu-relax!)
          (loop))))))

(def (nursery-cancelled? (n : Nursery))
  => :boolean
  (fx> (:- (__atomic-struct-ref n 3 1) :fixnum) 0))

(def (%nursery-record-error! (n :- Nursery) exc)
  (let ()
    (declare (not interrupts-enabled))
    (when (##fx= (:- (__atomic-struct-cas! n 6 0 1 3) :fixnum) 0)
      (set! n.first-err exc)
      (__atomic-struct-set! n 6 2 4)))
  (__atomic-struct-set! n 3 1 4)
  (when (fx> (:- (__atomic-struct-ref n 5 4) :fixnum) 0)
    (%nursery-wake! n)))

(def (nursery-cancel! (n : Nursery))
  => :void
  (__atomic-struct-set! n 3 1 4)
  (when (fx> (:- (__atomic-struct-ref n 5 4) :fixnum) 0)
    (%nursery-wake! n))
  (void))

(def (%nursery-active-inc-into! (n :- Nursery) (done-box :- :vector))
  (declare (not safe) (not interrupts-enabled))
  (let loop ()
    (let ((cur (:- (__atomic-struct-ref n 2 4) :fixnum)))
      (if (##fx= (:- (__atomic-struct-cas! n 2 cur (##fx+ cur 1) 4) :fixnum) cur)
        (__atomic-fx-store! done-box 0 0 2)
        (begin
          (__cpu-relax!)
          (loop))))))

(def (%nursery-child-done! (n :- Nursery))
  (let ((prev (%nursery-active-add! n -1)))
    (when (and (fx= prev 1)
               (fx> (:- (__atomic-struct-ref n 5 4) :fixnum) 0))
      (%nursery-wake! n))))

;; Atomic exactly-once completion token: done-box[0] transitions 1 (not added) ->
;; 0 (active incremented) -> 2 (decremented once), eliminating both spawn-failure
;; active leaks and double-decrement on async interrupt during child exit.
(def (%nursery-child-done-once! (n :- Nursery) (done-box :- :vector))
  (when (##fx= (:- (__atomic-fx-cas! done-box 0 0 2 3) :fixnum) 0)
    (%nursery-child-done! n)))

(def (nursery-spawn/name (n : Nursery) name (f : :procedure) . args)
  => :thread
  (let ((done-box (##vector 1))
        (started? #f))
    (with-catch
     (lambda (e)
       (unless started?
         (%nursery-child-done-once! n done-box))
       (raise e))
     (lambda ()
       (%nursery-active-inc-into! n done-box)
       (let ((thr
              (spawn-actor
               (lambda ()
                 (unwind-protect
                   (with-catch
                    (lambda (e) (%nursery-record-error! n e))
                    (lambda () (if (null? args) (f) (apply f args))))
                   (%nursery-child-done-once! n done-box)))
               '()
               name
               n.tgroup)))
         (set! started? #t)
         thr)))))

(def (nursery-spawn (n : Nursery) (f : :procedure) . args)
  => :thread
  (if (null? args)
    (nursery-spawn/name n 'nursery-task f)
    (:- (apply nursery-spawn/name n 'nursery-task f args) :thread)))

(def (with-nursery (proc : :procedure) name: (name : :t := 'nursery))
  (let* ((parent-tg (current-thread-group))
         (tgroup (make-thread-group name parent-tg))
         (n (Nursery tgroup 1 0 #f 0 0 #f))
         (parent-res #f))
    ;; Single-site unwind-protect teardown guarantees thread-group-kill! and
    ;; %tgroup-detach-from-parent! each run at most once on both normal and abort paths.
    (unwind-protect
      (begin
        (with-catch
         (lambda (e) (%nursery-record-error! n e))
         (lambda () (set! parent-res (proc n))))
        ;; Release parent scope token
        (%nursery-active-add! n -1)
        ;; Brief spin catches empty / fast-completing nurseries with zero mutex allocation
        (let spin ((k 32))
          (cond
           ((or (fx> (:- (__atomic-struct-ref n 3 4) :fixnum) 0)
                (fx> (:- (__atomic-struct-ref n 6 4) :fixnum) 0)
                (fx<= (:- (__atomic-struct-ref n 2 4) :fixnum) 0))
            (void))
           ((fx> k 0)
            (__cpu-relax!)
            (spin (fx- k 1)))
           (else
            ;; Lazy (mx . cv) published BEFORE waiters = 1 (SeqCst Dekker)
            (let* ((sync (%nursery-ensure-sync! n))
                   (mx (##car sync))
                   (cv (##cdr sync)))
              (__atomic-struct-set! n 5 1 4)
              (let wait-loop ()
                (unless (%nursery-park-step! n mx cv)
                  (wait-loop)))
              (__atomic-struct-set! n 5 0 2))))))
      (unwind-protect
        (thread-group-kill! tgroup)
        (%tgroup-detach-from-parent! tgroup parent-tg)))
    ;; Wait if a faulting child is mid-claim (interrupts disabled -> nanoseconds)
    (let spin-err ()
      (when (fx= (:- (__atomic-struct-ref n 6 1) :fixnum) 1)
        (__cpu-relax!)
        (spin-err)))
    (if (fx= (:- (__atomic-struct-ref n 6 1) :fixnum) 2)
      (raise (&Nursery-first-err n))
      parent-res)))

;;;============================================================================
;;; 2. Lock-Free Dynamic Chunk-Stealing Parallel Combinators on Native Threads

(def (%resolve-workers workers)
  => :fixnum
  (let ((w (if (and (fixnum? workers) (fx> workers 0))
             workers
             (##current-vm-processor-count))))
    (if (and (fixnum? w) (fx> w 0)) (:- w :fixnum) 1)))

(def (%choose-chunk (len :- :fixnum) (nworkers :- :fixnum))
  => :fixnum
  ;; Target ~8 chunks per worker for dynamic load balancing across P/E cores,
  ;; capped at 64 items per atomic fetch-add to keep contention near zero.
  (let ((c (fxquotient len (fx* nworkers 8))))
    (cond
     ((fx<= c 1) 1)
     ((fx> c 64) 64)
     (else c))))

;; Shared lazy-sync helpers for parallel-for / parallel-reduce completion barrier.
;; ctrl layout (80 words, 128B isolated):
;;   ctrl[0]  = next chunk cursor (parallel-for)
;;   ctrl[16] = cancelled flag (0/1, SeqCst)
;;   ctrl[32] = err-state (0=none, 1=claiming, 2=published)
;;   ctrl[48] = remaining helpers count (nw - 1 -> 0, SeqCst FAA)
;;   ctrl[64] = waiter flag (0=not parked, 1=parking/parked, SeqCst)
(def (%pfor-ensure-sync! (sync-box :- :vector))
  (let ((s (__atomic-slot-load sync-box 0 1)))
    (if s
      s
      (let* ((cand (cons (make-mutex 'parallel-for) (make-condition-variable 'parallel-for)))
             (prev (__atomic-slot-cas! sync-box 0 #f cand 3)))
        (if prev prev cand)))))

(def (%pfor-wake! (sync-box :- :vector))
  (let ((sync (__atomic-slot-load sync-box 0 1)))
    (when sync
      (let ((mx (##car sync))
            (cv (##cdr sync)))
        (cond-expand
         (gerbil-smp
          (with-internal-mutex-uninterruptible! mx
            (macro-mutex-unlock! mx)
            (##condvar-signal-no-reschedule! cv #t)))
         (else
          (mutex-lock! mx)
          (condition-variable-broadcast! cv)
          (mutex-unlock! mx)))))))

(def (%pfor-park-step! (ctrl :- :vector) mx cv)
  (cond-expand
   (gerbil-smp
    (with-internal-mutex-cancellable! mx
      (if (or (##fx> (:- (__atomic-fx-load ctrl 16 4) :fixnum) 0)
              (##fx<= (:- (__atomic-fx-load ctrl 48 4) :fixnum) 0))
        (begin
          (macro-mutex-unlock! mx)
          #t)
        (begin
          (##mutex-signal-and-condvar-wait! mx cv #t)
          #f))))
   (else
    (mutex-lock! mx)
    (if (or (fx> (:- (__atomic-fx-load ctrl 16 4) :fixnum) 0)
            (fx<= (:- (__atomic-fx-load ctrl 48 4) :fixnum) 0))
      (begin
        (mutex-unlock! mx)
        #t)
      (begin
        (mutex-unlock! mx cv)
        #f)))))

(def (%pfor-wait-helpers! (ctrl :- :vector) (sync-box :- :vector))
  ;; Brief spin avoids mutex/condvar allocation on balanced parallel loops
  (let spin ((k 128))
    (cond
     ((or (fx> (:- (__atomic-fx-load ctrl 16 4) :fixnum) 0)
          (fx<= (:- (__atomic-fx-load ctrl 48 4) :fixnum) 0))
      (void))
     ((fx> k 0)
      (__cpu-relax!)
      (spin (fx- k 1)))
     (else
      (let* ((sync (%pfor-ensure-sync! sync-box))
             (mx (##car sync))
             (cv (##cdr sync)))
        (__atomic-fx-store! ctrl 64 1 4)
        (let wait-loop ()
          (unless (%pfor-park-step! ctrl mx cv)
            (wait-loop)))
        (__atomic-fx-store! ctrl 64 0 2))))))

(def (%pfor-record-error! (ctrl :- :vector) (err-box :- :vector) (sync-box :- :vector) exc)
  (let ()
    (declare (not interrupts-enabled))
    (when (##fx= (:- (__atomic-fx-cas! ctrl 32 0 1 3) :fixnum) 0)
      (##vector-set! err-box 0 exc)
      (__atomic-fx-store! ctrl 32 2 4)))
  (__atomic-fx-store! ctrl 16 1 4)
  (when (fx> (:- (__atomic-fx-load ctrl 64 4) :fixnum) 0)
    (%pfor-wake! sync-box)))

(def (%pfor-check-error! (ctrl :- :vector) (err-box :- :vector))
  (let spin-err ()
    (when (fx= (:- (__atomic-fx-load ctrl 32 1) :fixnum) 1)
      (__cpu-relax!)
      (spin-err)))
  (when (fx= (:- (__atomic-fx-load ctrl 32 1) :fixnum) 2)
    (raise (##vector-ref err-box 0))))

;; Lock-free dynamic chunk-stealing range loop [start, end).
;; Caller executes as worker 0 alongside (min(workers, len) - 1) helper threads.
;; First error cancels all workers, reaps helpers cleanly, and re-raises.
(def (parallel-for (start : :fixnum)
                   (end   : :fixnum)
                   (f     : :procedure)
                   workers: (workers : :t := (##current-vm-processor-count)))
  => :void
  (let ((len (fx- end start)))
    (cond
     ((fx<= len 0) (void))
     ((or (fx= len 1) (fx<= (%resolve-workers workers) 1))
      (let loop ((i start))
        (when (fx< i end)
          (f i)
          (loop (fx+ i 1))))
      (void))
     (else
      (let* ((nw (min (%resolve-workers workers) len))
             (chunk (%choose-chunk len nw))
             (ctrl (make-vector 80 0))
             (err-box (vector #f))
             (sync-box (vector #f))
             (parent-tg (current-thread-group))
             (tgroup (make-thread-group 'parallel-for parent-tg))
             (waited? #f)
             (run-worker
              (lambda ()
                (with-catch
                 (lambda (e)
                   (%pfor-record-error! ctrl err-box sync-box e))
                 (lambda ()
                   (let grab ()
                     (when (fx= (:- (__atomic-fx-load ctrl 16 1) :fixnum) 0)
                       (let ((lo (:- (__atomic-fx-fetch-add! ctrl 0 chunk 0) :fixnum)))
                         (when (fx< lo len)
                           (let ((hi (min len (fx+ lo chunk))))
                             (let inner ((i lo))
                               (when (and (fx< i hi)
                                          (fx= (:- (__atomic-fx-load ctrl 16 0) :fixnum) 0))
                                 (f (fx+ start i))
                                 (inner (fx+ i 1)))))
                           (grab)))))))))
             (helper-thunk
              (lambda ()
                (run-worker)
                (when (and (fx= (:- (__atomic-fx-fetch-sub! ctrl 48 1 4) :fixnum) 1)
                           (fx> (:- (__atomic-fx-load ctrl 64 4) :fixnum) 0))
                  (%pfor-wake! sync-box)))))
        (##vector-set! ctrl 48 (fx- nw 1))
        (unwind-protect
          (begin
            (let spawn-loop ((w 1))
              (when (fx< w nw)
                (spawn-thread helper-thunk 'parallel-worker tgroup)
                (spawn-loop (fx+ w 1))))
            ;; Caller participates as worker 0
            (run-worker)
            (%pfor-wait-helpers! ctrl sync-box)
            (set! waited? #t))
          (unwind-protect
            (when (or (not waited?)
                      (fx> (:- (__atomic-fx-load ctrl 16 4) :fixnum) 0))
              (thread-group-kill! tgroup))
            (%tgroup-detach-from-parent! tgroup parent-tg)))
        (%pfor-check-error! ctrl err-box)
        (void))))))

(def (parallel-for-each (f : :procedure)
                        (lst : :list)
                        workers: (workers : :t := (##current-vm-processor-count)))
  => :void
  (let* ((items (list->vector lst))
         (len (vector-length items)))
    (parallel-for 0 len
                  (lambda (i) (f (##vector-ref items i)))
                  workers: workers)
    (void)))

(def (parallel-map (f : :procedure)
                   (lst : :list)
                   workers: (workers : :t := (##current-vm-processor-count)))
  => :list
  (let* ((items (list->vector lst))
         (len (vector-length items)))
    (if (fx= len 0)
      '()
      (let ((out (make-vector len #f)))
        (parallel-for 0 len
                      (lambda (i)
                        (vector-set! out i (f (##vector-ref items i))))
                      workers: workers)
        (:- (vector->list out) :list)))))

;; Deterministic lock-free parallel reduction over `lst`:
;; partitions work into `nw` contiguous blocks (order-preserving for associative `combine`),
;; executes blocks across native threads with caller as worker 0, and folds results in order.
(def (parallel-reduce (f       : :procedure)
                      init
                      (combine : :procedure)
                      (lst     : :list)
                      workers: (workers : :t := (##current-vm-processor-count)))
  (let* ((items (list->vector lst))
         (len (vector-length items)))
    (cond
     ((fx= len 0) init)
     ((or (fx= len 1) (fx<= (%resolve-workers workers) 1))
      (let loop ((i 0) (acc init))
        (if (fx< i len)
          (loop (fx+ i 1) (combine acc (f (##vector-ref items i))))
          acc)))
     (else
      (let* ((nw (min (%resolve-workers workers) len))
             (partials (make-vector nw #f))
             (has-val (make-vector nw #f))
             (ctrl (make-vector 80 0))
             (err-box (vector #f))
             (sync-box (vector #f))
             (parent-tg (current-thread-group))
             (tgroup (make-thread-group 'parallel-reduce parent-tg))
             (waited? #f)
             (run-slice
              (lambda (wid)
                (let ((lo (fxquotient (fx* wid len) nw))
                      (hi (fxquotient (fx* (fx+ wid 1) len) nw)))
                  (when (fx< lo hi)
                    (with-catch
                     (lambda (e)
                       (%pfor-record-error! ctrl err-box sync-box e))
                     (lambda ()
                       (let loop ((i (fx+ lo 1))
                                  (acc (f (##vector-ref items lo))))
                         (if (and (fx< i hi)
                                  (fx= (:- (__atomic-fx-load ctrl 16 0) :fixnum) 0))
                           (loop (fx+ i 1) (combine acc (f (##vector-ref items i))))
                           (begin
                             (vector-set! partials wid acc)
                             (vector-set! has-val wid #t)))))))))))
        (##vector-set! ctrl 48 (fx- nw 1))
        (unwind-protect
          (begin
            (let spawn-loop ((w 1))
              (when (fx< w nw)
                (let ((wid w))
                  (spawn-thread
                   (lambda ()
                     (run-slice wid)
                     (when (and (fx= (:- (__atomic-fx-fetch-sub! ctrl 48 1 4) :fixnum) 1)
                                (fx> (:- (__atomic-fx-load ctrl 64 4) :fixnum) 0))
                       (%pfor-wake! sync-box)))
                   'parallel-reduce
                   tgroup)
                  (spawn-loop (fx+ w 1)))))
            (run-slice 0)
            (%pfor-wait-helpers! ctrl sync-box)
            (set! waited? #t))
          (unwind-protect
            (when (or (not waited?)
                      (fx> (:- (__atomic-fx-load ctrl 16 4) :fixnum) 0))
              (thread-group-kill! tgroup))
            (%tgroup-detach-from-parent! tgroup parent-tg)))
        (%pfor-check-error! ctrl err-box)
        (let fold ((w 0) (acc init))
          (if (fx< w nw)
            (if (##vector-ref has-val w)
              (fold (fx+ w 1) (combine acc (##vector-ref partials w)))
              (fold (fx+ w 1) acc))
            acc)))))))
