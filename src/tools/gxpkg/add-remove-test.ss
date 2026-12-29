;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/misc/ports
        :std/misc/process
        ../gxpkg
        ./lock
        "./test-support")
(export add-remove-test test-setup! test-cleanup!)

(def (test-setup!) (setup-packages!))
(def (test-cleanup!) (cleanup-packages!))

(def (url name) (string-append "locked.test/" name))

(def add-remove-test
  (test-suite "gxpkg add and remove"
    (def project (test-path "project"))
    (def (at file) (path-expand file project))
    (def (there? name) (file-exists? (at (string-append ".gerbil/pkg/locked.test/" name))))
    (def (tag-file? name) (there? (string-append name ".tag")))
    (def (depend) (pgetq depend: (call-with-input-file (at "gerbil.pkg") read)))
    (def (locked) (map car (pgetq packages: (read-lock (at "gerbil.lock") string?))))
    (def (gxpkg . args) (in-project (cut apply run-command args)))
    ;; what it prints, also as errors
    (def (output . args)
      (call-with-output-string
       (lambda (port)
         (parameterize ((current-error-port port) (current-output-port port))
           (apply gxpkg args)))))
    (def (in-project thunk)
      (let (saved (getenv "GERBIL_PATH"))
        (unwind-protect
          (parameterize ((current-directory project))
            (setenv "GERBIL_PATH" (at ".gerbil"))
            (thunk))
          (setenv "GERBIL_PATH" saved))))
    (def (says? text part) (and (string-contains text part) #t))
    (def (new-project! dir . depend)
      (create-directory* (path-expand ".gerbil" dir))
      (call-with-output-file [path: (path-expand "gerbil.pkg" dir) create: 'maybe truncate: #t]
        (cut write [package: 'project depend: depend] <>)))

    (test-case "add records, locks and installs"
      (publish! "base" "1" [] "v1")
      (publish! "base" "2" [] "v2")
      (publish! "mid" "1" [(url "base")])
      (publish! "other" "1" [(url "base")])
      (create-directory* project)
      (check (failure (cut gxpkg "add" (url "mid")))
             => "There is no gerbil.pkg here. Create a project with gxpkg new")
      (check (failure (cut gxpkg "remove" (url "mid")))
             => "There is no gerbil.pkg here. Create a project with gxpkg new")
      (new-project! project)
      (check (failure (cut gxpkg "add")) => "nothing to add")
      (gxpkg "add" (url "mid") (url "other"))
      (check (depend) => [(url "mid") (url "other")])
      (check (locked) => [(url "base") (url "mid") (url "other")])
      (check (map there? ["base" "mid" "other"]) => [#t #t #t])
      ;; another version of what is there already
      (gxpkg "add" (url "base@v1"))
      (check (read-file-string (at ".gerbil/pkg/locked.test/base/version")) => "1")
      ;; a package that can't be installed isn't recorded
      (def before (read-file-string (at "gerbil.pkg")))
      (check (eq? (failure (cut gxpkg "add" (url "base@v9"))) 'ok) => #f)
      (check (eq? (failure (cut gxpkg "add" (url "nowhere"))) 'ok) => #f)
      (check (read-file-string (at "gerbil.pkg")) => before))

    (test-case "remove uninstalls what nothing needs"
      (check (failure (cut gxpkg "remove")) => "nothing to remove")
      ;; one mistake, and nothing changes
      (check (failure (cut gxpkg "remove" "mid" "typo")) => "Not a dependency in gerbil.pkg")
      (check (length (depend)) => 3)
      ;; only the direct dependencies count, and base is still one
      (gxpkg "remove" "mid")
      (check (depend) => [(url "other") (url "base@v1")])
      (check (map there? ["base" "mid" "other"]) => [#t #f #t])
      ;; now only other needs base, which can be any version
      (gxpkg "remove" (url "base"))
      (check (depend) => [(url "other")])
      (check (locked) => [(url "base") (url "other")])
      (check (map there? ["base" "other"]) => [#t #t])
      (gxpkg "deps" "install" "--frozen")
      (gxpkg "remove" "other")
      (check (depend) => [])
      (check (locked) => [])
      (check (map there? ["base" "other"]) => [#f #f])
      (check (tag-file? "base") => #f))

    (test-case "remove leaves what someone else needs or works on"
      (def (dir name) (at (string-append ".gerbil/pkg/locked.test/" name)))
      (publish! "extra" "1" [(url "base")])
      (gxpkg "install" (url "extra"))
      (gxpkg "add" (url "mid"))
      (gxpkg "remove" "mid")
      (check (map there? ["mid" "extra" "base"]) => [#f #t #t])
      (gxpkg "uninstall" (url "extra") (url "base"))

      ;; an edited file, a new one, a commit, a stash
      (def (work-on name work!)
        (gxpkg "add" (url name))
        (work! (dir name))
        (check (says? (output "remove" name) (string-append (url name) " stays installed")) => #t)
        (check (depend) => [])
        ;; and what it needs
        (check (map there? [name "base"]) => [#t #t]))
      (def (edit! d) (write-file-string (path-expand "version" d) "mine"))
      (work-on "mid" edit!)
      (git (dir "mid") "checkout" "-q" "version")
      (work-on "mid" (lambda (d) (write-file-string (path-expand "new" d) "mine")))
      (delete-file (path-expand "new" (dir "mid")))
      (work-on "mid" (lambda (d) (edit! d) (git d "stash" "-q")))
      (git (dir "mid") "stash" "drop" "-q")
      (work-on "mid" (lambda (d)
                       (git d "checkout" "-q" "-b" "mine")
                       (edit! d)
                       (git d "commit" "-q" "-a" "-m" "mine")
                       (git d "checkout" "-q" "--detach" "origin/main")))
      (git (dir "mid") "branch" "-q" "-D" "mine")
      ;; a commit that only has a tag of its own
      (work-on "mid" (lambda (d)
                       (edit! d)
                       (git d "commit" "-q" "-a" "-m" "mine")
                       (git d "tag" "mine")
                       (git d "checkout" "-q" "--detach" "origin/main")))
      (git (dir "mid") "tag" "-d" "mine")
      ;; git can't tell
      (work-on "mid" (lambda (d) (write-file-string (path-expand ".git/index" d) "broken")))
      (delete-file (path-expand ".git/index" (dir "mid")))
      (git (dir "mid") "reset" "-q")
      (gxpkg "add" (url "mid"))
      (gxpkg "remove" "mid")
      (check (map there? ["mid" "base"]) => [#f #f])

      ;; a tag of the repository isn't someone's own, also if no branch has it
      (git (repository "mid") "checkout" "-q" "--detach")
      (publish! "mid" "released" [(url "base")] "v7")
      (git (repository "mid") "checkout" "-q" "main")
      (gxpkg "add" (url "mid"))
      (gxpkg "remove" "mid")
      (check (map there? ["mid" "base"]) => [#f #f])

      ;; a clean that fails: the package stays, and what it needs
      (publish! "stuck" "1" [(url "base")]
                files: [["build.ss" . "(when (member \"clean\" (command-line)) (exit 3))"]])
      (gxpkg "add" (url "stuck") (url "mid"))
      (check (says? (output "remove" "stuck" "mid") (string-append (url "stuck") " and what it needs stay")) => #t)
      (check (map there? ["stuck" "mid" "base"]) => [#t #f #t])
      (run-process ["rm" "-rf" (dir "stuck") (dir "base")] coprocess: void)

      ;; a link
      (def source (test-path "source"))
      (create-directory* source)
      (call-with-output-file (path-expand "gerbil.pkg" source) (cut write '(package: mid) <>))
      (write-file-string (path-expand "build.ss" source) "(void)")
      (new-project! project (url "mid"))
      (gxpkg "link" (url "mid") source)
      (gxpkg "remove" "mid")
      (check (there? "mid") => #t)
      (gxpkg "unlink" (url "mid"))
      (check (file-exists? (path-expand "build.ss" source)) => #t))

    ;; in a process of its own, as the directory of the packages is only looked up once
    (def (gxpkg-process dir gerbil-path . args)
      (run-process ["env" (if gerbil-path
                            [(string-append "GERBIL_PATH=" gerbil-path)]
                            ["-u" "GERBIL_PATH"]) ...
                    (string-append "GERBIL_LOADPATH=" gxpkg-loadpath) "gxpkg" args ...]
                   directory: dir stderr-redirection: #t check-status: #f))

    (test-case "a .gerbil that isn't the project's own keeps its packages"
      (def shared (test-path "shared"))
      (new-project! project)
      (gxpkg-process project shared "add" (url "mid"))
      (check (says? (gxpkg-process project shared "remove" "mid") "nothing is uninstalled") => #t)
      (check (depend) => [])
      (check (file-exists? (path-expand "pkg/locked.test/mid" shared)) => #t)
      ;; the same if a part of the project's own .gerbil is somewhere else
      (for-each
       (lambda (part)
         (def elsewhere (test-path (string-append "elsewhere/" part)))
         (new-project! project)
         (gxpkg-process project #f "add" (url "mid"))
         (create-directory* (path-directory elsewhere))
         (rename-file (at part) elsewhere)
         (create-symbolic-link elsewhere (at part))
         (gxpkg-process project #f "remove" "mid")
         (check (depend) => [])
         (check (map there? ["mid" "base"]) => [#t #t])
         (run-process ["rm" "-rf" (at ".gerbil") (test-path "elsewhere")] coprocess: void))
       [".gerbil" ".gerbil/pkg" ".gerbil/pkg/locked.test" ".gerbil/lib"]))

    (test-case "remove in a workspace"
      (def ws (test-path "ws"))
      (def (in dir . args) (apply gxpkg-process (path-expand dir ws) #f args))
      (def (there? name) (file-exists? (path-expand (string-append ".gerbil/pkg/" name) ws)))
      (create-directory* ws)
      (call-with-output-file (path-expand "gerbil.pkg" ws) (cut write '(workspace: ("a" "b")) <>))
      (for-each (lambda (dir) (new-project! (path-expand dir ws))) ["a" "b"])
      (call-with-output-file [path: (path-expand "b/gerbil.pkg" ws) truncate: #t]
        (cut write '(package: b name: "ws.test/b") <>))
      (for-each (lambda (dir) (write-file-string (path-expand (string-append dir "/build.ss") ws) "(void)"))
                ["a" "b"])
      (in "a" "add" (url "mid") "ws.test/b")
      (in "b" "add" (url "mid"))
      (check (map there? [(url "mid") (url "base") "ws.test/b"]) => [#t #t #t])
      ;; the other one still needs it
      (in "a" "remove" "mid")
      (check (there? (url "mid")) => #t)
      (in "b" "remove" "mid")
      (check (map there? [(url "mid") (url "base") "ws.test/b"]) => [#f #f #t])
      (in "a" "remove" "b")
      (check (says? (read-file-string (path-expand "a/gerbil.pkg" ws)) "ws.test/b") => #f)
      (check (file-exists? (path-expand "b/gerbil.pkg" ws)) => #t)

      ;; the version of the root wins, and without it the greatest one
      (def (version) (read-file-string (path-expand ".gerbil/pkg/locked.test/base/version" ws)))
      (in "a" "add" (url "base@v1"))
      (in "b" "add" (url "base@v2"))
      (check (version) => "2")
      (in "." "add" (url "base@v1"))
      (check (version) => "1")
      ;; a still asks for v1, so the list of what is asked for stays the same
      (in "." "remove" "base")
      (check (version) => "2")
      (check (says? (in "." "deps" "install" "--frozen") "ERROR") => #f))))
