// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC protocol-level model of Pillar 1 compile-time MOP
// atomic struct-slot ownership (`struct-atomic-{ref,set!,swap!,cas!}` in
// `src/std/sync/atomic.ss`, governing all 22 atomic-slot modules across
// `src/gerbil/runtime/` and `src/std/`).
//
// Parameterized by `const N_READERS: int` and `const N_CLOSERS: int`
// (zero hardcoded host core counts; instantiated across ci4, host
// GERBIL_BUILD_CORES, and 2x sim by `etc/verify-smp-models.py`).
//
// Proves the two generic Pillar 1 concurrent protocols simultaneously:
//   1. Acquire/Release Lazy Publication (`DNSAddress.resolved`,
//      `basic-socket.{local,remote}`, MOP specializer/interface/methods):
//      - Publisher initializes payload fields BEFORE `struct-atomic-set! ... release`.
//      - Readers load the slot via `struct-atomic-ref ... acquire`, guaranteeing
//        `payloadInit == true` whenever the published pointer is observed (zero
//        weak-memory ARM64 torn reads).
//   2. Single-Winner Close Claim & Atomic Swap-to-#f Ownership Transfer
//      (`OSDevice.{dir,raw}`, `std/io/bio/*`, `chunked-{reader,writer}`,
//      `sqlite-query.stmt`, `query-iterator.query`, `socks-server-socket.sock`,
//      `ssl-socket.ssl`, `websocket.closed?`):
//      - Closers race via `struct-atomic-cas! ... closed? #f #t acquire-release`
//        and extract the resource pointer via `struct-atomic-swap! ... #f acquire-release`
//        STRICTLY BEFORE releasing the underlying handle/buffer (`releaseCount <= 1`,
//        zero double-free, zero UAF).
//      - Compile-time MOP slot resolution guarantees `slotAligned == true` (struct
//        superclass evolution can never silently drift an integer offset into an
//        unrelated neighbor field).
//   - Weak-fair temporal liveness (`eventually(allDone)`).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_RelaxedPublishTornRead` : relaxed publish/load allows reader on another
//                                        VP to observe published slot before payload init!
//   - `initBug_NonAtomicCheckThenClose`: non-atomic `unless closed?` allows two closers
//                                        to claim teardown and double-release!
//   - `initBug_FreeBeforeSwapClear`    : freeing resource before clearing the slot exposes
//                                        freed handle to concurrent readers/closers (UAF)!
//   - `initBug_HardcodedSlotDrift`     : hardcoded numeric slot integer drifts after
//                                        superclass adds a field -> corrupts neighbor slot!

module atomic_slot_ownership {
  const N_READERS: int
  const N_CLOSERS: int

  type State = {
    // Lazy-publication state:
    payloadInit: bool,       // backing object fields fully initialized
    pubSlotVisible: bool,    // lazy-published slot holds pointer
    pubStoreOrdered: bool,   // true iff release-store ordered payloadInit before pubSlotVisible
    // Close-claim & swap-to-#f ownership state:
    closedFlag: bool,
    resSlotPresent: bool,
    resLive: bool,
    closeClaimCount: int,
    releaseCount: int,
    // MOP layout alignment (false simulates hardcoded integer offset drift):
    slotAligned: bool,
    neighborCorrupted: bool,
    // Readers (sum == N_READERS):
    rIdle: int,
    rUsingRes: int,          // active reader holding snapshot of live resource (under reader scope)
    rDone: int,
    // Closers (sum == N_CLOSERS):
    cIdle: int,
    cSawOpenUnlocked: int,   // buggy: observed !closedFlag non-atomically
    cClaimed: int,           // won CAS(closed?: #f -> #t), ready to swap res -> #f
    cSwapped: int,           // extracted res via swap(res -> #f), releasing underlying handle
    cFreedBeforeClear: int,  // buggy: freed handle while resSlotPresent is still true
    cDone: int,
    // Fault witnesses:
    tornReadObserved: bool,
    uafObserved: bool,
    // Fault-injection switches:
    cfgRelaxedPub: bool,
    cfgNonAtomicClose: bool,
    cfgFreeBeforeClear: bool,
    cfgSlotDrift: bool,
  }

  var s: State

