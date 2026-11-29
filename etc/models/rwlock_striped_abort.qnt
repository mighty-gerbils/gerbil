// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of Gerbil SMP striped RWLock (`src/std/sync/rwlock.ss`).
//
// Parameterized by `const N_READERS: int` and `const N_WRITERS: int` (zero hardcoded
// host core counts; instantiated across ci4, host GERBIL_BUILD_CORES, and 2x sim
// by `etc/verify-smp-models.py`).
//
// Proves:
//   - Mutual exclusion: an active writer never overlaps with any holding reader or second writer.
//   - Dekker SeqCst read-lock fast-path safety (rollback when write-state != 0).
//   - Writer-priority handoff without reader sneak-in (set active bit BEFORE clearing waiting bit).
//   - Writer-abort wakeup forwarding: asynchronously aborting a woken writer when other writers
//     remain queued forwards the wcv signal instead of stranding writers and readers permanently.
//   - Weak-fair temporal progress (zero deadlock / livelock).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_WriterAbortNoForward`   : aborted woken writer fails to forward wcv signal.
//   - `initBug_SkipDekkerRollback`     : fast reader skips write-state check/rollback.
//   - `initBug_ClearWaitingBeforeActive`: handoff clears bit 1 before setting bit 0.
//   - `initBug_AnonMxHandoffLeak`      : async abort during contended anonymous-mx handoff leaks mx.
//   - `initBug_ClearHeldBoxBeforeUnlock`: clearing held-box before contended mx lock leaks writerHeld.
//   - `initBug_InverseUnlockBeforeHandler`: inverse `do-with-rwlock` unlocks before handler -> double-unlock stripe drift.

module rwlock_striped_abort {
  const N_READERS: int
  const N_WRITERS: int

  type State = {
    writeActiveBit: bool,     // cells[0] bit 0
    writeWaitingBit: bool,    // cells[0] bit 1
    writerHeld: bool,         // rw.writer != #f
    // Readers (sum == N_READERS):
    rIdle: int,
    rSpeculated: int,         // passed relaxed cells[0]==0 pre-check, stripe NOT yet incremented
    rFastChecking: int,       // SeqCst fetch-add(+1) done, about to run SeqCst cells[0]==0 check
    rHolding: int,            // inside read critical section
    rRelinquished: int,       // temporarily released read lock inside `with-read-lock-released` (socket I/O wait)
    rParked: int,             // sleeping on rw.rcv
    rDone: int,
    rInverseUsed: int,        // bounded to 1 inverse release-reacquire cycle for finite TLC progress
    // Writers (sum == N_WRITERS):
    wIdle: int,
    wParked: int,             // sleeping on rw.wcv (counted in writersWaiting)
    wWoken: int,              // signaled on rw.wcv, about to re-enter loop (still in writersWaiting)
    wHolding: int,            // inside write critical section (0 or 1)
    wDone: int,
    // Waiter queues & pending wakeups:
    writersWaiting: int,
    readersWaiting: int,
    wSignals: int,            // pending single-writer wcv signals
    rWakePending: bool,       // broadcast pending for rParked
    // Liveness / internal-mutex / inverse-scope fault witnesses:
    strandedWriter: bool,
    mxLeaked: bool,           // internal rw.mx permanently stuck `not-owned` after handoff abort
    stripeDrift: bool,        // inverse read-release double-unlock drove reader stripe negative
    // Fault-injection switches:
    cfgWriterAbortNoForward: bool,
    cfgSkipDekkerRollback: bool,
    cfgClearWaitBeforeActive: bool,
    cfgAnonMxHandoffLeak: bool,
    cfgClearHeldBoxBeforeUnlock: bool,
    cfgInverseUnlockBeforeHandler: bool,
  }

  var s: State

  pure def mkState(
    noFwd: bool,
    skipDekker: bool,
    badHandoff: bool,
    anonMxLeak: bool,
    earlyClearHeld: bool,
    badInverse: bool
  ): State = {
    writeActiveBit: false,
    writeWaitingBit: false,
    writerHeld: false,
    rIdle: N_READERS,
    rSpeculated: 0,
    rFastChecking: 0,
    rHolding: 0,
    rRelinquished: 0,
    rParked: 0,
    rDone: 0,
    rInverseUsed: 0,
    wIdle: N_WRITERS,
    wParked: 0,
    wWoken: 0,
    wHolding: 0,
    wDone: 0,
    writersWaiting: 0,
    readersWaiting: 0,
    wSignals: 0,
    rWakePending: false,
    strandedWriter: false,
    mxLeaked: false,
    stripeDrift: false,
    cfgWriterAbortNoForward: noFwd,
    cfgSkipDekkerRollback: skipDekker,
    cfgClearWaitBeforeActive: badHandoff,
    cfgAnonMxHandoffLeak: anonMxLeak,
    cfgClearHeldBoxBeforeUnlock: earlyClearHeld,
    cfgInverseUnlockBeforeHandler: badInverse,
  }

