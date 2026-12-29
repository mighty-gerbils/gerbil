;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; gxpkg regression tests
(import :std/test
        :std/error
        :std/misc/ports
        :std/misc/process
        (only-in "./gxpkg/test-support" setup-packages! cleanup-packages! test-path gxpkg-loadpath)
        ./gxpkg)
(export gxpkg-test test-setup! test-cleanup!)

;; gxpkg caches the root on first use, so all suites share one temporary path.
(def (test-setup!)
  (setup-packages!)
  (create-directory* (test-path "pkg/example.org/user/dep"))
  (write-file-string (test-path "pkg/example.org/user/dep/file") "precious"))

(def (test-cleanup!)
  (cleanup-packages!))

(def (invalid-name? thunk)
  (with-catch (lambda (e) (and (Error? e) (equal? (error-message e) "Invalid package name")))
              (lambda () (thunk) #f)))

(def gxpkg-test
  (test-suite "test gxpkg"
    (test-case "numeric Gerbil bounds include from and exclude before"
      (def range [from: "0.19" before: "0.20"])
      (check (pkg-compatible? range "v0.19-dev-202-g6016102bb") => #t)
      (check (pkg-compatible? range "v0.19.12") => #t)
      (check (pkg-compatible? range "v0.9") => #f)
      (check (pkg-compatible? range "0.20.0") => #f)
      (check (pkg-compatible? [from: "0.19.1"] "0.19") => #f)
      (check (pkg-compatible? [before: "1.0"] "v0.19") => #t)
      (check (pkg-compatible? [] "local") => #t)
      (for-each (lambda (bad)
                  (check-exception (pkg-compatible? bad "v0.19") Error?))
                [[from: "0.19" before: "0.19"] [from: "oops"] [until: "0.20"]
                 [from: "0.19" from: "0.20"] [before:]]))
    (test-case "community packages are opt-in and directory URLs are unique"
      (def primary "https://git.cons.io/mighty-gerbils/gerbil-directory/raw/branch/main/package-list")
      (def community "https://git.cons.io/gerbil-contrib/gerbil-directory/raw/branch/main/package-list")
      (def extra "https://example.org/package-list")
      (check (pkg-directory-urls #f []) => [primary])
      (check (pkg-directory-urls #t []) => [primary community])
      (check (pkg-directory-urls #t [community extra]) => [primary community extra])
      (check (pkg-directory-urls #f [extra]) => [primary extra]))
    (test-case "the directory recommends a compatible tag in declaration order"
      (def entries
        [["library" description: "My DB"
          versions: [["stable" from: "0.19"]
                     ["v2.0" from: "0.18" before: "0.19"]
                     ["fallback" from: "0.18"]]]
         ["legacy" description: "Old DB" gerbil: [before: "0.19"]]
         ["plain" description: "unchanged"]])
      (def (names version all? . keywords)
        (map car (pkg-search-results entries keywords all? version)))
      (check (names "v0.19" #f) => ["library@stable" "plain"])
      (check (names "v0.18.1" #f "db") => ["library@v2.0" "legacy"])
      (check (names "v0.17" #f) => ["legacy" "plain"])
      (check (names "v0.19" #t "lib" "db")
             => ["library@stable" "library@v2.0" "library@fallback"])
      (check (names "v0.19" #t "old") => ["legacy"]))
    (test-case "order all requested packages together"
      (def (package name deps)
        (let (dir (test-path (string-append "pkg/" name)))
          (create-directory* dir)
          (call-with-output-file (path-expand "gerbil.pkg" dir)
            (cut write [depend: deps] <>))
          (write-file-string (path-expand "build.ss" dir)
            (string-append
             "(call-with-output-file [path: (path-expand \"order\" (getenv \"GERBIL_PATH\")) append: #t]"
             " (lambda (port) (display \"" name "\" port)))"))))
      (def (check-order . args)
        (write-file-string (test-path "order") "")
        (apply run-command "build" "-g" args)
        (check (read-file-string (test-path "order")) => "abc"))
      (package "a" [])
      (package "b" ["a"])
      (package "c" ["a" "b"])
      (check-order "c" "b" "a")
      (check-order "-r" "a")
      (check-order "-d" "c")
      (check-order "-d" "-r" "b" "a")
      (check-order "all"))
    (test-case "incompatible packages fail before running their build scripts"
      (def dir (test-path "pkg/incompatible"))
      (create-directory* dir)
      (write-file-string (path-expand "gerbil.pkg" dir) "(gerbil: (before: \"0.1\"))")
      (write-file-string (path-expand "build.ss" dir) "(error \"unexpected build\")")
      (check-exception (pkg-build "incompatible")
        (lambda (e) (and (Error? e)
                         (equal? (error-message e)
                                 "Package incompatible with this Gerbil release"))))
      (check (file-exists? (path-expand "manifest.ss" dir)) => #f)
      ;; An already installed dependency matters even without build -d.
      (let (client (test-path "pkg/client"))
        (create-directory* client)
        (write-file-string (path-expand "gerbil.pkg" client) "(depend: (\"incompatible@v1\"))")
        (write-file-string (path-expand "build.ss" client) "(error \"unexpected build\")")
        (check-exception (pkg-build "client")
          (lambda (e) (and (Error? e)
                           (equal? (error-message e)
                                   "Package incompatible with this Gerbil release"))))))
    (test-case "only whole version tags are compared as versions"
      (check (pkg-tag-incompatible? "v0.18" "v0.19") => #f)
      (check (pkg-tag-choose "v0.9" "v0.10") => "v0.10")
      (check (pkg-tag-choose "v1.2.1" "v1.2") => "v1.2.1")
      ;; These contain a version, but comparing them as numbers was an error.
      (for-each (lambda (tag)
                  (check (pkg-tag-incompatible? tag "v0.18") => #t)
                  (check (pkg-tag-incompatible? "v0.18" tag) => #t)
                  (check (pkg-tag-incompatible? tag tag) => #f)
                  (check (pkg-tag-incompatible? tag "main") => #f))
                ["gerbil-v0.19" "v1.2.3-rc1" "dev2"]))
    (test-case "of two versions the greater is used, else the first"
      (check (pkg-ref-choose #f "v1") => "v1")
      (check (pkg-ref-choose "v1" #f) => "v1")
      (check (pkg-ref-choose "v1" "v2") => "v2")
      (check (pkg-ref-choose "v2" "v1") => "v2")
      (check (pkg-ref-choose "stable" "v2") => "stable"))
    (test-case "an error is one line that says what failed"
      (def (report . args)
        (run-process ["env" (string-append "GERBIL_LOADPATH=" gxpkg-loadpath) "gxpkg" args ...] stderr-redirection: #t check-status: #f))
      (def output (report "uninstall" "-g" "example.org/../.."))
      (check (and (string-contains output "*** ERROR ") #t) => #t)
      (check (and (string-contains output "example.org/../..") #t) => #t)
      (check (string-contains output "backtrace") => #f)
      ;; how a process ended
      (def (report-of script)
        (with-catch error-report (lambda () (run-process ["sh" "-c" script]) #f)))
      (check (report-of "exit 0") => #f)
      (check (report-of "exit 2") => "sh -c exit 2: exit status 2")
      (check (report-of "kill -TERM $$") => "sh -c kill -TERM $$: killed by signal 15")
      ;; and the build of a package
      (def (build-with script)
        (create-directory* (test-path "pkg/example.org/ends"))
        (write-file-string (test-path "pkg/example.org/ends/gerbil.pkg") "(package: ends)")
        (def build.ss (test-path "pkg/example.org/ends/build.ss"))
        (write-file-string build.ss (string-append "#!/bin/sh\n" script "\n"))
        (run-process ["chmod" "+x" build.ss] coprocess: void)
        (with-catch error-report (lambda () (run-command "build" "-g" "example.org/ends") #f)))
      (check (build-with "exit 2")
             => "The package failed to build; see its output above: example.org/ends")
      (check (build-with "kill -KILL $$")
             => "The build of the package was killed: example.org/ends killed by signal 9"))
    (test-case "package names stay in the package root"
      (check (valid-pkg-name? "github.com/user/repo") => #t)
      (check (valid-pkg-name? "repo") => #t)
      (for-each (lambda (name) (check (valid-pkg-name? name) => #f))
                ["" "." ".." "a/../.." "a//b" "a/./b" "/etc" "~/x" "a\\b" "a/"]))
    (test-case "uninstall refuses a name outside the package root"
      ;; "." was the package root itself: uninstall ran build.ss clean in the current
      ;; directory, then rm -rf on every installed package
      (for-each (lambda (name) (check (invalid-name? (lambda () (pkg-uninstall name #t))) => #t))
                ["." ".." "example.org/../.."])
      (check (read-file-string (test-path "pkg/example.org/user/dep/file")) => "precious")
      ;; a package that isn't installed is nothing to do
      (check (pkg-uninstall "example.org/user/none" #t) => #f))))
