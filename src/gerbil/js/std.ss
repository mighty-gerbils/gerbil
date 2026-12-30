;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; The standard library for the js target, phase 1 of 2, for build.sh. Run it in src, with
;;; the gerbil being built:
;;;   gxi gerbil/js/std-order.ss > <order-file>
;;;   gxi gerbil/js/std.ss <order-file> <output-dir> <phase-dir>
;;; It compiles a batch of std, in the order of std-order.ss, to <output-dir>/std, as
;;; Gambit code (.scm) for target js. All batches publish interfaces and macro code in
;;; <phase-dir>, first on the load path so imports see the js versions. Then build.sh
;;; compiles each .scm to js with gsc. This process must not load any
;;; module of std itself, or the C one and the js one of it would mix.
;;; The compiled library has to come from the same Gerbil and Gambit as the runtime that
;;; loads it.
(import :gerbil/compiler)

;; The modules that stay C only. os/kqueue is only in the spec of macOS and the BSDs.
(def c-only '("ffi" "ffi/struct" "ffi/base" "ffi/pointer" "os/kqueue"))

(def (module-file name) (string-append "std/" name ".ss"))

;; The files of a module that the modules after it need: its interfaces and the code of
;; its later phases.
(def (phase-file? file base)
  (or (equal? file (string-append base ".ssi"))
      (equal? file (string-append base ".ssxi"))
      (and (string-prefix? (string-append base "~") file)
           (not (equal? file (string-append base "~0.scm")))
           (equal? (path-extension file) ".scm"))))

(def (publish! name output-dir phase-dir)
  (let* ((rel (string-append "std/" name))
         (dir (path-directory (path-expand rel output-dir)))
         (to (path-directory (path-expand rel phase-dir)))
         (base (path-strip-directory rel)))
    (create-directory* to)
    (for-each
      (lambda (file)
        (when (phase-file? file base)
          (let (dst (path-expand file to))
            (when (file-exists? dst) (delete-file dst))
            (copy-file (path-expand file dir) dst))))
      (directory-files dir))))

(def (main order-file output-dir phase-dir)
  (build! (call-with-input-file order-file (lambda (port) (read-all port read-line)))
          output-dir phase-dir))

;; Some modules run code of others while they expand, which needs the macros of Gambit, as
;; in std/build.ss.
(def (load-gambit-macros!)
  (eval `(begin-foreign (include ,(path-expand "~~lib/_gambit#.scm")))))

(def (build! names output-dir phase-dir)
  (load-gambit-macros!)
  (let* ((output-dir (path-normalize output-dir))
         (phase-dir (path-normalize phase-dir))
         (failed []))
    (set-load-path! (cons phase-dir (filter (lambda (p) (not (member p [output-dir phase-dir])))
                                            (load-path))))
    (for-each
      (lambda (name)
        (with-catch
         (lambda (e)
           (set! failed (cons name failed))
           (displayln "FAIL " name)
           (display-exception e (current-output-port)))
         (lambda ()
           (compile-module (module-file name)
                           [target: 'js output-dir: output-dir invoke-gsc: #f keep-scm: #t
                            optimize: #t generate-ssxi: #t])
           (publish! name output-dir phase-dir)
           (displayln "ok " name)))
        (force-output))
      names)
    (let (unexpected (filter (lambda (name) (not (member name c-only))) failed))
      (displayln "std for js: " (- (length names) (length failed)) " of " (length names)
                 " modules; failed: " (reverse failed))
      ;; one failure makes the modules that import it fail too: the first is the one to fix
      (exit (if (null? unexpected) 0 1)))))
