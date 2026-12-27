#!/bin/sh
# Writes name.txt for each program here (or those named): what it prints when gcc compiles it
cd "$(dirname "$0")"
[ $# -gt 0 ] || set -- $(grep -l '^int main' *.c | sed 's/\.c$//')
for name; do
  { echo; tail -n +2 "$name.c"; } | ${CC:-gcc} -std=gnu17 -w -O0 -fwrapv -x c - -x none -lm -o /tmp/lang-c-$$ &&
    /tmp/lang-c-$$ > "$name.txt"
  rm -f /tmp/lang-c-$$
done
