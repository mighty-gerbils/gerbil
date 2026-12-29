;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; gxpkg dlx: run a program of a package that isn't in the project
(import :std/misc/process
        :std/misc/ports
        ./store)
(export run-package-program find-program exit-code)

;; How long to use what is there without looking for something newer, in seconds.
(def +max-age+ (* 24 60 60))

;; Run a program of a package in the directory of the caller and with its environment,
;; a list of (name . value), and return its exit status. The package is the dependency
;; of a project of its own in the store. Its programs contain the modules that they need.
(def (run-package-program spec name args program update? caller-environment)
  (let* ((project (project-directory spec))
         (path (with-file-lock project
                 (lambda ()
                   (prepare-project! project spec name update?)
                   (path-expand (find-program (own-programs project) name program)
                                (programs-directory project)))))
         (status 0))
    (run-process (cons path args)
                 environment: (map environment-setting caller-environment)
                 stdin-redirection: #f stdout-redirection: #f stderr-redirection: #f
                 check-status: (lambda (result _) (set! status result)))
    (exit-code status)))

(def (environment-setting setting)
  (string-append (car setting) "=" (cdr setting)))

;; As a shell has it: 128 and the signal for a program that was killed.
(def (exit-code status)
  (let (signal (bitwise-and status 127))
    (if (zero? signal)
      (quotient status 256)
      (+ 128 signal))))

;; What another version of Gerbil has built is of no use to this one.
(def (project-directory spec)
  (let (dir (path-expand "dlx" (store-directory)))
    (create-directory* dir)
    (path-expand (escape-name (string-append spec " " (gerbil-version-string))) dir)))

(def (prepare-project! project spec name update?)
  (let (ready (path-expand "ready" project))
    (when (or update? (not (recent? ready)))
      ;; if this fails, the next one starts here again
      (when (file-exists? ready) (delete-file ready))
      (create-directory* (path-expand ".gerbil" project))
      (call-with-output-file [path: (path-expand "gerbil.pkg" project) create: 'maybe truncate: #t]
        (cut write [package: 'dlx depend: [spec]] <>))
      (gxpkg! project "deps" "update")
      (let (lock (read-file-string (path-expand "gerbil.lock" project)))
        ;; the same commits, and nothing has replaced a program of the package
        (unless (match (recorded-programs project)
                  ([built . programs]
                   (let (there (program-files project))
                     (and (equal? built lock) (andmap (cut member <> there) programs))))
                  (else #f))
          (record-programs! project lock (build-programs! project name))))
      (call-with-output-file [path: ready create: 'maybe truncate: #t] void))))

;; Where an install puts programs. They stay there, as they can use what is next to them.
(def (programs-directory project)
  (path-expand ".gerbil/bin" project))

;; The files there, each a list of its name, inode, size and time.
(def (program-files project)
  (let (bin (programs-directory project))
    (map (lambda (name)
           ;; of a link itself
           (let (info (file-info (path-expand name bin) #f))
             [name (file-info-inode info)
                   (file-info-size info)
                   (time->seconds (file-info-last-modification-time info))]))
         (if (file-exists? bin) (directory-files bin) []))))

;; The lock that the programs were built with, and the files of the package itself.
(def (recorded-programs project)
  (let (record (path-expand "programs" project))
    (and (file-exists? record) (call-with-input-file record read))))

(def (record-programs! project lock programs)
  (let* ((record (path-expand "programs" project))
         (new (string-append record ".new")))
    (call-with-output-file [path: new create: 'maybe truncate: #t]
      (cut write (cons lock programs) <>))
    (rename-file new record)))

(def (own-programs project)
  (map car (cdr (recorded-programs project))))

;; Build the package again, and return the files that this makes. The directory also has
;; the programs of its dependencies, which can have the same names, and those of older
;; versions. The build can need them, so it gets old copies: a program with the name of
;; one is then made again, not taken as up to date.
(def (build-programs! project name)
  (let ((bin (programs-directory project))
        (others (path-expand "others" project)))
    (remove! others)
    (create-directory* bin)
    (rename-file bin others)
    (run-process ["cp" "-R" others bin] coprocess: void)
    (unless (null? (directory-files bin))
      (run-process ["touch" "-h" "-t" "200001010000"
                    (map (cut path-expand <> bin) (directory-files bin)) ...]
                   coprocess: void))
    (let (before (program-files project))
      (gxpkg! project "build" name)
      (let* ((after (program-files project))
             (programs (filter (lambda (file) (not (member file before))) after)))
        ;; put back what it didn't make
        (for-each (lambda (file)
                    (when (member file before)
                      (let (path (path-expand (car file) bin))
                        (remove! path)
                        (rename-file (path-expand (car file) others) path))))
                  after)
        (remove! others)
        programs))))

(def (remove! path)
  (run-process ["rm" "-rf" path] coprocess: void))

(def (recent? path)
  (and (file-exists? path)
       (let (age (- (time->seconds (current-time))
                    (time->seconds (file-info-last-modification-time (file-info path)))))
         (< -1 age +max-age+))))

;; In a process of its own: the package directory of this one can be in use, and
;; what the builds print must not end up in the output of the program.
(def (gxpkg! project . args)
  (let ((status 0)
        (settings [(cons "GERBIL_PATH" (path-expand ".gerbil" project))
                   ;; a relative one is another directory there
                   (cons "GERBIL_PKG_STORE" (path-normalize (store-directory)))]))
    (run-process ["sh" "-c" "exec \"$@\" >&2" "sh"
                  (path-expand "bin/gxpkg" (gerbil-home)) args ...]
                 directory: project
                 environment: (map environment-setting
                                   (append settings
                                           (filter (lambda (setting) (not (assoc (car setting) settings)))
                                                   (get-environment-variables))))
                 stdout-redirection: #f
                 check-status: (lambda (result _) (set! status result)))
    ;; it has said why
    (unless (zero? status) (exit 1))))

;; The program to run, of those of the package: the one that is asked for, or that has
;; the name of the package, or the only one.
(def (find-program programs name program)
  (let* ((all (list-sort string<? programs))
         (choice (or program (path-strip-directory name))))
    (cond
     ((member choice all) choice)
     (program (error "The package has no such program" program all))
     (else
      (match all
        ([one] one)
        ([] (error "The package has no programs" name))
        (else (error "The package has several programs; choose one with -c" all)))))))
