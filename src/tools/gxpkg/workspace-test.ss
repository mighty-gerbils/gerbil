;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/iter
        :std/error
        :std/misc/ports
        :std/misc/process
        ../env
        ../workspace
        ../gxpkg
        ./lock
        "./test-support")
(export workspace-test test-setup! test-cleanup!)

(def (test-setup!) (setup-packages!))
(def (test-cleanup!) (cleanup-packages!))

(def root (test-path "ws"))
(def (at dir) (path-expand dir root))

(def (package! dir plist . files)
  (create-directory* (at dir))
  (call-with-output-file [path: (path-expand "gerbil.pkg" (at dir)) create: 'maybe truncate: #t]
    (cut write plist <>))
  (for-each (lambda (file) (write-file-string (path-expand (car file) (at dir)) (cdr file))) files))

(def build-script "(import :std/build-script) (defbuild-script '(\"main\"))")

(def (run dir . args)
  (parameterize ((current-directory (at dir)))
    (with-output-to-string (lambda () (apply run-command args)))))

(def (value expr module)
  (run-process ["gxi" "-e" (string-append "(import " module ")") "-e" (string-append "(display " expr ")")]))

(def (lock) (read-lock (at "gerbil.lock") string?))
(def (locked-ref name)
  (pgetq ref: (cdr (lock-entry (lock) (string-append "locked.test/" name)))))

(def (error-of thunk)
  (let (message (failure thunk))
    (if (string? message) message #f)))

(def workspace-test
  (test-suite "workspaces"
    (test-case "the members of a workspace"
      (package! "." '(workspace: ("server" "libs/*")))
      (package! "server" '(package: server depend: ("ws.test/util" "locked.test/u@v1"))
                (cons "main.ss" "(import :util/main) (export #t) (def (answer) (twice 21))")
                (cons "build.ss" build-script))
      (package! "libs/util" '(package: util name: "ws.test/util" depend: ("locked.test/u"))
                (cons "main.ss" "(export #t) (def (twice x) (* 2 x))")
                (cons "build.ss" build-script))
      (package! "other" '(package: other))
      (create-directory* (at "libs/empty"))
      (check (map member-directory (workspace-members root)) => ["server" "libs/util"])
      (check (find-workspace root) => root)
      (check (find-workspace (at "libs/util")) => root)
      (check (find-workspace (at "other")) => #f)
      (check (find-workspace (at "libs/empty")) => #f)
      (check (find-workspace "/") => #f)
      ;; all tools use the .gerbil of the root
      (def saved (getenv "GERBIL_PATH"))
      (unwind-protect
        (parameterize ((current-directory (at "libs/util")))
          (setenv "GERBIL_PATH")
          (setup-local-pkg-env! #f)
          (check (getenv "GERBIL_PATH") => (at ".gerbil")))
        (setenv "GERBIL_PATH" saved)))

    (test-case "a member is in the workspace, also with links"
      (def root (test-path "links"))
      ;; its path starts like the one of the workspace
      (def outside (test-path "links-outside"))
      (def (manifest! dir plist)
        (create-directory* dir)
        (call-with-output-file [path: (path-expand "gerbil.pkg" dir) create: 'maybe truncate: #t]
          (cut write plist <>)))
      (def (link! to name) (create-symbolic-link to (path-expand name root)))
      (def (members . patterns)
        (manifest! root ['workspace: patterns])
        (with-catch error-message (lambda () (map member-directory (workspace-members root)))))
      (def (found? dir) (equal? (find-workspace (path-expand dir root)) root))
      (def not-inside "A directory in workspace: is outside of the workspace")
      (manifest! (path-expand "libs/a" root) '(package: a))
      (manifest! (path-expand "more/b" root) '(package: b))
      (manifest! (path-expand "c" outside) '(package: c))
      (link! outside "linked")
      (link! (path-expand "c" outside) "c")
      (link! (path-expand "c" outside) "more/c")
      (link! (path-expand "libs/a" root) "again")
      (link! root "self")

      (check (members "libs/*") => ["libs/a"])
      (check (found? "libs/a") => #t)
      ;; a link inside of the workspace is the same member
      (check (members "again" "libs/*") => ["again"])
      (check (found? "again") => #t)
      (check (found? "libs/a") => #t)
      (for-each (lambda (pattern)
                  (check (members "libs/*" pattern) => not-inside)
                  (check (found? "c") => #f)
                  (check (found? "linked/c") => #f)
                  ;; the others are still in the workspace, and get the error
                  (check (found? "libs/a") => #t))
                ["c" "more/*" "linked/c" "linked/*" "self" "self/*"])

      ;; only root can test this
      (def b (path-expand "more/b/gerbil.pkg" root))
      (run-process ["chown" "12345" b] check-status: #f stderr-redirection: #t)
      (when (= (file-info-owner (file-info b)) 12345)
        (check (members "more/b") => "The gerbil.pkg of a package in the workspace has another owner")
        (check (found? "more/b") => #f)))

    (test-case "one lock and one build for all"
      (publish! "u" "1" [] "v1")
      (publish! "u" "2" [] "v2")
      (publish! "w" "1" [])
      (run "server" "deps" "install")
      (check (file-exists? (at "server/gerbil.lock")) => #f)
      (check (locked-ref "u") => "v1")
      ;; members aren't locked
      (check (map car (pgetq packages: (lock))) => ["locked.test/u"])
      (run "." "deps" "install" "--frozen")

      ;; util is built first, though it is listed last
      (run "." "build")
      (check (value "(answer)" ":server/main") => "42")

      ;; a member builds what it needs
      (write-file-string (at "libs/util/main.ss") "(export #t) (defrules twice () ((_ x) (* 3 x)))")
      (run "server" "build")
      (check (value "(answer)" ":server/main") => "63"))

    (test-case "dependencies of a member"
      (run "libs/util" "deps" "add" "locked.test/w")
      (check (pgetq depend: (read-manifest (at "libs/util"))) => ["locked.test/u" "locked.test/w"])
      (check (pgetq depend: (read-manifest root)) => #f)
      (check (and (error-of (lambda () (run "server" "deps" "install" "--frozen"))) #t) => #t)
      (run "server" "deps" "install")
      (check (map car (pgetq packages: (lock))) => ["locked.test/u" "locked.test/w"])
      (run "libs/util" "deps" "remove" "locked.test/w")
      (check (map car (pgetq packages: (lock))) => ["locked.test/u"])

      ;; members that differ get the greater version, and what the root says wins
      (run "libs/util" "deps" "add" "-i" "locked.test/u@v2")
      (check (locked-ref "u") => "v2")
      (run "." "deps" "install" "--frozen")
      (check (error-of (lambda () (run "." "deps" "install" "--strict")))
             => "Packages want different versions")
      (run "." "deps" "add" "-i" "locked.test/u@v1")
      (check (locked-ref "u") => "v1")
      (check (pgetq workspace: (read-manifest root)) => ["server" "libs/*"])
      ;; server also asks for v1, so the versions that are asked for stay the same
      (def (root! . options)
        (package! "." ['workspace: ["server" "libs/*"] options ...]))
      (def (install-frozen) (error-of (lambda () (run "." "deps" "install" "--frozen"))))
      (def stale "gerbil.lock doesn't match gerbil.pkg. Run gxpkg deps install, and commit gerbil.lock")
      (check (install-frozen) => #f)
      (root!)
      (check (install-frozen) => stale)
      (run "." "deps" "install")
      (check (locked-ref "u") => "v2")
      (check (install-frozen) => #f)
      (root! 'depend: ["locked.test/u@v1"])
      (check (install-frozen) => stale)
      (run "." "deps" "install")
      (check (locked-ref "u") => "v1")
      (check (install-frozen) => #f))

    (test-case "a link that the user made"
      (def ws (test-path "linked-ws"))
      (def mine (test-path "mine"))
      (def dest (path-expand ".gerbil/pkg/ws.test/tool" ws))
      (def (package! dir plist)
        (create-directory* dir)
        (call-with-output-file [path: (path-expand "gerbil.pkg" dir) create: 'maybe truncate: #t]
          (cut write plist <>)))
      (def (install)
        (run-process ["env" "-u" "GERBIL_PATH" (string-append "GERBIL_LOADPATH=" gxpkg-loadpath)
                            "gxpkg" "deps" "install"]
                     directory: ws stderr-redirection: #t check-status: #f))
      (def (link-of path) (run-process ["readlink" path] coprocess: read-line check-status: #f))
      (def conflict "is also linked to another directory")
      (package! mine '(package: mine))
      (package! ws '(workspace: ("a")))
      (package! (path-expand "a" ws) '(package: a))
      (package! (path-expand "b" ws) '(package: b))
      (create-directory* (path-directory dest))
      (create-symbolic-link mine dest)
      ;; it isn't replaced by a member of that name, nor removed with it
      (package! (path-expand "a" ws) '(package: a name: "ws.test/tool"))
      (check (and (string-contains (install) conflict) #t) => #t)
      (check (link-of dest) => mine)
      (package! (path-expand "a" ws) '(package: a))
      (install)
      (check (link-of dest) => mine)
      ;; once it is gone, the link is the one of the workspace, and follows the member
      (delete-file dest)
      (package! (path-expand "a" ws) '(package: a name: "ws.test/tool"))
      (install)
      (check (link-of dest) => "../../../a")
      (package! ws '(workspace: ("b")))
      (package! (path-expand "b" ws) '(package: b name: "ws.test/tool"))
      (install)
      (check (link-of dest) => "../../../b")
      ;; the user has replaced it
      (delete-file dest)
      (create-symbolic-link mine dest)
      (package! (path-expand "b" ws) '(package: b))
      (install)
      (check (link-of dest) => mine)

      ;; a link to the member itself also stays, but only if the user made it
      (package! (path-expand "b" ws) '(package: b name: "ws.test/tool"))
      (def (real-path path) (run-process ["readlink" "-f" path] coprocess: read-line))
      (for (path [(path-expand ".gerbil" ws) (test-path "shared")])
        (def dest (path-expand "pkg/ws.test/tool" path))
        (def (install)
          (check (run-process ["env" (string-append "GERBIL_PATH=" path)
                                     (string-append "GERBIL_LOADPATH=" gxpkg-loadpath)
                                     "gxpkg" "deps" "install"]
                              directory: ws stderr-redirection: #t check-status: #f)
                 ? (lambda (output) (not (string-contains output "ERROR")))))
        (unless (eof-object? (link-of dest)) (delete-file dest))
        (for (by-user? '(#t #f))
          (when by-user?
            (create-directory* (path-directory dest))
            (create-symbolic-link (path-expand "b" ws) dest))
          (package! ws '(workspace: ("b")))
          (install)
          (install)
          (check (real-path dest) => (real-path (path-expand "b" ws)))
          (package! ws '(workspace: ()))
          (install)
          (install)
          (check (link-of dest) => (if by-user? (path-expand "b" ws) #!eof))
          (when by-user? (delete-file dest)))))

    ;; as people use it: in a process, where the packages are in .gerbil
    (test-case "the packages are in the .gerbil of the workspace"
      (def ws (test-path "plain"))
      (def (at dir) (path-expand dir ws))
      (def (package! dir plist (main #f))
        (create-directory* (at dir))
        (call-with-output-file [path: (path-expand "gerbil.pkg" (at dir)) create: 'maybe truncate: #t]
          (cut write plist <>))
        (when main
          (write-file-string (path-expand "main.ss" (at dir)) main)
          (write-file-string (path-expand "build.ss" (at dir)) build-script)))
      (def (gxpkg dir . args)
        (run-process ["env" "-u" "GERBIL_PATH" (string-append "GERBIL_LOADPATH=" gxpkg-loadpath)
                            "gxpkg" args ...]
                     directory: (at dir) stderr-redirection: #t check-status: #f))
      (def (says? output text) (and (string-contains output text) #t))
      (def (answer)
        (run-process ["env" (string-append "GERBIL_PATH=" (at ".gerbil"))
                            "gxi" "-e" "(import :server/main)" "-e" "(display (answer))"]))
      (def (util! n)
        (package! "util" '(package: util name: "ws.test/util")
                  (string-append "(export #t) (defrules twice () ((_ x) (* " n " x)))")))
      (publish! "between" "1" ["ws.test/util"]
                files: [["main.ss" . "(import :util/main) (export #t) (defrules f () ((_ x) (twice x)))"]
                        (cons "build.ss" build-script)])
      (package! "." '(workspace: ("server" "util" "empty")))
      (package! "empty" '(package: empty))
      (package! "server" '(package: server depend: ("locked.test/between"))
                "(import :between/main) (export #t) (def (answer) (f 21))")
      (util! "2")
      (def link (at ".gerbil/pkg/ws.test/util"))
      (gxpkg "server" "deps" "install")
      (gxpkg "." "build")
      (check (answer) => "42")
      (check (run-process ["readlink" link] coprocess: read-line) => "../../../util")
      ;; server uses util only through a package from elsewhere
      (util! "3")
      (gxpkg "server" "build")
      (check (answer) => "63")

      ;; the source of a member stays as it is, also if it has its own repository
      (git (at "util") "init" "-q" "-b" "work")
      (git (at "util") "add" ".")
      (git (at "util") "commit" "-q" "-m" "util")
      (git (at "util") "tag" "v1")
      (gxpkg "." "update" "all")
      (gxpkg "." "install" "ws.test/util@v1")
      (gxpkg "." "install" "locked.test/between")
      (publish! "wants-tag" "1" ["ws.test/util@v1"])
      (check (says? (gxpkg "." "install" "locked.test/wants-tag") "ERROR") => #f)
      (check (git (at "util") "branch" "--show-current") => "work")
      (check (says? (gxpkg "." "clean") "ERROR") => #f)

      ;; a package that leaves the workspace isn't used anymore, but a link of the user is
      (gxpkg "." "link" "ws.test/mine" (at "empty"))
      (package! "." '(workspace: ("server")))
      (package! "server" '(package: server) "(export #t) (def (answer) 1)")
      (gxpkg "." "deps" "install")
      (check (file-exists? link #f) => #f)
      (check (file-exists? (at ".gerbil/pkg/ws.test/mine")) => #t)
      (gxpkg "." "build")
      (check (answer) => "1")
      (check (says? (gxpkg "." "list") "ERROR") => #f)

      ;; build by name in a new clone
      (package! "." '(workspace: ("server" "util")))
      (run-process ["rm" "-rf" (at ".gerbil")] coprocess: void)
      (check (says? (gxpkg "." "build" "ws.test/util") "ERROR") => #f)

      ;; a mistake above doesn't concern a package that isn't in the workspace
      (package! "." '(workspace: ("gone")))
      (check (gxpkg "empty" "env" "sh" "-c" "echo $GERBIL_PATH")
             => (string-append (at "empty/.gerbil") "\n")))

    (test-case "mistakes in a workspace"
      (def (message) (error-of (lambda () (run "." "build"))))
      (package! "libs/twin" '(package: twin name: "ws.test/util"))
      (check (message) => "Two packages of the workspace have the same name")
      (package! "libs/twin" '(package: twin name: "ws.test/util/twin"))
      (check (message) => "The name of a package in the workspace is below that of another")
      (package! "libs/twin" '(package: twin name: "ws.test/twin@v1"))
      (check (message) => "Invalid name: in gerbil.pkg")
      (package! "libs/twin" '(package: twin name: "ws.test/twin" depend: ("ws.test/util")))
      (package! "libs/util" '(package: util name: "ws.test/util" depend: ("ws.test/twin")))
      (check (message) => "Circular dependency in the workspace")
      (for-each (lambda (dir)
                  (package! "." [workspace: [dir]])
                  (check (and (message) #t) => #t))
                ["../elsewhere" "/tmp" "missing" "libs/../libs/util" ""])
      ;; a broken file further up doesn't concern a package that isn't in a workspace
      (write-file-string (at "gerbil.pkg") "oops")
      (check (find-workspace (at "other")) => #f))))
