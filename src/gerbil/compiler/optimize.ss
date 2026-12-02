;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler optimization passes
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import "../core/expander"
        "../expander"
        (only-in "../runtime/util" __atomic-fence-release!)
        "base"
        "method"
        "compile"
        "optimize-base"
        "optimize-xform"
        "optimize-top"
        "optimize-spec"
        "optimize-ann"
        "optimize-call")
(export #t)

(def +optimizer-info-mutex+ (make-mutex 'compiler/optimizer-info))
(def +shared-optimizer-snapshot-info+ #f)
(def +shared-optimizer-class-type-keys+ #f)

(def (ensure-shared-optimizer-state!)
  (unless (unbox +shared-optimizer-info-box+)
    (set-box! +shared-optimizer-info-box+ (make-optimizer-info))
    (set! +shared-optimizer-snapshot-info+ (make-optimizer-info))
    (set-box! +shared-optimizer-snapshot-box+
      (vector (make-sharded-table) (make-sharded-table) (make-sharded-table)))
    (set! +shared-optimizer-class-type-keys+ (make-hash-table-eq))))

;; sticky to persist across batch compilation and avoid reloading ssxi modules
(def (optimizer-info-init!)
  (with-lock +optimizer-info-mutex+
    (lambda ()
      (ensure-shared-optimizer-state!)
      (unless (current-compile-optimizer-info)
        (current-compile-optimizer-info (unbox +shared-optimizer-info-box+))))))

(def (clone-!class-with-method klass method sym)
  (let* ((old-methods (!class-methods klass))
         (new-methods (if old-methods (hash-copy old-methods) (make-hash-table-eq))))
    (hash-put! new-methods method sym)
    (##structure !class::t
                 (!type-id klass)
                 (!class-super klass)
                 (!class-precedence-list klass)
                 (!class-slots klass)
                 (!class-fields klass)
                 (!class-constructor klass)
                 (!class-struct? klass)
                 (!class-final? klass)
                 (!class-system? klass)
                 (!class-metaclass klass)
                 new-methods)))

;; Apply delta entries into the shared 64-shard immutable COW snapshot.
;; Caller must hold +optimizer-info-mutex+. Published shards are NEVER mutated
;; in place; only touched shards are cloned, followed by a release fence and
;; atomic pointer swap of +shared-optimizer-snapshot+ (Model 21 v2).
(def (commit-delta-to-snapshot! entries)
  (unless (null? entries)
    (let* ((snap (unbox +shared-optimizer-snapshot-box+))
           (cur-classes (vector-ref snap 1))
           (pending-classes (make-hash-table-eq))
           (type-updates [])
           (class-updates [])
           (method-updates []))
      (for-each
       (lambda (entry)
         (match entry
           (['type sym val]
            (set! type-updates (cons (cons sym val) type-updates))
            (when (!class? val)
              (let (prev (hash-ref +shared-optimizer-class-type-keys+ val []))
                (unless (memq sym prev)
                  (hash-put! +shared-optimizer-class-type-keys+ val (cons sym prev))))))
           (['clear-type sym]
            (set! type-updates (cons (cons sym +optimizer-cleared+) type-updates)))
           (['class sym klass]
            (hash-put! pending-classes sym klass)
            (set! class-updates (cons (cons sym klass) class-updates))
            (set! class-updates (cons (cons klass sym) class-updates)))
           (['builtin-class sym klass]
            (unless (or (hash-get pending-classes sym)
                        (sharded-get cur-classes sym))
              (hash-put! pending-classes sym klass)
              (set! class-updates (cons (cons sym klass) class-updates))
              (set! class-updates (cons (cons klass sym) class-updates))))
           (['method-flag sym]
            (set! method-updates (cons (cons sym #t) method-updates)))
           (['method type-t method sym rebind?]
            (set! method-updates (cons (cons sym #t) method-updates))
            (alet (klass (or (hash-get pending-classes type-t)
                             (sharded-get cur-classes type-t)))
              (let (updated (clone-!class-with-method klass method sym))
                (hash-put! pending-classes type-t updated)
                (set! class-updates (cons (cons type-t updated) class-updates))
                (set! class-updates (cons (cons updated type-t) class-updates))
                ;; O(1) stale type-key update instead of O(|types|) full-table scan.
                (alet (keys (hash-get +shared-optimizer-class-type-keys+ klass))
                  (hash-remove! +shared-optimizer-class-type-keys+ klass)
                  (hash-put! +shared-optimizer-class-type-keys+ updated keys)
                  (for-each
                   (lambda (k)
                     (set! type-updates (cons (cons k updated) type-updates)))
                   keys)))))))
       entries)
      (let ((new-snap
             (vector
              (sharded-copy-with-updates (vector-ref snap 0) (reverse type-updates))
              (sharded-copy-with-updates (vector-ref snap 1) (reverse class-updates))
              (sharded-copy-with-updates (vector-ref snap 2) (reverse method-updates)))))
        ;; Native C23 release fence before atomic snapshot publish for weak-memory SMP readers.
        (__atomic-fence-release!)
        (set-box! +shared-optimizer-snapshot-box+ new-snap)))))

;; Per-module isolated optimizer session for true parallel SMP compilation:
;;   1. Load any missing builtin/dependency .ssxi under +optimizer-info-mutex+
;;      via a temporary overlay and COW-commit it into +shared-optimizer-snapshot-box+.
;;   2. Capture the immutable 64-shard snapshot pointer (O(1), ZERO hash-copy!)
;;      and wrap it in a tiny thread-private overlay + class-methods overlay.
;;   3. Run optimize-source, codegen, and compile-ssxi-code 100% lock-free in parallel.
;;   4. Commit only the module's delta into +shared-optimizer-snapshot-box+ via COW
;;      strictly after compile-ssxi-code finishes.
(def (optimizer-session-begin! ctx)
  (with-lock +optimizer-info-mutex+
    (lambda ()
      (ensure-shared-optimizer-state!)
      (let* ((shared (unbox +shared-optimizer-info-box+))
             (base (or (current-compile-optimizer-info) shared)))
        (if (eq? base shared)
          (let ((snap-info +shared-optimizer-snapshot-info+)
                (load-ov (make-optimizer-overlay (unbox +shared-optimizer-snapshot-box+)
                                                 (make-hash-table-eq)
                                                 (make-hash-table-eq)
                                                 (make-hash-table-eq)))
                (load-class-ov (make-hash-table-eq))
                (load-delta (box [])))
            ;; Track ssxi loaded into +shared-optimizer-snapshot-box+ via snap-info
            ;; independently from +shared-optimizer-info-box+, so direct callers of
            ;; optimizer-load-builtin-ssxi outside compile-module cannot desync
            ;; the snapshot's loaded-ssxi set.
            (parameterize ((current-compile-optimizer-info snap-info)
                           (current-compile-optimizer-overlay load-ov)
                           (current-compile-class-methods-overlay load-class-ov)
                           (current-compile-optimizer-delta load-delta))
              (optimizer-load-builtin-ssxi ctx)
              (optimizer-load-ssxi-deps ctx))
            (let (entries (reverse (unbox load-delta)))
              (unless (null? entries)
                (commit-delta-to-snapshot! entries)))
            (let ((opt-ov (make-optimizer-overlay (unbox +shared-optimizer-snapshot-box+)
                                                  (make-hash-table-eq)
                                                  (make-hash-table-eq)
                                                  (make-hash-table-eq)))
                  (class-ov (make-hash-table-eq))
                  (delta (box [])))
              (values base snap-info opt-ov class-ov delta)))
          ;; Custom isolated optimizer-info (e.g. unit tests): keep plain hash-table isolation.
          (begin
            (parameterize ((current-compile-optimizer-info base)
                           (current-compile-optimizer-overlay #f)
                           (current-compile-class-methods-overlay #f)
                           (current-compile-optimizer-delta #f))
              (optimizer-load-builtin-ssxi ctx)
              (optimizer-load-ssxi-deps ctx))
            (let ((session (##structure optimizer-info::t
                                        (hash-copy (optimizer-info-type base))
                                        (hash-copy (optimizer-info-classes base))
                                        (hash-copy (optimizer-info-ssxi base))
                                        (hash-copy (optimizer-info-methods base))))
                  (class-ov (make-hash-table-eq))
                  (delta (box [])))
              (values base session #f class-ov delta))))))))

(def (optimizer-session-commit! ctx base delta)
  (with-lock +optimizer-info-mutex+
    (lambda ()
      (let (entries (reverse (unbox delta)))
        (if (eq? base (unbox +shared-optimizer-info-box+))
          (begin
            (unless (null? entries)
              (commit-delta-to-snapshot! entries))
            (hash-put! (optimizer-info-ssxi +shared-optimizer-snapshot-info+)
                       (expander-context-id ctx) #t))
          (let ((types (optimizer-info-type base))
                (classes (optimizer-info-classes base))
                (methods (optimizer-info-methods base))
                (ssxi (optimizer-info-ssxi base)))
            (for-each
             (lambda (entry)
               (match entry
                 (['type sym val]
                  (hash-put! types sym val))
                 (['clear-type sym]
                  (hash-remove! types sym))
                 (['class sym klass]
                  (hash-put! classes sym klass)
                  (hash-put! classes klass sym))
                 (['builtin-class sym klass]
                  (unless (hash-get classes sym)
                    (hash-put! classes sym klass)
                    (hash-put! classes klass sym)))
                 (['method-flag sym]
                  (hash-put! methods sym #t))
                 (['method type-t method sym rebind?]
                  (hash-put! methods sym #t)
                  (alet (klass (hash-get classes type-t))
                    (let (updated (clone-!class-with-method klass method sym))
                      (hash-put! classes type-t updated)
                      (hash-put! classes updated type-t)
                      (let (stale [])
                        (hash-for-each
                         (lambda (k v)
                           (when (eq? v klass)
                             (set! stale (cons k stale))))
                         types)
                        (for-each (lambda (k) (hash-put! types k updated)) stale)))))))
             entries)
            (hash-put! ssxi (expander-context-id ctx) #t)))))))

(def (optimize-module-source! ctx)
  (parameterize ((current-compile-mutators (make-hash-table-eq))
                 (current-compile-local-type (make-hash-table-eq))
                 (current-compile-local-counter (box 0)))
    (let (code (optimize-source (module-context-code ctx)))
      (set! (module-context-code ctx) code))))

;;; optimizer entry point (direct/single-module compatibility)
(def (optimize! ctx)
  (parameterize ((current-compile-mutators (make-hash-table-eq))
                 (current-compile-local-type (make-hash-table-eq))
                 (current-compile-local-counter (box 0)))
    ;; load builtins
    (optimizer-load-builtin-ssxi ctx)
    ;; load deps
    (optimizer-load-ssxi-deps ctx)
    ;; mark ssxi presence for batch
    (hash-put! (optimizer-info-ssxi (current-compile-optimizer-info))
               (expander-context-id ctx)
               #t)
    (let (code (optimize-source (module-context-code ctx)))
      (set! (module-context-code ctx) code))))

;;; ssxi loading
(def (optimizer-load-builtin-ssxi ctx)
  (def (load-it! id)
    (unless (hash-get (optimizer-info-ssxi (current-compile-optimizer-info)) id)
      (optimizer-import-ssxi-by-id id)
      (hash-put! (optimizer-info-ssxi (current-compile-optimizer-info))
                 id
                 #t)))

  (let* ((modid (expander-context-id ctx))
         (modid-str (symbol->string modid)))
    (if (or (string-prefix? "gerbil/runtime" modid-str)
            (string-prefix? "gerbil/core" modid-str))
      ;; don't load the runtime when building core or itself, as it can
      ;; create a vicious bootstrap cycle because of forward references
      (for-each load-it!
                '(gerbil/builtin
                  gerbil/builtin-inline-rules))
      (begin
        (for-each load-it!
                  '(gerbil/builtin
                    gerbil/builtin-inline-rules
                    gerbil/runtime/gambit
                    gerbil/runtime/util
                    gerbil/runtime/table
                    gerbil/runtime/control
                    gerbil/runtime/system
                    gerbil/runtime/c3
                    gerbil/runtime/mop
                    gerbil/runtime/mop-system-classes
                    gerbil/runtime/error
                    gerbil/runtime/interface
                    gerbil/runtime/hash
                    gerbil/runtime/thread
                    gerbil/runtime/syntax
                    gerbil/runtime/eval
                    gerbil/runtime/repl
                    gerbil/runtime/loader
                    gerbil/runtime/init
                    gerbil/runtime))
        ;; Pre-load expander ssxi for modules above gerbil/expander so phi>=1
        ;; references to :gerbil/core expander exports (e.g. gx#raise-syntax-error)
        ;; optimize identically regardless of SMP compilation order.
        (unless (string-prefix? "gerbil/expander" modid-str)
          (for-each load-it!
                    '(gerbil/expander/common
                      gerbil/expander/stx
                      gerbil/expander/core
                      gerbil/expander/top
                      gerbil/expander/module
                      gerbil/expander/compile
                      gerbil/expander/root
                      gerbil/expander/stxcase
                      gerbil/expander/init
                      gerbil/expander)))))))

(def (optimizer-load-ssxi-deps ctx)
  (def deps
    (let (imports (module-context-import ctx))
      (cond
       ((core-context-prelude ctx) => (cut cons <> imports))
       (else imports))))

  (let lp ((rest deps))
    (match rest
      ([hd . rest]
       (cond
        ((module-context? hd)
         (unless (hash-get (optimizer-info-ssxi (current-compile-optimizer-info))
                           (expander-context-id hd))
           (cond
            ((core-context-prelude hd)
             => (lambda (pre)
                  (lp (cons pre (module-context-import hd)))))
            (else
             (lp (module-context-import hd))))
           (optimizer-load-ssxi hd))
         (lp rest))
        ((prelude-context? hd)
         (unless (hash-get (optimizer-info-ssxi (current-compile-optimizer-info))
                           (expander-context-id hd))
           (lp (prelude-context-import hd))
           (optimizer-load-ssxi hd))
         (lp rest))
        ((module-import? hd)
         (lp (cons (module-import-source hd) rest)))
        ((module-export? hd)
         (lp (cons (module-export-context hd) rest)))
        ((import-set? hd)
         (lp (cons (import-set-source hd) rest)))
        (else
         (error "Unexpected module import" hd))))
      (else (void)))))

(def (optimizer-load-ssxi ctx)
  (unless (and (module-context? ctx)
               (list? (module-context-path ctx)))
    (let* ((ht (optimizer-info-ssxi (current-compile-optimizer-info)))
           (id (expander-context-id ctx))
           (mod (hash-get ht id)))
      (or mod
          (let* ((mod (optimizer-import-ssxi ctx))
                 (val (or mod #!void)))
            (hash-put! ht id val)
            val)))))

(def (optimizer-import-ssxi ctx)
  (and (expander-context-id ctx)
       (optimizer-import-ssxi-by-id (expander-context-id ctx))))

(def (ssxi-runtime-ref sym)
  (and (symbol? sym)
       (let (v (##global-var-ref (##make-global-var sym)))
         (and (not (##unbound? v)) v))))

(def (ssxi-symbol-list? x)
  (and (list? x) (andmap symbol? x)))

(def (ssxi-type-datum? expr)
  (match expr
    (#f #t)
    (['nullable base] (ssxi-type-datum? base))
    (else (symbol? expr))))

(def (ssxi-lambda-clause? clause)
  (match clause
    ([arity] #t)
    ([arity dispatch] (not (keyword? dispatch)))
    ([arity signature: sig] (list? sig))
    ([arity dispatch signature: sig]
     (and (not (keyword? dispatch)) (list? sig)))
    (else #f)))

(def (ssxi-eval-lambda-clause clause)
  (match clause
    ([arity]
     (make-!lambda arity #f))
    ([arity dispatch]
     (make-!lambda arity dispatch))
    ([arity signature: sig]
     (make-!lambda arity #f signature: (apply make-!signature sig)))
    ([arity dispatch signature: sig]
     (make-!lambda arity dispatch signature: (apply make-!signature sig)))))

(def (ssxi-type-expr? expr)
  (match expr
    (['optimizer-resolve-class ['quote ['typedecl sym]] ['quote cls]]
     (and (symbol? sym) (symbol? cls)))
    (['optimizer-resolve-type-expression ['quote 'typedecl] ['quote datum]]
     (ssxi-type-datum? datum))
    (['@alias id] (symbol? id))
    (['@class id super prec slots fields ctor struct? final? system? meta methods]
     (and (boolean? struct?) (boolean? final?) (boolean? system?)))
    (['@predicate id] (symbol? id))
    (['@constructor id] (symbol? id))
    (['@accessor id slot checked?] (and (symbol? id) (boolean? checked?)))
    (['@mutator id slot checked?] (and (symbol? id) (boolean? checked?)))
    (['@primitive-predicate id] (symbol? id))
    (['@interface id methods] (symbol? id))
    (['@lambda . clause] (ssxi-lambda-clause? clause))
    (['@case-lambda . clauses] (andmap ssxi-lambda-clause? clauses))
    (['@kw-lambda tab dispatch] #t)
    (['@kw-lambda-dispatch keys main] #t)
    (else #f)))

(def (ssxi-eval-type-expr expr)
  (match expr
    (['optimizer-resolve-class ['quote ['typedecl sym]] ['quote cls]]
     (optimizer-resolve-class ['typedecl sym] cls))
    (['optimizer-resolve-type-expression ['quote 'typedecl] ['quote datum]]
     (optimizer-resolve-type-expression 'typedecl datum))
    (['@alias id]
     (make-!alias id))
    (['@class id super prec slots fields ctor struct? final? system? meta methods]
     (make-!class id super prec slots fields ctor struct? final? system? meta methods))
    (['@predicate id]
     (make-!predicate id))
    (['@constructor id]
     (make-!constructor id))
    (['@accessor id slot checked?]
     (make-!accessor id slot checked?))
    (['@mutator id slot checked?]
     (make-!mutator id slot checked?))
    (['@primitive-predicate id]
     (make-!primitive-predicate id))
    (['@interface id methods]
     (make-!interface id methods))
    (['@lambda . clause]
     (ssxi-eval-lambda-clause clause))
    (['@case-lambda . clauses]
     (make-!case-lambda (map ssxi-eval-lambda-clause clauses)))
    (['@kw-lambda tab dispatch]
     (make-!kw-lambda tab dispatch))
    (['@kw-lambda-dispatch keys main]
     (make-!kw-lambda-primary keys main))))

(def (ssxi-parse-primitive-sig proc sig)
  (def (valid-args? args)
    (let loop ((rest args) (count 0))
      (match rest
        ([hd . tl]
         (and (class-type? (ssxi-runtime-ref hd))
              (loop tl (fx1+ count))))
        ([] count)
        (tail
         (and (class-type? (ssxi-runtime-ref tail))
              [count])))))

  (def (build args return effect unchecked)
    (let (arity (valid-args? args))
      (and arity
           (class-type? (ssxi-runtime-ref return))
           (or (not effect) (ssxi-symbol-list? effect))
           (or (not unchecked) (procedure? (ssxi-runtime-ref unchecked)))
           (list arity
                 (make-!signature arguments: args
                                  return: return
                                  effect: effect
                                  unchecked: unchecked
                                  origin: 'builtin)
                 return
                 unchecked))))

  (match sig
    ([args return]
     (build args return #f #f))
    ([args return effect: effect]
     (build args return effect #f))
    ([args return effect: effect unchecked:]
     (build args return effect (make-symbol "##" proc)))
    ([args return effect: effect unchecked: unchecked-proc]
     (build args return #f unchecked-proc))
    ([args return unchecked:]
     (build args return #f (make-symbol "##" proc)))
    ([args return unchecked: unchecked-proc]
     (build args return #f unchecked-proc))
    (else #f)))

(def (ssxi-valid-builtin-class? decl)
  (match decl
    ([system: id super]
     (and (class-type? (ssxi-runtime-ref id)) (ssxi-symbol-list? super)))
    ([struct: id super slots]
     (and (class-type? (ssxi-runtime-ref id))
          (ssxi-symbol-list? super)
          (ssxi-symbol-list? slots)))
    ([class: id super slots]
     (and (class-type? (ssxi-runtime-ref id))
          (ssxi-symbol-list? super)
          (ssxi-symbol-list? slots)))
    (else #f)))

(def (ssxi-valid-primitive-proc? decl)
  (match decl
    ([id ['@list . sigs]]
     (and (procedure? (ssxi-runtime-ref id))
          (pair? sigs)
          (andmap (cut ssxi-parse-primitive-sig id <>) sigs)))
    ([id . sig]
     (and (procedure? (ssxi-runtime-ref id))
          (ssxi-parse-primitive-sig id sig)
          #t))
    (else #f)))

;; Phase 1 (pure validation, zero side effects): return #t iff form belongs
;; strictly to the declarative ssxi grammar so Phase 2 can apply it directly.
(def (ssxi-valid-form? form)
  (match form
    (['begin . forms]
     (andmap ssxi-valid-form? forms))
    (['declare-class sym type-expr]
     (and (symbol? sym) (ssxi-type-expr? type-expr)))
    (['declare-type sym type-expr]
     (and (symbol? sym) (ssxi-type-expr? type-expr)))
    (['declare-type* . decls]
     (andmap (lambda (d)
               (match d
                 ([sym type-expr]
                  (and (symbol? sym) (ssxi-type-expr? type-expr)))
                 (else #f)))
             decls))
    (['declare-method type-t method sym rebind?]
     (and (symbol? type-t) (symbol? method) (symbol? sym) (boolean? rebind?)))
    (['declare-builtin-class . decl]
     (ssxi-valid-builtin-class? decl))
    (['declare-builtin-classes . decls]
     (andmap ssxi-valid-builtin-class? decls))
    (['declare-primitive-predicate proc klass]
     (and (procedure? (ssxi-runtime-ref proc))
          (class-type? (ssxi-runtime-ref klass))))
    (['declare-primitive-predicates . decls]
     (andmap (lambda (d)
               (match d
                 ([proc klass]
                  (and (procedure? (ssxi-runtime-ref proc))
                       (class-type? (ssxi-runtime-ref klass))))
                 (else #f)))
             decls))
    (['declare-primitive-procedure . decl]
     (ssxi-valid-primitive-proc? decl))
    (['declare-primitive-procedures . decls]
     (andmap ssxi-valid-primitive-proc? decls))
    (else #f)))

;; Phase 2 (apply): execute validated declarative ssxi forms directly into
;; current-compile-optimizer-info without invoking the full macro expander.
(def (ssxi-eval-builtin-class! decl)
  (match decl
    ([system: id super]
     (optimizer-declare-builtin-class!
      id (make-!class (class-type-id (ssxi-runtime-ref id)) super [] #f #f #f #t #f)))
    ([struct: id super slots]
     (optimizer-declare-builtin-class!
      id (make-!class (class-type-id (ssxi-runtime-ref id)) super slots #f #f #f #f #f)))
    ([class: id super slots]
     (optimizer-declare-builtin-class!
      id (make-!class (class-type-id (ssxi-runtime-ref id)) super slots #f #t #f #f #f)))))

(def (ssxi-eval-primitive-proc! decl)
  (match decl
    ([id ['@list . sigs]]
     (let* ((parsed (map (cut ssxi-parse-primitive-sig id <>) sigs))
            (clauses (map (lambda (p)
                            (make-!primitive-lambda (car p) #f signature: (cadr p)))
                          parsed)))
       (optimizer-declare-type! id (make-!primitive-case-lambda clauses))
       (let loop ((rest parsed) (unchecked-proc #f) (uclauses []))
         (match rest
           ([[arity _ ret unchecked] . tl]
            (loop tl
                  (or unchecked unchecked-proc)
                  (cons (make-!primitive-lambda
                         arity #f
                         signature: (make-!signature return: ret origin: 'builtin))
                        uclauses)))
           (else
            (when unchecked-proc
              (optimizer-declare-type!
               unchecked-proc
               (make-!primitive-case-lambda (reverse! uclauses)))))))))
    ([id . sig]
     (with ([arity sig-obj ret unchecked] (ssxi-parse-primitive-sig id sig))
       (optimizer-declare-type!
        id (make-!primitive-lambda arity #f signature: sig-obj))
       (when unchecked
         (optimizer-declare-type!
          unchecked
          (make-!primitive-lambda
           arity #f
           signature: (make-!signature return: ret origin: 'builtin))))))))

(def (ssxi-eval-form! form)
  (match form
    (['begin . forms]
     (for-each ssxi-eval-form! forms))
    (['declare-class sym type-expr]
     (optimizer-declare-class! sym (ssxi-eval-type-expr type-expr)))
    (['declare-type sym type-expr]
     (optimizer-declare-type! sym (ssxi-eval-type-expr type-expr)))
    (['declare-type* . decls]
     (for-each (lambda (d)
                 (with ([sym type-expr] d)
                   (optimizer-declare-type! sym (ssxi-eval-type-expr type-expr))))
               decls))
    (['declare-method type-t method sym rebind?]
     (optimizer-declare-method! type-t method sym rebind?))
    (['declare-builtin-class . decl]
     (ssxi-eval-builtin-class! decl))
    (['declare-builtin-classes . decls]
     (for-each ssxi-eval-builtin-class! decls))
    (['declare-primitive-predicate proc klass]
     (optimizer-declare-type! proc (make-!primitive-predicate klass)))
    (['declare-primitive-predicates . decls]
     (for-each (lambda (d)
                 (with ([proc klass] d)
                   (optimizer-declare-type! proc (make-!primitive-predicate klass))))
               decls))
    (['declare-primitive-procedure . decl]
     (ssxi-eval-primitive-proc! decl))
    (['declare-primitive-procedures . decls]
     (for-each ssxi-eval-primitive-proc! decls))))

(def (ssxi-strip-header forms)
  (let lp ((rest forms) (has-prelude? #f))
    (match rest
      ([prelude: pre . tl]
       (and (eq? pre ':gerbil/compiler/ssxi)
            (lp tl #t)))
      ([package: pkg . tl]
       (and (or (symbol? pkg) (string? pkg) (not pkg))
            (lp tl has-prelude?)))
      ([namespace: ns . tl]
       (and (or (symbol? ns) (string? ns) (not ns))
            (lp tl has-prelude?)))
      (else
       (and has-prelude? rest)))))

;; Fast two-phase loader for pure declarative .ssxi.ss files. Returns #t when
;; loaded directly, or #f (with zero side effects) to fall back to import-module.
(def (optimizer-load-declarative-ssxi! file-path)
  (let (forms
        (with-catch
         (lambda (exn)
           (if (datum-parsing-exception? exn) #f (raise exn)))
         (lambda ()
           (call-with-input-file
               [path: file-path char-encoding: 'UTF-8 eol-encoding: 'lf]
             read-all))))
    (let (body (and forms (ssxi-strip-header forms)))
      (and body
           (andmap ssxi-valid-form? body)
           (begin
             (for-each ssxi-eval-form! body)
             #t)))))

(def (optimizer-import-ssxi-by-id id)
  ;; check output-dir/id.ssxi.ss for existence; this is a current compilation
  ;; artefact; else check and :id.ssxi library path
  ;; catch error and display exception in verbose mode
  (def (catch-e exn)
    (unless (equal? (error-message exn) "cannot find library module")
      (display-exception exn)
      (displayln "*** WARNING Failed to load ssxi module for " id))
    #f)

  (def (import-e)
    (let* ((str-id (string-append (module-id->path-string id) ".ssxi"))
           (artefact-path
            (alet (odir (current-compile-output-dir))
              (path-expand (string-append str-id ".ss") odir)))
           (library-path
            (string->symbol
             (string-append ":" str-id ".ss")))
           (artefact? (and artefact-path (file-exists? artefact-path)))
           (ssxi-path (if artefact? artefact-path library-path))
           (file-path (if artefact?
                        artefact-path
                        (core-resolve-library-module-path library-path))))
      (verbose "Loading ssxi module " ssxi-path)
      (or (optimizer-load-declarative-ssxi! file-path)
          (import-module ssxi-path #t #t))))

  (with-catch catch-e import-e))

;;; source transforms
(def (optimize-source stx)
  ;; collect mutators for anything that needs it
  (apply-collect-mutators stx)
  ;; collect top-level types and methods
  (apply-collect-top-level-type-info stx)
  ;; generate specializers and lift lambdas for things like case/opt/kw lambdas
  (let* ((stx (apply-generate-method-specializers stx))
         (stx (apply-lift-top-lambdas stx)))
    ;; full type collection for type directed optimizations
    (apply-collect-type-info stx)
    (apply-collect-mutable-type-info stx)
    (let (changed? (box #f))
      (parameterize ((current-compile-type-changed? changed?))
        (let fixpoint ()
          (set-box! changed? #f)
          (apply-refine-type-info stx)
          (when (unbox changed?)
            (fixpoint)))))
    ;; check declared procedure return types
    (apply-check-return-type stx)
    ;; process user declarations
    (apply-collect-top-level-declarations stx)
    ;; optimize special constructs (match, syntax-case)
    (let (stx (apply-optimize-annotated stx))
      ;; TODO apply-optimize-abstract-eval
      ;; final type-check and optimize procedure applications
      (apply-optimize-call stx))))

;; method to generate the ssxi optimizer meta module
(defcompile-method (apply-generate-ssxi) (::generate-ssxi ::generate-runtime-empty)
  ()
  final:
  (%#begin            generate-runtime-begin%)
  (%#begin-syntax     generate-ssxi-begin-syntax%)
  (%#begin-annotation generate-ssxi-begin-annotation%)
  (%#module           generate-ssxi-module%)
  (%#define-values    generate-ssxi-define-values%)
  (%#call             generate-ssxi-call%))

;;; apply-generate-ssxi
(def (generate-ssxi-begin-syntax% self stx)
  (ast-case stx ()
    ((_ . forms)
     (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
       (generate-runtime-begin% self stx)))))

(def (generate-ssxi-module% self stx)
  (ast-case stx ()
    ((_ id . body)
     (let* ((ctx (syntax-local-e #'id))
            (code (module-context-code ctx)))
       (parameterize ((current-expander-context ctx))
         (compile-e self code))))))

(def (generate-ssxi-define-values% self stx)
  (def (generate-e id)
    (let (sym (and (identifier? #'id) (identifier-symbol id)))
      (cond
       ((optimizer-lookup-class sym)
        => (lambda (klass)
             (verbose "generate class decl" sym)
             ['begin
               ['declare-class sym {klass.typedecl}]
               ['declare-type sym `(optimizer-resolve-class '(typedecl ,sym) 'class::t)]]))
       ((optimizer-lookup-type sym)
        => (lambda (type)
             (verbose "generate typedecl " sym " " type)
             (if (!class? type)
               ['declare-type sym `(optimizer-resolve-class '(typedecl ,sym) ',(optimizer-lookup-class-name type))]
               ['declare-type sym {type.typedecl}])))
       (else '(begin)))))

  (ast-case stx ()
    ((_ (id) _)
     (generate-e #'id))
    ((_ (id ...) _)
     (let (types (map generate-e #'(id ...)))
       ['begin types ...]))))

(def (generate-ssxi-call% self stx)
  (ast-case stx (%#ref %#quote)
    ((_ (%#ref -bind-method) (%#ref type-t) (%#quote method) (%#ref impl) (%#quote rebind?))
     (runtime-identifier=? #'-bind-method 'bind-method!)
     ['declare-method (identifier-symbol #'type-t)
                      (stx-e #'method) (identifier-symbol #'impl)
                      (stx-e #'rebind?)])
    ((_ (%#ref -bind-method!) (%#ref type-t) (%#quote method) (%#ref impl))
     (runtime-identifier=? #'-bind-method 'bind-method!)
     ['declare-method (identifier-symbol #'type-t)
                      (stx-e #'method) (identifier-symbol #'impl)
                      #f])
    (_ '(begin))))

(def (generate-ssxi-begin-annotation% self stx)
  (ast-case stx (@inline %#quote)
    ((_ (@inline proc) (%#quote rules))
     ['declare-inline-rule! (identifier-symbol #'proc) #'rules])
    ((_ ann body) '(begin))))

;; typedecls
(defmethod {typedecl !nullable-type}
  (lambda (self)
    `(optimizer-resolve-type-expression 'typedecl ',(optimizer-type-expression self))))

(defmethod {typedecl !alias}
  (lambda (self)
    ['@alias self.id]))

;; MOP
(defmethod {typedecl !class}
  (lambda (self)
    (with ((!class id super precendence-list slots fields constructor struct? final? system? metaclass methods) self)
      (let (methods (or (alet (ov (current-compile-class-methods-overlay))
                          (hash-get ov self))
                        methods))
        ['@class id super precendence-list slots fields constructor struct? final? system? metaclass
                 (and methods
                      (list-sort (lambda (a b)
                                   (string<? (symbol->string (car a))
                                             (symbol->string (car b))))
                                 (hash->list methods)))]))))

(defmethod {typedecl !predicate}
  (lambda (self)
    ['@predicate self.id]))

(defmethod {typedecl !constructor}
  (lambda (self)
    ['@constructor self.id]))

(defmethod {typedecl !accessor}
  (lambda (self)
    ['@accessor self.id self.slot self.checked?]))

(defmethod {typedecl !mutator}
  (lambda (self)
    ['@mutator self.id self.slot self.checked?]))

;; interfaces
(defmethod {typedecl !interface}
  (lambda (self)
    ['@interface self.id self.methods]))

;; procedure types
(defmethod {typedecl !lambda}
  (lambda (self)
    (with ((!lambda _ signature arity dispatch) self)
      (if signature
        (using (signature :- !signature)
          ['@lambda arity dispatch
               signature: [return: signature.return
                           effect: signature.effect
                           arguments: signature.arguments
                           unchecked: signature.unchecked
                           origin: signature.origin]])
        ['@lambda arity dispatch]))))

(defmethod {typedecl !case-lambda}
  (lambda (self)
    (def (clause-e clause)
      (cdr {clause.typedecl}))
      ['@case-lambda (map clause-e self.clauses) ...]))

(defmethod {typedecl !kw-lambda}
  (lambda (self)
    ['@kw-lambda self.table self.dispatch]))

(defmethod {typedecl !kw-lambda-primary}
  (lambda (self)
    ['@kw-lambda-dispatch self.keys self.main]))

(defmethod {typedecl !primitive-predicate}
  (lambda (self)
    ['@primitive-predicate self.id]))
