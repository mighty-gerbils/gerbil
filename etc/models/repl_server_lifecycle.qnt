// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of concurrent network server admission vs shutdown
// (`src/std/net/repl.ss`, `src/std/net/socks/{server,client}.ss`) and bounded
// coprocess helper-thread teardown (`src/std/misc/process.ss`).
//
// Parameterized by `const N_CLIENTS: int` and `const N_STOPPERS: int`
// (zero hardcoded host core counts; instantiated across ci4, host
// GERBIL_BUILD_CORES, and 2x sim by `etc/verify-smp-models.py`).
//
// Proves:
//   - Zero late client surviving untracked past `stop-repl-server!` / `stop-socks-server!`
//     (`closed` rejects admission atomically under `state.mutex`).
//   - Zero stale registry entries when a client exits or is killed
//     (remove from `server-state` strictly BEFORE killing sibling threads).
//   - Zero orphaned helper threads (`activeHelpers == 0` when `allDone`).
//   - Zero double-close / null-deref on single-winner atomic socket claims
//     (`not nullDerefObserved`).
//   - Weak-fair temporal liveness (`eventually(allDone)`).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_LateAdmitAfterStop`       : adding a client without checking `closed?`
//                                          under lock strands an active client after stop!
//   - `initBug_KillBeforeRemoveLeaksEntry`: killing thread-group before removing from
//                                          `server-state` leaks a stale tracked entry!
//   - `initBug_UnjoinedHelperOrphan`     : finishing reader without joining spawned
//                                          helper writer leaves an orphaned thread!
//   - `initBug_DoubleCloseNullDeref`     : non-atomic check-then-close-then-clear
//                                          allows concurrent close/accept to deref `#f`!

module repl_server_lifecycle {
  const N_CLIENTS: int
  const N_STOPPERS: int

  type State = {
    closedFlag: bool,
    sockSlotNonNull: bool,
    // Tracked client tgroups currently registered in server-state
    trackedClients: int,
    // Running client helper threads (reader/writer coprocesses)
    activeHelpers: int,
    // Clients (sum == N_CLIENTS):
    cPending: int,           // incoming connection attempting admission
    cAdmitted: int,          // registered & started with helper thread
    cExitingCleanup: int,    // running finally cleanup
    cDone: int,
    // Stoppers (sum == N_STOPPERS):
    sIdle: int,
    sSawSockUnlocked: int,   // buggy: checked sock != #f unlocked
    sDone: int,
    // Fault witnesses:
    lateAdmitObserved: bool,
    staleEntryObserved: bool,
    orphanHelperObserved: bool,
    nullDerefObserved: bool,
    // Fault-injection switches:
    cfgNoClosedCheck: bool,
    cfgKillBeforeRemove: bool,
    cfgNoJoinHelper: bool,
    cfgUnlockedSockClose: bool,
  }

  var s: State

  pure def mkState(noClosed: bool, killFirst: bool, noJoin: bool, uSock: bool): State = {
    closedFlag: false,
    sockSlotNonNull: true,
    trackedClients: 0,
    activeHelpers: 0,
    cPending: N_CLIENTS,
    cAdmitted: 0,
    cExitingCleanup: 0,
    cDone: 0,
    sIdle: N_STOPPERS,
    sSawSockUnlocked: 0,
    sDone: 0,
    lateAdmitObserved: false,
    staleEntryObserved: false,
    orphanHelperObserved: false,
    nullDerefObserved: false,
    cfgNoClosedCheck: noClosed,
    cfgKillBeforeRemove: killFirst,
    cfgNoJoinHelper: noJoin,
    cfgUnlockedSockClose: uSock,
  }

