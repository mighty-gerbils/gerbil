// Model 27: Streaming Frontend-Backend Native Compilation Pipeline
//
// Models overlapping Scheme frontend emission (--emit-native) with live SMP
// native gsc/gcc compilation using an online LPT priority queue, atomic .scm
// handoff, failure cancellation/drain, and exact manifest handoff to
// --compile-native (zero double-compilation, zero missing .o, zero leaked workers).
//
// Red-Team Adversarial Negative Controls (must ALL fail TLC):
// - initBug_SubmitBeforeAtomicWrite: submits .scm before atomic rename -> torn read
// - initBug_WriteManifestBeforeDrain: writes manifest while native job in-flight -> missing .o
// - initBug_DoubleCompileInSecondPhase: streamed job also emitted to manifest -> double compile
// - initBug_LeakWorkerOnFrontendError: frontend error exits without draining native workers
// - initBug_PublishManifestOnNativeError: native compile error still publishes manifest
// - initBug_SkipRemainingJobOnFallback: non-streamed job omitted from manifest -> missing .o

module streaming_pipeline_build {
  // Two modules: M0 (emitted early) and M1 (emitted later, e.g. large tail module).
  // Frontend phases per module: 0=pending, 1=writing_tmp, 2=renamed_atomic, 3=failed
  // Native job states per module: 0=unsubmitted, 1=queued, 2=running, 3=done, 4=failed, 5=cancelled
  // Build phase: 0=emit_running, 1=draining, 2=manifest_written, 3=compile_native_running,
  //              4=succeeded, 5=aborted

  type State = {
    scenario: int,         // 0=clean streaming, 1=frontend fail on M1, 2=native fail on M0, 3=buffered fallback
    m0Front: int,
    m1Front: int,
    m0Native: int,
    m1Native: int,
    m0ObjReady: bool,
    m1ObjReady: bool,
    m0CompileCount: int,
    m1CompileCount: int,
    m0InManifest: bool,
    m1InManifest: bool,
    manifestWritten: bool,
    activeNativeWorkers: int,
    buildPhase: int,
    tornScmRead: bool,
    bugSubmitBeforeRename: bool,
    bugManifestBeforeDrain: bool,
    bugDoubleManifest: bool,
    bugLeakWorkerOnFrontErr: bool,
    bugManifestOnNativeErr: bool,
    bugSkipFallbackJob: bool
  }

  var s: State

  pure def mkInit(
    scen: int,
    bSubmit: bool,
    bDrain: bool,
    bDouble: bool,
    bLeak: bool,
    bNatErr: bool,
    bSkipFb: bool
  ): State = {
    scenario: scen,
    m0Front: 0,
    m1Front: 0,
    m0Native: 0,
    m1Native: 0,
    m0ObjReady: false,
    m1ObjReady: false,
    m0CompileCount: 0,
    m1CompileCount: 0,
    m0InManifest: false,
    m1InManifest: false,
    manifestWritten: false,
    activeNativeWorkers: 0,
    buildPhase: 0,
    tornScmRead: false,
    bugSubmitBeforeRename: bSubmit,
    bugManifestBeforeDrain: bDrain,
    bugDoubleManifest: bDouble,
    bugLeakWorkerOnFrontErr: bLeak,
    bugManifestOnNativeErr: bNatErr,
    bugSkipFallbackJob: bSkipFb
  }

  action initFixed = {
    nondet scen = Set(0, 1, 2, 3).oneOf()
    s' = mkInit(scen, false, false, false, false, false, false)
  }

  action initBug_SubmitBeforeAtomicWrite = {
    s' = mkInit(0, true, false, false, false, false, false)
  }
  action initBug_WriteManifestBeforeDrain = {
    s' = mkInit(0, false, true, false, false, false, false)
  }
  action initBug_DoubleCompileInSecondPhase = {
    s' = mkInit(0, false, false, true, false, false, false)
  }
  action initBug_LeakWorkerOnFrontendError = {
    s' = mkInit(1, false, false, false, true, false, false)
  }
  action initBug_PublishManifestOnNativeError = {
    s' = mkInit(2, false, false, false, false, true, false)
  }
  action initBug_SkipRemainingJobOnFallback = {
    s' = mkInit(3, false, false, false, false, false, true)
  }

