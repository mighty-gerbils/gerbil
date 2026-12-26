// The compiler. Gerbil's own, in compiler-modules.js, turns Gerbil into Scheme, and the one
// in gambit-scheme turns that into JavaScript.

import { createGambit } from 'gambit-scheme';
import { phaseOf, toModules } from './modules.js';
import { compilerIdentity, openCache } from './compile-cache.js';

const OUTPUT = '/compile/lib/';
const CACHE = '/compile/cache/';    // what comes from the cache on the disk

// the paths of the files in a directory and the directories in it, relative to it
function listFiles(fs, dir, prefix = '') {
  return fs.readdirSync(dir + prefix).flatMap((name) => {
    const path = prefix + name;
    return fs.statSync(dir + path).isDirectory() ? listFiles(fs, dir, path + '/') : [path];
  });
}

// the directory of the gerbil.pkg for a file
function packageRoot(fs, file) {
  for (let dir = file; dir !== '';) {
    dir = dir.slice(0, dir.lastIndexOf('/'));
    if (fs.existsSync(`${dir}/gerbil.pkg`)) return dir || '/';
  }
  return false;
}

// The expander remembers the files that it has read. This makes it read them again when
// they, or files that they import, are different.
function trackSources({ fs, reloadSource }) {
  const sources = new Map();            // path -> { text, version, imports: path -> version }

  // returns the version of the file in the expander
  async function refresh(path, done = new Map()) {
    const source = sources.get(path);
    if (!source) return 0;
    if (done.has(path)) return done.get(path);
    const text = fs.readFileSync(path);
    let changed = text !== source.text;
    for (const [path, version] of source.imports) {
      if (await refresh(path, done) !== version) changed = true;
    }
    if (changed) {
      await reloadSource(path);
      source.text = text;
      source.version++;
      for (const path of source.imports.keys()) {
        source.imports.set(path, sources.get(path).version);
      }
    }
    done.set(path, source.version);
    return source.version;
  }

  // The versions of its imports that a file was last expanded with change only when refresh
  // expands it again. Here an import that it didn't have before gets the version there is
  // now, and one that it had keeps its own: that another file, new here, imports one changed
  // since doesn't make this one up to date with it.
  function record(files) {              // from moduleInfo
    for (const [path] of files) {
      if (!sources.has(path)) sources.set(path, { text: fs.readFileSync(path), version: 1 });
    }
    for (const [path, , ...imports] of files) {
      const source = sources.get(path);
      const before = source.imports ?? new Map();
      source.imports = new Map(imports.map((path) =>
        [path, before.get(path) ?? sources.get(path).version]));
    }
  }
  const version = (path) => sources.get(path)?.version ?? 0;
  const versions = () => new Map([...sources].map(([path, { version }]) => [path, version]));
  // a file from elsewhere than the expander, with its imports
  function adopt(path, imports) {
    sources.set(path, { text: fs.readFileSync(path), version: 1,
                        imports: new Map(imports.map((path) => [path, version(path)])) });
  }
  return { refresh, record, version, versions, adopt };
}

