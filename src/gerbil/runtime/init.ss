;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil runtime init
prelude: "../core"
package: gerbil/runtime
namespace: #f

(export #t)
(import "gambit" "system" "util" "loader" "control" "mop" "mop-system-classes" "error" "interface" "hash" "thread" "readtable" "repl")

(def __runtime-initialized #f)

(def (__interrupt-handler)
  (when __DEBUG
    (newline (current-error-port))
    (display "--- continuation backtrace:" (current-error-port))
    (newline (current-error-port))
    (let (stack-trace-head
          (or (string->number (getenv "GERBIL_DEBUG_STACKTRACE" "10"))
              10))
      (continuation-capture
       (lambda (cont)
         (display-continuation-backtrace cont (current-error-port) 1 1 0 stack-trace-head)))))
  (##default-user-interrupt-handler))

;; the separator in GERBIL_LOADPATH, as in PATH; on Windows : is part of a path
(def __path-list-separator
  (cond-expand
    ((or windows mingw64 mingw32) #\;)
    (else #\:)))

(def (gerbil-runtime-init! builtin-modules)
  (unless __runtime-initialized
    ;; set this to true, we want those stack traces in our programs
    (dump-stack-trace? #t)
    ;; initialize the load path
    (let* ((home (gerbil-home))
           (libdir (path-expand "lib" home))
           (userpath
            (path-expand "lib" (gerbil-path)))
           (loadpath
            (if (getenv "GERBIL_BUILD_PREFIX" #f)
              [libdir]
              [userpath libdir]))
           (loadpath
            (cond
             ((getenv "GERBIL_LOADPATH" #f)
              => (lambda (envvar)
                   (append
                    (filter (lambda (x) (not (string-empty? x)))
                            (string-split envvar __path-list-separator))
                    loadpath)))
             (else loadpath))))
      (set-load-path! loadpath))

    ;; initialize the module registry
    (for-each
      (lambda (mod)
        (hash-put! __modules mod 'builtin)
        (hash-put! __modules (string-append mod "~0") 'builtin))
      builtin-modules)

    ;; set the interrupt-handler
    (current-user-interrupt-handler __interrupt-handler)

    ;; set the readtable
    (current-readtable __*readtable*)

    ;; randomize the default random source
    (random-source-randomize! default-random-source)
    ;; all done
    (set! __runtime-initialized #t)))
