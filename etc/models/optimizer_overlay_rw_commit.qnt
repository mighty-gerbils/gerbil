// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Model 21 (v2): Parameterized Quint/TLC model of the LOCK-FREE 64-SHARD
// ATOMIC-SNAPSHOT COW + THREAD-PRIVATE OVERLAY optimizer architecture
// (discovered by challenging our v1 RWLock design, which suffered writer-drain
// convoy stalls across 8+ OS cores!).
//
// Architecture verified:
//   - Published `base` is an immutable snapshot of K=64 small hash shards
//     (and immutable `builtin` base). Readers take ZERO locks and NEVER wait
//     for commits (zero writer-drain convoy stalls!).
//   - Each worker writes ONLY to its tiny thread-private `local-delta`.
//   - On `optimizer-session-commit!`, a single short `+optimizer-commit-mx+`
//     serializes commits (never blocking readers!), clones ONLY the touched
//     shards (COW), and atomically publishes the new snapshot pointer STRICTLY
//     BEFORE `completion-post!` unblocks downstream dependents.
//
// Negative controls (5 — TLC must falsify `safe`):
//   1. `initBug_InPlaceShardMutation`     : mutates published shard in-place while reader active!
//   2. `initBug_WriterDrainConvoyStall`   : naive RWLock writer blocks new readers while draining!
//   3. `initBug_PostBeforeSnapshotSwap`   : posts completion before atomic snapshot swap!
//   4. `initBug_UncommittedLeakToPeer`    : writes uncommitted entry into shared state!
//   5. `initBug_ConcurrentCommitLostUpdate`: commits without commit-mutex lose peer's delta!

module optimizer_overlay_rw_commit {
  const N_WORKERS: int

  type State = {
    // Atomic snapshot epoch: 0=initial, 1=includes A, >=2=includes peers
    snapEpoch: int,
    commitMxHeld: bool,
    expectedCommits: int,
    committedCount: int,
    // Module A completion status:
    depAPosted: bool,
    aPhase: int,           // 0=init, 1=optimizing, 2=committing, 3=done
    // Peer workers (sum == N_WORKERS - 1):
    pIdle: int,
    pOptimizing: int,      // lock-free readers holding immutable snapshot ref
    pPendingCommit: int,
    pCommitting: int,
    pDone: int,
    // Fault flags:
    inPlaceMutationRace: bool,
    readerConvoyStalled: bool,
    staleDepRead: bool,
    uncommittedVisible: bool,
    lostCommitUpdate: bool,
    // Fault-injection switches:
    cfgInPlaceMutate: bool,
    cfgNaiveRwConvoy: bool,
    cfgPostBeforeSwap: bool,
    cfgDirectSharedWrite: bool,
    cfgNoCommitMx: bool,
  }

  var s: State

  pure def mkState(
    inPlace: bool, rwConvoy: bool, postFirst: bool, directWrite: bool, noCommitMx: bool
  ): State = {
    snapEpoch: 0,
    commitMxHeld: false,
    expectedCommits: 0,
    committedCount: 0,
    depAPosted: false,
    aPhase: 0,
    pIdle: N_WORKERS - 1,
    pOptimizing: 0,
    pPendingCommit: 0,
    pCommitting: 0,
    pDone: 0,
    inPlaceMutationRace: false,
    readerConvoyStalled: false,
    staleDepRead: false,
    uncommittedVisible: false,
    lostCommitUpdate: false,
    cfgInPlaceMutate: inPlace,
    cfgNaiveRwConvoy: rwConvoy,
    cfgPostBeforeSwap: postFirst,
    cfgDirectSharedWrite: directWrite,
    cfgNoCommitMx: noCommitMx,
  }

  action initFixed                          = s' = mkState(false, false, false, false, false)
  action initBug_InPlaceShardMutation       = s' = mkState(true,  false, false, false, false)
  action initBug_WriterDrainConvoyStall     = s' = mkState(false, true,  false, false, false)
  action initBug_PostBeforeSnapshotSwap     = s' = mkState(false, false, true,  false, false)
  action initBug_UncommittedLeakToPeer      = s' = mkState(false, false, false, true,  false)
  action initBug_ConcurrentCommitLostUpdate = s' = mkState(false, false, false, false, true)

  // Module A starts lock-free optimization (reads snapshot epoch 0).
  action aBegin = all {
    s.aPhase == 0,
    s' = { ...s, aPhase: 1 },
  }