  action initFixed                             = s' = mkState(false, false, false, false, false, false)
  action initBug_WriterAbortNoForward          = s' = mkState(true,  false, false, false, false, false)
  action initBug_SkipDekkerRollback            = s' = mkState(false, true,  false, false, false, false)
  action initBug_ClearWaitingBeforeActive      = s' = mkState(false, false, true,  false, false, false)
  action initBug_AnonMxHandoffLeak             = s' = mkState(false, false, false, true,  false, false)
  action initBug_ClearHeldBoxBeforeUnlock      = s' = mkState(false, false, false, false, true,  false)
  action initBug_InverseUnlockBeforeHandler    = s' = mkState(false, false, false, false, false, true)

  pure def activeStripes(st: State): int = st.rFastChecking + st.rHolding

  // --- Reader transitions ---

  // Fast-path reader passes relaxed cells[0] == 0 pre-check (before stripe increment).
  // A concurrent writer can acquire or publish writeWaitingBit before readerFastIncStripe runs.
  action readerFastSpeculate = all {
    s.rIdle > 0,
    not(s.writeActiveBit),
    not(s.writeWaitingBit),
    s' = { ...s, rIdle: s.rIdle - 1, rSpeculated: s.rSpeculated + 1 },
  }

  // Fast-path reader executes SeqCst fetch-add(+1) on its stripe.
  action readerFastIncStripe = all {
    s.rSpeculated > 0,
    s' = { ...s, rSpeculated: s.rSpeculated - 1, rFastChecking: s.rFastChecking + 1 },
  }

