// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of Gerbil SMP actor mailbox synchronization
// (`src/std/actor/interaction.ss` + Gambit `##thread-send-with-mb`).
//
// Parameterized by `const N_SENDERS: int` (zero hardcoded host core counts;
// instantiated across ci4, host GERBIL_BUILD_CORES, and 2x sim by
// `etc/verify-smp-models.py`).
//
// Proves:
//   - Mixed-ownership compatibility: senders lock `mb.mutex` anonymously
//     (`##thread-send-with-mb`) while the receiver locks `mb.mutex` as OWNED via
//     `:std/sync/mutex-guard` (`with-internal-mutex-cancellable!` /
//     `with-internal-mutex-uninterruptible!`).
//   - Async-abort safety during contended mutex handoff: if the receiver suffers
//     async `##thread-intr!` during handoff from a sender, owned-mutex detection
//     releases `mb.mutex` cleanly (never deadlocking subsequent senders).
//   - Hard-termination self-healing: if the receiver is hard-terminated while
//     holding owned `mb.mutex`, Gambit marks `mb.mutex` `abandoned` and
//     `##thread-send-with-mb` self-heals `abandoned -> not-owned` without
//     deadlocking or raising.
//   - Strict DRF `cv.name` (`needSignal`) wakeup protocol: zero lost wakeups.
//   - Weak-fair temporal progress (zero deadlock / livelock).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_AnonRecvHandoffLeak`  : receiver uses anonymous mutex -> async
//                                      abort on handoff permanently leaks mb.mutex.
//   - `initBug_SkipNeedSignalSet`    : receiver parks without setting cv.name=#t
//                                      under mb.mutex -> lost wakeup.
//   - `initBug_AbandonBlocksSender`  : sender fails to self-heal abandoned mb.mutex
//                                      after receiver hard termination.

module actor_mailbox_owned {
  const N_SENDERS: int

  type State = {
    // Senders (sum == N_SENDERS):
    sIdle: int,
    sInMx: int,             // holding mb.mutex (0 or 1)
    sNeedSignal: int,       // unlocked mb.mutex, about to call ##condvar-signal-no-reschedule!
    sDone: int,
    // Receiver state:
    // 0=idle/active, 1=inMx, 2=parkedOnCv, 3=abortedClean, 4=hardTerminated
    recvState: int,
    // Mailbox FIFO & synchronization:
    fifoLen: int,           // messages currently queued in FIFO
    consumed: int,          // messages extracted by receiver
    needSignal: bool,       // cv.name flag (set under mb.mutex before park, cleared by sender under mb.mutex)
    cvWakePending: bool,    // signal delivered to parked receiver
    mxAbandoned: bool,      // Gambit abandoned state after receiver hard termination while holding owned mx
    // Fault witnesses:
    mxLeaked: bool,         // mb.mutex stuck not-owned after anonymous handoff abort
    lostWakeup: bool,       // receiver parked with non-empty FIFO and no pending/in-flight signal
    senderBlockedOnAbandon: bool,
    // Fault-injection switches:
    cfgAnonRecvHandoffLeak: bool,
    cfgSkipNeedSignalSet: bool,
    cfgAbandonBlocksSender: bool,
  }

  var s: State

  pure def mkState(anonLeak: bool, skipNeedSig: bool, abandonBlocks: bool): State = {
    sIdle: N_SENDERS,
    sInMx: 0,
    sNeedSignal: 0,
    sDone: 0,
    recvState: 0,
    fifoLen: 0,
    consumed: 0,
    needSignal: false,
    cvWakePending: false,
    mxAbandoned: false,
    mxLeaked: false,
    lostWakeup: false,
    senderBlockedOnAbandon: false,
    cfgAnonRecvHandoffLeak: anonLeak,
    cfgSkipNeedSignalSet: skipNeedSig,
    cfgAbandonBlocksSender: abandonBlocks,
  }

  action initFixed                    = s' = mkState(false, false, false)
  action initBug_AnonRecvHandoffLeak  = s' = mkState(true,  false, false)
  action initBug_SkipNeedSignalSet    = s' = mkState(false, true,  false)
  action initBug_AbandonBlocksSender  = s' = mkState(false, false, true)

  pure def mxFree(st: State): bool =
    st.sInMx == 0 and st.recvState != 1 and not(st.mxLeaked)

  // --- Sender transitions (`##thread-send-with-mb`) ---

