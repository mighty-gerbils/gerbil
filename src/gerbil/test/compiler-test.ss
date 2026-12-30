;;; -*- Gerbil -*-
;;; © vyzo
;;; compiler regression tests
(import :std/test
        :std/source
        :std/io/tempfile
        (only-in :std/list/list unique)
        (only-in :std/misc/process run-process)
        :gerbil/compiler
        :gerbil/expander
        (only-in :gerbil/runtime/error Error::t contract-violation-error?
                 Error-message Error-where Error-irritants)
        :gerbil/expander/ast
        :gerbil/runtime/init)
(export compiler-output-file-test
        compiler-object-lock-test
        compiler-exe-isolation-test
        compiler-meta-jobs-test
        compiler-phase-data-test
        compiler-specializer-test
        compiler-safety-test
        compiler-typed-test
        compiler-syntax-test
        compiler-builtins-test)

(extern namespace: #f __find-library-module)

(def (file-contents file)
  (call-with-input-file file (cut read-line <> #f)))

(def (all-files dir)
  (directory-files [path: dir ignore-hidden: 'dot-and-dot-dot]))

(def compiler-output-file-test
  (test-suite "compiler output files"
    (test-case "recompilation replaces links and leaves their targets unchanged"
      (call-with-temporary-directory "gxc-output-link"
        (lambda (dir)
          (def src (path-expand "sample.ss" dir))
          (def store (path-expand "store" dir))
          (def (compile! outdir answer)
            (call-with-output-file src
              (lambda (port)
                (display "package: test\n(export answer)\n" port)
                (write ['def 'answer answer] port)))
            (import-module src #t)
            (compile-module src [output-dir: outdir invoke-gsc: #f]))
          (def outputs
            '("test/sample.scm" "test/sample~0.scm" "test/sample.ssi" "test/sample.ssxi"
              "static/test__sample.scm"))
          (compile! store "old")
          (def stored (map (lambda (file) (file-contents (path-expand file store))) outputs))
          (for-each
            (lambda (link)
              (let (out (path-expand (car link) dir))
                (for-each
                  (lambda (file)
                    (create-directory* (path-directory (path-expand file out)))
                    ((cdr link) (path-expand file store) (path-expand file out)))
                  outputs)
                (compile! out "changed")
                (check (map (lambda (file) (file-contents (path-expand file store))) outputs) => stored)
                (for-each
                  (lambda (file)
                    (check (file-info-type (file-info (path-expand file out) #f)) => 'regular))
                  outputs)
                (for-each
                  (lambda (file)
                    (check (equal? (file-contents (path-expand file out))
                                   (file-contents (path-expand file store)))
                           => #f))
                  '("test/sample~0.scm" "static/test__sample.scm"))
                ;; no temporary files remain
                (check (length (all-files (path-expand "test" out))) => 4)
                (check (length (all-files (path-expand "static" out))) => 1)))
            [(cons "symbolic" create-symbolic-link) (cons "hard" create-link)]))))
    (test-case "a failed write keeps the old file and removes the temporary one"
      (call-with-temporary-directory "gxc-output-failure"
        (lambda (dir)
          (def path (path-expand "sample.ssi" dir))
          (gxc#with-output-to-scheme-file path (cut display "good"))
          (check-exception
           (gxc#with-output-to-scheme-file path
             (lambda ()
               (display "partial")
               (force-output)
               (error "write failed")))
           error-object?)
          (check (file-contents path) => "good")
          (check (all-files dir) => '("sample.ssi")))))
    (test-case "the longest file name"
      (call-with-temporary-directory "gxc-output-name"
        (lambda (dir)
          (def name (string-append (make-string 251 #\a) ".scm"))
          (gxc#with-output-to-scheme-file (path-expand name dir) (cut display "good"))
          (check (all-files dir) => [name]))))
    (test-case "removing a file that another compiler removed"
      (call-with-temporary-directory "gxc-output-remove"
        (lambda (dir)
          (def path (path-expand "sample.ssxi" dir))
          (gxc#with-output-to-scheme-file path void)
          (gxc#remove-output-file path)
          (check (all-files dir) => [])
          (check (void? (gxc#remove-output-file path)) => #t))))))

(def compiler-object-lock-test
  (test-suite "compiler object locks"
    (test-case "the files that a macro provides are copied together"
      (call-with-temporary-directory "gxc-provided-files"
        (lambda (dir)
          (def cache (path-expand "cache" dir))
          (def out (path-expand "out" dir))
          (def files '("made/one" "made/two"))
          (def (contents root)
            (map (lambda (file) (file-contents (path-expand file root))) files))
          (def (time file)
            (time->seconds (file-info-last-modification-time (file-info file))))
          ;; The module of a build is written once, and all its files have the time of that build
          (def (make! date . texts)
            (for-each
              (lambda (file text)
                (def path (path-expand file cache))
                (create-directory* (path-directory path))
                (call-with-output-file path (cut display text <>))
                (file-last-access-and-modification-times-set!
                 path (seconds->time date) (seconds->time date)))
              files texts))
          (def src (path-expand "user.ss" dir))
          (def (compile!)
            (import-module src #t)
            (compile-module src [output-dir: out invoke-gsc: #f]))
          (call-with-output-file src
            (lambda (port)
              (for-each (lambda (form) (write form port) (newline port))
                        `(package: test
                          (import (for-syntax :gerbil/expander))
                          (export #t)
                          (defsyntax (provide-files stx)
                            (core-add-provided-files! ,cache ',files)
                            #'(def provided #t))
                          (provide-files)))))
          (make! 1000000000 "first 1" "first 2")
          (compile!)
          (check (contents out) => '("first 1" "first 2"))
          ;; Another build, with files of the same sizes, of which one is the same
          (make! 1000000100 "first 1" "other 2")
          (compile!)
          (check (contents out) => '("first 1" "other 2"))
          (for-each
            (lambda (file) (check (time (path-expand file out)) => 1000000100.))
            files)
          ;; They stay as they are when all are there
          (def (inodes) (map (lambda (file) (file-info-inode (file-info (path-expand file out)))) files))
          (def before (inodes))
          (compile!)
          (check (inodes) => before)
          ;; The same files, but the first is newer than the second. The loader would see that
          (let (now (current-time))
            (file-last-access-and-modification-times-set! (path-expand "made/one" out) now now))
          (compile!)
          (check (contents out) => '("first 1" "other 2"))
          (for-each
            (lambda (file) (check (time (path-expand file out)) => 1000000100.))
            files)
          ;; An incomplete copy
          (delete-file (path-expand "made/one" out))
          (compile!)
          (check (contents out) => '("first 1" "other 2")))))
    (test-case "contenders recheck freshness under the same lock"
      (call-with-temporary-directory "gxc-lock"
        (lambda (dir)
          (def source (path-expand "source file.scm" dir))
          (def object (path-expand "object 'file.o" dir))
          (def lock (string-append object ".lock"))
          (def trace (path-expand "trace" dir))
          (def (build)
            (gxc#invoke-with-object-file-lock lock object source "/bin/sh"
              (lambda (tmp)
                ["-c" "sleep 0.1; printf x >> \"$1\"; printf good > \"$2\"" "writer" trace tmp])))
          (def (contents file)
            (call-with-input-file file (cut read-line <> #f)))
          (call-with-output-file source (cut display "source" <>))
          (if (zero? (shell-command "command -v flock >/dev/null || command -v lockf >/dev/null"))
            (let ((first (spawn build))
                  (second (spawn build)))
              (thread-join! first)
              (thread-join! second)
              (check (contents trace) => "x")
              ;; Even a compiler that wrote a partial file must not replace a good object.
              (thread-sleep! 1.1)
              (call-with-output-file source (cut display "changed" <>))
              (check-exception
               (gxc#invoke-with-object-file-lock lock object source "/bin/sh"
                 (lambda (tmp) ["-c" "printf partial > \"$1\"; exit 1" "writer" tmp]))
               syntax-error?)
              (check (contents object) => "good")
              (check (length (directory-files dir)) => 4))
            (check-exception (build) syntax-error?)))))
    (cond-expand
     (darwin
      (test-case "Darwin object lock preserves DYLD library paths across SIP /bin/sh"
        (call-with-temporary-directory "gxc-lock-dyld"
          (lambda (dir)
            (def source (path-expand "source.scm" dir))
            (def object (path-expand "object.o" dir))
            (def lock (string-append object ".lock"))
            (def gxi (path-expand "~~bin/gxi"))
            (def old-dyld (getenv "DYLD_LIBRARY_PATH" #f))
            (def old-fallback (getenv "DYLD_FALLBACK_LIBRARY_PATH" #f))
            (def probe-dyld
              (let (p (path-expand "probe-dyld" dir))
                (if (and old-dyld (fx> (string-length old-dyld) 0))
                  (string-append p ":" old-dyld)
                  p)))
            (def probe-fallback
              (let (p (path-expand "probe-fallback" dir))
                (if (and old-fallback (fx> (string-length old-fallback) 0))
                  (string-append p ":" old-fallback)
                  p)))
            (call-with-output-file source (cut display "source" <>))
            (unwind-protect
              (begin
                (setenv "DYLD_LIBRARY_PATH")
                (setenv "DYLD_FALLBACK_LIBRARY_PATH")
                (check (gxc#preserve-dyld-command ["gsc" "-obj" "a.c"])
                       => ["gsc" "-obj" "a.c"])
                (setenv "DYLD_LIBRARY_PATH" probe-dyld)
                (setenv "DYLD_FALLBACK_LIBRARY_PATH" probe-fallback)
                (check (gxc#preserve-dyld-command ["gsc" "-obj" "a.c"])
                       => ["env"
                           (string-append "DYLD_LIBRARY_PATH=" probe-dyld)
                           (string-append "DYLD_FALLBACK_LIBRARY_PATH=" probe-fallback)
                           "gsc" "-obj" "a.c"])
                (check (gxc#preserve-dyld-command ["env" "GERBIL_LOADPATH=/x" "gxc" "a.ss"])
                       => ["env"
                           (string-append "DYLD_LIBRARY_PATH=" probe-dyld)
                           (string-append "DYLD_FALLBACK_LIBRARY_PATH=" probe-fallback)
                           "GERBIL_LOADPATH=/x" "gxc" "a.ss"])
                (when (and (file-exists? gxi)
                           (zero? (shell-command "command -v flock >/dev/null || command -v lockf >/dev/null")))
                  (gxc#invoke-with-object-file-lock lock object source gxi
                    (lambda (tmp)
                      ["-e" (object->string
                             `(call-with-output-file ,tmp
                                (lambda (p)
                                  (display (getenv "DYLD_LIBRARY_PATH" "") p)
                                  (newline p)
                                  (display (getenv "DYLD_FALLBACK_LIBRARY_PATH" "") p))))]))
                  (check (call-with-input-file object (lambda (p) [(read-line p) (read-line p)]))
                         => [probe-dyld probe-fallback])))
              (begin
                (if old-dyld (setenv "DYLD_LIBRARY_PATH" old-dyld) (setenv "DYLD_LIBRARY_PATH"))
                (if old-fallback
                  (setenv "DYLD_FALLBACK_LIBRARY_PATH" old-fallback)
                  (setenv "DYLD_FALLBACK_LIBRARY_PATH"))))))))
     (else (void)))))

(def compiler-exe-isolation-test
  (test-suite "compiler executable dependency isolation and reuse"
    (test-case "both linkers reject a shadowed runtime before writing the stub"
      (call-with-temporary-directory "gxc-exe-override"
        (lambda (dir)
          (def prefix (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
          (def file "static/gerbil__runtime__hash.scm")
          (def src (path-expand "app.ss" dir))
          (def exe (path-expand "app" dir))
          (call-with-output-file src
            (lambda (p)
              (display "package: exetest\n(export main)\n(def (main) (void))\n" p)))
          (parameterize ((current-expander-context (make-top-context)))
            (compile-module src [output-dir: dir static: #t invoke-gsc: #f])
            (copy-file (path-expand file (path-expand "lib" prefix)) (path-expand file dir))
            (for-each
             (lambda (full?)
               (check-exception
                (compile-exe src [output-file: exe output-dir: dir invoke-gsc: #f
                                  full-program-optimization: full?])
                syntax-error?))
             [#f #t])
            (check (file-exists? (string-append exe "__exe.scm")) => #f)))))
    (test-case "stale installed runtime artifacts recompile cleanly without writing to read-only prefix"
      (call-with-temporary-directory "gxc-exe-stale"
        (lambda (dir)
          (def real-home (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
          (def real-lib (path-expand "lib" real-home))
          (def real-static (path-expand "static" real-lib))
          (def fake-home (path-expand "prefix" dir))
          (def fake-lib (path-expand "lib" fake-home))
          (def fake-static (path-expand "static" fake-lib))
          (def work-lib (path-expand "work" dir))
          (def bin-dir (path-expand "bin" dir))
          (def app-src (path-expand "app.ss" dir))
          (def app-bin (path-expand "app" bin-dir))
          (def saved-load-path (load-path))
          (def saved-build-prefix (getenv "GERBIL_BUILD_PREFIX" #f))
          (create-directory* fake-static)
          (create-directory* work-lib)
          (for-each
            (lambda (f)
              (unless (equal? f "static")
                (create-symbolic-link (path-expand f real-lib) (path-expand f fake-lib))))
            (directory-files real-lib))
          (for-each
            (lambda (f)
              (if (string-prefix? "gerbil__runtime__hash." f)
                (copy-file (path-expand f real-static) (path-expand f fake-static))
                (create-symbolic-link (path-expand f real-static) (path-expand f fake-static))))
            (directory-files real-static))
          ;; Make the installed .scm strictly newer than its .c/.o so it is stale.
          (let ((stale-scm (path-expand "gerbil__runtime__hash.scm" fake-static)))
            (thread-sleep! 1.1)
            (call-with-output-file [path: stale-scm append: #t]
              (lambda (p) (display "\n" p))))
          (call-with-output-file app-src
            (lambda (p)
              (display "package: staletest\n" p)
              (write '(export main) p) (newline p)
              (write '(def (main . _) (let (ht (make-hash-table)) (hash-put! ht 'a 7) (displayln (hash-get ht 'a)))) p)
              (newline p)))
          (shell-command (string-append "chmod 555 " (object->string fake-static)))
          (unwind-protect
            (begin
              (setenv "GERBIL_BUILD_PREFIX" fake-home)
              (set-load-path! (cons* work-lib fake-lib saved-load-path))
              (parameterize ((current-expander-context (make-top-context)))
                (compile-module app-src [output-dir: work-lib static: #t invoke-gsc: #f optimize: #t])
                (compile-exe app-src [output-file: app-bin output-dir: work-lib invoke-gsc: #t optimize: #t]))
              (check (run-process [app-bin]) => "7\n")
              (check (file-exists? (path-expand "gerbil__runtime__hash.o.lock" fake-static)) => #f))
            (shell-command (string-append "chmod 755 " (object->string fake-static)))
            (if saved-build-prefix
              (setenv "GERBIL_BUILD_PREFIX" saved-build-prefix)
              (setenv "GERBIL_BUILD_PREFIX"))
            (set-load-path! saved-load-path)))))
    (test-case "writable dependencies reuse compiled objects while read-only dependencies isolate parallel builds"
      (call-with-temporary-directory "gxc-exe-reuse-ro"
        (lambda (dir)
          (def dep-lib (path-expand "deplib" dir))
          (def dep-static (path-expand "static" dep-lib))
          (def app-lib (path-expand "applib" dir))
          (def bin-dir (path-expand "bin" dir))
          (def dep-src (path-expand "shared.ss" dir))
          (def app1-src (path-expand "app1.ss" dir))
          (def app2-src (path-expand "app2.ss" dir))
          (def app1-bin (path-expand "app1" bin-dir))
          (def app2-bin (path-expand "app2" bin-dir))
          (def dep-c (path-expand "reusetest__shared.c" dep-static))
          (def dep-o (path-expand "reusetest__shared.o" dep-static))
          (def saved-load-path (load-path))
          (create-directory* dep-lib)
          (create-directory* app-lib)
          (call-with-output-file dep-src
            (lambda (p)
              (display "package: reusetest\n" p)
              (write '(export tag) p) (newline p)
              (write '(def (tag x) (string-append "ok:" x)) p) (newline p)))
          (for-each
            (lambda (src label)
              (call-with-output-file src
                (lambda (p)
                  (display "package: reusetest\n" p)
                  (write '(import ./shared) p) (newline p)
                  (write '(export main) p) (newline p)
                  (write `(def (main . _) (displayln (tag ,label))) p) (newline p))))
            [app1-src app2-src] '("one" "two"))
          (unwind-protect
            (begin
              (set-load-path! (cons* app-lib dep-lib saved-load-path))
              (parameterize ((current-expander-context (make-top-context)))
                (compile-module dep-src [output-dir: dep-lib static: #t invoke-gsc: #f optimize: #t])
                (compile-module app1-src [output-dir: app-lib static: #t invoke-gsc: #f optimize: #t])
                (compile-module app2-src [output-dir: app-lib static: #t invoke-gsc: #f optimize: #t])
                ;; Writable build 1 compiles shared.c and shared.o in place.
                (compile-exe app1-src [output-file: app1-bin output-dir: app-lib invoke-gsc: #t optimize: #t]))
              (check (file-exists? dep-c) => #t)
              (check (file-exists? dep-o) => #t)
              (let ((c-ino (file-info-inode (file-info dep-c)))
                    (o-ino (file-info-inode (file-info dep-o)))
                    (o-mt  (time->seconds (file-info-last-modification-time (file-info dep-o)))))
                (thread-sleep! 1.1)
                ;; Writable build 2 reuses shared.c and shared.o without recompiling them.
                (parameterize ((current-expander-context (make-top-context)))
                  (compile-exe app2-src [output-file: app2-bin output-dir: app-lib invoke-gsc: #t optimize: #t]))
                (check (file-info-inode (file-info dep-c)) => c-ino)
                (check (file-info-inode (file-info dep-o)) => o-ino)
                (check (time->seconds (file-info-last-modification-time (file-info dep-o))) => o-mt))
              (check (run-process [app1-bin]) => "ok:one\n")
              (check (run-process [app2-bin]) => "ok:two\n")
              ;; Now remove compiled objects, make dep-static read-only, and build both in parallel.
              (for-each (lambda (f) (when (file-exists? f) (delete-file f)))
                        [dep-c dep-o (string-append dep-o ".lock") app1-bin app2-bin])
              (shell-command (string-append "chmod 555 " (object->string dep-static)))
              (let ((t1 (spawn (lambda ()
                                 (parameterize ((current-expander-context (make-top-context)))
                                   (compile-exe app1-src [output-file: app1-bin output-dir: app-lib invoke-gsc: #t optimize: #t])))))
                    (t2 (spawn (lambda ()
                                 (parameterize ((current-expander-context (make-top-context)))
                                   (compile-exe app2-src [output-file: app2-bin output-dir: app-lib invoke-gsc: #t optimize: #t]))))))
                (thread-join! t1)
                (thread-join! t2))
              (check (run-process [app1-bin]) => "ok:one\n")
              (check (run-process [app2-bin]) => "ok:two\n")
              (check (directory-files dep-static) => '("reusetest__shared.scm")))
            (when (file-exists? dep-static)
              (shell-command (string-append "chmod 755 " (object->string dep-static))))
            (set-load-path! saved-load-path)))))))

(def compiler-meta-jobs-test
  (test-suite "compiler meta and type section compilation"
    (test-case "discover and compile a module in the same process"
      (call-with-temporary-directory "gxc-reuse-graph"
        (lambda (dir)
          (def src (path-expand "sample.ss" dir))
          (call-with-output-file src
            (lambda (p)
              (display "package: reusegraph\n(export answer)\n(def answer 42)\n" p)))
          (parameterize ((current-expander-context (make-top-context)))
            (compile-dependency-graph [src])
            (check (stx-pair? (module-context-code (import-module src))) => #t)
            (compile-module src [output-dir: dir invoke-gsc: #f])
            (check (file-exists? (path-expand "reusegraph/sample.ssi" dir)) => #t)))))
    (test-case "type sections skip inlining and user gsc options while preserving target"
      (call-with-temporary-directory "gxc-meta-jobs"
        (lambda (dir)
          (def src (path-expand "sample.ss" dir))
          (call-with-output-file src
            (lambda (port)
              (display "package: test\n" port)
              (for-each (lambda (form) (write form port) (newline port))
                '((export Point make-point add-one)
                  (defstruct Point ((x : :fixnum) (y : :fixnum)))
                  (defsyntax (add-one stx)
                    (syntax-case stx ()
                      ((_ v) #'(fx+ v 1))))
                  (def (make-point (x : :fixnum) (y : :fixnum)) => Point
                    (Point x y))))))
          (def (has-flag? opts flag value)
            (let lp ((rest opts))
              (match rest
                ([a b . tl]
                 (if (and (equal? a flag) (equal? b value))
                   #t
                   (lp (cdr rest))))
                (else #f))))
          (def (first-form path)
            (call-with-input-file path read))
          (let* ((target 'C)
                 (outdir (path-expand "C" dir))
                 (result
                  (parameterize ((current-expander-context (make-top-context)))
                    (compile-module-source src
                      [output-dir: outdir
                       target: target
                       optimize: #t
                       debug: #t
                       gsc-options: ["-e" "(include \"~~lib/_gambit#.scm\")"]])))
                 (jobs (source-build-native-jobs result))
                 (find-job
                  (lambda (suffix)
                    (find (lambda (job)
                            (match job
                              (['gsc 1 path _ _ _] (string-suffix? suffix path))
                              (else #f)))
                          jobs)))
                 (job-path (lambda (job) (caddr job)))
                 (job-opts (lambda (job) (list-ref job 5)))
                 (runtime-job (find-job "sample~0.scm"))
                 (loader-job  (find-job "sample.scm"))
                 (meta-job    (find-job "sample~1.scm"))
                 (types-job   (find-job "sample~0~types.scm"))
                 (target-str  (symbol->string target)))
            (check runtime-job ? pair?)
            (check loader-job ? pair?)
            (check meta-job ? pair?)
            (check types-job ? pair?)
            ;; Only numbered syntax sections enable inlining-limit.
            (check (and (member '(inlining-limit 200) (first-form (job-path runtime-job))) #t) => #f)
            (check (and (member '(inlining-limit 200) (first-form (job-path loader-job))) #t) => #f)
            (check (and (member '(inlining-limit 200) (first-form (job-path meta-job))) #t) => #t)
            (check (and (member '(inlining-limit 200) (first-form (job-path types-job))) #t) => #f)
            ;; Runtime and syntax sections keep user gsc options (e.g. _gambit#.scm) and debug flags.
            (check (has-flag? (job-opts runtime-job) "-target" target-str) => #t)
            (check (and (member "-e" (job-opts runtime-job)) #t) => #t)
            (check (and (member "-debug-source" (job-opts runtime-job)) #t) => #t)
            (check (has-flag? (job-opts runtime-job) "-cc-options" "-g") => #t)
            (check (has-flag? (job-opts meta-job) "-target" target-str) => #t)
            (check (and (member "-e" (job-opts meta-job)) #t) => #t)
            (check (and (member "-debug-source" (job-opts meta-job)) #t) => #t)
            (check (has-flag? (job-opts meta-job) "-cc-options" "-g") => #t)
            ;; Type sections drop user -e options and debug flags while preserving -target.
            (check (has-flag? (job-opts types-job) "-target" target-str) => #t)
            (check (and (member "-e" (job-opts types-job)) #t) => #f)
            (check (and (member "-debug-source" (job-opts types-job)) #t) => #f)
            (check (and (member "-track-scheme" (job-opts types-job)) #t) => #f)
            (check (has-flag? (job-opts types-job) "-cc-options" "-g") => #f)
            ;; Loader stubs drop user options and debug flags.
            (check (and (member "-e" (job-opts loader-job)) #t) => #f)
            (check (and (member "-debug-source" (job-opts loader-job)) #t) => #f)
            (check (and (member "-track-scheme" (job-opts loader-job)) #t) => #f)
            (check (has-flag? (job-opts loader-job) "-cc-options" "-g") => #f))
          ;; The code of a module for js stays Scheme, also that of its macros. It is another
          ;; module, as a process can't use one for two targets.
          (def js-src (path-expand "sample-js.ss" dir))
          (copy-file src js-src)
          (check (source-build-native-jobs
                  (parameterize ((current-expander-context (make-top-context)))
                    (compile-module-source js-src
                      [output-dir: (path-expand "js" dir) target: 'js optimize: #t])))
                 => []))))
    (test-case "target js leaves the loader of the process alone"
      (call-with-temporary-directory "gxc-js-scope"
        (lambda (dir)
          (def (write-file! name . data)
            (let (path (path-expand name dir))
              (create-directory* (path-directory path))
              (call-with-output-file path
                (lambda (port)
                  (for-each (lambda (datum) (write datum port) (newline port)) data)))))
          (def (file name)
            (path-normalize (path-expand name dir)))
          (def (with-js thunk)
            (call-with-compilation-target '(target: js) thunk))
          (def (in-thread thunk)
            ;; one with the parameters of here, and that runs while another is in the scope of js
            (let ((start (make-mutex)) (thread #f))
              (mutex-lock! start)
              (set! thread
                (spawn (lambda ()
                         (mutex-lock! start)
                         [(current-compilation-target) (thunk)])))
              (lambda ()
                (mutex-unlock! start)
                (thread-join! thread))))
          (def native-load-path (load-path))
          (def native-prefix (getenv "GERBIL_BUILD_PREFIX" #f))
          (create-directory* (path-expand "lib/js/std" dir))
          (write-file! "lib/scope/mod.scm" '(void))
          (write-file! "lib/js/scope/mod.scm" '(void))
          (write-file! "lib/js/scope/only.ssi"
            'prelude: ':<root> 'package: 'scope 'namespace: 'scope/only
            '(%#begin (%#extern (load-module load-module)) (%#export))
            '(%#call (%#ref load-module) (%#quote "scope/only~0")))
          (unwind-protect
            (begin
              (setenv "GERBIL_BUILD_PREFIX" dir)
              (add-load-path! (path-expand "lib" dir))
              (let ((path (load-path))
                    (observe (in-thread (cut __find-library-module "scope/mod"))))
                (check (__find-library-module "scope/mod") => (file "lib/scope/mod.scm"))
                (with-js
                 (lambda ()
                   (check (__find-library-module "scope/mod") => (file "lib/js/scope/mod.scm"))
                   (check (observe) => ['C (file "lib/scope/mod.scm")])
                   ;; another target in it, and back
                   (call-with-compilation-target '(target: C)
                     (lambda ()
                       (check (current-compilation-target) => 'C)
                       (check (load-path) => path)
                       (check (__find-library-module "scope/mod") => (file "lib/scope/mod.scm"))))
                   (check (__find-library-module "scope/mod") => (file "lib/js/scope/mod.scm"))))
                (check (__find-library-module "scope/mod") => (file "lib/scope/mod.scm"))
                ;; also after an error
                (check-exception (with-js (cut error "failed"))
                                 (lambda (exn) (equal? (Error-message exn) "failed")))
                (check (load-path) => path)
                (check (current-compilation-target) => 'C)
                ;; a module without code for C has none to run, but can get it later
                (with-js
                 (lambda ()
                   (parameterize ((current-expander-context (make-top-context)))
                     (import-module ':scope/only #f #t))))
                (check (assoc "scope/only~0" (list-modules)) => #f)
                (check-exception (load-module "scope/only~0") true)
                (write-file! "lib/scope/only~0.scm" '(define scope/only#value 42))
                (load-module "scope/only~0")
                (check (eval 'scope/only#value) => 42)))
            (set-load-path! native-load-path)
            (if native-prefix
              (setenv "GERBIL_BUILD_PREFIX" native-prefix)
              (setenv "GERBIL_BUILD_PREFIX"))))))
    (test-case "a process can't use a module for two targets"
      (call-with-temporary-directory "gxc-two-targets"
        (lambda (dir)
          (def (write-source! name . forms)
            (call-with-output-file (path-expand (string-append name ".ss") dir)
              (lambda (port)
                (display "package: twotargets\n" port)
                (for-each (lambda (form) (write form port) (newline port)) forms))))
          (def (compile! name target)
            (parameterize ((current-expander-context (make-top-context)))
              (compile-module (path-expand (string-append name ".ss") dir)
                [output-dir: (path-expand (symbol->string target) dir)
                 target: target invoke-gsc: #f optimize: #t])))
          (def (code name target)
            (call-with-input-file
                (path-expand (string-append "twotargets/" name "~0.scm")
                             (path-expand (symbol->string target) dir))
              (cut read-line <> #f)))
          (def (refused? name)
            (lambda (exn)
              (let (message (call-with-output-string (cut display-exception exn <>)))
                (and (string-contains message "for another target")
                     (string-contains message (string-append "twotargets/" name "\n"))))))
          (def forms
            '((export where show)
              (cond-expand
                (,(compilation-target? js)
                 (def where "for js")
                 (defrules show () ((_) "macro for js")))
                (else
                 (def where "for C")
                 (defrules show () ((_) "macro for C"))))))
          (for-each (lambda (name) (apply write-source! name forms)) '("lib-c" "lib-js"))
          (for-each
            (lambda (user)
              (with ([name . lib] user)
                (write-source! name `(import ,lib) '(export shown) '(def shown [where (show)]))))
            '(("user-c" . "lib-c") ("user-c2" . "lib-c") ("stale-js" . "lib-c")
              ("user-js" . "lib-js") ("stale-c" . "lib-js")))
          (compile! "lib-c" 'C)
          (compile! "user-c" 'C)
          (check (code "user-c" 'C) ? (cut string-contains <> "macro for C"))
          ;; other modules can be for another target
          (compile! "lib-js" 'js)
          (compile! "user-js" 'js)
          (check (code "user-js" 'js) ? (cut string-contains <> "macro for js"))
          ;; but not the same one, or a module that imports it
          (check-exception (compile! "lib-c" 'js) (refused? "lib-c"))
          (check-exception (compile! "stale-js" 'js) (refused? "lib-c"))
          ;; and back
          (compile! "user-c2" 'C)
          (check (code "user-c2" 'C) ? (cut string-contains <> "macro for C"))
          (check-exception (compile! "stale-c" 'C) (refused? "lib-js"))
          ;; an ordinary import is for C, also when the last compilation was for js
          (def (import! name)
            (parameterize ((current-expander-context (make-top-context)))
              (import-module (path-expand (string-append name ".ss") dir))))
          (for-each (lambda (name) (apply write-source! name forms))
                    '("starter" "seen" "seen-c" "made-js"))
          (def native-load-path (load-path))
          (compile! "starter" 'js)
          (check (load-path) => native-load-path)
          (import! "seen")
          (check-exception (compile! "seen" 'js) (refused? "seen"))
          (import! "seen-c")
          (compile! "seen-c" 'C)
          (check (code "seen-c" 'C) ? (cut string-contains <> "for C"))
          (compile! "made-js" 'js)
          (check (code "made-js" 'js) ? (cut string-contains <> "for js"))
          (check-exception (import! "made-js") (refused? "made-js"))
          ;; a prelude is a module too
          (def (write-prelude-user! name lib)
            (call-with-output-file (path-expand (string-append name ".ss") dir)
              (lambda (port)
                (for-each (cut display <> port) ["prelude: \"./" lib "\"\npackage: twotargets\n"])
                (write '(export shown) port)
                (write '(def shown (show)) port))))
          (for-each
            (lambda (name)
              (apply write-source! name
                '(import :gerbil/base)
                '(export (import: :gerbil/base) show)
                (cdr forms)))
            '("language" "language-c"))
          (write-prelude-user! "prelude-js" "language")
          (write-prelude-user! "prelude-c" "language")
          (compile! "prelude-js" 'js)
          (check (code "prelude-js" 'js) ? (cut string-contains <> "macro for js"))
          (check-exception (import! "prelude-c") (refused? "language"))
          (check-exception (compile! "prelude-c" 'C) (refused? "language"))
          (write-prelude-user! "import-c" "language-c")
          (write-prelude-user! "prelude-js2" "language-c")
          (import! "import-c")
          (check-exception (compile! "prelude-js2" 'js) (refused? "language-c"))
          ;; also the default one, as that of gxi -l
          (for-each (lambda (name) (write-source! name '(export shown) '(def shown (show))))
                    '("default-js" "default-c"))
          (let (language (make-prelude-context (import! "language-c")))
            (def (compile-default! name target)
              (parameterize ((current-expander-module-prelude language))
                (compile! name target)))
            (check-exception (compile-default! "default-js" 'js) (refused? "language-c"))
            (compile-default! "default-c" 'C)
            (check (code "default-c" 'C) ? (cut string-contains <> "macro for C"))))))))

(def (must-compile-and-execute path (dependencies []) (inspect-source #f))
  (let ((output-dir (make-temporary-file-name "compiler.out"))
        (current-load-path (load-path)))
    (add-load-path! output-dir)
    (unwind-protect
      ;; Fixture exports must not leak into another test's expander context.
      (parameterize ((current-expander-context (make-top-context)))
        (for-each
          (lambda (dependency)
            (compile-module (path-expand dependency (this-source-directory))
              [output-dir: output-dir invoke-gsc: #t optimize: #t]))
          dependencies)
        (check (compile-module (path-expand path (this-source-directory))
                 [output-dir: output-dir invoke-gsc: (not inspect-source)
                  optimize: #t])
               ? true)
        (when inspect-source
          ;; Inspect the -S output, then native-compile those exact Scheme files.
          (inspect-source output-dir)
          (let (module-dir (path-expand "test" output-dir))
            (for-each
              (lambda (file)
                (when (equal? (path-extension file) ".scm")
                  (gxc#gsc-compile-file (path-expand file module-dir) #f)))
              (directory-files module-dir))))
        (let* ((modid (string->symbol
                       (string-append ":test/"
                         (path-strip-extension (path-strip-directory path)))))
               (mod (import-module modid))
               (main-binding
                (parameterize ((current-expander-context mod))
                  (resolve-identifier 'main))))
          (eval `(import ,modid))
          (when main-binding
            ((eval (binding-id main-binding))))))
      (set-load-path! current-load-path)
      (when (file-exists? output-dir)
        (delete-file-or-directory output-dir #t)))))

(def (must-not-compile path)
  (let (output-dir (make-temporary-file-name "compiler.out"))
    (check-exception (compile-module (path-expand path (this-source-directory))
                                     [output-dir:
                                      output-dir
                                      invoke-gsc: #t
                                      optimize: #t])
                     syntax-error?)
    (delete-file-or-directory output-dir #t)))

;; Walk generated reader datums, excluding quoted contracts and locations.
(def (forms op tree)
  (cond
   ((not (pair? tree)) [])
   ((eq? (car tree) 'quote) [])
   (else
    (append (if (eq? (car tree) op) (list tree) [])
            (forms op (car tree)) (forms op (cdr tree))))))

(def (compiled-body definitions binding)
  (let (matches (filter (lambda (form) (eq? (cadr form) binding)) definitions))
    (check (length matches) => 1)
    (let (expr (caddar matches))
      (check (car expr) => 'lambda)
      expr)))

(def (check-specialized-slot-offsets factory read-slots written-slots)
  ;; Follow the generated bindings from each offset lookup into the method lambda.
  (def bindings
    (filter (lambda (form)
              (match form
                (['let _ ['lambda . _]] #t)
                (else #f)))
            (forms 'let factory)))
  (check (length bindings) => 1)
  (let* ((binding-form (car bindings))
         (method (caddr binding-form))
         (gets (forms '##unchecked-structure-ref method))
         (sets (forms '##unchecked-structure-set! method))
         (lookups (forms 'class-slot-offset factory)))
    (check (length lookups) => (+ (length read-slots) (length written-slots)))
    (check (length gets) => (length read-slots))
    (check (length sets) => (length written-slots))
    (for-each (lambda (op) (check (forms op method) => []))
              '(class-slot-offset slot-ref slot-set! unchecked-slot-ref unchecked-slot-set!))
    (def (check-offset slot operands)
      (let (matches
            (filter (lambda (binding)
                      (equal? (forms 'class-slot-offset (cadr binding))
                              (list (list 'class-slot-offset (caadr factory) (list 'quote slot)))))
                    (cadr binding-form)))
        (check (length matches) => 1)
        (check (memq (caar matches) operands) ? pair?)))
    (for-each (cut check-offset <> (map caddr gets)) read-slots)
    (for-each (cut check-offset <> (map cadddr sets)) written-slots)))

;; Evaluate an expression of a phase section as data. Return it with the code.
(def (evaluate-phase-data expr quotes)
  (def indexes (make-hash-table-eq))
  (for-each (lambda (name i) (hash-put! indexes name i))
            (map car quotes) (iota (length quotes)))
  (match (gxc#phase-value-code expr indexes)
    ([code . refs]
     (apply gx#phase-value code (list->vector (map cdr quotes)) (map eval refs)))
    (else 'code)))

(def compiler-phase-data-test
  (test-suite "phase sections as data"
    (test-case "expressions evaluate to what the code makes"
      (for-each
        (lambda (expr)
          (check (evaluate-phase-data expr []) => (eval expr)))
        '((list (gx#syntax->datum 'a) (gx#syntax->datum '1) '#f '() "s" '#\c '1.5 '-7 '100000000000000000000)
          (list (gx#syntax->datum '(a . 1)) '#(1 a) 'x: '3 (gx#syntax->datum '#(b)))
          (cons (gx#syntax->datum 'a) (cons 'b (gx#syntax->datum '(c))))
          (cons (gx#syntax->datum 'a) (cons (gx#syntax->datum 'b) '()))
          (let ((x (gx#syntax->datum '1)) (y 'outer))
            (declare (not safe))
            (let ((x (gx#syntax->datum 'inner)) (z x))
              (list x y z)))
          (let ((pair (cons 'a (gx#syntax->datum 'b))))
            (gx#syntax->datum 'ignored)
            pair)))
      (check (map gx#syntax->datum
                  (evaluate-phase-data '(list (gx#datum->syntax '#f 'a) (gx#datum->syntax__0 '#f 'b)) []))
             => '(a b)))
    (test-case "every evaluation allocates, and shares what the code shares"
      (def expr '(let ((x (list 'a (gx#syntax->datum 'b)))) (list x x (gx#syntax->datum q))))
      (let* ((q (list 'quoted)) (quotes [['q :: q]])
             (one (evaluate-phase-data expr quotes))
             (two (evaluate-phase-data expr quotes)))
        (check one => two)
        (check (eq? (car one) (cadr one)) => #t)
        (check (eq? (car one) (car two)) => #f)))
    (test-case "other expressions stay code"
      (for-each
        (lambda (expr)
          (check (evaluate-phase-data expr []) => 'code))
        '((lambda (x) x)
          (gx#one-call 'x)
          (gx#a (gx#b (lambda (x) x)))
          (gx#a (gx#b (if x y z)))
          (gx#a (##fast-call gx#b 'x) (gx#c 'x))
          (gx#a (load-module "x") (gx#c 'x))
          (gx#a (gx#b (let loop ((x '1)) (loop x))))
          (gx#a (gx#b (let ((f (gx#c '1))) (f '2))))
          (gx#a . (gx#b . gx#c)))))
    (test-case "expressions with a global that can change stay code"
      (def (encoded? expr)
        (parameterize ((gxc#current-compile-mutable-globals (list->hash-table-eq '((test#state . #t)))))
          (pair? (gxc#phase-value-code expr (make-hash-table-eq)))))
      (check (encoded? '(let ((x (test#change!))) (test#read test#other))) => #t)
      ;; a local variable of that name is another one
      (check (encoded? '(let ((test#state (test#change!))) (test#read test#state))) => #t)
      (for-each
        (lambda (expr) (check (encoded? expr) => #f))
        '((let ((x 'ignored)) (test#change!) (test#read test#state))
          (let ((x (test#change!))) (test#read test#state))
          (let () (test#change!) (test#state 'x)))))
    (test-case "quoted identifiers keep their marks"
      (def (quote-lift id name marks)
        `(define ,id (##structure gx#syntax-quote::t ',name #f (gx#current-expander-context) ,marks #f)))
      (def mark-lift
        '(define m (gx#core-deserialize-mark '(0 (name . test#name)) (gx#current-expander-context))))
      (def code '(define value (gx#one (gx#two q))))
      ;; the name of the table comes from the module that is compiled
      (def (convert lifts)
        (parameterize ((current-expander-context (import-module ':std/iter)))
          (gxc#phase-code->data lifts code)))
      (def (entries lifts)
        (match (convert lifts)
          (['begin ['define _ ['gx#phase-quotes ['quote entries]]] _ ...] entries)
          (else 'code)))
      (def (marks-of entries)
        (let (quotes (gx#phase-quotes entries))
          (map (cut eq? <> (vector-ref quotes 0))
               (gx#syntax-quote-marks (vector-ref quotes 1)))))
      (for-each
        (lambda (constructor)
          (let (entries (entries [mark-lift (quote-lift 'q 'name [constructor 'm])]))
            (check (vector-ref entries 1) => '(name #f 0))
            (check (marks-of entries) => '(#t))))
        '(list ##list))
      (check (vector-ref (entries [mark-lift (quote-lift 'q 'name ''())]) 1) => 'name)
      ;; anything else leaves the lifts as they are
      (for-each
        (lambda (marks)
          (let (lifts [mark-lift (quote-lift 'q 'name marks)])
            (check (convert lifts) => `(begin ,@lifts ,code))))
        '((##cons m '()) (##list unknown) (##list 'm) (##list . m) (##list q) '(m) m)))
    (test-case "only native C sections are data"
      (call-with-temporary-directory "gxc-phase-data"
        (lambda (dir)
          (def src (path-expand "compiler-test-support/phase-data-provider.ss" (this-source-directory)))
          (def (data-forms compile name)
            (let (out (path-expand name dir))
              (parameterize ((current-expander-context (make-top-context)))
                (compile out))
              (map (lambda (section)
                     (let (code (call-with-input-file
                                    (path-expand (string-append "test/phase-data-provider~" section ".scm") out)
                                  read-all))
                       (length (append (forms 'gx#phase-quotes code) (forms 'gx#phase-value code)))))
                   '("0" "1" "0~types"))))
          (with ([runtime syntax types] (data-forms (lambda (out) (compile-module-source src [output-dir: out])) "native"))
            (check runtime => 0)
            (check syntax ? positive?)
            (check types ? positive?))
          (check (data-forms (lambda (out) (compile-module src [output-dir: out keep-scm: #t])) "scheme")
                 => '(0 0 0))
          ;; a process can't use a module for two targets
          (check (data-forms (lambda (out) (run-process ["gxc" "-target" "js" "-S" "-d" out src])) "js")
                 => '(0 0 0)))))
    (test-case "types, interfaces, marks and phases across modules"
      (must-compile-and-execute "compiler-test-support/phase-data-client.ss"
        ["compiler-test-support/phase-data-provider.ss"]))))

(def compiler-specializer-test
  (test-suite "compiler specializer tests"
    (test-case "specializer methods"
      (must-compile-and-execute "compiler-test-support/specializer-methods.ss" []
        (lambda (output-dir)
          (def definitions
            (forms 'define
              (call-with-input-file (path-expand "test/specializer-methods~0.scm" output-dir)
                (lambda (port) (read-all port)))))
          (check-specialized-slot-offsets
           (compiled-body definitions 'test/specializer-methods#Foo::method-a::specialize)
           '(a b) '())
          (check-specialized-slot-offsets
           (compiled-body definitions 'test/specializer-methods#Bar::method-b::specialize)
           '(c d) '(last)))))
    (test-case "issue #1144"
      (must-compile-and-execute "compiler-test-support/issue-1144.ss"))
    (test-case "keyword lambda call"
      (must-compile-and-execute "compiler-test-support/keyword-lambda-call.ss"))))

(def compiler-safety-test
  (test-suite "compiler type safety tests"
    (test-case "call non procedure (1)"
      (must-not-compile "compiler-test-support/non-procedure-1.ss"))
    (test-case "call non procedure (2)"
      (must-not-compile "compiler-test-support/non-procedure-2.ss"))
    (test-case "call non procedure (3)"
      (must-not-compile "compiler-test-support/non-procedure-3.ss"))
    (test-case "call non procedure (4)"
      (must-not-compile "compiler-test-support/non-procedure-4.ss"))
    (test-case "bad return type"
      (must-not-compile "compiler-test-support/bad-return-type.ss"))
    (test-case "bad Maybe return type"
      (must-not-compile "compiler-test-support/maybe-bad-return.ss"))
    (test-case "bad typed Maybe return type"
      (must-not-compile "compiler-test-support/maybe-bad-typed-return.ss"))
    (test-case "bad Maybe void return type"
      (must-not-compile "compiler-test-support/maybe-bad-void-return.ss"))
    (test-case "nullable body cannot prove ordinary return type"
      (must-not-compile "compiler-test-support/maybe-raw-return.ss"))))

(def compiler-typed-test
  (test-suite "compiler type inference tests"
    (test-case "new-instance uses the concrete layout"
      (must-compile-and-execute "compiler-test-support/new-instance.ss" []
        (lambda (output-dir)
          (def definitions
            (forms 'define
              (call-with-input-file (path-expand "test/new-instance~0.scm" output-dir)
                (lambda (port) (read-all port)))))
          (def (body name)
            (compiled-body definitions (make-symbol 'test/new-instance# name)))
          (for-each
           (lambda (name fields)
             (let* ((code (body name)) (calls (forms '##structure code)))
               (check (length calls) => 1)
               (check (cddar calls) => (make-list fields '(quote #f)))
               (check (forms '__new-instance code) => [])
               (check (forms '##vector-length code) => [])))
           '(empty joined inbox-queue blank-error)
           [0 3 1 (class-type-field-count Error::t)])
          (let (code (body 'initialized-queue))
            (check (length (forms 'test/new-instance#QueueBase:::init! code)) => 1)
            (for-each (lambda (op) (check (forms op code) => []))
                      '(##unchecked-structure-ref __resolve-class-initializer find-method)))
          (for-each
           (lambda (name) (check (forms '##structure (body name)) => []))
           '(dynamic system custom computed)))))
    (test-case "builtin class declarations preserve allocation metadata"
      (parameterize ((gxc#current-compile-optimizer-info (gxc#make-optimizer-info)))
        (gxc#optimizer-info-init!)
        (gxc#read-ssxi! (gxc#builtin-ssxi-path) 'gerbil/builtin)
        (let (klass (gxc#optimizer-resolve-class 'test 'class::t))
          (check (gxc#!class-struct? klass) => #t)
          (check (gxc#!class-fields klass) => (cdr (vector->list (class-type-slot-vector class::t)))))
        (check (gxc#!class-system? (gxc#optimizer-resolve-class 'test 'fixnum::t)) => #t)))
    (test-case "disjointness requires proof, including system types"
      (parameterize ((gxc#current-compile-optimizer-info (gxc#make-optimizer-info)))
        (gxc#optimizer-info-init!)
        (gxc#optimizer-load-builtin-ssxi (current-expander-context))
        (def (type name) (gxc#optimizer-resolve-class 'test name))
        (check (gxc#!type-disjoint? (type 'fixnum::t) (type 'string::t)) => #t)
        (check (gxc#!type-disjoint? (type 'fixnum::t) (type 'number::t)) => #f)
        ;; Neither is a subtype of the other, but fixnums inhabit both.
        (check (gxc#!type-disjoint? (type 'number::t) (type 'immediate::t)) => #f)
        (check (gxc#!type-disjoint? (type 'false::t) (type 'boolean::t)) => #f)
        (check (gxc#!type-disjoint? (gxc#nullable-type (type 'fixnum::t))
                                  (gxc#nullable-type (type 'string::t)))
               => #f)))
    (test-case "overlapping mixins across compiled modules"
      (must-compile-and-execute "compiler-test-support/mixin-client.ss"
        ["compiler-test-support/mixin-provider.ss"]
        (lambda (output-dir)
          (def definitions
            (forms 'define
              (call-with-input-file (path-expand "test/mixin-provider~0.scm" output-dir)
                (lambda (port) (read-all port)))))
          ;; Proven disjointness still folds; do not fix overlap by disabling all
          ;; negative folding. Runtime cases check retained side effects as well.
          (for-each
           (lambda (name)
             (def body
               (compiled-body definitions
                 (string->symbol (string-append "test/mixin-provider#__" name))))
             (check (forms 'class-instance? body) => [])
             (check (forms '##structure-instance-of? body) => [])
             (check (forms '##structure-direct-instance-of? body) => []))
           '("final-disjoint" "struct-disjoint" "struct-mixins-disjoint")))))
    (test-case "refinement notices a change of nullable base in either binding table"
      (parameterize ((gxc#current-compile-optimizer-info (gxc#make-optimizer-info))
                     (gxc#current-compile-local-type (make-hash-table-eq)))
        (gxc#optimizer-info-init!)
        (gxc#optimizer-load-builtin-ssxi (current-expander-context))
        (def (nullable base)
          (gxc#nullable-type (gxc#optimizer-resolve-class 'test base)))
        (def (refine source-type)
          (gxc#optimizer-declare-type! 'source source-type)
          (gxc#apply-refine-type-info
           '(%#begin
             (%#define-values (global) (%#ref source))
             (%#let-values (((local) (%#ref global))) (%#ref local)))))
        (check (refine (nullable 'fixnum::t)) => #t)
        (check (refine (nullable 'fixnum::t)) => #f)
        (check (refine (nullable 'string::t)) => #t)
        (check (gxc#optimizer-type-expression (gxc#optimizer-lookup-type 'local))
               => '(nullable string::t))
        ;; Changing only the stored local must also trigger another iteration.
        (gxc#optimizer-declare-type! 'local (nullable 'fixnum::t) #t)
        (check (refine (nullable 'string::t)) => #t)
        (check (refine (nullable 'string::t)) => #f)))
    (test-case "statically verified procedure union"
      (must-compile-and-execute "compiler-test-support/fn-union.ss"))
    (test-case "host placement counts exports and registered methods"
      (call-with-temporary-directory "gxc-hosts"
        (lambda (out)
          (def fixtures (path-expand "compiler-test-support/" (this-source-directory)))
          (def (host-hints name (portable? #f))
            (compile-module (path-expand (string-append name ".ss") fixtures)
              [output-dir: out portable: portable?])
            (forms '##meta-info
              (call-with-input-file (path-expand (string-append "test/" name "~0.scm") out)
                read-all)))
          (check (host-hints "fixed-provider") => [])
          (check (host-hints "fixed-client")
                 => (if gxc#hybrid-hosts?
                      '((##meta-info cc-options "-D___SINGLE_HOST -D___SINGLE_HOST_LIMIT=4096"))
                      []))
          (check (host-hints "fixed-client" #t) => [])
          ;; The class and method are private, but dispatch still enters the module.
          (check (host-hints "issue-1144") => []))))
    (test-case "only immutable fixed entries bypass imported arity dispatch"
      (must-compile-and-execute "compiler-test-support/fixed-client.ss"
        ["compiler-test-support/fixed-provider.ss"]
        (lambda (output-dir)
          (def source
            (call-with-input-file (path-expand "test/fixed-client~0.scm" output-dir) read-all))
          (def targets (map cadr (forms '##fast-call source)))
          (check (memq 'test/fixed-provider#zero targets) ? pair?)
          (check (memq 'test/fixed-provider#fixed targets) ? pair?)
          (check (memq 'test/fixed-provider#collect targets) => #f)
          (check (memq 'test/fixed-provider#changeable targets) => #f))))
    (test-case "relative imports find the definitions that macros hide"
      (call-with-temporary-directory "gxc-hidden-names"
        (lambda (out)
          (def fixtures (path-expand "compiler-test-support" (this-source-directory)))
          (def (run! . args)
            (run-process ["env" (string-append "GERBIL_LOADPATH=" out ":" (getenv "GERBIL_LOADPATH" ""))
                          args ...]
                         stderr-redirection: #t check-status: #f))
          ;; each in a compiler of its own
          (for-each
            (lambda (name)
              (check (run! "gxc" "-O" "-d" out
                           (path-expand (string-append "hidden-name-" name ".ss") fixtures))
                     => ""))
            '("provider" "shared-a" "shared-b" "client"))
          (check (run! "gxi" "-e" "(import :test/hidden-name-client)" "-e" "(main)")
                 => (string-append "(first second plain inner a b temporary generated derived"
                                   " (1 2 3) (1 2 4) (1 5 6) 3 #t #f 9 (1 method) object 42 43 44"
                                   " #t #t #f #f #f #f #f method-a method-b)"))
          ;; names that are written in the source are the names at run time
          (check (run! "gxi" "-e" "(import :test/hidden-name-provider)"
                       "-e" (string-append "(write [test/hidden-name-provider#cost$%usd"
                                           " test/hidden-name-provider#cost$%usd2"
                                           " (##type-id test/hidden-name-provider#price$%tag::t)])"))
                 => "(42 43 test/hidden-name-provider#price$%tag::t)")
          ;; the types have the same names in a process that has generated more names before
          (def other (path-expand "other" out))
          (check (run! "gxi" "-e" "(import :gerbil/compiler)" "-e" "(let lp ((n 1234)) (when (> n 0) (gensym) (lp (- n 1))))"
                       "-e" (string-append "(compile-module "
                                           (object->string (path-expand "hidden-name-provider.ss" fixtures))
                                           " '(output-dir: " (object->string other)
                                           " optimize: #t invoke-gsc: #f gsc-options: () keep-scm: #t generate-ssxi: #t))"))
                 => "")
          (def (type-names dir)
            (def section
              (call-with-input-file (path-expand "test/hidden-name-provider~0~types.scm" dir) read-all))
            (filter (lambda (name) (string-contains name "~types#"))
                    (map (lambda (form) (symbol->string (cadr form))) (forms 'define section))))
          (check (type-names out) ? pair?)
          (check (type-names other) => (type-names out)))))
    (test-case "each lifted type of a module has its own name"
      (call-with-temporary-directory "gxc-type-names"
        (lambda (out)
          ;; the names of the types in the sections of a module, and those in its interface
          (def (compile-types name . body)
            (def file (path-expand (string-append name ".ss") out))
            (call-with-output-file file
              (lambda (port)
                (for-each (lambda (form) (write form port) (newline port))
                          ['package: 'test '(export #t) body ...])))
            (compile-module file [output-dir: out optimize: #f invoke-gsc: #f keep-scm: #t])
            (def dir (path-expand "test" out))
            (def (type-name? name)
              (and (symbol? name) (string-contains (symbol->string name) "types") #t))
            (def (section-names file)
              (map (lambda (form)
                     (def section (path-strip-extension file))
                     ;; the name says which section has it
                     (check (string-prefix? (string-append "test/" section "#")
                                            (symbol->string (cadr form)))
                            => #t)
                     (cadr form))
                   (filter (lambda (form) (type-name? (cadr form)))
                           (forms 'define (call-with-input-file (path-expand file dir) read-all)))))
            (def (references tree)
              (cond
               ((not (pair? tree)) [])
               ((and (eq? (car tree) '%#ref) (type-name? (cadr tree))) [(cadr tree)])
               (else (append (references (car tree)) (references (cdr tree))))))
            (def sections
              (filter (lambda (file)
                        (and (string-prefix? (string-append name "~") file)
                             (string-contains file "~types")
                             (string-suffix? ".scm" file)))
                      (directory-files dir)))
            (values (length sections)
                    (apply append (map section-names sections))
                    (references (call-with-input-file (path-expand (string-append name ".ssi") dir)
                                  read-all))))
          (def (check-types name sections types . body)
            (let ((values count defined referred) (apply compile-types name body))
              (check count => sections)
              (check (length defined) => types)
              (check (length (unique defined)) => types)
              (check (length (unique referred)) => types)
              (check (andmap (cut memq <> defined) referred) ? values)))
          ;; names in the source that look like those of generated definitions
          (check-types "same-section" 1 4
            '(defrule (install param)
               (def (f (x : param)) => param x))
            '(install :fixnum)
            '(def ($%f-0 (x : :string)) => :string x)
            '(def (f-0 (x : :string)) => :string x)
            '(def (f (x : :string)) => :string x))
          ;; two sections of one phase
          (check-types "same-phase" 2 2
            '(defrule (install param)
               (begin-syntax
                 (def (f (x : param)) => param x)))
            '(install :fixnum)
            '(install :string)))))
    (test-case "relative imports confirm fixed entries in a fresh compiler"
      (call-with-temporary-directory "gxc-fixed"
        (lambda (out)
          (def fixtures (path-expand "compiler-test-support/" (this-source-directory)))
          (def (compile! file)
            (run-process ["gxc" "-O" "-S" "-d" out (path-expand file fixtures)]))
          (def (targets)
            (compile! "fixed-client.ss")
            (map cadr (forms '##fast-call
                        (call-with-input-file (path-expand "test/fixed-client~0.scm" out) read-all))))
          (compile! "fixed-provider.ss")
          (let (calls (targets))
            (check (memq 'test/fixed-provider#zero calls) ? pair?)
            (check (memq 'test/fixed-provider#fixed calls) ? pair?)
            (check (memq 'test/fixed-provider#collect calls) => #f)
            (check (memq 'test/fixed-provider#changeable calls) => #f))
          ;; An older build of the same module could have had fixed entries
          ;; precisely where the current source has a rest or mutable binding.
          (call-with-output-file (path-expand "test/fixed-provider.ssxi" out)
            (lambda (port)
              (gxc#write-ssxi 'test/fixed-provider
                '(begin (declare-type test/fixed-provider#collect (@lambda 2 #f) 2)
                        (declare-type test/fixed-provider#changeable (@lambda 1 #f) 1))
                port)))
          (check (targets) => []))))
    (test-case "Maybe contracts across modules"
      (must-compile-and-execute "compiler-test-support/maybe-client.ss"
        ["compiler-test-support/maybe-provider.ss"]
        (lambda (output-dir)
          (def source
            (call-with-input-file (path-expand "test/maybe-client~0.scm" output-dir)
              (lambda (port) (read-all port))))
          (def definitions (forms 'define source))
          (def main (compiled-body definitions 'test/maybe-client#main))
          (let (decls (call-with-input-file (path-expand "test/maybe-client.ssxi" output-dir) read-all))
            (for-each
              (lambda (entry)
                (let* ((decl (find (lambda (d) (and (eq? (car d) 'declare-type)
                                                    (eq? (cadr d) (car entry)))) decls))
                       (sig (pgetq signature: (cdddr (caddr decl)))))
                  (check (pgetq return: sig) => (cadr entry))))
              '((test/maybe-client#forward-void void::t)
                (test/maybe-client#conditional-void void::t)
                (test/maybe-client#catch-void void::t)
                (test/maybe-client#discard-void fixnum::t))))
          (for-each
            (lambda (spec)
              (let* ((name (car spec))
                     (binding (string->symbol (string-append "test/maybe-client#" name)))
                     (unchecked (string->symbol (string-append "test/maybe-client#__" name)))
                     (body (compiled-body definitions unchecked)))
                (check (or (pair? (forms binding main)) (pair? (forms unchecked main))) => #t)
                (check (length (forms unchecked (compiled-body definitions binding))) => 1)
                (check (length (forms 'class-instance? body)) => (cadr spec))
                (check (forms 'cast body) => [])
                (check (length (forms 'cast-adapt body)) => (caddr spec))
                (check (length (forms '__raise-contract-violation body)) => (cadddr spec))
                (check (length (forms '##structure-direct-instance-of? body))
                       => (if (member name '("view-predicate-guard" "view-open")) 1 0))
                (when (member name '("class-guard" "view-guard"
                                     "class-predicate-guard" "view-predicate-guard"))
                  (check (map cadr (forms 'list body)) => '((quote #t)))
                  (check (length (forms 'if body)) => 1)
                  (check (cadddr (car (forms 'if body))) => '(quote #f)))))
            '(("class-guard" 0 0 0) ("view-guard" 0 0 0)
              ("class-predicate-guard" 1 0 0) ("view-predicate-guard" 0 0 0)
              ("class-open" 1 0 1) ("view-open" 0 1 0)))
          (let (declarations
                (forms 'declare-type
                  (call-with-input-file (path-expand "test/maybe-provider.ssxi" output-dir)
                    (lambda (port) (read-all port)))))
            (for-each
              (lambda (name)
                (let* ((decl (find (lambda (d) (eq? (cadr d) name))
                               declarations))
                       (signature (cadr (member signature: (caddr decl)))))
                  (check (cadr (member arguments: signature)) => '(t::t))
                  (check (cadr (member effect: signature)) => '(cast))))
              '(test/maybe-provider#make-View test/maybe-provider#try-View))
            (for-each
              (lambda (spec)
                (let (decl (find (lambda (decl) (eq? (cadr decl) (car spec))) declarations))
                  (check decl ? pair?)
                  (let (signature (cadr (member signature: (caddr decl))))
                    (check (cadr (member return: signature)) => (cadr spec)))))
              '((test/maybe-provider#item-result (nullable test/maybe-provider#Item::t))
                (test/maybe-provider#view-result (nullable test/maybe-provider#View::t))
                (test/maybe-provider#typed-item-result (nullable test/maybe-provider#Item::t))
                (test/maybe-provider#integer-result (nullable fixnum::t))
                (test/maybe-provider#either-view (union test/maybe-provider#View::t test/maybe-provider#SecondView::t))
                (test/maybe-provider#nullable-choice (nullable (union test/maybe-provider#View::t test/maybe-provider#SecondView::t)))
                (test/maybe-provider#void-result (nullable void::t))
                (test/maybe-provider#any-result t::t))))))
      (for-each
        (lambda (spec)
          (check (gxc#!signature-return
                  (gxc#!procedure-signature
                   (gxc#optimizer-resolve-type (car spec))))
                 => (cadr spec)))
        '((test/maybe-provider#item-result (nullable test/maybe-provider#Item::t))
          (test/maybe-provider#view-result (nullable test/maybe-provider#View::t))
          (test/maybe-provider#integer-result (nullable fixnum::t))
          (test/maybe-provider#void-result (nullable void::t))
          (test/maybe-provider#any-result t::t))))
    (test-case "nullable predicate and cast folding in generated Scheme"
      (must-compile-and-execute "compiler-test-support/nullable-fold.ss" []
        (lambda (output-dir)
          ;; compile-runtime-code writes section 0 here, not the loader or SSXI.
          (def source
            (call-with-input-file
              (path-expand "test/nullable-fold~0.scm" output-dir)
              (lambda (port) (read-all port))))
          (def definitions (forms 'define source))
          (def (binding name)
            (string->symbol (string-append "test/nullable-fold#" name)))
          (def (body name)
            (compiled-body definitions (binding name)))
          (def main (body "main"))
          (let (code (body "__maybe-item"))
            (check (length (forms 'if code)) => 1)
            (check (forms '__raise-contract-violation code) => []))
          (for-each
            (lambda (spec)
              (let* ((name (car spec))
                     (checked (body name))
                     (unchecked (body (string-append "__" name))))
                ;; The exported entry point delegates to the body being inspected.
                (check (length (forms (binding (string-append "__" name)) checked)) => 1)
                ;; main consumes every entry point (some as first-class procedures).
                (check (> (length (forms (binding name) main)) 0) => #t)
                (check (length (forms 'class-instance? unchecked)) => (cadr spec))
                (check (length (forms '##structure-direct-instance-of? unchecked)) => (caddr spec))
                (check (forms 'cast unchecked) => [])
                (check (length (forms 'cast-adapt unchecked)) => (cadddr spec))
                (check (length (forms '__raise-contract-violation unchecked))
                       => (list-ref spec 4))
                (for-each
                  (lambda (op) (check (forms (binding op) unchecked) => []))
                  '("Item?" "View?" "make-View"))
                ;; Positive evidence of folding, not just absent operations/dead code.
                (check (map cadr (forms 'list unchecked)) => (list-ref spec 5))
                (check (length (forms 'if unchecked)) => (list-ref spec 6))
                (when (and (pair? (list-ref spec 5)) (= (list-ref spec 6) 1))
                  (let (branch (car (forms 'if unchecked)))
                    (check (map cadr (forms 'list (caddr branch))) => '((quote #t)))
                    (check (cadddr branch) => '(quote #f))))))
            '(("class-known" 0 0 0 0 ((quote #t)) 0)
              ("class-truth" 0 0 0 0 ((quote #t)) 1)
              ("class-predicate" 1 0 0 0 ((quote #t)) 1)
              ("class-open-predicate" 1 0 0 0 () 0)
              ("class-open-cast" 1 0 0 1 () 1)
              ("view-known" 0 0 0 0 ((quote #t)) 0)
              ("view-truth" 0 0 0 0 ((quote #t)) 1)
              ("view-predicate" 0 1 0 0 ((quote #t)) 1)
              ("view-open-predicate" 0 1 0 0 () 0)
              ("view-open-cast" 0 1 1 0 () 1)
              ("view-convert" 0 0 1 0 () 0))))))
    (test-case "nullable interface contracts"
      (must-compile-and-execute "compiler-test-support/nullable-interface.ss"))
    (test-case "nullable intermediate dotted receivers"
      (must-compile-and-execute "compiler-test-support/nullable-dotted.ss"))
    (test-case "nullable contracts across modules"
      (must-compile-and-execute "compiler-test-support/nullable-client.ss"
        ["compiler-test-support/nullable-provider.ss"])
      (check (gxc#!signature-return
              (gxc#!procedure-signature
               (gxc#optimizer-resolve-type 'test/nullable-provider#nullable-result)))
             => '(nullable test/nullable-provider#NullableAPI::t)))
    (test-case "mutually dependent results in a loop"
      (must-compile-and-execute "compiler-test-support/recursive-values.ss"))
    (test-case "top level classes after use in procedure"
      (must-compile-and-execute "compiler-test-support/class-after-use.ss"))
    (test-case "mutable bindings infer the greatest common type"
      (must-compile-and-execute "compiler-test-support/mutable-binding-type.ss"))
    (test-case "mutable bindings with sticky type"
      (must-compile-and-execute "compiler-test-support/mutable-binding-type-2.ss"))
    (test-case "mutable bindings with fixpoint sticky type"
      (must-compile-and-execute "compiler-test-support/mutable-binding-type-3.ss"))
    (test-case "mutable bindings that become procedures"
      (must-compile-and-execute "compiler-test-support/mutable-binding-type-4.ss"))))

(def compiler-syntax-test
  (test-suite "compiler syntactic features"
    (test-case "only marked optional and keyword wrappers are lifted as rich lambdas"
      (def (liftable? expr)
        (gxc#lift-top-lambda-binding? [['f] expr]))
      (parameterize ((gxc#current-compile-symbol-table (gxc#make-symbol-table)))
        (for-each
          (lambda (form)
            (let (expr (core-expand-expression form))
              (check (liftable? expr) => #t)
              (syntax-case expr ()
                ((_ marker body)
                 (begin
                   (check (stx-e #'marker) => '@rich-lambda)
                   (check (liftable? #'body) => #f))))))
          [#'(lambda (x (y 1)) y)
           #'(lambda (x y: (y 1)) y)
           #'(lambda (x (y 1) z: (z 2)) z)])
        (check (liftable? (core-expand-expression #'(case-lambda (() 0) ((x) x))))
               => #t)))
    (test-case "optional parameters and consecutive case-lambda arms"
      (must-compile-and-execute "compiler-test-support/optional-parameters.ss" []
        (lambda (output-dir)
          (def source
            (call-with-input-file
              (path-expand "test/optional-parameters~0.scm" output-dir) read-all))
          ;; The generic argument-list dispatcher also passes the behavior
          ;; tests. Ensure the optimized entries actually use the literal.
          (check (ormap (lambda (form)
                          (member '(quote #!missing-argument) (cadr form)))
                        (forms '#!optional source))
                 ? pair?))))
    (test-case "procedures with keyword parameters"
      (must-compile-and-execute "compiler-test-support/keyword-parameters.ss" []
        (lambda (output-dir)
          (def source
            (call-with-input-file
              (path-expand "test/keyword-parameters~0.scm" output-dir) read-all))
          (def entry
            (find (lambda (form) (eq? (cadr form) 'test/keyword-parameters#optional+keywords__@))
                  (forms 'define source)))
          ;; All fallback paths share one lookup per declared keyword.
          (check (length (forms 'symbolic-table-ref entry)) => 2)
          (check (length (forms '##vector? entry)) => 1))))
    (test-case "deep dots"
      (must-compile-and-execute "compiler-test-support/deep-dots.ss"))
    (test-case "compact generated contract violation calls"
      (call-with-temporary-directory "compact-contract"
        (lambda (out)
          (def modpath (path-expand "compact-contract.ss" out))
          (call-with-output-file modpath
            (lambda (port)
              (display "package: test\n(export check-fixnum)\n(def (check-fixnum (x : :fixnum)) x)\n" port)))
          (compile-module modpath [output-dir: out optimize: #t keep-scm: #t invoke-gsc: #f])
          (let* ((source (call-with-input-file (path-expand "test/compact-contract~0.scm" out) read-all))
                 (calls (forms '__raise-contract-violation source)))
            (check (pair? calls) => #t)
            (check (forms 'raise-contract-violation-error source) => [])
            (for-each
              (lambda (call)
                (check (length call) => 4))
              calls))
          (let (exn (with-catch values
                      (lambda ()
                        (__raise-contract-violation 'test-ctx ':fixnum 'bad)
                        #f)))
            (check (contract-violation-error? exn) => #t)
            (check (Error-message exn) => "contract violation")
            (check (Error-where exn) => 'test-ctx)
            (check (Error-irritants exn) => [contract: ':fixnum value: 'bad])))))
    (test-case "expander syntax dispatch, mark cancellation, and AST subclass fallback"
      (let* ((m1 (gx#make-expander-mark #f #f 0 #f))
             (m2 (gx#make-expander-mark #f #f 0 #f))
             (s0 (make-AST 'foo 'loc0))
             (sw1 (gx#stx-apply-mark s0 m1))
             (sw2 (gx#stx-wrap s0 [m1 m2]))
             (sq (gx#make-syntax-quote 'bar 'loc1 #f [m1] #f))
             (uw (gx#stx-unwrap sw2))
             (rw (gx#stx-rewrap s0 [m1 m2])))
        (check (eq? (gx#stx-apply-mark sw1 m1) s0) => #t)
        (check (eq? (gx#stx-apply-mark sq m2) sq) => #t)
        (check (gx#stx-e sw2) => 'foo)
        (check (gx#syntax-e sw2) => 'foo)
        (check (gx#stx-source sw2) => 'loc0)
        (check (gx#syntax->datum (gx#stx-wrap [s0 42] [m1])) => '(foo 42))
        (check (gx#&identifier-wrap-marks uw) => [m1 m2])
        (check (gx#stx-e rw) => 'foo)
        (let ()
          (defstruct (custom-ast AST) (extra))
          (let (ca (make-custom-ast 'baz 'loc-c 99))
            (check (gx#stx-e ca) => 'baz)
            (check (gx#syntax-e ca) => 'baz)
            (check (gx#stx-source ca) => 'loc-c)
            (check (gx#syntax->datum ca) => 'baz)
            (check (eq? (gx#syntax-e (gx#stx-apply-mark ca m1)) ca) => #t)))))
    (test-case "interface mixins"
      (must-compile-and-execute "compiler-test-support/interface-mixin.ss"))))

(def compiler-builtins-test
  (test-suite "compiler builtins support"
    (test-case "explicit Gambit primitive leaves operands in their safety context"
      (parameterize ((gxc#current-compile-symbol-table (gxc#make-symbol-table)))
        (check (gxc#apply-generate-runtime
                (core-expand-expression #'(##fx+ (car '(4)) 1)))
               => '(##fx+ (car '(4)) '1))))
    (test-case "builtins"
      (must-compile-and-execute "compiler-test-support/builtins.ss"))
    (test-case "builtins (bad)"
      ;; TODO: add plenty of bad cases at for lots of builtins --
      ;; at least for each general shape of builtin type, an example of bad use.
      (must-not-compile "compiler-test-support/with-output-bad.ss"))))
