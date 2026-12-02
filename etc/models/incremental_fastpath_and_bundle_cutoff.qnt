// Model 26: Sound Fast-Path Incremental Expansion Bypass & Bundle Link Cutoff
//
// Models two highest-leverage incremental build optimizations in Gerbil SMP:
// 1. std/make.ss fast-path expansion bypass: skipping full macro expansion of
//    unchanged modules by consulting their post-expansion compiled .ssi import
//    graph + recursive (include ...) files + in-buildspec dependency completion
//    barriers before falling back to full expansion on any staleness.
// 2. build-bundle.ss / build-libgerbil.ss link cutoff: skipping flat-link and
//    shared-object relinking only when the output binary exists, canonical
//    manifest/link-signature matches, and no compiled object input is newer.
//
// Red-Team Adversarial Negative Controls (must ALL fail TLC):
// - initBug_SkipIncludeCheck: fast-path ignores edited (include ...) file
// - initBug_SkipMacroImportInSsi: fast-path reads raw .ss imports, missing
//   a macro-generated import recorded in compiled .ssi
// - initBug_CheckDepBeforeBarrier: fast-path checks dep mtime before waiting
//   for dep's in-buildspec completion
// - initBug_BundleIgnoreObjectMtime: bundle cutoff checks compiled==0 only,
//   missing an object externally recompiled before bundle step
// - initBug_BundleIgnoreManifestChange: bundle cutoff ignores added/removed
//   manifest entries when all existing objects are older than the bundle
// - initBug_BundleSkipMissingOutput: bundle cutoff skips relink when the
//   final bundle binary was deleted from disk

module incremental_fastpath_and_bundle_cutoff {
  type State = {
    m0SrcVer: int,
    inc1Ver: int,
    m1SrcVer: int,
    m0BuiltSrcVer: int,
    m0SsiVer: int,
    m0ObjVer: int,
    m1BuiltSrcVer: int,
    m1BuiltIncVer: int,
    m1BuiltM0SsiVer: int,
    m1ObjVer: int,
    m1SsiHasM0Import: bool,
    m1RawSsHasM0Import: bool,
    buildPhase: int,
    m0Done: bool,
    m1Done: bool,
    m1CheckedFastPath: bool,
    manifestVersion: int,
    bundleExists: bool,
    bundleLinkedM0ObjVer: int,
    bundleLinkedM1ObjVer: int,
    bundleLinkedManifestVer: int,
    bundleStepDone: bool,
    bugSkipIncludeCheck: bool,
    bugSkipMacroImportInSsi: bool,
    bugCheckDepBeforeBarrier: bool,
    bugBundleIgnoreObjectMtime: bool,
    bugBundleIgnoreManifestChange: bool,
    bugBundleSkipMissingOutput: bool
  }

  var s: State

  pure def mkInit(
    bInc: bool,
    bMacroImp: bool,
    bBarrier: bool,
    bObjMtime: bool,
    bManifest: bool,
    bMissing: bool
  ): State = {
    m0SrcVer: 1,
    inc1Ver: 1,
    m1SrcVer: 1,
    m0BuiltSrcVer: 1,
    m0SsiVer: 1,
    m0ObjVer: 1,
    m1BuiltSrcVer: 1,
    m1BuiltIncVer: 1,
    m1BuiltM0SsiVer: 1,
    m1ObjVer: 1,
    m1SsiHasM0Import: true,
    m1RawSsHasM0Import: false,
    buildPhase: 0,
    m0Done: false,
    m1Done: false,
    m1CheckedFastPath: false,
    manifestVersion: 1,
    bundleExists: true,
    bundleLinkedM0ObjVer: 1,
    bundleLinkedM1ObjVer: 1,
    bundleLinkedManifestVer: 1,
    bundleStepDone: true,
    bugSkipIncludeCheck: bInc,
    bugSkipMacroImportInSsi: bMacroImp,
    bugCheckDepBeforeBarrier: bBarrier,
    bugBundleIgnoreObjectMtime: bObjMtime,
    bugBundleIgnoreManifestChange: bManifest,
    bugBundleSkipMissingOutput: bMissing
  }

