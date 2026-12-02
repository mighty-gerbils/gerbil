// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Model 20 (v2): Adversarial multi-module Quint/TLC model of Gerbil SMP
// parallel expander single-flight (`core-import-module`), source-vs-.ssi
// identity aliasing, atomic `.ssi` publication (vs torn reads), cross-thread
// cycle detection, and lazy `phi-context` shift publication.
//
// Proves:
//   - Single-flight per logical module identity (across BOTH source path and
//     compiled `.ssi` path): at most ONE expansion per module (`execA <= 1`, `execB <= 1`).
//   - Zero torn `.ssi` reads during concurrent `std/make` compilation + expansion
//     (atomic temp-file + `rename-file` publication).
//   - Zero deadlock on cross-thread mutual import cycles (`A -> B` & `B -> A`):
//     wait-graph cycle detector under `__module-registry-mx` raises "Cyclic expansion".
//   - Zero stranded `'expanding` entries or parked waiters on error/async abort.
//   - Race-free lazy `phi-context` shift on shared `prelude-context`.
//
// Negative controls (7 — TLC must falsify `safe`):
//   1. `initBug_DoubleExpandRace`
//   2. `initBug_AbortStrandsExpanding`
//   3. `initBug_UnlockedPhiShiftOverwrite`
//   4. `initBug_SkipBroadcastOnError`
//   5. `initBug_SourceVsSsiDuplicateExpand`
//   6. `initBug_TornSsiReadMidWrite`
//   7. `initBug_CrossThreadCycleDeadlock`

module expander_single_flight_dag {
  const N_WORKERS: int

  // regA / regB: 0=absent, 1=expanding, 2=ready, 3=errored
  // ssiDiskA: 0=absent, 1=writing-truncated (buggy direct write), 2=complete-atomic
  type State = {
    regA: int,
    regB: int,
    ssiDiskA: int,
    execA: int,
    execB: int,
    phiSlot: int,
    // Cross-thread wait-graph cycle scenario (T1 owns A wants B, T2 owns B wants A)
    t1WaitB: bool,
    t2WaitA: bool,
    // Fault flags:
    phiShiftOverwrite: bool,
    tornSsiRead: bool,
    cycleDeadlock: bool,
    // Workers (sum == N_WORKERS):
    wIdle: int,
    wExpandingA: int,
    wExpandingB: int,
    wInPhiShift: int,
    wWaitingA: int,
    wWokenA: int,
    wDone: int,
    // Fault-injection switches:
    cfgDoubleExpand: bool,
    cfgAbortStrands: bool,
    cfgUnlockedPhiShift: bool,
    cfgSkipErrBroadcast: bool,
    cfgSourceSsiAlias: bool,
    cfgNonAtomicSsiWrite: bool,
    cfgNoCycleDetect: bool,
  }

  var s: State

  pure def mkState(
    dblExp: bool, abortStrands: bool, unlockedPhi: bool, skipBcast: bool,
    aliasDup: bool, nonAtomSsi: bool, noCycle: bool
  ): State = {
    regA: 0,
    regB: 0,
    ssiDiskA: 0,
    execA: 0,
    execB: 0,
    phiSlot: 0,
    t1WaitB: false,
    t2WaitA: false,
    phiShiftOverwrite: false,
    tornSsiRead: false,
    cycleDeadlock: false,
    wIdle: N_WORKERS,
    wExpandingA: 0,
    wExpandingB: 0,
    wInPhiShift: 0,
    wWaitingA: 0,
    wWokenA: 0,
    wDone: 0,
    cfgDoubleExpand: dblExp,
    cfgAbortStrands: abortStrands,
    cfgUnlockedPhiShift: unlockedPhi,
    cfgSkipErrBroadcast: skipBcast,
    cfgSourceSsiAlias: aliasDup,
    cfgNonAtomicSsiWrite: nonAtomSsi,
    cfgNoCycleDetect: noCycle,
  }

