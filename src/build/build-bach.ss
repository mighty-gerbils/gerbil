;;; -*- Gerbil -*-
;;; © vyzo
;;; script to build "BACH", the universal gerbil binary
(import :gerbil/compiler)

(def build-home
  (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))

(def default-gerbil-gsc
  (path-expand "bin/gsc" build-home))

(def (gerbil-gsc)
  (getenv "GERBIL_GSC" default-gerbil-gsc))

(def (gerbil-gcc)
  (getenv "GERBIL_GCC"
    (cond-expand
      (visualc "cl")
      (else "gcc"))))

(def gerbil-bindir
  (path-expand "bin" build-home))
(def gerbil-libdir
  (path-expand "lib" build-home))

(def gambit-libdir
  (path-expand "lib" (getenv "GERBIL_PREFIX")))

(cond-expand
 ((or freebsd netbsd)
  (def default-ld-options ["-lutil" "-lm" "-lpthread"]))
 (visualc
  (def default-ld-options ["Kernel32.Lib" "User32.Lib" "Gdi32.Lib" "WS2_32.Lib" "/subsystem:console" "/entry:WinMainCRTStartup"]))
 (else
  (def default-ld-options ["-ldl" "-lm"])))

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

(def (link-output-options output-bin)
  (cond-expand
    (visualc [(string-append "/Fe" output-bin)])
    (else ["-o" output-bin])))

(def (link-with-libgambit-options)
  (cond-expand
    (visualc ["/link" (string-append "/LIBPATH:" "\"" gerbil-libdir "\"") "libgambit.lib"])
    (else ["-L" gerbil-libdir "-lgambit"])))

(def compiler-debug-option
  (cond-expand
    (visualc "/Zi")
    (else "-g")))

