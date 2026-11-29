;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Buffered IO cache capacity and ownership tests
(import :std/cache
        :std/error
        :std/iter
        :std/test
        ./cache)
(export cache-test)

;; Leave unrelated global caches alone, including the BIO exponent cache.
(defrule (with-empty-buffer-cache body ...)
  (begin
    (CacheOps-flush! (make-CacheOps __buffer-cache))
    (unwind-protect
      (begin body ...)
      (CacheOps-flush! (make-CacheOps __buffer-cache)))))

(def cache-test
  (test-suite "BIO buffer cache"
    (test-case "13-byte return cannot satisfy a 16-byte request"
      (with-empty-buffer-cache
        (let (original (make-u8vector 13))
          (buffer-cache.put! original)
          (let (larger (buffer-cache.get 16))
            (check (fx>= (u8vector-length larger) 16) => #t)
            (let (reused (buffer-cache.get 8))
              ;; Ownership has transferred back before inspecting identity/size.
              (check-eq? reused original)
              (check (u8vector-length reused) => 8)
              (buffer-cache.put! reused)
              (let (same (buffer-cache.get 8))
                (check-eq? same reused)
                (buffer-cache.put! same)))
            (buffer-cache.put! larger)))))

    (test-case "power boundaries and mixed returned capacities"
      (with-empty-buffer-cache
        (for (size '(1 2 3 4 7 8 9 13 15 16 17 31 32 33 63 64 65 127 128 129))
          (CacheOps-flush! (make-CacheOps __buffer-cache))
          (let* ((original (make-u8vector size))
                 (floor-size (fxshift 1 (fx- (integer-length size) 1))))
            (buffer-cache.put! original)
            (let (larger (and (not (fx= size floor-size))
                             (buffer-cache.get size)))
              (when larger
                (check (fx>= (u8vector-length larger) size) => #t))
              (let (reused (buffer-cache.get floor-size))
                (check-eq? reused original)
                (check (u8vector-length reused) => floor-size)
                (buffer-cache.put! reused))
              (when larger
                (buffer-cache.put! larger)))))))

    (test-case "empty buffers and negative requests"
      (with-empty-buffer-cache
        (let (ops (make-CacheOps __buffer-cache))
          (check (u8vector-length (buffer-cache.get 0)) => 0)
          (buffer-cache.put! (make-u8vector 0))
          (check (CacheOps-size ops) => 0)
          (check-exception (buffer-cache.get -1) Error?)
          (check-exception (buffer-cache.get -1024) Error?)
          (check (CacheOps-size ops) => 0))))

    (test-case "repeated mixed-size churn never returns undersized buffers"
      (with-empty-buffer-cache
        (for (round (in-range 32))
          (let (buffers
                (for/fold (buffers []) (size (in-range 1 130))
                  (let (buf (buffer-cache.get size))
                    (check (fx>= (u8vector-length buf) size) => #t)
                    (cons buf buffers))))
            (for (buf (reverse! buffers))
              (buffer-cache.put! buf))))))

    (test-case "expt-cache caches bignums and handles out-of-range lengths"
      (let (ops (make-CacheOps __expt-cache))
        (CacheOps-flush! ops)
        (check (CacheOps-size ops) => 0)
        (check (expt-cache.get 0) => 1)
        (check (expt-cache.get 8) => 256)
        (check (expt-cache.get 64) => (expt 2 64))
        (let (cached (expt-cache.get 64))
          (check-eq? (expt-cache.get 64) cached))
        (check (fx>= (CacheOps-size ops) 1) => #t)
        (check (expt-cache.get 65) => (expt 2 65))
        (check (expt-cache.get 128) => (expt 2 128))))

    (test-case "concurrent SMP buffer-cache stress preserves capacities"
      (with-empty-buffer-cache
        (let* ((vm-cores (##current-vm-processor-count))
               (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                              (let ((v (and s (string->number s))))
                                (if (and (fixnum? v) (fx> v 0)) v 0))))
               (pcount (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
               (nworkers (fx* pcount 2))
               (sizes #(1 4 8 13 16 64 256 1024 4096 32768))
               (nsizes (vector-length sizes))
               (workers
                (for/collect (w (in-range nworkers))
                  (spawn
                   (lambda ()
                     (let loop ((i 0))
                       (when (fx< i 500)
                         (let* ((sz (vector-ref sizes (fxmodulo (fx+ i w) nsizes)))
                                (buf (buffer-cache.get sz)))
                           (unless (fx>= (u8vector-length buf) sz)
                             (error "undersized buffer" sz (u8vector-length buf)))
                           (u8vector-set! buf 0 (fxand i #xff))
                           (buffer-cache.put! buf)
                           (loop (fx+ i 1)))))
                     'ok)))))
          (for (t workers)
            (check (thread-join! t 30.0 'hung) => 'ok)))))

    (test-case "sharded buffer-cache reuses across threads and tracks size/flush accurately"
      (with-empty-buffer-cache
        (let* ((vm-cores (##current-vm-processor-count))
               (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                              (let ((v (and s (string->number s))))
                                (if (and (fixnum? v) (fx> v 0)) v 0))))
               (pcount (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
               (ops (make-CacheOps __buffer-cache))
               (n (fx* pcount 2))
               (originals (for/collect (_ (in-range n)) (make-u8vector 1024)))
               (putters
                (for/collect (buf originals)
                  (spawn (lambda () (buffer-cache.put! buf) 'ok)))))
          (for (t putters)
            (check (thread-join! t 30.0 'hung) => 'ok))
          (check (CacheOps-size ops) => n)
          (let (got (for/collect (_ (in-range n)) (buffer-cache.get 1024)))
            (check (CacheOps-size ops) => 0)
            (for (buf got)
              (check (not (not (memq buf originals))) => #t))
            (for (buf got)
              (buffer-cache.put! buf))
            (check (CacheOps-size ops) => n)
            (CacheOps-flush! ops)
            (check (CacheOps-size ops) => 0)))))

    (test-case "async-abort storm during buffer-cache and expt-cache spinlock ops never deadlocks"
      (with-empty-buffer-cache
        (let* ((vm-cores (##current-vm-processor-count))
               (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                              (let ((v (and s (string->number s))))
                                (if (and (fixnum? v) (fx> v 0)) v 0))))
               (pcount (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
               (nworkers (fx* pcount 2))
               (eops (make-CacheOps __expt-cache))
               (bops (make-CacheOps __buffer-cache))
               (workers
                (for/collect (w (in-range nworkers))
                  (spawn
                   (lambda ()
                     (let ((i 0))
                       (let outer ()
                         (with-catch
                          (lambda (_) (outer))
                          (lambda ()
                            (let loop ()
                              (when (fx< i 120)
                                (let ((cur i))
                                  (set! i (fx+ cur 1))
                                  (when (fx= (fxmodulo cur 25) 0)
                                    (CacheOps-flush! eops))
                                  (let ((e (expt-cache.get (fx+ 1 (fxmodulo (fx+ w cur) 32)))))
                                    (unless (> e 0) (error "bad expt" e)))
                                  (let ((buf (buffer-cache.get (fxshift 1 (fx+ 3 (fxmodulo (fx+ w cur) 8))))))
                                    (buffer-cache.put! buf)))
                                (loop)))))))
                     'ok)))))
          (for (k (in-range 60))
            (let ((target (list-ref workers (fxmodulo k (fxquotient nworkers 2)))))
              (with-catch void
                (lambda ()
                  (##thread-intr! target #t (lambda () (raise 'cache-aborted))))))
            (thread-sleep! 0.0003))
          (for (t workers)
            (let ((r (with-catch
                      (lambda (e)
                        (if (and (uncaught-exception? e)
                                 (eq? (uncaught-exception-reason e) 'cache-aborted))
                          'aborted
                          (raise e)))
                      (lambda () (thread-join! t 30.0 'hung)))))
              (check (or (eq? r 'ok) (eq? r 'aborted)) => #t)))
          (CacheOps-flush! bops)
          (check (CacheOps-size bops) => 0)
          (check (expt-cache.get 10) => 1024))))))
