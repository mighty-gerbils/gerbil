// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of concurrent `StatementCache` borrow/return/close
// (`src/std/db/cache.ss`) and DB wrapper snapshot-and-clear lifecycle (`src/std/db/db.ss`).
//
// Parameterized by `const N_WORKERS: int` and `const N_CLOSERS: int`
// (zero hardcoded host core counts; instantiated across ci4, host
// GERBIL_BUILD_CORES, and 2x sim by `etc/verify-smp-models.py`).
//
// Proves:
//   - Exclusive borrow ownership (`not doubleBorrowObserved`): a cached statement
//     can never be handed to two concurrent borrowers simultaneously.
//   - Zero statement leaks on displacement or post-close return (`openStmts == 0`
//     once all workers and closers finish).
//   - Zero double-close (`not doubleCloseObserved`) and zero use-after-close
//     (`not uafObserved`).
//   - Weak-fair temporal liveness (`eventually(allDone)`).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_UnlockedDoubleBorrow` : unlocked `ref` then `delete!` lets two
//                                      workers borrow the exact same statement!
//   - `initBug_LeakDisplacedStmt`    : overwriting a cached slot without closing
//                                      the displaced statement leaks it!
//   - `initBug_PutAfterCloseLeaks`   : returning a statement after `close` inserts
//                                      it back into `table` and leaks it forever!
//   - `initBug_DoubleCloseStmt`      : draining `table` without atomic clear lets
//                                      two closers double-close the cached stmt!

module statement_cache_pool {
  const N_WORKERS: int
  const N_CLOSERS: int

  type State = {
    mxHeld: bool,
    closedFlag: bool,
    // Single-SQL cache slot: 0 = empty, 1 = occupied with an idle Statement
    cachedSlot: int,
    // Total live (unclosed) Statement handles across cache + active borrowers + leaked
    openStmts: int,
    // Workers (sum == N_WORKERS):
    wIdle: int,
    wSawCachedUnlocked: int,  // buggy: saw cachedSlot==1 unlocked, about to borrow
    wBorrowedCached: int,     // borrowed the cached slot instance
    wBorrowedFresh: int,      // prepared a fresh statement on cache miss
    wReturning: int,          // finished exec, about to put back into cache
    wDone: int,
    // Closers (sum == N_CLOSERS):
    cIdle: int,
    cClosingUnlocked: int,    // buggy: read cachedSlot==1 unlocked before clear
    cDone: int,
    // Fault witnesses:
    doubleBorrowObserved: bool,
    doubleCloseObserved: bool,
    uafObserved: bool,
    // Fault-injection switches:
    cfgUnlockedBorrow: bool,
    cfgLeakDisplaced: bool,
    cfgPutAfterClose: bool,
    cfgUnlockedClose: bool,
  }

  var s: State

  pure def mkState(uBorrow: bool, leakDisp: bool, putAfter: bool, uClose: bool): State = {
    mxHeld: false,
    closedFlag: false,
    cachedSlot: 1,       // Start with 1 pre-warmed cached statement so borrow races trigger immediately
    openStmts: 1,
    wIdle: N_WORKERS,
    wSawCachedUnlocked: 0,
    wBorrowedCached: 0,
    wBorrowedFresh: 0,
    wReturning: 0,
    wDone: 0,
    cIdle: N_CLOSERS,
    cClosingUnlocked: 0,
    cDone: 0,
    doubleBorrowObserved: false,
    doubleCloseObserved: false,
    uafObserved: false,
    cfgUnlockedBorrow: uBorrow,
    cfgLeakDisplaced: leakDisp,
    cfgPutAfterClose: putAfter,
    cfgUnlockedClose: uClose,
  }

  action initFixed = all { s' = mkState(false, false, false, false) }
  action initBug_UnlockedDoubleBorrow = all { s' = mkState(true, false, false, false) }
  action initBug_LeakDisplacedStmt = all { s' = mkState(false, true, false, false) }
  action initBug_PutAfterCloseLeaks = all { s' = mkState(false, false, true, false) }
  action initBug_DoubleCloseStmt = all { s' = mkState(false, false, false, true) }

  // 1. Fixed worker atomically pops cached statement under lock, or prepares fresh on miss
  action workerGetFixed = all {
    not(s.cfgUnlockedBorrow),
    not(s.mxHeld),
    s.wIdle > 0,
    if (s.closedFlag) {
      s' = { ...s,
        wIdle: s.wIdle - 1,
        wDone: s.wDone + 1,
      }
    } else if (s.cachedSlot == 1) {
      s' = { ...s,
        cachedSlot: 0,
        wIdle: s.wIdle - 1,
        wBorrowedCached: s.wBorrowedCached + 1,
      }
    } else {
      // Cache miss: prepare fresh statement outside lock
      s' = { ...s,
        openStmts: s.openStmts + 1,
        wIdle: s.wIdle - 1,
        wBorrowedFresh: s.wBorrowedFresh + 1,
      }
    },
  }

  // 2. Buggy worker checks cachedSlot unlocked before deleting
  action workerPeekUnlocked = all {
    s.cfgUnlockedBorrow,
    s.wIdle > 0,
    if (s.closedFlag) {
      s' = { ...s, wIdle: s.wIdle - 1, wDone: s.wDone + 1 }
    } else if (s.cachedSlot == 1) {
      s' = { ...s, wIdle: s.wIdle - 1, wSawCachedUnlocked: s.wSawCachedUnlocked + 1 }
    } else {
      s' = { ...s, openStmts: s.openStmts + 1, wIdle: s.wIdle - 1, wBorrowedFresh: s.wBorrowedFresh + 1 }
    },
  }

  action workerTakeUnlocked = all {
    s.wSawCachedUnlocked > 0,
    s' = { ...s,
      wSawCachedUnlocked: s.wSawCachedUnlocked - 1,
      wBorrowedCached: s.wBorrowedCached + 1,
      cachedSlot: 0,
      doubleBorrowObserved: s.doubleBorrowObserved or (s.cachedSlot == 0),
      uafObserved: s.uafObserved or s.closedFlag,
    },
  }

  // 3. Worker finishes executing borrowed statement -> transitions to wReturning
  action workerFinishExecCached = all {
    s.wBorrowedCached > 0,
    s' = { ...s,
      wBorrowedCached: s.wBorrowedCached - 1,
      wReturning: s.wReturning + 1,
    },
  }

