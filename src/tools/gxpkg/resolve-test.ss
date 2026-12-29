;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/misc/ports
        :std/misc/process
        :std/string/misc
        ../gxpkg
        ./lock
        "./test-support")
(export resolve-test test-setup! test-cleanup!)

(def (test-setup!) (setup-packages!))
(def (test-cleanup!) (cleanup-packages!))

(def project (test-path "project"))
(def (dep spec) (string-append "locked.test/" spec))

(def (manifest! . specs)
  (create-directory* project)
  (call-with-output-file [path: (path-expand "gerbil.pkg" project) create: 'maybe truncate: #t]
    (cut write [package: 'project depend: (map dep specs)] <>)))

(def (declared)
  (pgetq depend: (call-with-input-file (path-expand "gerbil.pkg" project) read)))

;; a project without a lock or installed packages
(def (new-project! . specs)
  (run-process ["rm" "-rf" (test-path "pkg/locked.test") (path-expand "gerbil.lock" project)]
               coprocess: void)
  (apply manifest! specs))

(def (deps . args)
  (parameterize ((current-directory project))
    (apply run-command "deps" args)))

(def (fails? . args)
  (not (eq? (failure (lambda () (apply deps args))) 'ok)))

(def (locked-ref name)
  (alet (entry (lock-entry (read-lock (path-expand "gerbil.lock" project) string?) (dep name)))
    (pgetq ref: (cdr entry))))

(def (warnings . args)
  (call-with-output-string
   (lambda (port) (parameterize ((current-error-port port)) (apply deps args)))))

(def resolve-test
  (test-suite "choosing the versions of a project's dependencies"
    (test-case "update and add replace a declared version"
      (publish! "u" "1" [] "v1")
      (publish! "u" "2" [] "v2")
      (publish! "u" "3" [] "v3")
      (def c1 (publish! "c" "c1" []))
      (new-project! "u@v1" "c")
      (deps "install")
      (deps "update" (dep "u@v2"))
      (check (declared) => [(dep "u@v2") (dep "c")])
      (check (installed-version "u") => "2")
      ;; also the last one, and nothing changes if there is no such version or package
      (new-project! "c" "u@v1")
      (deps "add" (dep "u@v2"))
      (check (declared) => [(dep "c") (dep "u@v2")])
      (check (fails? "update" (dep "u@nope")) => #t)
      (check (declared) => [(dep "c") (dep "u@v2")])
      (check (fails? "update" (dep "typo")) => #t)
      ;; an abbreviated commit
      (new-project! (string-append "c@" (substring c1 0 8)))
      (deps "install" "--strict")
      (check (installed-version "c") => "c1"))

    (test-case "a removal doesn't make an old lock current"
      (new-project! "u@v1" "c")
      (deps "install")
      (manifest! "u@v2" "c")
      (deps "remove" (dep "c"))
      (check (fails? "install" "--frozen") => #t)
      (deps "install")
      (check (installed-version "u") => "2")
      ;; the project's choice goes away with it
      (publish! "a" "a1" [(dep "u@v2")])
      (new-project! "a" "u@v1")
      (deps "install")
      (check (installed-version "u") => "1")
      (deps "remove" (dep "u"))
      (deps "install")
      (check (installed-version "u") => "2")
      ;; a merge can leave a lock that has another version than gerbil.pkg
      (new-project! "u@v1")
      (deps "install")
      (parameterize ((current-directory project))
        (write-lock "gerbil.lock" [(dep "u@v2")]
                    (pgetq packages: (read-lock "gerbil.lock" string?))))
      (manifest! "u@v2")
      (check (fails? "install" "--frozen") => #t))

    (test-case "a linked package isn't written to the lock"
      (new-project! "u@v1")
      (deps "install")
      (def lock (read-file-string (path-expand "gerbil.lock" project)))
      (run-process ["mv" (installed "u") (test-path "linked")] coprocess: void)
      (create-symbolic-link (test-path "linked") (installed "u"))
      (manifest! "u@v2")
      (deps "install")
      (check (read-file-string (path-expand "gerbil.lock" project)) => lock)
      (check (fails? "install" "--frozen") => #t))

    (test-case "a locked mismatch is reported too"
      (publish! "b" "b1" [(dep "u@v3")])
      (new-project! "a" "b")
      (deps "install")
      (check (and (string-contains (warnings "install") "wants v2") #t) => #t)
      (check (fails? "install" "--strict") => #t)
      (check (fails? "install" "--frozen" "--strict") => #t))

    (test-case "what a replaced version asked for doesn't count"
      (publish! "x" "1" [] "v1")
      (publish! "x" "9" [] "v9")
      (publish! "m" "1" [(dep "x@v9")] "v1")
      (publish! "m" "2" [(dep "x@v1")] "v2")
      (publish! "q" "q" [(dep "m@v1")])
      (publish! "s" "s" [(dep "m@v2")])
      (publish! "w" "w" [(dep "s")])
      (new-project! "q" "w")
      (deps "install")
      (check (locked-ref "m") => "v2")
      (check (locked-ref "x") => "v1"))

    (test-case "a choice that removes its own reason ends"
      ;; o@v1 needs p, which wants o@v2, which doesn't need p
      (publish! "p" "p" [(dep "o@v2")])
      (publish! "o" "1" [(dep "p")] "v1")
      (publish! "o" "2" [] "v2")
      (publish! "r" "r" [(dep "o@v1")])
      (new-project! "r")
      (deps "install")
      (check (locked-ref "o") => "v2"))

    (test-case "branches that move, are renamed or go away"
      ;; both branches are at the same commit first
      (publish! "d" "d1" [])
      (git (repository "d") "branch" "dev")
      (new-project! "d@dev")
      (deps "install")
      (git (repository "d") "checkout" "-q" "dev")
      (def d2 (publish! "d" "d2" []))
      (run-command "update" "-g" (dep "d"))
      (check (installed-version "d") => "d2")
      (git (repository "d") "checkout" "-q" "main")
      (git (repository "d") "branch" "-q" "-D" "dev")
      (check (fails? "update") => #t)
      (new-project! "d")
      (deps "install")
      (git (repository "d") "branch" "-m" "trunk")
      (publish! "d" "d3" [])
      (deps "update")
      (check (installed-version "d") => "d3"))

    (test-case "local changes aren't what is locked"
      (new-project! "c")
      (deps "install")
      (def file (path-expand "version" (installed "c")))
      (write-file-string file "changed")
      (check (fails? "install" "--frozen") => #t)
      (check (and (string-contains (warnings "install") "has local changes") #t) => #t)
      (check (read-file-string file) => "changed")
      (git (installed "c") "checkout" "version")

      ;; what is deleted or staged stays as it is
      (def dir (installed "c"))
      (def marker (path-expand ".git/gxpkg-checkout" dir))
      (def (state)
        [(run-process ["git" "status" "--porcelain" "--untracked-files=no"] directory: dir)
         (run-process ["git" "ls-files" "--stage"] directory: dir)
         (run-process ["git" "diff" "--cached"] directory: dir)
         (file-exists? file)])
      (def (kept? . args)
        (let (before (state))
          (check (apply fails? args) => #t)
          (check (state) => before)))
      (def (stage-and-delete!)
        (write-file-string file "staged")
        (git dir "add" "version")
        (delete-file file))
      (for-each
       (lambda (change)
         ((cdr change))
         (check (and (member (car change) (string-split (car (state)) #\newline)) #t) => #t)
         (kept? "install" "--frozen")
         (kept? "install")
         (kept? "update")
         (git dir "reset" "-q" "--hard"))
       [(cons " D version" (cut delete-file file))
        (cons "D  version" (cut git dir "rm" "-q" "version"))
        (cons "MD version" stage-and-delete!)])

      ;; after a checkout of gxpkg that was interrupted, files that are gone come back
      (def (interrupted!) (write-file-string marker ""))
      (interrupted!)
      (delete-file file)
      (delete-file (path-expand "gerbil.pkg" dir))
      (deps "install" "--frozen")
      (check (installed-version "c") => "c1")
      (check (file-exists? marker) => #f)
      ;; but only if nothing else has changed
      (for-each
       (lambda (change!)
         (interrupted!)
         (change!)
         (kept? "install" "--frozen")
         (kept? "install")
         (git dir "reset" "-q" "--hard")
         (delete-file marker))
       [stage-and-delete!
        (cut git dir "rm" "-q" "version")
        (lambda () (delete-file (path-expand "gerbil.pkg" dir)) (write-file-string file "changed"))])
      ;; git refuses to change the edited file, and leaves no mark
      (publish! "c" "c2" [])
      (write-file-string file "changed")
      (kept? "update")
      (check (read-file-string file) => "changed")
      (check (file-exists? marker) => #f))

    (test-case "installation leaves unrelated temporary paths alone"
      (publish! "fresh" "1" [])
      (new-project! "fresh")
      (def dir (installed ".fresh.tmp"))
      (def note (path-expand "note" dir))
      (def tmp (path-expand "gerbil.lock.tmp" project))
      (create-directory* dir)
      (write-file-string note "keep")
      (write-file-string tmp "keep")
      (deps "install")
      (check (installed-version "fresh") => "1")
      (check (and (file-exists? note) (read-file-string note)) => "keep")
      (check (and (file-exists? tmp) (read-file-string tmp)) => "keep"))

    (test-case "an entry of the lock that nothing needs changes nothing"
      (def old (publish! "stale" "1" []))
      (publish! "stale" "2" [])
      (new-project! "stale")
      (deps "install")
      (check (installed-version "stale") => "2")
      (def lock-file (path-expand "gerbil.lock" project))
      (manifest! "a")
      (deps "install")
      (def lock (read-lock lock-file string?))
      (write-lock lock-file (pgetq depend: lock)
                  (cons [(dep "stale") commit: old] (pgetq packages: lock)))
      (deps "install" "--frozen")
      (check (installed-version "stale") => "2")
      ;; also if it can't be checked out
      (write-file-string (path-expand "version" (installed "stale")) "changed")
      (deps "install" "--frozen"))

    (test-case "a project without dependencies"
      (new-project!)
      (deps "install" "--frozen")
      (deps "install")
      (deps "install" "--frozen"))))
