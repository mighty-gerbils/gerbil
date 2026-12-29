;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; (import (c "zlib.h" link: "-lz")): the names of a C header
;;;
;;; The build of std expands its modules before any of them is compiled, in the interpreter, which has no C. So nothing that is
;;; imported here for-syntax can have C, and :std/os/flock can't be used.
(import (for-syntax :gerbil/expander
                    :std/error
                    (only-in :std/list/list append-map filter-map)
                    (only-in :std/misc/process run-process)
                    ./hash
                    ./header
                    ./ffi)
        (only-in :std/ffi C-include)
        (only-in :std/ffi/pointer def-C-fun def-C-variable def-C-values def-C-struct/pointer))
(export c def-C-header)

(begin-syntax
  ;; has to change with the code in header.ss, ffi.ss and :std/ffi/pointer
  (def generator-version "25")

  ;; calls `make` with the headers, and with what is in the options
  (def (with-header-arguments stx make)
    (unless (eq? (current-compilation-target) 'C)
      (raise-syntax-error #f "a C header can only be imported for the C target" stx (current-compilation-target)))
    (syntax-case stx ()
      ((_ arg ...)
       (let ((values headers options) (parse-arguments stx (syntax->datum #'(arg ...))))
         (let* ((packages (option-list stx options pkg-config:))
                (flags (with-directories stx (append (option-list stx options flags:) (pkg-config stx packages "--cflags"))))
                (link (with-directories stx (append (option-list stx options link:) (pkg-config stx packages "--libs"))))
                (more (match (pgetq include: options [])
                        (#t #t)
                        ((? string? name) [(header-name stx name)])
                        ((? (lambda (more) (and (list? more) (andmap string? more))) names) (map (cut header-name stx <>) names))
                        (else (raise-syntax-error #f "Bad syntax; include: has names of headers, or #t" stx))))
                (headers (map (cut header-name stx <>) headers))
                (only (pgetq only: options)))
           (unless (or (not only) (and (pair? only) (list? only) (andmap symbol? only)))
             (raise-syntax-error #f "Bad syntax; only: has a list of names" stx only))
           (with-catch
            (lambda (e)
              (raise-syntax-error #f (if (Error? e) (Error-message e) (call-with-output-string "" (cut display-exception e <>))) stx))
            (lambda ()
              (make headers flags link more only))))))))

  ;; as preprocess-with, and the build compiles the module again when one of the files changes
  (def (read-headers more headers flags)
    (let ((values text headers roots) (preprocess-with more headers flags))
      (for-each core-add-input-file! (filter (lambda (file) (not (string-prefix? "<" file))) (text-files text)))
      (values text headers roots)))

  (def (import-header stx)
    (datum->syntax (stx-car stx) (with-header-arguments stx binding-module)))

  ;; the names are those of the user, and the forms are the ones that this module imports
  (def (header-definitions stx)
    (def (form->syntax form)
      (with-syntax ((head (case (car form)
                            ((def-C-fun) #'def-C-fun)
                            ((def-C-variable) #'def-C-variable)
                            ((def-C-values) #'def-C-values)
                            ((def-C-struct/pointer) #'def-C-struct/pointer)
                            ((defalias) #'defalias)))
                    (rest (datum->syntax (stx-car stx) (cdr form))))
        #'(head . rest)))
    (with-header-arguments stx
      (lambda (headers flags link more only)
        (unless only
          (raise-syntax-error #f "Bad syntax; only: with the names to define is needed here" stx))
        (let* (((values text headers roots) (read-headers more headers flags))
               (bindings (only-bindings (read-bindings text headers flags roots [gambit-header]) only))
               (missing (missing-names bindings headers flags [link ... "-lm"])))
          (with-syntax (((header ...) headers)
                        ((form ...) (map form->syntax (binding-forms bindings missing))))
            #'(begin (C-include header ...) form ...))))))

  ;; strings, and then options
  (def (parse-arguments stx args)
    (let loop ((rest args) (headers []))
      (match rest
        ([(? string? header) . rest] (loop rest [header . headers]))
        (else
         (when (null? headers)
           (raise-syntax-error #f "Bad syntax; expected the name of a header, as in (c \"zlib.h\")" stx))
         (let check ((options rest))
           (match options
             ([] #t)
             ([key value . options]
              (if (memq key '(link: flags: include: only: pkg-config:)) (check options) (bad-options stx)))
             (else (bad-options stx))))
         (values (reverse headers) rest)))))

  (def (bad-options stx)
    (raise-syntax-error #f "Bad syntax; the options are link:, flags:, include:, only: and pkg-config:" stx))

  ;; a string with words as for a shell, or a list of strings that are taken as they are
  (def (option-list stx options key)
    (let (value (pgetq key options []))
      (cond
       ((string? value) (shell-words value))
       ((and (list? value) (andmap string? value)) value)
       (else (raise-syntax-error #f "Bad syntax; this option is a string or a list of strings" stx key)))))

  (def (shell-words str)
    (def (finish word words) (if word [(list->string (reverse word)) . words] words))
    (let loop ((rest (string->list str)) (quote-char #f) (word #f) (words []))
      (match rest
        ([] (reverse (finish word words)))
        ([c . rest]
         (cond
          ((and quote-char (eqv? c quote-char)) (loop rest #f (or word []) words))
          ((and (eqv? c #\\) (not (eqv? quote-char #\')) (pair? rest))
           (loop (cdr rest) quote-char (cons (car rest) (or word [])) words))
          (quote-char (loop rest quote-char [c . word] words))
          ((memv c '(#\' #\")) (loop rest c (or word []) words))
          ((char-whitespace? c) (loop rest #f #f (finish word words)))
          (else (loop rest #f (cons c (or word [])) words)))))))

  ;; A directory in an option is relative to the source, as a header is, or else to the current directory. The C compiler
  ;; runs in several places, so it gets the whole path.
  (def (with-directories stx words)
    (def (absolute dir)
      (let (local (core-resolve-path dir (stx-source stx)))
        (path-expand (if (file-exists? local) local dir))))
    (let loop ((rest words) (r []))
      (match rest
        ([] (reverse r))
        ([(? (cut member <> '("-I" "-L" "-isystem" "-iquote" "-idirafter")) option) dir . rest]
         (loop rest (if (member option '("-I" "-L"))
                      [(string-append option (absolute dir)) . r]
                      [(absolute dir) option . r])))
        ([word . rest]
         (loop rest
               [(if (or (string-prefix? "-I" word) (string-prefix? "-L" word))
                  (string-append (substring word 0 2) (absolute (substring word 2 (string-length word))))
                  word)
                . r])))))

  (def (pkg-config stx packages what)
    (if (null? packages)
      []
      (let (text (with-catch
                  (lambda (e) (raise-syntax-error #f "pkg-config doesn't know this" stx packages))
                  (lambda () (run-process ["pkg-config" what packages ...]))))
        (shell-words text))))

  ;; As in C, "foo.h" is a file next to this one if there is one, and a header of the system otherwise
  (def (header-name stx name)
    (let (local (core-resolve-path name (stx-source stx)))
      (if (file-exists? local)
        (string-append "\"" (path-normalize local) "\"")
        (string-append "<" name ">"))))

  (def (binding-module headers flags link more only)
    (let* ((name (module-name (car headers)))
           ((values text headers roots) (read-headers more headers flags))
           (hash (module-hash text headers flags link roots only))
           (root (path-expand "lib" (gerbil-path)))
           (package (string-append "c-import/" hash)))
      (unless (complete? root package name)
        (build-module root package name text headers flags link roots only))
      (unless (member root (load-path)) (add-load-path! root))
      (core-add-provided-files! root
        (map car (call-with-input-file (path-expand (files-list package name) root) read)))
      (string->symbol (string-append ":" package "/" name))))

  ;; The generated C code includes this first, which can change what a header defines
  (def gambit-header
    (string-append "\"" (path-expand "~~include/gambit.h") "\""))

  (def (module-hash text headers flags link roots only)
    (text-hash
     (object->string
      [generator-version (gerbil-version-string) (system-version) (object->string (system-type))
       (cc-command) (run-process [(cc-command) ... "--version"])
       headers flags link (library-stamps link) roots only text])))

  (def (module-name header)
    (let (base (path-strip-extension (path-strip-directory (substring header 1 (fx1- (string-length header))))))
      (list->string (map (lambda (c) (if (or (char-alphabetic? c) (char-numeric? c) (memv c '(#\_ #\-))) c #\_))
                         (string->list base)))))

  ;; An entry of the cache has a list of its files, with their sizes: what gxi needs, what gxc needs to compile a
  ;; user (.ssxi), and what it needs to link one (in static/). If one of them is missing, the entry is made again.
  (def (complete? root package name)
    (with-catch
     false
     (lambda ()
       (let (files (call-with-input-file (path-expand (files-list package name) root) read))
         (and (pair? files)
              (andmap (lambda (file) (eqv? (file-size (path-expand (car file) root)) (cdr file))) files))))))

  (def (file-size file) (file-info-size (file-info file)))

  (def (files-list package name) (string-append package "/" name ".files"))

  (def (write-files-list lib package name)
    (def (files dir)
      (append-map
       (lambda (file)
         (let* ((file (string-append dir "/" file)) (path (path-expand file lib)))
           (if (eq? (file-type path) 'directory)
             (files file)
             [(cons file (file-size path))])))
       (directory-files (path-expand dir lib))))
    (let (files (append (files package) (files "static")))
      (call-with-output-file (path-expand (files-list package name) lib) (cut write files <>))))

  ;; It's built in a directory of its own, and then renamed
  (def (build-module root package name text headers flags link roots only)
    (let* ((parent (path-expand "c-import" root))
           (work (begin (make-directories parent)
                        (create-temporary-directory (path-expand ".build-" parent))))
           (source (path-expand (string-append name ".ss") work))
           (lib (path-expand "lib" work)))
      (unwind-protect
        (begin
          (let* ((headers-there (copy-headers headers flags text package lib))
                 (bindings (read-bindings text headers flags roots [gambit-header]))
                 (bindings (if only (only-bindings bindings only) bindings))
                 (missing (missing-names bindings headers flags [link ... "-lm"])))
            (call-with-output-file [path: source char-encoding: 'UTF-8]
              (cut write-binding-module <> package headers-there flags link bindings missing)))
          (run-gxc source lib flags link)
          (copy-file source (path-expand (string-append package "/" name ".ss") lib))
          (write-link-options (path-expand "static" lib) flags link)
          (write-files-list lib package name)
          (install root package name lib (path-expand "old" work)))
        (delete-file-or-directory work #t))))

  ;; A program that is linked compiles the static code of the module again, maybe on another machine. So the headers next to
  ;; the source are in the entry too, with those that they include. The value is `headers`, as the code in static/ finds them.
  ;; Those from a directory in `flags` have to be there, as those of the system.
  (def (copy-headers headers flags text package lib)
    (def (local header)
      (and (string-prefix? "\"" header) (path-normalize (substring header 1 (fx1- (string-length header))))))
    (def directories
      (filter-map (lambda (flag) (and (string-prefix? "-I" flag) (path-normalize (string-append (substring flag 2 (string-length flag)) "/"))))
                  flags))
    (def files
      (filter (lambda (file) (not (ormap (cut string-prefix? <> file) directories))) (local-files text)))
    (def own (filter (cut member <> files) (filter-map local headers)))
    (def (common a b) (if (string-prefix? a b) a (common (parent a) b)))
    (def (parent dir) (path-directory (substring dir 0 (fx1- (string-length dir)))))
    (if (null? own)
      headers
      (let* ((top (foldl (lambda (file dir) (common dir (path-directory file))) (path-directory (car own)) files))
             (include (string-append package "/include"))
             (relative (lambda (file) (substring file (string-length top) (string-length file)))))
        (for-each
          (lambda (file)
            (let (to (path-expand (relative file) (path-expand include lib)))
              (make-directories (path-directory to))
              (copy-file file to)))
          files)
        (map (lambda (header)
               (let (file (local header))
                 (if (and file (member file own))
                   (string-append "\"../" include "/" (relative file) "\"")
                   header)))
             headers))))

  ;; gxc -exe links with the options in the .ldd next to the static code of a module
  (def (write-link-options static flags link)
    (for-each
      (lambda (file)
        (when (equal? (path-extension file) ".scm")
          (call-with-output-file (path-expand (string-append (path-strip-extension file) ".ldd") static)
            (lambda (port)
              (write (map shell-quote link) port)
              (write (cc-options flags) port)))))
      (directory-files static)))

  ;; the headers aren't ours to warn about
  (def (cc-options flags) (string-join (map shell-quote ["-w" flags ...]) " "))

  ;; create-directory* is an error when another process makes one of them at the same moment. It's there the next time
  (def (make-directories dir)
    (let loop ((tries 20))
      (with-catch
       (lambda (e) (if (fx> tries 0) (loop (fx1- tries)) (raise e)))
       (lambda () (create-directory* dir)))))

  ;; Another process can have made the entry in the meantime. A complete one stays as it is, as somebody may be using it.
  ;; An incomplete one is replaced as a whole: the loader compares the times of the files, so those of two builds don't mix.
  (def (install root package name lib old)
    (with-directory-lock (path-expand (string-append "c-import/.installing-" (path-strip-directory package)) root)
      (cut complete? root package name)
      (lambda ()
        (unless (complete? root package name)
          (let ((entry (path-expand package root))
                (static (path-expand "static" root)))
            (when (file-exists? entry) (rename-file entry old))
            (make-directories static)
            (for-each (lambda (file)
                        (rename-file (path-expand file (path-expand "static" lib)) (path-expand file static)))
                      (directory-files (path-expand "static" lib)))
            (rename-file (path-expand package lib) entry))))))

  ;; Only one process can make the directory. It has it for a few renames, and the others wait until then, or until `done?`.
  ;; Nobody takes it from another process: how old it is doesn't say that its owner was stopped, and between looking at it and
  ;; removing it, it can be the one of the next owner.
  (def (with-directory-lock dir done? thunk)
    (let loop ((tries 500))
      (unless (done?)
        (let (failure (with-catch identity (lambda () (create-directory dir) #f)))
          (cond
           ((not failure)
            (unwind-protect (thunk) (with-catch void (lambda () (delete-directory dir)))))
           ((fx> tries 0) (thread-sleep! .02) (loop (fx1- tries)))
           ((file-exists? dir)
            (error (string-append "C: the entry of this header in the cache is locked, by an import that was stopped or that still runs. Check that no build or program is importing it, then remove this directory: "
                                  dir)))
           (else (raise failure)))))))

  (def (run-gxc source lib flags link)
    (let* ((status #f)
           (output
            (run-process
             ["env" (string-append "GERBIL_LOADPATH=" (string-join (map (cut path-expand <>) (load-path)) ":"))
              (getenv "GERBIL_GXC" (path-expand "~~bin/gxc")) "-d" lib
              ;; as the code in static/ has it
              "-cc-options" (cc-options [(string-append "-I" (path-expand "static" lib)) flags ...])
              (if (null? link) [] ["-ld-options" (string-join (map shell-quote link) " ")]) ...
              source]
             check-status: (lambda (exit-status _) (set! status exit-status))
             stderr-redirection: #t)))
      (unless (eqv? status 0)
        (error (string-append "C: the bindings of the header don't compile: " output) source)))))

;; It's compiled once into $GERBIL_PATH/lib/c-import/<hash>, where everything that it depends on is in the hash. So
;; the REPL, gxi and gxc all have the same module, and it's an ordinary import for the forms around it.
(defsyntax-for-import (c stx)
  (import-header stx))

;; (def-C-header "unistd.h" only: (getpid getppid)): the same bindings, defined in this module instead of one in the cache. So a
;; library has all that it needs. Its build has to have the options for the C compiler and the linker.
(defsyntax (def-C-header stx)
  (header-definitions stx))
