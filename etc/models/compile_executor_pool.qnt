// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of the Gerbil parallel compile executor pool
// (`src/gerbil/compiler/base.ss`: `open-compile-executor`, `next-job-into!`,
// `complete-once!`, `worker`, and `close!`).
//
// Parameterized by `const N_WORKERS: int` and `const N_JOBS: int`
// (zero hardcoded host core counts; instantiated across ci4, host
// GERBIL_BUILD_CORES, and 2x sim by `etc/verify-smp-models.py`).
//
// Proves:
//   - Zero bare mutex abandonment: `next-job-into!` uses owned
//     `__runtime-mx-lock-into!` / `__runtime-mx-unlock-if-held!` +
//     `##mutex-signal-and-condvar-wait!`, so async interrupts never abandon `mx`.
//   - Zero `active` counter leak on worker abort: `job-box` is populated
//     atomically alongside `active += 1` under `(not interrupts-enabled)`, and
//     `worker`'s `unwind-protect` invokes uninterruptible `complete-once!`
//     exactly once, decrementing `active`, propagating failure to dependents,
//     and broadcasting `cv`.
//   - Strict dependency failure propagation: dependent jobs never execute
//     their body when an upstream dependency failed.
//   - Zero lost wakeup on `close!`: `close!` sets `producer-closed?`
//     uninterruptibly under `mx`, broadcasts `cv`, and joins all workers.
//   - Weak-fair temporal liveness (`eventually(allDone)`).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_BareMutexAbandon`      : bare `mutex-lock!`/`mutex-unlock! mx cv`
//                                       abandons `mx` on async abort!
//   - `initBug_AbortLeaksActive`      : worker aborted after `active += 1` skips
//                                       `unwind-protect` `complete-once!` -> hang!
//   - `initBug_SkipFailPropagation`   : dependent runs body despite failed root!
//   - `initBug_CloseMissesBroadcast`  : `close!` omits `cv` broadcast -> parked
//                                       workers hang forever!

module compile_executor_pool {
  const N_WORKERS: int
  const N_JOBS: int

  type State = {
    mxHeld: bool,
    producerClosed: bool,
    active: int,
    firstErrorSet: bool,
    // Root job (1 job): 0=queued, 1=running, 2=done_ok, 3=done_fail
    rootPhase: int,
    // Dependent jobs (N_JOBS - 1 jobs depending on root):
    depWaiting: int,
    depQueued: int,
    depRunning: int,
    depDone: int,
    depPreFailed: bool,
    // Worker pool (sum == N_WORKERS):
    wIdle: int,
    wParked: int,
    wRunningRoot: int,
    wRunningDep: int,
    wDone: int,
    // Bounded external worker aborts (at most N_WORKERS - 1 so >= 1 worker survives to drain)
    abortsLeft: int,
    // Closer: 0=open, 1=closed_broadcast, 2=joined_done
    closerPhase: int,
    // Fault witnesses:
    mxAbandoned: bool,
    activeLeaked: bool,
    depRanOnFailedRoot: bool,
    // Fault-injection switches:
    cfgBareMutex: bool,
    cfgAbortNoUnwind: bool,
    cfgNoFailProp: bool,
    cfgCloseNoBroadcast: bool,
  }

  var s: State

  pure def mkState(bareMx: bool, noUnwind: bool, noFailProp: bool, noBcast: bool): State = {
    mxHeld: false,
    producerClosed: false,
    active: 0,
    firstErrorSet: false,
    rootPhase: 0,
    depWaiting: N_JOBS - 1,
    depQueued: 0,
    depRunning: 0,
    depDone: 0,
    depPreFailed: false,
    wIdle: N_WORKERS,
    wParked: 0,
    wRunningRoot: 0,
    wRunningDep: 0,
    wDone: 0,
    abortsLeft: if (N_WORKERS > 1) N_WORKERS - 1 else 0,
    closerPhase: 0,
    mxAbandoned: false,
    activeLeaked: false,
    depRanOnFailedRoot: false,
    cfgBareMutex: bareMx,
    cfgAbortNoUnwind: noUnwind,
    cfgNoFailProp: noFailProp,
    cfgCloseNoBroadcast: noBcast,
  }

