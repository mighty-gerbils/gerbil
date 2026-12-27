// A smaller gerbil.js for one program, from the command line (see src/trim.js). Opt in;
// dist/gerbil.js stays whole. gerbil-loader's plugin does this in a build: gerbil({ trim: true }).
//
//   node trim.mjs <out-dir> <root> ...
//
// A root is a file or a directory of .js and .mjs files: all the compiled code that will run
// on this runtime, such as a program's bundle and the modules of :std that it uses. This
// package's own code and that of gambit-scheme are always roots. The output is minified:
// <out-dir>/gerbil.js replaces dist/gerbil.js, and <out-dir>/gerbil-rest.js, what was left
// out, replaces dist/gerbil-rest.js. The input is dist/trim/gerbil.js, which the build leaves.
import fs from 'fs';
import path from 'path';
import { trimRuntime } from './dist/trim.js';

// the .js and .mjs files of roots, which are files or directories
export function rootFiles(roots) {
  return roots.flatMap((root) => fs.statSync(root).isDirectory()
    ? fs.readdirSync(root, { recursive: true }).filter((f) => /\.m?js$/.test(f))
      .map((f) => path.join(root, f)).filter((f) => fs.statSync(f).isFile())
    : [root]);
}

const here = import.meta.dirname;
export const ownRoots = [path.join(here, 'src'), path.join(here, '../gambit/gambit-scheme/src')];

if (process.argv[1] && path.resolve(process.argv[1]) === import.meta.filename) {
  const [output, ...roots] = process.argv.slice(2);
  if (!output) {
    console.error('usage: node trim.mjs <out-dir> <root> ...');
    process.exit(2);
  }
  const source = fs.readFileSync(path.join(here, 'dist/trim/gerbil.js'), 'utf8');
  const texts = rootFiles([...ownRoots, ...roots]).map((file) => fs.readFileSync(file, 'utf8'));
  const { code, rest, kept, removed } = await trimRuntime(source, texts);
  fs.mkdirSync(output, { recursive: true });
  fs.writeFileSync(path.join(output, 'gerbil.js'), code);
  fs.writeFileSync(path.join(output, 'gerbil-rest.js'), rest);
  console.log(`${output}: gerbil.js ${code.length} bytes, gerbil-rest.js ${rest.length}; ` +
              `${kept.length} procedures kept, ${removed.length} left out`);
  if (process.env.TRIM_REMOVED) fs.writeFileSync(process.env.TRIM_REMOVED, removed.join('\n') + '\n');
}
