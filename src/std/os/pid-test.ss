;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        (only-in :std/misc/process run-process)
        ./pid)
(export pid-test)

(def pid-test
  (test-suite "Process identifiers"
    (test-case "this process and its parent"
      (check (getpid) => (##os-getpid))
      (check (getppid) => (##os-getppid))
      ;; the parent of a new process is this one
      (check (run-process ["/bin/sh" "-c" "echo $PPID"] coprocess: read-line) => (number->string (getpid))))))
