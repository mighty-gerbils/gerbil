// The time of a call with js-sync of :std/js, against the others, in ns per call:
//   node test/sync-bench.mjs [file.ss]
// It uses the module of sync.mjs, sync.ss by default. Each round warms up first; the
// first round is for the JIT, the second is the result.
import fs from 'fs';
import path from 'path';
import { compile } from '../src/compile.js';

const source = path.resolve(process.argv[2] ?? path.join(import.meta.dirname, 'sync.ss'));
const tmp = fs.mkdtempSync(path.join(import.meta.dirname, 'tmp-'));
process.on('exit', () => fs.rmSync(tmp, { recursive: true }));
fs.writeFileSync(path.join(tmp, 'sync.ss'), fs.readFileSync(source));
fs.writeFileSync(path.join(tmp, 'sync.ss.mjs'), (await compile(path.join(tmp, 'sync.ss'))).code);
const m = await import(path.join(tmp, 'sync.ss.mjs'));

const results = [];
async function bench(name, n, run) {
  await run(Math.max(1000, n / 10));
  const start = performance.now();
  await run(n);
  results.push([name, (performance.now() - start) * 1e6 / n, n]);
}

const jsAdd = (a, b) => a + b;
let sink = 0;
for (let round = 1; round <= 2; round++) {
  results.length = 0;
  await bench('a function of JavaScript', 1e7, (n) => { for (let i = 0; i < n; i++) sink += jsAdd(i, 1); });
  await bench('js-sync (lambda (a b) (+ a b))', 1e6, (n) => { for (let i = 0; i < n; i++) sink += m.syncAdd(i, 1); });
  await bench('js-sync (lambda () #f)', 1e6, (n) => { for (let i = 0; i < n; i++) sink += m.syncNoop() ? 1 : 0; });
  await bench('js-sync of a string function', 1e6, (n) => { for (let i = 0; i < n; i++) sink += m.syncShout('ab').length; });
  await bench('the procedure, await one at a time', 2e4, async (n) => { for (let i = 0; i < n; i++) sink += await m.add(i, 1); });
  await bench('the procedure, 1000 promises at once', 2e4, async (n) => {
    for (let i = 0; i < n; i += 1000) {
      sink += (await Promise.all(Array.from({ length: 1000 }, (_, j) => m.add(i, j)))).length;
    }
  });
  await bench('a call in Gerbil, in a loop (async)', 1e7, (n) => m.schemeCallLoop(n));
  await bench('a call in Gerbil, in a loop (js-sync)', 1e7, (n) => { m.syncCallLoop(n); });
}
for (const [name, ns, n] of results) {
  console.log(name.padEnd(40), `${ns.toFixed(1).padStart(8)} ns/call`, `(n=${n})`);
}
if (sink === 0) console.log('');
process.exit();
