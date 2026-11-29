// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of Gerbil SMP parallel-connect ConnectionPool
// (`src/std/db/connpool.ss`) using EXACT SYMMETRY COUNTER ABSTRACTION.
//
// Parameterized by `const N_WORKERS: int` and `const MAX_CAP: int` (zero hardcoded
// host core counts; instantiated across the 4-core CI floor, host `GERBIL_BUILD_CORES`,
// and 2x oversubscribed simulation by `etc/verify-smp-models.py`).
//
// Counter abstraction is mathematically bisimilar to N_WORKERS labeled symmetric
// threads modulo thread-ID permutation symmetry, eliminating N! explosion while
// exhaustively verifying 100% of interleavings in TLC.
//
// Positive model (`initFixed`): exhaustively verified by TLC for `safe` + `progress`.
// Negative controls (TLC must falsify `safe` with a concrete counterexample):
//   - `initBug_NoPendingReserve`: checking `out < MAX_CAP` without `pending` exceeds `MAX_CAP`.
//   - `initBug_NoAbortRelease`  : failing/aborting `connect` leaks `pending` reservation.
//   - `initBug_CommitAfterClose`: committing late `connect` after `close` hands out closed-pool conn.
//   - `initBug_NoAbortForward`  : terminating a woken waiter without forwarding signal strands sibling.

module connpool_parallel_connect {
  const N_WORKERS: int
  const MAX_CAP: int

  type State = {
    nIdle: int,
    nConnecting: int,          // executing (cp.connect) concurrently outside cp.mx
    nCheckedOut: int,          // holding live Driver
    nWaiting: int,             // parked on cp.cv
    nWoken: int,               // signaled, re-entering get loop
    nDone: int,                // finished
    conns: int,                // idle pooled connections
    out: int,                  // tracked in cp.out
    pending: int,              // reserved in-flight connects
    waiters: int,              // cp.waiters
    signals: int,              // pending wakeup signals for nWaiting
    closed: bool,
    committedAfterClose: bool,
    lateUnclosedConns: int,
    strandedWakeup: bool,
    cfgNoPendingReserve: bool,
    cfgNoAbortRelease: bool,
    cfgCommitAfterClose: bool,
    cfgNoAbortForward: bool,
  }

  var s: State

  pure def mkState(noPending: bool, noAbortRel: bool, commitClose: bool, noAbortFwd: bool): State = {
    nIdle: N_WORKERS,
    nConnecting: 0,
    nCheckedOut: 0,
    nWaiting: 0,
    nWoken: 0,
    nDone: 0,
    conns: 0,
    out: 0,
    pending: 0,
    waiters: 0,
    signals: 0,
    closed: false,
    committedAfterClose: false,
    lateUnclosedConns: 0,
    strandedWakeup: false,
    cfgNoPendingReserve: noPending,
    cfgNoAbortRelease: noAbortRel,
    cfgCommitAfterClose: commitClose,
    cfgNoAbortForward: noAbortFwd,
  }

  action initFixed                = s' = mkState(false, false, false, false)
  action initBug_NoPendingReserve = s' = mkState(true,  false, false, false)
  action initBug_NoAbortRelease   = s' = mkState(false, true,  false, false)
  action initBug_CommitAfterClose = s' = mkState(false, false, true,  false)
  action initBug_NoAbortForward   = s' = mkState(false, false, false, true)

  pure def clampSig(sig: int, waiting: int): int =
    if (sig > waiting) waiting else sig

  // Idle worker pops idle connection.
  action idleGetPop = all {
    s.nIdle > 0, not(s.closed), s.conns > 0,
    s' = { ...s, nIdle: s.nIdle - 1, nCheckedOut: s.nCheckedOut + 1, conns: s.conns - 1, out: s.out + 1 },
  }

  // Woken waiter pops idle connection.
  action wokenGetPop = all {
    s.nWoken > 0, not(s.closed), s.conns > 0,
    s' = { ...s, nWoken: s.nWoken - 1, waiters: s.waiters - 1, nCheckedOut: s.nCheckedOut + 1, conns: s.conns - 1, out: s.out + 1 },
  }

