// Parameterized Quint formal model (Model 30):
// Red-Team vs Blue-Team verification of Phase D4:
//   Part A (8-Core Bit-for-Bit Deterministic Per-Module Expander Gensym):
//     - Each module `core-expand-module-begin` parameterizes a fresh thread-local
//       `(cons module-tag (box 0))` counter instead of mutating Gambit's global
//       gensym counter.
//     - Proves across all concurrent SMP interleavings (Run A vs Run B):
//       1. Bit-for-bit schedule invariance: M1 and M2 emit identical temp/binding
//          IDs regardless of VP interleaving or whether M2 was pre-cached vs
//          expanded on-demand during M1's expansion.
//       2. Cross-module & nested-submodule collision freedom: interned
//          `syntax-local-temp` / `genident` symbols carry distinct module tags.
//   Part B (Fast Pure-Loader Streaming & Bundle Scan Cutoff):
//     - `extract-pure-loader-deps` streams forms and aborts on the first
//       non-loader form (`declare`/`begin`/`load-module` only).
//     - `build-bundle.ss` skips opening compiled `.scm` files ONLY when
//       `obj-c` and `obj-o` exist AND `norm` is NOT newer than `obj-o`; if
//       `norm` was rewritten into a pure loader (`norm > obj-o`), it re-scans.
//
// Red-Team negative controls (all 6 must be caught by TLC):
//   1. initBug_SharedGlobalGensymCounter        (VPs race on global counter)
//   2. initBug_MissingModuleTagInInternedTemp   (M1 & M2 collide on same interned temp)
//   3. initBug_ImportSharesCallerCounter        (on-demand M2 perturbs M1's IDs)
//   4. initBug_NestedSubmoduleSharesParentTag   (M1~Sub resets counter with M1's tag)
//   5. initBug_BundleSkipStaleObjCheck          (skips scan when norm > obj-o)
//   6. initBug_StreamedPureLoaderAcceptsDef     (accepts non-loader define form)

module deterministic_smp_expansion_and_bundle_scan {
  type State = {
    // Part A: Compare reference Run A (M2 cached before M1) vs concurrent Run B
    // (arbitrary VP interleaving / on-demand M2 inside M1).
    globalCtr: int,
    // M1 expands: temp1 -> (import M2) -> nested Sub temp1 -> temp2
    // M2 expands: temp1
    m1Step: int,       // 0..4
    m2Step: int,       // 0..1
    m1Ctr: int,
    m2Ctr: int,
    subCtr: int,
    // Emitted (tag, seq) pairs for M1 temp1, M1 temp2, Sub temp1, M2 temp1
    m1T1Tag: int, m1T1Seq: int,
    m1T2Tag: int, m1T2Seq: int,
    subT1Tag: int, subT1Seq: int,
    m2T1Tag: int, m2T1Seq: int,

    // Reference deterministic values from serial Run A:
    //   M1 tag=1 (seq 1, 2), Sub tag=2 (seq 1), M2 tag=3 (seq 1)
    refM1T1Seq: int,
    refM1T2Seq: int,
    refM2T1Seq: int,

    // Part B: build-bundle.ss scan on a module refactored from compiled -> pure loader
    //   scmIsPureLoader: true (was compiled at ts=1, rewritten to pure loader at ts=2)
    //   scmHasDefForm:   true in scenario 2 (compiled module with define form)
    bundleChecked: bool,
    scmVer: int,
    objVer: int,
    scmIsPure: bool,
    classifiedPure: bool,

    // Red-Team fault switches
    bugGlobalCtr: bool,
    bugNoModTag: bool,
    bugImportSharesCtr: bool,
    bugSubSharesTag: bool,
    bugSkipStaleObj: bool,
    bugAcceptDef: bool,

    // Violation flags
    nonDetSeen: bool,
    collisionSeen: bool,
    bundleMisclassSeen: bool
  }

  var s: State

  pure def mkState(
    onDemandM2: bool,
    scmIsPure: bool,
    bGlobal: bool,
    bNoTag: bool,
    bImpCtr: bool,
    bSubTag: bool,
    bSkipStale: bool,
    bAcceptDef: bool
  ): State = {
    globalCtr: 0,
    m1Step: 0,
    m2Step: if (onDemandM2) 0 else 0,
    m1Ctr: 0,
    m2Ctr: 0,
    subCtr: 0,
    m1T1Tag: 0, m1T1Seq: 0,
    m1T2Tag: 0, m1T2Seq: 0,
    subT1Tag: 0, subT1Seq: 0,
    m2T1Tag: 0, m2T1Seq: 0,
    refM1T1Seq: 1,
    refM1T2Seq: 2,
    refM2T1Seq: 1,
    bundleChecked: false,
    scmVer: if (scmIsPure or bAcceptDef) 2 else 1,
    objVer: 1,
    scmIsPure: scmIsPure,
    classifiedPure: false,
    bugGlobalCtr: bGlobal,
    bugNoModTag: bNoTag,
    bugImportSharesCtr: bImpCtr,
    bugSubSharesTag: bSubTag,
    bugSkipStaleObj: bSkipStale,
    bugAcceptDef: bAcceptDef,
    nonDetSeen: false,
    collisionSeen: false,
    bundleMisclassSeen: false
  }

  action init = {
    nondet onDemand = Set(false, true).oneOf()
    nondet isPure = Set(false, true).oneOf()
    s' = mkState(onDemand, isPure, false, false, false, false, false, false)
  }
  action initFixed = init

