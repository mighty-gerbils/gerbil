;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler compilation methods
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import "../expander"
        "../runtime/error"
        "base"
        "compile"
        "optimize-base"
        "optimize")
(export compile-module compile-exe gsc-compile-object
        gsc-compile-to-c gsc-compile-dynamic-file gsc-worker-pool-shutdown!
        extract-pure-loader-deps shared-static-std0-name
        builtin-static-rel? bundle-only-gerbil-rel?
        call-with-compilation-output read-compilation-output execute-compilation-output)

(extern namespace: #f gerbil-path create-temporary-directory) ;; needed until bootstrap re-generated

(def default-gerbil-gsc
  (path-expand "gsc" (path-expand "bin" (path-expand "~~"))))
(def default-gerbil-gcc "gcc")
(def default-gerbil-ar "ar")

(def +driver-mutex+ (make-mutex 'compiler/driver))
(defrules with-driver-mutex ()
  ((_ expr)
   (with-lock +driver-mutex+ (lambda () expr))))

(def +fs-mutex+ (make-mutex 'compiler/fs))
(def (ensure-directory* dir)
  (unless (file-exists? dir)
    (with-lock +fs-mutex+ (lambda () (create-directory* dir)))))

(def (compile-timestamp)
  (inexact->exact (floor (time->seconds (current-time)))))

(def (compile-timestamp-nanos)
  (time->seconds (current-time)))

(def scheme-file-settings '(permissions: #o644 char-encoding: UTF-8 eol-encoding: lf))

;; Optional two-phase compilation recording: when active, Scheme emission records
;; generated files and gsc commands to a manifest file so native compilation can
;; run after the frontend process exits and releases its expander heap.
(def current-compilation-output (make-parameter #f))

(def (record-compilation-file! path)
  (alet (output (current-compilation-output))
    (let* ((path (path-expand path))
           (info (file-info path)))
      (with-lock (vector-ref output 0)
        (lambda ()
          (hash-put! (vector-ref output 1) path
            [(file-info-size info)
             (time->seconds (file-info-last-modification-time info))]))))))

(def (call-with-compilation-output path thunk)
  (when (or (current-compilation-output)
            (file-exists? path)
            (file-exists? (string-append path ".tmp")))
    (error "Compilation output requires a fresh, non-nested path" path))
  (let* ((output (vector (make-mutex 'compiler/output)
                         (make-hash-table)
                         []
                         (make-hash-table)))
         (result
          (parameterize ((current-compilation-output output))
            (thunk))))
    (with-output-to-file [path: (string-append path ".tmp") permissions: #o600
                          char-encoding: 'UTF-8 eol-encoding: 'lf]
      (lambda ()
        (write ['compilation-output
                ['files (hash->list (vector-ref output 1)) ...]
                ['gsc (reverse (vector-ref output 2)) ...]])
        (newline)))
    (rename-file (string-append path ".tmp") path)
    result))

(def (read-compilation-output path)
  (let (data (call-with-input-file path
               (lambda (port)
                 (let (data (read port))
                   (unless (eof-object? (read port))
                     (error "Trailing compilation output data" path))
                   data))))
    (match data
      (['compilation-output ['files . files] ['gsc . jobs]]
       (def inputs (make-hash-table))
       (for-each
        (lambda (entry)
          (match entry
            ([file size stamp]
             (unless (and (string? file) (integer? size) (>= size 0)
                          (real? stamp) (file-exists? file))
               (error "Missing compilation product" entry))
             (let (info (file-info file))
               (unless (and (= size (file-info-size info))
                            (= stamp (time->seconds (file-info-last-modification-time info))))
                 (error "Changed compilation product" file)))
             (hash-put! inputs file #t))
            (_ (error "Invalid compilation product" entry))))
        files)
       (for-each
        (lambda (job)
          (match job
            ([program cwd input phi? args environment]
             (unless (and (string? program) (equal? program (gerbil-gsc))
                          (string? cwd) (file-exists? cwd)
                          (string? input) (hash-get inputs input)
                          (boolean? phi?) (pair? args) (list? args)
                          (andmap string? args)
                          (list? environment) (andmap string? environment)
                          (parameterize ((current-directory cwd))
                            (equal? (path-expand (last args)) input)))
               (error "Invalid native compilation job" job)))
            (_ (error "Invalid native compilation job" job))))
        jobs)
       data)
      (_ (error "Invalid compilation output" path)))))

(def (execute-compilation-output path (parallel? #t))
  (match (read-compilation-output path)
    (['compilation-output _ ['gsc . jobs]]
     ;; Claim this manifest once so a failed run is not replayed silently.
     (let* ((claim (string-append path ".native"))
            ;; Schedule largest .scm inputs first under parallel builds (LPT)
            ;; so heavy modules start immediately instead of forming a tail.
            (ordered-jobs
             (if parallel?
               (map car
                    (list-sort
                     (lambda (a b) (> (cdr a) (cdr b)))
                     (map (lambda (job)
                            (let ((input (caddr job)))
                              (cons job
                                    (with-catch (lambda (_) 0)
                                      (lambda () (file-info-size (file-info input)))))))
                          jobs)))
               jobs)))
       (create-directory claim)
       (unwind-protect
         (begin
           (for-each
            (lambda (job)
              (match job
                ([program cwd input phi? args environment]
                 (let (run (lambda ()
                             (parameterize ((current-directory cwd))
                               (gsc-compile-dynamic-file program input phi? args environment))))
                   (if parallel?
                     (add-compile-job! run `(compile-file ,input))
                     (run))))))
            ordered-jobs)
           (when parallel?
             (execute-pending-compile-jobs!)))
         (gsc-worker-pool-shutdown!))
       (call-with-output-file (path-expand "complete" claim)
         (lambda (port)
           (write ['native-compilation-complete (length jobs)] port)
           (newline port)))))))

(def +atomic-tmp-mx+ (make-mutex 'compiler/atomic-tmp))
(def +atomic-tmp-seq+ 0)

(def (next-atomic-tmp-path path)
  (let (n (with-lock +atomic-tmp-mx+
            (lambda ()
              (set! +atomic-tmp-seq+ (fx1+ +atomic-tmp-seq+))
              +atomic-tmp-seq+)))
    (string-append path ".tmp." (number->string n))))

(def (files-byte-equal? path-a path-b)
  (and (file-exists? path-a)
       (file-exists? path-b)
       (= (file-info-size (file-info path-a))
          (file-info-size (file-info path-b)))
       (call-with-input-file path-a
         (lambda (pa)
           (call-with-input-file path-b
             (lambda (pb)
               (let ((buf-a (make-u8vector 8192))
                     (buf-b (make-u8vector 8192)))
                 (let lp ()
                   (let ((na (read-subu8vector buf-a 0 8192 pa))
                         (nb (read-subu8vector buf-b 0 8192 pb)))
                     (cond
                      ((not (fx= na nb)) #f)
                      ((fxzero? na) #t)
                      (else
                       (let cmp ((i 0))
                         (cond
                          ((fx= i na) (lp))
                          ((fx= (u8vector-ref buf-a i) (u8vector-ref buf-b i))
                           (cmp (fx1+ i)))
                          (else #f))))))))))))))

;; Atomically emit a Scheme file via temp file + rename so concurrent SMP
;; readers never observe a truncated or partially-written file (Model 20 v2).
(def (with-output-to-scheme-file path fun)
  (let ((tmp (next-atomic-tmp-path path))
        (moved? #f))
    (unwind-protect
      (let (res (with-output-to-file [path: tmp . scheme-file-settings] fun))
        (rename-file tmp path #t)
        (set! moved? #t)
        (record-compilation-file! path)
        res)
      (when (and (not moved?) (file-exists? tmp))
        (with-catch void (lambda () (delete-file tmp)))))))

;; Chez/Buck2 value-based early cutoff atomic writer (Model 22 v2):
;; writes to a temp file, compares bytes against the existing target, and
;; preserves the existing file's mtime when bytes match (unless force-replace?).
;; Returns #t if the target's content changed (or did not previously exist), #f otherwise.
(def (with-output-to-scheme-file/if-changed path fun (force-replace? #f) (always-replace? #f))
  (let ((tmp (next-atomic-tmp-path path))
        (done? #f))
    (unwind-protect
      (begin
        (with-output-to-file [path: tmp . scheme-file-settings] fun)
        (let (same? (and (file-exists? path) (files-byte-equal? tmp path)))
          (cond
           ((and same? (not force-replace?) (not always-replace?))
            (delete-file tmp)
            (set! done? #t)
            (record-compilation-file! path)
            #f)
           (else
            (rename-file tmp path #t)
            (set! done? #t)
            (record-compilation-file! path)
            (not same?)))))
      (when (and (not done?) (file-exists? tmp))
        (with-catch void (lambda () (delete-file tmp)))))))

(def +gerbil-gsc+
  (delay-atomic (getenv "GERBIL_GSC" default-gerbil-gsc)))
(def (gerbil-gsc)
  (force +gerbil-gsc+))

(def +gerbil-gcc+
  (delay-atomic (getenv "GERBIL_GCC" default-gerbil-gcc)))
(def (gerbil-gcc)
  (force +gerbil-gcc+))

(def +gerbil-ar+
  (delay-atomic (getenv "GERBIL_AR" default-gerbil-ar)))
(def (gerbil-ar)
  (force +gerbil-ar+))

(def (gerbil-rpath gerbil-libdir)
  (string-append
   (cond-expand (darwin "-Wl,-rpath,") (else "-Wl,-rpath="))
   gerbil-libdir))

(def compiler-obj-suffix
  (cond-expand
    (visualc ".obj")
    (else ".o")))

; generates an `include` form for use in a source code, gsc's -e option etc.
; It takes care of windows paths where we need to escape the path.
; e.g. (displayln (include-source "d:\\gerbil\\mycode.scm")) should print
; (include "d:\\gerbil\\mycode.scm")
; instead of:
; (include "d:\gerbil\mycode.scm")
; which results in an error:
; *** ERROR -- Invalid escaped character: #\g
(def (include-source path)
  (string-append "(include " (object->string path) ")"))

(def gerbil-runtime-modules
  '("gerbil/runtime/gambit"
    "gerbil/runtime/util"
    "gerbil/runtime/table"
    "gerbil/runtime/control"
    "gerbil/runtime/system"
    "gerbil/runtime/c3"
    "gerbil/runtime/mop"
    "gerbil/runtime/mop-system-classes"
    "gerbil/runtime/error"
    "gerbil/runtime/interface"
    "gerbil/runtime/hash"
    "gerbil/runtime/thread"
    "gerbil/runtime/syntax"
    "gerbil/runtime/eval"
    "gerbil/runtime/repl"
    "gerbil/runtime/loader"
    "gerbil/runtime/init"
    "gerbil/runtime"))

(def (delete-directory* dir)
  (delete-file-or-directory dir #t))

(def (compile-module srcpath (opts []))
  (unless (string? srcpath)
    (raise-compile-error "Invalid module source path" srcpath))

  (let* ((outdir      (pgetq output-dir: opts))
         (invoke-gsc? (pgetq invoke-gsc: opts))
         (target      (or (pgetq target: opts) 'C))
         (gsc-options (append
		       ["-target" (symbol->string target)]
		       (or (pgetq gsc-options: opts) [])))
         (keep-scm?   (pgetq keep-scm: opts))
         (verbosity   (pgetq verbose: opts))
         (optimize    (pgetq optimize: opts))
         (debug       (pgetq debug: opts))
         (gen-ssxi    (pgetq generate-ssxi: opts))
         (parallel?   (pgetq parallel: opts)))

    (when outdir
      (ensure-directory* outdir))
    (when optimize
      (optimizer-info-init!))
    (parameterize ((current-compile-output-dir outdir)
                   (current-compile-invoke-gsc invoke-gsc?)
                   (current-compile-gsc-options gsc-options)
                   (current-compile-keep-scm keep-scm?)
                   (current-compile-verbose verbosity)
                   (current-compile-optimize optimize)
                   (current-compile-debug debug)
                   (current-compile-generate-ssxi gen-ssxi)
                   (current-compile-timestamp (compile-timestamp))
                   (current-compile-context `((compile-module ,srcpath)))
                   (current-compile-identifiers (make-bound-identifier-table))
                   (current-compile-parallel parallel?)
                   (current-compilation-target target)
                   (current-expander-compiling? #t))
      (verbose "compile " srcpath)
      (compile-top-module (import-module srcpath)))))

(def (compile-exe srcpath (opts []))
  (unless (string? srcpath)
    (raise-compile-error "Invalid module source path" srcpath))

  (let* ((outdir      (pgetq output-dir: opts))
         (invoke-gsc? (pgetq invoke-gsc: opts))
         (target      (or (pgetq target: opts) 'C))
         (gsc-options (append
		       ["-target" (symbol->string target)]
		       (or (pgetq gsc-options: opts) [])))
         (keep-scm?   (pgetq keep-scm: opts))
         (verbosity   (pgetq verbose: opts))
         (debug       (pgetq debug: opts))
         (parallel?   (pgetq parallel: opts)))
    (when outdir
      (ensure-directory* outdir))
    (parameterize ((current-compile-output-dir outdir)
                   (current-compile-invoke-gsc invoke-gsc?)
                   (current-compilation-target target)
                   (current-compile-gsc-options gsc-options)
                   (current-compile-keep-scm keep-scm?)
                   (current-compile-verbose verbosity)
                   (current-compile-debug debug)
                   (current-compile-timestamp (compile-timestamp))
                   (current-compile-context `((compile-exe ,srcpath)))
                   (current-compile-identifiers (make-bound-identifier-table))
                   (current-compile-parallel parallel?)
                   (current-expander-compiling? #t))
      (verbose "compile exe " srcpath)
      (compile-executable-module (import-module srcpath) opts))))

(def (compile-executable-module ctx opts)
  (if (pgetq full-program-optimization: opts)
    (compile-executable-module/full-program-optimization ctx opts)
    (compile-executable-module/separate ctx opts)))

(def (executable-builtin-modules ctx (deps (find-runtime-module-deps ctx)))
  (append gerbil-runtime-modules
          (map (lambda (mod) (symbol->string (expander-context-id mod)))
               (cons ctx deps))))

(def (compile-executable-module/separate ctx opts)
  (def (generate-stub builtin-modules (preload-modules []))
    (let (mod-main (find-runtime-symbol ctx 'main))
      (write `(define builtin-modules (quote ,builtin-modules)))
      (write `(define (gerbil-main)
                (with-unwind-protect
                 (lambda ()
                   (gerbil-runtime-init! builtin-modules)
                   (apply ,mod-main (cdr (command-line))))
                 (lambda ()
                   (with-catch void (lambda () (force-output (current-output-port))))
                   (with-catch void (lambda () (force-output (current-error-port))))))))
      (for-each (lambda (mod)
                  (write `(##load-module (quote ,mod)))
                  (newline))
                preload-modules)
      (write '(gerbil-main))
      (newline)))

  (def (get-libgerbil-ld-opts gerbil-libdir)
    (call-with-input-file (path-expand "libgerbil.ldd" gerbil-libdir) read))

  (def (userlib-module? ctx)
    (and (not (exclude-module? ctx))
         (not (libgerbil-module? ctx))))

  (def (libgerbil-module? ctx)
    (let (id-str (symbol->string (expander-context-id ctx)))
      (and (not (exclude-module? id-str))
           (or (string-prefix? "gerbil/" id-str)
               (string-prefix? "std/" id-str))
           ;; Only treat a gerbil/* or std/* module as prebuilt in libgerbil
           ;; when its installed static .c and .o exist and are up to date;
           ;; tool modules and local overrides compile as normal dependencies.
           (let* ((home (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
                  (scm (find-static-module-file ctx))
                  (installed (path-expand
                              (string-append (static-module-name (expander-context-id ctx)) ".scm")
                              (path-expand "lib/static" home)))
                  (c (replace-extension-with-c scm))
                  (o (replace-extension-with-object scm)))
             (and (file-exists? installed)
                  (file-exists? c)
                  (file-exists? o)
                  (equal? (path-normalize scm) (path-normalize installed))
                  (not (file-newer? scm c))
                  (not (file-newer? c o)))))))

  (def (exclude-module? ctx-or-str)
    (let (str (if (string? ctx-or-str)
                ctx-or-str
                (symbol->string (expander-context-id ctx-or-str))))
      (string-prefix? "gerbil/core" str)))

  (def (not-file-empty? path)
    (not (file-empty? path)))

  (def (fold-libgerbil-runtime-scm gerbil-staticdir libgerbil-scm)
    (let (gerbil-runtime-scm
          (map (lambda (rtm)
                 (path-expand
                  (string-append
                   (string-join (string-split rtm #\/) "__")
                   ".scm")
                  gerbil-staticdir))
               gerbil-runtime-modules))
      (remove-duplicates (append gerbil-runtime-scm libgerbil-scm))))

  (def (remove-duplicates strlst)
    (let loop ((rest strlst) (result []))
      (match rest
        ([path . rest]
         (if (member path result)
           (loop rest result)
           (loop rest (cons path result))))
        (else (reverse! result)))))

  (def (compile-stub output-scm output-bin)
    (let* ((gerbil-home      (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
           (gerbil-libdir    (path-expand "lib" gerbil-home))
           (gerbil-staticdir (path-expand "static" gerbil-libdir))
           (deps             (find-runtime-module-deps ctx))
           (libgerbil-deps   (filter libgerbil-module? deps))
           (libgerbil-scm    (map find-static-module-file libgerbil-deps))
           (libgerbil-scm    (fold-libgerbil-runtime-scm gerbil-staticdir libgerbil-scm))
           (libgerbil-c      (map replace-extension-with-c libgerbil-scm))
           (libgerbil-o      (map replace-extension-with-object libgerbil-scm))
           (src-deps         (filter userlib-module? deps))
           (src-deps-scm     (map find-static-module-file src-deps))
           (src-deps-scm     (filter not-file-empty? src-deps-scm))
           (src-deps-scm     (map path-expand src-deps-scm))
           (src-bin-scm      (path-expand (find-static-module-file ctx)))
           (output-bin       (path-expand output-bin))
           (output-scm       (path-expand output-scm))
           (output-c         (replace-extension-with-c output-scm))
           (output-o         (replace-extension-with-object output-scm))
           (output_-c        (replace-extension output-scm "_.c"))
           (output_-o        (replace-extension output-scm (string-append "_" compiler-obj-suffix)))
           (gsc-link-opts    (gsc-link-options))
           (gsc-static-opts  (gsc-static-include-options gerbil-staticdir))
           (output-ld-opts   (gcc-ld-options))
           (libgerbil-ld-opts (get-libgerbil-ld-opts gerbil-libdir))
           (install-libdir   (path-expand "lib" (or (getenv "GERBIL_PREFIX" #f) gerbil-home)))
           (libgerbil_-c     (path-expand "libgerbil_.c" gerbil-libdir))
           (libgerbil-shlib  (path-expand (cond-expand (darwin "libgerbil.dylib") (else "libgerbil.so"))
                                          gerbil-libdir))
           (shared-libgerbil?
            (and (gerbil-enable-shared?)
                 (not (member "-static" output-ld-opts))
                 (file-exists? libgerbil_-c)
                 (file-exists? libgerbil-shlib)))
           (rpaths
            (if (gerbil-enable-shared?)
              (remove-duplicates
               [(gerbil-rpath (cond-expand (darwin "@loader_path/../lib") (else "$ORIGIN/../lib")))
                (gerbil-rpath install-libdir)
                (gerbil-rpath gerbil-libdir)])
              []))
           (builtin-modules
            (remove-duplicates (executable-builtin-modules ctx deps))))

      (def (compile-obj scm-path c-path)
        (let (o-path (replace-extension c-path compiler-obj-suffix))
          (let* ((lock (string-append o-path ".lock"))
                 (locked #f)
                 (unlock
                  (lambda ()
                    (close-port locked)
                    (delete-file lock))))
            (let retry ()
              (if (file-exists? lock)
                (begin
                  (thread-sleep! .01)
                  (retry))
                (begin
                  (set! locked
                    (with-catch false (cut open-file [path: lock create: #t])))
                  (unless locked
                    (retry)))))

            (unwind-protect
              (when (or (not (file-exists? o-path))
                        (not scm-path)
                        (file-newer? scm-path o-path))
                (let (gsc-cc-opts (gsc-cc-options static: #f))
                  (gsc-compile-object (gerbil-gsc)
                                      c-path
                                      [gsc-cc-opts ... gsc-static-opts ...])))
              (unlock)))))

      (ensure-directory* (path-directory output-bin))
      (let* ((plan-refs (map (lambda (scm)
                               (path-strip-directory (path-strip-extension scm)))
                             (append src-deps-scm [src-bin-scm])))
             (preload-modules
              (if shared-libgerbil?
                (map string->symbol
                     (append (map (lambda (scm)
                                    (path-strip-directory (path-strip-extension scm)))
                                  libgerbil-scm)
                             plan-refs))
                [])))
        (with-output-to-scheme-file output-scm
                                    (cut generate-stub builtin-modules preload-modules)))
      (when (current-compile-invoke-gsc)
        ;; Emit non-prebuilt module C/object files into a private temp directory
        ;; so parallel executable builds do not race and installed static .scm
        ;; files (such as tools modules) can be compiled from read-only prefixes.
        (let* ((private (create-temporary-directory
                         [path: (string-append output-scm ".objects") permissions: #o700]))
               (plan
                (map (lambda (scm)
                       (let* ((c (path-expand (path-strip-directory
                                               (replace-extension-with-c scm))
                                              private))
                              (o (replace-extension-with-object c))
                              (ref (path-strip-directory (path-strip-extension scm))))
                         [scm c o ref]))
                     (append src-deps-scm [src-bin-scm])))
               (plan-c (map cadr plan))
               (plan-o (map caddr plan)))
          (def (generate-c entry)
            (match entry
              ([scm c _ ref]
               (gsc-compile-to-c (gerbil-gsc)
                                 ["-c" "-o" c "-module-ref" ref "-linker-name" ref
                                  gsc-link-opts ... scm]))))
          (def (prepare-link)
            ;; Pass pre-generated .c files so gsc -link only reads link metadata
            ;; and emits the executable stub. Under --enable-shared, link
            ;; incrementally against libgerbil_.c so executables share libgerbil.
            (if shared-libgerbil?
              (invoke (gerbil-gsc)
                      ["-link" "-l" libgerbil_-c gsc-link-opts ...
                       "-nopreload" plan-c ... "-preload" output-scm])
              (invoke (gerbil-gsc)
                      ["-link" gsc-link-opts ... libgerbil-c ... plan-c ... output-scm])))
          (def (link-executable)
            (unwind-protect
              (begin
                (invoke (gerbil-gcc)
                        ["-w" "-o" output-bin
                         plan-o ...
                         output-o output_-o
                         (if shared-libgerbil? [] libgerbil-o) ...
                         output-ld-opts ...
                         rpaths ...
                         "-L" gerbil-libdir
                         (if shared-libgerbil? ["-lgerbil"] []) ...
                         "-lgambit"
                         (if shared-libgerbil? [] libgerbil-ld-opts) ...])
                (for-each delete-file [output-c output_-c output-o output_-o]))
              (when (file-exists? private)
                (delete-directory* private))))
          (if (current-compile-parallel)
            (let* ((_ (register-exe-temp-dir! private))
                   (entries
                    (map (lambda (entry)
                           (let* ((c (cadr entry))
                                  (generation
                                   (add-compile-job! (cut generate-c entry)
                                                     `(generate-executable-c ,c)))
                                  (object
                                   (add-compile-job! (cut compile-obj #f c)
                                                     `(compile-executable-object ,c)
                                                     [generation])))
                             [generation object]))
                         plan))
                   (preparation
                    (add-compile-job! prepare-link
                                      `(prepare-executable-link ,output-bin)
                                      (map car entries)))
                   (stub-objects
                    (map (lambda (scm c)
                           (add-compile-job! (cut compile-obj scm c)
                                             `(compile-executable-object ,c)
                                             [preparation]))
                         [output-scm #f] [output-c output_-c])))
              (add-compile-job! link-executable
                                `(link-executable ,output-bin)
                                (append (map cadr entries) stub-objects)))
            (unwind-protect
              (begin
                (for-each generate-c plan)
                (prepare-link)
                (for-each (cut compile-obj #f <>) plan-c)
                (compile-obj output-scm output-c)
                (compile-obj #f output_-c)
                (link-executable))
              (when (file-exists? private)
                (delete-directory* private))))))))

  (let* ((output-bin (compile-exe-output-file ctx opts))
         (output-scm (string-append output-bin "__exe.scm")))
    (compile-stub output-scm output-bin)))

(def (compile-executable-module/full-program-optimization ctx opts)
  (def (reset-declare)
    '(declare
       (gambit-scheme)
       (block)
       (core)
       (inline)
       (inline-primitives)
       (inlining-limit 350)
       (constant-fold)
       (lambda-lift)
       (standard-bindings)
       (extended-bindings)
       (run-time-bindings)
       (safe)
       (interrupts-enabled)
       (proper-tail-calls)
       (not generative-lambda)
       (optimize-dead-local-variables)
       (optimize-dead-definitions)
       (generic)
       (mostly-fixnum-flonum)))

  (def (generate-stub deps)
    (let ((mod-main (find-runtime-symbol ctx 'main))
          (reset-decl (reset-declare))
          (user-decl (user-declare)))
      (for-each
        (lambda (dep)
          (write '(##namespace ("")))
          (newline)
          (write reset-decl)
          (newline)
          (when user-decl
            (write user-decl)
            (newline))
          (write `(include ,dep))
          (newline))
        deps)
      (write `(define (gerbil-main)
                ;; we don't know what the tree shaker will throw out
                ;; so we cannot assume that compiled in modules are fully present
                ;; thus we initialize the runtime with an empty builtin module list
                ;; so that the user can actually load things if he needs to
                (gerbil-runtime-init! '())
                (apply ,mod-main (cdr (command-line)))))
      (write '(gerbil-main))
      (newline)))

  (def (user-declare)
    (let* ((gsc-opts (pgetq gsc-options: opts))
           (gsc-prelude (and gsc-opts (member "-prelude" gsc-opts)))
           (gsc-prelude
            (and gsc-prelude
                 (read (open-input-string (cadr gsc-prelude))))))
      (let lp ((rest [gsc-prelude]) (user-decls []))
        (match rest
          ([expr . rest]
           (match expr
             (['declare . decls]
              (lp rest (foldl cons user-decls decls)))
             (['begin . exprs]
              (lp (append exprs rest) user-decls))
             (else
              (lp rest user-decls))))
          (else
           (if (null? user-decls)
             #f
             (cons 'declare (reverse user-decls))))))))

  (def (compile-stub output-scm output-bin)
    (let* ((gerbil-home (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
           (gerbil-libdir (path-expand "lib" gerbil-home))
           (runtime (map find-static-module-file gerbil-runtime-modules))
           (gambit-sharp (path-expand "lib/_gambit#.scm" gerbil-home))
           (include-gambit-sharp (include-source gambit-sharp))
           (bin-scm (find-static-module-file ctx))
           (deps (find-runtime-module-deps ctx))
           (deps (map find-static-module-file deps))
           (deps (filter (? (not file-empty?)) deps))
           (deps (filter (lambda (f) (not (member f runtime))) deps))
           (output-base (string-append (path-strip-extension output-scm)))
           (output-c (string-append output-base ".c"))
           (output-o (string-append output-base compiler-obj-suffix))
           (output-c_ (string-append output-base "_.c"))
           (output-o_ (string-append output-base (string-append "_" compiler-obj-suffix)))
           (gsc-link-opts (gsc-link-options))
           (gsc-cc-opts (gsc-cc-options static: #t))
           (gsc-static-opts (gsc-static-include-options (path-expand "static" gerbil-libdir)))
           (output-ld-opts (gcc-ld-options))
           (gsc-gx-macros
            (if (gerbil-runtime-smp?)
              ["-e" "(define-cond-expand-feature|enable-smp|)"
               "-e" include-gambit-sharp]
              ["-e" include-gambit-sharp]))
           (gsc-link-opts
            (append gsc-link-opts gsc-gx-macros))
           (rpath
            (gerbil-rpath gerbil-libdir))
           (default-ld-options
             (cond-expand
               ((or freebsd netbsd) ["-lutil" "-lm"])
               (else ["-ldl" "-lm"]))))
      (ensure-directory* (path-directory output-bin))
      (with-output-to-scheme-file output-scm
        (cut generate-stub [runtime ... deps ... bin-scm]))
      (when (current-compile-invoke-gsc)
        (let ((obj-opts [gsc-cc-opts ... gsc-static-opts ...]))
          (def (prepare-link)
            (invoke (gerbil-gsc)
                    ["-link" "-o" output-c_ gsc-link-opts ... output-scm]))
          (def (compile-obj c-path)
            (gsc-compile-object (gerbil-gsc) c-path obj-opts))
          (def (link-executable)
            (invoke (gerbil-gcc)
                    ["-w" "-o" output-bin
                     output-o output-o_ output-ld-opts ...
                     (if (gerbil-enable-shared?) [rpath] []) ...
                     "-L" gerbil-libdir "-lgambit"
                     default-ld-options ...]))
          (if (current-compile-parallel)
            (let* ((preparation
                    (add-compile-job! prepare-link
                                      `(prepare-executable-link ,output-bin)))
                   (objects
                    (map (lambda (c)
                           (add-compile-job! (cut compile-obj c)
                                             `(compile-executable-object ,c)
                                             [preparation]))
                         [output-c output-c_])))
              (add-compile-job! link-executable
                                `(link-executable ,output-bin)
                                objects))
            (begin
              (prepare-link)
              (compile-obj output-c)
              (compile-obj output-c_)
              (link-executable)))))))

  (let* ((output-bin (compile-exe-output-file ctx opts))
         (output-scm (string-append output-bin "__exe.scm")))
    (compile-stub output-scm output-bin)))

(def (find-export-binding ctx id)
  (cond
   ((find (match <>
            ((module-export _ _ 0 (eq? id)) #t)
            (else #f))
          (module-context-export ctx))
    => core-resolve-module-export)
   (else #f)))

(def (find-runtime-symbol ctx id)
  (cond
   ((find-export-binding ctx id)
    => (lambda (bind)
         (unless (runtime-binding? bind)
           (raise-compile-error "export is not a runtime binding" id))
         (binding-id bind)))
   (else
    (raise-compile-error "module does not export symbol"
                         (expander-context-id ctx) id))))

(def (find-runtime-module-deps ctx)
  (def ht (make-hash-table-eq))

  (def (import-set-template in phi)
    (let ((iphi (fx+ phi (import-set-phi in)))
          (imports (module-context-import (import-set-source in))))
      (let lp ((rest imports) (r []))
        (match rest
          ([in . rest]
           (cond
            ((module-context? in)
             (if (fxzero? iphi)
               (lp rest (cons in r))
               (lp rest r)))
            ((module-import? in)
             (let (iphi (fx+ phi (module-import-phi in)))
               (if (fxzero? iphi)
                 (lp rest (cons (module-export-context (module-import-source in)) r))
                 (lp rest r))))
            ((import-set? in)
             (let (xphi (fx+ iphi (import-set-phi in)))
               (cond
                ((fxzero? xphi)
                 (lp rest (cons (import-set-source in) r)))
                ((fxpositive? xphi)
                 (lp rest (foldl cons r (import-set-template in iphi))))
                (else
                 (lp rest r)))))
            (else
             (lp rest r))))
          (else r)))))

  (def (find-deps rest deps)
    (match rest
      ([hd . rest]
       (cond
        ((module-context? hd)
         (let ((id (expander-context-id hd))
               (imports (module-context-import hd)))
           (cond
            ((hash-get ht id)
             (find-deps rest deps))
            ((core-context-prelude hd)
             => (lambda (pre)
                  (let (xdeps (find-deps (cons pre imports) deps))
                    (hash-put! ht id hd)
                    (find-deps rest (cons hd xdeps)))))
            (else
             (let (xdeps (find-deps imports deps))
               (hash-put! ht id hd)
               (find-deps rest (cons hd xdeps)))))))
        ((prelude-context? hd)
         (let (id (expander-context-id hd))
           (cond
            ((hash-get ht id)
             (find-deps rest deps))
            (else
             (let (xdeps (find-deps (prelude-context-import hd) deps))
               (if (hash-get ht id)     ; imports picked up the module
                 (find-deps rest xdeps)
                 (begin
                   (hash-put! ht id hd)
                   (find-deps rest (cons hd xdeps)))))))))
        ((module-import? hd)
         (if (fxzero? (module-import-phi hd))
           (find-deps (cons (module-import-source hd) rest) deps)
           (find-deps rest deps)))
        ((module-export? hd)
         (find-deps (cons (module-export-context hd) rest) deps))
        ((import-set? hd)
         (cond
          ((fxzero? (import-set-phi hd))
           (find-deps (cons (import-set-source hd) rest) deps))
          ((fxpositive? (import-set-phi hd))
           (let (xdeps (import-set-template hd 0))
             (find-deps (foldl cons rest xdeps) deps)))
          (else
           (find-deps rest deps))))
        (else
         (error "Unexpected module import" hd))))
      (else deps)))

  (reverse
   (filter
    expander-context-id
    (find-deps
     (cond
      ((core-context-prelude ctx)
       => (lambda (pre) (cons pre (module-context-import ctx))))
      (else (module-context-import ctx)))
     []))))

(def (find-static-module-file ctx)
  (let* ((context-id
          (if (module-context? ctx)
            (expander-context-id ctx)
            (string->symbol ctx)))
         (scm (string-append (static-module-name context-id) ".scm"))
         (dirs (load-path))
         (dirs
          (let (user-libpath (getenv "GERBIL_PATH" #f))
            ;; this might have changed if we programmatically set it
            ;; can happen in tests
            (if user-libpath
              (let (user-libpath (path-expand "lib" user-libpath))
                (if (member user-libpath dirs)
                  dirs
                  (cons user-libpath dirs)))
              dirs)))
         (dirs
          (cond
           ((current-compile-output-dir)
            => (cut cons <> dirs))
           (else dirs)))
         (dirs (map (cut path-expand "static" <>) dirs)))
    (let lp ((rest dirs))
      (match rest
        ([dir . rest]
         (let (path (path-expand scm dir))
           (if (file-exists? path)
             path
             (lp rest))))
        (else
         (raise-compile-error "cannot find static module" (expander-context-id ctx) scm))))))

(def (file-empty? path)
  (zero? (file-info-size (file-info path #t))))

(def (compile-top-module ctx)
  (parameterize ((current-expander-context ctx)
                 (current-expander-phi 0)
                 (current-expander-marks [])
                 (current-compile-symbol-table
                  (make-symbol-table))
                 (current-compile-runtime-sections
                  (make-hash-table-eq))
                 (current-compile-runtime-names
                  (make-hash-table)))
    (verbose "compile " (expander-context-id ctx))
    (if (current-compile-optimize)
      (let-values (((base session opt-overlay class-overlay delta)
                    (optimizer-session-begin! ctx)))
        (parameterize ((current-compile-optimizer-info session)
                       (current-compile-optimizer-overlay opt-overlay)
                       (current-compile-class-methods-overlay class-overlay)
                       (current-compile-optimizer-delta delta))
          (optimize-module-source! ctx)
          (collect-bindings ctx)
          (compile-runtime-code ctx)
          (compile-meta-code ctx)
          (when (current-compile-generate-ssxi)
            (compile-ssxi-code ctx)))
        (optimizer-session-commit! ctx base delta))
      (begin
        (collect-bindings ctx)
        (compile-runtime-code ctx)
        (compile-meta-code ctx)))))

(def (collect-bindings ctx)
  (apply-collect-bindings
   (module-context-code ctx)))

(def (compile-runtime-code ctx)
  (def (compile1 ctx)
    (let* ((code (module-context-code ctx))
           (rtm  (let (idstr (module-id->path-string (expander-context-id ctx)))
                   (string-append idstr "~0")))
           (rtc? (apply-find-runtime-code code)))
      (when rtc?
        (hash-put! (current-compile-runtime-sections) ctx rtm))
      (generate-runtime-code ctx code (and rtc? rtm))))

  (def (context-timestamp ctx)
    (string->symbol
     (string-append (symbol->string (expander-context-id ctx))
                    "::timestamp")))

  (def (generate-runtime-code ctx code rtm)
    (let* ((runtime-code? (and rtm #t))
           (lifts (make-compile-lift-state))
           ((values runtime-code lift-defs)
            (if runtime-code?
              (parameterize ((current-expander-context ctx)
                             (current-expander-phi 0)
                             (current-compile-lift lifts)
                             (current-compile-marks (make-hash-table-eq))
                             (current-compile-identifiers (make-bound-identifier-table))
                             (current-compile-local-counter (box 0))
                             (current-compile-section 0))
                (let* ((rc (apply-generate-runtime code))
                       (ld (compile-lift-state-definitions lifts)))
                  (values rc ld)))
              (values #f #f)))
           (runtime-code
            (and runtime-code?
                 (if (null? lift-defs)
                   runtime-code
                   ['begin lift-defs ... runtime-code])))
           (runtime-code
            (and runtime-code?
                 ['begin `(define ,(context-timestamp ctx) ,(current-compile-timestamp))
                         runtime-code]))
           (loader-code
            (parameterize ((current-expander-context ctx))
              (apply-generate-loader code)))
           (loader-code
            ['begin loader-code (if runtime-code? ['load-module rtm] '(begin))])
           (scm0 (compile-output-file ctx 0 ".scm"))
           (scmrt (compile-output-file ctx #f ".scm"))
           (scms (compile-static-output-file ctx)))
      (if runtime-code?
        (compile-scm-file scm0 runtime-code #f scms (context-timestamp ctx))
        (begin
          (with-output-to-scheme-file/if-changed scms void #f #f)))
      (parameterize ((current-compile-gsc-options #f))
        (compile-scm-file scmrt loader-code))))

  (let (all-modules (cons ctx (lift-nested-modules ctx)))
    (for-each
      (lambda (ctx)
        ;; declarations are module scoped and are not inherited by nested modules
        (parameterize ((current-compile-decls []))
          (compile1 ctx)))
      all-modules)))

(def (compile-meta-code ctx)
  (def (compile-ssi code phi-changed?)
    (let* ((path (compile-output-file ctx #f ".ssi"))
           (prelude
            (let (super (phi-context-super ctx))
              (cond
               ((expander-context-id super) => (cut make-symbol ":" <>))
               (else ':<root>))))
           (ns (module-context-ns ctx))
           (idstr (symbol->string (expander-context-id ctx)))
           (pkg
            (cond
             ((string-rindex idstr #\/)
              => (lambda (x) (string->symbol (substring idstr 0 x))))
             (else #f)))
           (rt (hash-get (current-compile-runtime-sections) ctx)))
      (verbose "compile " path)
      (with-output-to-scheme-file/if-changed path
        (lambda ()
          (displayln "prelude:" " " prelude)
          (when pkg (displayln "package:" " " pkg))
          (displayln "namespace:" " " ns)
          (newline)
          (pretty-print code)
          (when rt
            (pretty-print
             ['%#call ['%#ref 'load-module] ['%#quote rt]])))
        phi-changed?)))

  (def (compile-phi part)
    (match part
      ([phi-ctx phi n code]
       (let (code
             (parameterize ((current-expander-context phi-ctx)
                            (current-expander-phi phi)
                            (current-compile-local-counter (box 0))
                            (current-compile-section n))
               (generate-runtime-phi code)))
         (compile-scm-file (compile-output-file ctx n ".scm") code #t)))))

  (let ((values ssi-code phi-code)
        (generate-meta-code ctx))
    ;; Emit phi >= 1 macro-support files FIRST so any macro body change forces
    ;; the .ssi interface mtime to advance and invalidates downstream importers.
    (let (phi-changed?
          (let lp ((rest phi-code) (changed? #f))
            (match rest
              ([part . rest]
               (lp rest (or (compile-phi part) changed?)))
              (else changed?))))
      (compile-ssi ssi-code phi-changed?))))

(def (compile-ssxi-code ctx)
  (let* ((path (compile-output-file ctx #f ".ssxi.ss"))
         (code (apply-generate-ssxi (module-context-code ctx)))
         (idstr (symbol->string (expander-context-id ctx)))
         (pkg
          (cond
           ((string-rindex idstr #\/)
            => (lambda (x) (string->symbol (substring idstr 0 x))))
           (else #f))))

    (verbose "compile " path)
    (with-output-to-scheme-file/if-changed path
      (lambda ()
        (displayln "prelude: :gerbil/compiler/ssxi")
        (when pkg (displayln "package: " pkg))
        (newline)
        (pretty-print code)))))

(def (generate-meta-code ctx)
  ;; => ssi-code [[phi-ctx phi n phi-code] ...]
  (let* ((state (make-meta-state ctx))
         (ssi-code (apply-generate-meta (module-context-code ctx) state: state)))
    (values ssi-code (meta-state-end! state))))

(def (generate-runtime-phi stx)
  (let (lifts (make-compile-lift-state))
    (parameterize ((current-compile-lift lifts)
                   (current-compile-marks (make-hash-table-eq))
                   (current-compile-identifiers (make-bound-identifier-table)))
      (let* ((code (apply-generate-runtime-phi stx))
             (lift-defs (compile-lift-state-definitions lifts)))
        (if (null? lift-defs)
          code
          ['begin lift-defs ... code])))))

(def (lift-nested-modules ctx)
  (let (modules (box []))
    (apply-lift-modules (module-context-code ctx) modules: modules)
    (reverse (unbox modules))))

;;; utilities
(def (u8vector-find-bytes hay needle)
  (let ((hlen (u8vector-length hay))
        (nlen (u8vector-length needle)))
    (if (or (fx= nlen 0) (fx> nlen hlen))
      #f
      (let ((limit (fx- hlen nlen)))
        (let outer ((i 0))
          (cond
           ((fx> i limit) #f)
           ((let inner ((j 0))
              (cond
               ((fx= j nlen) #t)
               ((fx= (u8vector-ref hay (fx+ i j)) (u8vector-ref needle j))
                (inner (fx1+ j)))
               (else #f)))
            i)
           (else (outer (fx1+ i)))))))))

(def (u8vector-range-equal? a off-a b off-b len)
  (let lp ((i 0))
    (cond
     ((fx= i len) #t)
     ((fx= (u8vector-ref a (fx+ off-a i)) (u8vector-ref b (fx+ off-b i)))
      (lp (fx1+ i)))
     (else #f))))

(def (u8vector-scan-ws-digits-to-rparen v start)
  (let ((len (u8vector-length v)))
    (let skip-ws ((i start) (ws 0))
      (if (fx>= i len)
        #f
        (let (b (u8vector-ref v i))
          (if (or (fx= b 32) (fx= b 10) (fx= b 13) (fx= b 9))
            (skip-ws (fx1+ i) (fx1+ ws))
            (if (fx= ws 0)
              #f
              (let lp ((j i) (digits 0))
                (cond
                 ((fx>= j len) #f)
                 ((let (d (u8vector-ref v j))
                    (and (fx>= d 48) (fx<= d 57)))
                  (lp (fx1+ j) (fx1+ digits)))
                 ((and (fx> digits 0) (fx= (u8vector-ref v j) 41))
                  j)
                 (else #f))))))))))

;; Compare two emitted ~0.scm files byte-for-byte while ignoring ONLY the
;; whitespace/digits inside the canonical `(define <ts-sym> <digits>)` header form (Model 32).
(def (files-byte-equal-ignoring-timestamp? path-a path-b ts-sym)
  (let* ((a (read-file-bytes path-a))
         (b (read-file-bytes path-b))
         (la (u8vector-length a))
         (lb (u8vector-length b)))
    (if (and (fx= la lb) (u8vector-range-equal? a 0 b 0 la))
      #t
      (let* ((marker (string->utf8 (string-append "(define " (object->string ts-sym))))
             (mlen (u8vector-length marker))
             (pa (u8vector-find-bytes a marker))
             (pb (u8vector-find-bytes b marker)))
        (and pa pb
             (fx= pa pb)
             (u8vector-range-equal? a 0 b 0 (fx+ pa mlen))
             (let ((ea (u8vector-scan-ws-digits-to-rparen a (fx+ pa mlen)))
                   (eb (u8vector-scan-ws-digits-to-rparen b (fx+ pb mlen))))
               (and ea eb
                    (let ((rem-a (fx- la ea))
                          (rem-b (fx- lb eb)))
                      (and (fx= rem-a rem-b)
                           (u8vector-range-equal? a ea b eb rem-a))))))))))

;; Canonical compile-options signature for a dynamic `.scm` unit so runtime
;; ~0.scm Early Cutoff works across debug: #t / 'loc / #f while automatically
;; invalidating whenever debug mode, -cc-options, or -ld-options change (Model 32).
(def (gsc-dynamic-opt-sig cc-opts ld-opts link-opts)
  (object->string (list cc-opts ld-opts link-opts)))

;; Verify that existing ~0.scm, static/<mod>.scm, compile-options signature,
;; and native .c/.o (or .o1) outputs are all present and fresh before allowing
;; runtime ~0.scm Early Cutoff (Model 32).
(def (runtime-native-output-fresh? path static-path)
  (and (or (not static-path)
           (and (file-exists? static-path)
                (files-byte-equal? path static-path)))
       (let* ((input (path-expand path))
              (build-home (getenv "GERBIL_BUILD_PREFIX" #f))
              (pkg-libdir (current-compile-bundle-libdir))
              (std-build? (and build-home (not pkg-libdir)))
              (libdir (cond
                       (pkg-libdir
                        (path-expand "" (path-normalize (path-expand pkg-libdir))))
                       (build-home
                        (path-expand "" (path-normalize (path-expand "lib" build-home))))
                       (else #f)))
              (stage-dir (cond
                          (pkg-libdir (path-expand ".bundle-obj" libdir))
                          (build-home (path-expand ".bundle-obj" build-home))
                          (else #f)))
              (norm-input (and (file-exists? input) (path-normalize input))))
         (and norm-input
              (if (and libdir stage-dir
                       (string-prefix? libdir norm-input)
                       (equal? (path-extension norm-input) ".scm")
                       (eq? (current-compilation-target) 'C))
                (let* ((rel (path-strip-extension
                             (substring norm-input (string-length libdir) (string-length norm-input))))
                       (stage-c (path-expand (string-append rel ".c") stage-dir))
                       (stage-opt-sig (string-append (path-strip-extension stage-c) ".opt-sig"))
                       (skip-standalone? (or (and pkg-libdir #t)
                                             (and std-build?
                                                  (or (and (string-prefix? "std/" rel)
                                                           (not (bundle-excluded-std? rel)))
                                                      (bundle-only-gerbil-rel? rel #f)))))
                       (static-name (and std-build? skip-standalone? (shared-static-std0-name rel)))
                       (static-scm (and static-name
                                        (path-expand (string-append "static/" static-name ".scm") libdir)))
                       (expected-sig
                        (let-values (((cc ld link) (split-gsc-compile-args (gsc-compile-file-arguments path #f))))
                          (gsc-dynamic-opt-sig cc ld link)))
                       (sig-ok?
                        (and (file-exists? stage-opt-sig)
                             (equal? (call-with-input-file stage-opt-sig (cut read-line <> #f))
                                     expected-sig))))
                  (cond
                   ((not sig-ok?)
                    #f)
                   ((and std-build? (builtin-static-rel? rel #f))
                    #f)
                   ((and static-scm (file-exists? static-scm))
                    (let* ((out-c (replace-extension-with-c static-scm))
                           (out-o (replace-extension-with-object out-c)))
                      (and (file-exists? out-c)
                           (file-exists? out-o)
                           (not (file-newer? norm-input out-c))
                           (not (file-newer? static-scm out-c))
                           (not (file-newer? out-c out-o)))))
                   (else
                    (let* ((stage-o (replace-extension-with-object stage-c))
                           (out-o1 (string-append (path-strip-extension norm-input) ".o1")))
                      (and (file-exists? stage-o)
                           (not (file-newer? norm-input stage-o))
                           (or skip-standalone?
                               (and (file-exists? out-o1)
                                    (not (file-newer? norm-input out-o1)))))))))
                (and (not (eq? (current-compile-debug) #t))
                     (alet (obj (latest-gambit-object-file (path-strip-extension norm-input)))
                       (not (file-newer? norm-input obj)))))))))

(def (compile-scm-file path code (phi? #f) (static-path #f) (ts-sym #f))
  (verbose "compile " path)
  (let* ((rt-cutoff? #f)
         (changed?
          (if phi?
            (with-output-to-scheme-file/if-changed path
              (lambda ()
                (pretty-print
                 `(declare
                    (block)
                    (standard-bindings)
                    (extended-bindings)
                    (inlining-limit 200)))
                ;; Fall back from single-host to procedure hosts above 8192 labels to
                ;; bound GCC memory on large generated macro-support and runtime units.
                (when (and (eq? (current-compilation-target) 'C)
                           (cond-expand
                            (linux #t)
                            (darwin #t)
                            (else #f)))
                  (pretty-print '(##meta-info cc-options "-D___SINGLE_HOST_LIMIT=8192")))
                (pretty-print code))
              #f
              #f)
            (let ((emit-runtime
                   (lambda ()
                     (pretty-print
                      `(declare
                         (block)
                         (standard-bindings)
                         (extended-bindings)))
                     (when (and (eq? (current-compilation-target) 'C)
                                (cond-expand
                                 (linux (and static-path (not (gerbil-toolchain-static-path? static-path))))
                                 (else #f)))
                       (pretty-print '(##meta-info cc-options "-D___SINGLE_HOST_LIMIT=8192")))
                     (pretty-print code))))
              (if ts-sym
                ;; Model 32: Action-level runtime ~0.scm & static/*.scm Early Cutoff.
                (let ((tmp (next-atomic-tmp-path path))
                      (done? #f))
                  (unwind-protect
                    (begin
                      (with-output-to-file [path: tmp . scheme-file-settings] emit-runtime)
                      (if (and (file-exists? path)
                               (files-byte-equal-ignoring-timestamp? tmp path ts-sym)
                               (runtime-native-output-fresh? path static-path))
                        (begin
                          (delete-file tmp)
                          (set! done? #t)
                          (set! rt-cutoff? #t)
                          (record-compilation-file! path)
                          (when static-path
                            (record-compilation-file! static-path))
                          #f)
                        (begin
                          (rename-file tmp path #t)
                          (set! done? #t)
                          (record-compilation-file! path)
                          #t)))
                    (when (and (not done?) (file-exists? tmp))
                      (with-catch void (lambda () (delete-file tmp))))))
                (begin
                  (with-output-to-scheme-file path emit-runtime)
                  #t))))))
    (when (and static-path (not rt-cutoff?))
      (let ((tmp (next-atomic-tmp-path static-path))
            (moved? #f))
        (unwind-protect
          (begin
            (copy-file path tmp)
            (rename-file tmp static-path #t)
            (set! moved? #t)
            (record-compilation-file! static-path))
          (when (and (not moved?) (file-exists? tmp))
            (with-catch void (lambda () (delete-file tmp)))))))
    (unless (or rt-cutoff?
                (and phi? (not changed?) (phi-native-output-fresh? path)))
      (cond
       ((and (current-compile-invoke-gsc) (current-compilation-output))
        => (lambda (output)
             (let* ((input (path-expand path))
                    (program (string-copy (gerbil-gsc)))
                    (cwd (string-copy (current-directory)))
                    (args (map string-copy (gsc-compile-file-arguments path phi?)))
                    (env (map (lambda (entry) (string-append (car entry) "=" (cdr entry)))
                              (get-environment-variables))))
               (with-lock (vector-ref output 0)
                 (lambda ()
                   (when (hash-get (vector-ref output 3) input)
                     (error "Duplicate native compilation input" input))
                   (hash-put! (vector-ref output 3) input #t)
                   (vector-set! output 2
                     (cons [program cwd input phi? args env]
                           (vector-ref output 2))))))))
       ((current-compile-invoke-gsc)
        (let (compile-it
              (lambda ()
                (gsc-compile-file path phi?)))
          (if (current-compile-parallel)
            (add-compile-job! compile-it `(compile-file ,path) []
                              (file-info-size (file-info path)))
            (compile-it))))))
    changed?))

(def (gsc-link-options (phi? #f))
  (let lp ((rest (current-compile-gsc-options)) (opts []))
    (match rest
      (["-cc-options" _ . rest]
       (lp rest opts))
      (["-ld-options" _ . rest]
       (lp rest opts))
      ([opt . rest]
       (lp rest (cons opt opts)))
      (else
       (case (current-compile-debug)
         ((loc)
          ["-debug-location" "-track-scheme" (reverse opts) ...])
         ((#f)
          (reverse opts))
         (else
          ["-debug-source" "-track-scheme" (reverse opts) ...]))))))

(def (gsc-cc-options (phi? #f) static: (static? #f))
  (if phi?
    (if (and (current-compile-debug) (not (eq? (current-compile-debug) 'loc)))
      ["-cc-options" "-g"]
      [])
    (let lp ((rest (current-compile-gsc-options)) (opts []))
      (match rest
        (["-cc-options" (and opt "-Bstatic") . rest]
         (if static?
           (lp rest (cons* opt "-cc-options" opts))
           (lp rest opts)))
        (["-cc-options" opt . rest]
         (lp rest (cons* opt "-cc-options" opts)))
        (["-ld-options" _ . rest]
         (lp rest opts))
        ([_ . rest]
         (lp rest opts))
        (else
         (if (and (current-compile-debug) (not (eq? (current-compile-debug) 'loc)))
           ["-cc-options" "-g" (reverse! opts) ...]
           (reverse! opts)))))))

(def (gsc-ld-options (phi? #f) static: (static? #f))
  (if phi?
    []
    (let lp ((rest (current-compile-gsc-options)) (opts []))
      (match rest
        (["-ld-options" (and opt "-static") . rest]
         (if static?
           (lp rest (cons* opt "-ld-options" opts))
           (lp rest opts)))
        (["-ld-options" opt . rest]
         (lp rest (cons* opt "-ld-options" opts)))
        (["-cc-options" _ . rest]
         (lp rest opts))
        ([_ . rest]
         (lp rest opts))
        (else
         (reverse! opts))))))

(def (gsc-static-include-options staticdir)
  (let (user-staticdir
        (path-expand
            (path-expand "lib/static" (gerbil-path))))
    ["-cc-options" (string-append "-I " staticdir " -I "  user-staticdir)]))

(def (gcc-ld-options)
    (let lp ((rest (current-compile-gsc-options)) (opts []))
      (match rest
        (["-cc-options" _ . rest]
         (lp rest opts))
        (["-ld-options" opt . rest]
         (lp rest
             (append opts (filter not-string-empty? (string-split opt #\space)))))
        ([_ . rest]
         (lp rest opts))
        (else opts))))

(def (not-string-empty? str)
  (not (string-empty? str)))

(def (replace-extension path ext)
  (string-append (path-strip-extension path) ext))

(def (replace-extension-with-c path)
  (replace-extension path ".c"))

(def (replace-extension-with-object path)
  (replace-extension path compiler-obj-suffix))

(def (gerbil-toolchain-static-path? path)
  (string-prefix?
   (string-append (path-expand "lib/static"
                               (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
                  "/")
   (path-expand path)))

(def (gsc-compile-file-arguments path phi?)
  (let ((gsc-link-opts (gsc-link-options phi?))
        (gsc-cc-opts (gsc-cc-options phi?))
        (gsc-ld-opts (gsc-ld-options phi?)))
    [gsc-cc-opts ... gsc-ld-opts ... gsc-link-opts ... path]))

(def (split-gsc-compile-args args)
  (let loop ((rest args) (cc []) (ld []) (link []))
    (match rest
      ([_] (values (reverse cc) (reverse ld) (reverse link)))
      (["-cc-options" val . tail]
       (loop tail (cons* val "-cc-options" cc) ld link))
      (["-ld-options" val . tail]
       (loop tail cc
             (foldl cons ld (filter not-string-empty? (string-split val #\space)))
             link))
      ([opt . tail]
       (loop tail cc ld (cons opt link)))
      (else (values (reverse cc) (reverse ld) (reverse link))))))

(def bundle-excluded-std-prefixes
  '("std/foreign-test-support"
    "std/gambit-sharp"))

(def (bundle-excluded-std? rel)
  (ormap (lambda (prefix) (string-prefix? prefix rel))
         bundle-excluded-std-prefixes))

;; Strictly recognize a pure Gerbil module loader .scm file consisting solely of
;; (declare ...), nested (begin ...), and (load-module "<string>") forms.
;; Returns the ordered list of dependency strings if pure, or #f otherwise.
;; Streams forms and aborts on the first non-loader form so large compiled
;; `.scm` files are rejected in O(1) without reading their full bodies (Model 30).
(def (extract-pure-loader-deps path)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (call-with-input-file path
       (lambda (port)
         (let ((deps [])
               (pure? #t)
               (saw-form? #f))
           (def (walk e)
             (when pure?
               (cond
                ((not (pair? e))
                 (set! pure? #f))
                ((eq? (car e) 'declare)
                 (void))
                ((eq? (car e) 'begin)
                 (let lp ((rest (cdr e)))
                   (cond
                    ((null? rest) (void))
                    ((pair? rest)
                     (walk (car rest))
                     (lp (cdr rest)))
                    (else (set! pure? #f)))))
                ((and (eq? (car e) 'load-module)
                      (pair? (cdr e))
                      (null? (cddr e))
                      (string? (cadr e)))
                 (set! deps (cons (cadr e) deps)))
                (else
                 (set! pure? #f)))))
           (let lp ()
             (when pure?
               (let (e (read port))
                 (unless (eof-object? e)
                   (set! saw-form? #t)
                   (walk e)
                   (lp)))))
           (and saw-form? pure? (reverse deps))))))))

(def +gambuild-obj-config-cache+ (make-hash-table))
(def +gambuild-dyn-config-cache+ (make-hash-table))

(def (string-contains-sub? str sub)
  (let ((slen (string-length str))
        (nlen (string-length sub)))
    (let lp ((i 0))
      (and (fx<= (fx+ i nlen) slen)
           (or (string=? (substring str i (fx+ i nlen)) sub)
               (lp (fx1+ i)))))))

(def (env-list-ref env name)
  (and (list? env)
       (let (prefix (string-append name "="))
         (let loop ((rest env))
           (match rest
             ([entry . tail]
              (if (string-prefix? prefix entry)
                (substring entry (string-length prefix) (string-length entry))
                (loop tail)))
             (else #f))))))

(def (simple-shell-flags? str)
  (let (len (string-length str))
    (let loop ((i 0))
      (if (fx< i len)
        (let (c (string-ref str i))
          (if (or (eqv? c #\") (eqv? c #\') (eqv? c #\$) (eqv? c #\`) (eqv? c #\\))
            #f
            (loop (fx1+ i))))
        #t))))

(def (split-simple-flags str)
  (and (string? str)
       (simple-shell-flags? str)
       (let* ((normalized
               (string-map (lambda (c)
                             (if (or (eqv? c #\tab) (eqv? c #\newline) (eqv? c #\return))
                               #\space
                               c))
                           str))
              (parts (filter not-string-empty? (string-split normalized #\space))))
         parts)))

(def (query-gambuild-var gambuild var environment)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (let* ((proc (open-process [path: gambuild arguments: [var]
                                       (if environment [environment: environment] []) ...
                                       stdout-redirection: #t
                                       stderr-redirection: #f]))
            (out (read-line proc #f))
            (status (process-status proc)))
       (close-port proc)
       (and (zero? status) (string? out) out)))))

(def (gambuild-obj-config program environment)
  (cond-expand
    (visualc #f)
    (else
     (let* ((prog-dir (path-directory (path-expand program)))
            (gambuild (path-expand "gambuild-C" prog-dir))
            (corcxx (if environment
                      (env-list-ref environment "CORCXXFLAGS_GAMBUILD")
                      (getenv "CORCXXFLAGS_GAMBUILD" #f)))
            (cache-key (cons gambuild corcxx)))
       (with-driver-mutex
        (cond
         ((hash-key? +gambuild-obj-config-cache+ cache-key)
          (hash-ref +gambuild-obj-config-cache+ cache-key))
         (else
          (let* ((prefix-dir (path-directory (path-strip-trailing-directory-separator prog-dir)))
                 (incdir (path-expand "include" prefix-dir))
                 (cfg
                  (and (file-exists? gambuild)
                       (file-exists? (path-expand "gambit.h" incdir))
                       (let* ((cc-raw (query-gambuild-var gambuild "C_COMPILER" environment))
                              (cc-parts (split-simple-flags cc-raw))
                              (opt-parts (split-simple-flags (query-gambuild-var gambuild "FLAGS_OPT" environment)))
                              (obj-parts (split-simple-flags (query-gambuild-var gambuild "FLAGS_OBJ" environment)))
                              (def-parts (split-simple-flags (query-gambuild-var gambuild "DEFS_OBJ" environment))))
                         (and cc-parts (= (length cc-parts) 1)
                              opt-parts obj-parts def-parts
                              [(car cc-parts)
                               (append opt-parts obj-parts def-parts
                                       [(string-append "-I" incdir)])])))))
            (hash-put! +gambuild-obj-config-cache+ cache-key cfg)
            cfg))))))))

;; Scan only the #ifdef ___LINKER_INFO header block at the top of a gsc-generated
;; .c file for gambuild meta-info directives. Returns a list of plain flags, or
;; #f to fall back to gsc -obj when pkg-config or conditional cc-options exist.
(def (extract-c-meta-cc-options c-path)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (call-with-input-file c-path
       (lambda (port)
         (let (first (read-line port))
           (if (not (equal? first "#ifdef ___LINKER_INFO"))
             []
             (let ((cc-prefix " #|*/\"*/\"cc-options|#")
                   (pkg-prefix " #|*/\"*/\"pkg-config"))
               (let loop ((acc []))
                 (let (line (read-line port))
                   (cond
                    ((or (eof-object? line) (equal? line "#else"))
                     (reverse acc))
                    ((string-prefix? pkg-prefix line)
                     #f)
                    ((string-prefix? cc-prefix line)
                     (let* ((rest (substring line (string-length cc-prefix) (string-length line)))
                            (val (and (> (string-length rest) 0)
                                      (eqv? (string-ref rest 0) #\")
                                      (call-with-input-string rest read)))
                            (flags (and (string? val) (split-simple-flags val))))
                       (if flags
                         (loop (append (reverse flags) acc))
                         #f)))
                    (else (loop acc)))))))))))))

(def (flatten-gsc-cc-options cc-opts)
  (let loop ((rest cc-opts) (acc []))
    (match rest
      ([] (reverse acc))
      (["-cc-options" val . tail]
       (let (flags (split-simple-flags val))
         (if flags
           (loop tail (append (reverse flags) acc))
           #f)))
      (else #f))))

(defstruct gsc-worker (proc key seq jobs gen))

(def +gsc-worker-pool-mx+ (make-mutex 'compiler/gsc-worker-pool))
(def +gsc-worker-pool+ (make-hash-table))
(def +gsc-worker-pool-gen+ 0)
(def +gsc-worker-max-jobs+ 64)
(def +pending-exe-temp-dirs+ [])

(def (register-exe-temp-dir! dir)
  (with-driver-mutex
   (set! +pending-exe-temp-dirs+ (cons dir +pending-exe-temp-dirs+))))

(def (cleanup-exe-temp-dirs!)
  (let (temp-dirs
        (with-driver-mutex
         (let (ds +pending-exe-temp-dirs+)
           (set! +pending-exe-temp-dirs+ [])
           ds)))
    (for-each (lambda (dir)
                (when (file-exists? dir)
                  (delete-directory* dir)))
              temp-dirs)))

(register-compile-executor-cleanup! cleanup-exe-temp-dirs!)

;; Persistent gsc -i loop: compiles Scheme files via compile-file-to-target
;; without re-spawning gsc and re-parsing _gambit#.scm on every module.
;; Saves/restores ##cond-expand-features, ##interaction-cte, current-directory,
;; and current-readtable via dynamic-wind around every compilation, captures
;; compiler diagnostics into a string returned in the framed reply (preventing
;; protocol corruption and avoiding duplicate diagnostics on compile errors),
;; and checks (string? res) so internal c#cf errors never report ok.
(def +gsc-worker-loop-expr+
  (string-append
   "(let ((proto-in (current-input-port))"
   "      (proto-out (current-output-port))"
   "      (base-rt (##readtable-copy (current-readtable))))"
   "  (let loop ()"
   "    (let ((req (read proto-in)))"
   "      (if (not (eof-object? req))"
   "        (let* ((seq (car req))"
   "               (cwd (cadr req))"
   "               (scm (caddr req))"
   "               (out (cadddr req))"
   "               (opts (car (cddddr req)))"
   "               (diag-port (open-output-string))"
   "               (saved-features (##cond-expand-features))"
   "               (saved-cte ##interaction-cte)"
   "               (saved-dir (current-directory))"
   "               (saved-rt (current-readtable))"
   "               (status"
   "                (dynamic-wind"
   "                  (lambda () #f)"
   "                  (lambda ()"
   "                    (with-exception-catcher"
   "                      (lambda (e)"
   "                        (display-exception e diag-port)"
   "                        (quote err))"
   "                      (lambda ()"
   "                        (current-directory cwd)"
   "                        (current-readtable (##readtable-copy base-rt))"
   "                        (parameterize ((current-error-port diag-port)"
   "                                       (current-output-port diag-port))"
   "                          (let ((res (compile-file-to-target scm output: out options: opts)))"
   "                            (if (and (string? res) (file-exists? out))"
   "                              (quote ok)"
   "                              (quote err)))))))"
   "                  (lambda ()"
   "                    (##cond-expand-features saved-features)"
   "                    (set! ##interaction-cte saved-cte)"
   "                    (current-directory saved-dir)"
   "                    (current-readtable saved-rt)))))"
   "          (write (list (quote gerbil-gsc-reply) seq status (get-output-string diag-port)) proto-out)"
   "          (newline proto-out)"
   "          (force-output proto-out)"
   "          (loop))))))"))

(def (gsc-worker-close! w)
  (let (proc (gsc-worker-proc w))
    (with-catch void (lambda () (close-output-port proc)))
    (with-catch void (lambda () (process-status proc)))
    (with-catch void (lambda () (close-port proc)))))

(def (gsc-worker-pool-shutdown!)
  (let (all-workers
        (with-lock +gsc-worker-pool-mx+
          (lambda ()
            (set! +gsc-worker-pool-gen+ (fx1+ +gsc-worker-pool-gen+))
            (let (ws [])
              (hash-for-each (lambda (_ bucket) (set! ws (append bucket ws)))
                             +gsc-worker-pool+)
              (hash-clear! +gsc-worker-pool+)
              ws))))
    (for-each gsc-worker-close! all-workers)))

(def (gsc-worker-checkout key program init-e-args environment)
  (let-values (((idle gen)
                (with-lock +gsc-worker-pool-mx+
                  (lambda ()
                    (let (bucket (hash-ref +gsc-worker-pool+ key []))
                      (if (pair? bucket)
                        (begin
                          (hash-put! +gsc-worker-pool+ key (cdr bucket))
                          (values (car bucket) +gsc-worker-pool-gen+))
                        (values #f +gsc-worker-pool-gen+)))))))
    (or idle
        (let (proc (open-process
                    [path: program
                     ;; Pin each persistent gsc -i worker to 1 OS processor so N parallel
                     ;; workers run 1:1 on N cores instead of N * default-SMP-procs threads.
                     arguments: (append (if (gerbil-runtime-smp?) '("-:p1" "-i") '("-i"))
                                        init-e-args ["-e" +gsc-worker-loop-expr+])
                     (if environment [environment: environment] []) ...
                     stdin-redirection: #t
                     stdout-redirection: #t
                     stderr-redirection: #f]))
          (make-gsc-worker proc key 0 0 gen)))))

(def (gsc-worker-return! w)
  (if (fx>= (gsc-worker-jobs w) +gsc-worker-max-jobs+)
    (gsc-worker-close! w)
    (let (stale?
          (with-lock +gsc-worker-pool-mx+
            (lambda ()
              (if (fx= (gsc-worker-gen w) +gsc-worker-pool-gen+)
                (let (key (gsc-worker-key w))
                  (hash-put! +gsc-worker-pool+ key
                             (cons w (hash-ref +gsc-worker-pool+ key [])))
                  #f)
                #t))))
      (when stale?
        (gsc-worker-close! w)))))

(def (safe-gsc-init-expr? expr)
  (and (string? expr)
       (or (string-prefix? "(include " expr)
           (string-prefix? "(define-cond-expand-feature" expr))))

;; Strictly parse `gsc -c` CLI arguments into persistent-worker parameters.
;; Returns (scm-abs out-abs init-e-args opts) on exact match, or #f to fall
;; back transparently to a cold `gsc` subprocess.
(def (parse-gsc-compile-to-c-args args)
  (let loop ((rest args) (has-c? #f) (out #f) (init-e []) (opts []) (input #f))
    (match rest
      ([]
       (if (and has-c? input)
         (let* ((scm-abs (path-expand input))
                (out-abs (if out
                           (path-expand out)
                           (replace-extension-with-c scm-abs))))
           (if (or (string-suffix? "/" out-abs)
                   (and (file-exists? out-abs)
                        (eq? (file-type out-abs) 'directory)))
             #f
             (list scm-abs out-abs (reverse init-e) (reverse opts))))
         #f))
      (["-c" . tail]
       (loop tail #t out init-e opts input))
      (["-o" val . tail]
       (if out #f (loop tail has-c? val init-e opts input)))
      (["-target" "C" . tail]
       (loop tail has-c? out init-e opts input))
      (["-module-ref" val . tail]
       (loop tail has-c? out init-e (cons (list 'module-ref (string->symbol val)) opts) input))
      (["-linker-name" val . tail]
       (loop tail has-c? out init-e (cons (list 'linker-name val) opts) input))
      (["-debug" . tail]
       (loop tail has-c? out init-e (cons 'debug opts) input))
      (["-debug-location" . tail]
       (loop tail has-c? out init-e (cons 'debug-location opts) input))
      (["-debug-source" . tail]
       (loop tail has-c? out init-e (cons 'debug-source opts) input))
      (["-debug-environments" . tail]
       (loop tail has-c? out init-e (cons 'debug-environments opts) input))
      (["-track-scheme" . tail]
       (loop tail has-c? out init-e (cons 'track-scheme opts) input))
      (["-warnings" . tail]
       (loop tail has-c? out init-e (cons 'warnings opts) input))
      (["-verbose" . tail]
       (loop tail has-c? out init-e (cons 'verbose opts) input))
      (["-report" . tail]
       (loop tail has-c? out init-e (cons 'report opts) input))
      (["-e" expr . tail]
       (if (safe-gsc-init-expr? expr)
         (loop tail has-c? out (cons* expr "-e" init-e) opts input)
         #f))
      ([arg . tail]
       (if (or (string-prefix? "-" arg) input)
         #f
         (loop tail has-c? out init-e opts arg))))))

;; Compile a Scheme source file to C using a pooled persistent `gsc -i` worker
;; when eligible, transparently falling back to cold `gsc` on unsupported flags,
;; worker failure, or compiler errors (preserving exact native diagnostics).
(def (gsc-compile-to-c program args (environment #f))
  (let (parsed (parse-gsc-compile-to-c-args args))
    (if (not parsed)
      (invoke program args environment: environment)
      (match parsed
        ([scm-abs out-abs init-e-args opts]
         (let* ((prog-abs (path-expand program))
                (key (list prog-abs init-e-args environment))
                (w (with-catch (lambda (_) #f)
                     (lambda () (gsc-worker-checkout key program init-e-args environment)))))
           (if (not w)
             (invoke program args environment: environment)
             (let* ((seq (fx1+ (gsc-worker-seq w)))
                    (proc (gsc-worker-proc w))
                    (reply
                     (with-catch
                      (lambda (_) #f)
                      (lambda ()
                        (set! (gsc-worker-seq w) seq)
                        (set! (gsc-worker-jobs w) (fx1+ (gsc-worker-jobs w)))
                        (write (list seq (current-directory) scm-abs out-abs opts) proc)
                        (newline proc)
                        (force-output proc)
                        (read proc)))))
               (match reply
                 (['gerbil-gsc-reply rseq 'ok diag]
                  (when (eqv? rseq seq)
                    (when (and (string? diag) (not (string-empty? diag)))
                      (display diag (current-error-port)))
                    (gsc-worker-return! w))
                  (unless (eqv? rseq seq)
                    (gsc-worker-close! w)
                    (when (file-exists? out-abs)
                      (with-catch void (lambda () (delete-file out-abs))))
                    (invoke program args environment: environment)))
                 (['gerbil-gsc-reply rseq 'err diag]
                  (gsc-worker-close! w)
                  (when (file-exists? out-abs)
                    (with-catch void (lambda () (delete-file out-abs))))
                  (if (and (eqv? rseq seq) (string? diag) (not (string-empty? diag)))
                    (begin
                      (display diag (current-error-port))
                      (raise-compile-error "Compilation error; gsc compile-file-to-target failed"
                                           [program . args]
                                           diag))
                    (invoke program args environment: environment)))
                 (else
                  (gsc-worker-close! w)
                  (when (file-exists? out-abs)
                    (with-catch void (lambda () (delete-file out-abs))))
                  (invoke program args environment: environment)))))))))))

(register-compile-executor-cleanup! gsc-worker-pool-shutdown!)
(##add-exit-job! gsc-worker-pool-shutdown!)

;; Compile a gsc-generated .c file to .o directly via the C compiler recorded in
;; gambuild-C, avoiding per-file gsc + /bin/sh gambuild-C + grep/sed forks.
;; Transparently falls back to `gsc -obj` for complex meta-info or quoted flags.
(def (gsc-compile-object program c-path cc-opts (environment #f))
  (let* ((cfg (gambuild-obj-config program environment))
         (extra-flags (and cfg (flatten-gsc-cc-options cc-opts)))
         (meta-flags (and extra-flags (extract-c-meta-cc-options c-path))))
    (if (and cfg extra-flags meta-flags)
      (let ((cc (car cfg))
            (base-flags (cadr cfg))
            (o-path (replace-extension-with-object c-path)))
        (invoke cc
                [base-flags ... "-c" "-o" o-path
                 extra-flags ... meta-flags ... c-path]
                environment: environment))
      (invoke program
              ["-obj" cc-opts ... c-path]
              environment: environment))))

(def (gambuild-dyn-config program environment)
  (cond-expand
    (visualc #f)
    (else
     (let* ((prog-dir (path-directory (path-expand program)))
            (gambuild (path-expand "gambuild-C" prog-dir))
            (corcxx (if environment
                      (env-list-ref environment "CORCXXFLAGS_GAMBUILD")
                      (getenv "CORCXXFLAGS_GAMBUILD" #f)))
            (ldflags (if environment
                       (env-list-ref environment "LDFLAGS_GAMBUILD")
                       (getenv "LDFLAGS_GAMBUILD" #f)))
            (cache-key (list gambuild corcxx ldflags)))
       (with-driver-mutex
        (cond
         ((hash-key? +gambuild-dyn-config-cache+ cache-key)
          (hash-ref +gambuild-dyn-config-cache+ cache-key))
         (else
          (let* ((prefix-dir (path-directory (path-strip-trailing-directory-separator prog-dir)))
                 (incdir (path-expand "include" prefix-dir))
                 (build-dyn (and (file-exists? gambuild)
                                 (file-exists? (path-expand "gambit.h" incdir))
                                 (query-gambuild-var gambuild "BUILD_DYN" environment)))
                 (standard-dyn?
                  (and (string? build-dyn)
                       (string-contains-sub? build-dyn "BUILD_DYN_OUTPUT_FILENAME_PARAM")
                       (not (string-contains-sub? build-dyn "GAMBITDIR_LIB"))
                       (not (string-contains-sub? build-dyn "${LIBS}"))))
                 (cfg
                  (and standard-dyn?
                       (let* ((cc-raw (query-gambuild-var gambuild "C_COMPILER" environment))
                              (cc-parts (split-simple-flags cc-raw))
                              (opt-parts (split-simple-flags (query-gambuild-var gambuild "FLAGS_OPT" environment)))
                              (dyn-parts (split-simple-flags (query-gambuild-var gambuild "FLAGS_DYN" environment)))
                              (def-parts (split-simple-flags (query-gambuild-var gambuild "DEFS_DYN" environment))))
                         (and cc-parts (= (length cc-parts) 1)
                              opt-parts dyn-parts def-parts
                              [(car cc-parts)
                               (append opt-parts dyn-parts def-parts
                                       [(string-append "-I" incdir)])])))))
            (hash-put! +gambuild-dyn-config-cache+ cache-key cfg)
            cfg))))))))

;; Scan #ifdef ___LINKER_INFO header for plain cc-options, ld-options-prelude,
;; and ld-options. Returns (cc-flags ld-pre-flags ld-flags) or #f to fall back
;; to cold `gsc` when pkg-config or conditional/quoted meta-info is present.
(def (extract-c-meta-dyn-options c-path)
  (def (parse-meta-string line prefix)
    (let* ((rest (substring line (string-length prefix) (string-length line)))
           (val (and (> (string-length rest) 0)
                     (eqv? (string-ref rest 0) #\")
                     (call-with-input-string rest read))))
      (and (string? val) (split-simple-flags val))))
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (call-with-input-file c-path
       (lambda (port)
         (let (first (read-line port))
           (if (not (equal? first "#ifdef ___LINKER_INFO"))
             (list [] [] [])
             (let ((cc-prefix " #|*/\"*/\"cc-options|#")
                   (ld-pre-prefix " #|*/\"*/\"ld-options-prelude|#")
                   (ld-prefix " #|*/\"*/\"ld-options|#")
                   (pkg-prefix " #|*/\"*/\"pkg-config"))
               (let loop ((cc []) (ld-pre []) (ld []))
                 (let (line (read-line port))
                   (cond
                    ((or (eof-object? line) (equal? line "#else"))
                     (list (reverse cc) (reverse ld-pre) (reverse ld)))
                    ((string-prefix? pkg-prefix line)
                     #f)
                    ((string-prefix? cc-prefix line)
                     (let (flags (parse-meta-string line cc-prefix))
                       (if flags (loop (append (reverse flags) cc) ld-pre ld) #f)))
                    ((string-prefix? ld-pre-prefix line)
                     (let (flags (parse-meta-string line ld-pre-prefix))
                       (if flags (loop cc (append (reverse flags) ld-pre) ld) #f)))
                    ((string-prefix? ld-prefix line)
                     (let (flags (parse-meta-string line ld-prefix))
                       (if flags (loop cc ld-pre (append (reverse flags) ld)) #f)))
                    (else (loop cc ld-pre ld)))))))))))))

(def (next-gambit-object-file base)
  (let (prefix (string-append base ".o"))
    (let lp ((n 1))
      (let (candidate (string-append prefix (number->string n)))
        (if (file-exists? candidate)
          (lp (fx1+ n))
          candidate)))))

(def (latest-gambit-object-file base)
  (let (prefix (string-append base ".o"))
    (let lp ((n 1) (last #f))
      (let (candidate (string-append prefix (number->string n)))
        (if (file-exists? candidate)
          (lp (fx1+ n) candidate)
          last)))))

(def (read-file-bytes path)
  (let* ((size (file-info-size (file-info path)))
         (buf (make-u8vector size)))
    (call-with-input-file [path: path]
      (lambda (port)
        (let lp ((off 0))
          (if (fx< off size)
            (let (n (read-subu8vector buf off size port))
              (if (fx> n 0)
                (lp (fx+ off n))
                (subu8vector buf 0 off)))
            buf))))))

;; Native phi>=1 early-cutoff freshness check (Model 24):
;; True only when the compiled native object already exists on disk and is
;; at least as new as the unchanged phi .scm file (deleted .o forces recompile).
(def (phi-native-output-fresh? path)
  (let* ((input (path-expand path))
         (build-home (getenv "GERBIL_BUILD_PREFIX" #f))
         (pkg-libdir (current-compile-bundle-libdir))
         (std-build? (and build-home (not pkg-libdir)))
         (libdir (cond
                  (pkg-libdir
                   (path-expand "" (path-normalize (path-expand pkg-libdir))))
                  (build-home
                   (path-expand "" (path-normalize (path-expand "lib" build-home))))
                  (else #f)))
         (stage-dir (cond
                     (pkg-libdir (path-expand ".bundle-obj" libdir))
                     (build-home (path-expand ".bundle-obj" build-home))
                     (else #f)))
         (norm-input (and (file-exists? input) (path-normalize input))))
    (and norm-input
         (if (and libdir stage-dir
                  (string-prefix? libdir norm-input)
                  (equal? (path-extension norm-input) ".scm")
                  (eq? (current-compilation-target) 'C))
           (let* ((rel (path-strip-extension
                        (substring norm-input (string-length libdir) (string-length norm-input))))
                  (stage-c (path-expand (string-append rel ".c") stage-dir))
                  (stage-o (replace-extension-with-object stage-c))
                  (skip-standalone? (or (and pkg-libdir #t)
                                        (and std-build?
                                             (or (and (string-prefix? "std/" rel)
                                                      (not (bundle-excluded-std? rel)))
                                                 (bundle-only-gerbil-rel? rel #t)))))
                  (out-o1 (string-append (path-strip-extension norm-input) ".o1")))
             (and (file-exists? stage-o)
                  (not (file-newer? norm-input stage-o))
                  (or skip-standalone?
                      (and (file-exists? out-o1)
                           (not (file-newer? norm-input out-o1))))))
           (alet (obj (latest-gambit-object-file (path-strip-extension norm-input)))
             (not (file-newer? norm-input obj)))))))

(def (delete-compiled-objects! base)
  (let (prefix (string-append base ".o"))
    (let lp ((n 1))
      (let (candidate (string-append prefix (number->string n)))
        (when (file-exists? candidate)
          (delete-file candidate)
          (lp (fx1+ n)))))))

(def (split-gsc-standalone-args args)
  (let loop ((rest args) (cc []) (ld []) (link []))
    (match rest
      ([_]
       (list (reverse cc) (reverse ld) (reverse link)))
      (["-cc-options" val . tail]
       (let (flags (split-simple-flags val))
         (if flags
           (loop tail (append (reverse flags) cc) ld link)
           #f)))
      (["-ld-options" val . tail]
       (let (flags (split-simple-flags val))
         (if flags
           (loop tail cc (append (reverse flags) ld) link)
           #f)))
      ([opt . tail]
       (if (member opt '("-o" "-obj" "-exe" "-link" "-keep-c" "-cc"
                         "-ld-options-prelude" "-pkg-config" "-pkg-config-path"
                         "-prelude" "-postlude"))
         #f
         (loop tail cc ld (cons opt link))))
      (else #f))))

;; Fast standalone .scm -> .oN compilation using the persistent gsc -i worker
;; pool + direct C compilation (bypassing /bin/sh gambuild-C) with -O0 for phi
;; phases. Transparently falls back to cold `gsc` for unsupported flags or
;; complex meta-info, and cleans up temporary .tmp.c on both success and error.
(def (gsc-compile-standalone-dyn program input phi? args (environment #f))
  (let* ((norm-input (and (file-exists? input)
                          (equal? (path-extension input) ".scm")
                          (path-normalize input)))
         (cfg (and norm-input (gambuild-dyn-config program environment)))
         (split (and cfg (split-gsc-standalone-args args))))
    (if (not split)
      (invoke program args environment: environment)
      (match split
        ([cc-flags ld-flags link-opts]
         (let* ((out-oN (next-gambit-object-file (path-strip-extension norm-input)))
                (out-name (path-strip-directory out-oN))
                (mod-ref (path-strip-extension out-name))
                (tmp-c (string-append out-oN ".tmp.c"))
                (gsc-c-args ["-c" "-o" tmp-c
                             "-module-ref" mod-ref
                             "-linker-name" out-name
                             link-opts ... norm-input]))
           (if (not (parse-gsc-compile-to-c-args gsc-c-args))
             (invoke program args environment: environment)
             (let (fallback? #f)
               (unwind-protect
                 (begin
                   (gsc-compile-to-c program gsc-c-args environment)
                   (let (meta (extract-c-meta-dyn-options tmp-c))
                     (if (not meta)
                       (set! fallback? #t)
                       (match meta
                         ([meta-cc meta-ld-pre meta-ld]
                          (let ((cc (car cfg))
                                (base-flags (cadr cfg)))
                            (invoke cc
                                    [base-flags ...
                                     (if phi? ["-O0"] []) ...
                                     "-o" out-oN
                                     cc-flags ... meta-cc ... meta-ld-pre ...
                                     tmp-c
                                     ld-flags ... meta-ld ...]
                                    environment: environment)))))))
                 (when (file-exists? tmp-c)
                   (with-catch void (lambda () (delete-file tmp-c)))))
               (when fallback?
                 (invoke program args environment: environment))))))))))

(def (rel-matches-prefix? rel pfx)
  (let ((n (string-length rel))
        (plen (string-length pfx)))
    (and (string-prefix? pfx rel)
         (or (fx= n plen)
             (eqv? (string-ref rel plen) #\/)
             (eqv? (string-ref rel plen) #\~)))))

;; Phase-0 runtime, expander, and compiler modules statically linked into
;; bin/gerbil (gxi/gxc) and libgerbil (excluded from libgerbil-std.o1).
;; Keeping gerbil/core/* and all ~1+ phi phases in libgerbil-std.o1 preserves
;; single-dlopen macro expansion without duplicating builtin ~0 C code.
(def (builtin-static-rel? rel (phi? #f))
  (and (not phi?)
       (or (rel-matches-prefix? rel "gerbil/runtime")
           (rel-matches-prefix? rel "gerbil/expander")
           (rel-matches-prefix? rel "gerbil/compiler"))))

;; Stage1 core/base modules and phi>0 syntax phases bundled into libgerbil-std.o1.
;; Excludes lang (gerbil/polydactyl) and tools (gerbil/tools/*) so standalone
;; ./build.sh lang and ./build.sh tools keep working independently.
(def (bundle-only-gerbil-rel? rel (phi? #f))
  (or (rel-matches-prefix? rel "gerbil/core")
      (rel-matches-prefix? rel "gerbil/base")
      (and phi?
           (or (rel-matches-prefix? rel "gerbil/runtime")
               (rel-matches-prefix? rel "gerbil/expander")
               (rel-matches-prefix? rel "gerbil/compiler")))))

;; Map a bundle-only std/<mod>~0 relative path to its canonical static module
;; stem (std__<mod>) so stdlib, libgerbil-std.o1, and libgerbil.{dylib,so}
;; compile and link one shared -D___DYNAMIC -fPIC object instead of compiling
;; the same Scheme/C module twice.
(def (shared-static-std0-name rel)
  (and (string-prefix? "std/" rel)
       (string-suffix? "~0" rel)
       (not (bundle-excluded-std? rel))
       (string-join
        (string-split (substring rel 0 (fx- (string-length rel) 2)) #\/)
        "__")))

;; Compile each dynamic library .scm once into a relocatable -D___DYNAMIC -fPIC
;; object under .bundle-obj (or lib/static for shared std/*~0 modules) so
;; build-bundle.ss, build-libgerbil.ss, and std/make link without compiling C
;; sources a second time.
;; For bundle-managed libraries (Gerbil's own std/*, core/base, and downstream
;; std/make packages under pkg-libdir), skip compiling pure loader shims and
;; skip linking redundant standalone .o1 images; loader.ss resolves them directly
;; from libgerbil-std.o1 / libgerbil-bundle.o1 with zero disk SHA-256 reads while
;; still honoring any manual standalone gxc disk .oN override.
(def (gsc-compile-dynamic-file program input phi? args (environment #f))
  (let* ((build-home (getenv "GERBIL_BUILD_PREFIX" #f))
         (pkg-libdir (current-compile-bundle-libdir))
         (std-build? (and build-home (not pkg-libdir)))
         (libdir (cond
                  (pkg-libdir
                   (path-expand "" (path-normalize (path-expand pkg-libdir))))
                  (build-home
                   (path-expand "" (path-normalize (path-expand "lib" build-home))))
                  (else #f)))
         (stage-dir (cond
                     (pkg-libdir (path-expand ".bundle-obj" libdir))
                     (build-home (path-expand ".bundle-obj" build-home))
                     (else #f)))
         (norm-input (and libdir (file-exists? input) (path-normalize input))))
    (if (and norm-input
             (string-prefix? libdir norm-input)
             (equal? (path-extension norm-input) ".scm")
             (let (t (member "-target" args))
               (or (not t) (and (pair? (cdr t)) (equal? (cadr t) "C"))))
             (not (and std-build?
                       (builtin-static-rel?
                        (path-strip-extension
                         (substring norm-input (string-length libdir) (string-length norm-input)))
                        phi?))))
      (let* ((rel (path-strip-extension
                   (substring norm-input (string-length libdir) (string-length norm-input))))
             (_ (when (string-prefix? "static/" rel)
                  (error "unexpected static module in dynamic compilation" norm-input)))
             (mod-prefix (if std-build?
                           "gerbil-std:"
                           (string-append "gerbil-pkg:"
                                          (number->string (equal?-hash libdir) 16)
                                          ":")))
             (stage-c (path-expand (string-append rel ".c") stage-dir))
             (stage-o (replace-extension-with-object stage-c))
             (stage-ldd (string-append (path-strip-extension stage-c) ".ldd"))
             (stage-opt-sig (string-append (path-strip-extension stage-c) ".opt-sig"))
             (skip-standalone? (or (and pkg-libdir #t)
                                   (and std-build?
                                        (or (and (string-prefix? "std/" rel)
                                                 (not (bundle-excluded-std? rel)))
                                            (bundle-only-gerbil-rel? rel phi?)))))
             (static-name (and std-build? skip-standalone? (shared-static-std0-name rel)))
             (static-scm (and static-name
                              (path-expand (string-append "static/" static-name ".scm") libdir)))
             (shared-static? (and static-scm (file-exists? static-scm)))
             (compile-scm (if shared-static? static-scm norm-input))
             (out-c (if shared-static?
                      (replace-extension-with-c static-scm)
                      stage-c))
             (out-o (replace-extension-with-object out-c))
             (mod-ref (if shared-static?
                        static-name
                        (string-append mod-prefix rel)))
             (pure-loader? (and skip-standalone?
                                (not shared-static?)
                                (extract-pure-loader-deps norm-input)
                                #t))
             (out-base (path-strip-extension norm-input))
             (out-o1 (string-append out-base ".o1"))
             (stub-c (string-append (path-strip-extension stage-c) ".o1_.c"))
             (stub-o (replace-extension-with-object stub-c))
             (rpath-dir (path-expand "lib" (or (getenv "GERBIL_PREFIX" #f)
                                               build-home
                                               (gerbil-home))))
             (gambit-libdir (path-expand "lib" (or build-home (gerbil-home)))))
        (if pure-loader?
          ;; Pure module loaders are executed directly from the bundle manifest
          ;; via (for-each load-module deps), skipping gsc/gcc and removing any
          ;; stale compiled artifacts (including standalone .o1/.o2... images).
          (begin
            (delete-compiled-objects! out-base)
            (for-each (lambda (p) (when (file-exists? p) (delete-file p)))
                      [stage-c stage-o stage-ldd stage-opt-sig]))
          (begin
            (ensure-directory* (path-directory out-c))
            (ensure-directory* (path-directory stage-ldd))
            (let-values (((cc-opts ld-opts link-opts) (split-gsc-compile-args args)))
              (let* ((dyn-cc-opts (cond-expand
                                    (visualc "-D___DYNAMIC")
                                    (else (if phi? "-D___DYNAMIC -fPIC -O0" "-D___DYNAMIC -fPIC"))))
                     (can-reuse-obj?
                      (and (null? cc-opts)
                           (null? ld-opts)
                           (file-exists? out-c)
                           (file-exists? out-o)
                           (not (file-newer? out-c out-o))
                           (or skip-standalone?
                               (and (file-exists? out-o1)
                                    (not (file-newer? out-c out-o1))))))
                     (prev-c-bytes (and can-reuse-obj? (read-file-bytes out-c))))
                (unwind-protect
                  (begin
                    (gsc-compile-to-c program
                                      ["-c" "-o" out-c
                                       "-module-ref" mod-ref
                                       link-opts ... compile-scm]
                                      environment)
                    (let (c-unchanged?
                          (and prev-c-bytes
                               (equal? prev-c-bytes (read-file-bytes out-c))))
                      (if c-unchanged?
                        ;; Content-addressed C early cutoff (Model 24): generated C is
                        ;; byte-identical to prior build and out-o is valid; skip gcc
                        ;; and refresh object mtimes so freshness invariants stay intact.
                        (begin
                          (file-last-access-and-modification-times-set! out-o)
                          (when (and (not skip-standalone?) (file-exists? out-o1))
                            (file-last-access-and-modification-times-set! out-o1)))
                        (gsc-compile-object program out-c
                                            ["-cc-options" dyn-cc-opts cc-opts ...]
                                            environment))
                      (when shared-static?
                        (for-each (lambda (p) (when (file-exists? p) (delete-file p)))
                                  [stage-c stage-o]))
                      (if (pair? ld-opts)
                        (call-with-output-file stage-ldd (cut write ld-opts <>))
                        (when (file-exists? stage-ldd)
                          (delete-file stage-ldd)))
                      (let ((opt-tmp (next-atomic-tmp-path stage-opt-sig))
                            (opt-moved? #f))
                        (unwind-protect
                          (begin
                            (call-with-output-file opt-tmp
                              (cut display (gsc-dynamic-opt-sig cc-opts ld-opts link-opts) <>))
                            (rename-file opt-tmp stage-opt-sig #t)
                            (set! opt-moved? #t))
                          (when (and (not opt-moved?) (file-exists? opt-tmp))
                            (with-catch void (lambda () (delete-file opt-tmp))))))
                      (if skip-standalone?
                        ;; Remove any stale standalone .oN from an earlier build or
                        ;; manual gxc override so loader.ss hits the bundle directly.
                        (delete-compiled-objects! out-base)
                        (unless c-unchanged?
                          (invoke program
                                  ["-link" "-flat" "-o" stub-c
                                   "-linker-name" (path-strip-directory out-o1)
                                   out-c]
                                  environment: environment)
                          (gsc-compile-object program stub-c
                                              ["-cc-options" dyn-cc-opts]
                                              environment)
                          (invoke (gerbil-gcc)
                                  [(cond-expand (darwin ["-bundle"]) (else ["-shared"])) ...
                                   (if (gerbil-enable-shared?)
                                     [(gerbil-rpath rpath-dir) "-L" gambit-libdir]
                                     (cond-expand (darwin ["-undefined" "dynamic_lookup"]) (else []))) ...
                                   "-o" out-o1
                                   out-o stub-o
                                   ld-opts ...]
                                  environment: environment)))))
                  (when (file-exists? stub-c) (delete-file stub-c))
                  (when (file-exists? stub-o) (delete-file stub-o))))))))
      (gsc-compile-standalone-dyn program input phi? args environment))))

(def (gsc-compile-file path phi?)
  (gsc-compile-dynamic-file (gerbil-gsc) (path-expand path) phi?
                            (gsc-compile-file-arguments path phi?)))

(def (compile-output-file ctx n ext)
  (def (module-relative-path ctx)
    (path-strip-directory (module-id->path-string (expander-context-id ctx))))

  (def (module-source-directory ctx)
    (path-directory
     (let (mpath (module-context-path ctx))
       (if (string? mpath) mpath (last mpath)))))

  (def (section-string n)
    (cond
     ((number? n) (number->string n))
     ((symbol? n) (symbol->string n))
     ((string? n) n)
     (else
      (raise-compile-error "Unexpected section" n))))

  (def (file-name path)
    (if n
      (string-append path "~" (section-string n) ext)
      (string-append path ext)))

  (def (file-path)
    (cond
     ((current-compile-output-dir)
      => (lambda (outdir)
           (path-expand
            (file-name (module-id->path-string (expander-context-id ctx)))
            outdir)))
     (else
      (path-expand
       (file-name (module-relative-path ctx))
       (module-source-directory ctx)))))

  (let (path (file-path))
    (ensure-directory* (path-directory path))
    path))

(def (compile-static-output-file ctx)
  (def (file-name id)
    (string-append (static-module-name id) ".scm"))

  (def (file-path)
    (let (file (file-name (expander-context-id ctx)))
      (cond
       ((current-compile-output-dir)
        => (lambda (outdir)
             (path-expand file (path-expand "static" outdir))))
       (else
        (path-expand file "static")))))

  (let (path (file-path))
    (ensure-directory* (path-directory path))
    path))

(def (compile-exe-output-file ctx opts)
  (cond
   ((pgetq output-file: opts))
   (else
    (path-strip-directory (symbol->string (expander-context-id ctx))))))

(def (static-module-name idstr)
  (cond
   ((string? idstr)
    (let* ((str (module-id->path-string idstr))
           (strs (string-split str #\/)))
      (string-join strs "__")))
   ((symbol? idstr)
    (static-module-name (symbol->string idstr)))
   (else
    (error "Bad module id" idstr))))

(def (gerbil-enable-shared?)
  (member "--enable-shared" (string-split (configure-command-string) #\')))

(def (invoke program args
             stdout-redirection: (stdout-redirection #f)
             stderr-redirection: (stderr-redirection #t)
             environment: (environment #f))
  (verbose "invoke " [program . args])
  (let* ((args (if (and (gerbil-runtime-smp?)
                        (equal? program (gerbil-gsc))
                        (or (null? args) (not (string-prefix? "-:" (car args)))))
                 (cons "-:p1" args)
                 args))
         (proc (open-process [path: program arguments: args
                                    (if environment [environment: environment] []) ...
                                    stdout-redirection: stdout-redirection
                                    stderr-redirection: stderr-redirection]))
         (output (and (or stdout-redirection stderr-redirection)
                      (read-line proc #f))))
    (let (status (process-status proc))
      (close-port proc)
      (cond
       ((and (not stdout-redirection) stderr-redirection)
        ;; Always forward captured stderr to (current-error-port) so warnings
        ;; on exit 0 and errors on nonzero exit are both preserved cleanly.
        (when (and (string? output) (not (string-empty? output)))
          (display output (current-error-port)))
        (unless (zero? status)
          (raise-compile-error "Compilation error; process exit with nonzero status"
                               [program . args]
                               status)))
       (else
        (unless (zero? status)
          (when (string? output)
            (display output))
          (raise-compile-error "Compilation error; process exit with nonzero status"
                               [program . args]
                               status)))))))
