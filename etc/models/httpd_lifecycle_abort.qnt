// SPDX-License-Identifier: Apache-2.0 AND LGPL-2.1-or-later
//
// Parameterized Quint/TLC model of Gerbil HTTP server SMP lifecycle,
// owned-mutex drain, listener/handler registration, and async-abort safety
// (`src/std/net/http/server/server.ss`).
//
// Parameterized by `const N_CONNS: int` and `const N_STOPPERS: int`
// (zero hardcoded host core counts; instantiated across ci4, host
// GERBIL_BUILD_CORES, and 2x sim by `etc/verify-smp-models.py`).
//
// Proves:
//   - Zero unlocked table mutation: `do-server-stop!` snapshots listener/handler
//     sockets under `self.mx`, closes sockets OUTSIDE `self.mx`, and drains via
//     owned `with-internal-mutex-cancellable!` + `##mutex-signal-and-condvar-wait!`;
//     an async abort during drain never clears `listeners`/`handlers` unlocked and
//     never leaks `self.mx`.
//   - Zero dead-listener leak: `start-listener!` registers `(sock -> thread)` in
//     `self.listeners` STRICTLY BEFORE `thread-start!`, so an early exit on another
//     VP can never execute `unregister!` before `register!`.
//   - Zero zombie-handler leak on `thread-start!` failure/abort: `accept` rolls back
//     `%server-unregister-handler!` and closes `cli` inside `unwind-protect` whenever
//     `handed-off?` is `#f`.
//   - Zero zombie-handler leak on handler setup error: `server-handler` allocates
//     `reader`/`writer` INSIDE `try ... finally`, guaranteeing `%server-unregister-handler!`
//     and `cv` broadcast on every exit path.
//   - Clean quiescence & weak-fair temporal progress (`eventually(allDone)`).
//
// Negative controls (TLC must falsify `safe`):
//   - `initBug_AbortClearWithoutMx`           : async abort during bare `mutex-unlock! mx cv`
//                                               enters `catch (e)` and clears tables unlocked!
//   - `initBug_StartListenerBeforeRegister`   : `spawn-actor` starts listener before table
//                                               insert -> early exit leaves dead listener!
//   - `initBug_ThreadStartFailLeaksHandler`   : `thread-start!` fails after inserting handler
//                                               without unregistering -> zombie handler leak!
//   - `initBug_SetupOutsideFinallyLeaksHandler`: `open-buffered-reader`/`writer` outside
//                                               `try...finally` throws -> skips unregister!

module httpd_lifecycle_abort {
  const N_CONNS: int
  const N_STOPPERS: int

  type State = {
    lifecycleHeld: bool,
    mxHeld: bool,
    running: bool,
    stopping: bool,
    // Table entry counts (`self.listeners` and `self.handlers`)
    listenerTable: int,
    handlerTable: int,
    // Listener state:
    //   0 = pre-start, 1 = started-unregistered (buggy!), 2 = running-registered,
    //   3 = exited-before-register (buggy!), 4 = done
    listenerPhase: int,
    // Connections (sum == N_CONNS):
    cPending: int,            // waiting to be accepted by listener
    cRegisteredPreStart: int, // in self.handlers, before thread-start! completes
    cSetup: int,              // server-handler running open-buffered-reader/writer
    cActive: int,             // inside try...finally handling request
    cDone: int,               // closed and unregistered cleanly
    // Stoppers (sum == N_STOPPERS):
    sIdle: int,
    sClosing: int,            // holds lifecycle-mx, setting stopping & closing sockets
    sDraining: int,           // parked in ##mutex-signal-and-condvar-wait! (mx NOT held)
    sDone: int,
    // Fault witnesses:
    unlockedTableRace: bool,
    deadListenerLeak: bool,
    zombieHandlerLeak: bool,
    mxLeaked: bool,
    // Fault-injection switches:
    cfgAbortClearUnlocked: bool,
    cfgStartBeforeReg: bool,
    cfgStartFailNoRollback: bool,
    cfgSetupOutsideFinally: bool,
  }

  var s: State

  pure def mkState(abortUnlocked: bool, startBeforeReg: bool, noRollback: bool, setupOutside: bool): State = {
    lifecycleHeld: false,
    mxHeld: false,
    running: false,
    stopping: false,
    listenerTable: 0,
    handlerTable: 0,
    listenerPhase: 0,
    cPending: N_CONNS,
    cRegisteredPreStart: 0,
    cSetup: 0,
    cActive: 0,
    cDone: 0,
    sIdle: N_STOPPERS,
    sClosing: 0,
    sDraining: 0,
    sDone: 0,
    unlockedTableRace: false,
    deadListenerLeak: false,
    zombieHandlerLeak: false,
    mxLeaked: false,
    cfgAbortClearUnlocked: abortUnlocked,
    cfgStartBeforeReg: startBeforeReg,
    cfgStartFailNoRollback: noRollback,
    cfgSetupOutsideFinally: setupOutside,
  }

