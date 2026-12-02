// Parameterized Quint formal model (Model 29):
// Red-Team vs Blue-Team verification of Phase D3 SMP Incremental Optimizations:
//   Part A (gxtest Single-Flight Completion Memoization + Merkle DAG Closure):
//     - Concurrent SMP VPs share a single-flight Completion table so each module
//       or file is hashed at most ONCE across all VPs (zero thundering herd).
//     - On computation error, the winner removes the pending Completion and
//       posts error so waiting VPs wake cleanly with zero deadlock.
//     - Transitive module closure digest forms a Merkle DAG:
//         H(B) = hash(B.ssi, B.impl)
//         H(A) = hash(A.ssi, A.impl, H(B))
//         H(T1) = hash(T1.ss, H(A))
//         H(T2) = hash(T2.ss, H(U))
//       Editing B's body-only impl (Early Cutoff preserves B.ssi!) changes
//       H(B) -> H(A) -> H(T1) while preserving H(T2) identically.
//   Part B (std/build.ss Compiled :std/make Fast-Path + std/make.ss Nursery):
//     - `build.ss` loads compiled `:std/make` ONLY when `make.ssi` is present
//       and strictly fresh against `make.ss`, `build-config.ss`, and `sync/*`;
//       otherwise it falls back to source bootstrap (`build-std.ss`).
//     - `make-build` executes coordinators and workers under nested structured
//       `:std/sync/nursery` scopes so any worker/coordinator failure cancels
//       every sibling with zero orphaned threads and propagates the error.
//
// Red-Team negative controls (all 6 must be caught by TLC):
//   1. initBug_NoSingleFlightDuplication    (two VPs hash same module concurrently)
//   2. initBug_SingleFlightStuckOnError     (winner errors without waking waiter)
//   3. initBug_MerkleSkipsLeafBody          (Merkle omits B.impl -> false hit on T1)
//   4. initBug_StaleCompiledMakeUsed        (loads stale compiled :std/make after edit)
//   5. initBug_MakeNurserySwallowsWorkerErr (worker fails but nursery returns OK)
//   6. initBug_MakeNurseryOrphansSibling    (sibling stays live after nursery abort)

module merkle_singleflight_cache_and_make_nursery {
  const N_VPS: int

  type State = {
    // Part A: Single-flight Merkle closure for B (leaf) -> A -> T1, and U -> T2
    // sfState: 0=absent, 1=in_flight, 2=done, 3=errored_cleared
    sfState: int,
    sfHashCount: int,
    vpState: int -> int,   // 0=idle, 1=computing_winner, 2=waiting_compl, 3=got_val, 4=got_err
    sfFailInjected: bool,

    // Workspace versions (B body edited from 1 -> 2; B.ssi stays 1!)
    bSsiVer: int,
    bImplVer: int,
    uImplVer: int,
    priorT1Hash: int,
    priorT2Hash: int,
    curT1Hash: int,
    curT2Hash: int,
    merkleChecked: bool,

    // Part B: build.ss compiled :std/make fast-path & make-build nursery
    makeSrcVer: int,       // 2 (edited) or 1 (unchanged)
    makeCompiledVer: int,  // 1
    usedCompiledMake: bool,
    buildStarted: bool,
    // Nursery workers/coordinators: 0=running, 1=done_ok, 2=errored, 3=cancelled_reaped
    coordState: int,
    workerState: int,
    nurseryResult: int,    // 0=running, 1=ok, 2=err

    // Red-Team fault switches
    bugNoSingleFlight: bool,
    bugStuckOnError: bool,
    bugMerkleSkipsBody: bool,
    bugStaleCompiledMake: bool,
    bugSwallowWorkerErr: bool,
    bugOrphanSibling: bool,

    // Violation trackers
    duplicateHashSeen: bool,
    stuckWaiterSeen: bool,
    merkleFalseHitSeen: bool,
    staleMakeUsedSeen: bool,
    swallowedErrSeen: bool,
    orphanSiblingSeen: bool
  }

  var s: State

  pure def hashB(ssi: int, impl: int, skipBody: bool): int =
    if (skipBody) ssi * 10 else ssi * 10 + impl