  action initFixed = all { s' = mkState(false, false, false, false) }
  action initBug_LateAdmitAfterStop = all { s' = mkState(true, false, false, false) }
  action initBug_KillBeforeRemoveLeaksEntry = all { s' = mkState(false, true, false, false) }
  action initBug_UnjoinedHelperOrphan = all { s' = mkState(false, false, true, false) }
  action initBug_DoubleCloseNullDeref = all { s' = mkState(false, false, false, true) }

  // 1. Client admission under server-state mutex
  action clientAdmit = all {
    s.cPending > 0,
    if (s.closedFlag and not(s.cfgNoClosedCheck)) {
      // Fixed: closed server atomically rejects late client and closes it immediately
      s' = { ...s,
        cPending: s.cPending - 1,
        cDone: s.cDone + 1,
      }
    } else if (s.closedFlag and s.cfgNoClosedCheck) {
      // Bug: admits client AFTER stop-repl-server! already drained clients
      s' = { ...s,
        cPending: s.cPending - 1,
        cAdmitted: s.cAdmitted + 1,
        trackedClients: s.trackedClients + 1,
        activeHelpers: s.activeHelpers + 1,
        lateAdmitObserved: true,
      }
    } else {
      s' = { ...s,
        cPending: s.cPending - 1,
        cAdmitted: s.cAdmitted + 1,
        trackedClients: s.trackedClients + 1,
        activeHelpers: s.activeHelpers + 1,
      }
    },
  }

  // 2. Active client finishes body and enters finally cleanup
  action clientBeginExit = all {
    s.cAdmitted > 0,
    s' = { ...s,
      cAdmitted: s.cAdmitted - 1,
      cExitingCleanup: s.cExitingCleanup + 1,
    },
  }

  // 3. Client completes finally cleanup (remove from server-state, join/kill helper)
  action clientFinishExit = all {
    s.cExitingCleanup > 0,
    if (s.cfgKillBeforeRemove) {
      // Bug: thread-group-kill! runs before remove; abort can skip removing entry
      s' = { ...s,
        cExitingCleanup: s.cExitingCleanup - 1,
        cDone: s.cDone + 1,
        activeHelpers: if (s.activeHelpers > 0) { s.activeHelpers - 1 } else { 0 },
        staleEntryObserved: s.staleEntryObserved or (s.trackedClients > 0),
      }
    } else if (s.cfgNoJoinHelper) {
      // Bug: reader exits without joining/stopping spawned writer helper
      s' = { ...s,
        cExitingCleanup: s.cExitingCleanup - 1,
        cDone: s.cDone + 1,
        trackedClients: if (s.trackedClients > 0) { s.trackedClients - 1 } else { 0 },
        orphanHelperObserved: s.orphanHelperObserved or (s.activeHelpers > 0),
      }
    } else {
      // Fixed: removes registry entry FIRST, then closes port and joins/kills helper
      s' = { ...s,
        cExitingCleanup: s.cExitingCleanup - 1,
        cDone: s.cDone + 1,
        trackedClients: if (s.trackedClients > 0) { s.trackedClients - 1 } else { 0 },
        activeHelpers: if (s.activeHelpers > 0) { s.activeHelpers - 1 } else { 0 },
      }
    },
  }

  // 4. Fixed stopper atomically claims sock slot, sets closedFlag, and stops all tracked clients
  action stopperStopFixed = all {
    not(s.cfgUnlockedSockClose),
    s.sIdle > 0,
    s' = { ...s,
      closedFlag: true,
      sockSlotNonNull: false,
      sIdle: s.sIdle - 1,
      sDone: s.sDone + 1,
      // Stopper kills all currently admitted clients & helpers and drains trackedClients
      cDone: s.cDone + s.cAdmitted + s.cExitingCleanup,
      cAdmitted: 0,
      cExitingCleanup: 0,
      trackedClients: 0,
      activeHelpers: 0,
    },
  }

  // 5. Buggy stopper checks sockSlotNonNull unlocked before closing/clearing
  action stopperCheckSockUnlocked = all {
    s.cfgUnlockedSockClose,
    s.sIdle > 0,
    if (s.sockSlotNonNull) {
      s' = { ...s,
        sIdle: s.sIdle - 1,
        sSawSockUnlocked: s.sSawSockUnlocked + 1,
      }
    } else {
      s' = { ...s,
        closedFlag: true,
        sIdle: s.sIdle - 1,
        sDone: s.sDone + 1,
      }
    },
  }

  action stopperCloseSockUnlocked = all {
    s.sSawSockUnlocked > 0,
    s' = { ...s,
      closedFlag: true,
      sSawSockUnlocked: s.sSawSockUnlocked - 1,
      sDone: s.sDone + 1,
      nullDerefObserved: s.nullDerefObserved or not(s.sockSlotNonNull),
      sockSlotNonNull: false,
      cDone: s.cDone + s.cAdmitted + s.cExitingCleanup,
      cAdmitted: 0,
      cExitingCleanup: 0,
      trackedClients: 0,
      activeHelpers: 0,
    },
  }

  val allDone = s.cDone == N_CLIENTS and s.sDone == N_STOPPERS

  action stutterDone = all {
    allDone,
    s' = s,
  }

  action step = any {
    clientAdmit,
    clientBeginExit,
    clientFinishExit,
    stopperStopFixed,
    stopperCheckSockUnlocked,
    stopperCloseSockUnlocked,
    stutterDone,
  }

  val conservation =
    s.cPending + s.cAdmitted + s.cExitingCleanup + s.cDone == N_CLIENTS and
    s.sIdle + s.sSawSockUnlocked + s.sDone == N_STOPPERS

  val safe = and {
    conservation,
    not(s.lateAdmitObserved),
    not(s.staleEntryObserved),
    not(s.orphanHelperObserved),
    not(s.nullDerefObserved),
    allDone implies (s.trackedClients == 0 and s.activeHelpers == 0 and s.cAdmitted == 0),
  }

  temporal progress =
    always(allDone or enabled(step))
      and weakFair(step, Set(s)).implies(eventually(allDone))
}
