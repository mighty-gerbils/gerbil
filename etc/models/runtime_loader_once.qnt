// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of Gerbil core runtime single-flight module
// loading & evaluation (`load-module` in `src/gerbil/runtime/loader.ss` and
// `__eval-import` in `src/gerbil/runtime/init.ss`).
//
// Parameterized by `const N_LOADERS: int` (zero hardcoded host core counts;
// instantiated across ci4, host GERBIL_BUILD_CORES, and 2x sim by
// `etc/verify-smp-models.py`).
//
// Proves:
//   - Single-flight mutual exclusion: at most ONE thread executes `(load path)` /
//     `(__eval-module ctx)` for a given module (`execCount <= 1`).
//   - Zero stranded `'loading` / `'(forcing)` state: installing the outer
//     exception handler BEFORE acquiring `__load-mx` and marking `claimed[0]=#t`
//     before publishing `'loading` guarantees any error or async `##thread-intr!`
//     (even in the gap right after unlocking `__load-mx`) transitions `'loading`
//     to `(error exn)` via `__runtime-mx-call-uninterruptible!` and broadcasts
//     the condvar to wake all peer waiters.
//   - Zero mutex leak on filesystem/lookup errors (`__find-library-module`) or
//     async interrupts while holding `__load-mx` / `__modstate-mx`.
//   - Zero stranded condvar waiters once the module reaches `loaded` or `errored`.
//   - Weak-fair temporal progress (all concurrent loaders & waiters terminate).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_AbortBeforeCatchStrandsLoading`: publishes `'loading` and unlocks
//                                               before installing handler -> async
//                                               abort strands `'loading` forever.
//   - `initBug_SkipBroadcastOnError`          : transitions `'loading` -> `errored`
//                                               without broadcasting condvar ->
//                                               strands parked waiters forever.
//   - `initBug_BareMutexLeakOnFindError`      : calls `__find-library-module` under
//                                               bare `mutex-lock!` without handler ->
//                                               I/O error/abort leaks `__load-mx`.

module runtime_loader_once {
  const N_LOADERS: int

  // modState values:
  //   0 = unloaded
  //   1 = loading / forcing (single-flight in progress)
  //   2 = loaded / ready
  //   3 = errored
  type State = {
    modState: int,
    mxHeld: bool,
    mxLeaked: bool,
    execCount: int,
    // Workers (sum == N_LOADERS):
    wIdle: int,
    wInFind: int,         // holding __load-mx inside __find-library-module I/O
    wGapPreCatch: int,    // published 'loading & unlocked mx BEFORE handler (buggy config!)
    wLoading: int,        // single-flight loader running `(load path)` with handler active
    wWaitingCv: int,      // saw modState==1, atomically released mx onto __load-cv
    wWoken: int,          // woken by broadcast, ready to re-enter and observe terminal state
    wDone: int,
    // Fault-injection switches:
    cfgGapBeforeCatch: bool,
    cfgSkipErrorBroadcast: bool,
    cfgBareMutexOnFind: bool,
  }

  var s: State

  pure def mkState(gapPreCatch: bool, skipErrBcast: bool, bareMxFind: bool): State = {
    modState: 0,
    mxHeld: false,
    mxLeaked: false,
    execCount: 0,
    wIdle: N_LOADERS,
    wInFind: 0,
    wGapPreCatch: 0,
    wLoading: 0,
    wWaitingCv: 0,
    wWoken: 0,
    wDone: 0,
    cfgGapBeforeCatch: gapPreCatch,
    cfgSkipErrorBroadcast: skipErrBcast,
    cfgBareMutexOnFind: bareMxFind,
  }

  action initFixed                              = s' = mkState(false, false, false)
  action initBug_AbortBeforeCatchStrandsLoading = s' = mkState(true,  false, false)
  action initBug_SkipBroadcastOnError           = s' = mkState(false, true,  false)
  action initBug_BareMutexLeakOnFindError       = s' = mkState(false, false, true)

  // Thread acquires `__load-mx` when unloaded and enters `__find-library-module`.
  action enterFind = all {
    s.wIdle > 0,
    not(s.mxHeld),
    s.modState == 0,
    s' = { ...s, wIdle: s.wIdle - 1, wInFind: s.wInFind + 1, mxHeld: true },
  }

