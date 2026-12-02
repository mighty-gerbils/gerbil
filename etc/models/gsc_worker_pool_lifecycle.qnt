// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Model 23: Parameterized Quint/TLC model of the persistent `gsc -i` worker
// pool (`+gsc-worker-pool-mx+` in `src/gerbil/compiler/driver.ss` and
// `src/build/build-bach.ss`) under SMP concurrency.
//
// Proves:
//   - Exclusive checkout: no `gsc -i` child process is ever used by two
//     threads simultaneously (`doubleCheckout == false`).
//   - Bounded live worker processes: `idleProcs + activeProcs <= POOL_CAP + N_WORKERS`
//     (and `idleProcs <= POOL_CAP`).
//   - Zero orphaned/leaked `gsc -i` processes after worker crash or
//     `gsc-worker-pool-shutdown!` (`shutdown implies idleProcs == 0` once drained).
//   - Weak-fair temporal progress (all compile jobs and shutdown complete).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_DoubleCheckoutWorker`
//   - `initBug_CrashLeaksOrphanProcess`
//   - `initBug_ReturnAfterShutdownOrphan`

module gsc_worker_pool_lifecycle {
  const N_WORKERS: int
  const POOL_CAP: int

  type State = {
    shutdown: bool,
    idleProcs: int,
    activeProcs: int,
    leakedProcs: int,
    doubleCheckout: bool,
    // Workers (sum == N_WORKERS):
    wIdle: int,
    wBusy: int,
    wDone: int,
    // Fault-injection switches:
    cfgDoubleCheckout: bool,
    cfgLeakOnCrash: bool,
    cfgReturnAfterShutdown: bool,
  }

  var s: State

  pure def mkState(dblChk: bool, leakCrash: bool, retPostShut: bool): State = {
    shutdown: false,
    idleProcs: 0,
    activeProcs: 0,
    leakedProcs: 0,
    doubleCheckout: false,
    wIdle: N_WORKERS,
    wBusy: 0,
    wDone: 0,
    cfgDoubleCheckout: dblChk,
    cfgLeakOnCrash: leakCrash,
    cfgReturnAfterShutdown: retPostShut,
  }

  action initFixed                         = s' = mkState(false, false, false)
  action initBug_DoubleCheckoutWorker      = s' = mkState(true,  false, false)
  action initBug_CrashLeaksOrphanProcess   = s' = mkState(false, true,  false)
  action initBug_ReturnAfterShutdownOrphan = s' = mkState(false, false, true)

  // Worker checks out an idle pooled `gsc -i` process or spawns a fresh one.
  action acquireWorker = all {
    s.wIdle > 0,
    not(s.shutdown),
    if (s.idleProcs > 0)
      if (s.cfgDoubleCheckout and s.wIdle >= 2)
        s' = {
          ...s,
          wIdle: s.wIdle - 2,
          wBusy: s.wBusy + 2,
          idleProcs: s.idleProcs - 1,
          activeProcs: s.activeProcs + 1,
          doubleCheckout: true,
        }
      else
        s' = {
          ...s,
          wIdle: s.wIdle - 1,
          wBusy: s.wBusy + 1,
          idleProcs: s.idleProcs - 1,
          activeProcs: s.activeProcs + 1,
        }
    else
      s' = {
        ...s,
        wIdle: s.wIdle - 1,
        wBusy: s.wBusy + 1,
        activeProcs: s.activeProcs + 1,
      },
  }

  // Compile succeeds: return healthy `gsc -i` to pool (if not shutdown & below cap), else close it.
  // Bug (`cfgReturnAfterShutdown`): blindly puts process into idle pool after shutdown!
  action releaseHealthy = all {
    s.wBusy > 0,
    s.activeProcs > 0,
    if (s.shutdown)
      if (s.cfgReturnAfterShutdown)
        s' = {
          ...s,
          wBusy: s.wBusy - 1,
          wDone: s.wDone + 1,
          activeProcs: s.activeProcs - 1,
          leakedProcs: s.leakedProcs + 1,
        }
      else
        s' = {
          ...s,
          wBusy: s.wBusy - 1,
          wDone: s.wDone + 1,
          activeProcs: s.activeProcs - 1,
        }
    else if (s.idleProcs < POOL_CAP)
      s' = {
        ...s,
        wBusy: s.wBusy - 1,
        wDone: s.wDone + 1,
        activeProcs: s.activeProcs - 1,
        idleProcs: s.idleProcs + 1,
      }
    else
      s' = {
        ...s,
        wBusy: s.wBusy - 1,
        wDone: s.wDone + 1,
        activeProcs: s.activeProcs - 1,
      },
  }

  // Compile fails / `gsc -i` crashes or exceeds max-jobs: must close & reap process!
  // Bug (`cfgLeakOnCrash`): skips close-port / process-status reap -> leaks child process!
  action releaseOnCrash = all {
    s.wBusy > 0,
    s.activeProcs > 0,
    if (s.cfgLeakOnCrash)
      s' = {
        ...s,
        wBusy: s.wBusy - 1,
        wDone: s.wDone + 1,
        activeProcs: s.activeProcs - 1,
        leakedProcs: s.leakedProcs + 1,
      }
    else
      s' = {
        ...s,
        wBusy: s.wBusy - 1,
        wDone: s.wDone + 1,
        activeProcs: s.activeProcs - 1,
      },
  }

  // `gsc-worker-pool-shutdown!`: atomically marks shutdown and drains/closes all idle processes.
  action poolShutdown = all {
    not(s.shutdown),
    // Shutdown may occur once remaining jobs are done OR concurrently while jobs are active
    s.wIdle == 0,
    s' = {
      ...s,
      shutdown: true,
      idleProcs: 0,
    },
  }

  val allDone = s.wDone == N_WORKERS and s.shutdown and s.activeProcs == 0 and s.idleProcs == 0

  action step = any {
    acquireWorker,
    releaseHealthy,
    releaseOnCrash,
    poolShutdown,
    all { allDone, s' = s },
  }

  val conservation = s.wIdle + s.wBusy + s.wDone == N_WORKERS

  val boundedPool = s.idleProcs >= 0 and s.idleProcs <= POOL_CAP and s.activeProcs >= 0

  val exclusiveCheckout = not(s.doubleCheckout) and (s.wBusy == s.activeProcs)

  val zeroOrphans =
    s.leakedProcs == 0 and (s.shutdown implies s.idleProcs == 0)

  val safe = and {
    conservation,
    boundedPool,
    exclusiveCheckout,
    zeroOrphans,
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(eventually(allDone))
}
