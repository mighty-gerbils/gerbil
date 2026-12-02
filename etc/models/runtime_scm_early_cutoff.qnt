// Parameterized Quint formal model (Model 32):
// Red-Team vs Blue-Team verification of Action-Level Runtime `~0.scm` &
// `static/<mod>.scm` Early Cutoff (Phase F2) enabled by 100% deterministic
// 8-core code emission:
//   - On recompilation of module M, `compile-scm-file` emits candidate `~0.scm`
//     to an atomic temp file and compares it against existing `~0.scm`, ignoring
//     ONLY the canonical `(define <mod-id>::timestamp <digits>)` header line.
//   - When the body is byte-identical AND `runtime-native-output-fresh?` proves
//     that `static/<mod>.scm` exists with identical bytes AND the native `.c`/`.o`
//     (or `.o1`) artifacts exist and are fresh (`scm <= c <= o`), AND debug mode
//     did not request full `-g`:
//       * Preserves existing `~0.scm` and `static/<mod>.scm` mtimes (zero `gsc -c`,
//         zero `gcc`, zero `libgerbil-std.o1` / `libgerbil.dylib` relink, and
//         `scm <= c <= o` invariant stays satisfied for Gate 2 & `build-libgerbil`).
//       * Always writes the pure loader `<mod>.scm` (which is `spec-freshness-outputs`
//         in `std/make.ss`), advancing its mtime past `src` so the next build is a
//         strict 0-edit no-op (Ninja restat idempotence).
//   - When body differs OR native `.o` is missing/stale OR `static/<mod>.scm` is
//     missing/stale OR full debug is enabled:
//       * Atomically replaces `~0.scm` and `static/<mod>.scm` and invokes `gsc`/`gcc`.
//
// Red-Team negative controls (all 6 must be caught by TLC):
//   1. initBug_CutoffSkipsMissingNativeObj     (deleted .o not rebuilt on comment edit)
//   2. initBug_CutoffIgnoresBodyChange         (real body edit v1 -> v2 skipped)
//   3. initBug_CutoffTouchesStaticWithoutC     (static .scm mtime > .c breaks Gate 2 / triggers libgerbil rebuild)
//   4. initBug_CutoffSkipsLoaderMtimeAdvance   (next 0-edit build loops forever)
//   5. initBug_CutoffIgnoresFullDebugFlag      (GERBIL_BUILD_DEBUG=1 skips -g recompile)
//   6. initBug_CutoffIgnoresMissingStaticScm   (deleted static/<mod>.scm not restored)

module runtime_scm_early_cutoff {
  type State = {
    // Scenarios:
    //   1: comment-only edit (srcVer=2, bodyVer=1, oldObjVer=1, objPresent=true, staticPresent=true, debug=false)
    //   2: real body edit    (srcVer=2, bodyVer=2, oldObjVer=1, objPresent=true, staticPresent=true, debug=false)
    //   3: comment edit with deleted .o       (objPresent=false)
    //   4: comment edit with deleted static .scm (staticPresent=false)
    //   5: comment edit with GERBIL_BUILD_DEBUG=1 (debug=true)
    scenario: int,
    srcMtime: int,
    emittedBodyVer: int,
    emittedTs: int,
    fullDebug: bool,

    // On-disk artifact state
    scm0Mtime: int,
    scm0BodyVer: int,
    staticScmPresent: bool,
    staticScmMtime: int,
    staticScmBodyVer: int,
    nativeObjPresent: bool,
    nativeObjMtime: int,
    nativeObjBodyVer: int,
    nativeObjDebug: bool,
    loaderMtime: int,

    // Lifecycle step: 0=initial, 1=rebuiltOnce, 2=secondCheckDone
    phase: int,
    secondBuildTriggeredWork: bool,

    // Red-Team fault switches
    bugSkipMissingObj: bool,
    bugIgnoreBodyChange: bool,
    bugTouchStaticOnly: bool,
    bugSkipLoaderAdvance: bool,
    bugIgnoreDebug: bool,
    bugIgnoreMissingStatic: bool,

    // Violation flags
    staleOrMissingObjSeen: bool,
    staticNewerThanObjSeen: bool,
    missingStaticSeen: bool,
    nonIdempotentLoopSeen: bool
  }

  var s: State

  pure def mkState(
    scen: int,
    bMissObj: bool,
    bIgnBody: bool,
    bTouchStat: bool,
    bSkipLdr: bool,
    bIgnDbg: bool,
    bIgnMissStat: bool
  ): State = {
    scenario: scen,
    srcMtime: 20,
    emittedBodyVer: if (scen == 2) 2 else 1,
    emittedTs: 200,
    fullDebug: (scen == 5),
    scm0Mtime: 10,
    scm0BodyVer: 1,
    staticScmPresent: (scen != 4),
    staticScmMtime: 10,
    staticScmBodyVer: 1,
    nativeObjPresent: (scen != 3),
    nativeObjMtime: 10,
    nativeObjBodyVer: 1,
    nativeObjDebug: false,
    loaderMtime: 10,
    phase: 0,
    secondBuildTriggeredWork: false,
    bugSkipMissingObj: bMissObj,
    bugIgnoreBodyChange: bIgnBody,
    bugTouchStaticOnly: bTouchStat,
    bugSkipLoaderAdvance: bSkipLdr,
    bugIgnoreDebug: bIgnDbg,
    bugIgnoreMissingStatic: bIgnMissStat,
    staleOrMissingObjSeen: false,
    staticNewerThanObjSeen: false,
    missingStaticSeen: false,
    nonIdempotentLoopSeen: false
  }

