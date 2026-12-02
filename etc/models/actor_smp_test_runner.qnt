// Parameterized Quint formal model (Model 28):
// Red-Team vs Blue-Team verification of native `:std/actor/nursery` + `:std/sync/nursery`
// SMP concurrent test runner (`gxtest`):
//   Phase 1 (Parallel Cache Hashing via `:std/sync/nursery` `parallel-map`):
//     - Multiple SMP VPs compute content-addressed cache keys concurrently
//       against shared memoization tables guarded by owned mutexes.
//   Phase 2 (Nested `:std/actor/nursery` Structured Actor Supervision):
//     - Outer ActorNursery owns the single `dispatcher` actor (sole owner of LPT
//       work queue, ran/failure counts, stdout serialization, and `.pass` receipts).
//     - Inner ActorNursery owns `N_WORKERS` worker actors calling `dispatcher` via
//       zero-hop `actor-call`.
//     - Reused warm worker failures are closed and retried in a fresh isolated
//       subprocess before reporting failure (zero cross-test false failures).
//     - Inner nursery MUST join/reap all worker actors (closing every child OS
//       subprocess via `unwind-protect`) BEFORE outer nursery sends `'stop` to
//       `dispatcher`.
//
// Red-Team negative controls (all 6 must be caught by TLC):
//   1. initBug_DoubleDispatch        (dispatcher hands same test to 2 workers)
//   2. initBug_SkipReuseRetry        (reused worker fails test without isolated retry)
//   3. initBug_OrphanSubprocOnCancel (nursery cancel leaks worker OS subprocess)
//   4. initBug_UnsyncedMemoRace      (parallel-map mutates shared memo table unlocked)
//   5. initBug_DispatcherStopsEarly  (dispatcher exits while workers still call it)
//   6. initBug_ReceiptOnFail         (failed test writes `.pass` cache receipt)

module actor_smp_test_runner {
  const N_WORKERS: int
  const N_TESTS: int

  type State = {
    // Phase: 0 = parallel_hash, 1 = actor_run, 2 = inner_joined, 3 = done
    phase: int,

    // Phase 1: parallel-map memo hashing across workers
    // hashed[t]: 0=pending, 1=hashing, 2=done
    hashed: int -> int,
    memoWriters: int,

    // Phase 2: nested ActorNursery lifecycle
    // dispatcherState: 0=not_started, 1=running, 2=stopped
    dispatcherState: int,
    innerCancelled: bool,

    // Per-test state: 0=queued, 1=assigned, 2=passed, 3=failed
    testState: int -> int,
    // Test 1 simulates a reused-worker contamination failure that passes in isolation
    testDispatchCount: int -> int,
    receiptWritten: int -> bool,

    // Per-worker actor state:
    //   wState: 0=idle, 1=running_job, 2=retrying_isolated, 3=exited
    //   wJob:   test id (1..N_TESTS) or 0
    //   wReused: bool (true if warm worker has already run >=1 job)
    //   wProcOpen: bool (true while child OS subprocess is live)
    wState: int -> int,
    wJob: int -> int,
    wReused: int -> bool,
    wProcOpen: int -> bool,

    // Red-Team fault switches
    bugDoubleDispatch: bool,
    bugSkipReuseRetry: bool,
    bugOrphanSubproc: bool,
    bugUnsyncedMemo: bool,
    bugDispatcherEarlyStop: bool,
    bugReceiptOnFail: bool,

    // Violation flags
    doubleDispatchSeen: bool,
    falseFailureSeen: bool,
    orphanSubprocSeen: bool,
    memoRaceSeen: bool,
    deadlockedCallSeen: bool,
    badReceiptSeen: bool
  }

  var s: State

