;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Incremental make freshness and nested dependency ordering

(import :gerbil/expander
        :std/io/tempfile
        :std/test
        ./make)
(export make-test)

(def (test-incremental-make (cores : :fixnum))
  => :void
  (call-with-temporary-directory
   "gerbil-make-test-"
   (lambda (directory)
     (def srcdir (path-expand "src" directory))
     (def libdir (path-expand "lib" directory))
     (def prefix (path-strip-directory directory))
     (def saved-load-path (load-path))
     ;; Reverse dependency order ensures scheduling, not the buildspec, orders builds.
     (def modules '("leaf" "middle" "upstream" "unrelated"))
     (def upstream '((export value) (def value 1)))
     (def (write-source name forms)
       (call-with-output-file (path-expand name srcdir)
         (lambda (port)
           (for-each (lambda (form) (write form port) (newline port)) forms))))
     (def (build)
       (with-output-to-string
         (lambda ()
           (make modules srcdir: srcdir libdir: libdir
                 bindir: (path-expand "bin" directory)
                 parallelize: cores optimize: #f))))
     (def (timestamps)
       (map (lambda (name)
              (map (lambda (path)
                     (time->seconds
                      (file-info-last-modification-time (file-info path))))
                   (list (path-expand (string-append prefix "/" name ".ssi") libdir)
                         (path-expand (string-append "static/" prefix "__" name ".scm")
                                      libdir)
                         (path-expand (string-append prefix "/" name ".scm") libdir))))
            modules))
     (try
      (create-directory srcdir)
      (write-source "gerbil.pkg" `((package: ,(string->symbol prefix))))
      (write-source "upstream.ss" upstream)
      (write-source "middle.ss"
                    '((import ./upstream)
                      (export nested)
                      (module nested (export result) (def result value))
                      (import nested)))
      (write-source "leaf.ss"
                    `((import (in: ,(string->symbol (string-append ":" prefix "/middle")) nested))
                      (export answer) (def answer result)))
      (write-source "unrelated.ss" '((export other) (def other 2)))
      (build)
      ;; Warm dependency timestamp lookups before changing anything, in this process.
      (check (build) => "")
      (let (before (timestamps))
        ;; 1a. Runtime ~0.scm early cutoff (Model 32): rewriting upstream with
        ;;     identical code preserves BOTH upstream.ssi AND static/upstream.scm
        ;;     (zero gsc/gcc), advances loader upstream.scm, cuts off middle/leaf/
        ;;     unrelated, and leaves a subsequent warm build a clean no-op.
        (thread-sleep! 1.1)
        (write-source "upstream.ss" upstream)
        (check (filter (cut string-prefix? "... compile " <>)
                       (string-split (build) #\newline))
               => '("... compile upstream"))
        (let (after-rt-cutoff (timestamps))
          (check (car (list-ref after-rt-cutoff 2)) => (car (list-ref before 2)))
          (check (cadr (list-ref after-rt-cutoff 2)) => (cadr (list-ref before 2)))
          (check (> (caddr (list-ref after-rt-cutoff 2)) (caddr (list-ref before 2))) => #t)
          (check (list-ref after-rt-cutoff 0) => (list-ref before 0))
          (check (list-ref after-rt-cutoff 1) => (list-ref before 1))
          (check (list-ref after-rt-cutoff 3) => (list-ref before 3))
          (check (build) => "")
          (check (timestamps) => after-rt-cutoff))

        ;; 1b. Interface early cutoff (Model 22 v2): changing upstream's runtime
        ;;     body with identical exports recompiles ONLY upstream (advancing its
        ;;     static .scm & loader .scm), preserves upstream.ssi mtime, cuts off
        ;;     middle/leaf/unrelated, and leaves a subsequent warm build a clean no-op.
        (thread-sleep! 1.1)
        (write-source "upstream.ss" '((export value) (def value 2)))
        (check (filter (cut string-prefix? "... compile " <>)
                       (string-split (build) #\newline))
               => '("... compile upstream"))
        (let (after-cutoff (timestamps))
          ;; upstream static .scm & loader .scm advanced, upstream .ssi mtime preserved
          (check (car (list-ref after-cutoff 2)) => (car (list-ref before 2)))
          (check (> (cadr (list-ref after-cutoff 2)) (cadr (list-ref before 2))) => #t)
          ;; leaf, middle, unrelated completely untouched
          (check (list-ref after-cutoff 0) => (list-ref before 0))
          (check (list-ref after-cutoff 1) => (list-ref before 1))
          (check (list-ref after-cutoff 3) => (list-ref before 3))
          ;; Ninja restat: warm build must be a strict no-op despite preserved .ssi mtime
          (check (build) => "")
          (check (timestamps) => after-cutoff)

          ;; 2. Transitive early cutoff (Model 22 + Model 32): adding an unused export
          ;;    to upstream changes upstream.ssi so middle re-expands, but BOTH
          ;;    middle.ssi AND middle's runtime static .scm stay unchanged (only
          ;;    middle's loader .scm advances), cutting off leaf & skipping middle's C!
          (thread-sleep! 1.1)
          (write-source "upstream.ss" '((export value extra) (def value 2) (def extra 3)))
          (let* ((up-src (path-normalize (path-expand "upstream.ss" srcdir)))
                 (up-id (string->symbol (string-append prefix "/upstream")))
                 (up-lib (string->symbol (string-append ":" prefix "/upstream"))))
            (with-lock gx#__module-registry-mutex
              (lambda ()
                (hash-remove! gx#__module-registry up-src)
                (hash-remove! gx#__module-registry up-id)
                (hash-remove! gx#__module-registry up-lib))))
          (check (filter (cut string-prefix? "... compile " <>)
                         (string-split (build) #\newline))
                 => '("... compile upstream" "... compile middle"))
          (let (after-trans (timestamps))
            ;; upstream static .scm & .ssi advanced; middle .ssi & static .scm preserved
            ;; while middle loader .scm advanced; leaf & unrelated completely untouched!
            (check (> (car (list-ref after-trans 2)) (car (list-ref after-cutoff 2))) => #t)
            (check (> (cadr (list-ref after-trans 2)) (cadr (list-ref after-cutoff 2))) => #t)
            (check (car (list-ref after-trans 1)) => (car (list-ref after-cutoff 1)))
            (check (cadr (list-ref after-trans 1)) => (cadr (list-ref after-cutoff 1)))
            (check (> (caddr (list-ref after-trans 1)) (caddr (list-ref after-cutoff 1))) => #t)
            (check (list-ref after-trans 0) => (list-ref after-cutoff 0))
            (check (list-ref after-trans 3) => (list-ref after-cutoff 3))
            (check (build) => "")
            (check (timestamps) => after-trans)

            ;; 3. Full downstream cascade: changing middle's exported interface
            ;;    advances middle.ssi and forces leaf to re-expand while leaving
            ;;    upstream and unrelated untouched.
            (thread-sleep! 1.1)
            (write-source "middle.ss"
                          '((import ./upstream)
                            (export nested extra)
                            (module nested (export result) (def result value))
                            (import nested)))
            (let* ((mid-src (path-normalize (path-expand "middle.ss" srcdir)))
                   (mid-id (string->symbol (string-append prefix "/middle")))
                   (mid-lib (string->symbol (string-append ":" prefix "/middle"))))
              (with-lock gx#__module-registry-mutex
                (lambda ()
                  (hash-remove! gx#__module-registry mid-src)
                  (hash-remove! gx#__module-registry mid-id)
                  (hash-remove! gx#__module-registry mid-lib))))
            (check (filter (cut string-prefix? "... compile " <>)
                           (string-split (build) #\newline))
                   => '("... compile middle" "... compile leaf"))
            (let (after-full (timestamps))
              (check (> (car (list-ref after-full 1)) (car (list-ref after-trans 1))) => #t)
              (check (> (caddr (list-ref after-full 1)) (caddr (list-ref after-trans 1))) => #t)
              (check (> (caddr (list-ref after-full 0)) (caddr (list-ref after-trans 0))) => #t)
              (check (list-ref after-full 2) => (list-ref after-trans 2))
              (check (list-ref after-full 3) => (list-ref after-trans 3))
              (check (build) => "")
              (check (timestamps) => after-full)))))
      (finally
       (set-load-path! saved-load-path)))
     directory))
  (void))

(def (test-bundle-only-single-and-recovery)
  => :void
  (call-with-temporary-directory
   "gerbil-make-bundle-test-"
   (lambda (directory)
     (def srcdir (path-expand "src" directory))
     (def libdir (path-expand "lib" directory))
     (def prefix (path-strip-directory directory))
     (def saved-load-path (load-path))
     (def bundle (path-expand "libgerbil-bundle.o1" libdir))
     (def (write-source name forms)
       (call-with-output-file (path-expand name srcdir)
         (lambda (port)
           (for-each (lambda (form) (write form port) (newline port)) forms))))
     (def (build)
       (with-output-to-string
         (lambda ()
           (make '("solo") srcdir: srcdir libdir: libdir
                 bindir: (path-expand "bin" directory)
                 parallelize: 2 optimize: #f))))
     (try
      (create-directory srcdir)
      (write-source "gerbil.pkg" `((package: ,(string->symbol prefix))))
      (write-source "solo.ss" '((export solo-val) (def (solo-val) 77)))
      (build)
      ;; Single-module package must emit libgerbil-bundle.o1 with zero standalone .o1 images.
      (check (file-exists? bundle) => #t)
      (check (file-exists? (path-expand (string-append prefix "/solo.o1") libdir)) => #f)
      (check (file-exists? (path-expand (string-append prefix "/solo~0.o1") libdir)) => #f)
      ;; Warm no-op build produces zero output and leaves bundle mtime untouched.
      (let (mtime0 (time->seconds (file-info-last-modification-time (file-info bundle))))
        (check (build) => "")
        (check (time->seconds (file-info-last-modification-time (file-info bundle))) => mtime0))
      ;; Deleting libgerbil-bundle.o1 relinks it without recompiling solo.ss.
      (delete-file bundle)
      (check (build) => "")
      (check (file-exists? bundle) => #t)
      (finally
       (set-load-path! saved-load-path)))
     directory))
  (void))

(def (test-parallel-make-error-unwind (cores : :fixnum))
  => :void
  (call-with-temporary-directory
   "gerbil-make-err-"
   (lambda (directory)
     (def srcdir (path-expand "src" directory))
     (def libdir (path-expand "lib" directory))
     (def prefix (path-strip-directory directory))
     (def saved-load-path (load-path))
     (def modules '("leaf" "broken" "sibling-a" "sibling-b"))
     (def (write-source name text)
       (call-with-output-file (path-expand name srcdir)
         (lambda (port) (display text port))))
     (try
      (create-directory srcdir)
      (write-source "gerbil.pkg" (object->string `(package: ,(string->symbol prefix))))
      (write-source "broken.ss" "(export broken)\n(def (broken) (unbound-symbol-for-make-error-test))\n")
      (write-source "leaf.ss" "(import ./broken)\n(export leaf)\n(def leaf broken)\n")
      (write-source "sibling-a.ss" "(export a)\n(def a 1)\n")
      (write-source "sibling-b.ss" "(export b)\n(def b 2)\n")
      (let ((t0 (##current-time-point)))
        (check-exception
         (with-output-to-string
           (lambda ()
             (make modules srcdir: srcdir libdir: libdir
                   bindir: (path-expand "bin" directory)
                   parallelize: cores optimize: #f)))
         true)
        ;; Must unwind and join all workers/coordinators promptly without deadlocking
        (check (< (- (##current-time-point) t0) 10.0) => #t))
      (finally
       (set-load-path! saved-load-path)))))
  (void))

(def (test-early-cutoff-macro-phi-cascade (cores : :fixnum))
  => :void
  (call-with-temporary-directory
   "gerbil-make-phi-test-"
   (lambda (directory)
     (def srcdir (path-expand "src" directory))
     (def libdir (path-expand "lib" directory))
     (def prefix (path-strip-directory directory))
     (def saved-load-path (load-path))
     (def modules '("user" "macros"))
     (def (write-source name text)
       (call-with-output-file (path-expand name srcdir)
         (lambda (port) (display text port))))
     (def (build)
       (with-output-to-string
         (lambda ()
           (make modules srcdir: srcdir libdir: libdir
                 bindir: (path-expand "bin" directory)
                 parallelize: cores optimize: #f))))
     (try
      (create-directory srcdir)
      (write-source "gerbil.pkg" (object->string `(package: ,(string->symbol prefix))))
      (write-source "macros.ss"
                    "(export my-const)\n(defsyntax (my-const stx) (syntax-case stx () ((_) #'10)))\n")
      (write-source "user.ss"
                    "(import ./macros)\n(export ans)\n(def ans (my-const))\n")
      (build)
      (check (build) => "")
      ;; Modify only the phi=1 macro body while keeping identical exports:
      ;; Model 24 automatically invalidates stale same-process cached expansion,
      ;; compile-meta-code emits ~1.scm first and forces .ssi mtime bump so user rebuilds.
      (thread-sleep! 1.1)
      (write-source "macros.ss"
                    "(export my-const)\n(defsyntax (my-const stx) (syntax-case stx () ((_) #'42)))\n")
      (check (filter (cut string-prefix? "... compile " <>)
                     (string-split (build) #\newline))
             => '("... compile macros" "... compile user"))
      (check (build) => "")
      (finally
       (set-load-path! saved-load-path)))))
  (void))

(def (test-parallel-cycle-detection (cores : :fixnum))
  => :void
  (call-with-temporary-directory
   "gerbil-make-cycle-"
   (lambda (directory)
     (def srcdir (path-expand "src" directory))
     (def libdir (path-expand "lib" directory))
     (def prefix (path-strip-directory directory))
     (def saved-load-path (load-path))
     (def (write-source name text)
       (call-with-output-file (path-expand name srcdir)
         (lambda (port) (display text port))))
     (try
      (create-directory srcdir)
      (write-source "gerbil.pkg" (object->string `(package: ,(string->symbol prefix))))
      (write-source "cyc-a.ss" "(import ./cyc-b)\n(export a)\n(def a 1)\n")
      (write-source "cyc-b.ss" "(import ./cyc-a)\n(export b)\n(def b 2)\n")
      (let ((t0 (##current-time-point)))
        (check-exception
         (with-output-to-string
           (lambda ()
             (make '("cyc-a" "cyc-b") srcdir: srcdir libdir: libdir
                   bindir: (path-expand "bin" directory)
                   parallelize: cores optimize: #f)))
         true)
        ;; Cross-thread wait-graph cycle detector must abort promptly without deadlocking.
        (check (< (- (##current-time-point) t0) 10.0) => #t))
      (finally
       (set-load-path! saved-load-path)))))
  (void))

(def (test-same-process-source-and-include-invalidation (cores : :fixnum))
  => :void
  (call-with-temporary-directory
   "gerbil-make-inval-"
   (lambda (directory)
     (def srcdir (path-expand "src" directory))
     (def libdir (path-expand "lib" directory))
     (def prefix (path-strip-directory directory))
     (def saved-load-path (load-path))
     (def (write-source name text)
       (call-with-output-file (path-expand name srcdir)
         (lambda (port) (display text port))))
     (def (read-text path)
       (call-with-input-file path (lambda (p) (read-line p #f))))
     (def modules `((gxc: "owner" (extra-inputs: (,(path-expand "edges.inc" srcdir))))))
     (def (build)
       (with-output-to-string
         (lambda ()
           (make modules srcdir: srcdir libdir: libdir
                 bindir: (path-expand "bin" directory)
                 parallelize: cores optimize: #f))))
     (def rt-scm (path-expand (string-append prefix "/owner~0.scm") libdir))
     (try
      (create-directory srcdir)
      (write-source "gerbil.pkg" (object->string `(package: ,(string->symbol prefix))))
      (write-source "edges.inc" "(def edge-dir 'left)\n")
      (write-source "owner.ss" "(export edge-dir tag)\n(include \"edges.inc\")\n(def tag 'v1)\n")
      (build)
      (let (s1 (read-text rt-scm))
        (check (and (string-contains s1 "left") #t) => #t)
        (check (and (string-contains s1 "v1") #t) => #t))
      ;; Same-process edit to included extra-inputs file (NO manual registry hack, NO sleep!):
      ;; Model 24 content fingerprint must invalidate cached expansion and recompile 'west.
      (write-source "edges.inc" "(def edge-dir 'west)\n")
      (build)
      (let (s2 (read-text rt-scm))
        (check (and (string-contains s2 "west") #t) => #t)
        (check (and (string-contains s2 "left") #t) => #f))
      ;; Same-process edit to primary source file (NO manual registry hack, NO sleep!):
      (write-source "owner.ss" "(export edge-dir tag)\n(include \"edges.inc\")\n(def tag 'v2)\n")
      (build)
      (let (s3 (read-text rt-scm))
        (check (and (string-contains s3 "west") #t) => #t)
        (check (and (string-contains s3 "v2") #t) => #t))
      (check (build) => "")
      (finally
       (set-load-path! saved-load-path)))))
  (void))

(def (test-native-phi-early-cutoff-and-missing-obj-recovery (cores : :fixnum))
  => :void
  (call-with-temporary-directory
   "gerbil-make-phicut-"
   (lambda (directory)
     (def srcdir (path-expand "src" directory))
     (def libdir (path-expand "lib" directory))
     (def prefix (path-strip-directory directory))
     (def saved-load-path (load-path))
     (def (write-source name text)
       (call-with-output-file (path-expand name srcdir)
         (lambda (port) (display text port))))
     (def (mtime path)
       (time->seconds (file-info-last-modification-time (file-info path))))
     (def (build)
       (with-output-to-string
         (lambda ()
           (make '("mac") srcdir: srcdir libdir: libdir
                 bindir: (path-expand "bin" directory)
                 parallelize: cores optimize: #f))))
     (def phi-scm (path-expand (string-append prefix "/mac~1.scm") libdir))
     (def phi-obj (path-expand (string-append ".bundle-obj/" prefix "/mac~1.o") libdir))
     (try
      (create-directory srcdir)
      (write-source "gerbil.pkg" (object->string `(package: ,(string->symbol prefix))))
      (write-source "mac.ss"
                    "(export my-m val)\n(defsyntax (my-m stx) (syntax-case stx () ((_ x) #'(+ x 1))))\n(def (val) 10)\n")
      (build)
      (check (file-exists? phi-scm) => #t)
      (check (file-exists? phi-obj) => #t)
      (let ((t-phi-scm (mtime phi-scm))
            (t-phi-obj (mtime phi-obj)))
        ;; Edit ONLY runtime body (macro ~1.scm unchanged):
        ;; Layer 1 native cutoff must preserve ~1.scm and ~1.o mtimes (skipping gsc+gcc!).
        (thread-sleep! 1.1)
        (write-source "mac.ss"
                      "(export my-m val)\n(defsyntax (my-m stx) (syntax-case stx () ((_ x) #'(+ x 1))))\n(def (val) 20)\n")
        (build)
        (check (= (mtime phi-scm) t-phi-scm) => #t)
        (check (= (mtime phi-obj) t-phi-obj) => #t)
        ;; Delete ~1.o (Model 24 initBug_SkipNativeMissingObj):
        ;; Next build must NOT skip native compilation and must recreate ~1.o!
        (delete-file phi-obj)
        (check (file-exists? phi-obj) => #f)
        (build)
        (check (file-exists? phi-obj) => #t))
      (finally
       (set-load-path! saved-load-path)))))
  (void))

;; Model 26: Verify fast-path incremental expansion bypass skips macro-expanding
;; fresh modules when outputs/deps are up to date, yet conservatively falls back
;; to full expansion when an unlisted (include ...) file or upstream macro changes.
(def (test-fastpath-include-and-dep-invalidation parallelize)
  (call-with-temporary-directory "gerbil-make-fastpath-"
    (lambda (root)
      (def srcdir (path-expand "src" root))
      (def libdir (path-expand "lib" root))
      (def saved-load-path (load-path))
      (def (write-source rel content)
        (let (path (path-expand rel srcdir))
          (create-directory* (path-directory path))
          (call-with-output-file [path: path create: 'maybe truncate: #t]
            (cut display content <>))))
      (def (build)
        (make '("m0" "m1")
              srcdir: srcdir
              libdir: libdir
              bindir: (path-expand "bin" root)
              parallelize: parallelize
              optimize: #t
              verbose: #f))
      (create-directory* srcdir)
      (create-directory* libdir)
      (write-source "gerbil.pkg" (object->string '(package: fastpathtest)))
      (write-source "m0.ss"
                    "(export m0-mac)\n(defsyntax (m0-mac stx) (syntax-case stx () ((_ x) #'(+ x 1))))\n")
      (write-source "inc.ss" "(def inc-val 10)\n")
      (write-source "m1.ss"
                    "(import \"./m0\")\n(export m1-val)\n(include \"inc.ss\")\n(def (m1-val) (m0-mac inc-val))\n")
      (try
        (add-load-path! libdir)
        (build)
        (let ((m0-src (path-expand "m0.ss" srcdir))
              (m1-src (path-expand "m1.ss" srcdir))
              (m1-static (path-expand "static/fastpathtest__m1.scm" libdir)))
          (def (mtime p) (time->seconds (file-info-last-modification-time (file-info p))))
          (let (t0 (mtime m1-static))
            ;; Simulate fresh process: clear in-memory expander cache so pre-cached is empty.
            (core-invalidate-module! m0-src)
            (core-invalidate-module! m1-src)
            (check (core-module-cached? m1-src) => #f)
            ;; 1. 0-edit rebuild MUST hit fast-path and NOT expand m1.ss!
            (build)
            (check (core-module-cached? m1-src) => #f)
            (check (= (mtime m1-static) t0) => #t)
            ;; 2. Edit hidden (include "inc.ss") (not in extra-inputs:):
            ;; Fast-path MUST detect newer include and rebuild m1.ss!
            (thread-sleep! 1.1)
            (write-source "inc.ss" "(def inc-val 42)\n")
            (build)
            (check (core-module-cached? m1-src) => #t)
            (check (> (mtime m1-static) t0) => #t)
            ;; 3. Simulate fresh process again, then edit upstream macro m0.ss:
            ;; Fast-path MUST wait for m0 completion, see newer m0.ssi, and rebuild m1!
            (let (t1 (mtime m1-static))
              (core-invalidate-module! m0-src)
              (core-invalidate-module! m1-src)
              (thread-sleep! 1.1)
              (write-source "m0.ss"
                            "(export m0-mac)\n(defsyntax (m0-mac stx) (syntax-case stx () ((_ x) #'(+ x 100))))\n")
              (build)
              (check (core-module-cached? m1-src) => #t)
              (check (> (mtime m1-static) t1) => #t))))
        (finally
         (set-load-path! saved-load-path)))))
  (void))

;; Model 31: Verify `#lang :<reader>` fast-path and zero-thread 0-edit fast-path
;; skip macro-expanding fresh `#lang` modules, yet invalidate and rebuild `#lang`
;; consumers whenever the `#lang` reader module itself is modified.
(def (test-lang-reader-and-zero-thread-fastpath parallelize)
  (call-with-temporary-directory "gerbil-make-lang-fp-"
    (lambda (root)
      (def srcdir (path-expand "src" root))
      (def libdir (path-expand "lib" root))
      (def prefix (path-strip-directory root))
      (def saved-load-path (load-path))
      (def (write-source rel content)
        (let (path (path-expand rel srcdir))
          (create-directory* (path-directory path))
          (call-with-output-file [path: path create: 'maybe truncate: #t]
            (cut display content <>))))
      (def (build)
        (with-output-to-string
          (lambda ()
            (make '("consumer" "mylang")
                  srcdir: srcdir
                  libdir: libdir
                  bindir: (path-expand "bin" root)
                  parallelize: parallelize
                  optimize: #f
                  verbose: #f))))
      (create-directory* srcdir)
      (create-directory* libdir)
      (write-source "gerbil.pkg" (object->string `(package: ,(string->symbol prefix))))
      (write-source "mylang.ss"
                    (string-append
                     "prelude: :gerbil/core\n"
                     "(import :gerbil/core)\n"
                     "(export (import: :gerbil/core) (phi: +1 read-module-body))\n"
                     "(begin-syntax\n"
                     "  (def (read-module-body port)\n"
                     "    (let (n (read port))\n"
                     "      [(make-AST `(export lang-val) #f)\n"
                     "       (make-AST `(def lang-val ,n) #f)])))\n"))
      (write-source "consumer.ss"
                    (string-append "#lang :" prefix "/mylang\n10\n"))
      (try
        (add-load-path! libdir)
        (build)
        (let ((lang-src (path-expand "mylang.ss" srcdir))
              (cons-src (path-expand "consumer.ss" srcdir))
              (cons-static (path-expand (string-append "static/" prefix "__consumer.scm") libdir)))
          (def (mtime p) (time->seconds (file-info-last-modification-time (file-info p))))
          (let (t0 (mtime cons-static))
            ;; Simulate fresh process: clear in-memory expander cache.
            (core-invalidate-module! lang-src)
            (core-invalidate-module! cons-src)
            (check (core-module-cached? cons-src) => #f)
            ;; 1. 0-edit rebuild MUST hit zero-thread `#lang` fast-path with ZERO expansion!
            (check (build) => "")
            (check (core-module-cached? cons-src) => #f)
            (check (core-module-cached? lang-src) => #f)
            (check (= (mtime cons-static) t0) => #t)
            ;; 2. Edit `#lang` reader module `mylang.ss` (phi=+1 read-module-body):
            ;;    MUST rebuild both `mylang` and `#lang` consumer `consumer.ss`!
            (thread-sleep! 1.1)
            (write-source "mylang.ss"
                          (string-append
                           "prelude: :gerbil/core\n"
                           "(import :gerbil/core)\n"
                           "(export (import: :gerbil/core) (phi: +1 read-module-body))\n"
                           "(begin-syntax\n"
                           "  (def (read-module-body port)\n"
                           "    (let (n (read port))\n"
                           "      [(make-AST `(export lang-val) #f)\n"
                           "       (make-AST `(def lang-val (+ ,n 32)) #f)])))\n"))
            (let (out (build))
              (check (core-module-cached? cons-src) => #t)
              (check (> (mtime cons-static) t0) => #t))))
        (finally
         (set-load-path! saved-load-path)))))
  (void))

;; Model 32: Verify action-level runtime ~0.scm & static/*.scm Early Cutoff
;; preserves ~0.scm, static/*.scm, and native ~0.o across comment-only edits
;; while still rebuilding when ~0.o or static/*.scm is deleted or body changes.
(def (test-runtime-scm-early-cutoff-and-missing-obj-recovery parallelize)
  (call-with-temporary-directory "gerbil-make-rt-cutoff-"
    (lambda (root)
      (def srcdir (path-expand "src" root))
      (def libdir (path-expand "lib" root))
      (def prefix (path-strip-directory root))
      (def saved-load-path (load-path))
      (def (write-source rel content)
        (let (path (path-expand rel srcdir))
          (create-directory* (path-directory path))
          (call-with-output-file [path: path create: 'maybe truncate: #t]
            (cut display content <>))))
      (def (build)
        (with-output-to-string
          (lambda ()
            (make '("mod")
                  srcdir: srcdir
                  libdir: libdir
                  bindir: (path-expand "bin" root)
                  parallelize: parallelize
                  optimize: #t
                  verbose: #f))))
      (def (mtime p) (time->seconds (file-info-last-modification-time (file-info p))))
      (create-directory* srcdir)
      (create-directory* libdir)
      (write-source "gerbil.pkg" (object->string `(package: ,(string->symbol prefix))))
      (write-source "mod.ss" "(export compute)\n(def (compute x) (+ x 10))\n")
      (try
        (add-load-path! libdir)
        (build)
        (let ((scm0 (path-expand (string-append prefix "/mod~0.scm") libdir))
              (static-scm (path-expand (string-append "static/" prefix "__mod.scm") libdir))
              (loader-scm (path-expand (string-append prefix "/mod.scm") libdir))
              (obj0 (path-expand (string-append ".bundle-obj/" prefix "/mod~0.o") libdir)))
          (check (file-exists? scm0) => #t)
          (check (file-exists? static-scm) => #t)
          (check (file-exists? obj0) => #t)
          (let ((t-scm0 (mtime scm0))
                (t-static (mtime static-scm))
                (t-obj0 (mtime obj0))
                (t-loader (mtime loader-scm)))
            ;; 1. Comment-only edit: ~0.scm, static/*.scm, and ~0.o MUST all be preserved
            ;;    (zero gsc/gcc), while loader .scm advances so next build is a no-op!
            (thread-sleep! 1.1)
            (write-source "mod.ss" ";; comment-only edit\n(export compute)\n(def (compute x) (+ x 10))\n")
            (build)
            (check (= (mtime scm0) t-scm0) => #t)
            (check (= (mtime static-scm) t-static) => #t)
            (check (= (mtime obj0) t-obj0) => #t)
            (check (> (mtime loader-scm) t-loader) => #t)
            (check (build) => "")
            ;; 2. Deleting ~0.o MUST disable cutoff and regenerate ~0.o!
            (delete-file obj0)
            (check (file-exists? obj0) => #f)
            (build)
            (check (file-exists? obj0) => #t)
            ;; 3. Real body edit (10 -> 99) MUST recompile ~0.scm, static/*.scm, and ~0.o!
            (let ((t-obj1 (mtime obj0)))
              (thread-sleep! 1.1)
              (write-source "mod.ss" "(export compute)\n(def (compute x) (+ x 99))\n")
              (build)
              (check (> (mtime scm0) t-scm0) => #t)
              (check (> (mtime static-scm) t-static) => #t)
              (check (> (mtime obj0) t-obj1) => #t)
              (check (build) => ""))))
        (finally
         (set-load-path! saved-load-path)))))
  (void))

(def make-test
  (test-suite "test :std/make"
    (test-case "incremental chain with one worker"
      (test-incremental-make 1))
    (test-case "incremental chain with parallel workers"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores))))
        (test-incremental-make cores)))
    (test-case "early cutoff phi>=1 macro body change forces downstream rebuild"
      (test-early-cutoff-macro-phi-cascade 4))
    (test-case "same-process source and extra-inputs include invalidation"
      (test-same-process-source-and-include-invalidation 4))
    (test-case "native phi early cutoff preserves ~1.o and recovers deleted ~1.o"
      (test-native-phi-early-cutoff-and-missing-obj-recovery 4))
    (test-case "runtime ~0.scm & static/*.scm early cutoff skips C recompile on comment edits and recovers deleted ~0.o"
      (test-runtime-scm-early-cutoff-and-missing-obj-recovery 4))
    (test-case "fast-path expansion bypass skips fresh modules and catches include/dep edits"
      (test-fastpath-include-and-dep-invalidation 4))
    (test-case "#lang reader and zero-thread 0-edit fast-path skip fresh builds and catch reader edits"
      (test-lang-reader-and-zero-thread-fastpath 4))
    (test-case "parallel cross-thread mutual import cycle fails cleanly without deadlock"
      (test-parallel-cycle-detection 4))
    (test-case "bundle-only single-module build and recovery"
      (test-bundle-only-single-and-recovery))
    (test-case "parallel build failure unwinds workers and coordinators without deadlock"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores))))
        (test-parallel-make-error-unwind cores)))))
