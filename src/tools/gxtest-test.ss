;;; -*- Gerbil -*-
;;; Subprocess isolation and bounded parallel test execution
(import :std/test
        :std/io/tempfile
        :std/list/list
        :std/misc/ports
        :std/misc/process
        :std/source
        :std/text/pregexp
        (only-in :gerbil/tools/gxtest order-parallel-files test-file-heavy?))
(export gxtest-test)

(def tool-source (path-expand "gxtest.ss" (this-source-directory)))

(def (write-fixture (directory : :string) (name : :string) (forms : :list))
  => :string
  (let (path (path-expand name directory))
    (call-with-output-file path
      (lambda (port)
        (for-each (lambda (form) (write form port) (newline port)) forms)))
    path))

(def (run-cli (directory : :string) (args : :list)
              (collect : :procedure := read-all-as-string))
  (def status #f)
  (def output
    (invoke (path-expand "~~bin/gxi")
            ["-e" (object->string `(import ,tool-source))
             "-e" (object->string `(main ,@args))]
            directory: directory coprocess: collect
            stdout-redirection: #t stderr-redirection: #t
            check-status: (lambda (value _) (set! status value))))
  (values status output))

(def (passing-fixture (directory : :string) (name : :string))
  => :string
  (write-fixture directory name
    '((import :std/test :std/os/pid)
      (export fixture-test)
      (def fixture-test
        (test-suite "fixture"
          (test-case "fresh process"
            (check (getenv "GERBIL_GXTEST_ISOLATION_PROBE" #f) => #f)
            (setenv "GERBIL_GXTEST_ISOLATION_PROBE" "changed")
            (write-file-string (string-append (number->string (getpid)) ".pid") "ran")))))))

(def gxtest-test
  (test-suite "gxtest subprocess execution"
    (test-case "isolation gives each module a fresh process and preserves its directory"
      (call-with-temporary-directory "gxtest-isolation-"
        (lambda (directory)
          (passing-fixture directory "one-test.ss")
          (passing-fixture directory "two-test.ss")
          (let-values (((status output) (run-cli directory ["--isolate" "-v" "5"])))
            (check status => 0)
            (check (length (filter (cut string-suffix? ".pid" <>)
                                  (directory-files directory))) => 2)
            (check (and (pregexp-match "CASE-OK fresh process" output) #t) => #t)))))

    (test-case "suite filters and feature flags reach isolated children"
      (call-with-temporary-directory "gxtest-options-"
        (lambda (directory)
          (write-fixture directory "options-test.ss"
            '((import :std/test)
              (export selected-test excluded-test)
              (cond-expand
                (gxtest-isolation-feature (def enabled #t))
                (else (def enabled #f)))
              (def selected-test
                (test-suite "selected"
                  (test-case "feature forwarded" (check enabled => #t))))
              (def excluded-test
                (test-suite "excluded"
                  (test-case "must not run" (error "filter was lost"))))))
          (let-values (((status output)
                        (run-cli directory ["--parallel" "2" "-D" "gxtest-isolation-feature"
                                            "-r" "^selected-test$" "-v" "5" "."])))
            (check status => 0)
            (check (and (pregexp-match "CASE-OK feature forwarded" output) #t) => #t)
            (check (pregexp-match "CASE must not run" output) => #f)))))

    (test-case "failed and abruptly exiting children do not skip later modules"
      (call-with-temporary-directory "gxtest-failure-"
        (lambda (directory)
          (write-fixture directory "a-fail-test.ss"
            '((import :std/test)
              (export fail-test)
              (def fail-test
                (test-suite "failure" (test-case "failed check" (check 1 => 2))))))
          (write-fixture directory "b-exit-test.ss"
            '((import :std/test)
              (export exit-test)
              (def exit-test
                (test-suite "exit" (test-case "abrupt exit" (exit 17))))))
          (write-fixture directory "c-kill-test.ss"
            '((import :std/test :std/os/pid :std/os/signal)
              (export kill-test)
              (def kill-test
                (test-suite "kill" (test-case "signal termination" (kill (getpid) SIGKILL))))))
          (write-fixture directory "d-import-test.ss"
            '((error "module import failed")))
          (passing-fixture directory "z-pass-test.ss")
          (for-each
            (lambda (options)
              (let-values (((status output) (run-cli directory [options ... "-v" "0" "."])))
                (check status => (* 42 256))
                (check (and (pregexp-match "ERROR MODULE .*a-fail-test.ss" output) #t) => #t)
                (check (and (pregexp-match "ERROR MODULE .*b-exit-test.ss" output) #t) => #t)
                (check (and (pregexp-match "ERROR MODULE .*c-kill-test.ss" output) #t) => #t)
                (check (and (pregexp-match "ERROR MODULE .*d-import-test.ss" output) #t) => #t)
                (let (summary (member "FAILED MODULES (4):"
                                     (call-with-input-string output read-all-as-lines)))
                  (check (and summary (length summary)) => 5)
                  (when summary
                    (check (list-sort string<?
                             (map (lambda (line) (car (string-split line #\:))) (cdr summary)))
                           => ["  ./a-fail-test.ss" "  ./b-exit-test.ss"
                               "  ./c-kill-test.ss" "  ./d-import-test.ss"])))))
            '(("--isolate") ("--parallel" "2")))
          (check (length (filter (cut string-suffix? ".pid" <>)
                                (directory-files directory))) => 2))))

    (test-case "isolated modules clean up helpers holding their output open"
      (call-with-temporary-directory "gxtest-helper-"
        (lambda (directory)
          (write-fixture directory "helper-test.ss"
            '((import :std/test)
              (export helper-test)
              (def helper-test
                (test-suite "helper"
                  (test-case "launch background writer"
                    (open-process
                     [path: "/bin/sh"
                      arguments: ["-c" "sleep 3; echo leaked-helper-output"]
                      stdout-redirection: #f stderr-redirection: #f]))))))
          (let-values (((status output) (run-cli directory ["--isolate" "-v" "0" "."])))
            (check status => 0)
            (check (pregexp-match "leaked-helper-output" output) => #f)))))

    (test-case "an unusable cgroup fails the module before it starts"
      (call-with-temporary-directory "gxtest-cgroup-"
        (lambda (directory)
          (passing-fixture directory "never-test.ss")
          (let-values (((status output) (run-cli directory ["--cgroup" directory "."])))
            (check status => (* 42 256))
            (check (and (pregexp-match "ERROR MODULE .*never-test.ss" output) #t) => #t)
            (check (filter (cut string-suffix? ".pid" <>) (directory-files directory)) => [])))))

    (when (getenv "GERBIL_TEST_CGROUP_ROOT" #f)
      (test-case "a helper in a new session is cleaned up by the module cgroup"
        (call-with-temporary-directory "gxtest-session-"
          (lambda (directory)
            (def root (getenv "GERBIL_TEST_CGROUP_ROOT"))
            (write-fixture directory "session-test.ss"
              '((import :std/test)
                (export session-test)
                (def session-test
                  (test-suite "session"
                    (test-case "start a new session"
                      (check (process-status
                              (open-process
                               [path: "/bin/sh"
                                arguments:
                                ["-c" "exec setsid -w sh -c 'cat /proc/self/cgroup > scope || exit 1; (sleep 3; echo escaped-helper-output) &'"]
                                stdout-redirection: #f stderr-redirection: #f]))
                             => 0))))))
            (let-values (((status output) (run-cli directory ["--cgroup" root "."])))
              (check status => 0)
              (check (pregexp-match "escaped-helper-output" output) => #f)
              (let (leaf (path-strip-directory
                          (call-with-input-file (path-expand "scope" directory) read-line)))
                (check (string-prefix? "gxexec-" leaf) => #t)
                (check (file-exists? (path-expand leaf root)) => #f)))))))

    (test-case "a partial UTF-8 sequence preserves the child's exit status and output"
      (call-with-temporary-directory "gxtest-bytes-"
        (lambda (directory)
          (def (run ending)
            (write-fixture directory "bytes-test.ss"
              `((import :std/test :std/os/pid :std/os/signal)
                (export bytes-test)
                (def bytes-test
                  (test-suite "bytes"
                    (test-case "partial output"
                      (write-u8 #xc3)
                      (force-output)
                      ,ending)))))
            (run-cli directory ["--isolate" "-v" "0" "bytes-test.ss"] read-all-as-u8vector))
          (def line (u8vector-append (string->utf8 "[bytes-test.ss] ") #u8(#xc3 10)))
          (let-values (((status output) (run '(exit 0))))
            (check status => 0)
            (check output => line))
          (let-values (((status output) (run '(kill (getpid) SIGKILL))))
            (def summary
              (string-append "ERROR MODULE bytes-test.ss signal 9\n"
                             "FAILED MODULES (1):\n"
                             "  bytes-test.ss: signal 9\n"))
            (check status => (* 42 256))
            (check output => (u8vector-append line (string->utf8 summary)))))))

    (test-case "parallel output preserves prefixed stdout and stderr lines and final fragments"
      (call-with-temporary-directory "gxtest-output-"
        (lambda (directory)
          (def payload (make-string 8192 #\x))
          (for-each
            (lambda (name)
              (write-fixture directory (string-append name "-test.ss")
                `((import :std/test)
                  (export fixture-test)
                  (def fixture-test
                    (test-suite "output"
                      (test-case "fragmented writes"
                        (for-each
                          (lambda (port)
                            (for-each
                              (lambda (index)
                                (display ,name port)
                                (display index port)
                                (display ,payload port)
                                (force-output port)
                                (thread-sleep! .01)
                                (display ":end" port)
                                (newline port)
                                (force-output port))
                              '(0 1 2 3)))
                          (list (current-output-port) (current-error-port)))
                        (display ,(string-append name ":tail"))
                        (force-output)
                        (exit 0)))))))
            '("a" "b"))
          (let-values (((status output)
                        (run-cli directory ["--parallel" "2" "-v" "0" "a-test.ss" "b-test.ss"])))
            (check status => 0)
            (def expected
              (append-map
               (lambda (name)
                 (def prefix (string-append "[" name "-test.ss] " name))
                 (cons (string-append prefix ":tail")
                       (append-map
                        (lambda (index)
                          (def line (string-append prefix (number->string index) payload ":end"))
                          [line line])
                        '(0 1 2 3))))
               '("a" "b")))
            (check (list-sort string<? (call-with-input-string output read-all-as-lines))
                   => (list-sort string<? expected))))))

    (test-case "parallel execution overlaps modules and respects its process limit"
      (call-with-temporary-directory "gxtest-parallel-"
        (lambda (directory)
          (for-each
            (lambda (name)
              (write-fixture directory (string-append name "-test.ss")
                `((import :std/test)
                  (export fixture-test)
                  (def fixture-test
                    (test-suite "parallel"
                      (test-case "overlap"
                        (write-file-string ,(string-append name ".start")
                                           (number->string (time->seconds (current-time))))
                        (let loop ((remaining 1000))
                          (unless (>= (length (filter (cut string-suffix? ".start" <>)
                                                      (directory-files "."))) 2)
                            (when (zero? remaining) (error "second process never started"))
                            (thread-sleep! .01)
                            (loop (1- remaining))))
                        (thread-sleep! .2)
                        (write-file-string ,(string-append name ".end")
                                           (number->string (time->seconds (current-time))))))))))
            '("a" "b" "c" "d"))
          (let-values (((status _) (run-cli directory ["--parallel" "2" "-v" "0" "."])))
            (check status => 0))
          (let* ((events
                  (append-map
                   (lambda (name)
                     [(cons (string->number (read-file-string
                                             (path-expand (string-append name ".start") directory))) 1)
                      (cons (string->number (read-file-string
                                             (path-expand (string-append name ".end") directory))) -1)])
                   '("a" "b" "c" "d")))
                 (ordered (list-sort (lambda (a b) (< (car a) (car b))) events)))
            (let loop ((rest ordered) (active 0) (peak 0))
              (if (null? rest)
                (begin (check active => 0) (check peak => 2))
                (let (active (+ active (cdar rest)))
                  (loop (cdr rest) active (max peak active)))))))))

    (test-case "parallelism must be a positive integer"
      (call-with-temporary-directory "gxtest-invalid-"
        (lambda (directory)
          (for-each
            (lambda (value)
              (let-values (((status _) (run-cli directory ["--parallel" value])))
                (check (zero? status) => #f)))
            '("0" "-1" "1.5" "nope")))))

    (test-case "installed gxtest and gerbil test load expander and build support"
      (call-with-temporary-directory "gxtest-installed-"
        (lambda (directory)
          (write-fixture directory "support-test.ss"
            '((import :std/test :std/make)
              (export support-test)
              (def support-test
                (test-suite "support"
                  (test-case "make proc available"
                    (check (procedure? make) => #t))))))
          (let ((gxtest (path-expand "~~bin/gxtest"))
                (gerbil (path-expand "~~bin/gerbil"))
                (override (path-expand "override" directory)))
            (create-directory* (path-expand "std" override))
            (when (file-exists? gxtest)
              (let (status #f)
                (invoke gxtest ["-q" "support-test.ss"]
                        directory: directory
                        coprocess: read-all-as-string
                        stdout-redirection: #t stderr-redirection: #t
                        check-status: (lambda (value _) (set! status value)))
                (check status => 0)))
            (when (file-exists? gerbil)
              (let (status #f)
                (invoke gerbil ["test" "-q" "support-test.ss"]
                        directory: directory
                        coprocess: read-all-as-string
                        stdout-redirection: #t stderr-redirection: #t
                        check-status: (lambda (value _) (set! status value)))
                (check status => 0))
              ;; A load-path entry containing std/ must fall back cleanly instead of
              ;; bypassing load-path overrides via a precompiled AOT tool.
              (let* ((status #f)
                     (existing (getenv "GERBIL_LOADPATH" #f))
                     (loadpath (if (and existing (not (string-empty? existing)))
                                 (string-append override ":" existing)
                                 override))
                     (env (cons (string-append "GERBIL_LOADPATH=" loadpath)
                                (map (lambda (e) (string-append (car e) "=" (cdr e)))
                                     (filter (lambda (e) (not (string=? (car e) "GERBIL_LOADPATH")))
                                             (get-environment-variables))))))
                (invoke gerbil ["test" "-q" "support-test.ss"]
                        directory: directory
                        environment: env
                        coprocess: read-all-as-string
                        stdout-redirection: #t stderr-redirection: #t
                        check-status: (lambda (value _) (set! status value)))
                (check status => 0)))
            (let ((bundle (path-expand "~~lib/libgerbil-std.o1"))
                  (gxi (path-expand "~~bin/gxi")))
              (when (and (file-exists? bundle) (file-exists? gxi))
                (let* ((status #f)
                       (output
                        (invoke gxi
                                ["-e" "(import :std/encoding/json :std/db/sqlite)"
                                 "-e" "(displayln (list __shared-bundle-state (json->string (hash (ok #t)))))"]
                                directory: directory
                                coprocess: read-all-as-string
                                stdout-redirection: #t stderr-redirection: #t
                                check-status: (lambda (value _) (set! status value)))))
                  (check status => 0)
                  (check (and (pregexp-match "ready \\{\"ok\":true\\}" output) #t) => #t)
                  ;; Verify all std/* phases load directly from libgerbil-std.o1
                  ;; without needing redundant standalone .o1 images on disk, and
                  ;; share static/std__*.o with libgerbil without double-registration.
                  (check (file-exists? (path-expand "~~lib/std/make~0.o1")) => #f)
                  (check (file-exists? (path-expand "~~lib/std/make.o1")) => #f)
                  (check (file-exists? (path-expand "~~lib/static/std__make.o")) => #t)
                  (let* ((prev-mod (##lookup-registered-module 'std__make))
                         (_ (load-module "std/make~0"))
                         (after-mod (##lookup-registered-module 'std__make)))
                    (check (not (not after-mod)) => #t)
                    (when prev-mod
                      (check (eq? prev-mod after-mod) => #t))))
                ;; Verify third-party packages built with std/make emit and load
                ;; their own libgerbil-bundle.o1 alongside libgerbil-std.o1.
                (let* ((pkg-src (path-expand "pkg-src" directory))
                       (pkg-lib (path-expand "pkg-lib" directory))
                       (pkg-bin (path-expand "pkg-bin" directory))
                       (status #f))
                  (create-directory* pkg-src)
                  (call-with-output-file (path-expand "gerbil.pkg" pkg-src)
                    (lambda (p) (write '(package: bundle-pkg) p) (newline p)))
                  (write-fixture pkg-src "a.ss"
                    '((export pkg-a)
                      (def (pkg-a) 21)))
                  (write-fixture pkg-src "b.ss"
                    '((import ./a)
                      (export pkg-b)
                      (def (pkg-b) (* 2 (pkg-a)))))
                  (let (build-out
                        (invoke gxi
                                ["-e"
                                 (string-append
                                  "(import :std/make)"
                                  "(make '(\"a\" \"b\")"
                                  " srcdir: " (object->string pkg-src)
                                  " libdir: " (object->string pkg-lib)
                                  " bindir: " (object->string pkg-bin)
                                  " parallelize: 4"
                                  " force: #t)")]
                                directory: pkg-src
                                coprocess: read-all-as-string
                                stdout-redirection: #t stderr-redirection: #t
                                check-status: (lambda (value _) (set! status value))))
                    (check status => 0)
                    (unless (file-exists? (path-expand "libgerbil-bundle.o1" pkg-lib))
                      (display build-out))
                    (check (file-exists? (path-expand "libgerbil-bundle.o1" pkg-lib)) => #t)
                    ;; Bundle-only package compilation skips standalone .o1 images
                    ;; and pure loader .o objects.
                    (check (file-exists? (path-expand "bundle-pkg/a.o1" pkg-lib)) => #f)
                    (check (file-exists? (path-expand "bundle-pkg/a~0.o1" pkg-lib)) => #f)
                    (check (file-exists? (path-expand "bundle-pkg/b.o1" pkg-lib)) => #f)
                    (check (file-exists? (path-expand ".bundle-obj/bundle-pkg/a.o" pkg-lib)) => #f)
                    (check (file-exists? (path-expand ".bundle-obj/bundle-pkg/b.o" pkg-lib)) => #f))
                  (let* ((existing (getenv "GERBIL_LOADPATH" #f))
                         (loadpath (if (and existing (not (string-empty? existing)))
                                     (string-append pkg-lib ":" existing)
                                     pkg-lib))
                         (env (cons (string-append "GERBIL_LOADPATH=" loadpath)
                                    (map (lambda (e) (string-append (car e) "=" (cdr e)))
                                         (filter (lambda (e) (not (string=? (car e) "GERBIL_LOADPATH")))
                                                 (get-environment-variables)))))
                         (out
                          (invoke gxi
                                  ["-e" "(import :bundle-pkg/b :std/encoding/json)"
                                   "-e" "(displayln (list (pkg-b) __shared-bundle-state (hash-length __shared-bundles) (json->string (hash (v (pkg-b))))))"]
                                  directory: directory
                                  environment: env
                                  coprocess: read-all-as-string
                                  stdout-redirection: #t stderr-redirection: #t
                                  check-status: (lambda (value _) (set! status value)))))
                    (check status => 0)
                    (check (and (pregexp-match "\\(42 ready [2-9] \\{\"v\":42\\}\\)" out) #t) => #t)
                    ;; Concurrent multi-thread load-module stress test across
                    ;; libgerbil-bundle.o1 and libgerbil-std.o1 simultaneously.
                    (let (conc-out
                          (invoke gxi
                                  ["-e"
                                   "(let ((ts (map (lambda (i) (spawn (lambda () (load-module \"bundle-pkg/b\") (load-module \"std/encoding/json\") (load-module \"std/db/sqlite\") i))) (iota 8)))) (for-each thread-join! ts) (displayln (list 'concurrent-ok (length ts) __shared-bundle-state)))"]
                                  directory: directory
                                  environment: env
                                  coprocess: read-all-as-string
                                  stdout-redirection: #t stderr-redirection: #t
                                  check-status: (lambda (value _) (set! status value))))
                      (check status => 0)
                      (check (and (pregexp-match "\\(concurrent-ok 8 ready\\)" conc-out) #t) => #t))
                    ;; Disk override precedence: recompiling a.ss twice to .o1/.o2
                    ;; without rebuilding libgerbil-bundle.o1 must serve the new
                    ;; disk image (200) instead of stale bundled code (42).
                    (write-fixture pkg-src "a.ss"
                      '((export pkg-a)
                        (def (pkg-a) 50)))
                    (let (gxc (path-expand "~~bin/gxc"))
                      (invoke gxc ["-d" pkg-lib (path-expand "a.ss" pkg-src)]
                              directory: pkg-src
                              environment: env
                              coprocess: read-all-as-string
                              stdout-redirection: #t stderr-redirection: #t
                              check-status: (lambda (value _) (set! status value)))
                      (check status => 0)
                      (write-fixture pkg-src "a.ss"
                        '((export pkg-a)
                          (def (pkg-a) 100)))
                      (invoke gxc ["-d" pkg-lib (path-expand "a.ss" pkg-src)]
                              directory: pkg-src
                              environment: env
                              coprocess: read-all-as-string
                              stdout-redirection: #t stderr-redirection: #t
                              check-status: (lambda (value _) (set! status value)))
                      (check status => 0))
                    (check (file-exists? (path-expand "bundle-pkg/a~0.o2" pkg-lib)) => #t)
                    (let (override-out
                          (invoke gxi
                                  ["-e" "(import :bundle-pkg/b)"
                                   "-e" "(displayln (list 'override (pkg-b)))"]
                                  directory: directory
                                  environment: env
                                  coprocess: read-all-as-string
                                  stdout-redirection: #t stderr-redirection: #t
                                  check-status: (lambda (value _) (set! status value))))
                      (check status => 0)
                      (check (and (pregexp-match "\\(override 200\\)" override-out) #t) => #t))
                    ;; Subsequent std/make rebuild must clean ALL stale .o1/.o2
                    ;; disk overrides and serve the updated value (600) from the
                    ;; relinked libgerbil-bundle.o1.
                    (write-fixture pkg-src "a.ss"
                      '((export pkg-a)
                        (def (pkg-a) 300)))
                    (invoke gxi
                            ["-e"
                             (string-append
                              "(import :std/make)"
                              "(make '(\"a\" \"b\")"
                              " srcdir: " (object->string pkg-src)
                              " libdir: " (object->string pkg-lib)
                              " bindir: " (object->string pkg-bin)
                              " parallelize: 4"
                              " force: #t)")]
                            directory: pkg-src
                            coprocess: read-all-as-string
                            stdout-redirection: #t stderr-redirection: #t
                            check-status: (lambda (value _) (set! status value)))
                    (check status => 0)
                    (check (file-exists? (path-expand "bundle-pkg/a~0.o1" pkg-lib)) => #f)
                    (check (file-exists? (path-expand "bundle-pkg/a~0.o2" pkg-lib)) => #f)
                    (let (restored-out
                          (invoke gxi
                                  ["-e" "(import :bundle-pkg/b)"
                                   "-e" "(displayln (list 'restored (pkg-b)))"]
                                  directory: directory
                                  environment: env
                                  coprocess: read-all-as-string
                                  stdout-redirection: #t stderr-redirection: #t
                                  check-status: (lambda (value _) (set! status value))))
                      (check status => 0)
                      (check (and (pregexp-match "\\(restored 600\\)" restored-out) #t) => #t))))))))))

    (test-case "parallel worker pool reuses workers while --isolate --parallel forces fresh processes"
      (call-with-temporary-directory "gxtest-pool-reuse-"
        (lambda (directory)
          (for-each
            (lambda (name)
              (passing-fixture directory (string-append name "-test.ss")))
            '("p1" "p2" "p3" "p4"))
          ;; Pooled --parallel 2 must reuse <= 2 worker PIDs across 4 modules
          ;; while still restoring env vars (passing-fixture checks env is unset).
          (let-values (((status output) (run-cli directory ["--parallel" "2" "-v" "0" "."])))
            (check status => 0)
            (let (pids (filter (cut string-suffix? ".pid" <>) (directory-files directory)))
              (check (<= (length pids) 2) => #t)
              (check (>= (length pids) 1) => #t)))
          ;; Explicit --isolate --parallel 2 must launch 4 fresh PIDs.
          (for-each
            (lambda (f)
              (when (string-suffix? ".pid" f)
                (delete-file (path-expand f directory))))
            (directory-files directory))
          (let-values (((status _) (run-cli directory ["--isolate" "--parallel" "2" "-v" "0" "."])))
            (check status => 0)
            (check (length (filter (cut string-suffix? ".pid" <>)
                                   (directory-files directory))) => 4)))))

    (test-case "reused worker pollution triggers silent isolated retry with zero false error noise"
      (call-with-temporary-directory "gxtest-pool-retry-"
        (lambda (directory)
          ;; Make poison-test larger so LPT schedules it first on worker slot 1;
          ;; sensitive-test fails if __gxtest_poison_marker is bound in the Gambit
          ;; global table, proving the coordinator discards polluted failure output
          ;; and retries cleanly in an isolated process.
          (write-fixture directory "a-poison-test.ss"
            `((import :std/test)
              (export poison-test)
              (def pad ,(make-string 4096 #\p))
              (def poison-test
                (test-suite "poison"
                  (test-case "pollute global state"
                    (eval '(define __gxtest_poison_marker 'leaked))
                    (check (string-length pad) => 4096))))))
          (write-fixture directory "b-sensitive-test.ss"
            '((import :std/test)
              (export sensitive-test)
              (def sensitive-test
                (test-suite "sensitive"
                  (test-case "must not see leaked global"
                    (let (leaked? (with-catch (lambda (_) #f)
                                    (lambda () (eval '__gxtest_poison_marker) #t)))
                      (when leaked?
                        (displayln "POLLUTED_NOISE_MUST_NOT_APPEAR"))
                      (check leaked? => #f)))))))
          (write-fixture directory "c-sensitive2-test.ss"
            '((import :std/test)
              (export sensitive2-test)
              (def sensitive2-test
                (test-suite "sensitive2"
                  (test-case "must not see leaked global 2"
                    (let (leaked? (with-catch (lambda (_) #f)
                                    (lambda () (eval '__gxtest_poison_marker) #t)))
                      (when leaked?
                        (displayln "POLLUTED_NOISE_MUST_NOT_APPEAR"))
                      (check leaked? => #f)))))))
          (let-values (((status output) (run-cli directory ["--parallel" "2" "-v" "0" "."])))
            (check status => 0)
            (check (pregexp-match "POLLUTED_NOISE_MUST_NOT_APPEAR" output) => #f)
            (check (pregexp-match "ERROR MODULE" output) => #f)))))

    (test-case "worker framing resists spoofed markers and preserves trailing fragments"
      (call-with-temporary-directory "gxtest-pool-frame-"
        (lambda (directory)
          (write-fixture directory "spoof1-test.ss"
            '((import :std/test)
              (export spoof1-test)
              (def spoof1-test
                (test-suite "spoof1"
                  (test-case "fake marker and tail"
                    (displayln "GXTEST-DONE:fake:1:42")
                    (display "frag-one")
                    (force-output)
                    (check 1 => 1))))))
          (write-fixture directory "spoof2-test.ss"
            '((import :std/test)
              (export spoof2-test)
              (def spoof2-test
                (test-suite "spoof2"
                  (test-case "partial utf8 and tail"
                    (displayln "GXTEST-DONE:0-0-0:1:42")
                    (display "frag-two")
                    (force-output)
                    (check 2 => 2))))))
          (let-values (((status output) (run-cli directory ["--parallel" "2" "-v" "0" "."])))
            (check status => 0)
            (check (and (pregexp-match "\\[\\./spoof1-test\\.ss\\] GXTEST-DONE:fake:1:42" output) #t) => #t)
            (check (and (pregexp-match "\\[\\./spoof1-test\\.ss\\] frag-one" output) #t) => #t)
            (check (and (pregexp-match "\\[\\./spoof2-test\\.ss\\] frag-two" output) #t) => #t)))))

    (test-case "persistent worker terminates leaked background threads between modules"
      (call-with-temporary-directory "gxtest-pool-threads-"
        (lambda (directory)
          (write-fixture directory "a-leak-test.ss"
            `((import :std/test)
              (export leak-test)
              (def pad ,(make-string 4096 #\t))
              (def leak-test
                (test-suite "leak"
                  (test-case "spawn leaked background thread"
                    (spawn (lambda ()
                             (thread-sleep! 0.15)
                             (displayln "LEAKED_THREAD_MUST_NOT_APPEAR")
                             (force-output)))
                    (check (string-length pad) => 4096))))))
          (write-fixture directory "b-wait-test.ss"
            '((import :std/test)
              (export wait-test)
              (def wait-test
                (test-suite "wait"
                  (test-case "sleep past leaked thread timer"
                    (thread-sleep! 0.3)
                    (check 1 => 1))))))
          (write-fixture directory "c-wait2-test.ss"
            '((import :std/test)
              (export wait2-test)
              (def wait2-test
                (test-suite "wait2"
                  (test-case "sleep past leaked thread timer 2"
                    (thread-sleep! 0.3)
                    (check 2 => 2))))))
          (let-values (((status output) (run-cli directory ["--parallel" "2" "-v" "0" "."])))
            (check status => 0)
            (check (pregexp-match "LEAKED_THREAD_MUST_NOT_APPEAR" output) => #f)))))

    (test-case "order-parallel-files structurally classifies and interleaves heavy and normal tests"
      (call-with-temporary-directory "gxtest-order-"
        (lambda (directory)
          (let ((h-big   (path-expand "h-big-test.ss" directory))
                (h-small (path-expand "h-small-test.ss" directory))
                (n-big   (path-expand "n-big-test.ss" directory))
                (n-small (path-expand "n-small-test.ss" directory)))
            (write-fixture directory "h-big-test.ss"
              `((import :std/test :gerbil/compiler)
                (def pad ,(make-string 2000 #\a))))
            (write-fixture directory "h-small-test.ss"
              '((import :std/test)
                (def (run) (open-process [path: "true"]))))
            (write-fixture directory "n-big-test.ss"
              `((import :std/test)
                (def pad ,(make-string 4000 #\b))))
            (write-fixture directory "n-small-test.ss"
              '((import :std/test) (def x 1)))
            (check (test-file-heavy? h-big) => #t)
            (check (test-file-heavy? h-small) => #t)
            (check (test-file-heavy? n-big) => #f)
            (check (test-file-heavy? n-small) => #f)
            (check (order-parallel-files [n-small h-small n-big h-big])
                   => [h-big n-big h-small n-small])))))

    (test-case "default incremental cache hits on warm run, respects --no-cache, invalidates on body-only dep/fixture edits, and never caches failures"
      (call-with-temporary-directory "gxtest-incr-"
        (lambda (directory)
          (let ((cache-dir (path-expand "cache" directory))
                (fix-dir (path-expand "b-test" directory)))
            (create-directory fix-dir)
            (call-with-output-file (path-expand "data.txt" fix-dir)
              (lambda (p) (display "v1" p)))
            (write-fixture directory "lib-a.ss"
              '((export val-a)
                (def (val-a) 10)))
            (write-fixture directory "lib-b.ss"
              '((export val-b)
                (def (val-b) 20)))
            (write-fixture directory "a-test.ss"
              '((import :std/test "./lib-a")
                (export a-test)
                (def a-test
                  (test-suite "a"
                    (test-case "check a"
                      (check (val-a) => 10))))))
            (write-fixture directory "b-test.ss"
              `((import :std/test "./lib-b")
                (export b-test)
                (def b-test
                  (test-suite "b"
                    (test-case "check b and fixture"
                      (check (val-b) => 20)
                      (let (s (call-with-input-file ,(path-expand "data.txt" fix-dir)
                                (lambda (p) (read-line p #f))))
                        (check s => "v1")))))))
            (write-fixture directory "fail-test.ss"
              '((import :std/test)
                (export fail-test)
                (def fail-test
                  (test-suite "fail"
                    (test-case "always fails"
                      (check 1 => 2))))))
            ;; 1. Cold default run (no --incremental or --parallel needed): 0 cached, 2 executed
            (let-values (((st1 out1)
                          (run-cli directory ["--cache-dir" cache-dir
                                              "-q" "a-test.ss" "b-test.ss"])))
              (check st1 => 0)
              (check (pregexp-match "gxtest cached:" out1) => #f))
            ;; 2. Warm default run: 2 cached, 0 executed
            (let-values (((st2 out2)
                          (run-cli directory ["--cache-dir" cache-dir
                                              "-q" "a-test.ss" "b-test.ss"])))
              (check st2 => 0)
              (check (and (pregexp-match "gxtest cached: 2 cached, 0 executed" out2) #t) => #t))
            ;; 2b. Explicit --no-cache forces re-execution even when warm cache exists
            (let-values (((st2b out2b)
                          (run-cli directory ["--no-cache" "--cache-dir" cache-dir
                                              "-q" "a-test.ss" "b-test.ss"])))
              (check st2b => 0)
              (check (pregexp-match "gxtest cached:" out2b) => #f))
            ;; 3. Body-only edit to lib-a.ss: a-test.ss MUST re-run (and fail since val-a=99 != 10),
            ;;    while unrelated b-test.ss MUST hit cache (1 cached, 1 executed)!
            (write-fixture directory "lib-a.ss"
              '((export val-a)
                (def (val-a) 99)))
            (let-values (((st3 out3)
                          (run-cli directory ["--cache-dir" cache-dir
                                              "-q" "a-test.ss" "b-test.ss"])))
              (check (not (zero? st3)) => #t)
              (check (and (pregexp-match "gxtest cached: 1 cached, 1 executed" out3) #t) => #t))
            ;; Restore lib-a.ss back to 10 -> hits previous valid cache!
            (write-fixture directory "lib-a.ss"
              '((export val-a)
                (def (val-a) 10)))
            (let-values (((st4 out4)
                          (run-cli directory ["--cache-dir" cache-dir
                                              "-q" "a-test.ss" "b-test.ss"])))
              (check st4 => 0)
              (check (and (pregexp-match "gxtest cached: 2 cached, 0 executed" out4) #t) => #t))
            ;; 4. Support fixture edit under b-test/data.txt: b-test.ss MUST re-run and fail,
            ;;    while unrelated a-test.ss MUST stay cached (1 cached, 1 executed)!
            (call-with-output-file (path-expand "data.txt" fix-dir)
              (lambda (p) (display "v2" p)))
            (let-values (((st5 out5)
                          (run-cli directory ["--cache-dir" cache-dir
                                              "-q" "a-test.ss" "b-test.ss"])))
              (check (not (zero? st5)) => #t)
              (check (and (pregexp-match "gxtest cached: 1 cached, 1 executed" out5) #t) => #t))
            ;; 5. Failing test is NEVER cached across repeated runs!
            (let-values (((stf1 outf1)
                          (run-cli directory ["--cache-dir" cache-dir
                                              "-q" "fail-test.ss"])))
              (check (not (zero? stf1)) => #t)
              (check (pregexp-match "gxtest cached:" outf1) => #f))
            (let-values (((stf2 outf2)
                          (run-cli directory ["--cache-dir" cache-dir
                                              "-q" "fail-test.ss"])))
              (check (not (zero? stf2)) => #t)
              (check (pregexp-match "gxtest cached:" outf2) => #f))
            ;; 6. Different -r filter or -D feature MUST NOT false-hit cache!
            (let-values (((st6 out6)
                          (run-cli directory ["--cache-dir" cache-dir
                                              "-q" "-r" "a-test" "a-test.ss"])))
              (check st6 => 0)
              (check (pregexp-match "gxtest cached:" out6) => #f))
            (let-values (((st7 out7)
                          (run-cli directory ["--cache-dir" cache-dir
                                              "-q" "-D" "extra" "a-test.ss"])))
              (check st7 => 0)
              (check (pregexp-match "gxtest cached:" out7) => #f))))))

    (test-case "persistent Dune stat digest-db accelerates warm hits and enforces 1s mtime race-window guard"
      (call-with-temporary-directory "gxtest-digest-db-"
        (lambda (directory)
          (let ((cache-dir (path-expand "cache" directory))
                (fix-dir (path-expand "race-test" directory)))
            (create-directory fix-dir)
            (call-with-output-file (path-expand "val.txt" fix-dir)
              (lambda (p) (display "v1" p)))
            (write-fixture directory "race-test.ss"
              `((import :std/test)
                (export race-test)
                (def race-test
                  (test-suite "race"
                    (test-case "reads fixture"
                      (let (s (call-with-input-file ,(path-expand "val.txt" fix-dir)
                                (lambda (p) (read-line p #f))))
                        (check s => "v1")))))))
            ;; 1. Immediate run while val.txt is < 1s old (inside Dune race window):
            ;;    must pass, and MUST NOT persist unstable recent entries that could
            ;;    cause a false hit on a rapid same-second same-size overwrite.
            (let-values (((st1 _)
                          (run-cli directory ["--cache-dir" cache-dir
                                              "-q" "race-test.ss"])))
              (check st1 => 0))
            ;; Immediately overwrite with same-size "v2" (within race window):
            ;; MUST detect content change and fail instead of false-hitting cache!
            (call-with-output-file [path: (path-expand "val.txt" fix-dir)
                                    create: 'maybe truncate: #t]
              (lambda (p) (display "v2" p)))
            (let-values (((st2 out2)
                          (run-cli directory ["--cache-dir" cache-dir
                                              "-q" "race-test.ss"])))
              (check (not (zero? st2)) => #t)
              (check (pregexp-match "gxtest cached:" out2) => #f))
            ;; 2. Restore "v1", wait > 1.1s so files leave the Dune race window,
            ;;    then verify digest-db.v1 is persisted atomically and warm run hits cache.
            (call-with-output-file [path: (path-expand "val.txt" fix-dir)
                                    create: 'maybe truncate: #t]
              (lambda (p) (display "v1" p)))
            (thread-sleep! 1.15)
            (let-values (((st3 _)
                          (run-cli directory ["--cache-dir" cache-dir
                                              "-q" "race-test.ss"])))
              (check st3 => 0))
            (let ((db-path (path-expand "digest-db.v1" cache-dir)))
              (check (file-exists? db-path) => #t)
              (let ((db-data (call-with-input-file db-path read)))
                (check (and (pair? db-data) (eq? (car db-data) 'gxtest-digest-db-v1)) => #t))
              ;; Warm hit using persisted digest-db.v1 (and zero DB rewrite on clean warm run)
              (let ((db-mtime0 (time->seconds (file-info-last-modification-time (file-info db-path)))))
                (let-values (((st4 out4)
                              (run-cli directory ["--cache-dir" cache-dir
                                                  "-q" "race-test.ss"])))
                  (check st4 => 0)
                  (check (and (pregexp-match "gxtest cached: 1 cached, 0 executed" out4) #t) => #t)
                  (check (time->seconds (file-info-last-modification-time (file-info db-path))) => db-mtime0))))))))))
