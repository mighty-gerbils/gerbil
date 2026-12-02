// Parameterized Quint formal model (Model 24):
// Red-Team vs Blue-Team verification of Phase B incremental native build pipeline:
//   - Same-process repeated `make` with primary source edits & `extra-inputs:`
//     include edits (closing all 4 rounds of upstream PR #1530 P1 miscompiles)
//   - Content-addressed native `.scm` -> `.c` -> `.o` early cutoff (skipping
//     redundant gsc/gcc when content is unchanged AND existing `.o` is valid)
//   - Concurrent SMP frontend <-> backend pipelining with nested job drain
//     before bundle linking (zero dropped nested jobs, zero premature bundle)
//
// Red-Team negative controls (all 6 must be caught by TLC):
//   1. initBug_StaleCacheSilentMiscompile        (reuses cached AST after source edit)
//   2. initBug_StaleExtraInputIncludeMiscompile  (reuses cached AST after extra-input edit)
//   3. initBug_SkipNativeWhenPhiChanged          (skips gcc when phi .scm content changed)
//   4. initBug_SkipNativeMissingObj              (skips gcc when .o was deleted)
//   5. initBug_PipelineNestedJobDropped          (drain exits while nested job pending)
//   6. initBug_PipelineBundleBeforeNativeDrain   (bundle links before native jobs finish)

module incremental_source_invalidation {
  const N_WORKERS: int

  type State = {
    // Ground-truth files on disk:
    //   srcVer: primary owner.ss version (1 -> 2 on source edit)
    //   incVer: declared extra-inputs edges.inc version (1 -> 2 on include edit)
    //   phiVer: phi>=1 macro support version (1 -> 2 on macro edit)
    srcVer: int,
    incVer: int,
    phiVer: int,

    // Cached expansion in __module-registry:
    cacheExpandedSrcVer: int,
    cacheExpandedIncVer: int,
    cacheFpSrcVer: int,
    cacheFpIncVer: int,

    // On-disk native products for owner:
    diskPhiScmVer: int,
    diskRtObjPresent: bool,
    diskPhiObjPresent: bool,
    diskObjVer: int,        // compiled (srcVer*100 + incVer*10 + phiVer)
    diskPhiObjVer: int,     // compiled phiVer

    // Pipeline state:
    //   phase: 0 = idle/edit, 1 = discovering/expanding, 2 = compiling frontend,
    //          3 = draining native pipeline, 4 = bundling, 5 = done
    phase: int,
    selectedSrcVer: int,
    selectedIncVer: int,
    pendingNative: int,     // primary native jobs queued
    pendingNested: int,     // nested native jobs enqueued by a primary job
    activeNative: int,      // currently executing native workers
    nativeCompleted: bool,
    phiNativeSkipped: bool,
    bundledObjVer: int,
    bundledComplete: bool,

    // Red-Team fault injection switches:
    bugStaleSrcCache: bool,
    bugStaleIncCache: bool,
    bugSkipPhiChanged: bool,
    bugSkipMissingObj: bool,
    bugDropNested: bool,
    bugEarlyBundle: bool,

    // Violation trackers:
    silentMiscompile: bool,
    stalePhiObj: bool,
    missingObjAfterBuild: bool,
    droppedNestedJob: bool,
    prematureBundle: bool
  }

  var s: State