  action workerFinishExecFresh = all {
    s.wBorrowedFresh > 0,
    s' = { ...s,
      wBorrowedFresh: s.wBorrowedFresh - 1,
      wReturning: s.wReturning + 1,
    },
  }

  // 4. Worker puts statement back into cache (handling displacement & post-close)
  action workerPut = all {
    not(s.mxHeld),
    s.wReturning > 0,
    if (s.closedFlag) {
      if (s.cfgPutAfterClose) {
        // Bug: stores back into table after close -> leaked forever
        s' = { ...s,
          cachedSlot: 1,
          wReturning: s.wReturning - 1,
          wDone: s.wDone + 1,
        }
      } else {
        // Fixed: closes returned statement immediately outside lock
        s' = { ...s,
          openStmts: s.openStmts - 1,
          wReturning: s.wReturning - 1,
          wDone: s.wDone + 1,
          doubleCloseObserved: s.doubleCloseObserved or (s.openStmts <= 0),
        }
      }
    } else if (s.cachedSlot == 1) {
      if (s.cfgLeakDisplaced) {
        // Bug: overwrites cachedSlot without closing displaced statement
        s' = { ...s,
          cachedSlot: 1,
          wReturning: s.wReturning - 1,
          wDone: s.wDone + 1,
        }
      } else {
        // Fixed: swaps slot and closes displaced statement
        s' = { ...s,
          cachedSlot: 1,
          openStmts: s.openStmts - 1,
          wReturning: s.wReturning - 1,
          wDone: s.wDone + 1,
          doubleCloseObserved: s.doubleCloseObserved or (s.openStmts <= 0),
        }
      }
    } else {
      s' = { ...s,
        cachedSlot: 1,
        wReturning: s.wReturning - 1,
        wDone: s.wDone + 1,
      }
    },
  }

  // 5. Fixed closer atomically sets closedFlag and drains cachedSlot under lock
  action closerCloseFixed = all {
    not(s.cfgUnlockedClose),
    not(s.mxHeld),
    s.cIdle > 0,
    s' = { ...s,
      closedFlag: true,
      cachedSlot: 0,
      openStmts: s.openStmts - s.cachedSlot,
      cIdle: s.cIdle - 1,
      cDone: s.cDone + 1,
      doubleCloseObserved: s.doubleCloseObserved or (s.cachedSlot > s.openStmts),
    },
  }

  // 6. Buggy closer iterates hash-values before clearing unlocked
  action closerReadUnlocked = all {
    s.cfgUnlockedClose,
    s.cIdle > 0,
    if (s.cachedSlot == 1) {
      s' = { ...s, cIdle: s.cIdle - 1, cClosingUnlocked: s.cClosingUnlocked + 1 }
    } else {
      s' = { ...s, closedFlag: true, cIdle: s.cIdle - 1, cDone: s.cDone + 1 }
    },
  }

  action closerDrainUnlocked = all {
    s.cClosingUnlocked > 0,
    s' = { ...s,
      closedFlag: true,
      cClosingUnlocked: s.cClosingUnlocked - 1,
      cDone: s.cDone + 1,
      doubleCloseObserved: s.doubleCloseObserved or (s.cachedSlot == 0),
      openStmts: if (s.cachedSlot == 1) { s.openStmts - 1 } else { s.openStmts },
      cachedSlot: 0,
    },
  }

  val allDone = s.wDone == N_WORKERS and s.cDone == N_CLOSERS

  action stutterDone = all {
    allDone,
    s' = s,
  }

  action step = any {
    workerGetFixed,
    workerPeekUnlocked,
    workerTakeUnlocked,
    workerFinishExecCached,
    workerFinishExecFresh,
    workerPut,
    closerCloseFixed,
    closerReadUnlocked,
    closerDrainUnlocked,
    stutterDone,
  }

  val conservation =
    s.wIdle + s.wSawCachedUnlocked + s.wBorrowedCached + s.wBorrowedFresh + s.wReturning + s.wDone == N_WORKERS and
    s.cIdle + s.cClosingUnlocked + s.cDone == N_CLOSERS

  val safe = and {
    conservation,
    not(s.doubleBorrowObserved),
    not(s.doubleCloseObserved),
    not(s.uafObserved),
    s.wBorrowedCached + s.wBorrowedFresh + s.wReturning + s.cachedSlot <= s.openStmts,
    s.openStmts >= 0,
    allDone implies (s.openStmts == 0 and s.cachedSlot == 0),
  }

  temporal progress =
    always(allDone or enabled(step))
      and weakFair(step, Set(s)).implies(eventually(allDone))
}
