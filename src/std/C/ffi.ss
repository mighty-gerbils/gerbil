;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; from the Bindings of a header to a module in Gerbil, with the forms of :std/ffi/pointer
(import (only-in :std/list/list append-map)
        (only-in :std/list/list-builder with-list-builder)
        ./header)
(export write-binding-module binding-forms)

;; `package` is a string. `missing` are the names that the libraries don't have.
(def (write-binding-module port package headers flags link (bindings : Bindings) missing)
  (let* ((missing? (let (table (list->hash-table-eq (map (cut cons <> #t) missing)))
                     (cut hash-key? table <>)))
         (functions (filter (lambda (f) (not (missing? (Function-name f)))) bindings.functions))
         (variables (filter (lambda (v) (not (missing? (Variable-name v)))) bindings.variables))
         (unbound (append bindings.unbound
                          (map (cut Unbound <> (if (null? link)
                                                 "the linker can't find it. It may need a library, as in link: \"-lz\""
                                                 "the libraries in link: don't have it"))
                               missing)))
         (names (append (map Function-name functions) (map Variable-name variables)
                        (map Constant-name bindings.constants) (map car bindings.aliases)
                        (append-map struct-names bindings.structs)
                        (map Unbound-name unbound))))
    (def (form datum) (write datum port) (newline port))
    (def (comment . strs) (for-each (cut display <> port) [";;; " strs ...]) (newline port))
    (comment "-*- Gerbil -*-")
    (comment "Made by :std/C/import from " (string-join headers " "))
    (comment "flags: " (string-join flags " "))
    (comment "link: " (string-join link " "))
    (comment "These files were read:")
    (for-each (cut comment "  " <>) bindings.files)
    (display "package: " port)
    (form (string->symbol package))
    (form '(import (only-in :std/ffi C-include)
                   (only-in :std/ffi/pointer def-C-fun def-C-variable def-C-values def-C-struct/pointer)
                   :std/C/unbound))
    (form ['export names ...])
    (form ['C-include headers ...])
    (for-each-binding form functions variables bindings)
    (for-each-part 100 unbound
      (lambda (part) (form ['C-unbound (map (lambda (u) [(Unbound-name u) (Unbound-reason u)]) part) ...])))))

(def (for-each-binding form functions variables (bindings : Bindings))
  (for-each (lambda (f) (form (function-form f))) functions)
  (for-each (lambda (v) (form (variable-form v))) variables)
  (write-constants form bindings.constants)
  (for-each (lambda (s) (form (struct-form s))) bindings.structs)
  (for-each (match <> ([new . old] (form ['defalias new old]))) bindings.aliases))

;; The same forms as a list, for a module that has more than these. Each name has to be there
(def (binding-forms (bindings : Bindings) missing)
  (for-each (lambda ((u : Unbound)) (error (string-append "C: " (symbol->string u.name) " can't be used: " u.reason)))
            bindings.unbound)
  (unless (null? missing)
    (error (string-append "C: the linker can't find " (string-join (map symbol->string missing) ", "))))
  (with-list-builder (form)
    (for-each-binding form bindings.functions bindings.variables bindings)))

;; A form with thousands of parts is slow to expand
(def (for-each-part n lst f)
  (let loop ((rest lst) (part []) (i 0))
    (cond
     ((or (null? rest) (fx= i n))
      (unless (null? part) (f (reverse part)))
      (unless (null? rest) (loop rest [] 0)))
     (else (loop (cdr rest) [(car rest) . part] (fx1+ i))))))

(def (write-constants form constants)
  (def (write-kind type constants)
    (for-each-part 200 (map Constant-name constants)
      (lambda (names) (form ['def-C-values type names ...]))))
  (for-each
    (match <>
      ([type . kind] (write-kind type (filter (lambda (c) (eq? (Constant-kind c) kind)) constants))))
    '((integer . integer) (double . float) (string . string)))
  ;; those with the same type together
  (let loop ((rest (filter (lambda (c) (PointerTo? (Constant-kind c))) constants)))
    (match rest
      ([c . _]
       (let (tags (PointerTo-tags (Constant-kind c)))
         (def (same? c) (equal? (PointerTo-tags (Constant-kind c)) tags))
         (write-kind (cons 'pointer tags) (filter same? rest))
         (loop (filter (? (not same?)) rest))))
      (else (void)))))

(def (function-form (f : Function))
  ['def-C-fun f.name (map argument-spec f.parameters) (result-spec f.result)])

(def (variable-form (v : Variable))
  ['def-C-variable v.name (result-spec v.type)])

;; what def-C-struct/pointer defines
(def (struct-names (s : Struct))
  (def (name . parts) (string->symbol (string-append* (map (lambda (x) (if (symbol? x) (symbol->string x) x)) parts))))
  (append [(name "make-" s.name) (name s.name "::size")]
          (append-map (lambda ((f : Field))
                        (let (getter (name s.name "-" f.name))
                          (if (or f.read-only? (Address? f.type)) [getter] [getter (name getter "-set!")])))
                      s.fields)))

(def (struct-form (s : Struct))
  ['def-C-struct/pointer s.name
    (map (lambda ((f : Field))
           [f.name (member-spec f.type) path: f.path
                   (if (and f.read-only? (not (Address? f.type))) [read-only: #t] []) ...])
         s.fields)
    c-type: s.type tags: s.tags])

(def (member-spec type)
  (cond
   ((Address? type) (cons 'address (Address-tags type)))
   ((PointerTo? type) (cons 'pointer (PointerTo-tags type)))
   (else (argument-spec type))))

(def (string-append* strs) (string-join strs ""))

(def (argument-spec type)
  (cond
   ((NumberType? type) (number-spec type))
   ((StringType? type) (cons 'string (StringType-tags type)))
   (else (cons (PointerTo-to type) (PointerTo-tags type)))))

(def (result-spec type)
  (cond
   ((NumberType? type) (number-spec type))
   ((StringType? type) 'string)
   ((VoidResult? type) 'void)
   (else (cons 'pointer (PointerTo-tags type)))))

;; The names of c-lambda. An enum can be as large as its constants
(def (number-spec (type : NumberType))
  (case type.name
    ((enum) 'long-long)
    ((signed-char) 'int8)
    ((unsigned-char) 'unsigned-int8)
    (else type.name)))
