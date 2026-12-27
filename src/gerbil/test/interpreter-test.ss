;;; Run through the installed BACH hooks even when gxtest compiles this suite.
(import :gerbil/expander :gerbil/compiler/compile
        :std/test :std/io/tempfile (only-in :std/misc/process run-process))
(export interpreter-test)

(def interpreter-test
  (test-suite "source interpretation"
    (test-case "dotted extensions in a module entered at the REPL"
      (check
       (run-process
        ["gxi" "-e" "(import :gerbil/base)"
         "-e" "(module example (export lookup) (def (lookup (h : HashTable)) (h.get 'x)))"
         "-e" "(import example)"
         "-e" "(let (h (make-hash-table)) (hash-put! h 'x 42) (display (lookup h)))"])
       => "42"))

    (test-case "template imports keep their accumulated phase and initialization order"
      (def (context id . imports)
        (let (ctx (make-module-context id #f #f #f))
          (set! (module-context-import ctx) imports)
          ctx))
      (def (edge ctx (phi 0)) (make-import-set ctx phi []))
      (def (select ctx phi)
        (make-module-import (make-module-export ctx 'value 0 'value #f) 'value phi #f))
      (def (check-loads imports ids)
        (let (deps (fold-runtime-imports
                    (lambda (ctx r) (cons (expander-context-id ctx) r))
                    [] (apply context 'root imports)))
          (check (reverse deps) => ids))
        (check (gxc#generate-runtime-loader-import% #f (cons '%#import imports))
               => (cons 'begin (map (lambda (id) ['load-module (symbol->string id)]) ids))))
      (def x (context 'x))
      (def y (context 'y))
      ;; Both paths reach the same selective import at +1. Only x is at zero.
      (def shared (context 'shared (select x -1) (select y 0)))
      (def direct (edge (context 'direct (edge shared)) 1))
      (def shifted (edge (context 'shifted (edge shared -1)) 2))
      (check-loads [direct shifted] '(x))
      (check-loads [shifted direct] '(x))
      ;; Each phase has its own visit. Visiting at +2 must not mask +1.
      (check-loads [(edge shared 2) (edge shared 1)] '(x))
      ;; Reverse the outer fold only after determining which visit is first.
      (let* ((s (context 's (edge x -1)))
             (b (context 'b (edge (context 'd (edge s)))
                            (edge (context 'g (edge y -1)))
                            (edge (context 'e (edge s))))))
        (check-loads [(edge (context 'a (edge b)) 1)] '(x y))))

    (test-case "a syntax import of a large library"
      ;; Without a record of the visited modules this takes many minutes.
      (check
       (run-process
        ["gxi" "-e" "(import (for-syntax :std/encoding/json))"
         "-e" "(defsyntax (encoded stx) (json->string (list 1 2 3)))"
         "-e" "(display (encoded))"])
       => "[1,2,3]"))

    (test-case "reloading an extension provider replaces the old context"
      (call-with-temporary-directory "reload"
        (lambda (dir)
          (def path (path-expand "provider.ss" dir))
          (call-with-output-file path
            (lambda (out)
              (display "package: test\n(import :gerbil/base)\n(export #t)\n" out)
              (write '(definterface-extension-method HashTable (answer self) 42) out)))
          (check
           (run-process
            ["gxi" "-e" "(import :gerbil/base :gerbil/expander)"
             "-e" (object->string
                   `(begin (import-module ,path #t #t) (import-module ,path #t #t) (void)))
             "-e" "(def (lookup (h : HashTable)) (h.answer))"
             "-e" "(display (lookup (make-hash-table)))"])
           => "42"))))

    (test-case "read-syntax and expansion use the same AST"
      (run-process
       ["gxi" "-e" "(import :gerbil/expander)"
        "-e" (object->string
              '(let* ((form (read-syntax (open-input-string "(+ 1 2)")))
                      (mark (make-expander-mark #f (current-expander-context) 0 form)))
                 (unless (and (AST? form)
                              (source-location? (AST-source form))
                              (pair? (syntax-e (stx-apply-mark form mark)))
                              (equal? (syntax->datum form) '(+ 1 2))
                              (= (eval-syntax form) 3))
                   (error "bad syntax object" form))))]))

    (test-case "script and eval-syntax enforce declared component contracts"
      (call-with-temporary-directory "interpret"
        (lambda (dir)
          (def script (path-expand "check.ss" dir))
          (def probe
            '(let ((xs (list "ok") : (List :string))
                   (v (vector "ok") : (Vector :string))
                   (b (box "ok") : (Box :string)))
               (def (reject thunk)
                 (unless (with-catch contract-violation-error?
                           (lambda () (thunk) #f))
                   (error "expected contract violation")))
               (def (reread (v : volatile: (Vector :string)) mutate)
                 (mutate)
                 (vector-ref v 0))
               (let (raw (vector "ok"))
                 (reject (lambda () (reread raw (lambda () (vector-set! raw 0 42))))))
               (reject (lambda () (set-car! xs 42)))
               (reject (lambda () (vector-set! v 0 42)))
               (let (alias b)
                 (reject (lambda () (set-box! alias 42))))
               (unless (equal? [(car xs) (vector-ref v 0) (unbox b)] '("ok" "ok" "ok"))
                 (error "a rejected write changed the receiver"))
               (set-box! b "new")
               (unless (equal? (unbox b) "new") (error "valid write failed"))
               (let (set-box! (lambda (b x) x))
                 (unless (= (set-box! b 42) 42) (error "shadowed operation")))))
          (call-with-output-file script
            (lambda (port)
              (for-each (lambda (form) (write form port) (newline port))
                ['(import :gerbil/expander
                          (only-in :gerbil/runtime/error contract-violation-error?))
                 probe
                 `(eval-syntax ',probe)])))
          (run-process ["gxi" script]))))

    (test-case "result and component checks resolve in gerbil/core, not the module's prelude"
      ;; The prelude binds neither lambda nor :, which the checks are built from.
      (call-with-temporary-directory "prelude"
        (lambda (dir)
          (def (write-module name forms)
            (call-with-output-file (path-expand name dir)
              (lambda (port)
                (for-each (lambda (form) (write form port) (newline port)) forms))))
          (write-module "lang.ss"
            '((import (only-in :gerbil/runtime/error contract-violation-error?))
              (export def %%app %%ref %%begin-module displayln vector defint defref rejects)
              (defrules defint () ((_ name value) (def (name) => :fixnum value)))
              (defrules defref ()
                ((_ name) (def (name (v : volatile: (Vector :string))) (vector-ref v 0))))
              (defrules rejects ()
                ((_ expr) (with-catch contract-violation-error? (lambda () expr #f))))))
          (write-module "mod.ss"
            '(prelude: "lang"
              (defint one 1)
              (defint bad "one")
              (defref first)
              (displayln (one) (first (vector "ok")) (rejects (bad)) (rejects (first (vector 42))))))
          (check
           (run-process
            ["gxi" "-e" "(import :gerbil/expander)"
             "-e" (object->string `(import-module ,(path-expand "mod.ss" dir) #t #t))])
           => "1ok#t#t\n"))))

    (test-case "interpreted nominal returns check the value once"
      (run-process
       ["gxi" "-e" "(import :gerbil/base :gerbil/expander)"
        "-e" "(def {T} (erased (x : T)) => T 42)"
        "-e" "(def (concrete (x : :string)) => :string (erased x))"
        "-e" (object->string
              '(let ()
                 (def calls 0)
                 (def (label x) => :string (set! calls (1+ calls)) x)
                 (def (choose (flag : :boolean) x) => :string
                   (if flag (label x) (let (y x) y)))
                 (def (asserted x) => (:- :string) x)
                 (def (refined x) => (:~ integer? :- :string) x)
                 (def (ignored x) => :void x)
                 (def (reject thunk)
                   (unless (with-catch contract-violation-error? (lambda () (thunk) #f))
                     (error "expected result contract violation")))
                 (unless (equal? (choose #t "ok") "ok") (error "valid return"))
                 (reject (lambda () (label 42)))
                 (reject (lambda () (choose #f 42)))
                 (reject (lambda () (concrete "ok")))
                 (reject (lambda () (refined "bad")))
                 (reject (lambda () (eval-syntax '(let () (def (f x) => :string x) (f 42)))))
                 (unless (and (= calls 2) (= (asserted 42) 42)
                              (= (refined 42) 42) (= (ignored 42) 42))
                   (error "result evaluated twice or assertion checked"))))]))

    (test-case "result checks preserve direct and mutual tail recursion"
      (call-with-temporary-directory "tail"
        (lambda (dir)
          (call-with-output-file (path-expand "loops.ss" dir)
            (lambda (port)
              (for-each (lambda (form) (write form port) (newline port))
                '((export test)
                  (import (only-in :gerbil/runtime/error contract-violation-error?))
                  (def (depth)
                    (continuation-capture
                     (lambda (k)
                       (let loop ((k k) (n 0))
                         (if k (loop (##continuation-next k) (1+ n)) n)))))
                  (def (count-down (n : :fixnum)) => :fixnum
                    (if (zero? n) (depth) (count-down (1- n))))
                  (def (invalid (n : :fixnum)) => :string n)
                  (def (left n) => :fixnum
                    (if (zero? n) (depth) (let (next (1- n)) (right next))))
                  (def (right n) => :fixnum (left (1- n)))
                  (def (test)
                    ;; Direct calls can bypass the public entry. Both paths
                    ;; must reject the result at the implementation.
                    (unless (and (try (invalid 42) #f (catch (e) (contract-violation-error? e)))
                                 (try (apply invalid [42]) #f (catch (e) (contract-violation-error? e))))
                      (error "missing result check"))
                    (for-each (lambda (f)
                                (unless (= (f 2) (f 1000))
                                  (error "return checks grew the continuation")))
                              [count-down left]))))))
          (run-process ["gxi" "-e" (object->string `(add-load-path! ,dir))
                        "-e" "(import :loops)" "-e" "(test)"]))))

    (test-case "values forms bind rest formals"
      (check (run-process
              ["gxi" "-e"
               (object->string
                '(write
                  [(let-values (((a . b) (values 1 2 3)) ((c . d) 4)) [a b c d])
                   (let-values (((a b . c) (values 1 2)) ((_ . e) (values 5 6))) [a b c e])
                   (letrec-values (((a . b) (values 1 2 3))) [a b])
                   (letrec*-values (((a . b) (values 1 2 3)) ((c) (length b))) [a b c])]))])
             => "((1 (2 3) 4 ()) (1 2 () (6)) (1 (2 3)) (1 (2 3) 2))")
      (check (run-process
              ["gxi" "-e"
               (object->string
                '(display (with-catch error-message
                            (lambda () (let-values (((a b . c) (values 1))) c)))))])
             => "Too few values for context"))

    (test-case "source module honors a user-defined operation with a nonleading receiver"
      (call-with-temporary-directory "interpret"
        (lambda (dir)
          (call-with-output-file (path-expand "example.ss" dir)
            (lambda (port)
              (for-each (lambda (form) (write form port) (newline port))
                '((export test)
                  (import (only-in :gerbil/runtime/error contract-violation-error?))
                  (def (replace! x p) (set-cdr! p x))
                  (deftype (Entry K V) runtime: :pair predicate: (pair-of? K V)
                    accessor: (cdr Entry => V)
                    mutator: (replace! V Entry))
                  (def (entry p) => (Entry :symbol :fixnum) p)
                  (def (test)
                    (def count 0)
                    (def (once x) (set! count (+ count 1)) x)
                    (def p (cons 'a 1))
                    (unless (and (with-catch contract-violation-error?
                                   (lambda () (replace! (once 'bad) (entry (once p))) #f))
                                 (= count 2) (= (cdr p) 1))
                      (error "invalid component write" p count)))))))
          (run-process ["gxi" "-e" (object->string `(add-load-path! ,dir))
                        "-e" "(import :example)" "-e" "(test)"]))))

    (test-case "definitions with types and an empty begin work at a nested prompt"
      ;; the typed definition ends in an empty begin when it is expanded
      (def output
        (run-process ["gxi"]
          coprocess: (lambda (process)
                       (for-each (lambda (form) (write form process) (newline process))
                         '((car 1)
                           (def (f (x : :fixnum)) (fx1+ x))
                           (begin)
                           (display (list 'result (f 41)))))
                       (close-output-port process)
                       (read-line process #f))
          stderr-redirection: #t
          check-status: #f))
      ;; the first error opens the nested prompt
      (check (and (string-contains output "1> ") #t) => #t)
      (check (string-contains output "Ill-formed") => #f)
      (check (and (string-contains output "(result 42)") #t) => #t))

    (test-case "a string import without an extension finds .scm like a library path"
      (call-with-temporary-directory "string-import"
        (lambda (dir)
          (def (write-module! name forms)
            (call-with-output-file (path-expand name dir)
              (lambda (port)
                (for-each (lambda (form) (write form port) (newline port)) forms))))
          (write-module! "a.scm" '((export which) (define (which) "scm")))
          (write-module! "b.ss" '((export which) (def (which) "ss")))
          (write-module! "c.scm" '((export which) (define (which) "c.scm")))
          (write-module! "c.ss" '((export which) (def (which) "c.ss")))
          (def (run-import path)
            (run-process ["gxi" "-e" (object->string `(import ,path))
                          "-e" "(display (which))"]
                         directory: dir))
          (check (run-import "a") => "scm")
          (check (run-import "./a") => "scm")
          (check (run-import "b") => "ss")
          ;; .ss wins when both exist
          (check (run-import "c") => "c.ss"))))

    (test-case "an empty import is a no-op, as in a compiled module"
      (check (run-process ["gxi" "-e" "(import)" "-e" "(display 'ok)"]) => "ok"))))