  pure def mkState(
    editKind: int,
    objDeleted: bool,
    bStaleSrc: bool,
    bStaleInc: bool,
    bSkipPhi: bool,
    bSkipMissing: bool,
    bDropNested: bool,
    bEarlyBundle: bool
  ): State = {
    // editKind: 1 = primary source edit (left -> west), 2 = extra-inputs include edit,
    //           3 = phi>=1 macro body edit, 4 = body-only edit (phi unchanged)
    srcVer: if (editKind == 1 or editKind == 4) 2 else 1,
    incVer: if (editKind == 2) 2 else 1,
    phiVer: if (editKind == 3) 2 else 1,
    // Prior build in the SAME process already cached version (1, 1)
    cacheExpandedSrcVer: 1,
    cacheExpandedIncVer: 1,
    cacheFpSrcVer: 1,
    cacheFpIncVer: 1,
    diskPhiScmVer: 1,
    diskRtObjPresent: true,
    diskPhiObjPresent: not(objDeleted),
    diskObjVer: 111,
    diskPhiObjVer: 1,
    phase: 1,
    selectedSrcVer: 0,
    selectedIncVer: 0,
    pendingNative: 0,
    pendingNested: 0,
    activeNative: 0,
    nativeCompleted: false,
    phiNativeSkipped: false,
    bundledObjVer: 0,
    bundledComplete: false,
    bugStaleSrcCache: bStaleSrc,
    bugStaleIncCache: bStaleInc,
    bugSkipPhiChanged: bSkipPhi,
    bugSkipMissingObj: bSkipMissing,
    bugDropNested: bDropNested,
    bugEarlyBundle: bEarlyBundle,
    silentMiscompile: false,
    stalePhiObj: false,
    missingObjAfterBuild: false,
    droppedNestedJob: false,
    prematureBundle: false
  }

  // Positive control: covers all 4 edit scenarios + deleted-.o recovery cleanly
  action initFixed = {
    nondet ek = oneOf(Set(1, 2, 3, 4))
    nondet del = oneOf(Set(false, true))
    s' = mkState(ek, del, false, false, false, false, false, false)
  }

  // 6 Red-Team negative controls
  action initBug_StaleCacheSilentMiscompile       = s' = mkState(1, false, true,  false, false, false, false, false)
  action initBug_StaleExtraInputIncludeMiscompile = s' = mkState(2, false, false, true,  false, false, false, false)
  action initBug_SkipNativeWhenPhiChanged         = s' = mkState(3, false, false, false, true,  false, false, false)
  action initBug_SkipNativeMissingObj             = s' = mkState(4, true,  false, false, false, true,  false, false)
  action initBug_PipelineNestedJobDropped         = s' = mkState(1, false, false, false, false, false, true,  false)
  action initBug_PipelineBundleBeforeNativeDrain  = s' = mkState(1, false, false, false, false, false, false, true)

