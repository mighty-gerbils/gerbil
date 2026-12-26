;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/error
        :std/misc/ports
        :std/io/tempfile
        ./lock)
(export lock-test)

(def commit-a (make-string 40 #\a))
(def commit-b (make-string 40 #\b))

(def lock-test
  (test-suite "gerbil.lock"
    (test-case "a lock reads back as it was written, sorted"
      (call-with-temporary-file-name "lock"
        (lambda (path)
          (check (read-lock path string?) => #f)
          (write-lock path ["b" "a@v1"] [["b" commit: commit-b] ["a" ref: "v1" commit: commit-a]])
          (def lock (read-lock path string?))
          (check (map car (pgetq packages: lock)) => ["a" "b"])
          (check (lock-current? lock ["a@v1" "b"]) => #t)
          (check (lock-current? lock ["a@v2" "b"]) => #f)
          (check (lock-current? lock ["a@v1"]) => #f)
          (check (lock-current? #f []) => #t)
          (check (lock-current? #f ["a"]) => #f)
          (check (lock-commit lock "a" "v1") => commit-a)
          (check (lock-commit lock "a" "v2") => #f)
          (check (lock-commit lock "b" #f) => commit-b)
          (check (lock-commit lock "c" #f) => #f))))
    (test-case "a lock without packages"
      (call-with-temporary-file-name "lock"
        (lambda (path)
          (write-lock path [] [])
          (check (lock-current? (read-lock path string?) []) => #t))))
    (test-case "bad locks are errors"
      (def (error-of text)
        (call-with-temporary-file-name "lock"
          (lambda (path)
            (write-file-string path text)
            (with-catch (lambda (e) (if (Error? e) (error-message e) e))
                        (lambda ()
                          (read-lock path (lambda (name) (equal? name "a")))
                          'ok)))))
      (def (packages . entries)
        (string-append "(lock-version: 1 depend: () packages: ("
                       (apply string-append
                         (map (lambda (entry)
                                (string-append "(\"" (car entry) "\" commit: \"" (cdr entry) "\")"))
                              entries))
                       "))"))
      (check (error-of (packages (cons "a" commit-a))) => 'ok)
      (check (error-of "") => "Invalid lock file")
      (check (error-of "hello") => "Invalid lock file")
      (check (error-of "(lock-version: 2 packages: ())") => "Lock file was written by a newer gxpkg")
      (check (error-of "(lock-version: 1 depend: (1) packages: ())") => "Invalid dependencies in lock file")
      (check (error-of (packages (cons "a" "--upload-pack=x"))) => "Invalid package in lock file")
      (check (error-of (packages (cons "../b" commit-a))) => "Invalid package in lock file")
      (check (error-of (packages (cons "a" commit-a) (cons "a" commit-b)))
             => "A package is more than once in the lock file"))))
