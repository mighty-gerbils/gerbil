;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; support for library build scripts
;;; build-spec: see documentation in doc/reference/make.md

(import :gerbil/compiler
        (only-in :gerbil/compiler/base
                 available-build-cores
                 abort-pending-compile-jobs!
                 current-compile-bundle-libdir)
        :gerbil/expander
        :std/sync/completion
        :std/sync/channel
        :std/sync/nursery
        :std/list/list
        :std/list/list-builder
        :std/list/plist
        :std/string/path
        :std/iter)
(export make
        make-clean
        build-directory-bundle!
        shell-config
        env-cppflags
        env-ldflags
        include-gambit-sharp
        pkg-config
        pkg-config-libs
        pkg-config-cflags
        ldflags
        cppflags
        append-options
        enable-shared?)

(def default-gambit-gsc (path-expand "~~bin/gsc"))
(def default-gerbil-gxc (path-expand "~~bin/gxc"))

(extern namespace: #f
  ##cvmr
  ##get-min-heap
  ##set-min-heap!
  ##get-live-percent
  ##set-live-percent!)

;; Tune the Gambit SMP VM processor count and heap sizing directly in Scheme
;; when running parallel builds, avoiding shell wrapper flags or GAMBOPT
;; mutations that would leak p<N> into child gsc worker subprocesses.
(def (ensure-smp-build-runtime! cores)
  (when (and (gerbil-runtime-smp?)
             (fixnum? cores)
             (fx> cores 1))
    (let* ((target (min cores (##cpu-count)))
           (cur (##current-vm-processor-count)))
      (when (and (fx> cur 1) (fx< cur target))
        (##cvmr target))
      ;; Derive nursery floor proportionally from active SMP worker count
      ;; (8 MiB per active worker) so GC scales cleanly without hardcoding.
      (let ((min-heap (* target 8 1024 1024)))
        (when (< (##get-min-heap) min-heap)
          (##set-min-heap! min-heap)))
      (when (< (##get-live-percent) 60)
        (##set-live-percent! 60)))))

#|
TODO:

  * Allow static-include: and gsc: without a ssi:, just a gxc:
    and don't nest, just add a dependency.

  * Allow for extra-dependency: to a list of other targets (as identified by spec-file ?)
    in the plist of gxc:, etc.

  * Provide a DSL to extend the spec language, each rule being defining one
    or multiple actions, each with inputs and outputs, its backgroundability,
    is perform method.

  * Learn from the successes and failures of ASDF, Bazel, Dune, Cmake, etc.
;; |#

;;; Functions that should be better moved some library...
(def (force-outputs)
  (force-output (current-error-port))
  (force-output))

(def __output-mx (make-mutex))

(def (message . lst)
  (do-with-lock __output-mx
    (apply displayln lst)
    (force-outputs)))

(def (prefix/ prefix path)
  (if prefix
    (string-append prefix "/" path)
    path))

;;; Settings: see details in doc/reference/make.md
(defstruct settings
  (srcdir libdir bindir prefix force optimize debug verbose build-deps
   libdir-prefix parallelize
   full-program-optimization
   build-release
   build-optimized
   target)
  transparent: #t constructor: :init!)

(defmethod {:init! settings}
  (lambda (self
      srcdir: (srcdir_ #f) libdir: (libdir_ #f) bindir: (bindir_ #f)
      prefix: (prefix_ #f) force: (force? #f)
      optimize: (optimize #t) debug: (debug_ #f)
      static: (_ignore-static #t)
      target: (target 'C)
      verbose: (verbose_ #f) build-deps: (build-deps_ #f)
      parallelize: (parallelize_ #t)
      full-program-optimization: (full-program-optimization #f)
      build-release: (build-release #f)
      build-optimized: (build-optimized #f))

    (def gerbil-path_ (delay-atomic (gerbil-path)))
    (def srcdir (or srcdir_ (error "srcdir must be specified")))
    (def libdir (or libdir_ (path-expand "lib" (force gerbil-path_))))
    (def bindir (or bindir_ (path-expand "bin" (force gerbil-path_))))
    (def prefix (or prefix_ (read-package-prefix srcdir)))
    (def libdir-prefix (if prefix (path-expand prefix libdir) libdir))
    (def build-deps (path-expand (or build-deps_ "build-deps") srcdir))
    (def parallelize (gerbil-build-cores parallelize_))
    (def verbose
      (cond
       (verbose_)
       ((getenv "GERBIL_BUILD_VERBOSE" #f) => string->number)
       (else #f)))
    (def debug
      (cond
       (debug_)
       ((getenv "GERBIL_BUILD_DEBUG" #f) #t)
       (else #f)))
    (struct-instance-init!
      self
      srcdir libdir bindir prefix force? optimize debug verbose build-deps
      libdir-prefix parallelize
      full-program-optimization
      build-release
      build-optimized
      target)))

(def (gerbil-build-cores (cpu-count-spec #t))
  ;; Default to true multi-core SMP build across available host cores;
  ;; GERBIL_BUILD_CORES=<n> (or explicit integer cpu-count-spec) adjusts concurrency.
  (cond
   ((integer? cpu-count-spec) cpu-count-spec)
   ((eq? cpu-count-spec #t) (available-build-cores))
   (else 0)))

(def (settings-verbose>=? settings level)
  (def verbose (settings-verbose settings))
  (and (real? level) (real? verbose) (>= verbose level)))

(def (read-package-prefix srcdir)
  (let (plist (with-catch false (lambda () (call-with-input-file (path-expand "gerbil.pkg" srcdir) read))))
    (alet (pkg (pgetq package: plist)) (and (symbol? pkg) (symbol->string pkg)))))


;;; Build item spec
(def (spec-type spec)
  (match spec
    ((? string? _) gxc:)
    ([(? keyword? type) . _] type)
    (else (error "Bad buildspec" spec))))

(def (spec-file spec settings)
  (match spec
    ((? string? modf)
     (source-path modf ".ss" settings))
    ([gxc: modf . opts]
     (source-path modf ".ss" settings))
    ([gsc: modf . opts]
     (source-path modf ".scm" settings))
    ([ssi: modf . deps]
     (source-path modf ".ssi" settings))
    ([(or exe: static-exe: optimized-exe: optimized-static-exe:)  modf . opts]
     (source-path modf ".ss" settings))
    ([static-include: file]
     (static-file-path file settings))
    ([copy: file]
     file)
    (else
     (error "Bad buildspec" spec))))

(def (spec-inputs spec settings)
  [(spec-file spec settings)
   (spec-extra-inputs spec settings) ...
   (append-map (cut spec-inputs <> settings) (spec-submodules spec)) ...])

(def (spec-extra-inputs spec settings)
  (match spec
    ([gxc: . _] (pgetq extra-inputs: (spec-plist spec) []))
    ([gsc: . _] (pgetq extra-inputs: (spec-plist spec) []))
    (_ [])))

(def (spec-submodules spec)
  (match spec
    ([gxc: . _] (pgetq submodules: (spec-plist spec) []))
    ([ssi: _ . submodules] submodules)
    (_ [])))

(def (spec-plist spec)
  (match spec
    ([(? (cut member <> '(gxc: gsc:))) _ [plist ...] . _] plist)
    (_ [])))

(def (spec-outputs spec settings)
  (match spec
    ((? string? modf) (gxc-outputs modf #f settings))
    ([gxc: modf . opts] (gxc-outputs modf opts settings))
    ([gsc: modf . opts] [(gsc-c-path modf settings)])
    ([ssi: modf . submodules] [(library-path modf ".ssi" settings)
                               (append-map (cut spec-outputs <> settings) submodules) ...])
    ([(or exe: static-exe: optimized-exe: optimized-static-exe:) modf . opts]
     [(binary-path modf opts settings)
      (static-path modf settings)])
    ([static-include: file] [(static-file-path file settings)])
    ([copy: file] [(library-path file #f settings)])
    (else (error "unknwon buildspec" spec))))

;; Outputs whose mtimes always advance on compilation (Ninja restat semantics,
;; Model 22 v2 & Model 32): gxc .ssi/.ssxi.ss and ~0.scm/static/*.scm preserve
;; mtime under early cutoff, so freshness comparisons use the pure loader .scm
;; while existence checks still verify .ssi, .scm, and static/*.scm.
(def (spec-freshness-outputs spec settings)
  (match spec
    ((? string? modf) [(library-path modf ".scm" settings)])
    ([gxc: modf . _] [(library-path modf ".scm" settings)])
    (else (spec-outputs spec settings))))

(def (make buildspec . rest)
  (def settings (apply make-settings rest))
  (with-catch
   (lambda (exn)
     (when (> (settings-parallelize settings) 1)
       (abort-pending-compile-jobs!))
     (raise exn))
   (lambda ()
     (parameterize ((current-directory (settings-srcdir settings))
                    (current-expander-compiling? #t))
       (add-load-path! (settings-srcdir settings))
       (make-build buildspec settings))
     (when (> (settings-parallelize settings) 1)
       (execute-pending-compile-jobs!)))))

;; Order specs by declared consumer count so shared dependencies expand first.
;; Hints are advisory only; actual dependency waits still come from expansion.
(def (dependency-build-order specs module-id source-path (workers 1))
  (def consumers (make-hash-table-eq))
  (def positions (make-hash-table-eq))
  (def source-ids (make-hash-table))
  (def resolved-paths (make-hash-table))
  (for-each (lambda (spec position)
              (let ((id (module-id spec)) (path (source-path spec)))
                (hash-put! consumers id 0)
                (hash-put! positions id position)
                (when (member (path-extension path) '(".ss" ".ssi"))
                  (let (norm (path-normalize (core-resolve-module-path path)))
                    (hash-put! resolved-paths path norm)
                    (hash-put! source-ids norm id)))))
            specs (iota (length specs)))
  (def (source-hints path)
    (def seen (make-hash-table-eq))
    (def (hint! datum)
      (cond
       ((symbol? datum)
        (let (text (symbol->string datum))
          (when (and (> (string-length text) 1)
                     (eqv? (string-ref text 0) #\:))
            (hash-put! seen (module-strip-nesting
                             (string->symbol (substring text 1 (string-length text))))
                       #t))))
       ((string? datum)
        (alet (resolved
               (with-catch false
                 (lambda () (core-resolve-module-path datum path))))
          (alet (id (hash-get source-ids (path-normalize resolved)))
            (hash-put! seen id #t))))
       ((pair? datum) (for-each hint! datum))))
    (def (form! syntax)
      (when (stx-pair? syntax)
        (case (stx-e (stx-car syntax))
          ((import) (for-each hint! (syntax->datum (stx-cdr syntax))))
          ((begin) (for-each form! (syntax->list (stx-cdr syntax))))
          ((module)
           (for-each form! (syntax->list (stx-cdr (stx-cdr syntax)))))
          ((cond-expand)
           (for-each
             (lambda (branch)
               (when (stx-pair? branch)
                 (for-each form! (syntax->list (stx-cdr branch)))))
             (syntax->list (stx-cdr syntax)))))))
    (when (hash-key? resolved-paths path)
      (alet (body (core-read-module-declaration path))
        (for-each form! (syntax->list body))))
    (hash-keys seen))
  ;; Parse module headers concurrently across SMP VPs via native :std/sync/nursery.
  (let ((spec-hints
         (if (and (> workers 1) (> (length specs) 16))
           (parallel-map
             (lambda (spec)
               (cons (module-id spec) (source-hints (source-path spec))))
             specs
             workers: (min workers (length specs)))
           (map
             (lambda (spec)
               (cons (module-id spec) (source-hints (source-path spec))))
             specs))))
    (for-each
      (lambda (entry)
        (let ((self (car entry))
              (deps (cdr entry)))
          (for-each
            (lambda (dependency)
              (when (and (not (eq? dependency self)) (hash-key? consumers dependency))
                (hash-update! consumers dependency 1+ 0)))
            deps)))
      spec-hints))
  (list-sort
    (lambda (left right)
      (let* ((left-id (module-id left)) (right-id (module-id right))
             (a (hash-ref consumers left-id)) (b (hash-ref consumers right-id)))
        (if (= a b)
          (< (hash-ref positions left-id) (hash-ref positions right-id))
          (> a b))))
    specs))

(def (latest-compiled-object base)
  (let lp ((n 1) (obj #f))
    (let (next (string-append base ".o" (number->string n)))
      (if (file-exists? next)
        (lp (fx1+ n) next)
        obj))))

;; Ensure every emitted Scheme phase for a C-target module has an up-to-date
;; compiled .oN image, staged .bundle-obj/.o object, or pure manifest loader
;; so retries after an interrupted gsc build do not succeed with missing native
;; phase products.
(def (gxc-native-outputs-ready? mod settings
                                (pkg-bundle-dir #f)
                                (on-bundle-stale! #f))
  (if (eq? (settings-target settings) 'C)
    (let* ((ssi (library-path mod ".ssi" settings))
           (dir (path-directory ssi))
           (stem (path-strip-directory (path-strip-extension ssi)))
           (loader-base (path-expand stem dir))
           (loader-scm (string-append loader-base ".scm"))
           (static-scm (static-path mod settings))
           (runtime-base (path-expand (string-append stem "~0") dir))
           (runtime-scm (string-append runtime-base ".scm"))
           (build-home (getenv "GERBIL_BUILD_PREFIX" #f))
           (build-lib (and build-home
                           (path-expand "" (path-normalize (path-expand "lib" build-home)))))
           (norm-dir (and (file-exists? dir) (path-normalize dir)))
           (pkg-bundle (and pkg-bundle-dir
                            (path-expand "libgerbil-bundle.o1" pkg-bundle-dir)))
           (pkg-bundle-exists? (and pkg-bundle (file-exists? pkg-bundle)))
           (std-stage-obj
            (lambda (base-name)
              (and build-lib norm-dir
                   (let (norm-base (path-expand base-name norm-dir))
                     (and (string-prefix? (string-append build-lib "std/") norm-base)
                          (let* ((rel (substring norm-base
                                                 (string-length build-lib)
                                                 (string-length norm-base)))
                                 (static-name (shared-static-std0-name rel))
                                 (obj (if static-name
                                        (path-expand (string-append "static/" static-name ".o")
                                                     build-lib)
                                        (path-expand (string-append rel ".o")
                                                     (path-expand ".bundle-obj" build-home)))))
                            (and (file-exists? obj) obj)))))))
           (pkg-stage-obj
            (lambda (base-name)
              (and pkg-bundle-dir norm-dir
                   (let (norm-base (path-expand base-name norm-dir))
                     (and (string-prefix? pkg-bundle-dir norm-base)
                          (let* ((rel (substring norm-base
                                                 (string-length pkg-bundle-dir)
                                                 (string-length norm-base)))
                                 (obj (path-expand (string-append rel ".o")
                                                   (path-expand ".bundle-obj" pkg-bundle-dir))))
                            (and (file-exists? obj) obj)))))))
           (phase-ready?
            (lambda (scm)
              (let* ((base-path (path-strip-extension scm))
                     (base-name (path-strip-directory base-path))
                     (disk-obj (latest-compiled-object base-path)))
                (cond
                 (disk-obj
                  (not (file-newer? scm disk-obj)))
                 ((std-stage-obj base-name)
                  => (lambda (obj) (not (file-newer? scm obj))))
                 ((pkg-stage-obj base-name)
                  => (lambda (obj)
                       (and (not (file-newer? scm obj))
                            (begin
                              (when (and on-bundle-stale!
                                         pkg-bundle-exists?
                                         (file-newer? obj pkg-bundle))
                                (on-bundle-stale!))
                              #t))))
                 ((and (or pkg-bundle-dir
                           (and build-lib norm-dir
                                (string-prefix? (string-append build-lib "std/") norm-dir)))
                       (extract-pure-loader-deps scm))
                  (when (and on-bundle-stale!
                             pkg-bundle-exists?
                             (file-newer? scm pkg-bundle))
                    (on-bundle-stale!))
                  #t)
                 (else #f)))))
           (phase-prefix (string-append stem "~")))
      (and (file-exists? dir)
           (if (file-exists? loader-scm)
             (phase-ready? loader-scm)
             (and (or (latest-compiled-object loader-base)
                      (std-stage-obj stem)
                      (pkg-stage-obj stem))
                  #t))
           (or (not (file-exists? static-scm))
               (zero? (file-info-size (file-info static-scm)))
               (if (file-exists? runtime-scm)
                 (phase-ready? runtime-scm)
                 (and (or (latest-compiled-object runtime-base)
                          (std-stage-obj (string-append stem "~0"))
                          (pkg-stage-obj (string-append stem "~0")))
                      #t)))
           (andmap
            (lambda (name)
              (if (and (string-prefix? phase-prefix name)
                       (string-suffix? ".scm" name))
                (phase-ready? (path-expand name dir))
                #t))
            (directory-files dir))))
    #t))

(def (fastpath-extract-ssi-import-ids spec acc)
  (cond
   ((not acc) #f)
   ((symbol? spec)
    (let (s (symbol->string spec))
      (if (and (> (string-length s) 1) (eqv? (string-ref s 0) #\:))
        (cons (module-strip-nesting (string->symbol (substring s 1 (string-length s)))) acc)
        #f)))
   ((pair? spec)
    (case (car spec)
      ((phi:)
       (if (and (pair? (cdr spec)) (pair? (cddr spec)))
         (foldl (lambda (sub a) (fastpath-extract-ssi-import-ids sub a)) acc (cddr spec))
         #f))
      ((spec:)
       (if (and (pair? (cdr spec)) (pair? (cadr spec)))
         (fastpath-extract-ssi-import-ids (caadr spec) acc)
         #f))
      ((runtime:)
       (if (pair? (cdr spec))
         (fastpath-extract-ssi-import-ids (cadr spec) acc)
         #f))
      ((in:)
       (if (pair? (cdr spec))
         (if (not (cadr spec))
           acc
           (fastpath-extract-ssi-import-ids (cadr spec) acc))
         #f))
      (else #f)))
   (else #f)))

;; Read post-expansion dependency module IDs from a compiled .ssi file
;; without macro-expanding the .ss source (Model 26). Returns
;; (cons prelude-id import-ids), or #f to trigger conservative full expansion.
(def (fastpath-read-ssi-deps ssi-path)
  (and (file-exists? ssi-path)
       (call-with-input-file ssi-path
         (lambda (port)
           (let ((prelude 'gerbil/core)
                 (deps [])
                 (ok? #t))
             (def (walk form)
               (when (and ok? (pair? form))
                 (case (car form)
                   ((%#import)
                    (let (next (foldl (lambda (sp a) (fastpath-extract-ssi-import-ids sp a))
                                      deps (cdr form)))
                      (if next
                        (set! deps next)
                        (set! ok? #f))))
                   ((%#begin)
                    (for-each walk (cdr form)))
                   ((%#module)
                    (when (pair? (cdr form))
                      (for-each walk (cddr form)))))))
             (let loop ()
               (let (form (read port))
                 (cond
                  ((not ok?) #f)
                  ((eof-object? form)
                   (let ((seen (make-hash-table-eq)))
                     (let dedupe ((rest deps) (out []))
                       (match rest
                         ([d . tail]
                          (if (hash-get seen d)
                            (dedupe tail out)
                            (begin
                              (hash-put! seen d #t)
                              (dedupe tail (cons d out)))))
                         (else
                          (cons (and prelude (not (eq? prelude '<root>)) prelude)
                                (reverse out)))))))
                  ((eq? form prelude:)
                   (let (pre (read port))
                     (cond
                      ((eof-object? pre) (set! ok? #f))
                      ((or (not pre) (eq? pre '<root>)) (set! prelude #f))
                      ((symbol? pre)
                       (let (s (symbol->string pre))
                         (if (and (> (string-length s) 1) (eqv? (string-ref s 0) #\:))
                           (set! prelude (module-strip-nesting
                                          (string->symbol (substring s 1 (string-length s)))))
                           (set! ok? #f))))
                      (else (set! ok? #f)))
                     (loop)))
                  ((or (eq? form package:) (eq? form namespace:))
                   (read port)
                   (loop))
                  (else
                   (walk form)
                   (loop))))))))))

;; Parse a leading `#lang :<module>` header (matching core-read-module/lang).
;; Returns:
;;   (cons 'lang <mod-id>) for `#lang :<lib-module>`
;;   'lang-unknown         for any other `#lang ...` form (triggers full expansion)
;;   #f                    for normal Scheme files
(def (port-read-lang-module port)
  (let skip ()
    (let (c (peek-char port))
      (cond
       ((eof-object? c) #f)
       ((char-whitespace? c)
        (read-char port)
        (skip))
       ((eqv? c #\;)
        (read-line port)
        (skip))
       ((eqv? c #\#)
        (let (head (read-line port))
          (if (and (string? head)
                   (string-prefix? "#lang" head)
                   (or (fx= (string-length head) 5)
                       (char-whitespace? (string-ref head 5))))
            (let* ((rest (substring head 5 (string-length head)))
                   (pre (with-catch (lambda (_) #f)
                          (lambda () (call-with-input-string rest read)))))
              (if (and (symbol? pre)
                       (let (s (symbol->string pre))
                         (and (fx> (string-length s) 1)
                              (eqv? (string-ref s 0) #\:))))
                (let (s (symbol->string pre))
                  (cons 'lang (module-strip-nesting
                               (string->symbol (substring s 1 (string-length s))))))
                'lang-unknown))
            #f)))
       (else #f)))))

;; Recursively collect all static (include ...) / (%#include ...) file paths
;; referenced by a Scheme source file, or identify a `#lang :<reader-mod>`
;; header (Model 26 & Model 31). Returns `(values includes lang-reader-id)`:
;;   - Normal Scheme file: `(values (list ...) #f)` or `(values #f #f)` on fallback.
;;   - `#lang :<reader>`:  `(values '() reader-id)`.
;;   - Unknown `#lang`:    `(values #f #f)` (conservative fallback to full expansion).
(def (fastpath-collect-source-includes src-path)
  (let (lang-info (call-with-input-file src-path port-read-lang-module))
    (cond
     ((pair? lang-info)
      (values [] (cdr lang-info)))
     ((eq? lang-info 'lang-unknown)
      (values #f #f))
     (else
      (let ((visited (make-hash-table))
            (includes [])
            (ok? #t))
        (def (scan-file! path primary?)
          (when (and ok? (not (hash-get visited path)))
            (hash-put! visited path #t)
            (let (dir (path-directory path))
              (def (walk form)
                (when (and ok? (pair? form))
                  (case (car form)
                    ((include %#include)
                     (if (and (pair? (cdr form)) (null? (cddr form)) (string? (cadr form)))
                       (let (inc (path-expand (cadr form) dir))
                         (if (file-exists? inc)
                           (begin
                             (set! includes (cons inc includes))
                             (scan-file! inc #f))
                           (set! ok? #f)))
                       (set! ok? #f)))
                    ((begin %#begin begin-syntax %#begin-syntax)
                     (for-each walk (cdr form)))
                    ((module %#module)
                     (when (pair? (cdr form))
                       (for-each walk (cddr form))))
                    ((cond-expand %#cond-expand)
                     (for-each
                       (lambda (clause)
                         (when (pair? clause)
                           (for-each walk (cdr clause))))
                       (cdr form))))))
              (if (and (not primary?) (call-with-input-file path port-read-lang-module))
                (set! ok? #f)
                (call-with-input-file path
                  (lambda (port)
                    (let loop ()
                      (let (form (read port))
                        (unless (or (not ok?) (eof-object? form))
                          (walk form)
                          (loop))))))))))
        (scan-file! src-path #t)
        (values (and ok? includes) #f))))))

(def (spec-outputs-complete? spec settings
                             (pkg-bundle-dir #f)
                             (on-bundle-stale! #f))
  (match spec
    ((? string? modf)
     (gxc-native-outputs-ready? modf settings pkg-bundle-dir on-bundle-stale!))
    ([gxc: modf . _]
     (gxc-native-outputs-ready? modf settings pkg-bundle-dir on-bundle-stale!))
    (else #t)))

(def (make-build buildspec-in settings)
  (let* ((libdir (settings-libdir settings))
         (_ (create-directory* libdir))
         (pkg-bundle-dir
          (and (eq? (settings-target settings) 'C)
               (not (getenv "GERBIL_BUILD_PREFIX" #f))
               (let ((norm-lib (with-catch (lambda (_) #f)
                                 (lambda () (path-expand "" (path-normalize (path-expand libdir))))))
                     (home-lib (with-catch (lambda (_) #f)
                                 (lambda () (path-expand "" (path-normalize (path-expand "lib" (gerbil-home))))))))
                 (and norm-lib (not (equal? norm-lib home-lib)) norm-lib)))))
    (parameterize ((current-compilation-target (settings-target settings))
                   (current-compile-bundle-libdir pkg-bundle-dir))
      (def buildspec (normalize-buildspec buildspec-in))
    ;; detect and report duplicate files in the buildspec up front
    (let (file-counts (make-hash-table))
      (for (spec buildspec)
        (let (f (spec-file spec settings))
          (hash-put! file-counts f (+ 1 (hash-ref file-counts f 0)))))
      (let (dups (filter-map (lambda (kv) (and (> (cdr kv) 1) (car kv)))
                             (hash->list file-counts)))
        (unless (null? dups)
          (error "Duplicate files in buildspec" dups))))
    ;; fine-grained mutexes for source-identities and dependency timestamp caches;
    ;; module imports run concurrently via expander per-module single-flight (Model 20 v2)
    ;; and library timestamps resolve purely without mutating global load-path (Model 22 v2).
    (def source-id-mx (make-mutex 'make/source-id))
    (def dep-ts-mx (make-mutex 'make/dep-ts))
    (def lib-load-path
      (cons (settings-libdir settings)
            (filter (lambda (p) (not (equal? p (settings-srcdir settings))))
                    (load-path))))
    ;; table of module id -> completion, indicating completion of a build
    (def completions (make-hash-table-eq))
    ;; same-process incremental invalidation tables (Model 24):
    ;;   pre-cached: modules already present in __module-registry before this build
    ;;   stale-ids:  modules whose primary source, included files, or extra-inputs
    ;;               changed content since their cached expansion
    (def pre-cached (make-hash-table-eq))
    (def stale-ids (make-hash-table-eq))
    ;; channel of compilation work ready to be performed
    (def workch (make-channel))
    ;; the build workers
    (def build-worker-count
      (max 1 (settings-parallelize settings)))
    (ensure-smp-build-runtime! build-worker-count)
    (def source-identities (make-hash-table))
    ;; spec module id
    (def (module-id spec)
      (let* ((file (spec-file spec settings))
             (ext (path-extension file)))
        (case ext
          ((".ss" ".ssi")
           (or (with-lock source-id-mx
                 (lambda () (hash-get source-identities file)))
               (let (id (core-read-module-id file))
                 (with-lock source-id-mx
                   (lambda ()
                     (or (hash-get source-identities file)
                         (begin
                           (hash-put! source-identities file id)
                           id)))))))
          (else
           (string->symbol file)))))

    ;; does the spec need building?
    (def bundle-stale? #f)
    (def pkg-bundle-path
      (and pkg-bundle-dir (path-expand "libgerbil-bundle.o1" pkg-bundle-dir)))
    (def (mark-bundle-stale!)
      (set! bundle-stale? #t))
    (def (build? spec)
      (or (settings-force settings)
          (not (spec-outputs-complete? spec settings pkg-bundle-dir mark-bundle-stale!))
          (let ((inputs (spec-inputs spec settings))
                (outputs (spec-outputs spec settings))
                (fresh-outputs (spec-freshness-outputs spec settings)))
            (or (ormap (lambda (f) (not (and f (file-exists? f))))
                       outputs)
                (ormap
                 (lambda (input)
                   (ormap (cut file-newer? input <>)
                          fresh-outputs))
                 inputs)))))
    ;; does the spec needs building because of newer dependencies?
    (def (custom-prelude-id? pid)
      (and pid
           (or (hash-get completions (module-strip-nesting pid))
               (not (string-prefix? "gerbil/" (symbol->string pid))))))
    (def (build-dependent? spec mod)
      (def fresh-outputs (spec-freshness-outputs spec settings))
      (def (newer? in)
        (cond
         ((or (module-context? in) (prelude-context? in))
          (let* ((id (expander-context-id in))
                 (ts (and id (with-catch false (lambda () (dependency-timestamp id))))))
            (and id
                 ;; Imports from this file are not external build dependencies.
                 (not (eq? (module-strip-nesting id) (expander-context-id mod)))
                 (if ts
                   (ormap (lambda (output) (> ts (file-timestamp output))) fresh-outputs)
                   #t))))
         ((module-import? in)   (newer? (module-import-source in)))
         ((module-export? in)   (newer? (module-export-context in)))
         ((import-set? in)      (newer? (import-set-source in)))
         (error "unexpected import" in)))
      (or (let (pre (core-context-prelude mod))
            (and pre
                 (custom-prelude-id? (expander-context-id pre))
                 (newer? pre)))
          (ormap newer? (module-context-import mod))))

    ;; per-build memoization of library timestamps, invalidated before posting
    ;; completion whenever a spec is rebuilt so dependents never read stale data
    (def dep-timestamps (make-hash-table-eq))
    (def (invalidate-dependency-timestamp! mod-id)
      (with-lock dep-ts-mx
        (lambda ()
          (hash-remove! dep-timestamps mod-id)
          (for-each
            (lambda (k)
              (when (eq? (module-strip-nesting k) mod-id)
                (hash-remove! dep-timestamps k)))
            (hash-keys dep-timestamps)))))
    (def (dependency-timestamp id)
      (let (cached (with-lock dep-ts-mx
                     (lambda () (hash-get dep-timestamps id))))
        (if cached
          (if (eq? cached 'missing)
            (error "cannot find library module" id)
            cached)
          ;; Pure functional load-path resolution: zero mutation of global load-path.
          (let (ts (with-catch
                    (lambda (exn)
                      (with-lock dep-ts-mx
                        (lambda () (hash-put! dep-timestamps id 'missing)))
                      (raise exn))
                    (lambda ()
                      (library-timestamp/load-path id lib-load-path))))
            (with-lock dep-ts-mx
              (lambda () (hash-put! dep-timestamps id ts)))
            ts))))

    ;; Abort helper (Model 29 `inv_NurseryCleanAbort`): close workch and fail
    ;; every incomplete completion so blocked coordinators wake immediately
    ;; when a worker or sibling coordinator raises an error.
    (def (abort-build! err)
      (with-catch void (lambda () (channel-close workch)))
      (hash-for-each
        (lambda (_ c)
          (completion-try-error! c err))
        completions))

    ;; the build worker itself
    (def rebuilt-any? #f)
    (def (build-worker)
      (for (spec workch)
        (let (id (module-id spec))
          (with-catch
           (lambda (e)
             (abort-build! e)
             (raise e))
           (lambda ()
             (set! rebuilt-any? #t)
             (build spec settings)
             (invalidate-dependency-timestamp! id)
             (completion-try-post! (hash-ref completions id) 'done))))))

    ;; the build coordinator
    (def (try-dependency-timestamp dep-id)
      (let (cached (with-lock dep-ts-mx
                     (lambda () (hash-get dep-timestamps dep-id))))
        (if cached
          (if (eq? cached 'missing) #f cached)
          (let (ts (with-catch
                    (lambda (_)
                      (with-lock dep-ts-mx
                        (lambda () (hash-put! dep-timestamps dep-id 'missing)))
                      #f)
                    (lambda ()
                      (library-timestamp/load-path dep-id lib-load-path))))
            (when ts
              (with-lock dep-ts-mx
                (lambda () (hash-put! dep-timestamps dep-id ts))))
            ts))))

    ;; Resolve a `#lang :<reader-mod>` module plus its in-buildspec `.ssi` imports
    ;; (e.g. `lang-reader` at phi=+1) so editing either the `#lang` module OR
    ;; its reader helper always invalidates `#lang` consumers (Model 31).
    (def (lang-reader-dep-ids lang-reader-id)
      (let (r-ssi (with-catch false
                    (lambda ()
                      (core-resolve-library-module-path/load-path
                       (library-symbol lang-reader-id) lib-load-path))))
        (and r-ssi
             (string-suffix? ".ssi" r-ssi)
             (let (r-deps (fastpath-read-ssi-deps r-ssi))
               (and r-deps
                    (let* ((r-pre (car r-deps))
                           (r-imps (filter (lambda (d)
                                             (hash-get completions (module-strip-nesting d)))
                                           (cdr r-deps))))
                      (cons lang-reader-id
                            (if (and r-pre (hash-get completions (module-strip-nesting r-pre)))
                              (cons r-pre r-imps)
                              r-imps))))))))

    ;; Single source of truth for full fast-path freshness verification (Model 26 & 31):
    ;; checks local outputs, static `(include ...)`, `#lang` reader + reader `.ssi` deps,
    ;; and all post-expansion `.ssi` imports. When `wait-completions?` is `#t`, waits on
    ;; every in-buildspec dependency completion before comparing timestamps.
    ;; Returns `(values fresh? include-newer?)`.
    (def (spec-fastpath-fresh? spec id wait-completions?)
      (let* ((file (spec-file spec settings))
             (ext (path-extension file))
             (fast-ssi (and (not (hash-get stale-ids id))
                            (not (hash-get pre-cached id))
                            (equal? ext ".ss")
                            (or (string? spec)
                                (and (pair? spec) (eq? (car spec) gxc:)))
                            (let (modf (if (string? spec) spec (cadr spec)))
                              (library-path modf ".ssi" settings)))))
        (if (and fast-ssi
                 (file-exists? fast-ssi)
                 (or (not wait-completions?) (not (build? spec))))
          (let-values (((includes lang-reader-id) (fastpath-collect-source-includes file)))
            (let* ((ssi-deps (and includes (fastpath-read-ssi-deps fast-ssi)))
                   (reader-ids (and ssi-deps
                                    (if lang-reader-id
                                      (lang-reader-dep-ids lang-reader-id)
                                      []))))
              (if (and includes ssi-deps reader-ids)
                (let ((prelude-id (car ssi-deps))
                      (dep-ids (cdr ssi-deps))
                      (fresh-outputs (spec-freshness-outputs spec settings)))
                  (if (ormap (lambda (inc)
                               (ormap (cut file-newer? inc <>) fresh-outputs))
                             includes)
                    (values #f #t)
                    (begin
                      (when wait-completions?
                        (let ()
                          (def (wait-id! dep-id)
                            (let (dep-top (module-strip-nesting dep-id))
                              (unless (eq? dep-top id)
                                (alet (completion (hash-get completions dep-top))
                                  (completion-wait! completion)))))
                          (when prelude-id (wait-id! prelude-id))
                          (for-each wait-id! reader-ids)
                          (for-each wait-id! dep-ids)))
                      (let* ((check-ids (append reader-ids dep-ids))
                             (check-ids
                              (if (and prelude-id (custom-prelude-id? prelude-id))
                                (cons prelude-id check-ids)
                                check-ids))
                             (any-newer?
                              (ormap
                               (lambda (dep-id)
                                 (let (dep-top (module-strip-nesting dep-id))
                                   (and (not (eq? dep-top id))
                                        (let (ts (try-dependency-timestamp dep-id))
                                          (if ts
                                            (ormap (lambda (output)
                                                     (> ts (file-timestamp output)))
                                                   fresh-outputs)
                                            #t)))))
                               check-ids)))
                        (values (not any-newer?) #f)))))
                (values #f #f))))
          (values #f #f))))

    (def (build-coordinator spec)
      (let ((id (module-id spec)))
        (with-catch
         (lambda (e)
           (abort-build! e)
           (raise e))
         (lambda ()
           (let* ((file (spec-file spec settings))
                  (ext (path-extension file))
                  (stale? (hash-get stale-ids id)))
             (let-values (((fresh? include-newer?) (spec-fastpath-fresh? spec id #t)))
               (if fresh?
                 ;; All inputs, includes, #lang reader, native outputs, and post-expansion
                 ;; .ssi deps are fresh: skip full macro expansion and unblock dependents.
                 (completion-try-post! (hash-ref completions id) 'done)
                 (begin
                   ;; If this source uses `#lang :<reader>` built in the same buildspec,
                   ;; wait for `<reader>` to finish compiling BEFORE `import-module` loads it.
                   (when (equal? ext ".ss")
                     (let (lang-info (call-with-input-file file port-read-lang-module))
                       (when (pair? lang-info)
                         (let (rdr-top (module-strip-nesting (cdr lang-info)))
                           (unless (eq? rdr-top id)
                             (alet (completion (hash-get completions rdr-top))
                               (completion-wait! completion)))))))
                   (let* ((mod (import-module file #f #f))
                          (expanded-id (expander-context-id mod)))
                     (when (member ext '(".ss" ".ssi"))
                       (core-module-record-extra-inputs! file (spec-inputs spec settings)))
                     (when (with-lock source-id-mx (lambda () (hash-key? source-identities file)))
                       (unless (eq? id expanded-id)
                         (error "module identity changed between header read and expansion" file)))
                     ;; Wait for custom preludes built in the same buildspec before compiling.
                     (alet (prelude (core-context-prelude mod))
                       (consider prelude expanded-id))
                     (for (in (module-context-import mod))
                       (consider in expanded-id))
                     (let* ((needs-build? (or stale? include-newer? (build? spec)))
                            (dep-changed? (and (not needs-build?) (build-dependent? spec mod))))
                       (if (or needs-build? dep-changed?)
                         (begin
                           ;; Re-expand pre-cached modules when a same-process edit triggered
                           ;; a rebuild, without evicting host-evaluated make.ss deps on fresh runs.
                           (when (and (fx> (hash-length stale-ids) 0)
                                      (hash-get pre-cached id)
                                      (member ext '(".ss" ".ssi")))
                             (core-invalidate-module! file))
                           ;; it needs to be built, put it to the work channel
                           (channel-put workch spec))
                         ;; no need to build, unblock dependents
                         (completion-try-post! (hash-ref completions id) 'done))))))))))))

    (def (consider in self)
      (cond
       ((module-context? in)  (wait-for in self))
       ((prelude-context? in) (wait-for in self))
       ((module-import? in)   (consider (module-import-source in) self))
       ((module-export? in)   (consider (module-export-context in) self))
       ((import-set? in)      (consider (import-set-source in) self))
       (else
        (error "unexpected import" in))))

    (def (wait-for ctx self)
      (alet* ((id (expander-context-id ctx)) ; :<root> prelude has no id
              ;; Nested modules are built with their enclosing file.
              (id (module-strip-nesting id)))
        ;; A module may import its own nested modules; never wait on itself.
        (unless (eq? id self)
          (alet (completion (hash-get completions id))
            (completion-wait! completion)))))

    ;; prepare the build
    (create-directory* (settings-bindir settings))
    (create-directory* (settings-libdir settings))
    (create-directory* (path-expand "static" (settings-libdir settings)))

    ;; Pre-populate module-id and check local staleness concurrently across SMP
    ;; VPs via native :std/sync/nursery `parallel-map`. On 0-edit and small
    ;; incremental builds (<= 16 locally dirty specs), skip the 374-file
    ;; `dependency-build-order` source header scan completely; on larger builds,
    ;; run `dependency-build-order` in parallel across all VPs.
    (let* ((spec-count (length buildspec))
           (pre-info
            (if (and (> build-worker-count 1) (> spec-count 16))
              (parallel-map
                (lambda (spec)
                  (vector spec (module-id spec) (build? spec)))
                buildspec
                workers: (min build-worker-count spec-count))
              (map
                (lambda (spec)
                  (vector spec (module-id spec) (build? spec)))
                buildspec)))
           (local-dirty-count
            (foldl (lambda (info acc) (if (vector-ref info 2) (fx1+ acc) acc))
                   0 pre-info)))
      ;; Prepare the completion table and invalidate any same-process cached
      ;; modules whose source, included files, or extra-inputs changed on disk.
      (for-each
        (lambda (info)
          (let* ((spec (vector-ref info 0))
                 (id (vector-ref info 1))
                 (file (spec-file spec settings))
                 (ext (path-extension file)))
            (hash-put! completions id (make-completion `(build ,id)))
            (when (and (member ext '(".ss" ".ssi"))
                       (core-module-cached? file))
              (let (inputs (spec-inputs spec settings))
                (if (or (settings-force settings)
                        (core-module-source-stale? file inputs))
                  (begin
                    (core-invalidate-module! file)
                    (hash-put! stale-ids id #t))
                  (hash-put! pre-cached id #t))))))
        pre-info)

      ;; Zero-thread 0-edit fast-path (Model 31): when no spec is locally dirty,
      ;; forced, stale, or pre-cached, verify full fast-path freshness (includes,
      ;; `#lang` readers, and `.ssi` deps) in a single `parallel-map` pass without
      ;; spawning per-module coordinator threads or build workers. If ANY spec
      ;; needs expansion or rebuild, fall through seamlessly to the full nursery DAG.
      (let ((zero-thread-clean?
             (and (not (settings-force settings))
                  (fxzero? local-dirty-count)
                  (fxzero? (hash-length stale-ids))
                  (fxzero? (hash-length pre-cached))
                  (let ((results
                         (if (and (> build-worker-count 1) (> spec-count 1))
                           (parallel-map
                             (lambda (info)
                               (let-values (((fresh? _)
                                             (spec-fastpath-fresh? (vector-ref info 0)
                                                                   (vector-ref info 1)
                                                                   #f)))
                                 fresh?))
                             pre-info
                             workers: (min build-worker-count spec-count))
                           (map
                             (lambda (info)
                               (let-values (((fresh? _)
                                             (spec-fastpath-fresh? (vector-ref info 0)
                                                                   (vector-ref info 1)
                                                                   #f)))
                                 fresh?))
                             pre-info))))
                    (not (memq #f results))))))
        (unwind-protect
          (begin
            (unless zero-thread-clean?
              ;; Order specs by dependency fanout only when a large rebuild warrants it.
              (let ((ordered-specs
                     (if (or (settings-force settings) (> local-dirty-count 16))
                       (dependency-build-order buildspec module-id (cut spec-file <> settings) build-worker-count)
                       buildspec)))
                ;; Nested native :std/sync/nursery structured concurrency (Model 29):
                ;; outer nursery supervises build workers; inner nursery supervises
                ;; per-spec coordinators, then closes `workch` so workers drain cleanly.
                ;; Any worker or coordinator error triggers `abort-build!`, waking
                ;; blocked siblings and deterministically reaping every thread.
                (with-nursery
                 (lambda (worker-nursery)
                   (for (i (in-range build-worker-count))
                     (nursery-spawn/name worker-nursery `(worker ,i) build-worker))
                   (unwind-protect
                     (with-nursery
                      (lambda (coord-nursery)
                        (for (spec ordered-specs)
                          (nursery-spawn/name coord-nursery `(build ,(spec-file spec settings))
                            (lambda () (build-coordinator spec))))))
                     (with-catch void (lambda () (channel-close workch))))))
                ;; Drain parallel gsc compile jobs before linking the shared package bundle
                ;; so all staged .c/.o/.ldd objects exist on disk.
                (when (> (settings-parallelize settings) 1)
                  (execute-pending-compile-jobs!))))
            ;; Link the shared package bundle when any spec was rebuilt, any
            ;; staged object / pure loader is newer than the existing bundle, or
            ;; the bundle does not exist yet.
            (when (and pkg-bundle-dir
                       (or rebuilt-any?
                           bundle-stale?
                           (not (file-exists? pkg-bundle-path))))
              (build-directory-bundle! pkg-bundle-dir)))
          (when pkg-bundle-dir
            (gsc-worker-pool-shutdown!))))))))

(def (bundle-find-executable name)
  (let loop ((dirs (string-split (getenv "PATH" "") #\:)))
    (match dirs
      ([dir . rest]
       (let (candidate (and (not (string-empty? dir)) (path-expand name dir)))
         (if (and candidate
                  (file-exists? candidate)
                  (eq? (file-type candidate) 'regular))
           candidate
           (loop rest))))
      (else #f))))

(def (bundle-invoke program args (capture? #f))
  (let* ((proc (open-process [path: program arguments: args
                                    stdout-redirection: capture?
                                    stderr-redirection: #f]))
         (output (and capture? (read-line proc #f)))
         (status (process-status proc)))
    (close-port proc)
    (unless (zero? status)
      (error "process exited abnormally" program status))
    (if (eof-object? output) "" output)))

(def (bundle-file-digests files)
  (def (cmd)
    (cond
     ((bundle-find-executable "sha256sum") => (lambda (c) [c "--"]))
     ((bundle-find-executable "shasum") => (lambda (c) [c "-a" "256" "--"]))
     (else (error "neither sha256sum nor shasum found in PATH"))))
  (def (batch group)
    (let* ((c (cmd))
           (out (bundle-invoke (car c) (append (cdr c) group) #t))
           (lines (filter (lambda (l) (not (string-empty? l)))
                          (string-split out #\newline))))
      (map (lambda (line)
             (let* ((w (car (filter (lambda (x) (not (string-empty? x)))
                                    (string-split line #\space))))
                    (d (if (string-prefix? "\\" w)
                         (substring w 1 (string-length w))
                         w)))
               d))
           lines)))
  (let lp ((rest files) (acc []))
    (if (null? rest)
      (reverse acc)
      (let-values (((group tail) (split-at rest (min (length rest) 32))))
        (lp tail (append (reverse (batch group)) acc))))))

(def (bundle-dedupe-flags flags)
  (let loop ((rest flags) (seen (make-hash-table)) (acc []))
    (match rest
      ([flag . tail]
       (if (and (> (string-length flag) 2)
                (or (string-prefix? "-L" flag) (string-prefix? "-l" flag))
                (hash-get seen flag))
         (loop tail seen acc)
         (begin
           (hash-put! seen flag #t)
           (loop tail seen (cons flag acc)))))
      (else (reverse acc)))))

;; Link staged dynamic objects and pure manifest loaders under <libdir> into
;; <libdir>/libgerbil-bundle.o1 whenever at least one bundleable module exists.
(def (build-directory-bundle! libdir-in)
  (let* ((libdir (path-expand "" (path-normalize (path-expand libdir-in))))
         (stage-dir (path-expand ".bundle-obj" libdir)))
    (let ((entries [])
          (ld-opts []))
      (def (walk path)
        (when (file-exists? path)
          (let (base (path-strip-directory path))
            (unless (or (string-prefix? "." base)
                        (string-suffix? ".dSYM" base)
                        (equal? base "static"))
              (cond
               ((eq? (file-type path) 'directory)
                (for-each (lambda (n) (walk (path-expand n path)))
                          (list-sort string<? (directory-files path))))
               ((string-suffix? ".scm" base)
                (let* ((norm (path-normalize path))
                       (rel-scm (substring norm (string-length libdir) (string-length norm)))
                       (rel (path-strip-extension rel-scm))
                       (disk-o (latest-compiled-object (path-strip-extension norm)))
                       (stage-c (path-expand (string-append rel ".c") stage-dir))
                       (stage-o (path-expand (string-append rel ".o") stage-dir))
                       (ldd-file (path-expand (string-append rel ".ldd") stage-dir))
                       (pure-deps (and (not disk-o) (extract-pure-loader-deps norm))))
                  (cond
                   (pure-deps
                    (set! entries (cons (vector rel #f pure-deps) entries)))
                   ((and (file-exists? stage-c) (file-exists? stage-o))
                    (set! entries (cons (vector rel disk-o #f) entries))
                    (when (file-exists? ldd-file)
                      (let (flags (call-with-input-file ldd-file read))
                        (when (list? flags)
                          (set! ld-opts (append (reverse flags) ld-opts))))))))))))))
      (walk libdir)
      (let* ((entries (reverse entries))
             (compiled-entries (filter (lambda (e) (not (vector-ref e 2))) entries))
             (pure-entries (filter (lambda (e) (vector-ref e 2)) entries)))
        (when (or (pair? compiled-entries) (pair? pure-entries))
          (create-directory* stage-dir)
          (let* ((pkg-tag (number->string (equal?-hash libdir) 16))
                 (mod-prefix (string-append "gerbil-pkg:" pkg-tag ":"))
                 (manifest-ref (string-append "gerbil-pkg:" pkg-tag ":manifest"))
                 (bundle-name "libgerbil-bundle.o1")
                 (gsc (or (getenv "GERBIL_GSC" #f) default-gambit-gsc))
                 (gcc (or (getenv "GERBIL_GCC" #f)
                          (getenv "CC" #f)
                          (cond-expand (visualc "cl") (else "gcc"))))
                 (gambit-libdir (path-expand "lib" (gerbil-home)))
                 (gambit-sharp (path-expand "_gambit#.scm" gambit-libdir))
                 (include-sharp (string-append "(include " (object->string gambit-sharp) ")"))
                 (gsc-gx-macros
                  (if (gerbil-runtime-smp?)
                    ["-e" "(define-cond-expand-feature|enable-smp|)" "-e" include-sharp]
                    ["-e" include-sharp]))
                 (dyn-cc-opts (cond-expand (visualc "-D___DYNAMIC") (else "-D___DYNAMIC -fPIC")))
                 (rels (map (lambda (e) (vector-ref e 0)) compiled-entries))
                 (disk-entries (filter (lambda (e) (vector-ref e 1)) compiled-entries))
                 (digest-tbl (make-hash-table))
                 (_ (when (pair? disk-entries)
                      (for-each (lambda (entry digest)
                                  (hash-put! digest-tbl (vector-ref entry 0) digest))
                                disk-entries
                                (bundle-file-digests
                                 (map (lambda (e) (vector-ref e 1)) disk-entries)))))
                 (rows (map (lambda (entry)
                              (let ((rel (vector-ref entry 0))
                                    (pure-deps (vector-ref entry 2)))
                                (if pure-deps
                                  [rel #f pure-deps]
                                  [rel (string->symbol (string-append mod-prefix rel))
                                       (hash-get digest-tbl rel)])))
                            entries))
                 (manifest-scm (path-expand "__bundle_manifest.scm" stage-dir))
                 (manifest-c (path-expand "__bundle_manifest.c" stage-dir))
                 (rsp-file (path-expand "objects.rsp" stage-dir))
                 (rel-cs (append (map (lambda (r) (string-append r ".c")) rels)
                                 ["__bundle_manifest.c"]))
                 (rel-os (append (map (lambda (r) (string-append r ".o")) rels)
                                 ["__bundle_manifest.o" (string-append bundle-name "_.o")]))
                 (shared? (enable-shared?))
                 (final-ld-opts
                  (bundle-dedupe-flags
                   (if shared?
                     (append (reverse ld-opts) ["-lgambit"])
                     (filter (lambda (f) (not (equal? f "-lgambit")))
                             (reverse ld-opts)))))
                 (tmp-out (path-expand (string-append bundle-name ".tmp") stage-dir))
                 (final-out (path-expand bundle-name libdir)))
            (call-with-output-file manifest-scm
              (lambda (port)
                (write
                 `(let ((entries (make-table test: equal?)))
                    (for-each (lambda (row)
                                (table-set! entries (car row) (cdr row)))
                              ',rows)
                    (__register-shared-bundle!
                     (lambda (modpath)
                       (and (table-ref entries modpath #f) #t))
                     (lambda (modpath)
                       (let ((row (table-ref entries modpath #f)))
                         (and row
                              (if (car row)
                                (begin (##load-module (car row)) #t)
                                (begin (for-each load-module (cadr row)) #t)))))
                     (lambda (modpath disk-path)
                       (let ((row (table-ref entries modpath #f)))
                         (and row
                              (car row)
                              (cadr row)
                              (__shared-bundle-file-matches? disk-path (cadr row))
                              (begin (##load-module (car row)) disk-path))))))
                 port)
                (newline port)))
            (unwind-protect
              (begin
                (gsc-compile-to-c gsc ["-c" "-o" manifest-c
                                       "-module-ref" manifest-ref
                                       "-target" "C"
                                       gsc-gx-macros ...
                                       manifest-scm])
                (gsc-compile-object gsc manifest-c ["-cc-options" dyn-cc-opts])
                (parameterize ((current-directory stage-dir))
                  (bundle-invoke gsc ["-link" "-flat"
                                      "-o" (string-append bundle-name "_.c")
                                      "-linker-name" bundle-name
                                      rel-cs ...])
                  (gsc-compile-object gsc (string-append bundle-name "_.c")
                                      ["-cc-options" dyn-cc-opts])
                  (call-with-output-file rsp-file
                    (lambda (port)
                      (for-each (lambda (o) (display o port) (newline port)) rel-os)))
                  (bundle-invoke gcc
                                 [(cond-expand (darwin ["-bundle" "-Wl,-S"])
                                               (linux ["-shared" "-Wl,--strip-debug"])
                                               (else ["-shared"])) ...
                                  (if shared?
                                    [(string-append (cond-expand (darwin "-Wl,-rpath,") (else "-Wl,-rpath="))
                                                    gambit-libdir)
                                     "-L" gambit-libdir]
                                    (cond-expand (darwin ["-undefined" "dynamic_lookup"]) (else []))) ...
                                  "-o" tmp-out
                                  (string-append "@" rsp-file)
                                  final-ld-opts ...]))
                (rename-file tmp-out final-out #t))
              (gsc-worker-pool-shutdown!))))))))

;; Dependencies may have been rebuilt since an earlier freshness check, including
;; in this invocation. Always observe the current file and library timestamps.
(def (file-timestamp (file : :string))
  => :flonum
  (time->seconds (file-info-last-modification-time (file-info file))))

(def (library-timestamp/load-path (id : :symbol) (dirs : :list))
  => :flonum
  (let* ((ssi (core-resolve-library-module-path/load-path (library-symbol id) dirs))
         (ts (file-timestamp ssi))
         (ssxi (string-append (path-strip-extension ssi) ".ssxi.ss")))
    (if (file-exists? ssxi)
      (let (ts2 (file-timestamp ssxi))
        (if (> ts2 ts) ts2 ts))
      ts)))

(def (library-timestamp (id : :symbol))
  => :flonum
  (library-timestamp/load-path id (load-path)))

(def (module-strip-nesting id)
  (let (name (symbol->string id))
    (cond
     ((string-index name #\~)
      => (lambda (ix) (string->symbol (substring name 0 ix))))
     (else id))))

(def (library-symbol id)
  (make-symbol ":" (module-strip-nesting id)))

(def (make-clean . args)
  (defvalues (positionals keywords) (separate-keyword-arguments args #t))
  (def buildspec (match positionals ([x] x) (_ (error "invalid arguments" make positionals))))
  (def settings (apply make-settings keywords))

  (for* ((spec buildspec)
         (f    (spec-outputs spec settings)))
    (when (file-exists? f)
      (displayln "... remove " f)
      (delete-file-or-directory f))))


;; Normalize-buildspec : buildspec -> buildspec
;; Groups the gsc: and static-include: and copy: specs inside the immediately following ssi:
(def (normalize-buildspec buildspec)
  (def submodules '())
  (def (get-submodules)
    (begin0 (reverse submodules) (set! submodules '())))
  (def (no-submodules spec)
    (unless (null? submodules)
      (error "incompatible sequence of build specifications" (reverse (cons spec submodules)))))
  (def (push-submodule spec)
    (set! submodules (cons spec submodules)))
  (with-list-builder (c)
    ((cut for-each <> buildspec)
     (lambda (spec)
       (case (spec-type spec)
         ((gxc:) (let (s (get-submodules))
                   (if (null? s) (c spec)
                       (c
                        (match spec
                          ([gxc: name (? pair? plist) . args]
                           [gxc: name (psetq plist submodules: (append (pgetq plist submodules:) s))])
                          ([gxc: name . args]
                           [gxc: name [submodules: s] . args])
                          ((? string? spec)
                           [gxc: spec [submodules: s]]))))))
         ((exe: static-exe: optimized-exe: optimized-static-exe:) (no-submodules spec) (c spec))
         ((gsc: static-include: copy:) (push-submodule spec))
         ((ssi:) (c (append spec (get-submodules))))
         (else (error "Unrecognized spec type" spec)))))
    (no-submodules #!eof)))

(def (shell-config cmd . args)
  (let* ((proc (open-input-process [path: cmd arguments: args]))
         (status (process-status proc)))
    (unless (zero? status)
      (error "Error executing config script" cmd args status))
    (read-line proc)))

(def (env-ldflags)
  (cond
   ((getenv "LDFLAGS" #f)
    => (lambda (flags)
         (lambda (lib)
           (string-append flags " " lib))))
   (else
    identity)))

(def (env-cppflags)
  (cond
   ((getenv "CPPFLAGS" #f)
    => (lambda (flags)
         (lambda (more)
           (if (string-empty? more)
             flags
             (string-append flags " " more)))))
   (else
    identity)))

(def (include-gambit-sharp)
  (let* ((gambit-sharp
          (path-expand "lib/_gambit#.scm"
                       (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
         (include-gambit-sharp
          (string-append "(include \"" gambit-sharp "\")")))
    (cond
     ((gerbil-runtime-smp?)
      `("-e" "(define-cond-expand-feature|enable-smp|)"
        "-e" ,include-gambit-sharp))
     (else
      `("-e" ,include-gambit-sharp)))))

(def (build spec settings)
  (match spec
    ((? string? modf)
     (gxc-compile modf #f settings #t))
    ([gxc: modf [submodules: submodules . _] . opts]
     (for-each (cut build <> settings) submodules)
     (gxc-compile modf opts settings #t))
    ([gxc: modf . opts]
     (gxc-compile modf opts settings #t))
    ([gsc: modf . opts]
     (gsc-compile modf opts settings))
    ([ssi: modf . submodules]
     (for-each (cut build <> settings) submodules)
     (compile-ssi modf '() settings))
    ([exe:  modf . opts]
     (compile-exe/context modf opts settings))
    ([static-exe:  modf . opts]
     (compile-exe/static-linkage modf opts settings))
    ([optimized-exe: modf . opts]
     (compile-optimized-exe modf opts settings))
    ([optimized-static-exe: modf . opts]
     (compile-optimized-exe/static-linkage modf opts settings))
    ([static-include: file]
     (copy-target file settings)
     (copy-static file settings))
    ([copy: file]
     (copy-compiled file settings))
    (else
     (error "Bad buildspec" spec))))

(def (gxc-outputs mod opts settings)
  [(library-path mod ".ssi" settings)
   (library-path mod ".scm" settings)
   (static-path mod settings)])

(def (gsc-compile-opts opts)
  (match opts
    ([[plist ...] . rest] (listify rest))
    (_ (listify opts))))

;; TODO: split that (and more?) into many action. See :gerbil/compiler/driver
(def (gxc-compile mod opts settings (invoke-gsc? #t))
  (message "... compile " mod)
  (def gsc-opts (gsc-compile-opts opts))
  (def srcpath (source-path mod ".ss" settings))
  (let (gxc-opts
        [invoke-gsc: invoke-gsc?
         target: (settings-target settings)
         keep-scm: (not invoke-gsc?)
         output-dir: (settings-libdir settings)
         optimize: (settings-optimize settings)
         debug: (settings-debug settings)
         generate-ssxi: #t
         verbose: (settings-verbose>=? settings 9)
         parallel: (> (settings-parallelize settings) 1)
         (when/list gsc-opts [gsc-options: gsc-opts]) ...])
      (compile-module srcpath gxc-opts)))

(def (gsc-libpath mod settings)
  (def libdir-prefix (settings-libdir-prefix settings))
  (cond
   ((string-rindex mod #\/) => (lambda (ix) (path-expand (substring mod 0 ix) libdir-prefix)))
   (else libdir-prefix)))

(def (gsc-base mod)
  (cond
   ((string-rindex mod #\/)
    => (lambda (ix) (substring mod (fx1+ ix) (string-length mod))))
   (else mod)))

(def (gsc-c-path modf settings)
  (def mod (path-strip-extension modf))
  (def libpath (gsc-libpath mod settings))
  (def base (gsc-base mod))
  (let lp ((n 1) (cpath #f))
    (let (next (path-expand (string-append base ".o" (number->string n))
                            libpath))
      (if (file-exists? next)
        (lp (fx1+ n) next)
        cpath))))

(def (gsc-compile mod opts settings)
  (def gsc-opts (gsc-compile-opts opts))
  (def srcpath (source-path mod ".scm" settings))
  (def libpath (gsc-libpath mod settings))
  (create-directory* libpath)
  (message "... compile foreign " mod)
  (let* ((proc (open-process [path: (gerbil-gsc)
                                    arguments: ["-o" libpath gsc-opts ... srcpath]
                                    stdout-redirection: #f]))
         (status (process-status proc)))
    (close-port proc)
    (unless (zero? status)
      (error "Compilation error; gsc exited with nonzero status" status)))
  ;; just copy to libdir/static/ with properly mangled module name
  (let (statpath (static-path mod settings))
    (when (file-exists? statpath)
      (delete-file statpath))
    (copy-file srcpath statpath)))

(def (gerbil-gsc)
  (getenv "GERBIL_GSC" default-gambit-gsc))
(def (gerbil-gxc)
  (getenv "GERBIL_GXC" default-gerbil-gxc))

(def (compile-ssi mod deps settings)
  (def srcpath (source-path mod ".ssi" settings))
  (def libpath (library-path mod ".ssi" settings))
  (def prefix  (settings-prefix settings))
  (message "... copy ssi " mod)
  (create-directory* (path-directory libpath))
  (when (file-exists? libpath)
    (delete-file libpath))
  (copy-file srcpath libpath))

(def (compile-exe-gsc-opts opts)
  (match opts
    ([(? keyword?) opt . rest]
     (compile-exe-gsc-opts rest))
    (else opts)))

(def (compile-exe/context mod opts settings)
  (let* ((optimized? (or (settings-build-optimized settings)
                         (getenv "GERBIL_BUILD_OPTIMIZED" #f)))
         (compile-e (if optimized? compile-optimized-exe compile-exe))
         ;; macOS does not support statically linked executables (-static / crt0.o).
         (static-release?
          (cond-expand
           (darwin #f)
           (else (or (settings-build-release settings)
                     (getenv "GERBIL_BUILD_RELEASE" #f))))))
    (if static-release?
      (compile/static-linkage mod opts settings compile-e)
      (compile-e mod opts settings))))

(def (compile-exe mod opts settings)
  (def srcpath (source-path mod ".ss" settings))
  (def binpath (binary-path mod opts settings))
  (def gsc-opts (compile-exe-gsc-opts opts))
  (def gxc-opts
    [invoke-gsc: #t
     output-file: binpath
     verbose: (settings-verbose>=? settings 9)
     debug: (settings-debug settings)
     full-program-optimization: (settings-full-program-optimization settings)
     parallel: (> (settings-parallelize settings) 1)
     (when/list gsc-opts [gsc-options: gsc-opts]) ...])
  (gxc-compile mod gsc-opts settings #f)
  (message "... compile exe " mod " -> " binpath)
  (gxc#compile-exe srcpath gxc-opts))

(def (compile/static-linkage mod opts settings compile-e)
  (when (member "--enable-shared" (string-split (configure-command-string) #\'))
    (error "system is configured with --enable-shared and cannot build static executables"))
  (let (static-opts (append opts '("-cc-options" "-Bstatic" "-ld-options" "-static")))
    (compile-e mod static-opts settings)))

(def (compile-exe/static-linkage mod opts settings)
  (compile/static-linkage mod opts settings compile-exe))

(def (make-settings-optimized settings)
  (def s (struct-copy settings))
  (set! (settings-full-program-optimization s) #t)
  s)

(def (compile-optimized-exe mod opts settings)
  (compile-exe mod opts (make-settings-optimized settings)))

(def (compile-optimized-exe/static-linkage mod opts settings)
  (compile/static-linkage mod opts settings compile-optimized-exe))

(def (copy-static file settings)
  (def spath (static-file-path file settings))
  (message "... copy static include " file)
  (when (file-exists? spath)
    (delete-file spath))
  (copy-file file spath))

(def (copy-target file settings)
  (let* ((libdir (settings-libdir-prefix settings))
         (srcdir (settings-srcdir settings))
         (spath (path-expand file srcdir))
         (tpath (path-expand file libdir)))
    (message "... copy static include to target directory " file)
    (create-directory* (path-directory tpath))
    (when (file-exists? tpath)
      (delete-file tpath))
    (copy-file spath tpath)))

(def (copy-compiled file settings)
  (def srcpath (source-path file #f settings))
  (def libpath (library-path file #f settings))
  (message "... copy std/" file)
  (when (file-exists? libpath)
    (delete-file libpath))
  (copy-file srcpath libpath))

(def (source-path mod ext settings)
  (path-expand (path-default-extension mod ext) (settings-srcdir settings)))

(def (library-path mod ext settings)
  (path-expand (path-force-extension mod ext) (settings-libdir-prefix settings)))

(def (binary-path mod opts settings)
  (let* ((bindir (settings-bindir settings))
         (_ (unless bindir (error "bindir must be specified")))
         (bin
          (cond
           ((pgetq bin: opts))
           ((string-rindex mod #\/)
            => (lambda (ix) (substring mod (fx1+ ix) (string-length mod))))
           (else mod)))
         (bin
          (if (string-empty? (path-extension bin))
            bin
            (path-strip-extension bin))))
    (path-expand bin bindir)))

(def (static-path mod settings)
  (let* ((libdir (settings-libdir settings))
         (staticdir (path-expand "static" libdir))
         (mod (prefix/ (settings-prefix settings) mod))
         (base (string-join (string-split mod #\/) "__"))
         (scm (path-force-extension base ".scm")))
    (path-expand scm staticdir)))

(def (static-file-path file settings)
  (let* ((libdir (settings-libdir settings))
         (staticdir (path-expand "static" libdir))
         (filename (path-strip-directory file)))
    (path-expand filename staticdir)))

;; lib: library to ask configuration for
;; args: [<arg> ...]
;;  <arg>: additionnal arguments to pass to pkg-config
(def (pkg-config lib . args)
  (apply shell-config "pkg-config" "--silence-errors" lib args))

;; calls pkg-config in order to return `ld-options`.
;;
;; libs: [<lib> ...]
;;  <lib>: library to get ld-options for
(def (pkg-config-libs . libs)
  (string-join (map (lambda (l) (pkg-config l "--libs")) libs) " "))

;; calls pkg-config in order to return `cc-options`.
;;
;; libs: [<lib> ...]
;;  <lib>: library to get cc-options for
(def (pkg-config-cflags . libs)
  (string-join (map (lambda (l) (pkg-config l "--cflags")) libs) " "))

;; tries pkg-config-libs with fallback to env-ldflags
(def (ldflags lib flags)
  (try
   (pkg-config-libs lib)
   (catch (e)
     ((env-ldflags) flags))))

;; tries pkg-confg-cflags with fallback to env-cppflags
(def (cppflags lib flags)
  (try
   (pkg-config-cflags lib)
   (catch (e)
     ((env-cppflags) flags))))

;; appends flags together; useful for -cc-options and -ld-options
(def (append-options . opts)
  (let (opts (filter (? (not string-empty?)) opts))
    (string-join opts " ")))

;; temporarily sets the load-path
(def (with-cons-load-path thunk path)
  (let (current-load-path (load-path))
    (dynamic-wind
        (cut add-load-path! path)
        thunk
        (cut set-load-path! current-load-path))))

(def (enable-shared?)
  (member "--enable-shared" (string-split (configure-command-string) #\')))
