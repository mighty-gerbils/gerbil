;;; -*- Gerbil -*-
;;; © vyzo
;;; tests for std/os/pipe
(import :std/test
        :std/time/timeout
        ./device
        ./exec
        ./fcntl
        ./file
        ./pipe)
(export pipe-test)

(def (close-pipe-end (end : :t))
  => :void
  (if (OSDevice? end)
    (device-close end)
    (begin
      (__close-fd end)
      (void))))

;; open a raw device for fd while making its port fails, as a heap overflow would
(def (open-raw-device/failing-port fd)
  (let* ((global (##make-global-var '##make-raw-device-port))
         (make-port (##global-var-ref global)))
    (##global-var-set! global (lambda _ (error "injected port failure")))
    (try
     (check (try (__open-raw-device 'pipe fd DIRECTION-IN) #f
                 (catch (e) (error-message e)))
            => "injected port failure")
     (finally (##global-var-set! global make-port)))))

;; check that (close fd) leaves fd closed once: another pipe's input takes its
;; number, and survives collection; that pipe is made while fd is open, so
;; neither of its ends has the number
(def (check-closed-once close)
  (let*-values (((input output) (pipe 'none))
                ((other-input other-output) (pipe 'none)))
    (close input)
    (dup2 other-input input) ; raises if it fails
    (__close-fd other-input)
    (__close-fd output)
    (try
     (##gc) (##gc)
     (def buffer (make-u8vector 3 0))
     (check (__write other-output #u8(1 2 3) 0 3) => 3)
     (check (__read input buffer 0 3) => 3)
     (check buffer => #u8(1 2 3))
     (finally
      (__close-fd input)
      (__close-fd other-output)))))

(def pipe-test
  (test-suite "test :std/os/pipe"
    (test-case "a failed raw device port leaves the open descriptor with the caller"
      (let-values (((input output) (pipe 'none)))
        (open-raw-device/failing-port input)
        ;; collecting the device must not close the caller's fd
        (##gc) (##gc)
        (check (fcntl-getfd input) => FD_CLOEXEC)
        (check (__close-fd input) => 0)
        (__close-fd output)))
    (test-case "a failed raw device port does not close a reused descriptor"
      ;; the caller closes fd
      (check-closed-once
       (lambda (fd) (open-raw-device/failing-port fd) (__close-fd fd))))
    (test-case "a failed device wrapper does not close a reused descriptor"
      ;; a FileDevice can't be made to fail here, as it is built in place, so this
      ;; is the cleanup of pipe, pty and signal-handler after its raw port is made
      (check-closed-once
       (lambda (fd) (__close-device/fd (__open-raw-device 'pipe fd DIRECTION-IN) fd))))
    (test-case "close-on-exec is configurable for both ends in every direction"
      (for-each
       (lambda (direction)
         (for-each
          (lambda (closeonexec)
            (let-values (((input output) (pipe direction closeonexec)))
              (try
               (for-each
                (lambda (end)
                  (let (fd (if (OSDevice? end) (OSDevice-fd end) end))
                    (check (not (fxzero? (fxand (fcntl-getfd fd) FD_CLOEXEC)))
                           => closeonexec)
                    ;; Raw ends remain blocking; wrapped ends are nonblocking.
                    (check (not (fxzero? (fxand (fcntl-getfl fd) O_NONBLOCK)))
                           => (OSDevice? end))))
                [input output])
               (finally
                 (close-pipe-end input)
                 (close-pipe-end output)))))
          [#f #t]))
       '(in out inout none)))

    (test-case "bidirectional devices transfer bytes and report EOF"
      (let-values (((input output) (pipe)))
        (try
         (def data #u8(1 2 3 4))
         (def buffer (make-u8vector 4 0))
         (check (FileDevice? input) => #t)
         (check (FileDevice? output) => #t)
         (check (device-write output data 0 4) => 4)
         (device-wait-input! input (timeout->deadline 1))
         (check (device-read input buffer 0 4) => 4)
         (check buffer => data)
         (device-close output)
         (device-wait-input! input (timeout->deadline 1))
         (check (device-read input buffer 0 4) => 0)
         (finally
          (device-close input)
          (device-close output)))))

    (test-case "input direction wraps only the read end"
      (let-values (((input output-fd) (pipe 'in)))
        (try
         (check (FileDevice? input) => #t)
         (check (fixnum? output-fd) => #t)
         (check (fxzero? (fxand (fcntl-getfl (OSDevice-fd input)) O_NONBLOCK)) => #f)
         (check (fxzero? (fxand (fcntl-getfd (OSDevice-fd input)) FD_CLOEXEC)) => #f)
         (check (fxzero? (fxand (fcntl-getfd output-fd) FD_CLOEXEC)) => #f)
         (finally
          (close-pipe-end input)
          (close-pipe-end output-fd)))))

    (test-case "output direction wraps only the write end"
      (let-values (((input-fd output) (pipe 'out #f)))
        (try
         (check (fixnum? input-fd) => #t)
         (check (FileDevice? output) => #t)
         (check (fxzero? (fxand (fcntl-getfl (OSDevice-fd output)) O_NONBLOCK)) => #f)
         (check (fxzero? (fxand (fcntl-getfd input-fd) FD_CLOEXEC)) => #t)
         (check (fxzero? (fxand (fcntl-getfd (OSDevice-fd output)) FD_CLOEXEC)) => #t)
         (finally
          (close-pipe-end input-fd)
          (close-pipe-end output)))))

    (test-case "none direction returns blocking descriptors"
      (let-values (((input-fd output-fd) (pipe 'none)))
        (try
         (check (fixnum? input-fd) => #t)
         (check (fixnum? output-fd) => #t)
         (check (fxzero? (fxand (fcntl-getfl input-fd) O_NONBLOCK)) => #t)
         (check (fxzero? (fxand (fcntl-getfl output-fd) O_NONBLOCK)) => #t)
         (check (fxzero? (fxand (fcntl-getfd input-fd) FD_CLOEXEC)) => #f)
         (check (fxzero? (fxand (fcntl-getfd output-fd) FD_CLOEXEC)) => #f)
         (finally
          (close-pipe-end input-fd)
          (close-pipe-end output-fd)))))

    (test-case "invalid direction is rejected"
      (check-exception (pipe 'sideways) true))))
