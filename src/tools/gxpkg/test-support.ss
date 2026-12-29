;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Git repositories and packages for the gxpkg tests
(import :std/error
        :std/misc/ports
        :std/misc/process
        :std/io/tempfile
        :std/iter)
(export #t)

;; A package root and a store of its own, so that nothing here touches ~/.gerbil.
;; The temporary directory of macOS is a symbolic link.
(def test-directory
  (let (path (make-temporary-file-name "gerbil-gxpkg-git-test-"))
    (path-expand (path-strip-directory path) (path-normalize (path-directory path)))))
(def (test-path name) (path-expand name test-directory))

(def saved-environment [])

;; for a gxpkg in a process of its own; setup-packages! clears it
(def gxpkg-loadpath (getenv "GERBIL_LOADPATH" ""))

(def (setup-packages!)
  (create-directory* test-directory)
  ;; Redirect the test repositories to disk only for this suite.
  (let (settings [["GERBIL_PATH" . test-directory]
                  (cons "GERBIL_PKG_STORE" (test-path "store"))
                  ["GERBIL_LOADPATH" . ""]
                  ["GIT_CONFIG_COUNT" . "1"]
                  (cons "GIT_CONFIG_KEY_0" (string-append "url." (test-path "repos/") ".insteadOf"))
                  ["GIT_CONFIG_VALUE_0" . "https://locked.test/"]
                  ["GIT_AUTHOR_NAME" . "test"] ["GIT_AUTHOR_EMAIL" . "test@locked.test"]
                  ["GIT_COMMITTER_NAME" . "test"] ["GIT_COMMITTER_EMAIL" . "test@locked.test"]])
    (set! saved-environment
          (map (lambda (key) (cons key (getenv key #f)))
               ["PATH" "GERBIL_HOME" "GERBIL_BUILD_PREFIX" (map car settings) ...]))
    (for-each (lambda (setting) (setenv (car setting) (cdr setting))) settings)
    ;; In a build tree, gxi and gxc don't look in GERBIL_PATH. Let them use it as
    ;; an installed Gerbil.
    (let (prefix (getenv "GERBIL_BUILD_PREFIX" #f))
      (when prefix
        (setenv "GERBIL_HOME" prefix)
        (setenv "GERBIL_BUILD_PREFIX")))))

(def (cleanup-packages!)
  (for-each (lambda (setting)
              (if (cdr setting)
                (setenv (car setting) (cdr setting))
                (setenv (car setting))))
            saved-environment)
  (clear-temporary-file! test-directory))

(def (git dir . args)
  (run-process ["git" args ...] directory: dir coprocess: read-line))

(def (repository name) (test-path (string-append "repos/" name ".git")))
(def (installed name) (test-path (string-append "pkg/locked.test/" name)))

;; Commit a version of a package, whose build adds its name to the file built.
;; manifest.ss is in git, as some packages have it.
(def (publish! name version deps (tag #f) files: (files []))
  (let (dir (repository name))
    (unless (file-exists? dir)
      (create-directory* dir)
      (git dir "init" "-q" "-b" "main"))
    (call-with-output-file [path: (path-expand "gerbil.pkg" dir) truncate: #t create: 'maybe]
      (cut write [package: (string->symbol name) depend: deps] <>))
    (write-file-string (path-expand "version" dir) version)
    (write-file-string (path-expand "manifest.ss" dir) version)
    (write-file-string (path-expand "build.ss" dir)
      (string-append
       "(call-with-output-file [path: (path-expand \"built\" (getenv \"GERBIL_PATH\")) append: #t]"
       " (lambda (port) (display \"" name " \" port)))"))
    (for ([file . text] files)
      (write-file-string (path-expand file dir) text))
    (git dir "add" ".")
    (git dir "commit" "-q" "-m" version)
    (when tag (git dir "tag" tag))
    (git dir "rev-parse" "HEAD")))

(def (installed-version name)
  (read-file-string (path-expand "version" (installed name))))

(def (failure thunk)
  (with-catch (lambda (e) (if (Error? e) (error-message e) e))
              (lambda () (thunk) 'ok)))