  action initBug_SharedGlobalGensymCounter = { s' = mkState(false, false, true, false, false, false, false, false) }
  action initBug_MissingModuleTagInInternedTemp = { s' = mkState(false, false, false, true, false, false, false, false) }
  action initBug_ImportSharesCallerCounter = { s' = mkState(true, false, false, false, true, false, false, false) }
  action initBug_NestedSubmoduleSharesParentTag = { s' = mkState(false, false, false, false, false, true, false, false) }
  action initBug_BundleSkipStaleObjCheck = { s' = mkState(false, true, false, false, false, false, true, false) }
  action initBug_StreamedPureLoaderAcceptsDef = { s' = mkState(false, false, false, false, false, false, false, true) }

  // M1 emits temp 1
  action m1EmitTemp1: bool = all {
    s.m1Step == 0,
    val seq = if (s.bugGlobalCtr) s.globalCtr + 1 else s.m1Ctr + 1
    val tag = if (s.bugNoModTag) 0 else 1
    val nonDet = (seq != s.refM1T1Seq)
    s' = {
      ...s,
      m1Step: 1,
      globalCtr: if (s.bugGlobalCtr) seq else s.globalCtr,
      m1Ctr: if (s.bugGlobalCtr) s.m1Ctr else seq,
      m1T1Tag: tag,
      m1T1Seq: seq,
      nonDetSeen: s.nonDetSeen or nonDet
    }
  }

  // M2 expands (either concurrently on another VP OR on-demand during M1's step 1)
  action m2EmitTemp1(calledByM1: bool): bool = all {
    s.m2Step == 0,
    (not(calledByM1) or s.m1Step == 1),
    val seq =
      if (s.bugGlobalCtr) s.globalCtr + 1
      else if (calledByM1 and s.bugImportSharesCtr) s.m1Ctr + 1
      else s.m2Ctr + 1
    val tag = if (s.bugNoModTag) 0 else 3
    val nonDet = (seq != s.refM2T1Seq)
    val coll = (s.m1Step >= 1 and tag == s.m1T1Tag and seq == s.m1T1Seq)
    s' = {
      ...s,
      m2Step: 1,
      globalCtr: if (s.bugGlobalCtr) seq else s.globalCtr,
      m1Ctr: if (calledByM1 and s.bugImportSharesCtr) seq else s.m1Ctr,
      m2Ctr: if (s.bugGlobalCtr or (calledByM1 and s.bugImportSharesCtr)) s.m2Ctr else seq,
      m2T1Tag: tag,
      m2T1Seq: seq,
      nonDetSeen: s.nonDetSeen or nonDet,
      collisionSeen: s.collisionSeen or coll
    }
  }

  // M1 expands nested submodule M1~Sub (requires M2 done first)
  action m1ExpandSub: bool = all {
    s.m1Step == 1,
    s.m2Step == 1,
    val seq = if (s.bugGlobalCtr) s.globalCtr + 1 else s.subCtr + 1
    val tag = if (s.bugNoModTag) 0 else if (s.bugSubSharesTag) 1 else 2
    val coll = (tag == s.m1T1Tag and seq == s.m1T1Seq)
    s' = {
      ...s,
      m1Step: 2,
      globalCtr: if (s.bugGlobalCtr) seq else s.globalCtr,
      subCtr: if (s.bugGlobalCtr) s.subCtr else seq,
      subT1Tag: tag,
      subT1Seq: seq,
      collisionSeen: s.collisionSeen or coll
    }
  }

  // M1 emits temp 2 (after M2 import and nested Sub finished)
  action m1EmitTemp2: bool = all {
    s.m1Step == 2,
    val seq = if (s.bugGlobalCtr) s.globalCtr + 1 else s.m1Ctr + 1
    val tag = if (s.bugNoModTag) 0 else 1
    val nonDet = (seq != s.refM1T2Seq)
    s' = {
      ...s,
      m1Step: 3,
      globalCtr: if (s.bugGlobalCtr) seq else s.globalCtr,
      m1Ctr: if (s.bugGlobalCtr) s.m1Ctr else seq,
      m1T2Tag: tag,
      m1T2Seq: seq,
      nonDetSeen: s.nonDetSeen or nonDet
    }
  }

  // Part B: build-bundle.ss classifies .scm file
  action checkBundleEntry: bool = all {
    not(s.bundleChecked),
    val objFresh = (s.objVer >= s.scmVer)
    val skipScan = if (s.bugSkipStaleObj) true else objFresh
    val resPure =
      if (skipScan) false
      else if (s.bugAcceptDef) true
      else s.scmIsPure
    val misclass = (resPure != s.scmIsPure)
    s' = {
      ...s,
      bundleChecked: true,
      classifiedPure: resPure,
      bundleMisclassSeen: s.bundleMisclassSeen or misclass
    }
  }

  action stutter: bool = all {
    s.m1Step == 3,
    s.m2Step == 1,
    s.bundleChecked,
    s' = s
  }

  action step = any {
    m1EmitTemp1,
    m2EmitTemp1(false),
    m2EmitTemp1(true),
    m1ExpandSub,
    m1EmitTemp2,
    checkBundleEntry,
    stutter
  }

  // === Formal Safety Invariants ===
  val inv_BitForBitScheduleInvariant: bool = not(s.nonDetSeen)
  val inv_NoCrossOrSubmoduleCollision: bool = not(s.collisionSeen)
  val inv_BundlePureLoaderSound: bool = not(s.bundleMisclassSeen)

  val safe: bool = all {
    inv_BitForBitScheduleInvariant,
    inv_NoCrossOrSubmoduleCollision,
    inv_BundlePureLoaderSound
  }
}
