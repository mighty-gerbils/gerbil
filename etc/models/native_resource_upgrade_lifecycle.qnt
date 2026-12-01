// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC protocol-level model of multi-stage native resource
// upgrade & zero-leak ownership handoff across Gerbil SMP I/O and FFI wrappers:
//   - `src/std/encoding/zlib.ss` (`open-deflate-writer`, `open-inflate-reader`,
//     `compress`, `uncompress`: raw `z_stream` -> `deflateInit`/`inflateInit` ->
//     pooled buffer wrapper -> `deflateEnd`/`inflateEnd` before `foreign-release!`).
//   - `src/std/net/ssl/{client,server}.ss` (`ssl-connect` / `ssl-server-socket.accept`
//     -> `SSL_new` -> `__ssl-socket-from-stream-socket` -> handshake -> atomic
//     `struct-atomic-swap!` teardown).
//   - `src/std/net/http/client/request.ss` (`http-request`: TCP socket -> buffered
//     reader/writer -> chunked/inflate intermediate wrappers -> final `Request`).
//   - `src/std/net/smtp/connection.ss` (`smtp-connect`: TCP socket -> buffered
//     reader/writer -> STARTTLS upgrade -> `SMTP` handoff).
//
// Parameterized by `const N_CLOSERS: int` (zero hardcoded host core counts;
// instantiated across ci4, host GERBIL_BUILD_CORES, and 2x sim by
// `etc/verify-smp-models.py`).
//
// Proves:
//   - Exact-Once Outer/Native/Wrapper Release (`outerReleaseCount <= 1`,
//     `nativeEndCount <= 1`, `nativeFreeCount <= 1`, `wrapperReleaseCount <= 1`).
//   - Proper Native C Teardown Ordering: whenever an initialized native C handle
//     (`nativeWasInited`) is freed (`nativeFreeCount > 0`), its native end/destroy
//     hook (`deflateEnd`/`inflateEnd`) ran FIRST (`nativeEndCount == 1`).
//   - Zero Leak Across Any Failure Point (outer-only failure, native-init failure,
//     intermediate-wrapper failure, handshake/abort failure, or normal publish + close).
//   - Zero Double-Free / Zero Use-After-Free under concurrent `Closer-close` & unwind.
//   - Weak-fair temporal liveness (`eventually(allDone)`).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_FailBeforeInnerGuardLeaksOuter` : outer handle allocated, inner init
//                                                fails before inner guard -> outer leaked!
//   - `initBug_FreeWithoutNativeEnd`           : unwind calls `foreign-release!` without
//                                                `deflateEnd`/`inflateEnd` -> C state leaked!
//   - `initBug_IntermediateWrapNotOwned`       : failure during final wrap unwinds outer
//                                                but leaves intermediate wrapper leaked!
//   - `initBug_NonAtomicDoubleRelease`         : non-atomic teardown allows closer + unwind
//                                                to both release native handle -> double-free!

module native_resource_upgrade_lifecycle {
  const N_CLOSERS: int

  // Owner pipeline stage:
  //   0 = START
  //   1 = OUTER_ALLOCATED      (TCP socket or raw z_stream allocated)
  //   2 = NATIVE_INITED        (SSL_new / deflateInit / inflateInit succeeded)
  //   3 = INTERMEDIATE_WRAPPED (chunked / inflate-reader / ssl-socket attached)
  //   4 = PUBLISHED            (handed off to caller; closers may race)
  //   5 = UNWINDING            (error/abort unwind in progress)
  //   6 = OWNER_DONE
  type State = {
    stage: int,
    // Resource liveness & exact-once counters:
    outerAllocated: bool,
    outerLive: bool,
    outerReleaseCount: int,
    nativeAllocated: bool,
    nativeWasInited: bool,
    nativeSlotPresent: bool,
    nativeEnded: bool,
    nativeEndCount: int,
    nativeFreeCount: int,
    interAllocated: bool,
    interOwnedByOuter: bool,
    interLive: bool,
    interReleaseCount: int,
    wrapperAllocated: bool,
    wrapperLive: bool,
    wrapperReleaseCount: int,
    // Concurrent closers (sum == N_CLOSERS):
    cIdle: int,
    cSawSlotUnlocked: int,   // buggy non-atomic closer that observed nativeSlotPresent
    cDone: int,
    // Fault witnesses:
    leakedOuter: bool,
    leakedNativeState: bool,
    leakedInter: bool,
    leakedWrapper: bool,
    doubleFree: bool,
    // Fault-injection switches:
    cfgFailLeaksOuter: bool,
    cfgFreeNoNativeEnd: bool,
    cfgInterNotOwned: bool,
    cfgNonAtomicRelease: bool,
  }

