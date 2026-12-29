;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Ending a live child with the primitive that ./process stops its children with. On its own, as
;;; ./process isn't on Windows yet.
(import :std/test)
(export process-signal-test)

;; a child that has started and goes on for a minute, unless it's ended
(def (call-with-live-child proc)
  (let (port (open-process
              [path: (path-expand "~~bin/gxi")
               arguments: ["-e" "(begin (write 'ready) (newline) (force-output) (thread-sleep! 60) (exit 3))"]]))
    (unwind-protect
      (begin
        (check (read port) => 'ready)
        (proc port (cut ##os-device-process-signal (##port-device port) <>)))
      (##os-device-process-signal (##port-device port) 9)
      (close-port port))))

(def (status port)
  (process-status port 30 'running))

(def process-signal-test
  (test-suite "signals to a child process"
    (test-case "SIGTERM ends a live child, and its status is there to wait for"
      (call-with-live-child
       (lambda (port signal)
         (check (signal 0) => 0)
         (check (process-status port .5 'running) => 'running)
         (check (signal 15) => 0)
         ;; stopping it again while it ends isn't an error
         (check (signal 15) => 0)
         (check (status port) ? (lambda (status) (not (memv status '(running 0 768)))))
         (check (signal 15) => 0))))

    (test-case "SIGKILL ends a live child"
      (call-with-live-child
       (lambda (port signal)
         (check (signal 9) => 0)
         (check (status port) => 9)
         (check (signal 9) => 0))))

    (cond-expand
      (windows
       (test-case "Windows has no SIGCONT"
         (call-with-live-child
          (lambda (port signal)
            (check (signal 18) ? negative?)
            (check (process-status port .5 'running) => 'running))))))))
