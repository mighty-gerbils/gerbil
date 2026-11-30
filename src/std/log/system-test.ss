;;; -*- Gerbil -*-
;;; system logger lifecycle regressions
(import :std/interface
        :std/io/tempfile
        :std/list/walist
        :std/log
        :std/sync/barrier
        :std/sync/channel
        :std/test
        :std/time/precise
        (only-in ./system system-log-lovel))
(export system-test)

(def early-source "/std/log/system-test/early")
(def late-source "/std/log/system-test/late")
(def capture-channel (make-channel 4))

(defclass (capture-sink BasicLogger) () final: #t)
(defmethod {log capture-sink}
  (lambda (self record)
    (when (or (string=? (Record-source record) early-source)
              (string=? (Record-source record) late-source))
      (channel-try-put capture-channel record)))
  interface: Logger)
(defmethod {start! capture-sink} void interface: LogSink)
(defmethod {stop! capture-sink} void interface: LogSink)
(@implement Logger capture-sink)
(@implement LogSink capture-sink)

(def test-sink
  (LogSink
   (capture-sink name: "/std/log/system-test/capture"
                 level: VERBOSE)))

(def (channel-get/bounded channel seconds default)
  (let ((deadline (+ (##current-time-point) seconds))
        (absent (gensym)))
    (let loop ()
      (let (value (channel-try-get channel absent))
        (cond
         ((not (eq? value absent)) value)
         ((>= (##current-time-point) deadline) default)
         (else
          (thread-sleep! .01)
          (loop)))))))

(def (make-record level source message)
  (Record (current-time-coarse) level source message (wanull)))

(def system-test
  (test-suite "system logger lifecycle"
    (test-case "late sources are registered with the running logger"
      (let ((system-level (system-log-lovel))
            (missing (gensym)))
        (try
         (begin
           (set-system-log-level! VERBOSE)
           (let (early (get-logger early-source INFO))
             (add-system-sink! test-sink)
             (Logger-log early
                         (make-record INFO early-source "early-ready"))
             (let (record (channel-get/bounded capture-channel 4 missing))
               (check (eq? record missing) => #f)
               (check (Record-source record) => early-source)
               (check (Record-level record) => INFO)
               (check (Record-msg record) => "early-ready")))
           (let (late (get-logger late-source INFO))
             (check-eq? (get-logger late-source INFO) late)
             (Logger-log late
                         (make-record DEBUG late-source "filtered-debug"))
             (Logger-log late
                         (make-record INFO late-source "late-info"))
             (let (record (channel-get/bounded capture-channel 4 missing))
               (check (eq? record missing) => #f)
               (check (Record-source record) => late-source)
               (check (Record-level record) => INFO)
               (check (Record-msg record) => "late-info"))
             (check-eq? (channel-get/bounded capture-channel .1 missing)
                        missing)))
         (finally
          (set-system-log-level! system-level))))
    (test-case "SMP LogRotateSink concurrent log, start!, and idempotent stop!"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores))
             (tmpdir (make-temporary-file-name "log-rotate-smp")))
        (unwind-protect
          (let ((sink (new-log-rotate-sink
                       (LogRotateOpt
                        name: "/std/log/rotate-smp"
                        dir: tmpdir
                        file: "smp.log"
                        flush: 0.02))))
            ;; Calling stop! before start! must be a safe no-op (never thread-join! #f)
            (LogSink-stop! sink)
            (LogSink-start! sink)
            (let* ((bar (make-barrier (fx+ nworkers 1)))
                   (workers
                    (let mk ((i 0) (acc []))
                      (if (fx< i nworkers)
                        (mk (fx+ i 1)
                            (cons
                             (spawn/name `(smp-logrot-w ,i)
                               (lambda ()
                                 (barrier-post! bar)
                                 (barrier-wait! bar)
                                 (let lp ((k 0))
                                   (when (fx< k 64)
                                     (cond
                                      ((and (fx= i 0) (fx= k 32))
                                       (LogSink-stop! sink))
                                      ((and (fx= i 1) (fx= k 48))
                                       (LogSink-start! sink))
                                      (else
                                       (Logger-log sink
                                                   (make-record INFO "/std/log/rotate-smp" "msg"))))
                                     (lp (fx+ k 1))))
                                 'ok))
                             acc))
                        acc))))
              (barrier-post! bar)
              (barrier-wait! bar)
              (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers))
            ;; Double stop! must be idempotent
            (LogSink-stop! sink)
            (LogSink-stop! sink))
          (when (file-exists? tmpdir)
            (delete-file-or-directory tmpdir #t))))
      ;; Concurrent set-default-log-levels! / user-log-level / default-log-level storm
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
                       (spawn/name `(smp-log-level ,i)
                         (lambda ()
                           (barrier-post! bar)
                           (barrier-wait! bar)
                           (let lp ((k 0))
                             (when (fx< k 80)
                               (if (fx= (fxmodulo i 2) 0)
                                 (set-default-log-levels!
                                  (if (fx= (fxmodulo k 2) 0)
                                    "INFO,/smp/test:DEBUG,/smp/sub/*:WARN"
                                    "WARN,/smp/test:INFO,/smp/sub/*:ERROR"))
                                 (begin
                                   (check (fixnum? (default-log-level)) => #t)
                                   (check (fixnum? (user-log-level "/smp/test")) => #t)
                                   (check (fixnum? (user-log-level "/smp/sub/worker")) => #t)))
                               (lp (fx+ k 1))))
                           'ok))
                       acc))
                  acc))))
        (barrier-post! bar)
        (barrier-wait! bar)
        (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers))))))
