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
;;; 1. Structured Thread Nursery (Zero Orphaned Threads + First-Error Teardown)

;; Inline atomic slots on Nursery:
;;   slot 2 = active    (count of live tasks + 1 for parent scope)
;;   slot 3 = cancelled (0 = live, 1 = cancelled/faulted)
(defstruct Nursery
  ((tgroup    :- :thread-group)
   (active    :- :fixnum)
   (cancelled :- :fixnum)
   (mx        :- :mutex)
   (cv        :- :condvar)
   first-err
   (has-err?  :- :boolean))
  final: #t)

(defalias nursery? Nursery?)

(def (%nursery-active-add! (n :- Nursery) (delta :- :fixnum))
  => :fixnum
  (let loop ()
    (let ((cur (:- (__atomic-struct-ref n 2 3) :fixnum)))
      (if (fx= (:- (__atomic-struct-cas! n 2 cur (fx+ cur delta) 3) :fixnum) cur)
        cur
        (loop)))))

(def (nursery-cancelled? (n : Nursery))
  => :boolean
  (fx> (:- (__atomic-struct-ref n 3 1) :fixnum) 0))

(def (%nursery-record-error! (n :- Nursery) exc)
  (__atomic-struct-set! n 3 1 2)
  (mutex-lock! n.mx)
  (unless n.has-err?
    (set! n.has-err? #t)
    (set! n.first-err exc))
  (condition-variable-broadcast! n.cv)
  (mutex-unlock! n.mx))

(def (nursery-cancel! (n : Nursery))
  => :void
  (__atomic-struct-set! n 3 1 2)
  (mutex-lock! n.mx)
  (condition-variable-broadcast! n.cv)
  (mutex-unlock! n.mx)
  (void))

(def (%nursery-child-done! (n :- Nursery))
  (let ((prev (%nursery-active-add! n -1)))
    (when (fx= prev 1)
      (mutex-lock! n.mx)
      (condition-variable-broadcast! n.cv)
      (mutex-unlock! n.mx))))

(def (nursery-spawn/name (n : Nursery) name (f : :procedure) . args)
  => :thread
  (%nursery-active-add! n 1)
  (spawn-actor
   (lambda ()
     (with-catch
      (lambda (e)
        (%nursery-record-error! n e)
        (%nursery-child-done! n))
      (lambda ()
        (if (null? args) (f) (apply f args))
        (%nursery-child-done! n))))
   '()
   name
   n.tgroup))

(def (nursery-spawn (n : Nursery) (f : :procedure) . args)
  => :thread
  (if (null? args)
    (nursery-spawn/name n 'nursery-task f)
    (:- (apply nursery-spawn/name n 'nursery-task f args) :thread)))

(def (with-nursery (proc : :procedure) name: (name : :t := 'nursery))
  (let* ((tgroup (make-thread-group name (current-thread-group)))
         (n (Nursery tgroup
                     1
                     0
                     (make-mutex 'nursery)
                     (make-condition-variable 'nursery)
                     #f
                     #f))
         (parent-res #f))
    (with-catch
     (lambda (e) (%nursery-record-error! n e))
     (lambda () (set! parent-res (proc n))))
    ;; Release parent scope token
    (%nursery-active-add! n -1)
    ;; Wait until all spawned threads finish OR first error / explicit cancel
    (let wait-loop ()
      (mutex-lock! (&Nursery-mx n))
      (cond
       ((or (&Nursery-has-err? n)
            (fx> (:- (__atomic-struct-ref n 3 1) :fixnum) 0))
        (mutex-unlock! (&Nursery-mx n))
        (thread-group-kill! tgroup))
       ((fx> (:- (__atomic-struct-ref n 2 1) :fixnum) 0)
        (mutex-unlock! (&Nursery-mx n) (&Nursery-cv n))
        (wait-loop))
       (else
        (mutex-unlock! (&Nursery-mx n)))))
    ;; Guarantee zero orphaned threads remain in child thread-group
    (thread-group-kill! tgroup)
    (if (&Nursery-has-err? n)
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
             ;; 128B-padded control vector:
             ;;   ctrl[0]  = next index cursor (atomic FAA)
             ;;   ctrl[16] = cancelled flag (0/1)
             ;;   ctrl[32] = error claimed latch (0/1)
             (ctrl (make-vector 48 0))
             (err-box (vector #f #f))
             (tgroup (make-thread-group 'parallel-for (current-thread-group)))
             (run-worker
              (lambda ()
                (with-catch
                 (lambda (e)
                   (__atomic-fx-store! ctrl 16 1 2)
                   (when (fx= (:- (__atomic-fx-cas! ctrl 32 0 1 3) :fixnum) 0)
                     (##vector-set! err-box 0 #t)
                     (##vector-set! err-box 1 e)))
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
                           (grab))))))))))
        (let ((helpers
               (let spawn-loop ((w 1) (acc '()))
                 (if (fx< w nw)
                   (spawn-loop (fx+ w 1)
                               (cons (spawn-thread run-worker ['parallel-worker w] tgroup)
                                     acc))
                   acc))))
          ;; Caller participates as worker 0
          (run-worker)
          (if (fx> (:- (__atomic-fx-load ctrl 16 1) :fixnum) 0)
            (thread-group-kill! tgroup)
            (for-each (lambda (t) (ignore-errors (thread-join! t))) helpers))
          (thread-group-kill! tgroup)
          (when (##vector-ref err-box 0)
            (raise (##vector-ref err-box 1)))
          (void)))))))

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
             (ctrl (make-vector 32 0))
             (err-box (vector #f #f))
             (tgroup (make-thread-group 'parallel-reduce (current-thread-group)))
             (run-slice
              (lambda (wid)
                (let ((lo (fxquotient (fx* wid len) nw))
                      (hi (fxquotient (fx* (fx+ wid 1) len) nw)))
                  (when (fx< lo hi)
                    (with-catch
                     (lambda (e)
                       (__atomic-fx-store! ctrl 0 1 2)
                       (when (fx= (:- (__atomic-fx-cas! ctrl 16 0 1 3) :fixnum) 0)
                         (##vector-set! err-box 0 #t)
                         (##vector-set! err-box 1 e)))
                     (lambda ()
                       (let loop ((i (fx+ lo 1))
                                  (acc (f (##vector-ref items lo))))
                         (if (and (fx< i hi)
                                  (fx= (:- (__atomic-fx-load ctrl 0 0) :fixnum) 0))
                           (loop (fx+ i 1) (combine acc (f (##vector-ref items i))))
                           (begin
                             (vector-set! partials wid acc)
                             (vector-set! has-val wid #t)))))))))))
        (let ((helpers
               (let spawn-loop ((w 1) (acc '()))
                 (if (fx< w nw)
                   (let ((wid w))
                     (spawn-loop (fx+ w 1)
                                 (cons (spawn-thread (lambda () (run-slice wid))
                                                     ['parallel-reduce wid]
                                                     tgroup)
                                       acc)))
                   acc))))
          (run-slice 0)
          (if (fx> (:- (__atomic-fx-load ctrl 0 1) :fixnum) 0)
            (thread-group-kill! tgroup)
            (for-each (lambda (t) (ignore-errors (thread-join! t))) helpers))
          (thread-group-kill! tgroup)
          (when (##vector-ref err-box 0)
            (raise (##vector-ref err-box 1)))
          (let fold ((w 0) (acc init))
            (if (fx< w nw)
              (if (##vector-ref has-val w)
                (fold (fx+ w 1) (combine acc (##vector-ref partials w)))
                (fold (fx+ w 1) acc))
              acc))))))))
