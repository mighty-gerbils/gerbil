// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC protocol-level model of Pillar 2 unified owned-mutex
// & condvar wait/signal/broadcast protocol (`__runtime-cv-*!` in
// `src/gerbil/runtime/util.ss` and `%mx-unlock!`/`%cv-{wait,signal,broadcast,notify}!`
// + `with-internal-mutex-{cancellable,uninterruptible}!` in `src/std/sync/mutex-guard.ss`,
// governing all 15 SMP condvar modules across runtime, compiler, and stdlib).
//
// Parameterized by `const N_WAITERS: int` and `const N_SIGNALERS: int`
// (zero hardcoded host core counts; instantiated across ci4, host
// GERBIL_BUILD_CORES, and 2x sim by `etc/verify-smp-models.py`).
//
// Proves:
//   - Strict Mutex Mutual Exclusion & Ownership Integrity:
//       `(wHolding + sHolding + wHandoff) <= 1` and `mxState != LEAKED_ANON (5)`.
//   - Zero Leaked Mutex on Run-Queue Handoff Abort:
//       When async `##thread-intr!` hits a waiter after Gambit's
//       `##mutex-unlock-out-of-line!` handed ownership (`wHandoff -> mxState == 3`),
//       `with-internal-mutex-cancellable!` checks `%mx-owned-by?` and calls
//       `%mx-unlock-if-owned!`, restoring `mxState = UNLOCKED (0)`.
//   - Abandoned-Mutex Self-Healing:
//       If a holder is hard-terminated while owning `mx` (`mxState = ABANDONED (4)`),
//       both `with-internal-mutex-cancellable!` and `with-internal-mutex-uninterruptible!`
//       absorb `abandoned-mutex-exception` and continue without deadlocking peers.
//   - Zero Lost Wakeup (`noStrandedWork`):
//       Atomic `%cv-wait!` (unlock + park without gap) plus post-unlock `%cv-signal!`
//       and async-abort wakeup forwarding guarantee that whenever `tokens > 0` and
//       `wParked > 0`, at least one active agent or in-flight wakeup exists.
//   - Clean Quiescence & Weak-Fair Temporal Liveness (`eventually(allDone)`).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_AnonMxHandoffLeak`      : anonymous mutex hit by async interrupt during
//                                        handoff cannot detect ownership -> permanent leak!
//   - `initBug_SplitUnlockAndPark`     : non-atomic unlock followed by condvar park allows
//                                        signaler to miss waiter -> stranded work!
//   - `initBug_AbandonedDeadlocksPeer` : peer does not absorb abandoned-mutex-exception
//                                        after hard termination -> permanent deadlock!
//   - `initBug_AbortSkipsWaiterRelay`  : async-aborted woken waiter skips wakeup relay
//                                        to remaining sibling waiter -> stranded work!

module unified_condvar_wait_protocol {
  const N_WAITERS: int
  const N_SIGNALERS: int

  // mxState encoding:
  //   0 = UNLOCKED
  //   1 = OWNED_BY_WAITER
  //   2 = OWNED_BY_SIGNALER
  //   3 = HANDOFF_TO_WAITER (contended wake before thread resumes)
  //   4 = ABANDONED (holder hard-terminated; owned mutex self-heals on next lock)
  //   5 = LEAKED_ANON (buggy anonymous mutex permanently leaked on handoff abort!)
  type State = {
    mxState: int,
    tokens: int,
    waiterCount: int,
    pendingWakes: int,       // post-unlock %cv-signal! calls in flight
    hadHardTerm: bool,       // at most one hard termination per trace to keep state space crisp
    abandonedDeadlock: bool, // witness for peer failing to absorb abandoned mutex
    // Waiters (sum == N_WAITERS):
    wIdle: int,
    wHandoff: int,           // mx handed to waiter before resume
    wHolding: int,           // executing critical section under mx
    wUnlockGap: int,         // buggy: unlocked mx BEFORE parking on cv
    wParked: int,            // parked inside %cv-wait! (mx unlocked)
    wWoken: int,             // woken from cv, re-acquiring mx to check tokens
    wAbortCleanup: int,      // running unwind-protect cleanup after async abort
    wDone: int,
    // Signalers (sum == N_SIGNALERS):
    sIdle: int,
    sHolding: int,           // holding mx to produce token & sample waiterCount > 0
    sSignaling: int,         // unlocked mx, about to emit %cv-signal!
    sDone: int,
    // Fault-injection switches:
    cfgAnonHandoffLeak: bool,
    cfgSplitUnlockPark: bool,
    cfgNoAbandonAbsorb: bool,
    cfgNoAbortRelay: bool,
  }

  var s: State