/** Add compile and compileFile to a Gerbil from runtime.js that has the expander. */
export async function createCompiler({ fs, load, eval: evaluate, compiler, disk }) {
  const { compileFile: compileToScheme, reloadSource, moduleInfo } = compiler;
  // Gambit's compiler and Gerbil's, loaded when something is compiled, not taken from the cache
  let compilers;
  const loadCompilers = () => compilers ??= Promise.all([
    createGambit(), import('./compiler-modules.js').then((modules) => load(modules.default))
  ]);
  const restored = new Map();           // file -> its id, for those from the cache
  const { refresh, record, version, adopt, versions } = trackSources({
    fs,
    async reloadSource(path) {
      await reloadSource(path);
      // the interface from the cache was also the module of its library path
      if (restored.has(path)) await evaluate(`(hash-put! gx#__module-registry
        (string->symbol ${JSON.stringify(`:${restored.get(path)}`)})
        (hash-get gx#__module-registry ${JSON.stringify(path)}))`);
    }
  });
  const compiled = new Map();           // path -> { version, optimize, macros, result }
  const keys = new Map();               // path -> { key, version }: its entry in the cache
  const pending = new Map();            // path -> what was read while it was expanded
  const interfaces = new Map();         // the .ssi of a file from the cache -> the file
  const fromCache = (path) => interfaces.get(path) ?? path;
  const moduleInfoOf = async (file) => {
    const [exports, sources] = await moduleInfo(file);
    return [exports, sources.map((paths) => [fromCache(paths[0]), paths[1], ...paths.slice(2).map(fromCache)])];
  };
  const identity = compilerIdentity(disk?.disk, import.meta.url, [
    'gerbil.js', 'expander-modules.js', 'compiler-modules.js', 'compile.js', 'compile-cache.js',
    'std/index.js'
  ]);

  // The optimizer only knows what a module has, such as the entry of a function without
  // its keywords, after compiling it, and doesn't forget it. So compile the files that a
  // file imports before it, unless they are compiled as they are now.
  async function compileNow(file, options, sharedCache) {
    const { optimize = true, macros = true } = options;
    // only for files on the disk: those in memory aren't recorded as inputs
    const cache = sharedCache && disk.disk.existsSync(file) ? sharedCache : undefined;
    if (cache && version(file) === 0) {
      const result = await restore(cache, file, optimize, macros);
      if (result) return result;
      // it changed: the files that it imported before may still be there
      for (const other of (await cache.read(file, { changed: true }))?.imports ?? []) {
        if (version(other) === 0) await restore(cache, other, optimize, macros);
      }
    }
    const before = versions();
    disk?.take();
    if (await refresh(file) === 0) {    // new: expand it for js, as compileToScheme would
      const root = packageRoot(fs, file);
      if (root) await evaluate(`(unless (member ${JSON.stringify(root)} (load-path))
                                  (add-load-path! ${JSON.stringify(root)}))`);
      await reloadSource(file);
    }
    // A file new here, or with a new import, was expanded with what the expander had of its
    // imports, which may be older than the files: refresh it until it is up to date.
    let sources;
    for (;;) {
      const now = version(file);
      [, sources] = await moduleInfoOf(file);
      record(sources);
      if (await refresh(file) === now) break;
    }
    if (cache) expanded(before, disk.take());
    const done = compiled.get(file);
    if (done?.version === version(file) && done.optimize === optimize) return withMacros(done, macros);
    const imports = sources.find(([path]) => path === file).slice(2);
    if (optimize || cache) {
      for (const other of imports) await compileNow(other, options, sharedCache);
    }
    disk?.take();
    const result = await compileOne(file, optimize, macros);
    compiled.set(file, { version: version(file), optimize, macros, result });
    if (cache) await keep(cache, file, imports, result);
    return result;
  }

  async function compileOne(file, optimize, macros) {
    const files = {};
    const scheme = {};
    await loadCompilers();
    try {
      await compileToScheme(file, packageRoot(fs, file), OUTPUT, optimize);
    } finally {
      // also after an error, as the next call must not see these
      for (const path of fs.existsSync(OUTPUT) ? listFiles(fs, OUTPUT) : []) {
        const text = fs.readFileSync(OUTPUT + path);
        fs.unlinkSync(OUTPUT + path);
        if (path.startsWith('static/')) continue;
        if (path.endsWith('.scm')) scheme[path.slice(0, -'.scm'.length)] = text;
        else files[path] = text;
      }
    }
    const [exports, sources] = await moduleInfoOf(file);
    const result = {
      files, code: {}, scheme, exports: Object.fromEntries(exports),
      id: sources.find(([path]) => path === file)[1],
      sources: Object.fromEntries(sources.map(([path, id]) => [path, id]))
    };
    return toJs(result, macros);
  }

  // The caller can keep either result. Adding macro code must not change an earlier one.
  async function withMacros(entry, macros) {
    if (entry.macros === macros) return entry.result;
    if (!macros) {
      const code = Object.fromEntries(
        Object.entries(entry.result.code).filter(([path]) => phaseOf(path) === 0));
      return { ...entry.result, code };
    }
    const result = await toJs({ ...entry.result, code: { ...entry.result.code } }, true);
    entry.result = result;
    entry.macros = true;
    return result;
  }

  // compile the Scheme to JavaScript, without the code for macros unless asked to
  async function toJs(result, macros) {
    for (const [path, text] of Object.entries(result.scheme)) {
      if (path in result.code || (!macros && phaseOf(path) > 0)) continue;
      const [gambit] = await loadCompilers();
      result.code[path] = await gambit.compileToJs(text, path.replaceAll('/', '__'));
    }
    return result;
  }

  // The same library name may resolve to a different file even when all the old files
  // are unchanged. Capture the ordered search path once, before expansion adds package
  // roots, and use the same cache for every import in this compilation.
  async function compileWithCache(file, options = {}) {
    if (!options.cache || !identity) return compileNow(file, options);
    const paths = (await evaluate('(load-path)')).filter((dir) => dir !== CACHE);
    const key = JSON.stringify([identity, options.optimize ?? true, paths]);
    const cache = openCache(disk.disk, options.cache, key);
    disk.record(true);
    try {
      return await compileNow(file, options, cache);
    } finally {
      disk.record(false);
    }
  }

  // Reads during expansion belong to all modules expanded then, except the sources of
  // other modules, which count through their import keys.
  function expanded(before, seen) {
    const now = versions();
    for (const [path, version] of now) {
      if (before.get(path) === version) continue;
      pending.set(path, new Map([...seen].filter(([other]) => other === path || !now.has(other))));
    }
  }

  async function keep(cache, file, imports, result) {
    const seen = pending.get(file);
    pending.delete(file);
    if (!seen) return;
    for (const [path, value] of disk.take()) if (!seen.has(path)) seen.set(path, value);
    for (const path of seen.keys()) if (/^\/(compile|gerbil)(\/|$)/.test(path)) seen.delete(path);
    const importKeys = {};
    for (const other of imports) {
      const kept = keys.get(other);
      if (kept?.version !== version(other)) return;
      importKeys[other] = kept.key;
    }
    const { files, code, scheme, exports, id, sources } = result;
    const key = await cache.write(file, seen, imports, importKeys,
                                  { files, code, scheme, exports, id, sources });
    if (key) keys.set(file, { key, version: version(file) });
  }

  // a file and what it imports from the cache, if all are there as they are now
  async function restore(cache, file, optimize, macros) {
    const entries = new Map();
    if (!await check(cache, file, entries) || !await install(file, entries, optimize)) return undefined;
    return withMacros(compiled.get(file), macros);
  }

  // the entry of a file that holds, with those of its imports, or of one in this process
  async function check(cache, file, entries) {
    if (entries.has(file)) return entries.get(file);
    entries.set(file, undefined);       // in a circle
    let entry;
    if (version(file) !== 0) {
      const kept = keys.get(file);
      entry = kept && await refresh(file) === kept.version ? { key: kept.key } : undefined;
    } else {
      entry = await cache.read(file);
      for (const other of entry?.imports ?? []) {
        if ((await check(cache, other, entries))?.key !== entry.importKeys[other]) {
          entry = undefined;
          break;
        }
      }
    }
    entries.set(file, entry);
    return entry;
  }

  // give the expander the interface of a file from the cache, and the code of all phases,
  // which load-module finds in CACHE (the end of the load path), after those of its imports
  let cacheOnLoadPath = false;
  async function install(file, entries, optimize) {
    if (version(file) !== 0) return true;
    const { result, imports, key } = entries.get(file);
    for (const other of imports) if (!await install(other, entries, optimize)) return false;
    try {
      if (!cacheOnLoadPath) {
        await evaluate(`(set-load-path! (append (load-path) (list ${JSON.stringify(CACHE)})))`);
        cacheOnLoadPath = true;
      }
      const root = packageRoot(fs, file);
      if (root) await evaluate(`(unless (member ${JSON.stringify(root)} (load-path))
                                  (add-load-path! ${JSON.stringify(root)}))`);
      for (const [path, text] of Object.entries(result.files)) fs.writeFileSync(CACHE + path, text);
      for (const [path, text] of Object.entries(result.scheme)) fs.writeFileSync(`${CACHE}${path}.scm`, text);
      // as the interface imports them by library path, also for files without a package
      const library = (id) => `(string->symbol ${JSON.stringify(`:${id}`)})`;
      const registered = imports.map((other) => `(unless (hash-get registry ${library(result.sources[other])})
        (hash-put! registry ${library(result.sources[other])} (hash-get registry ${JSON.stringify(other)})))`);
      const ssi = `${CACHE}${result.id}.ssi`;
      await evaluate(`(let (registry gx#__module-registry)
        ${registered.join('\n')}
        (let (ctx (gx#import-module ${JSON.stringify(ssi)}))
          (hash-put! registry ${JSON.stringify(file)} ctx)
          (hash-put! registry ${library(result.id)} ctx)))`);
      interfaces.set(ssi, file);
      restored.set(file, result.id);
    } catch {
      return false;                     // then it is expanded and compiled
    }
    adopt(file, imports);
    keys.set(file, { key, version: version(file) });
    const macros = Object.keys(result.scheme).every((path) => path in result.code);
    compiled.set(file, { version: version(file), optimize, macros, result });
    return true;
  }

  // the compiler isn't reentrant, so compile one module after the other
  let last = Promise.resolve();
  const compileFile = (file, options) => {
    const result = last.then(() => compileWithCache(file, options));
    last = result.catch(() => {});
    return result;
  };

  let count = 0;
  const compile = async (code, name = 'module', options) => {
    const file = `/compile/${count++}/${name}.ss`;
    fs.writeFileSync(file, code);
    return toModules(await compileFile(file, options));
  };
  return { compile, compileFile };
}
