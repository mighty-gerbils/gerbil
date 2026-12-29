;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; support for library build scripts
;;; build-spec: see documentation in src/std/make.md

(import :gerbil/compiler
        (only-in :gerbil/compiler/base
          module-id->path-string pending-compile-jobs raise-compile-error)
        (only-in :gerbil/compiler/driver
          source-build-outputs source-build-native-jobs
          execute-native-compile-job! preserve-dyld-command
          replace-output-file remove-output-file)
        :gerbil/expander
        :std/sync/completion
        :std/list/list
        :std/list/list-builder
        :std/list/plist
        :std/string/path
        :std/iter)
(cond-expand
  (linux (import :std/os/memory))
  (else (begin)))
(export make
        make-clean
        shell-config
        env-cppflags
        env-ldflags
        include-gambit-sharp
        pkg-config
        pkg-config-libs
        pkg-config-cflags
        ldflags
        cppflags
        append-options
        enable-shared?)

(def default-gambit-gsc (path-expand "~~bin/gsc"))
(def default-gerbil-gxc (path-expand "~~bin/gxc"))

#|
TODO:

  * Allow for extra-dependency: to a list of other targets (as identified by spec-file ?)
    in the plist of gxc:, etc.

  * Provide a DSL to extend the spec language, each rule being defining one
    or multiple actions, each with inputs and outputs, its backgroundability,
    is perform method.

  * Learn from the successes and failures of ASDF, Bazel, Dune, Cmake, etc.
;; |#

;;; Functions that should be better moved some library...
(def (force-outputs)
  => :void
  (force-output (current-error-port))
  (force-output))

(def __output-mx (make-mutex))

(def (message . lst)
  => :void
  (do-with-lock __output-mx
    (apply displayln lst)
    (force-outputs)))

(def (prefix/ (prefix :? :string)
              (path : :string))
  => :string
  (if prefix
    (string-append prefix "/" path)
    path))

