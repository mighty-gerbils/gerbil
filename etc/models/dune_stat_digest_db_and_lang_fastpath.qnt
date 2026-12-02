// Parameterized Quint formal model (Model 31):
// Red-Team vs Blue-Team verification of OCaml Dune-inspired SMP incremental upgrades:
//   Part A (Dune Persistent Stat-Keyed Digest & Dep DB in `gxtest`):
//     - Persists `(size, mtime, inode) -> (sha256, deps)` across invocations in
//       `<cache-dir>/digest-db.v1` via atomic `tmp.<pid>` + `rename`.
//     - Enforces Dune's mtime race-window guard: never trusts OR persists a
//       stat-cache entry whose `mtime` is within the current second (`now - mtime < 1`),
//       guaranteeing zero false hits even on rapid same-second same-size overwrites.
//     - For older unchanged files (`now - mtime >= 1`), `(size, mtime, inode)` match
//       returns the cached digest/deps with zero file opens or SHA-256 reads.
//   Part B (`#lang` Reader Fast-Path & Zero-Thread 0-Edit Fast-Path in `std/make.ss`):
//     - `#lang <reader-mod>` fast-path checks source, recorded includes, `<reader-mod>.ssi`,
//       and all post-expansion `.ssi` dependencies.
//     - When `parallel-map` proves EVERY spec satisfies full fast-path (local + includes +
//       external deps + `#lang` reader), `make-build` completes in O(N/P) without spawning
//       per-module coordinator threads; if ANY spec fails fast-path, it enters the full
//       nested `:std/sync/nursery` DAG coordinator/worker build.
//
// Red-Team negative controls (all 6 must be caught by TLC):
//   1. initBug_NoMtimeRaceWindowGuard          (same-second same-size edit -> false hit)
//   2. initBug_IgnoreSizeOrInodeInStatKey      (size/inode change with preserved mtime -> false hit)
//   3. initBug_NonAtomicDbWrite                (in-place DB write -> torn peer read)
//   4. initBug_LangFastpathIgnoresReader       (edited #lang reader -> skips rebuild)
//   5. initBug_ZeroThreadFastpathSkipsDepNewer (upstream external dep newer -> skips rebuild)
//   6. initBug_PersistUnstableRecentEntry      (saves unstable t=now entry, later overwritten at t=now)

module dune_stat_digest_db_and_lang_fastpath {
  type State = {
    // Part A: File F at time `now`
    //   scenario 1: same-second same-size edit ("v1" -> "v2" at t=10, now=10)
    //   scenario 2: older file edited preserving mtime (tar/cp -p: size 10 -> 12 at t=5, now=20)
    //   scenario 3: older unchanged file (t=5, now=20)
    //   scenario 4: write at t=10, DB saved at t=10, then overwritten at t=10 -> read at t=20
    scenario: int,
    now: int,
    fileContent: int,      // true content version (1 or 2)
    fileMtime: int,
    fileSize: int,
    fileInode: int,

    // Persisted DB state: 0=empty, 1=writing_torn, 2=valid
    dbState: int,
    dbHasEntry: bool,
    dbMtime: int,
    dbSize: int,
    dbInode: int,
    dbDigest: int,

    // Reader result in Part A
    aChecked: bool,
    aGotDigest: int,
    aTornRead: bool,

    // Part B: #lang module M with reader R and external dep D
    //   bScenario 1: R edited (rVer=2 > mOutVer=1)
    //   bScenario 2: external dep D edited (dVer=2 > mOutVer=1)
    //   bScenario 3: all fresh (rVer=1, dVer=1, mOutVer=1)
    bScenario: int,
    mOutVer: int,
    rVer: int,
    dVer: int,
    bChecked: bool,
    bRebuilt: bool,

    // Red-Team fault switches
    bugNoRaceGuard: bool,
    bugIgnoreSizeInode: bool,
    bugNonAtomicDb: bool,
    bugLangIgnoreReader: bool,
    bugZeroThreadSkipDep: bool,
    bugPersistRecent: bool,

    // Violation flags
    falseDigestSeen: bool,
    tornDbSeen: bool,
    missedRebuildSeen: bool
  }

  var s: State

  pure def mkState(
    scenA: int,
    scenB: int,
    bNoRace: bool,
    bIgnSz: bool,
    bNonAtom: bool,
    bIgnRdr: bool,
    bSkipDep: bool,
    bPersRec: bool
  ): State = {
    scenario: scenA,
    now: if (scenA == 1 or scenA == 4) 10 else 20,
    fileContent: if (scenA == 1 or scenA == 2) 2 else 1,
    fileMtime: if (scenA == 1 or scenA == 4) 10 else 5,
    fileSize: if (scenA == 2) 12 else 10,
    fileInode: 100,
    dbState: if (scenA == 4) 0 else 2,
    dbHasEntry: (scenA != 4),
    dbMtime: if (scenA == 1) 10 else 5,
    dbSize: 10,
    dbInode: 100,
    dbDigest: 1,
    aChecked: false,
    aGotDigest: 0,
    aTornRead: false,
    bScenario: scenB,
    mOutVer: 1,
    rVer: if (scenB == 1) 2 else 1,
    dVer: if (scenB == 2) 2 else 1,
    bChecked: false,
    bRebuilt: false,
    bugNoRaceGuard: bNoRace,
    bugIgnoreSizeInode: bIgnSz,
    bugNonAtomicDb: bNonAtom,
    bugLangIgnoreReader: bIgnRdr,
    bugZeroThreadSkipDep: bSkipDep,
    bugPersistRecent: bPersRec,
    falseDigestSeen: false,
    tornDbSeen: false,
    missedRebuildSeen: false
  }