  action initFixed = all { s' = mkState(false, false, false, false) }
  action initBug_BareMutexAbandon = all { s' = mkState(true, false, false, false) }
  action initBug_AbortLeaksActive = all { s' = mkState(false, true, false, false) }
  action initBug_SkipFailPropagation = all { s' = mkState(false, false, true, false) }
  action initBug_CloseMissesBroadcast = all { s' = mkState(false, false, false, true) }

  // 1. Worker dequeues root job atomically (`active += 1`, `job-box[0] = root`)
  action workerDequeueRoot = all {
    not(s.mxHeld),
    s.wIdle > 0,
    s.rootPhase == 0,
    s' = { ...s,
      wIdle: s.wIdle - 1,
      wRunningRoot: s.wRunningRoot + 1,
      rootPhase: 1,
      active: s.active + 1,
    },
  }

  // 2. Worker dequeues a ready dependent job atomically
  action workerDequeueDep = all {
    not(s.mxHeld),
    s.wIdle > 0,
    s.depQueued > 0,
    s' = { ...s,
      wIdle: s.wIdle - 1,
      wRunningDep: s.wRunningDep + 1,
      depQueued: s.depQueued - 1,
      depRunning: s.depRunning + 1,
      active: s.active + 1,
    },
  }

  // 3. Worker finds no ready job while work may still arrive -> parks on `cv`
  action workerPark = all {
    not(s.mxHeld),
    s.wIdle > 0,
    s.rootPhase != 0,
    s.depQueued == 0,
    not(s.producerClosed and s.active == 0),
    s' = { ...s,
      wIdle: s.wIdle - 1,
      wParked: s.wParked + 1,
    },
  }

  // 4. Negative control: bare `mutex-lock!`/`mutex-unlock! mx cv` abandons `mx` on abort
  action workerBareMxAbort = all {
    s.cfgBareMutex,
    not(s.mxHeld),
    s.wIdle > 0,
    s' = { ...s,
      mxHeld: true,
      mxAbandoned: true,
      wIdle: s.wIdle - 1,
      wDone: s.wDone + 1,
    },
  }

  // 5. Worker observes `producerClosed and active == 0` with empty queue -> exits cleanly
  action workerExitClean = all {
    not(s.mxHeld),
    s.wIdle > 0,
    s.producerClosed,
    s.active == 0,
    s.rootPhase != 0,
    s.depQueued == 0,
    s' = { ...s,
      wIdle: s.wIdle - 1,
      wDone: s.wDone + 1,
    },
  }

