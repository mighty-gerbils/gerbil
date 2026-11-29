// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of Gerbil SMP lock-free counting Semaphore
// Dekker SeqCst wakeup, bounded permit conservation, and async-abort wakeup relay
// (`src/std/sync/semaphore.ss`).
//
// Parameterized by `const N_WORKERS: int` and `const MAX_PERMITS: int` (zero hardcoded
// host core counts; instantiated by `etc/verify-smp-models.py`).
//
// Proves:
//   - Bounded concurrency: `inFlight <= MAX_PERMITS` and `permits + inFlight == MAX_PERMITS`.
//   - Waiter accounting exactness under atomic registration/unregistration.
//   - Async-abort wakeup relay: aborting a woken waiter before acquiring forwards signal.
//   - Weak-fair temporal progress (all workers complete; permits restored to MAX_PERMITS).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_NoAbortRelay`      : aborted woken waiter drops signal while permits & siblings exist.
//   - `initBug_AbortLeaksWaiters` : abort outside unwind-protect leaks `waiters`.
//   - `initBug_PermitOverAcquire` : acquiring without positive permit check exceeds MAX_PERMITS.

module semaphore_dekker_relay {
  const N_WORKERS: int
  const MAX_PERMITS: int

  type State = {
    permits: int,
    waiters: int,
    signals: int,
    // Workers (sum == N_WORKERS):
    nIdle: int,
    nReg: int,          // registered waiters += 1, rechecking permits
    nParked: int,       // parked on cv
    nWoken: int,        // signaled, about to retry try-acquire
    nHolding: int,      // holding 1 permit
    nDone: int,
    strandedRelay: bool,
    cfgNoAbortRelay: bool,
    cfgAbortLeaksWaiters: bool,
    cfgPermitOverAcquire: bool,
  }

  var s: State

  pure def mkState(noRelay: bool, leakW: bool, overAcq: bool): State = {
    permits: MAX_PERMITS,
    waiters: 0,
    signals: 0,
    nIdle: N_WORKERS,
    nReg: 0,
    nParked: 0,
    nWoken: 0,
    nHolding: 0,
    nDone: 0,
    strandedRelay: false,
    cfgNoAbortRelay: noRelay,
    cfgAbortLeaksWaiters: leakW,
    cfgPermitOverAcquire: overAcq,
  }

  action initFixed                 = s' = mkState(false, false, false)
  action initBug_NoAbortRelay      = s' = mkState(true,  false, false)
  action initBug_AbortLeaksWaiters = s' = mkState(false, true,  false)
  action initBug_PermitOverAcquire = s' = mkState(false, false, true)

  // Fast-path lock-free CAS permit acquisition.
  action idleFastAcquire = all {
    s.nIdle > 0,
    s.permits > 0 or s.cfgPermitOverAcquire,
    s' = {
      ...s,
      nIdle: s.nIdle - 1,
      nHolding: s.nHolding + 1,
      permits: if (s.permits > 0) s.permits - 1 else 0,
    },
  }

  // No permit available: register waiters += 1 inside unwind-protect.
  action idleRegisterSlow = all {
    s.nIdle > 0,
    s.permits == 0,
    s' = { ...s, nIdle: s.nIdle - 1, nReg: s.nReg + 1, waiters: s.waiters + 1 },
  }

  // Dekker recheck under mx before parking.
  action regCheckOrPark = all {
    s.nReg > 0,
    if (s.permits > 0)
      s' = {
        ...s,
        nReg: s.nReg - 1,
        nHolding: s.nHolding + 1,
        permits: s.permits - 1,
        waiters: s.waiters - 1,
      }
    else
      s' = { ...s, nReg: s.nReg - 1, nParked: s.nParked + 1 },
  }

  // Deliver wakeup signal to a parked waiter.
  action deliverWake = all {
    s.nParked > 0,
    s.signals > 0,
    s' = { ...s, nParked: s.nParked - 1, nWoken: s.nWoken + 1, signals: s.signals - 1 },
  }

  // Woken waiter immediately tries lock-free CAS acquire.
  action wokenTryAcquire = all {
    s.nWoken > 0,
    if (s.permits > 0)
      s' = {
        ...s,
        nWoken: s.nWoken - 1,
        nHolding: s.nHolding + 1,
        permits: s.permits - 1,
        waiters: s.waiters - 1,
      }
    else
      s' = { ...s, nWoken: s.nWoken - 1, nParked: s.nParked + 1 },
  }

  // Async abort / timeout of a woken waiter BEFORE acquiring: must decrement waiters
  // and relay wakeup signal if permits > 0 and other waiters remain!
  action wokenAbort = all {
    s.nWoken > 0,
    if (s.permits > 0 and s.nParked > 0) (
      if (s.cfgNoAbortRelay)
        s' = {
          ...s,
          nWoken: s.nWoken - 1,
          nDone: s.nDone + 1,
          waiters: if (s.cfgAbortLeaksWaiters) s.waiters else s.waiters - 1,
          strandedRelay: (s.signals == 0 and s.nWoken == 1),
        }
      else
        s' = {
          ...s,
          nWoken: s.nWoken - 1,
          nDone: s.nDone + 1,
          waiters: if (s.cfgAbortLeaksWaiters) s.waiters else s.waiters - 1,
          signals: if (s.signals < s.nParked) s.signals + 1 else s.signals,
        }
    ) else
      s' = {
        ...s,
        nWoken: s.nWoken - 1,
        nDone: s.nDone + 1,
        waiters: if (s.cfgAbortLeaksWaiters) s.waiters else s.waiters - 1,
      },
  }

  // Release permit via SeqCst CAS + Dekker waiters check.
  action releasePermit = all {
    s.nHolding > 0,
    s' = {
      ...s,
      nHolding: s.nHolding - 1,
      nDone: s.nDone + 1,
      permits: s.permits + 1,
      signals: if (s.waiters > 0 and s.signals < s.nParked) s.signals + 1 else s.signals,
    },
  }

  val allDone = s.nDone == N_WORKERS

  action step = any {
    idleFastAcquire,
    idleRegisterSlow,
    regCheckOrPark,
    deliverWake,
    wokenTryAcquire,
    wokenAbort,
    releasePermit,
    all { allDone, s' = s },
  }

  val permitConservation = all {
    s.nHolding <= MAX_PERMITS,
    s.permits >= 0,
    s.permits + s.nHolding == MAX_PERMITS,
  }

  val accountingExact = all {
    s.nIdle + s.nReg + s.nParked + s.nWoken + s.nHolding + s.nDone == N_WORKERS,
    s.waiters == s.nReg + s.nParked + s.nWoken,
    s.signals >= 0,
  }

  val noStrandedRelay = not(s.strandedRelay)

  val safe = all {
    permitConservation,
    accountingExact,
    noStrandedRelay,
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(
      eventually(allDone and s.permits == MAX_PERMITS and s.waiters == 0)
    )
}
