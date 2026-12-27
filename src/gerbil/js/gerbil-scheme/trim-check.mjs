// Check a gerbil.js made by trim.mjs against the compiled code that will run on it: it
// fails, and lists them, when that code names a global that was left out (see src/trim.js).
//
//   node trim-check.mjs <gerbil.js from trim.mjs> <file or directory> ...
//
// The code is the output of gsc as compiled modules have it, minified or not: a module
// takes the runtime's names from `RTS.names`, as `let {_g: f, _e: x, _i: l, ...} = RTS.names`,
// and names a global as `f["name"]` (a variable, or a call through _u) or `x["name"]` (a
// primitive that it calls directly; when that is missing, JavaScript throws a TypeError
// inside the trampoline, which leaves that Gerbil unusable). gerbil-loader's modules also
// name the globals that they export, which import-values looks up by name. Symbols aren't
// references, but (eval 'name) or ##global-var-ref can make them one: these are only counted.
//
// With gerbil-rest.js beside it, runtime.js loads what was left out before such code runs,
// so a name listed here costs a download, not an error; this check is for the build.
import fs from 'fs';
import path from 'path';
import { cutNames, missingNames } from './dist/trim.js';
import { rootFiles } from './trim.mjs';

if (process.argv[1] && path.resolve(process.argv[1]) === import.meta.filename) {
  const [runtime, ...roots] = process.argv.slice(2);
  if (!roots.length) {
    console.error('usage: node trim-check.mjs <trimmed gerbil.js> <file or directory> ...');
    process.exit(2);
  }
  const cut = cutNames(fs.readFileSync(runtime, 'utf8'));
  const { missing, symbols, totals, checked } = missingNames(cut, rootFiles(roots)
    .map((file) => [path.relative(process.cwd(), file), fs.readFileSync(file, 'utf8')]));
  console.log(`${checked} files: ${totals.global.size} globals, ${totals.entry.size} primitives, ` +
              `${totals.export.size} exports named; ${cut.size} procedures left out of ${runtime}`);
  if (symbols.size) {
    console.log(`${symbols.size} symbols name a procedure left out (only a problem for eval ` +
                `or ##global-var-ref): ${[...symbols].sort().slice(0, 20).join(' ')}` +
                (symbols.size > 20 ? ' ...' : ''));
  }
  if (missing.size) {
    console.log(`MISSING: ${missing.size} names that the code uses were left out:`);
    for (const [name, { kinds, files: where }] of [...missing].sort()) {
      console.log(`  ${name}  (${[...kinds].join(', ')}) in ${[...where].slice(0, 3).join(', ')}` +
                  (where.size > 3 ? ` and ${where.size - 3} more` : ''));
    }
    process.exit(1);
  }
  console.log('ok: nothing that the code names was left out');
}
