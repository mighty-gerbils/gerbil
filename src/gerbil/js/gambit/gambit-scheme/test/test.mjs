// pnpm test runs this twice, the second time with eval forbidden
import fs from 'fs';
import os from 'os';
import path from 'path';
import { pathToFileURL } from 'url';

const before = new Set(Reflect.ownKeys(globalThis));
const { createGambit } = await import('gambit-scheme');
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'gambit-scheme-'));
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

let output = '';
const gambit = await createGambit({ stdout: (text) => { output += text; },
                                    env: { NAME: 'value' } });
const { eval: evaluate, compile, load } = gambit;

await test('number', 3, () => evaluate('(+ 1 2)'));
await test('string', 'ab', () => evaluate('(string-append "a" "b")'));
await test('list', [1, 4, 9], () => evaluate('(define (sq x) (* x x)) (map sq (list 1 2 3))'));
await test('procedure', 144, async () => (await evaluate('sq'))(12));
await test('callback', [2, 3], async () =>
  (await evaluate('(lambda (f) (map f (list 1 2)))'))((n) => n + 1));
await test('promise', 5, async () =>
  (await evaluate('(lambda (f) (+ 1 (f)))'))(() => Promise.resolve(4)));
await test('error', Error, () => evaluate('(car 1)'));
await test('unbalanced', Error, () => evaluate('(+ 1'));
await test('environment', 'value', () => evaluate('(getenv "NAME")'));
await test('output', 'héllo\n', async () => {
  await evaluate('(display "héllo") (newline) (force-output)');
  return output;
});
await test('file', 7, async () => {
  gambit.fs.writeFileSync('/seven.scm', '(define seven 7)');
  return evaluate('(load "/seven.scm") seven');
});
await test('rename a directory', [false, '1', ['b']], async () => {
  await evaluate('(create-directory "/tmp/from") (create-directory "/tmp/from/a")');
  await evaluate('(with-output-to-file "/tmp/from/a/b" (lambda () (display 1)))');
  await evaluate('(rename-file "/tmp/from" "/tmp/to")');
  return [gambit.fs.existsSync('/tmp/from/a'), gambit.fs.readFileSync('/tmp/to/a/b'),
          gambit.fs.readdirSync('/tmp/to/a')];
});
await test('file modes', ['700', '644', '600'], async () => {
  await evaluate('(create-directory (list path: "/tmp/private" permissions: #o700))');
  await evaluate('(with-output-to-file "/tmp/private/a" (lambda () (display 1)))');
  await evaluate('(call-with-output-file (list path: "/tmp/private/b" permissions: #o600) (lambda (p) (display 1 p)))');
  return ['', '/a', '/b'].map((name) => (gambit.fs.statSync('/tmp/private' + name).mode & 0o777).toString(8));
});

const fib = '(define (fib n) (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2)))))';
await test('compile', 6765, async () => {
  await load(await importCode(await compile(fib, 'fib')));
  return evaluate('(fib 20)');
});
await test('compile a macro', [1, 2], async () => {
  await load(await importCode(await compile(
    '(define-macro (pair x y) `(list ,x ,y)) (define (g) (pair 1 2))', 'macro')));
  return evaluate('(g)');
});
await test('compile lists', true, async () => {
  const datum = `(1 (2 . 3) #(4 (5 6)) "_X(1,_X(" #\\( ${'(x) '.repeat(1500)} . end)`;
  const code = await compile(`(define datum '${datum})`, 'lists');
  await load(await importCode(code));
  return evaluate(`(equal? datum '${datum})`);
});
// The JavaScript in a module may have regular expressions, with quotes in them.
await test('compile a regular expression', ['a  b', [1, 2]], async () => {
  await load(await importCode(await compile(String.raw`
    (define (unstyle s) (##inline-host-expression "@host2scm@(@scm2host@(@1@).replace(/\\sstyle=\"([^\"]*)\"/g, ' '))" s))
    (define (pair x y) (list x y))`, 'regex')));
  return [await evaluate('(unstyle "a style=\\"x\\" b")'), await evaluate('(pair 1 2)')];
});
// A comment before a regular expression, or the condition of an if, doesn't make it a
// division: its text, here a runtime name and the start of a constant list, stays as it is.
// After a ) that isn't a condition, / divides.
await test('compile regular expressions after a comment and an if', [true, true, 4, true], async () => {
  const code = await compile(String.raw`
    (define (marked? s) (##inline-host-expression "@host2scm@((function (s) { return /* match */ /_R\\(_X\\(1,_X\\(/.test(s) })(@scm2host@(@1@)))" s))
    (define (quoted? s) (##inline-host-expression "@host2scm@((function (s) { var r = false; if (s) /\"_R/.test(s) && (r = true); return r })(@scm2host@(@1@)))" s))
    (define (half x) (##inline-host-expression "@host2scm@((@scm2host@(@1@)) / 2 / 1)" x))`, 'regex2');
  await load(await importCode(code));
  const names = code.match(/const \{([^}]*)\} = RTS\.names/)[1].split(',').map((name) => name.trim());
  return [await evaluate('(marked? "_R(_X(1,_X(")'), await evaluate('(quoted? "a\\"_R")'),
          await evaluate('(half 8)'),
          !names.includes('_R') && code.includes(String.raw`/_R\(_X\(1,_X\(/`)];
});
// After a postfix ++, / divides: _R is still a register (review of #1762)
await test('module, a division after x++', [5, 5], async () => {
  const { moduleFunction } = await import('gambit-scheme/module');
  return Promise.all(['x', 'x++'].map(async (x) =>
    (await importCode(`export default ${moduleFunction(`let x = 20; return ${x} / _R / 2;`, ['R'])};`))(
      { _R: 2, names: {} })));
});
await test('compile error', Error, () => compile('(define (x', 'bad'));
await test('compile after an error', true, async () =>
  (await compile('(define y 2)', 'good')).includes('export default'));
await test('compile concurrently', true, async () =>
  (await Promise.all([compile('(define a1 1)', 'a1'), compile('(define b1 1)', 'b1')]))
    .every((code, i) => code.includes(['a1', 'b1'][i])));

const other = await createGambit();
await test('separate', Error, () => other.eval('sq'));
await test('load a module twice', 55, async () => {
  await other.load(await importCode(await compile(fib, 'fib2')));
  return other.eval('(fib 10)');
});
await test('globals', [], () =>
  Reflect.ownKeys(globalThis).filter((name) => !before.has(name)).map(String));

fs.rmSync(tmp, { recursive: true });
console.log(failures ? `${failures} failed` : 'all passed');
process.exitCode = failures ? 1 : 0;