  pure def mkState(
    anonLeak: bool,
    splitPark: bool,
    noAbandonAbsorb: bool,
    noAbortRelay: bool
  ): State = {
    mxState: 0,
    tokens: 0,
    waiterCount: 0,
    pendingWakes: 0,
    hadHardTerm: false,
    abandonedDeadlock: false,
    wIdle: N_WAITERS,
    wHandoff: 0,
    wHolding: 0,
    wUnlockGap: 0,
    wParked: 0,
    wWoken: 0,
    wAbortCleanup: 0,
    wDone: 0,
    sIdle: N_SIGNALERS,
    sHolding: 0,
    sSignaling: 0,
    sDone: 0,
    cfgAnonHandoffLeak: anonLeak,
    cfgSplitUnlockPark: splitPark,
    cfgNoAbandonAbsorb: noAbandonAbsorb,
    cfgNoAbortRelay: noAbortRelay,
  }

  action initFixed                     = s' = mkState(false, false, false, false)
  action initBug_AnonMxHandoffLeak     = s' = mkState(true,  false, false, false)
  action initBug_SplitUnlockAndPark    = s' = mkState(false, true,  false, false)
  action initBug_AbandonedDeadlocksPeer = s' = mkState(false, false, true,  false)
  action initBug_AbortSkipsWaiterRelay = s' = mkState(false, false, false, true)

