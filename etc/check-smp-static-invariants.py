#!/usr/bin/env python3
"""Static C & build-artifact SMP safety verifier for Gerbil/Gambit builds.

Catches low-level macro/lock hazards at compile time before tests even run:
  1. Zero unexpanded Gambit '#' macros (`___G_macro_2d_*`) in runtime/stdlib static C.
  2. Primitive-lock critical sections (`___PRIMITIVELOCK` .. `___PRIMITIVEUNLOCK`)
     in stdlib static C must be compiled with `(declare (not safe) (not interrupts-enabled))`:
       - ZERO checked `___DIRECTSTRUCTUREREF` / `___DIRECTSTRUCTURESET` (prevents sentinel
         TypeException crashes like Bug A in `std/sync/nursery.ss`).
       - ZERO `___POLL(` interrupt checkpoints while the primitive spinlock is held
         (prevents async thread-termination lock leaks).
       - Every procedure with `___PRIMITIVELOCK(` must contain a matching `___PRIMITIVEUNLOCK(`.
  3. Whole-program CFG anonymous-mutex non-interruptibility gate (`std__*.c`):
     Tracks live anonymous-mutex ownership (`macro-mutex-lock-anonymously!` setting slot 8
     to `not-owned` through `macro-mutex-unlock!` / `##mutex-signal-and-condvar-wait!`):
       - ZERO direct `___POLL(` checkpoints while an anonymous mutex is held.
       - ZERO calls to any `___POLL`-bearing procedure (or `thread-yield!`/`raise`/`error`)
         while an anonymous mutex is held (prevents permanent lock leak under async interrupt).
  4. Build-artifact freshness invariants (`--check-build`):
       - Zero stray `*_.c` in `build/lib/static/`.
       - Zero `scm > c` or `c > o` in `build/lib/static/`.
       - Zero missing or stale `.o1*` for any `.scm` in `build/lib/std/`.
"""

from __future__ import annotations

import argparse
import glob
import os
import re
import sys
from collections import deque
from pathlib import Path


PROC_SPLIT_RE = re.compile(r"#define\s+___PH_PROC\s+(\S+)")
LOCK_RE = re.compile(r"\b___PRIMITIVELOCK\s*\(")
UNLOCK_RE = re.compile(r"\b___PRIMITIVEUNLOCK\s*\(")
DIRECT_STRUCT_RE = re.compile(r"\b___DIRECTSTRUCTURE(?:REF|SET)\s*\(")
POLL_RE = re.compile(r"\b___POLL\s*\(")
UNEXPANDED_MACRO_RE = re.compile(r"\b___G_macro_2d_[A-Za-z0-9_]+")

GLBL_RE = re.compile(r"___DEF_GLBL\((___L_[A-Za-z0-9_]+)\)")
SLBL_RE = re.compile(r"___DEF_SLBL\((\d+),(___L_[A-Za-z0-9_]+)\)")
GOTO_RE = re.compile(r"___GOTO\((___L_[A-Za-z0-9_]+)\)")
SET_R0_LBL_RE = re.compile(r"___SET_R0\(___LBL\((\d+)\)\)")
JUMP_INT_RE = re.compile(r"___JUMPINT\([^,]+,[^,]+,(___L_[A-Za-z0-9_]+)\)")
JUMP_GLO_RE = re.compile(r"___JUMPGLO(?:SAFE|NOTSAFE)\([^,]+,[^,]+,(___G_[A-Za-z0-9_]+)\)")

ANON_LOCK_SET_RE = re.compile(r"___UNCHECKEDSTRUCTURESET\([^,]+,___SYM_not_2d_owned,___FIX\(8L\)")
ANON_UNLOCK_SET_RE = re.compile(r"___UNCHECKEDSTRUCTURESET\([^,]+,___SYM_not_2d_abandoned,___FIX\(8L\)")

MUTEX_LOCK_OOL_SET = {
    "___G__23__23_mutex_2d_lock_2d_out_2d_of_2d_line_21_",
    "___G__23__23_mutex_2d_lock_2d_anonymously_2d_out_2d_of_2d_line_21_",
    "___G__23__23_mutex_2d_lock_2d_unlocked_2d_owner_2d_out_2d_of_2d_line_21_",
    "___G_std_2f_sync_2f_mutex_2d_guard_23__25_mx_2d_trylock_2d_owned_21_",
    "___G_____runtime_2d_mx_2d_trylock_2d_into_21_",
}
ANON_MUTEX_OOL = "___G__23__23_mutex_2d_lock_2d_anonymously_2d_out_2d_of_2d_line_21_"
MUTEX_UNLOCK_OOL = "___G__23__23_mutex_2d_unlock_2d_out_2d_of_2d_line_21_"
MUTEX_CONDVAR_WAIT = "___G__23__23_mutex_2d_signal_2d_and_2d_condvar_2d_wait_21_"

OWNED_MUTEX_ENFORCED_PREFIXES = (
    "std__",
    "gerbil__runtime__",
    "gerbil__compiler__",
)

FORBIDDEN_IN_ANON_LOCK = {
    "___G_thread_2d_yield_21_",
    "___G__23__23_thread_2d_yield_21_",
    "___G_raise",
    "___G_error",
}

