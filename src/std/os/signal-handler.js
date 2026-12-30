// Signals for signal-handler.ss, with the events of node's process, which bun and deno have too.
// add and remove are like system calls, and return a number below 0 for an error.
(() => {
  const EINVAL = 22;
  const process = globalThis.process;
  const signals = process?.getBuiltinModule?.('os')?.constants?.signals ?? {};
  const listeners = new Map(), pending = [];
  let wake;
  return {
    add(signo) {
      if (listeners.has(signo)) return 0;
      // node only knows them by name, and has none for the real-time signals
      const name = Object.keys(signals).find((name) => signals[name] === signo);
      if (!name) return -EINVAL;
      const listener = () => { pending.push(signo); wake?.(); };
      try { process.on(name, listener); } catch { return -EINVAL; }     // SIGKILL and SIGSTOP
      listeners.set(signo, () => process.off(name, listener));
      return 0;
    },
    remove(signo) {
      listeners.get(signo)?.();
      listeners.delete(signo);
      return 0;
    },
    // the next signal, or a promise of it
    async next() {
      while (!pending.length) await new Promise((resolve) => { wake = resolve; });
      return pending.shift();
    },
  };
})()