  action init = {
    nondet sc = Set(1, 2, 3, 4, 5).oneOf()
    s' = mkState(sc, false, false, false, false, false, false)
  }
  action initFixed = init

  action initBug_CutoffSkipsMissingNativeObj = { s' = mkState(3, true, false, false, false, false, false) }
  action initBug_CutoffIgnoresBodyChange = { s' = mkState(2, false, true, false, false, false, false) }
  action initBug_CutoffTouchesStaticWithoutC = { s' = mkState(1, false, false, true, false, false, false) }
  action initBug_CutoffSkipsLoaderMtimeAdvance = { s' = mkState(1, false, false, false, true, false, false) }
  action initBug_CutoffIgnoresFullDebugFlag = { s' = mkState(5, false, false, false, false, true, false) }
  action initBug_CutoffIgnoresMissingStaticScm = { s' = mkState(4, false, false, false, false, false, true) }

  // Step 1: compile-runtime-code -> compile-scm-file (~0.scm + static/*.scm + loader .scm)
  action runCompileModule: bool = all {
    s.phase == 0,
    val bodySame = if (s.bugIgnoreBodyChange) true else (s.emittedBodyVer == s.scm0BodyVer)
    val objFresh =
      if (s.bugSkipMissingObj) true
      else (s.nativeObjPresent and s.nativeObjMtime >= s.scm0Mtime)
    val staticFresh =
      if (s.bugIgnoreMissingStatic) true
      else (s.staticScmPresent and s.staticScmBodyVer == s.scm0BodyVer and s.nativeObjMtime >= s.staticScmMtime)
    val debugOk = if (s.bugIgnoreDebug) true else not(s.fullDebug)
    val cutoffHit = bodySame and objFresh and staticFresh and debugOk

    val nextScm0Mtime = if (cutoffHit) s.scm0Mtime else 25
    val nextScm0Body = if (cutoffHit) s.scm0BodyVer else s.emittedBodyVer
    val nextStaticPresent = if (cutoffHit) s.staticScmPresent else true
    val nextStaticMtime =
      if (cutoffHit) (if (s.bugTouchStaticOnly) 25 else s.staticScmMtime)
      else 25
    val nextStaticBody = if (cutoffHit) s.staticScmBodyVer else s.emittedBodyVer
    val nextObjPresent = if (cutoffHit) s.nativeObjPresent else true
    val nextObjMtime = if (cutoffHit) s.nativeObjMtime else 26
    val nextObjBody = if (cutoffHit) s.nativeObjBodyVer else s.emittedBodyVer
    val nextObjDebug = if (cutoffHit) s.nativeObjDebug else s.fullDebug
    val nextLoaderMtime = if (s.bugSkipLoaderAdvance) s.loaderMtime else 27

    val badObj =
      not(nextObjPresent) or
      (nextObjBody != s.emittedBodyVer) or
      (s.fullDebug and not(nextObjDebug))
    val badStaticOrder = nextStaticPresent and nextObjPresent and (nextStaticMtime > nextObjMtime)
    val badMissingStatic = not(nextStaticPresent) or (nextStaticBody != s.emittedBodyVer)

    s' = {
      ...s,
      scm0Mtime: nextScm0Mtime,
      scm0BodyVer: nextScm0Body,
      staticScmPresent: nextStaticPresent,
      staticScmMtime: nextStaticMtime,
      staticScmBodyVer: nextStaticBody,
      nativeObjPresent: nextObjPresent,
      nativeObjMtime: nextObjMtime,
      nativeObjBodyVer: nextObjBody,
      nativeObjDebug: nextObjDebug,
      loaderMtime: nextLoaderMtime,
      phase: 1,
      staleOrMissingObjSeen: s.staleOrMissingObjSeen or badObj,
      staticNewerThanObjSeen: s.staticNewerThanObjSeen or badStaticOrder,
      missingStaticSeen: s.missingStaticSeen or badMissingStatic
    }
  }

  // Step 2: Subsequent 0-edit std/make check (must be a strict no-op: srcMtime <= loaderMtime)
  action runSecondMakeCheck: bool = all {
    s.phase == 1,
    val needsRebuild = (s.srcMtime > s.loaderMtime) or not(s.staticScmPresent) or not(s.nativeObjPresent)
    s' = {
      ...s,
      phase: 2,
      secondBuildTriggeredWork: needsRebuild,
      nonIdempotentLoopSeen: s.nonIdempotentLoopSeen or needsRebuild
    }
  }

  action stutter: bool = all {
    s.phase == 2,
    s' = s
  }

  action step = any {
    runCompileModule,
    runSecondMakeCheck,
    stutter
  }

  // === Formal Safety Invariants ===
  val inv_NativeObjMatchesEmittedBodyAndDebug: bool = not(s.staleOrMissingObjSeen)
  val inv_StaticScmNeverNewerThanNativeObj: bool = not(s.staticNewerThanObjSeen)
  val inv_StaticScmAlwaysPresentAndFresh: bool = not(s.missingStaticSeen)
  val inv_ZeroEditIdempotentAfterCutoff: bool = not(s.nonIdempotentLoopSeen)

  val safe: bool = all {
    inv_NativeObjMatchesEmittedBodyAndDebug,
    inv_StaticScmNeverNewerThanNativeObj,
    inv_StaticScmAlwaysPresentAndFresh,
    inv_ZeroEditIdempotentAfterCutoff
  }
}
