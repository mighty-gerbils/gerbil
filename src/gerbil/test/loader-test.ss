;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Explicit-file loads share ordinary runtime loader ownership, and the fetch hook
(import (only-in :gerbil/runtime/thread spawn-thread)
        (only-in :gerbil/runtime/loader reload-module-from-file)
        :std/test
        :std/io/tempfile
        :std/misc/ports
        :std/misc/process
        :std/sync/threads
        (only-in :gerbil/expander core-resolve-library-module-path))
(export loader-test loader-fetch-test)
(extern namespace: #f __load-mx set-fetch-library-module!)

(def (write-source (path : :string) (form : :t))
  => :void
  (call-with-output-file path (cut write form <>)))

(def loader-test
  (test-suite "runtime explicit-file module loading"
    (test-case "explicit reload replaces the cached artifact and recovers failures"
      (call-with-temporary-directory "core-reload-"
        (lambda (dir)
          (let ((first (path-expand "first.scm" dir))
                (second (path-expand "second.scm" dir))
                (marker (path-expand "marker" dir))
                (module (string-append "test/" (path-strip-directory dir)))
                (paths (load-path)))
            (write-source first '(raise 'reload-failure))
            (write-source second `(call-with-output-file ,marker (lambda (p) (display "reloaded" p))))
            (check (with-catch values (cut load-module-from-file module first)) => 'reload-failure)
            (let (loaded (reload-module-from-file module second))
              (check (load-module module) => loaded)
              (check (cdr (assoc module (list-modules))) => loaded))
            (check (read-file-string marker) => "reloaded")
            (check (load-path) => paths)
            (check-exception (reload-module-from-file "gerbil/runtime" second) error?)))))

    (test-case "canonical cache and load order without changing the search path"
      (call-with-temporary-directory "core-loader-"
        (lambda (dir)
          (let ((source (path-expand "renamed.scm" dir))
                (marker (path-expand "marker" dir))
                (module (string-append "test/" (path-strip-directory dir)))
                (paths (load-path)))
            (write-source source `(call-with-output-file ,marker (lambda (port) (display "once" port))))
            (let (loaded (load-module-from-file module source))
              (check (load-module module) => loaded)
              (check (load-module-from-file module "/does/not/exist") => loaded)
              (check (cdr (assoc module (list-modules))) => loaded)
              (check (module-load-order module) ? positive?))
            (check (read-file-string marker) => "once")
            (check (load-path) => paths)))))

    (test-case "concurrent explicit loads initialize once"
      (call-with-temporary-directory "core-loader-"
        (lambda (dir)
          (let ((source (path-expand "concurrent.scm" dir))
                (marker (path-expand "marker" dir))
                (module (string-append "test/" (path-strip-directory dir))))
            (write-source source
              `(begin
                 (thread-sleep! .05)
                 (call-with-output-file '(path: ,marker append: #t)
                   (lambda (port) (display "once" port)))))
            (let ((a (spawn-thread (cut load-module-from-file module source)))
                  (b (spawn-thread (cut load-module-from-file module source))))
              (check (thread-join!/error a) => (thread-join!/error b)))
            (check (read-file-string marker) => "once")))))

    (test-case "initialization errors are retained for both entry points"
      (call-with-temporary-directory "core-loader-"
        (lambda (dir)
          (let ((source (path-expand "failure.scm" dir))
                (module (string-append "test/" (path-strip-directory dir))))
            (write-source source '(raise 'explicit-loader-failure))
            (check (with-catch values (cut load-module-from-file module source))
                   => 'explicit-loader-failure)
            (check (with-catch values (cut load-module module))
                   => 'explicit-loader-failure)
            (check (with-catch values (cut load-module-from-file module source))
                   => 'explicit-loader-failure)
            (check (cdr (assoc module (list-modules))) => '(error explicit-loader-failure))))))

    (test-case "native reload retains the same artifact and replaces it once"
      (call-with-temporary-directory "core-loader-"
        (lambda (dir)
          (let* ((dir (path-normalize dir)) ; the loader resolves links, as in the /var of macOS
                 (source (path-expand "entry.scm" dir))
                 (object (path-expand "entry.o1" dir))
                 (renamed (path-expand "stored.o2" dir))
                 (next-object (path-expand "entry.o2" dir))
                 (next-renamed (path-expand "stored.o3" dir))
                 (marker (path-expand "marker" dir))
                 (module (string-append "test/" (path-strip-directory dir)))
                 (paths (load-path)))
            (write-source source `(call-with-output-file ,marker (lambda (port) (display "native" port))))
            (invoke (path-expand "~~bin/gsc") ["-o" object source])
            (rename-file object renamed)
            (load-module-from-file module renamed linker: "entry.o1")
            (check (read-file-string marker) => "native")
            (check (load-module module) => (path-normalize renamed))
            (let (order (module-load-order module))
              ;; An alias of the same artifact must not reach Gambit's loader.
              (check (reload-module-from-file module
                       (string-append dir "/./stored.o2") linker: "entry.o1")
                     => (path-normalize renamed))
              (check (read-file-string marker) => "native")
              (check (cdr (assoc module (list-modules))) => (path-normalize renamed))
              (write-source source
                `(begin
                   (thread-sleep! .05)
                   (call-with-output-file '(path: ,marker append: #t)
                     (lambda (port) (display "+replacement" port)))))
              (invoke (path-expand "~~bin/gsc") ["-o" next-object source])
              (rename-file next-object next-renamed)
              (let ((a (spawn-thread
                        (cut reload-module-from-file module next-renamed linker: "entry.o2")))
                    (b (spawn-thread
                        (cut reload-module-from-file module next-renamed linker: "entry.o2"))))
                (check (thread-join!/error a) => (path-normalize next-renamed))
                (check (thread-join!/error b) => (path-normalize next-renamed)))
              (check (read-file-string marker) => "native+replacement")
              (check (load-module module) => (path-normalize next-renamed))
              (check (module-load-order module) => order))
            (check (load-path) => paths)))))))

;;; The fetch hook
(def (with-fetch hook thunk)
  (set-fetch-library-module! hook)
  (try (thunk)
    (finally (set-fetch-library-module! #f))))

(def (load-error modpath)
  (with-catch error-message (lambda () (load-module modpath) "loaded")))

(def loader-fetch-test
  (test-suite "test gerbil/runtime/loader: the fetch hook"
    (test-case "a fetch that fails leaves the loader unlocked"
      (def calls 0)
      (with-fetch (lambda (modpath expander?)
                    (set! calls (1+ calls))
                    (error "fetch failed" modpath))
        (lambda ()
          (check (load-error "no/such/module") => "fetch failed")))
      (check calls => 1)
      (check (eq? (mutex-state __load-mx) (current-thread)) => #f)
      (check (string? (load-module "std/text/glob")) => #t))

    (test-case "a fetch can load other modules"
      (with-fetch (lambda (modpath expander?)
                    (load-module "std/text/glob")
                    #f)
        (lambda ()
          (check (load-error "no/such/other") => "module not found"))))

    (test-case "a fetch that says it fetched what isn't there is asked once"
      (def calls 0)
      (with-fetch (lambda (modpath expander?) (set! calls (1+ calls)) #t)
        (lambda ()
          (check (load-error "no/such/third") => "module not found")))
      (check calls => 1))

    (test-case "the expander also asks such a fetch once"
      (def calls 0)
      ;; after 3 calls the hook gives up, so that a loop fails the test instead of hanging it
      (with-fetch (lambda (modpath expander?) (set! calls (1+ calls)) (< calls 3))
        (lambda ()
          (check (with-catch (lambda (e) 'raised)
                   (lambda () (core-resolve-library-module-path ':no/such/fourth)))
                 => 'raised)))
      (check calls => 1))))
