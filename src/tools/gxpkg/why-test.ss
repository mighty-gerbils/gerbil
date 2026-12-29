;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/misc/ports
        :std/misc/process
        :std/string/misc
        ../gxpkg
        "./test-support")
(export why-test test-setup! test-cleanup!)

(def (test-setup!) (setup-packages!))
(def (test-cleanup!) (cleanup-packages!))

(def why-test
  (test-suite "deps why and outdated"
    (test-case "deps why and outdated report without changing anything"
      (def (short commit) (substring commit 0 12))
      (def tool1 (publish! "tool" "1" [] "v1.9"))
      (def left1 (publish! "left" "1" ["locked.test/tool@v1.9"]))
      (def right1 (publish! "right" "1" ["locked.test/tool"]))
      (def gone1 (publish! "gone" "1" []))
      (def project (test-path "report"))
      (def (report thunk) (with-output-to-string thunk))
      (def (lines . strings) (string-append (string-join strings "\n") "\n"))
      (create-directory* project)
      (call-with-output-file (path-expand "gerbil.pkg" project)
        (cut write [package: 'project
                    depend: ["locked.test/left" "locked.test/right" "locked.test/gone"]] <>))
      (parameterize ((current-directory project))
        (check (string-prefix? "There is no gerbil.lock" (failure deps-outdated)) => #t)
        ;; nothing is installed yet
        (check (deps-why "tool") => #f)
        (check (report (cut deps-why "left"))
               => (lines "PACKAGE           WANTED  IN USE"
                         "locked.test/left  any     not locked, not installed"))
        (run-command "deps" "install")
        (def lock (read-file-string "gerbil.lock"))
        (def why-tool
          (lines "PACKAGE             WANTED  IN USE"
                 (string-append "locked.test/left    any     " (short left1))
                 (string-append "  locked.test/tool  v1.9    v1.9 " (short tool1))
                 ""
                 (string-append "locked.test/right   any     " (short right1))
                 (string-append "  locked.test/tool  any     v1.9 " (short tool1))))
        (check (report (cut deps-why "tool")) => why-tool)
        (check (report (cut deps-why "locked.test/tool")) => why-tool)
        (check (deps-why "none") => #f)
        (check (report deps-outdated) => "Up to date: 4, outdated: 0, not checked: 0\n")

        ;; a moved branch, an annotated tag, a tag that isn't a version, and no repository
        (def left2 (publish! "left" "2" []))
        (publish! "tool" "2" [] "v1.10-rc1")
        (publish! "tool" "3" [])
        (git (repository "tool") "tag" "-a" "-m" "release" "v1.10")
        (rename-file (repository "gone") (test-path "repos/moved"))
        (check (report deps-outdated)
               => (lines "PACKAGE           LOCKED             UPDATE        NEWER TAGS"
                         (string-append "locked.test/left  " (short left1) "       " (short left2))
                         (string-append "locked.test/tool  v1.9 " (short tool1) "  same          v1.10")
                         ""
                         "Up to date: 1, outdated: 2, not checked: 1"))
        (check (read-file-string "gerbil.lock") => lock)
        (check (installed-version "left") => "1")
        (check (git (installed "tool") "tag") => "v1.9")

        ;; update chooses the commits that outdated showed, here that of an annotated tag
        (rename-file (test-path "repos/moved") (repository "gone"))
        (run-command "deps" "add" "-i" "locked.test/tool@v1.10")
        (run-command "deps" "update")
        (check (installed-version "left") => "2")
        (check (report deps-outdated) => "Up to date: 4, outdated: 0, not checked: 0\n")))
    (test-case "in a workspace, the paths start at its packages"
      (publish! "base" "1" [] "v1")
      (publish! "mid" "1" ["locked.test/base@v1"])
      (def root (test-path "ws"))
      (def (package! dir plist)
        (create-directory* (path-expand dir root))
        (call-with-output-file (path-expand "gerbil.pkg" (path-expand dir root))
          (cut write plist <>)))
      (package! "." '(workspace: ("server" "util")))
      (package! "server" '(package: server depend: ("ws.test/util" "locked.test/mid")))
      (package! "util" '(package: util name: "ws.test/util" depend: ("locked.test/base")))
      (for-each (lambda (dir)
                  (write-file-string (path-expand (string-append dir "/build.ss") root) "(void)"))
                ["server" "util"])
      (parameterize ((current-directory (path-expand "server" root)))
        (run-command "deps" "install")
        (def output (with-output-to-string (cut deps-why "base")))
        (check (map (lambda (line) (car (string-split (string-append (string-trim line) " ") #\space)))
                    (string-split output #\newline))
               => ["PACKAGE" "server" "locked.test/mid" "locked.test/base" "" "util" "locked.test/base"])
        ;; a package of the workspace isn't a dependency
        (check (deps-why "util") => #f)
        (check (with-output-to-string deps-outdated)
               => "Up to date: 2, outdated: 0, not checked: 0\n")))

    (test-case "a workspace stays as it is on disk"
      (def base (publish! "base" "2" [] "v2"))
      (def root (test-path "untouched"))
      (def (at path) (path-expand path root))
      (def (package! dir plist)
        (create-directory* (at dir))
        (call-with-output-file [path: (path-expand "gerbil.pkg" (at dir)) create: 'maybe truncate: #t]
          (cut write plist <>)))
      ;; as people use it: in a process, where the packages are in .gerbil
      (def (gxpkg . args)
        (def status #f)
        (def output
          (run-process ["env" "-u" "GERBIL_PATH" (string-append "GERBIL_LOADPATH=" gxpkg-loadpath)
                              "gxpkg" args ...]
                       directory: root stderr-redirection: #t
                       check-status: (lambda (result _) (set! status result))))
        (cons (zero? status) output))
      (def (files)
        (string-append (run-process ["ls" "-laR" ".gerbil"] directory: root coprocess: read-all-as-string)
                       (read-file-string (at ".gerbil/pkg/.workspace"))
                       (read-file-string (at "gerbil.lock"))))
      (package! "." '(workspace: ("member")))
      (package! "member" '(package: member name: "ws.test/util" depend: ("locked.test/base@v1")))
      (package! "other" '(package: other name: "ws.test/util" depend: ("locked.test/base@v2")))
      ;; nothing is installed
      (check (car (gxpkg "deps" "why" "base")) => #t)
      (check (car (gxpkg "deps" "why" "none")) => #f)
      (check (car (gxpkg "deps" "outdated")) => #f)
      (check (file-exists? (at ".gerbil")) => #f)
      (check (file-exists? (at "gerbil.lock")) => #f)

      (check (car (gxpkg "deps" "install")) => #t)
      (def before (files))
      (for-each (lambda (members)
                  (package! "." ['workspace: members])
                  (check (car (gxpkg "deps" "why" "base")) => (pair? members))
                  (check (car (gxpkg "deps" "why" "none")) => #f)
                  (check (car (gxpkg "deps" "outdated")) => #t)
                  (check (files) => before))
                ['("member") '("other") '()]))

    (test-case "outdated says when another version wins now"
      (def root (test-path "stale"))
      (def (package! dir plist)
        (create-directory* (path-expand dir root))
        (call-with-output-file [path: (path-expand "gerbil.pkg" (path-expand dir root))
                                create: 'maybe truncate: #t]
          (cut write plist <>)))
      (package! "." '(workspace: ("a" "b")))
      (package! "a" '(package: a depend: ("locked.test/base@v1")))
      (package! "b" '(package: b depend: ("locked.test/base@v2")))
      (parameterize ((current-directory root))
        (def (stale?)
          (let (errors (open-output-string))
            (parameterize ((current-error-port errors))
              (with-output-to-string deps-outdated))
            (and (string-contains (get-output-string errors) "gerbil.lock doesn't match gerbil.pkg") #t)))
        (main "deps" "install")
        (check (stale?) => #f)
        ;; the list of what is asked for stays the same
        (package! "." '(workspace: ("a" "b") depend: ("locked.test/base@v1")))
        (check (stale?) => #t)
        (main "deps" "install")
        (check (stale?) => #f)))

    (test-case "a directory of the workspace with the name of a package"
      (def root (test-path "same-name"))
      (def (package! dir plist)
        (create-directory* (path-expand dir root))
        (call-with-output-file (path-expand "gerbil.pkg" (path-expand dir root)) (cut write plist <>)))
      (package! "." '(workspace: ("locked.test/base")))
      (package! "locked.test/base" '(package: client name: "ws.test/client" depend: ("locked.test/base")))
      (parameterize ((current-directory root))
        (main "deps" "install")
        (def output (with-output-to-string (cut deps-why "locked.test/base")))
        (check (and (string-contains output "\nlocked.test/base ") #t) => #t)
        (check (and (string-contains output "\n  locked.test/base ") #t) => #t)))))
