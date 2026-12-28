;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; :std/C/parser unit-tests
(export c-expression-test
        c-token-test
        c-declaration-test
        c-statement-test
        c-preprocessed-test
        c-error-test)
(import :std/test
        :std/error
        :std/C/parser
        (only-in :std/text/parser/base location-port location-line location-col))

;;; the tree as a list. A type without qualifiers has none here, and nodes don't have their locations

(def (tree x)
  (cond
   ((Node? x) (cons (name-of x) (map tree (list-tail (struct->list x) 3))))
   ((CType? x)
    (let (fields (cdr (struct->list x)))
      (append [(name-of x) (map tree (cdr fields)) ...]
              (if (null? (car fields)) [] [(car fields)]))))
   ((pair? x) (cons (tree (car x)) (tree (cdr x))))
   (else x)))

(def (name-of x)
  (##type-name (##structure-type x)))

(def (expression text typedefs: (typedefs []))
  (tree (parse-c-expression text typedefs: typedefs)))

(def (declarations text)
  (TranslationUnit-declarations (parse-c text)))

;; ((name . type) ...)
(def (types text)
  (filter-map
   (lambda (d)
     (cond
      ((Declaration? d) (cons (Declaration-name d) (tree (Declaration-type d))))
      ((FunctionDefinition? d) (cons (FunctionDefinition-name d) (tree (FunctionDefinition-type d))))
      (else #f)))
   (declarations text)))

(def (type text) (cdr (last (types text))))

;; the statements of a function
(def (body text)
  (tree (Block-items (FunctionDefinition-body (last (declarations (string-append "void f(void) {" text "}")))))))

(def (error-of text)
  (try (parse-c text) 'ok
       (catch (ParsecError? e)
         (let (loc (ParsecError-location e))
           [(location-port loc) (1+ (location-line loc)) (1+ (location-col loc)) (Error-message e)]))))

(def int '(IntegerType int signed))
(def char '(IntegerType char #f))
(def (id name) ['Identifier name])
(def (number n) ['NumericConstant n "" (number->string n)])

(def c-expression-test
  (test-suite "expressions of C"
    (test-case "precedence"
      (check (expression "a + b * c") => ['Binary '+ (id 'a) ['Binary '* (id 'b) (id 'c)]])
      (check (expression "a - b - c") => ['Binary '- ['Binary '- (id 'a) (id 'b)] (id 'c)])
      (check (expression "a & b == c") => ['Binary '& (id 'a) ['Binary '== (id 'b) (id 'c)]])
      (check (expression "a = b = c") => ['Assignment '= (id 'a) ['Assignment '= (id 'b) (id 'c)]])
      (check (expression "a ? b : c ? d : e")
             => ['Conditional (id 'a) (id 'b) ['Conditional (id 'c) (id 'd) (id 'e)]])
      (check (expression "a ?: b") => ['Conditional (id 'a) #f (id 'b)])
      (check (expression "a, b") => ['Comma [(id 'a) (id 'b)]])
      (check (expression "a - -b") => ['Binary '- (id 'a) ['Unary '- (id 'b)]]))
    (test-case "postfix and unary"
      (check (expression "*p++") => ['Unary '* ['Postfix '++ (id 'p)]])
      (check (expression "a->b.c[1](d)")
             => ['Call ['Subscript ['MemberAccess ['MemberAccess (id 'a) 'b #t] 'c #f] (number 1)] [(id 'd)]])
      (check (expression "!&a") => ['Unary '! ['Unary '& (id 'a)]]))
    (test-case "a type in parentheses is a cast, and only a typedef is a type"
      (check (expression "(T) + a") => ['Binary '+ ['Parenthesized (id 'T)] (id 'a)])
      (check (expression "(T) + a" typedefs: '(T)) => ['Cast '(NamedType T) ['Unary '+ (id 'a)]])
      (check (expression "(int *) p") => ['Cast ['PointerType int] (id 'p)])
      (check (expression "(int[]) {1}")
             => ['CompoundLiteral ['ArrayType int #f] ['InitializerList [['InitializerItem [] (number 1)]]]])
      (check (expression "(int (*)(char)) p")
             => ['Cast ['PointerType ['FunctionType int [['Parameter #f char]] #f]] (id 'p)]))
    (test-case "sizeof"
      (check (expression "sizeof(int)") => ['SizeOf int])
      (check (expression "sizeof(a)") => ['SizeOf ['Parenthesized (id 'a)]])
      (check (expression "sizeof a + 1") => ['Binary '+ ['SizeOf (id 'a)] (number 1)])
      (check (expression "sizeof(int) - 1") => ['Binary '- ['SizeOf int] (number 1)]))
    (test-case "from GNU and C11"
      (check (expression "({ 1; })") => ['StatementExpression ['Block [['ExpressionStatement (number 1)]]]])
      (check (expression "_Generic(a, int: b, default: c)")
             => ['GenericSelection (id 'a) [(cons int (id 'b)) (cons #f (id 'c))]])
      (check (expression "__builtin_offsetof(struct s, a.b[1])")
             => ['OffsetOf '(RecordType struct s #f ()) [(id 'a) (id 'b) (number 1)]]))))

(def c-token-test
  (test-suite "tokens of C"
    (test-case "integers"
      (def (value text) (cadr (expression text)))
      (check (map value '("0" "10" "010" "0x1F" "0b101" "1'000'000" "4294967296")) => '(0 10 8 31 5 1000000 4294967296))
      (check (map (lambda (text) (caddr (expression text))) '("1" "1u" "1UL" "1LLu" "1.f" "1.L")) => '("" "u" "ul" "llu" "f" "l")))
    (test-case "floating constants"
      (def (value text) (cadr (expression text)))
      (check (map value '("1.5" ".5" "1." "1e3" "1.5e-3" "0x1.8p1" "0x1p-2")) => '(1.5 .5 1. 1000. .0015 3. .25)))
    (test-case "characters and strings"
      (def (value text) (cadr (expression text)))
      (check (map value '("'a'" "'\\n'" "'\\0'" "'\\x41'" "'\\101'" "'\\''" "'\\xff'")) => '(97 10 0 65 65 39 -1))
      (check (value "\"a\" \"b\\n\"") => '#u8(97 98 10))
      (check (value "\"é\"") => '#u8(#xc3 #xa9))
      (check (expression "L\"é\"") => '(StringLiteral (233) L)))
    (test-case "comments"
      (check (expression "a /* b **/ + // c\n d") => ['Binary '+ (id 'a) (id 'd)]))))

(def c-declaration-test
  (test-suite "declarations of C"
    (test-case "the words of a type can be in any order"
      (check (type "unsigned long int a;") => '(IntegerType long unsigned))
      (check (type "long unsigned long a;") => '(IntegerType long-long unsigned))
      (check (type "char signed a;") => '(IntegerType char signed))
      (check (type "short a;") => '(IntegerType short signed))
      (check (type "long double a;") => '(FloatingType long-double #f))
      (check (type "int const a;") => '(IntegerType int signed (const))))
    (test-case "declarators"
      (check (type "int *a[3];") => ['ArrayType ['PointerType int] (number 3)])
      (check (type "int (*a)[3];") => ['PointerType ['ArrayType int (number 3)]])
      (check (type "int a[2][3];") => ['ArrayType ['ArrayType int (number 3)] (number 2)])
      (check (type "const char *const a;") => '(PointerType (IntegerType char #f (const)) (const)))
      (check (type "int *f(void);") => ['FunctionType ['PointerType int] [] #f])
      (check (type "int f();") => ['FunctionType int #f #f])
      (check (type "int (*f(int a))(char);")
             => ['FunctionType ['PointerType ['FunctionType int [['Parameter #f char]] #f]] [['Parameter 'a int]] #f])
      (check (type "int f(char *, ...);") => ['FunctionType int [['Parameter #f ['PointerType char]]] #t])
      (check (types "int a, *b;") => [(cons 'a int) (cons 'b ['PointerType int])]))
    (test-case "typedefs"
      (check (type "typedef int T; T a;") => '(NamedType T))
      (check (type "typedef int T; int f(T);") => ['FunctionType int [['Parameter #f '(NamedType T)]] #f])
      (check (type "typedef int T; int f(int (T));")
             => ['FunctionType int [['Parameter #f ['FunctionType int [['Parameter #f '(NamedType T)]] #f]]] #f])
      ;; the name can be used again for something else
      (check (type "typedef int T; struct s { int T; }; int f(int T);") => ['FunctionType int [['Parameter 'T int]] #f]))
    (test-case "records and enums"
      (check (type "struct s { int a : 3, : 2; union { char b; }; } x;")
             => ['RecordType 'struct 's
                  [['Member 'a int (number 3) []] ['Member #f int (number 2) []]
                   ['Member #f ['RecordType 'union #f [['Member 'b char #f []]] []] #f []]] []])
      (check (type "enum e { A, B = 2, } x;") => ['EnumType 'e [['Enumerator 'A #f] ['Enumerator 'B (number 2)]] []]))
    (test-case "initializers"
      (check (tree (Declaration-initializer (car (declarations "int a[] = {[1] = 2, 3};"))))
             => ['InitializerList [['InitializerItem [(number 1)] (number 2)] ['InitializerItem [] (number 3)]]]))
    (test-case "functions of before C89"
      (check (type "int f(a, b) char *a; { return b; }")
             => ['FunctionType int [['Parameter 'a ['PointerType char]] ['Parameter 'b int]] #f]))
    (test-case "attributes for the layout"
      (def (attribute name (argument #f)) ['Attribute name argument])
      (def (attributes-of text) (tree (Declaration-attributes (last (declarations text)))))
      (def (type-attributes text) (tree (RecordType-attributes (TypeDeclaration-type (last (declarations text))))))
      (def (members text) (map (lambda (m) (map (lambda (a) (cadr (tree a))) (Member-attributes m)))
                               (RecordType-members (TypeDeclaration-type (last (declarations text))))))
      (check (type-attributes "struct __attribute__((packed, unused)) s { int a; } __attribute__((__aligned__(8)));")
             => [(attribute 'packed) (attribute 'aligned (number 8))])
      (check (type-attributes "struct [[nodiscard, gnu::packed]] s { int a; };") => [(attribute 'packed)])
      (check (type-attributes "struct [[packed]] s { int a; };") => [])
      ;; after the name, and then the others
      (check (attributes-of "__attribute__((aligned(2))) int a, b __attribute__((aligned));")
             => [(attribute 'aligned) (attribute 'aligned (number 2))])
      (check (attributes-of "struct { int a; } __attribute__((packed)) const b;") => [])
      (check (attributes-of "typedef int T; _Alignas(T) char a;") => [(attribute '_Alignas '(NamedType T))])
      (check (members "struct s { int a, b __attribute__((packed)); __attribute__((packed)) int c, d : 2; int e : 3 __attribute__((aligned(4))); };")
             => '(() (packed) (packed) (packed) (aligned)))
      (check (type-attributes "#pragma pack(push, 1)\n#pragma pack(4)\nstruct s { int a; };") => [(attribute 'pack 4)])
      (check (type-attributes "#pragma pack(push, 1)\n#pragma pack(push, x, 2)\n#pragma pack(8)\n#pragma pack(pop, x)\nstruct s { int a; };")
             => [(attribute 'pack 1)])
      (check (type-attributes "#pragma pack(1)\n#pragma pack()\nstruct s { int a; };") => []))
    (test-case "other attributes are left out"
      (check (types "__extension__ extern int f(int) __attribute__((nonnull(1), x(\")\"))) ; [[nodiscard]] int g(void);")
             => [(cons 'f ['FunctionType int [['Parameter #f int]] #f]) (cons 'g ['FunctionType int [] #f])])
      ;; 10.12.1 isn't a number, but a token
      (check (types "int a __attribute__((availability(macos,introduced=10.12.1)));") => [(cons 'a int)])
      (check (Declaration-asm (car (declarations "int f(void) __asm__(\"\" \"g\");"))) => "g"))))

(def c-statement-test
  (test-suite "statements of C"
    (test-case "a declaration or an expression"
      (check (body "a * b;") => [['ExpressionStatement ['Binary '* (id 'a) (id 'b)]]])
      (check (body "typedef int a; a * b;")
             => [['Declaration '(typedef) 'a int #f #f []] ['Declaration [] 'b '(PointerType (NamedType a)) #f #f []]])
      ;; a variable hides the typedef, until the end of the block
      (check (map car (body "typedef int T; { int T; T * a; } T * a;")) => '(Declaration Block Declaration))
      (check (map car (cadr (cadr (body "typedef int T; { int T; T * a; }")))) => '(Declaration ExpressionStatement)))
    (test-case "control"
      (check (body "if (a) if (b) ; else ;")
             => [['If (id 'a) ['If (id 'b) '(ExpressionStatement #f) '(ExpressionStatement #f)] #f]])
      (check (map car (body "while (a) ; do ; while (a); for (;;) break; for (int i = 0; i < 1; i++) continue; return; goto x; x: ;"))
             => '(While DoWhile For For Return Goto Labeled))
      (check (body "switch (a) { case 1: case 2 ... 3: b; default: ; }")
             => [['Switch (id 'a)
                   ['Block [['Case (number 1) #f ['Case (number 2) (number 3) ['ExpressionStatement (id 'b)]]]
                            '(Default (ExpressionStatement #f))]]]]))
    (test-case "labels before a declaration and at the end of a block"
      (check (map car (body "x: int a; y: ")) => '(Labeled Declaration Labeled)))))

(def c-preprocessed-test
  (test-suite "the output of a preprocessor"
    (test-case "locations are in the files that it names"
      (def ds (declarations "# 1 \"a.c\"\n# 1 \"b.h\" 1\nint b;\n# 7 \"a.c\" 2\n\nint a;\n"))
      (check (map (lambda (d) (let (loc (Node-start d)) [(location-port loc) (1+ (location-line loc))])) ds)
             => '(("b.h" 1) ("a.c" 8))))
    (test-case "#define"
      (def ds (declarations "#define A (1 + 2) \n#define F(x) x\n#define E\n#undef A\nint a;"))
      (check (map tree ds)
             => ['(MacroDefinition A #f "(1 + 2)" #f) '(MacroDefinition F #t "(x) x" #f) '(MacroDefinition E #f "" #f)
                 '(MacroDefinition A #f "" #t) ['Declaration [] 'a int #f #f []]]))
    (test-case "a #define in the middle comes after the declaration"
      (def ds (declarations "enum {\nA,\n#define A A\nB\n#define B B\n};\nint c;"))
      (check (map name-of ds) => '(TypeDeclaration MacroDefinition MacroDefinition Declaration))
      (check (map MacroDefinition-name (filter MacroDefinition? ds)) => '(A B)))
    (test-case "many declarations"
      (def text (string-join (map (lambda (n) (string-append "int f" (number->string n) "(int);")) (iota 10000)) "\n"))
      (check (length (declarations text)) => 10000))))

(def c-error-test
  (test-suite "syntax errors in C"
    (test-case "where and what"
      (check (error-of "# 40 \"b.h\"\nint f(void) { return 1 +; }")
             => '("b.h" 40 25 "expected an expression, but found `;`"))
      (check (error-of "# 5 \"b.h\"\nint a = \"x;\n") => '("b.h" 5 12 "this has no quote at the end"))
      (check (error-of "int a = 08;") => '(#f 1 9 "expected an expression, but found `08`")))
    (test-case "not C"
      (for-each (lambda (text) (check (list? (error-of text)) => #t))
                '("int" "int a" "a b;" "int f( {}" "struct;" "int a = ;" "}" "/* a" "int long short a b;"
                  "void f(void) { if a; }" "void f(void) { goto; }")))))
