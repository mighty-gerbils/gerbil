;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/misc/ports
        :std/misc/process
        :std/string/misc
        ./dlx
        "./test-support")
(export dlx-test test-setup! test-cleanup!)

(def (test-setup!) (setup-packages!))
(def (test-cleanup!) (cleanup-packages!))

(def (says? text part) (and (string-contains text part) #t))

(def dlx-test
  (test-suite "gxpkg dlx"
    (test-case "which program of a package"
      (def programs [])
      (def (programs! . names) (set! programs names))
      (def (chosen (program #f))
        (let (result (failure (lambda () (set! choice (find-program programs "x.test/tool" program)))))
          (if (eq? result 'ok) choice result)))
      (def choice #f)
      (programs!)
      (check (chosen) => "The package has no programs")
      (programs! "other")
      (check (chosen) => "other")
      (check (chosen "tool") => "The package has no such program")
      (programs! "other" "tool")
      (check (chosen) => "tool")
      (check (chosen "other") => "other")
      (check (chosen "../bin/tool") => "The package has no such program")
      (programs! "a" "b")
      (check (chosen) => "The package has several programs; choose one with -c"))

    (test-case "the exit status is that of a shell"
      (check (exit-code 0) => 0)
      (check (exit-code 768) => 3)
      (check (exit-code 15) => 143))

    (test-case "run a program from anywhere"
      (def here (test-path "here"))
      (create-directory* here)
      ;; what it prints, its status, and what gxpkg says
      (def (dlx . args)
        (def status #f)
        (let* ((err (test-path "err"))
               (out (run-process ["sh" "-c" "exec \"$@\" 2>\"$ERR\"" "sh"
                                  "env" "-u" "GERBIL_PATH" (string-append "GERBIL_LOADPATH=" gxpkg-loadpath)
                                  "gxpkg" "dlx" args ...]
                                 directory: here
                                 environment: (cons (string-append "ERR=" err)
                                                    (map (lambda (setting)
                                                           (string-append (car setting) "=" (cdr setting)))
                                                         (get-environment-variables)))
                                 check-status: (lambda (result _) (set! status (quotient result 256))))))
          [out status (read-file-string err)]))
      (def (program! version (bin "tool"))
        (publish! "tool" version ["locked.test/words"] (string-append "v" version)
          files: [(cons "build.ss"
                        (string-append "(import :std/build-script) (defbuild-script '((exe: \"main\" bin: \"" bin "\")))"))
                  (cons "main.ss"
                        (string-append
                         "(import :words/main) (export main)\n"
                         "(def (main . args) (write [greeting \"" version "\" args (getenv \"GERBIL_PATH\" #f)"
                         " (path-strip-directory (path-strip-trailing-directory-separator (current-directory)))])"
                         " (exit (length args)))"))]))
      (publish! "words" "1" []
                files: [["build.ss" . "(import :std/build-script) (defbuild-script '(\"main\"))"]
                        ["main.ss" . "(export #t) (def greeting \"hi\")"]])
      (program! "1")
      (with ([out status err] (dlx "locked.test/tool" "-c" "--update" "a b"))
        (check out => "(\"hi\" \"1\" (\"-c\" \"--update\" \"a b\") #f \"here\")")
        (check status => 3)
        (check (says? err "build locked.test/tool") => #t))
      ;; nothing is left in the directory
      (check (directory-files here) => [])

      ;; there is a new version, but this one is recent; and no network is needed
      (program! "2")
      (rename-file (test-path "repos") (test-path "away"))
      (check (dlx "locked.test/tool") => ["(\"hi\" \"1\" () #f \"here\")" 0 ""])
      ;; an update that fails is an error, and the next one tries again
      (check (cadr (dlx "-u" "locked.test/tool")) => 1)
      (rename-file (test-path "away") (test-path "repos"))
      (check (car (dlx "locked.test/tool")) => "(\"hi\" \"2\" () #f \"here\")")
      ;; a version has a place of its own
      (check (car (dlx "locked.test/tool@v1")) => "(\"hi\" \"1\" () #f \"here\")")
      (check (car (dlx "locked.test/tool")) => "(\"hi\" \"2\" () #f \"here\")")

      ;; a program that the new version doesn't have isn't there anymore
      (program! "3" "renamed")
      (check (car (dlx "-u" "locked.test/tool")) => "(\"hi\" \"3\" () #f \"here\")")
      ;; nor after an update that finds nothing new
      (check (car (dlx "-u" "locked.test/tool")) => "(\"hi\" \"3\" () #f \"here\")")
      (check (says? (caddr (dlx "-c" "tool" "locked.test/tool")) "The package has no such program") => #t)

      ;; mistakes
      (check (says? (caddr (dlx "locked.test/words")) "The package has no programs") => #t)
      (check (says? (caddr (dlx "-c" "nope" "locked.test/tool")) "The package has no such program") => #t)
      (check (says? (caddr (dlx "../tool")) "Invalid package name") => #t))

    ;; what a dependency has isn't chosen, with and without the build cache
    (test-case "only the programs of the package itself"
      (def here (test-path "here"))
      (def (program! name bin deps)
        (publish! name "1" (map (cut string-append "locked.test/" <>) deps)
                  files: [(cons "build.ss"
                                (string-append "(import :std/build-script) (defbuild-script '("
                                               (if bin (string-append "(exe: \"main\" bin: \"" bin "\")") "\"main\"")
                                               "))"))
                          (cons "main.ss" (string-append "(export main) (def (main . args) (display \"" name "\"))"))]))
      ;; the output, or the last line of the errors
      (def (dlx cache name . options)
        (string-trim-eol
         (run-process ["sh" "-c" "\"$@\" 2>\"$0\" || tail -n 1 \"$0\"" (test-path "err")
                       "env" "-u" "GERBIL_PATH" (string-append "GERBIL_LOADPATH=" gxpkg-loadpath)
                       (string-append "GERBIL_PKG_BUILD_CACHE=" cache)
                       (string-append "GERBIL_PKG_STORE=" (test-path (string-append "store-" cache)))
                       "gxpkg" "dlx" options ... (string-append "locked.test/" name)]
                      directory: here)))
      (create-directory* here)
      (program! "helper" "cat" [])
      (program! "lib" #f ["helper"])
      (program! "cat" "named" ["helper"])
      (program! "same" "cat" ["helper"])
      ;; its build runs a program of a dependency
      (publish! "client" "1" ["locked.test/helper"]
                files: [["build.ss" . #<<END
(import :std/misc/process :std/misc/ports)
(when (member "compile" (command-line))
  (let* ((bin (path-expand "bin" (getenv "GERBIL_PATH")))
         (program (path-expand "client" bin)))
    (write-file-string program
      (string-append "#!/bin/sh\necho made with " (run-process [(path-expand "cat" bin)]) "\n"))
    (run-process ["chmod" "+x" program])))
END
                        ]])
      ;; programs that use what is next to them: a link, and a script
      (for-each (match <>
                  ([name . command]
                   (publish! name "1" ["locked.test/helper"]
                     files: [(cons "build.ss"
                                   (string-append
                                    "(import :std/misc/process)\n"
                                    "(when (member \"compile\" (command-line))"
                                    " (run-process [\"sh\" \"-c\" \"" command "\"]))"))
                             ["run.sh" . "#!/bin/sh\n\"$(dirname \"$0\")/cat\"\ncat \"$(dirname \"$0\")/../pkg/locked.test/script/data\"\n"]
                             ["data" . " and data"]
                             ["linked.sh" . "#!/bin/sh\necho linked\n"]])))
                '(("link" . "chmod +x linked.sh; ln -sfn ../pkg/locked.test/link/linked.sh $GERBIL_PATH/bin/link")
                  ("script" . "cp run.sh $GERBIL_PATH/bin/script; chmod +x $GERBIL_PATH/bin/script")))
      (for-each (lambda (cache)
                  (check (dlx cache "lib") => "*** ERROR The package has no programs locked.test/lib")
                  (check (dlx cache "cat") => "cat")
                  (check (dlx cache "same") => "same")
                  (check (dlx cache "client") => "made with helper")
                  (check (dlx cache "link") => "linked")
                  (check (dlx cache "script") => "helper and data")
                  ;; an update that finds nothing new, after something has put the program
                  ;; of the dependency there
                  (let* ((dir (test-path (string-append "store-" cache "/dlx")))
                         ;; there is a lock file with the same name next to it
                         (project (find (lambda (name)
                                          (and (string-contains name "same")
                                               (not (string-suffix? ".lock" name))))
                                        (directory-files dir)))
                         (bin (path-expand (string-append project "/.gerbil/bin/cat") dir)))
                    (write-file-string bin "#!/bin/sh\necho helper\n")
                    (check (dlx cache "same") => "helper")
                    (check (dlx cache "same" "-u") => "same")
                    (check (dlx cache "same" "-u") => "same")))
                ["0" "1"]))

    (test-case "a relative store, and the git settings of the caller"
      (def here (test-path "here"))
      (publish! "settings" "1" []
                files: [["build.ss" . "(import :std/build-script) (defbuild-script '((exe: \"main\" bin: \"settings\")))"]
                        ["main.ss" . "(export main) (def (main) (write (map (cut getenv <> #f) '(\"GIT_DIR\" \"GIT_PREFIX\" \"GERBIL_PKG_STORE\"))))"]])
      (check (run-process ["env" "-u" "GERBIL_PATH" (string-append "GERBIL_LOADPATH=" gxpkg-loadpath)
                           "GERBIL_PKG_STORE=../relative" "GIT_DIR=/nowhere" "GIT_PREFIX=x/"
                           "gxpkg" "dlx" "locked.test/settings"]
                          directory: here)
             => "(\"/nowhere\" \"x/\" \"../relative\")")
      (check (list-sort string<? (directory-files (test-path "relative"))) => ["dlx" "git"])
      (check (file-exists? (test-path "relative/git/locked.test%2Fsettings.git")) => #t)
      (check (directory-files here) => []))))
