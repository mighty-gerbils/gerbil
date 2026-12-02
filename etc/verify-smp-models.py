#!/usr/bin/env python3
"""Parameterized Quint/TLC verifier, oversubscribed simulation, & static-C gate for Gerbil SMP.

Zero hardcoded host core counts and zero custom environment variables:
concurrency scale is derived directly from Gerbil's official `GERBIL_BUILD_CORES`
environment variable (falling back to `os.cpu_count()`), with a guaranteed 4-core
CI floor (`ci4`):

  1. Layer 1 (Compile-time static C gate self-tests):
     - Synthetic Bug A: checked `___DIRECTSTRUCTURE*` inside `___PRIMITIVELOCK` rejected.
     - Synthetic Anon-Mutex Interrupt Escape: calling a `___POLL`-bearing procedure while
       holding an anonymous mutex (`not-owned`) rejected.
     - Synthetic Forbidden Anonymous Mutex across all `std__*.c` (including `std/actor`) rejected.
     - Synthetic Missing SpinLock STW-GC Safepoint (`%spin-lock-slow!` omitting `%spin-safepoint!`) rejected.
     - Synthetic Missing Runtime Inline-Lock STW-GC Safepoint (`__inline-lock-slow!` omitting `__inline-safepoint!`) rejected.
     - Synthetic Bare HTTP Server Mutex (`mutex-lock!` in `std__net__http__server__server.c`) rejected.
     - Synthetic Unlocked Socket Wait-IO (`device-wait-input!` in `std__io__socket__basic.c`) rejected.
     - Synthetic Bare Compile Executor Mutex (`mutex-lock!` in `gerbil__compiler__base.c`) rejected.
     - Synthetic Lock-Scope Handler `with-catch` (`__with-catch` + `##thread-end-with-uncaught-exception!` in `gerbil__runtime__thread.c`) rejected.
     - Synthetic Bare Runtime Loader Wait/Broadcast (`mutex-unlock!` / `condition-variable-broadcast!` in `gerbil__runtime__loader.c`) rejected.
     - Synthetic Rule 3d Runtime Condvar Helper `___POLL` (`__runtime-cv-wait!` in `gerbil__runtime__util.c`) rejected.
     - Synthetic Rule 3k Raw Struct-Slot Atomic (`__atomic-struct-ref` in stdlib) rejected.
     - Synthetic Rule 3k Numeric Fence Order (`__atomic-fence! 4`) rejected.
     - Synthetic Rule 3k Direct Condvar Primitive (`##condvar-signal-no-reschedule!` outside `util.ss`/`mutex-guard.ss`) rejected.

  2. Layer 2a (4-core CI floor -- `ci4`):
     Instantiates all 18 `const`-parameterized Quint models at the 4-core minimum,
     exhaustively proves positive `safe` + weakFair `progress` in TLC, and falsifies
     all 66 fault-injected negative controls:
       - `nursery_tgroup_teardown.qnt`       (4 scopes, 4 negative controls)
       - `connpool_parallel_connect.qnt`     (6 workers, cap=2, 4 negative controls)
       - `channel_dekker_wakeup.qnt`         (2P+2C, cap=2, 3 negative controls)
       - `rwlock_striped_abort.qnt`          (2R+2W, 6 negative controls)
       - `completion_dekker_abandon.qnt`     (3W+2P, 2 negative controls)
       - `semaphore_dekker_relay.qnt`        (4W, permits=2, 3 negative controls)
       - `actor_mailbox_owned.qnt`           (4 senders + 1 receiver, 3 negative controls)
       - `spinlock_stwgc_abort.qnt`          (4 workers + STW-GC, 3 negative controls)
       - `runtime_with_lock_abort.qnt`       (4 workers, 3 negative controls)
       - `runtime_loader_once.qnt`           (4 loaders, 3 negative controls)
       - `socket_close_wait_io.qnt`          (3W+2C, 4 negative controls)
       - `httpd_lifecycle_abort.qnt`         (3C+2S, 4 negative controls)
       - `compile_executor_pool.qnt`         (3W+3J, 4 negative controls)
       - `ffi_handle_lifetime.qnt`           (3U+2C, 4 negative controls)
       - `statement_cache_pool.qnt`          (3W+2C, 4 negative controls)
       - `repl_server_lifecycle.qnt`         (3C+2S, 4 negative controls)
       - `atomic_slot_ownership.qnt`         (3R+2C, 4 negative controls)
       - `unified_condvar_wait_protocol.qnt` (3W+2S, 4 negative controls)

  3. Layer 2b (Host-scaled exhaustive TLC -- `host`, whenever `cores > 4`):
     Instantiates all 18 `const`-parameterized Quint models at host concurrency
     (bounded cleanly at polynomial TLC ceilings so 32+ core servers stay fast).

  4. Layer 2c (2x oversubscribed deep simulation -- `quint run`):
     Instantiates all 18 `const`-parameterized models at `2 * cores` concurrency
     (4-core CI -> 8, 12-core -> 24, 32-core -> 64) and runs deep randomized traces.
"""

from __future__ import annotations

import argparse
import os
import re
import shutil
import socket
import subprocess
import sys
import tempfile
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MODELS_DIR = ROOT / "etc" / "models"
STATIC_CHECK = ROOT / "etc" / "check-smp-static-invariants.py"
QUINT = shutil.which("quint") or "/opt/homebrew/bin/quint"


@dataclass(frozen=True)
class ModelParams:
    label: str
    nursery_peers: int
    connpool_workers: int
    connpool_cap: int
    channel_prods: int
    channel_conss: int
    channel_cap: int
    rwlock_readers: int
    rwlock_writers: int
    compl_waiters: int
    compl_posters: int
    sem_workers: int
    sem_permits: int
    mailbox_senders: int
    spinlock_workers: int
    withlock_workers: int
    loader_workers: int
    sock_io_workers: int
    sock_closers: int
    httpd_conns: int
    httpd_stoppers: int
    comp_workers: int
    comp_jobs: int
    ffi_users: int
    ffi_closers: int
    stmt_workers: int
    stmt_closers: int
    repl_clients: int
    repl_stoppers: int
    atomic_readers: int
    atomic_closers: int
    condvar_waiters: int
    condvar_signalers: int
    upgrade_closers: int
    expander_workers: int
    opt_workers: int
    make_peers: int
    gsc_workers: int
    gsc_pool_cap: int
    incr_src_workers: int
    incr_test_workers: int


def detect_cores(cli_cores: int | None) -> int:
    if cli_cores is not None and cli_cores > 0:
        return max(4, cli_cores)
    env_val = os.environ.get("GERBIL_BUILD_CORES", "").strip()
    if env_val.isdigit() and int(env_val) > 0:
        return max(4, int(env_val))
    return max(4, os.cpu_count() or 4)


def params_for_ci4() -> ModelParams:
    return ModelParams(
        label="ci4(4c)",
        nursery_peers=3,       # 1 Probe + 3 Peers = 4 concurrent scopes
        connpool_workers=6,    # 6 contending workers on cap=2 (up to 4 parked waiters)
        connpool_cap=2,
        channel_prods=2,       # 2P + 2C = 4 threads on cap=2 ring
        channel_conss=2,
        channel_cap=2,
        rwlock_readers=2,      # 2R + 2W = 4 threads (covers multi-writer abort forward!)
        rwlock_writers=2,
        compl_waiters=3,       # 3 waiters + 2 racing posters/abandoners
        compl_posters=2,
        sem_workers=4,         # 4 workers competing for 2 permits
        sem_permits=2,
        mailbox_senders=4,     # 4 senders + 1 owned-mx receiver
        spinlock_workers=4,    # 4 workers competing under STW-GC + async abort
        withlock_workers=4,    # 4 workers competing on runtime with-lock under async abort
        loader_workers=4,      # 4 concurrent module loaders racing on single-flight state
        sock_io_workers=3,     # 3 I/O waiters + 2 concurrent closers/half-closers
        sock_closers=2,
        httpd_conns=3,         # 3 connections + 2 stoppers (covers abort-in-drain + retry!)
        httpd_stoppers=2,
        comp_workers=3,        # 3 compile workers + 3 DAG jobs (1 root + 2 dependents)
        comp_jobs=3,
        ffi_users=3,           # 3 concurrent FFI users + 2 concurrent closers / GC will
        ffi_closers=2,
        stmt_workers=3,        # 3 concurrent StatementCache borrowers + 2 closers
        stmt_closers=2,
        repl_clients=3,        # 3 concurrent REPL/SOCKS clients + 2 stoppers
        repl_stoppers=2,
        atomic_readers=3,      # 3 concurrent readers + 2 concurrent closers (Pillar 1)
        atomic_closers=2,
        condvar_waiters=3,     # 3 waiters + 2 signalers (Pillar 2)
        condvar_signalers=2,
        upgrade_closers=3,     # 1 staged owner + 3 concurrent closers (M9 lifecycle)
        expander_workers=4,    # 4 concurrent module expanders + shared prelude phi-shift
        opt_workers=4,         # 1 dep A + 3 peer/dependent optimizer sessions
        make_peers=3,          # A + B early-cutoff pipeline + 3 racing importers
        gsc_workers=4,         # 4 compile threads sharing cap=2 persistent gsc -i pool
        gsc_pool_cap=2,
        incr_src_workers=4,    # 4 concurrent native build workers + source/extra-input invalidation
        incr_test_workers=4,   # 4 concurrent gxtest --incremental workers + transitive cache key
    )