  // Fast-path reader finishes SeqCst Dekker check of cells[0].
  action readerFastFinish = all {
    s.rFastChecking > 0,
    if (s.cfgSkipDekkerRollback or (not(s.writeActiveBit) and not(s.writeWaitingBit)))
      s' = { ...s, rFastChecking: s.rFastChecking - 1, rHolding: s.rHolding + 1 }
    else
      // Writer appeared concurrently: roll back stripe, wake writer if stripes hit 0,
      // and transition to slow-path parking (mirrors %rwlock-maybe-wake-writer! + slow path).
      s' = {
        ...s,
        rFastChecking: s.rFastChecking - 1,
        rParked: s.rParked + 1,
        readersWaiting: s.readersWaiting + 1,
        wSignals: if (activeStripes(s) - 1 == 0 and s.writersWaiting > 0 and s.wSignals < s.wParked)
                    s.wSignals + 1 else s.wSignals,
      },
  }

  // Slow-path reader parks on rw.rcv when write-state != 0.
  action readerSlowPark = all {
    s.rIdle > 0,
    s.writeActiveBit or s.writeWaitingBit,
    s' = {
      ...s,
      rIdle: s.rIdle - 1,
      rParked: s.rParked + 1,
      readersWaiting: s.readersWaiting + 1,
    },
  }

  // Broadcast wakes a parked reader when write-state == 0.
  action readerWakeAndAcquire = all {
    s.rParked > 0,
    s.rWakePending,
    not(s.writeActiveBit),
    not(s.writeWaitingBit),
    s' = {
      ...s,
      rParked: s.rParked - 1,
      readersWaiting: s.readersWaiting - 1,
      rHolding: s.rHolding + 1,
      rWakePending: if (s.rParked - 1 > 0) true else false,
    },
  }

  // Reader temporarily releases read lock inside `with-read-lock-released` (e.g. socket I/O wait),
  // waking a queued writer if active stripes drop to 0.
  action readerInverseRelease = all {
    s.rHolding > 0,
    s.rInverseUsed == 0,
    s' = {
      ...s,
      rHolding: s.rHolding - 1,
      rRelinquished: s.rRelinquished + 1,
      rInverseUsed: 1,
      wSignals: if (activeStripes(s) - 1 == 0 and s.writersWaiting > 0 and s.wSignals < s.wParked)
                  s.wSignals + 1 else s.wSignals,
    },
  }

  // Inverse-scope reader reacquires via fast path when no writer is active or waiting.
  action readerInverseReacquireFast = all {
    s.rRelinquished > 0,
    not(s.writeActiveBit),
    not(s.writeWaitingBit),
    s' = {
      ...s,
      rRelinquished: s.rRelinquished - 1,
      rHolding: s.rHolding + 1,
    },
  }

  // Inverse-scope reader parks on rcv when a writer is active or waiting (then wakes via readerWakeAndAcquire).
  action readerInverseReacquirePark = all {
    s.rRelinquished > 0,
    s.writeActiveBit or s.writeWaitingBit,
    s' = {
      ...s,
      rRelinquished: s.rRelinquished - 1,
      rParked: s.rParked + 1,
      readersWaiting: s.readersWaiting + 1,
    },
  }

  // Bug witness: old `do-with-rwlock` unlocked BEFORE installing handler -> async abort
  // skips inner reacquire and unwinds directly to outer `with-read-lock`, double-unlocking!
  action readerInverseAbortBeforeHandler = all {
    s.rRelinquished > 0,
    s.cfgInverseUnlockBeforeHandler,
    s' = {
      ...s,
      rRelinquished: s.rRelinquished - 1,
      rDone: s.rDone + 1,
      stripeDrift: true,
    },
  }

  // Reader unlocks stripe and wakes a queued writer if total stripes hit 0.
  action readerUnlock = all {
    s.rHolding > 0,
    s' = {
      ...s,
      rHolding: s.rHolding - 1,
      rDone: s.rDone + 1,
      wSignals: if (activeStripes(s) - 1 == 0 and s.writersWaiting > 0 and s.wSignals < s.wParked)
                  s.wSignals + 1 else s.wSignals,
    },
  }

  // --- Writer transitions ---

  // Uncontended write-lock fast path under rw.mx.
  action writerFastAcquire = all {
    s.wIdle > 0,
    not(s.writerHeld),
    s.writersWaiting == 0,
    activeStripes(s) == 0,
    s' = {
      ...s,
      wIdle: s.wIdle - 1,
      wHolding: 1,
      writerHeld: true,
      writeActiveBit: true,
    },
  }

  // Contended writer registers on rw.wcv and publishes bit 1 (writeWaitingBit).
  action writerSlowPark = all {
    s.wIdle > 0,
    s.writerHeld or s.writersWaiting > 0 or activeStripes(s) > 0,
    s' = {
      ...s,
      wIdle: s.wIdle - 1,
      wParked: s.wParked + 1,
      writersWaiting: s.writersWaiting + 1,
      writeWaitingBit: true,
    },
  }

  // Deliver wcv signal to one parked writer.
  action writerDeliverWake = all {
    s.wParked > 0,
    s.wSignals > 0,
    s' = {
      ...s,
      wParked: s.wParked - 1,
      wWoken: s.wWoken + 1,
      wSignals: s.wSignals - 1,
    },
  }

  // Woken writer acquires write lock once lock is free & all reader stripes == 0.
  action writerWokenAcquire = all {
    s.wWoken > 0,
    not(s.writerHeld),
    activeStripes(s) == 0,
    if (s.cfgClearWaitBeforeActive and s.writersWaiting == 1 and s.rIdle > 0)
      // Bug: clearing writeWaitingBit before setting writeActiveBit lets a reader sneak in!
      s' = {
        ...s,
        wWoken: s.wWoken - 1,
        writersWaiting: 0,
        wHolding: 1,
        writerHeld: true,
        writeActiveBit: true,
        writeWaitingBit: false,
        rIdle: s.rIdle - 1,
        rHolding: s.rHolding + 1,
      }
    else
      s' = {
        ...s,
        wWoken: s.wWoken - 1,
        writersWaiting: s.writersWaiting - 1,
        wHolding: 1,
        writerHeld: true,
        writeActiveBit: true,
        writeWaitingBit: if (s.writersWaiting - 1 > 0) true else false,
      },
  }

  // Woken writer re-parks if lock is still busy.
  action writerWokenRepark = all {
    s.wWoken > 0,
    s.writerHeld or activeStripes(s) > 0,
    s' = { ...s, wWoken: s.wWoken - 1, wParked: s.wParked + 1 },
  }

  // Async abort of a woken writer inside `%rwlock-write-lock-slow!` unwind-protect.
  // MUST forward wcv signal when another writer remains queued and lock is free!
  action writerWokenAbort = all {
    s.wWoken > 0,
    if (s.writersWaiting - 1 == 0)
      s' = {
        ...s,
        wWoken: s.wWoken - 1,
        wDone: s.wDone + 1,
        writersWaiting: 0,
        writeWaitingBit: false,
        rWakePending: if (not(s.writerHeld) and s.rParked > 0) true else s.rWakePending,
      }
    else if (not(s.writerHeld) and activeStripes(s) == 0) (
      if (s.cfgWriterAbortNoForward)
        s' = {
          ...s,
          wWoken: s.wWoken - 1,
          wDone: s.wDone + 1,
          writersWaiting: s.writersWaiting - 1,
          strandedWriter: (s.wSignals == 0 and s.wWoken == 1 and s.wParked > 0),
        }
      else
        s' = {
          ...s,
          wWoken: s.wWoken - 1,
          wDone: s.wDone + 1,
          writersWaiting: s.writersWaiting - 1,
          wSignals: if (s.wSignals < s.wParked) s.wSignals + 1 else s.wSignals,
        }
    ) else
      s' = {
        ...s,
        wWoken: s.wWoken - 1,
        wDone: s.wDone + 1,
        writersWaiting: s.writersWaiting - 1,
      },
  }

  // Async abort while contending on internal rw.mx during entry/handoff:
  // Under anonymous mutex (`cfgAnonMxHandoffLeak`), ##mutex-unlock-out-of-line!
  // already marked mx `not-owned` before ##thread-resume-execution! dispatches the
  // interrupt, permanently leaking mx. Under owned-mutex guard, ownership is
  // detected and released before propagating the abort.
  action writerMxHandoffAbort = all {
    s.wIdle > 0,
    s.writerHeld or s.writersWaiting > 0 or activeStripes(s) > 0,
    s' = {
      ...s,
      wIdle: s.wIdle - 1,
      wDone: s.wDone + 1,
      mxLeaked: s.mxLeaked or s.cfgAnonMxHandoffLeak,
    },
  }

  // Writer unlocks (normal or with-write-lock abort during contended mx acquire):
  // Fixed (`with-internal-mutex-uninterruptible!`): held-box is cleared ONLY inside
  // rw.mx alongside writerHeld=false, deferring async abort until unlock+signal finish.
  // Bug (`cfgClearHeldBoxBeforeUnlock`): clearing held-box before contending on rw.mx
  // lets an async abort skip unlock completely, stranding writerHeld=true forever.
  action writerUnlock = all {
    s.wHolding == 1,
    s.writerHeld,
    if (s.cfgClearHeldBoxBeforeUnlock and (s.writersWaiting > 0 or s.readersWaiting > 0))
      s' = {
        ...s,
        wHolding: 0,
        wDone: s.wDone + 1,
      }
    else
      s' = {
        ...s,
        wHolding: 0,
        wDone: s.wDone + 1,
        writerHeld: false,
        writeActiveBit: false,
        wSignals: if (s.writersWaiting > 0 and s.wSignals < s.wParked) s.wSignals + 1 else s.wSignals,
        rWakePending: if (s.writersWaiting == 0 and s.rParked > 0) true else s.rWakePending,
      },
  }

  val allDone = s.rDone == N_READERS and s.wDone == N_WRITERS

  action step = any {
    readerFastSpeculate,
    readerFastIncStripe,
    readerFastFinish,
    readerSlowPark,
    readerWakeAndAcquire,
    readerInverseRelease,
    readerInverseReacquireFast,
    readerInverseReacquirePark,
    readerInverseAbortBeforeHandler,
    readerUnlock,
    writerFastAcquire,
    writerSlowPark,
    writerMxHandoffAbort,
    writerDeliverWake,
    writerWokenAcquire,
    writerWokenRepark,
    writerWokenAbort,
    writerUnlock,
    all { allDone, s' = s },
  }

  val mutualExclusion = all {
    s.wHolding <= 1,
    s.writerHeld implies (s.rHolding == 0),
    (s.wHolding == 1) == s.writerHeld,
  }

  val accountingExact = all {
    s.rIdle + s.rSpeculated + s.rFastChecking + s.rHolding + s.rRelinquished + s.rParked + s.rDone == N_READERS,
    s.wIdle + s.wParked + s.wWoken + s.wHolding + s.wDone == N_WRITERS,
    s.writersWaiting == s.wParked + s.wWoken,
    s.readersWaiting == s.rParked,
    s.writeWaitingBit == (s.writersWaiting > 0),
  }

  val noStrandedWriter = not(s.strandedWriter)
  val noMxLeak = not(s.mxLeaked)
  val noStripeDrift = not(s.stripeDrift)

  val safe = all {
    mutualExclusion,
    accountingExact,
    noStrandedWriter,
    noMxLeak,
    noStripeDrift,
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(
      eventually(allDone and not(s.writerHeld) and s.writersWaiting == 0 and s.readersWaiting == 0)
    )
}
