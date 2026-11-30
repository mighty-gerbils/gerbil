;;; -*- Gerbil -*-
;;; © vyzo
;;; io utilities test
(import :std/test
        :std/error
        :std/interface
        :std/sync/barrier
        ./interface
        ./util
        ./file
        ./tempfile
        ./bio/api
        ./bio/cache)
(export io-util-test)

(def text "the quick brown fox jumped over the fence")
(def text-length (string-length text))

(defstruct failing-reader ((chunks : :fixnum)) final: #t)
(implement
  (Closer (failing-reader (close (lambda (self) (void)))))
  (Reader
   (failing-reader
    (read (lambda (self buf start end need)
            (if (fx> self.chunks 0)
              (begin
                (set! self.chunks (fx- self.chunks 1))
                (fx- end start))
              (raise-io-error failing-reader "injected read failure")))))))

(def io-util-test
  (test-suite "io utilities"
    (test-case "io-copy!"
      (call-with-temporary-file-name "input"
        (lambda (input-path)
          (call-with-temporary-file-name "output"
            (lambda (output-path)
              ;; first create the input file
              (call-with-output-file input-path
                (lambda (port) (display text port)))
              ;; open reader and writer and copy
              (let ((reader (open-file-reader input-path))
                    (writer (open-file-writer output-path)))
                (check (io-copy! reader writer) => text-length)
                (Reader-close reader)
                (Writer-close writer)
                (check (read-file-string output-path) => text)))))))

    (test-case "io-copy! with buffered reader/writer"
      (call-with-temporary-file-name "input"
        (lambda (input-path)
          (call-with-temporary-file-name "output"
            (lambda (output-path)
              ;; first create the input file
              (call-with-output-file input-path
                (lambda (port) (display text port)))
              ;; open reader and writer and copy
              (let ((reader (open-buffered-reader (open-file-reader input-path)))
                    (writer (open-buffered-writer (open-file-writer output-path))))
                (check (io-copy! reader writer) => text-length)
                (BufferedReader-close reader)
                (BufferedWriter-close writer)
                (check (read-file-string output-path) => text)))))))

    (test-case "SMP io-copy! and read-all-from-reader error unwind zero buffer-cache leak/aliasing"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores))
             (bar (make-barrier (fx+ nworkers 1)))
             (workers
              (let mk ((i 0) (acc []))
                (if (fx< i nworkers)
                  (mk (fx+ i 1)
                      (cons
                       (spawn/name `(smp-io-util ,i)
                         (lambda ()
                           (barrier-post! bar)
                           (barrier-wait! bar)
                           (let lp ((k 0))
                             (when (fx< k 16)
                               (check-exception
                                (read-all-from-reader (Reader (make-failing-reader 2)) small-buffer-size)
                                io-error?)
                               (let ((mw (open-buffered-writer #f)))
                                 (unwind-protect
                                   (check-exception
                                    (io-copy! (Reader (make-failing-reader 1)) mw default-buffer-size)
                                    io-error?)
                                   (BufferedWriter-close mw)))
                               (check-exception
                                (call-with-buffered-writer 'string
                                  (lambda (w)
                                    (BufferedWriter-write-string-utf8 w "partial")
                                    (raise-io-error call-with-buffered-writer "injected write failure")))
                                io-error?)
                               (lp (fx+ k 1))))
                           'ok))
                       acc))
                  acc))))
        (barrier-post! bar)
        (barrier-wait! bar)
        (for-each (lambda (th) (check (thread-join! th 10.0) => 'ok)) workers)
        ;; Verify global buffer-cache has zero duplicate/aliased buffers for both sizes
        (for-each
          (lambda (sz)
            (let ((seen (make-hash-table-eq))
                  (bufs []))
              (unwind-protect
                (let lp ((i 0))
                  (when (fx< i 32)
                    (let ((b (buffer-cache.get sz)))
                      (check (u8vector-length b) => sz)
                      (check (hash-key? seen b) => #f)
                      (hash-put! seen b #t)
                      (set! bufs (cons b bufs))
                      (lp (fx+ i 1)))))
                (for-each (lambda (b) (buffer-cache.put! b)) bufs))))
          [small-buffer-size default-buffer-size])))))