UNIFIED_SMP_CONDVAR_MODULES = frozenset(
    {
        "gerbil__runtime__loader.c",
        "gerbil__runtime__init.c",
        "gerbil__compiler__base.c",
        "std__sync__barrier.c",
        "std__sync__channel.c",
        "std__sync__completion.c",
        "std__sync__nursery.c",
        "std__sync__rwlock.c",
        "std__sync__semaphore.c",
        "std__sync__wg.c",
        "std__actor__interaction.c",
        "std__actor__nursery.c",
        "std__db__connpool.c",
        "std__net__http__server__server.c",
        "std__os__device.c",
    }
)

RAW_ATOMIC_STRUCT_HEAD_RE = re.compile(r"\(\s*__atomic-struct-(?:ref|set!|cas!)\b")
RAW_ATOMIC_FENCE_NUM_RE = re.compile(r"\(\s*__atomic-fence!\s+[0-9]+\s*\)")
RAW_CONDVAR_PRIM_RE = re.compile(
    r"(?:##mutex-signal-and-condvar-wait!|##condvar-signal-no-reschedule!)"
)
NUMERIC_TOKEN_RE = re.compile(r"(?:^|[\s(])[0-9]+(?:[\s)]|$)")

# Engineering Iron-Law Gates (Rules 4a, 4b, 4c):
#   4a: Zero hardcoded host paths, hardcoded SMP core counts, or duplicated mask literals.
#   4b: Native semantics only -- zero secondary reinvention (dummy mutex fences, shell SMP wrappers).
#   4c: Zero AI defensive programming bloat (silent exception swallowers in core modules).
HARDCODED_HOST_PATH_RE = re.compile(r'"(?:/Users/|/home/|/opt/homebrew/|/Volumes/)')
HARDCODED_CVMR_LITERAL_RE = re.compile(r"\(\s*##cvmr\s+[0-9]+\s*\)")
HARDCODED_SUBPROC_MULTI_P_RE = re.compile(r'"-:p[2-9][0-9]*"')
HARDCODED_SHARD_MASK_RE = re.compile(r"\(\s*def\s+\+optimizer-shard-mask\+\s+[0-9]+\s*\)")
DUMMY_MUTEX_FENCE_RE = re.compile(
    r"\(\s*with-lock\s+\S+\s+(?:void|\(\s*lambda\s*\(\s*\)\s*(?:\(\s*void\s*\)|#!void)\s*\))\s*\)"
)
GERBIL_BUILD_ENV_RE = re.compile(r"\bGERBIL_BUILD_[A-Z0-9_]+\b")
ALLOWED_GERBIL_BUILD_ENVS = frozenset(
    {
        "GERBIL_BUILD_CORES",
        "GERBIL_BUILD_PREFIX",
        "GERBIL_BUILD_TARGET",
        "GERBIL_BUILD_DEBUG",
        "GERBIL_BUILD_VERBOSE",
        "GERBIL_BUILD_OPTIMIZED",
        "GERBIL_BUILD_RELEASE",
        "GERBIL_BUILD_FLAGS",
        "GERBIL_BUILD_AOT_TOOLS",
        "GERBIL_BUILD_NOOPT",
    }
)
SILENT_SWALLOW_LAMBDA_RE = re.compile(
    r"\(\s*with-catch\s+\(\s*lambda\s*\([^)]*\)\s*(?:#f|#!void|\(\s*void\s*\)|\[\])\s*\)"
)
SILENT_SWALLOW_FALSE_RE = re.compile(r"\(\s*with-catch\s+false\b")

STRICT_NO_SWALLOW_PREFIXES = (
    "gerbil/expander/",
    "gerbil/runtime/",
    "std/sync/",
)
STRICT_NO_SWALLOW_FILES = frozenset(
    {
        "gerbil/compiler/base.ss",
        "gerbil/compiler/compile.ss",
        "gerbil/compiler/method.ss",
        "gerbil/compiler/optimize.ss",
        "gerbil/compiler/optimize-base.ss",
        "gerbil/compiler/optimize-top.ss",
        "gerbil/compiler/optimize-call.ss",
        "gerbil/compiler/optimize-spec.ss",
        "gerbil/compiler/optimize-xform.ss",
        "gerbil/compiler/optimize-ann.ss",
    }
)


def extract_balanced_sexp(text: str, start: int) -> str:
    """Extract a balanced Scheme S-expression starting at `(` index `start`."""
    depth = 0
    in_str = False
    escape = False
    i = start
    n = len(text)
    while i < n:
        ch = text[i]
        if in_str:
            if escape:
                escape = False
            elif ch == "\\":
                escape = True
            elif ch == '"':
                in_str = False
        elif ch == '"':
            in_str = True
        elif ch == "#" and i + 2 < n and text[i + 1] == "\\":
            i += 2
        elif ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
            if depth == 0:
                return text[start : i + 1]
        i += 1
    return text[start:]


def strip_scheme_comments(text: str) -> str:
    """Remove Scheme line comments while preserving string literals and `#\\;` chars."""
    out: list[str] = []
    in_str = False
    escape = False
    i = 0
    n = len(text)
    while i < n:
        ch = text[i]
        if in_str:
            out.append(ch)
            if escape:
                escape = False
            elif ch == "\\":
                escape = True
            elif ch == '"':
                in_str = False
            i += 1
        elif ch == '"':
            in_str = True
            out.append(ch)
            i += 1
        elif ch == "#" and i + 2 < n and text[i + 1] == "\\":
            out.append(text[i : i + 3])
            i += 3
        elif ch == ";":
            while i < n and text[i] != "\n":
                i += 1
        else:
            out.append(ch)
            i += 1
    return "".join(out)


