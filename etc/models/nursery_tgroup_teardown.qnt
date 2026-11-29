// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of Gerbil SMP structured nursery & parallel-for
// child thread-group teardown (`src/std/sync/nursery.ss`, `src/std/actor/nursery.ss`).
//
// Parameterized by `const N_PEERS: int` (zero hardcoded host core counts; instantiated
// across the 4-core CI floor, host `GERBIL_BUILD_CORES`, and 2x oversubscribed
// simulation by `etc/verify-smp-models.py`):
//   - 1 distinguished Probe scope tracking exact circular-deque neighbor counts
//     (`pLeftSibs`, `pRightSibs` in 0..N_PEERS) covering ALL 4 topologies relative to
//     Gambit's `#<thread-groups>` sentinel head:
//       * sole   : pLeftSibs == 0 and pRightSibs == 0
//       * head   : pLeftSibs == 0 and pRightSibs >  0
//       * tail   : pLeftSibs >  0 and pRightSibs == 0
//       * middle : pLeftSibs >  0 and pRightSibs >  0
//   - `N_PEERS` symmetric counter-abstracted Peer scopes concurrently attaching/detaching
//     under the same `parent.tgroups` spinlock (`parentLockOwner`).
//
// Positive model (`initFixed`): exhaustively checked by TLC for `safe` + weakFair `progress`.
// Negative controls (TLC must falsify `safe` with a concrete counterexample):
//   - `initBugA_SafeSentinel`  : safe-mode deq-remove crashes on sentinel neighbor & leaks parent lock.
//   - `initBugB_DoubleTeardown`: duplicated cleanup after detach causes re-entrant parent lock self-deadlock.
//   - `initBugC_LeakTgroup`    : skipping detach leaves dead child thread-groups permanently linked.
//   - `initBugD_OrphanOnAbort` : skipping thread-group-kill! on abort leaves orphaned live tasks.

module nursery_tgroup_teardown {
  const N_PEERS: int             // 1 distinguished Probe + N_PEERS Peers = N_PEERS + 1 concurrent scopes

  type State = {
    // 0 = unlocked, 1 = held by Probe, 2 = held by a Peer
    parentLockOwner: int,
    // Probe scope state:
    pPhase: str,                 // "init"|"creating"|"running"|"waiting"|"killing"|"detaching_locked"|"done"|"aborted"|"reenter_detach"|"crashed"|"deadlocked"
    pLinked: bool,
    pLeftSibs: int,              // linked peer tgroups ahead of Probe in parent.tgroups deque
    pRightSibs: int,             // linked peer tgroups behind Probe in parent.tgroups deque
    pDetachCount: int,
    pLiveChildren: int,
    pSpawned: bool,
    pCancelled: bool,
    pErrState: int,              // 0 = none, 1 = claiming, 2 = published
    // N_PEERS symmetric concurrent Peer scopes (sum == N_PEERS):
    peerInit: int,
    peerCreating: int,           // holding parentLockOwner == 2 to link child tgroup
    peerActive: int,             // linked in parent.tgroups, running/waiting
    peerDetaching: int,          // holding parentLockOwner == 2 to unlink child tgroup
    peerDone: int,
    // Fault-injection switches:
    cfgSafeMode: bool,
    cfgDoubleTeardown: bool,
    cfgSkipDetach: bool,
    cfgSkipKillOnAbort: bool,
  }

  var s: State

  pure def mkState(safeMode: bool, doubleTd: bool, skipDetach: bool, skipKillAbort: bool): State = {
    parentLockOwner: 0,
    pPhase: "init",
    pLinked: false,
    pLeftSibs: 0,
    pRightSibs: 0,
    pDetachCount: 0,
    pLiveChildren: 0,
    pSpawned: false,
    pCancelled: false,
    pErrState: 0,
    peerInit: N_PEERS,
    peerCreating: 0,
    peerActive: 0,
    peerDetaching: 0,
    peerDone: 0,
    cfgSafeMode: safeMode,
    cfgDoubleTeardown: doubleTd,
    cfgSkipDetach: skipDetach,
    cfgSkipKillOnAbort: skipKillAbort,
  }