  pure def mkState(
    relaxedPub: bool,
    nonAtomicClose: bool,
    freeBeforeClear: bool,
    slotDrift: bool
  ): State = {
    payloadInit: false,
    pubSlotVisible: false,
    pubStoreOrdered: false,
    closedFlag: false,
    resSlotPresent: true,
    resLive: true,
    closeClaimCount: 0,
    releaseCount: 0,
    slotAligned: not(slotDrift),
    neighborCorrupted: false,
    rIdle: N_READERS,
    rUsingRes: 0,
    rDone: 0,
    cIdle: N_CLOSERS,
    cSawOpenUnlocked: 0,
    cClaimed: 0,
    cSwapped: 0,
    cFreedBeforeClear: 0,
    cDone: 0,
    tornReadObserved: false,
    uafObserved: false,
    cfgRelaxedPub: relaxedPub,
    cfgNonAtomicClose: nonAtomicClose,
    cfgFreeBeforeClear: freeBeforeClear,
    cfgSlotDrift: slotDrift,
  }

  action initFixed                     = s' = mkState(false, false, false, false)
  action initBug_RelaxedPublishTornRead = s' = mkState(true,  false, false, false)
  action initBug_NonAtomicCheckThenClose = s' = mkState(false, true,  false, false)
  action initBug_FreeBeforeSwapClear   = s' = mkState(false, false, true,  false)
  action initBug_HardcodedSlotDrift    = s' = mkState(false, false, false, true)

