// Compile files and import the results, as a bundler does
import fs from 'fs';
import path from 'path';
import { execFile } from 'child_process';
import { promisify } from 'util';
import loader from 'gerbil-loader';
import plugin from 'gerbil-loader/vite';

// in this directory, so that the results find gerbil-scheme
const tmp = fs.mkdtempSync(path.join(import.meta.dirname, 'tmp-'));
process.on('exit', () => fs.rmSync(tmp, { recursive: true }));
const write = (name, text) => {
  fs.mkdirSync(path.dirname(path.join(tmp, name)), { recursive: true });
  fs.writeFileSync(path.join(tmp, name), text);
};
// the cache of compiled files, see the tests of the cache at the end
process.env.GERBIL_LOADER_CACHE = path.join(tmp, 'cache');
let failures = 0;

async function test(name, expected, run) {
  let result;
  try { result = await run(); } catch (exn) { result = exn.message; }
  const ok = expected instanceof RegExp ? expected.test(result)
    : JSON.stringify(result) === JSON.stringify(expected);
  if (!ok) failures++;
  console.log(ok ? 'ok  ' : 'FAIL', name, ok ? '' : result);
}

const webpack = (name, options = {}) => new Promise((resolve, reject) => {
  const dependencies = [];
  loader.call({
    async: () => (error, code) => (error ? reject(error) : resolve({ code, dependencies })),
    addDependency: (file) => dependencies.push(path.relative(tmp, file)),
    resourcePath: path.join(tmp, name),
    getOptions: () => options
  }, '');
});

// compile a file and what it imports to .mjs files, and import it
async function build(name, options) {
  const { code } = await webpack(name, options);
  const relative = [...code.matchAll(/^import "(.*)\.ss";$/gm)].map((match) => match[1]);
  for (const other of relative) await build(path.join(path.dirname(name), `${other}.ss`), options);
  fs.writeFileSync(path.join(tmp, `${name}.mjs`),
                   code.replace(/^import "(.*\.ss)";$/gm, 'import "$1.mjs";'));
  return import(path.join(tmp, `${name}.mjs`));
}

write('basic.ss', `
(export fib greeting (rename: add-one add1) shout! string->words make-adder each
        (struct-out point) my-or x-y x->y table)
(def (fib n) (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2)))))
(def greeting "hello")
(def (add-one x) (+ x 1))
(def (shout! s) (string-append (string-upcase s) "!"))
(def (string->words s) (string-split s #\\space))
(def (make-adder n) (lambda (x) (+ x n)))
(def (each f xs) (map f (vector->list xs)))
(defstruct point (x y))
(defrules my-or () ((_ a b) (let (t a) (if t t b))))
(def x-y 1)
(def x->y 2)
(def table (make-hash-table))
`);
const basic = await build('basic.ss').catch((exn) => { console.log(exn); process.exit(1); });

write('library.ss', `
(import :std/encoding/json :std/iter)
(export to-json)
(def (to-json n) (call-with-output-string
                   (cut write-json <> (for/collect (x (in-range n)) (* x x)))))
`);
await test('library', '[0,1,4]', async () => (await build('library.ss')).toJson(3));

await test('names', ['add1', 'each', 'fib', 'greeting', 'isPoint', 'make-adder', 'make-point',
                     'makeAdder', 'makePoint', 'point-x', 'point-x-set!', 'point-y',
                     'point-y-set!', 'point::t', 'point?', 'pointT', 'pointX', 'pointXSet',
                     'pointY', 'pointYSet', 'shout', 'shout!', 'string->words', 'stringToWords',
                     'table', 'x->y', 'x-y', 'xToY', 'xY'],
           () => Object.keys(basic).sort());
await test('function', 6765, () => basic.fib(20));
await test('value', 'hello', () => basic.greeting);
await test('renamed', 2, () => basic.add1(1));
await test('camel case', 'HI!', () => basic.shout('hi'));
await test('both names', true, () => basic.shout === basic['shout!']);
await test('list', ['a', 'b'], () => basic.stringToWords('a b'));
await test('function that returns one', 6, async () => (await basic.makeAdder(5))(1));
await test('callback', [2, 4], () => basic.each((x) => x * 2, [1, 2]));
await test('a Gerbil function as callback', [5, 8], () => basic.each(basic.fib, [5, 6]));
await test('struct', [7, true, false], async () => {
  const point = await basic.makePoint(7, 8);
  return [await basic.pointX(point), await basic.isPoint(point), await basic.isPoint(1)];
});
await test('error', /PAIR|NUMBER|Argument/, () => basic.add1('x'));

