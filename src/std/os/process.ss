;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Owned native processes with separate IO and optional controlling terminals
(import :std/error
        :std/interface
        :std/io/interface
        :std/io/file
        :std/sync/threads
        :std/vector/u8vector
        ./device
        ./file
        ./error
        ./signal
        ./pty
        ./process-native)
(export (interface-out Process)
        (struct-out ProcessExit)
        start-process!
        call-with-process-port)

(defrule (process-grace? value)
  (and (real? value) (<= 0 value 2147483)))

(defstruct ProcessExit
  ((code   :? :fixnum := #f)
   (signal :? :fixnum := #f))
  final: #t)

(interface (Process Closer)
  (pid)
  => :fixnum
  (cgroup-root)
  => (Maybe :string)
  (container-id)
  => (Maybe :string)
  (stdin)
  => (Maybe Writer)
  (stdout)
  => Reader
  (stderr)
  => (Maybe Reader)
  (terminal?)
  => :boolean
  (wait timeout: (timeout : :t := #f))
  => ProcessExit
  (signal (signo :~ (in-range? 1 SIGMAX) :- :fixnum)
          group: (group? : :boolean := #t))
  => :void
  (stop)
  => :void
  (resize (rows :~ (in-range-inclusive? 0 65535) :- :fixnum)
          (columns :~ (in-range-inclusive? 0 65535) :- :fixnum))
  => :void)

(defclass native-process
  ((pid        :  :fixnum := 0)
   (terminal?  :  :boolean := #f)
   (cgroup-root :? :string := #f)
   (container-id :? :string := #f)
   (control    :? Writer := #f)
   (events     :? Reader := #f)
   (input      :? Writer := #f)
   (output     :? Reader := #f)
   (errors     :? Reader := #f)
   (master     :? FileDevice := #f)
   (child      :? :foreign := #f)
   (grace      :  :real := 5)
   (stopper    :? :thread := #f)
   (observer   :? :thread := #f)
   (closed?    :  :boolean := #f)
   (mutex      :- :mutex := (make-mutex 'native-process))
   (command    :- :u8vector := (make-u8vector 8)))
  final: #t)

;; Linux PTY masters report EIO when the final slave closes. Preserve Reader's
;; minimum-read contract while presenting that terminal hangup as ordinary EOF.
(defclass terminal-reader
  ((input : Reader))
  final: #t)
(implement Closer terminal-reader
  (close
   (lambda (self)
     (self.input.close))))
(implement Reader terminal-reader
  (read
   (lambda (self output start end need)
     (: (try
         (self.input.read output start end need)
         (catch (e)
           (if (and (os-error? e) (fx= (OSError-errno e) EIO))
             (if (fxpositive? need)
               (raise-premature-end-of-input terminal-reader need)
               0)
             (raise e))))
        :fixnum))))

;; Only the payload receives this environment; the monitor starts with an empty
;; environment. These bytes become C strings only at the payload exec boundary.
(def (process-send-environment! (control     :  Writer)
                                (environment :^ (List :string))
                                (buffer      :  :u8vector))
  => :void
  (u8vector-u32-native-set! buffer 0 (length environment))
  (control.write buffer 0 4)
  (for-each
   (lambda ((entry :- :string))
     (when (string-index entry (integer->char 0))
       (raise-contract-violation start-process! "NUL in process environment"))
     (let (bytes (string->utf8 entry))
       (u8vector-u32-native-set! buffer 0 (u8vector-length bytes))
       (control.write buffer 0 4)
       (control.write bytes)))
   environment))

(def (process-event (reader : Reader)
                     (buffer : :u8vector))
  => (Values :integer :integer)
  (reader.read buffer 0 8 8)
  (let ((kind (u8vector-s32-native-ref buffer 0))
        (value (u8vector-s32-native-ref buffer 4)))
    (when (fx= kind 5)
      (unless (fx<= 1 value 2048) (raise-io-error start-process! "invalid monitor diagnostic length" value))
      (let (message (make-u8vector value))
        (reader.read message 0 value value)
        (raise-io-error start-process! "container runtime failed" (utf8->string message))))
    (values kind value)))

(def (process-exit (value : :fixnum))
  => ProcessExit
  (if (fxnegative? value)
    (make-ProcessExit signal: (fx- value))
    (make-ProcessExit code: value)))

(def (check-process-exec! (events : Reader) (buffer : :u8vector) (path : :string))
  => :void
  (unwind-protect!
    (let (n (events.read buffer 0 4 0))
      ;; Successful exec closes the writer. A setup failure writes a native int32 errno.
      (unless (fxzero? n)
        (when (fx< n 4) (events.read buffer n 4 (fx- 4 n)))
        (let (errno (u8vector-s32-native-ref buffer 0))
          (raise-os-error start-process! errno path: path))))
    (events.close)))

;; A Process can outlive both the thread group that starts it and the one that stops it.
(def process-thread-group (make-detached-thread-group 'native-process))

(def (direct-process-exit-thread (dev : :foreign))
  => ProcessExit
  (let (event (##make-io-condvar-for-event dev))
    (let loop ()
      (let (status (##os-device-process-status dev))
        (if status
          (process-exit (native-process-exit-value status))
          (begin (##wait-for-io! event #t) (loop)))))))

(def (monitor-process-exit-thread (events : Reader)
                          (buffer : :u8vector))
  => ProcessExit
  (unwind-protect!
    (let-values (((kind value) (process-event events buffer)))
      (case kind
        ((2) (process-exit value))
        ((3) (raise-os-error Process.wait value))
        (else (raise-io-error Process.wait "invalid native monitor event" kind))))
    (events.close)))

;; Start an executable with argv including argv[0], like std/os/exec.
;; Use gxexec for managed jobs: its monitor survives owner death, sends TERM/CONT
;; to the payload group, escalates to KILL after grace, and cleans up remaining
;; group members on leader exit. Jobs that leave the group can survive.
;; The default launches the payload directly and manages only its PID. Requesting
;; gxexec: #t requires a working helper; failure to launch it raises OSError.
;; On Linux, cgroup: selects a delegated cgroup v2 root. gxexec creates a
;; leaf per launch and waits for it to empty before reporting the payload exit.
;; With delegate: #t the payload may run nested jobs beneath (process.cgroup-root).
;; Closing the outer process covers that entire subtree. On Linux, podman-create:
;; passes create options to the Podman executable at path using the private setup
;; pipe. Its monitor owns the container by ID until observed removal; pid is
;; the local attach client. environment: configures the trusted Podman CLI.
(def (start-process! (path : :string)
                     (argv : (List :string))
                     environment: (environment : (List :string) :=
                                  (map (lambda (entry) (string-append (car entry) "=" (cdr entry)))
                                       (get-environment-variables)))
                     directory: (directory : :string := (current-directory))
                     terminal: (terminal? : :boolean := #f)
                     stdin-redirection: (pipe-in? : :boolean := #t)
                     stderr-to-stdout: (merged? : :boolean := #f)
                     rows: (rows :~ (in-range-inclusive? 0 65535) :- :fixnum := 24)
                     columns: (columns :~ (in-range-inclusive? 0 65535) :- :fixnum := 80)
                     grace: (grace :~ process-grace? :- :real := 5)
                     gxexec: (gxexec? : :boolean := #f)
                     cgroup: (cgroup :? :string := #f)
                     delegate: (delegate? : :boolean := #f)
                     podman-create: (create :? (List :string) := #f)
                     podman-inspect: (inspect :? :procedure := #f)
                     helper: (helper : :string := "~~bin/gxexec"))
  => Process
  (when (null? argv)
    (raise-bad-argument start-process! "nonempty argv including argv[0]" argv))
  (when (and delegate? (not cgroup))
    (raise-bad-argument start-process! "delegation requires a cgroup root"))
  (when (and inspect (not create))
    (raise-bad-argument start-process! "Podman inspection requires a container"))
  (when create
    (cond-expand
      (linux
       (unless (and gxexec? (not cgroup))
         (raise-bad-argument start-process! "Podman requires gxexec and owns its container scope")))
      (else (raise-context-error start-process! "Podman execution requires Linux"))))
  (when cgroup
    (cond-expand
      (linux
       (unless gxexec?
         (raise-bad-argument start-process! "cgroup execution requires gxexec" cgroup)))
      (else
       (raise-context-error start-process! "cgroup execution unsupported on this platform"
                            (system-type-string)))))
  (let ((fds (make-process_fds))
        (buffer (make-u8vector 8))
        (owned? #f))
    (using (self (native-process terminal?: terminal? grace: grace) : native-process)
      (do-syscall (native-process-prepare! fds (if gxexec? 1 0) (if terminal? 1 0)
                                           (if merged? 1 0) (if pipe-in? 1 0) rows columns))
      (unwind-protect!
        (begin
          (set! self.events (Reader (InputFileIO dev: (native-process-take-device! fds 1 DIRECTION-IN))))
          (when gxexec?
            (set! self.control (Writer (OutputFileIO dev: (native-process-take-device! fds 0 DIRECTION-OUT)))))
          (alet (input (native-process-take-device! fds 2 DIRECTION-OUT))
            (set! self.input (Writer (OutputFileIO dev: input))))
          (let (output (native-process-take-device! fds 3 DIRECTION-IN))
            (when terminal? (set! self.master output))
            (set! self.output (Reader (InputFileIO dev: output)))
            (when terminal?
              (set! self.output (Reader (terminal-reader input: self.output)))))
          (alet (errors (native-process-take-device! fds 4 DIRECTION-IN))
            (set! self.errors (Reader (InputFileIO dev: errors))))
          (let* ((cwd (path-expand directory))
                 (executable (path-expand path cwd)))
            (if gxexec?
              (let (monitor (path-expand helper))
                (native-spawn-monitor! fds monitor
                  (append [monitor (cond (inspect "5") (create "4") (delegate? "3") (cgroup "2") (else "1"))
                                   (if terminal? "pty" "pipe")
                                   (number->string (inexact->exact (floor (* grace 1000))))
                                   cwd]
                          (cond-expand
                            (linux (if cgroup [(path-expand cgroup)] []))
                            (else []))
                          [executable]
                          argv)))
              (set! self.child (native-raw-spawn! fds executable argv environment cwd terminal?))))
          (native-process-close-child-fds! fds)
          (if self.child
            (begin
              (check-process-exec! self.events buffer path)
              (set! self.pid (##os-device-process-pid self.child))
              (set! self.observer (spawn-thread (cut direct-process-exit-thread self.child)
                              'process-exit process-thread-group)))
            (begin
              (process-send-environment! self.control environment buffer)
              (when create
                (process-send-environment! self.control (cons path (cons "create" create)) buffer)
                (let-values (((kind size) (process-event self.events buffer)))
                  (when (fx= kind 3) (raise-os-error start-process! size path: path))
                  (unless (and (fx= kind 6) (fx= size 64))
                    (raise-io-error start-process! "expected Podman container ID" kind size))
                  (let (bytes (make-u8vector size))
                    (self.events.read bytes 0 size size)
                    (set! self.container-id (utf8->string bytes))
                    (when inspect
                      (inspect self.container-id)
                      (self.control.write #u8(1))))))
              (cond-expand
                (linux
                 (when delegate?
                   (let-values (((kind value) (process-event self.events buffer)))
                     (case kind
                       ((4) (set! self.cgroup-root
                              (path-expand (string-append "gxexec-" (number->string value) "/executions")
                                           (path-expand cgroup))))
                       ((3) (raise-os-error start-process! value path: path))
                       (else (raise-io-error start-process! "expected delegated cgroup" kind)))))))
              (let-values (((kind value) (process-event self.events buffer)))
                (case kind
                  ((1) (set! self.pid value))
                  ((3) (raise-os-error start-process! value path: path))
                  (else (raise-io-error start-process! "invalid native monitor startup event" kind))))
              (set! self.observer (spawn-thread (cut monitor-process-exit-thread self.events buffer)
                              'process-exit process-thread-group))))
          (begin0 (Process self) (set! owned? #t)))
        (native-process-discard! fds)
        (unless owned? (native-process-close self))))))

;; Lend a Scheme port for one pipe of a non-terminal child. The Gambit
;; predefined port borrows the fd; the Process owns and closes the device.
(def (call-with-process-port (child  : Process)
                             (stream : :symbol)
                             (proc   : :procedure))
  => :t
  (let (io (case stream
             ((stdin) (child.stdin))
             ((stdout) (child.stdout))
             ((stderr) (child.stderr))
             (else (raise-bad-argument call-with-process-port "stdin, stdout or stderr" stream))))
    (unless (and io (not (child.terminal?)))
      (raise-bad-argument call-with-process-port "redirected pipe" stream))
    (using (file (interface-instance-object io) : FileIO)
      (do-check-device-open call-with-process-port file.dev
        (let (port (##open-predefined file.dev.dir [stream (child.pid)] file.dev.fd))
          (unwind-protect
            (proc port)
            (unwind-protect! (close-port port) (Closer-close io))))))))

(def (native-process-signal! (self   : native-process)
                             (signo  : :fixnum)
                             (group? : :boolean))
  => :void
  (do-with-lock self.mutex
    (when self.closed?
      (raise-io-closed Process.signal "process closed"))
    (if self.child
      (do-syscall (##os-device-process-signal self.child signo))
      (begin
        (u8vector-s32-native-set! self.command 0 (if group? 2 1))
        (u8vector-s32-native-set! self.command 4 signo)
        (self.control.write self.command))))
  (void))

;; Called with the process mutex held; the timer owns its device until joined.
(def (native-process-stop! (self : native-process))
  => :void
  (cond
   (self.control (self.control.close))
   ((and self.child (not self.stopper))
    (if self.observer
      (begin
        (do-syscall (##os-device-process-signal self.child SIGTERM))
        ;; Windows has no SIGCONT, and SIGTERM ends the process at once
        (cond-expand
          (windows (void))
          (else (do-syscall (##os-device-process-signal self.child SIGCONT))))
        (set! self.stopper
          (spawn-thread
           (lambda ()
             (unless (thread-join!/error self.observer self.grace #f)
               (do-syscall (##os-device-process-signal self.child SIGKILL))))
           'process-stop process-thread-group)))
      ;; Construction failed after exec, before an observer could be started.
      (begin
        (do-syscall (##os-device-process-signal self.child SIGKILL))
        (direct-process-exit-thread self.child)))))
  (void))

(def (native-process-close (self : native-process))
  => :void
  (do-with-lock self.mutex
    (unless self.closed?
      (set! self.closed? #t)
      (unwind-protect!
        (native-process-stop! self)
        (when self.input (self.input.close))
        (when self.output (self.output.close))
        (when self.errors (self.errors.close)))))
  (when self.stopper (thread-join!/error self.stopper))
  (if self.observer
    (thread-join!/error self.observer)
    (when self.events (self.events.close)))
  (do-with-lock self.mutex
    (when self.child
      (foreign-release! self.child)
      (set! self.child #f)))
  (void))

(implement Closer native-process
  (close __native-process-close))
(implement Process native-process
  (container-id
   (lambda (self)
     self.container-id))
  (cgroup-root
   (lambda (self)
     self.cgroup-root))
  (pid
   (lambda (self)
     self.pid))
  (stdin
   (lambda (self)
     self.input))
  (stdout
   (lambda (self)
     (: self.output Reader)))
  (stderr
   (lambda (self)
     self.errors))
  (terminal?
   (lambda (self)
     self.terminal?))
  (wait
   (lambda (self timeout: timeout)
     (: (thread-join!/error self.observer timeout) ProcessExit)))
  (signal
   (lambda (self signo group: group?)
     (native-process-signal! self signo group?)))
  (stop
   (lambda (self)
     (do-with-lock self.mutex
       (unless self.closed? (native-process-stop! self)))))
  (resize
   (lambda (self rows columns)
     (do-with-lock self.mutex
       (when self.closed? (raise-io-closed Process.resize "process closed"))
       (unless self.master
         (raise-contract-violation Process.resize "process has no terminal"))
       (do-check-device-open Process.resize self.master
         (terminal-resize! self.master.fd rows columns))))))
