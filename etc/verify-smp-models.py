#!/usr/bin/env python3
"""Parameterized Quint/TLC verifier, oversubscribed simulation, & static-C gate for Gerbil SMP.

Zero hardcoded host core counts and zero custom environment variables:
concurrency scale is derived directly from Gerbil's official `GERBIL_BUILD_CORES`
environment variable (falling back to `os.cpu_count()`), with a guaranteed 4-core
CI floor (`ci4`):

  1. Layer 1 (Compile-time C gate):
     Synthetic Bug A self-test proving `etc/check-smp-static-invariants.py` rejects
     checked `___DIRECTSTRUCTURE*` inside `___PRIMITIVELOCK` critical sections.

  2. Layer 2a (4-core CI floor -- `ci4`):
     Instantiates all 3 `const`-parameterized Quint models at the 4-core minimum
     (`nursery`: 4 scopes, `connpool`: 6 workers / cap 2, `channel`: 2P+2C / cap 2),
     exhaustively proves positive `safe` + weakFair `progress` in TLC, and falsifies
     all 11 fault-injected negative controls.

  3. Layer 2b (Host-scaled exhaustive TLC -- `host`, whenever `cores > 4`):
     Instantiates all 3 `const`-parameterized Quint models at the host core count
     (clamped cleanly at the polynomial TLC ceiling so 32+ core servers stay fast
     and bounded in RAM):
       - `nursery` : `N_PEERS = min(cores, 16) - 1`  (12-core -> 12 scopes, 16+ -> 16 scopes)
       - `connpool`: `N_WORKERS = min(cores, 16), MAX_CAP = max(2, min(4, N_WORKERS // 3))`
       - `channel` : `N_PRODS = N_CONSS = max(2, min(cores, 12) // 2), CAP = max(2, min(4, N_PRODS))`

  4. Layer 2c (2x oversubscribed deep simulation -- `quint run`):
     Instantiates all 3 `const`-parameterized models at `2 * cores` concurrency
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
    )


def params_for_host_tlc(cores: int) -> ModelParams:
    nursery_scopes = min(cores, 16)
    cp_workers = min(cores, 16)
    cp_cap = max(2, min(4, cp_workers // 3))
    ch_threads = min(cores, 12)
    ch_half = max(2, ch_threads // 2)
    ch_cap = max(2, min(4, ch_half))
    return ModelParams(
        label=f"host({cores}c)",
        nursery_peers=nursery_scopes - 1,
        connpool_workers=cp_workers,
        connpool_cap=cp_cap,
        channel_prods=ch_half,
        channel_conss=ch_half,
        channel_cap=ch_cap,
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
    with tempfile.TemporaryDirectory() as tmp:
        static_dir = Path(tmp) / "static"
        static_dir.mkdir()
        bug_a_c = static_dir / "std__synthetic__bug_a.c"
        bug_a_c.write_text(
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
        ok = p.returncode != 0 and "checked ___DIRECTSTRUCTURE*" in p.stdout
        print(
            f"[{'NEG-CAUGHT' if ok else 'NEG-MISSED'}] static-c-gate synthetic Bug A (rc={p.returncode})",
            flush=True,
        )
        if not ok:
            print(p.stdout, p.stderr, flush=True)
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
        tmp_dir,
        "nursery_tgroup_teardown",
        {"N_PEERS": params.nursery_peers},
        suffix,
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

    n_tag = f"nursery[{params.label},scopes={params.nursery_peers + 1}]"
    c_tag = f"connpool[{params.label},w={params.connpool_workers},cap={params.connpool_cap}]"
    ch_tag = f"channel[{params.label},{params.channel_prods}P+{params.channel_conss}C,cap={params.channel_cap}]"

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
    # Check temporal progress on smaller ci4 profile (instant) and safety exhaustively on all profiles.
    ch_temporal = "progress" if (params.channel_prods + params.channel_conss) <= 4 else None
    ok &= run_tlc(channel_qnt, ch_tag, "initFixed", "safe", temporal=ch_temporal)
    if run_negatives:
        for neg_init in (
            "initBug_SkipDekkerRecheck",
            "initBug_SkipPostWakeDec",
            "initBug_NoAbortForward",
        ):
            ok &= run_tlc(channel_qnt, ch_tag, neg_init, "safe", expect_fail=True)

    return ok


def verify_oversub_sim(tmp_dir: Path, params: ModelParams) -> bool:
    ok = True
    nursery_qnt = instantiate_model(
        tmp_dir,
        "nursery_tgroup_teardown",
        {"N_PEERS": params.nursery_peers},
        "sim",
    )
    connpool_qnt = instantiate_model(
        tmp_dir,
        "connpool_parallel_connect",
        {"N_WORKERS": params.connpool_workers, "MAX_CAP": params.connpool_cap},
        "sim",
    )
    channel_qnt = instantiate_model(
        tmp_dir,
        "channel_dekker_wakeup",
        {
            "N_PRODS": params.channel_prods,
            "N_CONSS": params.channel_conss,
            "CAP": params.channel_cap,
        },
        "sim",
    )
    ok &= run_quint_sim(
        nursery_qnt,
        f"nursery[{params.label},scopes={params.nursery_peers + 1}]",
        "initFixed",
        "safe",
        samples=2000,
        steps=max(120, (params.nursery_peers + 1) * 10),
    )
    ok &= run_quint_sim(
        connpool_qnt,
        f"connpool[{params.label},w={params.connpool_workers},cap={params.connpool_cap}]",
        "initFixed",
        "safe",
        samples=2000,
        steps=max(150, params.connpool_workers * 10),
    )
    ok &= run_quint_sim(
        channel_qnt,
        f"channel[{params.label},{params.channel_prods}P+{params.channel_conss}C,cap={params.channel_cap}]",
        "initFixed",
        "safe",
        samples=2000,
        steps=max(150, (params.channel_prods + params.channel_conss) * 10),
    )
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
            # Always run all 11 negative controls on the fast 4-core CI floor.
            ok &= verify_tlc_profile(tmp_dir, ci4, "ci4", run_negatives=True)

        if args.profile in ("host", "all") and cores > 4:
            # Also exhaustively verify positive models at host-scaled concurrency
            # (and run negative controls if running --profile host standalone).
            ok &= verify_tlc_profile(
                tmp_dir,
                host,
                "host",
                run_negatives=(args.profile == "host"),
            )

        # Deep 2x oversubscribed randomized simulation (4c->8w, 12c->24w, 32c->64w)
        ok &= verify_oversub_sim(tmp_dir, sim)

    if ok:
        print(f"ALL_PARAMETERIZED_SMP_FORMAL_MODELS_PASSED (cores={cores})", flush=True)
        return 0
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
