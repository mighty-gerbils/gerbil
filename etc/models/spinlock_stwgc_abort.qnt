// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of Gerbil SMP SpinLock (`src/std/sync/spinlock.ss`).
//
// Parameterized by `const N_WORKERS: int` (zero hardcoded host core counts;
// instantiated across ci4, host GERBIL_BUILD_CORES, and 2x sim by
// `etc/verify-smp-models.py`).
//
// Proves:
//   - Mutual exclusion across all N_WORKERS competing on `do-with-spin-lock`.
//   - Zero STW-GC AB-BA deadlock: contended waiters invoke `%spin-safepoint!`
//     (`___POLL`) while NOT holding the spinlock so a lock holder that allocates
//     inside `do-with-spin-lock` (e.g. `bio/cache`, `serde/interned`) can always
//     complete STW-GC and release the spinlock.
//   - Zero async-interrupt spinlock leak: `##with-exception-handler` is installed
//     BEFORE `%spin-lock-into!`, which sets `held-box[0] = #t` atomically inside
//     the same non-interruptible block as the winning CAS.
//   - Zero double-unlock: `%spin-unlock-if-held!` atomically checks and clears
//     `held-box[0]` alongside the release-CAS, so an async interrupt right after
//     normal unlock is a safe no-op.
//   - Weak-fair temporal progress (all workers and STW-GC complete cleanly).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_NoSpinPollGcDeadlock`   : contended spin omits `%spin-safepoint!`
//                                        -> STW-GC AB-BA deadlock.
//   - `initBug_LockBeforeHandlerLeak`  : acquires spinlock before installing handler
//                                        -> async interrupt leaks spinlock.
//   - `initBug_NoHeldBoxDoubleUnlock`  : omits atomic `held-box` guard -> async
//                                        interrupt after unlock triggers double-unlock.

module spinlock_stwgc_abort {
  const N_WORKERS: int

  type State = {
    lockHeld: bool,         // SpinLock slot 1 != #f
    gcRequested: bool,      // holder triggered STW-GC while holding SpinLock
    gcDoneCount: int,       // bounded to 1 STW-GC cycle to keep TLC finite
    // Workers (sum == N_WORKERS):
    wIdle: int,
    wSpinning: int,         // inside non-interruptible %spin-burst-into! (NOT holding lock)
    wAtSafepoint: int,      // at %spin-safepoint! (___POLL reached; NOT holding lock)
    wPreHandler: int,       // acquired lock BEFORE handler (only in buggy config!)
    wHolding: int,          // inside do-with-spin-lock body (held-box = #t)
    wPostUnlock: int,       // unlocked normally, still inside exception handler frame
    wDone: int,
    // Fault witnesses:
    gcDeadlocked: bool,
    lockLeaked: bool,
    doubleUnlocked: bool,
    // Fault-injection switches:
    cfgNoSpinPoll: bool,
    cfgLockBeforeHandler: bool,
    cfgNoHeldBox: bool,
  }

  var s: State

  pure def mkState(noPoll: bool, lockBeforeEh: bool, noHeldBox: bool): State = {
    lockHeld: false,
    gcRequested: false,
    gcDoneCount: 0,
    wIdle: N_WORKERS,
    wSpinning: 0,
    wAtSafepoint: 0,
    wPreHandler: 0,
    wHolding: 0,
    wPostUnlock: 0,
    wDone: 0,
    gcDeadlocked: false,
    lockLeaked: false,
    doubleUnlocked: false,
    cfgNoSpinPoll: noPoll,
    cfgLockBeforeHandler: lockBeforeEh,
    cfgNoHeldBox: noHeldBox,
  }

  action initFixed                     = s' = mkState(false, false, false)
  action initBug_NoSpinPollGcDeadlock  = s' = mkState(true,  false, false)
  action initBug_LockBeforeHandlerLeak = s' = mkState(false, true,  false)
  action initBug_NoHeldBoxDoubleUnlock = s' = mkState(false, false, true)

  // Uncontended fast acquire (`%spin-trylock-into!`):
  // Fixed: handler already installed, CAS + held-box=#t atomic -> wHolding.
  // Bug (`cfgLockBeforeHandler`): enters wPreHandler before handler setup!
  action workerAcquireFast = all {
    s.wIdle > 0,
    not(s.lockHeld),
    not(s.gcRequested),
    if (s.cfgLockBeforeHandler)
      s' = { ...s, wIdle: s.wIdle - 1, wPreHandler: s.wPreHandler + 1, lockHeld: true }
    else
      s' = { ...s, wIdle: s.wIdle - 1, wHolding: s.wHolding + 1, lockHeld: true },
  }