;;; Settings: see details in src/std/make.md
(defstruct settings
  ((srcdir                    : :string)
   (libdir                    : :string)
   (bindir                    : :string)
   (prefix                    :? :string)
   (force                     : :boolean)
   (optimize                  : :boolean)
   (debug                     :~ (? (or boolean? symbol?)))
   (verbose                   :~ (? (or boolean? real?)))
   (build-deps                : :string)
   (libdir-prefix             : :string)
   (parallelize               : :integer)
   (memory                    :~ (? (or boolean? exact-integer?)))
   (processes                 : :boolean)
   (dependency-processes      :~ (? (or boolean? symbol?)))
   (full-program-optimization : :boolean)
   (build-release             : :boolean)
   (build-optimized           : :boolean)
   (target                    : :symbol))
  transparent: #t constructor: :init!)

(defmethod {:init! settings}
  (lambda (self
      srcdir: (srcdir_ #f) libdir: (libdir_ #f) bindir: (bindir_ #f)
      prefix: (prefix_ #f) force: (force? #f)
      optimize: (optimize #t) debug: (debug_ #f)
      static: (_ignore-static #t)
      target: (target 'C)
      verbose: (verbose_ #f) build-deps: (build-deps_ #f)
      parallelize: (parallelize_ #t)
      memory: (memory #t)
      processes: (processes #t)
      dependency-processes: (dependency-processes #f)
      full-program-optimization: (full-program-optimization #f)
      build-release: (build-release #f)
      build-optimized: (build-optimized #f))

    (def gerbil-path_ (delay (gerbil-path)))
    (def srcdir (or srcdir_ (error "srcdir must be specified")))
    (def libdir (or libdir_ (path-expand "lib" (force gerbil-path_))))
    (def bindir (or bindir_ (path-expand "bin" (force gerbil-path_))))
    (def prefix (or prefix_ (read-package-prefix srcdir)))
    (def libdir-prefix (if prefix (path-expand prefix libdir) libdir))
    (def build-deps (path-expand (or build-deps_ "build-deps") srcdir))
    (def parallelize (gerbil-build-cores parallelize_))
    (def verbose
      (cond
       (verbose_)
       ((getenv "GERBIL_BUILD_VERBOSE" #f) => string->number)
       (else #f)))
    (def debug
      (cond
       (debug_)
       ((getenv "GERBIL_BUILD_DEBUG" #f) #t)
       (else #f)))
    ;; #t isolates the whole graph, retaining import reuse inside one child.
    ;; 'module and 'package bound each child's cache to one source or package
    ;; directory. #f discovers in the coordinator.
    (unless (memq dependency-processes '(#f #t module package))
      (error "invalid dependency discovery policy" dependency-processes))
    (set! self.srcdir srcdir)
    (set! self.libdir libdir)
    (set! self.bindir bindir)
    (set! self.prefix prefix)
    (set! self.force force?)
    (set! self.optimize optimize)
    (set! self.debug debug)
    (set! self.verbose verbose)
    (set! self.build-deps build-deps)
    (set! self.libdir-prefix libdir-prefix)
    (set! self.parallelize parallelize)
    (set! self.memory memory)
    (set! self.processes processes)
    (set! self.dependency-processes dependency-processes)
    (set! self.full-program-optimization full-program-optimization)
    (set! self.build-release build-release)
    (set! self.build-optimized build-optimized)
    (set! self.target target)))

(def (gerbil-build-cores (cpu-count-spec #t))
  ;; TODO: default to (##cpu-count), now that the scheduler keeps the jobs within
  ;; the available memory. Until then, the parallel build is opt-in.
  (cond
   ((integer? cpu-count-spec) cpu-count-spec)
   ((eq? cpu-count-spec #t)
    (: (string->number (getenv "GERBIL_BUILD_CORES" "0")) :integer))
   (else 0)))

(def (settings-verbose>=? (config : settings)
                          level)
  => :boolean
  (def verbose (settings-verbose config))
  (and (real? level) (real? verbose) (>= verbose level)))

(def (read-package-prefix (srcdir : :string))
  => (Maybe :string)
  (let (plist (with-catch false (lambda () (call-with-input-file (path-expand "gerbil.pkg" srcdir) read))))
    (alet (pkg (pgetq package: plist)) (and (symbol? pkg) (symbol->string pkg)))))


;;; Build item spec
(def (spec-type spec)
  (match spec
    ((? string? _) gxc:)
    ([(? keyword? type) . _] type)
    (else (error "Bad buildspec" spec))))

(def (spec-file spec
                (config : settings))
  => :string
  (match spec
    ((? string? modf)
     (source-path modf ".ss" config))
    ([gxc: modf . opts]
     (source-path modf ".ss" config))
    ([gsc: modf . opts]
     (source-path modf ".scm" config))
    ([(or exe: static-exe: optimized-exe: optimized-static-exe:)  modf . opts]
     (source-path modf ".ss" config))
    ([static-include: file]
     (static-file-path file config))
    ([copy: file]
     (: file :string))
    (else
     (error "Bad buildspec" spec))))

(def (spec-inputs spec
                  (config : settings))
  => List
  [(spec-file spec config)
   (spec-extra-inputs spec config) ...
   (append-map (cut spec-inputs <> config) (spec-submodules spec)) ...])

(def (spec-extra-inputs spec
                        (config : settings))
  => List
  (match spec
    ([gxc: . _] (pgetq extra-inputs: (spec-plist spec) []))
    ([gsc: . _] (pgetq extra-inputs: (spec-plist spec) []))
    (_ [])))

;; An include can change a cached module's imports without changing its source.
;; Keep the observed inputs only as long as that expansion remains reachable.
(def discovery-extra-inputs (make-hash-table-eq weak-keys: #t))

(def (check-discovery-inputs! ctx (file : :string) (inputs : List))
  (for (input inputs)
    (let* ((path (path-expand input))
           (type (and (file-exists? path) (file-type path)))
           (contents (if (eq? type 'regular) (read-file-u8vector path) type))
           (known (hash-ref discovery-extra-inputs ctx [])))
      (cond
       ((assoc path known)
        => (lambda (previous)
             (unless (equal? (cdr previous) contents)
               (error "Declared input changed since dependency discovery" file path))))
       (else
        (hash-put! discovery-extra-inputs ctx (cons (cons path contents) known)))))))

(def (spec-submodules spec)
  (match spec
    ([gxc: . _] (pgetq submodules: (spec-plist spec) []))
    (_ [])))

(def (spec-plist spec)
  (match spec
    ([(? (cut member <> '(gxc: gsc:))) _ [plist ...] . _] plist)
    (_ [])))

(def (spec-outputs spec
                   (config : settings))
  => List
  (match spec
    ((? string? modf) (gxc-outputs modf #f config))
    ([gxc: modf . opts] (gxc-outputs modf opts config))
    ([gsc: modf . opts] [(gsc-c-path modf config)])
    ([(or exe: static-exe: optimized-exe: optimized-static-exe:) modf . opts]
     [(binary-path modf opts config)
      (static-path modf config)])
    ([static-include: file] [(static-file-path file config)])
    ([copy: file] [(library-path file #f config)])
    (else (error "unknwon buildspec" spec))))

;; Workers own compiler/expander state. With dependency-processes enabled the
;; parent retains only dependency names and scheduling state.
(defstruct ProcessBuild
  ((directory :- :string) (mx :- :mutex) (active :- HashTable)
   (pending :- List) (failed? :- :boolean))
  final: #t)

(def current-process-build (make-parameter #f))
(def current-build-module-id (make-parameter #f))
(def current-build-provider? (make-parameter #f))
(def current-build-native-scheduler (make-parameter #f))

(defstruct DependencyJob
  ((index : :fixnum) (paths : List))
  final: #t)

(defstruct SourceTask
  (spec (height :- :fixnum) (dependents :- :fixnum) (weight :- :integer))
  final: #t)

(defstruct NativeTask
  ((srcpath :- :string) (stem :- :string) job
   (height :- :fixnum) (dependents :- :fixnum) (weight :- :integer)
   on-done)
  final: #t)

(def (safe-file-size (path : :string))
  => :integer
  (with-catch (lambda (_) 0)
    (lambda () (file-info-size (file-info path)))))

(def (native-job-weight job)
  => :integer
  (match job
    (['gsc 1 path directory . _]
     (safe-file-size (path-expand path directory)))
    (else 0)))

;; Estimates of the peak memory of a job, from all jobs of a build of the stdlib
;; with GCC on x86-64: at most 670 MB for gxc, and for gsc with its C compiler
;; mostly less than this, from the size of the Scheme code that gxc generated.
;; With 192 C entries in Gambit's configuration a few need up to 2 GB, whatever
;; their size.
(def source-task-memory (* 650 1024 1024))
(def native-task-memory (* 200 1024 1024))
(def native-task-memory/byte 2048)

(def (task-memory task)
  => :integer
  (if (NativeTask? task)
    (+ native-task-memory (* native-task-memory/byte (NativeTask-weight task)))
    source-task-memory))

;; Linux: what is available now, within the limits of the cgroup, whose page
;; cache a build fills with the files it reads and writes. The stdlib build
;; runs this from source, and elsewhere :std/os/memory needs compiled C; there,
;; take the memory of the machine. #f if it isn't known.
(def (build-memory)
  => (Maybe :integer)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (cond-expand
       (linux (available-memory #t))
       (else
        (or (sysctl-memory "hw.memsize")     ; macOS
            (sysctl-memory "hw.physmem64")   ; NetBSD, where hw.physmem has 32 bits
            (sysctl-memory "hw.physmem")))))))

;; What is available at this moment, or #f where build-memory only knows the total.
(def (free-build-memory)
  => (Maybe :integer)
  (cond-expand
    (linux (build-memory))
    (else #f)))

(cond-expand
  (linux (begin))
  (else
   (def (sysctl-memory (name : :string))
     => (Maybe :integer)
     (with-catch
      (lambda (_) #f)
      (lambda ()
        (let* ((program (if (file-exists? "/usr/sbin/sysctl") "/usr/sbin/sysctl" "/sbin/sysctl"))
               (port (open-process [path: program arguments: ["-n" name]
                                    stderr-redirection: #t]))
               (line (read-line port))
               (memory (and (string? line) (string->number line))))
          (close-port port)
          (and (exact-integer? memory) (> memory 0) memory)))))))

(def (priority>? (h1 : :fixnum) (d1 : :fixnum) (w1 : :integer)
                 (h2 : :fixnum) (d2 : :fixnum) (w2 : :integer))
  => :boolean
  (or (fx> h1 h2)
      (and (fx= h1 h2)
           (or (fx> d1 d2)
               (and (fx= d1 d2) (> w1 w2))))))

(def (source-task>? (a : SourceTask) (b : SourceTask))
  => :boolean
  (priority>? a.height a.dependents a.weight
              b.height b.dependents b.weight))

(def (native-task>? (a : NativeTask) (b : NativeTask))
  => :boolean
  (priority>? a.height a.dependents a.weight
              b.height b.dependents b.weight))

(def (insert-ordered (queue : List) item (higher? : :procedure))
  => List
  (let loop ((rest queue) (acc []))
    (cond
     ((null? rest)
      (reverse (cons item acc)))
     ((higher? item (car rest))
      (append (reverse acc) (cons item rest)))
     (else
      (loop (cdr rest) (cons (car rest) acc))))))

;; Compute (height . dependent-count) for every module id in the build graph.
;; height is the longest dependent chain blocked by this module (0 for leaves);
;; dependent-count is its immediate in-build fan-out.
(def (compute-module-priorities (ids : List) (deps-of : :procedure))
  => HashTable
  (def in-build (make-hash-table-eq))
  (def dependents (make-hash-table-eq))
  (for-each (cut hash-put! in-build <> #t) ids)
  (for-each
    (lambda (id)
      (for-each
        (lambda (dep)
          (when (and (not (eq? dep id)) (hash-get in-build dep))
            (let (cur (hash-ref dependents dep []))
              (unless (memq id cur)
                (hash-put! dependents dep (cons id cur))))))
        (deps-of id)))
    ids)
  (def heights (make-hash-table-eq))
  (def visiting (make-hash-table-eq))
  (def (height-of id)
    => :fixnum
    (cond
     ((hash-get heights id) => (lambda (h) (: h :fixnum)))
     ((hash-get visiting id) 0)
     (else
      (hash-put! visiting id #t)
      (let* ((children (hash-ref dependents id []))
             (h (if (null? children)
                  0
                  (fx1+ (foldl (lambda (child (best : :fixnum))
                                 (let (ch (height-of child))
                                   (if (fx> ch best) ch best)))
                               0 children)))))
        (hash-remove! visiting id)
        (hash-put! heights id h)
        h))))
  (def priorities (make-hash-table-eq))
  (for-each
    (lambda (id)
      (hash-put! priorities id
        (cons (height-of id) (length (hash-ref dependents id [])))))
    ids)
  priorities)

(def (build-marker (id : :symbol)
                   (config : settings))
  => :string
  (path-expand (string-append (module-id->path-string id) ".pending")
               (path-expand ".make/pending" (settings-libdir config))))

(def (start-process-build (config : settings))
  => ProcessBuild
  (let (libdir (path-expand (settings-libdir config)))
    (let loop ()
      (let (directory (path-expand (string-append ".make/run-" (number->string (random-integer 4294967296)))
                                   libdir))
        (if (file-exists? directory)
          (loop)
          (begin
            (create-directory* directory)
            (ProcessBuild directory (make-mutex 'make-processes) (make-hash-table-eq) [] #f)))))))

(def (signal-build-processes (processes : List)
                             (signal : :string))
  => :void
  (let (pids (filter-map
              (lambda (process)
                (with-catch false
                  (lambda () (and (not (process-status process 0 #f))
                                  (number->string (process-pid process))))))
              processes))
    (unless (null? pids)
      ;; No Scheme thread is interrupted while it may hold a lock.
      (let (process (open-process
                      (cond-expand
                        (windows
                         [path: "taskkill"
                          arguments: ["/F" "/T" (append-map (cut list "/PID" <>) pids) ...]
                          stdout-redirection: #t stderr-redirection: #t])
                        (else
                         [path: "/bin/sh"
                          arguments: ["-c" "make_signal=$1; shift; kill -\"$make_signal\" \"$@\" 2>/dev/null || :"
                                      "gerbil-make-cancel" signal pids ...]
                          stdout-redirection: #f stderr-redirection: #f]))))
        (process-status process)
        (close-port process)))))

(def (stop-process-build! (state : ProcessBuild))
  => :void
  (let (processes (with-lock state.mx
                   (lambda ()
                     (set! state.failed? #t)
                     (hash-keys state.active))))
    (signal-build-processes processes "TERM")
    (let (deadline (seconds->time (+ (time->seconds (current-time)) 2)))
      (for-each (lambda (process) (with-catch false (cut process-status process deadline #f))) processes))
    (signal-build-processes processes "KILL")))

(def (show-process-output (source : :string)
                          (log : :string)
                          (status : :fixnum))
  => :void
  (when (or (not (zero? status))
            (and (file-exists? log) (> (file-info-size (file-info log)) 0)))
    (with-lock __output-mx
      (lambda ()
        (let (output (current-error-port))
          (parameterize ((current-output-port output))
            (displayln "... compiler output: " source " (process status " status ")"))
          (when (file-exists? log)
            (call-with-input-file log
              (lambda (input)
                (let ((buffer (make-string 4096)))
                  (let loop ()
                    (let (count (read-substring buffer 0 4096 input))
                      (unless (zero? count)
                        (write-substring buffer 0 count output)
                        (loop))))))))
          (force-output output))))))

(def (compiler-process-command (paths : List)
                               (arguments : List))
  => List
  (cond-expand
    (windows
     [(string-append "GERBIL_LOADPATH=" (string-join paths ";")) (gerbil-gxc) arguments ...])
    (else
     ["env" (string-append "GERBIL_LOADPATH=" (string-join paths ":"))
      (gerbil-gxc) arguments ...])))

;; Start a worker with its output in the log. The second value is a procedure to call
;; when the process has ended, for the rest of the log.
(cond-expand
  (windows
   ;; No sh or env: a leading VAR=value in the command goes in the environment, and a
   ;; thread writes the log. The thread reads all of the output, also when it can't write it:
   ;; the worker waits forever on a full pipe.
   (def (open-worker-process (command : List) (log : :string))
     (defvalues (environment argv)
       (if (string-prefix? "GERBIL_LOADPATH=" (car command))
         (values
          (cons (car command)
            (filter-map
              (match <>
                ([name . value]
                 (and (not (string-empty? name)) (not (equal? name "GERBIL_LOADPATH"))
                      (string-append name "=" value))))
              (get-environment-variables)))
          (cdr command))
         (values #f command)))
     (let* ((output (open-output-file log))
            (process
             (with-catch
              (lambda (exn) (close-port output) (raise exn))
              (lambda ()
                (open-process
                  [path: (car argv)
                   arguments: (cdr argv)
                   (if environment [environment: environment] []) ...
                   stdin-redirection: #t stdout-redirection: #t stderr-redirection: #t]))))
            (failure #f))
       (def (try-log thunk)
         (with-catch (lambda (exn) (unless failure (set! failure exn))) thunk))
       (def (copy-output)
         (let (buffer (make-string 4096))
           (let loop ()
             (let (count (read-substring buffer 0 4096 process 1))
               (unless (zero? count)
                 (unless failure
                   (try-log (cut write-substring buffer 0 count output)))
                 (loop))))))
       (close-output-port process)
       (let (logger
             (spawn/name 'make-worker-log
               (lambda ()
                 (try-log copy-output)
                 ;; after an error of the read, this ends the output of the worker
                 (try-log (cut close-input-port process))
                 (try-log (cut close-port output)))))
         (values process
                 (lambda ()
                   (thread-join! logger)
                   (when failure (raise failure))))))))
  (else
   (def (open-worker-process (command : List) (log : :string))
     (values
      (open-process
        [path: "/bin/sh"
         arguments: ["-c" "make_log=$1; shift; exec \"$@\" < /dev/null >\"$make_log\" 2>&1"
                     "gerbil-make-worker" log
                     (preserve-dyld-command command) ...]
         stdin-redirection: #f stdout-redirection: #f stderr-redirection: #f])
      void))))

;; Both compiler modes share ownership, cancellation, logs and result files.
;; Commands are argv lists, never interpolated shell programs.
(def (run-worker-process (srcpath : :string)
                         (stem : :string)
                         (command : List)
                         (state : ProcessBuild)
                         (native? #f))
  (def log (string-append stem ".log"))
  (def result-file (string-append stem ".result"))
  (create-directory* (path-directory stem))
  (let-values (((process finish-log)
         (with-lock state.mx
           (lambda ()
             (when state.failed? (error "build cancelled" srcpath))
             (let-values (((process finish-log) (open-worker-process command log)))
               (hash-put! state.active process [srcpath log])
               (values process finish-log))))))
    (try
     (let (status (process-status process))
       (finish-log)
       (show-process-output srcpath log status)
       (unless (zero? status)
         (if native?
           (raise-compile-error "native compiler process failed" srcpath status log)
           (error "source compiler process failed" srcpath status log)))
       (unless native? (call-with-input-file result-file read)))
     (finally
      (with-lock state.mx (lambda () (hash-remove! state.active process)))
      (close-port process)))))

(def (compile-in-process (srcpath : :string)
                         (opts : List)
                         (config : settings)
                         (state : ProcessBuild))
  (def id (current-build-module-id))
  (def stem (path-expand (module-id->path-string id) state.directory))
  (def libdir (path-expand (settings-libdir config)))
  (def srcdir (path-expand (settings-srcdir config)))
  (def paths
    (cons libdir
      (filter (lambda (path) (not (member (path-expand path) [srcdir libdir])))
        (load-path))))
  (def arguments
    ["-compile-source" "-o" (string-append stem ".result")
     "-d" libdir "-target" (symbol->string (settings-target config))
     (if (pgetq optimize: opts #t) "-O1" "-O0")
     (if (pgetq debug: opts) ["-g"] []) ...
     (if (pgetq verbose: opts) ["-V"] []) ...
     (foldr (lambda (option rest) ["-gsc-flag" option rest ...])
       [] (or (pgetq gsc-options: opts) [])) ...
     srcpath])
  (def result
    (run-worker-process srcpath stem
      (compiler-process-command paths arguments) state))
  (def outputs (source-build-outputs result))
  (def jobs (source-build-native-jobs result))
  (unless (andmap file-exists? outputs)
    (error "source compiler did not finish its outputs" srcpath outputs))
  (call-with-output-file (build-marker id config) (cut write result <>))
  (cond
   ((current-build-native-scheduler)
    => (lambda (schedule!) (schedule! srcpath stem jobs)))
   (else
    (let loop ((rest jobs) (idx 0))
      (match rest
        ([job . more]
         (execute-native-compile-job! job
           (lambda (program args)
             (run-worker-process srcpath
               (string-append stem "-native-" (number->string idx))
               (cons program args) state #t)))
         (loop more (fx1+ idx)))
        (else (void)))))))

;; Each batch uses one compiler process; only the graph packet returns.
(def (discover-graph-in-process (paths : List)
                                (index : :fixnum)
                                (config : settings)
                                (state : ProcessBuild))
  => List
  (def stem (path-expand (string-append "dependency-" (number->string index)) state.directory))
  (def packet
    (run-worker-process (car paths) stem
      (compiler-process-command (load-path)
        ["-deps" "-target" (symbol->string (settings-target config))
         "-o" (string-append stem ".result") paths ...])
      state))
  (let (modules (dependency-graph-modules packet))
    (unless (= (length paths) (length modules))
      (error "incomplete dependency graph from worker" packet))
    modules))

;; Source directories are the package batching boundary. This requires no
;; expansion in the coordinator; explicit package/namespace names do not affect
;; dependency correctness. Preserve specification order within and across batches.
(def (dependency-batches (paths : List)
                         policy)
  => List
  (cond
   ((null? paths) [])
   ((eq? policy 'module) (map list paths))
   ((eq? policy 'package)
    (let ((groups (make-hash-table)) (order []))
      (for-each
        (lambda (path)
          (let* ((key (path-directory path)) (group (hash-get groups key)))
            (unless group
              (set! order (cons key order)))
            (hash-put! groups key (cons path (or group [])))))
        paths)
      (map (lambda (key) (reverse! (hash-ref groups key)))
        (reverse! order))))
   (else [paths])))

(cond-expand
  (windows
   ;; There is no flock or lockf, and as on a Unix without them, there is no lock.
   (def (call-with-build-lock (directory : :string) (build : :procedure))
     (build)))
  (else
   (def (call-with-build-lock (directory : :string) (build : :procedure))
     ;; Only the coordinator writes this pipe. Its closure (including on process
     ;; death) ends the lock holder. A persistent inode is safe for new contenders.
     (let (holder
           (open-process
            [path: "/bin/sh" stderr-redirection: #f
             arguments: ["-c"
               "dir=\"$1/.make\"
if command -v flock >/dev/null 2>&1; then
  set -- flock -n
elif command -v lockf >/dev/null 2>&1; then
  set -- lockf -k -t 0
else
  echo unavailable
  exit 0
fi
mkdir -p \"$dir\" || exit 1
exec \"$@\" \"$dir/lock\" /bin/sh -c 'echo locked; IFS= read -r line || :'"
               "gerbil-make-lock" (path-expand directory)]]))
       (unwind-protect
         (let (reply (read-line holder))
           (unless (member reply '("locked" "unavailable"))
             (error "Cannot acquire build directory lock" directory (process-status holder)))
           (build))
         (close-output-port holder)
         (process-status holder)
         (close-port holder))))))

;; Forward literal setting keywords through the ordinary variadic entry.
;; make-build checks the build specification after make-settings consumes them.
(def (make buildspec . rest)
  (def settings (apply make-settings rest))
  (parameterize ((current-directory (settings-srcdir settings)))
    (call-with-build-lock (settings-libdir settings)
      (lambda () (make/locked buildspec settings)))))

(def (make/locked (buildspec : List) (config : settings))
  (parameterize ((current-expander-module-prelude
                  (make-prelude-context (import-module ':gerbil/base)))
                 (current-expander-compiling? #t))
    (add-load-path! (settings-srcdir config))
    (using (state (start-process-build config) :- ProcessBuild)
      (parameterize ((current-process-build state))
        (try
         (make-build buildspec config)
         ;; Drain any native jobs queued by in-process or foreground builds.
         (execute-pending-compile-jobs! (max 1 (settings-parallelize config)))
         (for-each (lambda (marker)
                     (when (file-exists? marker) (delete-file marker)))
                   state.pending)
         (delete-file-or-directory state.directory #t)
         (catch (e)
           (stop-process-build! state)
           ;; In-process targets may have queued native work before source failed.
           ;; These threads have not started; do not carry them into the next build.
           (pending-compile-jobs)
           (parameterize ((current-output-port (current-error-port)))
             (displayln "Build diagnostics retained in " state.directory))
           (raise e)))))))

(def (make-build (buildspec-in : List)
                 (config : settings))
  => :void
  (parameterize ((current-compilation-target (settings-target config)))
    (def buildspec (normalize-buildspec buildspec-in))
    ;; detect and report duplicate files in the buildspec up front
    (let (file-counts (make-hash-table))
      (for (spec buildspec)
        (let (f (spec-file spec config))
          (hash-put! file-counts f (+ 1 (hash-ref file-counts f 0)))))
      (let (dups (filter-map (lambda (kv) (and (> (cdr kv) 1) (car kv)))
                             (hash->list file-counts)))
        (unless (null? dups)
          (error "Duplicate files in buildspec" dups))))
    ;; Plain discovery results, indexed by source path; never module contexts.
    (def modules (make-hash-table))
    ;; mute for dependency timestamps (mauling of load-path)
    (def dependency-mx (make-mutex 'dependency))
    ;; table of module id -> completion, indicating completion of a build
    (def completions (make-hash-table-eq))
    (def imported (make-hash-table-eq))
    ;; module id -> (height . dependent-count) computed after discovery
    (def priorities (make-hash-table-eq))
    ;; Unified bounded 3-tier priority scheduler shared by all build workers:
    ;;   Tier 1: provider native jobs (unblock dependents; LPT within priority)
    ;;   Tier 2: ready source builds (critical-path height/fan-out, then LPT)
    ;;   Tier 3: leaf native jobs (backfill idle slots; LPT)
    (def sched-mx (make-mutex 'make-scheduler))
    (def sched-cv (make-condition-variable 'make-scheduler))
    (def provider-native-q [])
    (def source-q [])
    (def leaf-native-q [])
    (def pending-coordinators (length buildspec))
    (def active-workers 0)
    ;; bytes for all running tasks together, or #f for no limit; set after discovery
    (def memory-limit #f)
    (def active-memory 0)
    ;; Some jobs need several times their estimate. Unless the limit was given, a job
    ;; must also fit in what is really free, with a reserve for the growth of others.
    (def memory-reserve #f)
    (def (memory-free? (needed : :integer))
      (let (free (and memory-reserve (free-build-memory)))
        (or (not free)
            (<= (+ needed memory-reserve) free))))
    (def sched-cancelled? #f)
    (def failure-mx (make-mutex 'make-failure))
    (def failure #f)
    (def (failed?) (with-lock failure-mx (lambda () failure)))
    (def (complete! id)
      (when (with-lock failure-mx
              (lambda ()
                (and (not failure)
                     (begin
                       (completion-post! (hash-ref completions id) 'done)
                       #t))))
        ;; Let newly unblocked dependent coordinators enqueue high-priority
        ;; tasks before workers fall back to lower-priority work.
        (thread-yield!)))
    (def (fail-build! exn)
      (when (with-lock failure-mx
              (lambda ()
                (and (not failure)
                     (begin
                       (set! failure exn)
                       ;; Wake dependency waiters normally; they observe failure
                       ;; before dispatching any further work.
                       (for-each (lambda (completion)
                                   (unless (completion-ready? completion)
                                     (completion-post! completion 'cancelled)))
                                 (hash-values completions))
                       #t))))
        (with-lock sched-mx
          (lambda ()
            (set! sched-cancelled? #t)
            (condition-variable-broadcast! sched-cv)))
        (stop-process-build! (current-process-build))))
    ;; the build workers
    (def build-worker-count
      (max 1 (settings-parallelize config)))
    (def (module-info spec)
      (hash-ref modules (spec-file spec config)))
    ;; spec module id
    (def (module-id spec)
      (ModuleDependencies-id (module-info spec)))

    (def (enqueue-source! spec)
      (let* ((id (module-id spec))
             (prio (hash-ref priorities id '(0 . 0)))
             (task (SourceTask spec (car prio) (cdr prio)
                               (safe-file-size (spec-file spec config)))))
        (with-lock sched-mx
          (lambda ()
            (unless sched-cancelled?
              (set! source-q (insert-ordered source-q task source-task>?)))
            (set! pending-coordinators (fx1- pending-coordinators))
            (condition-variable-broadcast! sched-cv)))))

    (def (coordinator-done!)
      (with-lock sched-mx
        (lambda ()
          (set! pending-coordinators (fx1- pending-coordinators))
          (when (and (fxzero? pending-coordinators) (fxzero? active-workers))
            (condition-variable-broadcast! sched-cv)))))

    (def (schedule-native-jobs! id srcpath stem provider? jobs)
      (if (null? jobs)
        #f
        (let* ((prio (if provider? (hash-ref priorities id '(0 . 0)) '(0 . 0)))
               (height (car prio))
               (dep-count (cdr prio))
               (remaining (length jobs))
               (on-done
                (and provider?
                     (lambda ()
                       (let (done?
                             (with-lock sched-mx
                               (lambda ()
                                 (set! remaining (fx1- remaining))
                                 (fxzero? remaining))))
                         (when (and done? (not (failed?)))
                           (complete! id)))))))
          (with-lock sched-mx
            (lambda ()
              (unless sched-cancelled?
                (let loop ((rest jobs) (idx 0))
                  (match rest
                    ([job . more]
                     (let (task (NativeTask srcpath
                                            (string-append stem "-native-" (number->string idx))
                                            job height dep-count
                                            (native-job-weight job)
                                            on-done))
                       (if provider?
                         (set! provider-native-q
                           (insert-ordered provider-native-q task native-task>?))
                         (set! leaf-native-q
                           (insert-ordered leaf-native-q task native-task>?))))
                     (loop more (fx1+ idx)))
                    (else (void))))
                (condition-variable-broadcast! sched-cv))))
          provider?)))

    ;; Take the first task of the highest tier, with sched-mx held. If it doesn't
    ;; fit in memory, take none: smaller ones overtaking it could keep it waiting
    ;; until the end. With nothing else running, it starts whatever its size.
    (def (take-task!)
      (let (task (cond
                  ((pair? provider-native-q) (car provider-native-q))
                  ((pair? source-q) (car source-q))
                  ((pair? leaf-native-q) (car leaf-native-q))
                  (else #f)))
        (and task
             (or (not memory-limit)
                 (fxzero? active-workers)
                 (and (<= (+ active-memory (task-memory task)) memory-limit)
                      (memory-free? (task-memory task))))
             (begin
               (cond
                ((pair? provider-native-q)
                 (set! provider-native-q (cdr provider-native-q)))
                ((pair? source-q)
                 (set! source-q (cdr source-q)))
                (else
                 (set! leaf-native-q (cdr leaf-native-q))))
               (set! active-workers (fx1+ active-workers))
               (set! active-memory (+ active-memory (task-memory task)))
               task))))

    (def (pop-task!)
      (mutex-lock! sched-mx)
      (let loop ()
        (cond
         (sched-cancelled?
          (mutex-unlock! sched-mx)
          #f)
         ((take-task!)
          => (lambda (task)
               (mutex-unlock! sched-mx)
               task))
         ((and (fxzero? pending-coordinators)
               (fxzero? active-workers))
          ;; a task always starts when none is running, so the queues are empty
          (condition-variable-broadcast! sched-cv)
          (mutex-unlock! sched-mx)
          #f)
         (else
          (mutex-unlock! sched-mx sched-cv)
          (mutex-lock! sched-mx)
          (loop)))))

    (def (finish-task! task)
      (with-lock sched-mx
        (lambda ()
          (set! active-workers (fx1- active-workers))
          (set! active-memory (- active-memory (task-memory task)))
          (when (if (and (null? provider-native-q)
                         (null? source-q)
                         (null? leaf-native-q))
                  (and (fxzero? pending-coordinators)
                       (fxzero? active-workers))
                  ;; workers may be waiting for this memory
                  memory-limit)
            (condition-variable-broadcast! sched-cv)))))

    ;; Bound discovery concurrency just like compilation concurrency. No source
    ;; jobs start until every module name and dependency edge has been collected.
    (def (discover-modules!)
      (def policy (settings-dependency-processes config))
      (def checked (make-hash-table-eq))
      (def paths
        (with-list-builder (collect!)
          (for (spec buildspec)
            (let* ((file (spec-file spec config))
                   (source? (module-source-file? file)))
              (if (and source? policy)
                (collect! file)
                (begin
                  (hash-put! modules file (module-build-dependencies file checked))
                  (when source?
                    (let (inputs (spec-extra-inputs spec config))
                      (when (pair? inputs)
                        (check-discovery-inputs! (import-module file) file inputs))))))))))
      (let* ((batches (dependency-batches paths policy))
             (pending batches) (index 0) (mx (make-mutex 'make-discovery)))
        (def (next!)
          (with-lock mx
            (lambda ()
              (and (pair? pending)
                   (let (paths (car pending))
                     (set! pending (cdr pending))
                     (set! index (+ index 1))
                     (DependencyJob index paths))))))
        (def (worker)
          (try
           (let loop ()
             (unless (failed?)
               (alet (item (next!))
                 (let* ((paths (DependencyJob-paths item))
                        (infos (discover-graph-in-process paths (DependencyJob-index item)
                                 config (current-process-build))))
                   (with-lock mx
                     (lambda ()
                       (for-each (lambda (path info) (hash-put! modules path info))
                         paths infos))))
                 (loop))))
           (catch (e) (fail-build! e))))
        (if (memq policy '(module package))
          (let (workers
                 (map (lambda (i) (spawn/name `(discover ,i) worker))
                   (iota (min build-worker-count (length batches)))))
            (for-each thread-join! workers))
          (worker))
        (when failure
          (raise failure))))

    ;; does the spec need building?
    (def (build? spec)
      (let ((inputs [(spec-inputs spec config) ... (ModuleDependencies-files (module-info spec)) ...])
            (outputs (spec-outputs spec config)))
        (or (settings-force config)
            (file-exists? (build-marker (module-id spec) config))
            (ormap (lambda (f) (not (file-exists? f)))
                   outputs)
            (ormap
             (lambda (input)
               (ormap (cut file-newer? input <>)
                      outputs))
             inputs))))
    ;; does the spec needs building because of newer dependencies?
    (def (build-dependent? spec)
      (def outputs (spec-outputs spec config))
      (ormap
        (lambda (id)
          (let (ts (with-catch false (cut dependency-timestamp id)))
            (if ts
              (ormap (lambda (output) (> ts (file-timestamp output)))
                outputs)
              #t)))
        (ModuleDependencies-imports (module-info spec))))

    (def (dependency-timestamp id)
      (with-lock dependency-mx
                 (lambda ()
                   ;; drop the srcdir from the load path and then get the library timestamp
                   (let (current-load-path (load-path))
                     (dynamic-wind
                         (lambda ()
                           (set-load-path!
                            (cons (settings-libdir config)
                                  (filter (lambda (p) (not (equal? p (settings-srcdir config))))
                                          current-load-path))))
                         (lambda () (library-timestamp id))
                         (lambda () (set-load-path! current-load-path)))))))

    ;; the build worker itself
    (def (build-worker)
      (try
       (let loop ()
         (alet (task (pop-task!))
           (try
            (unless (failed?)
              (cond
               ((SourceTask? task)
                (let* ((spec (SourceTask-spec task))
                       (id (module-id spec))
                       (provider? (and (hash-get imported id) #t))
                       (marker (build-marker id config))
                       (deferred? #f)
                       (schedule! (lambda (srcpath stem jobs)
                                    (when (schedule-native-jobs! id srcpath stem provider? jobs)
                                      (set! deferred? #t)))))
                  ;; Keep the marker until native compilation succeeds as well.
                  ;; This also repairs interrupted builds when processes: is disabled.
                  (create-directory* (path-directory marker))
                  (call-with-output-file marker (cut write ['build-incomplete id] <>))
                  (using (state (current-process-build) :- ProcessBuild)
                    (with-lock state.mx
                      (lambda () (set! state.pending (cons marker state.pending)))))
                  (parameterize ((current-build-module-id id)
                                 (current-build-provider? provider?)
                                 (current-build-native-scheduler schedule!))
                    (build spec config))
                  (unless deferred?
                    (complete! id))))
               ((NativeTask? task)
                (using ((task :- NativeTask)
                        (state (current-process-build) :- ProcessBuild))
                  (execute-native-compile-job! task.job
                    (lambda (program args)
                      (run-worker-process task.srcpath task.stem
                        (cons program args) state #t)))
                  (alet (done! task.on-done)
                    (done!))))))
            (finally
             (finish-task! task)))
           (loop)))
       (catch (e)
         (fail-build! e))))

    ;; the build coordinator
    (def (build-coordinator spec)
      (try
       (let (info (module-info spec))
        (for-each
          (lambda (id)
            (alet (completion (hash-get completions id))
              (completion-wait! completion)))
          (ModuleDependencies-imports info))
        (cond
         ((failed?)
          (coordinator-done!))
         ((or (build? spec)
              (build-dependent? spec))
          ;; it needs to be built, put it in the priority scheduler
          (enqueue-source! spec))
         (else
          ;; no need to build, unblock dependents
          (complete! (module-id spec))
          (coordinator-done!))))
       (catch (e) (fail-build! e))))

    ;; prepare the build
    (create-directory* (settings-bindir config))
    (create-directory* (settings-libdir config))
    (create-directory* (path-expand "static" (settings-libdir config)))

    (let (start (time->seconds (current-time)))
      (discover-modules!)
      (when (settings-verbose>=? config 1)
        (message "... dependency discovery: " (length buildspec) " modules, "
                 (- (time->seconds (current-time)) start) "s, processes: "
                 (settings-dependency-processes config))))

    ;; prepare the completion table and critical-path priorities
    (let (imports-by-id (make-hash-table-eq))
      (for (spec buildspec)
        (let* ((info (module-info spec))
               (id (ModuleDependencies-id info))
               (imports (ModuleDependencies-imports info)))
          (hash-put! imports-by-id id imports)
          (for-each (cut hash-put! imported <> #t) imports)
          (hash-put! completions id (make-completion `(build ,id)))))
      (set! priorities
        (compute-module-priorities (map module-id buildspec)
          (lambda (id) (hash-ref imports-by-id id [])))))

    ;; spawn a thread for each spec (highest critical-path priority first) that
    ;; waits for dependency completions and pushes to the scheduler if necessary.
    (let* ((ordered-specs
            (foldl
              (lambda (spec acc)
                (let* ((id (module-id spec))
                       (prio (hash-ref priorities id '(0 . 0)))
                       (w (safe-file-size (spec-file spec config))))
                  (insert-ordered acc (cons spec (vector (car prio) (cdr prio) w))
                    (lambda (a b)
                      (let ((va (cdr a)) (vb (cdr b)))
                        (priority>? (vector-ref va 0) (vector-ref va 1) (vector-ref va 2)
                                    (vector-ref vb 0) (vector-ref vb 1) (vector-ref vb 2)))))))
              [] buildspec))
           (coordinators
            (map (lambda (entry)
                   (let (spec (car entry))
                     (spawn/name `(build ,(spec-file spec config)) build-coordinator spec)))
                 ordered-specs)))
      ;; The builder and what else runs are using their memory by now.
      (let (memory (settings-memory config))
        (set! memory-limit (if (eq? memory #t) (build-memory) memory))
        (when (and (eq? memory #t) memory-limit)
          (set! memory-reserve (quotient memory-limit 5))))
      (when (settings-verbose>=? config 1)
        (if memory-limit
          (message "... memory for jobs: " (quotient memory-limit (* 1024 1024)) " MB")
          (message "... memory for jobs: no limit")))
      ;; Give immediately-ready coordinators a turn to populate source-q
      ;; before workers begin popping tasks.
      (thread-yield!)
      (let (workers (map (lambda (i) (spawn/name `(worker ,i) build-worker))
                         (iota build-worker-count)))
        ;; No thread termination: every waiter is released and every worker reaped.
        (for-each thread-join! coordinators)
        (for-each thread-join! workers)
        (when failure
          (raise failure))))))

;; Dependencies may have been rebuilt since an earlier freshness check, including
;; in this invocation. Always observe the current file and library timestamps.
(def (file-timestamp (file : :string))
  => :flonum
  (time->seconds (file-info-last-modification-time (file-info file))))

(def (library-timestamp (id : :symbol))
  => :flonum
  (let (path (core-resolve-library-module-path (library-symbol id)))
    (if (equal? (path-extension path) ".ssi")
      (max (file-timestamp path)
           (file-timestamp (string-append (path-strip-extension path) ".ssxi")))
      (file-timestamp path))))

(def (library-symbol (id : :symbol))
  => :symbol
  (make-symbol ":" (module-file-id id)))

(def (make-clean . args)
  (defvalues (positionals keywords) (separate-keyword-arguments args #t))
  (def buildspec (match positionals ([x] x) (_ (error "invalid arguments" make positionals))))
  (def settings (apply make-settings keywords))

  (call-with-build-lock (settings-libdir settings)
    (lambda ()
      (for* ((spec buildspec)
             (f    (spec-outputs spec settings)))
        (when (file-exists? f)
          (displayln "... remove " f)
          (delete-file-or-directory f))))))


;; Normalize-buildspec : buildspec -> buildspec
;; Attach gsc:, static-include: and copy: inputs to the following Gerbil module.
(def (normalize-buildspec (buildspec : List))
  => List
  (def submodules '())
  (def (get-submodules)
    (begin0 (reverse submodules) (set! submodules '())))
  (def (no-submodules spec)
    (unless (null? submodules)
      (error "incompatible sequence of build specifications" (reverse (cons spec submodules)))))
  (def (push-submodule spec)
    (set! submodules (cons spec submodules)))
  (with-list-builder (c)
    ((cut for-each <> buildspec)
     (lambda (spec)
       (case (spec-type spec)
         ((gxc:) (let (s (get-submodules))
                   (if (null? s) (c spec)
                       (c
                        (match spec
                          ([gxc: name (? pair? plist) . args]
                           [gxc: name (psetq plist submodules: (append (pgetq submodules: plist []) s)) . args])
                          ([gxc: name . args]
                           [gxc: name [submodules: s] . args])
                          ((? string? spec)
                           [gxc: spec [submodules: s]]))))))
         ((exe: static-exe: optimized-exe: optimized-static-exe:) (no-submodules spec) (c spec))
         ((gsc: static-include: copy:) (push-submodule spec))
         (else (error "Unrecognized spec type" spec)))))
    (no-submodules #!eof)))

(def (shell-config (cmd : :string) . args)
  (let* ((proc (open-input-process [path: cmd arguments: args]))
         (status (process-status proc)))
    (unless (zero? status)
      (error "Error executing config script" cmd args status))
    (read-line proc)))

(def (env-ldflags)
  => :procedure
  (cond
   ((getenv "LDFLAGS" #f)
    => (lambda (flags)
         (lambda (lib)
           (string-append flags " " lib))))
   (else
    identity)))

(def (env-cppflags)
  => :procedure
  (cond
   ((getenv "CPPFLAGS" #f)
    => (lambda (flags)
         (lambda (more)
           (if (string-empty? more)
             flags
             (string-append flags " " more)))))
   (else
    identity)))

(def (include-gambit-sharp)
  => List
  (let* ((gambit-sharp
          (path-expand "lib/_gambit#.scm"
                       (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
         (include-gambit-sharp
          (string-append "(include " (object->string gambit-sharp) ")")))
    (cond
     ((gerbil-runtime-smp?)
      `("-e" "(define-cond-expand-feature|enable-smp|)"
        "-e" ,include-gambit-sharp))
     (else
      `("-e" ,include-gambit-sharp)))))

(def (build spec
            (config : settings))
  (match spec
    ((? string? modf)
     (write-module-link-options modf #f config)
     (gxc-compile modf #f config #t))
    ([gxc: modf . opts]
     (for-each (cut build <> config) (spec-submodules spec))
     (write-module-link-options modf opts config)
     (gxc-compile modf opts config #t))
    ([gsc: modf . opts]
     (gsc-compile modf opts config))
    ([exe:  modf . opts]
     (compile-exe/context modf opts config))
    ([static-exe:  modf . opts]
     (compile-exe/static-linkage modf opts config))
    ([optimized-exe: modf . opts]
     (compile-optimized-exe modf opts config))
    ([optimized-static-exe: modf . opts]
     (compile-optimized-exe/static-linkage modf opts config))
    ([static-include: file]
     (copy-target file config)
     (copy-static file config))
    ([copy: file]
     (copy-compiled file config))
    (else
     (error "Bad buildspec" spec))))

(def (gxc-outputs (mod : :string)
                  (opts :? List)
                  (config : settings))
  => List
  [(library-path mod ".ssi" config)
   (library-path mod ".ssxi" config)
   (static-path mod config)])

(def (gsc-compile-opts (opts :? List))
  => List
  (match opts
    ([[plist ...] . rest] (listify rest))
    (_ (listify opts))))

;; An executable that links this module statically also needs its
;; -ld-options, and a whole-program build that recompiles it needs its
;; -cc-options. Record them next to the static Scheme file, where the
;; executable linker collects them from every module it links: the
;; linker arguments first, then the C flags if there are any.
(def (write-module-link-options (mod : :string)
                                (opts :? List)
                                (config : settings))
  (def (option-values key rest)
    (match rest
      ([(? (cut equal? <> key)) (? string? value) . rest]
       (if (string-empty? value)
         (option-values key rest)
         (cons value (option-values key rest))))
      ([_ . rest] (option-values key rest))
      (else [])))
  (when (eq? (settings-target config) 'C)
    (let* ((path (path-force-extension (static-path mod config) ".ldd"))
           (gsc-opts (if opts (gsc-compile-opts opts) []))
           (options
            (filter (lambda (opt) (not (string-empty? opt)))
                    (append-map (cut string-split <> #\space)
                                (option-values "-ld-options" gsc-opts))))
           (cc (string-join (option-values "-cc-options" gsc-opts) " ")))
      (cond
       ((or (pair? options) (not (string-empty? cc)))
        (create-directory* (path-directory path))
        (replace-output-file path
          (cut call-with-output-file <>
            (lambda (port)
              (write options port)
              (unless (string-empty? cc)
                (newline port)
                (write cc port))))))
       (else
        (remove-output-file path))))))

;; TODO: split that (and more?) into many action. See :gerbil/compiler/driver
(def (gxc-compile (mod : :string)
                  (opts :? List)
                  (config : settings)
                  (invoke-gsc? : :boolean := #t))
  (message "... compile " mod)
  (def gsc-opts (gsc-compile-opts opts))
  (def srcpath (source-path mod ".ss" config))
  (def plist (match opts ([[properties ...] . _] properties) (else [])))
  (let (gxc-opts
        [invoke-gsc: invoke-gsc?
         target: (settings-target config)
         keep-scm: (not invoke-gsc?)
         output-dir: (settings-libdir config)
         optimize: (settings-optimize config)
         debug: (settings-debug config)
         verbose: (settings-verbose>=? config 9)
         parallel: (and (not (current-build-provider?)) (> (settings-parallelize config) 1))
         (when/list gsc-opts [gsc-options: gsc-opts]) ...])
    (cond
     ((and (settings-processes config)
           (> (settings-parallelize config) 0)
           (not (pgetq foreground: plist))
           invoke-gsc? (current-process-build))
      (compile-in-process srcpath gxc-opts config (current-process-build)))
     ((settings-dependency-processes config)
      ;; Child discovery cannot refresh the expansion used by the coordinator.
      ;; Check the context selected by the compiler under its import lock.
      (let ((import-source (current-expander-module-import))
            (inputs (pgetq extra-inputs: plist [])))
        (parameterize ((current-expander-module-import
                        (lambda (path reload?)
                          (let (ctx (import-source path reload?))
                            (when (equal? path srcpath)
                              (alet (source (module-stale-source ctx srcpath (make-hash-table-eq) import-source))
                                (error "Module source changed since expansion. Restart make in a fresh process." source))
                              (check-discovery-inputs! ctx srcpath inputs))
                            ctx))))
          (compile-module srcpath gxc-opts))))
     (else (compile-module srcpath gxc-opts)))))

(def (gsc-libpath (mod : :string)
                  (config : settings))
  => :string
  (def libdir-prefix (settings-libdir-prefix config))
  (cond
   ((string-rindex mod #\/) => (lambda (ix) (path-expand (substring mod 0 ix) libdir-prefix)))
   (else libdir-prefix)))

(def (gsc-base (mod : :string))
  => :string
  (cond
   ((string-rindex mod #\/)
    => (lambda (ix) (substring mod (fx1+ ix) (string-length mod))))
   (else mod)))

(def (gsc-c-path (modf : :string)
                 (config : settings))
  => (Maybe :string)
  (def mod (path-strip-extension modf))
  (def libpath (gsc-libpath mod config))
  (def base (gsc-base mod))
  (let lp ((n 1) (cpath #f))
    (let (next (path-expand (string-append base ".o" (number->string n))
                            libpath))
      (if (file-exists? next)
        (lp (fx1+ n) next)
        cpath))))

(def (gsc-compile (mod : :string)
                  (opts : List)
                  (config : settings))
  (def gsc-opts (gsc-compile-opts opts))
  (def srcpath (source-path mod ".scm" config))
  (def libpath (gsc-libpath mod config))
  (create-directory* libpath)
  (message "... compile foreign " mod)
  (let* ((proc (open-process [path: (gerbil-gsc)
                                    arguments: ["-o" libpath gsc-opts ... srcpath]
                                    stdout-redirection: #f]))
         (status (process-status proc)))
    (close-port proc)
    (unless (zero? status)
      (error "Compilation error; gsc exited with nonzero status" status)))
  ;; just copy to libdir/static/ with properly mangled module name
  (replace-output-file (static-path mod config) (cut copy-file srcpath <>)))

(def (gerbil-gsc)
  (getenv "GERBIL_GSC" default-gambit-gsc))
(def (gerbil-gxc)
  (getenv "GERBIL_GXC" default-gerbil-gxc))

(def (compile-exe-gsc-opts (opts : List))
  => List
  (match opts
    ([(? keyword?) opt . rest]
     (compile-exe-gsc-opts rest))
    (else opts)))

(def (compile-exe/context (mod : :string)
                          (opts : List)
                          (config : settings))
  (cond
   ((or (settings-build-release config)
        (getenv "GERBIL_BUILD_RELEASE" #f))
    (cond
     ((or (settings-build-optimized config)
          (getenv "GERBIL_BUILD_OPTIMIZED" #f))
      (compile-optimized-exe/static-linkage mod opts config))
      (else
       (compile-exe/static-linkage mod opts config))))
   ((or (settings-build-optimized config)
        (getenv "GERBIL_BUILD_OPTIMIZED" #f))
    (compile-optimized-exe mod opts config))
   (else
    (compile-exe mod opts config))))

(def (compile-exe (mod : :string)
                  (opts : List)
                  (config : settings))
  (def srcpath (source-path mod ".ss" config))
  (def binpath (binary-path mod opts config))
  (def gsc-opts (compile-exe-gsc-opts opts))
  (def gxc-opts
    [invoke-gsc: #t
     output-file: binpath
     verbose: (settings-verbose>=? config 9)
     debug: (settings-debug config)
     full-program-optimization: (settings-full-program-optimization config)
     parallel: (> (settings-parallelize config) 1)
     (when/list gsc-opts [gsc-options: gsc-opts]) ...])
  (gxc-compile mod gsc-opts config #f)
  (message "... compile exe " mod " -> " binpath)
  (gxc#compile-exe srcpath gxc-opts))

(def (compile/static-linkage (mod : :string)
                             (opts : List)
                             (config : settings)
                             (compile-e : :procedure))
  (when (member "--enable-shared" (string-split (configure-command-string) #\'))
    (error "system is configured with --enable-shared and cannot build static executables"))
  (let (static-opts (append opts '("-cc-options" "-Bstatic" "-ld-options" "-static")))
    (compile-e mod static-opts config)))

(def (compile-exe/static-linkage (mod : :string)
                                 (opts : List)
                                 (config : settings))
  (compile/static-linkage mod opts config compile-exe))

(def (make-settings-optimized (config : settings))
  => settings
  (def s (struct-copy config))
  (set! (settings-full-program-optimization s) #t)
  s)

(def (compile-optimized-exe (mod : :string)
                            (opts : List)
                            (config : settings))
  (compile-exe mod opts (make-settings-optimized config)))

(def (compile-optimized-exe/static-linkage (mod : :string)
                                           (opts : List)
                                           (config : settings))
  (compile/static-linkage mod opts config compile-optimized-exe))

(def (copy-static (file : :string)
                  (config : settings))
  (def spath (static-file-path file config))
  (message "... copy static include " file)
  (replace-output-file spath (cut copy-file file <>)))

(def (copy-target (file : :string)
                  (config : settings))
  (let* ((libdir (settings-libdir-prefix config))
         (srcdir (settings-srcdir config))
         (spath (path-expand file srcdir))
         (tpath (path-expand file libdir)))
    (message "... copy static include to target directory " file)
    (create-directory* (path-directory tpath))
    (replace-output-file tpath (cut copy-file spath <>))))

(def (copy-compiled (file : :string)
                    (config : settings))
  (def srcpath (source-path file #f config))
  (def libpath (library-path file #f config))
  (message "... copy std/" file)
  (create-directory* (path-directory libpath))
  (replace-output-file libpath (cut copy-file srcpath <>)))

(def (source-path (mod : :string)
                  (ext :? :string)
                  (config : settings))
  => :string
  (path-expand (path-default-extension mod ext) (settings-srcdir config)))

(def (library-path (mod : :string)
                   (ext :? :string)
                   (config : settings))
  => :string
  (path-expand (path-force-extension mod ext) (settings-libdir-prefix config)))

(def (binary-path (mod : :string)
                  (opts : List)
                  (config : settings))
  => :string
  (let* ((bindir (settings-bindir config))
         (_ (unless bindir (error "bindir must be specified")))
         (bin
          (cond
           ((pgetq bin: opts))
           ((string-rindex mod #\/)
            => (lambda (ix) (substring mod (fx1+ ix) (string-length mod))))
           (else mod)))
         (bin
          (if (string-empty? (path-extension bin))
            bin
            (path-strip-extension bin))))
    (path-expand bin bindir)))

(def (static-path (mod : :string)
                  (config : settings))
  => :string
  (let* ((libdir (settings-libdir config))
         (staticdir (path-expand "static" libdir))
         (mod (prefix/ (settings-prefix config) mod))
         (base (string-join (string-split mod #\/) "__"))
         (scm (path-force-extension base ".scm")))
    (path-expand scm staticdir)))

(def (static-file-path (file : :string)
                       (config : settings))
  => :string
  (let* ((libdir (settings-libdir config))
         (staticdir (path-expand "static" libdir))
         (filename (path-strip-directory file)))
    (path-expand filename staticdir)))

;; lib: library to ask configuration for
;; args: [<arg> ...]
;;  <arg>: additionnal arguments to pass to pkg-config
(def (pkg-config (lib : :string) . args)
  (apply shell-config "pkg-config" "--silence-errors" lib args))

;; calls pkg-config in order to return `ld-options`.
;;
;; libs: [<lib> ...]
;;  <lib>: library to get ld-options for
(def (pkg-config-libs . libs)
  => :string
  (string-join (map (lambda (l) (pkg-config l "--libs")) libs) " "))

;; calls pkg-config in order to return `cc-options`.
;;
;; libs: [<lib> ...]
;;  <lib>: library to get cc-options for
(def (pkg-config-cflags . libs)
  => :string
  (string-join (map (lambda (l) (pkg-config l "--cflags")) libs) " "))

;; tries pkg-config-libs with fallback to env-ldflags
(def (ldflags (lib : :string)
              (flags : :string))
  => :string
  (try
   (pkg-config-libs lib)
   (catch (e)
     (: ((env-ldflags) flags) :string))))

;; tries pkg-confg-cflags with fallback to env-cppflags
(def (cppflags (lib : :string)
               (flags : :string))
  => :string
  (try
   (pkg-config-cflags lib)
   (catch (e)
     (: ((env-cppflags) flags) :string))))

;; appends flags together; useful for -cc-options and -ld-options
(def (append-options . opts)
  => :string
  (let (opts (filter (? (not string-empty?)) opts))
    (string-join opts " ")))

;; temporarily sets the load-path
(def (with-cons-load-path (thunk : :procedure)
                          (path : :string))
  (let (current-load-path (load-path))
    (dynamic-wind
        (cut add-load-path! path)
        thunk
        (cut set-load-path! current-load-path))))

(def (enable-shared?)
  => (Maybe :pair)
  (member "--enable-shared" (string-split (configure-command-string) #\')))