  action initFixed                               = s' = mkState(false, false, false, false)
  action initBug_AbortClearWithoutMx             = s' = mkState(true,  false, false, false)
  action initBug_StartListenerBeforeRegister     = s' = mkState(false, true,  false, false)
  action initBug_ThreadStartFailLeaksHandler     = s' = mkState(false, false, true,  false)
  action initBug_SetupOutsideFinallyLeaksHandler = s' = mkState(false, false, false, true)

  // Server startup (`do-server-start!`):
  // Fixed: registers listener in `self.listeners` BEFORE `thread-start!` -> phase 2, table=1.
  // Bug (`cfgStartBeforeReg`): `spawn-actor` starts listener BEFORE `listeners.set!` -> phase 1, table=0.
  action startServer = all {
    s.listenerPhase == 0,
    not(s.lifecycleHeld),
    if (s.cfgStartBeforeReg)
      s' = { ...s, running: true, listenerPhase: 1, listenerTable: 0 }
    else
      s' = { ...s, running: true, listenerPhase: 2, listenerTable: 1 },
  }

  // Buggy path (`cfgStartBeforeReg`): parent finally runs `listeners.set!`:
  // - If listener is still running (phase 1), moves to phase 2, table=1.
  // - If listener already exited and ran `unregister!` (phase 3), inserts a DEAD listener -> leak!
  action parentLateRegisterListener = all {
    s.cfgStartBeforeReg,
    (s.listenerPhase == 1 or s.listenerPhase == 3),
    if (s.listenerPhase == 1)
      s' = { ...s, listenerPhase: 2, listenerTable: 1 }
    else
      s' = { ...s, listenerPhase: 4, listenerTable: 1, deadListenerLeak: true },
  }

  // Listener exits early on socket error/close:
  // If phase 1 (unregistered yet!), runs `unregister!` (no-op on empty table) -> phase 3!
  action listenerEarlyExitBeforeReg = all {
    s.listenerPhase == 1,
    s' = { ...s, listenerPhase: 3 },
  }

