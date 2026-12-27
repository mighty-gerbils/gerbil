#!/bin/sh
# Compile programs with the installed package: to C, as a project, and to JavaScript.
set -eu
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
export HOME="$dir" GERBIL_PATH="$dir/.gerbil"
cd "$dir"

gerbil version

cat > hello.ss <<'END'
(import :std/crypto/digest :std/net/ssl :std/db/sqlite)
(export main)
(def (main . args)
  (displayln "hello " (u8vector-length (sha256 (string->utf8 "gerbil")))))
END
gxc -exe -o hello hello.ss
[ "$(./hello)" = "hello 32" ]

mkdir project
(cd project && gerbil new -p me -n app && gerbil build)
[ -x "$GERBIL_PATH/bin/app" ]

gsc=$(dirname "$(readlink -f "$(command -v gxc)")")/gsc
printf '(display "hello\\n")\n' > js.scm
"$gsc" -target js -exe -o hello.js js.scm
[ "$(node hello.js)" = hello ]

echo "The Guix package works"