  pure def mkState(
    bDouble: bool,
    bSkipRetry: bool,
    bOrphan: bool,
    bUnsyncedMemo: bool,
    bEarlyStop: bool,
    bBadReceipt: bool
  ): State = {
    phase: 0,
    hashed: 1.to(N_TESTS).mapBy(_ => 0),
    memoWriters: 0,
    dispatcherState: 0,
    innerCancelled: false,
    testState: 1.to(N_TESTS).mapBy(_ => 0),
    testDispatchCount: 1.to(N_TESTS).mapBy(_ => 0),
    receiptWritten: 1.to(N_TESTS).mapBy(_ => false),
    wState: 1.to(N_WORKERS).mapBy(_ => 0),
    wJob: 1.to(N_WORKERS).mapBy(_ => 0),
    wReused: 1.to(N_WORKERS).mapBy(_ => false),
    wProcOpen: 1.to(N_WORKERS).mapBy(_ => false),
    bugDoubleDispatch: bDouble,
    bugSkipReuseRetry: bSkipRetry,
    bugOrphanSubproc: bOrphan,
    bugUnsyncedMemo: bUnsyncedMemo,
    bugDispatcherEarlyStop: bEarlyStop,
    bugReceiptOnFail: bBadReceipt,
    doubleDispatchSeen: false,
    falseFailureSeen: false,
    orphanSubprocSeen: false,
    memoRaceSeen: false,
    deadlockedCallSeen: false,
    badReceiptSeen: false
  }

