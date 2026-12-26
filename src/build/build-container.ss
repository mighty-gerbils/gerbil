;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Compile the expanded loadable modules with the target's compiler and FFI
;;; options. build-libgerbil.ss separately consumes lib/static for executables.
(import :std/build-config :std/error :std/make :std/misc/process :std/sync/wg)

;; Parallel workers print progress; write each line whole and flush it, so lines
;; don't interleave or sit in the buffer while the compiler runs.
(def (progress . args)
  (write-string (with-output-to-string (lambda () (for-each display args) (newline))))
  (force-output))
(include "../std/build-spec.ss")

(def (main (action : :string := "compile"))
  (def prefix (getenv "GERBIL_BUILD_PREFIX"))
  (def lib (path-expand "lib" prefix))
  (def gsc (getenv "GERBIL_GSC"))
  (def inputs?
    (case (string->symbol action)
      ((inputs) #t)
      ((compile) #f)
      (else (raise-bad-argument build-container "inputs or compile" action))))
  (def static-dir (path-expand "static" lib))
  (def statics (and inputs? (make-hash-table)))
  (def (emit path) (display path) (write-char #\nul))
  (when inputs?
    (for-each
     (lambda (file)
       (when (string-suffix? ".scm" file)
         (let* ((name (path-strip-extension file))
                (owner (substring name 0 (or (string-index name #\~) (string-length name)))))
           (hash-update! statics owner (cut cons file <>) []))))
     (directory-files static-dir)))
  (def (compile-specs specs package (options []))
    (def root (path-expand package lib))
    (def jobs (and (not inputs?) (make-wg (string->number (getenv "GERBIL_BUILD_CORES" "1")))))
    (def (compile-module! name opts)
      (let* ((base (path-expand name root))
             (dir (path-directory base))
             (leaf (path-strip-directory base))
             (section (string-append leaf "~")))
        ;; A syntax-only module may have an interface but no runtime section.
        (unless (file-exists? (string-append base ".ssi"))
          (raise-context-error build-container "missing expanded module interface" base))
        (when inputs?
          (let (key (string-join (string-split (string-append package "/" name) #\/) "__"))
            (for-each (lambda (file) (emit (string-append "static/" file))) (hash-ref statics key []))))
        (for-each
         (lambda (file)
           (when (or (string-prefix? section file)
                     (string-prefix? (string-append leaf ".") file))
             (let (path (path-expand file dir))
               (cond
                (inputs?
                 (when (member (path-extension file) [".scm" ".ssi" ".ssxi" ".ss"])
                   (emit (substring path (fx1+ (string-length lib)) (string-length path)))))
                ((string-suffix? ".scm" file)
                 (wg-add! jobs
                   (lambda ()
                     (progress "... compile " path)
                     (invoke gsc [options ... opts ... path] stdout-redirection: #f))))))))
         (directory-files dir))))
    (def (compile! spec)
      (match spec
        ((? string? name) (compile-module! name []))
        ([gxc: name [plist ...] . opts]
         (for-each compile! (pgetq submodules: plist []))
         (compile-module! name opts))
        ([gxc: name . opts] (compile-module! name opts))
        (else (raise-bad-argument build-container "Gerbil module build specification" spec))))
    (for-each compile! specs)
    (wg-wait! jobs))
  (compile-specs (build-spec) "std"
                 ["-debug-source" "-track-scheme" "-cc-options" "-g"])
  ;; Evaluate the tool specification only once the target stdlib is loadable.
  (let* ((src (path-expand "tools" (getenv "GERBIL_SOURCE")))
         (specs (invoke (path-expand "bin/gxi" prefix) ["build.ss" "spec"]
                        directory: src stdout-redirection: #t coprocess: read))
         (native? (lambda (s) (and (pair? s) (eq? (car s) gcc:)))))
    (compile-specs (filter (? (not native?)) specs) "gerbil/tools")
    (unless inputs?
      (make (filter native? specs) srcdir: src libdir: lib bindir: (path-expand "bin" prefix)))))
