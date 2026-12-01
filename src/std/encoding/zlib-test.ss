;;; -*- Gerbil -*-
;;; © vyzo
;;; zlib tests
(import :std/build-config)
(cond-expand
  (config-have-zlib
   (import :std/test
           :std/error
           :std/iter
           :std/io
           :std/io/bio/buffer
           :std/io/bio/cache
           :std/io/util
           :std/sync/barrier
           ./zlib)
   (export zlib-test)

   (def zlib-test
     (test-suite "zlib"
       (test-case "small"
         (let (data (string->utf8 "the quick brown fox jumped over the fence"))
           (check (uncompress (compress data)) => data)
           (check (uncompress (compress-gz data)) => data)))
       (test-case "large"
         (let* ((data (string->utf8 "the quick brown fox jumped over the fence"))
                (data (append-u8vectors
                        (for/fold (r []) (i (in-range 10000))
                          (cons data r)))))
           (check (uncompress (compress data)) => data)
           (check (uncompress (compress-gz data)) => data)))
       (test-case "SMP concurrent zlib read/write/close/detach storm (zero double-put/UAF)"
         (let* ((vm-cores (##current-vm-processor-count))
                (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                               (let ((v (and s (string->number s))))
                                 (if (and (fixnum? v) (fx> v 0)) v 0))))
                (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
                (nworkers (fx* 2 cores))
                (sample (string->utf8 "gerbil-smp-zlib-concurrent-stress-payload"))
                (compressed (compress sample)))
           ;; A. Concurrent inflate read vs close
           (let loop ((round 0))
             (when (fx< round 8)
               (let* ((in (open-buffered-reader compressed))
                      (zr (open-inflate-reader in))
                      (bar (make-barrier (fx+ nworkers 1)))
                      (workers
                       (let mk ((i 0) (acc []))
                         (if (fx< i nworkers)
                           (mk (fx+ i 1)
                               (cons
                                (spawn/name `(smp-zlib-rd ,round ,i)
                                  (lambda ()
                                    (barrier-post! bar)
                                    (barrier-wait! bar)
                                    (with-catch
                                     (lambda (e)
                                       (unless (or (io-closed-error? e) (io-error? e))
                                         (raise e)))
                                     (lambda ()
                                       (if (fx= (fxmodulo i 2) 0)
                                         (Reader-read zr (make-u8vector 64))
                                         (Closer-close zr))))
                                    'ok))
                                acc))
                           acc))))
                 (barrier-post! bar)
                 (barrier-wait! bar)
                 (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
                 (Closer-close zr))
               (loop (fx+ round 1))))
           ;; B. Concurrent deflate write vs close/detach
           (let loop ((round 0))
             (when (fx< round 8)
               (let* ((out (open-buffered-writer #f))
                      (zw (open-deflate-writer out))
                      (bar (make-barrier (fx+ nworkers 1)))
                      (workers
                       (let mk ((i 0) (acc []))
                         (if (fx< i nworkers)
                           (mk (fx+ i 1)
                               (cons
                                (spawn/name `(smp-zlib-wr ,round ,i)
                                  (lambda ()
                                    (barrier-post! bar)
                                    (barrier-wait! bar)
                                    (with-catch
                                     (lambda (e)
                                       (unless (or (io-closed-error? e) (io-error? e))
                                         (raise e)))
                                     (lambda ()
                                       (case (fxmodulo i 3)
                                         ((0) (Writer-write zw sample))
                                         ((1) (Closer-close zw))
                                         (else (buffer-detach! zw)))))
                                    'ok))
                                acc))
                           acc))))
                 (barrier-post! bar)
                 (barrier-wait! bar)
                 (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
                 (Closer-close zw))
               (loop (fx+ round 1))))
           ;; C. Concurrent compress / compress-gz / uncompress (including corrupt input)
           ;;    must close readers/writers cleanly and preserve buffer-cache integrity.
           (let* ((bad-payload #u8(255 254 253 252 0 1 2 3))
                  (bar (make-barrier (fx+ nworkers 1)))
                  (workers
                   (let mk ((i 0) (acc []))
                     (if (fx< i nworkers)
                       (mk (fx+ i 1)
                           (cons
                            (spawn/name `(smp-zlib-oneshot ,i)
                              (lambda ()
                                (barrier-post! bar)
                                (barrier-wait! bar)
                                (let lp ((k 0))
                                  (when (fx< k 16)
                                    (let ((c (if (fx= (fxmodulo k 2) 0)
                                               (compress sample)
                                               (compress-gz sample))))
                                      (check (uncompress c) => sample))
                                    (check-exception (uncompress bad-payload) true)
                                    (lp (fx+ k 1))))
                                'ok))
                            acc))
                       acc))))
             (barrier-post! bar)
             (barrier-wait! bar)
             (for-each (lambda (th) (check (thread-join! th 10.0) => 'ok)) workers))
           ;; D. Verify global buffer-cache has zero aliased/double-put u8vectors
           (let ((seen (make-hash-table-eq))
                 (bufs []))
             (unwind-protect
               (let lp ((i 0))
                 (when (fx< i 32)
                   (let ((b (buffer-cache.get default-buffer-size)))
                     (check (hash-key? seen b) => #f)
                     (hash-put! seen b #t)
                     (set! bufs (cons b bufs))
                     (lp (fx+ i 1)))))
               (for-each (lambda (b) (buffer-cache.put! b)) bufs)))))))))
