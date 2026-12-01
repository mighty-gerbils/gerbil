;; -*- Scheme -*-
;; Native stage1 .scm -> .o1 compilation executed by the freshly built stage1
;; bin/gxi (in raw Gambit Scheme mode via __scheme-source) so all stage1 native
;; objects reuse the stage1 compiler driver's persistent gsc -i worker pool,
;; direct C compilation, -O0 on phi phases, LPT scheduling, and .bundle-obj
;; staging for downstream libgerbil-std.o1.
(define gerbil-build-prefix (getenv "GERBIL_BUILD_PREFIX"))
(define gerbil-libdir (path-expand "lib" gerbil-build-prefix))
(define gerbil-gsc (getenv "GERBIL_GSC" (path-expand "bin/gsc" gerbil-build-prefix)))

(define stage1-module-groups
  (call-with-input-file "./build/build1-modules.scm" read))

(define stage1-modules
  (apply append (map cdr stage1-module-groups)))

(define (phi-scm? path)
  (let* ((base (path-strip-extension (path-strip-directory path)))
         (len (string-length base))
         (tilde (let lp ((i (fx- len 1)))
                  (cond
                   ((fx< i 0) #f)
                   ((eqv? (string-ref base i) #\~) i)
                   (else (lp (fx- i 1)))))))
    (and tilde
         (fx< (fx+ tilde 1) len)
         (let ((n (string->number (substring base (fx+ tilde 1) len))))
           (and (fixnum? n) (fx> n 0))))))

(define (collect-module-scms modf)
  (let* ((rel (path-strip-extension modf))
         (dir (path-directory (path-expand rel gerbil-libdir)))
         (stem (path-strip-directory rel))
         (exact (string-append stem ".scm"))
         (tilde-prefix (string-append stem "~")))
    (filter-map
     (lambda (name)
       (and (string-suffix? ".scm" name)
            (or (string=? name exact)
                (string-prefix? tilde-prefix name))
            (path-expand name dir)))
     (directory-files dir))))

(let* ((scms (apply append (map collect-module-scms stage1-modules)))
       (ordered
        (map car
             (list-sort (lambda (a b) (> (cdr a) (cdr b)))
                        (map (lambda (p) (cons p (file-info-size (file-info p))))
                             scms)))))
  (displayln "building " (length ordered) " stage1 native modules in " gerbil-libdir)
  (with-unwind-protect
    (lambda ()
      (for-each
       (lambda (scm)
         (let ((phi? (phi-scm? scm))
               (args (if (gerbil-runtime-smp?)
                       (list "-target" "C"
                             "-e" "(define-cond-expand-feature|enable-smp|)"
                             "-e" "(include \"~~lib/_gambit#.scm\")"
                             scm)
                       (list "-target" "C"
                             "-e" "(include \"~~lib/_gambit#.scm\")"
                             scm))))
           (gxc#add-compile-job!
            (lambda ()
              (gxc#gsc-compile-dynamic-file gerbil-gsc scm phi? args))
            (list 'compile-file scm))))
       ordered)
      (gxc#execute-pending-compile-jobs!))
    gxc#gsc-worker-pool-shutdown!))
