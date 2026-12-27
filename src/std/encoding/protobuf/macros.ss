;;; -*- Gerbil -*-
;;; © vyzo
;;; Protobuf macros

(import :std/error
        :std/io
        ./io)
(export #t (for-syntax #t))

(begin-syntax
  (defclass type (name tag io-methods unchecked-io-methods))
  (defclass (scalar-type type) ())
  ;; default: the value a missing implicit-presence field reads as
  (defclass (enum-type type) (default zero-aliases))
  (defclass (message-type type) ())
  (defclass (message-type-info message-type class-type-info) ())
  (defclass package (id types))

  (def (syntax-local-type id)
    (let (t (syntax-local-value id false))
      (unless (type? t)
        (raise-syntax-error #f "Not defined as a protobuf type" id))
      t))

  ;; the module binding of a protobuf module's package; see protobuf-in
  (def protobuf-package-binding '%protobuf-package)

  ;; the scopes of a package name, innermost first: "a.b" => ("a.b" "a" "")
  (def (package-scopes pkg)
    (if pkg
      (let lp ((scope pkg) (r []))
        (let (dot (string-rindex scope #\.))
          (if dot
            (lp (substring scope 0 dot) (cons scope r))
            (reverse (cons* "" scope r)))))
      [""]))

  (def (check-duplicate-keys! keys where)
    (let lp ((rest keys))
      (match rest
        ([key . rest]
         (if (memq key rest)
           (raise-syntax-error #f "Duplicate key" where key)
           (lp rest)))
        (else (void))))))

(defsyntax (defenum stx)
  (def (make-bio-read bio-read keys vals)
    (with-syntax ((bio-read bio-read)
                  ((cases ...)
                   (map (lambda (key val)
                          (with-syntax ((key key) (val val))
                            #'((val) (quote key))))
                        keys vals)))
      #'(defreader-ext* (bio-read buf)
          (let (val (%%app-dotted buf.read-varint*))
            (case val
              cases ...
              (else val))))))

  (def (make-bio-write bio-write keys vals)
    (with-syntax ((bio-write bio-write)
                  ((cases ...)
                   (map (lambda (key val)
                          (with-syntax ((key key) (val val))
                            #'((key) (__BufferedWriter-write-varint* buf val))))
                        keys vals)))
      ;; A reader returns the number of a value the enum does not declare,
      ;; as proto3's open enums require; write it back as it came.
      #'(defwriter-ext* (bio-write buf val)
          (case val
            cases ...
            (else
             (if (and (exact-integer? val) (<= -2147483648 val 2147483647))
               (__BufferedWriter-write-varint* buf val)
               (raise-io-error bio-write "Invalid value for enum" val)))))))

  ;; with allow-alias, a value reads back as the first key declared for it
  (def (first-keys keys vals)
    (let lp ((keys keys) (vals vals) (seen []) (rkeys []) (rvals []))
      (match keys
        ([key . keys]
         (let (val (stx-e (car vals)))
           (if (memv val seen)
             (lp keys (cdr vals) seen rkeys rvals)
             (lp keys (cdr vals) (cons val seen) (cons key rkeys) (cons (car vals) rvals)))))
        (else
         (values (reverse rkeys) (reverse rvals))))))

  (def (expand-enum id allow-alias? keys vals)
    (let ((values read-keys read-vals) (first-keys keys vals))
      (check-duplicate-identifiers keys stx)
      (unless allow-alias?
        (check-duplicate-keys! (map stx-e vals) stx))
      ;; Omit every name of zero on implicit fields. Decode to the first.
      (let (zeros (filter values
                          (map (lambda (key val) (and (zero? (stx-e val)) (stx-e key)))
                               keys vals)))
        (with-syntax* ((id id)
                       (default (if (pair? zeros) (car zeros) 0))
                       (aliases (if (pair? zeros) (cdr zeros) []))
                       (bio-read  (stx-identifier #'id "read-" #'id))
                       (bio-write (stx-identifier #'id "write-" #'id))
                       (bio-read-fqn (stx-identifier #'id "BufferedReader-" #'bio-read))
                       (bio-write-fqn (stx-identifier #'id "BufferedWriter-" #'bio-write))
                       (&bio-read-fqn (stx-identifier #'id "__" #'bio-read-fqn))
                       (&bio-write-fqn (stx-identifier #'id "__" #'bio-write-fqn))
                       (defbio-read
                         (make-bio-read #'bio-read read-keys read-vals))
                       (defbio-write
                         (make-bio-write #'bio-write keys vals)))
          #'(begin
              (defsyntax id
                (make-enum-type
                 name: 'id
                 tag: 'VARINT
                 default: 'default
                 zero-aliases: 'aliases
                 io-methods: [(quote-syntax bio-read-fqn) (quote-syntax bio-write-fqn)]
                 unchecked-io-methods: [(quote-syntax &bio-read-fqn) (quote-syntax &bio-write-fqn)]))
              defbio-read
              defbio-write)))))

  (def (enum-clauses? id keys vals)
    (and (identifier? id)
         (andmap identifier? keys)
         (andmap stx-fixnum? vals)))

  (syntax-case stx ()
    ((_ id kw allow-alias? (key val) ...)
     (and (eq? (stx-e #'kw) allow-alias:)
          (enum-clauses? #'id #'(key ...) #'(val ...)))
     (expand-enum #'id (stx-e #'allow-alias?) #'(key ...) #'(val ...)))
    ((_ id (key val) ...)
     (enum-clauses? #'id #'(key ...) #'(val ...))
     (expand-enum #'id #f #'(key ...) #'(val ...)))))

(defsyntax (defmessage-impl stx)
  (def (check-duplicate-field! id key fields)
    (def (check-field field)
      (with ([specifier field-id . rest] field)
        (case specifier
          ((oneof:)
           (when (bound-identifier=? id field-id)
             (raise-syntax-error #f "Duplicate field id" stx id))
           (for-each
             (match <>
               ([subfield-id subfield-key . _]
                (when (bound-identifier=? id subfield-id)
                  (raise-syntax-error #f "Duplicate field id" stx id))
                (when (eq? key subfield-key)
                  (raise-syntax-error #f "Duplicate field key" stx key))))
             rest))
          (else
           (when (bound-identifier=? id field-id)
             (raise-syntax-error #f "Duplicate field id" stx id))
           (when (eq? key (car rest))
             (raise-syntax-error #f "Duplicate field key" stx key))))))

    (for-each check-field fields))

  ;; Only numbers, booleans and enums have a packed encoding.
  (def (packable-type? type)
    (or (enum-type? type)
        (and (scalar-type? type)
             (not (memq (type-name type) '(string bytes))))))

  (def (check-packed-type! type)
    (unless (packable-type? type)
      (raise-syntax-error #f "Type cannot be packed" stx (type-name type))))

  (def (check-map-key-type! type)
    (unless (and (scalar-type? type)
                 (not (memq (type-name type) '(float double bytes))))
      (raise-syntax-error #f "Type cannot be a map key" stx (type-name type))))

  ;; proto3 implicit presence: a missing field reads as the default of its
  ;; type, and a field with that value is not written.
  (def (implicit-default type)
    (if (enum-type? type)
      (enum-type-default type)
      (case (type-name type)
        ((bool) #f)
        ((float double) 0.)
        ((string) "")
        ((bytes) (u8vector))
        (else 0))))

  ;; protoc writes -0.0, so compare with eqv?
  (def (implicit-default-test type)
    (if (enum-type? type)
      (with-syntax ((default (enum-type-default type))
                    ((alias ...) (enum-type-zero-aliases type)))
        #'(or (eq? val 'default) (eq? val 'alias) ... (eqv? val 0)))
      (case (type-name type)
        ((bool) #'(not val))
        ((float double) #'(or (eqv? val 0.) (eqv? val 0)))
        ((string) #'(fxzero? (string-length val)))
        ((bytes) #'(fxzero? (u8vector-length val)))
        (else #'(eqv? val 0)))))

  (def (parse-body body)
    (let lp ((rest body) (fields []))
      (syntax-case rest ()
        ((specifier field . rest)
         (stx-keyword? #'specifier)
         (case (stx-e #'specifier)
           ((required: optional: implicit: repeated: packed: packable:)
            (syntax-case #'field ()
              ((id key type)
               (and (identifier? #'id) (stx-fixnum? #'key))
               (let* ((key (stx-e #'key))
                      (type (syntax-local-type #'type))
                      (specifier
                       (case (stx-e #'specifier)
                         ;; packed when the type allows it, as in proto3
                         ((packable:)
                          (if (packable-type? type) packed: repeated:))
                         ;; a message field always has explicit presence
                         ((implicit:)
                          (if (message-type? type) optional: implicit:))
                         (else (stx-e #'specifier)))))
                 (check-duplicate-field! #'id key fields)
                 (when (eq? packed: specifier)
                   (check-packed-type! type))
                 (lp #'rest
                     (cons [specifier #'id key type]
                           fields))))))
           ((map:)
            (syntax-case #'field ()
              ((id key key-type value-type)
               (and (identifier? #'id) (stx-fixnum? #'key))
               (let ((key (stx-e #'key))
                     (key-type (syntax-local-type #'key-type))
                     (value-type (syntax-local-type #'value-type)))
                 (check-map-key-type! key-type)
                 (check-duplicate-field! #'id key fields)
                 (lp #'rest
                     (cons [map: #'id key key-type value-type]
                           fields))))))
           ((oneof:)
            (syntax-case #'field ()
              ((id (union-id union-key union-type) ...)
               (and (identifier? #'id)
                    (andmap identifier? #'(union-id ...))
                    (andmap stx-fixnum? #'(union-key ...)))
               (let ((union-ids #'(union-id ...))
                     (union-keys (map stx-e #'(union-key ...)))
                     (union-types (map syntax-local-type #'(union-type ...))))
                 (check-duplicate-identifiers union-ids #'field)
                 (check-duplicate-keys! union-keys stx)
                 (for-each (cut check-duplicate-field! <> <> fields)
                           union-ids union-keys)
                 (lp #'rest
                     (cons [oneof: #'id (map list union-ids union-keys union-types) ...]
                           fields))))))
           (else
            (raise-syntax-error #f "Unexpected field specifier" stx #'specifier))))
        (() (reverse fields)))))

  (def (make-struct-def id fields)
    (with-syntax* ((type-id (!class-type-id (syntax-local-type id)))
                   (id::t   (stx-identifier id id "::t"))
                   (id?     (stx-identifier id id "?"))
                   (make-id (stx-identifier id "make-" id))
                   ((slot ...)
                    (map cadr fields))
                   ((getf ...)
                    (map (cut stx-identifier id id "-" <>)
                         #'(slot ...)))
                   ((setf ...)
                    (map (cut stx-identifier id id "-" <> "-set!")
                         #'(slot ...)))
                   (id id))
      #'(defstruct-type id::t () make-id id?
          slots: ((slot getf setf) ...)
          name: id
          id: type-id
          constructor: :init!
          final: #t
          properties: '((transparent: . #t)))))

  (def (keyword-e id)
    (symbol->keyword (stx-e id)))

  (def (make-constructor id fields)
    (def (constructor-args fields)
      (foldr
        (lambda (field r)
          (with ([specifier id . _] field)
            (case specifier
              ((required:)
               (cons* (keyword-e id) id r))
              ((optional: map: oneof:)
               (cons* (keyword-e id) [id #f] r))
              ((implicit:)
               (cons* (keyword-e id) [id ['quote (implicit-default (cadddr field))]] r))
              ((repeated: packed:)
               (cons* (keyword-e id) [id '(quote ())] r))
              (else
               (error "Unexpected specifier" specifier field)))))
        [] fields))
    (with-syntax ((id id)
                  ((arg ...) (constructor-args fields))
                  ((field ...) (map cadr fields))
                  ((setf ...) (map (cut stx-identifier id "&" id "-" <> "-set!")
                                   (map cadr fields)))
                  (:init! (stx-identifier id ':init!)))
      #'(defmethod {:init! id}
          (lambda (self arg ...)
            (setf self field) ...
            (void)))))

  (def (make-oneofs id fields)
    (let lp ((rest fields) (defs []))
      (match rest
        ([field . rest]
         (if (eq? (car field) oneof:)
           (with-syntax* (((values field-id)
                           (cadr field))
                          ((values subfields)
                           (cddr field))
                          ((values subfield-ids)
                           (map car subfields))
                          (field-getf (stx-identifier id id "-" field-id))
                          (field-setf (stx-identifier id id "-" field-id "-set!"))
                          ((subfield-kw ...)
                           (map keyword-e subfield-ids))
                          ((subfield-getf ...)
                           (map (cut stx-identifier id id "-" <>)
                                subfield-ids))
                          ((subfield-setf ...)
                           (map (cut stx-identifier id id "-" <> "-set!")
                                subfield-ids)))
             (lp rest
                 (cons
                  #'(begin
                      (def (subfield-getf obj)
                        (match (field-getf obj)
                          ([kw . val]
                           (and (eq? kw subfield-kw) val))
                          (else #f)))
                      ...
                      (def (subfield-setf obj val)
                        (field-setf obj (cons subfield-kw val)))
                      ...)
                  defs)))
           (lp rest defs)))
        (else
         (cons 'begin (reverse defs))))))

  (def (make-bio-read id fields)
    (with-syntax ((bio-read  (stx-identifier id "read-" id))
                  (bio-read! (stx-identifier id "read-" id "!"))
                  (&bio-read! (stx-identifier id "__BufferedReader-read-" id "!"))
                  (id::t     (stx-identifier id id "::t"))
                  ((cases ...)
                   (make-read-cases id fields))
                  ((read-init ...)
                   (make-read-init id fields))
                  ((read-fini ...)
                   (make-read-fini id fields)))
      #'(begin
          (defreader-ext* (bio-read buf)
            (let (obj (new-instance id::t))
              (&bio-read! buf obj)
              obj))
          (defreader-ext* (bio-read! buf obj)
            read-init ...
            (let lp ()
              (unless (eof-object? (%%app-dotted buf.peek-u8))
                (let ((values key tag) (%%app-dotted buf.read-field-header))
                  (case key
                    cases ...
                    (else
                     (%%app-dotted buf.skip-unknown tag)))
                  (lp))))
            read-fini ...))))

  (def (make-read-init id fields)
    (foldr (cut fold-read-init id <> <>)
           [] fields))

  (def (fold-read-init id field r)
    (with ([specifier field-id . rest] field)
      (with-syntax ((setf (stx-identifier id "&" id "-" field-id "-set!")))
        (case specifier
          ((repeated: packed:)
           (cons #'(setf obj [])
                 r))
          ((implicit:)
           (with-syntax ((default (implicit-default (cadr rest))))
             (cons #'(setf obj 'default)
                   r)))
          (else r)))))

  (def (make-read-fini id fields)
    (foldr (cut fold-read-fini id <> <>)
           [] fields))

  (def (fold-read-fini id field r)
    (with ([specifier field-id . rest] field)
      (with-syntax ((getf (stx-identifier id "&" id "-" field-id))
                    (setf (stx-identifier id "&" id "-" field-id "-set!")))
        (case specifier
          ((repeated: packed:)
           (cons #'(setf obj (reverse (getf obj)))
                 r))
          ((map:)
           (cons #'(cond
                    ((getf obj)
                     => (lambda (items)
                          (setf obj (list->hash-table items)))))
                 r))
          (else r)))))

  (def (make-read-cases id fields)
    (foldr (cut fold-read-case id <> <>)
           [] fields))

  (def (fold-read-case id field r)
    (def (make-read-e type bio-read-e)
      (with-syntax ((bio-read-e bio-read-e))
        (if (or (scalar-type? type)
                (enum-type? type))
          #'(bio-read-e buf)
          #'(%%app-dotted buf.read-delimited bio-read-e))))

    (with ([specifier field-id . rest] field)
      (with-syntax ((getf (stx-identifier id "&" id "-" field-id))
                    (setf (stx-identifier id "&" id "-" field-id "-set!")))
        (case specifier
          ((required: optional: implicit:)
           (with ([key type] rest)
             (with-syntax* ((key key)
                            ((bio-read-e _) (type-unchecked-io-methods type))
                            (do-read (make-read-e type #'bio-read-e)))
               (cons #'((key)
                        (setf obj do-read))
                     r))))
          ((repeated: packed:)
           (with ([key type] rest)
             (with-syntax ((key key)
                           ((bio-read-e _) (type-unchecked-io-methods type)))
               (case (type-tag type)
                 ((VARLEN)
                  ;; it's a length-delimited object; cannot be packed.
                  (with-syntax ((do-read (make-read-e type #'bio-read-e)))
                    (cons #'((key)
                             (setf obj (cons do-read (getf obj))))
                          r)))
                 (else
                  ;; be prepared to accept packed or unpacked encoding
                  (with-syntax ((do-read (make-read-e type #'bio-read-e)))
                    (cons #'((key)
                             (if (eq? tag 'VARLEN)
                               (setf obj (foldl cons (getf obj) (%%app-dotted buf.read-packed bio-read-e)))
                               (setf obj (cons do-read (getf obj)))))
                          r)))))))
          ((map:)
           (with ([key key-type value-type] rest)
             (with-syntax* ((key key)
                            ((bio-read-key-e _) (type-unchecked-io-methods key-type))
                            ((bio-read-value-e _) (type-unchecked-io-methods value-type))
                            (read-value-e
                             (if (message-type? value-type)
                               #'(cut __BufferedReader-read-delimited <> bio-read-value-e)
                               #'bio-read-value-e)))
               (cons #'((key)
                        (let (kv (%%app-dotted buf.read-key-value-pair bio-read-key-e read-value-e))
                          (setf obj (cons kv (or (getf obj) [])))))
                     r))))
          ((oneof:)
           (foldr
             (lambda (subfield r)
               (with ([subfield-id key type] subfield)
                 (with-syntax* ((key key)
                                (kw (keyword-e subfield-id))
                                ((bio-read-e _) (type-unchecked-io-methods type))
                                (do-read (make-read-e type #'bio-read-e)))
                   (cons #'((key)
                            (setf obj (cons kw do-read)))
                         r))))
             r rest))
          (else
           (error "Unexpected specifier" specifier field))))))

  ;; Fields go out in the order of their numbers, as protoc writes them,
  ;; whatever the order of their declaration. Each member of a oneof has
  ;; its own place in that order.
  (def (make-bio-write id fields)
    (def (entries field)
      (with ([specifier field-id . rest] field)
        (if (eq? specifier oneof:)
          (map (lambda (subfield)
                 (cons (cadr subfield) (make-bio-write-oneof-field id field-id subfield)))
               rest)
          [(cons (car rest) (make-bio-write-field id field))])))

    (with-syntax ((bio-write (stx-identifier id "write-" id))
                  ((write-field ...)
                   (map cdr (list-sort (lambda (a b) (< (car a) (car b)))
                                       (apply append (map entries fields)))))
                  ((check-oneof ...)
                   (map (cut make-oneof-check id <>)
                        (filter (lambda (field) (eq? (car field) oneof:)) fields)))
                  (id? (stx-identifier id id "?"))
                  (error-message
                   (string-append "Expected instance of " (symbol->string (stx-e id)))))
      ;; Each field returns the number of bytes it wrote, and the writer
      ;; returns the total. let* keeps the fields in order.
      #'(defwriter-ext* (bio-write buf obj)
          (unless (id? obj)
            (error error-message obj))
          check-oneof ...
          (let* ((wr 0)
                 (wr (fx+ wr write-field)) ...)
            wr))))

  (def (make-write-e type bio-write-e)
    (with-syntax ((bio-write-e bio-write-e))
      (if (or (scalar-type? type)
              (enum-type? type))
        #'(bio-write-e buf val)
        #'(%%app-dotted buf.write-delimited val bio-write-e))))

  ;; Fail before writing anything if a oneof holds an unknown member.
  (def (make-oneof-check id field)
    (with ([_ field-id . subfields] field)
      (with-syntax ((getf (stx-identifier id "&" id "-" field-id))
                    ((kw ...) (map (lambda (subfield) (keyword-e (car subfield))) subfields)))
        #'(let (v (getf obj))
            (when v
              (unless (and (pair? v) (memq (car v) '(kw ...)))
                (error "Unexpected oneof" v)))))))

  (def (make-bio-write-oneof-field id field-id subfield)
    (with ([subfield-id key type] subfield)
      (with-syntax* ((getf (stx-identifier id "&" id "-" field-id))
                     (key key)
                     (kw (keyword-e subfield-id))
                     (tag (type-tag type))
                     ((_ bio-write-e) (type-unchecked-io-methods type))
                     (do-write (make-write-e type #'bio-write-e)))
        #'(let (v (getf obj))
            (if (and (pair? v) (eq? (car v) 'kw))
              (let* ((val (cdr v))
                     (n (%%app-dotted buf.write-field-header key (quote tag))))
                (fx+ n do-write))
              0)))))

  (def (make-bio-write-field id field)
    (with ([specifier field-id . rest] field)
      (with-syntax ((getf (stx-identifier id "&" id "-" field-id)))
        (case specifier
          ((required:)
           (with ([key type] rest)
             (with-syntax* ((key key)
                            (tag (type-tag type))
                            ((_ bio-write-e) (type-unchecked-io-methods type))
                            (do-write (make-write-e type #'bio-write-e)))
               #'(let* ((val (getf obj))
                        (n (%%app-dotted buf.write-field-header key (quote tag))))
                   (fx+ n do-write)))))
          ((optional:)
           (with ([key type] rest)
             (with-syntax* ((key key)
                            (tag (type-tag type))
                            ((_ bio-write-e) (type-unchecked-io-methods type))
                            (do-write (make-write-e type #'bio-write-e)))
               #'(cond
                  ((getf obj)
                   => (lambda (val)
                        (let (n (%%app-dotted buf.write-field-header key (quote tag)))
                          (fx+ n do-write))))
                  (else 0)))))
          ((implicit:)
           (with ([key type] rest)
             (with-syntax* ((key key)
                            (tag (type-tag type))
                            ((_ bio-write-e) (type-unchecked-io-methods type))
                            (do-write (make-write-e type #'bio-write-e))
                            (default? (implicit-default-test type)))
               #'(let (val (getf obj))
                   (if (or (not val) default?)
                     0
                     (let (n (%%app-dotted buf.write-field-header key (quote tag)))
                       (fx+ n do-write)))))))
          ((repeated:)
           (with ([key type] rest)
             (with-syntax* ((key key)
                            (tag (type-tag type))
                            ((_ bio-write-e) (type-unchecked-io-methods type))
                            (do-write (make-write-e type #'bio-write-e)))
               #'(let (vals (getf obj))
                   (foldl
                     (lambda (val wr)
                       (let (n (%%app-dotted buf.write-field-header key (quote tag)))
                         (fx+ wr n do-write)))
                     0 vals)))))
          ((packed:)
           (with ([key type] rest)
             (with-syntax ((key key)
                           ((_ bio-write-e) (type-unchecked-io-methods type)))
               ;; an empty packed field is omitted, not written with length 0
               #'(let (vals (getf obj))
                   (if (null? vals)
                     0
                     (let (n (%%app-dotted buf.write-field-header key (quote VARLEN)))
                       (fx+ n (%%app-dotted buf.write-packed vals bio-write-e))))))))
          ((map:)
           (with ([key key-type value-type] rest)
             (with-syntax* ((key key)
                           (key-tag (type-tag key-type))
                           (value-tag (type-tag value-type))
                           ((_ bio-write-key-e) (type-unchecked-io-methods key-type))
                           ((_ bio-write-value-e) (type-unchecked-io-methods value-type))
                           (write-value-e
                            (if (message-type? value-type)
                              #'(cut __BufferedWriter-write-delimited <> <> bio-write-value-e)
                              #'bio-write-value-e))
                           ;; entries in key order, as protoc's deterministic output
                           (key<?
                            (case (type-name key-type)
                              ((string) #'string<?)
                              ((bool) #'(lambda (a b) (and (not a) b)))
                              (else #'<))))
               #'(cond
                  ((getf obj)
                   => (lambda (hash)
                        (foldl
                          (lambda (kv wr)
                            (with ([k . v] kv)
                              (let (n (%%app-dotted buf.write-field-header key (quote VARLEN)))
                                (fx+ wr n
                                     (%%app-dotted buf.write-key-value-pair k v
                                                               (quote key-tag)
                                                               bio-write-key-e
                                                               (quote value-tag)
                                                               write-value-e)))))
                          0 (list-sort (lambda (a b) (key<? (car a) (car b)))
                                       (hash->list hash)))))
                  (else 0)))))
          (else
           (error "Unexpected specifier" specifier field))))))

  (syntax-case stx ()
    ((_ id . body)
     (identifier? #'id)
     (let (fields (parse-body #'body))
       (with-syntax ((deftype (make-struct-def #'id fields))
                     (defcons (make-constructor #'id fields))
                     (defoneofs (make-oneofs #'id fields))
                     (defread (make-bio-read #'id fields))
                     (defwrite (make-bio-write #'id fields)))
         #'(begin
             deftype
             defcons
             defoneofs
             defread
             defwrite))))))

;; A message is declared before its fields are expanded, so that a message can
;; refer to itself, or to a message declared after it.
(defrules defmessage ()
  ((_ id . body)
   (identifier? #'id)
   (begin
     (defmessage-type id . body)
     (defmessage-impl id . body))))

(defsyntax (defmessage-type stx)
  (def (field-ids body)
    (syntax-case body ()
      ((specifier (id . _) . rest)
       (and (stx-keyword? #'specifier) (identifier? #'id))
       (cons #'id (field-ids #'rest)))
      (() [])
      (_ (raise-syntax-error #f "Bad syntax; malformed message field" stx body))))

  (syntax-case stx ()
    ((_ id . body)
     (identifier? #'id)
     (with-syntax* ((type-id (make-class-type-id #'id))
                    (id::t   (stx-identifier #'id #'id "::t"))
                    (id?     (stx-identifier #'id #'id "?"))
                    (make-id (stx-identifier #'id "make-" #'id))
                    ((slot ...) (field-ids #'body))
                    ((getf ...)
                     (map (cut stx-identifier #'id #'id "-" <>)
                          #'(slot ...)))
                    ((setf ...)
                     (map (cut stx-identifier #'id #'id "-" <> "-set!")
                          #'(slot ...)))
                    ((ugetf ...)
                     (map (cut stx-identifier #'id "&" <>)
                          #'(getf ...)))
                    ((usetf ...)
                     (map (cut stx-identifier #'id "&" <>)
                          #'(setf ...)))
                    (bio-read  (stx-identifier #'id "read-" #'id))
                    (bio-write (stx-identifier #'id "write-" #'id))
                    (bio-read-fqn (stx-identifier #'id "BufferedReader-" #'bio-read))
                    (bio-write-fqn (stx-identifier #'id "BufferedWriter-" #'bio-write))
                    (&bio-read-fqn (stx-identifier #'id "__" #'bio-read-fqn))
                    (&bio-write-fqn (stx-identifier #'id "__" #'bio-write-fqn)))
       #'(defsyntax id
           (make-message-type-info
            ;; common
            name: 'id
            ;; class-type-info
            id: 'type-id
            slots: '(slot ...)
            super: []
            struct?: #t
            final?: #t
            constructor-method: ':init!
            type-descriptor: (quote-syntax id::t)
            constructor: (quote-syntax make-id)
            predicate: (quote-syntax id?)
            accessors: [['slot :: (quote-syntax getf)] ...]
            mutators: [['slot :: (quote-syntax setf)] ...]
            unchecked-accessors: [['slot :: (quote-syntax ugetf)] ...]
            unchecked-mutators: [['slot :: (quote-syntax usetf)] ...]
            ;; message-type
            tag: 'VARLEN
            io-methods: [(quote-syntax bio-read-fqn) (quote-syntax bio-write-fqn)]
            unchecked-io-methods: [(quote-syntax &bio-read-fqn) (quote-syntax &bio-write-fqn)]))))))

(defsyntax (defscalar-type stx)
  (syntax-case stx ()
    ((_ id tag method)
     (with-syntax* ((bio-read-e (stx-identifier #'id "BufferedReader-read-" #'method))
                    (bio-write-e (stx-identifier #'id "BufferedWriter-write-" #'method))
                    (&bio-read-e (stx-identifier #'id "__" #'bio-read-e))
                    (&bio-write-e (stx-identifier #'id "__" #'bio-write-e)))
       #'(defsyntax id
           (make-scalar-type
            name: 'id
            tag:  'tag
            io-methods: [(quote-syntax bio-read-e) (quote-syntax bio-write-e)]
            unchecked-io-methods: [(quote-syntax &bio-read-e) (quote-syntax &bio-write-e)]))))))

(defscalar-type bool     VARINT  boolean)
(defscalar-type int32    VARINT  varint*)
(defscalar-type uint32   VARINT  varint*)
(defscalar-type sint32   VARINT  varint-zigzag*)
(defscalar-type int64    VARINT  varint*)
(defscalar-type uint64   VARINT  varint*)
(defscalar-type sint64   VARINT  varint-zigzag*)
(defscalar-type fixed32  FIXED32 fixed32)
(defscalar-type sfixed32 FIXED32 sfixed32)
(defscalar-type fixed64  FIXED64 fixed64)
(defscalar-type sfixed64 FIXED64 sfixed64)
(defscalar-type double   FIXED64 double)
(defscalar-type float    FIXED32 float)
(defscalar-type string   VARLEN  delimited-string)
(defscalar-type bytes    VARLEN  delimited-u8vector)

(defrules defpackage ()
  ((_ id type-id ...)
   (defsyntax id
     (make-package id: 'id types: [(quote-syntax type-id) ...]))))

;; Imports the types of a protobuf module, prefixed with its package name, and
;; with the package names they can be referred to by from package pkg: none in
;; the same package or an enclosing one, the relative name from an enclosing
;; package of theirs.
(defsyntax-for-import (protobuf-in stx)
  (def (import-contexts imports)
    (let lp ((rest imports) (r []))
      (match rest
        ([in . rest]
         (cond
          ((module-import? in)
           (let (ctx (module-export-context (module-import-source in)))
             (lp rest (if (memq ctx r) r (cons ctx r)))))
          ((import-set? in)
           (lp (foldl cons rest (import-set-imports in)) r))
          (else
           (lp rest r))))
        (else
         (reverse r)))))

  ;; the package binding is not exported; resolve it in the module itself
  (def (context-package ctx)
    (let (bind (core-resolve-module-export
                (make-module-export ctx protobuf-package-binding 0 protobuf-package-binding #f)))
      (and (syntax-binding? bind)
           (let (e (syntax-binding-e bind))
             (and (expander? e)
                  (package? (expander-e e))
                  (expander-e e))))))

  (def (import-prefixes scopes pkg-id)
    (if pkg-id
      (let (pkg (symbol->string pkg-id))
        (filter-map
         (lambda (scope)
           (cond
            ((equal? scope pkg) "")
            ((equal? scope "") (string-append pkg "."))
            ((string-prefix? (string-append scope ".") pkg)
             (string-append (substring pkg (1+ (string-length scope)) (string-length pkg)) "."))
            (else #f)))
         scopes))
      [""]))

  (def (expand-pkg-import path scopes pkg)
    (if (null? (package-types pkg))
      []
      (map (lambda (prefix-str)
             (with-syntax ((path path)
                           (prefix (string->symbol prefix-str))
                           ((type ...) (package-types pkg)))
               (if (equal? prefix-str "")
                 #'(only-in path type ...)
                 #'(prefix-in (only-in path type ...) prefix))))
           (import-prefixes scopes (package-id pkg)))))

  (def (expand path pkg-id)
    (let* ((imports (core-expand-import-source path))
           (pkgs (filter-map context-package (import-contexts imports)))
           (scopes (package-scopes (and pkg-id (symbol->string pkg-id)))))
      (if (null? pkgs)
        path
        (cons 'begin: (apply append (map (cut expand-pkg-import path scopes <>) pkgs))))))

  (syntax-case stx ()
    ((_ path)
     (expand #'path #f))
    ((_ path pkg)
     (expand #'path (stx-e #'pkg)))))
