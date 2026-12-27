// A smaller gerbil.js for given compiled code: the runtime without the procedures of Gambit's
// and Gerbil's libraries that nothing can call, and a check that nothing the code names was left
// out. gerbil-loader's plugin for vite and rollup uses this when it is given { trim: true };
// ../trim.mjs and ../trim-check.mjs do it from the command line.
//
// How it works. gsc links every procedure as a top-level statement
// `_m(label = () => {...}, nfree, name, info, prim)` followed by the `_j`, `_k` and `_l`
// statements of its control points; `_m` puts the procedure in the table of globals `_g`
// and of entry points `_e` by name. Within the runtime, code refers to a procedure by its
// label or by name, `_g["car"]`, `_e["##+"]`. Compiled modules loaded later only by name,
// through those tables, or by a symbol that `##global-var-ref` looks up (import-values,
// eval). So: the roots are every statement that isn't a procedure or a constant (the
// runtime, each module's initialization) and every name that appears in the code that will
// run on it; a procedure is kept when a kept statement names its label, or a string in it its
// name. What is left out goes to gerbil-rest.js, which runtime.js loads before code that names
// one of them runs, unless the build checked that no such code is there (`checked`).
// Code that builds a name at run time, such as (eval (string->symbol s)), can still reach
// something that is gone: it is unbound then.
//
// This needs @swc/core, and the unminified gerbil.js that the build leaves in trim/gerbil.js.
import { minify as swcMinify, parseSync } from '@swc/core';
import { minify } from './minify.js';

