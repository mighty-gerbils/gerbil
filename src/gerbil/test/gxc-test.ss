;;; -*- Gerbil -*-
;;; © vyzo
;;; gxc compilation test
(import :std/test
        :std/io/tempfile
        (only-in :gerbil/expander current-compilation-target current-portable-fixnums?
                 core-expand-expression current-expander-context eval-syntax
                 make-root-context make-top-context))
(export gxc-test module-options-test procedure-specializer-test traversal-warning-test budget-warning-test
        compilation-target-test constructor-signature-test constructor-initialization-test warning-pragma-test
        make-test test-setup! test-cleanup!)

(extern namespace: #f this-source-file)
(extern namespace: gxc gambit-c-compiler gambuild-c-compiler)
(extern namespace: gxc gerbil-configured-ld-options target-fixnum-bounds)

(def this-directory
  (path-expand (path-directory (this-source-file))))

(def gerbil-path
  (make-temporary-file-name "gerbil"))

(def (test-setup!)
  (setenv "GERBIL_PATH" gerbil-path))

(def (test-cleanup!)
  (setenv "GERBIL_PATH")
  (when (file-exists? gerbil-path)
    (delete-file-or-directory gerbil-path #t)))

(def (invoke proc args)
  (let (proc (open-process
              [path: proc arguments: args
                     stdout-redirection: #f
                     stderr-redirection: #f]))
    (let (status (process-status proc))
      (unless (zero? status)
        (error "compilation failed"))
      status)))

;; macOS has no static system library, so it can't link a fully static program
(def static-executables?
  (cond-expand
    (darwin #f)
    (else (not (member "--enable-shared" (string-split (configure-command-string) #\'))))))

(def (compile-module source . opts)
  (displayln "compile " source)
  (invoke "gxc" ["-O" opts ... source]))

(def (compile-exe source bin . opts)
  (displayln "compile " source " -> " bin)
  (invoke "gxc" ["-O" "-exe" "-o" bin opts ... source]))

;; Files the executable link left beside the binary, such as its stub.
(def (exe-leftovers bin)
  (let (stub (string-append (path-strip-directory bin) "__exe"))
    (filter (lambda (file) (string-prefix? stub file))
            (directory-files (path-directory (path-expand bin))))))

;; Files next to a program with the names of the intermediate files for another target. The
;; compiler didn't make them, so they have to stay.
(def (check-exe-keeps-files bin suffixes compile)
  (let (files (map (lambda (suffix) (string-append bin "__exe" suffix)) suffixes))
    (for-each
      (lambda (file) (call-with-output-file [path: file truncate: #t] (cut display "mine" <>)))
      files)
    (compile)
    (check (list-sort string<? (exe-leftovers bin))
           => (list-sort string<? (map path-strip-directory files)))
    (for-each
      (lambda (file)
        (when (file-exists? file)
          (check (call-with-input-file file read-line) => "mine")
          (delete-file file)))
      files)))

(def (execute bin . args)
  (let* ((proc (open-input-process [path: bin arguments: args stderr-redirection: #f]))
         (result (read-line proc)))
    (unless (zero? (process-status proc))
      (error "execution failed"))
    result))

(def program-source-file
  (path-expand "test-program.ss" this-directory))
(def module-source-file
  (path-expand "test-lib.ss" this-directory))

(def (call-with-test-compiler name test)
  (call-with-temporary-directory name
    (lambda (dir)
      (def (write-source! name forms)
        (call-with-output-file (path-expand name dir)
          (lambda (port)
            (display "package: test\n" port)
            (for-each (lambda (form) (write form port) (newline port)) forms))))
      (def (compile! name status . flags)
        (let* ((path (string-append "GERBIL_LOADPATH=" dir ":" (getenv "GERBIL_LOADPATH" "")))
               (child (open-input-process
                       [path: "env" arguments: [path "gxc" "-d" dir flags ... (path-expand name dir)]
                        stderr-redirection: #t]))
               (out (read-line child #f)))
          (unwind-protect
            (check (zero? (process-status child)) => status)
            (close-port child))
          (if (string? out) out "")))
      (test dir write-source! compile!))))

(def constructor-signature-test
  (test-suite "constructor signatures"
    (test-case "local and imported calls honor the declared initializer arguments"
      (call-with-test-compiler "constructor"
        (lambda (dir write-source! compile!)
          (def point
            '((defstruct Point (x y) constructor: :init!)
              (defmethod {:init! Point}
                (lambda (self (x : :fixnum) y: (y : :fixnum := 0))
                  (set! self.x x)
                  (set! self.y y)))))
          (write-source! "point.ss" (cons '(export #t) point))
          (check (compile! "point.ss" #t) => "")
          (for-each
           (lambda (level)
             (def (probe name definitions expr ok? message)
               (write-source! name
                 (append definitions [(list 'def '(construct arg) expr)]))
               (let (output (compile! name ok? level "-S"))
                 (if ok?
                   (check output => "")
                   (check (string-contains output message) ? integer?))))
             (def client '((import ./point)))
             (probe "local.ss" point '(make-Point "bad") #f "signature type mismatch")
             (probe "named.ss" client '(make-Point "bad") #f "signature type mismatch")
             (probe "keyword.ss" client '(Point arg y: "bad") #f "signature type mismatch")
             (probe "missing.ss" client '(Point) #f "signature arity mismatch")
             (probe "valid.ss" client '(list (Point 1) (make-Point arg y: 2)) #t #f))
           '("-O0" "-O1")))))))

(def constructor-initialization-test
  (test-suite "constructor initialization"
    (test-case "only normal returns must establish the slot contracts"
      (call-with-test-compiler "initialization"
        (lambda (dir write-source! compile!)
          (def point
            '(defstruct Point ((x : :fixnum) (y : :fixnum) (name :? :string)
                               (visible : :boolean) extra)
               constructor: :init!))
          (def (program name body . helpers)
            (write-source! name
              [(quote (export #t)) point helpers ...
               `(defmethod {:init! Point} (lambda (self arg) ,body))]))
          (def parent
            '((defclass A ((x : :fixnum)) constructor: :init!)
              (defmethod {:init! A} (lambda (self) (set! self.x 1)))))
          (program "partial.ss" '(set! self.x 1))
          (program "branch.ss" '(begin (set! self.x 1) (when arg (set! self.y 2))))
          (program "valid.ss"
            '(if arg
               (let (p self) (finish! 1 p) (set! self.y 2))
               (error "bad input"))
            '(def (finish! value (p :- Point)) (set! p.x value)))
          (program "captured.ss"
            '(let (finish! (lambda () (set! self.y 2)))
               (set! self.x 1)
               (finish!)))
          (write-source! "named.ss"
            [point '(def (init! (p :- Point)) (set! p.x 1) (set! p.y 2))
             '(defmethod {:init! Point} init!)])
          (program "legacy.ss" '(struct-instance-init! self 1 2))
          (program "opaque.ss" '(arg self))
          (write-source! "helper.ss" '((export initialize!) (def (initialize! obj) (void))))
          (check (compile! "helper.ss" #t) => "")
          (program "imported.ss" '(initialize! self) '(import ./helper))
          ;; At -O1 the method specializer rewrites receiver writes in its copy
          ;; of the body. Only the general entry is checked.
          (write-source! "class.ss" parent)
          (write-source! "literal.ss"
            [(car parent) '(defmethod {:init! A} (lambda (self) (slot-set! self 'x 1)))])
          (program "dynamic.ss" '(begin (set! self.x 1) (slot-set! self arg 2)))
          (program "mutable.ss"
            '(let (slot 'y)
               (set! self.x 1)
               (when arg (set! slot 'x))
               (slot-set! self slot 2)))
          (program "wrong-slot.ss" '(begin (set! self.x 1) (slot-set! self 'x 2)))
          (write-source! "inherited.ss"
            [parent ... '(defclass (B A) ((y : :fixnum) (label :? :string)))])
          (write-source! "nullable.ss"
            [parent ... '(defclass (B A) ((label :? :string)))])
          (write-source! "override.ss"
            [parent ... '(defclass (B A) ((y : :fixnum)))
             '(defmethod {:init! B} (lambda (self) (set! self.x 1) (set! self.y 2)))])
          ;; A predicate contract with a type, and an unchecked one, still
          ;; declare the slot's type.
          (write-source! "predicate.ss"
            '((defstruct P ((x :~ fixnum? : :fixnum)) constructor: :init!)
              (defmethod {:init! P} (lambda (self) (void)))))
          (write-source! "unchecked.ss"
            '((defstruct P ((x ::- :fixnum)) constructor: :init!)
              (defmethod {:init! P} (lambda (self) (void)))))
          (for-each
           (lambda (level)
             (for-each
              (lambda (name) (check (compile! name #t level "-S" "-Werror") => ""))
              '("class.ss" "literal.ss" "nullable.ss" "override.ss"))
             (let (out (compile! "inherited.ss" #t level "-S"))
               (check (string-contains out "B::t (y) [-Wconstructor]") ? integer?))
             (for-each
              (lambda (name)
                (check (string-contains (compile! name #f level "-S" "-Wno-constructor")
                                        "Uninitialized constructor slots") ? integer?))
              '("predicate.ss" "unchecked.ss" "wrong-slot.ss"))
             (check (string-contains (compile! "partial.ss" #f level "-S" "-Wno-constructor")
                                     "Uninitialized constructor slots") ? integer?)
             (for-each
              (lambda (name)
                (check (string-contains (compile! name #t level "-S") "[-Wconstructor]") ? integer?))
              '("branch.ss" "opaque.ss" "imported.ss" "dynamic.ss" "mutable.ss"))
             (check (string-contains (compile! "opaque.ss" #f level "-S" "-Werror")
                                     "[-Wconstructor]") ? integer?)
             (check (compile! "opaque.ss" #t level "-S" "-Werror" "-Wno-constructor") => "")
             (check (compile! "valid.ss" #t level "-S" "-Werror") => "")
             (check (compile! "captured.ss" #t level "-S" "-Werror") => "")
             (check (compile! "named.ss" #t level "-S" "-Werror") => "")
             (check (compile! "legacy.ss" #t level "-S" "-Werror") => ""))
           '("-O0" "-O1")))))))

(def warning-pragma-test
  (test-suite "warning pragmas"
    (test-case "module and body overrides stay local and leave Gambit declarations intact"
      (call-with-test-compiler "warning-pragma"
        (lambda (dir write-source! compile!)
          (def point '(defstruct Point ((x : :fixnum)) constructor: :init!))
          (def opaque '(defmethod {:init! Point} (lambda (self f) (f self))))
          (def quiet '(defmethod {:init! Point}
                        (lambda (self f)
                          (declare (pragma -Wno-constructor) (not safe))
                          (f self))))
          (write-source! "quiet.ss" [point quiet])
          (write-source! "loud.ss"
            ['(declare (pragma -Wno-constructor)) point
             '(defmethod {:init! Point}
                (lambda (self f) (declare (pragma -Wconstructor)) (f self)))])
          (write-source! "module.ss"
            ['(declare (not interrupts-enabled) (pragma -Wno-constructor)) point opaque])
          (write-source! "strict.ss" ['(declare (pragma -Werror)) point opaque])
          (write-source! "relaxed.ss" ['(declare (pragma -Wno-error)) point opaque])
          (write-source! "leak.ss"
            [point quiet
             '(defstruct Line ((y : :fixnum)) constructor: :init!)
             '(defmethod {:init! Line} (lambda (self f) (f self)))])
          (write-source! "unknown.ss" '((declare (pragma -Wno-misspelled)) (def x 1)))
          (write-source! "missing.ss"
            [point '(defmethod {:init! Point}
                      (lambda (self) (declare (pragma -Wno-constructor)) (void)))])
          (for-each
           (lambda (level)
             (check (compile! "quiet.ss" #t level "-Werror") => "")
             (check (compile! "module.ss" #t level "-S" "-Werror") => "")
             (let (code (call-with-input-file (path-expand "test/module~0.scm" dir)
                           (cut read-line <> #f)))
               (check (string-contains code "(not interrupts-enabled)") ? integer?)
               (check (string-contains code "(pragma ") => #f))
             (check (string-contains (compile! "strict.ss" #f level "-S")
                                     "[-Wconstructor]") ? integer?)
             (check (string-contains (compile! "relaxed.ss" #t level "-S" "-Werror")
                                     "[-Wconstructor]") ? integer?)
             (check (string-contains (compile! "loud.ss" #f level "-S" "-Werror")
                                     "[-Wconstructor]") ? integer?)
             (check (string-contains (compile! "leak.ss" #f level "-S" "-Werror")
                                     "[-Wconstructor]") ? integer?)
             (check (string-contains (compile! "missing.ss" #f level "-S")
                                     "Uninitialized constructor slots") ? integer?)
             (check (string-contains (compile! "unknown.ss" #f level "-S")
                                     "Unknown compiler warning group") ? integer?))
           '("-O0" "-O1")))))))

(def traversal-warning-test
  (test-suite "traversal warnings"
    (test-case "warn only for a residual scan on a recursive path"
      (call-with-test-compiler "traversals"
        (lambda (dir write-source! compile!)
          ;; A residual scan of the loop input can make a linear walk
          ;; quadratic. An entry check or a proved tail needs no warning.
          (write-source! "walk.ss"
            '((export #t)
              (def (peek (xs : List)) (car xs))
              (def (walk (xs : List) advance)
                (let loop ((rest xs))
                  (when (pair? rest) (peek rest) (loop (advance rest)))))))
          (check (string-contains (compile! "walk.ss" #t "-S" "-Wtraversal") "[-Wtraversal]") ? integer?)
          (check (compile! "walk.ss" #t "-S" "-Werror" "-Wno-traversal") => "")
          (check (string-contains (compile! "walk.ss" #f "-S" "-Werror") "[-Wtraversal]") ? integer?)
          (write-source! "walk.ss"
            '((export #t)
              (def (peek (xs : List)) (car xs))
              (def (walk (xs : List) advance)
                (declare (pragma -Wno-traversal))
                (let loop ((rest xs))
                  (when (pair? rest) (peek rest) (loop (advance rest)))))))
          (check (compile! "walk.ss" #t "-S" "-Werror") => "")
          (write-source! "walk.ss"
            '((export #t)
              (def (peek (xs : List)) (car xs))
              (def (walk (xs : List))
                (let loop ((rest xs))
                  (when (pair? rest) (peek rest) (loop (cdr rest)))))
              (def (finish xs advance)
                (let loop ((rest xs))
                  (if (pair? rest) (loop (advance rest)) (peek rest))))))
          (check (compile! "walk.ss" #t "-S" "-Werror") => ""))))))

(def budget-warning-test
  (test-suite "compiler budgets"
    (test-case "report each exhausted budget once and accept independent overrides"
      (call-with-test-compiler "budgets"
        (lambda (dir write-source! compile!)
          (write-source! "budgets.ss"
            '((export #t)
              (def (read-at v i)
                (and (vector? v) (fixnum? i) (<= 0 i) (< i (vector-length v)) (vector-ref v i)))
              (def (take-line (xs : (List :string))) (values (car xs) (cdr xs)))
              (def (visit-lines (xs : (List :string)) visit)
                (let loop ((rest xs))
                  (when (pair? rest)
                    (let ((values line after) (take-line rest))
                      (visit line)
                      (loop after)))))))
          (check (compile! "budgets.ss" #t "-S" "-Werror") => "")
          (for-each
           (lambda (name)
             (let* ((flag (string-append "-" name "-budget"))
                    (warning (string-append "[-W" name "]"))
                    (output (compile! "budgets.ss" #t "-S" flag "1")))
               (check (string-contains output warning) ? integer?)
               (check (length (filter (cut string-contains <> warning) (string-split output #\newline))) => 1)
               (check (compile! "budgets.ss" #t "-S" flag "1" "-Werror"
                               (string-append "-Wno-" name)) => "")
               (check (string-contains (compile! "budgets.ss" #f "-S" flag "1" "-Werror") warning) ? integer?)
               (check (string-contains (compile! "budgets.ss" #f "-S" flag "0") "positive compiler budget") ? integer?)))
           '("fixpoint" "inference")))))))

(def compilation-target-test
  (test-suite "compilation targets"
    (test-case "dotted extensions follow runtime dependencies across SSI boundaries"
      (call-with-test-compiler "extensions"
        (lambda (dir write-source! compile!)
          (def (client! imports)
            (write-source! "client.ss"
              [(cons 'import (cons '(prefix-in :test/probe backend/) imports))
               '(export main)
               '(defstruct Impl ())
               '(defmethod {value Impl} (lambda (self) 21) interface: backend/Probe)
               '(def (run (p : backend/Probe)) (p.twice))
               '(def (main . _) (displayln (run (backend/Probe (Impl)))))]))
          (write-source! "probe.ss"
            '((export #t) (interface Probe (value) => :fixnum)))
          (compile! "probe.ss" #t)
          (for-each
           (lambda (file)
             (write-source! file
               `((import (prefix-in :test/probe p/))
                 (export Probe-twice)
                 (definterface-extension-method p/Probe (twice self) => :fixnum
                   (fx* ,(if (equal? file "left.ss") 2 3) (self.value)))))
             (compile! file #t))
           ["left.ss" "right.ss"])
          ;; Loading a provider at expansion time alone cannot supply code
          ;; to the runtime linker.
          (client! '((for-syntax :test/left)))
          (check (string-contains (compile! "client.ss" #f "-S") "Unknown interface method")
                 ? integer?)
          (client! '((prefix-in :test/left a/) (prefix-in :test/right b/)))
          (check (string-contains (compile! "client.ss" #f "-S") "Ambiguous interface extension")
                 ? integer?)
          ;; Asking for a result type must yield no evidence on a tie.
          ;; Expanding the call itself is what reports the ambiguity above.
          (write-source! "query.ss"
            '((import :test/probe (prefix-in :test/left a/) (prefix-in :test/right b/)
                      (only-in :gerbil/core/contract shallow-type))
              (defsyntax (expect-unknown stx)
                (when (shallow-type (stx-car (stx-cdr stx)))
                  (raise-syntax-error #f "Unexpected result type" stx))
                #'(void))
              (def (run (p : Probe)) (expect-unknown (p.twice)))))
          (compile! "query.ss" #t "-S")
          ;; A private transitive provider must not shadow a direct import,
          ;; even if the transitive provider is registered first.
          (write-source! "bridge.ss"
            '((import :test/right) (export dummy) (def dummy 0)))
          (compile! "bridge.ss" #t)
          (client! '(:test/bridge (prefix-in :test/left a/)))
          (compile! "client.ss" #t "-S")
          (client! '((prefix-in :test/left a/) :test/bridge))
          (compile! "client.ss" #t "-S")
          (write-source! "invalid.ss"
            '((definterface-extension-method Missing (twice self) 42)))
          (check (string-contains (compile! "invalid.ss" #f "-S") "Expected an interface")
                 ? integer?)
          ;; A renamed re-export and a direct import of the same provider
          ;; still denote one extension.
          (write-source! "facade.ss"
            '((import (rename-in :test/left (Probe-twice double)))
              (export double)))
          (compile! "facade.ss" #t)
          (client! '(:test/facade))
          (compile! "client.ss" #t "-S")
          (write-source! "nested.ss"
            '((import (prefix-in :test/probe backend/) :test/facade)
              (module inner
                (export run)
                (def (run (p : backend/Probe)) (p.twice)))
              (import inner)
              (export run)))
          (compile! "nested.ss" #t "-S")
          (client! '(:test/facade (prefix-in :test/left a/) :test/bridge))
          (let (bin (path-expand "client" dir))
            (compile! "client.ss" #t "-exe" "-o" bin)
            (check (execute bin) => "42")))))

    (test-case "extension receiver positions count only positional arguments"
      (call-with-test-compiler "keyword-extension"
        (lambda (dir write-source! compile!)
          (write-source! "provider.ss"
            '((export lookup)
              (def (lookup key (table : HashTable) fallback: (fallback 0) offset: (offset 0))
                (+ offset (table.ref key fallback)))
              (definterface-extension-method HashTable at lookup receiver: 1)))
          (compile! "provider.ss" #t)
          (write-source! "client.ss"
            '((import (prefix-in :test/provider ext/))
              (export main)
              (def (run (t : HashTable))
                (list (t.at 'a fallback: 21) (t.at fallback: 42 'b)
                      (t.at offset: 1 'c fallback: 9)))
              (def (main . _) (displayln (run (make-hash-table))))))
          (let (bin (path-expand "client" dir))
            (compile! "client.ss" #t "-exe" "-o" bin)
            (check (execute bin) => "(21 42 10)"))
          (write-source! "missing.ss"
            '((import :test/provider)
              (def (run (t : HashTable)) (t.at fallback: 42))))
          (check (string-contains (compile! "missing.ss" #f "-S")
                                  "Missing argument before extension receiver")
                 ? integer?)
          ;; A procedure without keyword parameters receives a keyword
          ;; literal as an ordinary value.
          (write-source! "plain.ss"
            '((export tag)
              (def (tag x (table : HashTable)) [x (hash-length table)])
              (definterface-extension-method HashTable tagged tag receiver: 1)))
          (compile! "plain.ss" #t)
          (write-source! "data.ss"
            '((import :test/plain)
              (export main)
              (def (run (t : HashTable))
                (list (t.tagged init:) (t.fold (lambda (k v acc) acc) init:)))
              (def (main . _) (write (run (make-hash-table))) (newline))))
          (let (bin (path-expand "data" dir))
            (compile! "data.ss" #t "-exe" "-o" bin)
            (check (execute bin) => "((init: 0) init:)")))))

    (test-case "a concrete extension only shadows its own selector"
      (call-with-test-compiler "template-extensions"
        (lambda (dir write-source! compile!)
          (write-source! "bad.ss"
            '((definterface-extension-method (Table :symbol :number) (invalid self) (void))))
          (check (string-contains (compile! "bad.ss" #f "-S") "Expected a fresh type parameter")
                 ? integer?)
          (write-source! "provider.ss"
            '((export Table-find-point)
              (definterface-extension-method (Table K V) (find-point self (key : K))
                => (:- (Maybe V))
                (self.get key))))
          (compile! "provider.ss" #t)
          (write-source! "client.ss"
            '((import (prefix-in :test/provider extra/))
              (export main)
              (defstruct Point ((x : :fixnum)))
              (definstance Points (Table :symbol Point))
              (definterface-extension-method Points (origin self) => Point (Point 0))
              (def (run (p : Points))
                (let ((a (p.get 'a)) (b (p.find-point 'b)) (c (p.origin)))
                  (and a b (+ a.x b.x c.x))))
              (def (main . _)
                (def p (:> Points (make-hash-table)))
                (p.set! 'a (Point 19))
                (p.set! 'b (Point 23))
                (displayln (run p)))))
          (let (bin (path-expand "client" dir))
            (compile! "client.ss" #t "-exe" "-o" bin)
            (check (execute bin) => "42")))))

    (test-case "an executable links with the LDFLAGS that Gerbil was configured with"
      ;; as Gambit records them in its configure command
      (check (gerbil-configured-ld-options
              "./configure '--prefix=/opt/gerbil' 'CFLAGS=-O2' 'LDFLAGS=-L/opt/ssl/lib -Wl,-rpath=/opt/ssl/lib'")
             => ["-L/opt/ssl/lib" "-Wl,-rpath=/opt/ssl/lib"])
      (check (gerbil-configured-ld-options "./configure '--prefix=/opt/gerbil' 'LDFLAGS='") => [])
      (check (gerbil-configured-ld-options "./configure '--prefix=/opt/gerbil'") => [])
      (check (gerbil-configured-ld-options) ? list?))

    (test-case "an unknown target fails before expansion, even with -S"
      (call-with-test-compiler "targets"
        (lambda (dir write-source! compile!)
          ;; no clause of the cond-expand matches typo, which would drop target-name
          (write-source! "probe.ss"
            '((export answer)
              (cond-expand
                ((unquote (compilation-target? C)) (def target-name 'native))
                ((unquote (compilation-target? js)) (def target-name 'javascript)))
              (def answer 42)))
          (check (string-contains (compile! "probe.ss" #f "-S" "-target" "typo")
                                  "unsupported compilation target")
                 ? integer?))))

    (test-case "a fresh root binds one system feature for its lifetime"
      (def (system root)
        (parameterize ((current-expander-context (make-top-context root)))
          (eval-syntax
           '(%#cond-expand
              ((and gerbil-gambit (defined gerbil-gambit)
                    (not (defined gerbil-gernel))) (%#quote gerbil-gambit))
              ((and gerbil-gernel (defined gerbil-gernel)
                    (not (defined gerbil-gambit))) (%#quote gerbil-gernel))
              (else (%#quote ambiguous))))))
      (def (root-for target)
        (parameterize ((current-compilation-target target))
          (make-root-context)))
      (def host (gerbil-system))
      (def c (root-for 'C))
      (def js (root-for 'js))
      (def native (root-for 'native))
      (parameterize ((current-compilation-target 'C))
        (check (system native) => 'gerbil-gernel))
      (parameterize ((current-compilation-target 'native))
        (check (system c) => 'gerbil-gambit)
        (check (system js) => 'gerbil-gambit)
        (check (gerbil-system) => host)))

    (test-case "unknown targets have no implicit system feature or fixnum policy"
      (def (unsupported? e)
        (and (error-object? e) (equal? (error-message e) "unsupported compilation target")))
      (check-exception (target-fixnum-bounds 'unknown [portable: #t]) unsupported?)
      (parameterize ((current-compilation-target 'unknown)
                     (current-portable-fixnums? #t))
        (check-exception (make-root-context) unsupported?)
        (check-exception (core-expand-expression '(case 1 ((1) #t))) unsupported?)))

    (test-case "case uses target fixnums for C, portable C and JavaScript"
      (call-with-test-compiler "portable-case"
        (lambda (dir write-source! compile!)
          (def (compiled . flags)
            (apply compile! "classify.ss" #t "-O0" "-S" "-s" flags)
            (call-with-input-file (path-expand "test/classify~0.scm" dir)
              (cut read-line <> #f)))
          (def (uses? code name)
            (and (string-contains code (string-append "(" name " ")) #t))
          ;; 2^40 is a fixnum on a 64-bit host, but a bignum on 32-bit C and in js
          (write-source! "classify.ss"
            '((export twelve six one)
              ;; At twelve datums, generic dispatch would try to separate 0 and
              ;; 2^40 using their identical equal?-hash on a 64-bit C host.
              (def (twelve x)
                (case x
                  ((0 1 2 3 4 5 6 7 8 9 10 1099511627776) 'ok)
                  (else 'fail)))
              (def (six x)
                (case x
                  ((1099511627776 2 3 4 5 6) 'ok)
                  (else 'fail)))
              (def (one x)
                (case x
                  ((1099511627776) 'ok)
                  (else 'fail)))))
          (when (fixnum? 1099511627776)
            (check (uses? (compiled) "eqv?") => #f))
          (for-each
           (lambda (flags)
             (let (code (apply compiled flags))
               (check (uses? code "fixnum?") => #f)
               (check (uses? code "equal?-hash") => #f)
               (check (uses? code "eqv?") => #t)))
           [["-portable-fixnums"] ["-portable"] ["-target" "js"]]))))

    (test-case "include-js is for the js target, and ends the expression on a line of its own"
      (call-with-test-compiler "include-js"
        (lambda (dir write-source! compile!)
          (call-with-output-file (path-expand "lib.js" dir)
            (cut display "({ n: 42 }) // answer" <>))
          (write-source! "inc.ss"
            '((export lib)
              (def lib (include-js "lib.js"))))
          (check (string-contains (compile! "inc.ss" #f "-S") "needs the js compilation target")
                 ? integer?)
          (compile! "inc.ss" #t "-S" "-s" "-target" "js")
          (check (string-contains
                  (call-with-input-file (path-expand "test/inc~0.scm" dir) (cut read-line <> #f))
                  "// answer\\n)")
                 ? integer?))))

    (test-case "a module named by a macro-introduced identifier compiles"
      (call-with-test-compiler "marked-module"
        (lambda (dir write-source! compile!)
          ;; The module id comes from the identifier of the inner macro, which
          ;; the outer macro introduces, so it carries the outer macro's mark.
          (write-source! "mdep.ss"
            '((export #t)
              (defsyntax (define-endpoint stx)
                (syntax-case stx ()
                  ((macro id)
                   (with-syntax ((n (datum->syntax (syntax macro) 'endpoint)))
                     (syntax (begin (module n (export id) (def id 42)) (import n)))))))))
          (write-source! "mjep.ss"
            '((export #t)
              (import ./mdep)
              (defsyntax (define-json-endpoint stx)
                (syntax-case stx ()
                  ((macro id) (syntax (define-endpoint id)))))))
          (write-source! "muse.ss"
            '((import ./mjep)
              (export answer)
              (define-json-endpoint answer)))
          (write-source! "consumer.ss"
            '((import ./muse)
              (export answer*)
              (def answer* answer)))
          (for-each (cut compile! <> #t) ["mdep.ss" "mjep.ss" "muse.ss" "consumer.ss"])
          (let* ((child (open-input-process
                         [path: "gxi"
                          arguments: ["-e" (object->string `(add-load-path! ,dir))
                                      "-e" "(import :test/consumer)"
                                      "-e" "(display answer*)"]]))
                 (out (read-line child #f)))
            (close-port child)
            (check out => "42")))))

    (test-case "a new module in the reserved gerbil namespace cannot be linked"
      (call-with-test-compiler "reserved-prefix"
        (lambda (dir write-source! compile!)
          (call-with-output-file (path-expand "tool.ss" dir)
            (lambda (p)
              (display "package: gerbil/local\n(export main)\n(def (main) (void))\n" p)))
          ;; Expansion and library compilation remain available for development.
          (compile! "tool.ss" #t "-S")
          (for-each
           (lambda (flags)
             (let (out (apply compile! "tool.ss" #f "-S" "-exe" flags))
               (check (string-contains out "the :gerbil namespace is reserved") ? integer?)
               (check (string-contains out "gerbil/local/tool") ? integer?)))
           [[] ["-full-program-optimization"]]))))

    (test-case "an overlay cannot shadow an installed std interface or static source"
      (call-with-test-compiler "std-shadow"
        (lambda (dir write-source! compile!)
          (def lib (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
          (def (reject! file)
            (let ((installed (path-expand file lib)) (override (path-expand file dir)))
              (create-directory* (path-directory override))
              (copy-file installed override)
              (for-each
               (lambda (flags)
                 (let (out (apply compile! "use.ss" #f "-S" "-exe" flags))
                   (check (string-contains out "cannot replace an installed :std module") ? integer?)
                   (check (string-contains out installed) ? integer?)
                   (check (string-contains out override) ? integer?)))
               [[] ["-full-program-optimization"]])
              (delete-file override)))
          (write-source! "use.ss" '((import :std/struct/queue) (export main) (def (main) (void))))
          (reject! "static/std__struct__queue.scm")
          (create-directory* (path-expand "std/struct" dir))
          (copy-file (path-expand "std/struct/queue.ssxi" lib) (path-expand "std/struct/queue.ssxi" dir))
          (reject! "std/struct/queue.ssi"))))

    (test-case "an executable can use a distribution tool"
      (call-with-test-compiler "tool-link"
        (lambda (dir write-source! compile!)
          (write-source! "tool.ss"
            '((import :gerbil/tools/env) (export main)
              (def (main) (displayln (if global-env-flag "linked" "missing")))))
          (compile! "tool.ss" #t "-exe" "-o" (path-expand "tool" dir))
          (check (execute (path-expand "tool" dir)) => "linked"))))

    (test-case "an executable links a user package that uses the std/ prefix"
      (call-with-test-compiler "std-prefix"
        (lambda (dir write-source! compile!)
          ;; The empty re-export and its provider both belong to the overlay.
          (def (write-module! name package forms)
            (call-with-output-file (path-expand name dir)
              (lambda (port)
                (display (string-append "package: " package "\n") port)
                (for-each (lambda (form) (write form port) (newline port)) forms))))
          (write-module! "value.ss" "std/import-check"
            '((export echo) (def (echo value) value)))
          (write-module! "public.ss" "std/import-check"
            '((import ./value) (export (import: ./value))))
          (write-module! "main.ss" "std/import-check"
            '((import ./public)
              (export main)
              (def (main . _) (displayln (echo "linked")))))
          (compile! "value.ss" #t)
          (compile! "public.ss" #t)
          (compile! "main.ss" #t)
          (compile! "main.ss" #t "-exe" "-o" (path-expand "linked" dir))
          (let* ((child (open-input-process [path: (path-expand "linked" dir)]))
                 (out (read-line child)))
            (close-port child)
            (check out => "linked")))))))

(def procedure-specializer-test
  (test-suite "procedure specializers"
    (test-case "select separately compiled specializers by visible declaration and argument types"
      (call-with-test-compiler "specializers"
        (lambda (dir write-source! compile!)
          (def (client! imports arg)
            (write-source! "client.ss"
              [(cons 'import imports) '(export f)
               `(def (f (view : Counter) ,arg) (lookup view x))]))
          (def (code (file "test/client~0.scm"))
            (call-with-input-file (path-expand file dir)
              (cut read-line <> #f)))
          (write-source! "provider.ss"
            '((export Bucket Counter lookup boxed-lookup fetch number-result)
              (deftemplate {T} Bucket (struct () (value)))
              (definstance Counter (Bucket :number))
              (def {T} (fetch (b : (Bucket T))) => (:- T) b.value)
              (defspecializer {T} (number-result (b : (Bucket T))) for: fetch => :number 1)
              (def {T} (lookup (b : (Bucket T)) (x :^ (Box T))) => :number 0)
              (defspecializer {T} (boxed-lookup (b : (Bucket T)) (x : (Box T)))
                for: lookup => :number 0)))
          (compile! "provider.ss" #t)
          (write-source! "other.ss"
            '((import :test/provider)
              (export alternative)
              (defspecializer {T} (alternative (b : (Bucket T)) (x : (Box T)))
                for: lookup => :number 0)))
          (compile! "other.ss" #t)
          (client! '((rename-in :test/provider (boxed-lookup fast))) '(x : (Box :number)))
          (compile! "client.ss" #t "-S")
          (check (string-contains (code) "boxed-lookup") ? integer?)
          (for-each (lambda (arg)
                      (client! '(:test/provider) arg)
                      (compile! "client.ss" #t "-S")
                      (check (string-contains (code) "test/provider#__lookup") ? integer?))
                    '(x (x : (Box :string))))
          (client! '((only-in :test/provider Counter lookup)) '(x : (Box :number)))
          (compile! "client.ss" #t "-S")
          (check (string-contains (code) "test/provider#__lookup") ? integer?)
          (write-source! "broad.ss"
            '((module Entries
                (import :test/provider)
                (export broad-lookup)
                (defspecializer {T U} (broad-lookup (b : (Bucket T)) (x : (Box U)))
                  for: lookup => :number 0))
              (import Entries)
              (export broad-lookup)))
          (compile! "broad.ss" #t)
          ;; The shared parameter in boxed-lookup makes it more specific.
          (client! '(:test/provider :test/broad) '(x : (Box :number)))
          (check (compile! "client.ss" #t "-S" "-Werror") => "")
          (check (string-contains (code) "boxed-lookup") ? integer?)
          ;; The same domain matches both calls, but only one result is compatible.
          (write-source! "results.ss"
            '((import :test/provider)
              (definstance Strings (Bucket :string))
              (def (both (a : Counter) (b : Strings)) (values (fetch a) (fetch b)))))
          (compile! "results.ss" #t "-S")
          (let (body (code "test/results~0.scm"))
            (check (string-contains body "number-result") ? integer?)
            (check (string-contains body "test/provider#__fetch") ? integer?))
          ;; One pass sees three different sets of markers for the same generic.
          ;; Only phase one is ambiguous. In Inner, both input types are known
          ;; but the narrower declaration applies to just one of the calls.
          (write-source! "scopes.ss"
            '((import (only-in :test/provider Counter lookup)
                      (for-syntax :test/provider :test/other))
              (def (outer (b : Counter) (x : (Box :number))) (lookup b x))
              (begin-syntax
                (def (phased (b : Counter) (x : (Box :number))) (lookup b x)))
              (module Inner
                (import (in: :test/broad Entries)
                        (rename-in (only-in :test/provider boxed-lookup) (boxed-lookup fast)))
                (def (both (b : Counter) (x : (Box :number)) (y : (Box :string)))
                  (values (lookup b x) (lookup b y))))))
          (check (string-contains (compile! "scopes.ss" #t "-S") "[-Wspecializer]") ? integer?)
          (check (string-contains (code "test/scopes~0.scm") "test/provider#__lookup") ? integer?)
          (let (inner (code "test/scopes~Inner~0.scm"))
            (check (string-contains inner "boxed-lookup") ? integer?)
            (check (string-contains inner "broad-lookup") ? integer?))
          (client! '(:test/provider :test/other) '(x : (Box :number)))
          (check (string-contains (compile! "client.ss" #t "-S") "[-Wspecializer]") ? integer?)
          (check (string-contains (code) "test/provider#__lookup") ? integer?)
          (check (string-contains (compile! "client.ss" #f "-S" "-Werror") "[-Wspecializer]") ? integer?)
          (check (compile! "client.ss" #t "-S" "-Werror" "-Wno-specializer") => "")
          (check (string-contains (compile! "client.ss" #f "-S" "-Wno-specializer" "-Wspecializer" "-Werror")
                                  "[-Wspecializer]") ? integer?))))))

(def module-options-test
  (test-suite "module build options"
    (create-directory* gerbil-path)

    (test-case "link only the selected modules' libraries in archive search order"
      (def (scm name)
        (path-expand (string-append name ".scm") gerbil-path))
      (def (metadata name flags (cc #f))
        (call-with-output-file (path-expand (string-append name ".ldd") gerbil-path)
          (lambda (port)
            (write flags port)
            (when cc
              (newline port)
              (write cc port)))))
      (let (defaults (gxc#module-link-options []))
        (metadata "crypto" ["-L/lib1" "-lcrypto"])
        (metadata "tls" ["-L/lib1" "-lssl" "-lcrypto"])
        (metadata "storage" ["-lsqlite3"] "-I/storage")
        (metadata "socket" [] "-D _GNU_SOURCE")
        (metadata "ssl" ["-lssl"] "-I/ssl -DSSL")
        (let-values (((cc ld) (gxc#module-build-options
                               [(scm "socket") (scm "crypto") (scm "ssl") (scm "main")])))
          (check cc => ["-cc-options" "-D _GNU_SOURCE" "-cc-options" "-I/ssl -DSSL"])
          (check ld => ["-lssl" "-L/lib1" "-lcrypto" defaults ...]))
        (check (gxc#module-link-options [(scm "crypto") (scm "tls") (scm "main")])
               => ["-L/lib1" "-lssl" "-lcrypto" defaults ...])
        (check (gxc#module-link-options [(scm "storage")]) => ["-lsqlite3" defaults ...])
        (metadata "frameworks" ["-framework" "CoreFoundation" "-framework" "Security"])
        (check (gxc#module-link-options [(scm "frameworks")])
               => ["-framework" "CoreFoundation" "-framework" "Security" defaults ...])))))

(def gxc-test
  (test-suite "executable compilation"
    (when (file-exists? gerbil-path)
      (delete-file-or-directory gerbil-path #t))
    (create-directory* gerbil-path)

    (test-case "optimization levels verify declarations before publishing an interface"
      (let ((source (path-expand "level-probe.ss" gerbil-path))
            (ssxi (path-expand "level-probe.ssxi" gerbil-path)))
        (def (write-source! . forms)
          (call-with-output-file source
            (lambda (port)
              (for-each (lambda (form) (write form port) (newline port)) forms))))
        (def (compile-at flags)
          (let* ((child (open-input-process
                         [path: "gxc" arguments: ["-S" "-d" gerbil-path flags ... source]
                          stderr-redirection: #t]))
                 (diagnostic (read-line child #f)))
            (values (process-status child) diagnostic)))
        (write-source! 'package: '#f '(export f)
                       '(def (f (x : :fixnum)) => :fixnum x))
        (for-each
          (lambda (flags)
            (let-values (((status diagnostic) (compile-at flags)))
              (check status => 0)
              (check (file-exists? ssxi) => #t)
              (delete-file ssxi)))
          ;; Verification publishes a sidecar at both optimization levels.
          [[] ["-O"] ["-O1"] ["-O1" "-O0"] ["-O0" "-O1"]])
        (for-each
          (lambda (flags)
            (write-source! 'package: '#f '(export f)
                           '(def (f (x : :fixnum)) => :fixnum "wrong"))
            (let-values (((status diagnostic) (compile-at flags)))
              (check status ? positive?)
              (check (string-contains diagnostic "return type") ? true))
            (write-source! 'package: '#f
                           '(interface View (read) => :fixnum)
                           '(defstruct Impl ())
                           '(def (other (self : Impl)) => :string "wrong")
                           '(defmethod {read Impl} other interface: View))
            (let-values (((status diagnostic) (compile-at flags)))
              (check status ? positive?)
              (check (string-contains diagnostic "interface method declaration") ? true)))
          [["-O0"] ["-O1"]])))

    (test-case "conditional verification follows reachable arms at both optimization levels"
      (call-with-test-compiler "conditional"
        (lambda (dir write-source! compile!)
          (write-source! "branches.ss"
            '((export probe)
              (def (probe tick!) => :fixnum
                (let (prefix (and #f (char->integer #f)))
                  (when prefix (integer->char prefix)))
                (if (and (tick!) #f)
                  (char->integer #f)
                  (if (not #f) 42 "unreachable")))))
          (write-source! "possible.ss"
            '((def (probe x) (if x (char->integer #f) 0))))
          (write-source! "mutable.ss"
            '((def (probe x)
                (let (flag #f)
                  (set! flag x)
                  (if flag (char->integer #f) 0)))))
          (write-source! "invalid-test.ss"
            '((def (probe) (if (and (char->integer #f) #f) 1 0))))
          (for-each
           (lambda (level)
             (check (compile! "branches.ss" #t level) => "")
             (invoke "gxi"
               ["-e" (object->string `(add-load-path! ,dir)) "-e" "(import :test/branches)"
                "-e" "(let (n 0)
                         (def (tick!) (set! n (+ n 1)) #t)
                         (unless (and (= (probe tick!) 42) (= n 1)) (error \"bad branch\")))"])
             (for-each
              (lambda (name)
                (check (string-contains (compile! name #f level "-S") "signature type mismatch")
                       ? integer?))
              '("possible.ss" "mutable.ss" "invalid-test.ss")))
           '("-O0" "-O1")))))

    (test-case "-no-fast-call and GERBIL_BUILD_NO_FAST_CALL keep cross-module calls checked"
      (call-with-test-compiler "fast-call"
        (lambda (dir write-source! compile!)
          (def (code)
            (call-with-input-file (path-expand "test/caller~0.scm" dir)
              (cut read-line <> #f)))
          (write-source! "callee.ss"
            '((export add2) (def (add2 x y) (displayln x) (displayln y) (+ x y))))
          (compile! "callee.ss" #t)
          (write-source! "caller.ss"
            '((import :test/callee) (export f) (def (f x) (add2 x 1))))
          (let* ((key "GERBIL_BUILD_NO_FAST_CALL")
                 (saved (getenv key #f)))
            (unwind-protect
              (begin
                (setenv key)
                (compile! "caller.ss" #t "-S")
                (check (string-contains (code) "##fast-call") ? integer?)
                (compile! "caller.ss" #t "-S" "-no-fast-call")
                (check (string-contains (code) "##fast-call") => #f)
                (for-each
                  (lambda (value)
                    (setenv key value)
                    (compile! "caller.ss" #t "-S")
                    (check (string-contains (code) "##fast-call") ? integer?))
                  ["" "0"])
                (setenv key "1")
                (compile! "caller.ss" #t "-S")
                (check (string-contains (code) "##fast-call") => #f))
              (if saved (setenv key saved) (setenv key)))))))

    (test-case "link with the C compiler recorded in gambuild-C next to gsc"
      (call-with-temporary-directory "gambuild"
        (lambda (dir)
          (def script (path-expand "gambuild-C" dir))
          (def gsc (path-expand "gsc" dir))
          (def (cc line)
            (call-with-output-file [path: script truncate: #t]
              (lambda (port) (display "#!/bin/sh\n" port) (display line port) (newline port)))
            (gambuild-c-compiler script))
          (check (cc "C_COMPILER=\"clang\"") => "clang")
          (check (cc "C_COMPILER=\"/usr/local/bin/gcc13\"") => "/usr/local/bin/gcc13")
          (check (cc "C_COMPILER=\"ccache gcc\"") => #f)
          (check (cc "C_COMPILER=\"\"") => #f)
          (check (cc "CC=clang") => #f)
          (cc "C_COMPILER=\"cc\"")
          (check (gambit-c-compiler gsc) => "cc")
          (delete-file script)
          (check (gambit-c-compiler gsc) => "gcc"))))

    (test-case "library module"
      (check (compile-module module-source-file) => 0))

    (test-case "executable"
      (let (bin (string-append (path-strip-extension program-source-file) ".bin"))
        (check (compile-exe program-source-file bin) => 0)
        (check (exe-leftovers bin) => [])
        (check (execute bin) => (string-append "hello " (gerbil-system-version-string)))))

    (test-case "executable with a GERBIL_PATH that needs quotes in the shell"
      (let ((bin (string-append (path-strip-extension program-source-file) ".bin-quote"))
            (path (path-expand "it's a path" gerbil-path)))
        (unwind-protect
          (begin
            (setenv "GERBIL_PATH" path)
            (check (compile-module module-source-file) => 0)
            (for-each
              (lambda (opts)
                (check (apply compile-exe program-source-file bin opts) => 0)
                (check (execute bin) => (string-append "hello " (gerbil-system-version-string))))
              [[] ["-full-program-optimization"]]))
          (setenv "GERBIL_PATH" gerbil-path))))

    (test-case "an executable leaves the files of other targets alone"
      (call-with-test-compiler "gxc-exe-files"
        (lambda (dir write-source! compile!)
          (write-source! "hello.ss" '((export main) (def (main . args) (displayln "hello"))))
          (for-each
            (lambda (flags)
              (let (bin (path-expand "hello" dir))
                (check-exe-keeps-files bin [".js" "_.js" "_settings.scm" "_settings.js"]
                  (lambda () (apply compile! "hello.ss" #t "-exe" "-o" bin flags)))
                (check (execute bin) => "hello")))
            [[] ["-full-program-optimization"]]))))

    (test-case "library module for target js"
      (call-with-test-compiler "gxc-js-module"
        (lambda (dir write-source! compile!)
          (write-source! "macro.ss"
            '((export #t)
              (begin-syntax (def (twice x) (* 2 x)))
              (defsyntax (double stx)
                (syntax-case stx () ((_ n) (twice (stx-e #'n)))))))
          (write-source! "user.ss"
            '((import ./macro) (export value) (def value (double 21))))
          ;; the second one runs the macro of the first
          (check (compile! "macro.ss" #t "-target" "js") => "")
          (check (compile! "user.ss" #t "-target" "js") => "")
          (for-each
            (lambda (file) (check (file-exists? (path-expand file dir)) => #t))
            ["test/macro.ssi" "test/macro.ssxi" "test/macro.scm" "test/macro~1.scm"
             "test/user.ssi" "test/user.ssxi" "test/user.scm" "test/user~0.scm"
             "static/test__user.scm"])
          ;; no objects, which the native Gerbil would load
          (check (filter (lambda (file) (string-prefix? ".o" (path-extension file)))
                         (directory-files (path-expand "test" dir)))
                 => []))))

    (test-case "the macros of the language of -l are for the target"
      (call-with-test-compiler "gxc-language-target"
        (lambda (dir write-source! compile!)
          (write-source! "language.ss"
            '((import :gerbil/base)
              (export (import: :gerbil/base) selected)
              (cond-expand
                (,(compilation-target? js) (defrules selected () ((_) "language for js")))
                (else (defrules selected () ((_) "language for C"))))))
          (write-source! "user.ss" '((export where) (def where (selected))))
          (for-each
            (lambda (target)
              (compile! "user.ss" #t "-S" "-target" target "-l" (path-expand "language.ss" dir))
              (check (call-with-input-file (path-expand "test/user~0.scm" dir) (cut read-line <> #f))
                     ? (cut string-contains <> (string-append "language for " target))))
            ["js" "C"]))))

    ;; only a build with target js has its runtime, and the program needs node
    (when (and (file-exists? (path-expand "lib/js/static" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
               (zero? (shell-command "command -v node >/dev/null 2>&1")))
      (test-case "executable for target js"
        (call-with-test-compiler "gxc-js-exe"
          (lambda (dir write-source! compile!)
            (write-source! "hello.ss"
              '((import :std/format)
                (export main)
                (def (main . args)
                  (def table (make-hash-table))
                  (hash-put! table 'args args)
                  (displayln (format "%s %d" (hash-ref table 'args) 42)))))
            (for-each
              (lambda (flags)
                (let (bin (path-expand "hello.js" dir))
                  (apply compile! "hello.ss" #t "-target" "js" "-exe" "-o" bin flags)
                  (check (exe-leftovers bin) => [])
                  (check (execute bin "a" "b c") => "(\"a\" \"b c\") 42")))
              [[] ["-prelude" "(declare (safe)) ; comment" "-prelude" "(declare (block)) ; comment"]
               ["-full-program-optimization"]])
            (for-each
              (lambda (flags)
                (let (bin (path-expand "files.js" dir))
                  (check-exe-keeps-files bin [".c" "_.c" ".o" "_.o"]
                    (lambda () (apply compile! "hello.ss" #t "-target" "js" "-exe" "-o" bin flags)))
                  (check (execute bin "a") => "(\"a\") 42")))
              [[] ["-full-program-optimization"]])
            ;; nothing stays behind when gsc fails
            (for-each
              (lambda (flags)
                (let (bin (path-expand "broken.js" dir))
                  (apply compile! "hello.ss" #f "-target" "js" "-exe" "-o" bin "-prelude" "(" flags)
                  (check (exe-leftovers bin) => [])
                  (check (file-exists? bin) => #f)))
              [[] ["-full-program-optimization"]])
            ;; -g keeps the Scheme code, and the program prints nothing more
            (let (bin (path-expand "debug.js" dir))
              (compile! "hello.ss" #t "-target" "js" "-exe" "-g" "-o" bin)
              (check (execute bin "a") => "(\"a\") 42"))
            ;; a macro can use modules of :std that import others in C than in js, or only have code in js
            (write-source! "macro.ss"
              '((import (for-syntax :std/crypto/hmac :std/crypto/digest :std/os/socket :std/log/interface
                                    :std/format/api))
                (export main)
                (begin-syntax
                  (def (mac key data)
                    (number->string (u8vector-length (hmac-sha256 (string->utf8 key) (string->utf8 data))))))
                (defsyntax (mac-length stx)
                  (syntax-case stx () ((_ key data) (mac (stx-e #'key) (stx-e #'data)))))
                (def (main . args) (displayln (mac-length "key" "data")))))
            (let (bin (path-expand "macro.js" dir))
              (compile! "macro.ss" #t "-target" "js" "-exe" "-o" bin)
              (check (execute bin) => "32"))
            ;; js-sync replaces procedures of the runtime
            (write-source! "sync.ss"
              '((import :std/js)
                (export main)
                (def (try thunk) (with-catch error-message thunk))
                (def (main . args)
                  (display (js-call (vector 3 1 2) 'sort (js-sync -)))
                  (display (try (cut js-call (js-sync (cut thread-sleep! .01)) 'call)))
                  (thread-sleep! .01)
                  (displayln " end"))))
            (for-each
              (lambda (flags)
                (let (bin (path-expand "sync.js" dir))
                  (apply compile! "sync.ss" #t "-target" "js" "-exe" "-o" bin flags)
                  (check (execute bin) => "#(1 2 3)Error: would block in a synchronous call end")))
              [[] ["-full-program-optimization"]])
            ;; the compiler as a library, without gxc
            (let ((bin (path-expand "api.js" dir)) (source (path-expand "hello.ss" dir)))
              (invoke "gxi"
                ["-e" "(import :gerbil/compiler)"
                 "-e" (object->string `(compile-module ,source '(target: js output-dir: ,dir)))
                 "-e" (object->string
                       `(compile-exe ,source '(target: js output-dir: ,dir output-file: ,bin invoke-gsc: #t)))])
              (check (execute bin "a") => "(\"a\") 42"))
            ;; as in C, an error ends the program instead of starting a REPL, also before main
            (write-source! "fail.ss" '((export main) (def (main . args) (error "failed"))))
            (write-source! "fail-early.ss" '((export main) (def x (error "failed")) (def (main . args) x)))
            (for-each
              (lambda (name)
                (let (bin (path-expand "fail.js" dir))
                  (compile! name #t "-target" "js" "-exe" "-o" bin)
                  (let* ((proc (open-input-process [path: bin stderr-redirection: #t]))
                         (out (read-line proc #f)))
                    (check (process-status proc) => (* 70 256))
                    (check (string-contains out "failed") ? values))))
              ["fail.ss" "fail-early.ss"]))))

      (test-case "a signal that the host of a js program doesn't have isn't sent as 0"
        (call-with-test-compiler "gxc-js-signal"
          (lambda (dir write-source! compile!)
            (def bin (path-expand "signal.js" dir))
            (def host (path-expand "host.cjs" dir))
            (def real-time? (cond-expand (linux #t) (else #f)))
            (write-source! "signal.ss"
              '((import :std/os/signal)
                (export main)
                (def (try-kill signo)
                  (display (with-catch (lambda (e) "error ") (lambda () (kill 42 signo) "ok "))))
                (def (main . args)
                  (for-each try-kill [0 SIGTERM SIGUSR2])
                  (cond-expand (linux (for-each try-kill [SIGRTMIN SIGRTMAX])) (else (void)))
                  (force-output))))
            (compile! "signal.ss" #t "-target" "js" "-exe" "-o" bin)
            ;; a process whose kill only prints, with the signals in $SIGNALS, or with none to ask for
            (call-with-output-file host
              (cut write-string #<<END
const signals = JSON.parse(process.env.SIGNALS), real = process.getBuiltinModule ?? require;
process.getBuiltinModule = signals
  ? (name) => name === 'os' ? { ...real(name), constants: { signals } } : real(name)
  : undefined;
process.kill = (pid, signo) => { process.stdout.write(`${pid}:${signo} `); return true; };
END
                <>))
            ;; both write to the same line, in any order
            (def (run signals)
              (list-sort string<?
                (string-split (execute "env" (string-append "SIGNALS=" signals) "node" "-r" host bin) #\space)))
            ;; node has no real-time signals
            (def missing (if real-time? ["error" "error"] []))
            (check (run "{\"SIGTERM\":15,\"SIGUSR2\":12}")
                   => ["42:0" "42:12" "42:15" missing ... "ok" "ok" "ok"])
            (check (run "{\"SIGTERM\":15}") => ["42:0" "42:15" "error" missing ... "ok" "ok"])
            (check (run "null") => ["42:0" "error" "error" missing ... "ok"])
            (when real-time?
              (check (run "{\"SIGRTMIN\":34,\"SIGRTMAX\":64}")
                     => '("42:0" "42:34" "42:64" "error" "error" "ok" "ok" "ok"))))))

      (test-case "the targets have separate libraries in GERBIL_PATH"
        (call-with-test-compiler "gxc-js-library"
          (lambda (dir write-source! _)
            ;; as an installed Gerbil, which has the user's library on the load path
            (def (start . args)
              (open-process
                [path: "env" directory: dir stdout-redirection: #f
                 arguments: ["-u" "GERBIL_BUILD_PREFIX"
                             (string-append "GERBIL_HOME=" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
                             (string-append "GERBIL_PATH=" (path-expand "gerbil" dir))
                             "GERBIL_LOADPATH=" "gxc" args ...]]))
            (def (build! . args)
              (check (process-status (apply start args)) => 0))
            (def (build-both! c-args js-args)
              (let ((c (apply start c-args)) (js (apply start "-target" "js" js-args)))
                (check (process-status c) => 0)
                (check (process-status js) => 0)))
            (def where
              '(cond-expand
                 (,(compilation-target? C) (def where "C"))
                 (,(compilation-target? js) (def where "js"))))
            (def (check-programs)
              (check (execute (path-expand "program" dir)) => "C C")
              (check (execute (path-expand "program.js" dir)) => "js js"))
            (write-source! "library.ss" ['(export (rename: where library-where)) where])
            (write-source! "program.ss"
              ['(import :test/library) '(export main) where
               '(def (main . args) (displayln where " " library-where))])
            ;; without the library for js, the one for C doesn't get into the program
            (build! "library.ss")
            (check (process-status (start "-target" "js" "-exe" "-o" "program.js" "program.ss"))
                   ? (lambda (status) (not (zero? status))))
            (build! "-target" "js" "library.ss")
            (build! "-exe" "-o" "program" "program.ss")
            (build! "-target" "js" "-exe" "-o" "program.js" "program.ss")
            (check-programs)
            (delete-file-or-directory (path-expand "gerbil" dir) #t)
            (build! "-target" "js" "library.ss")
            (build! "library.ss")
            (build! "-target" "js" "-exe" "-o" "program.js" "program.ss")
            (build! "-exe" "-o" "program" "program.ss")
            (check-programs)
            (delete-file-or-directory (path-expand "gerbil" dir) #t)
            (build-both! ["library.ss"] ["library.ss"])
            (build-both! ["-exe" "-o" "program" "program.ss"] ["-exe" "-o" "program.js" "program.ss"])
            (check-programs)))))

    (when static-executables?
      (test-case "static executable"
        (let (bin (string-append (path-strip-extension program-source-file) ".static-bin"))
          (check (compile-exe program-source-file bin "-static") => 0)
          (check (execute bin) => (string-append "hello " (gerbil-system-version-string))))))

    (test-case "optimized executable"
      (let (bin (string-append (path-strip-extension program-source-file) ".opt-bin"))
        (check (compile-exe program-source-file bin "-full-program-optimization") => 0)
        (check (exe-leftovers bin) => [])
        (check (execute bin) => (string-append "hello " (gerbil-system-version-string)))))

    (when static-executables?
      (test-case "optimized static executable"
        (let (bin (string-append (path-strip-extension program-source-file) ".opt-static-bin"))
          (check (compile-exe program-source-file bin "-static" "-full-program-optimization") => 0)
          (check (execute bin) => (string-append "hello " (gerbil-system-version-string))))))))

(def make-test
  (test-suite "executable compilation with make"
    (test-case "build executable"
      (when (file-exists? gerbil-path)
        (delete-file-or-directory gerbil-path #t))
      (create-directory* gerbil-path)
      (check (invoke (path-expand "test-build-exe.ss" this-directory) []) => 0)
      (check (execute (path-expand "bin/test-program" gerbil-path))
             => (string-append "hello " (gerbil-system-version-string))))

    (when static-executables?
      (test-case "build static executable"
        (when (file-exists? gerbil-path)
          (delete-file-or-directory gerbil-path #t))
        (create-directory* gerbil-path)
        (check (invoke (path-expand "test-build-static-exe.ss" this-directory) []) => 0)
        (check (execute (path-expand "bin/test-program" gerbil-path))
               => (string-append "hello " (gerbil-system-version-string)))))

    (test-case "build optimized executable"
      (when (file-exists? gerbil-path)
        (delete-file-or-directory gerbil-path #t))
      (create-directory* gerbil-path)
      (check (invoke (path-expand "test-build-optimized-exe.ss" this-directory) []) => 0)
      (check (execute (path-expand "bin/test-program" gerbil-path))
             => (string-append "hello " (gerbil-system-version-string))))

    (when static-executables?
      (test-case "build optimized static executable"
        (when (file-exists? gerbil-path)
          (delete-file-or-directory gerbil-path #t))
        (create-directory* gerbil-path)
        (check (invoke (path-expand "test-build-optimized-static-exe.ss" this-directory) []) => 0)
        (check (execute (path-expand "bin/test-program" gerbil-path))
               => (string-append "hello " (gerbil-system-version-string)))))))
