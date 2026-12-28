;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; a parser for C23 and what GCC and Clang add to it, with structs for its syntax
(import :std/text/parsec
        ./parser/ast
        ./parser/grammar
        ./parser/lexical
        ./parser/syntax)
(export parse-c parse-c-expression
        found-attributes Found-name Found-start
        ParsecError ParsecError? ParsecError-location ParsecError-expected
        (import: ./parser/ast))

;; The parsers of the grammar are made in this one, so they have to run in it.
(def c-parsec (current-parsec))

(def (run p input typedefs)
  (parameterize ((current-parsec c-parsec))
    (parse p (open-c input) user: (new-scope typedefs))))

;; The declarations in `input`, a string or an input port with what `cc -E` makes. `typedefs` is a list of symbols
;; for the types that are already known. Raises a ParsecError for a syntax error.
(def (parse-c input typedefs: (typedefs []))
  => TranslationUnit
  (: (run <TranslationUnit> input typedefs) TranslationUnit))

;; One expression, for the whole input
(def (parse-c-expression input typedefs: (typedefs []))
  (run <WholeExpression> input typedefs))

(def-parsec <WholeExpression>
  e <- <Expression>
  <EndOfInput>
  (.return e))