  // Idle worker reserves connect slot under cp.mx and runs (cp.connect) outside lock.
  action idleReserveConnect = all {
    s.nIdle > 0, not(s.closed), s.conns == 0,
    if (s.cfgNoPendingReserve) (s.out < MAX_CAP) else (s.out + s.pending < MAX_CAP),
    s' = { ...s, nIdle: s.nIdle - 1, nConnecting: s.nConnecting + 1, pending: s.pending + 1 },
  }

  // Woken waiter reserves connect slot.
  action wokenReserveConnect = all {
    s.nWoken > 0, not(s.closed), s.conns == 0,
    if (s.cfgNoPendingReserve) (s.out < MAX_CAP) else (s.out + s.pending < MAX_CAP),
    s' = { ...s, nWoken: s.nWoken - 1, waiters: s.waiters - 1, nConnecting: s.nConnecting + 1, pending: s.pending + 1 },
  }

  // Idle worker sees pool at capacity and parks on cp.cv.
  action idleParkWait = all {
    s.nIdle > 0, not(s.closed), s.conns == 0,
    if (s.cfgNoPendingReserve) (s.out >= MAX_CAP) else (s.out + s.pending >= MAX_CAP),
    s' = { ...s, nIdle: s.nIdle - 1, nWaiting: s.nWaiting + 1, waiters: s.waiters + 1 },
  }

  // Woken waiter sees pool still at capacity and re-parks.
  action wokenReparkWait = all {
    s.nWoken > 0, not(s.closed), s.conns == 0,
    if (s.cfgNoPendingReserve) (s.out >= MAX_CAP) else (s.out + s.pending >= MAX_CAP),
    s' = { ...s, nWoken: s.nWoken - 1, nWaiting: s.nWaiting + 1 },
  }

  // Idle or woken worker observes closed pool.
  action idleSeesClosed = all {
    s.nIdle > 0, s.closed,
    s' = { ...s, nIdle: s.nIdle - 1, nDone: s.nDone + 1 },
  }

  action wokenSeesClosed = all {
    s.nWoken > 0, s.closed,
    s' = { ...s, nWoken: s.nWoken - 1, waiters: s.waiters - 1, nDone: s.nDone + 1 },
  }