def check_source_file(rel_path: str, text: str) -> list[str]:
    """Rule 3k: enforce zero magic struct-slot offsets/order codes and single-authority SMP condvars."""
    errors: list[str] = []
    cleaned = strip_scheme_comments(text)

    allow_struct_def = rel_path in (
        "gerbil/runtime/util.ss",
        "std/sync/atomic.ss",
    )
    allow_runtime_named_struct = rel_path in (
        "gerbil/runtime/mop.ss",
        "gerbil/runtime/interface.ss",
    )
    allow_condvar_authority = rel_path in (
        "gerbil/runtime/smp-sync-impl.ss",
        "std/sync/mutex-guard.ss",
    )

    if not allow_struct_def:
        for m in RAW_ATOMIC_STRUCT_HEAD_RE.finditer(cleaned):
            ln = cleaned.count("\n", 0, m.start()) + 1
            full_call = extract_balanced_sexp(cleaned, m.start())
            if not allow_runtime_named_struct:
                errors.append(
                    f"src/{rel_path}:L{ln}: forbidden raw `{full_call.strip()}` "
                    f"(use compile-time MOP `struct-atomic-{{ref,set!,swap!,cas!}}` from `:std/sync/atomic`)"
                )
            else:
                # Runtime bootstrap files (`mop.ss`, `interface.ss`) must use named slot
                # macros + `(__memory-order-code ...)` rather than numeric literals.
                args_str = full_call[m.end() - m.start() : -1]
                if NUMERIC_TOKEN_RE.search(args_str):
                    errors.append(
                        f"src/{rel_path}:L{ln}: numeric literal in runtime `{full_call.strip()}` "
                        f"(use named slot macro + `(__memory-order-code ...)`)"
                    )

        for m in RAW_ATOMIC_FENCE_NUM_RE.finditer(cleaned):
            ln = cleaned.count("\n", 0, m.start()) + 1
            errors.append(
                f"src/{rel_path}:L{ln}: forbidden numeric fence `{m.group(0).strip()}` "
                f"(use `(atomic-fence! <order>)` or `(__atomic-fence! (__memory-order-code ...))`)"
            )

    if not allow_condvar_authority:
        for m in RAW_CONDVAR_PRIM_RE.finditer(cleaned):
            ln = cleaned.count("\n", 0, m.start()) + 1
            errors.append(
                f"src/{rel_path}:L{ln}: forbidden direct `{m.group(0)}` outside single-authority modules "
                f"(use `__runtime-cv-*!` in `gerbil/runtime/util.ss` or `%cv-*!` in `:std/sync/mutex-guard`)"
            )

    # Rule 4a (Zero Hardcoded Design): forbid host paths, hardcoded core counts, and magic mask duplicates.
    for m in HARDCODED_HOST_PATH_RE.finditer(cleaned):
        ln = cleaned.count("\n", 0, m.start()) + 1
        errors.append(
            f"src/{rel_path}:L{ln}: [Rule 4a] hardcoded host path prefix `{m.group(0)}` "
            f"(derive paths dynamically via `(gerbil-home)` / `(gerbil-path)` / env)"
        )
    for m in HARDCODED_CVMR_LITERAL_RE.finditer(cleaned):
        ln = cleaned.count("\n", 0, m.start()) + 1
        errors.append(
            f"src/{rel_path}:L{ln}: [Rule 4a] hardcoded core count `{m.group(0).strip()}` "
            f"(derive target dynamically from `cores` and `(##cpu-count)`)"
        )
    for m in HARDCODED_SUBPROC_MULTI_P_RE.finditer(cleaned):
        ln = cleaned.count("\n", 0, m.start()) + 1
        errors.append(
            f"src/{rel_path}:L{ln}: [Rule 4a] hardcoded multi-core subprocess flag `{m.group(0)}` "
            f"(pin single-job subprocesses to `\"-:p1\"` or derive dynamically)"
        )
    for m in HARDCODED_SHARD_MASK_RE.finditer(cleaned):
        ln = cleaned.count("\n", 0, m.start()) + 1
        errors.append(
            f"src/{rel_path}:L{ln}: [Rule 4a] hardcoded shard mask literal `{m.group(0).strip()}` "
            f"(derive via `(fx1- +optimizer-shard-count+)`)"
        )

    # Rule 4b (Native Semantics / Zero Secondary Reinvention): forbid dummy mutex fences
    # and invented non-native GERBIL_BUILD_* toggle env vars.
    for m in DUMMY_MUTEX_FENCE_RE.finditer(cleaned):
        ln = cleaned.count("\n", 0, m.start()) + 1
        errors.append(
            f"src/{rel_path}:L{ln}: [Rule 4b] dummy mutex fence `{m.group(0).strip()}` "
            f"(use native `(__atomic-fence! (__memory-order-code release))`)"
        )
    for m in GERBIL_BUILD_ENV_RE.finditer(cleaned):
        env_name = m.group(0)
        if env_name not in ALLOWED_GERBIL_BUILD_ENVS:
            ln = cleaned.count("\n", 0, m.start()) + 1
            errors.append(
                f"src/{rel_path}:L{ln}: [Rule 4b] non-native env var `{env_name}` "
                f"(use native semantics; do not invent extra GERBIL_BUILD_* toggles)"
            )

    # Rule 4c (Zero AI Defensive Programming Bloat): forbid silent exception swallowers in core modules.
    is_strict_core = (
        any(rel_path.startswith(p) for p in STRICT_NO_SWALLOW_PREFIXES)
        or rel_path in STRICT_NO_SWALLOW_FILES
    )
    if is_strict_core:
        for m in SILENT_SWALLOW_LAMBDA_RE.finditer(cleaned):
            ln = cleaned.count("\n", 0, m.start()) + 1
            errors.append(
                f"src/{rel_path}:L{ln}: [Rule 4c] silent exception swallower `{m.group(0).strip()}` "
                f"in core module (let invariant violations surface instead of masking them)"
            )
        if not rel_path.startswith("gerbil/runtime/"):
            for m in SILENT_SWALLOW_FALSE_RE.finditer(cleaned):
                ln = cleaned.count("\n", 0, m.start()) + 1
                errors.append(
                    f"src/{rel_path}:L{ln}: [Rule 4c] silent `(with-catch false ...)` "
                    f"in core module (let invariant violations surface instead of masking them)"
                )

    return errors


