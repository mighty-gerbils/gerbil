// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of Gerbil core runtime `with-lock` /
// `with-dynamic-lock` (`src/gerbil/runtime/thread.ss` & `util.ss`).
//
// Parameterized by `const N_WORKERS: int` (zero hardcoded host core counts;
// instantiated across ci4, host GERBIL_BUILD_CORES, and 2x sim by
// `etc/verify-smp-models.py`).
//
// Proves:
//   - Strict mutual exclusion across all N_WORKERS competing on a Gambit owned
//     mutex guarded by 4-state `state` (`0=idle, 1=acquiring, 2=held, 3=released`)
//     and zero-___POLL `__runtime-mx-lock-into!` / `__runtime-mx-unlock-if-held!`.
//   - Zero pre-handler lock leak: `with-exception-handler` is installed BEFORE
//     acquiring `mx`.
//   - Zero contended handoff lock leak: if `##mutex-unlock-out-of-line!` hands
//     ownership of `mx` to a waiting thread and an async `##thread-intr!` fires
//     before `macro-mutex-lock!` returns (`state == 1`), the handler checks exact
//     ownership (`__runtime-mx-owned-by?`) and unlocks `mx` cleanly.
//   - Zero post-unlock mutual-exclusion violation: normal unlock atomically
//     transitions `state: 2 -> 3` and verifies ownership, so an async interrupt
//     after unlock while a peer already holds `mx` is a safe no-op and NEVER
//     steals the peer's mutex.
//   - Weak-fair temporal progress (every worker finishes or aborts cleanly and
//     `mx` returns to unlocked).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_LockBeforeHandlerLeak`         : acquires `mx` before installing handler
//                                               -> async interrupt leaks `mx` forever.
//   - `initBug_PostUnlockDoubleUnlockStealsPeer`: omits `state=3`/ownership guard ->
//                                               async interrupt after normal unlock
//                                               unlocks a peer's held mutex (ME violation!).
//   - `initBug_HandoffAbortMissesOwnedMx`     : omits `state=1` ownership check on unwind ->
//                                               async interrupt during contended handoff
//                                               leaves `mx` permanently leaked.

module runtime_with_lock_abort {
  const N_WORKERS: int

  type State = {
    mxHeld: bool,         // Gambit owned mutex is currently locked (owner != not-abandoned)
    // Workers (sum == N_WORKERS):
    wIdle: int,
    wPreHandler: int,     // acquired mx BEFORE handler installed (only in buggy config!)
    wWaiting: int,        // blocked in macro-mutex-lock! (state == 1, mx NOT owned)
    wHandoff: int,        // woken via ##mutex-unlock-out-of-line! (mx OWNED, state still 1)
    wHolding: int,        // inside with-lock body (mx OWNED, state == 2)
    wPostUnlock: int,     // unlocked normally (state == 3 in fixed), still inside handler
    wDone: int,
    // Fault witnesses:
    lockLeaked: bool,
    peerStolen: bool,
    // Fault-injection switches:
    cfgLockBeforeHandler: bool,
    cfgNoPostUnlockGuard: bool,
    cfgSkipHandoffCheck: bool,
  }

  var s: State

  pure def mkState(lockBeforeEh: bool, noPostGuard: bool, skipHandoff: bool): State = {
    mxHeld: false,
    wIdle: N_WORKERS,
    wPreHandler: 0,
    wWaiting: 0,
    wHandoff: 0,
    wHolding: 0,
    wPostUnlock: 0,
    wDone: 0,
    lockLeaked: false,
    peerStolen: false,
    cfgLockBeforeHandler: lockBeforeEh,
    cfgNoPostUnlockGuard: noPostGuard,
    cfgSkipHandoffCheck: skipHandoff,
  }

  action initFixed                                = s' = mkState(false, false, false)
  action initBug_LockBeforeHandlerLeak            = s' = mkState(true,  false, false)
  action initBug_PostUnlockDoubleUnlockStealsPeer = s' = mkState(false, true,  false)
  action initBug_HandoffAbortMissesOwnedMx        = s' = mkState(false, false, true)

  // Uncontended fast acquire (`__runtime-mx-trylock-into!`):
  // Fixed: handler already installed, atomically links mx & sets state=2 -> wHolding.
  // Bug (`cfgLockBeforeHandler`): enters wPreHandler before handler installation!
  action workerAcquireFast = all {
    s.wIdle > 0,
    not(s.mxHeld),
    if (s.cfgLockBeforeHandler)
      s' = { ...s, wIdle: s.wIdle - 1, wPreHandler: s.wPreHandler + 1, mxHeld: true }
    else
      s' = { ...s, wIdle: s.wIdle - 1, wHolding: s.wHolding + 1, mxHeld: true },
  }

  // Buggy pre-handler window: normal handler install vs async-interrupt leak!
  action workerEnterHandler = all {
    s.wPreHandler > 0,
    s' = { ...s, wPreHandler: s.wPreHandler - 1, wHolding: s.wHolding + 1 },
  }