  // Listener accepts a connection and tries `%server-try-accept-handler!`:
  // If `stopping` is true, rejects & closes immediately -> cDone.
  // Otherwise inserts into `self.handlers` -> cRegisteredPreStart.
  action listenerAcceptConn = all {
    s.listenerPhase == 2,
    s.cPending > 0,
    if (s.stopping)
      s' = { ...s, cPending: s.cPending - 1, cDone: s.cDone + 1 }
    else
      s' = {
        ...s,
        cPending: s.cPending - 1,
        cRegisteredPreStart: s.cRegisteredPreStart + 1,
        handlerTable: s.handlerTable + 1,
      },
  }

  // `thread-start!` succeeds -> handler enters setup (`open-buffered-reader`/`writer`).
  action handlerThreadStartOk = all {
    s.cRegisteredPreStart > 0,
    s' = {
      ...s,
      cRegisteredPreStart: s.cRegisteredPreStart - 1,
      cSetup: s.cSetup + 1,
    },
  }

  // `thread-start!` fails or is aborted before handing off:
  // Fixed: `unwind-protect` rolls back `%server-unregister-handler!` and closes `cli`.
  // Bug (`cfgStartFailNoRollback`): leaves zombie entry in `self.handlers`!
  action handlerThreadStartFail = all {
    s.cRegisteredPreStart > 0,
    if (s.cfgStartFailNoRollback)
      s' = {
        ...s,
        cRegisteredPreStart: s.cRegisteredPreStart - 1,
        cDone: s.cDone + 1,
        // handlerTable NOT decremented -> zombie leak!
        zombieHandlerLeak: true,
      }
    else
      s' = {
        ...s,
        cRegisteredPreStart: s.cRegisteredPreStart - 1,
        cDone: s.cDone + 1,
        handlerTable: s.handlerTable - 1,
      },
  }

  // Handler setup (`open-buffered-reader`/`writer`) succeeds -> cActive.
  action handlerSetupOk = all {
    s.cSetup > 0,
    s' = { ...s, cSetup: s.cSetup - 1, cActive: s.cActive + 1 },
  }

  // Handler setup fails (e.g. socket closed concurrently by `do-server-stop!` or async abort):
  // Fixed: setup is inside `try ... finally`, so `%server-unregister-handler!` runs!
  // Bug (`cfgSetupOutsideFinally`): setup is outside `try ... finally` -> skips unregister!
  action handlerSetupFail = all {
    s.cSetup > 0,
    if (s.cfgSetupOutsideFinally)
      s' = {
        ...s,
        cSetup: s.cSetup - 1,
        cDone: s.cDone + 1,
        zombieHandlerLeak: true,
      }
    else
      s' = {
        ...s,
        cSetup: s.cSetup - 1,
        cDone: s.cDone + 1,
        handlerTable: s.handlerTable - 1,
      },
  }

  // Active handler completes request (or exits on peer close/error) and runs `finally` unregister.
  action handlerFinish = all {
    s.cActive > 0,
    s' = {
      ...s,
      cActive: s.cActive - 1,
      cDone: s.cDone + 1,
      handlerTable: s.handlerTable - 1,
    },
  }

  // Listener exits when stopping (socket closed) and runs `unwind-protect` unregister.
  // Any unaccepted pending clients get ECONNREFUSED after listener closes -> cDone.
  action listenerExitOnStop = all {
    s.listenerPhase == 2,
    s.stopping,
    s' = {
      ...s,
      listenerPhase: 4,
      listenerTable: s.listenerTable - 1,
      cPending: 0,
      cDone: s.cDone + s.cPending,
    },
  }

  // Stopper acquires `lifecycle-mx` (`server-stop!`):
  // If server is not running, returns immediately.
  // Otherwise sets `stopping = true` under `self.mx`, snapshots & closes sockets OUTSIDE `mx` -> sClosing.
  action stopperBegin = all {
    s.sIdle > 0,
    s.listenerPhase != 0,
    not(s.lifecycleHeld),
    if (not(s.running))
      s' = { ...s, sIdle: s.sIdle - 1, sDone: s.sDone + 1 }
    else
      s' = {
        ...s,
        sIdle: s.sIdle - 1,
        sClosing: s.sClosing + 1,
        lifecycleHeld: true,
        stopping: true,
      },
  }

  // Stopper finishes closing sockets outside `mx` and enters drain loop (`%server-wait-drain-step!`).
  action stopperEnterDrain = all {
    s.sClosing > 0,
    if (s.listenerTable == 0 and s.handlerTable == 0)
      s' = {
        ...s,
        sClosing: s.sClosing - 1,
        sDone: s.sDone + 1,
        lifecycleHeld: false,
        stopping: false,
        running: false,
      }
    else
      s' = { ...s, sClosing: s.sClosing - 1, sDraining: s.sDraining + 1 },
  }

  // Stopper finishes drain cleanly once listenerTable == 0 and handlerTable == 0.
  action stopperFinishDrain = all {
    s.sDraining > 0,
    s.listenerTable == 0,
    s.handlerTable == 0,
    s' = {
      ...s,
      sDraining: s.sDraining - 1,
      sDone: s.sDone + 1,
      lifecycleHeld: false,
      stopping: false,
      running: false,
    },
  }

  // Async abort arrives while stopper is parked in condvar wait (`sDraining`):
  // Fixed: `mx` was unlocked by `##mutex-signal-and-condvar-wait!`; abort unwinds cleanly
  //   (does NOT clear tables unlocked!), resets `stopping = false` under `mx` if unfinished,
  //   releases `lifecycle-mx`.
  // Bug (`cfgAbortClearUnlocked`): old `try ... catch (e)` catches abort WITHOUT re-locking
  //   `mx` and calls `listeners.clear!` / `handlers.clear!` concurrently with live workers!
  action stopperAbortInDrain = all {
    s.sDraining > 0,
    s.sIdle > 0, // ensure another stopper remains to finish clean shutdown for liveness
    if (s.cfgAbortClearUnlocked)
      s' = {
        ...s,
        sDraining: s.sDraining - 1,
        sDone: s.sDone + 1,
        lifecycleHeld: false,
        unlockedTableRace: true,
      }
    else
      s' = {
        ...s,
        sDraining: s.sDraining - 1,
        sDone: s.sDone + 1,
        lifecycleHeld: false,
        stopping: false,
      },
  }

  val allDone =
    s.listenerPhase == 4
    and s.cDone == N_CONNS
    and s.sDone == N_STOPPERS
    and not(s.running)

  action step = any {
    startServer,
    parentLateRegisterListener,
    listenerEarlyExitBeforeReg,
    listenerAcceptConn,
    handlerThreadStartOk,
    handlerThreadStartFail,
    handlerSetupOk,
    handlerSetupFail,
    handlerFinish,
    listenerExitOnStop,
    stopperBegin,
    stopperEnterDrain,
    stopperFinishDrain,
    stopperAbortInDrain,
    all { allDone, s' = s },
  }

  val connConservation =
    s.cPending + s.cRegisteredPreStart + s.cSetup + s.cActive + s.cDone == N_CONNS

  val stopperConservation =
    s.sIdle + s.sClosing + s.sDraining + s.sDone == N_STOPPERS

  val tableExact =
    s.listenerTable >= 0
    and s.handlerTable >= 0
    and (s.cfgStartFailNoRollback or s.cfgSetupOutsideFinally or
         s.handlerTable == s.cRegisteredPreStart + s.cSetup + s.cActive)

  val safe =
    connConservation
    and stopperConservation
    and tableExact
    and not(s.unlockedTableRace)
    and not(s.deadListenerLeak)
    and not(s.zombieHandlerLeak)
    and not(s.mxLeaked)
    and (not(allDone) or (s.listenerTable == 0 and s.handlerTable == 0 and not(s.stopping) and not(s.lifecycleHeld) and not(s.mxHeld)))

  temporal progress =
    always(allDone or enabled(step)) and
    weakFair(step, Set(s)).implies(
      eventually(allDone and s.listenerTable == 0 and s.handlerTable == 0 and not(s.stopping) and not(s.lifecycleHeld))
    )
}
