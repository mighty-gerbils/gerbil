;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import (only-in :gerbil/runtime/thread spawn-thread)
        :std/error
        :std/io
        :std/list/list
        :std/misc/process
        :std/os/error
        :std/os/process
        :std/os/signal
        :std/string/stringer
        :std/sync/atom
        :std/sync/threads)
(export $ $!)

(defsyntax (shell-word stx)
  (syntax-case stx (unquote)
    ((_ (unquote expr)) #'(to-string expr))
    ((_ word)
     (let (value (stx-e #'word))
       (if (or (symbol? value) (keyword? value) (string? value)
               (number? value) (char? value) (boolean? value))
         #'(to-string 'word)
         (raise-syntax-error '$ "expected a literal word or ,expression" stx #'word))))))

(defrules shell-args (unquote-splicing)
  ((_) [])
  ((_ (unquote-splicing expr) rest ...)
   (append (map to-string expr) (shell-args rest ...)))
  ((_ arg rest ...)
   (cons (shell-word arg) (shell-args rest ...))))

(defstruct shell-command
  ((argv :- :list)
   (in   :? :procedure)
   (out  :? :procedure)
   (err  :? :procedure)
   (downstream-closed? :- :boolean := #f))
  final: #t)

(defrule ($ word ...) (shell-run #f word ...))
(defrule ($! word ...) (shell-run #t word ...))

(defsyntax (shell-run stx)
  (def (parse words first?)
    (let loop ((rest words) (args []) (handlers []))
      (let (op (and (pair? rest) (stx-e (car rest))))
        (cond
         ((or (null? rest) (eq? op '::))
          (when (null? args)
            (raise-syntax-error '$ "expected a command" stx))
          (when (and (pair? rest) (assq ':> handlers))
            (raise-syntax-error '$ "stdout already connected to the next command" stx))
          (with-syntax (((program arg ...) (reverse args))
                        (in  (or (agetq ':< handlers) #'#f))
                        (out (or (agetq ':> handlers) #'#f))
                        (err (or (agetq ':2> handlers) #'#f)))
            (cons #'(shell-command argv: (cons (shell-word program) (shell-args arg ...))
                                   in: in out: out err: err)
                  (if (null? rest) [] (parse (cdr rest) #f)))))
         ((memq op '(:< :> :2>))
          (when (or (null? args) (null? (cdr rest))
                    (memq (stx-e (cadr rest)) '(:: :< :> :2>)))
            (raise-syntax-error '$ "expected a command followed by a redirection and handler" stx (car rest)))
          (when (or (assq op handlers) (and (eq? op ':<) (not first?)))
            (raise-syntax-error '$ "stream already redirected" stx (car rest)))
          (loop (cddr rest) args (cons (cons op (cadr rest)) handlers)))
         (else (loop (cdr rest) (cons (car rest) args) handlers))))))
  (syntax-case stx ()
    ((_ status-only? word ...)
     (with-syntax (((command ...) (parse (syntax->list #'(word ...)) #t)))
       #'(run-pipeline [command ...] status-only?)))))

;; Resolve bare commands against PATH in the caller. Attempt the actual exec
;; before accepting a candidate, including when an earlier entry is a directory.
(def (start-command (cmd      : shell-command)
                    (pipe-in? : :boolean))
  => Process
  (let (name (car cmd.argv))
    (def (start path)
      (start-process! path cmd.argv stdin-redirection: pipe-in?))
    (if (string-index name #\/)
      (start name)
      ;; string-split omits a final empty field. Terminate every PATH entry, including the last.
      (let loop ((dirs (string-split (string-append (getenv "PATH" "/bin:/usr/bin") ":") #\:)) (denied #f))
        (if (null? dirs)
          (if denied (raise denied) (raise-os-error $ ENOENT name))
          (let (path (path-expand name (path-expand (car dirs))))
            (try (start path)
                 (catch (os-error? e)
                   (cond
                    ((fx= (OSError-errno e) EACCES) (loop (cdr dirs) e))
                    ((memv (OSError-errno e) [ENOENT ENOTDIR]) (loop (cdr dirs) denied))
                    (else (raise e)))))))))))

;; Close both pipe ends when downstream exits early so its upstream observes
;; SIGPIPE. A command failure is reported from its wait status.
(def (connect-commands (cmd    : shell-command)
                       (reader : Reader)
                       (writer : Writer))
  (unwind-protect!
    (try (io-copy! reader writer)
         (catch (os-error? e)
           (if (fx= (OSError-errno e) EPIPE)
             (set! cmd.downstream-closed? #t)
             (raise e))))
    (reader.close)
    (writer.close)))

(def (shell-exit-code (status : :fixnum))
  => :fixnum
  (let (signal (fxand status #x7f))
    (if (fxzero? signal) (fxarithmetic-shift-right status 8) (fx+ 128 signal))))

(def (run-pipeline (commands : :list) (status-only? : :boolean))
  => :t
  (def children [])
  (def workers [])
  (def report-error (atom void))
  (def result (void))
  (def (fail! e)
    (when (atom-compare-and-set! report-error void (cut raise e))
      (for-each (lambda (child) (with-catch void (cut Process-stop child))) children)
      ;; Descendants may still hold a pipe open. Wake our forwarders and bridges
      ;; while leaving borrowed handler ports alone until their callbacks return.
      (for-each
       (lambda ((cmd :- shell-command) (child :- Process))
         (unless cmd.err (Closer-close (child.stderr)))
         (unless cmd.out (Closer-close (child.stdout)))
         (unless cmd.in (alet (input (child.stdin)) (Closer-close input))))
       commands children)))
  (def (work thunk)
    (push! (spawn-thread (cut with-catch fail! thunk)) workers))
  (def (handle child stream handler)
    ;; Request shutdown before closing a handler port can block flushing its output.
    (call-with-process-port child stream
      (lambda (port) (with-catch fail! (cut handler port)))))
  (def (forward (reader : Reader) (port : :port))
    (with-buffered-writer (writer port)
      (let (buffer (make-u8vector default-buffer-size))
        (let loop ()
          (let (n (reader.read buffer))
            (unless (fxzero? n)
              (writer.write buffer 0 n)
              (writer.flush)
              ;; The textual adapter drains UTF-8 into the underlying character port.
              (unless (binary-port? port) (force-output port))
              (loop)))))))
  (unwind-protect
    (begin
      ;; Start all children before callbacks can fail and request child shutdown.
      (for-each
       (lambda ((cmd :- shell-command))
         (push! (start-command cmd (or (pair? children) (and cmd.in #t))) children))
       commands)
      (set! children (reverse! children))
      (let loop ((cmds commands) (procs children))
        (using ((cmd (car cmds) :- shell-command)
                (child (car procs) :- Process))
          (when cmd.in
            (work (cut handle child 'stdin cmd.in)))
          (work (lambda ()
                  (if cmd.err
                    (handle child 'stderr cmd.err)
                    (forward (child.stderr) (current-error-port)))))
          (if (pair? (cdr procs))
            (using (next (cadr procs) :- Process)
              (work (cut connect-commands cmd (child.stdout) (next.stdin)))
              (loop (cdr cmds) (cdr procs)))
            (work (lambda ()
                    (if cmd.out
                      (let (value (handle child 'stdout cmd.out))
                        (unless status-only? (set! result value)))
                      (forward (child.stdout) (current-output-port))))))))
      (for-each thread-join!/error workers)
      (set! workers [])
      ((atom-deref report-error))
      (let ((raw-status 0) (failed-argv #f))
        (for-each
         (lambda ((cmd :- shell-command) (child :- Process))
           (using (status (child.wait) : ProcessExit)
             (let (raw (or status.signal (fxarithmetic-shift-left status.code 8)))
               (unless (or failed-argv (fxzero? raw)
                           (and cmd.downstream-closed? (eqv? status.signal SIGPIPE)))
                 (set! failed-argv cmd.argv)
                 (set! raw-status raw)))))
         commands children)
        (cond
         (status-only? (shell-exit-code raw-status))
         (failed-argv (check-process-success raw-status [path: (car failed-argv) arguments: (cdr failed-argv)]))
         (else result))))
    (begin
      (for-each Process-close children)
      (for-each thread-join!/error workers))))
