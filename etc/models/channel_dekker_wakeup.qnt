// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of Gerbil SMP lock-free bounded channel Dekker
// SeqCst wakeup, unlock-before-signal, lock-free post-wakeup cleanup, and
// waiter-termination signal forwarding (`src/std/sync/channel.ss`).
//
// Parameterized by `const N_PRODS: int`, `const N_CONSS: int`, and `const CAP: int`
// (zero hardcoded host core counts; instantiated across the 4-core CI floor, host
// `GERBIL_BUILD_CORES`, and 2x oversubscribed simulation by `etc/verify-smp-models.py`).
//
// Positive model (`initFixed`): exhaustively checked by TLC for `safe` + weakFair `progress`.
// Negative controls (TLC must falsify `safe` with a concrete counterexample):
//   - `initBug_SkipDekkerRecheck` : parking without post-waiter-increment ring recheck loses wakeup.
//   - `initBug_SkipPostWakeDec`   : failing to decrement waiter count after wakeup leaks rx/txWaiters.
//   - `initBug_NoAbortForward`    : terminating a woken waiter without forwarding signal strands sibling.

module channel_dekker_wakeup {
  const N_PRODS: int
  const N_CONSS: int
  const CAP: int

  type State = {
    buf: int,                 // 0..CAP items in Vyukov ring
    closed: bool,
    rxWaiters: int,           // meta[32]
    txWaiters: int,           // meta[48]
    rxSignals: int,           // wakeup signals pending for parked consumers
    txSignals: int,           // wakeup signals pending for parked producers
    // Producers (sum == N_PRODS):
    pActive: int,             // ready to attempt fast push
    pPublishing: int,         // incremented txWaiters, about to Dekker re-check ring
    pParked: int,             // sleeping on ch.wcv
    pWoken: int,              // woke from ch.wcv, cleaned up txWaiters lock-free, retrying push
    pDone: int,
    // Consumers (sum == N_CONSS):
    cActive: int,             // ready to attempt fast pop
    cPublishing: int,         // incremented rxWaiters, about to Dekker re-check ring
    cParked: int,             // sleeping on ch.rcv
    cWoken: int,              // woke from ch.rcv, cleaned up rxWaiters lock-free, retrying pop
    cDone: int,
    // Fault / liveness-violation witnesses:
    lostWakeup: bool,
    strandedAbort: bool,
    // Fault-injection switches:
    cfgSkipDekkerRecheck: bool,
    cfgSkipPostWakeDec: bool,
    cfgNoAbortForward: bool,
  }

  var s: State

  pure def mkState(skipRecheck: bool, skipPostDec: bool, noAbortFwd: bool): State = {
    buf: 0,
    closed: false,
    rxWaiters: 0,
    txWaiters: 0,
    rxSignals: 0,
    txSignals: 0,
    pActive: N_PRODS,
    pPublishing: 0,
    pParked: 0,
    pWoken: 0,
    pDone: 0,
    cActive: N_CONSS,
    cPublishing: 0,
    cParked: 0,
    cWoken: 0,
    cDone: 0,
    lostWakeup: false,
    strandedAbort: false,
    cfgSkipDekkerRecheck: skipRecheck,
    cfgSkipPostWakeDec: skipPostDec,
    cfgNoAbortForward: noAbortFwd,
  }

  action initFixed                 = s' = mkState(false, false, false)
  action initBug_SkipDekkerRecheck = s' = mkState(true,  false, false)
  action initBug_SkipPostWakeDec   = s' = mkState(false, true,  false)
  action initBug_NoAbortForward    = s' = mkState(false, false, true)