def check_source_invariants(src_root: Path) -> tuple[int, list[str]]:
    """Scan `src/gerbil/{runtime,expander,compiler}`, `src/std`, `src/tools`, and `src/build.sh`."""
    errors: list[str] = []
    scanned = 0
    excluded_prefixes = ("std/control/", "std/ensemble/")
    roots = [
        src_root / "gerbil" / "runtime",
        src_root / "gerbil" / "expander",
        src_root / "gerbil" / "compiler",
        src_root / "std",
        src_root / "tools",
    ]
    for root in roots:
        if not root.is_dir():
            continue
        for ss_path in sorted(root.rglob("*.ss")):
            rel = ss_path.relative_to(src_root).as_posix()
            if ss_path.name.endswith("-test.ss"):
                continue
            if any(rel.startswith(p) for p in excluded_prefixes):
                continue
            scanned += 1
            text = ss_path.read_text(encoding="utf-8", errors="replace")
            errors.extend(check_source_file(rel, text))

    # Rule 4b: forbid shell-level SMP runtime wrappers and non-native GERBIL_BUILD_* toggles in src/build.sh.
    build_sh = src_root / "build.sh"
    if build_sh.is_file():
        sh_text = build_sh.read_text(encoding="utf-8", errors="replace")
        if "gxi_smp_opts" in sh_text:
            errors.append(
                "src/build.sh: [Rule 4b] forbidden shell SMP wrapper `gxi_smp_opts` "
                "(configure SMP runtime natively in Scheme via `##cvmr` / `##set-min-heap!`)"
            )
        for m in GERBIL_BUILD_ENV_RE.finditer(sh_text):
            env_name = m.group(0)
            if env_name not in ALLOWED_GERBIL_BUILD_ENVS:
                ln = sh_text.count("\n", 0, m.start()) + 1
                errors.append(
                    f"src/build.sh:L{ln}: [Rule 4b] non-native env var `{env_name}` "
                    f"(use native semantics; do not invent extra GERBIL_BUILD_* toggles)"
                )
    return scanned, errors


def build_poll_map(c_files: list[Path]) -> dict[str, bool]:
    """Pass 1: map every Gambit procedure label & global symbol to whether it has ___POLL(."""
    poll_map: dict[str, bool] = {}
    for path in c_files:
        text = path.read_text(encoding="utf-8", errors="replace")
        matches = list(PROC_SPLIT_RE.finditer(text))
        for idx, m in enumerate(matches):
            start = m.start()
            end = matches[idx + 1].start() if idx + 1 < len(matches) else len(text)
            body = text[start:end]
            has_poll = POLL_RE.search(body) is not None
            for gm in GLBL_RE.finditer(body):
                lbl = gm.group(1)
                poll_map[lbl] = has_poll
                if lbl.startswith("___L_"):
                    poll_map["___G_" + lbl[5:]] = has_poll
    return poll_map


