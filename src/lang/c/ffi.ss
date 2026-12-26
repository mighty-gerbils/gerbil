;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; from the Bindings of a header to a module in Gerbil, with the macros of ./pointer
(import ./header)
(export write-binding-module)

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
                        (map Unbound-name unbound))))
    (def (form datum) (write datum port) (newline port))
    (def (comment . strs) (for-each (cut display <> port) [";;; " strs ...]) (newline port))
    (comment "-*- Gerbil -*-")
    (comment "Made by :c/import from " (string-join headers " "))
    (comment "flags: " (string-join flags " "))
    (comment "link: " (string-join link " "))
    (comment "These files were read:")
    (for-each (cut comment "  " <>) bindings.files)
    (display "package: " port)
    (form (string->symbol package))
    (form '(import :c/pointer))
    (form ['export names ...])
    (form ['C-headers headers ...])
    (for-each (lambda (f) (form (function-form f))) functions)
    (for-each (lambda (v) (form (variable-form v))) variables)
    (write-constants form bindings.constants)
    (for-each (match <> ([new . old] (form ['defalias new old]))) bindings.aliases)
    (for-each-part 100 unbound
      (lambda (part) (form ['C-unbound (map (lambda (u) [(Unbound-name u) (Unbound-reason u)]) part) ...])))))

;; A form with thousands of parts is slow to expand
(def (for-each-part n lst f)
  (let loop ((rest lst) (part []) (i 0))
    (cond
     ((or (null? rest) (fx= i n))
      (unless (null? part) (f (reverse part)))
      (unless (null? rest) (loop rest [] 0)))
     (else (loop (cdr rest) [(car rest) . part] (fx1+ i))))))

(def (write-constants form constants)
  (def (of-kind pred) (filter (lambda (c) (pred (Constant-kind c))) constants))
  (def (entry c) [(Constant-name c) (symbol->string (Constant-name c))])
  (for-each
    (match <>
      ([head . kind]
       (for-each-part 200 (of-kind (cut eq? <> kind))
         (lambda (part) (form [head (map entry part) ...])))))
    '((C-integers . integer) (C-floats . float) (C-strings . string)))
  (for-each-part 100 (of-kind PointerTo?)
    (lambda (part)
      (form ['C-pointers (map (lambda (c)
                                [(Constant-name c) (PointerTo-tags (Constant-kind c)) (symbol->string (Constant-name c))])
                              part) ...]))))

(def (function-form (f : Function))
  (let* ((name (symbol->string f.name))
         (arguments
          (map (lambda (type i)
                 (let (arg (string-append "___arg" (number->string i)))
                   (if (NumberType? type) arg (string-append "GERBIL_POINTER(" arg ")"))))
               f.parameters (iota (length f.parameters) 1)))
         ;; in parentheses, it's the function and not a macro with the same name
         (call (string-append "(" name ")(" (string-join arguments ", ") ")")))
    ['C-function f.name (map argument-spec f.parameters) (result-spec f.result) (return-code f.result call)]))

(def (variable-form (v : Variable))
  ['C-variable v.name (result-spec v.type) (return-code v.type (symbol->string v.name))])

(def (return-code type code)
  (cond
   ((VoidResult? type) (string-append code "; ___return;"))
   ((NumberType? type) (string-append "___return(" code ");"))
   ((StringType? type) (string-append "___return(gerbil_c_text(" code "));"))
   (else (string-append "___return((void*)" code ");"))))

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

;; The names of c-lambda. A char is for the macros in pointer.ss, and an enum can be as large as its constants
(def (number-spec (type : NumberType))
  (case type.name
    ((enum) 'long-long)
    ((signed-char) 'int8)
    ((unsigned-char) 'unsigned-int8)
    (else type.name)))
