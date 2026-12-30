;;; -*- Gerbil -*-
;;; Compiler smoke test: compile a module at runtime, then load it; see src/gerbil/js/build.sh
package: gerbil/test/js
(export main)
(import :gerbil/runtime/init :gerbil/runtime/loader :gerbil/expander/init :gerbil/compiler)

(def (package-modules package names)
  (cons package (map (cut string-append package "/" <>) names)))

(def builtin-modules
  (append
   (package-modules "gerbil/runtime"
     '("gambit" "util" "table" "control" "system" "c3" "mop" "mop-system-classes" "error"
       "interface" "hash" "thread" "readtable" "repl" "loader" "init"))
   (package-modules "gerbil/expander"
     '("ast" "common" "stx" "index" "core" "top" "module" "compile" "root" "stxcase" "bootstrap" "init"))
   (package-modules "gerbil/compiler"
     '("base" "method" "contract" "compile" "inference" "optimize-base" "optimize-xform" "optimize-flow"
       "optimize-lift" "optimize-top" "optimize-spec" "optimize-ann" "optimize-loop"
       "optimize-predicates" "optimize-proof" "optimize-inference" "optimize-arithmetic"
       "optimize-call" "optimize" "ssxi" "js" "driver"))))

(def sample-source #<<END
package: smoke
(export #t)
(def (fact n) (if (zero? n) 1 (* n (fact (1- n)))))
(defrules my-or () ((_ a b) (let (t a) (if t t b))))
(defsyntax (count-args stx) (syntax-case stx () ((_ . xs) (stx-length #'xs))))
(defclass Counter (n))
(defmethod {bump! Counter} (lambda (self k) (set! (@ self n) (+ k (@ self n))) (@ self n)))
(def (kw a b: (b 2)) (+ a b))

END
)

;; expressions are evaluated in order, in the same top context
(def tests
  '(("(import :smoke/sample)" #!void)
    ("(fact 20)" 2432902008176640000)
    ("(let (t 5) (my-or #f t))" 5)
    ("(count-args a b c)" 3)
    ("{bump! (Counter n: 1) 41}" 42)
    ("(list (kw 1) (kw 1 b: 5))" (3 6))))

(def (run-test str want)
  (let (got (with-catch
             (lambda (e) ['RAISED (with-output-to-string (cut display-exception e))])
             (lambda () (eval (with-input-from-string str read)))))
    (if (equal? got want)
      (begin (displayln "ok   " str) 0)
      (begin (displayln "FAIL " str) (write got) (newline) 1))))

(def (main)
  (gerbil-runtime-init! builtin-modules)
  (gerbil-load-expander!)
  (let* ((dir    (path-expand "compiler-test" (or (getenv "TMPDIR" #f) "/tmp")))
         (source (path-expand "sample.ss" dir))
         (outdir (path-expand "lib" dir)))
    (create-directory* dir)
    (call-with-output-file source (cut display sample-source <>))
    (compile-module source [target: 'js output-dir: outdir])
    ;; the test must load the compiled module, not its source
    (delete-file source)
    (add-load-path! outdir)
    (displayln "COMPILER FAILS " (apply + (map (cut apply run-test <>) tests)))))
