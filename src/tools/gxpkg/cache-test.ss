;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/iter
        :std/test
        :std/misc/ports
        :std/misc/process
        ../gxpkg
        ./cache
        "./test-support")
(export cache-test test-setup! test-cleanup!)

(def saved-setting (getenv "GERBIL_PKG_BUILD_CACHE" #f))
(def (test-setup!)
  (setup-packages!)
  (setenv "GERBIL_PKG_BUILD_CACHE" "1"))
(def (test-cleanup!)
  (if saved-setting
    (setenv "GERBIL_PKG_BUILD_CACHE" saved-setting)
    (setenv "GERBIL_PKG_BUILD_CACHE"))
  (cleanup-packages!))

(def build-script
  "(import :std/build-script) (defbuild-script '(\"main\"))")

(def (rm! . paths) (run-process ["rm" "-rf" paths ...] coprocess: void))

;; It says which variables its build reads. That doesn't turn the cache on.
(def (manifest name . depend)
  (cons "gerbil.pkg"
        (object->string ['package: name 'depend: depend 'cache: ["GXPKG_TEST_X"]])))

;; base has a macro, so that its value is compiled into top
(def (publish-base! value . files)
  (publish! "base" (number->string value) []
            files: [(cons "main.ss" (string-append "(export #t) (defrules value () ((_) "
                                                (number->string value) "))"))
                    (cons "build.ss" build-script)
                    (manifest 'base)
                    files ...]))

(def cache-test
  (test-suite "the build cache"
    (test-case "the environment variables in a source"
      (def (scheme text) (variables-read "a.ss" text))
      (check (scheme "(getenv \"A\") [(##getenv\n\t; a name\n \"B\" (getenv \"C\" #f))]") => ["C" "B" "A"])
      (check (scheme ";; wraps getenv\n#| (getenv x) |# (error \"getenv failed\") (def (getenv-flag) 1)") => [])
      (check (scheme "(def (f name) (getenv name))") => #f)
      (check (scheme "(map getenv '(\"A\"))") => #f)
      (check (scheme "(list getenv \"A\")") => #f)
      (check (scheme "(get-environment-variables)") => #f)
      (check (scheme "(write-file-string \"a.ss\" \"(getenv \\\"A\\\")\")") => #f)
      ;; what isn't Scheme, or can't be read
      (check (scheme "#lang :javascript\nlet a = getenv(\"A\"); // [") => ["A"])
      (check (variables-read "a.c" "/* our getenv */ char *a = getenv (\"A\"), *b = my_getenv(b);") => ["A"])
      (check (variables-read "a.c" "getenv(name)") => #f))
    (test-case "packages are built once for the same inputs"
      (def project (test-path "project"))
      (def top (installed "top"))
      (def (install . args)
        (with-output-to-string (lambda () (apply main "deps" args))))
      (def (did output what pkg)
        (and (string-contains output (string-append "... " what " locked.test/" pkg "\n")) #t))
      (def (value)
        (run-process ["gxi" "-e" "(import :top/main)" "-e" "(display (top-value))"]))
      (def (new-project!)
        (rm! (test-path "lib") (test-path "pkg/locked.test")))
      (publish-base! 1)
      (publish! "top" "1" ["locked.test/base"]
                files: [["main.ss" . "(import :base/main) (export #t) (def (top-value) (value))"]
                        (manifest 'top "locked.test/base")
                        (cons "build.ss" build-script)])
      (create-directory* project)
      (call-with-output-file [path: (path-expand "gerbil.pkg" project) create: 'maybe truncate: #t]
        (cut write '(package: project depend: ("locked.test/top")) <>))
      (parameterize ((current-directory project))
        (let (output (install "install"))
          (check (did output "build" "base") => #t)
          (check (did output "build" "top") => #t)
          (check (value) => "1"))

        ;; nothing to do
        (let (output (install "install"))
          (check (did output "up to date" "top") => #t)
          (check (did output "build" "top") => #f))

        ;; a library left by another build is loaded instead of what was installed
        (for (pkg '("top" "base"))
          (def junk (test-path (string-append "lib/" pkg "/main.o2")))
          (write-file-string junk "junk")
          (let (output (install "install"))
            (check (did output "using cached build of" pkg) => #t)
            (check (file-exists? junk) => #f)
            (check (value) => "1")))

        ;; another project, or one without its libraries
        (new-project!)
        (let (output (install "install" "--frozen"))
          (check (did output "using cached build of" "base") => #t)
          (check (did output "using cached build of" "top") => #t)
          (check (value) => "1"))

        ;; new tags on the same commits change nothing that is locked
        (git (repository "base") "tag" "v1")
        (git (repository "top") "tag" "v1")
        (let (output (install "update"))
          (check (git top "describe" "--tags" "--always") => "v1")
          (check (did output "up to date" "base") => #t)
          (check (did output "up to date" "top") => #t))

        ;; the source of top is the same, but it was compiled against base
        (def old-lock (read-file-string "gerbil.lock"))
        (publish-base! 2)
        (let (output (install "update"))
          (check (did output "build" "base") => #t)
          (check (did output "build" "top") => #t)
          (check (value) => "2"))

        ;; Back to the first. A project compiled against the second sees newer files,
        ;; and a library left by another build isn't taken for the newest.
        (write-file-string (test-path "lib/top/main.o2") "junk")
        (let (before (time->seconds (file-last-modification-time (test-path "lib/base/main.ssi"))))
          (thread-sleep! 1.1)
          (write-file-string "gerbil.lock" old-lock)
          (let (output (install "install"))
            (check (did output "using cached build of" "top") => #t))
          (check (> (time->seconds (file-last-modification-time (test-path "lib/base/main.ssi")))
                    before) => #t)
          (check (file-exists? (test-path "lib/top/main.o2")) => #f)
          (check (value) => "1"))

        ;; only the one who runs gxpkg can turn it on
        (for (setting '(#f "0" "" "false"))
          (new-project!)
          (if setting
            (setenv "GERBIL_PKG_BUILD_CACHE" setting)
            (setenv "GERBIL_PKG_BUILD_CACHE"))
          (let (output (install "install"))
            (check (did output "build" "base") => #t)
            (check (did output "build" "top") => #t)
            (check (string-contains output "cached") => #f)
            (check (value) => "1")))
        (setenv "GERBIL_PKG_BUILD_CACHE" "1")
        (new-project!)
        (install "install")

        ;; a debug build has the path of its source, so it isn't tried
        (for (setting '("1" ""))
          (setenv "GERBIL_BUILD_DEBUG" setting)
          (let (output (install "install"))
            (check (did output "build" "base") => #t)
            (check (string-contains output "cached") => #f)))
        (setenv "GERBIL_BUILD_DEBUG")

        ;; build everything again, as after a change that isn't in the key
        (install "install")
        (setenv "GERBIL_PKG_BUILD_CACHE")
        (with-output-to-string (cut main "clean" "-g" "all"))
        (check (file-exists? (test-path "lib/top/main.ssi")) => #f)
        (check (file-exists? (test-path "lib/base/main.ssi")) => #f)
        (let (output (with-output-to-string (cut main "build" "-g" "all")))
          (check (did output "build" "base") => #t)
          (check (did output "build" "top") => #t)
          (check (value) => "1"))
        (setenv "GERBIL_PKG_BUILD_CACHE" "1")

        ;; a local change is built, and is not given to others
        ;; (some runtimes, as of v0.19, only have file times in seconds, so not in the
        ;; second of the last build)
        (thread-sleep! 1)
        (write-file-string (path-expand "main.ss" top) "(export #t) (def (top-value) 'changed)")
        (let (output (install "install"))
          (check (did output "build" "top") => #t)
          (check (value) => "changed"))
        (new-project!)
        (install "install")
        (check (value) => "1")))
    (test-case "a build has only the commit and what it depends on"
      (def (module-file name . body)
        (cons (string-append name ".ss") (apply string-append "(export #t) " body)))
      (def (script . modules)
        (cons "build.ss" (string-append "(import :std/build-script :std/misc/ports) "
                                        "(defbuild-script '(" (apply string-append modules) "))")))
      (def (value module name)
        (run-process ["gxi" "-e" (string-append "(import :" module ")")
                            "-e" (string-append "(display " name ")")]))
      (def (install project . depend)
        (let (dir (test-path project))
          (create-directory* dir)
          (call-with-output-file [path: (path-expand "gerbil.pkg" dir) create: 'maybe truncate: #t]
            (cut write ['package: 'project
                        'depend: (map (cut string-append "locked.test/" <>) depend)] <>))
          (parameterize ((current-directory dir))
            (with-output-to-string (cut main "deps" "install")))))
      (def (new-project!)
        (rm! (test-path "lib") (test-path "bin") (test-path "pkg/locked.test")))
      (def (cached? output pkg)
        (and (string-contains output (string-append "... using cached build of locked.test/" pkg "\n"))
             #t))
      (for (n '("1" "2"))
        (publish! "macro" n [] (string-append "v" n)
                  files: [(module-file "main" "(defrules value () ((_) " n "))") (script "\"main\"")])
        (publish! "prog" n [] (string-append "v" n)
                  files: [(module-file "lib" "(def (f) " n ")")
                          ["main.ss" . "(import :prog/lib) (export main) (def (main . _) (display (f)))"]
                          (script "\"lib\" (exe: \"main\" bin: \"prog\")")])
        ;; the script doesn't make the ignored file again if it is there
        (publish! "gen" n [] (string-append "v" n)
                  files: [[".gitignore" . "gen.ss\n"]
                          ["build.ss" . "(import :std/build-script :std/misc/ports) (unless (file-exists? \"gen.ss\") (write-file-string \"gen.ss\" (string-append \"(export #t) (def value \" (read-file-string \"version\") \")\"))) (defbuild-script '(\"gen\"))"]]))
      (publish! "user" "1" [] files: [(module-file "main" "(import :macro/main) (def x (value))")
                                       (script "\"main\"")])
      (publish! "path" "1" []
                files: [(module-file "main" "(import (only-in :std/source this-source-file)) (def file (this-source-file))")
                        (script "\"main\"")])
      ;; git takes the file that reads the variable for a binary one
      (publish! "variable" "1" []
                files: [[".gitignore" . "gen.ss\n"]
                        [".gitattributes" . "build.ss -diff\n"]
                        ["build.ss" . "(import :std/build-script :std/misc/ports) (write-file-string \"gen.ss\" (string-append \"(export #t) (def value \" (getenv ; its name\n\t\"GXPKG_TEST_X\" \"0\") \")\")) (defbuild-script '(\"gen\"))"]])
      ;; gxpkg can't tell which variable this one reads, unless its gerbil.pkg does
      (def (publish-computed! version . options)
        (publish! "computed" version []
                  files: [[".gitignore" . "gen.ss\n"]
                          (cons "gerbil.pkg" (object->string ['package: 'computed options ...]))
                          ["build.ss" . "(import :std/build-script :std/misc/ports) (write-file-string \"gen.ss\" (string-append \"(export #t) (def value \" (getenv (string-append \"GXPKG_TEST_\" \"X\") \"0\") \")\")) (defbuild-script '(\"gen\"))"]]))

      ;; the program isn't linked with the modules of the last version
      (install "one" "prog@v1" "gen@v1" "macro@v1" "user" "path")
      (check (run-process [(test-path "bin/prog")]) => "1")
      (check (value "user/main" "x") => "1")
      (check (value "path/main" "file") => (path-expand "main.ss" (installed "path")))
      (install "one" "prog@v2" "gen@v2" "macro@v2" "user" "path")
      (check (run-process [(test-path "bin/prog")]) => "2")
      (check (value "gen/gen" "value") => "2")
      (check (value "user/main" "x") => "2")

      (new-project!)
      (let (output (install "two" "prog@v2" "gen@v2" "macro@v1" "user" "path"))
        (check (cached? output "prog") => #t)
        (check (cached? output "gen") => #t)
        ;; it uses a package that isn't in its depend:
        (check (cached? output "user") => #f)
        ;; it has its path
        (check (cached? output "path") => #f)
        (check (run-process [(test-path "bin/prog")]) => "2")
        (check (value "gen/gen" "value") => "2")
        (check (value "user/main" "x") => "1"))

      (setenv "GXPKG_TEST_X" "5")
      (install "three" "variable")
      (check (value "variable/gen" "value") => "5")
      (setenv "GXPKG_TEST_X")
      (install "three" "variable")
      (check (value "variable/gen" "value") => "0")

      (publish-computed! "1")
      (install "four" "computed")
      (new-project!)
      (check (cached? (install "four" "computed") "computed") => #f)
      (publish-computed! "2" 'cache: ["GXPKG_TEST_X"])
      (install "five" "computed")
      (new-project!)
      (check (cached? (install "five" "computed") "computed") => #t)
      (check (value "computed/gen" "value") => "0")
      (setenv "GXPKG_TEST_X" "5")
      (check (cached? (install "five" "computed") "computed") => #f)
      (setenv "GXPKG_TEST_X")
      (check (value "computed/gen" "value") => "5")
      (install "three" "variable")

      ;; damaged files in the cache
      (new-project!)
      (run-process ["sh" "-c" "for f in \"$1\"/*/files/lib/variable/gen.ssi; do : > \"$f\"; done"
                    "sh" (test-path "store/build")] coprocess: void)
      (check (cached? (install "three" "variable") "variable") => #f)
      (check (value "variable/gen" "value") => "0"))

    (test-case "a file called ~ is not the home directory"
      (def home (getenv "HOME"))
      (def file (test-path "home/file"))
      (def tilde (test-path "lib/~/file"))
      (create-directory* (test-path "home"))
      (write-file-string file "mine")
      (publish! "tilde" "1" []
                files: [["build.ss" . "(import :std/misc/process) (when (member \"compile\" (command-line)) (let (dir (string-append (getenv \"GERBIL_PATH\") \"/lib/~\")) (run-process [\"mkdir\" \"-p\" dir]) (run-process [\"touch\" (string-append dir \"/file\")])))"]])
      (def (install) (with-output-to-string (cut main "install" "-g" "locked.test/tilde")))
      (unwind-protect
        (begin
          (setenv "HOME" (test-path "home"))
          (install)
          (check (file-exists? tilde) => #t)
          (rm! (installed "tilde") (string-append (installed "tilde") ".built"))
          (check (and (string-contains (install) "... using cached build of locked.test/tilde") #t)
                 => #t)
          (main "uninstall" "-g" "locked.test/tilde")
          (check (file-exists? tilde) => #f)
          (check (read-file-string file) => "mine"))
        (begin
          ;; the cleanup must not find it
          (rm! (test-path "lib/~") (test-path "store/build"))
          (setenv "HOME" home))))
    (test-case "a build that leaves files in the source is not cached"
      (def dir (test-path "pkg/locked.test/leaver"))
      (publish! "leaver" "1" []
                files: [["build.ss" . "(call-with-output-file \"generated.so\" (cut display 1 <>))"]])
      (def (install) (with-output-to-string (cut main "install" "-g" "locked.test/leaver")))
      (install)
      (check (file-exists? (path-expand "generated.so" dir)) => #t)
      (rm! dir (string-append dir ".built"))
      (check (and (string-contains (install) "... build locked.test/leaver") #t) => #t)
      (check (file-exists? (path-expand "generated.so" dir)) => #t))))