  // 1. Waiter acquires mx on uncontended fast path (or absorbs ABANDONED if owned).
  action waiterLockFast = all {
    s.wIdle > 0,
    (s.mxState == 0 or s.mxState == 4),
    if (s.mxState == 4 and s.cfgNoAbandonAbsorb) {
      // Bug: fails to absorb abandoned-mutex-exception -> stalls without unlocking!
      s' = { ...s, abandonedDeadlock: true }
    } else {
      s' = {
        ...s,
        mxState: 1,
        wIdle: s.wIdle - 1,
        wHolding: s.wHolding + 1,
      }
    },
  }

  // 2. Waiter enters contended run-queue handoff (`mxState = 3`) before thread resumes.
  action waiterEnterHandoff = all {
    s.wIdle > 0,
    s.mxState == 0,
    s' = {
      ...s,
      mxState: 3,
      wIdle: s.wIdle - 1,
      wHandoff: s.wHandoff + 1,
    },
  }

  // 3a. Waiter resumes cleanly from handoff into critical section.
  action waiterResumeHandoff = all {
    s.wHandoff > 0,
    s.mxState == 3,
    s' = {
      ...s,
      mxState: 1,
      wHandoff: s.wHandoff - 1,
      wHolding: s.wHolding + 1,
    },
  }

  // 3b. Async `##thread-intr!` hits waiter during run-queue handoff!
  //     Fixed: `with-internal-mutex-cancellable!` calls `%mx-unlock-if-owned!` -> mxState = 0.
  //     Bug (`cfgAnonHandoffLeak`): anonymous mutex cannot detect ownership -> mxState = 5 (LEAKED)!
  action waiterAbortInHandoff = all {
    s.wHandoff > 0,
    s.mxState == 3,
    if (s.cfgAnonHandoffLeak) {
      s' = {
        ...s,
        mxState: 5,
        wHandoff: s.wHandoff - 1,
        wDone: s.wDone + 1,
      }
    } else {
      s' = {
        ...s,
        mxState: 0,
        wHandoff: s.wHandoff - 1,
        wDone: s.wDone + 1,
      }
    },
  }

  // 4. Waiter holding mx checks predicate (`tokens > 0`):
  //    - If tokens > 0: consumes token, calls `%mx-unlock!`, finishes (`wDone`).
  //    - Else if all signalers finished (`sDone == N_SIGNALERS`): times out cleanly (`wDone`).
  //    - Else (fixed): increments `waiterCount`, atomically unlocks mx & parks (`%cv-wait!`).
  //    - Else (bug `cfgSplitUnlockPark`): unlocks mx BEFORE registering/parking (`wUnlockGap`).
  action waiterInspectUnderMx = all {
    s.wHolding > 0,
    s.mxState == 1,
    if (s.tokens > 0) {
      s' = {
        ...s,
        mxState: 0,
        tokens: s.tokens - 1,
        wHolding: s.wHolding - 1,
        wDone: s.wDone + 1,
      }
    } else if (s.sDone == N_SIGNALERS) {
      s' = {
        ...s,
        mxState: 0,
        wHolding: s.wHolding - 1,
        wDone: s.wDone + 1,
      }
    } else if (s.cfgSplitUnlockPark) {
      s' = {
        ...s,
        mxState: 0,
        wHolding: s.wHolding - 1,
        wUnlockGap: s.wUnlockGap + 1,
      }
    } else {
      s' = {
        ...s,
        mxState: 0,
        waiterCount: s.waiterCount + 1,
        wHolding: s.wHolding - 1,
        wParked: s.wParked + 1,
      }
    },
  }

  // 5. Buggy split-unlock waiter finally parks AFTER gap (may have missed a signal!).
  action waiterParkAfterGap = all {
    s.wUnlockGap > 0,
    s' = {
      ...s,
      waiterCount: s.waiterCount + 1,
      wUnlockGap: s.wUnlockGap - 1,
      wParked: s.wParked + 1,
    },
  }

  // 6. Hard `thread-terminate!` kills a waiter while holding owned mx -> Gambit marks ABANDONED (4).
  //    (Models sudden death of a mutex owner to verify abandoned-mutex self-healing by peers;
  //    async `##thread-intr!` on a woken waiter with `unwind-protect` is modeled by `wokenWaiterAbort`.)
  action waiterHardTerminateHolding = all {
    not(s.hadHardTerm),
    s.wHolding > 0,
    s.mxState == 1,
    s.wParked == 0,
    s' = {
      ...s,
      hadHardTerm: true,
      mxState: 4,
      wHolding: s.wHolding - 1,
      wDone: s.wDone + 1,
    },
  }

  // 7. Signaler acquires mx (`with-internal-mutex-uninterruptible!`), produces 1 token,
  //    snapshots `needWake = (waiterCount > 0)`, unlocks mx (`%mx-unlock!`), and if needed
  //    transitions to `sSignaling` to emit post-unlock `%cv-signal!`.
  action signalerAcquireAndProduce = all {
    s.sIdle > 0,
    (s.mxState == 0 or s.mxState == 4),
    if (s.mxState == 4 and s.cfgNoAbandonAbsorb) {
      s' = { ...s, abandonedDeadlock: true }
    } else {
      s' = {
        ...s,
        mxState: 2,
        sIdle: s.sIdle - 1,
        sHolding: s.sHolding + 1,
      }
    },
  }

  action signalerCommitAndUnlock = all {
    s.sHolding > 0,
    s.mxState == 2,
    val wakeNeeded = s.waiterCount > 0
    if (wakeNeeded) {
      s' = {
        ...s,
        mxState: 0,
        tokens: s.tokens + 1,
        sHolding: s.sHolding - 1,
        sSignaling: s.sSignaling + 1,
      }
    } else {
      s' = {
        ...s,
        mxState: 0,
        tokens: s.tokens + 1,
        sHolding: s.sHolding - 1,
        sDone: s.sDone + 1,
      }
    },
  }

  // 8. Signaler emits post-unlock `%cv-signal!` (increments pendingWakes if any parked waiter).
  action signalerEmitWake = all {
    s.sSignaling > 0,
    s' = {
      ...s,
      pendingWakes: if (s.wParked > 0) s.pendingWakes + 1 else s.pendingWakes,
      sSignaling: s.sSignaling - 1,
      sDone: s.sDone + 1,
    },
  }

  // 9. Delivery of an in-flight `%cv-signal!` wakes one parked waiter (`wParked -> wWoken`).
  action deliverWakeup = all {
    s.pendingWakes > 0,
    s.wParked > 0,
    s' = {
      ...s,
      pendingWakes: s.pendingWakes - 1,
      wParked: s.wParked - 1,
      wWoken: s.wWoken + 1,
    },
  }

  // Discard redundant wakeup if all parked waiters already woke/exited.
  action dropRedundantWakeup = all {
    s.pendingWakes > 0,
    s.wParked == 0,
    s' = { ...s, pendingWakes: s.pendingWakes - 1 },
  }

  // 10a. Woken waiter re-acquires mx cleanly (decrementing `waiterCount`) and loops to inspect.
  action wokenWaiterReacquire = all {
    s.wWoken > 0,
    (s.mxState == 0 or s.mxState == 4),
    if (s.mxState == 4 and s.cfgNoAbandonAbsorb) {
      s' = { ...s, abandonedDeadlock: true }
    } else {
      s' = {
        ...s,
        mxState: 1,
        waiterCount: s.waiterCount - 1,
        wWoken: s.wWoken - 1,
        wHolding: s.wHolding + 1,
      }
    },
  }

  // 10b. Async `##thread-intr!` hits a freshly-woken waiter BEFORE it consumes a token!
  //      Fixed: enters `wAbortCleanup` (unwind-protect) to decrement `waiterCount` AND relay
  //             wakeup if `tokens > 0 and waiterCount > 0`.
  //      Bug (`cfgNoAbortRelay`): decrements `waiterCount` and exits WITHOUT relaying wakeup!
  action wokenWaiterAbort = all {
    s.wWoken > 0,
    if (s.cfgNoAbortRelay) {
      s' = {
        ...s,
        waiterCount: s.waiterCount - 1,
        wWoken: s.wWoken - 1,
        wDone: s.wDone + 1,
      }
    } else {
      s' = {
        ...s,
        wWoken: s.wWoken - 1,
        wAbortCleanup: s.wAbortCleanup + 1,
      }
    },
  }

  // 11. Unwind-protect abort cleanup (`with-internal-mutex-uninterruptible!`):
  //     Decrements `waiterCount` under mx, unlocks, and relays `%cv-signal!` if work & siblings exist.
  action waiterFinishAbortCleanup = all {
    s.wAbortCleanup > 0,
    (s.mxState == 0 or s.mxState == 4),
    if (s.mxState == 4 and s.cfgNoAbandonAbsorb) {
      s' = { ...s, abandonedDeadlock: true }
    } else {
      val remWaiters = s.waiterCount - 1
      val relay = s.tokens > 0 and remWaiters > 0 and s.wParked > 0
      s' = {
        ...s,
        mxState: 0,
        waiterCount: remWaiters,
        pendingWakes: if (relay) s.pendingWakes + 1 else s.pendingWakes,
        wAbortCleanup: s.wAbortCleanup - 1,
        wDone: s.wDone + 1,
      }
    },
  }

  // 12. Parked waiter times out cleanly once all signalers finished and no tokens remain.
  action parkedWaiterTimeoutWhenEmpty = all {
    s.wParked > 0,
    s.sDone == N_SIGNALERS,
    s.tokens == 0,
    s.pendingWakes == 0,
    (s.mxState == 0 or s.mxState == 4),
    if (s.mxState == 4 and s.cfgNoAbandonAbsorb) {
      s' = { ...s, abandonedDeadlock: true }
    } else {
      s' = {
        ...s,
        mxState: 0,
        waiterCount: s.waiterCount - 1,
        wParked: s.wParked - 1,
        wDone: s.wDone + 1,
      }
    },
  }

  // 13. Clean up abandoned mutex if all peers already finished.
  action clearAbandonedOnQuiescence = all {
    s.mxState == 4,
    not(s.cfgNoAbandonAbsorb),
    s.wDone == N_WAITERS,
    s.sDone == N_SIGNALERS,
    s' = { ...s, mxState: 0 },
  }

  action step = any {
    waiterLockFast,
    waiterEnterHandoff,
    waiterResumeHandoff,
    waiterAbortInHandoff,
    waiterInspectUnderMx,
    waiterParkAfterGap,
    waiterHardTerminateHolding,
    signalerAcquireAndProduce,
    signalerCommitAndUnlock,
    signalerEmitWake,
    deliverWakeup,
    dropRedundantWakeup,
    wokenWaiterReacquire,
    wokenWaiterAbort,
    waiterFinishAbortCleanup,
    parkedWaiterTimeoutWhenEmpty,
    clearAbandonedOnQuiescence,
  }

  val waiterConservation =
    s.wIdle + s.wHandoff + s.wHolding + s.wUnlockGap
      + s.wParked + s.wWoken + s.wAbortCleanup + s.wDone == N_WAITERS

  val signalerConservation =
    s.sIdle + s.sHolding + s.sSignaling + s.sDone == N_SIGNALERS

  val mutexIntegrity = and {
    s.mxState != 5,
    (s.wHolding + s.sHolding + s.wHandoff) <= 1,
    (s.wHolding == 1) == (s.mxState == 1),
    (s.sHolding == 1) == (s.mxState == 2),
    (s.wHandoff == 1) == (s.mxState == 3),
  }

  // Pure structural NoLostWakeup invariant: whenever a live token AND a parked waiter
  // coexist, there MUST be an active holder/handoff/signaler/woken-waiter/abort-cleanup/
  // in-flight wakeup (zero stranded work!).
  val noStrandedWork =
    (s.tokens > 0 and s.wParked > 0) implies (
      s.pendingWakes > 0
        or s.wWoken > 0
        or s.wHolding > 0
        or s.wHandoff > 0
        or s.wAbortCleanup > 0
        or s.sHolding > 0
        or s.sSignaling > 0
        or s.mxState == 4
    )

  val safe = and {
    waiterConservation,
    signalerConservation,
    mutexIntegrity,
    not(s.abandonedDeadlock),
    s.waiterCount >= 0,
    s.waiterCount == s.wParked + s.wWoken + s.wAbortCleanup,
    noStrandedWork,
    (s.wDone == N_WAITERS and s.sDone == N_SIGNALERS and s.mxState != 4) implies (
      s.mxState == 0 and s.waiterCount == 0
    ),
  }

  val allDone =
    s.wDone == N_WAITERS and s.sDone == N_SIGNALERS
      and s.mxState == 0 and s.waiterCount == 0 and s.pendingWakes == 0

  temporal progress =
    always(allDone or enabled(step))
      and weakFair(step, Set(s)).implies(eventually(allDone))
}
