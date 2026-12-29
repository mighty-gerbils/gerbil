// What the loaders for the bundlers have in common: compile a Gerbil file to a JavaScript
// module with the same exports
import fs from 'fs';
import os from 'os';
import path from 'path';
import { createGerbil } from 'gerbil-scheme';
import { modulesSource, phaseOf } from 'gerbil-scheme/module';
import { gerbilPaths } from './paths.js';

const { toGerbil, fromGerbil, importPath, disk } = gerbilPaths();
let gerbil;                             // a promise; all the files share this compiler
let output = '';                        // the messages of the compiler
const loadPath = new Set();             // the directories that are on its load path

/**
 * The directories of packages to import from, such as the checkout of :clan/xlsx: the
 * option, or else GERBIL_LOADPATH, separated by colons.
 */
export const loadPathOption = (option) =>
  (option ?? (process.env.GERBIL_LOADPATH ?? '').split(path.delimiter))
    .filter((dir) => dir).map((dir) => path.resolve(dir));

/**
 * The directory to keep compiled files in, so that the next build doesn't compile them again:
 * the option cache, or else GERBIL_LOADER_CACHE, or else node_modules/.cache/gerbil-loader in
 * the package of the working directory, or else gerbil-loader in XDG_CACHE_HOME or ~/.cache;
 * undefined without a cache, with false, '' or 'false'.
 */
export function cacheOption(option = process.env.GERBIL_LOADER_CACHE) {
  if (option === false || option === '' || option === 'false') return undefined;
  if (typeof option === 'string') return path.resolve(option);
  for (let dir = process.cwd(); ; dir = path.dirname(dir)) {
    if (fs.existsSync(path.join(dir, 'package.json'))) {
      return path.join(dir, 'node_modules', '.cache', 'gerbil-loader');
    }
    if (path.dirname(dir) === dir) break;
  }
  const home = process.env.XDG_CACHE_HOME || path.join(os.homedir(), '.cache');
  return path.join(home, 'gerbil-loader');
}

// is this the code of a later phase, for macros, such as foo~1 or the types foo~0~types?
// JavaScript only needs the rest
const isForMacros = (modulePath) => phaseOf(modulePath) > 0;

const withoutMacros = (code) =>
  Object.fromEntries(Object.entries(code).filter(([name]) => !isForMacros(name)));

/**
 * The name for JavaScript: make-point is makePoint, string->list is stringToList, point?
 * is isPoint and reset! is reset.
 */
export function camelCase(name) {
  const words = name.replace(/^(.+)\?$/, 'is-$1').replaceAll('->', '-to-')
    .split(/[^\p{ID_Continue}$]+/u).filter((word) => word);
  const result = words.map((word, i) => (i ? word[0].toUpperCase() + word.slice(1) : word)).join('');
  return /^[\p{ID_Start}$_]/u.test(result) ? result : undefined;
}

/** The names to export for each name in Gerbil: itself, and in camel case if that is free. */
export function exportNames(names) {
  const count = new Map(names.map((name) => [name, 1]));
  const aliases = names.map((name) => camelCase(name));
  aliases.forEach((alias, i) => {
    if (alias !== names[i]) count.set(alias, (count.get(alias) ?? 0) + 1);
  });
  return names.map((name, i) =>
    (aliases[i] && aliases[i] !== name && count.get(aliases[i]) === 1 ? [name, aliases[i]] : [name]));
}

// the modules that the code loads at runtime: files, and modules of the standard library
function imports({ id, scheme, sources }) {
  const files = new Map(Object.entries(sources).map(([file, id]) => [id, file]));
  const ids = [...new Set(Object.values(withoutMacros(scheme)).flatMap((code) =>
    [...code.matchAll(/\(load-module "([^"~]+)[^"]*"\)/g)].map((match) => match[1])))]
    .filter((other) => other !== id);
  return {
    files: ids.filter((other) => files.has(other)).map((id) => files.get(id)),
    library: ids.filter((other) => !files.has(other) && other.startsWith('std/'))
  };
}

// import-js of :std/js: its descriptor is a function with a mark,
// /*gerbil-import-js {"from": path, "names": "*" or [name ...]}*/() => false. Each becomes an
// import declaration, and the function one that returns the imported bindings by name, with
// "*" for the namespace object. Without the loader it returns false, which raises an error.
// The keys are computed, as "__proto__": x would set the prototype instead of a property.
const IMPORT_JS = /^\/\*gerbil-import-js (\{[^*]*\})\*\/\(\) => false$/;
const isIdentifier = (name) => /^[\p{ID_Start}$_][\p{ID_Continue}$]*$/u.test(name);