  // Fast-path producer push (or post-wakeup lock-free retry push).
  action prodPushActive = all {
    s.pActive > 0, not(s.closed), s.buf < CAP,
    s' = {
      ...s,
      buf: s.buf + 1,
      pActive: s.pActive - 1,
      pDone: s.pDone + 1,
      // Dekker SeqCst: after seq store, check rxWaiters > 0 -> unlock-before-signal ch.rcv
      rxSignals: if (s.rxWaiters > 0 and s.rxSignals < s.cParked) s.rxSignals + 1 else s.rxSignals,
    },
  }

  action prodPushWoken = all {
    s.pWoken > 0, not(s.closed), s.buf < CAP,
    s' = {
      ...s,
      buf: s.buf + 1,
      pWoken: s.pWoken - 1,
      pDone: s.pDone + 1,
      rxSignals: if (s.rxWaiters > 0 and s.rxSignals < s.cParked) s.rxSignals + 1 else s.rxSignals,
    },
  }

  // Producer sees closed channel.
  action prodSeesClosed = all {
    s.pActive > 0, s.closed,
    s' = { ...s, pActive: s.pActive - 1, pDone: s.pDone + 1 },
  }

  action prodWokenSeesClosed = all {
    s.pWoken > 0, s.closed,
    s' = { ...s, pWoken: s.pWoken - 1, pDone: s.pDone + 1 },
  }

  // Producer sees ring full -> publishes txWaiters += 1 BEFORE final ring recheck.
  action prodEnterWait = all {
    s.pActive > 0, not(s.closed), s.buf == CAP,
    s' = { ...s, pActive: s.pActive - 1, pPublishing: s.pPublishing + 1, txWaiters: s.txWaiters + 1 },
  }

  action prodWokenRepark = all {
    s.pWoken > 0, not(s.closed), s.buf == CAP,
    s' = { ...s, pWoken: s.pWoken - 1, pPublishing: s.pPublishing + 1, txWaiters: s.txWaiters + 1 },
  }

  // Dekker final re-check under mx before parking on ch.wcv.
  action prodRecheckOrPark = all {
    s.pPublishing > 0,
    if (not(s.cfgSkipDekkerRecheck) and (s.closed or s.buf < CAP))
      // Saw space/close after publishing txWaiters: abort park cleanly!
      s' = {
        ...s,
        pPublishing: s.pPublishing - 1,
        txWaiters: s.txWaiters - 1,
        pActive: s.pActive + 1,
      }
    else
      // Park on ch.wcv (if cfgSkipDekkerRecheck and buf < CAP with no signal, lost wakeup!)
      s' = {
        ...s,
        pPublishing: s.pPublishing - 1,
        pParked: s.pParked + 1,
        lostWakeup: s.lostWakeup or (s.cfgSkipDekkerRecheck and (s.closed or s.buf < CAP) and s.txSignals == 0),
      },
  }

  // Deliver wakeup to parked producer -> immediate lock-free txWaiters -= 1!
  action prodDeliverWake = all {
    s.pParked > 0, s.txSignals > 0,
    s' = {
      ...s,
      pParked: s.pParked - 1,
      pWoken: s.pWoken + 1,
      txSignals: s.txSignals - 1,
      txWaiters: if (s.cfgSkipPostWakeDec) s.txWaiters else s.txWaiters - 1,
    },
  }

  // External thread-terminate! on a woken/parked producer (`%ch-lf-put-abort!`).
  action prodAbortParked = all {
    s.pParked > 0, s.txSignals > 0,
    if (s.cfgNoAbortForward)
      s' = {
        ...s,
        pParked: s.pParked - 1,
        pDone: s.pDone + 1,
        txWaiters: s.txWaiters - 1,
        txSignals: s.txSignals - 1,
        strandedAbort: s.strandedAbort or (s.pParked - 1 > 0 and s.txSignals - 1 == 0 and (s.closed or s.buf < CAP)),
      }
    else
      // Forward wakeup signal to remaining sibling writer
      s' = {
        ...s,
        pParked: s.pParked - 1,
        pDone: s.pDone + 1,
        txWaiters: s.txWaiters - 1,
        txSignals: if (s.pParked - 1 > 0) s.txSignals else s.txSignals - 1,
      },
  }

  // External async abort on a freshly woken producer BEFORE consuming slot (`%ch-lf-put-abort!`
  // when state[0] was already cleared on wakeup -> must STILL forward wakeup to remaining pParked!).
  action prodAbortWoken = all {
    s.pWoken > 0,
    if (s.cfgNoAbortForward)
      s' = {
        ...s,
        pWoken: s.pWoken - 1,
        pDone: s.pDone + 1,
        strandedAbort: s.strandedAbort or (s.pParked > 0 and s.txSignals == 0 and s.pWoken == 1 and (s.closed or s.buf < CAP)),
      }
    else
      s' = {
        ...s,
        pWoken: s.pWoken - 1,
        pDone: s.pDone + 1,
        txSignals: if (s.pParked > s.txSignals) s.txSignals + 1 else s.txSignals,
      },
  }

  // Fast-path consumer pop (or post-wakeup lock-free retry pop).
  action consPopActive = all {
    s.cActive > 0, s.buf > 0,
    s' = {
      ...s,
      buf: s.buf - 1,
      cActive: s.cActive - 1,
      cDone: s.cDone + 1,
      txSignals: if (s.txWaiters > 0 and s.txSignals < s.pParked) s.txSignals + 1 else s.txSignals,
    },
  }

  action consPopWoken = all {
    s.cWoken > 0, s.buf > 0,
    s' = {
      ...s,
      buf: s.buf - 1,
      cWoken: s.cWoken - 1,
      cDone: s.cDone + 1,
      txSignals: if (s.txWaiters > 0 and s.txSignals < s.pParked) s.txSignals + 1 else s.txSignals,
    },
  }

  // Consumer observes EOF on empty closed channel.
  action consSeesEof = all {
    s.cActive > 0, s.buf == 0, s.closed,
    s' = { ...s, cActive: s.cActive - 1, cDone: s.cDone + 1 },
  }

  action consWokenSeesEof = all {
    s.cWoken > 0, s.buf == 0, s.closed,
    s' = { ...s, cWoken: s.cWoken - 1, cDone: s.cDone + 1 },
  }

  // Consumer sees empty open ring -> publishes rxWaiters += 1 BEFORE final ring recheck.
  action consEnterWait = all {
    s.cActive > 0, not(s.closed), s.buf == 0,
    s' = { ...s, cActive: s.cActive - 1, cPublishing: s.cPublishing + 1, rxWaiters: s.rxWaiters + 1 },
  }

  action consWokenRepark = all {
    s.cWoken > 0, not(s.closed), s.buf == 0,
    s' = { ...s, cWoken: s.cWoken - 1, cPublishing: s.cPublishing + 1, rxWaiters: s.rxWaiters + 1 },
  }

  action consRecheckOrPark = all {
    s.cPublishing > 0,
    if (not(s.cfgSkipDekkerRecheck) and (s.closed or s.buf > 0))
      s' = {
        ...s,
        cPublishing: s.cPublishing - 1,
        rxWaiters: s.rxWaiters - 1,
        cActive: s.cActive + 1,
      }
    else
      s' = {
        ...s,
        cPublishing: s.cPublishing - 1,
        cParked: s.cParked + 1,
        lostWakeup: s.lostWakeup or (s.cfgSkipDekkerRecheck and (s.closed or s.buf > 0) and s.rxSignals == 0),
      },
  }

  action consDeliverWake = all {
    s.cParked > 0, s.rxSignals > 0,
    s' = {
      ...s,
      cParked: s.cParked - 1,
      cWoken: s.cWoken + 1,
      rxSignals: s.rxSignals - 1,
      rxWaiters: if (s.cfgSkipPostWakeDec) s.rxWaiters else s.rxWaiters - 1,
    },
  }

  // External thread-terminate! on a signaled consumer (`%ch-lf-get-abort!`).
  action consAbortParked = all {
    s.cParked > 0, s.rxSignals > 0,
    if (s.cfgNoAbortForward)
      s' = {
        ...s,
        cParked: s.cParked - 1,
        cDone: s.cDone + 1,
        rxWaiters: s.rxWaiters - 1,
        rxSignals: s.rxSignals - 1,
        strandedAbort: s.strandedAbort or (s.cParked - 1 > 0 and s.rxSignals - 1 == 0 and (s.closed or s.buf > 0)),
      }
    else
      s' = {
        ...s,
        cParked: s.cParked - 1,
        cDone: s.cDone + 1,
        rxWaiters: s.rxWaiters - 1,
        rxSignals: if (s.cParked - 1 > 0) s.rxSignals else s.rxSignals - 1,
      },
  }

  // External async abort on a freshly woken consumer BEFORE consuming slot (`%ch-lf-get-abort!`
  // when state[0] was already cleared on wakeup -> must STILL forward wakeup to remaining cParked!).
  action consAbortWoken = all {
    s.cWoken > 0,
    if (s.cfgNoAbortForward)
      s' = {
        ...s,
        cWoken: s.cWoken - 1,
        cDone: s.cDone + 1,
        strandedAbort: s.strandedAbort or (s.cParked > 0 and s.rxSignals == 0 and s.cWoken == 1 and (s.closed or s.buf > 0)),
      }
    else
      s' = {
        ...s,
        cWoken: s.cWoken - 1,
        cDone: s.cDone + 1,
        rxSignals: if (s.cParked > s.rxSignals) s.rxSignals + 1 else s.rxSignals,
      },
  }

  // Close channel: broadcasts both rcv and wcv AFTER unlocking ch.mx.
  action closeChannel = all {
    not(s.closed),
    s' = { ...s, closed: true, rxSignals: s.cParked, txSignals: s.pParked },
  }

  val allDone = s.pDone == N_PRODS and s.cDone == N_CONSS

  action step = any {
    prodPushActive,
    prodPushWoken,
    prodSeesClosed,
    prodWokenSeesClosed,
    prodEnterWait,
    prodWokenRepark,
    prodRecheckOrPark,
    prodDeliverWake,
    prodAbortParked,
    prodAbortWoken,
    consPopActive,
    consPopWoken,
    consSeesEof,
    consWokenSeesEof,
    consEnterWait,
    consWokenRepark,
    consRecheckOrPark,
    consDeliverWake,
    consAbortParked,
    consAbortWoken,
    closeChannel,
    all { allDone, s' = s },
  }

  val boundsSafe = all {
    s.buf >= 0, s.buf <= CAP,
    s.rxWaiters >= 0, s.txWaiters >= 0,
    s.rxSignals >= 0, s.txSignals >= 0,
    s.pActive + s.pPublishing + s.pParked + s.pWoken + s.pDone == N_PRODS,
    s.cActive + s.cPublishing + s.cParked + s.cWoken + s.cDone == N_CONSS,
  }

  // Exact waiter-counter accounting proves lock-free post-wakeup decrement never leaks or underflows!
  val waiterAccountingExact = all {
    s.rxWaiters == s.cPublishing + s.cParked,
    s.txWaiters == s.pPublishing + s.pParked,
  }

  val noLostWakeup = not(s.lostWakeup) and not(s.strandedAbort)

  val safe = all {
    boundsSafe,
    waiterAccountingExact,
    noLostWakeup,
  }

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(
      eventually(allDone and s.rxWaiters == 0 and s.txWaiters == 0)
    )
}