  // M0 frontend starts writing temp .scm
  action m0BeginWrite = all {
    s.buildPhase == 0,
    s.m0Front == 0,
    s' = {
      ...s,
      m0Front: 1,
      m0Native: if (s.bugSubmitBeforeRename and s.scenario != 3) 1 else s.m0Native
    }
  }

  // M0 frontend completes atomic rename and submits/records native job
  action m0AtomicRename = {
    val streamMode = s.scenario != 3
    all {
      s.buildPhase == 0,
      s.m0Front == 1,
      s' = {
        ...s,
        m0Front: 2,
        m0Native: if (streamMode and s.m0Native == 0) 1 else s.m0Native,
        m0InManifest: if (not(streamMode)) (not(s.bugSkipFallbackJob))
                      else s.bugDoubleManifest
      }
    }
  }

  // M1 frontend runs (succeeds or fails in scenario 1)
  action m1FinishFront = {
    val streamMode = s.scenario != 3
    val failM1 = s.scenario == 1
    all {
      s.buildPhase == 0,
      s.m1Front == 0,
      s' = if (failM1) {
        ...s,
        m1Front: 3,
        buildPhase: if (s.bugLeakWorkerOnFrontErr) 5 else 1
      } else {
        ...s,
        m1Front: 2,
        m1Native: if (streamMode) 1 else 0,
        m1InManifest: if (not(streamMode)) true else s.bugDoubleManifest
      }
    }
  }

  // Native worker picks up queued M0 job
  action nativeStartM0 = all {
    s.buildPhase == 0 or s.buildPhase == 1,
    s.m0Native == 1,
    s.m1Front != 3,
    s' = {
      ...s,
      m0Native: 2,
      activeNativeWorkers: s.activeNativeWorkers + 1,
      tornScmRead: s.tornScmRead or (s.m0Front != 2)
    }
  }

  // Native worker finishes M0 job (fails in scenario 2)
  action nativeFinishM0 = {
    val failNative = s.scenario == 2
    all {
      s.m0Native == 2,
      s' = {
        ...s,
        m0Native: if (failNative) 4 else 3,
        m0ObjReady: if (failNative) s.m0ObjReady else true,
        m0CompileCount: s.m0CompileCount + 1,
        activeNativeWorkers: s.activeNativeWorkers - 1
      }
    }
  }

  // Native worker picks up queued M1 job
  action nativeStartM1 = all {
    s.buildPhase == 0 or s.buildPhase == 1,
    s.m1Native == 1,
    s.m1Front != 3,
    s' = {
      ...s,
      m1Native: 2,
      activeNativeWorkers: s.activeNativeWorkers + 1,
      tornScmRead: s.tornScmRead or (s.m1Front != 2)
    }
  }

  // Native worker finishes M1 job
  action nativeFinishM1 = all {
    s.m1Native == 2,
    s' = {
      ...s,
      m1Native: 3,
      m1ObjReady: true,
      m1CompileCount: s.m1CompileCount + 1,
      activeNativeWorkers: s.activeNativeWorkers - 1
    }
  }

  // Transition from emit_running to draining once both frontends finish
  action beginDrain = all {
    s.buildPhase == 0,
    s.m0Front == 2,
    s.m1Front == 2,
    s' = { ...s, buildPhase: 1 }
  }

  // Cancel queued (unstarted) native jobs on error during drain
  action cancelQueuedOnError = all {
    s.buildPhase == 1,
    s.m1Front == 3 or s.m0Native == 4 or s.m1Native == 4,
    s.m0Native == 1 or s.m1Native == 1,
    s' = {
      ...s,
      m0Native: if (s.m0Native == 1) 5 else s.m0Native,
      m1Native: if (s.m1Native == 1) 5 else s.m1Native
    }
  }

  // Finish draining: either abort cleanly (with 0 active workers) or write manifest
  action finishDrain = {
    val hasFrontErr = s.m1Front == 3
    val hasNatErr = s.m0Native == 4 or s.m1Native == 4
    val allDrained =
      s.activeNativeWorkers == 0 and
      (s.m0Native != 1 or hasFrontErr or hasNatErr) and
      (s.m1Native != 1 or hasFrontErr or hasNatErr)
    val canPublish = if (s.bugManifestBeforeDrain) (not(hasFrontErr) and not(hasNatErr))
                     else (allDrained and not(hasFrontErr) and (not(hasNatErr) or s.bugManifestOnNativeErr))
    val mustAbort = allDrained and (hasFrontErr or (hasNatErr and not(s.bugManifestOnNativeErr)))
    all {
      s.buildPhase == 1,
      canPublish or mustAbort,
      s' = if (mustAbort) {
        ...s,
        buildPhase: 5,
        manifestWritten: false
      } else {
        ...s,
        buildPhase: 2,
        manifestWritten: true
      }
    }
  }

  // Second phase (--compile-native) reads manifest and executes remaining manifest jobs
  action runCompileNativePhase = all {
    s.buildPhase == 2,
    s.manifestWritten == true,
    s' = {
      ...s,
      buildPhase: 4,
      m0ObjReady: if (s.m0InManifest) true else s.m0ObjReady,
      m1ObjReady: if (s.m1InManifest) true else s.m1ObjReady,
      m0CompileCount: s.m0CompileCount + (if (s.m0InManifest) 1 else 0),
      m1CompileCount: s.m1CompileCount + (if (s.m1InManifest) 1 else 0)
    }
  }

  pure def isTerminal(st: State): bool = st.buildPhase == 4 or st.buildPhase == 5

  action step = any {
    m0BeginWrite,
    m0AtomicRename,
    m1FinishFront,
    nativeStartM0,
    nativeFinishM0,
    nativeStartM1,
    nativeFinishM1,
    beginDrain,
    cancelQueuedOnError,
    finishDrain,
    runCompileNativePhase,
    all { isTerminal(s), s' = s }
  }

  val safe: bool = and {
    not(s.tornScmRead),
    // On clean success: both objects MUST be ready, each compiled ONCE, 0 active workers.
    (s.buildPhase == 4) implies and {
      s.m0ObjReady,
      s.m1ObjReady,
      s.m0CompileCount == 1,
      s.m1CompileCount == 1,
      s.activeNativeWorkers == 0,
      s.m1Front == 2,
      s.m0Native != 4,
      s.m1Native != 4
    },
    // On abort: 0 leaked native workers and manifest MUST NOT be published.
    (s.buildPhase == 5) implies and {
      s.activeNativeWorkers == 0,
      not(s.manifestWritten)
    }
  }

  temporal progress =
    weakFair(step, Set(s)).implies(eventually(isTerminal(s)))
}
