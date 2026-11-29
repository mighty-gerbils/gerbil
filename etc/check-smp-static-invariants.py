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
  3. Build-artifact freshness invariants (`--check-build`):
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
from pathlib import Path


PROC_SPLIT_RE = re.compile(r"#define\s+___PH_PROC\s+(\S+)")
LOCK_RE = re.compile(r"\b___PRIMITIVELOCK\s*\(")
UNLOCK_RE = re.compile(r"\b___PRIMITIVEUNLOCK\s*\(")
DIRECT_STRUCT_RE = re.compile(r"\b___DIRECTSTRUCTURE(?:REF|SET)\s*\(")
POLL_RE = re.compile(r"\b___POLL\s*\(")
UNEXPANDED_MACRO_RE = re.compile(r"\b___G_macro_2d_[A-Za-z0-9_]+")


def check_c_file(path: Path, check_primitive_locks: bool) -> list[str]:
    errors: list[str] = []
    text = path.read_text(encoding="utf-8", errors="replace")

    # 1. Unexpanded Gambit '#' macro references
    bad_macros = sorted(set(UNEXPANDED_MACRO_RE.findall(text)))
    if bad_macros:
        sample = ", ".join(bad_macros[:5])
        errors.append(f"{path.name}: unexpanded Gambit macro(s): {sample}")

    if not check_primitive_locks:
        return errors

    # 2. Primitive-lock critical-section safety per C host procedure
    matches = list(PROC_SPLIT_RE.finditer(text))
    for idx, m in enumerate(matches):
        proc_name = m.group(1)
        start = m.start()
        end = matches[idx + 1].start() if idx + 1 < len(matches) else len(text)
        body = text[start:end]
        if not LOCK_RE.search(body):
            continue

        if not UNLOCK_RE.search(body):
            errors.append(
                f"{path.name}:{proc_name}: ___PRIMITIVELOCK without ___PRIMITIVEUNLOCK"
            )
            continue

        # Walk lines tracking whether a primitive spinlock is currently held.
        # Gambit emits straight-line C macros between LOCK and UNLOCK; any
        # checked structure op or ___POLL while held can raise/terminate and
        # permanently leak the spinlock.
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

    return errors


def check_build_freshness(build_lib: Path) -> list[str]:
    errors: list[str] = []
    std_root = build_lib / "std"
    static_root = build_lib / "static"

    if std_root.is_dir():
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
    args = parser.parse_args()

    static_dir = args.build_lib / "static"
    if not static_dir.is_dir():
        print(f"ERROR: static directory not found: {static_dir}", file=sys.stderr)
        return 2

    errors: list[str] = []
    scanned = 0
    lock_procs_files = 0
    for c_path in sorted(static_dir.glob("*.c")):
        name = c_path.name
        is_std = name.startswith("std__")
        is_rt = name.startswith("gerbil__runtime__")
        if not (is_std or is_rt):
            continue
        scanned += 1
        if is_std and LOCK_RE.search(c_path.read_text(encoding="utf-8", errors="replace")):
            lock_procs_files += 1
        errors.extend(check_c_file(c_path, check_primitive_locks=is_std))

    if args.check_build:
        errors.extend(check_build_freshness(args.build_lib))

    if errors:
        print(f"SMP STATIC INVARIANT CHECK FAILED ({len(errors)} violation(s)):")
        for err in errors:
            print(f"  - {err}")
        return 1

    print(
        f"SMP STATIC INVARIANTS OK "
        f"(scanned={scanned} static C files, std_primitive_lock_files={lock_procs_files}, violations=0)"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