// the code for macros, basic~1, and the types for the expander, basic~0~types, which run in
// phase 1 too, aren't in what the loader gives the bundler
await test('without the code for macros', [true, false, false], async () => {
  const { code } = await webpack('basic.ss');
  return [code.includes('"basic~0"'), code.includes('"basic~1"'), code.includes('~0~types')];
});
await test('a bundle without the types', [false, 13], async () => {
  const { rolldown } = await import('rolldown');
  write('bundle.mjs', "import { fib } from './basic.ss'; export const n = await fib(7);\n");
  const build = await rolldown({ input: path.join(tmp, 'bundle.mjs'), plugins: [plugin()],
                                 external: [/^gerbil-scheme/] });
  const { output } = await build.write({ file: path.join(tmp, 'bundle.out.mjs'), format: 'es' });
  return [output.some((chunk) => chunk.code?.includes('~0~types')),
          (await import(path.join(tmp, 'bundle.out.mjs'))).n];
});

// a package, with modules that import each other in both ways, and macros
write('app/gerbil.pkg', '(package: my/app)\n');
write('app/main.ss', `
(import "util/macros" :my/app/state)
(export run next! macro-state)
(def (run x) (twice (next!)) (list x (next!)))
(def macro-state (from-macro))
`);
write('app/state.ss', '(export next!) (def n 0) (def (next!) (set! n (+ n 1)) n)');
write('app/util/macros.ss', `
(export twice from-macro)
(defrules twice () ((_ e) (begin e e)))
(defrules from-macro () ((_) (helper 1)))
(def (helper x) (+ x 100))
`);
const app = await build('app/main.ss').catch((exn) => { console.log(exn); process.exit(1); });
await test('package', [['a', 3], 4, 101], async () =>
  [await app.run('a'), await app.next(), app.macroState]);
await test('shared state', 5, async () => (await build('app/state.ss')).next());
await test('dependencies', ['app/state.ss', 'app/util/macros.ss'], async () =>
  (await webpack('app/main.ss')).dependencies.sort());

// changes
write('app/util/macros.ss', `
(export twice from-macro)
(defrules twice () ((_ e) e))
(defrules from-macro () ((_) 'changed))
`);
await test('a changed macro', true, async () =>
  (await webpack('app/main.ss')).code.includes('"changed"'));
write('app/util/macros.ss', '(export twice');
await test('a broken import', /macros\.ss/, () => webpack('app/main.ss'));
write('app/util/macros.ss', `
(export twice from-macro)
(defrules twice () ((_ e) e))
(defrules from-macro () ((_) 'repaired))
`);
await test('a repaired import', true, async () =>
  (await webpack('app/main.ss')).code.includes('"repaired"'));
// a bundler compiles a file before those that it imports; the optimizer must still know them
write('kw/gerbil.pkg', '(package: kw)\n');
write('kw/cell.ss', `
(export cell-set!)
(def (cell-set! v i x style: (style #f)) (vector-set! v i (list x style)))
`);
write('kw/sheet.ss', `
(import "cell")
(export go)
(def (go x s) (let (v (make-vector 1 #f)) (cell-set! v 0 x style: s) (vector-ref v 0)))
`);
await test('an import is compiled first', true, async () =>
  (await webpack('kw/sheet.ss')).code.includes('kw/cell#cell-set!__%'));
await test('and runs', [1, 'bold'], async () => (await build('kw/sheet.ss')).go(1, 'bold'));
write('kw/cell.ss', `
(export cell-set!)
(def (cell-set! v i x . rest) (vector-set! v i (cons x rest)))
`);
await test('a changed import is compiled again', false, async () =>
  (await webpack('kw/sheet.ss')).code.includes('kw/cell#cell-set!__%'));