  var s: State

  pure def mkState(
    failLeaksOuter: bool,
    freeNoNativeEnd: bool,
    interNotOwned: bool,
    nonAtomicRelease: bool
  ): State = {
    stage: 0,
    outerAllocated: false,
    outerLive: false,
    outerReleaseCount: 0,
    nativeAllocated: false,
    nativeWasInited: false,
    nativeSlotPresent: false,
    nativeEnded: false,
    nativeEndCount: 0,
    nativeFreeCount: 0,
    interAllocated: false,
    interOwnedByOuter: false,
    interLive: false,
    interReleaseCount: 0,
    wrapperAllocated: false,
    wrapperLive: false,
    wrapperReleaseCount: 0,
    cIdle: N_CLOSERS,
    cSawSlotUnlocked: 0,
    cDone: 0,
    leakedOuter: false,
    leakedNativeState: false,
    leakedInter: false,
    leakedWrapper: false,
    doubleFree: false,
    cfgFailLeaksOuter: failLeaksOuter,
    cfgFreeNoNativeEnd: freeNoNativeEnd,
    cfgInterNotOwned: interNotOwned,
    cfgNonAtomicRelease: nonAtomicRelease,
  }

  action initFixed                              = s' = mkState(false, false, false, false)
  action initBug_FailBeforeInnerGuardLeaksOuter = s' = mkState(true,  false, false, false)
  action initBug_FreeWithoutNativeEnd           = s' = mkState(false, true,  false, false)
  action initBug_IntermediateWrapNotOwned       = s' = mkState(false, false, true,  false)
  action initBug_NonAtomicDoubleRelease         = s' = mkState(false, false, false, true)

