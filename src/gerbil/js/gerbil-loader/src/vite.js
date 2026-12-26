// The plugin for vite and rollup
import { compile } from './compile.js';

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
  return {
    name: 'gerbil-loader',
    configureServer(server) {
      server.middlewares.use(importScripts);
    },
    async transform(source, id) {
      const file = id.split('?')[0];
      if (!file.endsWith('.ss')) return null;
      const { code, dependencies } = await compile(file, options);
      for (const file of dependencies) this.addWatchFile(file);
      return { code, map: { mappings: '' } };
    }
  };
}