  pure def hashT1(hb: int): int = 100 + hb
  pure def hashT2(u: int): int = 200 + u

  pure def mkState(
    failSf: bool,
    editMake: bool,
    bNoSf: bool,
    bStuckErr: bool,
    bSkipBody: bool,
    bStaleMake: bool,
    bSwallowErr: bool,
    bOrphanSib: bool
  ): State = {
    sfState: 0,
    sfHashCount: 0,
    vpState: 1.to(N_VPS).mapBy(_ => 0),
    sfFailInjected: failSf,
    bSsiVer: 1,
    bImplVer: 2,
    uImplVer: 1,
    priorT1Hash: hashT1(hashB(1, 1, bSkipBody)),
    priorT2Hash: hashT2(1),
    curT1Hash: 0,
    curT2Hash: 0,
    merkleChecked: false,
    makeSrcVer: if (editMake) 2 else 1,
    makeCompiledVer: 1,
    usedCompiledMake: false,
    buildStarted: false,
    coordState: 0,
    workerState: 0,
    nurseryResult: 0,
    bugNoSingleFlight: bNoSf,
    bugStuckOnError: bStuckErr,
    bugMerkleSkipsBody: bSkipBody,
    bugStaleCompiledMake: bStaleMake,
    bugSwallowWorkerErr: bSwallowErr,
    bugOrphanSibling: bOrphanSib,
    duplicateHashSeen: false,
    stuckWaiterSeen: false,
    merkleFalseHitSeen: false,
    staleMakeUsedSeen: false,
    swallowedErrSeen: false,
    orphanSiblingSeen: false
  }

  action init = {
    nondet failSf = Set(false, true).oneOf()
    nondet editMake = Set(false, true).oneOf()
    s' = mkState(failSf, editMake, false, false, false, false, false, false)
  }
  action initFixed = init

  action initBug_NoSingleFlightDuplication = { s' = mkState(false, false, true, false, false, false, false, false) }
  action initBug_SingleFlightStuckOnError = { s' = mkState(true, false, false, true, false, false, false, false) }
  action initBug_MerkleSkipsLeafBody = { s' = mkState(false, false, false, false, true, false, false, false) }
  action initBug_StaleCompiledMakeUsed = { s' = mkState(false, true, false, false, false, true, false, false) }
  action initBug_MakeNurserySwallowsWorkerErr = { s' = mkState(false, false, false, false, false, false, true, false) }
  action initBug_MakeNurseryOrphansSibling = { s' = mkState(false, false, false, false, false, false, false, true) }

  // === Part A: Single-Flight Completion Memoization ===
  action vpLookup(v: int): bool = all {
    s.vpState.get(v) == 0,
    if (s.sfState == 0 or s.sfState == 3)
      // Claim single-flight slot and become winner
      val nextCnt = s.sfHashCount + 1
      s' = {
        ...s,
        sfState: 1,
        sfHashCount: nextCnt,
        vpState: s.vpState.set(v, 1),
        duplicateHashSeen: s.duplicateHashSeen or (nextCnt > 1 and not(s.sfFailInjected))
      }
    else if (s.sfState == 1)
      if (s.bugNoSingleFlight)
        // Bug: recomputes unlocked instead of waiting on Completion
        val nextCnt = s.sfHashCount + 1
        s' = {
          ...s,
          sfHashCount: nextCnt,
          vpState: s.vpState.set(v, 1),
          duplicateHashSeen: s.duplicateHashSeen or (nextCnt > 1)
        }
      else
        // Wait on in-flight Completion
        s' = { ...s, vpState: s.vpState.set(v, 2) }
    else
      // Already cached (sfState == 2)
      s' = { ...s, vpState: s.vpState.set(v, 3) }
  }

  action vpWinnerFinishOk(v: int): bool = all {
    s.vpState.get(v) == 1,
    not(s.sfFailInjected),
    val hb = hashB(s.bSsiVer, s.bImplVer, s.bugMerkleSkipsBody)
    val t1 = hashT1(hb)
    val t2 = hashT2(s.uImplVer)
    val falseHit = (t1 == s.priorT1Hash)
    s' = {
      ...s,
      sfState: 2,
      vpState: 1.to(N_VPS).mapBy(p =>
        if (p == v or s.vpState.get(p) == 2) 3 else s.vpState.get(p)
      ),
      curT1Hash: t1,
      curT2Hash: t2,
      merkleChecked: true,
      merkleFalseHitSeen: s.merkleFalseHitSeen or falseHit
    }
  }

  action vpWinnerFinishErr(v: int): bool = all {
    s.vpState.get(v) == 1,
    s.sfFailInjected,
    if (s.bugStuckOnError)
      // Bug: winner exits with error without waking waiting Completions!
      val anyWaiter = 1.to(N_VPS).exists(p => s.vpState.get(p) == 2)
      s' = {
        ...s,
        vpState: s.vpState.set(v, 4),
        stuckWaiterSeen: s.stuckWaiterSeen or anyWaiter
      }
    else
      // Correct: winner removes pending Completion and posts error to wake all waiters
      s' = {
        ...s,
        sfState: 3,
        vpState: 1.to(N_VPS).mapBy(p =>
          if (p == v or s.vpState.get(p) == 2) 4 else s.vpState.get(p)
        )
      }
  }

  // === Part B: build.ss Compiled :std/make Fast-Path & make-build Nursery ===
  action startBuild: bool = all {
    not(s.buildStarted),
    val fresh = (s.makeCompiledVer >= s.makeSrcVer)
    val useComp = if (s.bugStaleCompiledMake) true else fresh
    val staleUsed = useComp and not(fresh)
    s' = {
      ...s,
      buildStarted: true,
      usedCompiledMake: useComp,
      staleMakeUsedSeen: s.staleMakeUsedSeen or staleUsed
    }
  }

