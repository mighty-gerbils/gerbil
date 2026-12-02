#!/usr/bin/env gxi
;;; -*- Gerbil -*-
;;; © vyzo
;;; libgerbil build script

(import :gerbil/expander
        (only-in :gerbil/compiler gsc-compile-object gsc-compile-to-c gsc-worker-pool-shutdown!)
        (only-in :gerbil/compiler/base available-build-cores)
        :std/build-config
        :std/make
        :std/iter
        :std/sync/atomic
        :std/sync/nursery)

(include "../std/build-spec.ss")

(def build-home
  (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))

(def default-gerbil-gsc
  (path-expand "bin/gsc" build-home))
(def default-gerbil-gcc "gcc")
(def default-gerbil-ar "ar")

(cond-expand
 ((or freebsd netbsd)
  (def default-ld-options "-lutil -lm -lpthread"))
 (else
  (def default-ld-options "-ldl -lm")))

(def stdlib-exclude
  '("gambit-sharp"                      ; _gambit#.scm wrapper
    "foreign-test-support"              ; test support module
    ))

(def gerbil-runtime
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

(def gerbil-expander
  '("gerbil/expander/common"
    "gerbil/expander/stx"
    "gerbil/expander/core"
    "gerbil/expander/top"
    "gerbil/expander/module"
    "gerbil/expander/compile"
    "gerbil/expander/root"
    "gerbil/expander/stxcase"
    "gerbil/expander/init"
    "gerbil/expander"))

(def gerbil-compiler
  '("gerbil/compiler/base"
    "gerbil/compiler/method"
    "gerbil/compiler/compile"
    "gerbil/compiler/optimize-base"
    "gerbil/compiler/optimize-xform"
    "gerbil/compiler/optimize-top"
    "gerbil/compiler/optimize-spec"
    "gerbil/compiler/optimize-ann"
    "gerbil/compiler/optimize-call"
    "gerbil/compiler/optimize"
    "gerbil/compiler/driver"
    "gerbil/compiler/ssxi"
    "gerbil/compiler"))

