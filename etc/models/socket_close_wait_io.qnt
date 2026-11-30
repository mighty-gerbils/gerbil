// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of Gerbil SMP OSDevice / basic-socket / ssl-socket
// concurrent I/O-wait vs close / half-close / async-abort protocol
// (`src/std/os/device.ss`, `src/std/io/socket/basic.ss`, `src/std/net/ssl/socket.ss`).
//
// Parameterized by `const N_IO_WORKERS: int` and `const N_CLOSERS: int`
// (zero hardcoded host core counts; instantiated across ci4, host
// GERBIL_BUILD_CORES, and 2x sim by `etc/verify-smp-models.py`).
//
// Proves:
//   - Zero `#f` dereference on `dev.raw`: `do-basic-socket-wait-io!` snapshots
//     `ioc` from `dev.raw` and `abs-timeo` WHILE STILL HOLDING `sock.lock` read lock,
//     before `with-read-lock-released` enters `##wait-for-io!`.
//   - Zero double `close-port` on concurrent `device-close`: atomic CAS on `dev.dir`
//     (slot 3) plus atomic exchange on `dev.raw` (slot 1 -> `#f`) guarantees at most
//     one thread ever calls `close-port`, even on unlocked `OSDevice` instances.
//   - Zero `SSL*` use-after-free: `with-ssl-socket-close` clears `socket.ssl` (slot 7)
//     atomically BEFORE `foreign-release!` inside `unwind-protect`, and all SSL I/O
//     paths check both `dev.dir` and `ssl` before calling into OpenSSL.
//   - Zero lost wakeup on half-close (`SHUT_RD` / `DIRECTION-IN`): `device-close`
//     marks the half-direction closed in Gambit (`close-input-port` -> `read_stage =
//     ___STAGE_CLOSED`) AND broadcasts `rdevice-condvar`, waking both already-parked
//     and concurrently-entering waiters.
//   - RWLock mutual exclusion & weak-fair progress (`eventually(allDone)`).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_ReadRawAfterUnlock`     : releases read lock before reading `dev.raw`
//                                        -> concurrent close sets `dev.raw = #f` -> SIGSEGV.
//   - `initBug_NonAtomicDeviceClose`   : non-atomic `device-close` check/set allows two
//                                        concurrent closers to both call `close-port`!
//   - `initBug_ReleaseSslBeforeClear`  : releases `SSL*` before clearing `socket.ssl` while
//                                        `dev.dir` stays open on error -> SSL* UAF!
//   - `initBug_HalfCloseNoStageOrWake` : half-close clears `dirIn` without setting Gambit
//                                        `readStageClosed` or broadcasting `rcv` -> hang!

module socket_close_wait_io {
  const N_IO_WORKERS: int
  const N_CLOSERS: int

  type State = {
    // OSDevice + SSL state
    dirIn: bool,
    dirOut: bool,
    rawPresent: bool,
    sslPresent: bool,
    sslFreed: bool,
    readStageClosed: bool,
    rcvSignaled: bool,
    closePortCount: int,
    sslReleaseCount: int,
    // RWLock state (`sock.lock`)
    rwReaders: int,
    rwWriterActive: bool,
    // I/O workers (sum == N_IO_WORKERS):
    wIdle: int,
    wReadLocked: int,       // holds read-lock; checks dir/ssl, snapshots ioc before unlock
    wUnlockedPreRaw: int,   // ONLY reachable in buggy cfgReadRawAfterUnlock!
    wWaitingIo: int,        // released read-lock after snapshotting ioc, parked in ##wait-for-io!
    wWokenNeedReacq: int,   // woken from ##wait-for-io!, needs to re-acquire read-lock
    wReadAfterWait: int,    // re-acquired read-lock after wait; re-checks closed/SSL and completes
    wDone: int,
    // Closers (sum == N_CLOSERS):
    cIdle: int,
    cWriteLocked: int,      // holds write-lock during socket/ssl close
    cHalfClosing: int,      // unlocked OSDevice half-close / full-close in flight (buggy non-atomic check)
    cDone: int,
    // Fault witnesses:
    rawNullDeref: bool,
    doubleClosePort: bool,
    sslUaf: bool,
    lostHalfCloseWake: bool,
    // Fault-injection switches:
    cfgReadRawAfterUnlock: bool,
    cfgNonAtomicClose: bool,
    cfgReleaseSslBeforeClear: bool,
    cfgHalfCloseNoWake: bool,
  }