  // Buggy pre-handler window: normal transition into handler vs async abort leak!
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
      // Lock remains permanently held (leaked) because handler wasn't installed!
      lockLeaked: true,
    },
  }

  // Contended acquire enters TTAS spin burst (`%spin-burst-into!`).
  action workerEnterSpin = all {
    s.wIdle > 0,
    s.lockHeld,
    s' = { ...s, wIdle: s.wIdle - 1, wSpinning: s.wSpinning + 1 },
  }

  // Spinning worker wins CAS when lock becomes free.
  action workerSpinAcquire = all {
    s.wSpinning > 0,
    not(s.lockHeld),
    not(s.gcRequested),
    if (s.cfgLockBeforeHandler)
      s' = { ...s, wSpinning: s.wSpinning - 1, wPreHandler: s.wPreHandler + 1, lockHeld: true }
    else
      s' = { ...s, wSpinning: s.wSpinning - 1, wHolding: s.wHolding + 1, lockHeld: true },
  }

  // After bounded `max-spin` pauses on a contended lock, `%spin-lock-slow!` calls
  // `%spin-safepoint!` (___POLL) while NOT holding the spinlock. Disabled in `cfgNoSpinPoll`!
  action workerReachSafepoint = all {
    s.wSpinning > 0,
    s.lockHeld or s.gcRequested,
    not(s.cfgNoSpinPoll),
    s' = { ...s, wSpinning: s.wSpinning - 1, wAtSafepoint: s.wAtSafepoint + 1 },
  }

  // From `%spin-safepoint!`, waiter acquires once lock & STW-GC are free, or aborts cleanly.
  action workerSafepointAcquire = all {
    s.wAtSafepoint > 0,
    not(s.lockHeld),
    not(s.gcRequested),
    if (s.cfgLockBeforeHandler)
      s' = { ...s, wAtSafepoint: s.wAtSafepoint - 1, wPreHandler: s.wPreHandler + 1, lockHeld: true }
    else
      s' = { ...s, wAtSafepoint: s.wAtSafepoint - 1, wHolding: s.wHolding + 1, lockHeld: true },
  }

  action workerAbortAtSafepoint = all {
    s.wAtSafepoint > 0,
    not(s.gcRequested),
    s' = { ...s, wAtSafepoint: s.wAtSafepoint - 1, wDone: s.wDone + 1 },
  }

  // Holder allocates inside `do-with-spin-lock` and triggers an STW-GC sync barrier.
  action holderTriggerStwGc = all {
    s.wHolding == 1,
    not(s.gcRequested),
    s.gcDoneCount == 0,
    s' = { ...s, gcRequested: true },
  }

  // STW-GC completes ONLY once zero workers are stuck in non-safepoint spin bursts!
  action stwGcComplete = all {
    s.gcRequested,
    s.wSpinning == 0,
    s' = { ...s, gcRequested: false, gcDoneCount: 1 },
  }

  // Witness: if STW-GC is requested, lock is held, and a waiter is permanently stuck in
  // non-safepoint spin (`cfgNoSpinPoll`), neither holder nor waiter can ever make progress.
  action detectGcDeadlock = all {
    s.gcRequested,
    s.wSpinning > 0,
    s.cfgNoSpinPoll,
    s' = { ...s, gcDeadlocked: true },
  }

  // Holder finishes body and unlocks (`%spin-unlock-if-held!`), entering post-unlock window
  // still inside the `##with-exception-handler` dynamic extent.
  action workerUnlockNormal = all {
    s.wHolding == 1,
    not(s.gcRequested),
    s' = {
      ...s,
      wHolding: 0,
      wPostUnlock: s.wPostUnlock + 1,
      lockHeld: false,
    },
  }

  // Holder aborts inside body: exception handler runs `%spin-unlock-if-held!` cleanly.
  action workerAbortInBody = all {
    s.wHolding == 1,
    not(s.gcRequested),
    s' = {
      ...s,
      wHolding: 0,
      wDone: s.wDone + 1,
      lockHeld: false,
    },
  }

  // Normal exit from `##with-exception-handler` after unlock.
  action workerExitAfterUnlock = all {
    s.wPostUnlock > 0,
    s' = { ...s, wPostUnlock: s.wPostUnlock - 1, wDone: s.wDone + 1 },
  }

  // Async interrupt arrives AFTER normal unlock, BEFORE exiting `##with-exception-handler`:
  // Fixed (`%spin-unlock-if-held!`): sees `held-box[0] == #f` -> safe no-op!
  // Bug (`cfgNoHeldBox`): blindly executes a second `spin-unlock!` while exiting!
  action workerAbortAfterUnlock = all {
    s.wPostUnlock > 0,
    s' = {
      ...s,
      wPostUnlock: s.wPostUnlock - 1,
      wDone: s.wDone + 1,
      doubleUnlocked: s.doubleUnlocked or s.cfgNoHeldBox,
    },
  }

  val allDone = s.wDone == N_WORKERS

  action step = any {
    workerAcquireFast,
    workerEnterHandler,
    workerAbortPreHandler,
    workerEnterSpin,
    workerSpinAcquire,
    workerReachSafepoint,
    workerSafepointAcquire,
    workerAbortAtSafepoint,
    holderTriggerStwGc,
    stwGcComplete,
    detectGcDeadlock,
    workerUnlockNormal,
    workerAbortInBody,
    workerExitAfterUnlock,
    workerAbortAfterUnlock,
    all { allDone, s' = s },
  }

  val safe = all {
    s.wIdle + s.wSpinning + s.wAtSafepoint + s.wPreHandler + s.wHolding + s.wPostUnlock + s.wDone == N_WORKERS,
    s.wHolding + s.wPreHandler <= 1,
    s.lockHeld == (s.wHolding + s.wPreHandler == 1),
    not(s.gcDeadlocked),
    not(s.lockLeaked),
    not(s.doubleUnlocked),
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(
      eventually(allDone and not(s.lockHeld) and not(s.gcRequested))
    )
}
