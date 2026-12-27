;;; -*- Gerbil -*-
;;; The navigation of the documentation, for doc/make-doc.ss, which reads it as data.
;;;
;;; source-url: base for links to code and other files in the checkout.
;;; exclude: skip these files or entire subtrees before collecting pages.
;;; ids: preserve a published URL when a source moves.
;;; paths: place a source subtree in the navigation independently of its URLs.
;;; sections: (id title (page ...)) in reading order. Unlisted chapters follow
;;; in alphabetical order. A section without a landing page opens its first chapter.
((source-url . "https://git.cons.io/mighty-gerbils/gerbil/src/tag/v0.19/")
 (exclude "src/notes")
 (paths
  ("std" . "std")
  ("gerbil/core" . "gerbil/prelude")
  ("gerbil/expander" . "gerbil/expander")
  ("gerbil/js" . "javascript")
  ("gambit" . "gerbil/gambit")
  ("gambit-doc/c-interface" . "gerbil/c-interface")
  ("gambit-doc" . "gerbil/gambit"))
 (ids
  ("src/gambit-doc/c-interface.md" . "gambit/c-interface")
  ("src/gambit-doc/character-sets.md" . "gerbil/runtime/character-sets")
  ("src/gambit-doc/characters-and-strings.md" . "gerbil/runtime/characters-and-strings")
  ("src/gambit-doc/debugging.md" . "gerbil/runtime/debugging")
  ("src/gambit-doc/exceptions.md" . "gerbil/runtime/exceptions")
  ("src/gambit-doc/host-environment.md" . "gerbil/runtime/host-environment")
  ("src/gambit-doc/loading.md" . "gambit/loading")
  ("src/gambit-doc/numbers.md" . "gerbil/runtime/numbers")
  ("src/gambit-doc/objects.md" . "gerbil/runtime/objects")
  ("src/gambit-doc/pairs-and-lists.md" . "gerbil/runtime/pairs-and-lists")
  ("src/gambit-doc/ports.md" . "gerbil/runtime/ports")
  ("src/gambit-doc/readtables.md" . "gerbil/runtime/readtables")
  ("src/gambit-doc/runtime-options.md" . "gambit/runtime-options")
  ("src/gambit-doc/syntax.md" . "gambit/syntax")
  ("src/gambit-doc/tables.md" . "gerbil/runtime/tables")
  ("src/gambit-doc/threads.md" . "gerbil/runtime/threads")
  ("src/gambit-doc/vectors.md" . "gerbil/runtime/vectors")
  ("src/gerbil/core/README.md" . "gerbil/prelude")
  ("src/gerbil/core/core-expander-syntax.md" . "gerbil/prelude/core-expander-syntax")
  ("src/gerbil/core/macros.md" . "gerbil/prelude/macros")
  ("src/gerbil/core/runtime-bindings.md" . "gerbil/prelude/runtime-bindings")
  ("src/gerbil/expander/ast.md" . "gerbil/runtime/syntax-objects")
  ("src/guide/README.md" . "guide/installation")
  ("src/std/db/connpool.md" . "std/db/conpool")
  ("src/std/db/db.md" . "std/db/dbi")
  ("src/std/encoding/hex.md" . "std/text/hex")
  ("src/std/encoding/json.md" . "std/text/json")
  ("src/std/encoding/protobuf.md" . "std/protobuf")
  ("src/std/encoding/utf16.md" . "std/text/utf16")
  ("src/std/encoding/utf32.md" . "std/text/utf32")
  ("src/std/error.md" . "std/errors")
  ("src/std/io.md" . "std/stdio")
  ("src/std/iter.md" . "std/iterators")
  ("src/std/net/mime.md" . "std/mime")
  ("src/std/text/markup.md" . "std/markup")
  ("src/std/text/markup/sxml.md" . "std/markup/sxml")
  ("src/std/text/markup/sxml/html.md" . "std/markup/sxml/html")
  ("src/std/text/markup/sxml/xml.md" . "std/markup/sxml/xml")
  ("src/std/text/parser.md" . "std/parser")
  ("src/std/text/parser/char-set.md" . "std/text/char-set")
  ("src/std/text/parser/ll1.md" . "std/parser/ll1")
  ("src/tutorial/lang/README.md" . "tutorials/languages"))
 (sections
  ("guide" "Guide"
   ("guide/installation" "guide/intro" "guide/getting-started"
    "guide/module-system" "guide/object-system" "guide/type-system" "guide/type-semantics"
    "guide/eval" "guide/ffi" "guide/shell" "guide/emacs" "guide/env-vars"
    "guide/package-manager" "guide/docker" "guide/cross-platform-binaries" "guide/macos" "guide/homebrew" "guide/nix"
    "guide/r7rs" "guide/srfi" "guide/hacking-on-the-stdlib" "guide/community"))
  ("tutorials" "Tutorials"
   ("tutorials/webapp" "tutorials/fullstack" "tutorials/httpd" "tutorials/ensemble"
    "tutorials/javascript" "tutorials/languages" "tutorials/proxy" "tutorials/kvstore"))
  ("reference" "Reference"
   ("gerbil" "gerbil/prelude" "gerbil/runtime" "gerbil/expander" "gerbil/interpreter" "gerbil/compiler" "gambit" "gambit/c-interface"
    "std" "tools" "dev" "gerbil/js"
    "dev/build" "dev/test" "dev/debug" "dev/profiler" "dev/optimizing"
    "dev/bach" "dev/bootstrap" "dev/release"
    "gerbil/prelude/macros" "gerbil/prelude/core-expander-syntax"
    "gerbil/core/definitions" "gerbil/core/control" "gerbil/core/data"
    "gerbil/core/patterns" "gerbil/core/objects" "gerbil/core/interfaces" "gerbil/core/contracts"
    "gerbil/core/templates" "gerbil/core/transformers" "gerbil/core/modules"
    "gerbil/core/expansion" "gerbil/prelude/runtime-bindings"
    "gerbil/runtime/MOP" "gerbil/runtime/c3" "gerbil/runtime/interfaces"
    "gerbil/runtime/syntax-objects" "gerbil/expander/syntax-objects"
    "gerbil/expander/identifiers" "gerbil/expander/utilities" "gerbil/expander/syntax-errors"
    "tools/gxi" "tools/gxc" "tools/gxrun" "tools/gxpkg" "tools/gxtest" "tools/gxprof"
    "tools/gxdoc" "tools/gxtags" "tools/gxhttpd" "tools/gxensemble"))
  ("release-notes" "Release Notes" ("release-notes/v0.19" "release-notes/porting-to-v0.19"))))
