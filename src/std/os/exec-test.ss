;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; All successful process replacements run in disposable subprocesses
(import :std/test
        :std/error
        :std/format
        :std/misc/process
        :std/io/tempfile
        ./exec
        ./error)
(export exec-test)

(def (exec-child (body : :t))
  => :string
  (invoke "gxi"
    ["-e" (format "%s"
             `(begin
                (import :std/os/exec :std/os/file :std/os/device :std/os/pid)
                ,body))]
    stdout-redirection: #t))

(def exec-test
  (test-suite "OS exec family"
    (test-case "execve preserves PID, argv and the explicit environment"
      (let* ((output (exec-child
                      '(begin
                         (displayln (getpid))
                         (force-output)
                         (execve "/bin/sh"
                           '("custom-zero" "-c" "printf '%s\\n' \"$$\" \"$0\" \"$1\" \"$EXEC_VALUE\"" "custom-zero" "a b λ")
                           '("EXEC_VALUE=explicit")))))
             (lines (string-split (substring output 0 (fx1- (string-length output))) #\newline)))
        (check (car lines) => (cadr lines))
        (check (cddr lines) => '("custom-zero" "a b λ" "explicit"))))
    (test-case "execv inherits the process environment"
      (check (exec-child
              '(begin
                 (setenv "EXEC_VALUE" "inherited")
                 (execv "/bin/sh" '("sh" "-c" "printf '%s' \"$EXEC_VALUE\""))))
             => "inherited"))
    (test-case "execvp searches PATH"
      (check (exec-child
              '(begin
                 (setenv "PATH" "/bin")
                 (execvp "sh" '("sh" "-c" "printf path-search"))))
             => "path-search"))
    (test-case "replacement does not inherit the runtime heartbeat timer"
      (check (exec-child
              '(execve "/bin/sh"
                 '("sh" "-c" "i=0; while [ \"$i\" -lt 100000 ]; do i=$((i+1)); done; printf survived")
                 '()))
             => "survived"))
    (test-case "failed exec restores enabled and disabled heartbeat intervals"
      (let ((interval (make-f64vector 1)) (after (make-f64vector 1)))
        (##get-heartbeat-interval! interval 0)
        (unwind-protect!
          (for-each
           (lambda (seconds)
             (##set-heartbeat-interval! seconds)
             (check-exception (execve "/nonexistent/exec-test" '("missing") '()) os-error?)
             (##get-heartbeat-interval! after 0)
             (check (f64vector-ref after 0) => (if (negative? seconds) 0.0 seconds)))
           '(0.1 -1.0))
          (let (saved (f64vector-ref interval 0))
            (##set-heartbeat-interval! (if (zero? saved) -1.0 saved))))))
    (test-case "failure raises OSError without exposing arguments or environment"
      (call-with-temporary-directory "exec-errors"
        (lambda (directory)
          (let (path (path-expand "missing" directory))
            (try
             (execve path '("secret-argument") '("SECRET=value"))
             (error "execve unexpectedly returned")
             (catch (e)
               (check e ? os-error?)
               (check (string-contains (exception->string e) "secret-argument") => #f)
               (check (string-contains (exception->string e) "SECRET=value") => #f)))))))
    (test-case "dup2 redirects a descriptor that the replacement inherits"
      (call-with-temporary-directory "dup2-test"
        (lambda (directory)
          (let (path (path-expand "output" directory))
            (check (exec-child
                    `(begin
                       (import :std/os/fcntl)
                       (display "before")
                       (force-output)
                       (using (file (open-file-device ,path (fxior O_WRONLY O_CREAT) #o600) : FileDevice)
                         (dup2 file.fd 1))
                       (execve "/bin/sh" '("sh" "-c" "printf after") '())))
                   => "before")
            (check (read-file-string path) => "after")))))
    (test-case "dup2 raises OSError for a closed descriptor"
      (check-exception (dup2 -1 1) os-error?))
    (test-case "setsid makes the process a session leader, once"
      (check (exec-child
              '(begin
                 (display (= (setsid) (getpid)))
                 (try (setsid)
                      (catch (_) (display " again: error")))))
             => "#t again: error"))
    (test-case "FFI rejects embedded NUL before replacement"
      (check (exec-child
              '(try
                (execve "/bin/sh" (list "sh" (string (integer->char 0))) '())
                (catch (e) (display "rejected"))))
             => "rejected"))
    (cond-expand
     (linux
      (test-case "execvpe searches the caller PATH and uses the supplied environment"
        (check (exec-child
                '(begin
                   (setenv "PATH" "/bin")
                   (execvpe "sh" '("sh" "-c" "printf '%s' \"$EXEC_VALUE\"")
                     '("PATH=/missing" "EXEC_VALUE=execvpe"))))
               => "execvpe"))
      (test-case "fexecve replaces from an open executable descriptor"
        (call-with-temporary-directory "fexecve-test"
          (lambda (directory)
            (let (path (path-expand "shell" directory))
              (copy-file "/bin/sh" path)
              (invoke "chmod" ["700" path])
              (check (exec-child
                      `(using (file (open-file-device ,path O_RDONLY 0) : FileDevice)
                         (fexecve file.fd '("sh" "-c" "printf descriptor-exec") '())))
                     => "descriptor-exec")))))))))
