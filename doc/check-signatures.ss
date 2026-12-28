;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Check the signatures of the standard library reference against the types that the
;;; bindings of the modules declare. Run it in the checkout, after make stdlib:
;;;   ./run.sh gxi doc/check-signatures.ss [-v] [src/std/page.md ...]
;;; A block whose fence says def (```scheme def) has the signatures of its section. For each
;;; procedure head in such a block on src/std/<path>.md, it looks up the name in :std/<path>
;;; and compares the head with the declared type of the binding: the type parameters, and for
;;; each arm its formals (name, kind, keyword, contract) and result. Default values are not
;;; part of a binding's type, only that there is one, and an unchecked result (:- T) is T.
;;; It reports:
;;;   MISMATCH     the head and the binding differ
;;;   UNTYPED      the head has contracts or a result, but the binding has no type
;;;   NOT-EXPORTED the module doesn't export the name
;;;   SYNTAX       the name is syntax, but the head is a def. A macro whose reference
;;;                expands to a procedure, as an interface method's does, is checked
;;;                as that procedure
;;;   UNREAD       the block doesn't read
;;;   MALFORMED    a procedure head that doesn't parse, such as one with a dangling keyword
;;;   ERROR        a page that doesn't exist, or whose module fails to import
;;; and counts TEMPLATE heads ({T :> Result ...}, whose binding is an instance), PHASE-1
;;; names, exported for syntax, and OTHER: struct and class operations. Pages of modules
;;; with nothing for this target, such as js only ones, and pages with no module source,
;;; such as overviews, are left out and counted as SKIPPED.
;;; and with -v, MISSING: typed procedures that the module defines and exports, and its page
;;; has no head for. Re-exports are documented on the page of the module that defines them,
;;; and a type definition on the page documents its constructor.
;;; The exit code is 1 when there is a MISMATCH, MALFORMED or ERROR.
;;; doc/check-signatures-test.ss runs it on the pages in doc/testdata.
(import :gerbil/expander
        :std/misc/ports
        :std/format)
(export main)

;;; The pages

(def skipped-directories '("node_modules" "testdata"))
(def skipped-files '("AGENTS.md" "CLAUDE.md"))

(def (markdown-files directory)
  (let loop ((entries (directory-files directory)) (files []))
    (if (null? entries)
      files
      (let* ((name (car entries))
             (path (path-expand name directory)))
        (cond
         ((or (member name skipped-directories) (member name skipped-files))
          (loop (cdr entries) files))
         ((eq? (file-type path) 'directory)
          (loop (cdr entries) (append (markdown-files path) files)))
         ((equal? (path-extension name) ".md")
          (loop (cdr entries) (cons path files)))
         (else (loop (cdr entries) files)))))))

;; src/std/struct/queue.md is :std/struct/queue
(def (page-module file)
  (let* ((rel (path-strip-extension file))
         (start (string-index-of rel "src/std/")))
    (and start
         (string->symbol (string-append ":" (substring rel (+ start 4) (string-length rel)))))))

(def (string-index-of str sub)
  (let ((n (string-length str)) (m (string-length sub)))
    (let loop ((i 0))
      (cond ((> (+ i m) n) #f)
            ((string=? (substring str i (+ i m)) sub) i)
            (else (loop (1+ i)))))))

;; the def blocks of a page: (line . text), where line is the line of the fence
(def (def-blocks file)
  (let loop ((lines (read-file-lines file)) (n 1) (block #f) (start 0) (blocks []))
    (if (null? lines)
      (reverse blocks)
      (let (line (car lines))
        (cond
         ((and (not block) (string=? (string-trim-right line) "```scheme def"))
          (loop (cdr lines) (1+ n) [] n blocks))
         ((and block (string-prefix? "```" line))
          (loop (cdr lines) (1+ n) #f 0
                (cons (cons start (string-join (reverse block) "\n")) blocks)))
         (block (loop (cdr lines) (1+ n) (cons line block) start blocks))
         (else (loop (cdr lines) (1+ n) #f start blocks)))))))

(def (string-trim-right str)
  (let loop ((end (string-length str)))
    (if (and (> end 0) (char-whitespace? (string-ref str (1- end))))
      (loop (1- end))
      (substring str 0 end))))

;;; Signatures: (params arm ...), where an arm is (formals result) and a formal is
;;; (kind keyword name contract); kind is required, optional, repeat (formal ...) or rest,
;;; and contract is the
;;; list after the name, such as (: T) or (:~ pred :- :fixnum), or #f. An optional formal
;;; is (name contract ... := default) or (name default contract ...). The binding doesn't
;;; keep the ... of a variadic type parameter, so it is left out of the doc's too.

(def contract-ops '(: :? :~ :^ :- ::-))

;; an unchecked result is the type it asserts
(def (result-type r)
  (if (and (pair? r) (eq? (car r) ':-) (pair? (cdr r)) (null? (cddr r))) (cadr r) r))

(def (before-default xs)
  (let loop ((xs xs) (r []))
    (if (or (null? xs) (eq? (car xs) ':=))
      (reverse r)
      (loop (cdr xs) (cons (single-union (car xs)) r)))))

(def (doc-formal kind key f)
  (cond
   ((symbol? f) [kind key f #f])
   ((and (pair? f) (symbol? (car f)) (pair? (cdr f)) (memq (cadr f) contract-ops))
    [(if (memq ':= (cdr f)) 'optional kind) key (car f) (before-default (cdr f))])
   ((and (pair? f) (symbol? (car f)) (pair? (cdr f)) (pair? (cddr f)) (memq (caddr f) contract-ops))
    ['optional key (car f) (before-default (cddr f))])
   ((and (pair? f) (symbol? (car f)) (pair? (cdr f)))
    ['optional key (car f) #f])
   (else (error "unexpected formal" f))))

(def (doc-formals fs)
  (let loop ((fs fs) (result []))
    (cond
     ((null? fs) (reverse result))
     ((symbol? fs) (reverse (cons ['rest #f fs #f] result)))
     ((eq? (car fs) '...)
      (loop (cdr fs) (if (pair? result) (cons (cons 'repeat (cdar result)) (cdr result)) result)))
     ((and (keyword? (car fs)) (not (pair? (cdr fs))))
      (error "keyword without a formal" (car fs)))
     ((keyword? (car fs))
      (loop (cddr fs) (cons (doc-formal 'required (car fs) (cadr fs)) result)))
     (else (loop (cdr fs) (cons (doc-formal 'required #f (car fs)) result))))))

(def (doc-result rest)
  (if (and (pair? rest) (eq? (car rest) '=>) (pair? (cdr rest))) (result-type (cadr rest)) #f))

;; the type parameters of {T ...}, or #f; a template, {T :> Result ...}, is 'template
(def (type-params form)
  (and (pair? form) (eq? (car form) '@method)
       (if (memq ':> (cdr form)) 'template (filter (lambda (p) (not (eq? p '...))) (cdr form)))))

;; the (name params arm ...) of a procedure head, (name . template), or #f
(def (doc-signature form)
  ;; an inline procedure, (definline (name formal ...) => result), has the same head
  (match (if (and (pair? form) (eq? (car form) 'definline)) (cons 'def (cdr form)) form)
    (['def head . rest]
     (cond
      ((type-params head)
       => (lambda (params)
            (match rest
              ([[name . fs] . rest]
               (if (eq? params 'template)
                 (cons name 'template)
                 [name params [(doc-formals fs) (doc-result rest)]]))
              (else #f))))
      ((and (pair? head) (symbol? (car head)))
       [(car head) [] [(doc-formals (cdr head)) (doc-result rest)]])
      (else #f)))
    (['def* . rest]
     (let* ((params (or (type-params (car rest)) []))
            (rest (if (type-params (car rest)) (cdr rest) rest)))
       (and (pair? rest) (symbol? (car rest))
            (if (eq? params 'template)
              (cons (car rest) 'template)
              (cons* (car rest) params
                     (map (lambda (clause) [(doc-formals (car clause)) (doc-result (cdr clause))])
                          (cdr rest)))))))
    (else #f)))

;; the signature of a binding: a signature, 'untyped, 'syntax or 'other
(def (binding-signature b)
  (cond
   ((import-binding? b) (binding-signature (import-binding-e b)))
   ((alias-binding? b) (binding-signature (resolve-identifier (alias-binding-e b))))
   ((syntax-binding? b)
    (let (p (macro-procedure b))
      (if p (binding-signature p) 'syntax)))
   ((not (runtime-binding? b)) 'syntax)
   (else
    (let (t (runtime-binding-type b))
      (cond
       ((not t) 'untyped)
       ((eq? (type-name t) 'quantified-type-info)
        (cons (map (lambda (p) (syntax->datum (car p))) (slot-ref t 'bindings))
              (map binding-arm (slot-ref (slot-ref t 'signature) 'arms))))
       ((memq (type-name t) '(lambda-type-info fn-type-info interface-method-type-info))
        (cons [] (map binding-arm (slot-ref t 'arms))))
       (else 'other))))))

(def (type-name obj) (##type-name (##structure-type obj)))
;; the procedure that a macro stands for when it is a value, as an interface method or
;; a binding of :std/values does, or #f: a reference expands to an identifier of it
(def (macro-procedure b)
  (let (id (with-catch (lambda (e) #f)
             (lambda ()
               (core-apply-expander (syntax-binding-e b) (datum->syntax #f (binding-id b))))))
    (and (identifier? id)
         (let (p (resolve-identifier id))
           (and (runtime-binding? p) p)))))

(def (binding-arm arm)
  [(map binding-formal (slot-ref arm 'formals))
   (let (r (slot-ref arm 'result)) (and r (result-type (syntax->datum r))))])

(def (binding-formal f)
  (let (c (let (c (slot-ref f 'contract)) (and c (syntax->datum c))))
    [(slot-ref f 'kind) (slot-ref f 'keyword) (unhygienic (syntax->datum (slot-ref f 'name)))
     (and (pair? c) (map single-union c))]))

;; a union of one type, as (U :box) from a macro, is that type, in a head as in a binding
(def (single-union x)
  (match x
    (['U t] t)
    (else x)))

;; a formal that a macro introduced has a name like $%$reader3202, for reader
(def (unhygienic name)
  (let* ((s (symbol->string name))
         (n (string-length s))
         (start (if (string-prefix? "$%$" s) 3 1)))
    (if (and (> n start) (char=? (string-ref s 0) #\$) (char-numeric? (string-ref s (1- n))))
      (let loop ((end (1- n)))
        (if (and (> end start) (char-numeric? (string-ref s (1- end))))
          (loop (1- end))
          (string->symbol (substring s start end))))
      name)))

(def (typed? sig)
  (ormap (lambda (arm)
           (or (cadr arm) (ormap (lambda (f) (list-ref f 3)) (car arm))))
         (cdr sig)))

;;; Rendering, as a declaration head

(def (show x) (with-output-to-string (cut write x)))

(def (render-formal f)
  (match f
    ([kind key name contract]
     (let* ((decl (cond (contract (string-append "(" (string-join (map show (cons name contract)) " ")
                                                 (if (eq? kind 'optional) " := ...)" ")")))
                        ((eq? kind 'optional) (string-append "(" (show name) " := ...)"))
                        (else (show name))))
            (decl (case kind
                    ((rest) (string-append ". " decl))
                    ((repeat) (string-append decl " ..."))
                    (else decl))))
       (if key (string-append (show key) " " decl) decl)))))

(def (render-arm name arm)
  (let (head (string-append "(" (string-join (cons (show name) (map render-formal (car arm))) " ") ")"))
    (if (cadr arm) (string-append head " => " (show (cadr arm))) head)))

(def (render name sig)
  (let (params (if (null? (car sig)) ""
                   (string-append "{" (string-join (map show (car sig)) " ") "} ")))
    (string-join (map (lambda (arm) (string-append params (render-arm name arm))) (cdr sig))
                 "\n             ")))

;;; Comparison

(def (same? doc bound)
  (and (equal? (car doc) (car bound))
       (equal? (sort-arms (cdr doc)) (sort-arms (cdr bound)))))

(def (sort-arms arms)
  (list-sort string<? (map show arms)))

;;; Checking a page

(def counts (make-hash-table-eq))
(def (count! what) (hash-update! counts what 1+ 0))
(def failed? #f)

(def (report file line what name . details)
  (count! what)
  (when (memq what '(MISMATCH MALFORMED ERROR)) (set! failed? #t))
  (printf "%a:%a: %a %a\n" file line what name)
  (for-each (lambda (d) (printf "    %a\n" d)) details))

;; :std/struct/queue is src/std/struct/queue.ss
(def (module-source mod)
  (string-append "src/" (substring (symbol->string mod) 1 (string-length (symbol->string mod))) ".ss"))

;; whether the build has the module; one for another platform, such as std/os/kqueue
;; off BSD, has a source but isn't built
(def (module-built? mod)
  (let (ssi (string-append (substring (module-source mod) 4 (- (string-length (module-source mod)) 3))
                           ".ssi"))
    (ormap (lambda (dir) (file-exists? (path-expand ssi dir))) (load-path))))

;; the exports of the page's module, or #f when it has no source, as for an overview, or
;; isn't built here; a module that is built and doesn't import is an error
(def (module-exports mod)
  (and (file-exists? (module-source mod))
       (module-built? mod)
       (module-context-export (import-module mod #f #t))))

;; the message of an exception, without the backtrace
(def (exception-reason e)
  (let* ((text (call-with-output-string (cut display-exception e <>)))
         (end (string-index-of text "--- continuation backtrace")))
    ;; on one line, such as: *** ERROR IN ? [Error]: keyword without a formal --- irritants: bad:
    (string-trim-right
     (list->string
      (map (lambda (c) (if (char=? c #\newline) #\space c))
           (let skip ((cs (string->list (if end (substring text 0 end) text))))
             (if (and (pair? cs) (char-whitespace? (car cs))) (skip (cdr cs)) cs)))))))

(def (runtime-export? x) (fxzero? (module-export-phi x)))

;; the procedure heads of a block, with the arms of one name together: (name params arm ...)
(def (block-signatures file line text forms)
  (let loop ((forms forms) (result []))
    (if (null? forms)
      (reverse result)
      (let (doc (with-catch (lambda (e) (malformed file line text (car forms) e) #f)
                            (cut doc-signature (car forms))))
        (cond
         ((not doc) (loop (cdr forms) result))
         ((and (pair? (cdr doc)) (assq (car doc) result))
          => (lambda (prev)
               (set-cdr! (cdr prev) (append (cddr prev) (cddr doc)))
               (loop (cdr forms) result)))
         (else (loop (cdr forms) (cons doc result))))))))

;; a head that doesn't parse, reported at its line in the block
(def (malformed file line text form e)
  (let* ((name (match form ([_ [(? symbol? name) . _] . _] name) (else "")))
         (key (string-append "(" (if (symbol? name) (symbol->string name) "")))
         (offset (let loop ((lines (string-split text #\newline)) (i 1))
                   (cond ((null? lines) 0)
                         ((and (symbol? name) (string-index-of (car lines) key)) i)
                         (else (loop (cdr lines) (1+ i)))))))
    (report file (+ line offset) 'MALFORMED name
            (exception-reason e))))

;; A type definition, such as (defstruct (Name Super) ...) or (defmessage Name ...), documents
;; its constructor make-Name with the type.
(def (type-covers! seen form)
  (match form
    ([(? symbol? head) spec . _]
     (let (s (symbol->string head))
       (when (and (string-prefix? "def" s) (not (memq head '(def def* definline defalias defrules defsyntax))))
         (let (name (cond ((symbol? spec) spec)
                          ((and (pair? spec) (symbol? (car spec))) (car spec))
                          (else #f)))
           (when name
             (hash-put! seen (string->symbol (string-append "make-" (symbol->string name))) #t))))))
    (else (void))))

(def (check-page file verbose?)
  (let* ((mod (page-module file))
         (exports (and mod (module-exports mod))))
    ;; a module without runtime exports here is one for another target, such as js
    (if (not (and exports (ormap runtime-export? exports)))
      (count! 'SKIPPED)
      (let ((bindings (make-hash-table-eq))
            (phase-1 (make-hash-table-eq))
            (seen (make-hash-table-eq)))
        (for-each (lambda (x)
                    (if (runtime-export? x)
                      (hash-put! bindings (module-export-name x) x)
                      (hash-put! phase-1 (module-export-name x) #t)))
                  exports)
        (for-each
          (lambda (block)
            (let ((line (car block)) (text (cdr block)))
              (match (with-catch (lambda (e) e)
                                 (lambda () (call-with-input-string text (cut read-all <> read))))
                ((? list? forms)
                 (for-each (cut type-covers! seen <>) forms)
                 (for-each (cut check-signature file line bindings phase-1 seen <>)
                           (block-signatures file line text forms)))
                (e (report file line 'UNREAD "" (exception-reason e))))))
          (def-blocks file))
        (when verbose?
          (for-each
            (lambda (x)
              (let (name (module-export-name x))
                (unless (or (hash-get seen name) (not (runtime-export? x)) (generated-name? name))
                  (let* ((b (core-resolve-module-export x))
                         (sig (and (not (import-binding? b)) (binding-signature b))))
                    (when (pair? sig)
                      (report file 0 'MISSING name (render name sig)))))))
            exports))))))

(def (generated-name? name)
  (let (s (symbol->string name))
    (or (string-prefix? "__" s) (string-prefix? "&" s) (string-prefix? "@" s)
        (string-index-of s "::") (string-index-of s "__") (string-index-of s "%"))))

(def (check-signature file line bindings phase-1 seen doc)
  (let ((name (car doc)) (sig (cdr doc)))
    (hash-put! seen name #t)
    (cond
     ((eq? sig 'template) (count! 'TEMPLATE))
     ((hash-get bindings name)
      => (lambda (x)
           (let (bound (binding-signature (core-resolve-module-export x)))
             (cond
              ((eq? bound 'syntax) (report file line 'SYNTAX name))
              ((eq? bound 'other) (count! 'OTHER))
              ((eq? bound 'untyped)
               (if (typed? sig)
                 (report file line 'UNTYPED name (string-append "doc:     " (render name sig)))
                 (count! 'OK)))
              ((same? sig bound) (count! 'OK))
              (else
               (report file line 'MISMATCH name
                       (string-append "doc:     " (render name sig))
                       (string-append "binding: " (render name bound))))))))
     ((hash-get phase-1 name) (count! 'PHASE-1))
     (else (report file line 'NOT-EXPORTED name)))))

(def (main . args)
  (let* ((verbose? (member "-v" args))
         (files (filter (lambda (a) (not (equal? a "-v"))) args))
         (files (if (null? files) (list-sort string<? (markdown-files "src/std")) files)))
    (for-each
      (lambda (file)
        (if (not (file-exists? file))
          (report file 0 'ERROR "" "no such page")
          (with-catch
         (lambda (e)
           (set! failed? #t)
           (report file 0 'ERROR "" (exception-reason e)))
         (cut check-page file verbose?))))
      files)
    (printf "%a\n"
            (string-join (map (lambda (k) (string-append (symbol->string k) " " (number->string (hash-ref counts k 0))))
                              '(OK MISMATCH MALFORMED UNTYPED NOT-EXPORTED SYNTAX TEMPLATE PHASE-1 OTHER UNREAD MISSING SKIPPED ERROR))
                         ", "))
    (exit (if failed? 1 0))))
