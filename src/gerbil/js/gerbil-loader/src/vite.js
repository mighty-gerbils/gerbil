// The plugin for vite and rollup
import fs from 'fs';
import path from 'path';
import { fileURLToPath, pathToFileURL } from 'url';
import { compile } from './compile.js';

// With { trim: true }, a build gets a gerbil.js with only what its code can call (see
// gerbil-scheme/trim). Which that is, is only known when all the modules are there: gerbil.js
// and gerbil-rest.js load as stubs, and renderChunk puts the trimmed code in their place,
// before the bundler minifies the chunks and names them by their hash.
const RUNTIME = 'gerbil-loader: the trimmed gerbil.js';
const REST = 'gerbil-loader: the trimmed gerbil-rest.js';
const stub = (mark) => `export default function () { return ${JSON.stringify(mark)}; }\n`;
// a stub as the bundler writes it, not minified: function name() { return "mark"; }
const stubIn = (mark) => new RegExp(
  String.raw`function(\s+[\w$]+)?\s*\(\s*\)\s*\{\s*return\s+${JSON.stringify(mark)};?\s*\}`, 'g');

const realpath = (file) => { try { return fs.realpathSync(file); } catch { return file; } };

// export default function (...) {...}, minified: the part after `function`
function afterFunction(code, what) {
  const m = code.match(/^export\s+default\s+function\s*(?=\()/);
  if (!m || !/\}\s*;?\s*$/.test(code)) throw new Error(`gerbil-loader: ${what} is not as expected`);
  return code.slice(m[0].length).replace(/;?\s*$/, '');
}

// all the code of the build, without the stubs: what will run on the runtime
async function trimFor(context, dist) {
  // by its file: the trim of the gerbil-scheme that the build has, even from a bundled config
  const { trimRuntime, missingNames } = await import(pathToFileURL(path.join(dist, 'trim.js')).href);
  const files = [];
  for (const id of context.getModuleIds()) {
    const text = context.getModuleInfo(id)?.code;
    if (text && !text.includes(RUNTIME) && !text.includes(REST)) files.push([id, text]);
  }
  const source = fs.readFileSync(path.join(dist, 'trim/gerbil.js'), 'utf8');
  const { code, rest, removed } = await trimRuntime(source, files.map(([, text]) => text),
                                                    { checked: true });
  const { missing } = missingNames(new Set(removed), files);
  if (missing.size) {
    throw new Error(`gerbil-loader: trim left out what the code names: ${
      [...missing].slice(0, 10).map(([name, { files: where }]) =>
        `${name} (${[...where][0]})`).join(', ')}`);
  }
  return { [RUNTIME]: afterFunction(code, 'gerbil.js'), [REST]: afterFunction(rest, 'gerbil-rest.js') };
}

/**
 * @param {{trim?: boolean, loadPath?: string[]}} [options] trim: in a build, leave out of
 *   gerbil.js what the bundle's code can't call (it goes to gerbil-rest.js, loaded only if
 *   something asks for it). loadPath: directories of packages to import from.
 */

// The Sec-Fetch-Dest of the requests that load a module
const scriptDests = new Set(['script', 'worker', 'sharedworker', 'serviceworker']);

// Vite's dev server only transforms a request for a file with an unknown
// extension, like .ss, if it has ?import or comes with Sec-Fetch-Dest: script.
// Browsers send Sec-Fetch-Dest only to https and localhost, so over plain http
// a <script type="module" src="./app.ss"> would get the Scheme source.
// This marks a GET of a .ss without a query of its own as an ?import.
function importScripts(req, res, next) {
  if (req.method !== 'GET' && req.method !== 'HEAD') return next();
  const url = new URL(req.url, 'http://localhost');
  if (!url.pathname.endsWith('.ss')) return next();
  if ([...url.searchParams.keys()].some(key => key !== 't')) return next();
  const dest = req.headers['sec-fetch-dest'];
  const script = dest ? scriptDests.has(dest) : !req.headers.accept?.includes('text/html');
  if (script) req.url += url.search ? '&import' : '?import';
  next();
}

export default function gerbil(options = {}) {
  const { trim = false } = options;
  let building = true;                  // rollup builds; vite says which
  let dist;                             // gerbil-scheme's, when trimming
  let trimmed;                          // a promise, once per build
  let replaced = 0;
  return {
    name: 'gerbil-loader',
    configResolved(config) { building = config.command === 'build'; },
    async buildStart() {
      dist = undefined;
      if (trim && building) {
        // the gerbil-scheme that the code of the build imports, which may not be this one's
        const resolved = (await this.resolve('gerbil-scheme/runtime'))?.id
          ?? fileURLToPath(import.meta.resolve('gerbil-scheme/runtime'));
        dist = realpath(path.dirname(resolved.split('?')[0]));
      }
      trimmed = undefined;
      replaced = 0;
    },
    load: {
      order: 'pre',
      handler(id) {
        if (!dist) return null;
        const file = realpath(id.split('?')[0]);
        if (file === path.join(dist, 'gerbil.js')) return stub(RUNTIME);
        if (file === path.join(dist, 'gerbil-rest.js')) return stub(REST);
        return null;
      }
    },
    configureServer(server) {
      server.middlewares.use(importScripts);
    },
    async transform(source, id) {
      const file = id.split('?')[0];
      if (!file.endsWith('.ss')) return null;
      const { code, dependencies } = await compile(file, options);
      // vite has / in its paths on Windows too
      for (const file of dependencies) this.addWatchFile(file.replaceAll(path.sep, '/'));
      return { code, map: { mappings: '' } };
    },
    async renderChunk(code) {
      if (!dist || !(code.includes(RUNTIME) || code.includes(REST))) return null;
      trimmed ??= trimFor(this, dist);
      const texts = await trimmed;
      let result = code;
      for (const mark of [RUNTIME, REST]) {
        if (!result.includes(mark)) continue;
        let count = 0;
        result = result.replace(stubIn(mark), (_, name = '') => { count++; return `function${name}${texts[mark]}`; });
        if (count !== 1 || result.includes(mark)) {
          throw new Error(`gerbil-loader: the stub for ${mark.slice('gerbil-loader: the trimmed '.length)} is not as expected`);
        }
        replaced++;
      }
      return { code: result, map: null };
    },
    generateBundle() {
      if (dist && replaced === 0) this.warn('gerbil-loader: trim: there is no gerbil.js in this build');
    }
  };
}