  action init = {
    nondet sA = Set(1, 2, 3, 4).oneOf()
    nondet sB = Set(1, 2, 3).oneOf()
    s' = mkState(sA, sB, false, false, false, false, false, false)
  }
  action initFixed = init

  action initBug_NoMtimeRaceWindowGuard = { s' = mkState(1, 3, true, false, false, false, false, false) }
  action initBug_IgnoreSizeOrInodeInStatKey = { s' = mkState(2, 3, false, true, false, false, false, false) }
  action initBug_NonAtomicDbWrite = { s' = mkState(3, 3, false, false, true, false, false, false) }
  action initBug_LangFastpathIgnoresReader = { s' = mkState(3, 1, false, false, false, true, false, false) }
  action initBug_ZeroThreadFastpathSkipsDepNewer = { s' = mkState(3, 2, false, false, false, false, true, false) }
  action initBug_PersistUnstableRecentEntry = { s' = mkState(4, 3, false, false, false, false, false, true) }

  // Scenario 4 step 1: persist DB at t=10, then file is overwritten at t=10 with same size, then clock advances to t=20
  action saveDbThenOverwriteSameSecond: bool = all {
    s.scenario == 4,
    s.dbState == 0,
    // Under Dune race-window guard, entries with mtime >= now (not strictly older than now - 1)
    // MUST NOT be persisted into digest-db.v1!
    val shouldPersist = if (s.bugPersistRecent) true else (s.now - s.fileMtime >= 1)
    s' = {
      ...s,
      dbState: 2,
      dbHasEntry: shouldPersist,
      dbMtime: if (shouldPersist) s.fileMtime else 0,
      dbSize: if (shouldPersist) s.fileSize else 0,
      dbInode: if (shouldPersist) s.fileInode else 0,
      dbDigest: if (shouldPersist) 1 else 0,
      // Overwrite file within the exact same second (t=10), same size, new content=2, then advance clock to 20!
      fileContent: 2,
      now: 20
    }
  }

  // Concurrent DB write (models atomic tmp+rename vs non-atomic in-place truncation)
  action startConcurrentDbWrite: bool = all {
    s.dbState == 2,
    not(s.aChecked),
    if (s.bugNonAtomicDb)
      s' = { ...s, dbState: 1 }
    else
      // Atomic rename transitions directly 2 -> 2 (never exposes torn state 1)
      s' = { ...s, dbState: 2 }
  }

  // Reader checks digest-db.v1 for File F
  action lookupDigestDb: bool = all {
    not(s.aChecked),
    s.dbState != 0,
    if (s.dbState == 1)
      s' = { ...s, aChecked: true, aTornRead: true, tornDbSeen: true }
    else
      val mtimeMatch = s.dbHasEntry and (s.fileMtime == s.dbMtime)
      val sizeInodeMatch =
        if (s.bugIgnoreSizeInode) true
        else (s.fileSize == s.dbSize and s.fileInode == s.dbInode)
      val outsideRaceWindow =
        if (s.bugNoRaceGuard) true
        else (s.now - s.fileMtime >= 1)
      val statHit = mtimeMatch and sizeInodeMatch and outsideRaceWindow
      val got = if (statHit) s.dbDigest else s.fileContent
      val falseHit = (got != s.fileContent)
      s' = {
        ...s,
        aChecked: true,
        aGotDigest: got,
        falseDigestSeen: s.falseDigestSeen or falseHit
      }
  }

  // Part B: std/make fast-path check for #lang module M
  action checkMakeFastpath: bool = all {
    not(s.bChecked),
    val readerFresh = if (s.bugLangIgnoreReader) true else (s.rVer <= s.mOutVer)
    val depFresh = if (s.bugZeroThreadSkipDep) true else (s.dVer <= s.mOutVer)
    val fastOk = readerFresh and depFresh
    val needRebuild = (s.rVer > s.mOutVer) or (s.dVer > s.mOutVer)
    val missed = fastOk and needRebuild
    s' = {
      ...s,
      bChecked: true,
      bRebuilt: not(fastOk),
      missedRebuildSeen: s.missedRebuildSeen or missed
    }
  }

  action stutter: bool = all {
    s.aChecked,
    s.bChecked,
    s' = s
  }

  action step = any {
    saveDbThenOverwriteSameSecond,
    startConcurrentDbWrite,
    lookupDigestDb,
    checkMakeFastpath,
    stutter
  }

  // === Formal Safety Invariants ===
  val inv_NoSameSecondSameSizeFalseHit: bool = not(s.falseDigestSeen)
  val inv_NoTornDbRead: bool = not(s.tornDbSeen)
  val inv_LangAndDepFastpathSound: bool = not(s.missedRebuildSeen)

  val safe: bool = all {
    inv_NoSameSecondSameSizeFalseHit,
    inv_NoTornDbRead,
    inv_LangAndDepFastpathSound
  }
}