  // 1. Lazy publisher initializes payload and publishes via `struct-atomic-set! ... release`.
  //    Under `cfgRelaxedPub`, weak-memory store reordering can make `pubSlotVisible` observable
  //    BEFORE `payloadInit` becomes visible on another VP.
  action publishProper = all {
    not(s.cfgRelaxedPub),
    not(s.pubSlotVisible),
    s' = {
      ...s,
      payloadInit: true,
      pubSlotVisible: true,
      pubStoreOrdered: true,
      neighborCorrupted: s.neighborCorrupted or not(s.slotAligned),
    },
  }

  action publishRelaxedReordered = all {
    s.cfgRelaxedPub,
    not(s.pubSlotVisible),
    s' = {
      ...s,
      payloadInit: false,
      pubSlotVisible: true,
      pubStoreOrdered: false,
    },
  }

  action publishRelaxedFinishInit = all {
    s.cfgRelaxedPub,
    s.pubSlotVisible,
    not(s.payloadInit),
    s' = { ...s, payloadInit: true },
  }

  // 2. Reader reads lazy-published slot (acquire) and snapshots resource slot (acquire).
  //    If `resSlotPresent` and `!closedFlag`, reader accesses resource (observing UAF if freed!).
  action readerStart = all {
    s.rIdle > 0,
    val torn = s.pubSlotVisible and not(s.payloadInit)
    if (s.resSlotPresent and not(s.closedFlag)) {
      s' = {
        ...s,
        rIdle: s.rIdle - 1,
        rUsingRes: s.rUsingRes + 1,
        tornReadObserved: s.tornReadObserved or torn,
        uafObserved: s.uafObserved or not(s.resLive),
      }
    } else {
      s' = {
        ...s,
        rIdle: s.rIdle - 1,
        rDone: s.rDone + 1,
        tornReadObserved: s.tornReadObserved or torn,
      }
    },
  }

  action readerFinish = all {
    s.rUsingRes > 0,
    s' = {
      ...s,
      rUsingRes: s.rUsingRes - 1,
      rDone: s.rDone + 1,
      uafObserved: s.uafObserved or not(s.resLive),
    },
  }

  // 3. Fixed closer claims single-winner close via `struct-atomic-cas! T obj closed? #f #t acquire-release`.
  //    Under `cfgSlotDrift`, CAS mutates an unrelated slot instead of `closed?` -> neighbor corruption!
  action closerCasFixed = all {
    not(s.cfgNonAtomicClose),
    not(s.cfgFreeBeforeClear),
    s.cIdle > 0,
    if (not(s.slotAligned)) {
      s' = {
        ...s,
        cIdle: s.cIdle - 1,
        cDone: s.cDone + 1,
        neighborCorrupted: true,
      }
    } else if (not(s.closedFlag)) {
      s' = {
        ...s,
        closedFlag: true,
        closeClaimCount: s.closeClaimCount + 1,
        cIdle: s.cIdle - 1,
        cClaimed: s.cClaimed + 1,
      }
    } else {
      s' = {
        ...s,
        cIdle: s.cIdle - 1,
        cDone: s.cDone + 1,
      }
    },
  }

  // 4. Fixed closer atomically swaps resource slot to `#f` (`struct-atomic-swap! T obj res #f acquire-release`)
  //    strictly BEFORE releasing the underlying handle/buffer once active reader scopes drain.
  action closerSwapClear = all {
    s.cClaimed > 0,
    s.rUsingRes == 0,
    if (s.resSlotPresent) {
      s' = {
        ...s,
        resSlotPresent: false,
        cClaimed: s.cClaimed - 1,
        cSwapped: s.cSwapped + 1,
      }
    } else {
      s' = {
        ...s,
        cClaimed: s.cClaimed - 1,
        cDone: s.cDone + 1,
      }
    },
  }

  action closerRelease = all {
    s.cSwapped > 0,
    s' = {
      ...s,
      resLive: false,
      releaseCount: s.releaseCount + 1,
      cSwapped: s.cSwapped - 1,
      cDone: s.cDone + 1,
    },
  }

  // 5. Buggy non-atomic check-then-close: two closers both see `!closedFlag`, then both release.
  action closerNonAtomicCheck = all {
    s.cfgNonAtomicClose,
    s.cIdle > 0,
    if (not(s.closedFlag)) {
      s' = {
        ...s,
        cIdle: s.cIdle - 1,
        cSawOpenUnlocked: s.cSawOpenUnlocked + 1,
      }
    } else {
      s' = {
        ...s,
        cIdle: s.cIdle - 1,
        cDone: s.cDone + 1,
      }
    },
  }

  action closerNonAtomicFinish = all {
    s.cSawOpenUnlocked > 0,
    s' = {
      ...s,
      closedFlag: true,
      resSlotPresent: false,
      resLive: false,
      closeClaimCount: s.closeClaimCount + 1,
      releaseCount: s.releaseCount + 1,
      cSawOpenUnlocked: s.cSawOpenUnlocked - 1,
      cDone: s.cDone + 1,
    },
  }

  // 6. Buggy free-before-clear: frees resource BEFORE clearing `resSlotPresent` -> concurrent
  //    reader or closer observes dead handle (`resLive == false` while `resSlotPresent == true`).
  action closerFreeBeforeClearStart = all {
    s.cfgFreeBeforeClear,
    s.cIdle > 0,
    if (s.resSlotPresent) {
      s' = {
        ...s,
        resLive: false,
        releaseCount: s.releaseCount + 1,
        cIdle: s.cIdle - 1,
        cFreedBeforeClear: s.cFreedBeforeClear + 1,
      }
    } else {
      s' = {
        ...s,
        cIdle: s.cIdle - 1,
        cDone: s.cDone + 1,
      }
    },
  }

  action closerFreeBeforeClearFinish = all {
    s.cFreedBeforeClear > 0,
    s' = {
      ...s,
      closedFlag: true,
      resSlotPresent: false,
      closeClaimCount: s.closeClaimCount + 1,
      cFreedBeforeClear: s.cFreedBeforeClear - 1,
      cDone: s.cDone + 1,
    },
  }

  action step = any {
    publishProper,
    publishRelaxedReordered,
    publishRelaxedFinishInit,
    readerStart,
    readerFinish,
    closerCasFixed,
    closerSwapClear,
    closerRelease,
    closerNonAtomicCheck,
    closerNonAtomicFinish,
    closerFreeBeforeClearStart,
    closerFreeBeforeClearFinish,
  }

  val readerConservation =
    s.rIdle + s.rUsingRes + s.rDone == N_READERS

  val closerConservation =
    s.cIdle + s.cSawOpenUnlocked + s.cClaimed + s.cSwapped + s.cFreedBeforeClear + s.cDone == N_CLOSERS

  val safe = and {
    readerConservation,
    closerConservation,
    not(s.tornReadObserved),
    not(s.uafObserved),
    not(s.neighborCorrupted),
    s.closeClaimCount <= 1,
    s.releaseCount <= 1,
    (not(s.resLive)) implies (not(s.resSlotPresent)),
    (s.pubSlotVisible and s.pubStoreOrdered) implies s.payloadInit,
    (s.cDone == N_CLOSERS and N_CLOSERS > 0) implies (
      s.closedFlag and not(s.resLive) and not(s.resSlotPresent) and s.releaseCount == 1
    ),
  }

  val allDone =
    s.pubSlotVisible and s.payloadInit
      and s.rDone == N_READERS and s.cDone == N_CLOSERS
      and s.closedFlag and not(s.resLive) and not(s.resSlotPresent)
      and s.releaseCount == 1

  temporal progress =
    always(allDone or enabled(step))
      and weakFair(step, Set(s)).implies(eventually(allDone))
}