  action initFixed               = s' = mkState(false, false, false, false)
  action initBugA_SafeSentinel   = s' = mkState(true,  false, false, false)
  action initBugB_DoubleTeardown = s' = mkState(true,  true,  false, false)
  action initBugC_LeakTgroup     = s' = mkState(false, false, true,  false)
  action initBugD_OrphanOnAbort  = s' = mkState(false, false, false, true)

  // --- Probe scope transitions ---

  action probeCreateLock = all {
    s.pPhase == "init",
    s.parentLockOwner == 0,
    s' = { ...s, parentLockOwner: 1, pPhase: "creating" },
  }

  action probeCreateUnlock = all {
    s.pPhase == "creating",
    s.parentLockOwner == 1,
    s' = {
      ...s,
      parentLockOwner: 0,
      pLinked: true,
      pLeftSibs: s.peerActive + s.peerDetaching,
      pRightSibs: 0,
      pPhase: "running",
    },
  }

  action probeSpawnChild = all {
    s.pPhase == "running",
    not(s.pSpawned),
    not(s.pCancelled),
    s' = { ...s, pSpawned: true, pLiveChildren: 1 },
  }

  action probeChildFinish = all {
    s.pPhase == "running" or s.pPhase == "waiting",
    s.pLiveChildren > 0,
    s' = { ...s, pLiveChildren: s.pLiveChildren - 1 },
  }

  action probeChildFault = all {
    s.pPhase == "running" or s.pPhase == "waiting",
    s.pLiveChildren > 0,
    s.pErrState == 0,
    s' = { ...s, pErrState: 2, pCancelled: true, pLiveChildren: s.pLiveChildren - 1 },
  }

  action probeEnterWait = all {
    s.pPhase == "running",
    s' = { ...s, pPhase: "waiting" },
  }

  action probeExternalAbort = all {
    s.pPhase == "running" or s.pPhase == "waiting",
    s' = { ...s, pPhase: "aborted", pCancelled: true },
  }

  action probeTeardownWait = all {
    s.pPhase == "waiting",
    s.pLiveChildren == 0 or s.pCancelled or s.pErrState == 2,
    s' = { ...s, pLiveChildren: 0, pPhase: "killing" },
  }

  action probeTeardownAbort = all {
    s.pPhase == "aborted",
    s' = {
      ...s,
      pLiveChildren: if (s.cfgSkipKillOnAbort) s.pLiveChildren else 0,
      pPhase: "killing",
    },
  }

  action probeDetachLock = all {
    s.pPhase == "killing",
    if (s.cfgSkipDetach)
      s' = { ...s, pPhase: "done" }
    else all {
      s.parentLockOwner == 0,
      s' = { ...s, parentLockOwner: 1, pPhase: "detaching_locked" },
    },
  }

  // Touches Gambit `#<thread-groups>` sentinel iff Probe is head (pLeftSibs == 0)
  // or tail (pRightSibs == 0) or sole child (both == 0).
  action probeDetachExecAndUnlock = all {
    s.pPhase == "detaching_locked",
    s.parentLockOwner == 1,
    if (not(s.pLinked))
      s' = { ...s, parentLockOwner: 0, pPhase: "done" }
    else if (s.cfgSafeMode and (s.pLeftSibs == 0 or s.pRightSibs == 0))
      s' = {
        ...s,
        parentLockOwner: 1,
        pPhase: if (s.cfgDoubleTeardown) "reenter_detach" else "crashed",
      }
    else
      s' = {
        ...s,
        parentLockOwner: 0,
        pLinked: false,
        pLeftSibs: 0,
        pRightSibs: 0,
        pDetachCount: s.pDetachCount + 1,
        pPhase: "done",
      },
  }

  action probeReenterDeadlock = all {
    s.pPhase == "reenter_detach",
    s.parentLockOwner == 1,
    s' = { ...s, pPhase: "deadlocked" },
  }

  // --- N_PEERS concurrent Peer scope transitions (contending on parentLockOwner & deque) ---

  action peerCreateLock = all {
    s.peerInit > 0,
    s.parentLockOwner == 0,
    s' = { ...s, parentLockOwner: 2, peerInit: s.peerInit - 1, peerCreating: s.peerCreating + 1 },
  }

  action peerCreateUnlock = all {
    s.peerCreating > 0,
    s.parentLockOwner == 2,
    s' = {
      ...s,
      parentLockOwner: 0,
      peerCreating: s.peerCreating - 1,
      peerActive: s.peerActive + 1,
      pRightSibs: if (s.pLinked) s.pRightSibs + 1 else s.pRightSibs,
    },
  }

  action peerDetachLock = all {
    s.peerActive > 0,
    s.parentLockOwner == 0,
    s' = { ...s, parentLockOwner: 2, peerActive: s.peerActive - 1, peerDetaching: s.peerDetaching + 1 },
  }

  // Peer detaches a sibling from either left or right of Probe (when Probe is linked).
  action peerDetachUnlockLeft = all {
    s.peerDetaching > 0,
    s.parentLockOwner == 2,
    s.pLinked,
    s.pLeftSibs > 0,
    s' = {
      ...s,
      parentLockOwner: 0,
      peerDetaching: s.peerDetaching - 1,
      peerDone: s.peerDone + 1,
      pLeftSibs: s.pLeftSibs - 1,
    },
  }

  action peerDetachUnlockRight = all {
    s.peerDetaching > 0,
    s.parentLockOwner == 2,
    s.pLinked,
    s.pRightSibs > 0,
    s' = {
      ...s,
      parentLockOwner: 0,
      peerDetaching: s.peerDetaching - 1,
      peerDone: s.peerDone + 1,
      pRightSibs: s.pRightSibs - 1,
    },
  }

  action peerDetachUnlockUnlinked = all {
    s.peerDetaching > 0,
    s.parentLockOwner == 2,
    not(s.pLinked),
    s' = {
      ...s,
      parentLockOwner: 0,
      peerDetaching: s.peerDetaching - 1,
      peerDone: s.peerDone + 1,
    },
  }

  val allDone = s.pPhase == "done" and s.peerDone == N_PEERS

  action step = any {
    probeCreateLock,
    probeCreateUnlock,
    probeSpawnChild,
    probeChildFinish,
    probeChildFault,
    probeEnterWait,
    probeExternalAbort,
    probeTeardownWait,
    probeTeardownAbort,
    probeDetachLock,
    probeDetachExecAndUnlock,
    probeReenterDeadlock,
    peerCreateLock,
    peerCreateUnlock,
    peerDetachLock,
    peerDetachUnlockLeft,
    peerDetachUnlockRight,
    peerDetachUnlockUnlinked,
    all {
      (s.pPhase == "done" or s.pPhase == "crashed" or s.pPhase == "deadlocked") and s.peerDone == N_PEERS,
      s' = s,
    },
  }

  val peerConservation =
    s.peerInit + s.peerCreating + s.peerActive + s.peerDetaching + s.peerDone == N_PEERS

  val dequeAccounting =
    s.pLinked implies (s.pLeftSibs + s.pRightSibs == s.peerActive + s.peerDetaching)

  val noSentinelCrash = s.pPhase != "crashed"
  val noSelfDeadlock = s.pPhase != "deadlocked" and s.pPhase != "reenter_detach"
  val noDoubleDetach = s.pDetachCount <= 1
  val noParentLockLeak = all {
    (s.parentLockOwner == 1) implies (s.pPhase == "creating" or s.pPhase == "detaching_locked"),
    (s.parentLockOwner == 2) implies (s.peerCreating > 0 or s.peerDetaching > 0),
  }
  val noOrphanedChildren = (s.pPhase == "done") implies (s.pLiveChildren == 0)
  val noTgroupLeak = (s.pPhase == "done") implies not(s.pLinked)
  val errorClaimSafe = (s.pPhase == "done") implies (s.pErrState != 1)

  val safe = all {
    peerConservation,
    dequeAccounting,
    noSentinelCrash,
    noSelfDeadlock,
    noDoubleDetach,
    noParentLockLeak,
    noOrphanedChildren,
    noTgroupLeak,
    errorClaimSafe,
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(
      eventually(allDone and s.parentLockOwner == 0 and not(s.pLinked))
    )
}