  action init = { s' = mkState(false, false, false, false, false, false) }
  action initFixed = init
  action initBug_DoubleDispatch = { s' = mkState(true, false, false, false, false, false) }
  action initBug_SkipReuseRetry = { s' = mkState(false, true, false, false, false, false) }
  action initBug_OrphanSubprocOnCancel = { s' = mkState(false, false, true, false, false, false) }
  action initBug_UnsyncedMemoRace = { s' = mkState(false, false, false, true, false, false) }
  action initBug_DispatcherStopsEarly = { s' = mkState(false, false, false, false, true, false) }
  action initBug_ReceiptOnFail = { s' = mkState(false, false, false, false, false, true) }

  // Phase 1: parallel-map computes cache keys concurrently across VPs
  action startHash(t: int): bool = all {
    s.phase == 0,
    s.hashed.get(t) == 0,
    // Under synchronized memo lock, at most 1 writer mutates a given memo table at once;
    // under bugUnsyncedMemo, concurrent unlocked writers enter simultaneously.
    (s.bugUnsyncedMemo or s.memoWriters == 0),
    val nextWriters = s.memoWriters + 1
    s' = {
      ...s,
      hashed: s.hashed.set(t, 1),
      memoWriters: nextWriters,
      memoRaceSeen: s.memoRaceSeen or (nextWriters > 1)
    }
  }

  action finishHash(t: int): bool = all {
    s.phase == 0,
    s.hashed.get(t) == 1,
    s' = {
      ...s,
      hashed: s.hashed.set(t, 2),
      memoWriters: s.memoWriters - 1
    }
  }

  action enterActorPhase: bool = all {
    s.phase == 0,
    1.to(N_TESTS).forall(t => s.hashed.get(t) == 2),
    s' = { ...s, phase: 1, dispatcherState: 1 }
  }

  // Phase 2: worker calls dispatcher ['next-job] via zero-hop actor-call
  action workerClaimJob(w: int, t: int): bool = all {
    s.phase == 1,
    not(s.innerCancelled),
    s.wState.get(w) == 0,
    if (s.bugDoubleDispatch)
      (s.testState.get(t) == 0 or s.testState.get(t) == 1)
    else
      s.testState.get(t) == 0,
    if (s.dispatcherState != 1)
      s' = { ...s, deadlockedCallSeen: true }
    else
      val prevCount = s.testDispatchCount.get(t)
      val nextCount = prevCount + 1
      s' = {
        ...s,
        testState: s.testState.set(t, 1),
        testDispatchCount: s.testDispatchCount.set(t, nextCount),
        wState: s.wState.set(w, 1),
        wJob: s.wJob.set(w, t),
        wProcOpen: s.wProcOpen.set(w, true),
        doubleDispatchSeen: s.doubleDispatchSeen or (nextCount > 1)
      }
  }

  // Worker completes job cleanly (or triggers reused-worker contamination failure)
  action workerCompletePass(w: int): bool = all {
    s.phase == 1,
    not(s.innerCancelled),
    s.wState.get(w) == 1,
    val t = s.wJob.get(w)
    if (s.dispatcherState != 1)
      s' = { ...s, deadlockedCallSeen: true }
    else
      // Keep warm worker process open for reuse (wReused becomes true)
      s' = {
        ...s,
        testState: s.testState.set(t, 2),
        receiptWritten: s.receiptWritten.set(t, true),
        wState: s.wState.set(w, 0),
        wJob: s.wJob.set(w, 0),
        wReused: s.wReused.set(w, true)
      }
  }

  // Reused warm worker hits contamination error: MUST close worker and retry isolated
  action workerHitReuseFailure(w: int): bool = all {
    s.phase == 1,
    not(s.innerCancelled),
    s.wState.get(w) == 1,
    s.wReused.get(w),
    val t = s.wJob.get(w)
    if (s.dispatcherState != 1)
      s' = { ...s, deadlockedCallSeen: true }
    else if (s.bugSkipReuseRetry)
      // Bug: reports failure immediately without fresh isolated retry
      s' = {
        ...s,
        testState: s.testState.set(t, 3),
        wState: s.wState.set(w, 0),
        wJob: s.wJob.set(w, 0),
        wProcOpen: s.wProcOpen.set(w, false),
        wReused: s.wReused.set(w, false),
        falseFailureSeen: true
      }
    else
      // Correct: close dirty warm worker and enter isolated retry state
      s' = {
        ...s,
        wState: s.wState.set(w, 2),
        wProcOpen: s.wProcOpen.set(w, true),
        wReused: s.wReused.set(w, false)
      }
  }

  // Fresh isolated worker hits a genuine test failure (or passes on isolated retry)
  action workerFinishIsolated(w: int, passes: bool): bool = all {
    s.phase == 1,
    not(s.innerCancelled),
    (s.wState.get(w) == 2 or (s.wState.get(w) == 1 and not(s.wReused.get(w)))),
    val t = s.wJob.get(w)
    if (s.dispatcherState != 1)
      s' = { ...s, deadlockedCallSeen: true }
    else if (passes)
      s' = {
        ...s,
        testState: s.testState.set(t, 2),
        receiptWritten: s.receiptWritten.set(t, true),
        wState: s.wState.set(w, 0),
        wJob: s.wJob.set(w, 0),
        wProcOpen: s.wProcOpen.set(w, false),
        wReused: s.wReused.set(w, false)
      }
    else
      val writeRec = s.bugReceiptOnFail
      s' = {
        ...s,
        testState: s.testState.set(t, 3),
        receiptWritten: s.receiptWritten.set(t, writeRec),
        wState: s.wState.set(w, 0),
        wJob: s.wJob.set(w, 0),
        wProcOpen: s.wProcOpen.set(w, false),
        wReused: s.wReused.set(w, false),
        badReceiptSeen: s.badReceiptSeen or writeRec
      }
  }

  // Worker receives 'done from dispatcher when no queued tests remain -> unwind-protect closes proc
  action workerExitDone(w: int): bool = all {
    s.phase == 1,
    not(s.innerCancelled),
    s.wState.get(w) == 0,
    1.to(N_TESTS).forall(t => s.testState.get(t) != 0),
    if (s.dispatcherState != 1)
      s' = { ...s, deadlockedCallSeen: true }
    else
      s' = {
        ...s,
        wState: s.wState.set(w, 3),
        wProcOpen: s.wProcOpen.set(w, false)
      }
  }

  // Structured nursery cancellation (e.g., fatal error or SIGINT): cancels all sibling workers
  action triggerNurseryCancel: bool = all {
    s.phase == 1,
    not(s.innerCancelled),
    1.to(N_WORKERS).exists(w => s.wState.get(w) == 1),
    s' = { ...s, innerCancelled: true }
  }

  // Cancelled worker runs unwind-protect cleanup before exiting inner ActorNursery
  action workerExitOnCancel(w: int): bool = all {
    s.phase == 1,
    s.innerCancelled,
    s.wState.get(w) != 3,
    val leaked = s.bugOrphanSubproc and s.wProcOpen.get(w)
    s' = {
      ...s,
      wState: s.wState.set(w, 3),
      wProcOpen: if (leaked) s.wProcOpen else s.wProcOpen.set(w, false),
      orphanSubprocSeen: s.orphanSubprocSeen or leaked
    }
  }

  // Red-Team bug: dispatcher stops while workers are still live
  action bugStopDispatcherEarly: bool = all {
    s.bugDispatcherEarlyStop,
    s.phase == 1,
    s.dispatcherState == 1,
    1.to(N_WORKERS).exists(w => s.wState.get(w) != 3),
    s' = { ...s, dispatcherState: 2 }
  }

  // Inner ActorNursery barrier completes only when every worker actor has exited
  action joinInnerNursery: bool = all {
    s.phase == 1,
    1.to(N_WORKERS).forall(w => s.wState.get(w) == 3),
    s' = { ...s, phase: 2 }
  }

  // Outer ActorNursery cleanly stops dispatcher AFTER inner nursery joined
  action stopDispatcherAndFinish: bool = all {
    s.phase == 2,
    s' = { ...s, phase: 3, dispatcherState: 2 }
  }

  action stutter: bool = all {
    s.phase == 3,
    s' = s
  }

  action step = any {
    nondet t = 1.to(N_TESTS).oneOf()
    any { startHash(t), finishHash(t) },
    enterActorPhase,
    nondet w = 1.to(N_WORKERS).oneOf()
    any {
      nondet t = 1.to(N_TESTS).oneOf()
      workerClaimJob(w, t),
      workerCompletePass(w),
      workerHitReuseFailure(w),
      workerFinishIsolated(w, true),
      workerFinishIsolated(w, false),
      workerExitDone(w),
      workerExitOnCancel(w)
    },
    triggerNurseryCancel,
    bugStopDispatcherEarly,
    joinInnerNursery,
    stopDispatcherAndFinish,
    stutter
  }

  // === Formal Safety Invariants ===
  val inv_ExactlyOnceExecution: bool = not(s.doubleDispatchSeen)
  val inv_ZeroCrossTestFalseFailure: bool = not(s.falseFailureSeen)
  val inv_ZeroOrphanedSubprocesses: bool =
    not(s.orphanSubprocSeen) and
    (s.phase >= 2 implies 1.to(N_WORKERS).forall(w => not(s.wProcOpen.get(w))))
  val inv_MemoTableRaceFree: bool = not(s.memoRaceSeen)
  val inv_NoDeadlockedActorCall: bool = not(s.deadlockedCallSeen)
  val inv_OnlyPassedWritesReceipt: bool =
    not(s.badReceiptSeen) and
    1.to(N_TESTS).forall(t => s.receiptWritten.get(t) implies s.testState.get(t) == 2)
  val inv_DispatcherOutlivesWorkers: bool =
    (s.phase == 1 and 1.to(N_WORKERS).exists(w => s.wState.get(w) != 3))
      implies (s.dispatcherState == 1)

  val Inv: bool = all {
    inv_ExactlyOnceExecution,
    inv_ZeroCrossTestFalseFailure,
    inv_ZeroOrphanedSubprocesses,
    inv_MemoTableRaceFree,
    inv_NoDeadlockedActorCall,
    inv_OnlyPassedWritesReceipt,
    inv_DispatcherOutlivesWorkers
  }
  val safe: bool = Inv
}
