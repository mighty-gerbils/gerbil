// The compiler. Gerbil's own, in compiler-modules.js, turns Gerbil into Scheme, and the one
// in gambit-scheme turns that into JavaScript.

import { createGambit } from 'gambit-scheme';
import compilerModules from './compiler-modules.js';
import { phaseOf, toModules } from './modules.js';

const OUTPUT = '/compile/lib/';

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
  return { refresh, record, version };
}

/** Add compile and compileFile to a Gerbil from runtime.js that has the expander. */
export async function createCompiler({ fs, load, eval: evaluate, compiler }) {
  const { compileFile: compileToScheme, reloadSource, moduleInfo } = compiler;
  const [gambit] = await Promise.all([createGambit(), load(compilerModules)]);
  const { refresh, record, version } = trackSources({ fs, reloadSource });
  const compiled = new Map();           // path -> { version, optimize, macros, result }

  // The optimizer only knows what a module has, such as the entry of a function without
  // its keywords, after compiling it, and doesn't forget it. So compile the files that a
  // file imports before it, unless they are compiled as they are now.
  async function compileNow(file, options = {}) {
    const { optimize = true, macros = true } = options;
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
      [, sources] = await moduleInfo(file);
      record(sources);
      if (await refresh(file) === now) break;
    }
    const before = compiled.get(file);
    if (before?.version === version(file) && before.optimize === optimize) {
      return withMacros(before, macros);
    }
    if (optimize) {
      for (const other of sources.find(([path]) => path === file).slice(2)) {
        await compileNow(other, options);
      }
    }
    const result = await compileOne(file, optimize, macros);
    compiled.set(file, { version: version(file), optimize, macros, result });
    return result;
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
      result.code[path] = await gambit.compileToJs(text, path.replaceAll('/', '__'));
    }
    return result;
  }

  async function compileOne(file, optimize, macros) {
    const files = {};
    const scheme = {};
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
    const [exports, sources] = await moduleInfo(file);
    return toJs({
      files, code: {}, scheme, exports: Object.fromEntries(exports),
      id: sources.find(([path]) => path === file)[1],
      sources: Object.fromEntries(sources.map(([path, id]) => [path, id]))
    }, macros);
  }

  // the compiler isn't reentrant, so compile one module after the other
  let last = Promise.resolve();
  const compileFile = (file, options) => {
    const result = last.then(() => compileNow(file, options));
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
