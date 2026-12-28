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
            (check (built-value directory) ? (lambda (output) (not (string-contains output "7"))))))))
    (test-case "an edited header, listed in the build"
      (check-edited "(gxc: \"own\" (extra-inputs: (\"own.h\" \"part.h\")))"))))

(def (check-edited spec)
  (call-with-module "only: (value doubled)"
    (lambda (directory)
      (def (compiled)
        (file-info-last-modification-time (file-info (path-expand "lib/own.ssi" directory))))
      (build directory spec)
      (check (built-value directory) => "7")
      (let (before (time->seconds (compiled)))
        (build directory spec)
        (check (time->seconds (compiled)) => before))
      (write-header directory 8)
      (build directory spec)
      (check (built-value directory) => "8"))))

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
        (string-append "(import :std/C/import)\n(export #t)\n(def-C-header \"own.h\" " names ")\n"))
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
  (gxi directory "(import :own)" "(display (value))"))

(def (gxi directory . expressions)
  (run-process ["env" (string-append "GERBIL_LOADPATH=" (string-join [(path-expand "lib" directory) (load-path) ...] ":"))
                (path-expand "~~bin/gxi")
                (foldr (lambda (e r) ["-e" e . r]) [] expressions) ...]
               stderr-redirection: #t check-status: void))
