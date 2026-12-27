// pnpm test runs this twice, the second time with eval forbidden
import fs from 'fs';
import os from 'os';
import path from 'path';
import { fileURLToPath, pathToFileURL } from 'url';

const before = new Set(Reflect.ownKeys(globalThis));
const { createGerbil } = await import('gerbil-scheme');
const { createGerbil: createRuntime } = await import('gerbil-scheme/runtime');
const { addExpander } = await import('gerbil-scheme/expander');
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'gerbil-scheme-'));
let failures = 0;

async function test(name, expected, run) {
  let result;
  try { result = await run(); } catch (exn) { result = exn; }
  const ok = expected === Error ? result instanceof Error
    : JSON.stringify(result) === JSON.stringify(expected);
  if (!ok) failures++;
  console.log(ok ? 'ok  ' : 'FAIL', name, ok ? '' : result);
}

// what a bundler or a <script type="module"> does with the output of the compiler
async function importCode(code) {
  const file = path.join(tmp, `${Math.random()}.mjs`);
  fs.writeFileSync(file, code);
  return (await import(pathToFileURL(file))).default;
}

const sample = (version) => `package: smoke
(export #t)
(def version ${version})
(def (fib n) (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2)))))
(defrules my-or () ((_ a b) (let (t a) (if t t b))))
(defsyntax (count-args stx) (syntax-case stx () ((_ . xs) (stx-length #'xs))))
(defclass Counter (n))
(defmethod {bump! Counter}
  (lambda (self k) (set! (@ self n) (+ k (@ self n))) (@ self n)))
(def (kw a b: (b 2)) (+ a b))`;

let output = '';
const gerbil = await createGerbil({ stdout: (text) => { output += text; },
                                    env: { NAME: 'value' } });
const { eval: evaluate, compile } = gerbil;

await test('list', [1, 4, 9], () => evaluate('(def (sq x) (* x x)) (map sq [1 2 3])'));
await test('procedure', 144, async () => (await evaluate('sq'))(12));
await test('callback', [2, 3], async () =>
  (await evaluate('(lambda (f) (map f [1 2]))'))((n) => n + 1));
await test('procedure and back', [1, 4], async () =>
  (await evaluate('(lambda (f) (map f [1 2]))'))(await evaluate('sq')));
await test('error', Error, () => evaluate('(car 1)'));
await test('syntax error', true, () =>
  evaluate('(if)').then(() => false, (exn) => exn.message.includes('form:   (if)')));
await test('environment', 'value', () => evaluate('(getenv "NAME")'));
await test('output', 'héllo\n', async () => {
  await evaluate('(displayln "héllo") (force-output)');
  return output;
});
await test('file', 'hello', async () => {
  gerbil.fs.writeFileSync('/hello.ss', '(def greeting "hello")');
  return evaluate('(load "/hello.ss") greeting');
});

const code = await compile(sample(1), 'sample');
const module = await importCode(code);
await test('compile again', true, async () =>
  (await importCode(await compile(sample(2), 'sample'))) !== module);
await test('compile error', Error, () => compile('(def (x', 'bad'));

const tests = `(import :smoke/sample)
  [version (fib 20) (let (t 5) (my-or #f t)) (count-args a b c) {bump! (Counter n: 1) 41}
   (kw 1) (kw 1 b: 5)]`;
const results = (version) => [version, 6765, 5, 3, 42, 3, 6];
await test('load', results(1), async () => {
  await gerbil.load(module);
  return evaluate(tests);
});
await test('compile a module that imports', 110, async () => {
  await gerbil.load(await importCode(await compile(
    '(import :smoke/sample) (export twice) (def (twice x) (my-or #f (* 2 (fib x))))',
    'user')));
  return evaluate('(import :user) (twice 10)');
});
await test('a changed module', results(2), async () => {
  const other = await createGerbil();
  await other.load(await importCode(await compile(sample(2), 'sample')));
  return other.eval(tests);
});
await test('not optimized', results(3), async () => {
  const other = await createGerbil();
  await other.load(await importCode(
    await compile(sample(3), 'sample', { optimize: false })));
  return other.eval(tests);
});
// the code for macros when it is asked for, also later for a file that was compiled without
const { phaseOf, toModules } = await import('gerbil-scheme/module');
const forMacros = (compiled) => Object.keys(compiled.code).some((path) => phaseOf(path) > 0);
const separate = await createGerbil();
separate.fs.writeFileSync('/macros/sample.ss', sample(4));
const withoutMacros = await separate.compileFile('/macros/sample.ss', { macros: false });
await test('without the code for macros', false, () => forMacros(withoutMacros));
await test('and with it', [true, results(4)], async () => {
  const compiled = await separate.compileFile('/macros/sample.ss');
  const other = await createGerbil();
  await other.load(await importCode(toModules(compiled)));
  return [forMacros(compiled), await other.eval(tests)];
});

