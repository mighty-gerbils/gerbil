;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; what a C header declares, as data
;;;
;;; This runs the preprocessor of the C compiler and :std/C/parser, and has nothing to do with Gambit. The
;;; Bindings can be for another way to call C too.
(import :std/error
        (only-in :std/list/list append-map filter-map)
        (only-in :std/misc/process run-process)
        (only-in :std/text/parser/base location-port)
        ./parser)
(export preprocess preprocess-with text-files local-files read-bindings only-bindings missing-names cc-command library-stamps shell-quote
        (struct-out Bindings Function Variable Constant Unbound Struct Field
                    NumberType StringType PointerTo VoidResult Address Unsupported))

;;; the data

;; The files are those that the preprocessor read. The others are lists, in the order of the header.
(defstruct Bindings (files functions variables constants aliases structs unbound) final: #t)

;; `symbol` is its name for the linker, `parameters` a list of types and `result` a type
(defstruct Function (name symbol parameters result) final: #t)
(defstruct Variable (name symbol type) final: #t)
;; `kind` is integer, float, string, or a PointerTo. The value is what the C compiler says that `name` is
(defstruct Constant (name kind) final: #t)
;; A struct or union whose members the header has. `type` is what C calls it, and `tags` are those of a pointer to it
(defstruct Struct (name type tags fields) final: #t)
;; `path` is the name in C, as "inner.x". `type` is one of the types below, or an Address if it's a struct or an array
(defstruct Field (name path type read-only?) final: #t)
;; something in the header that can't be used, and why
(defstruct Unbound (name reason) final: #t)
;; `aliases` has pairs of names, for #define new old

;; The types that a value can have between C and here. The `name` of a number is that of its basic type in C,
;; with hyphens: unsigned-int, long-long, double, bool.
(defstruct NumberType (name) final: #t)
;; const char*
(defstruct StringType (tags) final: #t)
;; `to` is what it points to: bytes (void or a kind of char), memory (a number or a pointer), or object. `tags` are the
;; names of the type of the pointer: as it's written, those of its typedefs, and the one without any typedef.
(defstruct PointerTo (to tags) final: #t)
(defstruct VoidResult () final: #t)
;; what is within a struct
(defstruct Address (tags) final: #t)
(defstruct Unsupported (reason) final: #t)

;;; the preprocessor

;; The compiler that Gambit was made with, as gsc compiles the module with that one. It can have arguments, as in "gcc -m32"
(def (cc-command)
  (let (words (filter (lambda (s) (not (string-empty? s))) (string-split (or (configured-cc) "cc") #\space)))
    (if (null? words) ["cc"] words)))

;; gambuild-C is a script with a line C_COMPILER="gcc"
(def (configured-cc)
  (let (file (path-expand "~~bin/gambuild-C"))
    (and (file-exists? file)
         (call-with-input-file file
           (lambda (port)
             (let loop ()
               (let (line (read-line port))
                 (cond
                  ((eof-object? line) #f)
                  ((string-prefix? "C_COMPILER=\"" line) (cadr (string-split line #\")))
                  (else (loop))))))))))

;; the last argument is a list, which can be longer than what `apply` takes
(def (string-append* . strs) (string-join (apply cons* strs) ""))

(def (include-lines headers)
  (string-append*
    (map (lambda (header) (string-append "#include " header "\n")) headers)))

;; runs cc with `source` as its input. The values are what it writes, errors too, and its status. The errors are in English
;; everywhere, as `undefined-symbols` reads them, and without the warnings
(def (run-cc arguments source)
  (let* ((status #f)
         (output
          (run-process ["env" "LC_ALL=C" (cc-command) ... "-w" arguments ...]
                       coprocess: (lambda (process)
                                    (write-string source process)
                                    (close-output-port process)
                                    (bytes->text (read-bytes process)))
                       check-status: (lambda (exit-status _) (set! status exit-status))
                       stdin-redirection: #t
                       stdout-redirection: #t
                       stderr-redirection: #t)))
    (values output status)))

(def (read-bytes port)
  (let loop ((chunks []))
    (let* ((chunk (make-u8vector 65536)) (n (read-subu8vector chunk 0 65536 port)))
      (if (eqv? n 0)
        (apply u8vector-append (reverse chunks))
        (loop [(if (fx= n 65536) chunk (subu8vector chunk 0 n)) . chunks])))))

;; A header can be in another encoding. Only its comments and strings are, and nothing here needs what they say
(def (bytes->text bytes)
  (with-catch
   (lambda (_) (list->string (map integer->char (u8vector->list bytes))))
   (lambda () (utf8->string bytes))))

;; `headers` are strings with their delimiters, such as "<zlib.h>"
(def (preprocess headers flags)
  => :string
  (let ((values text status) (run-cc ["-E" "-dD" "-x" "c" flags ... "-"] (include-lines headers)))
    (unless (eqv? status 0)
      (error (string-append "C: the header can't be read: " (error-lines text)) headers))
    (: text :string)))

(def (error-lines text)
  (let (lines (filter (lambda (line) (string-contains line "error")) (string-split text #\newline)))
    (string-join (if (> (length lines) 3) [(car lines) (cadr lines) (caddr lines)] lines) "; ")))

;; `more` is #t, or has headers that `headers` include. One that they don't is included before them, as they may need it.
;; The values are the text, all the headers, and the files that they are, or #t if every file counts.
(def (preprocess-with more headers flags)
  (let (text (preprocess headers flags))
    (if (eq? more #t)
      (values text headers #t)
      (let* ((files (text-files text))
             (found (map (lambda (header) (cons header (or (header-file header flags) (part-file header files)))) more))
             (others (filter-map (match <> ([header . file] (and (not (and file (member file files))) header))) found))
             (all (append others headers))
             (text (if (null? others) text (preprocess all flags)))
             (direct (direct-files text)))
        (values text all
                (append (filter-map cdr found)
                        ;; one that another includes first isn't there again
                        (if (fx= (length direct) (length all))
                          direct
                          (filter-map (cut header-file <> flags) all))))))))

;; The file for #include `header`, or #f. <stddef.h> isn't linux/stddef.h, and ncurses.h can be a link to curses.h, so only
;; the preprocessor knows. A header that can't be read without another one has a file too.
(def (header-file header flags)
  (let ((values text _) (run-cc ["-E" "-x" "c" flags ... "-"] (include-lines [header])))
    (match (direct-files text)
      ([file . _] file)
      (else #f))))

;; For clang, <built-in> is included too
(def (direct-files text)
  (filter-map (match <> ([file . includer] (and (equal? includer "<stdin>") (not (string-prefix? "<" file)) file)))
              (text-includes (string-split text #\newline))))

;; a part of another header, that's only found from there
(def (part-file header files)
  (let (name (string-append "/" (substring header 1 (fx1- (string-length header)))))
    (find (cut string-suffix? name <>) files)))

;; The bodies of macros with all the macros in them replaced, in the order of `names`. One is #f if that's an error, as for
;; #define OPEN SQUARE( . To find it, each half is tried.
(def (expand-macros names headers flags)
  (or (try-expand-macros names headers flags)
      (if (null? (cdr names))
        [#f]
        (let (half (quotient (length names) 2))
          (append (expand-macros (take names half) headers flags)
                  (expand-macros (drop names half) headers flags))))))

(def (try-expand-macros names headers flags)
  (let* ((source
          (string-append* (include-lines headers) "gerbil_macros"
            (map (lambda (name) (string-append "\n" (symbol->string name) "\ngerbil_next_macro")) names)))
         ((values text status) (run-cc ["-E" "-P" "-x" "c" flags ... "-"] source))
         (start (and (eqv? status 0) (string-contains text "gerbil_macros"))))
    (let loop ((names names) (from (and start (fx+ start (string-length "gerbil_macros")))) (r []))
      (cond
       ((not from) #f)
       ((null? names) (reverse r))
       ((string-contains text "gerbil_next_macro" from)
        => (lambda (to)
             (loop (cdr names) (fx+ to (string-length "gerbil_next_macro"))
                   [(string-map (lambda (c) (if (eqv? c #\newline) #\space c)) (substring text from to)) . r])))
       (else #f)))))

;; Those of `items` that the C compiler takes. `code` is a procedure from one and a name to a declaration in C. The message for
;; one that's an error has the line, which is the index here. There can be a limit to the number of messages.
(def (accepted items code headers flags)
  (let loop ((items items))
    (if (null? items)
      []
      (let* ((source
              (string-append* (include-lines headers)
                (map (lambda (item i)
                       (let (i (number->string i))
                         (string-append "#line " i " \"gerbil-check\"\n" (code item (string-append "gerbil_check_" i)) "\n")))
                     items (iota (length items) 1))))
             ((values text status) (run-cc ["-fsyntax-only" "-x" "c" flags ... "-"] source)))
        (if (eqv? status 0)
          items
          (let (wrong (filter-map (lambda (line)
                                    (match (string-split line #\:)
                                      (["gerbil-check" n . _] (string->number n))
                                      (else #f)))
                                  (string-split text #\newline)))
            ;; an error of something else has a message when the module is compiled
            (if (null? wrong)
              items
              (loop (filter-map (lambda (item i) (and (not (memv i wrong)) item)) items (iota (length items) 1))))))))))

;; What it is has to be known when it's compiled, so 1/0 is an error
(def (constant-check (c : Constant) name)
  (let (value (symbol->string c.name))
    (case c.kind
      ((integer) (string-append "unsigned long long " name " = (unsigned long long)(" value ");"))
      ((float) (string-append "double " name " = (" value ");"))
      ((string) (string-append "const char *" name " = (const char*)(" value ");"))
      (else (string-append "const void *" name " = (const void*)(" value ");")))))

;; a function or variable
(def (name-check c-name name)
  (string-append "const void *" name "(void) { return (const void*)&" (symbol->string c-name) "; }"))

;; The parser leaves out attributes, and with mode(...) or vector_size(...) a type isn't what it looks like. `p` is the name of
;; a typedef and what it is here
(def (number-type-check p name)
  (string-append "typedef char " name "[__builtin_types_compatible_p(" (symbol->string (car p)) ", " (cdr p) ") ? 1 : -1];"))

;;; files
;;;
;;; # 12 "file" flags: 1 is the start of an included file, and 2 the return to one

(def (marker line)
  (and (string-prefix? "# " line)
       (let* ((open (string-index line #\"))
              (close (and open (string-rindex line #\"))))
         (and close (fx< open close)
              (cons (unescape (substring line (fx1+ open) close))
                    (string-split (substring line (fx1+ close) (string-length line)) #\space))))))

(def (unescape str)
  (if (string-index str #\\)
    (let loop ((rest (string->list str)) (r []))
      (match rest
        ([#\\ c . rest] (loop rest [c . r]))
        ([c . rest] (loop rest [c . r]))
        (else (list->string (reverse r)))))
    str))

;; A list of (file . includer), where the second is the file that included it first
(def (text-includes lines)
  (let loop ((rest lines) (stack []) (seen (make-hash-table)) (r []))
    (match rest
      ([line . rest]
       (cond
        ((marker line)
         => (match <>
              ([file . flags]
               (cond
                ((member "1" flags)
                 (if (hash-get seen file)
                   (loop rest [file . stack] seen r)
                   (begin
                     (hash-put! seen file #t)
                     (loop rest [file . stack] seen [(cons file (and (pair? stack) (car stack))) . r]))))
                ((member "2" flags)
                 (loop rest (or (member file stack) [file]) seen r))
                (else
                 (loop rest (if (pair? stack) [file . (cdr stack)] [file]) seen r))))))
        (else (loop rest stack seen r))))
      (else (reverse r)))))

(def (text-files text)
  (map car (text-includes (string-split text #\newline))))

;; The files that aren't from a directory of the system. A marker has the flag 3 for those that are.
(def (local-files text)
  (let (seen (make-hash-table))
    (for-each
      (lambda (line)
        (match (marker line)
          ([file . flags]
           (unless (or (member "3" flags) (string-prefix? "<" file) (not (file-exists? file)))
             (hash-put! seen (path-normalize file) #t)))
          (else (void))))
      (string-split text #\newline))
    (list-sort string<? (hash-keys seen))))

;; Files that a header is made of, and nobody should include: bits/mathcalls.h of glibc, or _stdio.h of macOS
(def (private-file? file)
  (let (parts (string-split file #\/))
    (or (and (or (member "bits" parts) (member "asm" parts) (member "asm-generic" parts)) #t)
        (string-prefix? "_" (last parts))
        (equal? (last parts) "syslimits.h")
        (and (pair? (cdr parts)) (string-prefix? "_" (last (butlast* parts)))))))

(def (butlast* lst) (reverse (cdr (reverse lst))))

;; Is what's in a file part of the bindings? `roots` has the files of the headers, or is #t for all.
(def (own-files includes roots)
  (let (own (make-hash-table))
    (for-each
      (match <>
        ([file . includer]
         (when (or (eq? roots #t)
                   (member file roots)
                   (and includer (hash-get own includer) (part-of? file includer)))
           (hash-put! own file #t))))
      includes)
    own))

;; limits.h of GCC has an #include_next for the one of the system, through syslimits.h, and sys/errno.h is errno.h.
;; errno.h gets its names from bits/errno.h, linux/errno.h, asm/errno.h and asm-generic/errno-base.h
(def (part-of? file includer)
  (or (private-file? file)
      (equal? (path-strip-directory file) (path-strip-directory includer))
      (and (private-file? includer) (member "linux" (string-split file #\/)) #t)))

;; A header with nothing but #includes is for the ones that it includes. One of these can include another first, as those of
;; glib.h do, and then only the directory glib/ says that it's from there. That of glib.h itself can have anything.
(def (add-included! own includes)
  (let* ((roots (hash-keys own))
         (direct (filter-map (match <> ([file . includer] (and includer (hash-get own includer) file))) includes))
         (directories (filter (lambda (dir) (not (member dir (map path-directory roots))))
                              (map path-directory direct))))
    (for-each (cut hash-put! own <> #t) direct)
    ;; and their parts
    (for-each (match <>
                ([file . includer]
                 (when (and includer (hash-get own includer)
                            (or (part-of? file includer) (member (path-directory file) directories)))
                   (hash-put! own file #t))))
              includes)))

;;; the macros

;; a table of the MacroDefinitions that are there at the end, and their names in order
(def (defined-macros declarations)
  (let ((macros (make-hash-table-eq)) (definitions (filter MacroDefinition? declarations)))
    (for-each
      (lambda (d)
        (if (MacroDefinition-undefine? d)
          (hash-remove! macros (MacroDefinition-name d))
          (hash-put! macros (MacroDefinition-name d) d)))
      definitions)
    (values macros (unique (map MacroDefinition-name definitions)))))

(def (name-char? c)
  (or (char-alphabetic? c) (char-numeric? c) (memv c '(#\_ #\$))))

(def (unique names)
  (let (seen (make-hash-table-eq))
    (filter (lambda (name) (and (not (hash-get seen name)) (begin (hash-put! seen name #t) #t))) names)))

;; the words in a macro, to look them up
(def (words str)
  (let (len (string-length str))
    (let loop ((i 0) (r []))
      (cond
       ((fx= i len) (unique r))
       ((name-char? (string-ref str i))
        (let (end (let lp ((j i)) (if (and (fx< j len) (name-char? (string-ref str j))) (lp (fx1+ j)) j)))
          (loop end [(string->symbol (substring str i end)) . r])))
       (else (loop (fx1+ i) r))))))

;;; types

(def current-typedefs (make-parameter #f))

;; what a type is without its typedefs, and the names of those
(def (resolve type (names []))
  (cond
   ((NamedType? type)
    (let (to (hash-get (current-typedefs) (NamedType-name type)))
      (if to
        (let ((values base names) (resolve to [(NamedType-name type) . names]))
          (values (add-const base type) names))
        (values type names))))
   ((and (TypeofType? type) (CType? (TypeofType-of type)))
    (resolve (TypeofType-of type) names))
   (else (values type names))))

;; typedef char c; const c *: the qualifier is on the name
(def (add-const base named)
  (if (and (const? named) (not (const? base)))
    (let (new (##structure-copy base))
      (CType-qualifiers-set! new ['const (CType-qualifiers base) ...])
      new)
    base))

(def (const? type) (and (memq 'const (CType-qualifiers type)) #t))

(def (resolved type) (let ((values base _) (resolve type)) base))

;; the name of a type for a tag, without the qualifiers
(def (type-name type)
  (cond
   ((VoidType? type) "void")
   ((BoolType? type) "bool")
   ((IntegerType? type)
    (let ((kind (IntegerType-kind type)) (sign (IntegerType-sign type)))
      (string-append (cond ((eq? sign 'unsigned) "unsigned ") ((and (eq? kind 'char) (eq? sign 'signed)) "signed ") (else ""))
                     (if (eq? kind 'long-long) "long long" (symbol->string kind)))))
   ((FloatingType? type)
    (if (eq? (FloatingType-kind type) 'long-double) "long double" (symbol->string (FloatingType-kind type))))
   ((RecordType? type)
    (string-append (symbol->string (RecordType-kind type)) " "
                   (if (RecordType-tag type) (symbol->string (RecordType-tag type)) "?")))
   ((EnumType? type)
    (string-append "enum " (if (EnumType-tag type) (symbol->string (EnumType-tag type)) "?")))
   ((NamedType? type) (symbol->string (NamedType-name type)))
   ((or (PointerType? type) (ArrayType? type))
    (string-append (type-name (resolved (element-type type))) "*"))
   ((FunctionType? type) "function")
   (else "?")))

(def (element-type type)
  (if (PointerType? type) (PointerType-to type) (ArrayType-of type)))

;; Its tags have the names of the pointer itself, as in typedef void *iconv_t, then those of what it points to
(def (pointer-tags* type names)
  (let* ((to (element-type type))
         ((values base to-names) (resolve to)))
    (unique
     (append (reverse names)
             (map (lambda (name) (string->symbol (string-append (symbol->string name) "*"))) (reverse to-names))
             (if (string-index (type-name base) #\?)
               []
               [(string->symbol (string-append (type-name base) "*"))])))))

;; one of the types above for a type of C. An array and a function are pointers as a parameter.
(def (value-type type)
  (let ((values base names) (resolve type))
    (cond
     ((VoidType? base) (VoidResult))
     ((BoolType? base) (NumberType 'bool))
     ((EnumType? base) (NumberType 'enum))
     ((IntegerType? base)
      (let ((kind (IntegerType-kind base)) (sign (IntegerType-sign base)))
        (cond
         ((eq? kind 'int128) (Unsupported "__int128 isn't supported"))
         ((and (eq? kind 'char) (not sign)) (NumberType 'char))
         ((eq? sign 'unsigned) (NumberType (string->symbol (string-append "unsigned-" (symbol->string kind)))))
         ((eq? kind 'char) (NumberType 'signed-char))
         (else (NumberType kind)))))
     ((FloatingType? base)
      (cond
       ((FloatingType-complex? base) (Unsupported "complex numbers aren't supported"))
       ((memq (FloatingType-kind base) '(float double)) (NumberType (FloatingType-kind base)))
       ((memq (FloatingType-kind base) '(_Float32)) (NumberType 'float))
       ((memq (FloatingType-kind base) '(_Float64 _Float32x)) (NumberType 'double))
       (else (Unsupported (string-append (type-name base) " has no equivalent here")))))
     ((or (PointerType? base) (ArrayType? base))
      (let* ((to (element-type base)) (target (resolved to)))
        (cond
         ((and (IntegerType? target) (eq? (IntegerType-kind target) 'char) (not (IntegerType-sign target)) (const? target))
          (StringType (pointer-tags* base names)))
         (else
          (let (tags (pointer-tags* base names))
            (PointerTo (cond
                        ((or (VoidType? target)
                             (and (IntegerType? target) (eq? (IntegerType-kind target) 'char)))
                         'bytes)
                        ((or (IntegerType? target) (FloatingType? target) (PointerType? target)
                             (EnumType? target) (BoolType? target))
                         'memory)
                        (else 'object))
                       (if (null? tags) ['anonymous*] tags)))))))
     ((FunctionType? base) (PointerTo 'object ['function*]))
     ((RecordType? base)
      (Unsupported (string-append "a " (symbol->string (RecordType-kind base)) " by value isn't supported")))
     ((NamedType? base)
      (Unsupported (string-append (if (memq (NamedType-name base) '(__builtin_va_list))
                                    "a va_list"
                                    (symbol->string (NamedType-name base)))
                                  " isn't supported")))
     (else (Unsupported "this type isn't supported")))))

;;; declarations

;; names that are reserved for the C library and compiler
(def (reserved? name)
  (let (str (symbol->string name))
    (and (fx> (string-length str) 1)
         (eqv? (string-ref str 0) #\_)
         (let (c (string-ref str 1)) (or (eqv? c #\_) (char-upper-case? c))))))

(def (node-file node) (location-port (Node-start node)))

;; a Function or an Unbound
(def (function-binding name type asm)
  (let* ((parameters (map (lambda (p) (value-type (Parameter-type p))) (or (FunctionType-parameters type) [])))
         (result (value-type (FunctionType-result type)))
         (bad (find Unsupported? [result parameters ...])))
    (cond
     ((FunctionType-variadic? type)
      (Unbound name "its number of arguments varies, so it needs a wrapper with def-C-lambda"))
     (bad (Unbound name (Unsupported-reason bad)))
     (else (Function name (or asm name) parameters result)))))

(def (variable-binding name type asm)
  (let (t (value-type type))
    (cond
     ((Unsupported? t) (Unbound name (string-append "a variable: " (Unsupported-reason t))))
     (else (Variable name (or asm name) t)))))

;; calls `f` with each Enumerator in the types of a node
(def (for-each-enumerator f node)
  (def (walk type)
    (cond
     ((EnumType? type) (for-each f (or (EnumType-enumerators type) [])))
     ((RecordType? type) (for-each (lambda (m) (walk (Member-type m))) (or (RecordType-members type) [])))
     ((PointerType? type) (walk (PointerType-to type)))
     ((ArrayType? type) (walk (ArrayType-of type)))
     ((FunctionType? type)
      (walk (FunctionType-result type))
      (for-each (lambda (p) (when (Parameter-type p) (walk (Parameter-type p)))) (or (FunctionType-parameters type) [])))))
  (cond
   ((Declaration? node) (walk (Declaration-type node)))
   ((TypeDeclaration? node) (walk (TypeDeclaration-type node)))
   ((FunctionDefinition? node) (walk (FunctionDefinition-type node)))))

;;; structs

;; calls `f` with each RecordType in a type that has its members there
(def (for-each-record f type)
  (let walk ((type type))
    (cond
     ((RecordType? type)
      (when (RecordType-members type)
        (f type)
        (for-each (lambda (m) (walk (Member-type m))) (RecordType-members type))))
     ((PointerType? type) (walk (PointerType-to type)))
     ((ArrayType? type) (walk (ArrayType-of type)))
     ((FunctionType? type) (walk (FunctionType-result type))))))

(def (record-key type)
  (and (RecordType-tag type) (string->symbol (type-name type))))

;; The Structs of the declarations for which `own?` is true, by the first typedef for one, or its tag. The compiler hasn't
;; seen them yet, see accepted-structs.
(def (header-structs declarations own?)
  (let ((defined (make-hash-table-eq)) (named (make-hash-table-eq)) (seen (make-hash-table-eq)) (structs []))
    (def (node-type d)
      (cond
       ((Declaration? d) (Declaration-type d))
       ((TypeDeclaration? d) (TypeDeclaration-type d))
       (else #f)))
    (def (typedef? d) (and (Declaration? d) (memq 'typedef (Declaration-storage d))))
    (def (add! name type record)
      (let* ((pointer (PointerType [] type))
             (tags (let ((values base names) (resolve pointer)) (pointer-tags* base names))))
        (unless (or (hash-get seen record) (null? tags))
          (hash-put! seen record #t)
          (set! structs [(Struct name (type-name type) tags (record-fields record defined)) . structs]))))
    (for-each
      (lambda (d)
        (alet (type (node-type d))
          (for-each-record (lambda (r) (alet (key (record-key r)) (hash-put! defined key r))) type)
          ;; typedef struct a b;
          (when (and (typedef? d) (RecordType? type) (record-key type) (own? d) (not (reserved? (Declaration-name d))))
            (unless (hash-get named (record-key type))
              (hash-put! named (record-key type) (Declaration-name d))))))
      declarations)
    (for-each
      (lambda (d)
        (alet (type (and (own? d) (node-type d)))
          (for-each-record
           (lambda (r)
             (alet (key (record-key r))
               (let (name (hash-get named key))
                 (cond
                  (name (add! name (NamedType [] name) r))
                  ((not (reserved? (RecordType-tag r))) (add! (RecordType-tag r) r r))))))
           type)
          ;; typedef struct { ... } b;
          (when (and (typedef? d) (RecordType? type) (RecordType-members type) (not (RecordType-tag type))
                     (not (reserved? (Declaration-name d))))
            (add! (Declaration-name d) (NamedType [] (Declaration-name d)) type))))
      declarations)
    (reverse structs)))

;; The Fields of a record. The members of one without a tag are those of the outer one, as C has no other name for it.
(def (record-fields record defined)
  (let recur ((record record) (path ""))
    (append-map
     (lambda (m)
       (let* ((name (Member-name m)) (type (Member-type m)) (base (resolved type)))
         (cond
          ((not name) (if (and (RecordType? base) (RecordType-members base)) (recur base path) []))
          ((reserved? name) [])
          ((and (RecordType? type) (not (RecordType-tag type)) (RecordType-members type))
           (recur type (string-append path (symbol->string name) ".")))
          (else
           (let* ((path (string-append path (symbol->string name)))
                  (type (if (or (RecordType? base) (ArrayType? base)) (address-type type base) (value-type type))))
             (if (Unsupported? type) [] [(Field (string->symbol path) path type #f)]))))))
     (RecordType-members record))))

;; an array is a pointer to its first element, as in C
(def (address-type type base)
  (let* ((type (if (ArrayType? base) base (PointerType [] type)))
         ((values base names) (resolve type))
         (tags (pointer-tags* base names)))
    (Address (if (null? tags) '(anonymous*) tags))))

;; Only what the C compiler takes: a struct can have a member whose name is a macro too, or const ones, which can't be set
(def (accepted-structs structs accept)
  (let* ((structs (accept structs (lambda ((s : Struct) name) (string-append "typedef char " name "[sizeof(" s.type ")];"))))
         (fields (append-map (lambda (s) (map (cut cons s <>) (Struct-fields s))) structs))
         (good (accept fields (cut field-check <> <> #f)))
         (writable (accept (filter (lambda (p) (not (Address? (Field-type (cdr p))))) good) (cut field-check <> <> #t)))
         (table (lambda (pairs) (let (t (make-hash-table-eq)) (for-each (lambda (p) (hash-put! t (cdr p) #t)) pairs) t)))
         (good (table good)) (writable (table writable)))
    (map (lambda ((s : Struct))
           (Struct s.name s.type s.tags
                   (map (lambda ((f : Field)) (Field f.name f.path f.type (not (hash-get writable f))))
                        (filter (cut hash-get good <>) s.fields))))
         structs)))

(def (field-check pair name set?)
  (using ((s (car pair) :- Struct) (f (cdr pair) :- Field))
    (let (place (string-append "p->" f.path))
      (string-append
       (if (or set? (NumberType? f.type)) "void " "const void *") name "(" s.type " *p) { "
       (cond
        (set? (string-append place " = " place))
        ((NumberType? f.type) (string-append "double d = " place "; (void)d"))
        ((Address? f.type) (string-append "return (const void*)&" place))
        (else (string-append "return (const void*)" place)))
       "; }"))))

;;; constants

;; The kind of a constant expression: integer, float, string or a PointerTo. #f if it isn't one. `lookup` is for a name.
(def (constant-kind e lookup)
  (let recur ((e e))
    (cond
     ((NumericConstant? e)
      (cond
       ((exact-integer? (NumericConstant-value e))
        (and (not (member (NumericConstant-suffix e) '("i" "j" "wb" "uwb"))) 'integer))
       ((member (NumericConstant-suffix e) '("" "f" "l")) 'float)
       (else #f)))
     ((CharacterConstant? e) 'integer)
     ((StringLiteral? e) (and (memq (StringLiteral-prefix e) '(#f u8)) 'string))
     ((Parenthesized? e) (recur (Parenthesized-expression e)))
     ((Identifier? e) (lookup (Identifier-name e)))
     ;; what HUGE_VAL, INFINITY and NAN are
     ((Call? e)
      (let (f (Call-function e))
        (and (Identifier? f)
             (memq (Identifier-name f) '(__builtin_huge_val __builtin_huge_valf __builtin_inf __builtin_inff
                                         __builtin_nan __builtin_nanf))
             'float)))
     ((SizeOf? e) (and (CType? (SizeOf-argument e)) 'integer))
     ((AlignOf? e) (and (CType? (AlignOf-argument e)) 'integer))
     ((Unary? e)
      (let (kind (recur (Unary-argument e)))
        (case (Unary-operator e)
          ((+ -) (and (memq kind '(integer float)) kind))
          ((~) (and (eq? kind 'integer) kind))
          ((!) (and (memq kind '(integer float)) 'integer))
          (else #f))))
     ((Binary? e)
      (let ((a (recur (Binary-left e))) (b (recur (Binary-right e))))
        (and (memq a '(integer float)) (memq b '(integer float))
             (if (and (memq (Binary-operator e) '(+ - * /)) (or (eq? a 'float) (eq? b 'float))) 'float 'integer))))
     ((Conditional? e)
      (let ((a (recur (Conditional-test e)))
            (b (and (Conditional-consequent e) (recur (Conditional-consequent e))))
            (c (recur (Conditional-alternate e))))
        (and a (memq b '(integer float)) (memq c '(integer float))
             (if (or (eq? b 'float) (eq? c 'float)) 'float 'integer))))
     ((Cast? e)
      (let ((kind (recur (Cast-argument e))) (type (value-type (Cast-type e))))
        (cond
         ((not kind) #f)
         ((NumberType? type)
          (and (memq kind '(integer float)) (if (memq (NumberType-name type) '(float double)) 'float 'integer)))
         ((PointerTo? type) type)
         ((StringType? type) (if (eq? kind 'string) 'string (PointerTo 'bytes (StringType-tags type))))
         (else #f))))
     (else #f))))

;;; all of it

;; The Bindings of what's from `preprocess-with`: the text, the headers and `roots`, the files whose names to have. `before` are the headers that the code that uses the constants includes first.
(def (read-bindings text headers flags roots (before []))
  => Bindings
  (let* ((lines (string-split text #\newline))
         (includes (text-includes lines))
         (own (own-files includes roots))
         (declarations (TranslationUnit-declarations (parse-c text)))
         ((values macros macro-names) (defined-macros declarations))
         (typedefs (make-hash-table-eq)))
    (def (own-node? node) (hash-get own (node-file node)))
    (for-each
      (lambda (d)
        (when (and (Declaration? d) (memq 'typedef (Declaration-storage d)))
          (hash-put! typedefs (Declaration-name d) (Declaration-type d))))
      declarations)
    ;; whether one of `files` declares or defines something
    (def (content? files)
      (or (ormap (lambda (d) (and (hash-get files (node-file d)) (not (TypeDeclaration? d)) (not (MacroDefinition? d)))) declarations)
          (ormap (lambda (name)
                   (let (m (hash-get macros name))
                     (and m (hash-get files (node-file m)) (not (string-empty? (MacroDefinition-body m))))))
                 macro-names)))
    (when (list? roots)
      (for-each (lambda (root)
                  (let (files (own-files includes [root]))
                    (unless (content? files)
                      (add-included! files includes)
                      (hash-for-each (lambda (file _) (hash-put! own file #t)) files))))
                roots))
    (parameterize ((current-typedefs typedefs))
      (remove-other-types! typedefs headers flags)
      (: (collect declarations own-node? own macros macro-names (map car includes)
                  (cut expand-macros <> headers flags)
                  (cut accepted <> <> (append before headers) flags)) Bindings))))

;; Those that the C compiler doesn't agree with are types that aren't supported
(def (remove-other-types! typedefs headers flags)
  (let* ((numbers
          (filter-map
           (match <>
             ([name . type]
              (let (type (resolved type))
                (cond
                 ((or (BoolType? type) (IntegerType? type)) (cons name (c-type-name type)))
                 ((and (FloatingType? type) (not (FloatingType-complex? type)) (memq (FloatingType-kind type) '(float double)))
                  (cons name (c-type-name type)))
                 (else #f)))))
           (hash->list typedefs)))
         (right (list->hash-table-eq (accepted numbers number-type-check headers flags))))
    (for-each (match <> ([name . _] (unless (hash-key? right name) (hash-remove! typedefs name)))) numbers)))

(def (c-type-name type)
  (cond
   ((BoolType? type) "_Bool")
   ((and (IntegerType? type) (eq? (IntegerType-kind type) 'int128))
    (if (eq? (IntegerType-sign type) 'unsigned) "unsigned __int128" "__int128"))
   (else (type-name type))))

(def (collect declarations own-node? own macros macro-names files expand accept)
  (let ((known (make-hash-table-eq))      ; name -> binding, for what is in any of the files
        (enumerators (make-hash-table-eq))
        (names []) (enumerator-names []))
    (def (declare! node name binding)
      (when (and (own-node? node) (not (reserved? name)) (not (memq name names)))
        (set! names [name . names]))
      (hash-put! known name binding))
    (for-each
      (lambda (d)
        (for-each-enumerator
         (lambda (e)
           (hash-put! enumerators (Enumerator-name e) #t)
           (when (and (own-node? e) (not (reserved? (Enumerator-name e))))
             (set! enumerator-names [(Enumerator-name e) . enumerator-names])))
         d)
        (cond
         ((FunctionDefinition? d)
          ;; the linker has nothing to look for
          (let (name (FunctionDefinition-name d))
            (declare! d name (function-binding name (FunctionDefinition-type d) 'inline))))
         ((and (Declaration? d) (not (memq 'typedef (Declaration-storage d))))
          (let* ((name (Declaration-name d))
                 (type (resolved (Declaration-type d)))
                 (asm (and (Declaration-asm d) (string->symbol (Declaration-asm d))))
                 (old (hash-get known name)))
            (cond
             ;; the first one says enough, and a name for the linker can only be in one of them
             ((and old (not asm)) (declare! d name old))
             ((FunctionType? type) (declare! d name (function-binding name type asm)))
             (else (declare! d name (variable-binding name (Declaration-type d) asm))))))))
      declarations)
    ;; #define
    (let ((kinds (make-hash-table-eq)) (typedefs (current-typedefs)))
      (def (lookup name)
        (cond
         ((hash-get enumerators name) 'integer)
         ((hash-get kinds name) => (lambda (kind) (and (not (eq? kind 'none)) kind)))
         ((hash-get macros name)
          => (lambda (macro)
               ;; a macro that is in itself isn't one there
               (hash-put! kinds name 'none)
               (let (kind (macro-kind macro))
                 (when kind (hash-put! kinds name kind))
                 kind)))
         (else #f)))
      (def (macro-kind macro)
        (and (not (MacroDefinition-parameters? macro))
             (not (string-empty? (MacroDefinition-body macro)))
             (text-kind (MacroDefinition-body macro))))
      (def (text-kind text)
        (let (e (with-catch (lambda (_) #f)
                  (lambda () (parse-c-expression text typedefs: (filter (cut hash-key? typedefs <>) (words text))))))
          (and e (constant-kind e lookup))))
      ;; A macro can use one with parameters, as in #define FLAG BIT(3), so this is for its `text` when the preprocessor has
      ;; replaced it all: a Constant, or an Unbound
      (def (expanded name text)
        (cond
         ((and text (text-kind text)) => (cut Constant name <>))
         (else (Unbound name (if text (not-constant-reason text declared?) "it's a macro that isn't a constant")))))
      (def (declared? name)
        (or (hash-key? known name) (hash-key? enumerators name) (hash-key? macros name) (hash-key? typedefs name)))
      (let loop ((rest macro-names) (constants []) (aliases []) (unbound []) (others []))
        (match rest
          ([name . rest]
           (let (macro (hash-get macros name))
             (cond
              ((or (not macro) (reserved? name) (not (hash-get own (node-file macro)))
                   (hash-get enumerators name) (hash-get known name)
                   (string-empty? (MacroDefinition-body macro)))
               (loop rest constants aliases unbound others))
              ((lookup name)
               => (lambda (kind) (loop rest [(Constant name kind) . constants] aliases unbound others)))
              ((MacroDefinition-parameters? macro)
               (loop rest constants aliases
                     [(Unbound name "it's a macro with parameters, so it needs a wrapper with def-C-lambda") . unbound] others))
              ((let (to (string->symbol (MacroDefinition-body macro)))
                 (and (hash-get known to) (memq to names) to))
               => (lambda (to) (loop rest constants [(cons name to) . aliases] unbound others)))
              ((hash-get known (string->symbol (MacroDefinition-body macro)))
               => (lambda (binding)
                    ;; in a header that isn't part of the bindings: C can call it by this name
                    (cond
                     ((Function? binding)
                      (using (binding :- Function)
                        (hash-put! known name (Function name binding.symbol binding.parameters binding.result)))
                      (set! names [name . names])
                      (loop rest constants aliases unbound others))
                     (else (loop rest constants aliases [(Unbound name "it's another name for something else") . unbound] others)))))
              (else
               (loop rest constants aliases unbound [name . others])))))
          (else
           (let* ((others (reverse others))
                  (others (if (null? others) [] (map expanded others (expand others))))
                  (constants (append (map (cut Constant <> 'integer) (unique (reverse enumerator-names)))
                                     (reverse constants)
                                     (filter Constant? others)))
                  ;; one name that the C compiler doesn't take would be an error in the whole module
                  (names (reverse names))
                  (bound (filter (lambda (name) (not (Unbound? (hash-ref known name)))) names))
                  (good (append (accept bound name-check) (map Constant-name (accept constants constant-check))))
                  (good? (let (table (list->hash-table-eq (map (cut cons <> #t) good))) (cut hash-key? table <>)))
                  (bindings (map (cut hash-ref known <>) (filter good? bound)))
                  (structs (accepted-structs (header-structs declarations own-node?) accept))
                  (rejected (filter (lambda (name) (not (good? name))) (append bound (map Constant-name constants))))
                  (unbound (append (filter Unbound? (map (cut hash-ref known <>) names))
                                   (reverse unbound)
                                   (filter Unbound? others)
                                   (map (cut Unbound <> "the C compiler doesn't take it as a value") rejected))))
             (when (and (null? names) (null? constants) (null? aliases) (null? unbound) (null? structs))
               (error "C: the header has no names of its own. With include: you can have those of a header that it includes"))
             (Bindings files
                       (filter Function? bindings)
                       (filter Variable? bindings)
                       (filter (lambda (c) (good? (Constant-name c))) constants)
                       (reverse aliases)
                       structs
                       unbound))))))))

;; what to say about a macro. Most often it isn't a value at all, but it can also need another header, as in C
(def (not-constant-reason text declared?)
  (let (missing
        (if (or (string-contains text "->") (string-index text #\.)
                (ormap (cut memq <> '(struct union enum)) (words text)))
          []                              ; the names of members and tags
          (filter (lambda (name)
                    (let (str (symbol->string name))
                      (not (or (char-numeric? (string-ref str 0)) (string-prefix? "__" str)
                               (memq name c-words) (declared? name)))))
                  (words (without-quoted text)))))
    (if (null? missing)
      "it's a macro that isn't a constant"
      (string-append "it needs " (string-join (map symbol->string missing) ", ")
                     ", which no header here declares. Put the one that does before this one"))))

(def c-words
  '(auto break case char const continue default do double else extern float for goto if inline int long register restrict
    return short signed sizeof static switch typedef unsigned void volatile while _Bool _Complex _Alignof))

;; `text` without its strings and characters
(def (without-quoted text)
  (let loop ((rest (string->list text)) (open #f) (r []))
    (match rest
      ([] (list->string (reverse r)))
      ([#\\ _ . rest] (loop rest open r))
      ([c . rest]
       (cond
        (open (loop rest (if (eqv? c open) #f open) r))
        ((memv c '(#\" #\')) (loop rest c [#\space . r]))
        (else (loop rest #f [c . r])))))))

;; The Bindings with only `names`, and what an alias in them is for
(def (only-bindings (bindings : Bindings) names)
  => Bindings
  (let* ((targets (filter-map (lambda (name) (cond ((assq name bindings.aliases) => cdr) (else #f))) names))
         (wanted (list->hash-table-eq (map (cut cons <> #t) (append targets names))))
         (only (lambda (name-of lst) (filter (lambda (b) (hash-key? wanted (name-of b))) lst)))
         (result (Bindings bindings.files
                           (only Function-name bindings.functions)
                           (only Variable-name bindings.variables)
                           (only Constant-name bindings.constants)
                           (only car bindings.aliases)
                           (only Struct-name bindings.structs)
                           (only Unbound-name bindings.unbound)))
         (found (using (result :- Bindings)
                  (append (map Function-name result.functions) (map Variable-name result.variables)
                          (map Constant-name result.constants) (map car result.aliases) (map Struct-name result.structs)
                          (map Unbound-name result.unbound)))))
    (for-each (lambda (name)
                (unless (memq name found)
                  (error (string-append "C: the header doesn't have " (symbol->string name)
                                        ". It could be in one that it includes, and then include: helps"))))
              names)
    result))

;;; the options

;; for the shell that runs the C compiler for gsc
(def (shell-quote str)
  (if (and (not (string-empty? str))
           (andmap (lambda (c) (or (char-alphabetic? c) (char-numeric? c) (memv c '(#\- #\_ #\. #\/ #\, #\= #\+ #\: #\@ #\%))))
                   (string->list str)))
    str
    (string-append "'" (string-join (string-split str #\') "'\\''") "'")))

;; What says that a library has changed: its file, size and time, as a new one can have more of the names
(def (library-stamps link)
  (let (dirs (filter-map (lambda (s) (and (string-prefix? "-L" s) (substring s 2 (string-length s)))) link))
    (def (library-file name)
      (or (ormap (lambda (dir)
                   (ormap (lambda (extension)
                            (let (file (path-expand (string-append "lib" name extension) dir))
                              (and (file-exists? file) file)))
                          '(".so" ".dylib" ".a")))
                 dirs)
          (ormap (lambda (extension)
                   (let ((values text _) (run-cc [(string-append "-print-file-name=lib" name extension)] ""))
                     (let (file (car (string-split text #\newline))) (and (string-index file #\/) (file-exists? file) file))))
                 '(".so" ".a"))))
    (def (stamp s)
      (let (file (cond ((string-prefix? "-l" s) (library-file (substring s 2 (string-length s))))
                       ((string-prefix? "-" s) #f)
                       (else (and (file-exists? s) s))))
        (and file
             (let (info (file-info file))
               [file (file-info-size info) (time->seconds (file-info-last-modification-time info))]))))
    ;; the libraries of macOS aren't files, and only change with the system
    (let (stamps (filter-map stamp link))
      (if (file-exists? "/usr/bin/sw_vers") [(run-process ["/usr/bin/sw_vers"]) . stamps] stamps))))

;;; the linker
;;;
;;; A header can declare what the library doesn't have, and then a module that uses it doesn't load. So
;;; a small program that has them all is linked, to see what is missing.

;; the names of the functions and variables that aren't in the libraries
(def (missing-names (bindings : Bindings) headers flags link)
  (let (symbols (append (map (lambda (f) (cons (Function-name f) (Function-symbol f))) bindings.functions)
                        (map (lambda (v) (cons (Variable-name v) (Variable-symbol v))) bindings.variables)))
    (call-with-temporary-directory
     (lambda (dir)
       (let (program (path-expand "names" dir))
         (def (link-program symbols before main (options []))
           (run-cc ["-x" "c" flags ... "-" "-o" program "-x" "none" options ... link ...]
                   (string-append
                    (include-lines headers) before
                    (string-append*
                     (map (lambda (p i) (string-append (name-check (car p) (string-append "gerbil_name_" (number->string i))) "\n"))
                          symbols (iota (length symbols))))
                    "int main(void) {\n" main "return 0; }\n")))
         (let loop ((symbols (filter (lambda (p) (not (eq? (cdr p) 'inline))) symbols)))
           (if (null? symbols)
             []
             (let ((values text status) (link-program symbols "" ""))
               (if (eqv? status 0)
                 (if (runs? program) [] (absent-names program link-program symbols))
                 (let* ((undefined (undefined-symbols text))
                        (missing? (lambda (p) (hash-get undefined (symbol->string (cdr p)))))
                        (names (map car (filter missing? symbols))))
                   (when (null? names)
                     (error (string-append "C: the names of the header can't be linked: " (error-lines text)) headers link))
                   ;; the rest can still be missing when it runs
                   (append names (loop (filter (lambda (p) (not (missing? p))) symbols)))))))))))))

;; The linker can have a newer version of a library than the system, as with an SDK of macOS, and then nothing with a name that's
;; only in that one starts. When the names are weak, it starts and they are 0.
(def (absent-names program link-program symbols)
  (let ((values _ status)
        (link-program
         symbols
         (string-append* "#include <stdio.h>\n"
           ;; for gcc it's the name for the linker, and for clang the one in C
           (map (lambda (p) (string-append "#pragma weak " (symbol->string (car p)) "\n"
                                           (if (eq? (car p) (cdr p)) "" (string-append "#pragma weak " (symbol->string (cdr p)) "\n"))))
                symbols))
         (string-append*
          (map (lambda (p i)
                 (string-append "if (!gerbil_name_" (number->string i) "()) puts(\"" (symbol->string (car p)) "\");\n"))
               symbols (iota (length symbols))))
         ;; gcc of Ubuntu has --as-needed, and leaves out a library when only weak names are from it
         (if (darwin?) [] ["-Wl,--no-as-needed"])))
    ;; if it still doesn't start, the error of the module says why
    (if (and (eqv? status 0) (runs? program))
      (filter-map (lambda (line) (and (not (string-empty? line)) (string->symbol line)))
                  (string-split (run-process [program]) #\newline))
      [])))

(def (runs? program)
  (let (status #f)
    (run-process [program] check-status: (lambda (exit-status _) (set! status exit-status)) stderr-redirection: #t)
    (eqv? status 0)))

(def (darwin?)
  (and (string-contains (object->string (system-type)) "darwin") #t))

(def (undefined-symbols text)
  (let (table (make-hash-table))
    (def (add! str) (hash-put! table str #t))
    ;; what is between `start` and one of the characters of `ends`
    (def (after line start ends)
      (let (i (string-contains line start))
        (when i
          (let* ((from (fx+ i (string-length start)))
                 (to (let loop ((j from))
                       (if (or (fx= j (string-length line)) (memv (string-ref line j) ends)) j (loop (fx1+ j))))))
            (add! (substring line from to))))))
    (for-each
      (lambda (line)
        (after line "undefined reference to `" '(#\'))    ; GNU ld
        (after line "undefined symbol: " '(#\space))        ; lld, mold
        (when (string-contains line "referenced from:")      ; macOS
          (after line "\"_" '(#\"))))
      (string-split text #\newline))
    table))

(def (call-with-temporary-directory proc)
  (let (dir (create-temporary-directory
             (path-expand "gerbil-c-" (path-expand (getenv "TMPDIR" "/tmp")))))
    (unwind-protect
      (proc dir)
      (delete-file-or-directory dir #t))))