  // 6. Worker finishes root job cleanly -> unlocks waiting dependents and broadcasts `cv`
  action workerCompleteRootOk = all {
    not(s.mxHeld),
    s.wRunningRoot > 0,
    s.rootPhase == 1,
    s' = { ...s,
      wRunningRoot: s.wRunningRoot - 1,
      wIdle: s.wIdle + 1 + s.wParked,
      wParked: 0,
      rootPhase: 2,
      active: s.active - 1,
      depQueued: s.depQueued + s.depWaiting,
      depWaiting: 0,
    },
  }

  // 7. Worker finishes root job with error -> marks failure, propagates `depPreFailed`, broadcasts `cv`
  action workerCompleteRootFail = all {
    not(s.mxHeld),
    s.wRunningRoot > 0,
    s.rootPhase == 1,
    s' = { ...s,
      wRunningRoot: s.wRunningRoot - 1,
      wIdle: s.wIdle + 1 + s.wParked,
      wParked: 0,
      rootPhase: 3,
      firstErrorSet: true,
      depPreFailed: not(s.cfgNoFailProp),
      active: s.active - 1,
      depQueued: s.depQueued + s.depWaiting,
      depWaiting: 0,
    },
  }

  // 8. Async abort hits worker while executing root job
  action workerAbortRoot = all {
    not(s.mxHeld),
    s.wRunningRoot > 0,
    s.rootPhase == 1,
    s.abortsLeft > 0,
    if (s.cfgAbortNoUnwind) {
      // Bug: missing `unwind-protect` skips `complete-once!` -> leaks `active`
      s' = { ...s,
        wRunningRoot: s.wRunningRoot - 1,
        wDone: s.wDone + 1,
        abortsLeft: s.abortsLeft - 1,
        activeLeaked: true,
      }
    } else {
      // Fixed: `unwind-protect` invokes uninterruptible `complete-once!`, releasing dependents & waking pool
      s' = { ...s,
        wRunningRoot: s.wRunningRoot - 1,
        wDone: s.wDone + 1,
        wIdle: s.wIdle + s.wParked,
        wParked: 0,
        abortsLeft: s.abortsLeft - 1,
        rootPhase: 3,
        firstErrorSet: true,
        depPreFailed: not(s.cfgNoFailProp),
        active: s.active - 1,
        depQueued: s.depQueued + s.depWaiting,
        depWaiting: 0,
      }
    },
  }

  // 9. Worker completes a dependent job (skipping body when `depPreFailed`)
  action workerCompleteDep = all {
    not(s.mxHeld),
    s.wRunningDep > 0,
    s.depRunning > 0,
    val ranBad = s.rootPhase == 3 and not(s.depPreFailed)
    s' = { ...s,
      wRunningDep: s.wRunningDep - 1,
      wIdle: s.wIdle + 1 + s.wParked,
      wParked: 0,
      depRunning: s.depRunning - 1,
      depDone: s.depDone + 1,
      active: s.active - 1,
      depRanOnFailedRoot: s.depRanOnFailedRoot or ranBad,
    },
  }

  // 10. Async abort hits worker while executing dependent job
  action workerAbortDep = all {
    not(s.mxHeld),
    s.wRunningDep > 0,
    s.depRunning > 0,
    s.abortsLeft > 0,
    if (s.cfgAbortNoUnwind) {
      s' = { ...s,
        wRunningDep: s.wRunningDep - 1,
        wDone: s.wDone + 1,
        abortsLeft: s.abortsLeft - 1,
        activeLeaked: true,
      }
    } else {
      s' = { ...s,
        wRunningDep: s.wRunningDep - 1,
        wDone: s.wDone + 1,
        wIdle: s.wIdle + s.wParked,
        wParked: 0,
        abortsLeft: s.abortsLeft - 1,
        depRunning: s.depRunning - 1,
        depDone: s.depDone + 1,
        active: s.active - 1,
        firstErrorSet: true,
      }
    },
  }

  // 11. `close!` sets `producerClosed` and broadcasts `cv` (unless buggy)
  action closerClose = all {
    not(s.mxHeld),
    s.closerPhase == 0,
    if (s.cfgCloseNoBroadcast) {
      s' = { ...s,
        producerClosed: true,
        closerPhase: 1,
      }
    } else {
      s' = { ...s,
        producerClosed: true,
        closerPhase: 1,
        wIdle: s.wIdle + s.wParked,
        wParked: 0,
      }
    },
  }

  // 12. `close!` finishes joining all workers
  action closerJoinDone = all {
    not(s.mxHeld),
    s.closerPhase == 1,
    s.wDone == N_WORKERS,
    s' = { ...s, closerPhase: 2 },
  }

  action step = any {
    workerDequeueRoot,
    workerDequeueDep,
    workerPark,
    workerBareMxAbort,
    workerExitClean,
    workerCompleteRootOk,
    workerCompleteRootFail,
    workerAbortRoot,
    workerCompleteDep,
    workerAbortDep,
    closerClose,
    closerJoinDone,
  }

  val workerConservation =
    s.wIdle + s.wParked + s.wRunningRoot + s.wRunningDep + s.wDone == N_WORKERS

  val depConservation =
    s.depWaiting + s.depQueued + s.depRunning + s.depDone == N_JOBS - 1

  val activeExact =
    s.active == s.wRunningRoot + s.wRunningDep and s.active >= 0

  val noLostWakeupHang =
    not(s.closerPhase == 1 and s.wIdle == 0 and s.wRunningRoot == 0 and s.wRunningDep == 0
        and s.wParked > 0 and s.active == 0 and s.rootPhase != 0 and s.depQueued == 0)

  val safe = and {
    workerConservation,
    depConservation,
    activeExact,
    not(s.mxAbandoned),
    not(s.activeLeaked),
    not(s.depRanOnFailedRoot),
    noLostWakeupHang,
    (s.closerPhase == 2) implies (
      s.active == 0 and (s.rootPhase == 2 or s.rootPhase == 3) and s.depDone == N_JOBS - 1
    ),
  }

  val allDone =
    s.closerPhase == 2 and s.wDone == N_WORKERS and s.active == 0
      and (s.rootPhase == 2 or s.rootPhase == 3) and s.depDone == N_JOBS - 1

  temporal progress =
    always(allDone or enabled(step))
      and weakFair(step, Set(s)).implies(eventually(allDone))
}