await test('asking for macros leaves runtime-only results alone', [false, false], async () => {
  const again = await separate.compileFile('/macros/sample.ss', { macros: false });
  return [forMacros(withoutMacros), forMacros(again)];
});

await test('library', ['{"a":[1,2]}', '2024-02-29', 'ba7816bf'], () => evaluate(`
  (import :std/encoding/json :std/time/date :std/crypto/digest :std/encoding/hex)
  [(json->string (hash ("a" [1 2])))
   (date->string (seconds->date 1709208000) "%Y-%m-%d")
   (substring (hex-encode (sha256 (string->utf8 "abc"))) 0 8)]`));
await test('library macros', [1, 4, 9], () =>
  evaluate('(import :std/iter) (for/collect (x (in-range 1 4)) (* x x))'));
await test('target', 1, () => evaluate('(cond-expand (,(compilation-target? js) 1) (else 2))'));
await test('not in the library', Error, () => evaluate('(import :std/does/not/exist)'));
await test('compile with the library', '[6]', async () => {
  await gerbil.load(await importCode(await compile(`
    (import :std/iter :std/encoding/json) (export sum)
    (def (sum . xs) (json->string [(for/fold (r 0) (x xs) (+ r x))]))`, 'uses-std')));
  return evaluate('(import :uses-std) (sum 1 2 3)');
});

const runtime = await createRuntime();
await test('runtime', [6765, 6], async () => {
  await runtime.load(module);
  return runtime.eval(
    '(load-module "smoke/sample") (list (smoke/sample#fib 20) (smoke/sample#kw 1 b: 5))');
});
await test('import in JavaScript', 6765, async () =>
  (await runtime.import(module)).fib(20));
await test('library without the expander', 'YWJj', async () => {
  await runtime.load((await import('gerbil-scheme/std/encoding/base64')).default);
  return runtime.eval(
    '(load-module "std/encoding/base64") (std/encoding/base64#u8vector->base64-string (string->utf8 "abc"))');
});
await test('runtime error', Error, () => runtime.eval('(car 1)'));
// the types of a module are for the expander, as its macros: in <path>.macros.js only
await test('types with the macros', [false, true], async () => [
  'std/encoding/base64~0~types' in (await import('gerbil-scheme/std/encoding/base64')).default.modules,
  'std/encoding/base64~0~types' in
    (await import('gerbil-scheme/std/encoding/base64.macros')).default.modules
]);

// A load or a fetch that failed is done again, and fetches at the same time ask once
const base64 = async () => (await import('gerbil-scheme/std/encoding/base64')).default;
const useBase64 =
  '(load-module "std/encoding/base64") (std/encoding/base64#u8vector->base64-string (string->utf8 "abc"))';
