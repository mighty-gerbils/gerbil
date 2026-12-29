;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; def-C-header in a build: finding dependencies, compiling, and building again. It needs a C compiler.
(import (only-in :gerbil/expander current-compilation-target current-expander-postpone-bodies? import-module
                 module-context-export module-export-name module-export-phi)
        (only-in :gerbil/compiler/driver compile-dependency-graph)
        (only-in :std/misc/process run-process)
        :std/io/tempfile
        :std/test)
(export build-test)

(def build-test
  (test-suite ":std/C in a build"
    (test-case "the same interface when only dependencies are looked for"
      (call-with-module "only: (value doubled pair)"
        (lambda (directory)
          (def path (path-expand "own.ss" directory))
          (def (graph) (compile-dependency-graph [path]))
          (def (interface)
            (list-sort (lambda (a b) (string<? (object->string a) (object->string b)))
                       ;; a hidden name has a mark, which is new each time
                       (filter (lambda (x) (symbol? (car x)))
                               (map (lambda (x) (cons (module-export-name x) (module-export-phi x)))
                                    (module-context-export (import-module path #t #f))))))
          (def (postponed f)
            (parameterize ((current-expander-postpone-bodies? #t)) (f)))
          (parameterize ((current-compilation-target 'C))
            (let (names (map car (interface)))
              (for-each (lambda (name) (check (memq name names) ? values))
                        '(value doubled make-pair pair-a pair-a-set! pair-b)))
            (check (postponed interface) => (interface))
            (check (postponed graph) => (graph))))))
    (test-case "a name that isn't in the header"
      (call-with-module "only: (value absent)"
        (lambda (directory)
          (let (output (build directory "\"own\""))
            (check output ? (cut string-contains <> "doesn't have absent"))
            (check (file-exists? (path-expand "lib/own.ssi" directory)) => #f)))))
    (test-case "an edited header that another one includes"
      (check-edited "(def-C-header \"own.h\" only: (value doubled))"))
    (test-case "an edited header of an import"
      (check-edited "(import (c \"own.h\" only: (value doubled)))"))
    (test-case "an edited header, and another build in the same process"
      (for-each check-edited-in-process '(#f #t module)))
    (test-case "a header that is gone, and another build in the same process"
      (call-with-module "only: (value doubled)"
        (lambda (directory)
          (let (output (gxi directory "(import :std/make)" (make-it directory #f)
                            (string-append "(delete-file " (object->string (path-expand "part.h" directory)) ")")
                            (make-it directory #f)))
            (check output ? (cut string-contains <> "the header can't be read"))))))))

(def (check-edited form)
  (call-with-module "only: (value doubled)"
    (lambda (directory)
      (def spec "\"own\"")
      (write-file directory "own.ss" (string-append "(import :std/C/import)\n(export #t)\n" form "\n(def (run) (value))\n"))
      (def (compiled)
        (file-info-last-modification-time (file-info (path-expand "lib/own.ssi" directory))))
      (build directory spec)
      (check (built-value directory) => "7")
      (let (before (time->seconds (compiled)))
        (build directory spec)
        (check (time->seconds (compiled)) => before))
      (thread-sleep! 1.1)
      (write-header directory 8)
      (build directory spec)
      (check (built-value directory) => "8"))))

;; A process that has the module in memory reads it again, or stops with an error. It never uses the old one.
(def (check-edited-in-process policy)
  (call-with-module "only: (value doubled)"
    (lambda (directory)
      (let (output (gxi directory "(import :std/make)" (make-it directory policy) next-second
                        (string-append "(call-with-output-file " (object->string (path-expand "part.h" directory))
                                       " (lambda (port) (display \"#define PART 8\\n\" port)))")
                        (make-it directory policy)))
        (check (if (string-contains output "source changed since expansion") "8" (built-value directory)) => "8")))))

;; Some file systems have the times of files in whole seconds, and the edit has to be later than the build
(def next-second "(thread-sleep! 1.1)")

;; the code of a build
(def (make-it directory policy)
  (string-append "(make '(\"own\") srcdir: " (object->string directory)
                 " libdir: " (object->string (path-expand "lib" directory))
                 " processes: #f dependency-processes: '" (object->string policy) ")"))

;; own.ss uses own.h, and what `value` returns is in part.h, which own.h includes
(def (call-with-module names f)
  (call-with-temporary-directory "gerbil-c-build-"
    (lambda (directory)
      (write-header directory 7)
      (write-file directory "own.h" #<<END
#include "part.h"
static inline int value(void) { return PART; }
static inline int doubled(int x) { return 2 * x; }
struct pair { int a, b; };

END
      )
      (write-file directory "own.ss"
        (string-append "(import :std/C/import)\n(export #t)\n(def-C-header \"own.h\" " names ")\n(def (run) (value))\n"))
      (f directory))))

(def (write-header directory n)
  (write-file directory "part.h" (string-append "#define PART " (number->string n) "\n")))

(def (write-file directory name text)
  (call-with-output-file (path-expand name directory) (cut write-string text <>)))

;; Each in a process of its own, as for a user: nothing is left in memory from the last build.
(def (build directory spec)
  (gxi directory "(import :std/make)"
       (string-append "(make '(" spec ") srcdir: " (object->string directory)
                      " libdir: " (object->string (path-expand "lib" directory)) ")")))

(def (built-value directory)
  (gxi directory "(import :own)" "(display (run))"))

(def (gxi directory . expressions)
  (run-process ["env" (string-append "GERBIL_LOADPATH=" (string-join [(path-expand "lib" directory) (path-expand "lib" (gerbil-path)) (load-path) ...] ":"))
                (path-expand "~~bin/gxi")
                (foldr (lambda (e r) ["-e" e . r]) [] expressions) ...]
               stderr-redirection: #t check-status: void))