function staticImports(compiled, modules, prefix) {
  if (!modules.includes('/*gerbil-import-js ')) return { code: modules, declarations: [] };
  const declarations = new Map();       // by import, with what replaces its functions
  // Match a whole descriptor. The same text inside a JS string is just data.
  const code = modulesSource(compiled, (host) => {
    const match = IMPORT_JS.exec(host);
    if (!match) return host;
    const { from, names } = JSON.parse(match[1]);
    const key = JSON.stringify([from, names]);
    if (!declarations.has(key)) {
      const id = `${prefix}js${declarations.size}`;
      const source = JSON.stringify(from);
      declarations.set(key, names === '*'
        ? [`import * as ${id} from ${source};`, `() => ({ "*": ${id} })`]
        : names.length === 0
          ? [`import ${source};`, '() => ({})']
          : [`import { ${names.map((name, i) =>
              `${isIdentifier(name) ? name : JSON.stringify(name)} as ${id}_${i}`).join(', ')} } from ${source};`,
             `() => ({ ${names.map((name, i) => `[${JSON.stringify(name)}]: ${id}_${i}`).join(', ')} })`]);
    }
    return declarations.get(key)[1];
  });
  return { code, declarations: [...declarations.values()].map(([declaration]) => declaration) };
}

// source and the paths in compiled are Gerbil's, see paths.js. The tests pass the importPath of
// another system.
export function moduleCode(source, compiled, pathTo = importPath) {
  const names = Object.keys(compiled.exports);
  const { files, library } = imports(compiled);
  // the files are for the expander
  const runtime = { ...compiled, files: {}, code: withoutMacros(compiled.code) };
  const modules = modulesSource(runtime);
  // Host expressions are in the scope of this ES module. Give every
  // generated binding a prefix absent from the source, including imports.
  let prefix = '$gerbil';
  while (modules.includes(prefix)) prefix += '$';
  const { code, declarations } = staticImports(runtime, modules, prefix);
  const exports = exportNames(names).flatMap((aliases, i) =>
    aliases.map((alias) => `${prefix}_${i} as ${JSON.stringify(alias)}`));
  // the load and import for what the build checked (gerbil-scheme's runtime.js); an older
  // gerbil-scheme has only the public ones
  return `import * as ${prefix}shared from 'gerbil-scheme/shared';
const ${prefix} = ${prefix}shared.gerbil[${prefix}shared.bundled] ?? ${prefix}shared.gerbil;
${library.map((id, i) => `import ${prefix}std${i} from ${JSON.stringify(`gerbil-scheme/${id}`)};\n`).join('')}\
${files.map((file) => `import ${JSON.stringify(pathTo(source, file))};\n`).join('')}\
${declarations.map((declaration) => `${declaration}\n`).join('')}
${library.map((id, i) => `await ${prefix}.load(${prefix}std${i});\n`).join('')}\
const ${prefix}exports = await ${prefix}.import(${code});
${names.map((name, i) => `const ${prefix}_${i} = ${prefix}exports[${JSON.stringify(name)}];`).join('\n')}
export { ${exports.join(', ')} };
`;
}

async function compileFile(file, dirs, cache) {
  const log = (text) => { output += text; };
  gerbil ??= createGerbil({ disk, stdout: log, stderr: log });
  output = '';
  try {
    for (const dir of dirs.filter((dir) => !loadPath.has(dir))) {
      await (await gerbil).eval(`(add-load-path! ${JSON.stringify(toGerbil(dir))})`);
      loadPath.add(dir);
    }
    const source = toGerbil(file);
    // the bundle has no use for the code for macros: the expander here has them from the source
    const compiled = await (await gerbil).compileFile(
      source, { macros: false, cache: cache && toGerbil(cache) });
    return {
      code: moduleCode(source, compiled),
      dependencies: Object.keys(compiled.sources).filter((other) => other !== source).map(fromGerbil)
    };
  } catch (exn) {
    throw new Error(`${file}: ${exn.message.trim()}\n${output}`.trim(), { cause: exn });
  }
}

let last = Promise.resolve();

/**
 * Compile one file after the other, so that each gets its own messages.
 * @param {string} file its path
 * @param {{loadPath?: string[], cache?: string | false}} [options] loadPath: see
 *   loadPathOption; cache: see cacheOption
 * @returns {Promise<{code: string, dependencies: string[]}>} the source of the JavaScript
 *   module, and the other files that it depends on, such as those with its macros
 */
export function compile(file, options = {}) {
  const dirs = loadPathOption(options.loadPath);
  const result = last.then(() => compileFile(file, dirs, cacheOption(options.cache)));
  last = result.catch(() => {});
  return result;
}
