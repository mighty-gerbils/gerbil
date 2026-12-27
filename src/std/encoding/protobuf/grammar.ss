#lang :std/text/parser/ebnf/lang

%%parser parse-protobuf lexer: lex-protobuf

Protobuf <- (Syntax $1)? (TopStatement $2)* EOF
         => ['begin-protobuf $1 $2 ...]

Syntax <- 'syntax' '=' (String $1) ';'
       => (string->symbol $1)

TopStatement <- Import
             |  Package
             |  Option
             |  TopDefinition
             |  EmptyStatement

EmptyStatement <- ';'

Import <- 'import' (ImportOption $1)? (String $2) ';'
       => ['@import $1 $2]

ImportOption <- 'weak'
             |  'public'

Package <- 'package' (Ident $1) ';'
        => ['package $1]

Option <- 'option' (OptionName $1) '=' (Constant $2) ';'
       => ['option $1 $2]

OptionName <- (OptionNamePart $1) (OptionNamePart $2)*
           => (if (null? $2) $1 [$1 $2 ...])

OptionNamePart <- Ident
               |  '(' (Ident $1) ')'
               => [$1]
               |  '.' '(' (Ident $1) ')'
               => [$1]

TopDefinition <- Message
              |  Enum
              |  Extend
              |  Service

Message <- 'message' (Ident $1) '{' (MessageBody $2)* '}'
        => ['message $1 $2 ...]

MessageBody <- Option
            |  Message
            |  Enum
            |  Extend
            |  OneOf
            |  Map
            |  Extensions
            |  Reserved
            |  EmptyStatement
            |  MessageField

MessageField <- (MessageFieldLabel $1)? (Ident $2) (Ident $3) '=' (Int $4) (FieldOptions $5)? ';'
             => ['field $1 $2 $3 $4 $5]

MessageFieldLabel <- 'required'
                  |  'optional'
                  |  'repeated'

FieldOptions <- '[' (FieldOptionSet $1) (FieldOptionRest $2)? ']'
             => (cons $1 (or $2 []))

FieldOptionSet <- (OptionName $1) '=' (Constant $2)
               => (cons $1 $2)

FieldOptionRest <- ',' (FieldOptionSet $1) (FieldOptionRest $2)?
                => (cons $1 (or $2 []))

OneOf <- 'oneof' (Ident $1) '{' (OneOfBody $2)* '}'
      => ['oneof $1 $2 ...]

OneOfBody <- Option
          |  EmptyStatement
          |  OneOfField

OneOfField <- (Ident $1) (Ident $2) '=' (Int $3) (FieldOptions $4)? ';'
           => ['field $1 $2 $3]

Map <- 'map' '<' (Ident $1) ',' (Ident $2) '>' (Ident $3) '=' (Int $4) (FieldOptions $5)? ';'
    => ['map $1 $2 $3 $4 $5]

Extensions <- 'extensions' (Ranges $1) (FieldOptions $2)? ';'
           => ['extensions $1 ...]

Ranges <- (Range $1) (MoreRanges $2)*
       => (cons $1 $2)

MoreRanges <- ',' (Range $1)
           => $1

Range <- (Int $1) 'to' (RangeLimit $2)
      => (cons $1 $2)
      | Int

RangeLimit <- Int
           |  'max'

Reserved <- 'reserved' (ReservedBody $1) ';'
         => ['reserved $1 ...]

ReservedBody <- Ranges
             | FieldNames

FieldNames <- (String $1) (MoreFieldNames $2)*
           => (cons $1 $2)

MoreFieldNames <- ',' (String $1)
               => $1

Enum <- 'enum' (Ident $1) '{' (EnumBody $2)* '}'
     => ['enum $1 $2 ...]

EnumBody <- Option
         |  Reserved
         |  EmptyStatement
         |  EnumField

EnumField <- (Ident $1) '=' (Int $2) (FieldOptions $3)? ';'
          => ['field $1 $2 $3]

Extend <- 'extend' (Ident $1) '{' (ExtendBody $2)* '}'
       => ['extend $1 $2 ...]

ExtendBody <- EmptyStatement
           |  MessageField

Service <- 'service' (Ident $1) '{' (ServiceBody $2)* '}'
        => ['service $1 $2 ...]

ServiceBody <- Option
            |  Rpc
            |  Stream
            |  EmptyStatement

Rpc <- 'rpc' (Ident $1) '(' (StreamLit $2)? (Ident $3) ')'
             'returns' '(' (StreamLit $4)? (Ident $5) ')'
             RpcEnd
    => ['rpc $1 [$2 $3] [$4 $5]]

RpcEnd <- ';'
       |  '{' (RpcBody $1)* '}'
       => $1

RpcBody <- Option
        |  EmptyStatement

StreamLit <- 'stream'

Stream <- 'stream' (Ident $1) '(' (Ident $2) ',' (Ident $3) ')' ';'
       => ['stream $1 $2 $3]

Constant <- String
         |  Int
         |  Float
         |  Boolean
         |  Ident
         |  Aggregate

;; a message literal (text format) as an option value; read and ignored
Aggregate <- '{' (AggregateItem $1)* '}'
          => 'aggregate

AggregateItem <- Aggregate
              |  Ident
              |  String
              |  Int
              |  Float
              |  Boolean
              |  Special

Ident     <- %
String    <- %
Int       <- %
Float     <- %
Boolean   <- %
Special   <- %

EOF <- $$

%%lexer lex-protobuf

[\ \t\n]+                       -> $
//[^\n]*\n                      -> $
/[*]([^*]|([*][^/]))*[*]/       -> $
true                            -> (Boolean #t)
false                           -> (Boolean #f)
[.]?[a-zA-Z_][a-zA-Z0-9_.]*     -> (Ident (string->symbol @@))
[-+](inf|nan)                   -> (Ident (string->symbol @@))
[{}]                            -> (Brace (string->symbol @@))
[()[\]<>=,.:\;]                -> (Special (string->symbol @@))
"[^"]*"                         -> (String (substring @@ 1 (1- (string-length @@))))
'[^']*'                         -> (String (substring @@ 1 (1- (string-length @@))))
0[xX][0-9a-fA-F]+               -> (Int (string->number (substring @@ 2 (string-length @@)) 16))
0[0-7]+                         -> (Int (string->number (substring @@ 1 (string-length @@)) 8))
[-+]?[0-9]+                     -> (Int (string->number @@))
[-+]?[0-9]+[.][0-9]*            -> (Float (string->number @@))
[-+]?[.][0-9]+                  -> (Float (string->number @@))
[-+]?[0-9]+[eE][-+]?[0-9]+      -> (Float (string->number @@))
[-+]?[0-9]+[.][0-9]*[eE][-+]?[0-9]+ -> (Float (string->number @@))
[-+]?[.][0-9]+[eE][-+]?[0-9]+   -> (Float (string->number @@))
