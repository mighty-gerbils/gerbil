// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of native C FFI handle lifetime and pooled
// `buffer-cache` ownership across `std/db/sqlite.ss`, `std/crypto/{cipher,digest}.ss`,
// `std/encoding/zlib.ss`, and `std/io/bio/{input,output,port,srcsnk}.ss`.
//
// Parameterized by `const N_USERS: int` and `const N_CLOSERS: int`
// (zero hardcoded host core counts; instantiated across ci4, host
// GERBIL_BUILD_CORES, and 2x sim by `etc/verify-smp-models.py`).
//
// Proves:
//   - Zero C Use-After-Free (`not uafObserved`): every active FFI operation
//     acquires the handle lock / read-lock before checking `slotNonNull` and
//     holds it across the C call.
//   - Zero C Double-Free (`releaseCount <= 1`): closers (explicit `close`,
//     `detach!`, `final!`, and GC `make-will` finalizers) serialize on the lock
//     and clear `slotNonNull` STRICTLY BEFORE calling C free / `foreign-release!`.
//   - Zero Global `buffer-cache` Double-Put (`bufPutCount <= 1`): single-winner
//     CAS / locked slot-take guarantees cached `u8vector`s are returned at most once.
//   - Zero Handle/Buffer Leak on Flush Error (`not leakedOnCloseError`):
//     `unwind-protect` guarantees C release and `buffer-cache.put!` run even
//     when `zlib-write-finish` / `drain!` throws.
//   - Weak-fair temporal liveness (`eventually(allDone)`).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_CheckBeforeLockUAF`        : unlocked `check!` before C FFI call
//                                           races with concurrent `close` -> UAF!
//   - `initBug_ReleaseBeforeClearDoubleFree`: check-then-free-then-clear allows
//                                           two closers / GC will to double-free!
//   - `initBug_DoubleBufferCachePut`      : non-atomic `unless closed?` allows
//                                           two closers to double-put `buffer-cache`!
//   - `initBug_FlushErrorLeaksHandle`     : flush error before `do-close` skips
//                                           C release and `buffer-cache.put!`!

module ffi_handle_lifetime {
  const N_USERS: int
  const N_CLOSERS: int

  type State = {
    mxHeld: bool,
    // Native C allocation + Scheme pointer/buffer slots
    handleLive: bool,
    slotNonNull: bool,
    bufSlotNonNull: bool,
    closedFlag: bool,
    releaseCount: int,
    bufPutCount: int,
    // Users (sum == N_USERS):
    uIdle: int,
    uCheckedUnlocked: int,  // buggy: checked slotNonNull without lock
    uInFFI: int,            // executing C FFI call while holding lock
    uDone: int,
    // Closers (sum == N_CLOSERS):
    cIdle: int,
    cSawOpenUnlocked: int,  // buggy: saw slotNonNull/!closed unlocked
    cFlushing: int,         // running finish/drain before release
    cReleasing: int,        // claimed release, running C free + buffer-cache.put!
    cDone: int,
    // Fault witnesses:
    uafObserved: bool,
    doubleFreeObserved: bool,
    doubleBufPutObserved: bool,
    leakedOnCloseError: bool,
    // Fault-injection switches:
    cfgUnlockedUser: bool,
    cfgClearAfterFree: bool,
    cfgUnlockedBufPut: bool,
    cfgNoUnwindRelease: bool,
  }

  var s: State

  pure def mkState(uUnlocked: bool, clearAfter: bool, bufUnlocked: bool, noUnwind: bool): State = {
    mxHeld: false,
    handleLive: true,
    slotNonNull: true,
    bufSlotNonNull: true,
    closedFlag: false,
    releaseCount: 0,
    bufPutCount: 0,
    uIdle: N_USERS,
    uCheckedUnlocked: 0,
    uInFFI: 0,
    uDone: 0,
    cIdle: N_CLOSERS,
    cSawOpenUnlocked: 0,
    cFlushing: 0,
    cReleasing: 0,
    cDone: 0,
    uafObserved: false,
    doubleFreeObserved: false,
    doubleBufPutObserved: false,
    leakedOnCloseError: false,
    cfgUnlockedUser: uUnlocked,
    cfgClearAfterFree: clearAfter,
    cfgUnlockedBufPut: bufUnlocked,
    cfgNoUnwindRelease: noUnwind,
  }