  // `__find-library-module` succeeds: claims `modState = 1` ('loading) and unlocks `__load-mx`.
  // Fixed: outer handler already active (`claimed=#t`) -> wLoading directly.
  // Bug (`cfgGapBeforeCatch`): enters wGapPreCatch before `with-catch` is installed!
  action claimLoading = all {
    s.wInFind > 0,
    s.modState == 0,
    if (s.cfgGapBeforeCatch)
      s' = {
        ...s,
        wInFind: s.wInFind - 1,
        wGapPreCatch: s.wGapPreCatch + 1,
        modState: 1,
        mxHeld: false,
        execCount: s.execCount + 1,
      }
    else
      s' = {
        ...s,
        wInFind: s.wInFind - 1,
        wLoading: s.wLoading + 1,
        modState: 1,
        mxHeld: false,
        execCount: s.execCount + 1,
      },
  }

  // `__find-library-module` fails (module not found, I/O error, or async interrupt):
  // Fixed: inner handler releases `__load-mx` cleanly (`__runtime-mx-unlock-if-held!`).
  // Bug (`cfgBareMutexOnFind`): bare `mutex-lock!` with no handler leaks `__load-mx` forever!
  action findErrorOrAbort = all {
    s.wInFind > 0,
    if (s.cfgBareMutexOnFind)
      s' = {
        ...s,
        wInFind: s.wInFind - 1,
        wDone: s.wDone + 1,
        mxLeaked: true,
      }
    else
      s' = {
        ...s,
        wInFind: s.wInFind - 1,
        wDone: s.wDone + 1,
        mxHeld: false,
      },
  }

  // Buggy pre-catch window: normal entry into `with-catch` vs async-interrupt stranding `'loading`!
  action enterCatchAfterGap = all {
    s.wGapPreCatch > 0,
    s' = { ...s, wGapPreCatch: s.wGapPreCatch - 1, wLoading: s.wLoading + 1 },
  }

  action abortInGapStrandsLoading = all {
    s.wGapPreCatch > 0,
    s' = {
      ...s,
      wGapPreCatch: s.wGapPreCatch - 1,
      wDone: s.wDone + 1,
      // modState stays 1 ('loading) with ZERO active loaders!
    },
  }

  // Peer thread observes `modState == 1` ('loading) under `__load-mx` and atomically
  // parks on `__load-cv` (releasing `__load-mx` cleanly).
  action peerParkOnLoading = all {
    s.wIdle > 0,
    not(s.mxHeld),
    s.modState == 1,
    s' = { ...s, wIdle: s.wIdle - 1, wWaitingCv: s.wWaitingCv + 1 },
  }

  // Parked peer cancelled by async interrupt while waiting on `__load-cv` (does NOT hold mx).
  action peerAbortWhileWaiting = all {
    s.wWaitingCv > 0,
    s' = { ...s, wWaitingCv: s.wWaitingCv - 1, wDone: s.wDone + 1 },
  }

  // Fast path: thread observes terminal `loaded` (2) or `errored` (3) under `__load-mx`.
  action observeTerminalFast = all {
    s.wIdle > 0,
    not(s.mxHeld),
    s.modState >= 2,
    s' = { ...s, wIdle: s.wIdle - 1, wDone: s.wDone + 1 },
  }

  // Woken peer re-checks `modState` after broadcast and observes terminal state (2 or 3).
  action wokenObserveTerminal = all {
    s.wWoken > 0,
    not(s.mxHeld),
    s.modState >= 2,
    s' = { ...s, wWoken: s.wWoken - 1, wDone: s.wDone + 1 },
  }

  // Single-flight loader succeeds: acquires `__load-mx` via `__runtime-mx-call-uninterruptible!`,
  // publishes `modState = 2` (loaded), broadcasts `__load-cv` to wake all parked peers, unlocks.
  action commitLoadSuccess = all {
    s.wLoading > 0,
    not(s.mxHeld),
    s' = {
      ...s,
      wLoading: s.wLoading - 1,
      wDone: s.wDone + 1,
      modState: 2,
      wWoken: s.wWoken + s.wWaitingCv,
      wWaitingCv: 0,
    },
  }

  // Single-flight loader fails or is async-interrupted: outer handler runs
  // `__runtime-mx-call-uninterruptible!`, publishes `modState = 3` (error), and
  // broadcasts `__load-cv` (skipped in `cfgSkipErrorBroadcast`!).
  action commitLoadErrorOrAbort = all {
    s.wLoading > 0,
    not(s.mxHeld),
    if (s.cfgSkipErrorBroadcast)
      s' = {
        ...s,
        wLoading: s.wLoading - 1,
        wDone: s.wDone + 1,
        modState: 3,
      }
    else
      s' = {
        ...s,
        wLoading: s.wLoading - 1,
        wDone: s.wDone + 1,
        modState: 3,
        wWoken: s.wWoken + s.wWaitingCv,
        wWaitingCv: 0,
      },
  }

  val allDone = s.wDone == N_LOADERS

  action step = any {
    enterFind,
    claimLoading,
    findErrorOrAbort,
    enterCatchAfterGap,
    abortInGapStrandsLoading,
    peerParkOnLoading,
    peerAbortWhileWaiting,
    observeTerminalFast,
    wokenObserveTerminal,
    commitLoadSuccess,
    commitLoadErrorOrAbort,
    all { allDone, s' = s },
  }

  val safe = all {
    s.wIdle + s.wInFind + s.wGapPreCatch + s.wLoading + s.wWaitingCv + s.wWoken + s.wDone == N_LOADERS,
    s.wInFind <= 1,
    s.wGapPreCatch + s.wLoading <= 1,
    s.execCount <= 1,
    not(s.mxLeaked),
    s.mxHeld == (s.wInFind == 1),
    // Whenever module is in 'loading state, an active single-flight loader MUST own it
    // (proves zero stranded 'loading state that would deadlock peers forever).
    (s.modState != 1) or (s.wGapPreCatch + s.wLoading == 1),
    // Whenever module reaches terminal loaded/errored state, zero waiters remain parked
    // on __load-cv (proves condvar broadcast woke every waiter).
    (s.modState < 2) or (s.wWaitingCv == 0),
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(
      eventually(allDone and not(s.mxHeld) and not(s.mxLeaked) and s.wWaitingCv == 0)
    )
}