await test('a failed fetch is tried again', ['YWJj', 2], async () => {
  let calls = 0;
  const other = await createRuntime({ library: async (path) => {
    calls++;
    if (calls === 1) throw new Error('offline');
    return path === 'std/encoding/base64' ? base64() : undefined;
  } });
  const first = await other.eval(useBase64).then(() => 'loaded', () => 'failed');
  if (first !== 'failed') return first;
  return [await other.eval(useBase64), calls];
});
await test('a failed write is done again', 'YWJj', async () => {
  const other = await createRuntime();
  const write = other.fs.writeFileSync;
  other.fs.writeFileSync = () => { throw new Error('disk full'); };
  const first = await other.load(await base64()).then(() => 'loaded', () => 'failed');
  other.fs.writeFileSync = write;
  if (first !== 'failed') return first;
  await other.load(await base64());
  return other.eval(useBase64);
});
await test('fetches at the same time ask once', ['YWJj', 1], async () => {
  let calls = 0;
  const other = await createRuntime({ library: async (path) => {
    calls++;
    await new Promise((resolve) => setTimeout(resolve, 50));
    return path === 'std/encoding/base64' ? base64() : undefined;
  } });
  const result = await other.eval(`
    (let ((a (spawn (lambda () (load-module "std/encoding/base64"))))
          (b (spawn (lambda () (load-module "std/encoding/base64")))))
      (thread-join! a) (thread-join! b)
      (std/encoding/base64#u8vector->base64-string (string->utf8 "abc")))`);
  return [result, calls];
});
await test('add the expander', results(1), async () => {
  await addExpander(runtime);
  return runtime.eval(tests);
});
await test('separate', Error, () => runtime.eval('sq'));
// A trimmed runtime that no build checked searches compiled code that it loads for what it
// left out, and loads gerbil-rest.js first if the code names some. A comment before a regular
// expression with a quote in it doesn't hide the name after it. Eval goes on without a
// gerbil-rest.js, but not past an error in defining what it has.
await test('trimmed, unchecked loads find a name after a regular expression', [true, 1, 1, 1, 'broken rest'], async () => {
  const { trim } = await import('gerbil-scheme/trim');
  const dist = path.dirname(fileURLToPath(import.meta.resolve('gerbil-scheme/runtime')));
  const dir = path.join(import.meta.dirname, `trimmed-${process.pid}`);
  fs.mkdirSync(dir);
  try {
    for (const file of ['runtime.js', 'host.js', 'fs.js']) fs.copyFileSync(path.join(dist, file), path.join(dir, file));
    const { code, rest, removed } = trim(fs.readFileSync(path.join(dist, 'trim/gerbil.js'), 'utf8'), new Set());
    fs.writeFileSync(path.join(dir, 'gerbil.js'), code);
    fs.writeFileSync(path.join(dir, 'rest.js'), rest);
    fs.writeFileSync(path.join(dir, 'gerbil-rest.js'), `import define from './rest.js';
export default (scope) => { if (globalThis.process.env.GERBIL_TEST_BREAK) throw new Error('broken rest'); globalThis.process.env.GERBIL_TEST_REST = String(Number(globalThis.process.env.GERBIL_TEST_REST ?? 0) + 1); return define(scope); };`);
    const { createGerbil: createTrimmed } = await import(pathToFileURL(path.join(dir, 'runtime.js')));
    const loads = async (body) => {
      delete process.env.GERBIL_TEST_REST;
      const compiled = await importCode(`export default { id: 'hide', files: {}, exports: {},
  modules: { 'hide/m': (RTS) => { const x = {}; ${body} } } };`);
      await (await createTrimmed()).load(compiled);
      return Number(process.env.GERBIL_TEST_REST ?? 0);
    };
    return [removed.includes('fxabs'),
            await loads('return /"/.test(x) && x.fxabs(-42) && "done";'),
            await loads('return /* match */ /"/.test(x) && x.fxabs(-42) && "done";'),
            await loads('let y = 20; return y++ / x.fxabs(-42) / 2;'),
            await (async () => {
              process.env.GERBIL_TEST_BREAK = '1';
              return (await createTrimmed()).eval('(+ 1 2)').then(() => 'no error', (exn) => exn.message);
            })()];
  } finally {
    delete process.env.GERBIL_TEST_REST;
    delete process.env.GERBIL_TEST_BREAK;
    fs.rmSync(dir, { recursive: true, force: true });
  }
});
await test('no new globals', [], () =>
  Reflect.ownKeys(globalThis).filter((key) => !before.has(key)).map(String));

fs.rmSync(tmp, { recursive: true });
console.log(failures ? `${failures} FAILED` : 'all passed');
process.exitCode = failures ? 1 : 0;