  action initFixed = all { s' = mkState(false, false, false, false) }
  action initBug_CheckBeforeLockUAF = all { s' = mkState(true, false, false, false) }
  action initBug_ReleaseBeforeClearDoubleFree = all { s' = mkState(false, true, false, false) }
  action initBug_DoubleBufferCachePut = all { s' = mkState(false, false, true, false) }
  action initBug_FlushErrorLeaksHandle = all { s' = mkState(false, false, false, true) }

  // 1. Fixed user acquires lock, checks `slotNonNull`; if open enters C FFI, else raises closed
  action userEnterLocked = all {
    not(s.cfgUnlockedUser),
    not(s.mxHeld),
    s.uIdle > 0,
    if (s.slotNonNull) {
      s' = { ...s,
        mxHeld: true,
        uIdle: s.uIdle - 1,
        uInFFI: s.uInFFI + 1,
      }
    } else {
      s' = { ...s,
        uIdle: s.uIdle - 1,
        uDone: s.uDone + 1,
      }
    },
  }

  // 2. Fixed user executes C FFI call while holding lock and releases lock
  action userFinishFFI = all {
    s.mxHeld,
    s.uInFFI > 0,
    s' = { ...s,
      mxHeld: false,
      uInFFI: s.uInFFI - 1,
      uDone: s.uDone + 1,
      uafObserved: s.uafObserved or not(s.handleLive),
    },
  }

  // 3. Buggy user checks `slotNonNull` unlocked, then calls C FFI later
  action userCheckUnlocked = all {
    s.cfgUnlockedUser,
    s.uIdle > 0,
    if (s.slotNonNull) {
      s' = { ...s,
        uIdle: s.uIdle - 1,
        uCheckedUnlocked: s.uCheckedUnlocked + 1,
      }
    } else {
      s' = { ...s,
        uIdle: s.uIdle - 1,
        uDone: s.uDone + 1,
      }
    },
  }

