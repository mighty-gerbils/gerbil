;;; -*- Gerbil -*-
;;; (C) Gerbil contributors
;;; Inferred return and nonreturn metadata regressions.
(import :std/test :std/source :std/io/tempfile
        :gerbil/compiler :gerbil/expander
        (only-in :gerbil/expander/ast syntax-error?))
(export return-type-test)

;; An independent producer exercises the bootstrap protocol without sharing
;; any of the prelude's type classes with the compiler.
(defstruct binder-fixture (variables callable))
(defmethod {:type binder-fixture}
  (lambda (self)
    ['forall self.variables self.callable]))
(defstruct signature-fixture (input output))
(defmethod {:cast-signature signature-fixture}
  (lambda (self project)
    [[1 [(project self.input)] #f [] #f (project self.output)]]))

(def (with-return-types thunk)
  (parameterize ((gxc#current-compile-optimizer-info (gxc#make-optimizer-info))
                 (gxc#current-compile-local-type (make-hash-table-eq))
                 (gxc#current-compile-path-type []))
    (gxc#optimizer-load-builtin-ssxi (current-expander-context))
    (thunk)))

;; Separate processes prevent provider optimizer state from satisfying consumer
;; obligations without the emitted .ssxi metadata.
(def (return-test-process expression)
  (let (process
        (open-process
         [path: "gxi" arguments: ["-e" (object->string expression)]
          stdout-redirection: #f stderr-redirection: #f]))
    (unwind-protect
      (let (status (process-status process))
        (unless (zero? status)
          (error "return inference subprocess failed" status expression)))
      (close-port process))))

(def return-type-test
  (test-suite "compiler return inference"
    (test-case "flattening constructors look up structural rules by binding ID"
      (with-return-types
       (lambda ()
         (let (rules (gxc#optimizer-info-inference-rules (gxc#current-compile-optimizer-info)))
           (gxc#inference-add-rule! rules 'deferred-rule '(Deferred test-rule found) [])
           (check (gxc#structural-rule '(flatten inspect Deferred) 'test-rule) => '(found))
           (check (gxc#structural-rule '(flatten inspect Other) 'test-rule) => #f)))))
    (test-case "structural constructors and projections survive SSI"
      (let (out (make-temporary-file-name "structural.out"))
        (def (write-module name forms)
          (call-with-output-file (path-expand name out)
            (lambda (port)
              (display "package: test\n" port)
              (for-each (lambda (form) (write form port) (newline port))
                forms))))
        (def (compile! name optimize?)
          (return-test-process
           `(begin
              (import :gerbil/compiler :gerbil/expander)
              (add-load-path! ,out)
              (compile-module ,(path-expand name out)
                '(output-dir: ,out optimize: ,optimize? keep-scm: #t)))))
        (def (find-form tree head)
          (and (pair? tree)
               (if (eq? (car tree) head) tree
                 (or (find-form (car tree) head) (find-form (cdr tree) head)))))
        (unwind-protect
          (begin
            (create-directory* out)
            (write-module "products.ss"
              '((export #t)
                ;; An independently declared observer uses the same law as force.
                (def (inspect x) (if (box? x) (inspect (unbox x)) x))
                (deftype (Deferred T) runtime: :box flatten: inspect)
                (def {T} (defer (x : T))
                  => (Deferred T)
                  (:- (box x) (Deferred T)))
                (def {T} (pending)
                  => (:- (Promise T))
                  (delay (error "no value")))
                (def {T} (pending-twins)
                  => (:- (Promise (Values T T)))
                  (delay (error "no values")))
                (def (nested-type)
                  => (Deferred (Deferred :symbol))
                  (defer 'ok))
                (def (symbol-box x) => (Box :symbol) (box x))
                ;; A library can describe its own representation using existing procedures.
                (def (replace-right! value pair) (set-cdr! pair value))
                (deftype (Entry K V) runtime: :pair predicate: (pair-of? K V)
                  accessor: (cdr Entry => V)
                  mutator: (replace-right! V Entry))
                (def (as-entry x) => (Entry :symbol :fixnum) x)
                (def {T} (box-value (b :^ (Box T))) => (:^ T) (unbox b))
                (def {K V} (entry-value (p :^ (Entry K V))) => (:^ V) (cdr p))
                (def (names xs) => (List :symbol) xs)
                (def (symbols v) => (Vector :symbol) v)
                (def {T} (first-element (v :^ (Vector T))) => (:^ T) (vector-ref v 0))
                (def (properties xs) => (PList :symbol :fixnum) xs)
                (def {K V} (first-property (xs :^ (PList K V))) => (:^ V) (cadr xs))
                (def (proper xs) => List xs)
                (def (proper-explicit xs) => (List :t) xs)
                (def (soft-list (xs :^ List)) xs)
                (def (soft-symbol (x :^ :symbol)) => (:^ :symbol) x)
                (def {A B} (soft-head (p :^ (Pair A B))) => (:^ A) (car p))
                (def (entry x) => (Pair :symbol (Box :fixnum)) (cons 'entry (box x)))))
            (compile! "products.ss" #f)
            ;; A library can supply the observer rule in its own optimizer metadata.
            (let* ((path (path-expand "test/products.ssxi" out))
                   (records (cdr (call-with-input-file path read-all))))
              (call-with-output-file path
                (lambda (port)
                  (gxc#write-ssxi 'test/products
                    ['begin records ...
                     '(declare-inference-rule test/products#inspect
                        (test/products#inspect observe-or-self box::t))]
                    port))))
            (delete-file (path-expand "products.ss" out))
            (write-module "entries.ss"
              '((import :gerbil/runtime/hash)
                (export #t)
                (deftype (Packet T) runtime: :box predicate: (packet-of? T))
                (def (packet-of? pred x) (and (box? x) (pred (unbox x))))
                (def {T} (size (v : (Vector T))) (vector-length v))
                (def {T} (accept (p :~ identity : (Packet T))) 'ok)
                (def {T} (invoke (f : (Fn () T))) => T (f))
                (def {R} (invoke-key (f : (Fn (:fixnum) R)) key: (n : :fixnum := 3))
                  => R
                  (f n))
                (def {R T ...} (invoke-many (f : (Fn (T ...) R)) (args : T) ...)
                  => (:- R)
                  (apply f args))
                (def (invoke-symbol (f : (Fn (:symbol) :t))) (f 'key))
                (def (invoke-dynamic (f : (Fn (:symbol) :t)) value) (f value))
                (def (observe-and-invoke (f : (Fn (:symbol) :t))) (eq? f #f) (f 'key))
                (def (invoke-later (f : (Fn (:symbol) :t))) (lambda () (f 'key)))
                (interface Events
                  (visit (handler : (Fn (:symbol) :t)))
                  (subscribe (handler : (Fn (:symbol) :t))))
                (defstruct EventSource ((events : Events) dynamic))
                (def (invoke-and-return (f : (Fn (:symbol) :t))) (f 'key) f)
                (defstruct Holder ((proc : (Fn (:symbol) :t))))
                (defstruct Formatter ((render : (Fn (:symbol) :string))))
                (definstance Formatters (Table :symbol (Fn (:symbol) :string)))
                (def (format-with (render : (Fn (:symbol) :string)))
                  => :string
                  (render 'ok))
                (def (invoke-and-store (f : (Fn (:symbol) :t))) (f 'key) (make-Holder f))
                (def (symbol-identity (x : :symbol)) x)
                (def (accept-key? x) (eq? x 'accepted))
                (def (key-identity (x :~ accept-key? : :symbol)) x)
                (def* first-or-second (((x : :symbol)) x) (((x : :symbol) y) y))
                (def {T} (hint (v :^ (Vector T))) 'ok)))
            (write-module "higher-order-calls.ss"
              '((import :test/entries
                        (rename-in (only-in :gerbil/runtime/interface cast-to) (cast-to runtime-cast-to)))
                (export #t)
                (defstruct Source ())
                (def (key-default) => :fixnum (invoke-key (lambda ((n : :fixnum)) n)))
                (def (key-given n) => :fixnum (invoke-key (lambda ((n : :fixnum)) n) key: n))
                (def (invoke-empty) => :fixnum (invoke-many (lambda () 42)))
                (def renamed invoke-many
                  : (Fn {S U ...} ((Fn (U ...) S) U ...) S))
                (def (invoke-renamed) => :string (renamed (lambda (x) "ok") 42))
                (def (invoke-pair)
                  => :string
                  (invoke-many (case-lambda ((x) 42) ((x y) "ok")) 1 'two))
                (def (invoke-indirect f args) (apply invoke-many f args))
                (def (known-render)
                  (let (render (lambda () "ok") : (Fn () :string))
                    (render)))
                (def (replace-render next)
                  (let (render (lambda () "ok") : (Fn () :string))
                    (set! render next)
                    (render)))
                (def (format-slot (fmt : Formatter))
                  => :string
                  (fmt.render 'ok))
                (def (format-accessor (fmt : Formatter))
                  => :string
                  ((Formatter-render fmt) 'ok))
                (def (format-ref (formats : Formatters))
                  => :string
                  (cond
                   ((formats.ref 'show #f) => (lambda (render) (render 'ok)))
                   (else "missing")))
                (def (rebind-render (formats : Formatters))
                  (let (render (formats.ref 'show #f))
                    (set! render (lambda (_) 42))
                    (render 'ok)))
                (defmethod {visit Source} (lambda (_ handler) (handler 'key)) interface: Events)
                (defmethod {subscribe Source} (lambda (_ handler) handler) interface: Events)
                (defstruct (DeferredSource Source) ())
                (defmethod {visit DeferredSource}
                  (lambda (_ handler) (lambda () handler)) interface: Events)
                (def (visit source) (Events-visit source symbol-identity))
                (def (stored-events source) (Events (EventSource-events source)))
                (def (dynamic-events source) (Events (EventSource-dynamic source)))
                (def (cast-with descriptor obj) (cast descriptor obj))
                (def (cast-like (view : Events) obj) => Events (cast-to view obj))
                (def (same-view (view : Events) (obj : Events)) (cast-to view obj))
                (def (imported-same-view (view : Events) (obj : Events)) (runtime-cast-to view obj))
                (def (wrap-source (view : Events) (obj : Source)) (cast-to view obj))
                (def (dynamic-view view obj) (cast-to view obj))
                (def (produced-views produce)
                  (cast-to (Events (produce 'exemplar)) (Events (produce 'object))))
                (def (cast-produced producer) (Events (producer)))
                (def (subscribe source) (source.Events::subscribe symbol-identity))
                (def (known) (invoke-symbol symbol-identity))
                (def (partial x) (invoke-dynamic symbol-identity x))
                (def (literal) (invoke-symbol (lambda ((x : :symbol)) x)))
                (def (proved-case) (invoke-symbol first-or-second))
                (def (checked-case x) (invoke-dynamic first-or-second x))
                (def (refined) (invoke-symbol key-identity))
                (def (stored) (Holder-proc (invoke-and-store symbol-identity)))
                (def (exposed) (invoke-and-return symbol-identity))))
            ;; No import or signature for these calls. Each public entry must
            ;; protect itself even if the body never inspects the argument.
            (write-module "raw-client.ss"
              '((export raw-size raw-accept raw-invoke raw-hint raw-forward)
                (extern (size test/entries#size) (accept test/entries#accept)
                        (invoke test/entries#invoke) (hint test/entries#hint)
                        (forward test/entries#invoke-and-return))
                (def (raw-forward) (forward (lambda ((x : :symbol)) x)))
                (def (raw-size x) (size x))
                (def (raw-accept x) (accept x))
                (def (raw-invoke x) (invoke x))
                (def (raw-hint x) (hint x))))
            ;; Only the imported producer mentions Entry. A fresh compiler
            ;; still has to check the write without a local type declaration.
            (write-module "component-client.ss"
              '((import (only-in :test/products as-entry replace-right!))
                (export write-only)
                (def (write-only p value receiver)
                  (replace-right! (value) (as-entry (receiver p))))))
            (write-module "consumer.ss"
              '((import (rename-in :test/products (replace-right! update-right!)))
                (export #t)
                (def pending-symbol (pending)
                  : (Promise :symbol))
                (def pending-any (pending))
                (def (default-result) => (Promise :t) pending-any)
                (def (pending-fixnum) => (Promise :fixnum) (pending))
                (def (read-branch p q select?)
                  (let (target (if select? (as-entry p) (as-entry q)))
                    (set-cdr! target 'invalid)
                    (cdr target)))
                (def (inspect-nested) => :symbol (inspect (defer (defer 'ok))))
                (def (force-scalar) => :fixnum (force 42))
                (def (force-nested) => :fixnum
                  (force (make-promise (lambda () (make-atomic-promise (lambda () 42))))))
                (def (force-opaque f) (force (make-promise f)))
                (def (force-with-cleanup)
                  => (Values :symbol :fixnum)
                  (with-unwind-protect! (lambda () (values 'tag 7)) void))
                (def (input-vector path)
                  => :vector
                  (call-with-input-file path
                    (lambda (port)
                      (let loop ((chars []))
                        (let (ch (read-char port))
                          (if (eof-object? ch) (list->vector chars)
                            (loop (cons ch chars))))))))
                (def (input-tuple)
                  => (Values :symbol :fixnum)
                  (call-with-input-string ""
                    (case-lambda
                      (() #f)
                      ((port) (values 'tag 7)))))
                (def (input-thunk)
                  => :symbol
                  (with-input-from-string "" (lambda () 'done)))
                (def (output-buffer)
                  => :string
                  (call-with-output-string (lambda (port) (display "ok" port) 'ignored)))
                (def (force-tuple) => (Values :symbol :fixnum)
                  (force (delay (values 'tag 7))))
                (def (protected) => :symbol (unwind-protect 'ok (void)))
                (def (boxed-number) => :fixnum (unbox (box 7)))
                (def (soft-box-result x) => :symbol (box-value (symbol-box x)))
                (def (soft-entry-result x) => :fixnum (entry-value (: x (Entry :symbol :fixnum))))
                (def (checked-soft-call) => :symbol (soft-symbol 'key))
                (def (checked-first v) => :symbol (first-element (symbols v)))
                (def (replace (v : (Vector :symbol)) value)
                  (vector-set! v 0 value)
                  (vector-ref v 0))
                (def (write-vector-alias (v : (Vector :symbol)) alias)
                  (vector-set! alias 0 42)
                  (vector-ref v 0))
                (def (reread-vector (v : volatile: (Vector :symbol)) mutate)
                  (mutate)
                  (vector-ref v 0))
                (def (checked-soft-head p)
                  => :symbol
                  (soft-head (: p (Pair :symbol :fixnum))))
                (def (fresh-field x) => :fixnum (cdr (cons x 7)))
                (def (recursive-product) (cons 'key (recursive-product)))
                (def (contents (b : (Box :symbol))) => :symbol (unbox b))
                (def (write-entry (p : (Entry :symbol :fixnum)) x)
                  (update-right! x p)
                  (cdr p))
                (def (untyped-store)
                  (let* ((b (box #f)) (p (cons #f #f)) (alias b))
                    (set-box! alias 42)
                    (set-cdr! p (unbox b))
                    (cdr p)))
                (def (write-alias p value)
                  (let-values (((target) (as-entry p)))
                    (let-values (((alias) target))
                      (update-right! value alias))))
                (def (shadowed-read (b : (Box :symbol)))
                  (let ((unbox (lambda (_) 42))) (unbox b)))
                (def (head (p : (Pair :symbol :fixnum))) (car p))
                (def (reread (p : volatile: (Pair :symbol :fixnum)) mutate)
                  => :symbol
                  (mutate)
                  (car p))))
            (for-each
             (lambda (optimize?)
               (for-each
                (lambda (form)
                  (write-module "bad-soft.ss" ['(import (only-in :test/products symbol-box defer Deferred pending-twins)) form])
                  (return-test-process
                   `(begin
                      (import :gerbil/compiler (only-in :gerbil/expander/ast syntax-error?))
                      (add-load-path! ,out)
                      (unless (with-catch syntax-error?
                                (lambda ()
                                  (compile-module ,(path-expand "bad-soft.ss" out)
                                    '(output-dir: ,out optimize: ,optimize? invoke-gsc: #f))
                                  #f))
                        (error "Expected compiler to reject declaration" ',form)))))
                '((deftype (Invalid T) runtime: :box accessor: (unbox Invalid => Missing))
                  (deftype (Invalid T) runtime: :box mutator: (set-box! _ T))
                  (def (hard (x :^ :string)) => :string x)
                  (def (wrong (x :^ :string)) => (:^ :fixnum) x)
                  (def (cast x) (:^ x List))
                  (def (wrong-store)
                    (let-values (((target) (symbol-box 'ok)))
                      (set-box! target 42)))
                  (def (wrong-head (xs : (List :string))) (set-car! xs 42))
                  (def (wrong-index (xs : (List :string))) (list-set! xs 0 42))
                  (def (wrong-tail (xs : (List :string))) (set-cdr! xs 42))
                  (def (wrong-key (xs : (PList :symbol :fixnum))) (set-car! xs 42))
                  (def (wrong-pair (p : (Pair :string :symbol))) (set-cdr! p 42))
                  (def (wrong-vector (v : (Vector :symbol))) (vector-set! v 0 42))
                  (def (wrong-force) => :symbol (force (make-promise (lambda () 42))))
                  (def (wrong-input-result)
                    => :symbol
                    (call-with-input-file "unused" (lambda (port) 42)))
                  (def wrong-input (defer 42) : (Deferred :symbol))
                  (def wrong-repeat (pending-twins) : (Promise (Values :symbol :fixnum)))
                  (def (erased (p : :promise)) => :fixnum (force p))))
               (compile! "component-client.ss" optimize?)
               (compile! "consumer.ss" optimize?)
               (compile! "entries.ss" optimize?)
               (compile! "higher-order-calls.ss" optimize?)
               (when optimize?
                 (let (forms (call-with-input-file (path-expand "test/higher-order-calls~0.scm" out) read-all))
                   (def (passed name target)
                     (alet (call (find-form (find-form forms name) target)) (cadr call)))
                   (for-each
                    (lambda (name)
                      (let (body (find-form forms name))
                        (check (and (find-form body 'test/entries#__invoke-key__%) #t) => #t)
                        (check (find-form body 'test/entries#__invoke-key) => #f)))
                    '(test/higher-order-calls#key-default test/higher-order-calls#key-given))
                   (for-each
                    (lambda (name)
                      (let (body (find-form forms name))
                        (check (and (find-form body 'test/entries#__invoke-many)
                                    (not (find-form body 'procedure?))
                                    (not (find-form body '##apply))) => #t)))
                    '(test/higher-order-calls#invoke-empty test/higher-order-calls#invoke-pair))
                   (let (body (find-form forms 'test/higher-order-calls#known-render))
                     (check (and body (not (find-form body 'string?))) => #t))
                   (let ((typed (find-form forms 'test/higher-order-calls#stored-events))
                         (dynamic (find-form forms 'test/higher-order-calls#dynamic-events)))
                     (check (and typed (not (find-form typed '##structure-direct-instance-of?))
                                 (not (find-form typed 'cast-adapt)) (not (find-form typed 'cast))) => #t)
                     (check (and (find-form dynamic '##structure-direct-instance-of?)
                                 (find-form dynamic 'cast-adapt) #t) => #t)
                     (check (and (find-form (find-form forms 'test/higher-order-calls#cast-with) 'cast) #t) => #t))
                   (let ((same (find-form forms 'test/higher-order-calls#__same-view))
                         (imported (find-form forms 'test/higher-order-calls#__imported-same-view))
                         (known (find-form forms 'test/higher-order-calls#__wrap-source))
                         (unknown (find-form forms 'test/higher-order-calls#__cast-like))
                         (dynamic (find-form forms 'test/higher-order-calls#dynamic-view)))
                     (for-each
                      (lambda (body)
                        (check (and body (not (ormap (cut find-form body <>)
                                                '(cast-to __cast-to cast cast-adapt ##structure-direct-instance-of?)))) => #t))
                      [same imported])
                     (check (and (find-form known 'cast-adapt)
                                 (not (find-form known '##structure-direct-instance-of?))) => #t)
                     (check (and (find-form unknown '##structure-direct-instance-of?)
                                 (find-form unknown 'cast-adapt) #t) => #t)
                     (check (and (find-form dynamic 'cast-to) #t) => #t))
                   (check (find-form (find-form forms 'test/higher-order-calls#visit) 'test/entries#__symbol-identity) => #f)
                   (check (and (find-form (find-form forms 'test/higher-order-calls#subscribe) 'test/entries#symbol-identity) #t) => #t)
                   (check (passed 'test/higher-order-calls#known 'test/entries#__invoke-symbol)
                          => 'test/entries#__symbol-identity)
                   (check (passed 'test/higher-order-calls#proved-case 'test/entries#__invoke-symbol)
                          => 'test/entries#__first-or-second__case0)
                   (check (passed 'test/higher-order-calls#checked-case 'test/entries#__invoke-dynamic)
                          => 'test/entries#__first-or-second__case0)
                   (check (find-form (find-form forms 'test/higher-order-calls#refined)
                                     'test/entries#__key-identity) => #f)
                   (let (body (find-form forms 'test/higher-order-calls#literal))
                     ;; The lambda may be bound once and passed through local aliases.
                     (check (and (find-form body 'test/entries#__invoke-symbol)
                                 (find-form (cdr (find-form body 'lambda)) 'lambda) #t) => #t)
                     (check (find-form body 'symbol?) => #f)))
                 (return-test-process
                  `(begin
                     (add-load-path! ,out)
                     (eval '(import :test/higher-order-calls :test/entries))
                     (unless (eval '(and (eq? (stored) symbol-identity)
                                         (eq? (exposed) symbol-identity)
                                         (with-catch (lambda (_) #t) (lambda () (refined) #f))))
                       (error "Procedure argument lost its identity or entry check"))))
                 (let ((ssi (call-with-input-file (path-expand "test/entries.ssi" out) read-all))
                       (ssxi (path-expand "test/entries.ssxi" out)))
                   (check (find-form ssi 'declare-higher-order-summary) => #f)
                   (let (records (call-with-input-file ssxi read-all))
                     (check (and (member '(declare-higher-order-summary test/entries#__invoke-symbol
                                            (escapes: ())) records) #t) => #t)
                     (check (and (member '(declare-higher-order-summary test/entries#__invoke-dynamic
                                            (escapes: ())) records) #t) => #t)
                     (check (and (member '(declare-higher-order-summary test/entries#__observe-and-invoke
                                            (escapes: ())) records) #t) => #t)
                     (check (and (member '(declare-higher-order-summary test/entries#__invoke-later
                                            (escapes: (0))) records) #t) => #t))
                   ;; Absence of an optional summary must retain the checked entry.
                   (let (records (cdr (call-with-input-file ssxi read-all)))
                     (call-with-output-file ssxi
                       (lambda (port)
                         (gxc#write-ssxi 'test/entries
                           (cons 'begin (filter (lambda (r) (not (eq? (car r) 'declare-higher-order-summary)))
                                               records))
                           port))))
                   (compile! "higher-order-calls.ss" optimize?)
                   (let* ((forms (call-with-input-file (path-expand "test/higher-order-calls~0.scm" out) read-all))
                          (known (find-form forms 'test/higher-order-calls#known)))
                     (check (find-form known 'test/entries#__symbol-identity) => #f)
                     (check (and (find-form known 'test/entries#symbol-identity) #t) => #t))))
               (compile! "raw-client.ss" optimize?)
               (return-test-process
                `(begin
                   (add-load-path! ,out)
                   (import :gerbil/expander)
                   (eval '(import :test/products :test/consumer :test/component-client))
                   (eval '(import :test/entries :test/raw-client :test/higher-order-calls
                                  :gerbil/runtime/hash
                                  (only-in :gerbil/runtime/error ContractViolation?)))
                   (unless (eval '(and (eq? (known) 'key)
                                       (eq? (literal) 'key)
                                       (= (key-default) 3)
                                       (= (key-given 42) 42)
                                       (with-catch ContractViolation? (lambda () (key-given 'bad) #f))
                                       (= (invoke-empty) 42)
                                       (equal? (invoke-pair) "ok")
                                       (equal? (invoke-renamed) "ok")
                                       (equal? (invoke-indirect list '(1 two)) '(1 two))
                                       (with-catch ContractViolation? (lambda () (invoke-indirect #f []) #f))
                                       (equal? (known-render) "ok")
                                       (let (formats (:> Formatters (make-hash-table-eq)))
                                         (and (equal? (format-ref formats) "missing")
                                              (begin (hash-put! formats 'show symbol->string)
                                                     (equal? (format-ref formats) "ok"))
                                              (= (rebind-render formats) 42)
                                              (begin (hash-put! formats 'show (lambda (_) 42))
                                                     (with-catch ContractViolation?
                                                       (lambda () (format-ref formats) #f)))))
                                       (with-catch ContractViolation? (lambda () (replace-render (lambda () 42)) #f))
                                       (let (fmt (Formatter symbol->string))
                                         (and (equal? (format-with symbol->string) "ok")
                                              (equal? (format-slot fmt) "ok")
                                              (equal? (format-accessor fmt) "ok")))
                                       (let* ((bad (lambda (_) 42)) (fmt (Formatter bad)))
                                         (and (with-catch ContractViolation? (lambda () (format-with bad) #f))
                                              (with-catch ContractViolation? (lambda () (format-slot fmt) #f))
                                              (with-catch ContractViolation? (lambda () (format-accessor fmt) #f))))
                                       (eq? (visit (Events (Source))) 'key)
                                       (let* ((raw (Source)) (wrapped (Events raw)) (calls 0))
                                         (def (produce x) (set! calls (1+ calls)) x)
                                         (and (eq? (cast-produced (cut produce wrapped)) wrapped)
                                              (Events? (cast-produced (cut produce raw)))
                                              (eq? (cast-with Events::interface wrapped) wrapped)
                                              (with-catch interface-cast-error?
                                                (lambda () (cast-produced (cut produce 42)) #f))
                                              (= calls 3)))
                                       (let* ((raw (Source)) (wrapped (Events raw)) (seen []))
                                         (def (produce which) (set! seen (cons which seen)) wrapped)
                                         (and (eq? (same-view wrapped wrapped) wrapped)
                                              (Events? (wrap-source wrapped raw))
                                              (eq? (cast-like wrapped wrapped) wrapped)
                                              (eq? (produced-views produce) wrapped)
                                              (equal? seen '(object exemplar))))
                                       (eq? (subscribe (Source)) symbol-identity)
                                       (let (saved ((visit (Events (DeferredSource)))))
                                         (and (eq? saved symbol-identity)
                                              (with-catch ContractViolation? (lambda () (saved 42) #f))))
                                       (eq? (exposed) symbol-identity)
                                       (eq? (stored) symbol-identity)
                                       (eq? (proved-case) 'key)
                                       (eq? (checked-case 'ok) 'ok)
                                       (with-catch ContractViolation? (lambda () (refined) #f))
                                       (with-catch ContractViolation? (lambda () (checked-case 42) #f))
                                       (with-catch ContractViolation? (lambda () (partial 42) #f))
                                       (= (raw-size '#(a 2)) 2)
                                       (with-catch ContractViolation? (lambda () (raw-size 42) #f))
                                       (eq? (raw-accept (box #f)) 'ok)
                                       (with-catch ContractViolation? (lambda () (raw-accept 42) #f))
                                       (= (raw-invoke (lambda () 7)) 7)
                                       (with-catch ContractViolation? (lambda () (raw-invoke 42) #f))
                                       (with-catch wrong-number-of-arguments-exception?
                                         (lambda () (raw-invoke (lambda (x) x)) #f))
                                       (let (f (lambda ((x : :symbol)) x))
                                         (and (eq? f (invoke-and-return f))
                                              (eq? (invoke-symbol f) 'key)))
                                       (with-catch ContractViolation?
                                         (lambda ()
                                           (invoke-dynamic (lambda ((x : :symbol)) x) 42)
                                           #f))
                                       (with-catch ContractViolation? (lambda () ((raw-forward) 42) #f))
                                       (eq? (raw-hint 42) 'ok)))
                     (error "Incorrect hard or soft contract through extern" ,optimize?))
                   (def (result-signature id)
                     (call-method (runtime-binding-type (resolve-identifier id))
                       ':implementation-signature (lambda (type) (call-method type ':type))))
                   (unless (eval '(equal? (result-signature #'proper) (result-signature #'proper-explicit)))
                     (error "Bare List and (List :t) have different signatures"))
                   (def (rejected? thunk)
                     (with-catch (lambda (_) #t) (lambda () (thunk) #f)))
                   (for-each (lambda (form)
                               (unless (eval form)
                                 (error "Structural operation failed" form ,optimize?)))
                             '((eq? (head (cons 'key 1)) 'key)
                                (eq? (checked-soft-call) 'key)
                                (eq? (checked-first '#(key)) 'key)
                                (eq? (first-element '#(key 42)) 'key)
                                (rejected? (lambda () (first-element '#())))
                                (rejected? (lambda () (symbols '#(key 42))))
                                (rejected? (lambda () (symbols (u8vector 1))))
                                (let (v (vector 'key))
                                  (and (eq? (replace v 'new) 'new)
                                       (rejected? (lambda () (replace v 42)))
                                       (eq? (vector-ref v 0) 'new)))
                                (let (v (vector 'key))
                                  (rejected? (lambda () (write-vector-alias v v))))
                                (let (v (vector 'key))
                                  (rejected? (lambda () (reread-vector v (lambda () (vector-set! v 0 42))))))
                                (eq? (checked-soft-head (cons 'key 1)) 'key)
                                (eq? (soft-list 'dotted) 'dotted)
                                (= (soft-symbol 42) 42)
                                (= (soft-head (cons 42 'untyped-tail)) 42)
                                (equal? (proper '(a 1)) '(a 1))
                                (rejected? (lambda () (proper '(a . b))))
                                (eq? (contents (symbol-box 'ok)) 'ok)
                                (= (boxed-number) 7)
                                (= (untyped-store) 42)
                                (let ((p (cons 'key 1)) (log []))
                                  (and (rejected? (lambda ()
                                                    (write-only p
                                                      (lambda () (set! log (cons 'value log)) 'wrong)
                                                      (lambda (p) (set! log (cons 'receiver log)) p))))
                                       (equal? log '(receiver value))
                                       (= (cdr p) 1)))
                                (rejected? (lambda () (read-branch (cons 'a 1) (cons 'b 2) #t)))
                                (let (p (cons 'key 1))
                                  (write-alias p 2)
                                  (write-alias p 3)
                                  (and (rejected? (lambda () (write-alias p 'wrong)))
                                       (= (cdr p) 3)))
                                (eq? (soft-box-result 'ok) 'ok)
                                (= (soft-entry-result '(key . 3)) 3)
                                (= (box-value (box 42)) 42)
                                (= (shadowed-read (box 'ok)) 42)
                                (let (p (cons 'key 1))
                                  (and (= (write-entry p 2) 2)
                                       (rejected? (lambda () (write-entry p 'wrong)))
                                       (= (cdr p) 2)))
                                (eq? (inspect-nested) 'ok)
                                (eq? (inspect (nested-type)) 'ok)
                                (equal? (values->list (force-with-cleanup)) '(tag 7))
                                (equal? (values->list (input-tuple)) '(tag 7))
                                (eq? (input-thunk) 'done)
                                (equal? (output-buffer) "ok")
                                (let* ((runs 0)
                                       (inner (make-promise (lambda () (set! runs (1+ runs)) 7)))
                                       (outer (make-atomic-promise (lambda () (values 'tag inner)))))
                                  (and (zero? runs)
                                       (eq? (values-ref (force outer) 1) inner)
                                       (zero? runs)
                                       (= (force inner) (force inner) 7)
                                       (= runs 1)))
                                (= (force-scalar) 42)
                                (= (force-nested) 42)
                                (eq? (force-opaque (lambda () 'dynamic)) 'dynamic)
                                (equal? (values->list (force-tuple)) '(tag 7))
                                (eq? (protected) 'ok)
                                (= (fresh-field 'unused) 7)
                                (equal? (names '(one two)) '(one two))
                                (let (xs (list 'one 1 'two 2))
                                  (eq? (properties xs) xs))
                                (rejected? (lambda () (properties '(one 1 two))))
                                (rejected? (lambda () (properties '(one two))))
                                (= (first-property '(one 1 . unvisited)) 1)
                                (rejected? (lambda () (first-property '())))
                                (rejected? (lambda () (names '(one 2))))
                                (rejected? (lambda () (names '(one . two))))
                                (let (xs (list 'one))
                                  (set-cdr! xs xs)
                                  (rejected? (lambda () (names xs))))
                                (= (unbox (cdr (entry 3))) 3)
                                (rejected? (lambda () (entry 'wrong)))
                                (rejected? (lambda () (contents (box 3))))
                                (let (p (cons 'key 1))
                                  (rejected? (lambda () (reread p (lambda () (set-car! p 3)))))))))))
             '(#f #t)))
          (when (file-exists? out)
            (delete-file-or-directory out #t)))))
    (test-case "exact Values through a separately compiled SSI"
      (let (out (make-temporary-file-name "values.out"))
        (def (source! name forms)
          (call-with-output-file (path-expand name out)
            (lambda (port)
              (display "package: test\n" port)
              (for-each (lambda (form) (write form port) (newline port))
                forms))))
        (def (compile! name optimize?)
          (return-test-process
           `(begin
              (import :gerbil/compiler :gerbil/expander)
              (add-load-path! ,out)
              (compile-module ,(path-expand name out)
                '(output-dir: ,out optimize: ,optimize? keep-scm: #t)))))
        (def (contains? tree symbol)
          (or (eq? tree symbol)
              (and (pair? tree)
                   (or (contains? (car tree) symbol) (contains? (cdr tree) symbol)))))
        (def (definition tree name)
          (and (pair? tree)
               (if (eq? (car tree) 'define)
                 (and (eq? (cadr tree) name) tree)
                 (or (definition (car tree) name) (definition (cdr tree) name)))))
        (unwind-protect
          (begin
            (create-directory* out)
            (source! "entries.ss"
              '((export #t)
                (def (entry) => (Values :symbol :fixnum) (values 'tag 7))
                (def (empty) => (Values) (values))
                (def {T} (twice (x : T)) => (Values T T) (values x x))
                (def {R} (forward (x : R)) => R (values x))))
            ;; A rebuild replaces the previous sidecar even at -O0.
            (create-directory* (path-expand "test" out))
            (call-with-output-file (path-expand "test/entries.ssxi" out)
              (lambda (port)
                (gxc#write-ssxi 'test/entries '(begin) port)))
            (compile! "entries.ss" #f)
            (check (pair? (cdr (call-with-input-file (path-expand "test/entries.ssxi" out) read-all))) => #t)
            (source! "project.ss"
              '((import :test/entries)
                (export #t)
                (def (project)
                  => (Values :fixnum)
                  (let (r (forward (values (entry))))
                    (let-values (((_ n) r)) n)))
                (def (tail)
                  (let-values (((key . tail) (entry))) tail))
                (def (zero)
                  (let-values ((() (empty))) 'ok))
                ;; The result equation contains itself. Compilation must converge.
                (def (recursive-tuple) (values (recursive-tuple) 1))
                (def (repeated)
                  => :symbol
                  (let-values (((a b) (twice 'key))) b))
                (def (changed v)
                  (let (r (entry))
                    (set! r v)
                    (let-values (((k n) r)) n)))
                (def (as-entry value) (: value (Values :symbol :fixnum)))
                (def (folded (n : :fixnum) fallback)
                  (let-values (((k v) (if (fixnum? n) (entry) (fallback)))) v))
                (def (opaque f)
                  (let-values (((k v) (f))) v))))
            (for-each
             (lambda (optimize?)
               (for-each
                (lambda (form)
                  (source! "bad-entry.ss" [(quote (import :test/entries)) form])
                  (return-test-process
                   `(begin
                      (import :gerbil/compiler :gerbil/expander
                              (rename-in (only-in :gerbil/expander/ast syntax-error?)
                                         (syntax-error? values-rejection?)))
                      (add-load-path! ,out)
                      (unless (with-catch values-rejection?
                                (lambda ()
                                  (compile-module ,(path-expand "bad-entry.ss" out)
                                    '(output-dir: ,out optimize: ,optimize? invoke-gsc: #f))
                                  #f))
                        (error "Accepted incompatible Values declaration or receiver" ',form)))))
                '((def (wrong-type) => (Values :symbol :string) (values 'a 1))
                  (def (wrong-count) (let-values (((a b c) (entry))) a))
                  (def (expected-zero) (let-values ((() (entry))) 'wrong))))
               (compile! "project.ss" optimize?)
               (return-test-process
                `(begin
                   (import :gerbil/expander)
                   (add-load-path! ,out)
                   (eval '(import :test/project))
                   (unless (eval '(and (= (project) 7) (equal? (tail) '(7)) (eq? (zero) 'ok)
                                       (eq? (repeated) 'key)
                                       (= (folded 1 (lambda () (error "unreachable"))) 7)
                                       (with-catch (lambda (_) #t) (lambda () (changed 1) #f))
                                       (equal? (values->list (as-entry (values 'k 1))) '(k 1))
                                       (with-catch (lambda (_) #t)
                                         (lambda () (as-entry (values 'k 'wrong)) #f))
                                       (with-catch (lambda (_) #t)
                                         (lambda () (opaque (lambda () (values))) #f))))
                     (error "Incorrect multiple-value projection"))))
               (when optimize?
                 (let* ((forms (call-with-input-file (path-expand "test/project~0.scm" out) read-all))
                        (known (definition forms 'test/project#project))
                        (folded (definition forms 'test/project#__folded))
                        (opaque (definition forms 'test/project#opaque)))
                   (check (contains? known '##values-ref) => #t)
                   (check (contains? known '##values-length) => #f)
                   (check (contains? folded '##values-ref) => #t)
                   (check (contains? folded '##values-length) => #f)
                   (check (contains? (definition forms 'test/project#tail) '##values?) => #f)
                   (check (contains? opaque '##values-length) => #t))))
             '(#f #t)))
          (when (file-exists? out)
            (delete-file-or-directory out #t)))))
    (test-case "quantified signature projection uses the producer's protocol"
      (let* ((outer (box 'R))
             (inner (box 'R))
             (inner-signature (make-binder-fixture [inner] (make-signature-fixture outer inner)))
             (provider (make-binder-fixture [outer] (make-signature-fixture inner-signature outer))))
        (check (gxc#optimizer-meta-type-expression 'test provider)
               => '(forall 1 (fn (1 ((forall 1 (fn (1 ((parameter 1 0)) #f () #f (parameter 0 0)))))
                                   #f () #f (parameter 0 0)))))))
    (test-case "variadic Fn positions stay distinct and agree across repetitions"
      (def term
        '(forall 2 (fn (1 ((fn (1 ((repeat (parameter 0 1)) (parameter 0 0)) #f () #f (parameter 0 0)))
                          (repeat (soft (parameter 0 1)))) #f () #f (parameter 0 0)))))
      (def type (gxc#optimizer-resolve-type-expression 'test term))
      (def params (gxc#!forall-parameters type))
      (def arm (car (gxc#!fn-arms (gxc#instantiate-quantified-type 'test type params))))
      (def (expand n) (gxc#expand-variadic-arm arm (cadr params) n))
      (check (gxc#optimizer-type-expression type) => term)
      (check (gxc#!fn-arm-minimum (expand 0)) => 1)
      (with ([[_ [arity inputs . _]] [_ a] [_ b]] (gxc#!fn-arm-positional (expand 2)))
        (check arity => 3)
        (check (eq? a b) => #f)
        (check (andmap eq? inputs [a b (car params)]) => #t)
        (check (eq? a (cadr (cadr (gxc#!fn-arm-positional (expand 2))))) => #f)))
    (test-case "quantified Fn transport retains lexical parameter identity"
      (def term
        '(forall 1 (fn (1 ((forall 1 (fn (1 ((parameter 1 0)) #f () #f (parameter 0 0)))))
                          #f ((key: #f (nullable (parameter 0 0)))) #f (parameter 0 0)))))
      (def type (gxc#optimizer-resolve-type-expression 'test term))
      (def outer (car (gxc#!forall-parameters type)))
      (def outer-arm (cadr (gxc#!forall-body type)))
      (def inner (car (cadr outer-arm)))
      (def inner-arm (cadr (gxc#!forall-body inner)))
      (check (eq? (car (cadr inner-arm)) outer) => #t)
      (check (eq? (last inner-arm) (car (gxc#!forall-parameters inner))) => #t)
      (check (gxc#!type-subtype? (last inner-arm) outer) => #f)
      (check (eq? (last outer-arm) outer) => #t)
      (let* ((copy (gxc#optimizer-resolve-type-expression 'test term))
             (copy-inner (car (cadr (cadr (gxc#!forall-body copy))))))
        (check (eq? outer (car (gxc#!forall-parameters copy))) => #f)
        (check (equal? type copy) => #t)
        ;; Each inner signature captures a different outer variable.
        (check (equal? inner copy-inner) => #f))
      (check-exception (gxc#optimizer-type-expression outer) syntax-error?)
      ;; Local signatures can refer to an enclosing type parameter through
      ;; a nullable Fn. Only a closed signature can cross a module boundary.
      (with-return-types
        (lambda ()
          (let* ((expr ['nullable ['fn [1 [outer] #f [] #f outer]]])
                 (proc (gxc#optimizer-resolve-type-expression 'test expr)))
            (check (gxc#optimizer-type-expression proc #t) => expr)
            (check-exception (gxc#optimizer-type-expression proc) syntax-error?))))
      (check (gxc#optimizer-type-expression inner #t)
             => ['forall 1 ['fn [1 [outer] #f [] #f '(parameter 0 0)]]])
      (check-exception (gxc#optimizer-type-expression inner) syntax-error?)
      (check (gxc#optimizer-type-expression type) => term)
      (check (call-method type 'typedecl) => ['@type term])
      (let* ((specialized (gxc#instantiate-quantified-type 'test type '(symbol::t)))
             (arm (car (gxc#!fn-arms specialized)))
             (nested (car (gxc#!fn-arm-positional arm))))
        (check (gxc#!fn-arm-result arm) => 'symbol::t)
        (check (gxc#!fn-arm-keywords arm) => '((key: #f (nullable symbol::t))))
        (check (gxc#optimizer-type-expression nested)
               => '(forall 1 (fn (1 (symbol::t) #f () #f (parameter 0 0))))))
      (check-exception (gxc#instantiate-quantified-type 'test type []) syntax-error?)
      (check-exception (gxc#optimizer-resolve-type-expression 'test '(parameter 0 0))
                       syntax-error?)
      (check-exception (gxc#optimizer-resolve-type-expression 'test
                         '(forall 1 (fn (0 () #f () #f (parameter 0 1)))))
                       syntax-error?)
      (let (path (make-temporary-file-name "quantified.ssxi"))
        (unwind-protect
          (begin
            (call-with-output-file path
              (lambda (port)
                (gxc#write-ssxi 'provider ['declare-type 'provider#run (call-method type 'typedecl)]
                                port)))
            (return-test-process
             `(begin
                (import :gerbil/compiler)
                (gxc#optimizer-info-init!)
                (gxc#read-ssxi! ,path 'provider)
                (let* ((generic (gxc#optimizer-lookup-type 'provider#run))
                       (fn (gxc#instantiate-quantified-type 'client generic '(string::t))))
                  (unless (eq? (gxc#!fn-arm-result (car (gxc#!fn-arms fn))) 'string::t)
                    (error "Imported signature lost its result parameter"))))))
          (delete-file path))))
    (test-case "parametric definitions and imported procedure arguments at O0 and O1"
      (let ((out (make-temporary-file-name "parametric.out"))
            (fixtures (path-expand "compiler-test-support/" (this-source-directory))))
        (def (compile-form name optimize?)
          `(compile-module ,(path-expand name fixtures)
             '(output-dir: ,out optimize: ,optimize? keep-scm: #t)))
        (def (compile-existing-client!)
          ;; Compile an ordinary typed definition under the provider's original
          ;; name. Its client must keep working when the provider gains {T}.
          (let (provider (path-expand "parametric-provider.ss" out))
            (create-directory* out)
            (call-with-output-file provider
              (lambda (port)
                (display "package: test\n(export #t)\n" port)
                (write '(def (verified-entry (x :~ pair?)) x) port)))
            (return-test-process
             `(begin
                (import :gerbil/compiler :gerbil/expander)
                (add-load-path! ,out)
                ,(compile-form provider #f)
                ,(compile-form "parametric-entry-site.ss" #f)))))
        (def (references? expr name)
          (or (eq? expr name)
              (and (pair? expr)
                   (or (references? (car expr) name) (references? (cdr expr) name)))))
        (def (calls? expr name)
          (and (pair? expr)
               (not (eq? (car expr) 'quote))
               (or (eq? (car expr) name)
                   (and (eq? (car expr) '##fast-call) (eq? (cadr expr) name))
                   (ormap (cut calls? <> name) expr))))
        (def (check-rejection! definition optimize?)
          (let (path (path-expand "invalid.ss" out))
            (call-with-output-file path
              (lambda (port) (write definition port) (newline port)))
            (return-test-process
             `(begin
                (import :gerbil/compiler (only-in :gerbil/expander/ast syntax-error?))
                (add-load-path! ,out)
                (unless (with-catch
                         (lambda (e) (if (syntax-error? e) #t (raise e)))
                         (lambda ()
                           (compile-module ,path '(output-dir: ,out optimize: ,optimize? invoke-gsc: #f))
                           #f))
                  (error "Accepted an unverified declaration" ',definition))))))
        (unwind-protect
          (for-each
           (lambda (optimize?)
             (unless optimize?
               (compile-existing-client!))
             (return-test-process
              `(begin (import :gerbil/compiler)
                      ,(compile-form "parametric-provider.ss" optimize?)))
             (unless optimize?
               (return-test-process
                `(begin
                   (import :gerbil/expander)
                   (add-load-path! ,out)
                   (eval '(import :test/parametric-entry-site :test/parametric-provider))
                   (unless (eval '(and (equal? (direct '(ok)) '(ok)) (zero? validations)))
                     (error "Previously compiled call did not reach the unchecked entry")))))
             (return-test-process
              `(begin
                 (import :gerbil/compiler :gerbil/expander)
                 (add-load-path! ,out)
                 ,(compile-form "parametric-entry-site.ss" optimize?)
                 (eval '(import :test/parametric-entry-site :test/parametric-provider
                                (only-in :gerbil/runtime/error ContractViolation?)))
                 (unless (eval '(and (zero? validations)
                                     (equal? (direct '(ok)) '(ok))
                                     (= validations 1)
                                     (eq? (__verified-entry 'raw) 'raw)
                                     (= validations 1)
                                     (with-catch ContractViolation? (lambda () (direct 'bad) #f))
                                     (= validations 2)
                                     (equal? (apply verified-entry ['(ok)]) '(ok))
                                     (= validations 3)))
                   (error "Incorrect quantified entry checks" ,optimize?))))
             (let (code (call-with-input-file (path-expand "test/parametric-entry-site~0.scm" out) read-all))
               (check (calls? code 'test/parametric-provider#valid-entry?) => #t)
               (check (calls? code 'test/parametric-provider#__verified-entry) => #t)
               (check (references? code 'test/parametric-provider#verified-entry) => #f))
             (return-test-process
              `(begin
                 (import :gerbil/compiler :gerbil/expander)
                 (add-load-path! ,out)
                 ,(compile-form "parametric-consumer.ss" optimize?)
                 (eval '(import :test/parametric-consumer))
                 (unless (eval '(check-results))
                   (error "Imported parametric procedure returned an incorrect result"))))
             (when optimize?
               (let (code (call-with-input-file
                           (path-expand "test/parametric-consumer~0.scm" out) read-all))
                 (check (calls? code 'test/parametric-provider#__run__case0) => #t)
                 (check (calls? code 'test/parametric-provider#run__2) => #t)))
             (for-each
              (lambda (definition) (check-rejection! definition optimize?))
              '((def {R} (bad (x : R)) => R 42)
                (def (bad (p : (Fn (:symbol) :boolean))) => (Fn (:symbol) :boolean) p)
                (begin
                  (import :test/parametric-provider)
                  (def (bad) => :boolean (before? 1 'b)))
                (def (bad (n : :fixnum) (count : :fixnum)) => :fixnum (arithmetic-shift n count))
                (def bad values : (Fn {T ... R} (T ...) R))
                (def bad values : (Fn {T ...} (T ...) T))
                (def bad values : (Fn {T ...} (:string ...) :void))
                (def bad values : (Fn {T ...} (T ... T ...) :void))
                (def {T ...} (bad (args : (List T)) ...) args)
                (def {H R} (bad (h : H) (r : R)) => (U H R) 42)
                (def {R} (bad (x : R)) => R (set! x 42) x)
                (def {R} (bad (x 42 : R)) => R x)
                (def {R} (bad k: (f : (Fn () R) := (lambda () 42))) => R (f)))))
           '(#f #t))
          (when (file-exists? out)
            (delete-file-or-directory out #t)))))
    (test-case "control-flow joins compare nominal types by id"
      (with-return-types
        (lambda ()
          (let* ((a (gxc#optimizer-resolve-class 'join 'fixnum::t))
                 (b (struct-copy a))
                 (c (gxc#optimizer-resolve-class 'join 'string::t)))
            (check (eq? a b) => #f)
            (check (gxc#normal-path-join [['x :: a]] [['x :: b]]) => [['x :: a]])
            (check (gxc#normal-path-join [['x :: a]] [['x :: c]]) => [])
            (check (gxc#normal-path-join [['f :: (gxc#make-!lambda 1 #f)]]
                                         [['f :: (gxc#make-!lambda 2 #f)]])
                   => [])))))
    (test-case "checked casts compare callable domains and results; unchecked casts assert them"
      (with-return-types
        (lambda ()
          (parameterize ((gxc#current-compile-symbol-table (gxc#make-symbol-table)))
            (def (verify expr)
              (gxc#apply-check-return-type (core-expand-expression expr))
              #t)
            (def (cast source target)
              `(: (:- values ,source) ,target))
            (def (matcher result)
              `(lambda (key)
                 => ,result
                 (lambda ((s : :string)) (equal? s key))))
            (check (verify (matcher '(Fn (:string) :boolean))) => #t)
            (check-exception (verify (matcher '(Fn (:symbol) :boolean))) syntax-error?)
            (check-exception (verify (matcher '(Fn (:string) :fixnum))) syntax-error?)
            (parameterize ((current-expander-compiling? #t))
              (def poly '(Fn {R} (R) R))
              (check (verify `(: identity ,poly)) => #t)
              (check-exception (verify '(: identity (Fn {T} (T) :string))) syntax-error?)
              (check (verify (cast poly '(Fn {T} (T) T))) => #t)
              (check-exception (verify `(: (lambda (x) 42) ,poly)) syntax-error?)
              (check-exception (verify (cast '(Fn (:t) :t) poly)) syntax-error?)
              (check-exception (verify (cast '(Fn {R} (R) :symbol) poly)) syntax-error?)
              (check-exception
               (verify '(let-syntax ((@method (syntax-rules () ((_ . _) #f))))
                          (:- values (Fn {R} (R) R))))
               syntax-error?))
            (def broad '(Fn (:number (optional: :string) k: (optional: :t)) :fixnum))
            (def narrow '(Fn (:fixnum k: :symbol) :number))
            (check (verify (cast broad narrow)) => #t)
            (check-exception (verify (cast narrow broad)) syntax-error?)
            (check-exception
              (verify (cast '(Fn (:fixnum) :t) '(Fn (:number) :t))) syntax-error?)
            (check-exception
              (verify (cast '(Fn (:t) :number) '(Fn (:t) :fixnum))) syntax-error?)
            (check-exception
              (verify '(: (lambda (x y) x) (Fn (:t) :t))) syntax-error?)
            (check (verify '(: (case-lambda ((x) 1) ((x y) 2))
                              (Fn (:t (optional: :t)) :number))) => #t)
            (check (verify (cast `(Fn (:t) (Maybe ,broad))
                                 `(Fn (:t) (Maybe ,narrow)))) => #t)
            (check-exception
              (verify (cast `(Fn (:t) (Maybe ,narrow))
                            `(Fn (:t) (Maybe ,broad)))) syntax-error?)
            (let ((wide '(Fn ((U :symbol :fixnum)) :string))
                  (narrow '(Fn (:symbol) (U :string :fixnum))))
              (check (verify (cast wide narrow)) => #t)
              (check-exception (verify (cast narrow wide)) syntax-error?))
            (check (verify '(: pair? (Fn (:t) :boolean))) => #t)
            (check-exception (verify '(: pair? (Fn (:t :t) :boolean))) syntax-error?)
            (check (verify '(:? #f (Fn (:number) :number))) => #t)
            (check-exception (verify '(: 42 (Fn (:t) :t))) syntax-error?)
            (check (verify '(:- 42 (Fn (:t) :t))) => #t)
            (let* ((expr (core-expand-expression '(:- 42 (Fn (:string) :fixnum))))
                   (type (gxc#apply-basic-expression-type expr))
                   (repr (gxc#optimizer-type-expression type)))
              (check (gxc#!fn? type) => #t)
              (check (gxc#!fn-verified? type) => #t)
              (check (gxc#optimizer-type-expression
                       (gxc#optimizer-resolve-type-expression 'round-trip repr))
                     => repr))))))
    (test-case "checked unions distinguish one callable signature from several"
      (with-return-types
        (lambda ()
          (parameterize ((current-expander-compiling? #t)
                         (gxc#current-compile-symbol-table (gxc#make-symbol-table)))
            (def boolean-fn '(Fn (:t) :boolean))
            (def binary-fn '(Fn (:t :t) :boolean))
            (def criterion `(U :char ,boolean-fn))
            (def choice `(U ,binary-fn ,boolean-fn))
            (def (optimize form)
              (let (expanded (core-expand-expression form))
                (gxc#apply-check-return-type expanded)
                (gxc#apply-optimize-call expanded))
              #t)
            ;; An unknown procedure can take the checked entry. A known
            ;; implementation must still be compatible with the sole Fn.
            (check (optimize `(:? (:- values :procedure) ,boolean-fn)) => #t)
            (check (optimize `(: (:- values :t) ,criterion)) => #t)
            (check (optimize `(: (if (pair? '()) #\x pair?) ,criterion)) => #t)
            (check (optimize `(: (:- values :t) (Maybe ,criterion))) => #t)
            (check-exception (optimize `(: equal? ,criterion)) syntax-error?)
            (check-exception (optimize `(: (if (pair? '()) #\x equal?) ,criterion)) syntax-error?)
            (check-exception (optimize `(: (: (:- values :t) ,criterion) ,choice)) syntax-error?)
            (check-exception (optimize `(: (:? (:- values :t) ,boolean-fn) ,choice)) syntax-error?)
            (check-exception (optimize `(: (:- values :procedure) (U :char ,choice))) syntax-error?)
            (check (optimize `(: pair? ,choice)) => #t)
            (check (optimize `(: (if (pair? '()) pair? equal?) ,choice)) => #t)
            (check (optimize `(: #f (Maybe ,boolean-fn))) => #t)
            (check-exception (optimize `(: pair? (Maybe ,binary-fn))) syntax-error?)
            (check-exception (optimize `(: (:- values :procedure) ,choice)) syntax-error?)
            (check-exception (optimize `((:- pair? ,choice) 1)) syntax-error?)
            (check (optimize `((:- pair? (U ,boolean-fn (Fn (:number) :boolean))) 1))
                   => #t)
            (let (pending (core-expand-expression `(: (:- values :procedure) ,choice)))
              (check-exception (core-compile-top-syntax pending) syntax-error?))))))
    (test-case "raw optimizer metadata follows the resolved SSI"
      (let* ((tmp (make-temporary-file-name "ssxi-path"))
             (first (path-expand "first" tmp))
             (second (path-expand "second" tmp)))
        (def (provider dir result)
          (create-directory* dir)
          (call-with-output-file (path-expand "chosen.ssi" dir)
            (lambda (p) (display "prelude: :gerbil/core\n(%#begin)\n" p)))
          (call-with-output-file (path-expand "chosen.ssxi" dir)
            (lambda (p)
              (gxc#write-ssxi 'chosen
                `(declare-type chosen#value (@type ,result)) p))))
        (def (verify expected)
          (return-test-process
           `(begin
              (import :gerbil/compiler :gerbil/expander
                      (only-in :gerbil/expander/ast syntax-error?))
              (add-load-path! ,first ,second)
              (let (ctx (import-module ':chosen))
                (parameterize ((gxc#current-compile-output-dir ,second)
                               (gxc#current-compile-optimizer-info (gxc#make-optimizer-info))
                               (current-expander-module-import
                                (lambda args (error "SSXI entered the module expander" args)))
                               (current-expander-compile
                                (lambda args (error "SSXI expanded code" args))))
                  (gxc#read-ssxi! (gxc#builtin-ssxi-path) 'gerbil/builtin)
                  (let (inline (gxc#!lambda-inline (gxc#optimizer-lookup-type 'identity)))
                    (unless (equal? (inline '(%#call (%#ref identity) (%#quote 19)))
                                    '(%#quote 19))
                      (error "Incorrect compiled identity rule")))
                  (if ',expected
                    (gxc#optimizer-load-ssxi ctx)
                    (unless (with-catch syntax-error?
                              (lambda () (gxc#optimizer-load-ssxi ctx) #f))
                      (error "Accepted missing SSXI from first load directory")))
                  (let (type (gxc#optimizer-lookup-type 'chosen#value))
                    (unless (eq? (and type (gxc#!type-id type)) ',expected)
                      (error "Incorrect SSXI provider" ',expected type))))))))
        (unwind-protect
          (begin
            (provider first 'fixnum::t)
            (provider second 'string::t)
            (verify 'fixnum)
            (delete-file (path-expand "chosen.ssxi" first))
            (verify #f))
          (delete-file-or-directory tmp #t))))
    (test-case "unoptimized provider exports declarations for an optimized client"
      (let (out (make-temporary-file-name "unoptimized-provider"))
        (def (write-module name forms)
          (call-with-output-file (path-expand name out)
            (lambda (port)
              (display "package: test\n" port)
              (for-each (lambda (form) (write form port) (newline port))
                forms))))
        (unwind-protect
          (begin
            (create-directory* out)
            (write-module "provider.ss"
              '((export #t)
                (defstruct Parent (x))
                (def (tag) 'checked)
                (def (optional (x 1)) x)
                (def (keyword k: (x 2)) x)))
            (write-module "phased.ss"
              '((import (for-syntax "./provider"))
                (begin-syntax (defstruct (ExpansionChild Parent) ()))))
            (write-module "client.ss"
              '((import :test/provider)
                (export check)
                (defstruct (Child Parent) ())
                (def (result) => :symbol (tag))
                (def (check)
                  (list (Parent-x (Child 42)) (result)
                        (optional) (optional 3) (keyword) (keyword k: 4)))))
            (return-test-process
             `(begin (import :gerbil/compiler)
                     (compile-module ,(path-expand "provider.ss" out)
                       '(output-dir: ,out optimize: #f invoke-gsc: #t))
                     (compile-module ,(path-expand "phased.ss" out)
                       '(output-dir: ,out optimize: #f))))
            (check (file-exists? (path-expand "test/provider.ssxi" out)) => #t)
            (return-test-process
             `(begin (import :gerbil/compiler)
                     (add-load-path! ,out)
                     (compile-module ,(path-expand "client.ss" out)
                       '(output-dir: ,out optimize: #t invoke-gsc: #t))
                     (eval '(import :test/client))
                     (unless (equal? (eval '(check)) '(42 checked 1 3 2 4))
                       (error "incorrect call into unoptimized provider")))))
          (delete-file-or-directory out #t))))
    (test-case "nominal and MOP declarations survive separate compilation with SSI alone"
      (let ((out (make-temporary-file-name "nominal-types.out"))
            (fixtures (path-expand "compiler-test-support/" (this-source-directory))))
        (def (compile! file)
          (return-test-process
            `(begin (import :gerbil/compiler)
                    (add-load-path! ,out)
                    (compile-module ,(path-expand file fixtures)
                      '(output-dir: ,out optimize: #t invoke-gsc: #t
                        keep-scm: #t)))))
        (def (contains? tree form)
          (or (equal? tree form)
              (and (pair? tree)
                   (or (contains? (car tree) form)
                       (contains? (cdr tree) form)))))
        (unwind-protect
          (begin
            (create-directory* (path-expand "test" out))
            (compile! "nominal-provider.ss")
            (let (ssi (call-with-input-file (path-expand "test/nominal-provider.ssi" out) read-all))
              (check (string-contains (object->string ssi)
                                      "(%#ref test/nominal-provider~0~types#callback-")
                     ? values)
              (check (contains? ssi '(%#quote "test/nominal-provider~1~types")) => #t))
            ;; The expander can still read the SSI alone. Restore the SSXI for gxc.
            (let (path (path-expand "test/nominal-provider.ssxi" out))
              (let (facts (call-with-input-file path read-all))
                (check (contains? facts '(procedure-effect test/nominal-provider#Point? write-pair)) => #f))
              (rename-file path (string-append path ".saved")))
            ;; The writer has a mutable Fn binding. A fresh client sees only
            ;; SSI and must check an assignment against its full signature.
            (return-test-process
              `(begin
                 (import :gerbil/compiler :gerbil/expander
                         (rename-in (only-in :gerbil/expander/ast syntax-error?)
                                    (syntax-error? cast-rejection?)))
                 (add-load-path! ,out)
                 (eval '(import (only-in :test/nominal-provider accept callback)))
                 (parameterize ((gxc#current-compile-optimizer-info (gxc#make-optimizer-info))
                                (gxc#current-compile-symbol-table (gxc#make-symbol-table))
                                (gxc#current-compile-local-type (make-hash-table-eq)))
                   (gxc#optimizer-load-builtin-ssxi (current-expander-context))
                   (gxc#apply-check-return-type (core-expand-expression '(set! callback accept)))
                   (unless (with-catch cast-rejection?
                             (lambda ()
                               (gxc#apply-check-return-type
                                (core-expand-expression '(set! callback (lambda () 42))))
                               #f))
                     (error "accepted zero-argument replacement for callback")))))
            (let (path (path-expand "test/nominal-provider.ssxi" out))
              (rename-file (string-append path ".saved") path))
            (compile! "nominal-consumer.ss")
            (check (contains? (call-with-input-file
                                (path-expand "test/nominal-consumer~0.scm" out) read-all)
                              '(define test/nominal-consumer#known-point? (lambda () '#t)))
                   => #t)
            (return-test-process
              `(begin
                 (add-load-path! ,out)
                 (eval '(import :gerbil/expander :test/nominal-consumer
                                (rename-in :test/nominal-provider (Point-x project)
                                           (ForwardPoint ProviderPoint)
                                           (fixed fixed-import) (untyped untyped-import))
                                (rename-in (only-in :gerbil/expander/ast
                                                    syntax-error? SyntaxError-message SyntaxError-irritants)
                                           (syntax-error? syntax-rejection?))))
                 ;; The provider's Later targets its own ForwardPoint.
                 (eval '(deftype ForwardPoint Later))
                 (unless (eval '(Point? (: (Point 1) ForwardPoint)))
                   (error "fresh consumer failed to resolve its forward type alias"))
                 (eval '(for-each
                         (lambda (path)
                           (unless (with-catch
                                    (lambda (e)
                                      (and (syntax-rejection? e)
                                           (equal? (SyntaxError-message e) "Cyclic type alias")
                                           (equal? path (syntax->datum (cadr (SyntaxError-irritants e))))))
                                    (lambda ()
                                      (core-expand-expression (list ': 1 (car path)))
                                      #f))
                             (error "expected cyclic type alias diagnostic" path)))
                         '((CycleA CycleB CycleA) (SelfAlias SelfAlias))))
                 (unless (eval '(and (exercise 'bad)
                                     (eq? (class-type-id PhaseProbe::t)
                                          'test/nominal-provider#PhaseProbe::t)
                                     (equal? (phase-probe-ids)
                                             [(make-symbol "test/nominal-provider[1]#PhaseProbe::t")
                                              'explicit-probe #t])
                                     (andmap
                                       (lambda (form)
                                         (with-catch syntax-rejection?
                                           (lambda ()
                                             (core-expand-expression form)
                                             #f)))
                                       '((set! project car)
                                         (set! fixed-import #f)
                                         (set! untyped-import #f)
                                         (Fn (:fixnum) :fixnum)
                                         (: values (Endomorphism))
                                         (: values (Endo :t :t))
                                         (: values (CallbackOf no-such-type))
                                         (: values (Fn ((optional: :t) :t) :t))
                                         (: values (Fn (key: :t key: :t) :t))
                                         (: values (Fn ((x : :t) key: (x :~ pair?)) :t))
                                         (: values (Fn ((x :~)) :t))
                                         (: values (Fn ((x :~ pair? :)) :t))
                                         (: values (Fn ((x :~ pair? : no-such-type)) :t))
                                         (: values (Fn ((x :~ pair? := #f)) :t))))
                                     (eq? (runtime-binding-type (resolve-identifier 'saved))
                                          (syntax-local-value 'Point))
                                     (eq? (car {:type (runtime-binding-type (resolve-identifier 'View?))})
                                          'instance-predicate)
                                     (eq? (car {:type (runtime-binding-type (resolve-identifier 'is-View?))})
                                          'interface-satisfiability-predicate)))
                   (error "nominal declarations failed after SSI reload")))))
          (when (file-exists? out)
            (delete-file-or-directory out #t)))))
    (test-case "omitted source returns across fresh compilation processes"
      (let ((output-dir (make-temporary-file-name "return-types.out"))
            (fixtures (path-expand "compiler-test-support/" (this-source-directory))))
        (def (compile-expression name)
          `(compile-module ,(path-expand name fixtures)
             '(output-dir: ,output-dir invoke-gsc: #t
               optimize: #t)))
        (unwind-protect
          (begin
            (return-test-process
             `(begin
                (eval '(import ,(path-expand "inferred-return-provider.ss" fixtures)))
                (unless (eq? (eval '(check-error-diagnostics)) 'ok)
                  (error "interpreted error diagnostics failed"))))
            (return-test-process
             `(begin (import :gerbil/compiler)
                     ,(compile-expression "inferred-return-provider.ss")))
            (with-return-types
             (lambda ()
               (def (result name)
                 (gxc#!signature-return
                  (gxc#!procedure-signature
                   (gxc#optimizer-lookup-type (make-symbol "test/inferred-return-provider#" name)))))
               (gxc#read-ssxi! (path-expand "test/inferred-return-provider.ssxi" output-dir)
                               'test/inferred-return-provider)
               (check (result 'reverse-names)
                      => ['application (gxc#!application-constructor (gxc#unary-predicate-domain 'list?))
                                       't::t 'symbol::t])
               (check (result 'alist-value) => '(nullable fixnum::t))
               (check (result 'match-loop) => 'symbol::t)
               (check (result 'loop-exits) => '(nullable fixnum::t))
               (check (result 'recursive-symbol) => 'symbol::t)
               (check (result 'nested-loop-exits) => 'symbol::t)
               (check (result 'nested-loop-unknown) => 't::t)
               (check (result 'match-pair-exit) => '(nullable pair::t))
               (check (result 'shared-exit) => 't::t)
               (check (result 'mutated-exit) => 't::t)
               (check (result 'loop-unknown) => 't::t)
               (check (result 'loop-nontail) => 'builtin::t)
               (check (result 'try-reraises) => 'fixnum::t)
               (check (result 'try-always-raises) => '(abort))
               (for-each
                (lambda (name)
                  (check (match (result name)
                           (['union a b] (or (equal? [a b] '(fixnum::t symbol::t))
                                             (equal? [b a] '(fixnum::t symbol::t))))
                           (else #f))
                         => #t))
                '(try-recovers handler-or-thunk fold-one fold-two plist-value-or-default))))
            (return-test-process
             `(begin (import :gerbil/compiler)
                     (add-load-path! ,output-dir)
                     ,(compile-expression "inferred-return-consumer.ss")
                     (eval '(import :test/inferred-return-consumer))
                     (unless (eq? (eval '(main)) 'ok)
                       (error "inferred return consumer failed"))))
            (return-test-process
             `(begin (import :gerbil/compiler :gerbil/expander/ast)
                     (add-load-path! ,output-dir)
                     (unless
                         (with-catch
                          (lambda (e) (if (syntax-error? e) #t (raise e)))
                          (lambda ()
                            ,(compile-expression "inferred-return-explicit-top.ss")
                            #f))
                       (error "explicit :t incorrectly inferred as fixnum")))))
          (when (file-exists? output-dir)
            (delete-file-or-directory output-dir #t)))))
    (test-case "runtime raising metadata distinguishes abort and resumption"
      (with-return-types
       (lambda ()
         (for-each
          (lambda (name)
            (check (gxc#!signature-return
                    (gxc#!procedure-signature (gxc#optimizer-lookup-type name)))
                   => '(abort))
            (check (gxc#!abort?
                    (gxc#apply-basic-expression-type
                     `(%#call (%#ref ,name) (%#quote signal))))
                   => #t))
          '(raise error))
         (check (gxc#!signature-return
                 (gxc#!procedure-signature
                  (gxc#optimizer-lookup-type 'raise-continuable)))
                => #f)
         (check (gxc#!abort?
                 (gxc#apply-basic-expression-type
                  '(%#call (%#ref raise-continuable) (%#quote signal))))
                => #f)
         ;; Raw Gambit raising must not inherit Gerbil's stronger guarantee.
         (check (gxc#!abort?
                 (gxc#apply-basic-expression-type
                  '(%#call (%#ref ##raise) (%#quote signal))))
                => #f))))
    (test-case "abortive guards refine normal sequence successors"
      (with-return-types
       (lambda ()
         (gxc#optimizer-declare-type! 'value
           (gxc#optimizer-resolve-class 'test 't::t))
         (def guard
           '(%#if (%#call (%#ref fixnum?) (%#ref value))
                  (%#quote #t)
                  (%#call (%#ref raise) (%#ref value))))
         (def guarded `(%#begin ,guard (%#ref value)))
         (check (gxc#optimizer-type-expression
                 (gxc#apply-basic-expression-type guarded)) => 'fixnum::t)
         (check (gxc#optimizer-type-expression
                 (gxc#apply-basic-expression-type
                  `(%#begin ,guard (%#call (%#ref unknown)) (%#ref value))))
                => 'fixnum::t)
         (check (gxc#optimizer-type-expression
                 (gxc#apply-basic-expression-type
                  '(%#begin
                    (%#if (%#call (%#ref not)
                                  (%#call (%#ref fixnum?) (%#ref value)))
                           (%#call (%#ref raise) (%#ref value))
                           (%#quote #t))
                    (%#ref value))))
                => 'fixnum::t)
         (check (last (syntax->datum
                       (gxc#apply-optimize-call
                        `(%#begin ,guard
                                  (%#call (%#ref fixnum?) (%#ref value))))))
                => '(%#quote #t))
         (check (gxc#current-compile-path-type) => [])
         (check (gxc#optimizer-type-expression (gxc#optimizer-resolve-type 'value))
                => 't::t))))
    (test-case "normal exits join conservatively"
      (with-return-types
       (lambda ()
         (gxc#optimizer-declare-type! 'value
           (gxc#optimizer-resolve-class 'test 't::t))
         (def guard
           '(%#if (%#call (%#ref fixnum?) (%#ref value))
                  (%#quote #t)
                  (%#call (%#ref raise) (%#ref value))))
         (def stop '(%#call (%#ref raise) (%#quote stop)))
         (check (gxc#optimizer-type-expression
                 (gxc#apply-basic-expression-type
                  `(%#begin (%#if (%#ref flag) ,guard ,guard) (%#ref value))))
                => 'fixnum::t)
         (check (gxc#optimizer-type-expression
                 (gxc#apply-basic-expression-type
                  `(%#begin (%#if (%#ref flag) ,guard (%#quote #t)) (%#ref value))))
                => 't::t)
         (check (gxc#!abort? (gxc#apply-basic-expression-type
                             `(%#begin ,stop (%#quote "unreachable")))) => #t)
         (check (gxc#!abort? (gxc#apply-basic-expression-type
                             `(%#if ,stop (%#quote 1) (%#quote 2)))) => #t)
         (check (gxc#optimizer-type-expression
                 (gxc#apply-basic-expression-type
                  `(%#if (%#begin ,guard (%#ref flag))
                         (%#ref value) (%#ref value))))
                => 'fixnum::t)
         (check (gxc#expression-normal-path
                 `(%#if (%#ref flag) ,stop ,stop)) => #f)
         (check (gxc#expression-normal-path
                 `(%#begin (%#if (%#ref flag) ,stop ,stop) (%#quote #t))) => #f)
         (check (gxc#expression-normal-path
                 `(%#call (%#ref with-catch) (%#ref handler)
                          (%#lambda () ,stop))) => [])
         (check (gxc#optimizer-type-expression
                 (gxc#apply-basic-expression-type
                  '(%#begin
                    (%#if (%#call (%#ref fixnum?) (%#ref value))
                           (%#quote #t)
                           (%#call (%#ref raise-continuable) (%#ref value)))
                    (%#ref value))))
                => 't::t))))
    (test-case "nested flow scopes and differing facts do not leak"
      (with-return-types
       (lambda ()
         (gxc#optimizer-declare-type! 'value
           (gxc#optimizer-resolve-class 'test 't::t))
         (def (guard predicate)
           `(%#if (%#call (%#ref ,predicate) (%#ref value))
                  (%#quote #t)
                  (%#call (%#ref raise) (%#ref value))))
         (check (gxc#optimizer-type-expression
                 (gxc#apply-basic-expression-type
                  `(%#begin
                    (%#if (%#ref flag) ,(guard 'fixnum?) ,(guard 'string?))
                    (%#ref value))))
                => 't::t)
         (check (gxc#optimizer-type-expression
                 (gxc#apply-basic-expression-type
                  `(%#begin
                    (%#begin-annotation (@flow-test) ,(guard 'fixnum?))
                    (%#ref value))))
                => 'fixnum::t)
         ;; Facts proved inside a thunk do not describe its creation's successor.
         (check (gxc#optimizer-type-expression
                 (gxc#apply-basic-expression-type
                  `(%#begin (%#lambda () ,(guard 'fixnum?)) (%#ref value))))
                => 't::t)
         ;; Optimizing a nested sequence must not narrow its sibling branch.
         (check (last (syntax->datum
                       (gxc#apply-optimize-call
                        `(%#if (%#ref flag)
                               (%#begin ,(guard 'fixnum?)
                                        (%#call (%#ref fixnum?) (%#ref value)))
                               (%#call (%#ref fixnum?) (%#ref value))))))
                => '(%#call (%#ref fixnum?) (%#ref value)))
         (check (gxc#current-compile-path-type) => []))))
    (test-case "nested type applications keep their arguments invariant"
      (with-return-types
       (lambda ()
         (def pair (gxc#optimizer-resolve-class 'test 'pair::t))
         (def (nested leaf)
           (let loop ((n 14) (tail (gxc#optimizer-resolve-class 'test leaf)))
             (if (zero? n) tail
               (loop (fx1- n) (gxc#make-!application 'application 'test#Pair pair [pair tail])))))
         (let ((numbers (nested 'number::t)) (fixnums (nested 'fixnum::t)))
           (check (gxc#!type-subtype? fixnums (nested 'fixnum::t)) => #t)
           (check (gxc#!type-subtype? fixnums numbers) => #f)
           (check (gxc#!type-subtype? numbers fixnums) => #f)))))
    (test-case "a conditional test refines each reachable outcome"
      (with-return-types
       (lambda ()
         (gxc#optimizer-declare-type! 'value
           (gxc#optimizer-resolve-class 'test 'number::t))
         (def fixnum-test '(%#call (%#ref fixnum?) (%#ref value)))
         (def conjunction `(%#if ,fixnum-test (%#ref flag) (%#quote #f)))
         (def disjunction `(%#if ,fixnum-test (%#quote #t) (%#ref flag)))
         (def (branch-result test)
           (gxc#optimizer-type-expression
            (gxc#apply-basic-expression-type
             `(%#if ,test (%#ref value) (%#call (%#ref raise) (%#ref value))))))
         (check (branch-result conjunction) => 'fixnum::t)
         ;; A failed conjunct or a successful alternative need not be a fixnum.
         (check (branch-result `(%#call (%#ref not) ,conjunction)) => 'number::t)
         (check (branch-result disjunction) => 'number::t)
         (check (branch-result `(%#call (%#ref not)
                                 (%#if ,fixnum-test (%#quote #f) (%#quote #t))))
                => 'fixnum::t))))
    (test-case "only exact predicates exclude union members on failure"
      (with-return-types
       (lambda ()
         (def fn '(fn (1 (char::t) #f () #f boolean::t)))
         (def choice `(union fixnum::t ,fn))
         (gxc#optimizer-declare-type! 'value (gxc#optimizer-resolve-type-expression 'test choice))
         (def (branch pred yes?)
           (let-values (((yes no) (gxc#expression-path-types `(%#call (%#ref ,pred) (%#ref value)))))
             (parameterize ((gxc#current-compile-path-type (if yes? yes no)))
               (gxc#optimizer-type-expression (gxc#optimizer-resolve-type 'value)))))
         (check (branch 'procedure? #t) => fn)
         (check (branch 'fixnum? #f) => fn)
         (check (branch 'procedure? #f) => 'fixnum::t)
         (check (branch 'u8? #t) => 'fixnum::t)
         (check (branch 'u8? #f) => choice))))
    (test-case "mutation excludes guard facts and retains checks"
      (with-return-types
       (lambda ()
         (parameterize ((current-expander-context (make-local-context)))
           (core-bind-runtime-reference! 'value 'value)
           (core-bind-runtime-reference! 'fixnum? 'fixnum?)
           (gxc#optimizer-declare-type! 'value
             (gxc#optimizer-resolve-class 'test 't::t))
           (def guard
             '(%#if (%#call (%#ref fixnum?) (%#ref value))
                    (%#quote #t)
                    (%#call (%#ref raise) (%#ref value))))
           ;; A positive list? refines the entire spine. Its false branch
           ;; includes dotted and circular pairs.
           (def (list-paths)
             (call-with-values
               (lambda () (gxc#expression-path-types '(%#call (%#ref list?) (%#ref value))))
               list))
           (let (paths (list-paths))
             (check (caar (car paths)) => 'value)
             (check (gxc#optimizer-type-expression (cdar (car paths)))
                    => (gxc#optimizer-type-expression (gxc#unary-predicate-domain 'list?)))
             (check (cadr paths) => []))
           (core-expand-expression '(set! value #f))
           (check (list-paths) => '(() ()))
           (check (gxc#optimizer-type-expression
                   (gxc#apply-basic-expression-type `(%#begin ,guard (%#ref value))))
                  => 't::t)
           (check (last (syntax->datum
                         (gxc#apply-optimize-call
                          `(%#begin ,guard
                                    (%#call (%#ref fixnum?) (%#ref value))))))
                  => '(%#call (%#ref fixnum?) (%#ref value)))
           (runtime-binding-mutable?-set! (resolve-identifier 'value) #f)
           (core-expand-expression '(set! fixnum? #f))
           (check (gxc#optimizer-type-expression
                   (gxc#apply-basic-expression-type `(%#begin ,guard (%#ref value))))
                  => 't::t)))))
    (test-case "unknown and abort type expressions"
      (with-return-types
       (lambda ()
         (check (gxc#type-expression->datum #f) => #f)
         (check (gxc#optimizer-resolve-type-expression 'test #f) => #f)
         (check (gxc#type-expression->datum '(abort)) => '(abort))
         (check (gxc#optimizer-type-expression (gxc#make-!abort)) => '(abort))
         (check (gxc#!abort?
                 (gxc#optimizer-resolve-type-expression 'test '(abort))) => #t))))
    (test-case "infer omitted returns without losing signature fields"
      (with-return-types
       (lambda ()
         (def signature
           (gxc#lambda-form-infer-signature
            '(() (%#begin-annotation (@effect alloc)
                   (%#begin-annotation (@return #f) (%#quote 7))))))
         (check (gxc#!signature-return signature) => 'fixnum::t)
         (check (gxc#!signature-arguments signature) => [])
         (check (gxc#!signature-effect signature) => '(alloc))
         (check (gxc#!signature-origin signature)
                => (expander-context-id (current-expander-context)))
         (check (gxc#!signature-return
                 (gxc#lambda-form-infer-signature
                  '(() (%#begin-annotation (@return #f)
                         (%#quote "result")))))
                => 'string::t)
         (check (gxc#!signature-return
                 (gxc#lambda-form-infer-signature
                  '(() (%#begin-annotation (@return t::t)
                         (%#quote 7)))))
                => 't::t))))
    (test-case "@return reconstructs arguments from the lexical bindings"
      (with-return-types
       (lambda ()
         (parameterize ((gxc#current-compile-symbol-table (gxc#make-symbol-table)))
           (let* ((expr (core-expand-expression
                         '(lambda ((low : :fixnum)
                                   (x :~ (lambda (n) (> n low)) : :fixnum)
                                   other)
                            7)))
                  (signature (gxc#lambda-form-infer-signature (stx-cdr expr))))
             (check (gxc#!signature-arguments signature) => '(fixnum::t (refined fixnum::t) #f))
             (check (gxc#!signature-return signature) => 'fixnum::t)))
         (check-exception
          (gxc#apply-check-return-type
           '(%#begin-annotation (@return string::t) (%#quote 7)))
          syntax-error?))))
    (test-case "omitted unknown returns remain inferable in SSXI"
      (with-return-types
       (lambda ()
         (def signature
           (gxc#lambda-form-infer-signature
            '(() (%#begin-annotation (@return #f)
                   (%#ref unknown-result)))))
         (check (gxc#!signature-return signature) => #f)
         (def procedure (gxc#make-!lambda 0 #f signature: signature))
         (def declaration {typedecl procedure})
         (def exported-signature (cadr (memq signature: declaration)))
         (check (cadr (memq return: exported-signature)) => #f)
         (check (gxc#!signature-return
                 (gxc#lambda-form-infer-signature '(() (%#ref unknown-result))))
                => #f)
         (check (gxc#!signature-return signature) => #f))))
    (test-case "abortive calls and branch joins"
      (with-return-types
       (lambda ()
         (def aborted '(%#call (%#ref abort) (%#quote error)))
         (check (gxc#!abort? (gxc#apply-basic-expression-type aborted)) => #t)
         (check (gxc#!signature-return
                 (gxc#lambda-form-infer-signature
                  '(() (%#begin-annotation (@abort) (%#quote ignored)))))
                => '(abort))
         (check (gxc#optimizer-type-expression
                 (gxc#apply-basic-expression-type
                  `(%#if (%#ref test) (%#quote 1) ,aborted)))
                => 'fixnum::t)
         (check (gxc#!abort?
                 (gxc#apply-basic-expression-type
                  `(%#if (%#ref test) ,aborted ,aborted))) => #t)
         (check (gxc#optimizer-type-expression
                 (gxc#apply-basic-expression-type
                  '(%#if (%#ref test) (%#quote 1) (%#ref unknown-result))))
                => 't::t)
         (check (begin
                  (gxc#check-return-type! 'test aborted
                    (gxc#optimizer-resolve-class 'test 'string::t))
                  #t) => #t)
         (check-exception
          (gxc#check-return-type! 'test '(%#quote 1)
            (gxc#optimizer-resolve-class 'test 'string::t))
          syntax-error?))))
    (test-case "case-lambda retains per-arity nonreturn"
      (with-return-types
       (lambda ()
         (def expr
           '(%#case-lambda
             (() (%#begin-annotation (@effect abort)
                   (%#begin-annotation (@return void::t) (%#quote ignored))))
             ((x) (%#quote 7))))
         (def procedure (gxc#apply-basic-expression-type expr))
         (def (refine)
           (gxc#apply-refine-type-info
            `(%#let-values (((mixed) ,expr)) (%#ref mixed))))
         (gxc#optimizer-declare-type! 'mixed procedure #t)
         (check (gxc#!abort?
                 (gxc#apply-basic-expression-type '(%#call (%#ref mixed)))) => #t)
         (check (gxc#optimizer-type-expression
                 (gxc#apply-basic-expression-type
                  '(%#call (%#ref mixed) (%#quote argument)))) => 'fixnum::t)
         (check (refine) => #f)
         (gxc#!signature-effect-set!
          (gxc#!procedure-signature
           (car (gxc#!case-lambda-clauses (gxc#optimizer-lookup-type 'mixed))))
          #f)
         (check (refine) => #t)
         (check (refine) => #f))))
    (test-case "checked and unchecked builtin effects agree"
      (with-return-types
       (lambda ()
         (for-each
          (lambda (name)
            (check (gxc#!signature-effect
                    (gxc#!procedure-signature (gxc#optimizer-lookup-type name)))
                   => '(continuation-capture)))
          '(call/cc ##call-with-current-continuation
                    continuation-capture ##continuation-capture))
         (for-each
          (lambda (name)
            (check (gxc#!signature-effect
                    (gxc#!procedure-signature (gxc#optimizer-lookup-type name)))
                   => '(abort)))
          '(continuation-graft ##continuation-graft
                               continuation-return ##continuation-return))
         (for-each
          (lambda (clause)
            (check (gxc#!signature-effect (gxc#!procedure-signature clause))
                   => '(alloc)))
          (gxc#!case-lambda-clauses (gxc#optimizer-lookup-type '##u8vector-copy))))))))
