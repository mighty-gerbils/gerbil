// Parameterized Quint formal model (Model 25):
// Red-Team vs Blue-Team verification of content-addressed incremental testing
// (`gxtest --incremental --parallel N`):
//   - Test T1 transitively depends on A -> B (and sibling fixture F1).
//   - Unrelated test T2 depends on U (disjoint from A, B, F1).
//   - When B's runtime body changes (Early Cutoff preserves B.ssi mtime!),
//     T1's cache key MUST include transitive implementation digests so T1
//     invalidates and re-runs, while T2 gets a sound 0ms cache hit!
//   - Only PASS results are cached, written atomically via temp+rename, keyed
//     strictly on (test, transitive closure, fixtures, runtime, filter, features).
//
// Red-Team negative controls (all 6 must be caught by TLC):
//   1. initBug_FalseHitOnBodyOnlyTransitiveEdit (hashes only .ssi -> skips T1 on broken B!)
//   2. initBug_CacheFailureResult               (writes PASS cache entry for failing test)
//   3. initBug_IgnoreFeatureOrFilterInKey       (-r partial filter run poisons full cache)
//   4. initBug_TornConcurrentCacheWrite         (non-atomic write lets peer read torn entry)
//   5. initBug_IgnoreSupportFixtureEdit         (sibling fixture edit causes false hit)
//   6. initBug_UnrelatedTestInvalidated         (editing B unnecessarily invalidates T2)

module incremental_test_cache {
  const N_WORKERS: int

  type State = {
    // Current workspace versions:
    //   bSsiVer:  B's .ssi interface version (1 even on body-only edit!)
    //   bImplVer: B's static/runtime implementation version (1 -> 2 on body edit)
    //   f1Ver:    T1's sibling support fixture version (1 -> 2 on fixture edit)
    //   uImplVer: Unrelated module U version (stays 1)
    bSsiVer: int,
    bImplVer: int,
    f1Ver: int,
    uImplVer: int,

    // Invocation options for run 2:
    //   runFilter: 0 = full suite, 1 = partial -r filter
    runFilter: int,
    t1PassesNow: bool,

    // Prior cached entries from run 1 (when bSsi=1, bImpl=1, f1=1, uImpl=1, filter=0, PASS):
    //   cache1State: 0 = absent, 1 = writing_non_atomic (torn!), 2 = valid_pass
    cache1State: int,
    cache1KeySsi: int,
    cache1KeyImpl: int,
    cache1KeyFixture: int,
    cache1KeyFilter: int,

    cache2State: int,
    cache2KeyU: int,
    cache2KeyB: int,   // only polluted if bugUnrelatedInv

    // Worker execution state for T1 and T2 (0=pending, 1=running, 2=done_hit, 3=done_ran):
    t1Status: int,
    t2Status: int,
    t1Passed: bool,
    t2Passed: bool,

    // Second reader checking cache concurrently (for torn-read control):
    peerReadDone: bool,

    // Red-Team fault switches:
    bugOnlyHashSsi: bool,
    bugCacheFailure: bool,
    bugIgnoreFilter: bool,
    bugNonAtomicWrite: bool,
    bugIgnoreFixture: bool,
    bugUnrelatedInv: bool,

    // Violation trackers:
    falseCacheHit: bool,
    poisonedFailureCache: bool,
    poisonedFilterCache: bool,
    tornCacheRead: bool,
    unnecessaryT2Rerun: bool
  }

  var s: State

  pure def mkState(
    scenario: int,
    bOnlySsi: bool,
    bCacheFail: bool,
    bIgnoreFilter: bool,
    bNonAtomic: bool,
    bIgnoreFix: bool,
    bUnrelInv: bool
  ): State = {
    // scenario:
    //   1 = B body-only edit (bSsi=1 unchanged, bImpl=2 changed, T1 now FAILS!)
    //   2 = F1 support fixture edit (f1=2 changed, T1 now FAILS!)
    //   3 = Partial -r filter run on T1 (runFilter=1, passes partial subset)
    //   4 = Clean warm run (nothing changed, both T1 & T2 hit cache)
    bSsiVer: 1,
    bImplVer: if (scenario == 1) 2 else 1,
    f1Ver:    if (scenario == 2) 2 else 1,
    uImplVer: 1,
    runFilter: if (scenario == 3) 1 else 0,
    t1PassesNow: (scenario != 1 and scenario != 2),
    cache1State: if (scenario == 3) 0 else 2,
    cache1KeySsi: 1,
    cache1KeyImpl: 1,
    cache1KeyFixture: 1,
    cache1KeyFilter: 0,
    cache2State: 2,
    cache2KeyU: 1,
    cache2KeyB: 1,
    t1Status: 0,
    t2Status: 0,
    t1Passed: false,
    t2Passed: false,
    peerReadDone: false,
    bugOnlyHashSsi: bOnlySsi,
    bugCacheFailure: bCacheFail,
    bugIgnoreFilter: bIgnoreFilter,
    bugNonAtomicWrite: bNonAtomic,
    bugIgnoreFixture: bIgnoreFix,
    bugUnrelatedInv: bUnrelInv,
    falseCacheHit: false,
    poisonedFailureCache: false,
    poisonedFilterCache: false,
    tornCacheRead: false,
    unnecessaryT2Rerun: false
  }

  // Positive control: covers all 4 scenarios (body edit, fixture edit, filter run, warm run)
  action initFixed = {
    nondet sc = oneOf(Set(1, 2, 3, 4))
    s' = mkState(sc, false, false, false, false, false, false)
  }