  action userCallUnlockedFFI = all {
    s.uCheckedUnlocked > 0,
    s' = { ...s,
      uCheckedUnlocked: s.uCheckedUnlocked - 1,
      uDone: s.uDone + 1,
      uafObserved: s.uafObserved or not(s.handleLive),
    },
  }

  // 4. Fixed closer acquires lock, claims single-winner `closedFlag`, enters flush/drain
  action closerBeginFixed = all {
    not(s.cfgClearAfterFree),
    not(s.cfgUnlockedBufPut),
    not(s.mxHeld),
    s.cIdle > 0,
    if (not(s.closedFlag)) {
      s' = { ...s,
        mxHeld: true,
        closedFlag: true,
        cIdle: s.cIdle - 1,
        cFlushing: s.cFlushing + 1,
      }
    } else {
      s' = { ...s,
        cIdle: s.cIdle - 1,
        cDone: s.cDone + 1,
      }
    },
  }

  // 5. Closer finishes flush normally -> clears slots before releasing C handle & buffer
  action closerFlushOk = all {
    s.mxHeld,
    s.cFlushing > 0,
    s' = { ...s,
      slotNonNull: false,
      bufSlotNonNull: false,
      cFlushing: s.cFlushing - 1,
      cReleasing: s.cReleasing + 1,
    },
  }

  // 6. Flush/finish throws an I/O error
  action closerFlushError = all {
    s.mxHeld,
    s.cFlushing > 0,
    if (s.cfgNoUnwindRelease) {
      // Bug: exception skips `do-close` -> leaks C handle & buffer permanently!
      s' = { ...s,
        mxHeld: false,
        cFlushing: s.cFlushing - 1,
        cDone: s.cDone + 1,
        leakedOnCloseError: true,
      }
    } else {
      // Fixed: `unwind-protect` still clears slots and releases C handle & buffer!
      s' = { ...s,
        slotNonNull: false,
        bufSlotNonNull: false,
        cFlushing: s.cFlushing - 1,
        cReleasing: s.cReleasing + 1,
      }
    },
  }

  // 7. Closer completes C free + `buffer-cache.put!` and unlocks
  action closerFinishRelease = all {
    s.mxHeld,
    s.cReleasing > 0,
    val nextRel = s.releaseCount + 1
    val nextPut = s.bufPutCount + 1
    s' = { ...s,
      mxHeld: false,
      handleLive: false,
      releaseCount: nextRel,
      bufPutCount: nextPut,
      cReleasing: s.cReleasing - 1,
      cDone: s.cDone + 1,
      doubleFreeObserved: s.doubleFreeObserved or nextRel > 1,
      doubleBufPutObserved: s.doubleBufPutObserved or nextPut > 1,
    },
  }

  // 8. Buggy closer: unlocked check-then-release-then-clear or unlocked buffer-cache put
  action closerCheckUnlockedBug = all {
    (s.cfgClearAfterFree or s.cfgUnlockedBufPut),
    s.cIdle > 0,
    if (s.slotNonNull and not(s.closedFlag)) {
      s' = { ...s,
        cIdle: s.cIdle - 1,
        cSawOpenUnlocked: s.cSawOpenUnlocked + 1,
      }
    } else {
      s' = { ...s,
        cIdle: s.cIdle - 1,
        cDone: s.cDone + 1,
      }
    },
  }

  action closerReleaseUnlockedBug = all {
    s.cSawOpenUnlocked > 0,
    val nextRel = s.releaseCount + 1
    val nextPut = s.bufPutCount + 1
    s' = { ...s,
      closedFlag: true,
      handleLive: false,
      slotNonNull: false,
      bufSlotNonNull: false,
      releaseCount: nextRel,
      bufPutCount: nextPut,
      cSawOpenUnlocked: s.cSawOpenUnlocked - 1,
      cDone: s.cDone + 1,
      doubleFreeObserved: s.doubleFreeObserved or nextRel > 1,
      doubleBufPutObserved: s.doubleBufPutObserved or nextPut > 1,
    },
  }

  action step = any {
    userEnterLocked,
    userFinishFFI,
    userCheckUnlocked,
    userCallUnlockedFFI,
    closerBeginFixed,
    closerFlushOk,
    closerFlushError,
    closerFinishRelease,
    closerCheckUnlockedBug,
    closerReleaseUnlockedBug,
  }

  val userConservation =
    s.uIdle + s.uCheckedUnlocked + s.uInFFI + s.uDone == N_USERS

  val closerConservation =
    s.cIdle + s.cSawOpenUnlocked + s.cFlushing + s.cReleasing + s.cDone == N_CLOSERS

  val safe = and {
    userConservation,
    closerConservation,
    not(s.uafObserved),
    not(s.doubleFreeObserved),
    not(s.doubleBufPutObserved),
    not(s.leakedOnCloseError),
    s.releaseCount <= 1,
    s.bufPutCount <= 1,
    (not(s.handleLive)) implies (not(s.slotNonNull) and not(s.bufSlotNonNull)),
    (s.cDone == N_CLOSERS and N_CLOSERS > 0) implies (
      not(s.handleLive) and s.releaseCount == 1 and s.bufPutCount == 1
    ),
  }

  val allDone =
    s.uDone == N_USERS and s.cDone == N_CLOSERS and not(s.mxHeld)
      and not(s.handleLive) and s.releaseCount == 1 and s.bufPutCount == 1

  temporal progress =
    always(allDone or enabled(step))
      and weakFair(step, Set(s)).implies(eventually(allDone))
}