  action workerAbortPreHandler = all {
    s.wPreHandler > 0,
    s' = {
      ...s,
      wPreHandler: s.wPreHandler - 1,
      wDone: s.wDone + 1,
      // mx remains permanently held (leaked) because no handler was installed!
      lockLeaked: true,
    },
  }

  // Contended acquire blocks on `mx` with state=1 (`__runtime-mx-lock-slow!`).
  action workerEnterWait = all {
    s.wIdle > 0,
    s.mxHeld,
    s' = { ...s, wIdle: s.wIdle - 1, wWaiting: s.wWaiting + 1 },
  }

  // Waiting thread cancelled while still blocked (does NOT own mx):
  // Fixed (`__runtime-mx-unlock-if-held!`): checks ownership -> #f -> safe no-op!
  action workerAbortWhileWaiting = all {
    s.wWaiting > 0,
    s' = { ...s, wWaiting: s.wWaiting - 1, wDone: s.wDone + 1 },
  }

  // Waiter finishes contended acquire cleanly after handoff: state 1 -> 2 -> wHolding.
  action workerCompleteHandoff = all {
    s.wHandoff > 0,
    if (s.cfgLockBeforeHandler)
      s' = { ...s, wHandoff: s.wHandoff - 1, wPreHandler: s.wPreHandler + 1 }
    else
      s' = { ...s, wHandoff: s.wHandoff - 1, wHolding: s.wHolding + 1 },
  }

  // Async ##thread-intr! arrives during contended handoff (mx ALREADY owned by this
  // waiter, before macro-mutex-lock! returned to set state=2):
  // Fixed (`__runtime-mx-unlock-if-held!`): sees state==1 & owned-by?==#t -> releases mx
  //   (handing off to next waiter if any, else mxHeld := false)!
  // Bug (`cfgSkipHandoffCheck` or `cfgLockBeforeHandler`): fails to unlock mx -> LEAK!
  action workerAbortInHandoff = all {
    s.wHandoff > 0,
    if (s.cfgSkipHandoffCheck or s.cfgLockBeforeHandler)
      s' = {
        ...s,
        wHandoff: s.wHandoff - 1,
        wDone: s.wDone + 1,
        lockLeaked: true,
      }
    else if (s.wWaiting > 0)
      s' = {
        ...s,
        // 1 worker leaves wHandoff -> wDone while 1 waiter receives direct handoff -> wHandoff
        wWaiting: s.wWaiting - 1,
        wDone: s.wDone + 1,
      }
    else
      s' = {
        ...s,
        wHandoff: s.wHandoff - 1,
        wDone: s.wDone + 1,
        mxHeld: false,
      },
  }

  // Holder finishes body and executes normal unlock (`__runtime-mx-unlock-if-held!`),
  // transferring mx directly to a waiting thread (handoff) if any, else unlocking mx.
  action workerUnlockNormal = all {
    s.wHolding > 0,
    if (s.wWaiting > 0)
      s' = {
        ...s,
        wHolding: s.wHolding - 1,
        wWaiting: s.wWaiting - 1,
        wHandoff: s.wHandoff + 1,
        wPostUnlock: s.wPostUnlock + 1,
        mxHeld: true,
      }
    else
      s' = {
        ...s,
        wHolding: s.wHolding - 1,
        wPostUnlock: s.wPostUnlock + 1,
        mxHeld: false,
      },
  }

  // Holder raises or is interrupted inside body: handler runs `__runtime-mx-unlock-if-held!`
  // with zero ___POLL and releases mx cleanly (handing off to waiter if any).
  action workerAbortInBody = all {
    s.wHolding > 0,
    if (s.wWaiting > 0)
      s' = {
        ...s,
        wHolding: s.wHolding - 1,
        wWaiting: s.wWaiting - 1,
        wHandoff: s.wHandoff + 1,
        wDone: s.wDone + 1,
        mxHeld: true,
      }
    else
      s' = {
        ...s,
        wHolding: s.wHolding - 1,
        wDone: s.wDone + 1,
        mxHeld: false,
      },
  }

  // Normal exit from `with-exception-handler` after unlock.
  action workerExitAfterUnlock = all {
    s.wPostUnlock > 0,
    s' = { ...s, wPostUnlock: s.wPostUnlock - 1, wDone: s.wDone + 1 },
  }

  // Async ##thread-intr! arrives AFTER normal unlock, BEFORE exiting handler:
  // Fixed: `__runtime-mx-unlock-if-held!` sees state==3 -> immediate no-op!
  // Bug (`cfgNoPostUnlockGuard`): blindly calls Gambit `mutex-unlock!` (which does NOT
  //   check ownership!); if a peer currently holds mx, this UNLOCKS THE PEER'S MUTEX,
  //   breaking mutual exclusion!
  action workerAbortAfterUnlock = all {
    s.wPostUnlock > 0,
    if (s.cfgNoPostUnlockGuard and s.mxHeld)
      s' = {
        ...s,
        wPostUnlock: s.wPostUnlock - 1,
        wDone: s.wDone + 1,
        mxHeld: false,
        peerStolen: true,
      }
    else
      s' = {
        ...s,
        wPostUnlock: s.wPostUnlock - 1,
        wDone: s.wDone + 1,
      },
  }

  // Edge case: waiter unblocks if mx became unlocked without direct handoff (e.g. wakeup race)
  action waiterAcquireFree = all {
    s.wWaiting > 0,
    not(s.mxHeld),
    s' = { ...s, wWaiting: s.wWaiting - 1, wHandoff: s.wHandoff + 1, mxHeld: true },
  }

  val allDone = s.wDone == N_WORKERS

  action step = any {
    workerAcquireFast,
    workerEnterHandler,
    workerAbortPreHandler,
    workerEnterWait,
    workerAbortWhileWaiting,
    workerCompleteHandoff,
    workerAbortInHandoff,
    workerUnlockNormal,
    workerAbortInBody,
    workerExitAfterUnlock,
    workerAbortAfterUnlock,
    waiterAcquireFree,
    all { allDone, s' = s },
  }

  val safe = all {
    s.wIdle + s.wPreHandler + s.wWaiting + s.wHandoff + s.wHolding + s.wPostUnlock + s.wDone == N_WORKERS,
    s.wPreHandler + s.wHandoff + s.wHolding <= 1,
    s.mxHeld == (s.wPreHandler + s.wHandoff + s.wHolding == 1),
    not(s.lockLeaked),
    not(s.peerStolen),
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(
      eventually(allDone and not(s.mxHeld))
    )
}