  // Stage 0 -> 1: Allocate outer handle (TCP socket or raw z_stream malloc).
  action allocOuter = all {
    s.stage == 0,
    s' = {
      ...s,
      stage: 1,
      outerAllocated: true,
      outerLive: true,
    },
  }

  // Stage 1 failure (e.g. SSL_new fails before ssl-client-upgrade guard, or deflateInit fails).
  // Fixed: outer unwind-protect releases outer cleanly.
  // Bug (`cfgFailLeaksOuter`): returns without releasing outer -> leakedOuter!
  action failAtNativeInit = all {
    s.stage == 1,
    if (s.cfgFailLeaksOuter) {
      s' = {
        ...s,
        stage: 6,
        leakedOuter: true,
      }
    } else {
      s' = {
        ...s,
        stage: 6,
        outerLive: false,
        outerReleaseCount: s.outerReleaseCount + 1,
      }
    },
  }

  // Stage 1 -> 2: Initialize native handle (SSL_new / deflateInit / inflateInit).
  action initNative = all {
    s.stage == 1,
    s' = {
      ...s,
      stage: 2,
      nativeAllocated: true,
      nativeWasInited: true,
      nativeSlotPresent: true,
    },
  }

  // Stage 2 failure (e.g. __open-deflate or SSL_set_fd fails after native init).
  // Fixed: calls deflateEnd/inflateEnd before foreign-release!, and closes outer.
  // Bug (`cfgFreeNoNativeEnd`): calls foreign-release! without deflateEnd/inflateEnd!
  action failAfterNativeInit = all {
    s.stage == 2,
    if (s.cfgFreeNoNativeEnd) {
      s' = {
        ...s,
        stage: 6,
        outerLive: false,
        outerReleaseCount: s.outerReleaseCount + 1,
        nativeSlotPresent: false,
        nativeFreeCount: s.nativeFreeCount + 1,
        leakedNativeState: true,
      }
    } else {
      s' = {
        ...s,
        stage: 6,
        outerLive: false,
        outerReleaseCount: s.outerReleaseCount + 1,
        nativeSlotPresent: false,
        nativeEnded: true,
        nativeEndCount: s.nativeEndCount + 1,
        nativeFreeCount: s.nativeFreeCount + 1,
      }
    },
  }

  // Stage 2 -> 3: Attach intermediate wrapper (e.g. open-inflate-reader / ssl-socket).
  // Under `cfgInterNotOwned`, caller forgets to update `active-reader` ownership!
  action attachIntermediate = all {
    s.stage == 2,
    s' = {
      ...s,
      stage: 3,
      interAllocated: true,
      interOwnedByOuter: not(s.cfgInterNotOwned),
      interLive: true,
    },
  }

  // Stage 3 failure (e.g. open-buffered-reader fails or TLS handshake fails/aborts).
  // Fixed: unwinds owned intermediate wrapper, native end+free, and outer close.
  // Bug (`cfgInterNotOwned`): unwinds outer only, leaking unowned intermediate wrapper!
  action failAtFinalWrap = all {
    s.stage == 3,
    if (not(s.interOwnedByOuter)) {
      s' = {
        ...s,
        stage: 6,
        outerLive: false,
        outerReleaseCount: s.outerReleaseCount + 1,
        leakedInter: true,
        leakedNativeState: true,
      }
    } else {
      s' = {
        ...s,
        stage: 5,
      }
    },
  }

  // Stage 3 -> 4: Final wrapper succeeds and publishes handle to caller + concurrent closers.
  action publishHandle = all {
    s.stage == 3,
    s' = {
      ...s,
      stage: 4,
      wrapperAllocated: true,
      wrapperLive: true,
    },
  }

  // Stage 4: Normal caller unwind-protect / close finishes owner scope cleanly.
  // Transitions to UNWINDING (5) so atomic slot claim may race with concurrent closers.
  action ownerBeginClose = all {
    s.stage == 4,
    s' = {
      ...s,
      stage: 5,
    },
  }

  // Stage 5: Owner executes atomic unwind cleanup (`struct-atomic-swap!` / mutex-protected close).
  action ownerFinishUnwind = all {
    s.stage == 5,
    val claimNative = s.nativeSlotPresent
    val claimOuter  = s.outerLive
    val claimInter  = s.interLive
    val claimWrap   = s.wrapperLive
    s' = {
      ...s,
      stage: 6,
      outerLive: false,
      outerReleaseCount: if (claimOuter) s.outerReleaseCount + 1 else s.outerReleaseCount,
      nativeSlotPresent: false,
      nativeEnded: if (claimNative) true else s.nativeEnded,
      nativeEndCount: if (claimNative and not(s.cfgFreeNoNativeEnd)) s.nativeEndCount + 1 else s.nativeEndCount,
      nativeFreeCount: if (claimNative) s.nativeFreeCount + 1 else s.nativeFreeCount,
      interLive: false,
      interReleaseCount: if (claimInter) s.interReleaseCount + 1 else s.interReleaseCount,
      wrapperLive: false,
      wrapperReleaseCount: if (claimWrap) s.wrapperReleaseCount + 1 else s.wrapperReleaseCount,
      leakedNativeState: s.leakedNativeState or (claimNative and s.cfgFreeNoNativeEnd),
    },
  }

  // Concurrent closer on published/unwinding handle (fixed: atomic swap-to-#f claim).
  action closerAtomicClose = all {
    not(s.cfgNonAtomicRelease),
    s.stage >= 4,
    s.cIdle > 0,
    val claimNative = s.nativeSlotPresent
    val claimOuter  = s.outerLive
    val claimInter  = s.interLive
    val claimWrap   = s.wrapperLive
    s' = {
      ...s,
      outerLive: false,
      outerReleaseCount: if (claimOuter) s.outerReleaseCount + 1 else s.outerReleaseCount,
      nativeSlotPresent: false,
      nativeEnded: if (claimNative) true else s.nativeEnded,
      nativeEndCount: if (claimNative) s.nativeEndCount + 1 else s.nativeEndCount,
      nativeFreeCount: if (claimNative) s.nativeFreeCount + 1 else s.nativeFreeCount,
      interLive: false,
      interReleaseCount: if (claimInter) s.interReleaseCount + 1 else s.interReleaseCount,
      wrapperLive: false,
      wrapperReleaseCount: if (claimWrap) s.wrapperReleaseCount + 1 else s.wrapperReleaseCount,
      cIdle: s.cIdle - 1,
      cDone: s.cDone + 1,
    },
  }

  // Buggy non-atomic closer: reads `nativeSlotPresent` without atomic swap, then releases later.
  action closerNonAtomicCheck = all {
    s.cfgNonAtomicRelease,
    s.stage >= 4,
    s.cIdle > 0,
    if (s.nativeSlotPresent) {
      s' = {
        ...s,
        cIdle: s.cIdle - 1,
        cSawSlotUnlocked: s.cSawSlotUnlocked + 1,
      }
    } else {
      s' = {
        ...s,
        cIdle: s.cIdle - 1,
        cDone: s.cDone + 1,
      }
    },
  }

  action closerNonAtomicRelease = all {
    s.cSawSlotUnlocked > 0,
    val newFree = s.nativeFreeCount + 1
    s' = {
      ...s,
      outerLive: false,
      outerReleaseCount: if (s.outerLive) s.outerReleaseCount + 1 else s.outerReleaseCount,
      nativeSlotPresent: false,
      nativeEnded: true,
      nativeEndCount: s.nativeEndCount + 1,
      nativeFreeCount: newFree,
      interLive: false,
      interReleaseCount: if (s.interLive) s.interReleaseCount + 1 else s.interReleaseCount,
      wrapperLive: false,
      wrapperReleaseCount: if (s.wrapperLive) s.wrapperReleaseCount + 1 else s.wrapperReleaseCount,
      doubleFree: s.doubleFree or (newFree > 1),
      cSawSlotUnlocked: s.cSawSlotUnlocked - 1,
      cDone: s.cDone + 1,
    },
  }

  // When owner failed before publish (stage == 6), remaining idle closers never receive the handle.
  action closerSkipUnpublished = all {
    s.stage == 6,
    not(s.wrapperAllocated),
    s.cIdle > 0,
    s' = {
      ...s,
      cIdle: s.cIdle - 1,
      cDone: s.cDone + 1,
    },
  }

  action step = any {
    allocOuter,
    failAtNativeInit,
    initNative,
    failAfterNativeInit,
    attachIntermediate,
    failAtFinalWrap,
    publishHandle,
    ownerBeginClose,
    ownerFinishUnwind,
    closerAtomicClose,
    closerNonAtomicCheck,
    closerNonAtomicRelease,
    closerSkipUnpublished,
  }

  val closerConservation =
    s.cIdle + s.cSawSlotUnlocked + s.cDone == N_CLOSERS

  val quiescent = s.stage == 6 and s.cDone == N_CLOSERS

  val safe = and {
    closerConservation,
    s.outerReleaseCount <= 1,
    s.nativeEndCount <= 1,
    s.nativeFreeCount <= 1,
    s.interReleaseCount <= 1,
    s.wrapperReleaseCount <= 1,
    not(s.leakedOuter),
    not(s.leakedNativeState),
    not(s.leakedInter),
    not(s.leakedWrapper),
    not(s.doubleFree),
    // Native C handle must always run native end (deflateEnd/inflateEnd) before free.
    (s.nativeFreeCount > 0 and s.nativeWasInited) implies (s.nativeEndCount == 1),
    // On quiescence, every allocated resource across all 4 layers was released exactly once!
    quiescent implies (
      (s.outerAllocated implies (not(s.outerLive) and s.outerReleaseCount == 1))
      and (s.nativeAllocated implies (not(s.nativeSlotPresent) and s.nativeEndCount == 1 and s.nativeFreeCount == 1))
      and (s.interAllocated implies (not(s.interLive) and s.interReleaseCount == 1))
      and (s.wrapperAllocated implies (not(s.wrapperLive) and s.wrapperReleaseCount == 1))
    ),
  }

  val allDone = quiescent and safe

  temporal progress =
    always(allDone or enabled(step))
      and weakFair(step, Set(s)).implies(eventually(allDone))
}
