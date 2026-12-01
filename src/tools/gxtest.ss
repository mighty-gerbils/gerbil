;;; -*- Gerbil -*-
;;; © vyzo
;;; tool to run tests without the need of glue code
(import :gerbil/expander
        (only-in :gerbil/runtime/init gerbil-load-expander!)
        :std/cli/getopt
        :std/error
        :std/iter
        :std/hash/misc
        :std/io
        :std/os/pid
        :std/os/process
        :std/sync/wg
        :std/text/pregexp
        :std/test/base
        ./env)
(export main order-parallel-files test-file-heavy?)

(def +gxtest-worker-max-jobs+ 32)

(def (features->list features)
  (map string->symbol (string-split features #\,)))

(def (main . args)
  (call-with-getopt gxtest-main args
    program: "gxtest"
    help: "run Gerbil tests"
    global-env-flag
    (flag 'quiet "-q" "--quiet"
          help: "run tests at quiet verbosity")
    (option 'verbosity "-v" "--verbosity"
            value: string->number
            default: 3
            help: "set the test verobisyt mode")
    (option 'run "-r" "--run"
            help: "only run test suites whose name matches a given regex")
    (flag 'isolate "--isolate"
          help: "run each test module in a fresh subprocess")
    (option 'cgroup "--cgroup"
            help: "run isolated modules in a delegated Linux cgroup v2 directory")
    (option 'parallel "--parallel"
            value: parse-parallelism
            help: "run up to N test worker subprocesses concurrently (combine with --isolate for a fresh process per module)")
    (option 'worker-token "--worker-token"
            help: "internal persistent worker token for parallel execution")
    ;; TODO this should be a multi-option for multiple feature when getopt supports it
    (option 'features "-D"
            value: features->list
            default: []
            help: "define one or more conditional expansion feature (comma separated) for enabling tests that require external services")
    (rest-arguments 'args
                    help: "test files or directories to execute tests in; appending /... to a directory will recursively execute or tests in it. If no arguments are passed, all tests in the current directory are executed.")))

(def (gxtest-main opt)
  (setup-local-env! opt)
  (let-hash opt
    (let ((args (if (null? .args) ["."] .args))
          (verbosity (if .?quiet VERBOSITY-QUIET .verbosity)))
      (exit
       (cond
        (.?worker-token
         (run-worker .worker-token .?run .features verbosity))
        ((or .?isolate .?parallel .?cgroup)
         (run-isolated-tests args .?run .features verbosity .?global-env
                             (or .?parallel 1) .?cgroup (and .?isolate #t)))
        (else
         (run-tests args .?run .features verbosity)))))))

(def (parse-parallelism (value : :string))
  => :fixnum
  (let (cores (string->number value))
    (if (and (fixnum? cores) (fxpositive? cores))
      cores
      (raise-bad-argument gxtest "positive integer for --parallel" value))))

(def +heavy-test-indicators+
  '(:gerbil/compiler :std/make :std/misc/process
    open-process start-process! run-process
    compile-module compile-exe))

(def (datum-has-heavy-indicator? x)
  (cond
   ((symbol? x) (and (memq x +heavy-test-indicators+) #t))
   ((pair? x)
    (or (datum-has-heavy-indicator? (car x))
        (datum-has-heavy-indicator? (cdr x))))
   ((vector? x)
    (let ((len (vector-length x)))
      (let lp ((i 0))
        (and (fx< i len)
             (or (datum-has-heavy-indicator? (vector-ref x i))
                 (lp (fx1+ i)))))))
   (else #f)))

;; Structurally classify tests that invoke the compiler, build system, or child
;; processes so small integration suites start early rather than forming a tail.
(def (test-file-heavy? (file : :string))
  => :boolean
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (call-with-input-file file
       (lambda (port)
         (let lp ()
           (let (form (read port))
             (cond
              ((eof-object? form) #f)
              ((datum-has-heavy-indicator? form) #t)
              (else (lp))))))))))

(def (interleave-lists xs ys)
  (let lp ((a xs) (b ys) (acc []))
    (cond
     ((null? a) (append (reverse acc) b))
     ((null? b) (append (reverse acc) a))
     (else (lp (cdr a) (cdr b) (cons (car b) (cons (car a) acc)))))))

(def (order-parallel-files (files : :list))
  => :list
  ;; Two-tier interleaved LPT scheduling: partition compilation/subprocess
  ;; integration tests from pure unit tests, sort each tier by file size
  ;; descending (alphabetical tie-break), and interleave 1:1 so both heavy
  ;; integration suites and large protocol suites launch in the opening wave.
  (def (sort-tier entries)
    (map car
         (list-sort (lambda (a b)
                      (let ((sa (cdr a)) (sb (cdr b)))
                        (if (fx= sa sb)
                          (string<? (car a) (car b))
                          (fx> sa sb))))
                    entries)))
  (let lp ((rest files) (heavy []) (normal []))
    (match rest
      ([file . tail]
       (let* ((sz (with-catch (lambda (_) 0)
                    (lambda () (file-info-size (file-info file)))))
              (entry (cons file sz)))
         (if (test-file-heavy? file)
           (lp tail (cons entry heavy) normal)
           (lp tail heavy (cons entry normal)))))
      (else
       (interleave-lists (sort-tier heavy) (sort-tier normal))))))

(def (u8vector-find-sub (hay : :u8vector) (needle : :u8vector))
  (let ((hlen (u8vector-length hay))
        (nlen (u8vector-length needle)))
    (if (fx> nlen hlen)
      #f
      (let ((limit (fx- hlen nlen)))
        (let outer ((i 0))
          (cond
           ((fx> i limit) #f)
           ((let inner ((j 0))
              (cond
               ((fx= j nlen) #t)
               ((fx= (u8vector-ref hay (fx+ i j)) (u8vector-ref needle j))
                (inner (fx1+ j)))
               (else #f)))
            i)
           (else (outer (fx1+ i)))))))))

(defstruct gxtest-worker (child reader token seq jobs)
  final: #t)

(def (close-gxtest-worker! (w : gxtest-worker) (graceful? : :boolean))
  (using (child w.child : Process)
    (when graceful?
      (with-catch void
        (lambda ()
          (let (in (child.stdin))
            (when in
              (using (writer in : Writer)
                (writer.close))))))
      (with-catch void (lambda () (child.wait))))
    (with-catch void (lambda () (child.close)))))

(def (run-isolated-tests (args : :list) (filter :? :string)
                        (features : :list) (verbosity : :fixnum)
                        (global? : :boolean) (cores : :fixnum) (cgroup :? :string)
                        (isolate? : :boolean := #t))
  => :fixnum
  (def files (let (collected (collect-files args))
               (if (fx> cores 1) (order-parallel-files collected) collected)))
  (def program (path-expand "~~bin/gxtest"))
  (def options
    [program "-v" (number->string verbosity)
     (if global? ["-g"] []) ...
     (if filter ["-r" filter] []) ...
     (if (pair? features)
       ["-D" (string-join (map symbol->string features) ",")]
       [])
     ...])
  (def failures [])
  (def output-lock (make-mutex 'gxtest-output))
  (def (emit-line! (file : :string) (bytes : :u8vector))
    (def prefix (string-append "[" file "] "))
    (with-lock output-lock
      (lambda ()
        (display prefix)
        (write-u8vector bytes (current-output-port))
        (write-u8 10)
        (force-output))))
  (def (emit-lines! (file : :string) (lines : :list))
    (unless (null? lines)
      (let (prefix (string-append "[" file "] "))
        (with-lock output-lock
          (lambda ()
            (for-each
              (lambda (bytes)
                (display prefix)
                (write-u8vector bytes (current-output-port))
                (write-u8 10))
              lines)
            (force-output))))))
  (def (relay-output (child : Process) (file : :string))
    (with-buffered-reader (reader (child.stdout))
      ;; get-output-u8vector drains the bytes accumulated since the last line.
      (let (line (open-output-u8vector))
        (let loop ()
          (let (byte (reader.read-u8))
            (cond
             ((eof-object? byte)
              (let (tail (get-output-u8vector line))
                (unless (fxzero? (u8vector-length tail)) (emit-line! file tail))))
             ((eqv? byte 10)
              (emit-line! file (get-output-u8vector line))
              (loop))
             (else
              (write-u8 byte line)
              (loop))))))))
  (def (failed! (file : :string) (detail : :string))
    (with-lock output-lock
      (lambda ()
        (set! failures (cons (cons file detail) failures))
        (displayln "ERROR MODULE " file " " detail)
        (force-output))))
  ;; Prevent N x N CPU oversubscription when outer --parallel N spawns child
  ;; workers whose tests invoke gxc/std/make (matching gxtags parallel workers).
  (def worker-env
    (let (env (for/fold (acc []) (entry (get-environment-variables))
                (if (and (fx> cores 1) (string=? (car entry) "GERBIL_BUILD_CORES"))
                  acc
                  (cons (string-append (car entry) "=" (cdr entry)) acc))))
      (if (fx> cores 1)
        (cons "GERBIL_BUILD_CORES=1" env)
        env)))
  (def (run-single-isolated! (file : :string))
    (try
     (using (child (start-process! program [options ... "--" file]
                     environment: worker-env
                     gxexec: #t cgroup: cgroup
                     stdin-redirection: #f stderr-to-stdout: #t) : Process)
       (unwind-protect!
         (begin
           (relay-output child file)
           (using (result (child.wait) : ProcessExit)
             (cond
              (result.signal (failed! file (string-append "signal " (number->string result.signal))))
              ((not (eqv? result.code 0))
               (failed! file (string-append "exit status " (number->string result.code)))))))
         (child.close)))
     (catch (e)
       (failed! file (exception->string e)))))
  (def use-pool? (and (fx> cores 1) (not isolate?) (not cgroup) (pair? files)))
  (if (not use-pool?)
    (let (wg (and (fx> cores 1) (pair? files) (make-wg (min cores (length files)))))
      (for (file files)
        (wg-add! wg (lambda () (run-single-isolated! file))))
      (wg-wait! wg))
    ;; Persistent worker pool for --parallel N (without --isolate/--cgroup):
    ;; keeps up to N warm workers alive so expander/:std/test load once per
    ;; worker instead of once per file. Reused workers buffer output per file
    ;; and any failure/crash on a reused worker is discarded and retried in a
    ;; fresh isolated subprocess, guaranteeing zero cross-test false failures.
    (let ((queue-lock (make-mutex 'gxtest-queue))
          (pending files)
          (token-seq 0)
          (slot-count (min cores (length files))))
      (def (next-file!)
        (with-lock queue-lock
          (lambda ()
            (if (null? pending)
              #f
              (let (f (car pending))
                (set! pending (cdr pending))
                f)))))
      (def (next-token! (slot-id : :fixnum))
        (with-lock queue-lock
          (lambda ()
            (set! token-seq (fx1+ token-seq))
            (string-append (number->string (getpid)) "-"
                           (number->string slot-id) "-"
                           (number->string token-seq) "-"
                           (number->string (##flonum->exact-int
                                            (fl* (time->seconds (current-time)) 1000000.0)))))))
      (def (spawn-worker (slot-id : :fixnum))
        (let* ((tok (next-token! slot-id))
               (child (: (start-process! program [options ... "--worker-token" tok]
                           environment: worker-env
                           gxexec: #t cgroup: #f
                           stdin-redirection: #t stderr-to-stdout: #t)
                         Process))
               (reader (open-buffered-reader (using (c child : Process) (c.stdout)))))
          (make-gxtest-worker child reader tok 0 0)))
      (def (run-on-worker! (w : gxtest-worker) (file : :string) (buffer? : :boolean))
        (let* ((seq (fx1+ w.seq))
               (marker-prefix (u8vector-append #u8(0)
                                (string->utf8
                                 (string-append "GXTEST-DONE:" w.token ":" (number->string seq) ":"))))
               (req (string->utf8 (string-append (object->string (list seq file)) "\n")))
               (buffered []))
          (set! w.seq seq)
          (set! w.jobs (fx1+ w.jobs))
          (def (record! (bytes : :u8vector))
            (if buffer?
              (set! buffered (cons bytes buffered))
              (emit-line! file bytes)))
          (using ((child w.child : Process)
                  (reader w.reader : BufferedReader))
            (using (in (child.stdin) : Writer)
              (in.write req))
            (let (line (open-output-u8vector))
              (let loop ()
                (let (byte (reader.read-u8))
                  (cond
                   ((eof-object? byte)
                    (let (tail (get-output-u8vector line))
                      (unless (fxzero? (u8vector-length tail)) (record! tail)))
                    (using (result (child.wait) : ProcessExit)
                      (cond
                       (result.signal
                        (values 'eof-signal result.signal (reverse! buffered)))
                       ((eqv? result.code 0)
                        (values 'eof-ok 0 (reverse! buffered)))
                       (else
                        (values 'eof-exit result.code (reverse! buffered))))))
                   ((eqv? byte 10)
                    (let* ((raw (get-output-u8vector line))
                           (pos (u8vector-find-sub raw marker-prefix)))
                      (if pos
                        (begin
                          (when (fx> pos 0)
                            (record! (subu8vector raw 0 pos)))
                          (let* ((code-start (fx+ pos (u8vector-length marker-prefix)))
                                 (code-str (utf8->string (subu8vector raw code-start (u8vector-length raw))))
                                 (code (or (string->number code-str) 42)))
                            (values 'done code (reverse! buffered))))
                        (begin
                          (record! raw)
                          (loop)))))
                   (else
                    (write-u8 byte line)
                    (loop)))))))))
      (def threads
        (map
          (lambda (slot-id)
            (spawn
              (lambda ()
                (let (w #f)
                  (unwind-protect
                    (let loop ()
                      (let (file (next-file!))
                        (when file
                          (when (and w (fx>= (gxtest-worker-jobs w) +gxtest-worker-max-jobs+))
                            (close-gxtest-worker! w #t)
                            (set! w #f))
                          (unless w
                            (set! w (with-catch (lambda (_) #f)
                                      (lambda () (spawn-worker slot-id)))))
                          (if (not w)
                            (run-single-isolated! file)
                            (let ((reused? (fx> (gxtest-worker-jobs w) 0)))
                              (try
                               (let-values (((kind val lines) (run-on-worker! w file reused?)))
                                 (case kind
                                   ((done)
                                    (if (eqv? val 0)
                                      (when reused? (emit-lines! file lines))
                                      (begin
                                        (close-gxtest-worker! w #t)
                                        (set! w #f)
                                        (if reused?
                                          (run-single-isolated! file)
                                          (failed! file (string-append "exit status " (number->string val)))))))
                                   ((eof-ok)
                                    (when reused? (emit-lines! file lines))
                                    (close-gxtest-worker! w #f)
                                    (set! w #f))
                                   ((eof-signal)
                                    (close-gxtest-worker! w #f)
                                    (set! w #f)
                                    (if reused?
                                      (run-single-isolated! file)
                                      (failed! file (string-append "signal " (number->string val)))))
                                   (else
                                    (close-gxtest-worker! w #f)
                                    (set! w #f)
                                    (if reused?
                                      (run-single-isolated! file)
                                      (failed! file (string-append "exit status " (number->string val)))))))
                               (catch (e)
                                 (close-gxtest-worker! w #f)
                                 (set! w #f)
                                 (if reused?
                                   (run-single-isolated! file)
                                   (failed! file (exception->string e)))))))
                          (loop))))
                    (when w
                      (close-gxtest-worker! w #t)
                      (set! w #f)))))))
          (iota slot-count)))
      (for-each thread-join! threads)))
  (if (null? failures)
    0
    (begin
      (displayln "FAILED MODULES (" (length failures) "):")
      (for-each
        (lambda (failure)
          (displayln "  " (car failure) ": " (cdr failure)))
        (reverse! failures))
      (force-output)
      42)))

(def (snapshot-env)
  (let (tbl (make-hash-table))
    (for-each (lambda (entry) (hash-put! tbl (car entry) (cdr entry)))
              (get-environment-variables))
    tbl))

(def (restore-env! saved)
  (for-each
    (lambda (entry)
      (let ((k (car entry)) (v (cdr entry)))
        (if (hash-key? saved k)
          (let (orig (hash-ref saved k))
            (unless (equal? orig v) (setenv k orig)))
          (setenv k))))
    (get-environment-variables))
  (hash-for-each
    (lambda (k v)
      (unless (equal? (getenv k #f) v)
        (setenv k v)))
    saved))

(def (kill-thread-group! tg)
  (for-each kill-thread-group! (thread-group->thread-group-list tg))
  (for-each (lambda (t)
              (with-catch void (lambda () (thread-terminate! t))))
            (thread-group->thread-list tg)))

(def (run-worker (token : :string) (filter :? :string) (features : :list) (verbosity : :fixnum))
  => :fixnum
  (gerbil-load-expander!)
  (when features
    (let (root (core-context-root))
      (for (feature features)
        (core-bind-feature! feature #f 0 root))))
  ;; Pre-warm :std/test once per persistent worker.
  (with-catch void (lambda () (import-module ':std/test #f #t)))
  (let* ((allow (if filter
                  (let (rx (pregexp filter))
                    (lambda (sym) (pregexp-match rx (if (symbol? sym) (symbol->string sym) sym))))
                  (lambda (sym) #t)))
         (orig-in (current-input-port))
         (orig-out (current-output-port))
         (orig-err (current-error-port)))
    (def (display-test-result file result)
      (if (test-result-ok? result)
        (begin
          (displayln 'OK)
          (force-output))
        (notice-error `(HARNESS (,file)) result)))
    (let loop ()
      (let (req (with-catch (lambda (_) #!eof) (lambda () (read orig-in))))
        (if (eof-object? req)
          0
          (match req
            ([seq file]
             (let ((saved-dir (current-directory))
                   (saved-lp (load-path))
                   (saved-ctx (current-expander-context))
                   (saved-env (snapshot-env))
                   (tg (make-thread-group 'gxtest-job))
                   (code 42))
               (unwind-protect
                 (try
                  (let (job-thread
                        (thread-start!
                         (make-thread
                          (lambda ()
                            (let* ((mod (prepare-module file allow #t))
                                   (harness (TestHarness (object->string [file])
                                                         (TestConfig verbosity: verbosity capture-output?: #f)
                                                         [mod]))
                                   (result (test-run! harness)))
                              (display-test-result file result)
                              (if (test-result-ok? result) 0 42)))
                          'gxtest-job tg)))
                    (set! code (thread-join! job-thread)))
                  (catch (e)
                    (display-exception e orig-err)
                    (set! code 42)))
                 (begin
                   (with-catch void (lambda () (kill-thread-group! tg)))
                   (with-catch void (lambda () (current-directory saved-dir)))
                   (with-catch void (lambda () (set-load-path! saved-lp)))
                   (with-catch void (lambda () (current-expander-context saved-ctx)))
                   (with-catch void (lambda () (restore-env! saved-env)))
                   (with-catch void (lambda () (force-output orig-out)))
                   (with-catch void (lambda () (force-output orig-err)))))
               (write-char #\nul orig-out)
               (display (string-append "GXTEST-DONE:" token ":"
                                       (number->string seq) ":"
                                       (number->string code) "\n")
                        orig-out)
               (force-output orig-out)
               (loop)))
            (else 0)))))))

(def (run-tests args filter features verbosity)
  (gerbil-load-expander!)
  (def import-errors [])

  (def (display-test-result result)
    (if (test-result-ok? result)
     (begin
       (displayln 'OK)
       (force-output))
     (notice-error `(HARNESS ,args) result)))

  (when features
    (let (root (core-context-root))
      (for (feature features)
        (core-bind-feature! feature #f 0 root))))

  (let* ((files   (collect-files args))
         (allow   (if filter
                    (let (rx (pregexp filter))
                      (lambda (sym) (pregexp-match rx (if (symbol? sym) (symbol->string sym) sym))))
                    (lambda (sym) #t)))
         (harness (prepare-harness files allow verbosity))
         (result  (test-run! harness)))
    (display-test-result result)
    (if (test-result-ok? result) 0 42)))

(def (collect-files args)
  (reverse!
   (for/fold (result []) (arg args)
     (cond
      ((string-suffix? "/..." arg)
       (collect-files-r (substring arg 0 (- (string-length arg) 4)) result))
      ((eq? (file-type arg) 'directory)
       (for/fold (result result) (file (get-directory-files arg))
         (if (string-suffix? "-test.ss" file)
           (cons (string-append arg "/" file) result)
           result)))
      (else
       (cons arg result))))))

(def (collect-files-r dir result)
  (for/fold (result result) (arg (get-directory-files dir))
    (cond
     ((member arg '("." ".."))
      result)
     ((eq? (file-type (string-append dir "/" arg)) 'directory)
      (collect-files-r (string-append dir "/" arg) result))
     ((string-suffix? "-test.ss" arg)
      (cons (string-append dir "/" arg) result))
     (else result))))

(def (get-directory-files dir)
  (list-sort string<? (directory-files dir)))

(def (prepare-harness (files : :list) (allow? : :procedure) (verbosity : :fixnum))
  => TestHarness
  (let* ((modules
          (for/fold (r []) (file files : :string)
            (cons (prepare-module file allow?) r)))
         (desc
          (object->string files))
         (config
          (TestConfig verbosity: verbosity capture-output?: #f)))
    (TestHarness desc config modules)))

(def (prepare-module (file : :string) (accept? : :procedure) (reload? : :boolean := #f))
  => TestModule
  (try
   (let* ((ctx     (import-module file reload? #t))
          (exports (module-context-export ctx)))
     (let loop ((rest exports) (init #f) (finish #f) (suites []))
       (match rest
         ([export . rest]
          (if (runtime-export? export)
            (let (name (module-export-name export))
              (cond
               ((eq? name 'test-setup!)
                (loop rest
                      (: (eval-export export) :procedure)
                      finish
                      suites))
               ((eq? name 'test-cleanup!)
                (loop rest
                      init
                      (: (eval-export export) :procedure)
                      suites))
               (else
                (let (name-str (symbol->string name))
                  (if (and (string-suffix? "-test" name-str)
                           (accept? name-str))
                    (loop rest init finish
                          (cons (: (eval-export export) TestSuite) suites))
                    (loop rest init finish suites))))))
            (loop rest init finish suites)))
         (else
          (TestModule file
                      (reverse! suites)
                      []
                      (or init void)
                      (or finish void))))))
   (catch (e)
      ;; import failed
      (TestModule file
                  []
                  []
                  (lambda () (raise e))
                  void))))

(def (runtime-export? exported)
  (fx= (module-export-phi exported) 0))

(def (eval-export exported)
  (let (bind (core-resolve-module-export exported))
    (eval (binding-id bind))))
