;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; support for library build scripts
;;; build-spec: see documentation in doc/reference/make.md

(import :gerbil/compiler
        :gerbil/expander
        :std/sync/completion
        :std/sync/channel
        :std/sync/barrier
        :std/list/list
        :std/list/list-builder
        :std/list/plist
        :std/string/path
        :std/iter)
(export make
        make-clean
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

(extern namespace: #f create-temporary-directory)

(def default-gambit-gsc (path-expand "~~bin/gsc"))
(def default-gerbil-gxc (path-expand "~~bin/gxc"))
(def default-gerbil-gxi (path-expand "~~bin/gxi"))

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
   target separate-compiler initialize-gambit-sharp)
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
      build-optimized: (build-optimized #f)
      separate-compiler: (separate-compiler (cond-expand (darwin 'auto) (else #f)))
      initialize-gambit-sharp: (initialize-gambit-sharp #f))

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
    (unless (boolean? initialize-gambit-sharp)
      (error "initialize-gambit-sharp must be boolean" initialize-gambit-sharp))
    (struct-instance-init!
      self
      srcdir libdir bindir prefix force? optimize debug verbose build-deps
      libdir-prefix parallelize
      full-program-optimization
      build-release
      build-optimized
      target separate-compiler initialize-gambit-sharp)))

(def (gerbil-build-cores (cpu-count-spec #t))
  ;; TODO: for the default (catch) case, use something like
  ;; (min (##cpu-count) (/ (available-memory) (memory-per-compilation-cpu)))
  ;; Except we need to compute (available-memory) and calibrate (memory-per-compilation-cpu)...
  ;; Until then, we disable the parallel build as it confuses a lot of beginners.
  (cond
   ((integer? cpu-count-spec) cpu-count-spec)
   ((eq? cpu-count-spec #t)
    (: (string->number (getenv "GERBIL_BUILD_CORES" "0")) :integer))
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

(def (make buildspec . rest)
  (def settings (apply make-settings rest))
  (parameterize ((current-directory (settings-srcdir settings))
                 (current-expander-compiling? #t))
    (add-load-path! (settings-srcdir settings))
    (when (eq? (settings-separate-compiler settings) 'auto)
      (set! (settings-separate-compiler settings)
        (cold-library-build? buildspec settings)))
    (if (settings-separate-compiler settings)
      (make-build/separate buildspec settings)
      (make-build buildspec settings)))
  (when (> (settings-parallelize settings) 1)
    (execute-pending-compile-jobs!)))

(def (cold-library-build? buildspec-in settings)
  ;; Auto admission must preserve the compiler and its explicit heap bound.
  ;; Gambit's runtime option grammar represents heap sizes in KiB or larger.
  (let (limit (##get-max-heap))
    (and (>= limit 0) (zero? (modulo limit 1024))
         (equal? (gerbil-gxc) default-gerbil-gxc)
         (andmap
          (lambda (spec)
            (and (eq? (spec-type spec) gxc:)
                 (null? (spec-submodules spec))
                 (not (ormap file-exists? (spec-outputs spec settings)))))
          (normalize-buildspec buildspec-in)))))

;; The parent must not import the source graph. One frontend owns the original
;; dependency coordinator and its complete expansion world through emission.
;; Only closed file identities and resolved native arguments cross its exit.
(def (make-build/separate buildspec-in settings)
  (def buildspec (normalize-buildspec buildspec-in))
  (def files (make-hash-table))
  (unless (equal? (path-normalize (gerbil-gxc)) (path-normalize default-gerbil-gxc))
    (error "Separate compiler API requires the runtime compiler; custom GERBIL_GXC is unsupported"))
  (for (spec buildspec)
    (unless (and (eq? (spec-type spec) gxc:)
                 (null? (spec-submodules spec)))
      (error "Separate compiler requires a Scheme-only library buildspec" spec))
    (let (file (spec-file spec settings))
      (when (hash-get files file)
        (error "Duplicate files in buildspec" file))
      (hash-put! files file #t))
    (when (ormap file-exists? (spec-outputs spec settings))
      (error "Separate compiler requires absent cold-build outputs" spec)))
  (def max-heap (##get-max-heap))
  (unless (and (>= max-heap 0) (zero? (modulo max-heap 1024)))
    (error "Separate compiler cannot preserve the exact heap bound" max-heap))
  ;; Preserve the declared package preludes registered by the build script.
  ;; Send source identities instead of the parent's live expander contexts.
  (def preludes
    (filter-map
     (lambda (prelude)
       (and (core-library-module-path? prelude)
            (let (binding (resolve-identifier prelude 0 (core-context-root)))
              (and (syntax-binding? binding)
                   (let (context (syntax-binding-e binding))
                     (and (module-context? context)
                          (let (path (module-context-path context))
                            (and (string? path)
                                 [prelude (expander-context-id context) path]))))))))
     (delete-duplicates/hash
      (map (lambda (spec)
             (let-values (((prelude ns pkg)
                           (core-read-module-package (spec-file spec settings) #f #f)))
               prelude))
           buildspec)
      from-end?: #t)))
  (create-directory* (settings-libdir settings))
  ;; Task context is private build metadata, not an installable library product.
  (def cache-root
    (path-expand ".compiler"
      (or (getenv "GERBIL_PATH" #f) (getenv "GERBIL_BUILD_PREFIX" #f) (gerbil-path))))
  (create-directory* cache-root)
  (let* ((private (create-temporary-directory
                   [path: (path-expand "phase" cache-root) permissions: #o700]))
         (output (path-expand "output" private))
         (options
          [srcdir: (settings-srcdir settings)
           libdir: (settings-libdir settings)
           bindir: (settings-bindir settings)
           prefix: (settings-prefix settings)
           force: (settings-force settings)
           optimize: (settings-optimize settings)
           debug: (settings-debug settings)
           verbose: (settings-verbose settings)
           build-deps: (settings-build-deps settings)
           parallelize: (settings-parallelize settings)
           full-program-optimization: (settings-full-program-optimization settings)
           build-release: (settings-build-release settings)
           build-optimized: (settings-build-optimized settings)
           target: (settings-target settings)
           initialize-gambit-sharp: (settings-initialize-gambit-sharp settings)
           separate-compiler: #f])
         (expression
          `(begin
             (unless (= (##get-max-heap) ,max-heap)
               (error "Private compiler heap bound changed" ,max-heap (##get-max-heap)))
             (import :gerbil/compiler :gerbil/expander)
             ;; Replay only declared initialization in the fresh frontend.
             ;; Standard-library readers require the same Gambit macros as
             ;; src/std/build.ss; ordinary package frontends do not opt in.
             ,@(if (settings-initialize-gambit-sharp settings)
                 `((eval '(begin-foreign
                            (include ,(path-expand "lib/_gambit#.scm"
                                        (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))))))
                 [])
             (for-each
              (lambda (entry)
                (apply
                 (lambda (name identity path)
                   (let (context (core-import-module path))
                     (unless (eq? (expander-context-id context) identity)
                       (error "Private compiler prelude changed identity" name path))
                     (core-bind-root-syntax! name context #t)))
                 entry))
              ',preludes)
             (parameterize ((current-compilation-target ',(settings-target settings)))
               (eval '(begin
                        (import :std/make)
                        (call-with-compilation-output ,output
                          (lambda () (apply make ',buildspec ',options))))))))
         (proc (open-process [path: default-gerbil-gxi
                              arguments: [(string-append "-:max-heap="
                                            (number->string (quotient max-heap 1024))
                                            "K,debug=q")
                                          "-e" (object->string expression)]
                              environment: (gxc-process-environment settings)
                              stdout-redirection: #f stderr-redirection: #f]))
         (status (process-status proc)))
    (close-port proc)
    (unless (zero? status)
      (error "Compilation error; frontend did not deliver phase output" output status))
    ;; A delivered file alone is insufficient: the frontend process has joined.
    ;; Validate every product before admitting any final native compilation.
    (execute-compilation-output output (> (settings-parallelize settings) 1))))

;; Source declarations supply scheduling hints, never dependency authority.
;; Actual expanded imports and the original completion waits remain unchanged.
(def (dependency-build-order specs module-id source-path)
  (def consumers (make-hash-table-eq))
  (def positions (make-hash-table-eq))
  (def source-ids (make-hash-table))
  (for-each (lambda (spec position)
              (let ((id (module-id spec)) (path (source-path spec)))
                (hash-put! consumers id 0)
                (hash-put! positions id position)
                (when (member (path-extension path) '(".ss" ".ssi"))
                  (hash-put! source-ids
                             (path-normalize (core-resolve-module-path path))
                             id))))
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
                            (string->symbol (substring text 1 (string-length text)))) #t))))
       ((string? datum)
        (alet (resolved
               (with-catch false
                 (lambda () (core-resolve-module-path datum path))))
          (alet (id (hash-get source-ids (path-normalize resolved)))
            (hash-put! seen id #t))))
       ((pair? datum) (for-each hint! datum))))
    ;; Inspect only declaration heads; do not copy unrelated function bodies.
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
    (when (and (member (path-extension path) '(".ss" ".ssi"))
               (hash-key? source-ids
                          (path-normalize (core-resolve-module-path path))))
      (alet (body (core-read-module-declaration path))
        (for-each form! (syntax->list body))))
    (hash-keys seen))
  (for-each
    (lambda (spec)
      (let (self (module-id spec))
        (for-each
          (lambda (dependency)
            (when (and (not (eq? dependency self)) (hash-key? consumers dependency))
              (hash-update! consumers dependency 1+ 0)))
          (source-hints (source-path spec)))))
    specs)
  (list-sort
    (lambda (left right)
      (let* ((left-id (module-id left)) (right-id (module-id right))
             (a (hash-ref consumers left-id)) (b (hash-ref consumers right-id)))
        (if (= a b)
          (< (hash-ref positions left-id) (hash-ref positions right-id))
          (> a b))))
    specs))

(def (make-build buildspec-in settings)
  (parameterize ((current-compilation-target (settings-target settings)))
    (def buildspec (normalize-buildspec buildspec-in))
    (def static-runtime-objects?
      (ormap (lambda (spec) (memq (spec-type spec) '(exe: static-exe:))) buildspec))
    ;; detect and report duplicate files in the buildspec up front
    (let (file-counts (make-hash-table))
      (for (spec buildspec)
        (let (f (spec-file spec settings))
          (hash-put! file-counts f (+ 1 (hash-ref file-counts f 0)))))
      (let (dups (filter-map (lambda (kv) (and (> (cdr kv) 1) (car kv)))
                             (hash->list file-counts)))
        (unless (null? dups)
          (error "Duplicate files in buildspec" dups))))
    ;; mutex serializing module imports, source-identities cache, and load-path reads/mutations
    (def import-mx (make-mutex 'import))
    ;; table of module id -> completion, indicating completion of a build
    (def completions (make-hash-table-eq))
    ;; the build coordinator barrier
    (def build-barrier
      (make-barrier (length buildspec)))
    ;; channel of compilation work ready to be performed
    (def workch (make-channel))
    ;; the build workers
    (def build-worker-count
      (max 1 (settings-parallelize settings)))
    ;; import with mutex
    (def (import/mx mod)
      (with-lock import-mx (cut import-module mod #f #f)))
    (def source-identities (make-hash-table))
    ;; spec module id
    (def (module-id spec)
      (let* ((file (spec-file spec settings))
             (ext (path-extension file)))
        (case ext
          ((".ss" ".ssi")
           (with-lock import-mx
             (lambda ()
               (or (hash-get source-identities file)
                   (let (id (core-read-module-id file))
                     (hash-put! source-identities file id)
                     id)))))
          (else
           (string->symbol file)))))

    ;; does the spec need building?
    (def (build? spec)
      (let ((inputs (spec-inputs spec settings))
            (outputs (spec-outputs spec settings)))
        (or (ormap (lambda (f) (not (file-exists? f)))
                   outputs)
            (ormap
             (lambda (input)
               (ormap (cut file-newer? input <>)
                      outputs))
             inputs))))
    ;; does the spec needs building because of newer dependencies?
    (def (build-dependent? spec mod)
      (def outputs (spec-outputs spec settings))
      (def (newer? in)
        (cond
         ((or (module-context? in) (prelude-context? in))
          (let* ((id (expander-context-id in))
                 (ts (and id (with-catch false (lambda () (dependency-timestamp id))))))
            (and id
                 ;; Imports from this file are not external build dependencies.
                 (not (eq? (module-strip-nesting id) (expander-context-id mod)))
                 (if ts
                   (ormap (lambda (output) (> ts (file-timestamp output))) outputs)
                   #t))))
         ((module-import? in)   (newer? (module-import-source in)))
         ((module-export? in)   (newer? (module-export-context in)))
         ((import-set? in)      (newer? (import-set-source in)))
         (error "unexpected import" in)))
      (ormap newer? (module-context-import mod)))

    (def (dependency-timestamp id)
      (with-lock import-mx
                 (lambda ()
                   ;; drop the srcdir from the load path and then get the library timestamp
                   (let (current-load-path (load-path))
                     (dynamic-wind
                         (lambda ()
                           (set-load-path!
                            (cons (settings-libdir settings)
                                  (filter (lambda (p) (not (equal? p (settings-srcdir settings))))
                                          current-load-path))))
                         (lambda () (library-timestamp id))
                         (lambda () (set-load-path! current-load-path)))))))

    ;; the build worker itself
    (def (build-worker)
      (with-barrier-error build-barrier
        (for (spec workch)
          (let ((id (module-id spec)))
            (with-catch
             (lambda (e)
               (completion-try-error! (hash-ref completions id) e)
               (raise e))
             (lambda ()
               (build spec settings static-runtime-objects?)
               (completion-post! (hash-ref completions id) 'done)))))))

    ;; the build coordinator
    (def (build-coordinator spec)
      (let ((id (module-id spec)))
        (with-barrier-error build-barrier
          (with-catch
           (lambda (e)
             (completion-try-error! (hash-ref completions id) e)
             (raise e))
           (lambda ()
             (let* ((file (spec-file spec settings))
                    (mod (import/mx file))
                    (expanded-id (expander-context-id mod)))
               (when (with-lock import-mx (lambda () (hash-key? source-identities file)))
                 (unless (eq? id expanded-id)
                   (error "module identity changed between native read and expansion" file)))
               ;; A fresh child must wait for its custom language before use.
               (alet (prelude (core-context-prelude mod))
                 (consider prelude expanded-id))
               (for (in (module-context-import mod))
                 (consider in expanded-id))
               (if (or (build? spec) (build-dependent? spec mod))
                 (channel-put workch spec)
                 (completion-post! (hash-ref completions id) 'done))
               (barrier-post! build-barrier)))))))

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

    ;; prepare the completion table
    (for (spec buildspec)
      (let (id (module-id spec))
        (hash-put! completions id (make-completion `(build ,id)))))

    ;; Discover priorities before starting workers or coordinator threads.
    (let* ((ordered-specs
            (dependency-build-order buildspec module-id (cut spec-file <> settings)))
           (workers
            (map (lambda (i) (spawn/name `(worker ,i) build-worker))
                 (iota build-worker-count)))
           (coordinators
            (map (lambda (spec)
                   (spawn/name `(build ,(spec-file spec settings)) build-coordinator spec))
                 ordered-specs))
           (worker-has-err? #f)
           (worker-err #f))
      (unwind-protect
        (begin
          (barrier-wait! build-barrier)
          (channel-close workch)
          (for-each
           (lambda (w)
             (with-catch
              (lambda (e)
                (unless worker-has-err?
                  (set! worker-has-err? #t)
                  (set! worker-err (if (uncaught-exception? e) (uncaught-exception-reason e) e))))
              (cut thread-join! w)))
           workers)
          (when worker-has-err?
            (raise worker-err)))
        (begin
          (with-catch void (lambda () (channel-close workch)))
          (hash-for-each
           (lambda (_ c)
             (completion-try-error! c 'build-aborted))
           completions)
          (for-each (lambda (w) (with-catch void (lambda () (thread-join! w)))) workers)
          (for-each (lambda (c) (with-catch void (lambda () (thread-join! c)))) coordinators))))))

;; Dependencies may have been rebuilt since an earlier freshness check, including
;; in this invocation. Always observe the current file and library timestamps.
(def (file-timestamp (file : :string))
  => :flonum
  (time->seconds (file-info-last-modification-time (file-info file))))

(def (library-timestamp (id : :symbol))
  => :flonum
  (file-timestamp (core-resolve-library-module-path (library-symbol id))))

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

(def (build spec settings (static-runtime-objects? #f))
  (match spec
    ((? string? modf)
     (gxc-compile modf #f settings #t static-runtime-objects?))
    ([gxc: modf [submodules: submodules . _] . opts]
     (for-each (cut build <> settings static-runtime-objects?) submodules)
     (gxc-compile modf opts settings #t static-runtime-objects?))
    ([gxc: modf . opts]
     (gxc-compile modf opts settings #t static-runtime-objects?))
    ([gsc: modf . opts]
     (gsc-compile modf opts settings))
    ([ssi: modf . submodules]
     (for-each (cut build <> settings static-runtime-objects?) submodules)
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
   (static-path mod settings)])

(def (gsc-compile-opts opts)
  (match opts
    ([[plist ...] . rest] (listify rest))
    (_ (listify opts))))

(def (gxc-process-environment settings)
  (def paths (map path-expand (load-path)))
  (def libdir (path-expand (settings-libdir settings)))
  (def defaults
    (if (getenv "GERBIL_BUILD_PREFIX" #f)
      [(path-expand "lib" (gerbil-home))]
      [(path-expand "lib" (gerbil-path)) (path-expand "lib" (gerbil-home))]))
  (when (ormap (lambda (path) (string-index path #\:)) paths)
    (error "GERBIL_LOADPATH cannot represent a path containing a colon" paths))
  (unless (andmap (lambda (path) (member path paths)) defaults)
    (error "Private compiler would add a disabled default load path" defaults paths))
  ;; A completed child has delivered both SSI and native macro support. Prefer
  ;; that existing authorized root, avoiding repeated expansion of ready source
  ;; bodies. Unbuilt forward dependencies still use the original source view.
  ;; Never add an output root that the caller did not authorize for lookup.
  (def ordered-paths
    (if (member libdir paths)
      (cons libdir (filter (lambda (path) (not (string=? path libdir))) paths))
      paths))
  ;; Export the logical search view, not the parent's mutable module registry.
  ;; gxc appends the same default roots; they must already occur in this prefix.
  (cons (string-append "GERBIL_LOADPATH=" (string-join ordered-paths ":"))
    (map (lambda (entry) (string-append (car entry) "=" (cdr entry)))
      (filter (lambda (entry) (not (string=? (car entry) "GERBIL_LOADPATH")))
        (get-environment-variables)))))

;; TODO: split that (and more?) into many action. See :gerbil/compiler/driver
(def (gxc-compile mod opts settings (invoke-gsc? #t) (static-runtime-objects? #f))
  (message "... compile " mod)
  (def gsc-opts (gsc-compile-opts opts))
  (def srcpath (source-path mod ".ss" settings))
  (def gxc-opts
    [invoke-gsc: invoke-gsc?
     static: static-runtime-objects?
     target: (settings-target settings)
     keep-scm: (not invoke-gsc?)
     output-dir: (settings-libdir settings)
     optimize: (settings-optimize settings)
     debug: (settings-debug settings)
     generate-ssxi: #t
     verbose: (settings-verbose>=? settings 9)
     ;; Module-level concurrency belongs to make-build. Do not abandon a
     ;; private child's deferred native jobs or multiply its native workers.
     parallel: (and (not (settings-separate-compiler settings))
                    (> (settings-parallelize settings) 1))
     (when/list gsc-opts [gsc-options: gsc-opts]) ...])
  (compile-module srcpath gxc-opts))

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
  (def linked-support (pgetq linked-support: opts))
  (def gxc-opts
    [invoke-gsc: #t
     output-file: binpath
     verbose: (settings-verbose>=? settings 9)
     debug: (settings-debug settings)
     full-program-optimization: (settings-full-program-optimization settings)
     parallel: (> (settings-parallelize settings) 1)
     (when/list linked-support [linked-support: linked-support]) ...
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