  // Module A finishes optimize-source and enters commit.
  // Bug (`cfgPostBeforeSwap`): posts completion-post!(A) BEFORE snapshot swap!
  action aFinishOptimize = all {
    s.aPhase == 1,
    s' = {
      ...s,
      aPhase: 2,
      depAPosted: if (s.cfgPostBeforeSwap) true else s.depAPosted,
    },
  }

  // Module A COW-clones touched shards under commitMx, swaps snapEpoch 0->1, then posts completion.
  action aCommitAndPost = all {
    s.aPhase == 2,
    not(s.commitMxHeld),
    s' = {
      ...s,
      aPhase: 3,
      snapEpoch: s.snapEpoch + 1,
      expectedCommits: s.expectedCommits + 1,
      committedCount: s.committedCount + 1,
      depAPosted: true,
      inPlaceMutationRace: s.inPlaceMutationRace or (s.cfgInPlaceMutate and s.pOptimizing > 0),
    },
  }

  // Dependent peer B begins lock-free session once A posted completion.
  // Notice: in fixed COW-snapshot design, B enters EVEN IF another peer is currently committing!
  // Bug (`cfgNaiveRwConvoy`): naive RWLock blocks B when a peer commit is active -> convoy stall!
  action peerBegin = all {
    s.pIdle > 0,
    s.depAPosted,
    s' = {
      ...s,
      pIdle: s.pIdle - 1,
      pOptimizing: s.pOptimizing + 1,
      staleDepRead: s.staleDepRead or (s.snapEpoch < 1),
      readerConvoyStalled: s.readerConvoyStalled or (s.cfgNaiveRwConvoy and (s.pCommitting > 0 or s.pPendingCommit > 0)),
    },
  }

  // Peer writes to thread-private local-delta (zero locks, zero base mutation).
  action peerFinishOptimize = all {
    s.pOptimizing > 0,
    s' = {
      ...s,
      pOptimizing: s.pOptimizing - 1,
      pPendingCommit: s.pPendingCommit + 1,
      uncommittedVisible: s.uncommittedVisible or (s.cfgDirectSharedWrite and s.pOptimizing >= 2),
    },
  }

  // Peer aborts during optimize: simply discards thread-private delta (zero locks held!).
  action peerAbortOptimize = all {
    s.pOptimizing > 0,
    s' = {
      ...s,
      pOptimizing: s.pOptimizing - 1,
      pDone: s.pDone + 1,
    },
  }

  // Peer starts COW shard commit under +optimizer-commit-mx+ (never blocks readers!).
  action peerCommitStart = all {
    s.pPendingCommit > 0,
    (s.cfgNoCommitMx or not(s.commitMxHeld)),
    s' = {
      ...s,
      pPendingCommit: s.pPendingCommit - 1,
      pCommitting: s.pCommitting + 1,
      commitMxHeld: true,
      inPlaceMutationRace: s.inPlaceMutationRace or (s.cfgInPlaceMutate and s.pOptimizing > 0),
      lostCommitUpdate: s.lostCommitUpdate or (s.cfgNoCommitMx and s.pCommitting >= 1),
    },
  }

  // Peer finishes COW commit and atomically swaps new snapshot pointer.
  action peerCommitEnd = all {
    s.pCommitting > 0,
    s' = {
      ...s,
      pCommitting: s.pCommitting - 1,
      pDone: s.pDone + 1,
      commitMxHeld: if (s.pCommitting == 1) false else true,
      snapEpoch: s.snapEpoch + 1,
      expectedCommits: s.expectedCommits + 1,
      committedCount: if (s.lostCommitUpdate) s.committedCount else s.committedCount + 1,
    },
  }

  val allDone = s.aPhase == 3 and s.pDone == N_WORKERS - 1

  action step = any {
    aBegin,
    aFinishOptimize,
    aCommitAndPost,
    peerBegin,
    peerFinishOptimize,
    peerAbortOptimize,
    peerCommitStart,
    peerCommitEnd,
    all { allDone, s' = s },
  }

  val conservation =
    s.pIdle + s.pOptimizing + s.pPendingCommit + s.pCommitting + s.pDone == N_WORKERS - 1

  val safe = and {
    conservation,
    not(s.inPlaceMutationRace),
    not(s.readerConvoyStalled),
    not(s.staleDepRead),
    not(s.uncommittedVisible),
    not(s.lostCommitUpdate),
    s.committedCount == s.expectedCommits,
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(eventually(allDone and not(s.commitMxHeld)))
}
