;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/interface
        :std/io/tempfile
        :std/os/error
        :std/os/signal
        :std/sync/completion
        :std/sync/threads
        :std/time/time
        :std/misc/ports
        :std/misc/process
        :std/shell
        :std/string/stringer
        :std/test)
(export shell-test)

(defstruct shell-label ((value :- :string)) final: #t)
(implement Stringer shell-label
  (to-string (lambda (self) self.value)))

(def (await-file (path : :string) (expected : :string))
  (let (deadline (+ (current-time-seconds) 5))
    (let loop ()
      (unless (and (file-exists? path) (equal? (read-file-string path) expected))
        (when (>= (current-time-seconds) deadline)
          (error "Timed out waiting for file contents" path expected))
        (thread-sleep! .01)
        (loop)))))

(def shell-test
  (test-suite ":std/shell"
    (test-case "literal words and lexical escapes remain individual arguments"
      (let ((program "test") (test "shadowed") (n 41))
        ($ ,program test = "test")
        ($ ,program ,(+ n 1) = 42)
        ($ test ,(shell-label "some $HOME *") = "some $HOME *")))
    (test-case "splice converts each element and preserves empty arguments"
      (let ((calls 0))
        ($ sh -c "test \"$#\" = 5 && test \"$1\" = left && test \"$2\" = '' && test \"$3\" = 'two words' && test \"$4\" = 7 && test \"$5\" = right"
           sh left ,@[] ,@(begin (set! calls (1+ calls)) ["" (shell-label "two words") 7]) right)
        (check calls => 1)))
    (test-case "intermediate output is piped and each stderr stays separate"
      (let ((first #f) (second #f))
        (check ($ sh -c "echo one >&2; printf abc"
                  :2> (lambda (p) (set! first (read-line p)))
                  :: sh -c "echo two >&2; cat"
                  :2> (lambda (p) (set! second (read-line p)))
                  :: tr a-z A-Z :> read-line)
               => "ABC")
        (check [first second] => ["one" "two"])))
    (test-case "large simultaneous input, output and diagnostics"
      (let ((data (make-string 200000 #\x)) (diagnostics #f))
        (check ($ sh -c "cat >&2; cat" :< (lambda (p) (display data p))
                  :2> (lambda (p) (set! diagnostics (read-all-as-string p)))
                  :: wc -c :> read)
               => 0)
        (check diagnostics => data)
        (check ($ cat :< (lambda (p) (display data p)) :: cat :> read-all-as-string)
               => data)))
    (test-case "early consumers, process errors and handler errors"
      (check ($ yes :: head -n 1 :> read-line) => "y")
      (check-exception ($ sh -c "exit 7" :: cat :> read-line) process-error?)
      (check-exception ($ cat :< (lambda (_) (raise 'input-error)) :: cat)
                       (cut eq? <> 'input-error))
      (check-exception ($ yes :: cat :> (lambda (_) (raise 'output-error)))
                       (cut eq? <> 'output-error)))
    (test-case "quoted operators are arguments"
      (check ($ printf "%s" "::" :> read-line) => "::"))
    (test-case "status return uses the first failing stage and preserves handler exceptions"
      (check ($! sh -c "exit 7") => 7)
      (check ($! sh -c "exit 127") => 127)
      (check ($! sh -c "kill -TERM $$") => (+ 128 SIGTERM))
      (check ($! sh -c "exit 7" :: sh -c "exit 9") => 7)
      (check ($! sh -c "exit 0" :: sh -c "exit 9") => 9)
      (let (seen #f)
        (check ($! printf done :> (lambda (port) (set! seen (read-line port)) 'ignored)) => 0)
        (check seen => "done"))
      (check-exception ($! printf done :> (lambda (_) (raise 'bad-handler)))
                       (cut eq? <> 'bad-handler))
      (check-exception ($! /no/such/gerbil-shell-test-program) (lambda (e) (and (os-error? e) (eqv? (OSError-errno e) ENOENT)))))
    (test-case "SIGPIPE is forgiven only for an observed downstream close"
      (check ($! yes :: head -n 1 :> read-line) => 0)
      (check ($! sh -c "kill -PIPE $$" :: cat) => (+ 128 SIGPIPE))
      (check-exception ($ sh -c "kill -PIPE $$" :: cat) process-error?))
    (test-case "empty PATH entries include the working directory"
      (call-with-temporary-directory "shell-path-"
        (lambda (dir)
          (create-symbolic-link "/bin/sh" (path-expand "local-test-shell" dir))
          (parameterize ((current-directory dir))
            (let (old-path (getenv "PATH" #f))
              (unwind-protect!
                (for-each
                 (lambda (path)
                   (setenv "PATH" path)
                   (check ($! local-test-shell -c "exit 3") => 3)
                   (check ($ local-test-shell -c "printf local" :> read-line) => "local"))
                 '("" "/no/such/gerbil-dir:" ":/no/such/gerbil-dir"))
                (if old-path (setenv "PATH" old-path) (setenv "PATH"))))))))
    (test-case "unhandled streams use the caller's current ports"
      (let ((out (open-output-string)) (err (open-output-string)))
        (parameterize ((current-output-port out) (current-error-port err))
          ($ sh -c "printf A; printf B >&2")
          (check ($! sh -c "printf C; printf D >&2" :2> read-line) => 0)
          (check ($ sh -c "printf E; printf F >&2" :> read-line) => "E"))
        (check (get-output-string out) => "AC")
        (check (get-output-string err) => "BF")))
    (test-case "PATH lookup preserves permission errors and continues to later entries"
      (call-with-temporary-directory "shell-denied-"
        (lambda (dir)
          (let ((old-path (getenv "PATH" #f))
                (blocked (path-expand "blocked" dir)))
            (create-directory blocked)
            (create-symbolic-link "/bin/sh" (path-expand "example" blocked))
            (create-symbolic-link "/bin/sh" (path-expand "example" dir))
            ($ chmod "000" ,blocked)
            (unwind-protect
              ;; Privileged users can still search a mode-000 directory.
              (unless (file-exists? (path-expand "example" blocked))
                (setenv "PATH" (string-append blocked ":/no/such/gerbil-dir"))
                (check-exception ($ example :> read-line)
                  (lambda (e) (and (os-error? e) (eqv? (OSError-errno e) EACCES))))
                (setenv "PATH" (string-append blocked ":" dir))
                (check ($! example -c "exit 6") => 6))
              (if old-path (setenv "PATH" old-path) (setenv "PATH"))
              ($ chmod 700 ,blocked))))))
    (test-case "a descendant holding stderr open cannot delay a handler exception"
      (call-with-temporary-directory "shell-held-stderr-"
        (lambda (dir)
          (let* ((hold (path-expand "hold" dir))
                 (_ (create-directory hold))
                 (runner
                  (spawn-thread
                   (lambda ()
                     (with-catch identity
                       (lambda ()
                         ($ sh -c "(while test -d \"$1\"; do sleep 1; done) >&2 & echo ready; wait"
                            sh ,hold
                            :> (lambda (port) (read-line port) (raise 'handler-error)))))))))
            (unwind-protect
              (check (thread-join!/error runner 5 'blocked) => 'handler-error)
              (delete-directory hold)
              (thread-join!/error runner 5))))))
    (test-case "a prompt is forwarded before the child receives input"
      (call-with-temporary-directory "shell-prompt-"
        (lambda (dir)
          (let (path (path-expand "prompt" dir))
            (call-with-output-file path
              (lambda (err)
                (parameterize ((current-error-port err))
                  (check ($ sh -c "printf 'Name? ' >&2; read x; printf '%s' \"$x\""
                            :< (lambda (port)
                                 (await-file path "Name? ")
                                 (display "answer\n" port))
                            :> read-line)
                         => "answer"))))))))
    (test-case "child shutdown precedes synchronous handler completion"
      (call-with-temporary-directory "shell-stop-"
        (lambda (dir)
          (let* ((marker (path-expand "stopped" dir))
                 (ready (make-completion))
                 (release (make-completion))
                 (runner
                  (spawn-thread
                   (lambda ()
                     (with-catch identity
                       (lambda ()
                         ($ sh -c "trap 'printf stopped > \"$1\"; exit 0' TERM; echo ready >&2; read x"
                            sh ,marker
                            :< (lambda (_)
                                 (completion-post! ready #t)
                                 (completion-wait! release))
                            :2> (lambda (port)
                                  (read-line port)
                                  (completion-wait! ready)
                                  (raise 'diagnostic-error)))))))))
            (unwind-protect!
              (begin
                (await-file marker "stopped")
                (check (thread-join!/error runner 0 'waiting) => 'waiting))
              (completion-post! release #t))
            (check (thread-join!/error runner 5) => 'diagnostic-error)))))
    (test-case "nonzero exit propagates"
      (check-exception ($ false) process-error?))))