def check_anon_mutex_cfg(
    file_name: str,
    proc_name: str,
    body: str,
    poll_map: dict[str, bool],
) -> list[str]:
    """Rule 3: basic-block CFG check that no ___POLL or interruptible callee runs under internal mutex."""
    is_enforced_owned = any(file_name.startswith(p) for p in OWNED_MUTEX_ENFORCED_PREFIXES)
    has_anon = (
        ANON_LOCK_SET_RE.search(body) is not None
        or ANON_MUTEX_OOL in body
    )
    if is_enforced_owned and has_anon:
        return [
            f"{file_name}:{proc_name}: forbidden anonymous mutex (`macro-mutex-lock-anonymously!`) "
            f"in SMP sync primitive (use `:std/sync/mutex-guard` owned mutex guard)"
        ]
    # Note: for owned mutexes acquired via `%mx-trylock-owned!`, the return value is
    # boolean (#t on acquired, #f on contended); only direct anonymous locks or
    # unconditional `macro-mutex-lock!` hold unconditionally after acquisition.
    has_uncond_lock = (
        ANON_LOCK_SET_RE.search(body) is not None
        or "___G__23__23_mutex_2d_lock_2d_unlocked_2d_owner_2d_out_2d_of_2d_line_21_" in body
    )
    if not has_uncond_lock:
        return []

    lines = body.splitlines()
    blocks: list[tuple[str, list[tuple[int, str]]]] = []
    lbl_to_idx: dict[str, int] = {}
    slbl_num_to_lbl: dict[str, str] = {}

    cur_lbl = "__entry__"
    cur_lines: list[tuple[int, str]] = []
    for rel_ln, line in enumerate(lines, start=1):
        sm = SLBL_RE.search(line)
        gm = GLBL_RE.search(line)
        new_lbl = None
        if sm:
            slbl_num_to_lbl[sm.group(1)] = sm.group(2)
            new_lbl = sm.group(2)
        elif gm:
            new_lbl = gm.group(1)
        if new_lbl is not None:
            blocks.append((cur_lbl, cur_lines))
            cur_lbl = new_lbl
            cur_lines = []
        else:
            cur_lines.append((rel_ln, line))
    blocks.append((cur_lbl, cur_lines))

    for i, (lbl, _) in enumerate(blocks):
        lbl_to_idx[lbl] = i

    # Forward worklist over (block_idx, lock_held_on_entry).
    visited: set[tuple[int, bool]] = set()
    work: deque[tuple[int, bool]] = deque([(0, False)])
    errors: list[str] = []
    seen_errors: set[str] = set()

    def record(msg: str) -> None:
        if msg not in seen_errors:
            seen_errors.add(msg)
            errors.append(msg)

    def enqueue(lbl: str | None, held_val: bool) -> None:
        if lbl is not None and lbl in lbl_to_idx:
            st = (lbl_to_idx[lbl], held_val)
            if st not in visited:
                work.append(st)

    while work:
        bidx, held = work.popleft()
        if (bidx, held) in visited:
            continue
        visited.add((bidx, held))
        _, blines = blocks[bidx]

        cur_held = held
        pending_ret: str | None = None
        prev_was_if = False
        terminated = False

        for rel_ln, line in blines:
            stripped = line.strip()
            if ANON_LOCK_SET_RE.search(line):
                cur_held = True
            elif ANON_UNLOCK_SET_RE.search(line):
                cur_held = False

            if cur_held and POLL_RE.search(line):
                record(
                    f"{file_name}:{proc_name}+L{rel_ln}: direct ___POLL inside anonymous mutex"
                )

            rm = SET_R0_LBL_RE.search(line)
            if rm:
                pending_ret = slbl_num_to_lbl.get(rm.group(1))

            gm = GOTO_RE.search(line)
            if gm:
                enqueue(gm.group(1), cur_held)
                if not prev_was_if:
                    terminated = True
                    break
                prev_was_if = False
                continue

            ji = JUMP_INT_RE.search(line)
            jg = JUMP_GLO_RE.search(line)
            target = ji.group(1) if ji else (jg.group(1) if jg else None)
            if target is not None:
                if target in MUTEX_LOCK_OOL_SET and target not in (
                    "___G_std_2f_sync_2f_mutex_2d_guard_23__25_mx_2d_trylock_2d_owned_21_",
                    "___G_____runtime_2d_mx_2d_trylock_2d_into_21_",
                ):
                    enqueue(pending_ret, True)
                elif target in (MUTEX_UNLOCK_OOL, MUTEX_CONDVAR_WAIT):
                    enqueue(pending_ret, False)
                else:
                    if cur_held:
                        if target in FORBIDDEN_IN_ANON_LOCK or poll_map.get(target) is True:
                            record(
                                f"{file_name}:{proc_name}+L{rel_ln}: interruptible/yielding call "
                                f"`{target}` inside anonymous mutex"
                            )
                    enqueue(pending_ret, cur_held)
                terminated = True
                break

            if "___JUMPRET(" in line or "___END_P_COD" in line:
                terminated = True
                break

            prev_was_if = stripped.startswith("___IF(")

        if not terminated and bidx + 1 < len(blocks):
            st = (bidx + 1, cur_held)
            if st not in visited:
                work.append(st)

    return errors


