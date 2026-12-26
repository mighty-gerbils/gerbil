// Make dist/std from the standard library that ../build.sh left in lib/std. Each module gets
//   <path>.js: its code, and imports of the modules that this needs
//   <path>.macros.js: the same with what the expander and the optimizer need
// index.js gets them by name, for gerbil.eval and the compiler.
import fs from 'fs';
import path from 'path';
import { functionSource, toModule } from '../gambit/gambit-scheme/dist/module.js';
import { minify } from '../gambit/gambit-scheme/minify.mjs';
import { phaseOf } from './src/modules.js';

const isTest = (id) => /-test$/.test(id);

// The phase of a compiled file, from its path (src/modules.js). Matching it with a pattern such
// as (?:~.*?)?(?:~(\d+))? doesn't work: the first part takes the ~1 and leaves the phase
// undefined, so macro code was taken for runtime code.

// the compiled modules: id -> { ssi, ssxi, code: phase -> path }
function findModules(lib) {
  const modules = new Map();
  for (const file of fs.readdirSync(path.join(lib, 'std'), { recursive: true }).sort()) {
    // <id>.js, <id>~<phase>.js, and the same for a module inside another: <id>~<name>~<phase>.js
    const match = /^([^~]*?)(?:~.*?)?(?:~(\d+))?\.(ssi|ssxi|js)$/.exec(`std/${file}`);
    if (!match) continue;
    const [name, id, , extension] = match;
    if (!modules.has(id)) modules.set(id, { id, files: [], code: [] });
    const module = modules.get(id);
    if (extension === 'js') module.code.push({ name: name.slice(0, -3), forMacros: phaseOf(name.slice(0, -3)) > 0 });
    else module.files.push(name);
  }
  return new Map([...modules].filter(([id, { files }]) => files.includes(`${id}.ssi`) && !isTest(id)));
}

// Some std modules load modules of the expander when they run, as std/text/parser/base does
// gerbil/expander/ast for its AST struct. The runtime is always there, but the expander isn't,
// so these get files of their own, with the runtime code that the expander has too: a module
// only runs once, so loading the expander later doesn't run it again.
// id -> the runtime code of the module: [{ name, file }]
function expanderModules(lib) {
  const modules = new Map();
  for (const dir of ['linked', 'npm-linked']) {
    const from = path.join(lib, 'static', dir);
    for (const file of fs.existsSync(from) ? fs.readdirSync(from).sort() : []) {
      const match = /^(gerbil\/expander\/[^~]*?)(?:~.*?)?(?:~(\d+))?\.js$/.exec(file.replaceAll('__', '/'));
      if (!match) continue;
      const name = match[0].slice(0, -'.js'.length);
      if (phaseOf(name) > 0) continue;
      if (!modules.has(match[1])) modules.set(match[1], []);
      const code = modules.get(match[1]);
      if (!code.some((other) => other.name === name)) code.push({ name, file: `static/${dir}/${file}` });
    }
  }
  return modules;
}

const imports = (from, ids, suffix) => {
  // with the suffix first: from a/b/c, the module a/b is ../b, not ./ with nothing
  const relative = (id) => {
    const result = path.relative(path.dirname(from), id + suffix);
    return result[0] === '.' ? result : `./${result}`;
  };
  return {
    statements: ids.map((id, i) => `import _${i} from ${JSON.stringify(relative(id))};\n`).join(''),
    names: ids.map((_, i) => `_${i}`)
  };
};

export async function buildLibrary(lib, dist) {
  const modules = findModules(lib);
  const read = (file) => fs.readFileSync(path.join(lib, file), 'utf8');
  const expander = expanderModules(lib);
  const matches = (text, pattern) =>
    [...new Set([...text.matchAll(pattern)].map((match) => match[1]))]
      .filter((id) => modules.has(id) || expander.has(id));

  const write = async (file, { statements, body }) => {
    fs.mkdirSync(path.dirname(path.join(dist, file)), { recursive: true });
    const code = /=> \{/.test(body) ? await minify(`export default ${body};`) : `export default ${body};\n`;
    fs.writeFileSync(path.join(dist, file), statements + code);
  };
  const source = ({ imports, files, code }) => `{ imports: [${imports.join(', ')}],
files: {${files.map((file) => `\n${JSON.stringify(file)}: ${JSON.stringify(read(file))}`).join(',')}},
modules: {${code.map(({ name, file }) =>
    `\n${JSON.stringify(name)}: ${functionSource(toModule(read(file ?? `${name}.js`)))}`).join(',')}} }`;
  const loads = (code) => code.map(({ name, file }) => read((file ?? name).replace(/\.js$/, '') + '.scm'));

  // the modules of the expander that std modules load, each in a file of its own
  const written = new Set();
  const writeExpander = async (id) => {
    if (written.has(id)) return;
    written.add(id);
    const code = expander.get(id);
    const needed = matches(loads(code).join('\n'), /\(load-module "([^"~]+)[^"]*"\)/g)
      .filter((other) => other !== id && expander.has(other));
    for (const other of needed) await writeExpander(other);
    const used = imports(id, needed, '.js');
    await write(`${id}.js`, { statements: used.statements,
                              body: source({ imports: used.names, files: [], code }) });
  };

  // the code imports the code that it loads; modules can't import each other in a circle
  for (const { id, files, code } of modules.values()) {
    const runtime = code.filter(({ forMacros }) => !forMacros);
    const needed = matches(loads(runtime).join('\n'),
                           /\(load-module "([^"~]+)[^"]*"\)/g).filter((other) => other !== id);
    for (const other of needed) if (expander.has(other)) await writeExpander(other);
    const used = imports(id, needed, '.js');
    await write(`${id}.js`, { statements: used.statements,
                              body: source({ imports: used.names, files: [], code: runtime }) });

    const forMacros = code.filter(({ forMacros }) => forMacros);
    const interfaces = matches(read(`${id}.ssi`), /[\s(]:(std\/[^\s()]+)/g).filter((other) => other !== id);
    const own = imports(id, interfaces, '.macros.js');
    own.statements += `import code from ${JSON.stringify(`./${path.basename(id)}.js`)};\n`;
    await write(`${id}.macros.js`, { statements: own.statements,
                                     body: source({ imports: [...own.names, 'code'], files, code: forMacros }) });
  }
  const entries = [...modules.keys()].map((id) => {
    const file = JSON.stringify(`./${id.slice('std/'.length)}`).slice(0, -1);
    return `  ${JSON.stringify(id)}: [() => import(${file}.js"), () => import(${file}.macros.js")]`;
  });
  fs.writeFileSync(path.join(dist, 'std/index.js'), `// The modules of the standard library, which are loaded on first use
const modules = {
${entries.join(',\n')}
};

/** Get std/<path> for gerbil.load, also with what the expander needs, or undefined. */
export async function library(path, forExpander) {
  const [code, macros] = Object.hasOwn(modules, path) ? modules[path] : [];
  return code && (await (forExpander ? macros() : code())).default;
}
`);
  return modules.size;
}
