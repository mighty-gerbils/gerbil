// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Model 22 (v2): Adversarial Quint/TLC model of `std/make` pure load-path
// resolution, Chez/Buck2/Ninja-restat value-based Early Cutoff across:
//   - editKind=1: runtime body-only edit (no .ssi / .ssxi / phi change) -> Early Cutoff!
//   - editKind=2: exported interface / .ssxi change -> B MUST rebuild!
//   - editKind=3: phase>=1 macro body change (A~1.scm changed, A.ssi unchanged) ->
//                 compile-meta-code MUST bump A.ssi so B MUST re-expand!
// PLUS warm-make second-run idempotence (A checks A.scm mtime, NOT preserved A.ssi!).
//
// Negative controls (6 — TLC must falsify `safe`):
//   1. `initBug_GlobalLoadPathMutationRace`
//   2. `initBug_EarlyCutoffHidesInterfaceChange`
//   3. `initBug_SkipDepTsInvalidation`
//   4. `initBug_UnnecessaryCascadeOnBodyEdit`
//   5. `initBug_EarlyCutoffMissesPhiMacroChange`
//   6. `initBug_WarmRebuildLoopFromPreservedSsi`

module make_early_cutoff_pipeline {
  const N_PEERS: int

  // editKind: 1=body-only, 2=interface/.ssxi change, 3=phi>=1 macro body change
  type State = {
    editKind: int,
    globalLoadPathStripped: bool,
    // Module A source & output timestamps (1=old, 2=edited/fresh):
    aSrcVersion: int,
    aScmVersion: int,
    aDiskIfaceVersion: int,     // A.ssi / A.ssxi effective mtime
    aCacheTsVersion: int,       // 0=invalidated, 1=old cached, 2=fresh
    aBuilt: bool,
    aPosted: bool,
    warmChecked: bool,
    // Downstream module B:
    bPhase: int,                // 0=waitingA, 1=checking, 2=rebuilt, 3=cutoff-skipped
    // Concurrent peer importers (sum == N_PEERS):
    pIdle: int,
    pDone: int,
    // Fault flags:
    loadPathRace: bool,
    staleInterfaceMissed: bool,
    staleMacroMissed: bool,
    staleCacheRead: bool,
    spuriousCascade: bool,
    warmNoopViolated: bool,
    // Fault-injection switches:
    cfgMutateGlobalLoadPath: bool,
    cfgHideIfaceChange: bool,
    cfgSkipCacheInvalidate: bool,
    cfgAlwaysBumpMtime: bool,
    cfgIgnorePhiChange: bool,
    cfgCheckSsiForWarmA: bool,
  }

  var s: State

  pure def mkState(
    edit: int, mutLp: bool, hideIface: bool, skipInv: bool,
    alwaysBump: bool, ignorePhi: bool, checkSsiWarm: bool
  ): State = {
    editKind: edit,
    globalLoadPathStripped: false,
    aSrcVersion: 2,
    aScmVersion: 1,
    aDiskIfaceVersion: 1,
    aCacheTsVersion: 1,
    aBuilt: false,
    aPosted: false,
    warmChecked: false,
    bPhase: 0,
    pIdle: N_PEERS,
    pDone: 0,
    loadPathRace: false,
    staleInterfaceMissed: false,
    staleMacroMissed: false,
    staleCacheRead: false,
    spuriousCascade: false,
    warmNoopViolated: false,
    cfgMutateGlobalLoadPath: mutLp,
    cfgHideIfaceChange: hideIface,
    cfgSkipCacheInvalidate: skipInv,
    cfgAlwaysBumpMtime: alwaysBump,
    cfgIgnorePhiChange: ignorePhi,
    cfgCheckSsiForWarmA: checkSsiWarm,
  }

  // Verify ALL THREE edit classes simultaneously!
  action initFixed = any {
    s' = mkState(1, false, false, false, false, false, false),
    s' = mkState(2, false, false, false, false, false, false),
    s' = mkState(3, false, false, false, false, false, false),
  }
  action initBug_GlobalLoadPathMutationRace       = s' = mkState(1, true,  false, false, false, false, false)
  action initBug_EarlyCutoffHidesInterfaceChange  = s' = mkState(2, false, true,  false, false, false, false)
  action initBug_SkipDepTsInvalidation            = s' = mkState(2, false, false, true,  false, false, false)
  action initBug_UnnecessaryCascadeOnBodyEdit     = s' = mkState(1, false, false, false, true,  false, false)
  action initBug_EarlyCutoffMissesPhiMacroChange  = s' = mkState(3, false, false, false, false, true,  false)
  action initBug_WarmRebuildLoopFromPreservedSsi  = s' = mkState(1, false, false, false, false, false, true)

