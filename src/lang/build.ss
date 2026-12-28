#!/usr/bin/env gxi
;; -*- Gerbil -*-

(import :std/build-script
        :std/make)

(defbuild-script
  `(;; Gerbil variants. Polydactyl needs foreground due to using _gambit# at phi 1.
    (gxc: "gerbil/polydactyl" ,@(include-gambit-sharp))
    ;; #lang :javascript
    "javascript/parser/unicode"
    "javascript/parser/ast"
    "javascript/parser/lexical"
    "javascript/parser/cover"
    "javascript/parser/syntax"
    "javascript/parser/grammar"
    "javascript/parser/regular-expression"
    "javascript/parser/early-errors"
    "javascript/parser"
    "javascript/unicode"
    "javascript/pattern"
    "javascript/normalize"
    "javascript/ordered"
    "javascript/object"
    "javascript/operator"
    "javascript/runtime"
    "javascript/cache"
    "javascript/promise"
    "javascript/types"
    "javascript/compiler"
    "javascript/reader"
    "javascript/builtins/define"
    "javascript/builtins/object"
    "javascript/builtins/array"
    "javascript/builtins/text"
    "javascript/builtins/regexp"
    "javascript/builtins/reflect"
    "javascript/builtins/date"
    "javascript/builtins/binary"
    "javascript/builtins/data"
    "javascript/builtins/global"
    "javascript/builtins"
    "javascript"
    "javascript/repl"
    ;; C: the parser, and (import (c "header.h"))
    "c/parser/ast"
    "c/parser/lexical"
    "c/parser/syntax"
    "c/parser/grammar"
    "c/parser"
    "c/unbound"
    "c/header"
    "c/ffi"
    "c/import"
    ;; #lang :c
    "c/types"
    "c/common"
    "c/memory"
    "c/runtime"
    "c/library"
    "c/compiler"
    "c/reader"
    "c"
    )
  libdir: (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
  debug: 'src)
