;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; the structs of C
;;;
;;; The parser makes the types itself, as a declarator is written inside out: `int *a[3]` is
;;; an array of pointers. So a declaration here has a name and a type, and no declarators.
(export #t)

;; `start` is where the first token of the node is, and `end` is after the last one. Both
;; are a `location`, in the file that a line marker of the preprocessor named.
;; As in :javascript/parser/ast, slots have no types, which would make this slow to compile.
;; The comments say what is in them.
(defstruct Node (start end))

(defrules defnodes ()
  ((_ (name slot ...) ...)
   (begin (defstruct (name Node) (slot ...) final: #t) ...)))

;;; types

;; `qualifiers` is a list of const, volatile, restrict and _Atomic
(defstruct CType (qualifiers))

(defrules deftypes ()
  ((_ (name slot ...) ...)
   (begin (defstruct (name CType) (slot ...) final: #t) ...)))

(deftypes
  (VoidType)
  (BoolType)
  ;; `kind` is char, short, int, long, long-long or int128. `sign` is signed, unsigned, or #f for a
  ;; plain char, which is another type than both
  (IntegerType kind sign)
  ;; `kind` is float, double, long-double, or the name of another one, such as _Float128
  (FloatingType kind complex?)
  (PointerType to)
  ;; `size` is an expression, #f for [], or * for [*]
  (ArrayType of size)
  ;; `parameters` are Parameters, or #f for the () of before C23, which says nothing
  (FunctionType result parameters variadic?)
  ;; `kind` is struct or union, `tag` a symbol or #f. `members` is a list of Members,
  ;; or #f if it's only named here. `attributes` is a list of Attributes
  (RecordType kind tag members attributes)
  ;; `enumerators` is a list of Enumerators, or #f
  (EnumType tag enumerators attributes)
  (NamedType name)
  ;; typeof: `of` is an expression or a type
  (TypeofType of)
  ;; __auto_type
  (AutoType))

(defnodes
  ;; Only those for the layout are here. `name` is
  ;;   packed
  ;;   aligned    `argument` is an expression, or #f
  ;;   _Alignas   an expression or a type
  ;;   pack       for a struct that ends where a #pragma pack is in effect: the integer, or a string if it isn't one
  (Attribute name argument)
  ;; `name` is a symbol or #f
  (Parameter name type)
  ;; `bits` is an expression or #f. A record without a name in a record has the name #f
  (Member name type bits attributes)
  ;; `value` is an expression or #f
  (Enumerator name value))

;;; expressions

(defnodes
  (Identifier name)
  ;; `value` is an exact integer or a flonum. `suffix` is a string in lower case, such as "ul"
  (NumericConstant value suffix raw)
  ;; `value` is an integer. `prefix` is a symbol: L, u, U, u8 or #f
  (CharacterConstant value prefix raw)
  ;; literals next to each other are one. `value` is a u8vector in UTF-8 without the
  ;; last 0, or a list of code points if there's a prefix other than u8
  (StringLiteral value prefix)
  (Parenthesized expression)
  ;; ({ ... })
  (StatementExpression block)
  ;; `associations` has pairs of a type, or #f for default, and an expression
  (GenericSelection control associations)
  (Subscript array index)
  (Call function arguments)
  ;; `arrow?` is for ->
  (MemberAccess object name arrow?)
  ;; `operator` is ++ or --
  (Postfix operator argument)
  (CompoundLiteral type initializer)
  ;; `operator` is ++ -- & * + - ~ ! && (the address of a label), __real__ or __imag__
  (Unary operator argument)
  ;; `argument` is an expression or a type
  (SizeOf argument)
  (AlignOf argument)
  ;; `designator` is a list of Identifiers and expressions, for .name and [index]
  (OffsetOf type designator)
  (VaArg list type)
  (TypesCompatible a b)
  (Cast type argument)
  (Binary operator left right)
  ;; `consequent` is #f in a ?: b
  (Conditional test consequent alternate)
  ;; `operator` is = or += and the like
  (Assignment operator target value)
  (Comma expressions)
  ;; {a, .b = 1, [2] = 3}. `items` are InitializerItems
  (InitializerList items)
  ;; `designators` are Identifiers and expressions, or a pair of those for [1 ... 3]
  (InitializerItem designators value))

;;; declarations. `storage` is a list of typedef, extern, static, auto, register, inline,
;;; constexpr, _Thread_local and _Noreturn

(defnodes
  ;; `initializer` is an expression, an InitializerList or #f. `asm` is a string or #f. Those of `attributes` that are after
  ;; the name are first in the list, as in GCC
  (Declaration storage name type initializer asm attributes)
  ;; struct a {...};
  (TypeDeclaration type)
  (FunctionDefinition storage name type body attributes)
  (StaticAssertion test message)
  ;; #define, which the preprocessor leaves in with -dD. `parameters?` is whether it's like a function,
  ;; and `body` a string. With `undefine?` it's #undef
  (MacroDefinition name parameters? body undefine?)
  (AsmDeclaration)
  (TranslationUnit declarations))

;;; statements

(defnodes
  ;; statements and declarations
  (Block items)
  ;; `expression` is #f for ;
  (ExpressionStatement expression)
  (If test consequent alternate)
  (Switch value body)
  (While test body)
  (DoWhile body test)
  ;; `init` is a list of declarations, an expression or #f; the others are an expression or #f
  (For init test step body)
  (Goto label)
  ;; goto *a;
  (ComputedGoto value)
  (Continue)
  (Break)
  (Return value)
  (Labeled label statement)
  ;; `to` is an expression in case 1 ... 3, or #f
  (Case value to statement)
  (Default statement)
  (Asm))
