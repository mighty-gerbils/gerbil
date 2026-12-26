#!/bin/sh
# © Gerbil contributors
# Tests for build.sh's seeding of Gambit's bootstrap from the committed C:
# gambit_seed_restore and gambit_seed_record, run in a throwaway Git
# repository that stands in for src/gambit.  Usage: ./build-seed-test.sh
set -u
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
# the helpers and what they use, taken out of build.sh
{ sed -n '/^feedback_err()/,/^}/p;/^feedback_low()/,/^}/p' "$here/build.sh"
  sed -n '/^GAMBIT_SEED=/,/^build_gambit()/p' "$here/build.sh" | sed '$d'
} > "$work/seed.sh"
. "$work/seed.sh"
cd "$work"

failures=0
G=gambit F=gsc/_one.c F2=lib/_two.c

fresh() {
  rm -rf $G && mkdir -p $G/gsc $G/gsi $G/lib &&
  (cd $G && git init -q && git config user.email t@t && git config user.name t &&
   echo original > $F && echo original > $F2 && echo original > gsi/_three.c &&
   git add . && git commit -qm seed)
}
mark() { (cd $G && git update-index --skip-worktree -- $F $F2 gsi/_three.c); }
build() { echo generated > $G/$F; echo generated > $G/$F2; mark; }
content() { cat $G/$F; }
staged() { (cd $G && git diff --cached --quiet HEAD -- $F) && echo no || echo yes; }

# name, expected status, expected content of $F, then the setup
check() {
  name=$1 want_status=$2 want=$3; shift 3
  fresh; "$@"
  ( gambit_seed_restore ) > out 2>&1; status=$?
  got=$(content 2>/dev/null || echo missing)
  if [ "$status" = "$want_status" ] && [ "$got" = "$want" ]; then
    echo "ok   $name"
  else
    echo "FAIL $name: status $status (want $want_status), $F is $got (want $want)"
    sed 's/^/     /' out
    failures=$((failures + 1))
  fi
}

clean() { :; }
recorded() { build; gambit_seed_record; }
unrecorded() { build; }
edited_after() { build; gambit_seed_record; echo private > $G/$F; }
private_marked() { mark; echo private > $G/$F; }
unstaged() { echo private > $G/$F; }
beside() { recorded; (cd $G && git update-index --no-skip-worktree -- $F2); echo private > $G/$F2; }
staged_only() { echo private > $G/$F; (cd $G && git add $F); echo original > $G/$F; }
staged_edit() { echo private > $G/$F; (cd $G && git add $F); }
deleted() { rm $G/$F; }
twice() { recorded; ( gambit_seed_restore ) >/dev/null 2>&1; build; gambit_seed_record; }

check "clean checkout" 0 original clean
check "C our recorded build wrote" 0 original recorded
check "a second recorded build" 0 original twice
check "C of a build with no record (before records)" 1 generated unrecorded
check "marked, edited, no record" 1 private private_marked
check "marked, edited after a recorded build" 1 private edited_after
check "unstaged edit" 1 private unstaged
check "unstaged edit beside recorded C" 1 generated beside
check "staged edit" 1 private staged_edit
check "staged edit, worktree as committed" 1 original staged_only
[ "$(staged)" = yes ] && echo "ok   staged edit kept in the index" ||
  { echo "FAIL staged edit lost from the index"; failures=$((failures + 1)); }
check "deleted" 1 missing deleted

# a source tarball: no .git, nothing restored or recorded
fresh; echo private > $G/$F; rm -rf $G/.git
if ( gambit_seed_restore && gambit_seed_record ) > out 2>&1 && [ "$(content)" = private ]; then
  echo "ok   no .git"
else
  echo "FAIL no .git"; sed 's/^/     /' out; failures=$((failures + 1))
fi

[ $failures = 0 ] && echo "all ok" || echo "$failures FAILED"
[ $failures = 0 ]
