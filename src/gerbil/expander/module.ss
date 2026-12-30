;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil.expander modules
prelude: "../core"
package: gerbil/expander
namespace: gx

(export #t)
(import "common" "stx" "core" "top"
        (only-in "index" current-local-index make-local-index context-table->list))
(declare (not safe))

;; internal to the runtime; see runtime/loader.ss
(extern namespace: #f fetch-library-module)

(def __module-registry (make-hash-table))
;; The compilation target of the expansion of each module, or #t if it is the same for all.
(def __module-targets (make-hash-table-eq weak-keys: #t))
;; the module of each prelude context
(def __prelude-modules (make-hash-table-eq weak-keys: #t))
(def __module-pkg-cache (make-hash-table))

(defstruct module-import (source name phi weak?)
  final: #t print: (name))
(defstruct module-export (context key phi name weak?)
  final: #t print: (name))

(defstruct import-set (source phi imports)
  final: #t print: (source phi))
(defstruct export-set (source phi exports)
  final: #t print: (source phi))

(defclass (import-expander user-expander) ()
  constructor: :init!)
(defclass (export-expander user-expander) ()
  constructor: :init!)
(defclass (import-export-expander import-expander export-expander) ()
  constructor: :init!)

(def current-import-expander-phi
  (make-parameter #f))
(def current-export-expander-phi
  (make-parameter #f))
(def current-module-reader-path
  (make-parameter #f))
(def current-module-reader-args
  (make-parameter #f))

(def source-file-settings '(char-encoding: UTF-8 eol-encoding: lf))

(def (call-with-input-source-file path fun)
  (call-with-input-file [path: path . source-file-settings] fun))

(defmethod {:init! module-context}
  (lambda (self id super ns path)
    (set! self.id id)
    (set! self.table (make-symbolic-table #f 0))
    (set! self.super super)
    (set! self.up #f)
    (set! self.down #f)
    (set! self.ns ns)
    (set! self.path path)
    (set! self.import [])
    (set! self.export [])
    (set! self.e #f)
    (set! self.code #f)
    (set! self.submodules [])))

(defmethod {:init! prelude-context}
  (lambda (self ctx (root #f))
    (let (super (or root (core-context-root) (make-root-context)))
      (set! self.super super)
      (set! self.up #f)
      (set! self.down #f)
      (if ctx
        (let ((id   (expander-context-id ctx))
              (path (module-context-path ctx))
              (in   (map core-module-export->import
                         (module-context-export ctx)))
              (e    (delay-atomic (eval-module ctx))))
          (set! self.id id)
          (set! self.table (make-symbolic-table (length in) 0))
          (set! self.path path)
          (set! self.import in)
          (hash-put! __prelude-modules self ctx)
          (set! self.e e)
          (for-each (cut core-bind-weak-import! <> self) in))
        (begin
          (set! self.id #f)
          (set! self.table (make-symbolic-table #f 0))
          (set! self.path #f)
          (set! self.import [])
          (set! self.e #f))))))

(def (import-export-expander-init! (self :- user-expander) e)
  (set! self.e e)
  (set! self.context (current-expander-context))
  (set! self.phi (fx1- (current-expander-phi))))

(defmethod {:init! import-expander}
  import-export-expander-init!)

(defmethod {:init! export-expander}
  import-export-expander-init!)

(defmethod {:init! import-export-expander}
  import-export-expander-init!)

(defmethod {apply-import-expander import-expander}
  (cut core-apply-user-expander <> <> 'apply-import-expander))
(defmethod {apply-export-expander export-expander}
  (cut core-apply-user-expander <> <> 'apply-export-expander))

(def (module-source-path ctx)
  (let* ((path (module-context-path ctx))
         (path (if (pair? path)
                 (last path)
                 path)))
    (and (string? path) path)))

(def (import-module path (reload? #f) (eval? #f))
  (let (ctx ((current-expander-module-import) path reload?))
    (when (and ctx eval?)
      (eval-module ctx))
    ctx))

(def (eval-module mod)
  ((current-expander-module-eval) mod))

(def (core-eval-module obj)
  (def (force-e getf e)
    (parameterize ((current-expander-context e)
                   (current-expander-phi 0))
      (force (getf e))))

  (let recur ((e obj))
    (cond
     ((module-context? e)
      (cond ((core-context-prelude e) => recur))
      (force-e module-context-e e))
     ((prelude-context? e)
      (force-e prelude-context-e e))
     ((stx-string? e)
      (recur (import-module (core-resolve-module-path e))))
     ((core-library-module-path? e)
      (recur (import-module (core-resolve-library-module-path e))))
     (else
      (error "cannot eval module" obj)))))

(def (core-context-prelude (ctx (current-expander-context)))
  (let lp ((e ctx))
    (cond
     ((or (module-context? e)
          (local-context? e))
      (lp (&phi-context-super e)))
     ((prelude-context? e) e)
     (else #f))))

;; A syntax import can itself import a template at the caller's phase, so the
;; walks of the imports go through the modules it imports. A module can be
;; reached in very many ways, as with (for-syntax :std/io): this makes a
;; predicate that is true once for each module in each phase.
(def (make-import-visitor)
  (def seen [])
  (def (phase-table phi)
    (cond
     ((assq phi seen) => cdr)
     (else
      (let (ht (make-hash-table-eq))
        (set! seen (cons (cons phi ht) seen))
        ht))))
  (lambda (ctx phi)
    (let (ht (phase-table phi))
      (if (hash-get ht ctx)
        #f
        (begin
          (hash-put! ht ctx #t)
          #t)))))

;; The linker and extension lookup start at a context. The compiler supplies
;; the imports of a single %#import form, already in source order.
(def (fold-runtime-imports proc init source)
  (def first-visit? (make-import-visitor))
  (def (walk imports phi backwards? r)
    (let lp ((rest imports) (r r))
      (match rest
        ([in . rest]
         (cond
          ((module-import? in)
           (if (fxzero? (fx+ phi (module-import-phi in)))
             (lp rest (proc (module-export-context (module-import-source in)) r))
             (lp rest r)))
          ((import-set? in)
           (let ((ctx (import-set-source in))
                 (iphi (fx+ phi (import-set-phi in))))
             (cond
              ((fxzero? iphi)
               (lp rest (proc ctx r)))
              ((and (fxpositive? iphi) (first-visit? ctx iphi))
               ;; The old template fold reversed each nested result. Visit
               ;; in that effective order before pruning shared subgraphs,
               ;; or a later import can displace an earlier initializer.
               (let (nested (module-context-import ctx))
                 (lp rest (walk (if backwards? (reverse nested) nested)
                                iphi (not backwards?) r))))
              (else (lp rest r)))))
          ((or (module-context? in) (prelude-context? in))
           (lp rest (if (fxzero? phi) (proc in r) r)))
          ((module-export? in)
           (lp rest (if (fxzero? phi) (proc (module-export-context in) r) r)))
          (else
           (error "Unexpected module import" in))))
        (else r))))

  (cond
   ((prelude-context? source)
    (walk (prelude-context-import source) 0 #f init))
   ((module-context? source)
    (let (prelude (core-context-prelude source))
      (walk (module-context-import source) 0 #f
            (if prelude (proc prelude init) init))))
   (else (walk source 0 #f init))))

;; Link dependencies before their users. A prelude can import its own
;; module under the same id, in which case the module takes precedence.
(def (core-runtime-module-deps ctx)
  (def seen (make-hash-table-eq))
  (def (visit dep deps)
    (let (id (expander-context-id dep))
      (if (hash-get seen id)
        deps
        (let (deps (fold-runtime-imports visit deps dep))
          (if (and (prelude-context? dep) (hash-get seen id))
            deps
            (begin
              (hash-put! seen id dep)
              (cons dep deps)))))))
  (reverse (filter expander-context-id (fold-runtime-imports visit [] ctx))))

;; Visit one import depth at a time. Nested modules inherit the imports of
;; their enclosing modules. Index by context so a prelude and its module
;; can both contribute edges even though they have the same id.
(def (runtime-dependency-index ctx)
  (def distances (make-hash-table-eq))
  (def (roots ctx)
    (hash-put! distances ctx 0)
    (let (parent (phi-context-super ctx))
      (if (module-context? parent)
        (cons ctx (roots parent))
        [ctx])))
  (let loop ((level (roots ctx)) (depth 1))
    (def (enqueue dep next)
      (if (hash-get distances dep)
        next
        (begin
          (hash-put! distances dep depth)
          (cons dep next))))
    (let (next (foldl (lambda (ctx next) (fold-runtime-imports enqueue next ctx)) [] level))
      (if (null? next)
        distances
        (loop next (fx1+ depth))))))

;; Cache the index until another import extends this module's import list.
;; A module entered at the REPL inherits an open top level.
(def last-runtime-deps (make-parameter #f))
(def (core-runtime-module-distance ctx provider)
  (let* ((imports (module-context-import ctx))
         (last (last-runtime-deps))
         (deps (if (and last (eq? ctx (car last)) (eq? imports (cadr last)))
                 (cddr last)
                 (let (ht (and (core-context-prelude ctx) (runtime-dependency-index ctx)))
                   (last-runtime-deps (cons* ctx imports ht))
                   ht))))
    (if deps (hash-get deps provider) 1)))

(def (core-runtime-module-dependency? ctx provider)
  (and (core-runtime-module-distance ctx provider) #t))

;; By identity: a module context is a struct that equal? would hash deep and slowly
(def __module-prelude-registry (make-hash-table-eq))
(def (core-module->prelude-context ctx)
  (cond
   ((hash-get __module-prelude-registry ctx))
   (else
    (let (pre (make-prelude-context ctx))
      (hash-put! __module-prelude-registry ctx pre)
      pre))))

;; Macros can choose code for the target, and that of the macros of a module has the same names
;; for each. So one process can't use a module for two targets: that is an error, and not a
;; program with the code of the other target.
(def (check-module-target! ctx)
  (when (module-context? ctx)
    (let (target (hash-get __module-targets ctx))
      (unless (or (not target) (eq? target #t) (eq? target (current-compilation-target)))
        (if (module-for-all-targets? ctx)
          (hash-put! __module-targets ctx #t)
          (raise-syntax-error #f
            "This process has already used the module for another target; use one process per target"
            (expander-context-id ctx) target (current-compilation-target)))))))

;; A module of this Gerbil that isn't in lib/js, such as those of :gerbil. The compiler has these
;; when it compiles their source for js, to make lib/js.
(def (module-for-all-targets? ctx)
  (let ((libdir (path-expand "lib/" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
        (source (module-source-path ctx)))
    (and (string? source) (file-exists? libdir)
         (let (libdir (path-normalize libdir))
           (and (string-prefix? libdir source)
                (let (name (substring source (string-length libdir) (string-length source)))
                  (not (or (string-prefix? "js/" name)
                           (file-exists? (path-expand name (path-expand "js" libdir)))))))))))

(def (core-import-module rpath (reload? #f))
  ;; => #f if the module isn't there, or has to be read again
  (def (imported-module key)
    (alet (ctx (and (not reload?) (hash-get __module-registry key)))
      (check-module-target! ctx)
      ctx))

  (def (import-source path)
    (when (member path (current-expander-path))
      (raise-syntax-error #f "Cyclic expansion"
             (append (member path (reverse (current-expander-path))) [path])))
    (parameterize ((current-expander-context (core-context-root))
                   (current-expander-marks [])
                   (current-expander-phi 0)
                   (current-expander-path
                    (cons path (current-expander-path)))
                   (current-import-expander-phi #f)
                   (current-export-expander-phi #f))
      (let-values (((pre id ns body) (core-read-module path)))
        (let* ((prelude
                (cond
                 ((prelude-context? pre) pre)
                 ((module-context? pre)
                  (core-module->prelude-context pre))
                 ((string? pre)
                  (core-module->prelude-context
                   (core-import-module pre)))
                 ((not pre)
                  (or (current-expander-module-prelude)
                      (make-prelude-context #f)))
                 (else
                  (error "cannot import module; unknown prelude" rpath pre))))
               ;; it can be a context from before, such as the language of gxi
               (_ (check-module-target! (hash-get __prelude-modules prelude)))
               ;; A file or package prelude is known only after reading the
               ;; directives. Re-read only for a language that supplies a
               ;; different reader. #lang has already read its own body.
               (body
                (if (and (string? pre) (not (equal? (path-extension path) ".ssi")))
                  (cond
                   ((core-prelude-readtable prelude)
                    => (lambda (rt)
                         (parameterize ((current-readtable rt))
                           (let-values (((pre id ns forms) (core-read-module/sexp path)))
                             forms))))
                   (else body))
                  body))
               (ctx
                (make-module-context id prelude ns path))
               (body
                (core-expand-module-begin body ctx (current-expander-postpone-bodies?))))
          (def (quote-body body)
            (core-quote-syntax
             (core-cons '%#begin body)
             path ctx []))
          (if (procedure? body)
            (begin
              (set! (&module-context-e ctx)
                (delay-atomic
                 (begin0 (eval-syntax* (core-finish-module-body! ctx))
                   ;; Nothing needs it anymore, and it is large.
                   (set! (&module-context-code ctx) #f))))
              (set! (&module-context-code ctx)
                (delay-atomic (quote-body (body)))))
            (let (body (quote-body body))
              (set! (&module-context-e ctx)
                (delay-atomic (eval-syntax* body)))
              (set! (&module-context-code ctx)
                body)))
          ;; another file for this module, such as that in lib/js
          (unless reload?
            (check-module-target! (hash-get __module-registry id)))
          (hash-put! __module-targets ctx (current-compilation-target))
          (hash-put! __module-registry path ctx)
          (hash-put! __module-registry id ctx)
          ctx))))

  (def (import-submodule rpath)
    (with ([origin . refs] rpath)
      (let (ctx (if origin
                  (core-import-module origin reload?)
                  (current-expander-context)))
        (let lp ((rest refs) (ctx ctx))
          (match rest
            ([id . rest]
             (let (bind (resolve-identifier id 0 ctx))
               (if (and (syntax-binding? bind)
                        (module-context? (&syntax-binding-e bind)))
                 (lp rest (&syntax-binding-e bind))
                 (error "cannot import submodule; not bound as a module" rpath id bind))))
            (else ctx))))))

  (cond
   ((imported-module rpath))
   ((list? rpath)
    (import-submodule rpath))
   ((core-library-module-path? rpath)
    (let (ctx (core-import-module (core-resolve-library-module-path rpath)
                                  reload?))
      (hash-put! __module-registry rpath ctx)
      ctx))
   (else
    (let (npath (path-normalize rpath))
      (cond
       ((imported-module npath))
       (else (import-source npath)))))))

;; Language hooks live at phase one. Resolve through the prelude so
;; renamed and re-exported reader bindings work the same way as macros.
(def (core-prelude-readtable prelude)
  (alet (binding (resolve-identifier 'lang-readtable 1 prelude))
    (let (make-rt (eval-syntax (binding-id binding)))
      (check-procedure make-rt)
      (make-rt))))

(def (core-read-module path)
  (with-catch
   (lambda (exn)
     (if (datum-parsing-exception? exn)
       (let (pos (datum-parsing-exception-filepos exn))
         (if (= pos 0)
           (core-read-module/lang path)
           (raise-syntax-error 'read-module "error reading module" path
                               (parameterize ((dump-stack-trace? #f))
                                 (call-with-output-string "" (cut display-exception exn <>)))
                               [line: (##filepos-line pos) col: (##filepos-col pos)])))
       (raise-syntax-error 'read-module "error reading module" path
                           (parameterize ((dump-stack-trace? #f))
                             (call-with-output-string "" (cut display-exception exn <>))))))
   (cut core-read-module/sexp path)))

(def (core-read-module/sexp path)
  (let lp ((body (read-syntax-from-file path)) (pre #f) (ns #f) (pkg #f))
    (core-syntax-case body ()
      ((prelude: prelude . rest)
       (lp rest prelude ns pkg))
      ((namespace: ns . rest)
       (let (ns (cond
                 ((identifier? ns)
                  (symbol->string (stx-e ns)))
                 ((stx-string? ns)
                  (stx-e ns))
                 ((stx-false? ns)
                  #!void)
                 (else
                  (raise-syntax-error 'import
                    "Bad syntax; illegal namespace" ns))))
         (lp rest pre ns pkg)))
      ((package: pkg . rest)
       (let (pkg (cond
                  ((identifier? pkg)
                   (symbol->string (stx-e pkg)))
                  ((or (stx-string? pkg) (stx-false? pkg))
                   (stx-e pkg))
                  (else
                   (raise-syntax-error 'import
                     "Bad syntax; Illegal package name" pkg))))
         (lp rest pre ns pkg)))
      (else
       (let* (((values pre ns pkg)
               (if pkg
                 (values pre ns pkg)
                 (core-read-module-package path pre ns)))
              (prelude
               (cond
                ((core-bound-module-prelude? pre)
                 (syntax-local-e pre))
                ((core-library-module-path? pre)
                 (core-resolve-library-module-path pre))
                ((stx-string? pre)
                 (core-resolve-module-path pre path))
                (else
                 (stx-e pre))))
              (path-id   (core-module-path->namespace path))
              (pkg-id (if pkg (string-append pkg "/" path-id) path-id))
              (module-id (string->symbol pkg-id))
              (module-ns (if (void? ns) #f (or ns pkg-id))))
         (values prelude module-id module-ns body))))))

(def (core-read-module/lang path)
  (def (default-read-module-body inp)
    (let lp ((body []))
      (let (next (read-syntax inp))
        (if (eof-object? next)
          (reverse body)
          (lp (cons next body))))))

  (def (read-body inp pre ns pkg args)
    (let* (((values pre ns pkg)
            (if pkg
              (values pre ns pkg)
              (core-read-module-package path pre ns)))
           (prelude
            (import-module pre))
           (read-module-body
            (cond
             ((find (match <>
                      ((module-export _ _ 1 (eq? 'read-module-body)) #t)
                      (else #f))
                    (&module-context-export prelude))
              => (lambda (xport)
                   (let (proc
                         (with-catch void
                                     (cut eval-syntax (binding-id (core-resolve-module-export xport)))))
                     (if (procedure? proc) proc
                         (raise-syntax-error #f
                           "Illegal #lang prelude; read-module-body is not a procedure"
                           path pre proc)))))
             (else default-read-module-body)))
           (path-id (core-module-path->namespace path))
           (pkg-id (if pkg (string-append pkg "/" path-id) path-id))
           (module-id (string->symbol pkg-id))
           (module-ns (or ns pkg-id))
           (body
            (parameterize ((current-module-reader-path path)
                           (current-module-reader-args args))
              (read-module-body inp))))
      (values prelude module-id module-ns body)))

  (def (string-e obj what)
    (cond
     ((string? obj) obj)
     ((symbol? obj)
      (symbol->string obj))
     (else
      (raise-syntax-error #f (string-append "Illegal module " what) path obj))))

  (def (read-lang-args inp args)
    (match args
      ([prelude . args]
       (let* ((pkg (pgetq package: args))
              (pkg (and pkg (string-e pkg "package")))
              (ns (pgetq namespace: args))
              (ns (and ns (string-e ns "namespace"))))
         (read-body inp prelude ns pkg args)))
      (else
       (raise-syntax-error #f "Illegal #lang arguments; missing prelude" path))))

  (def (read-lang inp)
    (let (head (read-line inp))
      (cond
       ((string-index head #\space)
        => (lambda (ix)
             (let (lang (substring head 0 ix))
               (if (equal? lang "#lang")
                 (let* ((rest (substring head (fx1+ ix) (string-length head)))
                        (args
                         (with-catch
                          (cut raise-syntax-error #f "Illegal #lang arguments" path <>)
                          (cut call-with-input-string rest (cut read-all <> read)))))
                   (read-lang-args inp args))
                 (raise-syntax-error #f "Illegal module syntax" path)))))
       (else
        (raise-syntax-error #f "Illegal module syntax" path)))))

  (def (read-e inp)
    (if (eq? (peek-char inp) #\#)
      (read-lang inp)
      (raise-syntax-error #f "Illegal module syntax" path)))

  (call-with-input-source-file path read-e))

(def (core-read-module-package path pre ns)
  (def (string-e e)
    (cond
     ((symbol? e)
      (symbol->string e))
     ((string? e) e)
     (else
      (raise-syntax-error #f "Malformed package info; unexpected datum" e))))

  (let lp ((dir (path-directory path))
           (pkg-path []))
    (let (gerbil.pkg (path-expand "gerbil.pkg" dir))
      (if (file-exists? gerbil.pkg)
        (let (plist (core-library-package-plist dir #t))
          (cond
           ((null? plist)               ; empty
            (let (pkg (and (not (null? pkg-path))
                           (string-join pkg-path "/")))
              (values pre ns pkg)))
           ((list? plist)               ; property list
            (let* ((root (pgetq package: plist))
                   (pkg (let (pkg-path
                              (if root
                                (cons (string-e root) pkg-path)
                                pkg-path))
                          (and (not (null? pkg-path))
                               (string-join pkg-path "/"))))
                   (ns (let (ns (or ns (pgetq namespace: plist)))
                         (and ns (string-e ns))))
                   (pre (or pre (pgetq prelude: plist))))
              (values pre ns pkg)))
           (else
            (raise-syntax-error #f "Malformed package info; unexpected datum" plist))))
        (let (dir* (path-strip-trailing-directory-separator dir))
          (if (or (string-empty? dir*) (equal? dir dir*))
            (values pre ns #f)         ; reached root -- no gerbil.pkg
            (let ((xpath (path-strip-directory dir*))
                  (xdir (path-directory dir*)))
              (lp xdir (cons xpath pkg-path)))))))))

(def (core-module-path->namespace path)
  (path-strip-extension (path-strip-directory path)))

(def (core-module-path->id path)
  (string->symbol (core-module-path->namespace path)))

;; rel: source-location/path
;; Without an extension, try .ss, .sld and .scm like a library module path;
;; when none exists, resolve the .ss path so the error names it.
(def (core-resolve-module-path stx-path (rel #f))
  (let ((path (stx-e stx-path))
        (rel (or (stx-source stx-path) rel)))
    (if (string-empty? (path-extension path))
      (let lp ((exts '(".ss" ".sld" ".scm")) (default #f))
        (match exts
          ([ext . rest]
           (let (resolved (core-resolve-path (string-append path ext) rel))
             (if (file-exists? resolved)
               resolved
               (lp rest (or default resolved)))))
          (else default)))
      (core-resolve-path path rel))))

;; for each path in load-path look for subpath with .ssi
;; (compiled module interface), then .ss, .sld or .scm source.
;; A module that isn't on the load path can be fetched; as in the runtime's loader, it is
;; fetched once, and if it is still missing after that, it is an error.
(def (core-resolve-library-module-path libpath (fetch? #t))
  (let* ((spath (symbol->string (stx-e libpath)))
         (spath (substring spath 1 (string-length spath)))
         (ext (path-extension spath))
         (ssi (if (string-empty? ext)
                (string-append spath ".ssi")
                (string-append (path-strip-extension spath) ".ssi")))
         (srcs (if (string-empty? ext)
                 (map (lambda (ext) (string-append spath ext))
                      '(".ss" ".sld" ".scm"))
                 [spath])))
    (let lp ((rest (load-path)))
      (match rest
        ([dir . rest]
         (def (resolve ssi srcs)
           (let (compiled-path (path-expand ssi dir))
             (if (file-exists? compiled-path)
               (path-normalize compiled-path)
               (let lpr ((rest-src srcs))
                 (match rest-src
                   ([src . rest-src]
                    (let (src-path (path-expand src dir))
                      (if (file-exists? src-path)
                        (path-normalize src-path)
                        (lpr rest-src))))
                   (else
                    (lp rest)))))))
         (cond
          ((core-library-package-path-prefix dir)
           => (lambda (prefix)
                (if (string-prefix? prefix spath)
                  (let ((ssi (substring ssi (string-length prefix) (string-length ssi)))
                        (srcs (map (lambda (src) (substring src (string-length prefix) (string-length src)))
                                   srcs)))
                    (resolve ssi srcs))
                  (lp rest))))
          (else
           (resolve ssi srcs))))
        ([]
         (if (and fetch? (fetch-library-module (path-strip-extension ssi) #t))
           (core-resolve-library-module-path libpath #f)
           (raise-syntax-error #f "cannot find library module" libpath)))))))

(def (core-resolve-library-relative-module-path modpath)
  (def (resolve path base)
    (cond
     ((string-rindex base #\/)
      => (lambda (idx)
           (core-resolve-library-module-path
            (string->symbol
             (string-append ":" (substring base 0 idx) "/" path)))))
     (else
      (core-resolve-library-module-path
       (string->symbol
        (string-append ":" path))))))

  (let ((spath (symbol->string (stx-e modpath)))
        (mod (core-context-top (current-expander-context) module-context?)))
    (unless mod
      (raise-syntax-error #f "cannot resolve relative module path; not in module context" modpath))
    (let (mpath (symbol->string (expander-context-id mod)))
      (let lp ((spath spath) (mpath mpath))
        (cond
         ((string-prefix? "../" spath)
          (cond
           ((string-rindex mpath #\/)
            => (lambda (idx)
                 (lp (substring spath 3 (string-length spath))
                     (substring mpath 0 idx))))
           (else
            (raise-syntax-error #f "cannot resolve relative module path; illegal traversal" modpath))))
         ((string-prefix? "./" spath)
          (lp (substring spath 2 (string-length spath)) mpath))
         (else
          (resolve spath mpath)))))))

(def (core-library-package-path-prefix dir)
  (cond
   ((pgetq package: (core-library-package-plist dir))
    => (lambda (pkg)
         (string-append (symbol->string pkg) "/")))
   (else #f)))

(def (core-library-package-plist dir (exists? #f))
  (cond
   ((hash-get __module-pkg-cache dir))
   (else
    (let* ((gerbil.pkg (path-expand "gerbil.pkg" dir))
           (plist
            (if (or exists? (file-exists? gerbil.pkg))
              (let (e (call-with-input-source-file gerbil.pkg read))
                (cond
                 ((eof-object? e) [])
                 ((list? e) e)
                 (else
                  (raise-syntax-error #f "Malformed package info; unexpected datum"
                                      gerbil.pkg e))))
              [])))
      (hash-put! __module-pkg-cache dir plist)
      plist))))

(def (core-library-module-path? stx)
  (core-special-module-path? stx #\:))

(def (core-library-relative-module-path? stx)
  (core-special-module-path? stx #\.))

(def (core-special-module-path? stx char)
  (and (identifier? stx)
       (interned-symbol? (stx-e stx))
       (let (str (symbol->string (stx-e stx)))
         (and (fx> (string-length str) 1)
              (eq? (string-ref str 0) char)))))

(def (core-bound-prelude? stx)
  (core-bound-identifier? stx
                          (cut expander-binding? <> prelude-context?)))

(def (core-bound-module? stx)
  (core-bound-identifier? stx
                          (cut expander-binding? <> module-context?)))

(def (core-bound-module-prelude? stx)
  (def (module-prelude? e)
    (or (module-context? e)
        (prelude-context? e)))

  (core-bound-identifier? stx
                          (cut expander-binding? <> module-prelude?)))

(def (core-bind-import! in
                        (ctx (current-expander-context))
                        (force-weak? #f))
  (with ((module-import source key phi weak?) in)
    (core-bind! key
                (let (e (core-resolve-module-export source))
                  (make-import-binding (&binding-id e) key phi
                                       e (&module-export-context source)
                                       (or force-weak? weak?)))
                core-context-rebind? phi ctx)))

(def (core-bind-weak-import! in (ctx (current-expander-context)))
  (core-bind-import! in ctx #t))

(def (core-resolve-module-export out)
  (def (subst key)
    (match key
      ([id . mark]
       (with ((expander-mark subst) mark)
         (or (and subst (hash-get subst id))
             (raise-syntax-error #f "Illegal key; missing substitution" key))))
      (else key)))

  (with ((module-export ctx key phi _ _) out)
    (core-context-resolve (core-context-shift ctx phi) (subst key))))

(def (core-module-export->import out (rename #f) (dphi 0))
  (with ((module-export ctx key phi name weak?) out)
    (make-module-import out (or rename name) (fx+ phi dphi) weak?)))

;;; expansion
(def (core-expand-module% stx)
  (def (make-context id)
    (let* ((super
            (current-expander-context))
           (bind-id (stx-e id))
           (mod-id
            (if (module-context? super)
              (make-symbol (expander-context-id super) "~" bind-id)
              bind-id))
           (ns
            (symbol->string mod-id))
           (path
            (if (module-context? super)
              (let (path (&module-context-path super))
                (cond
                 ((or (pair? path) (null? path)) (cons bind-id path))
                 ((not path) bind-id)
                 (else [bind-id path])))
              bind-id)))
      (make-module-context mod-id super ns path)))

  (def (valid-module-id? id)
    (let* ((str (symbol->string id))
           (len (string-length str)))
      (and (fx>= len 1)
           (let loop ((index (fx- (string-length str) 1)))
             (if (fx>= index 0)
               (let (c (string-ref str index))
                 (and (or (and (char>=? c #\a) (char<=? c #\z))
                          (and (char>=? c #\A) (char<=? c #\Z))
                          (and (char>=? c #\0) (char<=? c #\9))
                          (char=? c #\_)
                          (char=? c #\-))
                      (loop (fx- index 1))))
               #t)))))

  (core-syntax-case stx ()
    ((_ id . body)
     (and (identifier? id)
          (stx-list? body))
     (if (valid-module-id? (stx-e #'id))
       (let* ((ctx (make-context id))
              (body
               (core-expand-module-begin body ctx))
              (body
               (core-quote-syntax
                (core-cons '%#begin body)
                (stx-source stx))))
         (set! (&module-context-e ctx)
           (delay-atomic (eval-syntax* body)))
         (set! (&module-context-code ctx)
           body)
         (core-bind-syntax! id ctx)
         (let (super (&phi-context-super ctx))
           (when (module-context? super)
             (set! (&module-context-submodules super)
               (cons ctx (&module-context-submodules super)))))
         (core-quote-syntax
          (core-list '%#module
                     (core-quote-syntax id)
                     body)
          (stx-source stx)))
       (raise-syntax-error #f "invalid module id; allowed characters are A-Z,a-z,0-9,_,-"
                           stx #'id)))))

;; Files that a macro read to expand a module, as a header of C, each with the time of its last modification. They belong to
;; the expansion that used them, so they are there also when it's imported again from the cache.
(def module-input-files-table (make-hash-table-eq weak-keys: #t))

(def (core-add-input-file! path)
  (alet (ctx (core-context-top (current-expander-context) module-context?))
    (let ((path (path-expand path)) (files (hash-ref module-input-files-table ctx [])))
      (unless (assoc path files)
        (hash-put! module-input-files-table ctx
                   (cons (cons path (input-file-time path)) files))))))

;; #f if it isn't there
(def (input-file-time path)
  (and (file-exists? path)
       (time->seconds (file-info-last-modification-time (file-info path)))))

;; also those of the modules in it
(def (module-input-files ctx)
  (foldl (lambda (mod files) (append (module-input-files mod) files))
         (hash-ref module-input-files-table ctx [])
         (module-context-submodules ctx)))

;; Compiled files that a macro made for an import of a module, in a cache of the user as for a header of C. A library needs
;; its own copy of them. Each is a pair of the directory of the cache, and the paths in it.
(def module-provided-files-table (make-hash-table-eq weak-keys: #t))

(def (core-add-provided-files! root files)
  (alet (ctx (core-context-top (current-expander-context) module-context?))
    (hash-put! module-provided-files-table ctx
               (cons (cons root files) (hash-ref module-provided-files-table ctx [])))))

;; also those of the modules in it
(def (module-provided-files ctx)
  (foldl (lambda (mod files) (append (module-provided-files mod) files))
         (hash-ref module-provided-files-table ctx [])
         (module-context-submodules ctx)))

;; An export that was expanded before the rest of its module
(defstruct expanded-export (e)
  final: #t)

;; Expand the body of a module now if it was postponed.
(def (core-finish-module-body! ctx)
  (let (code (&module-context-code ctx))
    (if (promise? code)
      (let (body (force code))
        (set! (&module-context-code ctx) body)
        body)
      code)))

;; The expansion of a body can depend on that of the modules it imports: only then
;; is it known, for example, which of their bindings are assigned.
(def (core-finish-imports! ctx)
  (def (finish! in)
    (cond
     ((module-context? in) (core-finish-module-body! in))
     ((module-import? in) (finish! (&module-import-source in)))
     ((module-export? in) (finish! (&module-export-context in)))
     ((import-set? in) (finish! (&import-set-source in)))))
  (let loop ((ctx ctx))
    (cond
     ((module-context? ctx)
      (for-each finish! (&module-context-import ctx))
      (loop (&phi-context-super ctx)))
     ((prelude-context? ctx)
      (for-each finish! (&prelude-context-import ctx))))))

;; With postpone?, the result can be a procedure that returns the expanded body.
(def (core-expand-module-begin body ctx (postpone? #f))
  (parameterize ((current-local-index (make-local-index))
                 (current-expander-context ctx)
                 (current-expander-phi 0))
    (core-bind-feature! 'gerbil-module #t)
    (let (stx (core-expand-head (cons '%%begin-module body)))
      (core-syntax-case stx (%#begin-module)
        ((%#begin-module . body)
         (if (sealed-syntax? stx) ; full expansion
           body
           (core-expand-module-body body postpone?)))
        (else
         (raise-syntax-error #f "Illegal module body expansion" stx))))))

(def (core-expand-module-body body (postpone? #f))
  ;; A declaration can name a type defined later in this module. Install
  ;; macro properties during the head scan; resolve types before expanding RHSs.
  (def pending-types [])
  (def (expand-special hd K rest r)
    (core-syntax-case hd (%#define-values
                          %#define-runtime
			  %#bind-runtime-properties!
			  %#export)
      ((%#define-values hd-bind expr . props)
       (and (core-bind-values? hd-bind)
	    (stx-list? props)
	    (not (stx-null? props)))
       (begin
	 (core-bind-values! hd-bind)
	 (K (cons (core-cons '%#bind-runtime-properties!
		             [hd-bind props])
		  rest)
	    (cons (core-cons '%#define-values
		             [hd-bind expr])
		  r))))
      ((%#define-values hd-bind expr)
       (core-bind-values? hd-bind)
       (begin
         (core-bind-values! hd-bind)
         (K rest (cons hd r))))
      ;; TODO generalize for multi-value properties
      ((%#bind-runtime-properties! (id) props)
       (let (bind (resolve-identifier id))
	 (set! pending-types (core-bind-head-properties! bind props pending-types))
	 (K rest r)))
      ((%#define-runtime id eid . props)
       (and (identifier? id) (identifier? eid) (stx-list? props)
            (not (stx-null? props)))
       (let (head (core-expand-top (core-cons '%#define-runtime [id eid])))
         (set! pending-types
           (core-bind-head-properties! (resolve-identifier id) props pending-types #t))
         (K rest (cons head r))))
      ((%#export . _)
       (K rest (cons hd r)))
      (else
       (K rest (cons (core-expand-top hd) r)))))

  (def (expand-body rbody)
    (let lp ((rest rbody) (body []))
      (match rest
        ;; an export that was expanded before the rest
        ([(? expanded-export? hd) . rest]
         (lp rest (cons (&expanded-export-e hd) body)))
        ([hd . rest]
         (core-syntax-case hd (%#define-values %#export)
           ((%#define-values hd-bind expr)
            (lp rest
                (cons
                 (core-quote-syntax
                  (core-list '%#define-values
                             (core-quote-bind-values hd-bind)
                             (core-expand-expression expr))
                  (stx-source hd))
                 body)))
           ((%#export . _)
            (lp rest
                (cons (core-expand-export% hd) body)))
           ((form . _)
            (core-bound-identifier? form special-form-binding?)
            (lp rest (cons hd body)))
           (else
            (lp rest (cons (core-expand-expression hd) body)))))
        (else body))))

  (def (expand-exports rbody)
    (let lp ((rest rbody) (r []))
      (match rest
        ([hd . rest]
         (core-syntax-case hd (%#export)
           ((%#export . _)
            (lp rest (cons (make-expanded-export (core-expand-export% hd)) r)))
           (else
            (lp rest (cons hd r)))))
        (else (reverse r)))))

  ;; Evaluation can come from anywhere, so go back to the state of this expansion.
  (def (postpone-body heads)
    (let ((ctx (current-expander-context))
          (path (current-expander-path))
          (local-index (current-local-index)))
      (lambda ()
        (parameterize ((current-expander-context ctx)
                       (current-expander-path path)
                       (current-expander-marks [])
                       (current-expander-phi 0)
                       (current-import-expander-phi #f)
                       (current-export-expander-phi #f)
                       (current-local-index local-index))
          (core-finish-imports! ctx)
          (expand-body heads)))))

  (let (heads (core-expand-block (cons '%#begin-module body)
                                 expand-special #f values))
    (core-bind-pending-types! pending-types)
    (if postpone?
      (postpone-body (expand-exports heads))
      (begin
        ;; A nested module isn't postponed, but its imports can be.
        (when (current-expander-postpone-bodies?)
          (core-finish-imports! (current-expander-context)))
        (expand-body heads)))))

(def (core-expand-import/export stx expanded? method current-phi expand1)
  (def (K rest r)
    (core-syntax-case rest ()
      ((hd . rest)
       (step hd rest r))
      (else r)))

  (def (step hd rest r)
    (core-syntax-case hd ()
      ((phi: dphi . body)
       (stx-fixnum? dphi)
       (let (rbody
             (parameterize ((current-phi (fx+ (stx-e dphi) (current-phi))))
               (K body [])))
         (K rest (append rbody r))))
      ((begin: . body)
       (K (stx-foldr cons rest body) r))
      ((macro . body)
       (core-bound-identifier? macro syntax-binding?)
       (K (cons (core-apply-expander (syntax-local-e macro) hd method)
                rest)
          r))
      (else
       (if (expanded? (stx-e hd))
         (K rest (cons (stx-e hd) r))
         (expand1 hd K rest r)))))

  (core-syntax-case stx ()
    ((_ . body)
     (cond
      ((current-phi)
       (K body []))
      (else
       (parameterize ((current-phi (current-expander-phi)))
         (K body [])))))))

(def (core-expand-import% stx (internal-expand? #f))
  (def (expand1 hd K rest r)
    (cond
     ((core-bound-module? hd)
      (import1 (syntax-local-e hd)
               K rest r))
     ((core-library-module-path? hd)
      (import1 (import-module
                (core-resolve-library-module-path hd))
               K rest r))
     ((core-library-relative-module-path? hd)
      (import1 (import-module
                (core-resolve-library-relative-module-path hd))
               K rest r))
     (else
      (let (e (stx-e hd))
        (cond
         ((pair? e)
          (case (stx-e (car e))
            ((spec:)
             (import-spec hd K rest r))
            ((in:)
             (import-submodule hd K rest r))
            ((runtime:)
             (import-runtime hd K rest r))
            (else
             (raise-syntax-error #f "Bad syntax; illegal import" stx hd))))
         ((string? e)
          (import1 (import-module
                    (core-resolve-module-path hd (stx-source stx)))
                   K rest r))
         ((module-context? e)
          (K rest (cons e r)))
         (else
          (raise-syntax-error #f "Bad syntax; illegal import" stx hd)))))))

  (def (import1 ctx K rest r)
    (let (dphi (fx- (current-import-expander-phi)
                    (current-expander-phi)))
      (K rest
         (cons (make-import-set ctx dphi
                                (map (cut core-module-export->import <> #f dphi)
                                     (&module-context-export ctx)))
               r))))

  (def (import-submodule hd K rest r)
    (core-syntax-case hd ()
      ((_ . spath)
       (import1 (import-spec-source spath) K rest r))))

  (def (import-runtime hd K rest r)
    (core-syntax-case hd ()
      ((_ . spath)
       (K rest (cons (import-spec-source spath) r)))))

  (def (import-spec hd K rest r)
    (core-syntax-case hd ()
      ((_ path)
       (K rest (cons (import-spec-source path) r)))
      ((_ path . specs)
       (let ((src-ctx (import-spec-source path))
             (exports (make-hash-table))
             (specs (syntax->list specs)))
         (for-each
           (lambda (out)
             (hash-put! exports
                        (cons (&module-export-phi out)
                              (&module-export-name out))
                        out))
           (&module-context-export src-ctx))
         (K rest
            (foldl
              (lambda (spec r)
                (core-syntax-case spec ()
                  ((phi name src-phi src-name)
                   (and (stx-fixnum? src-phi)
                        (identifier? src-name)
                        (stx-fixnum? phi)
                        (identifier? name))
                   (let ((src-phi (stx-e src-phi))
                         (src-name (core-identifier-key src-name))
                         (phi (stx-e phi))
                         (name (core-identifier-key name)))
                     (cond
                      ((hash-get exports (cons src-phi src-name))
                       => (lambda (out)
                            (cons (core-module-export->import
                                   out name (fx- phi src-phi))
                                  r)))
                      (else
                       (raise-syntax-error #f "Bad syntax; no matching export"
                                           stx hd)))))))
              r specs))))))

  (def (import-spec-source spath)
    (core-import-nested-module spath stx))

  (def (import! rbody)
    (def current-ctx (current-expander-context))
    (def deps (make-hash-table-eq))

    (def (bind! hd)
      (core-bind-import! hd current-ctx))

    (let lp ((rest rbody) (body []))
      (match rest
        ([hd . rest]
         (cond
          ((module-import? hd)
           (bind! hd)
           (when (and (fxpositive? (&module-import-phi hd))
                      (fxzero? (&module-export-phi (&module-import-source hd))))
             (hash-put! deps
                        (&module-export-context (&module-import-source hd))
                        #t)))
          ((import-set? hd)
           (for-each bind! (&import-set-imports hd))
           (when (fxpositive? (&import-set-phi hd))
             (hash-put! deps (&import-set-source hd) #t)))
          ((module-context? hd))
          (else
           (raise-syntax-error #f "Unexpected import" stx hd)))
         (lp rest (cons hd body)))
        (else
         (when (module-context? current-ctx)
           (set! (&module-context-import current-ctx)
             (foldl cons (&module-context-import current-ctx) body)))
         ;; eval expander deps
         (hash-for-each (lambda (ctx _) (eval-module ctx)) deps)
         body))))

  (def (expanded-import? e)
    (or (import-set? e)
        (module-import? e)
        (module-context? e)))

  (let (rbody (core-expand-import/export stx expanded-import?
                                         'apply-import-expander
                                         current-import-expander-phi
                                         expand1))
    (if internal-expand?
      (reverse rbody)
      (core-quote-syntax
       (core-cons '%#import (import! rbody))
       (stx-source stx)))))

(def (core-import-nested-module spath where)
  (core-syntax-case spath ()
    ((origin . sub)
     (let (origin-ctx
           (if (stx-false? origin)
             (current-expander-context)
             (import-module origin)))
       (let lp ((rest sub) (ctx origin-ctx))
         (core-syntax-case rest ()
           ((id . rest)
            (let (bind (resolve-identifier id 0 ctx))
              (unless (and (syntax-binding? bind)
                           (module-context? (&syntax-binding-e bind)))
                (raise-syntax-error #f "Bad syntax; not bound as module"
                                    where spath id))
              (lp rest (&syntax-binding-e bind))))
           (else ctx)))))))

(def (core-expand-import-source hd)
  (core-expand-import% ['import-internal% hd] #t))

(def (core-expand-export% stx (internal-expand? #f))
  (def (make-export bind
                    (phi (current-export-expander-phi))
                    (ctx (current-expander-context))
                    (name #f))
    (let* ((key (&binding-key bind))
           (export-key (if name (core-identifier-key name) key)))
      (make-module-export ctx key phi export-key
                          (or (extern-binding? bind)
                              (import-binding? bind)))))

  (def (expand1 hd K rest r)
    (core-syntax-case hd ()
      (#t
       (let* ((current-ctx (current-expander-context))
              (current-phi (current-export-expander-phi))
              (phi-ctx     (core-context-shift current-ctx current-phi))
              (phi-bind    (context-table->list (&expander-context-table phi-ctx))))
         (let lp ((bind-rest phi-bind) (set []))
           (match bind-rest
             ([[key . bind] . bind-rest]
              (if (or (import-binding? bind)
                      (private-feature-binding? bind))
                (lp bind-rest set)
                (lp bind-rest
                    (cons (make-export bind current-phi current-ctx)
                          set))))
             (else
              (K rest (cons (make-export-set #f current-phi set) r)))))))
      (id
       (identifier? id)
       (cond
        ((core-resolve-identifier id (current-export-expander-phi))
         => (lambda (bind)
              (K rest (cons (make-export bind) r))))
        (else
         (raise-syntax-error #f "Reference to unbound identifier" stx hd))))
      ((spec: phi id name)
       (and (stx-fixnum? phi) (identifier? id) (identifier? name))
       (let (phi (stx-e phi))
         (cond
          ((core-resolve-identifier id phi)
           => (lambda (bind)
                (K rest (cons (make-export bind phi (current-expander-context)
                                           name)
                              r))))
          (else
           (raise-syntax-error #f "Reference to unbound identifier"
                               stx hd id)))))
      ((rename: id name)
       (let (phi (current-export-expander-phi))
         (cond
          ((core-resolve-identifier id phi)
           => (lambda (bind)
                (K rest (cons (make-export bind phi (current-expander-context)
                                           name)
                              r))))
          (else
           (raise-syntax-error #f "Reference to unbound identifier"
                               stx hd id)))))
      ((import: . in)
       (stx-list? in)
       (let lp ((in-rest in) (r r))
         (core-syntax-case in-rest ()
           ((hd . in-rest)
            (let (src
                  (cond
                   ((core-bound-module? hd)
                    (syntax-local-e hd))
                   ((core-library-module-path? hd)
                    (import-module
                     (core-resolve-library-module-path hd)))
                   ((core-library-relative-module-path? hd)
                    (import-module
                     (core-resolve-library-relative-module-path hd)))
                   ((stx-string? hd)
                    (import-module
                     (core-resolve-module-path hd (stx-source stx))))
                   (else
                    (core-syntax-case hd ()
                      ((in: . spath)
                       (core-import-nested-module spath stx))
                      (else
                       (raise-syntax-error #f
                         "Bad syntax; illegal re-export" stx hd))))))
              (lp in-rest (export-imports src r))))
           (else
            (K rest r)))))
      (else
       (raise-syntax-error #f "Bad syntax; illegal export" stx hd))))

  (def (export-imports src r)
    (def current-ctx (current-expander-context))
    (def current-phi (current-export-expander-phi))

    (def (import->export in)
      (with ((module-import out key phi) in)
        (make-module-export current-ctx key phi key #t)))

    (def (fold-e in r)
      (match in
        ((module-import out key phi)
         (if (and (fx= phi current-phi)
                  (eq? src (&module-export-context out)))
           (cons (import->export in) r)
           r))
        ((import-set ctx phi imports)
         (if (and (fx= phi current-phi)
                  (eq? src ctx))
           (foldl (lambda (in r) (cons (import->export in) r))
                  r imports)
           r))
        (else r)))

    (cons (make-export-set src current-phi
                           (foldl fold-e [] (&module-context-import current-ctx)))
          r))

  (def (export! rbody)
    (def current-ctx (current-expander-context))

    (def (fold-e out r)
      (cond
       ((module-export? out)
        (cons out r))
       ((export-set? out)
        (foldl cons r (&export-set-exports out)))
       (else r)))

    (let (body (reverse rbody))
      (set! (&module-context-export current-ctx)
        (foldl fold-e (&module-context-export current-ctx) body))
      body))

  (def (expanded-export? e)
    (or (module-export? e)
        (export-set? e)))

  (cond
   ((or (module-context? (current-expander-context)) internal-expand?)
    (let (rbody (core-expand-import/export stx expanded-export?
                                           'apply-export-expander
                                           current-export-expander-phi
                                           expand1))
      (if internal-expand?
        (reverse rbody)
        (core-quote-syntax
         (core-cons '%#export (export! rbody))
         (stx-source stx)))))
   ((top-context? (current-expander-context))
    (core-quote-syntax
     (core-cons '%#begin [])
     (stx-source stx)))
   (else
    (raise-syntax-error #f "Illegal context" stx))))

(def (core-expand-export-source hd)
  (core-expand-export% ['export-macro% hd] #t))

(def (core-expand-provide% stx)
  (core-syntax-case stx ()
    ((_ . body)
     (identifier-list? body)
     (begin
       (stx-for-each core-bind-feature! body)
       (core-quote-syntax
        (core-cons '%#provide (stx-map core-quote-syntax body))
        (stx-source stx))))))

(def (core-bind-feature! id
                         (private? #f)
                         (phi (current-expander-phi))
                         (ctx (current-expander-context)))
  (core-bind-syntax! id
                     ((if private? make-private-feature-expander make-feature-expander)
                      (stx-e id))
                     private? phi ctx))

;;; Data for phase sections
;; gxc writes the initialization of a native phase section as constant data;
;; see phase-code->data in compiler/compile.ss, which describes the format.
;; Compiled modules contain it: give a changed format another procedure name.

;; Make the quoted identifiers of a section in order. An entry is a name in the
;; current context, [name context-ref mark-index ...], or a serialized mark in
;; #(repr context-ref). A context-ref is #f for the current context.
(def (phase-quotes entries)
  (let ((quotes (make-vector (vector-length entries) #f))
        (current (current-expander-context)))
    (def (context ref)
      (if ref (import-module ref) current))
    (def (make entry)
      (cond
       ((symbol? entry)
        (make-syntax-quote entry #f current [] #f))
       ((vector? entry)
        (core-deserialize-mark (vector-ref entry 0) (context (vector-ref entry 1))))
       (else
        (with ([id ref . marks] entry)
          (make-syntax-quote id #f (context ref) (map (cut vector-ref quotes <>) marks) #f)))))
    (let loop ((i 0))
      (when (fx< i (vector-length entries))
        (vector-set! quotes i (make (vector-ref entries i)))
        (loop (fx1+ i))))
    quotes))

;; Evaluate one expression. It allocates everything that the code it stands
;; for would have allocated, so that nothing mutable is shared.
(def (phase-value code quotes . refs)
  (def pos 0)
  (def (next!)
    (let (x (vector-ref code pos))
      (set! pos (fx1+ pos))
      x))

  (def (value env)
    (let (x (next!))
      (cond
       ((symbol? x) (datum->syntax #f x))
       ((fixnum? x)
        (let (n (fxarithmetic-shift-right x 3))
          (case (fxand x 7)
            ((0) (next!))
            ((1) (list-ref refs n))
            ((2) (vector-ref quotes n))
            ((3) (list-ref env n))
            ((4) (values-list n env (lambda () [])))
            ((5) (values-list n env (lambda () (value env))))
            ((6)
             ;; both read the code, so the procedure has to come first
             (let (proc (value env))
               (call proc (values-list n env (lambda () [])))))
            (else (body (bindings n env))))))
       (else x))))

  (def (values-list n env tail)
    (if (fxzero? n)
      (tail)
      (let (hd (value env))
        (cons hd (values-list (fx1- n) env tail)))))

  ;; A stale reference may not be a procedure.
  (def (call proc args)
    (declare (safe))
    (apply proc args))

  (def (bindings n env)
    (let loop ((n n) (new env))
      (if (fxzero? n) new
          (let (e (value env))
            (loop (fx1- n) (cons e new))))))

  (def (body env)
    (let loop ((n (next!)))
      (let (result (value env))
        (if (fx= n 1) result
            (loop (fx1- n))))))

  (value []))