  action initFixed                          = s' = mkState(false, false, false, false, false, false, false)
  action initBug_DoubleExpandRace           = s' = mkState(true,  false, false, false, false, false, false)
  action initBug_AbortStrandsExpanding      = s' = mkState(false, true,  false, false, false, false, false)
  action initBug_UnlockedPhiShiftOverwrite  = s' = mkState(false, false, true,  false, false, false, false)
  action initBug_SkipBroadcastOnError       = s' = mkState(false, false, false, true,  false, false, false)
  action initBug_SourceVsSsiDuplicateExpand = s' = mkState(false, false, false, false, true,  false, false)
  action initBug_TornSsiReadMidWrite        = s' = mkState(false, false, false, false, false, true,  false)
  action initBug_CrossThreadCycleDeadlock   = s' = mkState(false, false, false, false, false, false, true)

  // Worker claims expansion of module A (source path).
  action claimExpandA = all {
    s.wIdle > 0,
    s.regA == 0,
    s' = {
      ...s,
      wIdle: s.wIdle - 1,
      wExpandingA: s.wExpandingA + 1,
      regA: if (s.cfgDoubleExpand) 0 else 1,
      execA: s.execA + 1,
    },
  }

  // Another worker claims expansion of module B concurrently (independent in DAG).
  action claimExpandB = all {
    s.wIdle > 0,
    s.regB == 0,
    s' = {
      ...s,
      wIdle: s.wIdle - 1,
      wExpandingB: s.wExpandingB + 1,
      regB: 1,
      execB: s.execB + 1,
    },
  }

  // While A is expanding (or ready from source), compiler begins writing A.ssi to disk.
  // Fixed: atomic tmp + rename jumps directly 0 -> 2 (never exposes truncated file).
  // Bug (`cfgNonAtomicSsiWrite`): exposes ssiDiskA == 1 (truncated mid-write!).
  action publishSsiStart = all {
    s.regA == 2,
    s.ssiDiskA == 0,
    s' = {
      ...s,
      ssiDiskA: if (s.cfgNonAtomicSsiWrite) 1 else 2,
    },
  }

  action publishSsiFinish = all {
    s.ssiDiskA == 1,
    s' = { ...s, ssiDiskA: 2 },
  }

  // Peer worker imports `:pkg/A` (library path).
  // Fixed: checks logical module-id first -> hits in-memory regA (no re-expand, no torn disk read!).
  // Bug (`cfgSourceSsiAlias`): ignores id alias and re-expands A.ssi from disk (`execA += 1`)!
  // Bug (`cfgNonAtomicSsiWrite`): reads truncated A.ssi while ssiDiskA == 1 (`tornSsiRead = true`)!
  action peerImportLibA = all {
    s.wIdle > 0,
    s.regA == 2 or s.regA == 3,
    if (s.cfgNonAtomicSsiWrite and s.ssiDiskA == 1)
      s' = { ...s, wIdle: s.wIdle - 1, wDone: s.wDone + 1, tornSsiRead: true }
    else if (s.cfgSourceSsiAlias and s.regA == 2 and s.ssiDiskA == 2)
      s' = { ...s, wIdle: s.wIdle - 1, wInPhiShift: s.wInPhiShift + 1, execA: s.execA + 1 }
    else
      s' = {
        ...s,
        wIdle: s.wIdle - 1,
        wInPhiShift: if (s.regA == 2) s.wInPhiShift + 1 else s.wInPhiShift,
        wDone: if (s.regA == 3) s.wDone + 1 else s.wDone,
      },
  }

  // Peer worker sees regA == 1 ('expanding) and parks on condvar.
  action peerParkOnA = all {
    s.wIdle > 0,
    s.regA == 1,
    s' = { ...s, wIdle: s.wIdle - 1, wWaitingA: s.wWaitingA + 1 },
  }

  // Cross-thread mutual cycle test: while A is expanding and B is expanding, A requests B
  // and B requests A.
  // Fixed: wait-graph cycle check detects cycle and immediately errors B without deadlocking!
  // Bug (`cfgNoCycleDetect`): both park waiting on each other -> permanent deadlock!
  action crossThreadCycleCheck = all {
    s.wExpandingA > 0,
    s.wExpandingB > 0,
    not(s.t1WaitB),
    not(s.t2WaitA),
    if (s.cfgNoCycleDetect)
      s' = { ...s, t1WaitB: true, t2WaitA: true, cycleDeadlock: true }
    else
      // Cycle detector breaks cycle by raising Cyclic expansion in B cleanly
      s' = { ...s, wExpandingB: s.wExpandingB - 1, wDone: s.wDone + 1, regB: 3 },
  }

  action expandASuccess = all {
    s.wExpandingA > 0,
    not(s.t1WaitB),
    s' = {
      ...s,
      wExpandingA: s.wExpandingA - 1,
      wInPhiShift: s.wInPhiShift + 1,
      regA: 2,
      wWokenA: s.wWokenA + s.wWaitingA,
      wWaitingA: 0,
    },
  }

  action expandBSuccess = all {
    s.wExpandingB > 0,
    not(s.t2WaitA),
    s' = {
      ...s,
      wExpandingB: s.wExpandingB - 1,
      wInPhiShift: s.wInPhiShift + 1,
      regB: 2,
    },
  }

  action expandAErrorOrAbort = all {
    s.wExpandingA > 0,
    not(s.t1WaitB),
    if (s.cfgAbortStrands)
      s' = { ...s, wExpandingA: s.wExpandingA - 1, wDone: s.wDone + 1 }
    else if (s.cfgSkipErrBroadcast)
      s' = { ...s, wExpandingA: s.wExpandingA - 1, wDone: s.wDone + 1, regA: 3 }
    else
      s' = {
        ...s,
        wExpandingA: s.wExpandingA - 1,
        wDone: s.wDone + 1,
        regA: 3,
        wWokenA: s.wWokenA + s.wWaitingA,
        wWaitingA: 0,
      },
  }

  action wokenObserveA = all {
    s.wWokenA > 0,
    s.regA == 2 or s.regA == 3,
    s' = {
      ...s,
      wWokenA: s.wWokenA - 1,
      wInPhiShift: if (s.regA == 2) s.wInPhiShift + 1 else s.wInPhiShift,
      wDone: if (s.regA == 3) s.wDone + 1 else s.wDone,
    },
  }

  action phiShiftPublish = all {
    s.wInPhiShift > 0,
    if (s.cfgUnlockedPhiShift and s.phiSlot == 0 and s.wInPhiShift >= 2)
      s' = {
        ...s,
        wInPhiShift: s.wInPhiShift - 2,
        wDone: s.wDone + 2,
        phiSlot: 1,
        phiShiftOverwrite: true,
      }
    else
      s' = {
        ...s,
        wInPhiShift: s.wInPhiShift - 1,
        wDone: s.wDone + 1,
        phiSlot: 1,
      },
  }

  val allDone = s.wDone == N_WORKERS

  action step = any {
    claimExpandA,
    claimExpandB,
    publishSsiStart,
    publishSsiFinish,
    peerImportLibA,
    peerParkOnA,
    crossThreadCycleCheck,
    expandASuccess,
    expandBSuccess,
    expandAErrorOrAbort,
    wokenObserveA,
    phiShiftPublish,
    all { allDone, s' = s },
  }

  val conservation =
    s.wIdle + s.wExpandingA + s.wExpandingB + s.wInPhiShift + s.wWaitingA + s.wWokenA + s.wDone == N_WORKERS

  val safe = and {
    conservation,
    s.execA <= 1,
    s.execB <= 1,
    (s.regA == 1) implies (s.wExpandingA > 0),
    (s.regB == 1) implies (s.wExpandingB > 0),
    ((s.regA == 2 or s.regA == 3) implies (s.wWaitingA == 0)),
    not(s.phiShiftOverwrite),
    not(s.tornSsiRead),
    not(s.cycleDeadlock),
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(eventually(allDone and s.wWaitingA == 0))
}