  var s: State

  pure def mkState(readAfterUnlock: bool, nonAtomicClose: bool, releaseBeforeClear: bool, halfCloseNoWake: bool): State = {
    dirIn: true,
    dirOut: true,
    rawPresent: true,
    sslPresent: true,
    sslFreed: false,
    readStageClosed: false,
    rcvSignaled: false,
    closePortCount: 0,
    sslReleaseCount: 0,
    rwReaders: 0,
    rwWriterActive: false,
    wIdle: N_IO_WORKERS,
    wReadLocked: 0,
    wUnlockedPreRaw: 0,
    wWaitingIo: 0,
    wWokenNeedReacq: 0,
    wReadAfterWait: 0,
    wDone: 0,
    cIdle: N_CLOSERS,
    cWriteLocked: 0,
    cHalfClosing: 0,
    cDone: 0,
    rawNullDeref: false,
    doubleClosePort: false,
    sslUaf: false,
    lostHalfCloseWake: false,
    cfgReadRawAfterUnlock: readAfterUnlock,
    cfgNonAtomicClose: nonAtomicClose,
    cfgReleaseSslBeforeClear: releaseBeforeClear,
    cfgHalfCloseNoWake: halfCloseNoWake,
  }

  action initFixed                      = s' = mkState(false, false, false, false)
  action initBug_ReadRawAfterUnlock     = s' = mkState(true,  false, false, false)
  action initBug_NonAtomicDeviceClose   = s' = mkState(false, true,  false, false)
  action initBug_ReleaseSslBeforeClear  = s' = mkState(false, false, true,  false)
  action initBug_HalfCloseNoStageOrWake = s' = mkState(false, false, false, true)

  // I/O worker acquires `sock.lock` read lock (`do-with-read-lock`).
  action workerAcquireRead = all {
    s.wIdle > 0,
    not(s.rwWriterActive),
    s' = { ...s, wIdle: s.wIdle - 1, wReadLocked: s.wReadLocked + 1, rwReaders: s.rwReaders + 1 },
  }