  // 6 Red-Team negative controls
  action initBug_FalseHitOnBodyOnlyTransitiveEdit = s' = mkState(1, true,  false, false, false, false, false)
  action initBug_CacheFailureResult               = s' = mkState(1, false, true,  false, false, false, false)
  action initBug_IgnoreFeatureOrFilterInKey       = s' = mkState(3, false, false, true,  false, false, false)
  action initBug_TornConcurrentCacheWrite         = s' = mkState(3, false, false, false, true,  false, false)
  action initBug_IgnoreSupportFixtureEdit         = s' = mkState(2, false, false, false, false, true,  false)
  action initBug_UnrelatedTestInvalidated         = s' = mkState(1, false, false, false, false, false, true)

  pure def t1CacheMatch(st: State): bool = and {
    st.cache1State == 2,
    st.cache1KeySsi == st.bSsiVer,
    (st.bugOnlyHashSsi or st.cache1KeyImpl == st.bImplVer),
    (st.bugIgnoreFixture or st.cache1KeyFixture == st.f1Ver),
    (st.bugIgnoreFilter or st.cache1KeyFilter == st.runFilter)
  }

  pure def t2CacheMatch(st: State): bool = and {
    st.cache2State == 2,
    st.cache2KeyU == st.uImplVer,
    (not(st.bugUnrelatedInv) or st.cache2KeyB == st.bImplVer)
  }

  // T1 checks cache: if hit, skip running; verify soundness (no false hit!).
  action checkAndRunT1 = all {
    s.t1Status == 0,
    if (t1CacheMatch(s)) {
      val badHit = (s.bImplVer != 1 or s.f1Ver != 1 or s.runFilter != 0)
      s' = {
        ...s,
        t1Status: 2,
        t1Passed: true,
        falseCacheHit: s.falseCacheHit or badHit
      }
    } else {
      // Cache miss -> run T1
      s' = {
        ...s,
        t1Status: 1
      }
    }
  }

  // T1 finishes running: begin writing cache (if PASS, or bugCacheFailure).
  action t1FinishAndBeginWrite = all {
    s.t1Status == 1,
    val shouldWrite = s.t1PassesNow or s.bugCacheFailure
    if (shouldWrite) {
      if (s.bugNonAtomicWrite) {
        // Non-atomic truncate+stream exposes torn state (cache1State = 1)
        s' = {
          ...s,
          cache1State: 1
        }
      } else {
        // Atomic temp + rename publishes complete valid entry in 1 indivisible step
        val storedFilter = if (s.bugIgnoreFilter) 0 else s.runFilter
        val poisonFail   = not(s.t1PassesNow)
        val poisonFilter = (s.runFilter != 0 and storedFilter == 0)
        s' = {
          ...s,
          t1Status: 3,
          t1Passed: s.t1PassesNow,
          cache1State: 2,
          cache1KeySsi: s.bSsiVer,
          cache1KeyImpl: s.bImplVer,
          cache1KeyFixture: s.f1Ver,
          cache1KeyFilter: storedFilter,
          poisonedFailureCache: s.poisonedFailureCache or poisonFail,
          poisonedFilterCache: s.poisonedFilterCache or poisonFilter
        }
      }
    } else {
      // Failed test: NEVER cache!
      s' = {
        ...s,
        t1Status: 3,
        t1Passed: false
      }
    }
  }

  // Complete non-atomic write (only reachable under bugNonAtomicWrite)
  action t1CompleteNonAtomicWrite = all {
    s.t1Status == 1,
    s.cache1State == 1,
    s' = {
      ...s,
      t1Status: 3,
      t1Passed: s.t1PassesNow,
      cache1State: 2,
      cache1KeySsi: s.bSsiVer,
      cache1KeyImpl: s.bImplVer,
      cache1KeyFixture: s.f1Ver,
      cache1KeyFilter: s.runFilter
    }
  }

  // Concurrent peer inspects T1's cache file (catches torn write!)
  action peerInspectCache1 = all {
    not(s.peerReadDone),
    s.cache1State != 0,
    val torn = (s.cache1State == 1)
    s' = {
      ...s,
      peerReadDone: true,
      tornCacheRead: s.tornCacheRead or torn
    }
  }

  // T2 checks cache: since U never changed, T2 MUST hit cache (zero unnecessary reruns!).
  action checkAndRunT2 = all {
    s.t2Status == 0,
    if (t2CacheMatch(s)) {
      s' = {
        ...s,
        t2Status: 2,
        t2Passed: true
      }
    } else {
      s' = {
        ...s,
        t2Status: 3,
        t2Passed: true,
        unnecessaryT2Rerun: true
      }
    }
  }

  pure def allDone = and {
    (s.t1Status == 2 or s.t1Status == 3),
    (s.t2Status == 2 or s.t2Status == 3),
    (s.peerReadDone or s.cache1State == 0)
  }

  action step = any {
    checkAndRunT1,
    t1FinishAndBeginWrite,
    t1CompleteNonAtomicWrite,
    peerInspectCache1,
    checkAndRunT2,
    all { allDone, s' = s }
  }

  val safe = and {
    not(s.falseCacheHit),
    not(s.poisonedFailureCache),
    not(s.poisonedFilterCache),
    not(s.tornCacheRead),
    not(s.unnecessaryT2Rerun)
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(eventually(allDone))
}