  action buildHappyComplete: bool = all {
    s.buildStarted,
    s.nurseryResult == 0,
    s.coordState == 0,
    s.workerState == 0,
    s' = { ...s, coordState: 1, workerState: 1, nurseryResult: 1 }
  }

  action buildWorkerFails: bool = all {
    s.buildStarted,
    s.nurseryResult == 0,
    s.workerState == 0,
    val nextCoord = if (s.bugOrphanSibling) 0 else 3
    val res = if (s.bugSwallowWorkerErr) 1 else 2
    s' = {
      ...s,
      workerState: 2,
      coordState: nextCoord,
      nurseryResult: res,
      swallowedErrSeen: s.swallowedErrSeen or (res != 2),
      orphanSiblingSeen: s.orphanSiblingSeen or (nextCoord == 0)
    }
  }

  action stutter: bool = all {
    s.buildStarted,
    s.nurseryResult != 0,
    1.to(N_VPS).forall(v => s.vpState.get(v) == 3 or s.vpState.get(v) == 4),
    s' = s
  }

  action step = any {
    nondet v = 1.to(N_VPS).oneOf()
    any { vpLookup(v), vpWinnerFinishOk(v), vpWinnerFinishErr(v) },
    startBuild,
    buildHappyComplete,
    buildWorkerFails,
    stutter
  }

  // === Formal Safety Invariants ===
  val inv_SingleFlightAtMostOnce: bool = not(s.duplicateHashSeen)
  val inv_SingleFlightNoDeadlockOnError: bool = not(s.stuckWaiterSeen)
  val inv_MerkleBodyEditInvalidatesTransitive: bool = not(s.merkleFalseHitSeen)
  val inv_MerkleDisjointPreservesHit: bool =
    s.merkleChecked implies (s.curT2Hash == s.priorT2Hash)
  val inv_CompiledMakeFallbackWhenStale: bool = not(s.staleMakeUsedSeen)
  val inv_NurseryCleanAbort: bool =
    not(s.swallowedErrSeen) and not(s.orphanSiblingSeen) and
    (s.nurseryResult == 2 implies (s.coordState == 3 and s.workerState == 2))

  val safe: bool = all {
    inv_SingleFlightAtMostOnce,
    inv_SingleFlightNoDeadlockOnError,
    inv_MerkleBodyEditInvalidatesTransitive,
    inv_MerkleDisjointPreservesHit,
    inv_CompiledMakeFallbackWhenStale,
    inv_NurseryCleanAbort
  }
}