  // (cp.connect) succeeds outside cp.mx and runs `%cp-connect-commit!`.
  action connectCommit = all {
    s.nConnecting > 0,
    if (s.closed) (
      if (s.cfgCommitAfterClose)
        s' = {
          ...s,
          nConnecting: s.nConnecting - 1,
          pending: s.pending - 1,
          nCheckedOut: s.nCheckedOut + 1,
          out: s.out + 1,
          committedAfterClose: true,
          lateUnclosedConns: s.lateUnclosedConns + 1,
        }
      else
        s' = { ...s, nConnecting: s.nConnecting - 1, pending: s.pending - 1, nDone: s.nDone + 1 }
    ) else
      s' = { ...s, nConnecting: s.nConnecting - 1, pending: s.pending - 1, nCheckedOut: s.nCheckedOut + 1, out: s.out + 1 },
  }

  // (cp.connect) fails or thread terminated: `%cp-connect-abort!` releases pending & wakes 1 waiter.
  action connectAbort = all {
    s.nConnecting > 0,
    s' = {
      ...s,
      nConnecting: s.nConnecting - 1,
      nDone: s.nDone + 1,
      pending: if (s.cfgNoAbortRelease) s.pending else s.pending - 1,
      signals: if (not(s.cfgNoAbortRelease) and s.nWaiting > s.signals) s.signals + 1 else s.signals,
    },
  }

  // Return checked-out connection (`connection-pool-put`).
  action putConn = all {
    s.nCheckedOut > 0,
    if (s.closed)
      s' = { ...s, nCheckedOut: s.nCheckedOut - 1, nDone: s.nDone + 1, out: if (s.out > 0) s.out - 1 else 0 }
    else
      s' = {
        ...s,
        nCheckedOut: s.nCheckedOut - 1,
        nDone: s.nDone + 1,
        out: s.out - 1,
        conns: s.conns + 1,
        signals: if (s.nWaiting > s.signals) s.signals + 1 else s.signals,
      },
  }

  // Discard checked-out connection (`connection-pool-release`).
  action releaseConn = all {
    s.nCheckedOut > 0,
    s' = {
      ...s,
      nCheckedOut: s.nCheckedOut - 1,
      nDone: s.nDone + 1,
      out: if (s.out > 0) s.out - 1 else 0,
      signals: if (not(s.closed) and s.nWaiting > s.signals) s.signals + 1 else s.signals,
    },
  }

  // Deliver wakeup signal to a parked waiter.
  action deliverWakeup = all {
    s.nWaiting > 0, s.signals > 0,
    s' = { ...s, nWaiting: s.nWaiting - 1, nWoken: s.nWoken + 1, signals: s.signals - 1 },
  }

  // Parked waiter times out on deadline.
  action waitTimeout = all {
    s.nWaiting > 0,
    s' = {
      ...s,
      nWaiting: s.nWaiting - 1,
      waiters: s.waiters - 1,
      nDone: s.nDone + 1,
      signals: clampSig(s.signals, s.nWaiting - 1),
    },
  }

  // Woken waiter terminated before consuming slot (`%cp-get-wait-abort!`):
  // must forward wakeup to remaining sibling waiter when pool has resource/capacity/closed.
  action wokenAbort = all {
    s.nWoken > 0,
    if (s.nWaiting > 0 and (s.closed or s.conns > 0 or s.out + s.pending < MAX_CAP)) (
      if (s.cfgNoAbortForward)
        s' = {
          ...s,
          nWoken: s.nWoken - 1,
          waiters: s.waiters - 1,
          nDone: s.nDone + 1,
          strandedWakeup: (s.signals == 0 and s.nWoken == 1),
        }
      else
        s' = {
          ...s,
          nWoken: s.nWoken - 1,
          waiters: s.waiters - 1,
          nDone: s.nDone + 1,
          signals: if (s.nWaiting > s.signals) s.signals + 1 else s.signals,
        }
    ) else
      s' = { ...s, nWoken: s.nWoken - 1, waiters: s.waiters - 1, nDone: s.nDone + 1 },
  }

  // Close pool: marks closed, clears conns/out, broadcasts all parked waiters outside lock.
  action closePool = all {
    not(s.closed),
    s' = { ...s, closed: true, conns: 0, out: 0, signals: s.nWaiting },
  }

  val allDone = s.nDone == N_WORKERS

  action step = any {
    idleGetPop,
    wokenGetPop,
    idleReserveConnect,
    wokenReserveConnect,
    idleParkWait,
    wokenReparkWait,
    idleSeesClosed,
    wokenSeesClosed,
    connectCommit,
    connectAbort,
    putConn,
    releaseConn,
    deliverWakeup,
    waitTimeout,
    wokenAbort,
    closePool,
    all { allDone, s' = s },
  }

  val workerConservation =
    s.nIdle + s.nConnecting + s.nCheckedOut + s.nWaiting + s.nWoken + s.nDone == N_WORKERS

  val capacitySafe =
    s.conns + s.out + s.pending <= MAX_CAP

  val countersNonNegative = all {
    s.nIdle >= 0, s.nConnecting >= 0, s.nCheckedOut >= 0,
    s.nWaiting >= 0, s.nWoken >= 0, s.nDone >= 0,
    s.conns >= 0, s.out >= 0, s.pending >= 0, s.waiters >= 0, s.signals >= 0,
  }

  val pendingMatchesInFlight = s.pending == s.nConnecting
  val waitersMatchesParked = s.waiters == s.nWaiting + s.nWoken
  val closedSafety = not(s.committedAfterClose) and s.lateUnclosedConns == 0 and (s.closed implies s.conns == 0)
  val noStrandedWakeup = not(s.strandedWakeup)

  val safe = all {
    workerConservation,
    capacitySafe,
    countersNonNegative,
    pendingMatchesInFlight,
    waitersMatchesParked,
    closedSafety,
    noStrandedWakeup,
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(eventually(allDone and s.pending == 0 and s.waiters == 0))
}
