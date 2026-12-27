;;; -*- Gerbil -*-
;;; © vyzo
;;; Protobuf language prelude

(import ./macros
        (for-syntax :std/text/parser/base
                    ./grammar))
(export (except-out #t begin-module%%)
        (rename: begin-module%% %%begin-module)
        (import: ./macros)
        load-module
        (for-syntax read-module-body load-module))

(begin-syntax
  ;; Each protobuf module binds its package here, outside of the exports, so
  ;; modules of one package can be imported together; protobuf-in finds it.
  (def (protobuf-package-id stx)
    (stx-identifier (stx-car stx) protobuf-package-binding)))

(defsyntax (begin-module%% stx)
  (syntax-case stx ()
    ((_ . body)
     (with-syntax ((pkg-binding (protobuf-package-id stx)))
       #'(%%begin-module (export (except-out #t pkg-binding)) . body)))))

(defsyntax (begin-protobuf stx)
  (def (parse-body body)
    (let lp ((rest body) (pkg #f) (imports []) (defs []))
      (match rest
        ([hd . rest]
         (syntax-case hd (package @import message enum)
           ((package id)
            (if pkg
              (raise-syntax-error #f "Duplicate package declaration" hd)
              (lp rest #'id imports defs)))
           ((@import . _)
            (lp rest pkg (cons hd imports) defs))
           ((message . _)
            (lp rest pkg imports (cons hd defs)))
           ((enum . _)
            (lp rest pkg imports (cons hd defs)))
           (_ (lp rest pkg imports defs))))
        (else
         (values pkg (reverse imports) (reverse defs))))))

  (def (simplify-defs defs)
    (foldr fold-simplify-def [] defs))

  (def (fold-simplify-def defn r)
    (syntax-case defn (message enum)
      ((enum id body ...)
       (let ((fields (simplify-enum-body #'(body ...)))
             (allow-alias? (enum-allow-alias? #'(body ...))))
         (with-syntax ((new-body fields)
                       (allow-alias? allow-alias?))
           (let (new-defn
                 (syntax/loc defn
                   (enum id allow-alias? . new-body)))
             (cons new-defn r)))))
      ((message id body ...)
       (let ((values nested fields)
             (simplify-message-body #'id #'(body ...)))
         (with-syntax ((new-body fields))
           (let (new-defn
                 (syntax/loc defn
                   (message id . new-body)))
             (foldr fold-simplify-def
                    (cons new-defn r)
                    nested)))))
      (_ r)))

  (def (field-form? defn)
    (syntax-case defn (field)
      ((field . _) #t)
      (_ #f)))

  (def (simplify-enum-body body)
    (filter field-form? body))

  (def (enum-allow-alias? body)
    (ormap (lambda (defn)
             (syntax-case defn (option)
               ((option name value)
                (and (eq? (stx-e #'name) 'allow_alias)
                     (eq? (stx-e #'value) #t)))
               (_ #f)))
           body))

  (def (simplify-message-body id body)
    (let lp ((rest body) (nested []) (fields []) (subst []))
      (match rest
        ([hd . rest]
         (syntax-case hd (message enum field map oneof)
           ((enum enum-id . enum-body)
            (with-syntax ((new-enum-id (stx-identifier #'enum-id id "." #'enum-id)))
              (let (new-enum
                    (syntax/loc hd
                      (enum new-enum-id . enum-body)))
                (lp rest
                    (cons new-enum nested)
                    fields
                    (cons (cons #'enum-id #'new-enum-id)
                          subst)))))
           ((message message-id . message-body)
            (with-syntax ((new-message-id (stx-identifier #'message-id id "." #'message-id)))
              (let (new-message
                    (syntax/loc hd
                      (message new-message-id . message-body)))
                (lp rest
                    (cons new-message nested)
                    fields
                    (cons (cons #'message-id #'new-message-id)
                          subst)))))
           ((field . _)
            (lp rest nested (cons hd fields) subst))
           ((map . _)
            (lp rest nested (cons hd fields) subst))
           ((oneof oneof-id oneof-body ...)
            (with-syntax ((oneof-fields (filter field-form? #'(oneof-body ...))))
              (lp rest nested (cons (syntax/loc hd (oneof oneof-id . oneof-fields)) fields) subst)))
           (_ (lp rest nested fields subst))))
        (else
         (values
           (if (null? subst)
             (reverse nested)
             (foldl (cut fold-message-subst subst <> <>) [] nested))
           (if (null? subst)
             (reverse fields)
             (foldl (cut fold-message-subst subst <> <>) [] fields)))))))

  (def (fold-message-subst subst hd r)
    (syntax-case hd (enum message field oneof map)
      ((enum . _)
       (cons hd r))
      ((message message-id message-body ...)
       (with-syntax ((new-message-body
                      (foldr (cut fold-message-subst subst <> <>)
                             [] #'(message-body ...))))
         (let (new-message
               (syntax/loc hd
                 (message message-id . new-message-body)))
           (cons new-message r))))
      ((field specifier type id key options)
       (with-syntax ((new-type (apply-subst subst #'type)))
         (let (new-field
               (syntax/loc hd
                 (field specifier new-type id key options)))
           (cons new-field r))))
      ((oneof id oneof-fields ...)
       (with-syntax ((new-fields (map (cut oneof-field-apply-subst subst <>)
                                      #'(oneof-fields ...))))
         (let (new-oneof
               (syntax/loc hd
                 (oneof id . new-fields)))
           (cons new-oneof r))))
      ((map key-type value-type id key options)
       (with-syntax ((new-value-type (apply-subst subst #'value-type)))
         (let (new-map
               (syntax/loc hd
                 (map key-type new-value-type id key options)))
           (cons new-map r))))
      ;; options, reservations and the like; dropped when the body is simplified
      (_ (cons hd r))))


  (def (apply-subst subst id)
    (let lp ((rest subst))
      (match rest
        ([[xid . yid] . rest]
         (if (bound-identifier=? xid id)
           yid
           (let ((str (symbol->string (stx-e id)))
                 (pre (string-append (symbol->string (stx-e xid)) ".")))
             (if (string-prefix? pre str)
               (stx-identifier id yid "." (substring str (string-length pre) (string-length str)))
               (lp rest)))))
        (else id))))

  (def (oneof-field-apply-subst subst hd)
    (syntax-case hd (field)
      ((field type id key)
       (with-syntax ((new-type (apply-subst subst #'type)))
         (syntax/loc hd
           (field new-type id key))))))

  ;; Resolve type names by the protobuf scoping rules: drop the leading dot of a
  ;; fully qualified name, and the package qualifier of a name defined in this
  ;; module. A name from another module resolves through its imports.
  (def (resolve-local-types pkg defs)
    (def locals
      (map (lambda (defn)
             (syntax-case defn ()
               ((_ id . _) (symbol->string (stx-e #'id)))))
           defs))

    (def pkg-prefix
      (and pkg (string-append (symbol->string (stx-e pkg)) ".")))

    (def (local-name name)
      (and pkg-prefix
           (string-prefix? pkg-prefix name)
           (let (rest (substring name (string-length pkg-prefix) (string-length name)))
             (and (member rest locals) rest))))

    (def (resolve-type type)
      (let* ((str (symbol->string (stx-e type)))
             (absolute? (string-prefix? "." str))
             (name (if absolute? (substring str 1 (string-length str)) str))
             (scopes (if absolute? [""] (package-scopes (and pkg (symbol->string (stx-e pkg))))))
             (local (ormap (lambda (scope)
                             (local-name (if (equal? scope "") name (string-append scope "." name))))
                           scopes)))
        (cond
         (local (stx-identifier type local))
         (absolute? (stx-identifier type name))
         (else type))))

    (def (resolve-field hd)
      (syntax-case hd (field oneof map)
        ((field specifier type id key options)
         (with-syntax ((type (resolve-type #'type)))
           (syntax/loc hd (field specifier type id key options))))
        ((field type id key)
         (with-syntax ((type (resolve-type #'type)))
           (syntax/loc hd (field type id key))))
        ((oneof id oneof-field ...)
         (with-syntax (((oneof-field ...) (map resolve-field #'(oneof-field ...))))
           (syntax/loc hd (oneof id oneof-field ...))))
        ((map key-type value-type id key options)
         (with-syntax ((value-type (resolve-type #'value-type)))
           (syntax/loc hd (map key-type value-type id key options))))))

    (map (lambda (defn)
           (syntax-case defn (message)
             ((message id field ...)
              (with-syntax (((field ...) (map resolve-field #'(field ...))))
                (syntax/loc defn (message id field ...))))
             (_ defn)))
         defs))

  (def (expand-def proto-syntax defn)
    (def (expand-enum-field hd)
      (syntax-case hd (field)
        ((field id key options)
         #'(id key))))

    (def (expand-oneof-field hd)
      (syntax-case hd (field)
        ((field type id key)
         #'(id key type))))

    (def (fold-expand-message-field hd r)
      (syntax-case hd (field oneof map)
        ((field specifier type id key options)
         (syntax-case #'specifier (required optional repeated)
           (required
            (cons* required: #'(id key type) r))
           (optional
            (cons* optional: #'(id key type) r))
           (repeated
            ;; proto3 packs by default, proto2 only with [packed = true].
            ;; The type may not be bound yet, so defmessage decides whether
            ;; it can be packed.
            (let (packed (assq 'packed (or (syntax->datum #'options) [])))
              (if (if packed (cdr packed) (eq? proto-syntax 'proto3))
                (cons* packable: #'(id key type) r)
                (cons* repeated: #'(id key type) r))))
           ;; a proto3 field without a label has implicit presence;
           ;; an optional one keeps explicit presence.
           (#f
            (if (eq? proto-syntax 'proto3)
              (cons* implicit: #'(id key type) r)
              (raise-syntax-error #f "Missing field specifier" hd)))))
        ((oneof id oneof-field ...)
         (with-syntax (((oneof-field ...)
                        (map expand-oneof-field #'(oneof-field ...))))
           (cons* oneof: #'(id oneof-field ...) r)))
        ((map key-type value-type id key options)
         (cons* map: #'(id key key-type value-type) r))))

    ;; => [declaration] for an enum, [declaration definition] for a message;
    ;; all declarations precede the definitions, so messages can be recursive.
    (syntax-case defn (enum message)
      ((enum id allow-alias? body ...)
       (with-syntax ((expanded-body (map expand-enum-field #'(body ...))))
         [(if (stx-e #'allow-alias?)
            (syntax/loc defn
              (defenum id allow-alias: #t . expanded-body))
            (syntax/loc defn
              (defenum id . expanded-body)))]))
      ((message id body ...)
       (with-syntax ((expanded-body (foldr fold-expand-message-field [] #'(body ...))))
         [(syntax/loc defn
            (defmessage-type id . expanded-body))
          (syntax/loc defn
            (defmessage-impl id . expanded-body))]))))

  (def (expand-import pkg expr)
    (syntax-case expr (public weak)
      ((_ #f path)
       (with-syntax ((path (expand-import-path #'path))
                     (pkg pkg))
         (syntax/loc expr
           (import (protobuf-in path pkg)))))
      ((_ public path)
       (with-syntax* ((path (expand-import-path #'path))
                      (do-import
                       (syntax/loc expr
                         (import path)))
                      (do-export
                       (syntax/loc expr
                         (export (import: path)))))
         (syntax/loc expr
           (begin do-import do-export))))))

  ;; ":lib/path" is a library module; the well-known types of
  ;; "google/protobuf/*.proto" come with the library; any other path is
  ;; relative to the importing file's directory or, as protoc's include roots
  ;; usually are, to the closest directory above it that has it.
  (def (expand-import-path stx-path)
    (def wkt-prefix "google/protobuf/")
    (let (path (stx-e stx-path))
      (cond
       ((string-prefix? ":" path)
        (datum->syntax #f (string->symbol path) (stx-source stx-path)))
       ;; Other schemas under google/protobuf, such as compiler/plugin.proto,
       ;; still come from the user's include tree.
       ((and (string-prefix? wkt-prefix path)
             (member (substring path (string-length wkt-prefix) (string-length path))
                     '("any.proto" "descriptor.proto" "duration.proto" "empty.proto"
                       "field_mask.proto" "struct.proto" "timestamp.proto" "wrappers.proto")))
        (datum->syntax #f
          (string->symbol (string-append ":std/encoding/protobuf/" (path-strip-extension path)))
          (stx-source stx-path)))
       (else
        ;; Ascend from the importing file. Starting at the directory named
        ;; in "types/m.proto" would look for "types/types/m.proto" first.
        (let (base (core-resolve-path (datum->syntax #f "" (stx-source stx-path))))
          (let lp ((dir base))
            (let ((candidate (path-expand path dir))
                  (parent (path-directory (path-strip-trailing-directory-separator dir))))
              (cond
               ((file-exists? candidate)
                (if (eq? dir base)
                  stx-path
                  (datum->syntax #f candidate (stx-source stx-path))))
               ((equal? parent dir) stx-path)
               (else (lp parent))))))))))

  (def (expand-pkg stx pkg defs)
    (def (->id defn)
      (syntax-case defn ()
        ((_ id . _) #'id)))
    (with-syntax ((pkg-binding (protobuf-package-id stx))
                  (pkg-id pkg)
                  ((def-id ...) (map ->id defs)))
      #'(defsyntax pkg-binding
          (make-package id: 'pkg-id types: [(quote-syntax def-id) ...]))))

  (syntax-case stx ()
    ((_ proto-syntax body ...)
     (let* (((values pkg imports defs)
             (parse-body #'(body ...)))
            (defs (simplify-defs defs))
            (defs (resolve-local-types pkg defs))
            (do-defs (map (cut expand-def (stx-e #'proto-syntax) <>) defs))
            (do-import (map (cut expand-import pkg <>) imports))
            (do-pkg (expand-pkg stx pkg defs)))
       ['begin do-import ...
               (map car do-defs) ...
               (apply append (map cdr do-defs)) ...
               do-pkg]))))

(defrules @import ())
(defrules weak ())
(defrules public ())
(defrules package ())
(defrules option ())
(defrules message ())
(defrules field ())
(defrules required ())
(defrules optional ())
(defrules repeated ())
(defrules oneof ())
(defrules map ())
(defrules extensions ())
(defrules reserved ())
(defrules enum ())
(defrules extend ())
(defrules service ())
(defrules rpc ())
(defrules stream ())

(begin-syntax
  (def (read-module-body port)
    (try
     (let (pb (parse-protobuf port))
       (case (token-t pb)
         ((Protobuf)
          [(token-e pb)])
         (($$)
          [])
         (else
          (raise-syntax-error #f "Bad syntax; unexpected token" (token->syntax pb)))))
     (catch (parse-error? exn)
       (apply raise-syntax-error #f
              (string-append "Bad syntax; " (error-message exn))
              (map token->syntax (error-irritants exn)))))))
