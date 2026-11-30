;;; -*- Gerbil -*-
;;; © vyzo
;;; chunked io tests
(import :std/test
        :std/error
        :std/io
        :std/io/bio/buffer
        :std/sync/barrier
        ./chunked)
(export chunked-test)

(def chunked-test
  (test-suite "chunked io"
    (test-case "writer"
      (def mem-writer
        (open-buffered-writer #f))
      (def chunked-writer
        (open-chunked-writer
         mem-writer))

      (check (Writer-write chunked-writer (string->utf8 "the "))
             ? fixnum?)
      (check (Writer-write chunked-writer (string->utf8 "quick "))
             ? fixnum?)
      (check (Writer-write chunked-writer (string->utf8 "brown "))
             ? fixnum?)
      (check (Writer-write chunked-writer (string->utf8 "fox."))
             ? fixnum?)
      (buffer-detach! chunked-writer)

      (check (get-memory-output-string-utf8 mem-writer)
             => "4\r\nthe \r\n6\r\nquick \r\n6\r\nbrown \r\n4\r\nfox.\r\n0\r\n\r\n"))

    (test-case "empty writer"
      (def mem-writer
        (open-buffered-writer #f))
      (def chunked-writer
        (open-chunked-writer
         mem-writer))

      (check (Writer-write chunked-writer (string->utf8 ""))
             => 0)
      (check (get-memory-output-string-utf8 mem-writer #f)
             => "")
      (buffer-detach! chunked-writer)
      (buffer-detach! chunked-writer)

      (check (get-memory-output-string-utf8 mem-writer)
             => "0\r\n\r\n"))

    (test-case "reader"
      (def mem-reader
        (open-buffered-reader
         (string->utf8
          "4\r\nthe \r\n6\r\nquick \r\n6\r\nbrown \r\n4\r\nfox.\r\n0\r\n\r\n")))
      (def chunked-reader
        (open-chunked-reader
         mem-reader))

      (check (utf8->string (read-all-from-reader chunked-reader))
             => "the quick brown fox."))

    (test-case "SMP concurrent chunked reader/writer close vs detach storm"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores)))
        (let loop ((round 0))
          (when (fx< round 12)
            (let* ((mw (open-buffered-writer #f))
                   (cw (open-chunked-writer mw))
                   (mr (open-buffered-reader
                        (string->utf8 "4\r\ntest\r\n0\r\n\r\n")))
                   (cr (open-chunked-reader mr))
                   (bar (make-barrier (fx+ nworkers 1)))
                   (workers
                    (let mk ((i 0) (acc []))
                      (if (fx< i nworkers)
                        (mk (fx+ i 1)
                            (cons
                             (spawn/name `(smp-chunked ,round ,i)
                               (lambda ()
                                 (barrier-post! bar)
                                 (barrier-wait! bar)
                                 (case (fxmodulo i 4)
                                   ((0) (ignore-errors (buffer-detach! cw)))
                                   ((1) (ignore-errors (Closer-close cw)))
                                   ((2) (ignore-errors (buffer-detach! cr)))
                                   (else (ignore-errors (Closer-close cr))))
                                 'ok))
                             acc))
                        acc))))
              (Writer-write cw (string->utf8 "hi"))
              (barrier-post! bar)
              (barrier-wait! bar)
              (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
              (ignore-errors (Closer-close mw))
              (ignore-errors (Closer-close mr)))
            (loop (fx+ round 1))))))))