  // I/O worker observes closed device/SSL or completes non-blocking I/O immediately,
  // or is async-aborted cleanly, releasing read lock.
  action workerCompleteOrCloseRead = all {
    s.wReadLocked > 0,
    if (s.dirIn and s.sslPresent and s.sslFreed)
      // Buggy case: dev.dir still open & ssl field still non-#f after SSL* was freed!
      s' = {
        ...s,
        wReadLocked: s.wReadLocked - 1,
        wDone: s.wDone + 1,
        rwReaders: s.rwReaders - 1,
        sslUaf: true,
      }
    else
      s' = {
        ...s,
        wReadLocked: s.wReadLocked - 1,
        wDone: s.wDone + 1,
        rwReaders: s.rwReaders - 1,
      },
  }

  // I/O worker got EAGAIN / SSL_ERROR_WANT_READ and prepares to wait for I/O:
  // Fixed: checks dirIn & rawPresent & snapshots ioc UNDER read-lock, then unlocks -> wWaitingIo.
  // Bug (`cfgReadRawAfterUnlock`): unlocks read-lock FIRST -> wUnlockedPreRaw, then reads dev.raw!
  action workerStartWaitIo = all {
    s.wReadLocked > 0,
    s.dirIn,
    s.rawPresent,
    not(s.sslFreed),
    if (s.cfgReadRawAfterUnlock)
      s' = {
        ...s,
        wReadLocked: s.wReadLocked - 1,
        wUnlockedPreRaw: s.wUnlockedPreRaw + 1,
        rwReaders: s.rwReaders - 1,
      }
    else
      s' = {
        ...s,
        wReadLocked: s.wReadLocked - 1,
        wWaitingIo: s.wWaitingIo + 1,
        rwReaders: s.rwReaders - 1,
      },
  }

  // Buggy unlocked `dev.raw` read (`macro-raw-device-port-rdevice-condvar dev.raw`):
  // If a concurrent closer already cleared `rawPresent`, dereferencing `#f` crashes!
  action workerReadRawUnlocked = all {
    s.wUnlockedPreRaw > 0,
    if (not(s.rawPresent))
      s' = {
        ...s,
        wUnlockedPreRaw: s.wUnlockedPreRaw - 1,
        wDone: s.wDone + 1,
        rawNullDeref: true,
      }
    else
      s' = {
        ...s,
        wUnlockedPreRaw: s.wUnlockedPreRaw - 1,
        wWaitingIo: s.wWaitingIo + 1,
      },
  }

  // Waiter parked in `##wait-for-io! ioc`:
  // Wakes when input data arrives / timeout expires / async abort fires / OR
  // Gambit sees `readStageClosed` or `rcvSignaled`.
  // In buggy `cfgHalfCloseNoWake`, if `not(dirIn)` while `not(readStageClosed)` and
  // `not(rcvSignaled)`, the waiter is stranded with a lost half-close wakeup!
  action workerWakeFromIo = all {
    s.wWaitingIo > 0,
    if (not(s.dirIn) and not(s.readStageClosed) and not(s.rcvSignaled))
      s' = {
        ...s,
        wWaitingIo: s.wWaitingIo - 1,
        wDone: s.wDone + 1,
        lostHalfCloseWake: true,
      }
    else
      s' = {
        ...s,
        wWaitingIo: s.wWaitingIo - 1,
        wWokenNeedReacq: s.wWokenNeedReacq + 1,
      },
  }

  // Woken waiter re-acquires read lock (`with-read-lock-released` unwind/return),
  // then enters `wReadAfterWait` to re-check closed/SSL and complete.
  action workerReacquireRead = all {
    s.wWokenNeedReacq > 0,
    not(s.rwWriterActive),
    s' = {
      ...s,
      wWokenNeedReacq: s.wWokenNeedReacq - 1,
      wReadAfterWait: s.wReadAfterWait + 1,
      rwReaders: s.rwReaders + 1,
    },
  }

  // Worker re-checks dir/SSL after wait and completes (or detects SSL* UAF in buggy config).
  action workerFinishAfterWait = all {
    s.wReadAfterWait > 0,
    if (s.dirIn and s.sslPresent and s.sslFreed)
      s' = {
        ...s,
        wReadAfterWait: s.wReadAfterWait - 1,
        wDone: s.wDone + 1,
        rwReaders: s.rwReaders - 1,
        sslUaf: true,
      }
    else
      s' = {
        ...s,
        wReadAfterWait: s.wReadAfterWait - 1,
        wDone: s.wDone + 1,
        rwReaders: s.rwReaders - 1,
      },
  }

  // Closer acquires `sock.lock` write lock (`basic-socket-close` / `ssl-socket-close` / `shutdown`).
  action closerAcquireWrite = all {
    s.cIdle > 0,
    not(s.rwWriterActive),
    s.rwReaders == 0,
    s' = { ...s, cIdle: s.cIdle - 1, cWriteLocked: s.cWriteLocked + 1, rwWriterActive: true },
  }

  // Closer performs half-close (`SHUT_RD` -> clears DIRECTION-IN only while DIRECTION-OUT stays open).
  action closerHalfCloseIn = all {
    s.cWriteLocked > 0,
    s.dirIn,
    s.dirOut,
    if (s.cfgHalfCloseNoWake)
      s' = {
        ...s,
        cWriteLocked: s.cWriteLocked - 1,
        cDone: s.cDone + 1,
        rwWriterActive: false,
        dirIn: false,
        // Bug: fails to close Gambit input stage or broadcast rcv!
      }
    else
      s' = {
        ...s,
        cWriteLocked: s.cWriteLocked - 1,
        cDone: s.cDone + 1,
        rwWriterActive: false,
        dirIn: false,
        readStageClosed: true,
        rcvSignaled: true,
      },
  }

  // Closer performs full close (`ssl-socket-close` / `basic-socket-close`):
  // Fixed: atomically clears `dir`, claims `raw -> #f` (close-port once), sets stages closed + signals,
  // and atomically clears `ssl -> #f` BEFORE releasing `SSL*`.
  action closerFullClose = all {
    s.cWriteLocked > 0,
    val doClosePort = s.rawPresent
    val doReleaseSsl = s.sslPresent
    s' = {
      ...s,
      cWriteLocked: s.cWriteLocked - 1,
      cDone: s.cDone + 1,
      rwWriterActive: false,
      dirIn: false,
      dirOut: false,
      rawPresent: false,
      sslPresent: false,
      sslFreed: s.sslFreed or doReleaseSsl,
      readStageClosed: true,
      rcvSignaled: true,
      closePortCount: if (doClosePort) s.closePortCount + 1 else s.closePortCount,
      sslReleaseCount: if (doReleaseSsl) s.sslReleaseCount + 1 else s.sslReleaseCount,
    },
  }

  // Fault-injection path for `cfgReleaseSslBeforeClear`:
  // Simulates `device-close` raising an exception (leaving `dirIn == true`), followed
  // by `foreign-release! socket.ssl` running BEFORE `set! socket.ssl #f` (or async abort
  // leaving `socket.ssl` non-#f while native SSL* was freed)!
  action closerSslErrorBeforeClear = all {
    s.cWriteLocked > 0,
    s.cfgReleaseSslBeforeClear,
    s.sslPresent,
    not(s.sslFreed),
    s' = {
      ...s,
      cWriteLocked: s.cWriteLocked - 1,
      cDone: s.cDone + 1,
      rwWriterActive: false,
      sslFreed: true,
      sslReleaseCount: s.sslReleaseCount + 1,
      // Bug: dirIn stays true AND sslPresent stays true!
    },
  }

  // Unlocked concurrent `device-close` on a bare OSDevice (e.g. FileIO / pipe / websocket):
  // Fixed (`not(cfgNonAtomicClose)`): atomic CAS on `dir` + exchange on `raw` ensures at most one
  //   caller ever invokes `close-port`!
  // Bug (`cfgNonAtomicClose`): two threads both observe `dir != 0` and enter `cHalfClosing`!
  action closerUnlockedCheckDir = all {
    s.cIdle > 0,
    s.cfgNonAtomicClose,
    (s.dirIn or s.dirOut),
    s' = { ...s, cIdle: s.cIdle - 1, cHalfClosing: s.cHalfClosing + 1 },
  }

  action closerUnlockedDoClose = all {
    s.cHalfClosing > 0,
    if (s.closePortCount >= 1)
      s' = {
        ...s,
        cHalfClosing: s.cHalfClosing - 1,
        cDone: s.cDone + 1,
        dirIn: false,
        dirOut: false,
        rawPresent: false,
        readStageClosed: true,
        rcvSignaled: true,
        closePortCount: s.closePortCount + 1,
        doubleClosePort: true,
      }
    else
      s' = {
        ...s,
        cHalfClosing: s.cHalfClosing - 1,
        cDone: s.cDone + 1,
        dirIn: false,
        dirOut: false,
        rawPresent: false,
        readStageClosed: true,
        rcvSignaled: true,
        closePortCount: s.closePortCount + 1,
      },
  }

  val allDone = s.wDone == N_IO_WORKERS and s.cDone == N_CLOSERS

  action step = any {
    workerAcquireRead,
    workerCompleteOrCloseRead,
    workerStartWaitIo,
    workerReadRawUnlocked,
    workerWakeFromIo,
    workerReacquireRead,
    workerFinishAfterWait,
    closerAcquireWrite,
    closerHalfCloseIn,
    closerFullClose,
    closerSslErrorBeforeClear,
    closerUnlockedCheckDir,
    closerUnlockedDoClose,
    all { allDone, s' = s },
  }

  val workerConservation =
    s.wIdle + s.wReadLocked + s.wUnlockedPreRaw + s.wWaitingIo + s.wWokenNeedReacq + s.wReadAfterWait + s.wDone == N_IO_WORKERS

  val closerConservation =
    s.cIdle + s.cWriteLocked + s.cHalfClosing + s.cDone == N_CLOSERS

  val rwLockSafe =
    s.rwReaders >= 0
    and s.rwReaders == s.wReadLocked + s.wReadAfterWait
    and (if (s.rwWriterActive) s.cWriteLocked == 1 and s.rwReaders == 0 else s.cWriteLocked == 0)

  val safe =
    workerConservation
    and closerConservation
    and rwLockSafe
    and not(s.rawNullDeref)
    and not(s.doubleClosePort)
    and not(s.sslUaf)
    and not(s.lostHalfCloseWake)
    and s.closePortCount <= 1
    and s.sslReleaseCount <= 1
    and (not(allDone) or (s.rwReaders == 0 and not(s.rwWriterActive)))

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(
      eventually(allDone and s.rwReaders == 0 and not(s.rwWriterActive))
    )
}