(def builtin-modules
  '(;; :gerbil/runtime
    "gerbil/runtime/gambit"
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
    "gerbil/runtime"
    ;; :gerbil/expander
    "gerbil/expander/common"
    "gerbil/expander/stx"
    "gerbil/expander/core"
    "gerbil/expander/top"
    "gerbil/expander/module"
    "gerbil/expander/compile"
    "gerbil/expander/root"
    "gerbil/expander/stxcase"
    "gerbil/expander/init"
    "gerbil/expander"
    ;; :gerbil/compiler
    "gerbil/compiler/base"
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

(def bach-main
  "gerbil/main")

(def (invoke program args)
  (let* ((proc (open-process [path: program arguments: args
                                    stdout-redirection: #f
                                    stderr-redirection: #f]))
         (status (process-status proc)))
    (close-port proc)
    (unless (zero? status)
      (error "process exited abnormally" program status))))

(def (bach-build-cores)
  (let (n (string->number (getenv "GERBIL_BUILD_CORES" "1")))
    (if (and (integer? n) (> n 0)) n 1)))

(def (simple-shell-flags? str)
  (let (len (string-length str))
    (let loop ((i 0))
      (if (< i len)
        (let (c (string-ref str i))
          (if (or (eqv? c #\") (eqv? c #\') (eqv? c #\$) (eqv? c #\`) (eqv? c #\\))
            #f
            (loop (+ i 1))))
        #t))))

(def (split-simple-flags str)
  (and (string? str)
       (simple-shell-flags? str)
       (let ((len (string-length str)))
         (let loop ((i 0) (start #f) (acc []))
           (cond
            ((= i len)
             (reverse (if start (cons (substring str start i) acc) acc)))
            ((let (c (string-ref str i))
               (or (eqv? c #\space) (eqv? c #\tab) (eqv? c #\newline) (eqv? c #\return)))
             (loop (+ i 1) #f
                   (if start (cons (substring str start i) acc) acc)))
            (else
             (loop (+ i 1) (or start i) acc)))))))

(def (query-gambuild-var gambuild var)
  (let* ((proc (open-process [path: gambuild arguments: [var]
                                    stdout-redirection: #t
                                    stderr-redirection: #f]))
         (out (read-line proc #f))
         (status (process-status proc)))
    (close-port proc)
    (and (zero? status) (string? out) out)))

;; Query gambuild-C once for direct C -> .o compilation flags (inheriting
;; CORCXXFLAGS_GAMBUILD from the environment). Returns (cc base-flags) or #f
;; to fall back cleanly to `gsc -obj`.
(def (bach-obj-config gsc)
  (cond-expand
    (visualc #f)
    (else
     (let* ((gsc-abs (path-expand gsc))
            (default-abs (path-expand default-gerbil-gsc))
            (gambuild (path-expand "bin/gambuild-C" build-home))
            (incdir (path-expand "include" build-home)))
       (and (equal? gsc-abs default-abs)
            (file-exists? gambuild)
            (file-exists? (path-expand "gambit.h" incdir))
            (let* ((cc-parts (split-simple-flags (query-gambuild-var gambuild "C_COMPILER")))
                   (opt-parts (split-simple-flags (query-gambuild-var gambuild "FLAGS_OPT")))
                   (obj-parts (split-simple-flags (query-gambuild-var gambuild "FLAGS_OBJ")))
                   (def-parts (split-simple-flags (query-gambuild-var gambuild "DEFS_OBJ"))))
              (and cc-parts (= (length cc-parts) 1)
                   opt-parts obj-parts def-parts
                   [(car cc-parts)
                    (append opt-parts obj-parts def-parts
                            [(string-append "-I" incdir)])])))))))

;; Scan only the #ifdef ___LINKER_INFO header block of a gsc-generated .c file
;; for cc-options meta-info; returns flag list or #f to fall back to `gsc -obj`.
(def (extract-c-meta-cc-options c-path)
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
                 (else (loop acc)))))))))))

(def (compile-bach-object gsc obj-cfg obj-cc-flags obj-opts path-c)
  (let (meta-flags (and obj-cfg (extract-c-meta-cc-options path-c)))
    (if (and obj-cfg meta-flags)
      (let ((cc (car obj-cfg))
            (base-flags (cadr obj-cfg))
            (path-o (replace-extension-with-object path-c)))
        (invoke cc
                [base-flags ... "-c" "-o" path-o
                 obj-cc-flags ... meta-flags ... path-c]))
      (invoke gsc ["-obj" obj-opts ... path-c]))))

;; Persistent gsc -i worker loop: resets Gambit compiler state around every
;; compile-file-to-target call and reports (bach-result seq status diag).
(def bach-worker-loop-expr
  (string-append
   "(let ((proto-in (current-input-port))"
   "      (proto-out (current-output-port))"
   "      (saved-cte ##interaction-cte)"
   "      (saved-features (##cond-expand-features))"
   "      (saved-rt (##readtable-copy (current-readtable)))"
   "      (saved-dir (current-directory)))"
   "  (let loop ()"
   "    (let ((req (read proto-in)))"
   "      (if (pair? req)"
   "        (let* ((seq (car req))"
   "               (modf (cadr req))"
   "               (out-c (caddr req))"
   "               (diag-port (open-output-string))"
   "               (status"
   "                (dynamic-wind"
   "                  (lambda () #f)"
   "                  (lambda ()"
   "                    (set! ##interaction-cte saved-cte)"
   "                    (##cond-expand-features saved-features)"
   "                    (current-readtable (##readtable-copy saved-rt))"
   "                    (current-directory saved-dir)"
   "                    (with-exception-catcher"
   "                      (lambda (exn)"
   "                        (display-exception exn diag-port)"
   "                        (quote err))"
   "                      (lambda ()"
   "                        (parameterize ((current-output-port diag-port))"
   "                          (if (compile-file-to-target modf output: out-c options: (quote (track-scheme)))"
   "                            (quote ok)"
   "                            (quote err))))))"
   "                  (lambda ()"
   "                    (set! ##interaction-cte saved-cte)"
   "                    (##cond-expand-features saved-features)"
   "                    (current-readtable (##readtable-copy saved-rt))"
   "                    (current-directory saved-dir)))))"
   "          (write (list (quote bach-result) seq status (get-output-string diag-port)) proto-out)"
   "          (newline proto-out)"
   "          (force-output proto-out)"
   "          (if (eq? status (quote ok))"
   "            (loop)"
   "            (exit 1)))))))"))

;; Compile LPT-ordered bach .scm modules to .c (via persistent gsc -i workers)
;; and immediately to .o (via direct cc), stopping dispatch on first error and
;; always reaping every worker process cleanly.
(def (parallel-compile-bach gsc gsc-gx-macros obj-cfg obj-cc-flags obj-opts queue)
  (let* ((max-workers (min (bach-build-cores) (length queue)))
         (mu (make-mutex 'bach-queue))
         (pending queue)
         (next-seq 0)
         (first-error #f))
    (def (pop-next!)
      (mutex-lock! mu)
      (let (item (if (or first-error (null? pending))
                   #f
                   (let (hd (car pending))
                     (set! pending (cdr pending))
                     (set! next-seq (+ next-seq 1))
                     (cons next-seq hd))))
        (mutex-unlock! mu)
        item))
    (def (record-error! err)
      (mutex-lock! mu)
      (unless first-error
        (set! first-error err))
      (mutex-unlock! mu))
    (def (run-worker)
      (let (proc (open-process
                  [path: gsc
                   arguments: ["-i" gsc-gx-macros ... "-e" bach-worker-loop-expr]
                   stdin-redirection: #t
                   stdout-redirection: #t
                   stderr-redirection: #f]))
        (dynamic-wind
          (lambda () #f)
          (lambda ()
            (let loop ()
              (let (job (pop-next!))
                (when job
                  (let* ((seq (car job))
                         (path-scm (cdr job))
                         (path-c (replace-extension-with-c path-scm)))
                    (write (list seq path-scm path-c) proc)
                    (newline proc)
                    (force-output proc)
                    (let (reply
                          (let read-loop ()
                            (let (line (read-line proc))
                              (cond
                               ((eof-object? line) line)
                               ((and (>= (string-length line) 13)
                                     (string=? (substring line 0 13) "(bach-result "))
                                (call-with-input-string line read))
                               (else
                                (mutex-lock! mu)
                                (display line (current-error-port))
                                (newline (current-error-port))
                                (force-output (current-error-port))
                                (mutex-unlock! mu)
                                (read-loop))))))
                      (if (and (pair? reply)
                               (eq? (car reply) 'bach-result)
                               (eqv? (cadr reply) seq))
                        (let ((status (caddr reply))
                              (diag (cadddr reply)))
                          (when (and (string? diag) (> (string-length diag) 0))
                            (mutex-lock! mu)
                            (display diag (current-error-port))
                            (force-output (current-error-port))
                            (mutex-unlock! mu))
                          (if (eq? status 'ok)
                            (let (cc-err (with-catch
                                          (lambda (exn) exn)
                                          (lambda ()
                                            (compile-bach-object gsc obj-cfg obj-cc-flags obj-opts path-c)
                                            #f)))
                              (if cc-err
                                (record-error! cc-err)
                                (loop)))
                            (record-error! (list "Compilation error; gsc failed" path-scm))))
                        (record-error! (list "Compilation error; unexpected gsc worker reply" path-scm reply)))))))))
          (lambda ()
            (close-output-port proc)
            (let (status (process-status proc))
              (close-input-port proc)
              (when (and (not (zero? status)) (not first-error))
                (record-error! (list "Compilation error; gsc worker exited nonzero" status))))))))
    (when (> max-workers 0)
      (let (threads
            (let loop ((i 0) (acc []))
              (if (= i max-workers)
                acc
                (let (th (make-thread run-worker (list 'bach-worker i)))
                  (thread-start! th)
                  (loop (+ i 1) (cons th acc))))))
        (for-each thread-join! threads)
        (when first-error
          (if (pair? first-error)
            (apply error first-error)
            (raise first-error)))))))

(def (static-file-name mod)
  (path-expand (string-append (string-join (string-split mod #\/) "__") ".scm")
               (path-expand "static" gerbil-libdir)))

(def (replace-extension path ext)
  (string-append (path-strip-extension path) ext))

(def (replace-extension-with-c path)
  (replace-extension path ".c"))

(def (replace-extension-with-object path)
  (replace-extension path compiler-obj-suffix))

;; first compile the module
(displayln "... compile " bach-main)
(compile-module (string-append bach-main ".ss")
                [output-dir: gerbil-libdir
                 optimize: (not (getenv "GERBIL_BUILD_NOOPT" #f))
                 generate-ssxi: #f
                 invoke-gsc: #f static: #t])

;; and then compile the binary
(let* ((builtin-modules-scm (map static-file-name builtin-modules))
       (builtin-modules-c (map replace-extension-with-c builtin-modules-scm))
       (builtin-modules-o (map replace-extension-with-object builtin-modules-scm))
       (bach-main-scm (static-file-name bach-main))
       (bach-main-c (replace-extension-with-c bach-main-scm))
       (bach-main-o (replace-extension-with-object bach-main-scm))
       (bach-link-c (path-expand "gerbil-link.c" gerbil-libdir))
       (bach-link-o (replace-extension bach-link-c compiler-obj-suffix))
       (gambit-sharp (path-expand "_gambit#.scm" gerbil-libdir))
       (include-gambit-sharp (include-source gambit-sharp))
       (gsc-gx-macros
        (if (gerbil-runtime-smp?)
          ["-e" "(define-cond-expand-feature|enable-smp|)"
           "-e" include-gambit-sharp]
          ["-e" include-gambit-sharp]))
       (output-bin
        (path-expand "gerbil" gerbil-bindir))
       (gerbil-shared?
        (member "--enable-shared" (string-split (configure-command-string) #\')))
       (rpath-options
        (if gerbil-shared?
          [(string-append (cond-expand (darwin "-Wl,-rpath,") (else "-Wl,-rpath="))
		                  gambit-libdir)]
          [])))
  (let* ((debug? (getenv "GERBIL_BUILD_DEBUG" #f))
         (obj-opts (if debug? ["-cc-options" compiler-debug-option] []))
         (obj-cc-flags (if debug? [compiler-debug-option] []))
         (gsc (gerbil-gsc))
         (obj-cfg (bach-obj-config gsc))
         ;; Pipeline each module's .scm -> .c -> .o in one worker sorted largest
         ;; .scm first (LPT) to avoid the cross-phase barrier and tail stragglers;
         ;; builtin-modules-{c,o} remain in exact topological order for linking.
         (ordered-scms
          (map car
               (list-sort (lambda (a b) (> (cdr a) (cdr b)))
                          (map (lambda (path-scm)
                                 (cons path-scm
                                       (file-info-size (file-info path-scm))))
                               [builtin-modules-scm ... bach-main-scm])))))
    (displayln "... compile " output-bin " modules")
    (parallel-compile-bach gsc gsc-gx-macros obj-cfg obj-cc-flags obj-opts ordered-scms)
    (displayln "... link " output-bin)
    (invoke gsc
            ["-link" "-o" bach-link-c
             builtin-modules-c ...
             bach-main-c])
    (compile-bach-object gsc obj-cfg obj-cc-flags obj-opts bach-link-c))
  (displayln "... build " output-bin)
  (invoke (gerbil-gcc)
          [(link-output-options output-bin) ...
           rpath-options ...
           builtin-modules-o ...
           bach-main-o
           bach-link-o
           (link-with-libgambit-options) ...
           default-ld-options ...])
  ;; clean up
  (delete-file bach-main-scm)
  (delete-file bach-link-c)
  (delete-file bach-link-o)
  (for-each (lambda (ext)
              (let (path (path-expand (string-append bach-main ext) gerbil-libdir))
                (when (file-exists? path)
                  (delete-file path))))
            '(".ssi" ".scm" "~0.scm" )))