  // Step 1: Coordinator checks source & extra-inputs fingerprints before using cached expansion.
  action discoverAndExpand = all {
    s.phase == 1,
    val srcStale = (s.srcVer != s.cacheFpSrcVer) and not(s.bugStaleSrcCache)
    val incStale = (s.incVer != s.cacheFpIncVer) and not(s.bugStaleIncCache)
    val mustReload = srcStale or incStale
    val nextExpSrc = if (mustReload) s.srcVer else s.cacheExpandedSrcVer
    val nextExpInc = if (mustReload) s.incVer else s.cacheExpandedIncVer
    val nextFpSrc  = if (mustReload) s.srcVer else s.cacheFpSrcVer
    val nextFpInc  = if (mustReload) s.incVer else s.cacheFpIncVer
    s' = {
      ...s,
      cacheExpandedSrcVer: nextExpSrc,
      cacheExpandedIncVer: nextExpInc,
      cacheFpSrcVer: nextFpSrc,
      cacheFpIncVer: nextFpInc,
      selectedSrcVer: nextExpSrc,
      selectedIncVer: nextExpInc,
      phase: 2
    }
  }

  // Step 2: Frontend emits .scm + decides native early cutoff for phi>=1 and runtime .scm.
  // Enqueues primary native job(s) into the pipelined executor.
  action compileFrontend = all {
    s.phase == 2,
    val phiChanged = (s.phiVer != s.diskPhiScmVer)
    val canSkipPhi =
      if (s.bugSkipPhiChanged) true
      else if (s.bugSkipMissingObj) not(phiChanged)
      else (not(phiChanged) and s.diskPhiObjPresent and s.diskPhiObjVer == s.phiVer)
    val rtJobs = 1
    val phiJobs = if (canSkipPhi) 0 else 1
    s' = {
      ...s,
      diskPhiScmVer: s.phiVer,
      phiNativeSkipped: canSkipPhi,
      pendingNative: rtJobs + phiJobs,
      // Runtime job may dynamically enqueue 1 nested native job (e.g. C compile / link)
      pendingNested: 1,
      phase: 3
    }
  }

  // Step 3a: Native worker starts a queued primary job (bounded by N_WORKERS).
  action startNativeWorker = all {
    s.phase == 3,
    s.pendingNative > 0,
    s.activeNative < N_WORKERS,
    s' = {
      ...s,
      pendingNative: s.pendingNative - 1,
      activeNative: s.activeNative + 1
    }
  }

  // Step 3b: Native worker completes a primary job and updates on-disk .o products.
  action finishNativeWorker = all {
    s.phase == 3,
    s.activeNative > 0,
    val compiledVer = s.selectedSrcVer * 100 + s.selectedIncVer * 10 + s.phiVer
    val nextPhiObjVer = if (s.phiNativeSkipped) s.diskPhiObjVer else s.phiVer
    val nextPhiObjPresent = if (s.phiNativeSkipped) s.diskPhiObjPresent else true
    s' = {
      ...s,
      activeNative: s.activeNative - 1,
      diskRtObjPresent: true,
      diskPhiObjPresent: nextPhiObjPresent,
      diskObjVer: compiledVer,
      diskPhiObjVer: nextPhiObjVer
    }
  }

  // Step 3c: Drain loop picks up nested jobs enqueued during primary native execution.
  action drainNestedJob = all {
    s.phase == 3,
    s.pendingNative == 0,
    s.activeNative == 0,
    s.pendingNested > 0,
    not(s.bugDropNested),
    s' = {
      ...s,
      pendingNested: s.pendingNested - 1
    }
  }

  // Step 3d: Drain completes (buggy single-snapshot drain exits with pendingNested > 0!).
  action finishDrain = all {
    s.phase == 3,
    s.pendingNative == 0,
    s.activeNative == 0,
    (s.pendingNested == 0 or s.bugDropNested),
    val dropped = s.pendingNested > 0
    s' = {
      ...s,
      nativeCompleted: true,
      droppedNestedJob: s.droppedNestedJob or dropped,
      phase: 4
    }
  }

  // Buggy path: bundle links before native jobs finish!
  action prematureBundleStep = all {
    s.phase == 3,
    s.bugEarlyBundle,
    (s.pendingNative > 0 or s.activeNative > 0 or s.pendingNested > 0),
    s' = {
      ...s,
      bundledObjVer: s.diskObjVer,
      bundledComplete: true,
      prematureBundle: true,
      phase: 5
    }
  }

  // Step 4: Link bundle strictly after native drain completes; check all soundness invariants.
  action linkBundleAndVerify = all {
    s.phase == 4,
    val expectedVer = s.srcVer * 100 + s.incVer * 10 + s.phiVer
    val miscompiled = (s.diskObjVer != expectedVer)
    val badPhiObj   = (s.diskPhiObjVer != s.phiVer)
    val missingObj  = not(s.diskRtObjPresent) or not(s.diskPhiObjPresent)
    s' = {
      ...s,
      bundledObjVer: s.diskObjVer,
      bundledComplete: true,
      silentMiscompile: s.silentMiscompile or miscompiled,
      stalePhiObj: s.stalePhiObj or badPhiObj,
      missingObjAfterBuild: s.missingObjAfterBuild or missingObj,
      phase: 5
    }
  }

  pure def allDone = s.phase == 5

  action step = any {
    discoverAndExpand,
    compileFrontend,
    startNativeWorker,
    finishNativeWorker,
    drainNestedJob,
    finishDrain,
    prematureBundleStep,
    linkBundleAndVerify,
    all { allDone, s' = s }
  }

  // Safety invariant: ZERO silent miscompile, ZERO stale phi .o, ZERO missing .o,
  // ZERO dropped nested jobs, ZERO premature bundle links.
  val safe = and {
    not(s.silentMiscompile),
    not(s.stalePhiObj),
    not(s.missingObjAfterBuild),
    not(s.droppedNestedJob),
    not(s.prematureBundle),
    s.activeNative >= 0,
    s.activeNative <= N_WORKERS
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(eventually(allDone))
}
