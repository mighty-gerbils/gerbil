// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of Gerbil SMP lock-free Completion Dekker wakeup,
// single-winner post/error/abandon CAS, and async-abort waiter registration
// (`src/std/sync/completion.ss`).
//
// Parameterized by `const N_WAITERS: int` and `const N_POSTERS: int` (zero hardcoded
// host core counts; instantiated by `etc/verify-smp-models.py`).
//
// Proves:
//   - Single-winner mutual exclusion across concurrent post, error, and abandon.
//   - `completion-try-abandon!` wakes parked waiters via SeqCst Dekker check.
//   - Async-aborting waiters (including `%completion-wait-deadline!`) never leaks `waiters`.
//   - Weak-fair temporal progress (all waiters resolve or abort; waiters returns to 0).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_AbandonNoWake`     : abandoning leaves parked waiters stranded forever.
//   - `initBug_AbortLeaksWaiters` : aborting without unwind-protect leaks `waiters` counter.

module completion_dekker_abandon {
  const N_WAITERS: int
  const N_POSTERS: int

  type State = {
    // 0=PENDING, 1=CLAIMED, 2=POSTED, 3=ERRORED, 4=ABANDONED
    cState: int,
    winners: int,
    waiters: int,
    wakeBroadcast: bool,
    // Waiters (sum == N_WAITERS):
    wIdle: int,
    wReg: int,          // registered waiters += 1, about to park/re-check
    wParked: int,       // sleeping on cv
    wDone: int,
    // Posters/Abandoners (sum == N_POSTERS):
    pIdle: int,
    pClaiming: int,     // won 0 -> 1 CAS, writing payload before publishing 2 or 3
    pDone: int,
    // Fault witnesses:
    strandedOnAbandon: bool,
    cfgAbandonNoWake: bool,
    cfgAbortLeaksWaiters: bool,
  }

  var s: State

  pure def mkState(abandonNoWake: bool, abortLeaks: bool): State = {
    cState: 0,
    winners: 0,
    waiters: 0,
    wakeBroadcast: false,
    wIdle: N_WAITERS,
    wReg: 0,
    wParked: 0,
    wDone: 0,
    pIdle: N_POSTERS,
    pClaiming: 0,
    pDone: 0,
    strandedOnAbandon: false,
    cfgAbandonNoWake: abandonNoWake,
    cfgAbortLeaksWaiters: abortLeaks,
  }

  action initFixed                 = s' = mkState(false, false)
  action initBug_AbandonNoWake     = s' = mkState(true,  false)
  action initBug_AbortLeaksWaiters = s' = mkState(false, true)

  // Fast-path waiter observes terminal state (2, 3, or 4) with 0 mutex.
  action waiterFastDone = all {
    s.wIdle > 0,
    s.cState >= 2,
    s' = { ...s, wIdle: s.wIdle - 1, wDone: s.wDone + 1 },
  }

  // Waiter atomically registers `waiters += 1` inside unwind-protect.
  action waiterRegister = all {
    s.wIdle > 0,
    s.cState <= 1,
    s' = { ...s, wIdle: s.wIdle - 1, wReg: s.wReg + 1, waiters: s.waiters + 1 },
  }

  // Dekker re-check under mx before parking on cv.
  action waiterCheckOrPark = all {
    s.wReg > 0,
    if (s.cState >= 2)
      s' = { ...s, wReg: s.wReg - 1, wDone: s.wDone + 1, waiters: s.waiters - 1 }
    else
      s' = { ...s, wReg: s.wReg - 1, wParked: s.wParked + 1 },
  }

  // Broadcast wakes a parked waiter once terminal state is published.
  action waiterWake = all {
    s.wParked > 0,
    s.wakeBroadcast,
    s.cState >= 2,
    s' = { ...s, wParked: s.wParked - 1, wDone: s.wDone + 1, waiters: s.waiters - 1 },
  }

  // Async abort of a registered/parked waiter (deadline wait or slow wait).
  action waiterAbort = all {
    s.wParked > 0,
    s' = {
      ...s,
      wParked: s.wParked - 1,
      wDone: s.wDone + 1,
      waiters: if (s.cfgAbortLeaksWaiters) s.waiters else s.waiters - 1,
    },
  }

  // Poster wins 0 -> 1 CAS (CLAIM).
  action posterClaim = all {
    s.pIdle > 0,
    s.cState == 0,
    s' = { ...s, pIdle: s.pIdle - 1, pClaiming: s.pClaiming + 1, cState: 1, winners: s.winners + 1 },
  }

  // Poster loses CAS because cState != 0.
  action posterLose = all {
    s.pIdle > 0,
    s.cState != 0,
    s' = { ...s, pIdle: s.pIdle - 1, pDone: s.pDone + 1 },
  }

  // Winning poster publishes POSTED (2) or ERRORED (3) and wakes parked waiters if waiters > 0.
  action posterPublish = all {
    s.pClaiming > 0,
    s.cState == 1,
    s' = {
      ...s,
      pClaiming: s.pClaiming - 1,
      pDone: s.pDone + 1,
      cState: 2,
      wakeBroadcast: if (s.waiters > 0) true else s.wakeBroadcast,
    },
  }

  // Abandoner wins 0 -> 4 CAS: MUST broadcast if waiters > 0!
  action abandonWin = all {
    s.pIdle > 0,
    s.cState == 0,
    if (s.cfgAbandonNoWake)
      s' = {
        ...s,
        pIdle: s.pIdle - 1,
        pDone: s.pDone + 1,
        cState: 4,
        winners: s.winners + 1,
        strandedOnAbandon: s.wParked > 0,
      }
    else
      s' = {
        ...s,
        pIdle: s.pIdle - 1,
        pDone: s.pDone + 1,
        cState: 4,
        winners: s.winners + 1,
        wakeBroadcast: if (s.waiters > 0) true else s.wakeBroadcast,
      },
  }

  val allDone = s.wDone == N_WAITERS and s.pDone == N_POSTERS

  action step = any {
    waiterFastDone,
    waiterRegister,
    waiterCheckOrPark,
    waiterWake,
    waiterAbort,
    posterClaim,
    posterLose,
    posterPublish,
    abandonWin,
    all { allDone, s' = s },
  }

  val singleWinner = s.winners <= 1
  val waiterAccountingExact = s.waiters == s.wReg + s.wParked
  val conservation = all {
    s.wIdle + s.wReg + s.wParked + s.wDone == N_WAITERS,
    s.pIdle + s.pClaiming + s.pDone == N_POSTERS,
    s.cState >= 0, s.cState <= 4,
  }
  val noAbandonStrand = not(s.strandedOnAbandon)

  val safe = all {
    singleWinner,
    waiterAccountingExact,
    conservation,
    noAbandonStrand,
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(
      eventually(allDone and s.waiters == 0 and s.winners == 1)
    )
}
