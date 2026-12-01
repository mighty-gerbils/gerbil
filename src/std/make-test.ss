;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Incremental make freshness and nested dependency ordering

(import :std/io/tempfile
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
                                      libdir))))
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
        ;; Rewrite identical source only to advance its mtime. Changing exports would
        ;; also exercise the expander's source cache, which is not under test here.
        (thread-sleep! 1.1)
        (write-source "upstream.ss" upstream)
        ;; Parallel builds also report the deferred native compilation jobs.
        (check (filter (cut string-prefix? "... compile " <>)
                       (string-split (build) #\newline))
               => '("... compile upstream" "... compile middle" "... compile leaf"))
        (let (after (timestamps))
          (for-each
           (lambda (old new)
             (for-each (lambda (a b) (check (> b a) => #t)) old new))
           (take before 3) (take after 3))
          (check (list-ref after 3) => (list-ref before 3))
          (check (build) => "")
          (check (timestamps) => after)))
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
      (write-source "gerbil.pkg" (object->string `((package: ,(string->symbol prefix)))))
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
    (test-case "bundle-only single-module build and recovery"
      (test-bundle-only-single-and-recovery))
    (test-case "parallel build failure unwinds workers and coordinators without deadlock"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores))))
        (test-parallel-make-error-unwind cores)))))
