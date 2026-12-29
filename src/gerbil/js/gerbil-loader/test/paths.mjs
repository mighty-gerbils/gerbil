// Test the paths of Windows on any system, with drives X: and Y: that are directories here
import assert from 'assert/strict';
import fs from 'fs';
import os from 'os';
import path from 'path';
import { createGerbil } from 'gerbil-scheme';
import { moduleCode } from '../src/compile.js';
import { gerbilPaths } from '../src/paths.js';

const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'gerbil-loader-'));
process.on('exit', () => fs.rmSync(tmp, { recursive: true }));
const local = (file) => {
  // the compiler also looks at its own files, which have a drive on Windows
  if (process.platform === 'win32' && !/^[XY]:/.test(file)) return file;
  assert.match(file, /^[XY]:\\[^/]*$/);
  return path.join(tmp, file[0], ...file.slice(3).split('\\'));
};
const windowsFs = Object.fromEntries(['statSync', 'existsSync', 'readdirSync', 'readFileSync',
                                      'mkdirSync', 'writeFileSync', 'unlinkSync']
  .map((name) => [name, (file, ...rest) => fs[name](local(file), ...rest)]));
windowsFs.renameSync = (from, to) => fs.renameSync(local(from), local(to));
const { toGerbil, fromGerbil, importPath, disk } = gerbilPaths(path.win32, windowsFs);

assert.equal(toGerbil('C:\\my files\\a.ss'), '/C:/my files/a.ss');
assert.equal(toGerbil('C:/my files/a.ss'), '/C:/my files/a.ss');       // vite
assert.equal(toGerbil('c:\\x\\..\\a.ss'), '/C:/a.ss');
assert.equal(fromGerbil('/C:/my files/a.ss'), 'C:\\my files\\a.ss');
assert.equal(fromGerbil('/C:'), 'C:\\');
assert.equal(fromGerbil('/gerbil/lib/std.ssi'), '/gerbil/lib/std.ssi');
assert.equal(disk.statSync('/gerbil/lib', { throwIfNoEntry: false }), undefined);
assert.equal(disk.existsSync('/tmp'), false);
assert.equal(importPath('/C:/a/b.ss', '/C:/a/c.ss'), './c.ss');
assert.equal(importPath('/C:/a/b.ss', '/D:/a/c.ss'), 'D:/a/c.ss');

const unix = gerbilPaths(path.posix, fs);
assert.equal(unix.toGerbil('/a\\b/c.ss'), '/a\\b/c.ss');
assert.equal(unix.fromGerbil('/C:/a.ss'), '/C:/a.ss');
assert.equal(unix.importPath('/C:/a.ss', '/D:/b.ss'), '../D:/b.ss');
assert.equal(unix.disk, fs);

fs.mkdirSync(path.join(tmp, 'X', 'my files/lib'), { recursive: true });
fs.writeFileSync(path.join(tmp, 'X', 'my files/main.ss'),
                 '(import "lib/twice") (export f) (def (f x) (twice x))');
fs.writeFileSync(path.join(tmp, 'X', 'my files/lib/twice.ss'),
                 '(export twice) (defrules twice () ((_ e) (* 2 e)))');
const gerbil = await createGerbil({ disk });
const { sources, exports } = await gerbil.compileFile(toGerbil('X:\\my files\\main.ss'));
assert.deepEqual(Object.keys(exports), ['f']);
assert.deepEqual(Object.keys(sources).map(fromGerbil).sort(),
                 ['X:\\my files\\lib\\twice.ss', 'X:\\my files\\main.ss']);

// the code imports a file that it needs at runtime, also from another drive
const program = 'X:\\project\\src\\main.ss';
fs.mkdirSync(path.dirname(local(program)), { recursive: true });
fs.writeFileSync(local(program), '(import :helper) (export f) (def (f x) (twice x))');
for (const [lib, specifier] of [['X:\\lib', '../../lib/helper.ss'], ['Y:\\lib', 'Y:/lib/helper.ss']]) {
  const helper = `${lib}\\helper.ss`;
  fs.mkdirSync(local(lib), { recursive: true });
  fs.writeFileSync(local(helper), '(export twice) (def (twice x) (* 2 x))');
  const compiler = await createGerbil({ disk });
  await compiler.eval(`(add-load-path! ${JSON.stringify(toGerbil(lib))})`);
  const compiled = await compiler.compileFile(toGerbil(program), { macros: false });
  assert.deepEqual(Object.keys(compiled.sources).map(fromGerbil).sort(), [program, helper].sort());
  const files = [...moduleCode(toGerbil(program), compiled, importPath)
    .matchAll(/^import ("[^"]*\.ss");$/gm)].map((match) => JSON.parse(match[1]));
  assert.deepEqual(files, [specifier]);
  assert.equal(path.win32.resolve(path.win32.dirname(program), specifier), helper);
}

// the cache of compiled files has an entry for each file, and the next process uses it
const cache = toGerbil('X:\\my files\\cache');
const main = toGerbil('X:\\my files\\main.ss');
const compileCached = async () => {
  const other = await createGerbil({ disk });
  return (await other.compileFile(main, { macros: false, cache })).code;
};
const entries = () => fs.readdirSync(path.join(tmp, 'X', 'my files/cache/v1')).sort()
  .map((name) => [name, fs.statSync(path.join(tmp, 'X', 'my files/cache/v1', name)).mtimeMs]);
const first = await compileCached();
const kept = entries();
assert.equal(kept.length, 2);
assert.ok(kept.every(([name]) => name.endsWith('.json')));
assert.deepEqual(await compileCached(), first);
assert.deepEqual(entries(), kept);
console.log('paths ok');
process.exit();
