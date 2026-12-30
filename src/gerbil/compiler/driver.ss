;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler compilation methods
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash-get hash-key? hash-keys hash-put! hash-ref hash-remove!)
        (only-in "../core/expander" target-uses-portable-fixnums?)
        "../expander"
        "../runtime/error"
        "base"
        "compile"
        "js"
        "optimize-base"
        "optimize")
(export compile-module compile-exe
        compile-module-source source-build-outputs source-build-native-jobs
        execute-native-compile-job! queue-native-compile-job!
        compile-dependency-graph dependency-graph-modules call-with-compilation-target user-libdir
        (struct-out ModuleDependencies)
        module-build-dependencies module-dependencies->datum datum->module-dependencies
        replace-output-file remove-output-file
        module-source-file? module-source-changed? module-stale-source module-file-id
        gambit-c-compiler preserve-dyld-command)

(extern namespace: #f gerbil-path __current-load-path) ;; needed until bootstrap re-generated

(def default-gerbil-gsc
  (path-expand "gsc" (path-expand "bin" (path-expand "~~"))))
(def default-gerbil-ar "ar")

(def +driver-mutex+ (make-mutex 'compiler/driver))
(defrules with-driver-mutex ()
  ((_ expr)
   (with-lock +driver-mutex+ (lambda () expr))))

(def (compile-timestamp)
  (inexact->exact (floor (time->seconds (current-time)))))

(def (compile-timestamp-nanos)
  (time->seconds (current-time)))

(def scheme-file-settings '(permissions: #o644 char-encoding: UTF-8 eol-encoding: lf))

(def current-compile-output-collector (make-parameter #f))
(def current-compile-native-job-collector (make-parameter #f))

(def (collect-compile-output! path)
  (when (current-compile-output-collector)
    ((current-compile-output-collector) path)))

;; Another compiler of the same module can remove the file first.
(def (remove-output-file (path : :string))
  => :void
  (with-catch
   (lambda (exn)
     (unless (no-such-file-or-directory-exception? exn)
       (raise exn)))
   (cut delete-file path))
  (void))

;; Publish a complete file by renaming one from a private directory beside it.
;; Readers never see a partial file, a failure keeps the old one, and a link at
;; the path is replaced, not written through. Each file is replaced on its own:
;; the outputs of a module aren't published together.
(def (replace-output-file (path : :string) (write-file : :procedure))
  => :void
  (let* ((dir (create-temporary-directory
               [path: (string-append (path-directory path) ".gxc-" (number->string (##os-getpid)))
                permissions: #o700]))
         (tmp (path-expand "output" dir)))
    (unwind-protect
      (begin
        (write-file tmp)
        (rename-file tmp path #t))
      (begin
        (remove-output-file tmp)
        (delete-directory dir))))
  (void))

(def (with-output-to-scheme-file path fun)
  (replace-output-file path
    (lambda (tmp) (with-output-to-file [path: tmp . scheme-file-settings] fun)))
  (collect-compile-output! path))

;; gambit doesn't implement copy-file in js
(def (copy-scheme-file from to)
  (cond-expand
    (,(compilation-target? C)
     (copy-file from to))
    (,(compilation-target? js)
     (let (text (call-with-input-file [path: from char-encoding: 'UTF-8] (cut read-line <> #f)))
       (with-output-to-file [path: to . scheme-file-settings] (cut display text))))
    (else
     (syntax-error "unsupported compilation target"))))

;; Only names cross the process boundary; no expansion contexts survive discovery.
;; The files are those that macros read, apart from the source: a change of one is a change of the module.
(defstruct ModuleDependencies ((id :- :symbol) (imports :- List) (files :- List)) final: #t)

(def (module-file-id (id : :symbol))
  => :symbol
  (let (name (symbol->string id))
    (cond
     ((string-index name #\~)
      => (lambda (ix) (make-symbol (substring name 0 ix))))
     (else id))))

(def dependency-source-contents (make-hash-table-eq weak-keys: #t))

;; Walk a file's imports, including those of its nested and phased modules.
(def (for-each-module-dependency ctx proc)
  (let ((id (module-file-id (expander-context-id ctx))) (seen (make-hash-table-eq)))
    (def (visit-module mod)
      (unless (hash-get seen mod)
        (hash-put! seen mod #t)
        (alet (prelude (core-context-prelude mod))
          (visit prelude))
        (for-each visit (module-context-import mod))
        (for-each visit-module (module-context-submodules mod))))
    (def (visit in)
      (cond
       ((or (module-context? in) (prelude-context? in))
        (alet (dependency (expander-context-id in))
          (let (owner (module-file-id dependency))
            (if (eq? owner id)
              (when (module-context? in)
                (visit-module in))
              (proc owner in)))))
       ((module-import? in) (visit (module-import-source in)))
       ((module-export? in) (visit (module-export-context in)))
       ((import-set? in) (visit (import-set-source in)))
       (else (raise-compile-error "unexpected module import" in))))
    (visit-module ctx)))

;; Scheme library manifests participate in the same build graph as .ss
;; modules. Raw .scm inputs can also be foreign compilation units.
(def (module-source-file? (path : :string))
  => :boolean
  (let (ext (path-extension path))
    (or (equal? ext ".ss") (equal? ext ".sld"))))

;; Associate the first observation with this expansion. Keep it on a mismatch
;; so that retrying with the same stale context still detects the edit.
(def (module-source-changed? ctx (file : :string))
  => :boolean
  (let (text (and (file-exists? file) (call-with-input-source-file file (cut read-line <> #f))))
    (cond
     ((not text) #t)
     ((and (module-context? ctx) (input-files-changed? ctx)) #t)
     ((hash-get dependency-source-contents ctx) => (lambda (old) (not (equal? old text))))
     (else (hash-put! dependency-source-contents ctx text) #f))))

(def (input-files-changed? ctx)
  => :boolean
  (ormap (lambda (input) (not (equal? (cdr input) (input-file-time (car input)))))
         (module-input-files ctx)))

;; Return the first changed source captured by this expansion, including its
;; imports and prelude. Check the original contexts before deciding to reload.
(def (module-stale-source ctx (path : :string) checked import-source)
  => (Maybe :string)
  (def (visit ctx)
    (if (hash-key? checked ctx)
      (hash-ref checked ctx)
      (let (file (if (prelude-context? ctx) (prelude-context-path ctx) (module-source-path ctx)))
        (hash-put! checked ctx #f)
        (and (string? file)
             (or (equal? file path) (module-source-file? file))
             (let (changed
                   (cond
                    ((module-source-changed? ctx file) file)
                    ((prelude-context? ctx) (visit (import-source file #f)))
                    (else
                     (let/cc return
                       (for-each-module-dependency ctx
                         (lambda (_ dep) (alet (source (visit dep)) (return source))))
                       #f))))
               (hash-put! checked ctx changed)
               changed)))))
  (visit ctx))

(def (module-build-dependencies (path : :string) (checked : HashTable := (make-hash-table-eq)))
  => ModuleDependencies
  (if (or (module-source-file? path) (equal? (path-extension path) ".ssi"))
    (let ((import (current-expander-module-import)) (imports (make-hash-table-eq)) (files (make-hash-table)))
      (def (stale? ctx) (module-stale-source ctx path checked import))
      (def (fresh-import source reload?)
        (let (ctx (import source reload?))
          (if (and (string? source) (not reload?) (stale? ctx))
            (begin
              ;; Prelude resolution in the expander uses its own import cache.
              (alet (prelude (core-context-prelude ctx))
                (when (stale? prelude) (fresh-import (prelude-context-path prelude) #f)))
              (import source #t))
            ctx)))
      (let (id (parameterize ((current-expander-module-import fresh-import))
                 (let (ctx (import-module path))
                   (stale? ctx)
                   (for-each-module-dependency ctx (lambda (owner _) (hash-put! imports owner #t)))
                   (for-each (lambda (input) (hash-put! files (car input) #t)) (module-input-files ctx))
                   (expander-context-id ctx))))
        (ModuleDependencies id
          (list-sort (lambda (a b) (string<? (symbol->string a) (symbol->string b)))
            (hash-keys imports))
          (list-sort string<? (hash-keys files)))))
    (ModuleDependencies (make-symbol path) [] [])))

(def (module-dependencies->datum (dependencies : ModuleDependencies))
  => List
  ['module-dependencies 2
   (ModuleDependencies-id dependencies)
   (ModuleDependencies-imports dependencies)
   (ModuleDependencies-files dependencies)])

;; A malformed worker result is a build failure, not an incomplete dependency
;; graph that would allow a consumer to race its provider.
(def (datum->module-dependencies datum)
  (match datum
    (['module-dependencies 2 (? symbol? id) (? list? imports) (? list? files)]
     (unless (and (andmap symbol? imports) (andmap string? files))
       (error "invalid module dependencies" datum))
     (ModuleDependencies id imports files))
    (else (error "invalid module dependencies" datum))))

;; Call thunk with the parameters of the expander and the library for the target in opts. All of
;; it is in parameters, so another thread, or a call in thunk, can be for another target.
(def (call-with-compilation-target opts thunk)
  (def target (option-compilation-target opts))
  (def (run)
    (parameterize ((current-compilation-target target)
                   (current-portable-fixnums? (option-portable-fixnums? opts)))
      (thunk)))
  (if (eq? target 'js)
    (call-with-js-library run)
    (parameterize ((__current-load-path #f))
      (run))))

;; The user's library for a target, where gxc puts modules without -d
(def (user-libdir target)
  (path-expand (if (eq? target 'js) "lib/js" "lib") (gerbil-path)))

;; Expand a batch in one compiler process. Its module cache is shared only for
;; this process lifetime; the parent receives plain names and edges, never ASTs.
;; No optimizer, code generation, output directories or native jobs are needed.
(def (compile-dependency-graph (paths : List) (opts []))
  => List
  ['dependency-graph 1
   (call-with-compilation-target opts
     (lambda ()
       (parameterize ((current-expander-compiling? #t))
         (let (checked (make-hash-table-eq))
           (map (lambda (path) (module-dependencies->datum (module-build-dependencies path checked)))
             paths)))))])

(def (dependency-graph-modules packet)
  (match packet
    (['dependency-graph 1 (? list? records)]
     (map datum->module-dependencies records))
    (else (error "invalid dependency graph from worker" packet))))

;; The result contains data only, so a source worker can write it for its parent.
;; Collection finishes after the complete module, including all phases, is emitted.
(def (compile-module-source (srcpath : :string) (opts []))
  => List
  (let ((outputs []) (jobs []))
    (parameterize ((current-compile-output-collector (lambda (path) (set! outputs (cons path outputs))))
                   (current-compile-native-job-collector (lambda (job) (set! jobs (cons job jobs)))))
      (compile-module srcpath [invoke-gsc: #f keep-scm: #t opts ...]))
    ['source-build 1 (reverse outputs) (reverse jobs)]))

(def (source-build-outputs result)
  (match result
    (['source-build 1 outputs _] (: outputs List))
    (else (error "invalid source build result" result))))

(def (source-build-native-jobs result)
  (match result
    (['source-build 1 _ jobs] (: jobs List))
    (else (error "invalid source build result" result))))

(def +gerbil-gsc+ #f)
(def (gerbil-gsc)
  (unless +gerbil-gsc+
    (set! +gerbil-gsc+ (getenv "GERBIL_GSC" default-gerbil-gsc)))
  +gerbil-gsc+)

(def +gerbil-gcc+ #f)
(def (gerbil-gcc)
  (unless +gerbil-gcc+
    (set! +gerbil-gcc+ (or (getenv "GERBIL_GCC" #f) (gambit-c-compiler))))
  +gerbil-gcc+)

;; The C compiler that Gambit was configured with, which gsc uses to compile
;; the objects we link; it is recorded in gambuild-C next to gsc.
(def (gambit-c-compiler (gsc (gerbil-gsc)))
  (or (gambuild-c-compiler (path-expand "gambuild-C" (path-directory gsc)))
      "gcc"))

(def (gambuild-c-compiler script)
  (def prefix "C_COMPILER=\"")
  (and (file-exists? script)
       (call-with-input-file script
         (lambda (port)
           (let lp ()
             (let (line (read-line port))
               (cond
                ((eof-object? line) #f)
                ((and (string-prefix? prefix line)
                      (string-suffix? "\"" line))
                 (let (cc (substring line (string-length prefix)
                                     (fx- (string-length line) 1)))
                   ;; a command with arguments can't be invoked as one program
                   (and (not (string-empty? cc))
                        (not (string-index cc #\space))
                        cc)))
                (else (lp)))))))))

(def +gerbil-ar+ #f)
(def (gerbil-ar)
  (unless +gerbil-ar+
    (set! +gerbil-ar+ (getenv "GERBIL_AR" default-gerbil-ar)))
  +gerbil-ar+)

(def (gerbil-rpath gerbil-libdir)
  (string-append
   (cond-expand (darwin "-Wl,-rpath,") (else "-Wl,-rpath="))
   gerbil-libdir))

;; The LDFLAGS that Gerbil was configured with, which Gambit records in its configure
;; command as 'LDFLAGS=...'. An executable links with them as gxi did, so that a library
;; from another prefix (-L) is also found when it runs (-Wl,-rpath=).
(def (gerbil-configured-ld-options (command (configure-command-string)))
  (let loop ((parts (string-split command #\')))
    (match parts
      ([part . rest]
       (if (and (fx> (string-length part) 8)
                (string=? (substring part 0 8) "LDFLAGS="))
         (filter not-string-empty?
                 (string-split (substring part 8 (string-length part)) #\space))
         (loop rest)))
      (else []))))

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
    "gerbil/runtime/readtable"
    "gerbil/runtime/repl"
    "gerbil/runtime/loader"
    "gerbil/runtime/init"
    "gerbil/runtime"))

(def (delete-directory* dir)
  (delete-file-or-directory dir #t))

;; The targets that the code of Gerbil supports. An unknown target fails here, before any
;; expansion: a cond-expand with no clause for it would otherwise drop its definitions.
(def compilation-targets '(C js))

(def (option-compilation-target opts)
  (let (target (or (pgetq target: opts) 'C))
    (if (memq target compilation-targets)
      target
      (raise-compile-error "unsupported compilation target" target))))

;; gxc -portable and -portable-fixnums: the code has to work with the fixnums of every target
(def (option-portable-fixnums? opts)
  (and (or (pgetq portable: opts) (pgetq portable-fixnums: opts)) #t))

(def (target-fixnum-bounds target opts)
  (if (target-uses-portable-fixnums? target (option-portable-fixnums? opts))
    portable-fixnum-bounds
    native-fixnum-bounds))

;; Establish compilation options for one source path. Once expansion has
;; produced a module context, compile-top-module coordinates the passes over its
;; code.
(def (compile-module srcpath (opts []))
  (unless (string? srcpath)
    (raise-compile-error "Invalid module source path" srcpath))

  (let* ((outdir      (pgetq output-dir: opts))
         (invoke-gsc? (pgetq invoke-gsc: opts))
         (target      (option-compilation-target opts))
         (gsc-options (append
		       ["-target" (symbol->string target)]
		       (or (pgetq gsc-options: opts) [])))
         (keep-scm?   (pgetq keep-scm: opts))
         (verbosity   (pgetq verbose: opts))
         (optimize    (pgetq optimize: opts #t))
         (fast-call   (pgetq fast-call: opts (current-compile-fast-call)))
         (debug       (pgetq debug: opts))
         (parallel?   (pgetq parallel: opts)))

    (when outdir
      (with-driver-mutex (create-directory* outdir)))
    (when optimize
      (with-driver-mutex (optimizer-info-init!)))
    (parameterize ((current-compile-output-dir outdir)
                   (current-compile-invoke-gsc invoke-gsc?)
                   (current-compile-gsc-options gsc-options)
                   (current-compile-keep-scm keep-scm?)
                   (current-compile-verbose verbosity)
                   (current-compile-budgets (compiler-budgets opts))
                   (current-compile-warnings-as-errors (pgetq warnings-as-errors: opts))
                   (current-compile-warning-groups
                    (append (map compiler-warning-option (pgetq warning-groups: opts []))
                            compiler-warning-groups))
                   (current-compile-optimize optimize)
                   (current-compile-fast-call fast-call)
                   (current-compile-fixnum-bounds (target-fixnum-bounds target opts))
                   (current-compile-debug debug)
                   (current-compile-timestamp (compile-timestamp))
                   (current-compile-context `((compile-module ,srcpath)))
                   (current-compile-identifiers (make-bound-identifier-table))
                   (current-compile-parallel parallel?)
                   (current-expander-compiling? #t))
      (verbose "compile " srcpath)
      (call-with-compilation-target opts
        (lambda ()
          (let (ctx (with-driver-mutex (import-module srcpath)))
            (compile-top-module ctx opts)
            (when outdir
              (copy-provided-files ctx outdir))))))))

;; A library that is used elsewhere needs the modules that its macros made in the cache of the user. The files that a macro names
;; together are from one build, and can't be mixed with those of another one, even if it had the same source. So either all of
;; them are there already, or all are copied.
(def (copy-provided-files ctx (outdir : :string))
  (def (same? (from : :string) (to : :string))
    (and (file-exists? to)
         (= (file-info-size (file-info to)) (file-info-size (file-info from)))
         (equal? (read-file-u8vector to) (read-file-u8vector from))))
  ;; The loader compares the times of the files of a module: with other times it can take the Scheme code and not the object
  (def (same-time? (from : :string) (to : :string))
    (def (time path) (time->seconds (file-info-last-modification-time (file-info path))))
    (< (abs (- (time to) (time from))) .001))
  (def (copy! (from : :string) (to : :string))
    (create-directory* (path-directory to))
    (let (info (file-info from))
      (replace-output-file to
        (lambda (tmp)
          (copy-file from tmp)
          (file-last-access-and-modification-times-set!
           tmp (file-info-last-access-time info) (file-info-last-modification-time info))))))
  ;; Another process can copy at the same time, or make the entry of the cache again. So look at all of them after a copy too,
  ;; but not at the times: a file system can have coarser ones than that of the cache.
  (def (copy-together! files)
    (let loop ((tries 10))
      (when (fxzero? tries)
        (raise-compile-error "The files of a module change while they are copied" (cdar files)))
      (for-each (match <> ([from . to] (copy! from to))) files)
      (unless (andmap (match <> ([from . to] (same? from to))) files)
        (loop (fx1- tries)))))
  (for-each
    (match <>
      ([(? string? root) . files]
       (when (file-exists? root)
         (unless (equal? (path-normalize root) (path-normalize outdir))
           (let (files (map (lambda (file) (cons (path-expand file root) (path-expand file outdir))) files))
             (unless (andmap (match <> ([from . to] (and (same? from to) (same-time? from to)))) files)
               (copy-together! files)))))))
    (module-provided-files ctx)))

(def (compile-exe srcpath (opts []))
  (unless (string? srcpath)
    (raise-compile-error "Invalid module source path" srcpath))

  (let* ((outdir      (pgetq output-dir: opts))
         (invoke-gsc? (pgetq invoke-gsc: opts))
         (target      (option-compilation-target opts))
         (gsc-options (append
		       ["-target" (symbol->string target)]
		       (or (pgetq gsc-options: opts) [])))
         (keep-scm?   (pgetq keep-scm: opts))
         (verbosity   (pgetq verbose: opts))
         (debug       (pgetq debug: opts))
         (parallel?   (pgetq parallel: opts)))
    (when outdir
      (with-driver-mutex (create-directory* outdir)))
    (parameterize ((current-compile-output-dir outdir)
                   (current-compile-invoke-gsc invoke-gsc?)
                   (current-compile-fixnum-bounds (target-fixnum-bounds target opts))
                   (current-compile-gsc-options gsc-options)
                   (current-compile-keep-scm keep-scm?)
                   (current-compile-verbose verbosity)
                   (current-compile-budgets (compiler-budgets opts))
                   (current-compile-warnings-as-errors (pgetq warnings-as-errors: opts))
                   (current-compile-warning-groups
                    (append (map compiler-warning-option (pgetq warning-groups: opts []))
                            compiler-warning-groups))
                   (current-compile-debug debug)
                   (current-compile-timestamp (compile-timestamp))
                   (current-compile-context `((compile-exe ,srcpath)))
                   (current-compile-identifiers (make-bound-identifier-table))
                   (current-compile-parallel parallel?)
                   (current-expander-compiling? #t))
      (verbose "compile exe " srcpath)
      (call-with-compilation-target opts
        (lambda ()
          (compile-executable-module (with-driver-mutex (import-module srcpath)) opts))))))

(def (compile-executable-module ctx opts)
  (cond
   ((eq? (current-compilation-target) 'js)
    (compile-executable-module/js ctx opts))
   ((pgetq full-program-optimization: opts)
    (compile-executable-module/full-program-optimization ctx opts))
   (else
    (compile-executable-module/separate ctx opts))))

(def (module-build-options (modules : List))
  ;; The first datum in a .ldd is the linker argument list. A second,
  ;; optional string holds the module's -cc-options for whole-program builds.
  (def system-options
    (cond-expand
     ((or freebsd netbsd) ["-lutil" "-lm" "-lpthread"])
     ;; the static winpthread, as its DLL isn't a part of Windows
     ((or windows mingw64 mingw32)
      ["-lws2_32" "-lnetapi32" "-lwinmm" "-lm" "-l:libwinpthread.a"])
     (else ["-ldl" "-lm"])))
  (let loop ((rest modules) (cc []) (ld system-options))
    (match rest
      ([scm . rest]
       (let (path (string-append (path-strip-extension scm) ".ldd"))
         (if (file-exists? path)
           (let-values (((libs flags)
                         (call-with-input-file path
                           (lambda (port)
                             (let (libs (read port))
                               (values libs (read port)))))))
             (loop rest
                   (if (eof-object? flags) cc (cons* flags "-cc-options" cc))
                   (append libs ld)))
           (loop rest cc ld))))
      (else (values (reverse cc) (order-link-options ld))))))

(def (module-link-options modules)
  (let-values (((cc ld) (module-build-options modules)))
    ld))

(def (order-link-options (options : List))
  ;; Modules are linked dependency first. Unix archive search needs libraries
  ;; requested by their dependents first, keeping the last mention of a library.
  ;; Preserve groups, framework operands and other positional linker options.
  (if (andmap (lambda ((opt : :string))
                (or (string-prefix? "-l" opt) (string-prefix? "-L" opt)))
              options)
    (let loop ((rest options) (dirs []) (result []))
      (match rest
        ([opt . rest]
         (cond
          ((string-prefix? "-L" opt)
           (if (member opt dirs)
             (loop rest dirs result)
             (loop rest (cons opt dirs) (cons opt result))))
          ((member opt rest)
           (loop rest dirs result))
          (else
           (loop rest dirs (cons opt result)))))
        (else (reverse result))))
    options))

(def (make-atomic-temp-path target)
  (string-append (path-strip-extension target)
                 ".tmp."
                 (number->string (##os-getpid))
                 "."
                 (symbol->string (gensym))
                 (path-extension target)))

;; macOS SIP strips DYLD_* across /bin/sh, /usr/bin/env, and lockf.
;; Forward active DYLD paths as explicit argv to env so non-SIP tools
;; (e.g. gsc, gxc) retain them during clean shared builds.
(def (preserve-dyld-command args)
  (cond-expand
   (darwin
    (let lp ((vars '("DYLD_LIBRARY_PATH" "DYLD_FALLBACK_LIBRARY_PATH")) (dyld []))
      (match vars
        ([var . rest]
         (let (val (getenv var #f))
           (lp rest
               (if (and val (fx> (string-length val) 0))
                 (cons (string-append var "=" val) dyld)
                 dyld))))
        (else
         (let (dyld (reverse dyld))
           (cond
            ((null? dyld) args)
            ((and (pair? args) (equal? (car args) "env"))
             (cons "env" (append dyld (cdr args))))
            (else
             (cons "env" (append dyld args)))))))))
   (else args)))

(cond-expand
  ((or windows mingw64 mingw32)
   ;; There is no flock or sh. Concurrent builds may both compile an object, but
   ;; they publish it by an atomic rename. That fails while another process reads
   ;; the target, which is fine when it is up to date by then.
   (def (invoke-with-object-file-lock lock-path target source program arguments)
     (def (fresh?)
       (and (file-exists? target) (not (file-newer? source target))))
     (unless (fresh?)
       (let (tmp (make-atomic-temp-path target))
         (unwind-protect
           (begin
             (invoke program (arguments tmp))
             (with-catch
              (lambda (exn) (unless (fresh?) (raise exn)))
              (cut rename-file tmp target)))
           (when (file-exists? tmp)
             (delete-file tmp)))))))
  (else
   (def object-file-lock-command
     (delay-atomic
       (cond
        ((zero? (shell-command "command -v flock >/dev/null 2>&1")) '("flock"))
        ((zero? (shell-command "command -v lockf >/dev/null 2>&1")) '("lockf" "-k"))
        (else (raise-compile-error "Object compilation requires flock or lockf on PATH" #f)))))

   ;; Keep the lock file: waiters must all lock the same inode. Recheck
   ;; freshness inside the lock and publish via atomic rename so concurrent
   ;; builds reuse compiled outputs without racing on partial writes.
   (def (invoke-with-object-file-lock lock-path target source program arguments)
     (let ((command (force object-file-lock-command))
           (tmp (make-atomic-temp-path target)))
       (invoke (car command)
         [(cdr command) ... lock-path "/bin/sh" "-c"
          "src=$1; dst=$2; tmp=$3; shift 3
           [ ! -f \"$dst\" ] || [ \"$src\" -nt \"$dst\" ] || exit 0
           trap 'rm -f \"$tmp\"' EXIT
           \"$@\" && mv -f \"$tmp\" \"$dst\""
          "sh" source target tmp (preserve-dyld-command [program (arguments tmp) ...]) ...])))))

(def (writable-lock-path? lock-path)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (let (dir (path-directory lock-path))
       (and (not (fxzero? (fxand (file-info-mode (file-info dir)) #o222)))
            (let (port (open-output-file [path: lock-path append: #t create: 'maybe]))
              (close-output-port port)
              #t))))))

;; The stub and its intermediate files sit beside the executable. The stub is
;; written without a lock, so no other build can be waiting on its object
;; locks once the link is done.
(def (delete-exe-stub-files (output-scm : :string) keep-scm? (files : List))
  (for-each (lambda (file) (when (file-exists? file) (delete-file file))) files)
  (unless keep-scm?
    (delete-file output-scm)))

;; The program's stub: it starts the runtime with the modules that are linked in, and calls main.
(def (generate-separate-stub ctx builtin-modules)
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
    (write '(gerbil-main))
    (newline)))

;; The same for a whole program in one file, which includes its modules.
(def (generate-full-program-stub ctx opts deps)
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

(def (compile-executable-module/js ctx opts)
  (let* ((full? (pgetq full-program-optimization: opts))
         (output-bin (path-expand (or (pgetq output-file: opts)
                                      (string-append (compile-exe-output-file ctx opts) ".js"))))
         (output-scm (string-append output-bin "__exe.scm"))
         (keep-scm? (current-compile-keep-scm))
         (libdir (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
         ;; Code for C can't be used, neither the distribution's nor the user's.
         (modules (resolve-link-modules ctx (js-distribution-libdir) (not full?)
                                        exclude: [libdir (user-libdir 'C)] interfaces: libdir))
         (sources (filter-map cdr modules))
         (gsc-options
          (js-gsc-options
           ;; with -debug-source, a program prints each basic block that it enters
           (parameterize ((current-compile-debug #f)) (gsc-link-options))
           (include-source (path-expand "_gambit#.scm" libdir)))))
    (with-driver-mutex (create-directory* (path-directory output-bin)))
    (with-output-to-scheme-file output-scm
      (if full?
        (cut generate-full-program-stub ctx opts sources)
        (cut generate-separate-stub ctx (map car modules))))
    (when (current-compile-invoke-gsc)
      ;; It can run later, without the parameters of this call.
      (let* ((gsc (gerbil-gsc))
             (compile-it
              (lambda ()
                (call-with-cleanup
                 (lambda ()
                   (call-with-cached-gsc gsc output-scm
                     (lambda (compile-file)
                       (link-js-program output-bin output-scm (if full? [] sources) gsc-options
                                        (cut invoke gsc <>) compile-file))))
                 (cut delete-exe-stub-files output-scm keep-scm? [])))))
        (if (current-compile-parallel)
          (add-compile-job! compile-it)
          (compile-it))))))

;; Call proc with a procedure that makes a file from another with gsc, unless it is there and
;; newer, and returns its path. As for the objects of C, that is shared by all builds if its
;; directory can be written, and otherwise only for this program.
(def (call-with-cached-gsc gsc output-scm proc)
  (def private #f)
  (def (compile-file source target arguments)
    (let (lock (string-append target ".lock"))
      (cond
       ((and (file-exists? target) (not (file-newer? source target)))
        target)
       ((writable-lock-path? lock)
        (invoke-with-object-file-lock lock target source gsc arguments)
        target)
       (else
        (unless private
          (set! private
            (create-temporary-directory
             [path: (string-append output-scm ".objects") permissions: #o700])))
        (let (tmp (path-expand (path-strip-directory target) private))
          (invoke gsc (arguments tmp))
          tmp)))))
  (call-with-cleanup
   (cut proc compile-file)
   (lambda ()
     (when (and private (file-exists? private))
       (delete-directory* private)))))

(def (compile-executable-module/separate ctx opts)
  (def (replace-extension path ext)
    (string-append (path-strip-extension path) ext))

  (def (replace-extension-with-c path)
    (replace-extension path ".c"))

  (def (replace-extension-with-object path)
    (replace-extension path compiler-obj-suffix))

  (def (compile-stub output-scm output-bin)
    (let* ((keep-scm?        (current-compile-keep-scm))
           (gerbil-home      (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
           (gerbil-libdir    (path-expand "lib" gerbil-home))
           (gerbil-staticdir (path-expand "static" gerbil-libdir))
           (modules          (resolve-link-modules ctx gerbil-libdir #t))
           (link-modules     (filter-map cdr modules))
           (output-bin       (path-expand output-bin))
           (output-scm       (path-expand output-scm))
           (output-c         (replace-extension-with-c output-scm))
           (output-o         (replace-extension-with-object output-scm))
           (output_-c        (replace-extension output-scm "_.c"))
           (output_-o        (replace-extension output-scm (string-append "_" compiler-obj-suffix)))
           (gsc-link-opts    (gsc-link-options))
           (gambit-sharp     (path-expand "lib/_gambit#.scm" gerbil-home))
           (include-gambit-sharp (include-source gambit-sharp))
           (gsc-gx-macros
            (let (base ["-e" include-gambit-sharp
                        "-e" "(define-cond-expand-feature|gerbil-separate-compilation|)"])
              (if (gerbil-runtime-smp?)
                (cons* "-e" "(define-cond-expand-feature|enable-smp|)" base)
                base)))
           (gsc-c-opts       (append gsc-link-opts gsc-gx-macros))
           (gsc-cc-opts      (gsc-cc-options static: #f))
           (gsc-static-opts  (gsc-static-include-options gerbil-staticdir))
           (output-ld-opts   (gcc-ld-options))
           (configured-ld-opts (gerbil-configured-ld-options))
           (rpath (gerbil-rpath gerbil-libdir))
           (builtin-modules  (map car modules)))

      (def (compile-stub-obj c-path)
        (invoke (gerbil-gsc)
                ["-obj" gsc-cc-opts ... gsc-static-opts ... c-path]))

      (with-driver-mutex (create-directory* (path-directory output-bin)))
      (with-output-to-scheme-file output-scm
                                  (cut generate-separate-stub ctx builtin-modules))
      (when (current-compile-invoke-gsc)
        (let (compile-it
              (lambda ()
                (let ((private #f))
                  (def (ensure-private!)
                    (unless private
                      (set! private
                        (create-temporary-directory
                         [path: (string-append output-scm ".objects") permissions: #o700])))
                    private)
                  ;; Writable static directories reuse .c/.o across builds under
                  ;; a shared lock with atomic publication. Read-only directories
                  ;; emit into a per-executable private temporary directory.
                  (def (prepare-module scm)
                    (let* ((c (replace-extension-with-c scm))
                           (o (replace-extension-with-object scm))
                           (lock (string-append o ".lock"))
                           (ref (path-strip-directory (path-strip-extension scm))))
                      (def (compile-c output)
                        ["-c" "-o" output "-module-ref" ref "-linker-name" ref
                         gsc-c-opts ... scm])
                      (def (compile-object input output)
                        (let-values (((cc _) (module-build-options [scm])))
                          ["-obj" "-o" output cc ... gsc-cc-opts ... gsc-static-opts ...
                           (gsc-source-include-options [scm]) ... input]))
                      (cond
                       ;; Reuse depends on freshness, independently of who owns the ID.
                       ((and (file-exists? c) (file-exists? o)
                             (not (file-newer? scm c)) (not (file-newer? c o)))
                        [scm c o])
                       ((writable-lock-path? lock)
                        (invoke-with-object-file-lock lock c scm (gerbil-gsc) compile-c)
                        (invoke-with-object-file-lock lock o c (gerbil-gsc) (cut compile-object c <>))
                        [scm c o])
                       (else
                        (let* ((tmp (path-expand (path-strip-directory c) (ensure-private!)))
                               (obj (replace-extension-with-object tmp)))
                          (invoke (gerbil-gsc) (compile-c tmp))
                          (invoke (gerbil-gsc) (compile-object tmp obj))
                          [scm tmp obj])))))
                  (unwind-protect
                    (let* ((resolved (map prepare-module link-modules))
                           (all-scm  (map car resolved))
                           (all-c    (map cadr resolved))
                           (all-o    (map caddr resolved)))
                      (invoke (gerbil-gsc)
                              ["-link"
                               gsc-link-opts ...
                               all-c ...
                               output-scm])
                      (for-each compile-stub-obj [output-c output_-c])
                      (invoke (gerbil-gcc)
                              ["-w" "-o" output-bin
                               all-o ...
                               output-o output_-o
                               output-ld-opts ...
                               configured-ld-opts ...
                               (if (gerbil-enable-shared?) [rpath] []) ...
                               "-L" gerbil-libdir "-lgambit"
                               (module-link-options all-scm) ...])
                      ;; clean up
                      (for-each delete-file [output-c output_-c output-o output_-o])
                      (delete-exe-stub-files output-scm keep-scm? []))
                    (when (and private (file-exists? private))
                      (delete-directory* private))))))
          (if (current-compile-parallel)
            (add-compile-job! compile-it)
            (compile-it))))))

  (let* ((output-bin (compile-exe-output-file ctx opts))
         (output-scm (string-append output-bin "__exe.scm")))
    (compile-stub output-scm output-bin)))

(def (compile-executable-module/full-program-optimization ctx opts)
  (def (compile-stub output-scm output-bin)
    (let* ((keep-scm? (current-compile-keep-scm))
           (gerbil-home (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
           (gerbil-libdir (path-expand "lib" gerbil-home))
           (sources (filter-map cdr (resolve-link-modules ctx gerbil-libdir #f)))
           (gambit-sharp (path-expand "lib/_gambit#.scm" gerbil-home))
           (include-gambit-sharp (include-source gambit-sharp))
           (output-base (string-append (path-strip-extension output-scm)))
           (output-c (string-append output-base ".c"))
           (output-o (string-append output-base compiler-obj-suffix))
           (output-c_ (string-append output-base "_.c"))
           (output-o_ (string-append output-base (string-append "_" compiler-obj-suffix)))
           (gsc-link-opts (gsc-link-options))
           (gsc-cc-opts (gsc-cc-options static: #t))
           (gsc-static-opts (gsc-static-include-options (path-expand "static" gerbil-libdir)))
           (output-ld-opts (gcc-ld-options))
           (configured-ld-opts (gerbil-configured-ld-options))
           (gsc-gx-macros
            (if (gerbil-runtime-smp?)
              ["-e" "(define-cond-expand-feature|enable-smp|)"
               "-e" include-gambit-sharp]
              ["-e" include-gambit-sharp]))
           (gsc-link-opts
            (append gsc-link-opts gsc-gx-macros))
           (rpath
            (gerbil-rpath gerbil-libdir)))
      (with-driver-mutex (create-directory* (path-directory output-bin)))
      (with-output-to-scheme-file output-scm
        (cut generate-full-program-stub ctx opts sources))
      (when (current-compile-invoke-gsc)
        (let (compile-it
              (lambda ()
                (invoke (gerbil-gsc)
                        ["-link" "-o" output-c_ gsc-link-opts ... output-scm])
                (let-values (((cc ld) (module-build-options sources)))
                  (invoke (gerbil-gsc)
                          ["-obj" cc ... gsc-cc-opts ... gsc-static-opts ...
                           (gsc-source-include-options sources) ...
                           output-c output-c_])
                  (invoke (gerbil-gcc)
                          ["-w" "-o" output-bin
                           output-o output-o_ output-ld-opts ... configured-ld-opts ...
                           (if (gerbil-enable-shared?) [rpath] []) ...
                           "-L" gerbil-libdir "-lgambit" ld ...]))
                (delete-exe-stub-files output-scm keep-scm?
                                       [output-c output-c_ output-o output-o_])))
          (if (current-compile-parallel)
            (add-compile-job! compile-it)
            (compile-it))))))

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

(def (static-module-search-path staticdir)
  (let* ((dirs (load-path))
         (dirs
          (let (user-libpath (getenv "GERBIL_PATH" #f))
            ;; this might have changed if we programmatically set it
            ;; can happen in tests
            (if user-libpath
              (let (user-libpath (user-libdir (current-compilation-target)))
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
    (if (member staticdir dirs) dirs (append dirs [staticdir]))))

;; Both executable linkers must choose the same implementation. Keep the
;; builtin IDs of empty re-exports, but omit them from the native inputs.
;; Those in the libraries to exclude can't be used, unless the output goes there too. The
;; interfaces of modules can be in another library than their code.
(def (resolve-link-modules ctx libdir separate? exclude: (exclude []) interfaces: (interfaces libdir))
  (def staticdir (path-expand "static" libdir))
  (def dirs
    (let ((excluded (map (cut path-expand "static" <>) exclude))
          (output (path-expand "static" (or (current-compile-output-dir) "."))))
      (filter (lambda (dir) (or (equal? dir output) (not (member dir excluded))))
              (static-module-search-path staticdir))))
  (def seen (make-hash-table))
  (def result [])

  ;; A new std/ ID is an overlay. A replacement can disagree with callers
  ;; already compiled against the installed interface (including fast calls).
  ;; Test ownership against distribution files, never cached C or object files.
  (def (check-origin id selected installed)
    (def (same-file?)
      (and (file-exists? installed)
           (equal? (path-normalize selected) (path-normalize installed))))
    (unless (equal? selected installed)
      (cond
       ((or (equal? id "gerbil") (string-prefix? "gerbil/" id))
        (unless (same-file?)
          (raise-compile-error "the :gerbil namespace is reserved" id selected installed)))
       ((or (equal? id "std") (string-prefix? "std/" id))
        (when (and (file-exists? installed) (not (same-file?)))
          (raise-compile-error "cannot replace an installed :std module" id selected installed))))))

  (def (resolve id)
    (let (file (string-append (static-module-name id) ".scm"))
      (let lp ((rest dirs))
        (match rest
          ([dir . rest]
           (let (path (path-expand file dir))
             (if (file-exists? path)
               (begin
                 (check-origin id path (path-expand file staticdir))
                 path)
               (lp rest))))
          (else (raise-compile-error "cannot find static module" id file))))))

  (def (add! mod)
    (let* ((runtime? (string? mod))
           (id (if runtime? mod (symbol->string (expander-context-id mod)))))
      ;; Check the imported interface independently: the load path may
      ;; supply only an .ssi while the static source comes from Gerbil.
      (when (module-context? mod)
        (alet (path (module-source-path mod))
          (when (equal? (path-extension path) ".ssi")
            (let* ((owner (module-file-id (expander-context-id mod)))
                   (ssi (string-append (module-id->path-string owner) ".ssi")))
              (check-origin id path
                            (let (installed (path-expand ssi libdir))
                              (if (file-exists? installed)
                                installed
                                (path-expand ssi interfaces))))))))
      (unless (hash-get seen id)
        (hash-put! seen id #t)
        (let* ((scm (resolve id))
               (core? (and separate? (string-prefix? "gerbil/core" id)))
               (source (and (not core?) (or runtime? (eq? ctx mod) (not (file-empty? scm))) scm)))
          (set! result (cons (cons id source) result))))))
  (for-each add! gerbil-runtime-modules)
  (for-each add! (core-runtime-module-deps ctx))
  (add! ctx)
  (reverse! result))

(def (file-empty? path)
  (zero? (file-info-size (file-info path #t))))

;; This is the boundary between expansion and compilation. Verify the expanded
;; tree, optionally optimize it, then assign names shared by all output
;; sections. The .ssi describes bindings for the expander and the .ssxi supplies
;; facts to later compiler invocations.
(def (compile-top-module ctx opts)
  (parameterize ((current-expander-context ctx)
                 (current-expander-phi 0)
                 ;; Verification and SSXI generation need the same declaration tables.
                 (current-compile-optimizer-info
                  (if (current-compile-optimize)
                    (current-compile-optimizer-info)
                    (make-optimizer-info)))
                 (current-expander-marks [])
                 (current-compile-symbol-table
                  (make-symbol-table))
                 (current-compile-runtime-sections
                  (make-hash-table-eq))
                 ;; not tried for other targets
                 (current-compile-keyword-entries
                  (and (eq? (current-compilation-target) 'C) (make-hash-table-eq)))
                 (current-compile-runtime-names
                  (make-hash-table)))
    ;; The distributed bootstrap must respect the target build's host policy.
    (def method-modules
      (and (eq? (current-compilation-target) 'C) hybrid-hosts?
           (not (pgetq portable: opts)) (make-hash-table-eq)))
    (def source-records
      (begin
        (verbose "compile " (expander-context-id ctx))
        (with-driver-mutex
          (optimize! ctx (current-compile-optimize) method-modules))))
    (collect-bindings ctx)

    (compile-runtime-code ctx method-modules)
    ;; A failed rebuild must never pair a new SSI with stale effects.
    (let (path (compile-output-file ctx #f ".ssxi"))
      (hash-remove! compiled-ssxi-sources (path-expand path))
      (remove-output-file path))
    (compile-meta-code ctx)

    (compile-ssxi-code ctx ['begin (apply-generate-ssxi (module-context-code ctx)) source-records ...])))

(def (collect-bindings ctx)
  (apply-collect-bindings
   (module-context-code ctx)))

;; An explicit host choice applies to every module. Gerbil's
;; --enable-multiple-hosts reaches Gambit as --disable-single-host.
(def hybrid-hosts?
  (not (find (lambda (arg)
               (or (equal? arg "--disable-single-host")
                   (equal? arg "--enable-single-host")
                   (string-prefix? "--enable-single-host=" arg)))
             (string-split (configure-command-string) #\'))))

;; Keep local calls in a single C function for small, single-entry programs.
;; Ignore syntax, re-exports and duplicate names for the same binding.
;; Registered methods are additional entry points outside the export list.
(def (single-entry-module? ctx)
  (let lp ((rest (module-context-export ctx)) (entry #f))
    (match rest
      ([out . rest]
       (let (bind (and (fxzero? (module-export-phi out)) (core-resolve-module-export out)))
         (cond
          ((not (and (module-binding? bind) (eq? ctx (module-binding-context bind))))
           (lp rest entry))
          ((or (not entry) (eq? entry bind))
           (lp rest bind))
          (else #f))))
      (else #t))))

;; Generate a loader even for a module with no runtime expressions of its own.
;; If a phase-zero body exists, record its section for the interface and load it
;; after its dependencies.
(def (compile-runtime-code ctx method-modules)
  (def (compile1 ctx)
    (let* ((code (module-context-code ctx))
           (rtm  (let (idstr (module-id->path-string (expander-context-id ctx)))
                   (string-append idstr "~0")))
           (rtc? (apply-find-runtime-code code)))
      (when rtc?
        (hash-put! (current-compile-runtime-sections) ctx rtm))
      (generate-runtime-code ctx code (and rtc? rtm))))

  (def (generate-runtime-code ctx code rtm)
    (let* ((runtime-code? (and rtm #t))
           (lifts (box []))
           (runtime-code
            (and runtime-code?
                 (parameterize ((current-expander-context ctx)
                                (current-expander-phi 0)
                                (current-compile-lift lifts)
                                (current-compile-marks (make-hash-table-eq))
                                (current-compile-fixed-entries
                                 (and (current-compile-optimize)
                                      (current-compile-fast-call)
                                      (eq? (current-compilation-target) 'C)
                                      (optimizer-info-fixed-entries (current-compile-optimizer-info)))))
                   (apply-generate-runtime code))))
           (runtime-code
            (and runtime-code?
                 (if (null? (unbox lifts))
                   runtime-code
                   ['begin (reverse (unbox lifts)) ... runtime-code])))
           (loader-code
            (parameterize ((current-expander-context ctx))
              (apply-generate-loader code)))
           (loader-code
            ['begin loader-code (if runtime-code? ['load-module rtm] '(begin))])
           (scm0 (compile-output-file ctx 0 ".scm"))
           (scmrt (compile-output-file ctx #f ".scm"))
           (scms (compile-static-output-file ctx)))
      (when runtime-code?
        ;; Gambit knows the final label count after lifting and inlining.
        ;; Keep the choice with the Scheme source for static builds too.
        (compile-scm-file scm0
          (if (and method-modules (not (hash-get method-modules ctx)) (single-entry-module? ctx))
            ['begin '(##meta-info cc-options "-D___SINGLE_HOST -D___SINGLE_HOST_LIMIT=4096")
                    runtime-code]
            runtime-code)))
      (parameterize ((current-compile-gsc-options #f)
                     (current-compile-debug #f))
        (compile-scm-file scmrt loader-code))
      (replace-output-file scms
        (lambda (tmp)
          (if runtime-code?
            (copy-scheme-file scm0 tmp)
            (call-with-output-file tmp void))))
      (collect-compile-output! scms)))

  (let (all-modules (cons ctx (lift-nested-modules ctx)))
    (for-each
      (lambda (ctx)
        ;; declarations are module scoped and are not inherited by nested modules
        (parameterize ((current-compile-decls []))
          (compile1 ctx)))
      all-modules)))

;; Write the interface with the module's prelude and namespace. Emit the
;; executable blocks accumulated by the meta generator separately so importers
;; can load compiled transformers.
(def (compile-meta-code ctx)
  (def (compile-ssi code)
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
      (with-output-to-scheme-file path
        (lambda ()
          (displayln "prelude:" " " prelude)
          (when pkg (displayln "package:" " " pkg))
          (displayln "namespace:" " " ns)
          (newline)
          (pretty-print code)
          (when rt
            (pretty-print
             ['%#call ['%#ref 'load-module] ['%#quote rt]]))))))

  (def (compile-phi part)
    (match part
      ([phi-ctx phi n code]
       (let ((code
              (parameterize ((current-expander-context phi-ctx)
                             (current-expander-phi phi))
                (generate-runtime-phi code (native-phase-section?))))
             (types? (string? n)))
         ;; Numbered syntax sections share the outer compilation unit.
         ;; Named type sections belong to the module that declares the types.
         ;; Type sections are compiler-synthesized one-shot descriptors, so they
         ;; need neither user gsc options (such as _gambit#.scm), debug info, nor inlining.
         (if types?
           (parameterize ((current-compile-gsc-options
                           ["-target" (symbol->string (current-compilation-target))])
                          (current-compile-debug #f))
             (compile-scm-file (compile-output-file phi-ctx n ".scm")
                               code #t #f))
           (let (path (compile-output-file ctx n ".scm"))
             (cond
              ((hash-get other-files n)
               => (lambda (other)
                    (compile-scm-file other code #t #t (path-directory path))))
              (else
               (compile-scm-file path code #t)))))))))

  ;; sections whose Scheme file can't have its usual name: number -> path
  (def other-files (make-hash-table))

  (let ((values ssi-code phi-code)
        (generate-meta-code ctx))
    (compile-ssi ssi-code)
    (claim-section-files! ctx phi-code other-files)
    (for-each compile-phi phi-code)))

;; On most Windows PCs, C: gives a long name a short one too: module~0~types.scm can be
;; MODULE~1.SCM, and writing module~1.scm would then overwrite it. A file that is there
;; before keeps its name to itself, so create those of the syntax sections first. If a name is
;; taken, that file stays as it is, and the Scheme file of the section goes in a directory of
;; its own, where all names are short. gsc picks an unused name for the object file.
(cond-expand
  ((or windows mingw64 mingw32)
   (def (claim-section-files! ctx phi-code other-files)
     (for-each
       (match <>
         ([_ _ (? number? n) _]
          (let (path (compile-output-file ctx n ".scm"))
            (unless (and (claim-file-name! path)
                         ;; one gsc at a time doesn't mix up its .c files
                         (or (not (or (current-compile-native-job-collector) (current-compile-parallel)))
                             (claim-file-name! (compile-output-file ctx n ".c"))
                             ;; not an empty one for the loader
                             (begin (remove-output-file path) #f)))
              ;; without an object, the loader needs the Scheme file next to those of the module
              (unless (native-phase-section?)
                (raise-compile-error "Windows has this file name as the short name of another file" path))
              (let (dir (path-expand "short~" (path-directory path)))
                (with-driver-mutex (create-directory* dir))
                (hash-put! other-files n (path-expand (path-strip-directory path) dir))))))
         (_ (void)))
       phi-code))

   ;; => #f if path is the short name of another file. That file is never opened, moved or removed.
   (def (claim-file-name! path)
     (let* ((path (path-expand path))
            (dir (path-directory path))
            (name (path-strip-directory path)))
       (def (listed?)
         (and (ormap (cut string-ci=? name <>) (directory-files dir)) #t))
       ;; => #f if there is a file; another compiler can have made it just now
       (def (create-file)
         (with-catch
          (lambda (exn)
            (if (file-exists? path) #f (raise exn)))
          (lambda ()
            (close-port (open-output-file [path: path create: #t]))
            #t)))
       (with-driver-mutex
        (or (listed?)
            (let (created? (create-file))
              (or (listed?)
                  (begin
                    ;; NTFS remembers a removed name for 15 seconds: a file made by the short
                    ;; name then gets the long name that went with it.
                    (when created? (delete-file path))
                    #f))))))))
  (else
   (defrule (claim-section-files! ctx phi-code other-files) (void))))

;; Associate the sidecar with this expansion only after it is published.
(def (compile-ssxi-code (ctx :- module-context) records)
  (let (path (compile-output-file ctx #f ".ssxi"))
    (verbose "compile " path)
    (replace-output-file path
      (lambda (tmp)
        (call-with-output-file [path: tmp . scheme-file-settings]
          (lambda (port)
            (write-ssxi (expander-context-id ctx) records port)))))
    (hash-put! compiled-ssxi-sources (path-expand path) ctx)
    (collect-compile-output! path)))

(def (generate-meta-code ctx)
  ;; => ssi-code [[phi-ctx phi n phi-code] ...]
  (let* ((state (make-meta-state ctx))
         (ssi-code (generate-meta-type-section state
                     (lambda () (apply-generate-meta (module-context-code ctx) state: state)))))
    (values ssi-code (meta-state-end! state))))

(def (lift-nested-modules ctx)
  (let (modules (box []))
    (apply-lift-modules (module-context-code ctx) modules: modules)
    (reverse (unbox modules))))

;;; utilities
;; The object file goes in output-dir, or next to path.
(def (compile-scm-file path code (phi? #f) (inline? phi?) (output-dir #f))
  (verbose "compile " path)
  (with-output-to-scheme-file path
    (lambda ()
      (pretty-print
       `(declare
          (block)
          (standard-bindings)
          (extended-bindings)
          ,@(if inline? '((inlining-limit 200)) '())))
      (pretty-print code)))
  ;; Only target C has objects. For js the code of a module stays Scheme: -exe or a loader
  ;; makes the JavaScript, and the compiler runs the code of the macros from the .scm.
  (when (native-phase-section?)
    (let (job (make-native-compile-job path phi? output-dir))
      (cond
       ((current-compile-native-job-collector) => (cut <> job))
       ((current-compile-parallel) (queue-native-compile-job! job))
       (else (execute-native-compile-job! job))))))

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
       (if (current-compile-debug)
         ["-debug-source" "-track-scheme" (reverse opts) ...]
         (reverse opts))))))

;; Only native code gains from data. Leave the Scheme readable when there will be
;; none; the bootstrap sources are such output too.
(def (native-phase-section?)
  (and (eq? (current-compilation-target) 'C)
       (or (current-compile-native-job-collector) (current-compile-invoke-gsc))
       #t))

(def (gsc-cc-options (phi? #f) static: (static? #f))
  (if phi?
    (if (current-compile-debug)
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
         (if (current-compile-debug)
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
    ["-cc-options" (string-append "-I " (shell-quote staticdir)
                                  " -I " (shell-quote user-staticdir))]))

;; The C code of a module can include files that are found from the directory of its static code, and can be compiled elsewhere
(def (gsc-source-include-options sources)
  (def directories
    (foldl (lambda (source directories)
             (let (directory (path-directory (path-expand source)))
               (if (member directory directories) directories (cons directory directories))))
           [] sources))
  ["-cc-options" (string-join (map (lambda (directory) (string-append "-I " (shell-quote directory))) (reverse directories)) " ")])

;; Gambit evaluates -cc-options in a shell command, so a path in them must be
;; quoted: it can have spaces. On Windows the shell is cmd, and a path has no ".
(def (shell-quote (str : :string))
  => :string
  (cond-expand
    ((or windows mingw64 mingw32)
     (string-append "\"" str "\""))
    (else
     (string-append
      "'"
      (apply string-append
        (map (lambda (c) (if (eqv? c #\') "'\\''" (string c)))
             (string->list str)))
      "'"))))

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

(def (make-native-compile-job path phi? (output-dir #f))
  (let ((gsc-link-opts (gsc-link-options phi?))
        (gsc-cc-opts (gsc-cc-options phi?))
        (gsc-ld-opts (gsc-ld-options phi?)))
    ['gsc 1 path (current-directory) (gerbil-gsc)
     [(if output-dir ["-o" output-dir] []) ... gsc-cc-opts ... gsc-ld-opts ... gsc-link-opts ...]]))

(def (execute-native-compile-job! job (run invoke))
  => :void
  (match job
    (['gsc 1 path directory program options]
     (parameterize ((current-directory directory))
       (run program [options ... path])))
    (else (error "invalid native compile job" job)))
  (void))

(def (queue-native-compile-job! job)
  => :void
  (match job
    (['gsc 1 path directory _ _]
     (queue-compile-job! (cut execute-native-compile-job! job) job
                         (file-size (path-expand path directory))))
    (else (error "invalid native compile job" job)))
  (void))

(def (gsc-compile-file path phi?)
  (execute-native-compile-job! (make-native-compile-job path phi?)))

(def (compile-output-file ctx n ext)
  (def (section-string n)
    (cond
     ((number? n) (number->string n))
     ((symbol? n) (symbol->string n))
     ((string? n) n)
     (else
      (raise-compile-error "Unexpected section" n))))

  (let* ((base (compile-module-output-base ctx))
         (path (if n
                 (string-append base "~" (section-string n) ext)
                 (string-append base ext))))
    (with-driver-mutex (create-directory* (path-directory path)))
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
    (with-driver-mutex (create-directory* (path-directory path)))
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
             stderr-redirection: (stderr-redirection #f))
  (verbose "invoke " [program . args])
  (let* ((proc (open-process [path: program arguments: args
                                    stdout-redirection: stdout-redirection
                                    stderr-redirection: stderr-redirection]))
         (output (and (or stdout-redirection stderr-redirection)
                      (read-line proc #f))))
    (let (status (process-status proc))
      (close-port proc)
      (unless (zero? status)
        (display output)
        (raise-compile-error "Compilation error; process exit with nonzero status"
                             [program . args]
                             status)))))
