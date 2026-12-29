;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; The build cache: what a package builds, for each set of its inputs
(import :std/error
        (only-in :std/io/tempfile call-with-temporary-file-name)
        :std/misc/ports
        :std/string/misc
        :std/crypto/digest
        :std/misc/process
        :std/encoding/hex
        :std/text/rx
        ./store)
(export build-cache? build-key variables-read installed-key build-with-cache! forget-build! source-clean?)

;; A package is built from a clean copy of its commit, in a GERBIL_PATH of its own
;; that has only the packages in its depend:, and theirs. So the result can't
;; depend on what else the project has, or had before. What the build adds is the
;; entry in the cache. It is copied to projects, not linked: a build can then not
;; write to the cache, and a project still works where the store isn't there, as
;; in a container. A package that can't be built like this is built in the project,
;; and neither it nor what depends on it is cached.

;; Someone has to ask for the build cache, as gxpkg can't know everything that a
;; build uses: C libraries and headers, and other programs, aren't in the key.
;; Nothing in a package can turn it on.
(def (build-cache?)
  (equal? (getenv "GERBIL_PKG_BUILD_CACHE" #f) "1"))

;; What the output depends on, as far as gxpkg can tell.
;; dependencies is a list of [name . key]. variables is a list of the environment
;; variables that the build reads, or #f to look for them in the source.
;; #f if the package can't be cached.
(def (build-key name commit version dependencies source variables: (variables #f))
  (let (variables
        (and commit
             (andmap cdr dependencies)
             ;; libraries from elsewhere aren't in the key
             (string-empty? (getenv "GERBIL_LOADPATH" ""))
             ;; with debug information, the output has the path of the source
             (not (getenv "GERBIL_BUILD_DEBUG" #f))
             (or variables (source-variables name source))))
    (and variables
         (hex-encode
          (sha256
           (string->utf8
            (object->string
             [3 name commit version
                (list-sort (lambda (a b) (string<? (car a) (car b))) dependencies)
                (force +toolchain+)
                (map (lambda (name) (cons name (getenv name #f)))
                     (append +build-variables+ (list-sort string<? variables)))])))))))

;; The environment variables that a package reads. Those of a program are among
;; them, which does no harm. #f, with a warning, if the source reads one whose name
;; isn't there as a string, as then nothing says when its build can be used again.
(def (source-variables name source)
  (def (give-up reason)
    (displayln/err "*** WARNING " name " is not cached: " reason)
    #f)
  ;; -a, as .gitattributes can call any file binary
  (def files
    (grep ["git" "grep" "-lazE" (string-join +environment-readers+ #\|) "HEAD" "--" "." ":!*.md"]
          source))
  (let loop ((files (if files (string-split files #\nul) 'failed)) (variables []))
    (match files
      (["" . files] (loop files variables))
      ([file . files]
       ;; it is HEAD:file
       (let* ((file (substring file 5 (string-length file)))
              (found (with-catch
                      (lambda (_) #f)
                      (lambda () (variables-read file (read-file-string (path-below source file)))))))
         (cond
          (found (loop files (append found variables)))
          (else
           (give-up (string-append file " reads environment variables that gxpkg can't tell;"
                                   " list them in cache: in its gerbil.pkg"))))))
      ('failed (give-up "git grep failed in its source"))
      (else
       (foldl (lambda (name names)
                ;; the first ones differ for each project, or not at all in a build
                (if (or (member name '("GERBIL_PATH" "GERBIL_LOADPATH" "GERBIL_BUILD_CORES"))
                        (member name names))
                  names
                  (cons name names)))
              [] variables)))))

;; What a grep prints, or #f if it failed. Finding nothing isn't a failure.
(def (grep command directory)
  (let* ((status 0)
         (found (run-process command directory: directory
                             check-status: (lambda (result _) (set! status result)))))
    ;; the exit status is in the high byte
    (and (memv status '(0 256)) found)))

;; get-environment-variables never has a name.
(def +environment-readers+
  '("getenv" "get-environment-variable" "get-environment-variables" "os-environ"))

;; The names in all (getenv "NAME") of a file. #f if it uses getenv in another way.
(def (variables-read file text)
  (def forms
    (and (member (path-extension file) '(".ss" ".scm" ".sld" ".ssi" ".pkg"))
         ;; the reader can make circular lists
         (not (string-contains text "#0="))
         ;; the file can be in another language
         (with-catch (lambda (_) #f) (cut call-with-input-string text read-all))))
  (if forms
    (variables-in-forms forms)
    (variables-in-text text)))

;; Comments aren't in the forms. A string can be code that the build writes.
(def (variables-in-forms forms)
  (def (reader? form)
    (and (symbol? form)
         (member (string-trim-prefix "##" (symbol->string form)) +environment-readers+)))
  (def (code? text)
    (ormap (lambda (reader)
             (or (string-contains text (string-append "(" reader))
                 (string-contains text (string-append "(##" reader))))
           +environment-readers+))
  (let/cc return
    (def names [])
    (def (walk form)
      (match form
        ([(? reader?) (? string? name) . rest]
         (set! names (cons name names))
         (walk-all rest))
        ([_ . _] (walk-all form))
        ((? vector?) (vector-for-each walk form))
        ((? string?) (when (code? form) (return #f)))
        (else (when (reader? form) (return #f)))))
    (def (walk-all forms)
      (match forms
        ([form . rest] (walk form) (walk-all rest))
        ([] (void))
        (else (walk forms))))
    (walk-all forms)
    names))

;; For C code, and what the reader can't read: only what looks like a call counts.
(def (variables-in-text text)
  (def end (string-length text))
  (def (char-at i) (and (< -1 i end) (string-ref text i)))
  (def (word? char)
    (and char (or (char-alphabetic? char) (char-numeric? char) (memv char '(#\_ #\-))) #t))
  (def (skip-space i)
    (let (char (char-at i))
      (cond
       ((not char) end)
       ((char-whitespace? char) (skip-space (+ i 1)))
       ((eqv? char #\;) (skip-space (or (string-index text #\newline i) end)))
       (else i))))
  (def (name-after i)
    (let* ((i (skip-space i))
           (i (if (eqv? (char-at i) #\() (skip-space (+ i 1)) i))
           (close (and (eqv? (char-at i) #\") (string-index text #\" (+ i 1))))
           (name (and close (substring text (+ i 1) close))))
      (and name (not (string-index name #\\)) name)))
  (def (call? start after)
    (let (before (let loop ((i (- start 1))) (if (eqv? (char-at i) #\#) (loop (- i 1)) i)))
      (and (not (word? (char-at before)))
           (not (word? (char-at after)))
           (or (eqv? (char-at before) #\()
               (eqv? (char-at (skip-space after)) #\()))))
  (def (names-after reader)
    (let loop ((start 0) (names []))
      (let (found (string-contains text reader start))
        (if found
          (let (after (+ found (string-length reader)))
            (if (call? found after)
              (let (name (name-after after))
                (and name (loop after (cons name names))))
              (loop after names)))
          names))))
  (let (names (map names-after +environment-readers+))
    (and (andmap values names) (apply append names))))

(def +build-variables+
  '("GERBIL_BUILD_RELEASE" "GERBIL_BUILD_OPTIMIZED"
    "GERBIL_BUILD_NO_FAST_CALL" "GERBIL_BUILD_PREFIX"
    "GERBIL_GSC" "GERBIL_GXC" "GERBIL_GCC" "GERBIL_AR"
    "CC" "CFLAGS" "CPPFLAGS" "LDFLAGS" "CPATH" "C_INCLUDE_PATH" "CPLUS_INCLUDE_PATH"
    "LIBRARY_PATH" "COMPILER_PATH" "SDKROOT" "MACOSX_DEPLOYMENT_TARGET"
    "PKG_CONFIG_PATH" "PKG_CONFIG_LIBDIR"))

(def +toolchain+
  (delay
    (let (home (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
      [gerbil-system-manifest (system-stamp) (system-type) (configure-command-string) home
       (map (lambda (cc) (command-line-of [cc "--version"]))
            [(getenv "GERBIL_GCC" "gcc") (gambit-c-compiler)])
       ;; A Gerbil under development changes without a new version.
       (if (rx-match? (compile-rx "^v[0-9]+([.][0-9]+)*$") (gerbil-version-string))
         #f
         (newest-file (path-expand "lib" home)))])))

;; The C compiler that Gambit was configured with.
(def (gambit-c-compiler)
  (with-catch
   (lambda (_) "cc")
   (lambda ()
     (let (line (find (cut string-prefix? "C_COMPILER=\"" <>)
                      (string-split (read-file-string (path-expand "~~bin/gambuild-C")) #\newline)))
       ;; without options, as in "gcc -m64"
       (car (string-split (cadr (string-split line #\")) #\space))))))

(def (command-line-of command)
  (with-catch
   (lambda (_) #f)
   (lambda () (run-process command stderr-redirection: #t coprocess: read-line))))

(def (newest-file dir)
  (foldl (lambda (file newest) (max newest (file-time (path-below dir file))))
         0 (files-below dir)))

(def (file-time path)
  (time->seconds (file-info-last-modification-time (file-info path #f))))

;; The path of a file that is in a directory. path-expand would take a file
;; called ~ for the home directory.
(def (path-below dir file)
  (string-append dir "/" file))

;; The files below a directory, relative to it. It doesn't follow links.
(def (files-below dir)
  (let walk ((prefix "") (files []))
    (foldl (lambda (name files)
             (let* ((file (string-append prefix name))
                    (type (file-info-type (file-info (path-below dir file) #f))))
               (if (eq? type 'directory)
                 (walk (string-append file "/") files)
                 (cons file files))))
           files
           (directory-files [path: (path-below dir prefix) ignore-hidden: 'dot-and-dot-dot]))))

;; Is the source just the commit? manifest.ss is written by gxpkg. What git
;; ignores doesn't matter, as the build has a copy without it.
(def (source-clean? dir)
  (null? (source-changes dir)))

(def (source-changes dir . options)
  (filter (lambda (line)
            (not (or (string-empty? line)
                     (equal? (substring line 3 (string-length line)) "manifest.ss"))))
          (string-split
           (run-process ["git" "--no-optional-locks" "status" "--porcelain"
                         "--untracked-files=all" options ...]
                        directory: dir)
           #\newline)))

;; Make target have what the package builds, whose key is key and whose source is
;; the commit checked out in source. record is a file about what this put in target
;; before. dependencies is a list of [name source record], for all of them.
;; (build source path) runs the build script, with path as GERBIL_PATH.
;; Returns 'current, 'cached or 'built.
(def (build-with-cache! key: key name: name source: source target: target record: record
                        dependencies: dependencies build: build)
  (def (build-in-target!)
    (forget-build! record target)
    (build source target)
    'built)

  (def (build-here! entry)
    (let (work (temporary-path entry))
      (create-directory* work)
      (unwind-protect
        (cond
         ((build-entry! (path-strip-trailing-directory-separator (path-normalize work)) name source target dependencies build)
          (install! key (path-below work "entry") target record)
          (with-catch
           ;; not enough space, or the like
           (lambda (_) (void))
           (cut replace-directory! (path-below work "entry") entry))
          'built)
         (else
          (let (result (build-in-target!))
            ;; don't try it each time
            (write-file-string (string-append entry ".uncached") "")
            result)))
        (remove-directory! work))))

  (cond
   ((not key) (build-in-target!))
   ((equal? (installed-key record target) key) 'current)
   (else
    (let* ((directory (path-expand "build" (store-directory)))
           (entry (path-below directory key))
           (uncached? (cut file-exists? (string-append entry ".uncached")))
           (install? (lambda ()
                       (and (valid-entry? entry)
                            (begin (install! key entry target record) #t)))))
      (cond
       ((uncached?) (build-in-target!))
       ;; Taking an entry also needs the lock, as another process can replace a
       ;; damaged one. So a store that is only readable isn't used.
       ((not (writable-directory? directory)) (build-in-target!))
       (else
        (with-file-lock entry
          (lambda ()
            (cond
             ((install?) 'cached)
             ((uncached?) (build-in-target!))
             (else
              (remove-temporary! entry)
              (build-here! entry)))))))))))

(def (remove-directory! dir)
  (when (file-exists? dir)
    (run-process ["rm" "-rf" dir] coprocess: void)))

(def (replace-directory! from to)
  (remove-directory! to)
  (rename-file from to))

;; Build a package in the directory work, and make work/entry of the result.
;; #f if that isn't possible, or if the result can only be used in this project.
(def (build-entry! work name source target dependencies build)
  (def home (path-below work "home"))
  (def copy (path-below home (string-append "pkg/" name)))
  (def (give-up reason)
    (displayln/err "*** WARNING " name " is not cached: " reason)
    #f)
  (create-directory* (path-below home "lib/static"))
  (create-directory* (path-below home "bin"))
  (copy-source! source copy)
  (for-each (match <>
              ([name source record]
               (let (link (path-below home (string-append "pkg/" name)))
                 (create-directory* (path-directory link))
                 (create-symbolic-link source link))))
            dependencies)
  (copy-files! (apply append (map (match <> ([_ _ record] (record-files record))) dependencies))
               target home work)
  (let (before (file-stamps home))
    (cond
     ((not (with-catch (lambda (e) (display-exception e (current-error-port)) #f)
                       (lambda () (build copy home) #t)))
      (give-up "it can't be built with only the packages in its depend:"))
     ((pair? (filter (lambda (line)
                       (not (and (string-prefix? "!! " line) (equal? (path-extension line) ".ss"))))
                     (source-changes copy "--ignored")))
      (give-up "it leaves files in its source directory"))
     ((mentions? [(path-below home "lib") (path-below home "bin")] [home target])
      (give-up "it has the path of the directory that it was built in"))
     (else
      (remove-intermediate-files! home)
      (let* ((after (file-stamps home))
             (new (filter (lambda (file) (not (hash-get before file))) (hash-keys after))))
        (cond
         ((find (lambda (file) (not (equal? (hash-get after file) (hash-get before file))))
                (hash-keys before))
          => (lambda (file) (give-up (string-append "it changes " file " of another package"))))
         (else
          (make-entry! (list-sort string<? new) home (path-below work "entry"))
          #t)))))))

;; The files of the commit, without what other builds have left there. It uses the
;; git repository of the source, for build scripts that ask for the version.
(def (copy-source! source copy)
  (create-directory* copy)
  (git-run source "checkout-index" "--all" (string-append "--prefix=" copy "/"))
  (write-file-string (path-below copy ".git") (string-append "gitdir: " source "/.git\n"))
  (let (manifest (path-below source "manifest.ss"))
    (when (file-exists? manifest)
      (run-process ["cp" manifest (path-below copy "manifest.ss")] coprocess: void))))

;; Copy files with their times from one directory to another. A command line has a
;; limited length, so their names are in a file.
(def (copy-files! files from to work)
  (unless (null? files)
    (let ((names (path-below work "names"))
          (archive (path-below work "files.tar")))
      (call-with-output-file names
        (lambda (port)
          (for-each (lambda (file) (display "./" port) (display file port) (newline port)) files)))
      (run-process ["tar" "-C" from "-cf" archive "-T" names] coprocess: void)
      (run-process ["tar" "-C" to "-xpf" archive] coprocess: void)
      (delete-file archive))))

;; The size and time of the files in a GERBIL_PATH. The sources and the locks of
;; std/make aren't what a package installs.
(def (file-stamps home)
  (let (stamps (make-hash-table))
    (for-each (lambda (file)
                (unless (or (string-prefix? "pkg/" file)
                            (string-prefix? "lib/.make/" file)
                            (equal? (path-extension file) ".lock"))
                  (let (info (file-info (path-below home file) #f))
                    (hash-put! stamps file
                               [(file-info-size info)
                                (time->seconds (file-info-last-modification-time info))]))))
              (files-below home))
    stamps))

;; The C code and objects from linking executables, which are also made for the
;; modules of the dependencies. Any other C file is there on purpose.
(def (remove-intermediate-files! home)
  (let (static (path-below home "lib/static"))
    (for-each (lambda (file)
                (when (member (path-extension file) '(".c" ".o"))
                  (let* ((base (path-below static (path-strip-extension file)))
                         (base_ (string-trim-suffix "_" base)))
                    (when (or (file-exists? (string-append base ".scm"))
                              (file-exists? (string-append base_ ".scm")))
                      (delete-file (path-below static file))))))
              (files-below static))))

;; Does some file below the directories have one of these paths in it? Code in C
;; can have strings in another form, but its Scheme code is there as well.
(def (mentions? dirs paths)
  (let (found (grep ["grep" "-rlF" (apply append (map (lambda (path) ["-e" path]) paths)) ... dirs ...]
                    "/"))
    ;; if it failed, there can be one
    (not (equal? found ""))))

;; An entry has the directory files, and an index with their sizes and hashes.
(def (make-entry! files home entry)
  (def (index-of file)
    [file (file-hash (path-below entry (string-append "files/" file)))])
  (create-directory* (path-below entry "files"))
  (for-each (lambda (file)
              (let (path (path-below entry (string-append "files/" file)))
                (create-directory* (path-directory path))
                (rename-file (path-below home file) path)))
            files)
  (call-with-output-file (path-below entry "index")
    (cut write (map index-of files) <>)))

(def (file-hash path)
  (if (eq? (file-info-type (file-info path #f)) 'symbolic-link)
    'link
    (hex-encode (sha256 (read-file-u8vector path)))))

;; Files can be damaged, as after a power cut, or by a tool that copies the store.
(def (valid-entry? entry)
  (and (file-exists? entry)
       (with-catch
        (lambda (_) #f)
        (lambda ()
          (andmap (match <>
                    ([file hash]
                     (equal? (file-hash (path-below entry (string-append "files/" file))) hash)))
                  (entry-index entry))))))

(def (entry-index entry)
  (call-with-input-file (path-below entry "index") read))

;; A record is (key: key time: time files: (file ...)). All files get the time of
;; the copy, and the same one. They are then newer than what was compiled against
;; another version, which has to be built again, and the loader doesn't take a
;; library's .scm for newer than its .o1.
(def (install! key entry target record)
  (let* ((files (map car (entry-index entry)))
         (paths (map (cut path-below target <>) files)))
    (forget-build! record target)
    (for-each delete-file (superseding-files files target))
    (for-each (lambda (path) (when (file-exists? path) (delete-file path))) paths)
    (run-process ["cp" "-RP" (path-below entry "files/.") target] coprocess: void)
    ;; next to the packages, where other files can be someone's own
    (call-with-temporary-file-name (string-append (path-expand record) ".")
      (lambda (new-record)
        (call-with-output-file [path: new-record create: #t] void)
        ;; a command line has a limited length
        (let loop ((rest paths) (n 0) (batch []))
          (cond
           ((and (pair? rest) (< n 500))
            (loop (cdr rest) (+ n 1) (cons (car rest) batch)))
           ((pair? batch)
            (run-process ["touch" "-h" "-r" new-record batch ...] coprocess: void)
            (loop rest 0 []))))
        (let (time (file-time new-record))
          (call-with-output-file [path: new-record truncate: #t]
            (cut write [key: key time: time files: files] <>)))
        (rename-file new-record record)))))

;; What is in target beside the files of a build, but isn't of it, and is used in
;; their place or with them. The loader takes the .oN with the greatest N, or a .scm
;; that is newer. The compiler reads the .ssxi beside an .ssi, and the linker takes
;; the options in the .ldd beside a .scm.
(def (superseding-files files target)
  (def ours (make-hash-table))
  (def (objects base)
    ;; the .o1 can be gone already, or not be there yet
    (let loop ((n 2) (paths [(string-append base ".o1")]))
      (let (path (string-append base ".o" (number->string n)))
        (if (file-exists? path)
          (loop (+ n 1) (cons path paths))
          paths))))
  (def (beside path)
    (let (base (path-strip-extension path))
      (case (path-extension path)
        ((".o1") (cons (string-append base ".scm") (objects base)))
        ((".scm") (cons (string-append base ".ldd") (objects base)))
        ((".ssi") [(string-append base ".ssxi")])
        (else []))))
  (let (paths (map (cut path-below target <>) files))
    (for-each (cut hash-put! ours <> #t) paths)
    (hash-keys
     (list->hash-table
      (map (cut cons <> #t)
           (filter (lambda (path) (and (not (hash-get ours path)) (file-exists? path)))
                   (apply append (map beside paths))))))))

(def (read-record record)
  (and (file-exists? record)
       (match (with-catch (lambda (_) #f) (cut call-with-input-file record read))
         ([key: key time: time files: (? list? files)] [key time files])
         (else #f))))

(def (record-files record)
  (match (read-record record)
    ([_ _ files] files)
    (else [])))

(def (unchanged? path time)
  (and (file-exists? path #f) (= (file-time path) time)))

;; The key of what is installed, or #f if that isn't from the cache or has changed.
(def (installed-key record target)
  (match (read-record record)
    ([key time files]
     (and (andmap (lambda (file) (unchanged? (path-below target file) time)) files)
          (null? (superseding-files files target))
          key))
    (else #f)))

;; Remove what was installed, except for what something else has written since.
(def (forget-build! record target)
  (match (read-record record)
    ([_ time files]
     (for-each (lambda (file)
                 (let (path (path-below target file))
                   (when (unchanged? path time) (delete-file path))))
               files)
     (delete-file record))
    (else (when (file-exists? record) (delete-file record)))))

(def (displayln/err . args)
  (parameterize ((current-output-port (current-error-port)))
    (apply displayln args)))
