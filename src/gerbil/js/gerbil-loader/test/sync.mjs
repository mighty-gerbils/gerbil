// js-sync of :std/js, a synchronous call from JavaScript into Gerbil:
//   node test/sync.mjs [file.ss]
// test.mjs runs it in a process of its own, since a call that goes wrong can break the
// whole Gerbil, or crash the process later. The file is sync.ss by default.
// The cases that need the runtime to refuse blocking say skip when it can't.
import fs from 'fs';
import path from 'path';
import { pathToFileURL } from 'url';
import { compile } from '../src/compile.js';

const source = path.resolve(process.argv[2] ?? path.join(import.meta.dirname, 'sync.ss'));
// in this directory, so that the result finds gerbil-scheme
const tmp = fs.mkdtempSync(path.join(import.meta.dirname, 'tmp-'));
process.on('exit', () => fs.rmSync(tmp, { recursive: true }));
fs.writeFileSync(path.join(tmp, 'sync.ss'), fs.readFileSync(source));
fs.writeFileSync(path.join(tmp, 'sync.ss.mjs'), (await compile(path.join(tmp, 'sync.ss'))).code);
const m = await import(pathToFileURL(path.join(tmp, 'sync.ss.mjs')));

let failures = 0;
const crashes = [];
process.on('uncaughtException', (exn) => crashes.push(String(exn?.stack ?? exn)));
process.on('unhandledRejection', (exn) => crashes.push(String(exn?.stack ?? exn)));

function check(name, expected, result) {
  const ok = expected instanceof RegExp ? expected.test(result)
    : JSON.stringify(result) === JSON.stringify(expected);
  if (!ok) failures++;
  console.log(ok ? 'ok  ' : 'FAIL', name, ok ? '' : JSON.stringify(result)?.slice(0, 300));
}
// the value, or the message of the error
function call(f) {
  try { return f(); } catch (exn) { return exn instanceof Error ? `Error: ${exn.message}` : exn; }
}
async function test(name, expected, run) {
  let result;
  try { result = await run(); } catch (exn) { result = `Error: ${exn?.message ?? exn}`; }
  check(name, expected, result);
}
const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));
// a promise that doesn't settle means a broken scheduler
const timely = (promise) =>
  Promise.race([promise, sleep(5000).then(() => { throw new Error('no answer in 5 s'); })]);

// values
check('a function', 'function', typeof m.syncAdd);
check('not a promise', false, m.syncAdd(2, 3) instanceof Promise);
check('number', 5, m.syncAdd(2, 3));
check('flonum', 2.5, m.syncAdd(2, 0.5));
check('string', 'HELLO!', m.syncShout('hello'));
check('list', ['a', 'b', 'c'], m.syncWords('a b c'));
check('vector', [3, 3, 3], m.syncVector(3));
check('JavaScript inside', [42, 21], call(() => m.syncJs(21)));

// errors
const error = call(() => m.syncFail(42));
check('an error', /^Error: .*sync-fail: bad thing/s, error);
check('with its irritants', /42/, error);
check('a raised object', /^Error: .*oops/s, call(() => m.syncRaise('oops')));
// what JavaScript catches
function caught(f) {
  try { f(); return 'no exception'; } catch (exn) { return exn; }
}
async function rejected(promise) {
  try { await timely(promise); return 'no exception'; } catch (exn) { return exn; }
}
const jsError = new Error('of JavaScript');
jsError.status = 404;
check('a raised Error of JavaScript is itself', true, caught(() => m.syncRaise(jsError)) === jsError);
const jsValue = { status: 500 };
check('a raised value of JavaScript is itself', true, caught(() => m.syncRaise(jsValue)) === jsValue);
{
  const exn = caught(() => m.syncRaiseJs('made in Gerbil'));
  check('an Error made in Gerbil', [true, 'made in Gerbil'], [exn instanceof Error, exn.message]);
}
{
  const exn = caught(() => m.syncFail(42));
  check('an error is an Error with its message', [true, 'sync-fail: bad thing 42'],
        [exn instanceof Error, exn.message]);
  await test('and the exception', 'sync-fail: bad thing', () => m.exceptionMessage(exn.scheme));
}
check('an error of JavaScript that Gerbil caught', 'Error: of JavaScript',
      caught(() => m.syncRethrow(() => { throw jsError; })).message);