// A imports B and C imports A. After A, B changes and is compiled by itself, then C, new
// here, is compiled: A must still be compiled again against the B there is now (review of
// #1752).
write('order/gerbil.pkg', '(package: order)\n');
const cellWithStyle = `
(export cell-set!)
(def (cell-set! v i x style: (style #f)) (vector-set! v i (list x style)))
`;
write('order/b.ss', cellWithStyle);
write('order/a.ss', `
(import "b")
(export go)
(def (go x s) (let (v (make-vector 1 #f)) (cell-set! v 0 x style: s) (vector-ref v 0)))
`);
write('order/c.ss', `
(import "a")
(export go2)
(def (go2 x) (go x 'c))
`);
const keywordCall = async (name) => (await webpack(name)).code.includes('order/b#cell-set!__%');
await test('A, then B changes, then C, new: A again', [true, false], async () => {
  const before = await keywordCall('order/a.ss');
  write('order/b.ss', `
(export cell-set!)
(def (cell-set! v i x . rest) (vector-set! v i (cons x rest)))
`);
  await webpack('order/b.ss');
  await webpack('order/c.ss');
  return [before, await keywordCall('order/a.ss')];
});
write('bad.ss', '(export f) (def (f) (if))');
await test('compile error', /bad\.ss/, () => webpack('bad.ss'));

// packages that aren't built, from their directories
delete process.env.GERBIL_LOADPATH;
write('vendor/one/gerbil.pkg', '(package: vendor/one)\n');
write('vendor/one/sq.ss', '(export sq) (def (sq x) (* x x))');
write('vendor/two/gerbil.pkg', '(package: vendor/two)\n');
write('vendor/two/cube.ss', '(import :vendor/one/sq) (export cube) (def (cube x) (* x (sq x)))');
write('uses-one.ss', '(import :vendor/one/sq) (export f) (def (f x) (sq x))');
write('uses-two.ss', '(import :vendor/two/cube) (export g) (def (g x) (cube x))');
await test('a package not on the load path', /cannot find library module/, () => webpack('uses-one.ss'));
await test('load path', 9, async () =>
  (await build('uses-one.ss', { loadPath: [path.join(tmp, 'vendor/one')] })).f(3));
process.env.GERBIL_LOADPATH = path.join(tmp, 'vendor/two');
await test('GERBIL_LOADPATH', 8, async () => (await build('uses-two.ss')).g(2));
delete process.env.GERBIL_LOADPATH;

// the JavaScript in Gerbil code is compiled in, for pages with a policy that forbids eval; the
// pair of repeated characters and the others are encoded in different ways in the output of gsc
write('host.ss', `
(import :std/js)
(export run)
(def environment (js "[typeof exports, typeof gerbil, typeof std0, typeof _0, typeof $gerbil]"))
(def literal '#&"/*host-function*/(x) => x")
(def text "(x) => x")                   ; a string stays one
(def (run x)
  (js! "globalThis.queue = @1@; if (!globalThis.queued) { globalThis.queued = true; }" x)
  (list (js "@1@ * 2" x) (js "'é€😀aaaaaaaa' + @1@" x) (js "(await Promise.resolve(@1@)) + 1" x)
        (js-get (js-object prototype: x) "prototype") (js-call (js-global 'Math) "max" 1 x)
        (js-apply (js-global 'String) x) (js-get (js-new "Array" x) "length") \\(\\x + 1) text
        (js "typeof list") environment (unbox literal)))
`);
await test('without eval', [42, 'é€😀aaaaaaaa21', 22, 21, 21, '21', 21, 22, '(x) => x', 'undefined',
                            Array(5).fill('undefined'), '/*host-function*/(x) => x'], async () => {
  await build('host.ss');
  const { stdout } = await promisify(execFile)(process.execPath, [
    '--disallow-code-generation-from-strings', '--input-type=module', '-e',
    `const { run } = await import(${JSON.stringify(path.join(tmp, 'host.ss.mjs'))});
     console.log(JSON.stringify(await run(21))); process.exit();`]);
  return JSON.parse(stdout);
});

const watched = [];
const context = { addWatchFile: (file) => watched.push(path.relative(tmp, file)) };
await test('vite', true, async () =>
  (await plugin().transform.call(context, '', `${tmp}/app/main.ss?v=1`)).code
    .includes('"macroState"'));
await test('vite, files to watch', ['app/state.ss', 'app/util/macros.ss'], () => watched.sort());
await test('vite, another file', null, () => plugin().transform.call(context, '', '/a.js'));

// The cache: a later process takes what an earlier one compiled, as long as the files, those that
// they import and include, and the compiler are the same
const cache = path.join(tmp, 'cache-test');
const inProcess = async (...steps) => JSON.parse((await promisify(execFile)(
  process.execPath, [path.join(import.meta.dirname, 'cache.mjs'), JSON.stringify({ dir: tmp, cache, steps })],
  { timeout: 300_000 })).stdout);