def check_c_file(
    path: Path,
    check_locks: bool,
    poll_map: dict[str, bool],
) -> list[str]:
    errors: list[str] = []
    text = path.read_text(encoding="utf-8", errors="replace")

    # 1. Unexpanded Gambit '#' macro references
    bad_macros = sorted(set(UNEXPANDED_MACRO_RE.findall(text)))
    if bad_macros:
        sample = ", ".join(bad_macros[:5])
        errors.append(f"{path.name}: unexpanded Gambit macro(s): {sample}")

    if not check_locks:
        return errors

    # 2 & 3. Primitive-lock and anonymous-mutex critical-section safety per C host procedure
    matches = list(PROC_SPLIT_RE.finditer(text))
    for idx, m in enumerate(matches):
        proc_name = m.group(1)
        start = m.start()
        end = matches[idx + 1].start() if idx + 1 < len(matches) else len(text)
        body = text[start:end]

        if LOCK_RE.search(body):
            if not UNLOCK_RE.search(body):
                errors.append(
                    f"{path.name}:{proc_name}: ___PRIMITIVELOCK without ___PRIMITIVEUNLOCK"
                )
            else:
                held = False
                for rel_ln, line in enumerate(body.splitlines(), start=1):
                    if LOCK_RE.search(line):
                        held = True
                    if held:
                        if DIRECT_STRUCT_RE.search(line):
                            errors.append(
                                f"{path.name}:{proc_name}+L{rel_ln}: checked ___DIRECTSTRUCTURE* "
                                f"inside ___PRIMITIVELOCK (missing `(declare (not safe))`?)"
                            )
                        if POLL_RE.search(line):
                            errors.append(
                                f"{path.name}:{proc_name}+L{rel_ln}: interrupt ___POLL "
                                f"inside ___PRIMITIVELOCK (missing `(declare (not interrupts-enabled))`?)"
                            )
                    if UNLOCK_RE.search(line):
                        held = False
                if held:
                    errors.append(
                        f"{path.name}:{proc_name}: ___PRIMITIVELOCK still held at procedure end"
                    )

        errors.extend(check_anon_mutex_cfg(path.name, proc_name, body, poll_map))

        # Rule 3b: every runtime helper in std__sync__mutex-guard.c (except module init)
        # must be 100% ___POLL-free so callers have zero interrupt window across owned mx ops.
        if path.name == "std__sync__mutex-guard.c" and not proc_name.endswith("_23_"):
            if POLL_RE.search(body):
                errors.append(
                    f"{path.name}:{proc_name}: ___POLL found in mutex-guard runtime helper"
                )

        # Rule 3c: std__sync__spinlock.c atomic lock/unlock helpers must be 100% ___POLL-free,
        # while %spin-safepoint! MUST keep ___POLL( and %spin-lock-slow! MUST either execute
        # ___POLL( (inlined safepoint) or call %spin-safepoint! on its unlocked retry path,
        # with ZERO ___POLL( on its acquired return block.
        if path.name == "std__sync__spinlock.c":
            if any(
                proc_name.endswith(s)
                for s in (
                    "_25_spin_2d_trylock_2d_into_21_",
                    "_25_spin_2d_burst_2d_into_21_",
                    "_25_spin_2d_unlock_2d_if_2d_held_21_",
                )
            ):
                if POLL_RE.search(body):
                    errors.append(
                        f"{path.name}:{proc_name}: ___POLL found in atomic spinlock helper"
                    )
            elif proc_name.endswith("_25_spin_2d_safepoint_21_"):
                if not POLL_RE.search(body):
                    errors.append(
                        f"{path.name}:{proc_name}: missing ___POLL STW-GC safepoint in %spin-safepoint!"
                    )
            elif proc_name.endswith("_25_spin_2d_lock_2d_slow_21_"):
                has_safepoint = (
                    POLL_RE.search(body) is not None
                    or "_25_spin_2d_safepoint_21_" in body
                )
                if not has_safepoint:
                    errors.append(
                        f"{path.name}:{proc_name}: missing ___POLL / %spin-safepoint! in %spin-lock-slow! (STW-GC AB-BA deadlock risk)"
                    )
                # Ensure the acquired-return block (target of ___IF(___EQP(___R1,___TRU))) is 100% ___POLL-free.
                m_acq = re.search(
                    r"___IF\(___EQP\(___R1,___TRU\)\)\s*\n\s*___GOTO\((___L_[A-Za-z0-9_]+)\)",
                    body,
                )
                if m_acq:
                    acq_lbl = m_acq.group(1)
                    idx_lbl = body.find(f"___DEF_GLBL({acq_lbl})")
                    if idx_lbl != -1:
                        acq_tail = body[idx_lbl:]
                        end_ret = acq_tail.find("___JUMPRET(")
                        acq_block = acq_tail[: end_ret + 32] if end_ret != -1 else acq_tail
                        if POLL_RE.search(acq_block):
                            errors.append(
                                f"{path.name}:{proc_name}: ___POLL found on acquired-return block `{acq_lbl}`"
                            )

        # Rule 3d: gerbil__runtime__util.c & gerbil__compiler__base.c atomic inline-lock,
        # owned-mutex, and condvar helpers must be 100% ___POLL-free, while
        # __inline-safepoint! MUST keep ___POLL( and __inline-lock-slow! MUST either
        # execute ___POLL( or call __inline-safepoint! on its unlocked retry path
        # with ZERO ___POLL( on its acquired return block.
        if path.name in ("gerbil__runtime__util.c", "gerbil__compiler__base.c"):
            if any(
                proc_name.endswith(s)
                for s in (
                    "_____inline_2d_lock_2d_owner_2d_dead_3f_",
                    "_____inline_2d_trylock_2d_into_21_",
                    "_____inline_2d_burst_2d_into_21_",
                    "_____inline_2d_unlock_2d_if_2d_held_21_",
                    "_____runtime_2d_abandoned_2d_mutex_2d_exc_3f_",
                    "_____runtime_2d_mx_2d_owned_2d_by_3f_",
                    "_____runtime_2d_mx_2d_trylock_2d_into_21_",
                    "_____runtime_2d_mx_2d_lock_2d_slow_21_",
                    "_____runtime_2d_mx_2d_lock_2d_into_21_",
                    "_____runtime_2d_mx_2d_unlock_2d_if_2d_held_21_",
                    "_____runtime_2d_cv_2d_wait_21_",
                    "_____runtime_2d_cv_2d_wait_2d_timeout_21_",
                    "_____runtime_2d_cv_2d_signal_21_",
                    "_____runtime_2d_cv_2d_broadcast_21_",
                )
            ):
                if POLL_RE.search(body):
                    errors.append(
                        f"{path.name}:{proc_name}: ___POLL found in runtime atomic lock/mutex helper"
                    )
            elif proc_name.endswith("_____inline_2d_safepoint_21_"):
                if not POLL_RE.search(body):
                    errors.append(
                        f"{path.name}:{proc_name}: missing ___POLL STW-GC safepoint in __inline-safepoint!"
                    )
            elif proc_name.endswith("_____inline_2d_lock_2d_slow_21_"):
                has_safepoint = (
                    POLL_RE.search(body) is not None
                    or "_____inline_2d_safepoint_21_" in body
                )
                if not has_safepoint:
                    errors.append(
                        f"{path.name}:{proc_name}: missing ___POLL / __inline-safepoint! in __inline-lock-slow! (STW-GC AB-BA deadlock risk)"
                    )
                m_acq = re.search(
                    r"___IF\(___EQP\(___R1,___TRU\)\)\s*\n\s*___GOTO\((___L_[A-Za-z0-9_]+)\)",
                    body,
                )
                if m_acq:
                    acq_lbl = m_acq.group(1)
                    idx_lbl = body.find(f"___DEF_GLBL({acq_lbl})")
                    if idx_lbl != -1:
                        acq_tail = body[idx_lbl:]
                        end_ret = acq_tail.find("___JUMPRET(")
                        acq_block = acq_tail[: end_ret + 32] if end_ret != -1 else acq_tail
                        if POLL_RE.search(acq_block):
                            errors.append(
                                f"{path.name}:{proc_name}: ___POLL found on acquired-return block `{acq_lbl}`"
                            )

        # Rule 3e: gerbil__runtime__control.c `__with-unwind-protect!` normal-exit
        # claim and exception-handler claim paths must be 100% ___POLL-free so an
        # async interrupt cannot skip or duplicate cleanup.
        if path.name == "gerbil__runtime__control.c" and proc_name == "___H_____with_2d_unwind_2d_protect_21_":
            # Everything from the post-K return label (first ___DEF_SLBL after
            # ___JUMPGENNOTSAFE calling K) through procedure end is either the
            # normal-exit claim or the exception-handler claim -- must have 0 ___POLL(.
            k_call = re.search(r"___JUMPGENNOTSAFE\(___SET_NARGS\(0\),___CLO\(___R4,\d+\)\)", body)
            if k_call:
                post_k = body[k_call.end():]
                if POLL_RE.search(post_k):
                    errors.append(
                        f"{path.name}:{proc_name}: ___POLL found in post-K normal-exit or exception-handler claim path"
                    )

        # Rule 3f/3h/3j (Unified SMP Condvar & Mutex Gate): all 15 SMP condvar
        # modules across runtime, compiler, and stdlib must NEVER call bare Gambit
        # `mutex-lock!`, `mutex-unlock!`, `condition-variable-signal!`, or
        # `condition-variable-broadcast!` under SMP (all ops must use owned mutex
        # guards + centralized `__runtime-cv-*!` / `%cv-*!` primitives).
        if path.name in UNIFIED_SMP_CONDVAR_MODULES:
            for bare_sym in (
                "___G_mutex_2d_lock_21_",
                "___G_mutex_2d_unlock_21_",
                "___G_condition_2d_variable_2d_signal_21_",
                "___G_condition_2d_variable_2d_broadcast_21_",
            ):
                if bare_sym in body:
                    errors.append(
                        f"{path.name}:{proc_name}: bare `{bare_sym}` in unified SMP condvar module "
                        f"(use owned mutex guards + `__runtime-cv-*!` / `%cv-*!`)"
                    )

        # Rule 3g: std__io__socket__basic.c `__basic-socket-wait-input!` and
        # `__basic-socket-wait-output!` must snapshot the device io-condvar while
        # holding the read lock (`__device-input-condvar` / `__device-output-condvar`)
        # and NEVER call `device-wait-input!` / `device-wait-output!` after unlocking
        # (prevents concurrent `device-close` nulling `dev.raw` -> SIGSEGV).
        if path.name == "std__io__socket__basic.c":
            if proc_name.endswith("_____basic_2d_socket_2d_wait_2d_input_21_") or proc_name.endswith(
                "_____basic_2d_socket_2d_wait_2d_output_21_"
            ):
                for bad_wait in (
                    "___G_std_2f_os_2f_device_23_device_2d_wait_2d_input_21_",
                    "___G_std_2f_os_2f_device_23_device_2d_wait_2d_output_21_",
                ):
                    if bad_wait in body:
                        errors.append(
                            f"{path.name}:{proc_name}: unlocked `{bad_wait}` call inside socket wait-io "
                            f"(must snapshot io-condvar under read lock before `with-read-lock-released`)"
                        )

        # Rule 3i: lock-scope exception handlers (`with-lock`, `with-read-lock`,
        # `with-write-lock`, `with-read-lock-released`, `with-spinlock`) that bail
        # via `##thread-end-with-uncaught-exception!` must NEVER wrap `(handler e)`
        # in `with-catch` (prevents async `##thread-intr!` from being swallowed and
        # bypassing outer `with-catch`/unlock scopes).
        if path.name in (
            "gerbil__runtime__thread.c",
            "std__sync__rwlock.c",
            "std__sync__spinlock.c",
        ):
            if "___G__23__23_thread_2d_end_2d_with_2d_uncaught_2d_exception_21_" in body:
                for catch_sym in ("___G_____with_2d_catch", "___G_with_2d_catch"):
                    if catch_sym in body:
                        errors.append(
                            f"{path.name}:{proc_name}: forbidden `{catch_sym}` alongside "
                            f"`##thread-end-with-uncaught-exception!` in lock-scope unwind handler "
                            f"(swallows async `##thread-intr!` during `(handler e)`)"
                        )

    return errors


