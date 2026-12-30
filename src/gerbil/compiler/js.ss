;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Target js: where its code is, how it is found while compiling, and how gsc makes a program of it.
;;; The driver does what is the same for each target; see driver.ss.
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" hash-get hash-put!)
        "../expander"
        "base")
(export call-with-js-library js-distribution-libdir js-gsc-options link-js-program
        call-with-cleanup)

;; needed until bootstrap re-generated
(extern namespace: #f gerbil-path __find-library-module __current-load-path)

(def (native-libdir)
  (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))

(def (js-libdir)
  (path-expand "js" (native-libdir)))

;; The distribution's code for programs; js/lib.sh makes it
(def (js-distribution-libdir)
  (let (libdir (js-libdir))
    (unless (file-exists? (path-expand "static/gerbil__runtime.scm" libdir))
      (raise-compile-error "this Gerbil has no runtime for target js; configure it with --enable-targets=js"
                           libdir))
    libdir))

;;; Compiling

;; Call thunk with the library for js: the load path and the importer of the expander, for as
;; long as thunk runs and only for its thread. Code for js is in lib/js, next to that for C in
;; lib: the user's in $GERBIL_PATH, and that of :std if this Gerbil has it.
(def (call-with-js-library thunk)
  (cond-expand
    (,(compilation-target? C)
     (force js-gambit-macros)
     (parameterize ((__current-load-path (js-load-path))
                    (current-expander-module-import
                     (js-module-importer (current-expander-module-import))))
       (thunk)))
    ;; Gerbil in JavaScript only has code for js
    (else (thunk))))

;; Macros run from Scheme code in lib/js, so it needs the macros of Gambit.
(def js-gambit-macros
  (delay-atomic
   (eval-syntax `(%#begin-foreign (include ,(path-expand "~~lib/_gambit#.scm"))))))

;; The load path of the process, with each directory for js before that for C
(def (js-load-path)
  (let (dirs (parameterize ((__current-load-path #f)) (load-path)))
    (foldr (lambda (dir dirs) (if (member (car dir) dirs) dirs (add-js-library dir dirs)))
           dirs (js-library-directories))))

;; (js-directory . native-directory) ...
(def (js-library-directories)
  (append
   ;; as in gerbil-runtime-init!, a build of Gerbil doesn't see the user's
   (if (getenv "GERBIL_BUILD_PREFIX" #f)
     []
     [(cons (path-expand "lib/js" (gerbil-path)) (path-expand "lib" (gerbil-path)))])
   (if (file-exists? (path-expand "std" (js-libdir)))
     [(cons (js-libdir) (native-libdir))]
     [])))

;; Add a directory for js before the native one, or first if that isn't in the load path.
(def (add-js-library dir (dirs : List))
  (let loop ((rest dirs) (before []))
    (match rest
      ([next . rest]
       (if (equal? (path-expand next) (path-expand (cdr dir)))
         (append (reverse before) (cons* (car dir) next rest))
         (loop rest (cons next before))))
      (else (cons (car dir) dirs)))))

;; A macro that uses a module of :std gets the native one at run time, as lib/js only has its
;; interface. So the first evaluation of such a module loads the native one with what it
;; imports, as the version for js can import other modules. A module can have code for js and
;; none for C: then there is nothing to run here. That holds for this import only, and the
;; loader doesn't hear of it, as the module can get code for C later.
(def (js-module-importer import-any)
  (let (libdir (path-expand "lib/js/" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
    (if (file-exists? libdir)
      (let (libdir (path-normalize libdir))
        (lambda (path reload?)
          (let (ctx (import-any path reload?))
            (when (and (module-context? ctx) (not (hash-get js-native-modules ctx)))
              (alet (source (module-source-path ctx))
                (when (string-prefix? libdir source)
                  (hash-put! js-native-modules ctx #t)
                  (let ((e (module-context-e ctx))
                        (id (symbol->string (expander-context-id ctx))))
                    (set! (module-context-e ctx)
                      (delay-atomic
                       (begin
                         (when (__find-library-module id)
                           (load-module id))
                         (when (__find-library-module (string-append id "~0"))
                           (force e)))))))))
            ctx)))
      import-any)))

;; the modules that already load the native one
(def js-native-modules (make-hash-table-eq weak-keys: #t))

;;; Programs

;; The macros of Gambit depend on the target, such as the type of its tables. gsc evaluates
;; -e for the target it runs on, so for js they have to be in the prelude. It only takes one.
;; The user's can end in a comment.
(def (js-gsc-options (options : List) (include-gambit-sharp : :string))
  (let loop ((rest options) (result []) (prelude include-gambit-sharp))
    (match rest
      (["-prelude" (? string? user-prelude) . rest]
       (loop rest result (string-append prelude "\n" user-prelude)))
      ([option . rest]
       (loop rest (cons option result) prelude))
      (else
       (cons* "-prelude" (string-append "(##begin " prelude "\n)") (reverse result))))))

;; The first code of a program. Gambit starts a REPL in js after an error, also in a program.
;; These are its settings for a program in C, which prints the error and exits with status 70:
;; ___DEBUG_SETTINGS_INITIAL in gambit.h.
(def js-program-settings
  '(##set-debug-settings! #xfffff #x108c1))

;; Call thunk, and cleanup after it. gxc ends where an error is raised, without unwinding, so
;; unwind-protect isn't enough: after an error, this cleans up before it raises that again.
(def (call-with-cleanup thunk cleanup)
  (begin0 (with-catch (lambda (exn) (cleanup) (raise exn)) thunk)
    (cleanup)))

;; Make a program of the stub and the Scheme files of the modules that it needs, in the order
;; of their initialization. (gsc arguments) runs gsc. (compile-file scm js arguments) makes js
;; of scm with (arguments output), and returns its path, which can be another one.
(def (link-js-program output-bin stub (modules : List) (options : List) gsc compile-file)
  (def base (path-strip-extension stub))
  (def stub-js (string-append base ".js"))
  (def link-js (string-append base "_.js"))
  (def settings-scm (string-append base "_settings.scm"))
  (def settings-js (string-append base "_settings.js"))
  (def (compile-module scm)
    (let* ((module (path-strip-extension scm))
           (ref (path-strip-directory module)))
      (compile-file scm (string-append module ".js")
                    (lambda (output)
                      ["-c" "-o" output "-module-ref" ref "-linker-name" ref options ... scm]))))
  (call-with-cleanup
   (lambda ()
     (let (compiled (map compile-module modules))
       (call-with-output-file settings-scm (cut write js-program-settings <>))
       (gsc ["-link" options ... settings-scm compiled ... stub])
       (write-js-program output-bin [settings-js compiled ... stub-js] link-js)))
   (lambda ()
     (for-each (lambda (file) (when (file-exists? file) (delete-file file)))
               [stub-js link-js settings-scm settings-js]))))

;; A program is one file: Gambit's link file and its runtime, then the modules and the stub.
;; This isn't the order of gsc -exe, which puts the runtime last. There it would replace the
;; procedures that the Gerbil runtime redefines, as the last definition wins in js.
(def (write-js-program output-bin (files : List) link-js)
  (def gambit-js
    (path-expand "lib/_gambit.js" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
  (def (display-file file port)
    (let (text (call-with-input-file [path: file char-encoding: 'UTF-8] (cut read-line <> #f)))
      (unless (eof-object? text)
        (display text port)
        (newline port))))
  (def (delete-output)
    (when (file-exists? output-bin)
      (delete-file output-bin)))
  (delete-output)
  (with-catch
   ;; no half of a program
   (lambda (exn) (delete-output) (raise exn))
   (lambda ()
     (call-with-output-file [path: output-bin permissions: #o755 char-encoding: 'UTF-8 eol-encoding: 'lf]
       (lambda (port)
         (display "#!/usr/bin/env node\n" port)
         (display-file link-js port)
         (display-file gambit-js port)
         (display-runtime-names port)
         (for-each (cut display-file <> port) files))))))

;; The names of the runtime that js-sync in :std/js replaces. It has them from RTS.names, as
;; the runtime of the npm package has (js/gambit/gambit-scheme/names.sh), with all of them.
(def js-runtime-names
  '("_thread_save1" "_thread_save2" "_thread_save3" "_thread_save4" "_heartbeat_time"
    "_os_condvar_select_resume" "_function2scm" "_procedure2host" "_async_call"))

(def (display-runtime-names port)
  (display "var RTS = { names: {" port)
  (for-each
    (lambda (name)
      (for-each (cut display <> port)
                ["\n  get " name "() { return " name "; }, set " name "(v) { " name " = v; },"]))
    js-runtime-names)
  (display "\n} };\n" port))