// when the entry of a file was written
const written = (name) => {
  const dir = path.join(cache, 'v1');
  for (const file of fs.existsSync(dir) ? fs.readdirSync(dir) : []) {
    if (JSON.parse(fs.readFileSync(path.join(dir, file), 'utf8')).path === path.join(tmp, name)) {
      return fs.statSync(path.join(dir, file)).mtimeMs;
    }
  }
};
const cell = (word) => `
(export cell-set! from-cell data)
(include "data.scm")
(def (cell-set! v i x style: (style #f)) (vector-set! v i (list x style)))
(defrules from-cell () ((_) '${word}))
`;
write('cached/gerbil.pkg', '(package: cached)\n');
write('cached/data.scm', "(def data 'data-1)\n");
write('cached/cell.ss', cell('one'));
write('cached/sheet.ss', `
(import "cell")
(export go)
(def (go x s)
  (let (v (make-vector 1 #f))
    (cell-set! v 0 x style: s)
    [(vector-ref v 0) (symbol->string (from-cell)) (symbol->string data)]))
`);
const sheet = { file: 'cached/sheet.ss' };
const [first] = await inProcess(sheet);
await test('cache, the first process', [true, true], () =>
  [first.includes('"one"'), first.includes('cached/cell#cell-set!__%')]);
await test('cache, the next process takes it', [true, true], async () => {
  const before = [written('cached/sheet.ss'), written('cached/cell.ss')];
  const [code] = await inProcess(sheet);
  return [code === first,
          JSON.stringify([written('cached/sheet.ss'), written('cached/cell.ss')]) === JSON.stringify(before)];
});
await test('cache, and it runs', [[1, 'bold'], 'one', 'data-1'], async () =>
  (await build('cached/sheet.ss', { cache })).go(1, 'bold'));
await test('cache, a changed file, and its import from the cache', [true, true, true], async () => {
  write('cached/sheet.ss', `${fs.readFileSync(path.join(tmp, 'cached/sheet.ss'), 'utf8')}(def unused 1)\n`);
  const before = written('cached/cell.ss');
  const [code] = await inProcess(sheet);
  return [code !== first, code.includes('cached/cell#cell-set!__%'), written('cached/cell.ss') === before];
});
await test('cache, an import that changes in the same process', [true, true], async () => {
  const [before, after] = await inProcess(sheet, { write: 'cached/cell.ss', text: cell('two') }, sheet);
  return [before.includes('"one"'), after.includes('"two"')];
});
await test('cache, an import that changed before', [true, false], async () => {
  write('cached/cell.ss', cell('three'));
  const [code] = await inProcess(sheet);
  return [code.includes('"three"'), code.includes('"two"')];
});
await test('cache, an included file that changed', [true, false], async () => {
  write('cached/data.scm', "(def data 'data-2)\n");
  const [, code] = await inProcess(sheet, { file: 'cached/cell.ss' });
  return [code.includes('"data-2"'), code.includes('"data-1"')];
});

// Two directories providing the same library. Both remain on disk between builds.
await test('cache, a different load path', [true, true, false], async () => {
  for (const dir of ['left', 'right']) {
    write(`${dir}/gerbil.pkg`, '(package: provider)\n');
    write(`${dir}/words.ss`, `(export word) (defrules word () ((_) '${dir}))`);
  }
  write('consumer.ss', '(import :provider/words) (export result) (def result (word))');
  const from = (dir) => inProcess({ file: 'consumer.ss', loadPath: [path.join(tmp, dir)] });
  const [left] = await from('left');
  const [right] = await from('right');
  return [left.includes('"left"'), right.includes('"right"'), right.includes('"left"')];
});

// js-sync, in a process of its own, as a call that goes wrong can break the whole Gerbil
await test('js-sync', 'all ok', async () => {
  const { stdout, stderr } = await promisify(execFile)(
    process.execPath, [...(globalThis.Deno ? ['run', '-A'] : []), path.join(import.meta.dirname, 'sync.mjs')],
    { timeout: 120_000 }).catch((exn) => exn);
  console.log((stdout ?? '').replace(/^(?!all ok$)(.+)$/gm, '  $1').replace(/\n?all ok\n?$/, ''));
  const result = stdout?.match(/^(all ok|\d+ FAILED)$/m)?.[0];
  if (!result) console.log((stderr ?? '').slice(0, 3000));
  return result ?? 'no result';
});

console.log(failures ? `${failures} FAILED` : 'all ok');
process.exitCode = failures ? 1 : 0;