const IDENT = /(?<![\w$.])_[A-Za-z0-9_$]+/g;
const STRING = /"((?:[^"\\\n]|\\.)*)"|'((?:[^'\\\n]|\\.)*)'/g;
// a constant or a definition, which can go when nothing refers to it
const PURE = /^(_i|_X|_z|_F|_make_interned_\w+|_bignum_\w+)\(|^new _\w+\(|^[[\d"'!-]|^null\b|^\(?[\w$, ]*\)? =>|^function\b|^\{\}|^void 0/;

/** The names in compiled code that may refer to a global: strings, identifiers, symbols. */
export function namesIn(text, names = new Set()) {
  for (const m of text.matchAll(STRING)) {
    const s = m[1] ?? m[2];
    names.add(s);
    try { names.add(JSON.parse(`"${s}"`)); } catch { /* not JSON's escapes */ }
  }
  for (const m of text.matchAll(/[A-Za-z_$][\w$]*/g)) names.add(m[0]);
  for (const m of text.matchAll(/[^\s()[\]{}"'`;,]+/g)) names.add(m[0]);
  return names;
}

/**
 * @param {string} source gerbil.js as build.sh makes it, not minified
 * @param {Set<string>} names what the roots name, from namesIn
 * @param {{checked?: boolean}} [options] checked: the build checked all the compiled code that
 *   will run on it, so runtime.js needn't look for names that were left out
 * @returns {{ code: string, kept: string[], removed: string[] }} the code, not minified,
 *   and the names of the procedures kept and left out
 */
export function trim(source, names, { checked = false } = {}) {
  if (/[^\x00-\x7f]/.test(source)) throw new Error('trim: expected ASCII, as gsc writes it');
  const ast = parseSync(source, { syntax: 'ecmascript', target: 'es2022', isModule: true });
  const base = ast.span.start;
  const fn = ast.body[0]?.decl;
  if (ast.body.length !== 1 || fn?.type !== 'FunctionExpression') {
    throw new Error('trim: expected export default function (...) {...}');
  }
  const stmts = fn.body.stmts;
  const text = (n) => source.slice(n.span.start - base, n.span.end - base);

  const nodes = [];                     // { stmts, root, name? }
  const defOf = new Map();              // identifier -> nodes that define it
  const procOf = new Map();             // scheme name -> procedure nodes
  const symOf = new Map();              // identifier -> the name of its symbol
  let current = null;                   // the procedure that control points belong to
  let varStmt = -1;                     // var a, b, ...: the names that hide_names declares
  const define = (id, node) => {
    if (!defOf.has(id)) defOf.set(id, []);
    defOf.get(id).push(node);
    (node.defs ??= []).push(id);
  };

  stmts.forEach((s, i) => {
    if (varStmt < 0 && s.type === 'VariableDeclaration' && s.kind === 'var' &&
        s.declarations.every((d) => !d.init)) {
      varStmt = i;
      return;
    }
    const e = s.type === 'ExpressionStatement' ? s.expression : null;
    if (e?.type === 'CallExpression' && e.callee.type === 'Identifier' &&
        e.arguments[0]?.expression.type === 'AssignmentExpression' &&
        e.arguments[0].expression.left.type === 'Identifier') {
      const label = e.arguments[0].expression.left.value;
      if (e.callee.value === '_m') {
        const arg = e.arguments[2].expression;
        const name = arg.type === 'Identifier' ? symOf.get(arg.value)
          : arg.type === 'CallExpression' ? arg.arguments[0].expression.value : undefined;
        if (name === undefined) throw new Error(`trim: no name for ${label}`);
        current = { stmts: [i], root: false, name };
        nodes.push(current);
        define(label, current);
        if (!procOf.has(name)) procOf.set(name, []);
        procOf.get(name).push(current);
        return;
      }
      if (['_j', '_k', '_l'].includes(e.callee.value) && current) {
        current.stmts.push(i);
        define(label, current);
        return;
      }
    }
    if (e?.type === 'AssignmentExpression' && e.left.type === 'Identifier') {
      const rhs = text(e.right);
      const symbol = rhs.match(/^_i\("((?:[^"\\]|\\.)*)"\)$/);
      if (symbol) symOf.set(e.left.value, JSON.parse(`"${symbol[1]}"`));
      if (PURE.test(rhs)) {
        const node = { stmts: [i], root: false };
        nodes.push(node);
        define(e.left.value, node);
        return;
      }
    }
    nodes.push({ stmts: [i], root: true });
  });

  const reached = new Set();
  const queue = [];
  const reach = (node) => { if (!reached.has(node)) { reached.add(node); queue.push(node); } };
  const reachName = (name) => { for (const node of procOf.get(name) ?? []) reach(node); };
  const nodeText = (node) => node.stmts.map((i) => text(stmts[i])).join('\n');
  const close = () => {
    while (queue.length) {
      const t = nodeText(queue.pop());
      for (const id of new Set(t.match(IDENT))) {
        for (const other of defOf.get(id) ?? []) reach(other);
      }
      for (const m of t.matchAll(STRING)) reachName(m[1] ?? m[2]);
    }
  };
  for (const node of nodes) if (node.root) reach(node);
  for (const name of names) reachName(name);
  close();

  // The rest, what is left out, becomes a function of its own that takes the variables of
  // the main file that it uses: their values when it runs. So no statement of the rest may
  // assign to one of those; such a statement stays in the main file.
  const params = new Set(fn.params.map((p) => p.pat.value));
  const declared = varStmt >= 0 ? stmts[varStmt].declarations.map((d) => d.id.value) : [];
  const inMain = new Set([...declared, ...params, 'RTS']);
  const ANY_IDENT = /(?<![\w$.])[A-Za-z_$][\w$]*/g;
  let restNodes, imports;
  for (;;) {
    restNodes = nodes.filter((node) => !reached.has(node));
    const restDefs = new Set(restNodes.flatMap((node) => node.defs ?? []));
    imports = new Set();
    for (const node of restNodes) {
      for (const id of nodeText(node).match(ANY_IDENT) ?? []) {
        if (inMain.has(id) && !restDefs.has(id)) imports.add(id);
      }
    }
    const assigns = (t, id) => new RegExp(
      `(?<![\\w$.])${id.replaceAll('$', '\\$')}\\s*(?:[-+*/%&|^]|<<|>>>?|\\*\\*)?=(?![=>])|(?:\\+\\+|--)${id.replaceAll('$', '\\$')}(?![\\w$.[])|(?<![\\w$.])${id.replaceAll('$', '\\$')}(?:\\+\\+|--)`).test(t);
    const bad = restNodes.filter((node) => {
      const t = nodeText(node);
      return [...imports].some((id) => t.includes(id) && assigns(t, id));
    });
    if (bad.length === 0) break;
    for (const node of bad) reach(node);
    close();
  }

  const keep = new Set();
  for (const node of reached) for (const i of node.stmts) keep.add(i);
  const procs = nodes.filter((node) => node.name !== undefined);
  const removed = procs.filter((node) => !reached.has(node)).map((node) => node.name);
  const rtsStmt = stmts.findIndex((s) => s.type === 'VariableDeclaration' &&
                                         s.declarations[0]?.id.value === 'RTS');
  if (rtsStmt < 0) throw new Error('trim: no RTS');
  const scope = [...imports].sort();
  const hook = `RTS.trimmed = { cut: ${JSON.stringify([...new Set(removed)])},${checked ? ' checked: true,' : ''}\n` +
               `scope: () => ({ ${scope.join(', ')} }) };`;
  const body = stmts.flatMap((s, i) => i === varStmt || !keep.has(i) ? []
    : i === rtsStmt ? [text(s), hook] : [text(s)]).join('\n\n');
  let vars = '';
  if (varStmt >= 0) {
    const used = new Set(body.match(ANY_IDENT));
    vars = `var ${declared.filter((n) => used.has(n) && !params.has(n)).join(',\n')};\n`;
  }
  const restBody = stmts.filter((s, i) => i !== varStmt && !keep.has(i)).map(text).join('\n\n');
  const restVars = [...new Set(restNodes.flatMap((node) => node.defs ?? []))];
  const rest = `// What trim.mjs left out of gerbil.js, which loads it when a module needs it
export default function ({ ${scope.join(', ')} }) {
${restVars.length ? `var ${restVars.join(',\n')};\n` : ''}${restBody}
}
`;
  return {
    code: `${source.slice(0, stmts[0].span.start - base)}${vars}${body}\n}\n`,
    rest,
    kept: procs.filter((node) => reached.has(node)).map((node) => node.name),
    removed
  };
}

const STR = String.raw`"((?:[^"\\]|\\.)*)"|'((?:[^'\\]|\\.)*)'|\x60([^\x60\\$]*)\x60`;
const unquote = (m, i) => {
  const s = m[i] ?? m[i + 1] ?? m[i + 2];
  try { return m[i] !== undefined ? JSON.parse(`"${s}"`) : s; } catch { return s; }
};
const esc = (id) => id.replaceAll('$', '\\$');

/** The globals that code names, by kind: global, entry (primitive), export, symbol. */
export function referencedNames(text) {
  const found = { global: new Set(), entry: new Set(), export: new Set(), symbol: new Set() };
  const scopes = [...text.matchAll(/\{([^{}]*)\}\s*=\s*([\w$]+)\.names\b/g)];
  const segments = scopes.length
    ? scopes.map((m, i) => [m, text.slice(m.index, scopes[i + 1]?.index ?? text.length)])
    : [[null, text]];
  for (const [m, segment] of segments) {
    const alias = { _g: ['_g'], _e: ['_e'], _i: ['_i'] };
    if (m) {
      for (const part of m[1].split(',')) {
        const [key, local] = part.split(':').map((x) => x.trim());
        if (alias[key]) alias[key].push(local ?? key);
      }
    }
    for (const [key, kind] of [['_g', 'global'], ['_e', 'entry']]) {
      for (const a of new Set(alias[key])) {
        const re = new RegExp(String.raw`(?<![\w$.])${esc(a)}\s*(?:\[\s*(?:${STR})\s*\]|\.([A-Za-z_$][\w$]*))`, 'g');
        for (const r of segment.matchAll(re)) found[kind].add(r[4] ?? unquote(r, 1));
      }
    }
    for (const a of new Set(alias._i)) {
      const re = new RegExp(String.raw`(?<![\w$.])${esc(a)}\(\s*(?:${STR})\s*\)`, 'g');
      for (const r of segment.matchAll(re)) found.symbol.add(unquote(r, 1));
    }
  }
  // gerbil-loader: exports: {"name": "global", ...}
  for (const m of text.matchAll(/exports\s*:\s*\{([^{}]*)\}/g)) {
    for (const r of m[1].matchAll(new RegExp(String.raw`:\s*(?:${STR})`, 'g'))) found.export.add(unquote(r, 1));
  }
  return found;
}

/** The names that trim left out, from the gerbil.js that it made. */
export function cutNames(gerbilJs) {
  // as trim wrote it, or minified again: a bundler can make the array `a,b,...`.split(",")
  // and annotate that call, as Rolldown does: cut:/* @__PURE__ */ `a,b`.split(",")
  const _ = String.raw`(?:\s|\/\*[\s\S]*?\*\/)*`;
  const m = gerbilJs.match(new RegExp(String.raw`trimmed${_}=${_}\{${_}cut${_}:${_}(?:(\[(?:\s*"(?:[^"\\]|\\.)*"\s*,?)*\s*\])|(["'\x60])((?:(?!\2)[^\\])*)\2${_}\.split\(${_}(["'\x60]),\4${_}\))`));
  if (!m) throw new Error('trim-check: this gerbil.js isn\'t trimmed (no RTS.trimmed)');
  return new Set(m[1] !== undefined ? JSON.parse(m[1]) : m[3].split(','));
}

/**
 * Trim and minify gerbil.js for the code that will run on it.
 * @param {string} source the unminified gerbil.js, trim/gerbil.js in this package
 * @param {Iterable<string>} texts all the compiled code that will run on it
 * @param {{checked?: boolean}} [options] see trim
 * @returns {Promise<{code: string, rest: string, kept: string[], removed: string[]}>} the
 *   minified code of gerbil.js and gerbil-rest.js, and the procedures kept and left out
 */
export async function trimRuntime(source, texts, options) {
  const names = new Set();
  for (const text of texts) namesIn(text, names);
  const { code, rest, kept, removed } = trim(source, names, options);
  const restMin = await swcMinify(rest, { module: true, mangle: true, compress: { sequences: false } });
  return { code: await minify(code), rest: restMin.code, kept, removed };
}

/**
 * What compiled code names of what was left out.
 * @param {Set<string>} cut the names left out, from cutNames or trim's removed
 * @param {Iterable<[string, string]>} files [name, text] of all the code that will run
 * @returns {{missing: Map<string, {kinds: Set<string>, files: Set<string>}>,
 *            symbols: Set<string>, totals: Record<string, Set<string>>, checked: number}}
 *   missing: the names that the code uses; symbols: those only quoted, which matter only to
 *   eval or ##global-var-ref
 */
export function missingNames(cut, files) {
  const missing = new Map();
  const symbols = new Set();
  const totals = { global: new Set(), entry: new Set(), export: new Set() };
  let checked = 0;
  for (const [file, text] of files) {
    if (/trimmed\s*=\s*\{\s*cut/.test(text)) continue;  // the runtime
    checked++;
    const found = referencedNames(text);
    for (const kind of ['global', 'entry', 'export']) {
      for (const name of found[kind]) {
        totals[kind].add(name);
        if (!cut.has(name)) continue;
        const entry = missing.get(name) ?? { kinds: new Set(), files: new Set() };
        entry.kinds.add(kind); entry.files.add(file);
        missing.set(name, entry);
      }
    }
    for (const name of found.symbol) if (cut.has(name)) symbols.add(name);
  }
  return { missing, symbols, totals, checked };
}