  action initFixed = { s' = mkInit(false, false, false, false, false, false) }
  action initBug_SkipIncludeCheck = { s' = mkInit(true, false, false, false, false, false) }
  action initBug_SkipMacroImportInSsi = { s' = mkInit(false, true, false, false, false, false) }
  action initBug_CheckDepBeforeBarrier = { s' = mkInit(false, false, true, false, false, false) }
  action initBug_BundleIgnoreObjectMtime = { s' = mkInit(false, false, false, true, false, false) }
  action initBug_BundleIgnoreManifestChange = { s' = mkInit(false, false, false, false, true, false) }
  action initBug_BundleSkipMissingOutput = { s' = mkInit(false, false, false, false, false, true) }

  action editM0 = all {
    s.buildPhase == 0,
    s.m0SrcVer < 2,
    s' = { ...s, m0SrcVer: s.m0SrcVer + 1, bundleStepDone: false }
  }

  action editInc1 = all {
    s.buildPhase == 0,
    s.inc1Ver < 2,
    s' = { ...s, inc1Ver: s.inc1Ver + 1, bundleStepDone: false }
  }

  action editManifest = all {
    s.buildPhase == 0,
    s.manifestVersion < 2,
    s' = { ...s, manifestVersion: s.manifestVersion + 1, bundleStepDone: false }
  }

  action deleteBundle = all {
    s.buildPhase == 0,
    s.bundleExists == true,
    s' = { ...s, bundleExists: false, bundleStepDone: false }
  }

  action startBuild = all {
    s.buildPhase == 0,
    s' = {
      ...s,
      buildPhase: 1,
      m0Done: false,
      m1Done: false,
      m1CheckedFastPath: false,
      bundleStepDone: false
    }
  }

  action processM0 = {
    val changed = s.m0SrcVer > s.m0BuiltSrcVer
    all {
      s.buildPhase == 1,
      s.m0Done == false,
      s' = {
        ...s,
        m0Done: true,
        m0BuiltSrcVer: s.m0SrcVer,
        m0SsiVer: if (changed) s.m0SrcVer else s.m0SsiVer,
        m0ObjVer: if (changed) s.m0SrcVer else s.m0ObjVer
      }
    }
  }

  action processM1 = {
    val seesM0Import = if (s.bugSkipMacroImportInSsi) s.m1RawSsHasM0Import else s.m1SsiHasM0Import
    val barrierOk = if (seesM0Import and not(s.bugCheckDepBeforeBarrier)) s.m0Done else true
    val srcStale = s.m1SrcVer > s.m1BuiltSrcVer
    val incStale = if (s.bugSkipIncludeCheck) false else (s.inc1Ver > s.m1BuiltIncVer)
    val depStale = if (seesM0Import) (s.m0SsiVer > s.m1BuiltM0SsiVer) else false
    val mustRebuild = srcStale or incStale or depStale
    val nextObj = if (s.m0SsiVer > s.inc1Ver) s.m0SsiVer else s.inc1Ver
    all {
      s.buildPhase == 1,
      s.m1Done == false,
      barrierOk,
      s' = {
        ...s,
        m1Done: true,
        m1CheckedFastPath: true,
        m1BuiltSrcVer: if (mustRebuild) s.m1SrcVer else s.m1BuiltSrcVer,
        m1BuiltIncVer: if (mustRebuild) s.inc1Ver else s.m1BuiltIncVer,
        m1BuiltM0SsiVer: if (mustRebuild) s.m0SsiVer else s.m1BuiltM0SsiVer,
        m1ObjVer: if (mustRebuild) nextObj else s.m1ObjVer
      }
    }
  }

  action runBundleStep = {
    val missingOut = if (s.bugBundleSkipMissingOutput) false else not(s.bundleExists)
    val objStale = if (s.bugBundleIgnoreObjectMtime) false
                   else (s.m0ObjVer > s.bundleLinkedM0ObjVer or s.m1ObjVer > s.bundleLinkedM1ObjVer)
    val manifestStale = if (s.bugBundleIgnoreManifestChange) false
                        else (s.manifestVersion != s.bundleLinkedManifestVer)
    val mustRelink = missingOut or objStale or manifestStale
    all {
      s.buildPhase == 1,
      s.m0Done == true,
      s.m1Done == true,
      s.bundleStepDone == false,
      s' = {
        ...s,
        buildPhase: 0,
        bundleStepDone: true,
        bundleExists: if (mustRelink) true else s.bundleExists,
        bundleLinkedM0ObjVer: if (mustRelink) s.m0ObjVer else s.bundleLinkedM0ObjVer,
        bundleLinkedM1ObjVer: if (mustRelink) s.m1ObjVer else s.bundleLinkedM1ObjVer,
        bundleLinkedManifestVer: if (mustRelink) s.manifestVersion else s.bundleLinkedManifestVer
      }
    }
  }

  action step = any {
    editM0,
    editInc1,
    editManifest,
    deleteBundle,
    startBuild,
    processM0,
    processM1,
    runBundleStep,
    all { s.buildPhase == 0, s' = s }
  }

  val safe: bool =
    (s.buildPhase == 0 and s.bundleStepDone and s.m1CheckedFastPath) implies all {
      s.m0BuiltSrcVer == s.m0SrcVer,
      s.m1BuiltSrcVer == s.m1SrcVer,
      s.m1BuiltIncVer == s.inc1Ver,
      s.m1BuiltM0SsiVer == s.m0SsiVer,
      s.bundleExists == true,
      s.bundleLinkedM0ObjVer == s.m0ObjVer,
      s.bundleLinkedM1ObjVer == s.m1ObjVer,
      s.bundleLinkedManifestVer == s.manifestVersion
    }

  temporal progress =
    weakFair(processM0, Set(s)).and(weakFair(processM1, Set(s))).and(weakFair(runBundleStep, Set(s)))
      .implies(always((s.buildPhase == 1).implies(eventually(s.buildPhase == 0))))
}