  // Sender acquires mb.mutex (self-healing `abandoned` when receiver was hard-terminated).
  action senderAcquireMx = all {
    s.sIdle > 0,
    mxFree(s),
    if (s.mxAbandoned and s.cfgAbandonBlocksSender)
      s' = { ...s, senderBlockedOnAbandon: true }
    else
      s' = {
        ...s,
        sIdle: s.sIdle - 1,
        sInMx: 1,
        mxAbandoned: false,
      },
  }

  // Sender links cell into FIFO, reads/clears `cv.name` (needSignal), and unlocks mb.mutex.
  action senderCommitAndUnlock = all {
    s.sInMx == 1,
    if (s.needSignal)
      s' = {
        ...s,
        sInMx: 0,
        sNeedSignal: s.sNeedSignal + 1,
        fifoLen: s.fifoLen + 1,
        needSignal: false,
      }
    else
      s' = {
        ...s,
        sInMx: 0,
        sDone: s.sDone + 1,
        fifoLen: s.fifoLen + 1,
      },
  }

  // Sender issues `##condvar-signal-no-reschedule!` outside mb.mutex.
  action senderDeliverSignal = all {
    s.sNeedSignal > 0,
    s' = {
      ...s,
      sNeedSignal: s.sNeedSignal - 1,
      sDone: s.sDone + 1,
      cvWakePending: if (s.recvState == 2) true else s.cvWakePending,
    },
  }

  // --- Receiver transitions (`src/std/actor/interaction.ss`) ---

  // Receiver acquires mb.mutex as OWNED (`%mx-trylock-owned!` or `%mx-call-cancellable!`).
  action recvAcquireMx = all {
    s.recvState == 0,
    s.consumed < N_SENDERS,
    mxFree(s),
    s' = {
      ...s,
      recvState: 1,
      mxAbandoned: false,
    },
  }

  // Receiver suffers async `##thread-intr!` during contended mb.mutex handoff from sender.
  // Fixed (owned mutex-guard): ownership detected & unlocked -> recvState=3 (clean abort).
  // Bug (anonymous mutex): mb.mutex stays `not-owned` forever -> mxLeaked=true!
  action recvContendedHandoffAbort = all {
    s.recvState == 0,
    s.sInMx == 1,
    s' = {
      ...s,
      recvState: 3,
      mxLeaked: s.mxLeaked or s.cfgAnonRecvHandoffLeak,
    },
  }

  // Receiver pops one message from FIFO and unlocks mb.mutex.
  action recvConsumeAndUnlock = all {
    s.recvState == 1,
    s.fifoLen > 0,
    s' = {
      ...s,
      recvState: 0,
      fifoLen: s.fifoLen - 1,
      consumed: s.consumed + 1,
    },
  }

  // Receiver sees empty FIFO: sets `cv.name = #t` (unless buggy) and atomically unlocks & parks on cv.
  action recvParkOnEmpty = all {
    s.recvState == 1,
    s.fifoLen == 0,
    s.sDone < N_SENDERS,
    s' = {
      ...s,
      recvState: 2,
      needSignal: if (s.cfgSkipNeedSignalSet) s.needSignal else true,
    },
  }

  // Receiver wakes from cv signal.
  action recvWakeFromCv = all {
    s.recvState == 2,
    s.cvWakePending,
    s' = {
      ...s,
      recvState: 0,
      cvWakePending: false,
    },
  }

  // Receiver aborts cleanly while parked on cv (mb.mutex was already unlocked before park).
  action recvAbortWhileParked = all {
    s.recvState == 2,
    s' = {
      ...s,
      recvState: 3,
      cvWakePending: false,
    },
  }

  // Receiver is hard-terminated while holding owned mb.mutex:
  // Gambit transitions owned mb.mutex to `abandoned` (never stuck `not-owned`).
  action recvHardTerminateInMx = all {
    s.recvState == 1,
    s.sIdle > 0,
    s' = {
      ...s,
      recvState: 4,
      mxAbandoned: true,
    },
  }

  // Witness check: detect lost wakeup if all senders finished while receiver is still parked with unread messages.
  action detectLostWakeup = all {
    s.recvState == 2,
    s.fifoLen > 0,
    s.sDone == N_SENDERS,
    not(s.cvWakePending),
    s' = { ...s, lostWakeup: true },
  }

  val allDone =
    s.sDone == N_SENDERS and (
      s.consumed == N_SENDERS or s.recvState == 3 or s.recvState == 4
    )

  action step = any {
    senderAcquireMx,
    senderCommitAndUnlock,
    senderDeliverSignal,
    recvAcquireMx,
    recvContendedHandoffAbort,
    recvConsumeAndUnlock,
    recvParkOnEmpty,
    recvWakeFromCv,
    recvAbortWhileParked,
    recvHardTerminateInMx,
    detectLostWakeup,
    all { allDone, s' = s },
  }

  val safe = all {
    s.sIdle + s.sInMx + s.sNeedSignal + s.sDone == N_SENDERS,
    s.sInMx + (if (s.recvState == 1) 1 else 0) <= 1,
    s.fifoLen >= 0,
    s.consumed <= N_SENDERS,
    not(s.mxLeaked),
    not(s.lostWakeup),
    not(s.senderBlockedOnAbandon),
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(
      eventually(allDone and not(s.mxLeaked))
    )
}