  // Step 1: Rebuild A -> A.scm ALWAYS advances to 2; A.ssi/A.ssxi bump iff iface or phi changed!
  action buildModuleA = all {
    not(s.aBuilt),
    val bumped =
      if (s.cfgAlwaysBumpMtime) true
      else if (s.cfgHideIfaceChange and s.editKind == 2) false
      else if (s.cfgIgnorePhiChange and s.editKind == 3) false
      else (s.editKind == 2 or s.editKind == 3)
    s' = {
      ...s,
      aBuilt: true,
      aScmVersion: 2,
      aDiskIfaceVersion: if (bumped) 2 else 1,
    },
  }

  // Step 2: Invalidate dep-timestamps[A] and post completion-post!(A).
  action invalidateAndPostA = all {
    s.aBuilt,
    not(s.aPosted),
    s' = {
      ...s,
      aPosted: true,
      aCacheTsVersion: if (s.cfgSkipCacheInvalidate) s.aCacheTsVersion else 0,
    },
  }

  // Step 3: Downstream B checks dependency-timestamp(A) via pure functional load-path.
  action bStartCheck = all {
    s.aPosted,
    s.bPhase == 0,
    s' = {
      ...s,
      bPhase: 1,
      globalLoadPathStripped: s.cfgMutateGlobalLoadPath,
    },
  }

  action bFinishCheck = all {
    s.bPhase == 1,
    val observed =
      if (s.aCacheTsVersion != 0) s.aCacheTsVersion else s.aDiskIfaceVersion
    val needsRebuild = observed > 1
    s' = {
      ...s,
      globalLoadPathStripped: false,
      aCacheTsVersion: observed,
      bPhase: if (needsRebuild) 2 else 3,
      staleCacheRead: s.staleCacheRead or (observed != s.aDiskIfaceVersion),
      staleInterfaceMissed: s.staleInterfaceMissed or (s.editKind == 2 and not(needsRebuild)),
      staleMacroMissed: s.staleMacroMissed or (s.editKind == 3 and not(needsRebuild)),
      spuriousCascade: s.spuriousCascade or (s.editKind == 1 and needsRebuild),
    },
  }

  // Step 4: Second warm `make` invocation (zero edits!) checks whether A spuriously rebuilds.
  // Fixed (Ninja restat): A's own freshness checks A.scm (v2 >= aSrcVersion v2 -> warm no-op!).
  // Bug (`cfgCheckSsiForWarmA`): checks preserved A.ssi (v1 < aSrcVersion v2 -> infinite warm rebuild!).
  action warmMakeCheckA = all {
    s.bPhase == 2 or s.bPhase == 3,
    not(s.warmChecked),
    val aOutTs = if (s.cfgCheckSsiForWarmA) s.aDiskIfaceVersion else s.aScmVersion
    val wouldRebuildA = s.aSrcVersion > aOutTs
    s' = {
      ...s,
      warmChecked: true,
      warmNoopViolated: s.warmNoopViolated or wouldRebuildA,
    },
  }

  action peerImport = all {
    s.pIdle > 0,
    s' = {
      ...s,
      pIdle: s.pIdle - 1,
      pDone: s.pDone + 1,
      loadPathRace: s.loadPathRace or s.globalLoadPathStripped,
    },
  }

  val allDone = s.warmChecked and s.pDone == N_PEERS

  action step = any {
    buildModuleA,
    invalidateAndPostA,
    bStartCheck,
    bFinishCheck,
    warmMakeCheckA,
    peerImport,
    all { allDone, s' = s },
  }

  val conservation = s.pIdle + s.pDone == N_PEERS

  val safe = and {
    conservation,
    not(s.loadPathRace),
    not(s.staleInterfaceMissed),
    not(s.staleMacroMissed),
    not(s.staleCacheRead),
    not(s.spuriousCascade),
    not(s.warmNoopViolated),
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(eventually(allDone))
}
