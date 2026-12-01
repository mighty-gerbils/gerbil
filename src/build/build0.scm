(load "build/build0-lib.scm")

(let* ((all-files (call-with-input-file ".build.stage0" read-all-as-lines))
       (debug? (and (getenv "GERBIL_DEBUG" #f) #t))
       (phi-cc-opt (cond-expand (visualc "") (else "-O0")))
       (to-compile
        (sort-by-size-desc
         (let loop ((rest all-files) (acc '()))
           (cond
            ((null? rest) acc)
            ((pure-loader-scm? (car rest)) (loop (cdr rest) acc))
            (else (loop (cdr rest) (cons (car rest) acc)))))))
       (skipped (- (length all-files) (length to-compile))))
  (displayln "... stage0 compiling " (length to-compile)
             " modules (skipped " skipped " pure loader shims)")
  (parallel-compile-stage0
   to-compile
   (lambda (modf)
     (if debug?
       (cons '(debug-source track-scheme) "-g")
       (cons '() (if (phi-scm? modf) phi-cc-opt ""))))))