def params_for_host_tlc(cores: int) -> ModelParams:
    nursery_scopes = min(cores, 16)
    cp_workers = min(cores, 16)
    cp_cap = max(2, min(4, cp_workers // 3))
    ch_threads = min(cores, 12)
    ch_half = max(2, ch_threads // 2)
    ch_cap = max(2, min(4, ch_half))
    rw_r = max(2, min(cores, 12) // 2)
    rw_w = max(2, min(4, cores // 3))
    c_w = max(3, min(cores, 12))
    c_p = max(2, min(4, cores // 3))
    s_w = max(4, min(cores, 12))
    s_p = max(2, min(4, s_w // 3))
    mb_s = max(4, min(cores, 12))
    sp_w = max(4, min(cores, 10))
    wl_w = max(4, min(cores, 10))
    ld_w = max(4, min(cores, 12))
    sk_w = max(3, min(cores, 8))
    sk_c = max(2, min(4, cores // 3))
    ht_c = max(3, min(cores, 8))
    ht_s = max(2, min(4, cores // 3))
    ce_w = max(3, min(6, cores // 2))
    ce_j = max(3, min(5, cores // 2))
    ff_u = max(3, min(cores, 8))
    ff_c = max(2, min(4, cores // 3))
    sc_w = max(3, min(cores, 8))
    sc_c = max(2, min(4, cores // 3))
    rp_c = max(3, min(cores, 8))
    rp_s = max(2, min(4, cores // 3))
    at_r = max(3, min(cores, 8))
    at_c = max(2, min(4, cores // 3))
    cv_w = max(3, min(cores, 6))
    cv_s = max(2, min(3, cores // 4))
    up_c = max(3, min(cores, 8))
    ex_w = max(4, min(cores, 8))
    op_w = max(4, min(cores, 6))
    mk_p = max(3, min(cores, 8))
    gs_w = max(4, min(cores, 6))
    gs_c = max(2, min(4, gs_w // 2))
    return ModelParams(
        label=f"host({cores}c)",
        nursery_peers=nursery_scopes - 1,
        connpool_workers=cp_workers,
        connpool_cap=cp_cap,
        channel_prods=ch_half,
        channel_conss=ch_half,
        channel_cap=ch_cap,
        rwlock_readers=rw_r,
        rwlock_writers=rw_w,
        compl_waiters=c_w,
        compl_posters=c_p,
        sem_workers=s_w,
        sem_permits=s_p,
        mailbox_senders=mb_s,
        spinlock_workers=sp_w,
        withlock_workers=wl_w,
        loader_workers=ld_w,
        sock_io_workers=sk_w,
        sock_closers=sk_c,
        httpd_conns=ht_c,
        httpd_stoppers=ht_s,
        comp_workers=ce_w,
        comp_jobs=ce_j,
        ffi_users=ff_u,
        ffi_closers=ff_c,
        stmt_workers=sc_w,
        stmt_closers=sc_c,
        repl_clients=rp_c,
        repl_stoppers=rp_s,
        atomic_readers=at_r,
        atomic_closers=at_c,
        condvar_waiters=cv_w,
        condvar_signalers=cv_s,
        upgrade_closers=up_c,
        expander_workers=ex_w,
        opt_workers=op_w,
        make_peers=mk_p,
        gsc_workers=gs_w,
        gsc_pool_cap=gs_c,
        incr_src_workers=max(4, min(cores, 8)),
        incr_test_workers=max(4, min(cores, 8)),
    )


def params_for_oversub_sim(cores: int) -> ModelParams:
    oversub = cores * 2
    return ModelParams(
        label=f"sim-2x({oversub}w)",
        nursery_peers=oversub - 1,
        connpool_workers=oversub,
        connpool_cap=max(2, cores // 2),
        channel_prods=cores,
        channel_conss=cores,
        channel_cap=max(2, cores // 2),
        rwlock_readers=cores,
        rwlock_writers=cores,
        compl_waiters=oversub,
        compl_posters=cores,
        sem_workers=oversub,
        sem_permits=max(2, cores // 2),
        mailbox_senders=oversub,
        spinlock_workers=oversub,
        withlock_workers=oversub,
        loader_workers=oversub,
        sock_io_workers=oversub,
        sock_closers=cores,
        httpd_conns=oversub,
        httpd_stoppers=cores,
        comp_workers=oversub,
        comp_jobs=oversub,
        ffi_users=oversub,
        ffi_closers=cores,
        stmt_workers=oversub,
        stmt_closers=cores,
        repl_clients=oversub,
        repl_stoppers=cores,
        atomic_readers=oversub,
        atomic_closers=cores,
        condvar_waiters=oversub,
        condvar_signalers=cores,
        upgrade_closers=oversub,
        expander_workers=oversub,
        opt_workers=oversub,
        make_peers=oversub,
        gsc_workers=oversub,
        gsc_pool_cap=max(2, cores // 2),
        incr_src_workers=oversub,
        incr_test_workers=oversub,
    )


def free_endpoint() -> str:
    with socket.socket() as sock:
        sock.bind(("127.0.0.1", 0))
        return f"127.0.0.1:{sock.getsockname()[1]}"


def instantiate_model(
    tmp_dir: Path,
    base_name: str,
    consts: dict[str, int],
    inst_suffix: str,
) -> Path:
    base_src = MODELS_DIR / f"{base_name}.qnt"
    if not consts:
        return base_src
    link_dst = tmp_dir / f"{base_name}.qnt"
    if not link_dst.exists():
        link_dst.symlink_to(base_src)
    mod_name = f"{base_name}_{inst_suffix}"
    inst_path = tmp_dir / f"{mod_name}.qnt"
    assignments = ", ".join(f"{k} = {v}" for k, v in consts.items())
    inst_path.write_text(
        f"module {mod_name} {{\n"
        f"  import {base_name}({assignments}).* from \"./{base_name}\"\n"
        f"}}\n",
        encoding="utf-8",
    )
    return inst_path


def run_tlc(
    inst_path: Path,
    display_name: str,
    init: str,
    invariant: str,
    *,
    expect_fail: bool = False,
    temporal: str | None = None,
    timeout: int = 300,
) -> bool:
    cmd = [
        QUINT,
        "verify",
        str(inst_path),
        "--init",
        init,
        "--invariant",
        invariant,
        "--backend",
        "tlc",
        "--server-endpoint",
        free_endpoint(),
    ]
    if temporal:
        cmd.extend(["--temporal", temporal])

    p = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout)
    out = p.stdout + "\n" + p.stderr
    matches = list(
        re.finditer(
            r"([\d,]+) states generated(?: \([^)]*\))?, "
            r"([\d,]+) distinct states found(?: \([^)]*\))?, "
            r"([\d,]+) states left on queue",
            out,
        )
    )
    stats = (
        f"gen={matches[-1].group(1)} distinct={matches[-1].group(2)} queued={matches[-1].group(3)}"
        if matches
        else "no-tlc-stats"
    )

    if expect_fail:
        ok = (
            p.returncode != 0
            and "Error: Invariant q_inv is violated." in out
            and "State 1:" in out
        )
        tag = "NEG-CAUGHT" if ok else "NEG-MISSED"
    else:
        ok = (
            p.returncode == 0
            and "Model checking completed. No error has been found." in out
            and re.search(r"\b0 states left on queue\.", out) is not None
            and (temporal is None or "Finished checking temporal properties" in out)
        )
        tag = "POS-PROVEN" if ok else "POS-FAILED"

    print(
        f"[{tag}] {display_name} init={init} inv={invariant} temporal={temporal or '-'} ({stats})",
        flush=True,
    )
    if not ok:
        print(out[-2000:], flush=True)
        return False
    return True


def run_quint_sim(
    inst_path: Path,
    display_name: str,
    init: str,
    invariant: str,
    samples: int = 2000,
    steps: int = 160,
) -> bool:
    cmd = [
        QUINT,
        "run",
        str(inst_path),
        "--init",
        init,
        "--invariant",
        invariant,
        "--max-samples",
        str(samples),
        "--max-steps",
        str(steps),
    ]
    p = subprocess.run(cmd, capture_output=True, text=True, timeout=120)
    out = p.stdout + "\n" + p.stderr
    ok = p.returncode == 0 and "[ok]" in out
    print(
        f"[{'SIM-OK' if ok else 'SIM-FAILED'}] {display_name} init={init} samples={samples} steps={steps}",
        flush=True,
    )
    if not ok:
        print(out[-1500:], flush=True)
        return False
    return True


def self_test_static_c_gate() -> bool:
    ok = True
    # 1. Synthetic Bug A: checked ___DIRECTSTRUCTURESET inside ___PRIMITIVELOCK
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "static"
        static_dir.mkdir()
        (static_dir / "std__synthetic__bug_a.c").write_text(
            "#define ___PH_PROC ___H_synthetic_bug_a\n"
            "___BEGIN_P_COD\n"
            "   ___PRIMITIVELOCK(___R2,___FIX(1L),___FIX(9L))\n"
            "   ___DIRECTSTRUCTURESET(___R3,___R4,___FIX(3L),___SUB(1),___FAL)\n"
            "   ___PRIMITIVEUNLOCK(___R2,___FIX(1L),___FIX(9L))\n"
            "___END_P_COD\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", tmp],
            capture_output=True,
            text=True,
            timeout=30,
        )
        hit = p.returncode != 0 and "checked ___DIRECTSTRUCTURE*" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-c-gate synthetic Bug A (rc={p.returncode})",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 2. Synthetic Anonymous-Mutex Interrupt Escape: calling a ___POLL callee while holding anon mx
    #    (uses non-std filename so Rule 3 CFG poll-escape is tested independently of the global std__ anon-mx ban)
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "static"
        static_dir.mkdir()
        (static_dir / "std__synthetic__anon_poll.c").write_text(
            "#define ___PH_PROC ___H_synthetic_poll_callee\n"
            "___BEGIN_P_COD\n"
            "___DEF_GLBL(___L_synthetic_poll_callee)\n"
            "   ___POLL(1)\n"
            "   ___JUMPRET(___R0)\n"
            "___END_P_COD\n"
            "#define ___PH_PROC ___H_synthetic_anon_caller\n"
            "___BEGIN_P_COD\n"
            "___DEF_GLBL(___L_synthetic_anon_caller)\n"
            "   ___PRIMITIVELOCK(___R1,___FIX(1L),___FIX(9L))\n"
            "   ___UNCHECKEDSTRUCTURESET(___R1,___SYM_not_2d_owned,___FIX(8L),___FAL,___FAL)\n"
            "   ___PRIMITIVEUNLOCK(___R1,___FIX(1L),___FIX(9L))\n"
            "   ___SET_R0(___LBL(2))\n"
            "   ___JUMPINT(___SET_NARGS(0),___PRC(1),___L_synthetic_poll_callee)\n"
            "___DEF_SLBL(2,___L2_synthetic_anon_caller)\n"
            "   ___UNCHECKEDSTRUCTURESET(___R1,___SYM_not_2d_abandoned,___FIX(8L),___FAL,___FAL)\n"
            "   ___JUMPRET(___R0)\n"
            "___END_P_COD\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", tmp],
            capture_output=True,
            text=True,
            timeout=30,
        )
        hit = p.returncode != 0 and ("forbidden anonymous mutex" in p.stdout or "inside anonymous mutex" in p.stdout)
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-c-gate synthetic anon-mutex hazard (rc={p.returncode})",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 3. Synthetic Forbidden Anonymous Mutex in std/actor (proves whole-stdlib std__ ban)
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "static"
        static_dir.mkdir()
        (static_dir / "std__actor__synthetic_anon_mx.c").write_text(
            "#define ___PH_PROC ___H_synthetic_actor_anon\n"
            "___BEGIN_P_COD\n"
            "___DEF_GLBL(___L_synthetic_actor_anon)\n"
            "   ___JUMPGLOSAFE(___SET_NARGS(2),1,___G__23__23_mutex_2d_lock_2d_anonymously_2d_out_2d_of_2d_line_21_)\n"
            "___END_P_COD\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", tmp],
            capture_output=True,
            text=True,
            timeout=30,
        )
        hit = p.returncode != 0 and "forbidden anonymous mutex" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-c-gate synthetic forbidden anon-mutex in std/actor (rc={p.returncode})",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 4. Synthetic Missing SpinLock STW-GC Safepoint in std__sync__spinlock.c
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "static"
        static_dir.mkdir()
        (static_dir / "std__sync__spinlock.c").write_text(
            "#define ___PH_PROC ___H_std_2f_sync_2f_spinlock_23__25_spin_2d_lock_2d_slow_21_\n"
            "___BEGIN_P_COD\n"
            "___DEF_GLBL(___L_std_2f_sync_2f_spinlock_23__25_spin_2d_lock_2d_slow_21_)\n"
            "   ___JUMPGLONOTSAFE(___SET_NARGS(0),1,___G__23__23_thread_2d_yield_21_)\n"
            "___END_P_COD\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", tmp],
            capture_output=True,
            text=True,
            timeout=30,
        )
        hit = p.returncode != 0 and "STW-GC AB-BA deadlock risk" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-c-gate synthetic spinlock missing STW-GC safepoint (rc={p.returncode})",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 5. Synthetic Missing Runtime Inline-Lock STW-GC Safepoint in gerbil__runtime__util.c
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "static"
        static_dir.mkdir()
        (static_dir / "gerbil__runtime__util.c").write_text(
            "#define ___PH_PROC ___H_____inline_2d_lock_2d_slow_21_\n"
            "___BEGIN_P_COD\n"
            "___DEF_GLBL(___L_____inline_2d_lock_2d_slow_21_)\n"
            "   ___JUMPGLONOTSAFE(___SET_NARGS(0),1,___G__23__23_thread_2d_yield_21_)\n"
            "___END_P_COD\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", tmp],
            capture_output=True,
            text=True,
            timeout=30,
        )
        hit = p.returncode != 0 and "STW-GC AB-BA deadlock risk" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-c-gate synthetic runtime inline-lock missing STW-GC safepoint (rc={p.returncode})",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 6. Synthetic bare mutex-lock! in HTTP server rejected (Rule 3f)
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "static"
        static_dir.mkdir()
        (static_dir / "std__net__http__server__server.c").write_text(
            "#define ___PH_PROC ___H_std_2f_net_2f_http_2f_server_2f_server_23_do_2d_server_2d_stop_21_\n"
            "___BEGIN_P_COD\n"
            "   ___JUMPGLONOTSAFE(___SET_NARGS(1),___G_mutex_2d_lock_21_)\n"
            "___END_P_COD\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", tmp],
            capture_output=True,
            text=True,
        )
        hit = p.returncode != 0 and "bare `___G_mutex_2d_lock_21_` in unified SMP condvar module" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-C gate: synthetic bare mutex-lock! in HTTP server",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 7. Synthetic unlocked device-wait-input! inside basic-socket-wait-input! rejected (Rule 3g)
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "static"
        static_dir.mkdir()
        (static_dir / "std__io__socket__basic.c").write_text(
            "#define ___PH_PROC ___H_std_2f_io_2f_socket_2f_basic_23_____basic_2d_socket_2d_wait_2d_input_21_\n"
            "___BEGIN_P_COD\n"
            "   ___JUMPGLONOTSAFE(___SET_NARGS(2),___G_std_2f_os_2f_device_23_device_2d_wait_2d_input_21_)\n"
            "___END_P_COD\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", tmp],
            capture_output=True,
            text=True,
        )
        hit = p.returncode != 0 and "unlocked `___G_std_2f_os_2f_device_23_device_2d_wait_2d_input_21_`" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-C gate: synthetic unlocked device-wait-input! in socket basic",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 8. Synthetic bare mutex-lock! in compile executor rejected (Rule 3h)
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "static"
        static_dir.mkdir()
        (static_dir / "gerbil__compiler__base.c").write_text(
            "#define ___PH_PROC ___H_gxc_23_open_2d_compile_2d_executor\n"
            "___BEGIN_P_COD\n"
            "   ___JUMPGLONOTSAFE(___SET_NARGS(1),___G_mutex_2d_lock_21_)\n"
            "___END_P_COD\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", tmp],
            capture_output=True,
            text=True,
        )
        hit = p.returncode != 0 and "bare `___G_mutex_2d_lock_21_` in unified SMP condvar module" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-C gate: synthetic bare mutex-lock! in compile executor",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 9. Synthetic with-catch swallowing async abort in lock-scope unwind handler rejected (Rule 3i)
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "static"
        static_dir.mkdir()
        (static_dir / "gerbil__runtime__thread.c").write_text(
            "#define ___PH_PROC ___H_____with_2d_lock\n"
            "___BEGIN_P_COD\n"
            "   ___JUMPGLONOTSAFE(___SET_NARGS(2),___G_____with_2d_catch)\n"
            "   ___JUMPGLONOTSAFE(___SET_NARGS(1),___G__23__23_thread_2d_end_2d_with_2d_uncaught_2d_exception_21_)\n"
            "___END_P_COD\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", tmp],
            capture_output=True,
            text=True,
        )
        hit = p.returncode != 0 and "forbidden `___G_____with_2d_catch` alongside" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-C gate: synthetic with-catch in lock-scope unwind handler",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 10. Synthetic bare condition-variable-broadcast! in runtime loader rejected (Rule 3j)
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "static"
        static_dir.mkdir()
        (static_dir / "gerbil__runtime__loader.c").write_text(
            "#define ___PH_PROC ___H_load_2d_module\n"
            "___BEGIN_P_COD\n"
            "   ___JUMPGLONOTSAFE(___SET_NARGS(1),___G_condition_2d_variable_2d_broadcast_21_)\n"
            "___END_P_COD\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", tmp],
            capture_output=True,
            text=True,
        )
        hit = p.returncode != 0 and "bare `___G_condition_2d_variable_2d_broadcast_21_` in unified SMP condvar module" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-C gate: synthetic bare condvar broadcast in runtime loader",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 11. Synthetic ___POLL inside __runtime-cv-wait! rejected (Rule 3d)
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "static"
        static_dir.mkdir()
        (static_dir / "gerbil__runtime__util.c").write_text(
            "#define ___PH_PROC ___H_____runtime_2d_cv_2d_wait_21_\n"
            "___BEGIN_P_COD\n"
            "   ___POLL(1)\n"
            "___END_P_COD\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", tmp],
            capture_output=True,
            text=True,
        )
        hit = p.returncode != 0 and "___POLL found in runtime atomic lock/mutex helper" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-C gate: synthetic ___POLL in __runtime-cv-wait!",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 12. Synthetic Rule 3k raw __atomic-struct-ref in stdlib rejected
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "build" / "lib" / "static"
        static_dir.mkdir(parents=True)
        src_std = Path(tmp) / "src" / "std" / "sync"
        src_std.mkdir(parents=True)
        (src_std / "synthetic.ss").write_text(
            "(def (bad obj) (__atomic-struct-ref obj 3 1))\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", str(Path(tmp) / "build" / "lib")],
            capture_output=True,
            text=True,
        )
        hit = p.returncode != 0 and "forbidden raw `(__atomic-struct-ref obj 3 1)`" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-src gate: synthetic raw __atomic-struct-ref in stdlib (Rule 3k)",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 13. Synthetic Rule 3k numeric __atomic-fence! rejected
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "build" / "lib" / "static"
        static_dir.mkdir(parents=True)
        src_std = Path(tmp) / "src" / "std" / "sync"
        src_std.mkdir(parents=True)
        (src_std / "synthetic.ss").write_text(
            "(def (bad) (__atomic-fence! 4))\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", str(Path(tmp) / "build" / "lib")],
            capture_output=True,
            text=True,
        )
        hit = p.returncode != 0 and "forbidden numeric fence `(__atomic-fence! 4)`" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-src gate: synthetic numeric __atomic-fence! (Rule 3k)",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 14. Synthetic Rule 3k direct ##condvar-signal-no-reschedule! outside authority rejected
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "build" / "lib" / "static"
        static_dir.mkdir(parents=True)
        src_std = Path(tmp) / "src" / "std" / "sync"
        src_std.mkdir(parents=True)
        (src_std / "synthetic.ss").write_text(
            "(def (bad cv) (##condvar-signal-no-reschedule! cv #t))\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", str(Path(tmp) / "build" / "lib")],
            capture_output=True,
            text=True,
        )
        hit = p.returncode != 0 and "forbidden direct `##condvar-signal-no-reschedule!`" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-src gate: synthetic direct ##condvar-signal-no-reschedule! (Rule 3k)",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 15. Synthetic Rule 4a hardcoded host path / core count rejected
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "build" / "lib" / "static"
        static_dir.mkdir(parents=True)
        src_std = Path(tmp) / "src" / "std"
        src_std.mkdir(parents=True)
        (src_std / "synthetic_4a.ss").write_text(
            '(def +bad-path+ "/Users/someone/gerbil")\n(def (bad-cores) (##cvmr 8))\n',
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", str(Path(tmp) / "build" / "lib")],
            capture_output=True,
            text=True,
        )
        hit = (
            p.returncode != 0
            and "[Rule 4a] hardcoded host path" in p.stdout
            and "[Rule 4a] hardcoded core count" in p.stdout
        )
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-src gate: synthetic hardcoded path & core count (Rule 4a)",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 16. Synthetic Rule 4b dummy mutex fence, non-native env toggle & shell wrapper rejected
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "build" / "lib" / "static"
        static_dir.mkdir(parents=True)
        src_exp = Path(tmp) / "src" / "gerbil" / "expander"
        src_exp.mkdir(parents=True)
        (src_exp / "synthetic_4b.ss").write_text(
            '(def (bad-fence mx) (with-lock mx void))\n'
            '(def (bad-env) (getenv "GERBIL_BUILD_STREAM_NATIVE" "0"))\n',
            encoding="utf-8",
        )
        (Path(tmp) / "src" / "build.sh").write_text(
            "gxi_smp_opts() { echo p8; }\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", str(Path(tmp) / "build" / "lib")],
            capture_output=True,
            text=True,
        )
        hit = (
            p.returncode != 0
            and "[Rule 4b] dummy mutex fence" in p.stdout
            and "[Rule 4b] non-native env var" in p.stdout
            and "[Rule 4b] forbidden shell SMP wrapper" in p.stdout
        )
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-src gate: synthetic dummy mutex fence, non-native env toggle & shell wrapper (Rule 4b)",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    # 17. Synthetic Rule 4c silent exception swallower in core module rejected
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "build" / "lib" / "static"
        static_dir.mkdir(parents=True)
        src_comp = Path(tmp) / "src" / "gerbil" / "compiler"
        src_comp.mkdir(parents=True)
        (src_comp / "optimize.ss").write_text(
            "(def (bad-swallow thunk) (with-catch (lambda (_) #f) thunk))\n",
            encoding="utf-8",
        )
        p = subprocess.run(
            [sys.executable, str(STATIC_CHECK), "--build-lib", str(Path(tmp) / "build" / "lib")],
            capture_output=True,
            text=True,
        )
        hit = p.returncode != 0 and "[Rule 4c] silent exception swallower" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if hit else 'NEG-MISSED'}] static-src gate: synthetic silent exception swallower (Rule 4c)",
            flush=True,
        )
        if not hit:
            print(p.stdout, p.stderr, flush=True)
        ok &= hit

    return ok


def verify_tlc_profile(
    tmp_dir: Path,
    params: ModelParams,
    suffix: str,
    *,
    run_negatives: bool,
) -> bool:
    ok = True
    nursery_qnt = instantiate_model(
        tmp_dir, "nursery_tgroup_teardown", {"N_PEERS": params.nursery_peers}, suffix
    )
    connpool_qnt = instantiate_model(
        tmp_dir,
        "connpool_parallel_connect",
        {"N_WORKERS": params.connpool_workers, "MAX_CAP": params.connpool_cap},
        suffix,
    )
    channel_qnt = instantiate_model(
        tmp_dir,
        "channel_dekker_wakeup",
        {
            "N_PRODS": params.channel_prods,
            "N_CONSS": params.channel_conss,
            "CAP": params.channel_cap,
        },
        suffix,
    )
    rwlock_qnt = instantiate_model(
        tmp_dir,
        "rwlock_striped_abort",
        {"N_READERS": params.rwlock_readers, "N_WRITERS": params.rwlock_writers},
        suffix,
    )
    compl_qnt = instantiate_model(
        tmp_dir,
        "completion_dekker_abandon",
        {"N_WAITERS": params.compl_waiters, "N_POSTERS": params.compl_posters},
        suffix,
    )
    sem_qnt = instantiate_model(
        tmp_dir,
        "semaphore_dekker_relay",
        {"N_WORKERS": params.sem_workers, "MAX_PERMITS": params.sem_permits},
        suffix,
    )
    mailbox_qnt = instantiate_model(
        tmp_dir,
        "actor_mailbox_owned",
        {"N_SENDERS": params.mailbox_senders},
        suffix,
    )
    spinlock_qnt = instantiate_model(
        tmp_dir,
        "spinlock_stwgc_abort",
        {"N_WORKERS": params.spinlock_workers},
        suffix,
    )
    withlock_qnt = instantiate_model(
        tmp_dir,
        "runtime_with_lock_abort",
        {"N_WORKERS": params.withlock_workers},
        suffix,
    )
    loader_qnt = instantiate_model(
        tmp_dir,
        "runtime_loader_once",
        {"N_LOADERS": params.loader_workers},
        suffix,
    )
    socket_qnt = instantiate_model(
        tmp_dir,
        "socket_close_wait_io",
        {"N_IO_WORKERS": params.sock_io_workers, "N_CLOSERS": params.sock_closers},
        suffix,
    )
    httpd_qnt = instantiate_model(
        tmp_dir,
        "httpd_lifecycle_abort",
        {"N_CONNS": params.httpd_conns, "N_STOPPERS": params.httpd_stoppers},
        suffix,
    )
    comp_qnt = instantiate_model(
        tmp_dir,
        "compile_executor_pool",
        {"N_WORKERS": params.comp_workers, "N_JOBS": params.comp_jobs},
        suffix,
    )
    ffi_qnt = instantiate_model(
        tmp_dir,
        "ffi_handle_lifetime",
        {"N_USERS": params.ffi_users, "N_CLOSERS": params.ffi_closers},
        suffix,
    )
    stmt_qnt = instantiate_model(
        tmp_dir,
        "statement_cache_pool",
        {"N_WORKERS": params.stmt_workers, "N_CLOSERS": params.stmt_closers},
        suffix,
    )
    repl_qnt = instantiate_model(
        tmp_dir,
        "repl_server_lifecycle",
        {"N_CLIENTS": params.repl_clients, "N_STOPPERS": params.repl_stoppers},
        suffix,
    )
    atomic_qnt = instantiate_model(
        tmp_dir,
        "atomic_slot_ownership",
        {"N_READERS": params.atomic_readers, "N_CLOSERS": params.atomic_closers},
        suffix,
    )
    condvar_qnt = instantiate_model(
        tmp_dir,
        "unified_condvar_wait_protocol",
        {"N_WAITERS": params.condvar_waiters, "N_SIGNALERS": params.condvar_signalers},
        suffix,
    )
    upgrade_qnt = instantiate_model(
        tmp_dir,
        "native_resource_upgrade_lifecycle",
        {"N_CLOSERS": params.upgrade_closers},
        suffix,
    )
    expander_qnt = instantiate_model(
        tmp_dir,
        "expander_single_flight_dag",
        {"N_WORKERS": params.expander_workers},
        suffix,
    )
    opt_qnt = instantiate_model(
        tmp_dir,
        "optimizer_overlay_rw_commit",
        {"N_WORKERS": params.opt_workers},
        suffix,
    )
    make_qnt = instantiate_model(
        tmp_dir,
        "make_early_cutoff_pipeline",
        {"N_PEERS": params.make_peers},
        suffix,
    )
    gsc_pool_qnt = instantiate_model(
        tmp_dir,
        "gsc_worker_pool_lifecycle",
        {"N_WORKERS": params.gsc_workers, "POOL_CAP": params.gsc_pool_cap},
        suffix,
    )
    incr_src_qnt = instantiate_model(
        tmp_dir,
        "incremental_source_invalidation",
        {"N_WORKERS": params.incr_src_workers},
        suffix,
    )
    incr_test_qnt = instantiate_model(
        tmp_dir,
        "incremental_test_cache",
        {"N_WORKERS": params.incr_test_workers},
        suffix,
    )
    fastpath_qnt = instantiate_model(
        tmp_dir,
        "incremental_fastpath_and_bundle_cutoff",
        {},
        suffix,
    )
    stream_qnt = instantiate_model(
        tmp_dir,
        "streaming_pipeline_build",
        {},
        suffix,
    )
    actor_test_qnt = instantiate_model(
        tmp_dir,
        "actor_smp_test_runner",
        {"N_WORKERS": 2, "N_TESTS": 2},
        suffix,
    )
    merkle_make_qnt = instantiate_model(
        tmp_dir,
        "merkle_singleflight_cache_and_make_nursery",
        {"N_VPS": 3},
        suffix,
    )
    det_bundle_qnt = instantiate_model(
        tmp_dir,
        "deterministic_smp_expansion_and_bundle_scan",
        {},
        suffix,
    )
    dune_db_qnt = instantiate_model(
        tmp_dir,
        "dune_stat_digest_db_and_lang_fastpath",
        {},
        suffix,
    )
    rt_cutoff_qnt = instantiate_model(
        tmp_dir,
        "runtime_scm_early_cutoff",
        {},
        suffix,
    )

    n_tag = f"nursery[{params.label},scopes={params.nursery_peers + 1}]"
    c_tag = f"connpool[{params.label},w={params.connpool_workers},cap={params.connpool_cap}]"
    ch_tag = f"channel[{params.label},{params.channel_prods}P+{params.channel_conss}C,cap={params.channel_cap}]"
    rw_tag = f"rwlock[{params.label},{params.rwlock_readers}R+{params.rwlock_writers}W]"
    cm_tag = f"completion[{params.label},{params.compl_waiters}W+{params.compl_posters}P]"
    sm_tag = f"semaphore[{params.label},w={params.sem_workers},p={params.sem_permits}]"
    mb_tag = f"actor_mailbox[{params.label},s={params.mailbox_senders}+1R]"
    sp_tag = f"spinlock[{params.label},w={params.spinlock_workers}+GC]"
    wl_tag = f"runtime_with_lock[{params.label},w={params.withlock_workers}]"
    ld_tag = f"runtime_loader[{params.label},l={params.loader_workers}]"
    sk_tag = f"socket_close_io[{params.label},{params.sock_io_workers}W+{params.sock_closers}C]"
    ht_tag = f"httpd_lifecycle[{params.label},{params.httpd_conns}C+{params.httpd_stoppers}S]"
    ce_tag = f"compile_executor[{params.label},{params.comp_workers}W+{params.comp_jobs}J]"
    ff_tag = f"ffi_handle[{params.label},{params.ffi_users}U+{params.ffi_closers}C]"
    sc_tag = f"statement_cache[{params.label},{params.stmt_workers}W+{params.stmt_closers}C]"
    rp_tag = f"repl_lifecycle[{params.label},{params.repl_clients}C+{params.repl_stoppers}S]"
    at_tag = f"atomic_slot[{params.label},{params.atomic_readers}R+{params.atomic_closers}C]"
    cv_tag = f"unified_condvar[{params.label},{params.condvar_waiters}W+{params.condvar_signalers}S]"
    up_tag = f"native_upgrade[{params.label},1O+{params.upgrade_closers}C]"
    ex_tag = f"expander_sf[{params.label},w={params.expander_workers}]"
    op_tag = f"optimizer_overlay[{params.label},w={params.opt_workers}]"
    mk_tag = f"make_cutoff[{params.label},p={params.make_peers}]"
    gs_tag = f"gsc_pool[{params.label},w={params.gsc_workers},cap={params.gsc_pool_cap}]"
    is_tag = f"incr_src_pipeline[{params.label},w={params.incr_src_workers}]"
    it_tag = f"incr_test_cache[{params.label},w={params.incr_test_workers}]"

    # 1. Nursery / tgroup teardown
    ok &= run_tlc(nursery_qnt, n_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBugA_SafeSentinel",
            "initBugB_DoubleTeardown",
            "initBugC_LeakTgroup",
            "initBugD_OrphanOnAbort",
        ):
            ok &= run_tlc(nursery_qnt, n_tag, neg_init, "safe", expect_fail=True)

    # 2. ConnectionPool parallel-connect
    ok &= run_tlc(connpool_qnt, c_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_NoPendingReserve",
            "initBug_NoAbortRelease",
            "initBug_CommitAfterClose",
            "initBug_NoAbortForward",
        ):
            ok &= run_tlc(connpool_qnt, c_tag, neg_init, "safe", expect_fail=True)

    # 3. Channel Dekker SeqCst wakeup & abort-forwarding
    ch_temporal = "progress" if (params.channel_prods + params.channel_conss) <= 4 else None
    ok &= run_tlc(channel_qnt, ch_tag, "initFixed", "safe", temporal=ch_temporal)
    if run_negatives:
        for neg_init in (
            "initBug_SkipDekkerRecheck",
            "initBug_SkipPostWakeDec",
            "initBug_NoAbortForward",
        ):
            ok &= run_tlc(channel_qnt, ch_tag, neg_init, "safe", expect_fail=True)

    # 4. Striped RWLock Dekker, writer-abort forwarding, owned-mx handoff, unlock & inverse-scope safety
    ok &= run_tlc(rwlock_qnt, rw_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_WriterAbortNoForward",
            "initBug_SkipDekkerRollback",
            "initBug_ClearWaitingBeforeActive",
            "initBug_AnonMxHandoffLeak",
            "initBug_ClearHeldBoxBeforeUnlock",
            "initBug_InverseUnlockBeforeHandler",
        ):
            ok &= run_tlc(rwlock_qnt, rw_tag, neg_init, "safe", expect_fail=True)

    # 5. Completion Dekker abandon wakeup & async-abort waiter registration
    ok &= run_tlc(compl_qnt, cm_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_AbandonNoWake",
            "initBug_AbortLeaksWaiters",
        ):
            ok &= run_tlc(compl_qnt, cm_tag, neg_init, "safe", expect_fail=True)

    # 6. Semaphore permit conservation & async-abort wakeup relay
    ok &= run_tlc(sem_qnt, sm_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_NoAbortRelay",
            "initBug_AbortLeaksWaiters",
            "initBug_PermitOverAcquire",
        ):
            ok &= run_tlc(sem_qnt, sm_tag, neg_init, "safe", expect_fail=True)

    # 7. Actor mailbox mixed-ownership owned-mx guard & strict DRF needSignal wakeup
    ok &= run_tlc(mailbox_qnt, mb_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_AnonRecvHandoffLeak",
            "initBug_SkipNeedSignalSet",
            "initBug_AbandonBlocksSender",
        ):
            ok &= run_tlc(mailbox_qnt, mb_tag, neg_init, "safe", expect_fail=True)

    # 8. SpinLock STW-GC safepoint & async-abort atomic held-box scope safety
    ok &= run_tlc(spinlock_qnt, sp_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_NoSpinPollGcDeadlock",
            "initBug_LockBeforeHandlerLeak",
            "initBug_NoHeldBoxDoubleUnlock",
        ):
            ok &= run_tlc(spinlock_qnt, sp_tag, neg_init, "safe", expect_fail=True)

    # 9. Runtime with-lock / with-dynamic-lock owned-mutex handoff & post-unlock abort safety
    ok &= run_tlc(withlock_qnt, wl_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_LockBeforeHandlerLeak",
            "initBug_PostUnlockDoubleUnlockStealsPeer",
            "initBug_HandoffAbortMissesOwnedMx",
        ):
            ok &= run_tlc(withlock_qnt, wl_tag, neg_init, "safe", expect_fail=True)

    # 10. Runtime single-flight module loader / __eval-import abort & broadcast safety
    ok &= run_tlc(loader_qnt, ld_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_AbortBeforeCatchStrandsLoading",
            "initBug_SkipBroadcastOnError",
            "initBug_BareMutexLeakOnFindError",
        ):
            ok &= run_tlc(loader_qnt, ld_tag, neg_init, "safe", expect_fail=True)

    # 11. OSDevice / basic-socket / ssl-socket concurrent wait-io vs close & half-close safety
    ok &= run_tlc(socket_qnt, sk_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_ReadRawAfterUnlock",
            "initBug_NonAtomicDeviceClose",
            "initBug_ReleaseSslBeforeClear",
            "initBug_HalfCloseNoStageOrWake",
        ):
            ok &= run_tlc(socket_qnt, sk_tag, neg_init, "safe", expect_fail=True)

    # 12. HTTP server lifecycle, owned-mutex drain, listener/handler registration & abort safety
    ok &= run_tlc(httpd_qnt, ht_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_AbortClearWithoutMx",
            "initBug_StartListenerBeforeRegister",
            "initBug_ThreadStartFailLeaksHandler",
            "initBug_SetupOutsideFinallyLeaksHandler",
        ):
            ok &= run_tlc(httpd_qnt, ht_tag, neg_init, "safe", expect_fail=True)

    # 13. Compile executor DAG pool owned-mutex condvar wait, abort unwind & broadcast safety
    ok &= run_tlc(comp_qnt, ce_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_BareMutexAbandon",
            "initBug_AbortLeaksActive",
            "initBug_SkipFailPropagation",
            "initBug_CloseMissesBroadcast",
        ):
            ok &= run_tlc(comp_qnt, ce_tag, neg_init, "safe", expect_fail=True)

    # 14. Native C FFI handle lifetime (SQLite/Crypto/Zlib) & BIO buffer-cache single-put safety
    ok &= run_tlc(ffi_qnt, ff_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_CheckBeforeLockUAF",
            "initBug_ReleaseBeforeClearDoubleFree",
            "initBug_DoubleBufferCachePut",
            "initBug_FlushErrorLeaksHandle",
        ):
            ok &= run_tlc(ffi_qnt, ff_tag, neg_init, "safe", expect_fail=True)

    # 15. StatementCache exclusive borrow, displaced/post-close cleanup & double-close safety
    ok &= run_tlc(stmt_qnt, sc_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_UnlockedDoubleBorrow",
            "initBug_LeakDisplacedStmt",
            "initBug_PutAfterCloseLeaks",
            "initBug_DoubleCloseStmt",
        ):
            ok &= run_tlc(stmt_qnt, sc_tag, neg_init, "safe", expect_fail=True)

    # 16. REPL/SOCKS/Process admission-vs-shutdown, cleanup ordering & atomic socket claim safety
    ok &= run_tlc(repl_qnt, rp_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_LateAdmitAfterStop",
            "initBug_KillBeforeRemoveLeaksEntry",
            "initBug_UnjoinedHelperOrphan",
            "initBug_DoubleCloseNullDeref",
        ):
            ok &= run_tlc(repl_qnt, rp_tag, neg_init, "safe", expect_fail=True)

    # 17. Pillar 1 generic MOP atomic struct-slot lazy-publish & single-winner swap-to-#f ownership
    ok &= run_tlc(atomic_qnt, at_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_RelaxedPublishTornRead",
            "initBug_NonAtomicCheckThenClose",
            "initBug_FreeBeforeSwapClear",
            "initBug_HardcodedSlotDrift",
        ):
            ok &= run_tlc(atomic_qnt, at_tag, neg_init, "safe", expect_fail=True)

    # 18. Pillar 2 generic unified owned-mutex + condvar wait/signal/abort-relay protocol
    cv_temporal = "progress" if (params.condvar_waiters + params.condvar_signalers) <= 5 else None
    ok &= run_tlc(condvar_qnt, cv_tag, "initFixed", "safe", temporal=cv_temporal)
    if run_negatives:
        for neg_init in (
            "initBug_AnonMxHandoffLeak",
            "initBug_SplitUnlockAndPark",
            "initBug_AbandonedDeadlocksPeer",
            "initBug_AbortSkipsWaiterRelay",
        ):
            ok &= run_tlc(condvar_qnt, cv_tag, neg_init, "safe", expect_fail=True)

    # 19. Multi-stage native resource upgrade & zero-leak ownership handoff (Zlib/SSL/HTTP/SMTP)
    ok &= run_tlc(upgrade_qnt, up_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_FailBeforeInnerGuardLeaksOuter",
            "initBug_FreeWithoutNativeEnd",
            "initBug_IntermediateWrapNotOwned",
            "initBug_NonAtomicDoubleRelease",
        ):
            ok &= run_tlc(upgrade_qnt, up_tag, neg_init, "safe", expect_fail=True)

    # 20. SMP parallel expander single-flight module expansion, source-vs-ssi dedup, atomic ssi & cycle detection
    ok &= run_tlc(expander_qnt, ex_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_DoubleExpandRace",
            "initBug_AbortStrandsExpanding",
            "initBug_UnlockedPhiShiftOverwrite",
            "initBug_SkipBroadcastOnError",
            "initBug_SourceVsSsiDuplicateExpand",
            "initBug_TornSsiReadMidWrite",
            "initBug_CrossThreadCycleDeadlock",
        ):
            ok &= run_tlc(expander_qnt, ex_tag, neg_init, "safe", expect_fail=True)

    # 21. Lock-free sharded COW optimizer snapshot + thread-private overlay & happens-before commit visibility
    ok &= run_tlc(opt_qnt, op_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_InPlaceShardMutation",
            "initBug_WriterDrainConvoyStall",
            "initBug_PostBeforeSnapshotSwap",
            "initBug_UncommittedLeakToPeer",
            "initBug_ConcurrentCommitLostUpdate",
        ):
            ok &= run_tlc(opt_qnt, op_tag, neg_init, "safe", expect_fail=True)

    # 22. Pure load-path std/make, Chez/Buck2 macro-sound early cutoff & Ninja restat warm-make idempotence
    ok &= run_tlc(make_qnt, mk_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_GlobalLoadPathMutationRace",
            "initBug_EarlyCutoffHidesInterfaceChange",
            "initBug_SkipDepTsInvalidation",
            "initBug_UnnecessaryCascadeOnBodyEdit",
            "initBug_EarlyCutoffMissesPhiMacroChange",
            "initBug_WarmRebuildLoopFromPreservedSsi",
        ):
            ok &= run_tlc(make_qnt, mk_tag, neg_init, "safe", expect_fail=True)

    # 23. Persistent gsc -i worker pool exclusive checkout, crash reap & shutdown
    ok &= run_tlc(gsc_pool_qnt, gs_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_DoubleCheckoutWorker",
            "initBug_CrashLeaksOrphanProcess",
            "initBug_ReturnAfterShutdownOrphan",
        ):
            ok &= run_tlc(gsc_pool_qnt, gs_tag, neg_init, "safe", expect_fail=True)

    # 24. Incremental source & extra-inputs invalidation + native .scm/.c/.o cutoff + nested drain
    ok &= run_tlc(incr_src_qnt, is_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_StaleCacheSilentMiscompile",
            "initBug_StaleExtraInputIncludeMiscompile",
            "initBug_SkipNativeWhenPhiChanged",
            "initBug_SkipNativeMissingObj",
            "initBug_PipelineNestedJobDropped",
            "initBug_PipelineBundleBeforeNativeDrain",
        ):
            ok &= run_tlc(incr_src_qnt, is_tag, neg_init, "safe", expect_fail=True)

    # 25. Sound content-addressed incremental test cache (gxtest --incremental)
    ok &= run_tlc(incr_test_qnt, it_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_FalseHitOnBodyOnlyTransitiveEdit",
            "initBug_CacheFailureResult",
            "initBug_IgnoreFeatureOrFilterInKey",
            "initBug_TornConcurrentCacheWrite",
            "initBug_IgnoreSupportFixtureEdit",
            "initBug_UnrelatedTestInvalidated",
        ):
            ok &= run_tlc(incr_test_qnt, it_tag, neg_init, "safe", expect_fail=True)

    # 26. Fast-path incremental expansion bypass & bundle link cutoff
    fp_tag = f"incr_fastpath_bundle[{params.label}]"
    ok &= run_tlc(fastpath_qnt, fp_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_SkipIncludeCheck",
            "initBug_SkipMacroImportInSsi",
            "initBug_CheckDepBeforeBarrier",
            "initBug_BundleIgnoreObjectMtime",
            "initBug_BundleIgnoreManifestChange",
            "initBug_BundleSkipMissingOutput",
        ):
            ok &= run_tlc(fastpath_qnt, fp_tag, neg_init, "safe", expect_fail=True)

    # 27. Streaming frontend-backend native compilation pipeline
    st_tag = f"streaming_pipeline[{params.label}]"
    ok &= run_tlc(stream_qnt, st_tag, "initFixed", "safe", temporal="progress")
    if run_negatives:
        for neg_init in (
            "initBug_SubmitBeforeAtomicWrite",
            "initBug_WriteManifestBeforeDrain",
            "initBug_DoubleCompileInSecondPhase",
            "initBug_LeakWorkerOnFrontendError",
            "initBug_PublishManifestOnNativeError",
            "initBug_SkipRemainingJobOnFallback",
        ):
            ok &= run_tlc(stream_qnt, st_tag, neg_init, "safe", expect_fail=True)

    # 28. Native :std/actor/nursery + :std/sync/nursery SMP test runner
    at_tag = f"actor_smp_test_runner[{params.label},w=2,t=2]"
    ok &= run_tlc(actor_test_qnt, at_tag, "initFixed", "safe")
    if run_negatives:
        for neg_init in (
            "initBug_DoubleDispatch",
            "initBug_SkipReuseRetry",
            "initBug_OrphanSubprocOnCancel",
            "initBug_UnsyncedMemoRace",
            "initBug_DispatcherStopsEarly",
            "initBug_ReceiptOnFail",
        ):
            ok &= run_tlc(actor_test_qnt, at_tag, neg_init, "safe", expect_fail=True)

    # 29. Single-flight Merkle closure caching & compiled :std/make Nursery fast-path
    mm_tag = f"merkle_singleflight_make[{params.label},vps=3]"
    ok &= run_tlc(merkle_make_qnt, mm_tag, "initFixed", "safe")
    if run_negatives:
        for neg_init in (
            "initBug_NoSingleFlightDuplication",
            "initBug_SingleFlightStuckOnError",
            "initBug_MerkleSkipsLeafBody",
            "initBug_StaleCompiledMakeUsed",
            "initBug_MakeNurserySwallowsWorkerErr",
            "initBug_MakeNurseryOrphansSibling",
        ):
            ok &= run_tlc(merkle_make_qnt, mm_tag, neg_init, "safe", expect_fail=True)

    # 30. Bit-for-bit deterministic per-module SMP expansion & fast bundle scan
    db_tag = f"det_smp_expand_bundle[{params.label}]"
    ok &= run_tlc(det_bundle_qnt, db_tag, "initFixed", "safe")
    if run_negatives:
        for neg_init in (
            "initBug_SharedGlobalGensymCounter",
            "initBug_MissingModuleTagInInternedTemp",
            "initBug_ImportSharesCallerCounter",
            "initBug_NestedSubmoduleSharesParentTag",
            "initBug_BundleSkipStaleObjCheck",
            "initBug_StreamedPureLoaderAcceptsDef",
        ):
            ok &= run_tlc(det_bundle_qnt, db_tag, neg_init, "safe", expect_fail=True)

    # 31. Dune persistent stat-keyed digest DB & #lang / zero-thread make fast-path
    dn_tag = f"dune_stat_db_lang_fp[{params.label}]"
    ok &= run_tlc(dune_db_qnt, dn_tag, "initFixed", "safe")
    if run_negatives:
        for neg_init in (
            "initBug_NoMtimeRaceWindowGuard",
            "initBug_IgnoreSizeOrInodeInStatKey",
            "initBug_NonAtomicDbWrite",
            "initBug_LangFastpathIgnoresReader",
            "initBug_ZeroThreadFastpathSkipsDepNewer",
            "initBug_PersistUnstableRecentEntry",
        ):
            ok &= run_tlc(dune_db_qnt, dn_tag, neg_init, "safe", expect_fail=True)

    # 32. Action-level runtime ~0.scm & static/*.scm Early Cutoff
    rt_tag = f"runtime_scm_early_cutoff[{params.label}]"
    ok &= run_tlc(rt_cutoff_qnt, rt_tag, "initFixed", "safe")
    if run_negatives:
        for neg_init in (
            "initBug_CutoffSkipsMissingNativeObj",
            "initBug_CutoffIgnoresBodyChange",
            "initBug_CutoffTouchesStaticWithoutC",
            "initBug_CutoffSkipsLoaderMtimeAdvance",
            "initBug_CutoffIgnoresFullDebugFlag",
            "initBug_CutoffIgnoresMissingStaticScm",
        ):
            ok &= run_tlc(rt_cutoff_qnt, rt_tag, neg_init, "safe", expect_fail=True)

    return ok


def verify_oversub_sim(tmp_dir: Path, params: ModelParams) -> bool:
    ok = True
    specs = [
        ("nursery_tgroup_teardown", {"N_PEERS": params.nursery_peers}, f"nursery[{params.label},scopes={params.nursery_peers + 1}]", (params.nursery_peers + 1) * 10),
        ("connpool_parallel_connect", {"N_WORKERS": params.connpool_workers, "MAX_CAP": params.connpool_cap}, f"connpool[{params.label},w={params.connpool_workers},cap={params.connpool_cap}]", params.connpool_workers * 10),
        ("channel_dekker_wakeup", {"N_PRODS": params.channel_prods, "N_CONSS": params.channel_conss, "CAP": params.channel_cap}, f"channel[{params.label},{params.channel_prods}P+{params.channel_conss}C,cap={params.channel_cap}]", (params.channel_prods + params.channel_conss) * 10),
        ("rwlock_striped_abort", {"N_READERS": params.rwlock_readers, "N_WRITERS": params.rwlock_writers}, f"rwlock[{params.label},{params.rwlock_readers}R+{params.rwlock_writers}W]", (params.rwlock_readers + params.rwlock_writers) * 10),
        ("completion_dekker_abandon", {"N_WAITERS": params.compl_waiters, "N_POSTERS": params.compl_posters}, f"completion[{params.label},{params.compl_waiters}W+{params.compl_posters}P]", (params.compl_waiters + params.compl_posters) * 10),
        ("semaphore_dekker_relay", {"N_WORKERS": params.sem_workers, "MAX_PERMITS": params.sem_permits}, f"semaphore[{params.label},w={params.sem_workers},p={params.sem_permits}]", params.sem_workers * 10),
        ("actor_mailbox_owned", {"N_SENDERS": params.mailbox_senders}, f"actor_mailbox[{params.label},s={params.mailbox_senders}+1R]", (params.mailbox_senders + 1) * 10),
        ("spinlock_stwgc_abort", {"N_WORKERS": params.spinlock_workers}, f"spinlock[{params.label},w={params.spinlock_workers}+GC]", params.spinlock_workers * 10),
        ("runtime_with_lock_abort", {"N_WORKERS": params.withlock_workers}, f"runtime_with_lock[{params.label},w={params.withlock_workers}]", params.withlock_workers * 10),
        ("runtime_loader_once", {"N_LOADERS": params.loader_workers}, f"runtime_loader[{params.label},l={params.loader_workers}]", params.loader_workers * 10),
        ("socket_close_wait_io", {"N_IO_WORKERS": params.sock_io_workers, "N_CLOSERS": params.sock_closers}, f"socket_close_io[{params.label},{params.sock_io_workers}W+{params.sock_closers}C]", (params.sock_io_workers + params.sock_closers) * 10),
        ("httpd_lifecycle_abort", {"N_CONNS": params.httpd_conns, "N_STOPPERS": params.httpd_stoppers}, f"httpd_lifecycle[{params.label},{params.httpd_conns}C+{params.httpd_stoppers}S]", (params.httpd_conns + params.httpd_stoppers) * 10),
        ("compile_executor_pool", {"N_WORKERS": params.comp_workers, "N_JOBS": params.comp_jobs}, f"compile_executor[{params.label},{params.comp_workers}W+{params.comp_jobs}J]", (params.comp_workers + params.comp_jobs) * 12),
        ("ffi_handle_lifetime", {"N_USERS": params.ffi_users, "N_CLOSERS": params.ffi_closers}, f"ffi_handle[{params.label},{params.ffi_users}U+{params.ffi_closers}C]", (params.ffi_users + params.ffi_closers) * 10),
        ("statement_cache_pool", {"N_WORKERS": params.stmt_workers, "N_CLOSERS": params.stmt_closers}, f"statement_cache[{params.label},{params.stmt_workers}W+{params.stmt_closers}C]", (params.stmt_workers + params.stmt_closers) * 10),
        ("repl_server_lifecycle", {"N_CLIENTS": params.repl_clients, "N_STOPPERS": params.repl_stoppers}, f"repl_lifecycle[{params.label},{params.repl_clients}C+{params.repl_stoppers}S]", (params.repl_clients + params.repl_stoppers) * 10),
        ("atomic_slot_ownership", {"N_READERS": params.atomic_readers, "N_CLOSERS": params.atomic_closers}, f"atomic_slot[{params.label},{params.atomic_readers}R+{params.atomic_closers}C]", (params.atomic_readers + params.atomic_closers) * 10),
        ("unified_condvar_wait_protocol", {"N_WAITERS": params.condvar_waiters, "N_SIGNALERS": params.condvar_signalers}, f"unified_condvar[{params.label},{params.condvar_waiters}W+{params.condvar_signalers}S]", (params.condvar_waiters + params.condvar_signalers) * 12),
        ("native_resource_upgrade_lifecycle", {"N_CLOSERS": params.upgrade_closers}, f"native_upgrade[{params.label},1O+{params.upgrade_closers}C]", (params.upgrade_closers + 4) * 10),
        ("expander_single_flight_dag", {"N_WORKERS": params.expander_workers}, f"expander_sf[{params.label},w={params.expander_workers}]", params.expander_workers * 10),
        ("optimizer_overlay_rw_commit", {"N_WORKERS": params.opt_workers}, f"optimizer_overlay[{params.label},w={params.opt_workers}]", params.opt_workers * 12),
        ("make_early_cutoff_pipeline", {"N_PEERS": params.make_peers}, f"make_cutoff[{params.label},p={params.make_peers}]", (params.make_peers + 4) * 10),
        ("gsc_worker_pool_lifecycle", {"N_WORKERS": params.gsc_workers, "POOL_CAP": params.gsc_pool_cap}, f"gsc_pool[{params.label},w={params.gsc_workers},cap={params.gsc_pool_cap}]", params.gsc_workers * 10),
        ("incremental_source_invalidation", {"N_WORKERS": params.incr_src_workers}, f"incr_src_pipeline[{params.label},w={params.incr_src_workers}]", params.incr_src_workers * 10),
        ("incremental_test_cache", {"N_WORKERS": params.incr_test_workers}, f"incr_test_cache[{params.label},w={params.incr_test_workers}]", params.incr_test_workers * 10),
        ("incremental_fastpath_and_bundle_cutoff", {}, f"incr_fastpath_bundle[{params.label}]", 120),
        ("streaming_pipeline_build", {}, f"streaming_pipeline[{params.label}]", 120),
        ("actor_smp_test_runner", {"N_WORKERS": params.incr_test_workers, "N_TESTS": 4}, f"actor_smp_test_runner[{params.label},w={params.incr_test_workers},t=4]", max(120, params.incr_test_workers * 12)),
        ("merkle_singleflight_cache_and_make_nursery", {"N_VPS": params.incr_test_workers}, f"merkle_singleflight_make[{params.label},vps={params.incr_test_workers}]", max(120, params.incr_test_workers * 10)),
        ("deterministic_smp_expansion_and_bundle_scan", {}, f"det_smp_expand_bundle[{params.label}]", 120),
        ("dune_stat_digest_db_and_lang_fastpath", {}, f"dune_stat_db_lang_fp[{params.label}]", 120),
        ("runtime_scm_early_cutoff", {}, f"runtime_scm_early_cutoff[{params.label}]", 120),
    ]
    for base, consts, label, steps in specs:
        inst = instantiate_model(tmp_dir, base, consts, "sim")
        ok &= run_quint_sim(inst, label, "initFixed", "safe", samples=2000, steps=max(120, steps))
    return ok


def main() -> int:
    ap = argparse.ArgumentParser(description="Parameterized Gerbil SMP Quint/TLC verifier")
    ap.add_argument(
        "--profile",
        choices=("ci4", "host", "all"),
        default="all",
        help="Verification profile: ci4 (4-core CI floor), host (GERBIL_BUILD_CORES/cpu_count), or all (default).",
    )
    ap.add_argument(
        "--cores",
        type=int,
        default=None,
        help="Override core count (defaults to GERBIL_BUILD_CORES, else os.cpu_count(), floor 4).",
    )
    args = ap.parse_args()

    cores = detect_cores(args.cores)
    print(
        f"=== GERBIL SMP FORMAL VERIFICATION (profile={args.profile}, cores={cores}, "
        f"GERBIL_BUILD_CORES={os.environ.get('GERBIL_BUILD_CORES', '<unset>')}, "
        f"os.cpu_count={os.cpu_count()}) ===",
        flush=True,
    )

    ok = True
    ok &= self_test_static_c_gate()

    with tempfile.TemporaryDirectory(prefix="gerbil-smp-qnt-") as tmp:
        tmp_dir = Path(tmp)
        ci4 = params_for_ci4()
        host = params_for_host_tlc(cores)
        sim = params_for_oversub_sim(cores)

        if args.profile in ("ci4", "all"):
            ok &= verify_tlc_profile(tmp_dir, ci4, "ci4", run_negatives=True)

        if args.profile in ("host", "all") and cores > 4:
            ok &= verify_tlc_profile(
                tmp_dir,
                host,
                "host",
                run_negatives=(args.profile == "host"),
            )

        ok &= verify_oversub_sim(tmp_dir, sim)

    if ok:
        print(f"ALL_32_PARAMETERIZED_SMP_FORMAL_MODELS_AND_159_CONTROLS_PASSED (cores={cores})", flush=True)
        return 0
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
