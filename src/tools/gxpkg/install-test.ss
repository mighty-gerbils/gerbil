;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/misc/ports
        :std/misc/process
        ../gxpkg
        ./lock
        "./test-support")
(export install-test test-setup! test-cleanup!)

(def (test-setup!) (setup-packages!))
(def (test-cleanup!) (cleanup-packages!))

(def install-test
  (test-suite "installing the locked dependencies of a project"
    (test-case "dependencies are installed as locked"
      (publish! "util" "1" [] "v1")
      (publish! "util" "2" [] "v2")
      (def a1 (publish! "a" "a1" ["locked.test/util@v1"]))
      (def b1 (publish! "b" "b1" ["locked.test/util@v2"]))
      (def project (test-path "project"))
      (def (manifest! . deps)
        (call-with-output-file [path: (path-expand "gerbil.pkg" project) truncate: #t create: 'maybe]
          (cut write [package: 'project depend: deps] <>)))
      (def (deps . args)
        (write-file-string (test-path "built") "")
        (apply run-command "deps" args)
        (read-file-string (test-path "built")))
      (def (lock) (read-lock (path-expand "gerbil.lock" project) valid-pkg-name?))
      (def (forget!)
        (run-process ["rm" "-rf" (test-path "pkg/locked.test")] coprocess: void))
      (create-directory* project)
      (manifest! "locked.test/a" "locked.test/b")
      (parameterize ((current-directory project))
        (check (string-prefix? "There is no gerbil.lock"
                               (failure (lambda () (deps "install" "--frozen")))) => #t)
        (check (failure (lambda () (deps "install" "--strict"))) => "Packages want different versions")
        (check (lock) => #f)
        ;; util was at v1 for a, and then at v2 for b; it is built once, first
        (check (string-prefix? "util " (deps "install")) => #t)
        (check (string-length (read-file-string (test-path "built"))) => (string-length "util a b "))
        (check (installed-version "util") => "2")
        (check (map car (pgetq packages: (lock))) => ["locked.test/a" "locked.test/b" "locked.test/util"])
        (check (lock-commit (lock) "locked.test/a" #f) => a1)

        ;; a moves on, but a new checkout of the project gets what was locked
        (def a2 (publish! "a" "a2" ["locked.test/util@v1"]))
        (publish! "b" "b2" ["locked.test/util@v2"])
        (forget!)
        (deps "install" "--frozen")
        (check (installed-version "a") => "a1")
        (check (installed-version "util") => "2")
        (deps "install")
        (check (installed-version "a") => "a1")

        ;; update only what is named
        (deps "update" "locked.test/a")
        (check (installed-version "a") => "a2")
        (check (installed-version "b") => "b1")
        (check (lock-commit (lock) "locked.test/a" #f) => a2)
        (check (lock-commit (lock) "locked.test/b" #f) => b1)

        ;; the project's own choice wins
        (deps "add" "-i" "locked.test/util@v1")
        (check (installed-version "util") => "1")
        (check (installed-version "b") => "b1")
        (deps "install" "--frozen")

        ;; a changed gerbil.pkg needs a new lock
        (manifest! "locked.test/a" "locked.test/b")
        (check (string-prefix? "gerbil.lock doesn't match"
                               (failure (lambda () (deps "install" "--frozen")))) => #t)

        ;; without b nothing needs util@v2 or b
        (deps "install")
        (deps "remove" "locked.test/b")
        (check (string-prefix? "gerbil.lock doesn't match"
                               (failure (lambda () (deps "install" "--frozen")))) => #t)
        (deps "install")
        (check (installed-version "util") => "1")
        (check (map car (pgetq packages: (lock))) => ["locked.test/a" "locked.test/util"])
        (deps "install" "--frozen")

        ;; the lock left no branch checked out; an update outside of the project follows it
        (def a3 (publish! "a" "a3" []))
        (pkg-update "locked.test/a")
        (check (installed-version "a") => "a3")
        (check (git (installed "a") "rev-parse" "HEAD") => a3)))))
