;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/misc/ports
        :std/misc/process
        ../gxpkg
        ./lock
        "./test-support")
(export store-test test-setup! test-cleanup!)

(def (test-setup!) (setup-packages!))
(def (test-cleanup!) (cleanup-packages!))

(def store-test
  (test-suite "the package store"
    (test-case "projects share the packages in the store"
      (def c1 (publish! "c" "c1" [] "v1"))
      (def project (test-path "store-project"))
      (def store (test-path "store/git/locked.test%2Fc.git"))
      (def (deps . args) (apply run-command "deps" args))
      (def (forget!) (rm! (installed "c")))
      (def (away! thunk)
        (rename-file (test-path "repos") (test-path "away"))
        (unwind-protect (thunk) (rename-file (test-path "away") (test-path "repos"))))
      (create-directory* project)
      (call-with-output-file [path: (path-expand "gerbil.pkg" project) create: 'maybe truncate: #t]
        (cut write '(package: project depend: ("locked.test/c")) <>))
      (parameterize ((current-directory project))
        (deps "install")
        (check (file-exists? store) => #t)
        (check (git (installed "c") "remote" "get-url" "origin")
               => (string-append (test-path "repos/") "c.git"))
        (check (git (installed "c") "describe" "--tags") => "v1")

        ;; without the network, what was locked is still there
        (forget!)
        (away! (lambda () (deps "install" "--frozen")))
        (check (installed-version "c") => "c1")

        ;; a history that was rewritten upstream keeps the locked commit
        (git (repository "c") "commit" "-q" "--amend" "-m" "rewritten")
        (git (repository "c") "tag" "-f" "v1")
        (deps "update")
        (def c2 (git (repository "c") "rev-parse" "HEAD"))
        (check (equal? c1 c2) => #f)
        (check (git (installed "c") "rev-parse" "HEAD") => c2)
        (write-lock "gerbil.lock" ["locked.test/c"] [["locked.test/c" commit: c1]])
        (forget!)
        (deps "install" "--frozen")
        (check (git (installed "c") "rev-parse" "HEAD") => c1)

        ;; a checkout doesn't need the store, and an interrupted clone is not one
        (rm! (test-path "store"))
        (check (git (installed "c") "log" "-1" "--format=%s") => "c1")
        (away! (lambda () (deps "install" "--frozen")))
        (create-directory* (string-append store ".tmp-killed"))
        (create-directory* (test-path "pkg/locked.test/.c.tmp-killed"))
        (deps "update")
        (check (git (installed "c") "rev-parse" "HEAD") => c2)
        (check (file-exists? (string-append store ".tmp-killed")) => #f)
        ;; what is next to a package can be someone's own
        (check (file-exists? (test-path "pkg/locked.test/.c.tmp-killed")) => #t)

        ;; a renamed default branch
        (git (repository "c") "branch" "-m" "trunk")
        (def c3 (publish! "c" "c3" []))
        (deps "update")
        (check (git (installed "c") "rev-parse" "HEAD") => c3)

        ;; no default branch, just a commit
        (git (repository "c") "checkout" "-q" "--detach" c1)
        (deps "update")
        (check (git (installed "c") "rev-parse" "HEAD") => c1)
        (git (repository "c") "checkout" "-q" "trunk")))

    (test-case "a branch or tag can't take the place of a locked commit"
      (def d1 (publish! "d" "d1" []))
      (def d2 (publish! "d" "d2" []))
      (git (repository "d") "tag" d1 d2)
      (git (repository "d") "branch" d1 d2)
      (in-project "names" ["d"]
        (lambda (deps)
          (write-lock "gerbil.lock" ["locked.test/d"] [["locked.test/d" commit: d1]])
          (deps "install" "--frozen")
          (check (installed-version "d") => "d1")
          (deps "add" (string-append "locked.test/d@" d1))
          (check (installed-version "d") => "d1"))))

    (test-case "a directory of the store that is no repository"
      (def e1 (publish! "e" "e1" []))
      (def outer (test-path "outer"))
      (create-directory* outer)
      (git outer "init" "-q" "-b" "mine")
      (git outer "commit" "-q" "--allow-empty" "-m" "mine")
      (git outer "tag" "my-tag")
      (with-store (path-expand "store" outer)
        (lambda ()
          (in-project "enclosing" ["e"]
            (lambda (deps)
              (def entry (path-expand "store/git/locked.test%2Fe.git" outer))
              (deps "install")
              ;; what a tool that drops empty directories leaves
              (rm! (path-expand "refs" entry))
              (deps "update")
              (check (git entry "rev-parse" "--is-bare-repository") => "true")
              (check (git outer "for-each-ref" "--format=%(refname)") => "refs/heads/mine")
              (check (git outer "tag") => "my-tag")
              ;; the same for a checkout
              (rm! (path-expand ".git/refs" (installed "e")))
              (check (failure (cut deps "update"))
                     => "The package is not a git repository; delete it and install again")
              (rm! (installed "e")))))))

    (test-case "names of packages in the store"
      (publish! "f" "f1" [])
      (in-project "bad-name" ["f.git/x"]
        (lambda (deps) (check (eq? (failure (cut deps "install")) 'ok) => #f)))
      (in-project "good-name" ["f"]
        (lambda (deps)
          (deps "install")
          (check (installed-version "f") => "f1"))))

    (test-case "cleaning up a clone leaves a similarly named repository and its lock alone"
      (def other (test-path "store/git/locked.test%2Fsample.git.tmp-archive.git"))
      (def commit (publish! "sample.git.tmp-archive" "other" []))
      (in-project "other-package" ["sample.git.tmp-archive"]
        (lambda (deps) (deps "install")))
      (publish! "sample" "sample" [])
      (in-project "short-name" ["sample"]
        (lambda (deps) (deps "install")))
      (check (file-exists? (string-append other ".lock")) => #t)
      (check (git other "rev-parse" "HEAD") => commit))

    (test-case "files that are missing in the store"
      (def g1 (publish! "g" "g1" []))
      (in-project "damaged" ["g"]
        (lambda (deps)
          (deps "install")
          (def store (test-path "store/git/locked.test%2Fg.git"))
          (def blob (git (repository "g") "rev-parse" "HEAD:version"))
          (rm! (installed "g"))
          ;; an object each, and one of them gone
          (rm! (path-expand "objects" store))
          (run-process ["cp" "-R" (path-expand ".git/objects" (repository "g")) store]
                       coprocess: void)
          (rm! (path-expand (string-append "objects/" (substring blob 0 2) "/"
                                           (substring blob 2 (string-length blob)))
                            store))
          (deps "install" "--frozen")
          (check (installed-version "g") => "g1")
          (check (git (installed "g") "rev-parse" "HEAD") => g1))))

    (test-case "a branch that is replaced by one below its name"
      (publish! "h" "h1" [])
      (git (repository "h") "branch" "topic")
      (in-project "branches" ["h"]
        (lambda (deps)
          (deps "install")
          (git (repository "h") "branch" "-D" "topic")
          (git (repository "h") "branch" "topic/one")
          (def h2 (publish! "h" "h2" []))
          (deps "update")
          (check (git (installed "h") "rev-parse" "HEAD") => h2))))

    (test-case "the same lock gives the same manifests"
      (def k1 (publish! "k" "k1" []))
      (def j1 (publish! "j" "j1" ["locked.test/k"]))
      (def (manifests)
        (map (lambda (name) (call-with-input-file (test-path (string-append "pkg/locked.test/" name)) read))
             '("j.manifest" "j/manifest.ss" "k.manifest" "k/manifest.ss")))
      (def (version-of name)
        (cdr (assoc (string-append "locked.test/" name)
                    (call-with-input-file (string-append (installed name) ".manifest") read))))
      (def (clean-install! deps)
        (rm! (installed "j"))
        (rm! (installed "k"))
        (rm! (string-append (installed "j") ".manifest"))
        (rm! (string-append (installed "k") ".manifest"))
        (deps "install" "--frozen")
        (manifests))
      (in-project "same-manifests" ["j"]
        (lambda (deps)
          (deps "install")
          (def first (manifests))
          (check (clean-install! deps) => first)
          (check [(version-of "j") (version-of "k")] => [j1 k1])
          ;; new tags on the same commits, which another project gets
          (git (repository "j") "tag" "v1")
          (git (repository "k") "tag" "v1")
          (in-project "refresh" ["j"] (lambda (deps) (deps "update")))
          (check (clean-install! deps) => first)
          (check (git (installed "j") "describe" "--tags" "--always") => "v1")
          ;; and so does a build of the package alone
          (main "build" "locked.test/k")
          (check (version-of "k") => k1)))
      ;; without a lock, git describes it
      (create-directory* (test-path "unlocked"))
      (parameterize ((current-directory (test-path "unlocked")))
        (main "build" "locked.test/k")
        (check (version-of "k") => "v1")))

    (test-case "--offline takes packages only from the store"
      (def message
        "The store lacks what is needed of the package, and with --offline it isn't downloaded")
      (def l1 (publish! "l" "l1" []))
      (def (forget!) (rm! (installed "l")))
      (in-project "offline" ["l"]
        (lambda (deps)
          (def (lock! commit)
            (write-lock "gerbil.lock" ["locked.test/l"] [["locked.test/l" commit: commit]]))
          ;; The repository is there all the time, so nothing else makes this fail.
          (check (failure (cut deps "install" "--offline")) => message)
          (lock! l1)
          (check (failure (cut deps "install" "--frozen" "--offline")) => message)
          (check (file-exists? (installed "l")) => #f)
          (check (file-exists? (test-path "store/git/locked.test%2Fl.git")) => #f)
          (deps "install" "--frozen")
          (forget!)
          (deps "install" "--frozen" "--offline")
          (check (installed-version "l") => "l1")

          ;; a commit that the store doesn't have yet
          (def l2 (publish! "l" "l2" []))
          (lock! l2)
          (check (failure (cut deps "install" "--frozen" "--offline")) => message)
          (check (installed-version "l") => "l1")

          ;; without a lock, the versions are those in the store
          (rm! "gerbil.lock")
          (deps "install" "--offline")
          (check (git (installed "l") "rev-parse" "HEAD") => l1)
          (rm! "gerbil.lock")
          (deps "install")
          (check (git (installed "l") "rev-parse" "HEAD") => l2)

          ;; a repository that lacks files isn't cloned again
          (forget!)
          (rm! (test-path "store/git/locked.test%2Fl.git/objects"))
          (create-directory (test-path "store/git/locked.test%2Fl.git/objects"))
          (check (failure (cut deps "install" "--frozen" "--offline")) => message)

          (check (failure (cut deps "install" "--offline" "locked.test/l"))
                 => "--offline installs all dependencies; it takes no packages"))))

    (test-case "two projects with different locked versions"
      (def n1 (publish! "n" "n1" [] "v1"))
      (def n2 (publish! "n" "n2" [] "v2"))
      ;; Each project has its own GERBIL_PATH, as with a .gerbil of its own.
      (def (project name ref commit thunk)
        (create-directory* (test-path (string-append name "/.gerbil")))
        (call-with-output-file [path: (test-path (string-append name "/gerbil.pkg")) create: 'maybe truncate: #t]
          (cut write ['package: 'p 'depend: [(string-append "locked.test/n@" ref)]] <>))
        (parameterize ((current-directory (test-path name)))
          (write-lock "gerbil.lock" [(string-append "locked.test/n@" ref)]
                      [["locked.test/n" ref: ref commit: commit]])
          (thunk)))
      ;; Processes of their own, as a process remembers its GERBIL_PATH. They run the
      ;; module that this file imports, not the gxpkg in PATH.
      (def (gxpkg . args)
        (run-process ["env" (string-append "GERBIL_PATH=" (path-expand ".gerbil" (current-directory)))
                            (string-append "GERBIL_LOADPATH=" gxpkg-loadpath)
                            (path-expand "~~bin/gxi")
                            "-e" "(import :gerbil/tools/gxpkg)"
                            "-e" (object->string ['main "deps" "install" args ...])]
                     check-status: #f stderr-redirection: #t
                     coprocess: read-all-as-string))
      (def (here) (git (path-expand ".gerbil/pkg/locked.test/n" (current-directory)) "rev-parse" "HEAD"))
      (def (lock) (read-file-string "gerbil.lock"))
      (project "one" "v1" n1 (lambda () (gxpkg "--frozen") (check (here) => n1)))
      (project "two" "v2" n2 (lambda () (gxpkg "--frozen") (check (here) => n2)))
      (project "one" "v1" n1 (lambda () (check (here) => n1)))
      (check (filter (lambda (f) (and (string-prefix? "locked.test%2Fn" f) (string-suffix? ".git" f)))
                     (directory-files (test-path "store/git")))
             => ["locked.test%2Fn.git"])
      ;; an empty project directory, a warm store, no repository to fetch from
      (rename-file (test-path "repos") (test-path "away"))
      (project "three" "v1" n1
        (lambda ()
          (let (before (lock))
            (gxpkg "--frozen" "--offline")
            (check (here) => n1)
            (check (equal? (lock) before) => #t))))
      (rename-file (test-path "away") (test-path "repos"))
      ;; a locked revision that the store lacks, although the repository has it
      (def n3 (publish! "n" "n3" [] "v3"))
      (for-each
       (lambda (options)
         (project "four" "v3" n3
           (lambda ()
             (let ((before (lock)) (output (apply gxpkg options)))
               (check (and (string-contains output "with --offline it isn't downloaded") #t) => #t)
               (check (file-exists? ".gerbil/pkg/locked.test/n") => #f)
               (check (equal? (lock) before) => #t)))))
       [["--offline"] ["--frozen" "--offline"]])
      (check (git (test-path "store/git/locked.test%2Fn.git") "tag") => "v1"))

    (test-case "where the store is"
      (def home (getenv "HOME"))
      (publish! "i" "i1" [])
      (def (check-store setting directory)
        (rm! (installed "i"))
        (with-store setting
          (lambda ()
            (in-project "where" ["i"]
              (lambda (deps)
                (rm! "gerbil.lock")
                (deps "install")
                (check (file-exists? (path-expand "git/locked.test%2Fi.git" directory)) => #t)
                (deps "update")
                (check (installed-version "i") => "i1"))))))
      (create-directory* (test-path "home"))
      (unwind-protect
        (begin
          (setenv "HOME" (test-path "home"))
          (check-store #f (test-path "home/.gerbil/store"))
          (check-store "~/other" (test-path "home/other"))
          (check-store "relative" (test-path "where/relative"))
          ;; no home directory
          (write-file-string (test-path "file") "")
          (setenv "HOME" (test-path "file"))
          (check-store #f (test-path "store")))
        (setenv "HOME" home)))))

(def (rm! path) (run-process ["rm" "-rf" path] coprocess: void))

(def (in-project name depend proc)
  (let (project (test-path name))
    (create-directory* project)
    (call-with-output-file [path: (path-expand "gerbil.pkg" project) create: 'maybe truncate: #t]
      (cut write ['package: 'project 'depend: (map (cut string-append "locked.test/" <>) depend)] <>))
    (parameterize ((current-directory project))
      (proc (lambda args (apply run-command "deps" args))))))

;; #f is no setting at all
(def (with-store setting thunk)
  (let (old (getenv "GERBIL_PKG_STORE"))
    (unwind-protect
      (begin
        (if setting (setenv "GERBIL_PKG_STORE" setting) (setenv "GERBIL_PKG_STORE"))
        (thunk))
      (setenv "GERBIL_PKG_STORE" old))))