check('a call after raising', 4, m.syncAdd(2, 2));
check('a call after an error', 4, m.syncAdd(2, 2));

// Scheme -> JavaScript -> Scheme
check('nested', [107, 14, 14], call(() => m.syncNested((x) => m.syncAdd(x, 100), 7)));
check('nested twice', [['2!', 4, 4], 2, 2],
      call(() => m.syncNested((x) => m.syncNested((y) => m.syncShout(String(y)), x + 1), 1)));
check('an error inside', /sync-fail: bad thing/, call(() => m.syncNested((x) => m.syncFail(x), 3)));
check('caught inside', ['caught', 6, 6], call(() => m.syncNested((x) => {
  try { return m.syncFail(x); } catch (exn) { return 'caught'; }
}, 3)));
check('a call after nested ones', 42, m.syncAdd(20, 22));

// a function of JavaScript as an argument goes back to JavaScript as itself
const triple = (x) => x * 3;
check('an argument back in js', 16, call(() => m.syncArgJs(triple, 5)));
check('an argument back in js-call', 16, call(() => m.syncArgJsCall(triple, 5)));
check('a bound function back', 16, call(() => m.syncArgJs(triple.bind(null), 5)));
check('the same function', true, m.syncArgSame(triple) === triple);
await test('an argument back in js, async', 16, () => timely(m.asyncArgJs(triple, 5)));
await test('the same function, async', true, async () => (await timely(m.asyncArgSame(triple))) === triple);
check('a js-sync procedure as an argument', 50, call(() => m.syncProcArg((h, x) => h(x), 5)));
// null is #!absent, which isn't #f, and undefined is #!void
check('null', '#<absent>', m.syncShow(null));
check('undefined', '#!void', m.syncShow(undefined));
check('a call after arguments', 6, m.syncAdd(3, 3));

// parameters
check('a parameter', 'top', m.syncParam());
check('parameterize inside', ['inner', 'top'], m.syncParamInner());
check('parameterize does not leak', 'top', m.syncParam());
check('parameterize around a nested call', ['outer', 'outer'],
      call(() => m.syncNestedParam(() => m.syncParam())));
await test('parameterize in a thread of Gerbil', 'caller', () =>
  timely(m.callWithP('caller', () => m.syncParam())));
check('and none after it', 'top', m.syncParam());

// many calls, then asynchronous ones
{
  let sum = 0;
  for (let i = 0; i < 100_000; i++) sum += m.syncAdd(i, 1);
  check('100000 calls', 100_000 * 99_999 / 2 + 100_000, sum);
}
await test('async call', 3, () => timely(m.asyncAdd(1, 2)));
check('a promise rejects with a raised Error of JavaScript', true,
      (await rejected(m.asyncRaise(jsError))) === jsError);
check('or value of JavaScript', true, (await rejected(m.asyncRaise(jsValue))) === jsValue);
{
  const exn = await rejected(m.asyncRaiseJs('made in Gerbil'));
  check('an async Error made in Gerbil', [true, 'made in Gerbil'], [exn instanceof Error, exn.message]);
}
{
  const exn = await rejected(m.asyncFail(42));
  check('an async error is an Error with its message', [true, 'async-fail: bad thing 42'],
        [exn instanceof Error, exn.message]);
  await test('and the exception', 'async-fail: bad thing', () => m.exceptionMessage(exn.scheme));
}
check('a raised string', 'This object was raised: "oops"', (await rejected(m.asyncRaise('oops'))).message);
check('a raised null keeps its value', null, (await rejected(m.asyncRaise(null))).scheme);
check('an async error of JavaScript that Gerbil caught', 'Error: of JavaScript',
      (await rejected(m.asyncRethrow(() => { throw jsError; }))).message);