def check_build_freshness(build_lib: Path) -> list[str]:
    errors: list[str] = []
    std_root = build_lib / "std"
    static_root = build_lib / "static"

    if std_root.is_dir():
        bundle = build_lib / "libgerbil-std.o1"
        if bundle.is_file():
            bundle_mtime = bundle.stat().st_mtime
            stale_bundle: list[str] = []
            for dp, _, files in os.walk(std_root):
                for fname in files:
                    # Compiled phase units (`*~0.scm`, `*~1.scm`, ...) must never be
                    # newer than libgerbil-std.o1; pure manifest loader `<mod>.scm`
                    # files are content-checked via `.link-sig` and advance mtime as
                    # Ninja restat freshness markers under Model 32 runtime cutoff.
                    if fname.endswith(".scm") and "~" in fname:
                        scm = os.path.join(dp, fname)
                        if os.path.getmtime(scm) > bundle_mtime + 0.5:
                            stale_bundle.append(os.path.relpath(scm, std_root))
            if stale_bundle:
                errors.append(
                    f"build/lib/libgerbil-std.o1: older than {len(stale_bundle)} std .scm file(s): "
                    + ", ".join(stale_bundle[:10])
                )
        else:
            stale_o1: list[str] = []
            for dp, _, files in os.walk(std_root):
                for fname in files:
                    if fname.endswith(".scm"):
                        scm = os.path.join(dp, fname)
                        base = scm[:-4]
                        objs = [
                            p
                            for p in glob.glob(base + ".o*")
                            if not p.endswith(".dSYM") and os.path.isfile(p)
                        ]
                        if not objs or os.path.getmtime(scm) > max(
                            os.path.getmtime(p) for p in objs
                        ) + 0.5:
                            stale_o1.append(os.path.relpath(scm, std_root))
            if stale_o1:
                errors.append(
                    f"build/lib/std: {len(stale_o1)} missing/stale .o1 file(s): "
                    + ", ".join(stale_o1[:10])
                )

    if static_root.is_dir():
        stray = sorted(glob.glob(str(static_root / "*_.c")))
        if stray:
            errors.append(
                f"build/lib/static: {len(stray)} stray *_.c file(s): "
                + ", ".join(os.path.basename(p) for p in stray[:10])
            )
        scm_newer = 0
        c_newer = 0
        for fname in os.listdir(static_root):
            if fname.endswith(".scm"):
                base = fname[:-4]
                scm = static_root / fname
                c_file = static_root / (base + ".c")
                o_file = static_root / (base + ".o")
                if c_file.exists() and scm.stat().st_mtime > c_file.stat().st_mtime + 0.5:
                    scm_newer += 1
                if (
                    o_file.exists()
                    and c_file.exists()
                    and c_file.stat().st_mtime > o_file.stat().st_mtime + 0.5
                ):
                    c_newer += 1
        if scm_newer or c_newer:
            errors.append(
                f"build/lib/static: freshness violation (scm_newer={scm_newer}, c_newer={c_newer})"
            )

    return errors


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--build-lib",
        type=Path,
        default=Path(__file__).resolve().parent.parent / "build" / "lib",
        help="Path to Gerbil build/lib directory",
    )
    parser.add_argument(
        "--check-build",
        action="store_true",
        help="Also verify build/lib/std .o1 and build/lib/static freshness invariants",
    )
    parser.add_argument(
        "--src-root",
        type=Path,
        default=None,
        help="Path to Gerbil src/ directory for Rule 3k source checks (auto-detected if sibling of build/)",
    )
    args = parser.parse_args()

    static_dir = args.build_lib / "static"
    if not static_dir.is_dir():
        print(f"ERROR: static directory not found: {static_dir}", file=sys.stderr)
        return 2

    target_files = [
        p
        for p in sorted(static_dir.glob("*.c"))
        if p.name.startswith("std__")
        or p.name.startswith("gerbil__runtime__")
        or p.name.startswith("gerbil__compiler__")
    ]
    poll_map = build_poll_map(target_files)

    errors: list[str] = []
    lock_procs_files = 0
    for c_path in target_files:
        if LOCK_RE.search(c_path.read_text(encoding="utf-8", errors="replace")):
            lock_procs_files += 1
        errors.extend(check_c_file(c_path, check_locks=True, poll_map=poll_map))

    if args.check_build:
        errors.extend(check_build_freshness(args.build_lib))

    src_root = args.src_root
    if src_root is None:
        candidate = args.build_lib.resolve().parent.parent / "src"
        if candidate.is_dir():
            src_root = candidate
    src_scanned = 0
    if src_root is not None and src_root.is_dir():
        src_scanned, src_errors = check_source_invariants(src_root)
        errors.extend(src_errors)

    if errors:
        print(f"SMP STATIC INVARIANT CHECK FAILED ({len(errors)} violation(s)):")
        for err in errors:
            print(f"  - {err}")
        return 1

    print(
        f"SMP STATIC INVARIANTS OK "
        f"(scanned={len(target_files)} static C files, primitive_lock_files={lock_procs_files}, "
        f"indexed_procs={len(poll_map)}, src_files={src_scanned}, violations=0)"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
