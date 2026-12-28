;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; the grammar of C, from tokens to the structs of ast.ss
;;;
;;; The numbers are the sections of C23 (ISO/IEC 9899:2024). It also has what the headers and programs for
;;; GCC and Clang use: typeof, statement expressions, ranges in a case, a ?: b, computed goto, and
;;; the functions of before C89 with the types after the parentheses.
;;;
;;; This only knows what is a typedef. It accepts programs that a C compiler doesn't, such as `1 = a`.
(import :std/text/parsec
        ./ast
        ./lexical
        ./syntax)
(export #t)

(def (concatenate lists)
  (foldr append [] lists))

(def (table words)
  (list->hash-table-eq (map (match <> ([word . value] (cons word value)) (word (cons word word))) words)))

;; other ways to write a keyword have the value of the first one
(def storage-words
  (table '(typedef extern static auto register inline (__inline . inline) (__inline__ . inline) constexpr
           _Thread_local (thread_local . _Thread_local) (__thread . _Thread_local) _Noreturn)))

(def qualifier-words
  (table '(const (__const . const) (__const__ . const) volatile (__volatile . volatile) (__volatile__ . volatile)
           restrict (__restrict . restrict) (__restrict__ . restrict) _Atomic
           ;; Clang on macOS
           (_Nonnull . #f) (_Nullable . #f) (_Null_unspecified . #f) (__unused . #f))))

(def basic-words
  (table '(void char short int long float double signed (__signed . signed) (__signed__ . signed) unsigned
           (_Bool . bool) bool (_Complex . complex) (__complex . complex) (__complex__ . complex)
           (__int128 . int128) (__int128_t . int128) (__uint128_t . uint128) __float128 _Float16 _Float32 _Float64 _Float128 _Float32x _Float64x
           __ibm128 __bf16 _Decimal32 _Decimal64 _Decimal128 __auto_type)))

(def other-type-words
  (table '(struct union enum typeof __typeof __typeof__ typeof_unqual _Alignas alignas)))

(def statement-words
  (table '(if else switch case default while do for goto continue break return sizeof)))

;; can a declaration or the name of a type start with this token?
(def (type-start? (tok : Token) scope)
  => :boolean
  (and (eq? tok.type 'name)
       (or (hash-key? basic-words tok.value)
           (hash-key? qualifier-words tok.value)
           (hash-key? storage-words tok.value)
           (hash-key? other-type-words tok.value)
           (typedef-name? tok.value scope))))

(def (identifier-token? (tok : Token))
  => :boolean
  (and (eq? tok.type 'name)
       (not (hash-key? statement-words tok.value))))

(def-parsec <IdentifierToken>
  (.label (.satisfy identifier-token?) "a name"))

(def-parsec <Identifier>
  tok <- <IdentifierToken>
  (.return (token-node tok Identifier (Token-value tok))))

;;; 6.5 Expressions

;; the operators with a left and a right side, and how tight they are
(def binary-operators
  (list->hash-table-eq
   (map (match <> ([name . level] (cons (string->symbol name) level)))
        '(("*" . 10) ("/" . 10) ("%" . 10) ("+" . 9) ("-" . 9) ("<<" . 8) (">>" . 8)
          ("<" . 7) (">" . 7) ("<=" . 7) (">=" . 7) ("==" . 6) ("!=" . 6)
          ("&" . 5) ("^" . 4) ("|" . 3) ("&&" . 2) ("||" . 1)))))

(def assignment-operators
  (list->hash-table-eq
   (map (lambda (name) (cons (string->symbol name) #t))
        '("=" "*=" "/=" "%=" "+=" "-=" "<<=" ">>=" "&=" "^=" "|="))))

(def-parsec-bnf
  <Expression> ::=
    start <- <here>
    es <- (.sep-by1 <AssignmentExpression> ($ ","))
    (if (null? (cdr es))
      (.return (car es))
      (node start Comma es))

  ;; 6.5.17. What is on the left is parsed as a conditional expression.
  <AssignmentExpression> ::=
    start <- <here>
    left <- <ConditionalExpression>
    tok <- (.peek-token)
    (if (hash-key? assignment-operators (Token-value tok))
      (do-parsec
        (.any-token)
        value <- <AssignmentExpression>
        (node start Assignment (Token-value tok) left value))
      (.return left))

  <ConditionalExpression> ::=
    start <- <here>
    test <- (binary 1)
    (.or (do-parsec
           ($ "?")
           consequent <- (.or (.>> (.look-ahead ($ ":")) (.return #f)) <Expression>)
           ($ ":")
           alternate <- <ConditionalExpression>
           (node start Conditional test consequent alternate))
         (.return test))

  <ConstantExpression> ::= <ConditionalExpression>

  ;; 6.5.6 to 6.5.15: operators that are at least as tight as `level`
  (binary level) ::=
    start <- <here>
    left <- <CastExpression>
    (binary-rest start left level)

  (binary-rest start left level) ::=
    tok <- (.peek-token)
    (let (this (hash-get binary-operators (Token-value tok)))
      (if (and this (fx>= this level))
        (do-parsec
          (.any-token)
          right <- (binary (fx1+ this))
          e <- (node start Binary (Token-value tok) left right)
          (binary-rest start e level))
        (.return left)))

  ;; is this a ( with a type after it?
  <TypeInParentheses?> ::=
    tok <- (.peek-token)
    (if (at? tok "(")
      (do-parsec
        next <- <second-token>
        scope <- (.user)
        (.return (type-start? next scope)))
      (.return #f))

  <CastExpression> ::=
    start <- <here>
    type? <- <TypeInParentheses?>
    (if type?
      (do-parsec
        type <- (parens <TypeName>)
        next <- (.peek-token)
        (if (at? next "{")
          (do-parsec
            value <- <InitializerList>
            e <- (node start CompoundLiteral type value)
            (postfix start e))
          (do-parsec
            e <- <CastExpression>
            (node start Cast type e))))
      <UnaryExpression>)

  <UnaryExpression> ::=
    tok <- (.peek-token)
    (let (start (Token-start tok))
      (cond
       ((at? tok "++" "--")
        (do-parsec
          (.any-token)
          e <- <UnaryExpression>
          (node start Unary (Token-value tok) e)))
       ((at? tok "&" "*" "+" "-" "~" "!" "&&" "__real__" "__imag__")
        (do-parsec
          (.any-token)
          e <- <CastExpression>
          (node start Unary (Token-value tok) e)))
       ((at? tok "sizeof")
        (.>> (.any-token) (size-or-alignment start make-SizeOf)))
       ((at? tok "_Alignof" "alignof" "__alignof__" "__alignof")
        (.>> (.any-token) (size-or-alignment start make-AlignOf)))
       (else
        (do-parsec
          e <- <PrimaryExpression>
          (postfix start e)))))

  (size-or-alignment start make) ::=
    type? <- <TypeInParentheses?>
    inner <- <here>
    argument <- (if type?
                  (do-parsec
                    type <- (parens <TypeName>)
                    next <- (.peek-token)
                    (if (at? next "{")
                      (do-parsec
                        value <- <InitializerList>
                        e <- (node inner CompoundLiteral type value)
                        (postfix inner e))
                      (.return type)))
                  <UnaryExpression>)
    (node start make argument)

  ;; 6.5.3 Postfix operators
  (postfix start e) ::=
    tok <- (.peek-token)
    (cond
     ((at? tok "[")
      (do-parsec
        (.any-token)
        index <- <Expression>
        ($ "]")
        e <- (node start Subscript e index)
        (postfix start e)))
     ((at? tok "(")
      (do-parsec
        arguments <- (parens (.sep-by <AssignmentExpression> ($ ",")))
        e <- (node start Call e arguments)
        (postfix start e)))
     ((at? tok "." "->")
      (do-parsec
        (.any-token)
        name <- <IdentifierToken>
        e <- (node start MemberAccess e (Token-value name) (at? tok "->"))
        (postfix start e)))
     ((at? tok "++" "--")
      (do-parsec
        (.any-token)
        e <- (node start Postfix (Token-value tok) e)
        (postfix start e)))
     (else
      (.return e)))

  ;; 6.5.2
  <PrimaryExpression> ::=
    tok <- (.peek-token)
    (let (start (Token-start tok))
      (case (Token-type tok)
        ((number)
         (.>> (.any-token)
              (.return (token-node tok NumericConstant (Token-value tok) (Token-extra tok) (Token-raw tok)))))
        ((character)
         (.>> (.any-token)
              (.return (token-node tok CharacterConstant (Token-value tok) (Token-extra tok) (Token-raw tok)))))
        ((string)
         <StringLiteral>)
        ((name)
         (case (Token-value tok)
           ((_Generic) <GenericSelection>)
           ((__builtin_va_arg)
            (do-parsec
              (.any-token)
              ($ "(")
              e <- <AssignmentExpression>
              ($ ",")
              type <- <TypeName>
              ($ ")")
              (node start VaArg e type)))
           ((__builtin_offsetof)
            (do-parsec
              (.any-token)
              ($ "(")
              type <- <TypeName>
              ($ ",")
              first <- <Identifier>
              rest <- (.many (.or (.>> ($ ".") <Identifier>)
                                  (.between ($ "[") ($ "]") <Expression>)))
              ($ ")")
              (node start OffsetOf type [first . rest])))
           ((__builtin_types_compatible_p)
            (do-parsec
              (.any-token)
              ($ "(")
              a <- <TypeName>
              ($ ",")
              b <- <TypeName>
              ($ ")")
              (node start TypesCompatible a b)))
           (else
            (.label <Identifier> "an expression"))))
        (else
         (if (at? tok "(")
           (do-parsec
             (.any-token)
             next <- (.peek-token)
             (if (at? next "{")
               (do-parsec
                 block <- <CompoundStatement>
                 ($ ")")
                 (node start StatementExpression block))
               (do-parsec
                 e <- <Expression>
                 ($ ")")
                 (node start Parenthesized e))))
           (expected "an expression")))))

  <StringLiteral> ::=
    start <- <here>
    toks <- (.many1 (.label (.satisfy (lambda (tok) (eq? (Token-type tok) 'string))) "a string"))
    (let* ((prefix (ormap Token-extra toks))
           (value (join-strings toks prefix)))
      (node start StringLiteral value prefix))

  <GenericSelection> ::=
    start <- <here>
    (.any-token)
    ($ "(")
    control <- <AssignmentExpression>
    associations <- (.many1 (.>> ($ ",") <GenericAssociation>))
    ($ ")")
    (node start GenericSelection control associations)

  <GenericAssociation> ::=
    type <- (.or (.>> ($ "default") (.return #f)) <TypeName>)
    ($ ":")
    e <- <AssignmentExpression>
    (.return (cons type e)))

;; Literals next to each other are one, and have the prefix that one of them has
(def (join-strings toks prefix)
  (if (memq prefix '(#f u8))
    (list->u8vector (concatenate (map Token-value toks)))
    (concatenate
      (map (lambda (tok)
             (if (memq (Token-extra tok) '(#f u8))
               (map char->integer (string->list (utf8->string (list->u8vector (Token-value tok)))))
               (Token-value tok)))
           toks))))

;;; 6.7 Declarations

;; The Attributes that are right before this token. The lexer has their text; here it's parsed. One that isn't asked for is
;; in no node, and that's an error for :c/compiler.
(def-parsec-bnf
  <Attributes> ::=
    tok <- (.peek-token)
    (attributes (Token-attributes tok))

  ;; without those in [[ ]], which are for something else where this is used
  <GNUAttributes> ::=
    tok <- (.peek-token)
    (attributes (filter (lambda (found) (not (Found-standard? found))) (Token-attributes tok)))

  (attributes found) ::=
    (match found
      ([] (.return []))
      ([this . rest]
       (if (memq (Found-name this) '(packed aligned))
         (do-parsec
           argument <- (if (Found-arguments this) (within (Found-arguments this) <AttributeArgument>) (.return #f))
           a <- (node (Found-start this) Attribute (Found-name this) argument)
           rest <- (attributes rest)
           (.return [a . rest]))
         (attributes rest))))

  <AttributeArgument> ::=
    tok <- (.peek-token)
    (if (at? tok ")") (.return #f) <ConstantExpression>)

  (within input p) ::=
    rest <- (.input)
    (.input-set! input)
    x <- p
    (.input-set! rest)
    (.return x))

;; What the specifiers of a declaration say: a list for `storage`, the type, and the attributes that are for all of its names
(defstruct Specifiers (storage type attributes) final: #t)

(def-parsec-bnf
  <Specifiers> ::=
    (.>>= <Attributes> (cut specifiers [] [] [] #f <>))

  ;; the rest, after a word
  (more-specifiers storage qualifiers words type attributes) ::=
    more <- <GNUAttributes>
    (specifiers storage qualifiers words type (append attributes more))

  ;; `words` are the names of basic types, and `type` is another type
  (specifiers storage qualifiers words type attributes) ::=
    tok <- (.peek-token)
    scope <- (.user)
    (let ((value (Token-value tok))
          (type? (or type (pair? words))))
      (cond
       ((not (eq? (Token-type tok) 'name))
        (finish-specifiers storage qualifiers words type attributes))
       ((hash-get storage-words value)
        => (lambda (word)
             (.>> (.any-token) (more-specifiers [word . storage] qualifiers words type attributes))))
       ((hash-key? qualifier-words value)
        (let (word (hash-ref qualifier-words value))
          (do-parsec
            next <- <second-token>
            (if (and (eq? word '_Atomic) (at? next "("))
              (do-parsec
                (.any-token)
                type <- (parens <TypeName>)
                (more-specifiers storage [word . qualifiers] words type attributes))
              (.>> (.any-token)
                   (more-specifiers storage (if word [word . qualifiers] qualifiers) words type attributes))))))
       ((memq value '(_Alignas alignas))
        (do-parsec
          (.any-token)
          type? <- <TypeInParentheses?>
          argument <- (parens (if type? <TypeName> <ConstantExpression>))
          a <- (node (Token-start tok) Attribute '_Alignas argument)
          (more-specifiers storage qualifiers words type [a . attributes])))
       ;; before C23, bool can be the name in a typedef
       ((and (hash-key? basic-words value) (not (and (eq? value 'bool) type?)))
        (.>> (.any-token)
             (more-specifiers storage qualifiers [(hash-ref basic-words value) . words] type attributes)))
       (type?
        (finish-specifiers storage qualifiers words type attributes))
       ((memq value '(struct union))
        (do-parsec
          type <- <RecordSpecifier>
          ;; what is after the } is for the type, which has it
          ((if (RecordType-members type) specifiers more-specifiers) storage qualifiers words type attributes)))
       ((eq? value 'enum)
        (do-parsec
          type <- <EnumSpecifier>
          ((if (EnumType-enumerators type) specifiers more-specifiers) storage qualifiers words type attributes)))
       ((memq value '(typeof __typeof __typeof__ typeof_unqual))
        (do-parsec
          (.any-token)
          type? <- <TypeInParentheses?>
          of <- (parens (if type? <TypeName> <Expression>))
          (more-specifiers storage qualifiers words (make-TypeofType [] of) attributes)))
       ((typedef-name? value scope)
        (.>> (.any-token)
             (more-specifiers storage qualifiers words (make-NamedType [] value) attributes)))
       (else
        (finish-specifiers storage qualifiers words type attributes))))

  (finish-specifiers storage qualifiers words type attributes) ::=
    (let (type (or type
                   (if (null? words)
                     (and (memq 'auto storage) (make-AutoType []))
                     (basic-type words))))
      (if type
        (.return (make-Specifiers (reverse storage) (add-qualifiers type qualifiers) attributes))
        (expected "a type"))))

(def (add-qualifiers (type : CType) (qualifiers : List))
  (if (null? qualifiers)
    type
    (let (new (struct-copy type))
      (using (new :- CType)
        (set! new.qualifiers (append qualifiers type.qualifiers)))
      new)))

(def (struct-copy obj)
  (##structure-copy obj))

;; 6.7.3.1: the words can be in any order. #f if they don't go together
(def (basic-type (words : List))
  (let* ((longs (length (filter (cut eq? <> 'long) words)))
         (sign (cond ((memq 'unsigned words) 'unsigned) ((memq 'signed words) 'signed) (else #f)))
         (complex? (and (memq 'complex words) #t))
         (kind (find (lambda (word) (not (memq word '(long unsigned signed complex int)))) words)))
    (def (integer kind) (make-IntegerType [] kind (or sign 'signed)))
    (case kind
      ((#f)
       (cond
        ((and complex? (fx= (length words) 1)) (make-FloatingType [] 'double #t))
        ((fx= longs 0) (integer 'int))
        ((fx= longs 1) (integer 'long))
        ((fx= longs 2) (integer 'long-long))
        (else #f)))
      ((char)   (make-IntegerType [] 'char sign))
      ((short)  (integer 'short))
      ((int128) (integer 'int128))
      ((uint128) (make-IntegerType [] 'int128 'unsigned))
      ((void)   (make-VoidType []))
      ((bool)   (make-BoolType []))
      ((__auto_type) (make-AutoType []))
      ((double) (make-FloatingType [] (if (fx= longs 0) 'double 'long-double) complex?))
      (else     (make-FloatingType [] kind complex?)))))

(def-parsec-bnf
  ;; 6.7.3.2
  <RecordSpecifier> ::=
    kind <- (.any-token)
    before <- <Attributes>
    tag <- (.option #f <IdentifierToken>)
    next <- (.peek-token)
    (cond
     ((at? next "{")
      (do-parsec
        (.any-token)
        members <- <Members>
        end <- (.peek-token)
        ($ "}")
        after <- <GNUAttributes>
        (.return (make-RecordType [] (Token-value kind) (and tag (Token-value tag)) members
                                  (append before after
                                          (if (Token-pack end)
                                            [(token-node end Attribute 'pack (Token-pack end))]
                                            []))))))
     (tag
      (.return (make-RecordType [] (Token-value kind) (Token-value tag) #f before)))
     (else
      (expected "a name or `{`")))

  <Members> ::=
    groups <- (.many (.>> (.not ($ "}")) <MemberDeclaration>))
    (.return (concatenate groups))

  <MemberDeclaration> ::=
    tok <- (.peek-token)
    (cond
     ((at? tok ";") (.>> (.any-token) (.return [])))
     ((at? tok "_Static_assert" "static_assert") (.>> <StaticAssertion> (.return [])))
     (else
      (do-parsec
        start <- <here>
        specifiers <- <Specifiers>
        (let (type (Specifiers-type specifiers))
          (.or (do-parsec
                 ($ ";")
                 ;; struct { ... }; in a record has its members in that one
                 member <- (node start Member #f type #f [])
                 (.return (if (or (RecordType? type) (NamedType? type)) [member] [])))
               (do-parsec
                 members <- (.sep-by1 (member type (Specifiers-attributes specifiers)) ($ ","))
                 ($ ";")
                 (.return members)))))))

  (member type attributes) ::=
    start <- <here>
    tok <- (.peek-token)
    declared <- (if (at? tok ":")
                  (.return (cons #f values))
                  (declarator #f))
    (let (type ((cdr declared) type))
      (do-parsec
        before <- (attributes-after type)
        bits <- (.option #f (.>> ($ ":") <ConstantExpression>))
        after <- (if bits <GNUAttributes> (.return []))
        (node start Member (car declared) type bits (append before after attributes))))

  ;; those after a declarator. In [[ ]], what is after [] or () is for the type, and what is after the name is for that
  (attributes-after type) ::=
    (if (or (ArrayType? type) (FunctionType? type)) <GNUAttributes> <Attributes>)

  ;; 6.7.3.3
  <EnumSpecifier> ::=
    ($ "enum")
    before <- <Attributes>
    tag <- (.option #f <IdentifierToken>)
    (.optional (.>> ($ ":") <Specifiers>))
    enumerators <- (.option #f (.between ($ "{") ($ "}") <Enumerators>))
    after <- (if enumerators <GNUAttributes> (.return []))
    (if (or tag enumerators)
      (.return (make-EnumType [] (and tag (Token-value tag)) enumerators (append before after)))
      (expected "a name or `{`"))

  <Enumerators> ::= (.sep-end-by <Enumerator> ($ ","))

  <Enumerator> ::=
    start <- <here>
    name <- <IdentifierToken>
    value <- (.option #f (.>> ($ "=") <ConstantExpression>))
    (declare-name (Token-value name) #f)
    (node start Enumerator (Token-value name) value))

;;; 6.7.7 Declarators
;;;
;;; The value is a pair of the name, or #f, and a procedure from the type of the specifiers to the one of the name.

(def-parsec-bnf
  ;; Without a name if `abstract?`: that's for a parameter and the name of a type
  (declarator abstract?) ::=
    tok <- (.peek-token)
    (if (at? tok "*" "^")
      (do-parsec
        (.any-token)
        qualifiers <- <Qualifiers>
        inner <- (declarator abstract?)
        (.return
         (cons (car inner)
               (lambda (type) ((cdr inner) (make-PointerType qualifiers type))))))
      (do-parsec
        inner <- (direct-declarator abstract?)
        suffixes <- (.many <DeclaratorSuffix>)
        (.return
         (cons (car inner)
               (lambda (type) ((cdr inner) (foldr (lambda (suffix type) (suffix type)) type suffixes)))))))

  <Qualifiers> ::=
    toks <- (.many (.satisfy (lambda (tok) (hash-key? qualifier-words (Token-value tok)))))
    (.return (filter-map (lambda (tok) (hash-ref qualifier-words (Token-value tok))) toks))

  (direct-declarator abstract?) ::=
    tok <- (.peek-token)
    (cond
     ((identifier-token? tok)
      (.>> (.any-token) (.return (cons (Token-value tok) values))))
     ((at? tok "(")
      (do-parsec
        next <- <second-token>
        scope <- (.user)
        ;; “(” can also start the parameters of a function without a name. 6.7.7.4: a name in parentheses that can
        ;; be a typedef is a typedef
        (if (and abstract? (or (at? next ")") (type-start? next scope)))
          (.return (cons #f values))
          (parens (declarator abstract?)))))
     (abstract?
      (.return (cons #f values)))
     (else
      (expected "a name")))

  <DeclaratorSuffix> ::=
    (.or <ArraySuffix> <FunctionSuffix>)

  <ArraySuffix> ::=
    ($ "[")
    (.skip-many (.satisfy (lambda (tok) (or (at? tok "static") (hash-key? qualifier-words (Token-value tok))))))
    tok <- (.peek-token)
    size <- (cond
             ((at? tok "]") (.return #f))
             ((at? tok "*")
              (do-parsec
                next <- <second-token>
                (if (at? next "]")
                  (.>> (.any-token) (.return '*))
                  <AssignmentExpression>)))
             (else <AssignmentExpression>))
    ($ "]")
    (.return (lambda (type) (make-ArrayType [] type size)))

  ;; The names of parameters are only known in there, and again in the body
  <FunctionSuffix> ::=
    ($ "(")
    parameters <- (in-scope <Parameters>)
    ($ ")")
    (with ([parameters . variadic?] parameters)
      (.return (lambda (type) (make-FunctionType [] type parameters variadic?))))

  ;; the parameters, and whether there's a `...`
  <Parameters> ::=
    tok <- (.peek-token)
    scope <- (.user)
    (cond
     ((at? tok ")")
      (.return (cons #f #f)))
     ((and (identifier-token? tok) (not (type-start? tok scope)))
      ;; f(a, b) int a; char *b; { ... }
      (do-parsec
        names <- (.sep-by1 <IdentifierToken> ($ ","))
        (.return (cons (map (lambda (tok) (token-node tok Parameter (Token-value tok) #f)) names) #f))))
     (else
      (parameters [])))

  (parameters acc) ::=
    (.or (.>> ($ "...") (.return (cons (reverse acc) #t)))
         (do-parsec
           p <- <Parameter>
           (.or (.>> ($ ",") (parameters [p . acc]))
                (.return (cons (without-void (reverse [p . acc])) #f)))))

  <Parameter> ::=
    start <- <here>
    specifiers <- <Specifiers>
    declared <- (declarator #t)
    (declare-name (car declared) #f)
    (node start Parameter (car declared) ((cdr declared) (Specifiers-type specifiers)))

  ;; 6.7.8
  <TypeName> ::=
    specifiers <- <Specifiers>
    declared <- (declarator #t)
    (if (car declared)
      (expected "a type")
      (.return ((cdr declared) (Specifiers-type specifiers)))))

;; f(void) has no parameters
(def (without-void parameters)
  (match parameters
    ([p] (if (and (VoidType? (Parameter-type p)) (not (Parameter-name p))) [] parameters))
    (else parameters)))

;;; 6.7.11 Initialization

(def-parsec-bnf
  <Initializer> ::=
    tok <- (.peek-token)
    (if (at? tok "{") <InitializerList> <AssignmentExpression>)

  <InitializerList> ::=
    start <- <here>
    items <- (.between ($ "{") ($ "}") (.sep-end-by <InitializerItem> ($ ",")))
    (node start InitializerList items)

  <InitializerItem> ::=
    start <- <here>
    tok <- (.peek-token)
    second <- (if (identifier-token? tok) <second-token> (.return tok))
    (cond
     ((at? tok "." "[")
      (do-parsec
        designators <- (.many1 <Designator>)
        ;; GCC can do without it
        (.optional ($ "="))
        value <- <Initializer>
        (node start InitializerItem designators value)))
     ;; {a: 1}
     ((and (identifier-token? tok) (at? second ":"))
      (do-parsec
        name <- <Identifier>
        ($ ":")
        value <- <Initializer>
        (node start InitializerItem [name] value)))
     (else
      (do-parsec
        value <- <Initializer>
        (node start InitializerItem [] value))))

  <Designator> ::=
    (.or (.>> ($ ".") <Identifier>)
         (do-parsec
           ($ "[")
           from <- <ConstantExpression>
           to <- (.option #f (.>> ($ "...") <ConstantExpression>))
           ($ "]")
           (.return (if to (cons from to) from)))))

(def-parsec-bnf
  <StaticAssertion> ::=
    start <- <here>
    (.any-token)
    ($ "(")
    test <- <ConstantExpression>
    message <- (.option #f (.>> ($ ",") <StringLiteral>))
    ($ ")")
    ($ ";")
    (node start StaticAssertion test message)

  <AsmWord> ::=
    (.label (.satisfy (lambda (tok) (at? tok "asm" "__asm" "__asm__"))) "`asm`")

  ;; everything to the `)` of the `(` that is here
  <Balanced> ::=
    ($ "(")
    (.skip-many (.or <Balanced> (.satisfy (lambda (tok) (not (or (at? tok "(" ")") (eq? (Token-type tok) 'eof)))))))
    ($ ")")

  ;; The value is a list, as `int a, b;` is two of them.
  <Declaration> ::=
    tok <- (.peek-token)
    (cond
     ((eq? (Token-type tok) 'define)
      (.>> (.any-token)
           (.return [(apply make-MacroDefinition (Token-start tok) (Token-end tok) (Token-value tok))])))
     ((at? tok ";")
      (.>> (.any-token) (.return [])))
     ((at? tok "_Static_assert" "static_assert")
      (.liftM list <StaticAssertion>))
     ((at? tok "asm" "__asm" "__asm__")
      (do-parsec
        <AsmWord>
        <Balanced>
        ($ ";")
        (.return [(token-node tok AsmDeclaration)])))
     (else
      (do-parsec
        specifiers <- <Specifiers>
        (.or (do-parsec
               ($ ";")
               d <- (node (Token-start tok) TypeDeclaration (Specifiers-type specifiers))
               (.return [d]))
             (declarators (Token-start tok) specifiers [])))))

  (declarators start specifiers acc) ::=
    declared <- (declarator #f)
    (let* ((name (car declared))
           (type ((cdr declared) (Specifiers-type specifiers)))
           (storage (Specifiers-storage specifiers))
           (typedef? (and (memq 'typedef storage) #t)))
      (do-parsec
        before <- (attributes-after type)
        asm <- (.option #f (.>> <AsmWord> (parens <StringLiteral>)))
        after <- (if asm <GNUAttributes> (.return []))
        (declare-name name typedef?)
        next <- (.peek-token)
        scope <- (.user)
        (if (and (FunctionType? type) (null? acc) (not typedef?)
                 (or (at? next "{") (type-start? next scope)))
          (function-definition start storage name type (append before after (Specifiers-attributes specifiers)))
          (do-parsec
            initializer <- (.option #f (.>> ($ "=") <Initializer>))
            d <- (node start Declaration storage name type initializer
                       (and asm (utf8->string (StringLiteral-value asm)))
                       (append before after (Specifiers-attributes specifiers)))
            (.or (.>> ($ ",") (declarators start specifiers [d . acc]))
                 (.>> ($ ";") (.return (reverse [d . acc]))))))))

  ;; 6.9.2
  (function-definition start storage name type attributes) ::=
    old <- (.many (.>> (.not ($ "{")) <Declaration>))
    (let (type (if (null? old) type (old-parameters type (concatenate old))))
      (do-parsec
        body <- (in-scope
                 (do-parsec
                   (declare-parameters (or (FunctionType-parameters type) []))
                   <CompoundStatement>))
        d <- (node start FunctionDefinition storage name type body attributes)
        (.return [d])))

  (declare-parameters ps) ::=
    (if (null? ps)
      (.return #f)
      (.>> (declare-name (Parameter-name (car ps)) #f)
           (declare-parameters (cdr ps)))))

;; the types of the parameters are in the declarations after f(a, b), and are int if they aren't there
(def (old-parameters (type : FunctionType) declarations)
  (make-FunctionType
   [] type.result
   (map (lambda (p)
          (let (d (find (lambda (d) (and (Declaration? d) (eq? (Declaration-name d) (Parameter-name p)))) declarations))
            (make-Parameter (Node-start p) (Node-end p) (Parameter-name p)
                            (if d (Declaration-type d) (make-IntegerType [] 'int 'signed)))))
        (or type.parameters []))
   type.variadic?))

;;; 6.8 Statements

(def-parsec-bnf
  <CompoundStatement> ::=
    start <- <here>
    items <- (.between ($ "{") ($ "}") (in-scope <BlockItems>))
    (node start Block items)

  <BlockItems> ::=
    groups <- (.many (.>> (.not ($ "}")) <BlockItem>))
    (.return (concatenate groups))

  <BlockItem> ::=
    tok <- (.peek-token)
    scope <- (.user)
    second <- (if (identifier-token? tok) <second-token> (.return tok))
    (cond
     ((and (identifier-token? tok) (at? second ":"))
      (.liftM list <Statement>))
     ;; __label__ a, b; declares labels
     ((at? tok "__label__")
      (do-parsec
        (.any-token)
        (.sep-by1 <IdentifierToken> ($ ","))
        ($ ";")
        (.return [])))
     ((or (type-start? tok scope) (at? tok "_Static_assert" "static_assert"))
      <Declaration>)
     (else
      (.liftM list <Statement>)))

  <Statement> ::=
    tok <- (.peek-token)
    (let (start (Token-start tok))
      (case (Token-type tok)
        ((name) (word-statement start tok))
        (else
         (cond
          ((at? tok "{") <CompoundStatement>)
          ((at? tok ";") (.>> (.any-token) (node start ExpressionStatement #f)))
          (else <ExpressionStatement>)))))

  <ExpressionStatement> ::=
    start <- <here>
    e <- <Expression>
    ($ ";")
    (node start ExpressionStatement e)

  (word-statement start tok) ::=
    (case (Token-value tok)
      ((if)
       (do-parsec
         (.any-token)
         test <- (parens <Expression>)
         consequent <- <Statement>
         alternate <- (.option #f (.>> ($ "else") <Statement>))
         (node start If test consequent alternate)))
      ((switch)
       (do-parsec
         (.any-token)
         value <- (parens <Expression>)
         body <- <Statement>
         (node start Switch value body)))
      ((while)
       (do-parsec
         (.any-token)
         test <- (parens <Expression>)
         body <- <Statement>
         (node start While test body)))
      ((do)
       (do-parsec
         (.any-token)
         body <- <Statement>
         ($ "while")
         test <- (parens <Expression>)
         ($ ";")
         (node start DoWhile body test)))
      ((for)
       (in-scope <ForStatement>))
      ((goto)
       (do-parsec
         (.any-token)
         (.or (do-parsec
                ($ "*")
                e <- <Expression>
                ($ ";")
                (node start ComputedGoto e))
              (do-parsec
                label <- <IdentifierToken>
                ($ ";")
                (node start Goto (Token-value label))))))
      ((continue) (.>> (.any-token) (.>> ($ ";") (node start Continue))))
      ((break)    (.>> (.any-token) (.>> ($ ";") (node start Break))))
      ((return)
       (do-parsec
         (.any-token)
         e <- (.or (.>> ($ ";") (.return #f))
                   (do-parsec e <- <Expression> ($ ";") (.return e)))
         (node start Return e)))
      ((case)
       (do-parsec
         (.any-token)
         value <- <ConstantExpression>
         to <- (.option #f (.>> ($ "...") <ConstantExpression>))
         ($ ":")
         statement <- <LabeledStatement>
         (node start Case value to statement)))
      ((default)
       (do-parsec
         (.any-token)
         ($ ":")
         statement <- <LabeledStatement>
         (node start Default statement)))
      ((asm __asm __asm__)
       (do-parsec
         (.any-token)
         (.skip-many (.satisfy (lambda (tok) (at? tok "volatile" "__volatile__" "__volatile" "goto" "inline"))))
         <Balanced>
         ($ ";")
         (node start Asm)))
      (else
       (do-parsec
         second <- <second-token>
         (if (at? second ":")
           (do-parsec
             (.any-token)
             (.any-token)
             statement <- <LabeledStatement>
             (node start Labeled (Token-value tok) statement))
           <ExpressionStatement>))))

  ;; 6.8.2: since C23, a label can be before a declaration, and at the end of a block. This one is an empty
  ;; statement then, and the declaration is the next item.
  <LabeledStatement> ::=
    tok <- (.peek-token)
    scope <- (.user)
    second <- (if (identifier-token? tok) <second-token> (.return tok))
    (if (or (at? tok "}") (and (type-start? tok scope) (not (at? second ":"))))
      (node (Token-start tok) ExpressionStatement #f)
      <Statement>)

  <ForStatement> ::=
    start <- <here>
    (.any-token)
    ($ "(")
    tok <- (.peek-token)
    scope <- (.user)
    init <- (cond
             ((at? tok ";") (.>> (.any-token) (.return #f)))
             ((type-start? tok scope) <Declaration>)
             (else (do-parsec e <- <Expression> ($ ";") (.return e))))
    test <- (.or (.>> ($ ";") (.return #f)) (do-parsec e <- <Expression> ($ ";") (.return e)))
    step <- (.or (.>> (.look-ahead ($ ")")) (.return #f)) <Expression>)
    ($ ")")
    body <- <Statement>
    (node start For init test step body))

;;; 6.9 External definitions

(def-parsec-bnf
  <TranslationUnit> ::=
    start <- <here>
    groups <- (.many (.>> (.not <EndOfInput>) <Declaration>))
    <EndOfInput>
    (node start TranslationUnit (concatenate groups))

  <EndOfInput> ::=
    (.label (.satisfy (lambda (tok) (eq? (Token-type tok) 'eof))) "the end of the input"))
