// Make dist from src, from what gambit-scheme has in common with this package and from what
// ../build.sh left in $BUILD_DIR. This needs the dist of gambit-scheme.
import fs from 'fs';
import path from 'path';
import { pathToFileURL } from 'url';
import { minify } from '../gambit/gambit-scheme/minify.mjs';
import { buildLibrary } from './std.mjs';

if (!process.env.BUILD_DIR) throw new Error('set BUILD_DIR to the output directory of build.sh');
const build = path.resolve(process.env.BUILD_DIR);
const lib = path.join(build, 'lib');
const here = import.meta.dirname;
const dist = path.join(here, 'dist');
const read = (file) => fs.readFileSync(path.join(lib, file), 'utf8');

fs.rmSync(dist, { recursive: true, force: true });
fs.cpSync(path.join(here, 'src'), dist, { recursive: true });
for (const name of ['host.js', 'fs.js']) {
  fs.copyFileSync(path.join(here, '../gambit/gambit-scheme/dist', name), path.join(dist, name));
}
for (const name of ['LICENSE-APACHE-2.0.txt', 'LICENSE-LGPL.txt']) {
  fs.copyFileSync(path.join(here, '../../../..', name), path.join(here, name));
}
const { toModules } = await import(pathToFileURL(path.join(dist, 'modules.js')));

// the contents of the files of the library with paths that match
function readFiles(pattern) {
  return Object.fromEntries(
    fs.readdirSync(path.join(lib, 'gerbil'), { recursive: true }).sort()
      .map((file) => `gerbil/${file}`)
      .filter((file) => pattern.test(file))
      .map((file) => [file, read(file)]));
}

// the compiled code in directories of lib/static, by module path
function readCode(dirs, pattern) {
  return Object.fromEntries(
    dirs.flatMap((dir) => fs.readdirSync(path.join(lib, 'static', dir)).sort()
      .filter((file) => file.endsWith('.js'))
      .map((file) => [file.slice(0, -'.js'.length).replaceAll('__', '/'),
                      `static/${dir}/${file}`]))
      .filter(([module]) => pattern.test(module))
      .map(([module, file]) => [module, read(file)]));
}

const write = async (name, code) => fs.writeFileSync(path.join(dist, name), await minify(code));

const runtime = fs.readFileSync(path.join(build, 'gerbil-scheme/gerbil.js'), 'utf8');
await write('gerbil.js', runtime);
// for src/trim.js: the runtime unminified, and the minifier
fs.mkdirSync(path.join(dist, 'trim'));
fs.writeFileSync(path.join(dist, 'trim/gerbil.js'), runtime);
fs.copyFileSync(path.join(here, '../gambit/gambit-scheme/minify.mjs'), path.join(dist, 'minify.js'));
// the expander and the core library
const CORE = /^gerbil\/(?!compiler)/;
const CORE_INTERFACES = /^gerbil\/(base|core|runtime|expander)\b.*\.ssi$/;
await write('expander-modules.js', toModules({
  files: readFiles(CORE_INTERFACES), code: readCode(['linked', 'npm-linked'], CORE)
}));
// the compiler and the types for its optimizer
await write('compiler-modules.js', toModules({
  files: readFiles(/^gerbil\/(compiler\b.*\.ssi|(base|core|runtime|expander|compiler|builtin)\b.*\.ssxi)$/),
  code: readCode(['linked', 'repl-linked'], /^gerbil\/compiler/)
}));
await buildLibrary(lib, dist);
// the repl uses these too, see ../library.js, but it has the expander in repl.js
const repl = path.join(build, 'repl');
if (fs.existsSync(repl)) {
  const program = fs.readFileSync(path.join(build, 'repl.js'), 'utf8');
  fs.writeFileSync(path.join(repl, 'repl.js'), await minify(program));
  fs.writeFileSync(path.join(repl, 'core.js'), await minify(toModules({
    files: readFiles(CORE_INTERFACES), code: readCode(['linked'], CORE)
  })));
  fs.copyFileSync(path.join(dist, 'compiler-modules.js'), path.join(repl, 'compiler.js'));
  // std imports the expander modules that it loads from ../gerbil; they only run once, as the
  // expander in repl.js has them already
  for (const dir of ['std', 'gerbil']) {
    fs.rmSync(path.join(repl, dir), { recursive: true, force: true });
    fs.cpSync(path.join(dist, dir), path.join(repl, dir), { recursive: true });
  }
}