(def gsc-debug-opts
  '())

(def (filter-build-spec spec)
  (def (if-not-excluded modf)
    (if (not (member modf stdlib-exclude))
      (cons (string-append "std/" modf) spec)
      #f))
  (match spec
    ((? string? modf)
     (if-not-excluded modf))
    ([gxc: modf . _]
     (if-not-excluded modf))
    ([gsc: modf . _]
     (if-not-excluded modf))
    ([ssi: . _]
     #f)
    ([static-include: modf]
     #f)))

(def (fold-cc-options stdlib-spec)
  (let (base (string-append "-I " (gerbil-static-dir)))
    (fold-options "-cc-options" stdlib-spec base)))

(def (fold-ld-options stdlib-spec)
  (let (base default-ld-options)
    (fold-options "-ld-options" stdlib-spec base)))

(def (fold-options opt stdlib-spec base)
  (let lp ((rest stdlib-spec) (result base))
    (match rest
      ([spec . rest]
       (cond
        ((pget opt (cdr spec))
         => (lambda (val)
              (lp rest (string-append result " " val))))
        (else (lp rest result))))
      (else result))))

(def (order-modules (all-modules : :list)) => :list
  (def visited-modules
    (make-hash-table-eq))

  (def (module-id modf)
    (string->symbol (string-append ":" modf)))

  (def (module-file modctx)
    (symbol->string (expander-context-id modctx)))

  (def (module-exclude? modctx)
    (or (not (expander-context-id modctx)) ; root prelude
        (string-prefix? "gerbil/core" (symbol->string (expander-context-id modctx)))))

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
               (if (fxzero? xphi)
                 (lp rest (cons (import-set-source in) r))
                 (lp rest r))))
            (else
             (lp rest r))))
          (else r)))))

  (def (find-deps (modctx : module-context)) => :list
    ;; Keep traversal completion separate from the caller's final module order.
    (def completed (make-hash-table-eq))
    (let lp ((rest [modctx]) (deps []))
      (match rest
        ([hd . rest]
         (cond
          ((module-context? hd)
           (let ((id (expander-context-id hd))
                 (imports (module-context-import hd)))
             (cond
              ((or (hash-get visited-modules id) (module-exclude? hd)
                   (hash-get completed hd))
               (lp rest deps))
              ((core-context-prelude hd)
               => (lambda (pre)
                    (let (deps (lp (cons pre imports) deps))
                      (hash-put! completed hd #t)
                      (lp rest (cons hd deps)))))
              (else
               (let (deps (lp imports deps))
                 (hash-put! completed hd #t)
                 (lp rest (cons hd deps)))))))
          ((prelude-context? hd)
           (let (id (expander-context-id hd))
             (if (or (hash-get visited-modules id) (module-exclude? hd)
                     (hash-get completed hd))
               (lp rest deps)
               (let (deps (lp (prelude-context-import hd) deps))
                 (hash-put! completed hd #t)
                 (lp rest (cons hd deps))))))
          ((module-import? hd)
           (if (fxzero? (module-import-phi hd))
             (lp (cons (module-import-source hd) rest) deps)
             (lp rest deps)))
          ((module-export? hd)
           (lp (cons (module-export-context hd) rest) deps))
          ((import-set? hd)
           (cond
            ((fxzero? (import-set-phi hd))
             (lp (cons (import-set-source hd) rest) deps))
            ((fxpositive? (import-set-phi hd))
             (let (xdeps (import-set-template hd 0))
               (lp (foldl cons rest xdeps) deps)))
            (else
             (lp rest deps))))
          (else
           (error "unexpected dependency" hd))))
        (else deps))))

  (let lp ((rest all-modules) (ordered []))
    (match rest
      ([modf . rest]
       (let (mod-id (module-id modf))
         (if (hash-get visited-modules mod-id)
           (lp rest ordered)
           (let* ((modctx (import-module mod-id))
                  (deps (find-deps modctx))
                  (ordered
                   (foldl
                     (lambda (dep r)
                       (if (hash-get visited-modules (expander-context-id dep))
                         r
                         (begin
                           (hash-put! visited-modules (expander-context-id dep) #t)
                           (cons (module-file dep) r))))
                     ordered
                     (reverse deps))))
             (lp rest ordered)))))
      (else
       (reverse ordered)))))

(def (static-module-scm-file modf)
  (string-append (string-join (string-split modf #\/) "__")
                 ".scm"))

(def (static-file-path f)
  (path-expand f (gerbil-static-dir)))

(def (file-replace-extension f ext)
  (string-append (path-strip-extension f)
                 ext))

(def (module-c-file f)
  (file-replace-extension f ".c"))

(def (module-o-file f)
  (file-replace-extension f ".o"))

(def (library-file-path f)
  (path-expand f (gerbil-lib-dir)))

(def +gerbil-lib-dir+ #f)
(def (gerbil-lib-dir)
  (unless +gerbil-lib-dir+
    (set! +gerbil-lib-dir+
      (path-expand "lib" build-home)))
  +gerbil-lib-dir+)

(cond-expand
  (darwin
   (let (hblp (getenv "HOMEBREW_LIBRARY_PATHS" #f))
     (when hblp (setenv "HOMEBREW_LIBRARY_PATHS"
            (string-append (gerbil-libdir)":"hblp)))))
  (else #f))

(def +gerbil-static-dir+ #f)
(def (gerbil-static-dir)
  (unless +gerbil-static-dir+
    (set! +gerbil-static-dir+ (path-expand "static" (gerbil-lib-dir))))
  +gerbil-static-dir+)

(def +gerbil-gsc+ #f)
(def (invoke-gsc args)
  (unless +gerbil-gsc+
    (set! +gerbil-gsc+ (getenv "GERBIL_GSC" default-gerbil-gsc)))
  (invoke-process +gerbil-gsc+ args))

(def +gerbil-gcc+ #f)
(def (invoke-gcc args)
  (unless +gerbil-gcc+
    (set! +gerbil-gcc+ (getenv "GERBIL_GCC" default-gerbil-gcc)))
  (invoke-process +gerbil-gcc+ args))

(def +gerbil-ar+ #f)
(def (invoke-ar args)
  (unless +gerbil-ar+
    (set! +gerbil-ar+ (getenv "GERBIL_AR" default-gerbil-ar)))
  (invoke-process +gerbil-ar+ args))

(def (invoke-process program args)
  ;; (displayln "invoke " program " " args) ; uncomment if you are debugging
  (let* ((process (open-process [path: program arguments: args
                                 stdout-redirection: #f
                                 stderr-redirection: #f]))
         (status (process-status process)))
    (close-port process)
    (unless (zero? status)
      (displayln "process " program " exited with non-zero status " status)
      (error "error executing process" program status))))

(extern namespace: #f ##cvmr)

(def (ensure-smp-libgerbil-runtime! cores)
  (when (and (gerbil-runtime-smp?) (> cores 1))
    (let* ((hw (max 1 (##core-count)))
           (target (min cores hw)))
      (when (> target (##current-vm-processor-count))
        (##cvmr target)))))

(def (build-libgerbil)
  (let* ((build-spec (build-spec))
         (stdlib-spec (filter-map filter-build-spec build-spec))
         (cc-options (fold-cc-options stdlib-spec))
         (ld-options (fold-ld-options stdlib-spec))
         (stdlib-modules (map car stdlib-spec))
         (ordered-modules (order-modules stdlib-modules))
         (ordered-modules (remove-duplicates
                           (append gerbil-runtime
                                   gerbil-expander
                                   gerbil-compiler
                                   ordered-modules)))
         (static-module-scm-files (map static-module-scm-file ordered-modules))
         (static-module-scm-paths (map static-file-path static-module-scm-files))
         (static-module-c-paths   (map module-c-file static-module-scm-paths))
         (static-module-o-paths   (map module-o-file static-module-c-paths))
         (gambit-sharp (library-file-path "_gambit#.scm"))
         (include-gambit-sharp
          (string-append "(include \"" gambit-sharp "\")"))
         (gsc-gx-macros
          (if (gerbil-runtime-smp?)
            ["-e" "(define-cond-expand-feature|enable-smp|)"
             "-e" include-gambit-sharp]
            ["-e" include-gambit-sharp]))
         (gsc-gx-features
          '("-e" "(define-cond-expand-feature|gerbil-separate-compilation|)"))
         (libgerbil-ldd (filter (? (not string-empty?)) (string-split ld-options #\space)))
         (libgerbil.ldd (library-file-path "libgerbil.ldd")))
    ;; Pipeline each module's Scheme->C (via persistent gsc worker pool) directly
    ;; into C->object compilation, ordered largest-.scm-first (LPT) to avoid
    ;; cross-phase barriers and tail stragglers. static-module-{c,o}-paths remain
    ;; in exact topological order for gsc -link and libgerbil.rsp.
    (let* ((cores (available-build-cores))
           (debug? (getenv "GERBIL_BUILD_DEBUG" #f))
           (gsc (getenv "GERBIL_GSC" default-gerbil-gsc))
           (work
            (list->vector
             (list-sort
              (lambda (a b) (> (car a) (car b)))
              (filter-map
               (lambda (scm-path)
                 (let* ((c-path (module-c-file scm-path))
                        (o-path (module-o-file c-path))
                        (need-c? (or debug?
                                     (not (file-exists? c-path))
                                     (file-newer? scm-path c-path)))
                        (need-o? (or need-c?
                                     debug?
                                     (not (file-exists? o-path))
                                     (file-newer? c-path o-path))))
                   (and (or need-c? need-o?)
                        (let (sz (with-catch (lambda (_) 0)
                                   (lambda () (file-info-size (file-info scm-path)))))
                          (list sz scm-path c-path need-c? need-o?)))))
               static-module-scm-paths))))
           (work-len (vector-length work)))
      (def (compile-item item)
        (match item
          ([_ scm-path c-path need-c? need-o?]
           (when need-c?
             (displayln "... compile " scm-path)
             (gsc-compile-to-c gsc
                               ["-c"
                                gsc-debug-opts ...
                                gsc-gx-macros ...
                                gsc-gx-features ...
                                scm-path]))
           (when need-o?
             (displayln "... compile " c-path)
             (let ((obj-cc-opts
                    (if (string-prefix? "std__" (path-strip-directory c-path))
                      (string-append
                       (cond-expand
                         (visualc "-D___DYNAMIC ")
                         (else "-D___DYNAMIC -fPIC "))
                       cc-options)
                      cc-options)))
               (gsc-compile-object gsc
                                   c-path
                                   ["-cc-options" obj-cc-opts]))))))
      (when (> work-len 0)
        (ensure-smp-libgerbil-runtime! cores)
        (unwind-protect
          (if (or (<= cores 1) (= work-len 1))
            (for (i (in-range work-len))
              (compile-item (vector-ref work i)))
            ;; Native :std/sync/nursery + lock-free atomic LPT dispatch:
            ;; spreads heaviest modules 1-per-core with structured teardown on error.
            (let ((cursor (make-atomic-fxbox 0))
                  (nw (min cores work-len)))
              (with-nursery
               (lambda (n)
                 (for (_ (in-range nw))
                   (nursery-spawn/name n 'libgerbil-compile-worker
                     (lambda ()
                       (let loop ()
                         (let ((idx (atomic-fxbox-fetch-add! cursor 1 (memory-order relaxed))))
                           (when (< idx work-len)
                             (compile-item (vector-ref work idx))
                             (loop)))))))))))
          (gsc-worker-pool-shutdown!))))

    (let ((filtered-ldd
           (filter
            (cond-expand
              (darwin
               (lambda (arg) (not (string-prefix? (string-append "-L" (gerbil-libdir)) arg))))
              (else true))
            libgerbil-ldd)))
      (call-with-output-file libgerbil.ldd
        (cut write filtered-ldd <>))
      ;; Under --enable-shared, also build a shared libgerbil library and its
      ;; Gambit incremental link file (libgerbil_.c) with -nopreload so AOT
      ;; tools and gxc -exe binaries link cleanly against -lgerbil.
      (when (enable-shared?)
        (let* ((libdir (gerbil-libdir))
               (install-libdir (path-expand "lib" (or (getenv "GERBIL_PREFIX" #f) build-home)))
               (gambit-link-c (library-file-path "_gambit.c"))
               (libgerbil_-c (library-file-path "libgerbil_.c"))
               (libgerbil_-o (module-o-file libgerbil_-c))
               (rsp-file (library-file-path "libgerbil.rsp"))
               (shlib-name (cond-expand (darwin "libgerbil.dylib") (else "libgerbil.so")))
               (tmp-out (library-file-path (string-append shlib-name ".tmp")))
               (final-out (library-file-path shlib-name))
               (gcc (or (getenv "GERBIL_GCC" #f)
                        (getenv "CC" #f)
                        default-gerbil-gcc))
               (link-sig-dir (path-expand ".bundle-obj" build-home))
               (link-sig-path (path-expand (string-append shlib-name ".link-sig") link-sig-dir))
               (link-sig-tmp (string-append link-sig-path ".tmp"))
               (new-link-sig (object->string [static-module-o-paths filtered-ldd install-libdir]))
               (shlib-up-to-date?
                (and (file-exists? final-out)
                     (file-exists? libgerbil_-c)
                     (file-exists? link-sig-path)
                     (equal? (call-with-input-file link-sig-path (cut read-line <> #f))
                             new-link-sig)
                     (not (file-newer? gambit-link-c final-out))
                     (not (ormap (lambda (o)
                                   (or (not (file-exists? o))
                                       (file-newer? o final-out)))
                                 static-module-o-paths)))))
          (if shlib-up-to-date?
            (displayln "... up to date " final-out)
            (begin
              (displayln "... link " final-out)
              (invoke-gsc ["-link" "-l" gambit-link-c
                           "-o" libgerbil_-c
                           "-nopreload"
                           static-module-c-paths ...])
              (gsc-compile-object (getenv "GERBIL_GSC" default-gerbil-gsc)
                                  libgerbil_-c
                                  ["-cc-options" "-fPIC"])
              (call-with-output-file rsp-file
                (lambda (port)
                  (for-each (lambda (o) (display o port) (newline port))
                            (append static-module-o-paths [libgerbil_-o]))))
              (let ((link-flags
                     (dedupe-ld-flags
                      (append
                       (cond-expand
                         (darwin (append
                                  ["-dynamiclib"
                                   "-install_name" "@rpath/libgerbil.dylib"
                                   "-Wl,-S"]
                                  (if (compiler-injects-loader-path-rpath? gcc)
                                    []
                                    ["-Wl,-rpath,@loader_path"])
                                  [(string-append "-Wl,-rpath," install-libdir)]))
                         (linux ["-shared"
                                 "-Wl,-soname,libgerbil.so"
                                 "-Wl,--strip-debug"
                                 "-Wl,-rpath=$ORIGIN"
                                 (string-append "-Wl,-rpath=" install-libdir)])
                         (else ["-shared"
                                (string-append "-Wl,-rpath=" install-libdir)]))
                       ["-L" libdir
                        "-o" tmp-out
                        (string-append "@" rsp-file)
                        "-lgambit"]
                       filtered-ldd))))
                (invoke-process gcc link-flags))
              (rename-file tmp-out final-out #t)
              (create-directory* link-sig-dir)
              (call-with-output-file link-sig-tmp
                (lambda (port) (display new-link-sig port)))
              (rename-file link-sig-tmp link-sig-path #t)
              (when (file-exists? libgerbil_-o) (delete-file libgerbil_-o))
              (when (file-exists? rsp-file) (delete-file rsp-file)))))))))

;; Homebrew GCC on macOS already injects `-rpath @loader_path` via its built-in
;; specs when linking `-dynamiclib`, while Apple Clang does not. Detect this via
;; `-dumpspecs` so libgerbil.dylib always carries `@loader_path` without duplicate
;; `-rpath` linker warnings.
(def (string-has-substring? str sub)
  (let ((slen (string-length str))
        (sublen (string-length sub)))
    (if (= sublen 0)
      #t
      (let lp ((i 0))
        (cond
         ((> (+ i sublen) slen) #f)
         ((let inner ((j 0))
            (cond
             ((= j sublen) #t)
             ((char=? (string-ref str (+ i j)) (string-ref sub j))
              (inner (+ j 1)))
             (else #f)))
          #t)
         (else (lp (+ i 1))))))))

(def (compiler-injects-loader-path-rpath? gcc)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (let (p (open-process [path: gcc
                            arguments: '("-dumpspecs")
                            stderr-redirection: #t]))
       (unwind-protect
         (let lp ((found? #f))
           (let (line (read-line p))
             (if (eof-object? line)
               (and (zero? (process-status p)) found?)
               (lp (or found? (string-has-substring? line "@loader_path"))))))
         (close-port p))))))

(def (dedupe-ld-flags flags)
  (let lp ((rest flags) (seen (make-hash-table)) (acc []))
    (match rest
      ([flag . tail]
       (if (and (> (string-length flag) 2)
                (or (string-prefix? "-L" flag)
                    (string-prefix? "-l" flag)
                    (string-prefix? "-Wl,-rpath," flag)
                    (string-prefix? "-Wl,-rpath=" flag))
                (hash-get seen flag))
         (lp tail seen acc)
         (begin
           (hash-put! seen flag #t)
           (lp tail seen (cons flag acc)))))
      (else (reverse acc)))))

(def (remove-duplicates lst)
  (let lp ((rest lst) (result []))
    (match rest
      ([hd . rest]
       (if (member hd result)
         (lp rest result)
         (lp rest (cons hd result))))
      (else (reverse result)))))

(def (main)
  (build-libgerbil))