await test('thread-sleep!', 3, () => timely(m.asyncSleepAdd(1, 2)));
await test('threads and thread-join!', 45, () => timely(m.asyncThreadSum(10)));
await test('a promise', 42, () => timely(m.asyncPromise(41)));
await test('all at once', [2, 10, 6, 8], () => timely(Promise.all(
  [m.asyncSleepAdd(1, 1), m.asyncThreadSum(5), m.asyncAdd(3, 3), m.asyncPromise(7)])));
await test('from a thread of Gerbil', [43, 'after'], () => timely(m.callJs((x) => m.syncAdd(x, 1), 42)));
check('a call after async ones', 10, m.syncAdd(5, 5));

// a dynamic-wind that fails
{
  const before = await m.woundCount();
  check('dynamic-wind, an error', /wind fail/, call(() => m.syncWindFail()));
  await test('dynamic-wind, the after thunk', before + 1, () => m.woundCount());
}

// blocking, which the runtime refuses when it has the guard
const guarded = await m.isGuarded();
const wouldBlock = /would block/;
if (!guarded) {
  console.log('skip blocking: this gerbil-scheme has no setter for RTS.names._thread_save2,',
              'so js-sync can\'t see a thread switch');
} else {
  await test('other threads', true, () => timely(m.startOthers()));
  const ticks = await m.ticks();
  check('thread-sleep!', wouldBlock, call(() => m.syncSleep(1)));
  check('mutex-lock!', wouldBlock, call(() => m.syncLock()));
  check('thread-join!', wouldBlock, call(() => m.syncJoin()));
  check('a promise', wouldBlock, call(() => m.syncAwait()));
  check('an async function', wouldBlock, call(() => m.syncArgJs(async (x) => x, 5)));
  check('a call after blocking', 7, call(() => m.syncAdd(3, 4)));
  const throws = (f) => () => {
    try { return f(); } catch (exn) { return `threw ${exn instanceof Error} ${exn.message}`; }
  };
  for (const [name, f] of [['thread-sleep!', () => m.syncSleep(1)], ['mutex-lock!', m.syncLock],
                           ['thread-join!', m.syncJoin], ['a promise', m.syncAwait]]) {
    await test(`${name} from a thread of Gerbil`, /^threw true .*would block/s, async () =>
      (await timely(m.callJs(throws(f))))[0]);
  }
  const before = await m.woundCount();
  check('dynamic-wind, blocking', wouldBlock, call(() => m.syncWindSleep()));
  await test('dynamic-wind, the after thunk when blocking', before + 1, () => m.woundCount());
  await sleep(100);
  await test('the other threads still run', true, async () => (await m.ticks()) > ticks + 5);
  check('a call 100 ms later', 9, call(() => m.syncAdd(4, 5)));
  await test('thread-sleep! later', 3, () => timely(m.asyncSleepAdd(1, 2)));
  await test('threads later', 45, () => timely(m.asyncThreadSum(10)));
  await test('a promise later', 2, () => timely(m.asyncPromise(1)));
  await test('the threads that were waited for', ['holder', 'sleeper'], () => timely(m.stopOthers()));
}

// JavaScript that calls a procedure during a synchronous call: the calls run afterwards, and
// not on the stack of the synchronous call (the setter of _os_condvar_select_resume)
if (guarded) {
  check('calls from JavaScript', 'fired', call(() => m.syncFire()));
  check('a call after them', 3, call(() => m.syncAdd(1, 2)));
  // each queued call runs in a thread of its own, so wait for all three
  await test('the calls ran', 6, () => timely((async () => {
    let sum;
    while ((sum = await m.fired()) !== 6) await sleep(5);
    return sum;
  })()));
  await test('an async call after them', 3, () => timely(m.asyncSleepAdd(1, 2)));
  check('a call later', 5, call(() => m.syncAdd(2, 3)));
}

await sleep(100);
check('no crash', [], crashes);
console.log(failures ? `${failures} FAILED` : 'all ok');
process.exitCode = failures ? 1 : 0;
process.exit();
