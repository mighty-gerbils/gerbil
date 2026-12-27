// Turn the output of gsc into a function that can be loaded into a running program.
//
// Compiled code refers to the registers of gambit's virtual machine and to procedures of
// its runtime. These aren't global, so the function gets them in RTS; see names.sh.

import { tokens } from './lex.js';

// The names that start with _, not after a dot, with what is between them: the scanners
// skip strings, comments and the regular expressions of JavaScript in
// ##inline-host-expression, where a quote, as in /a="([^"]*)"/, or text such as _X( can be.
const isRuntimeName = (token) =>
  token.kind === 'name' && token.text[0] === '_' && token.after?.text !== '.';

// Constant lists are nested calls: _X(1,_X(2,null)), where _X is cons. Long ones are too
// deep for the parser of Firefox, so turn them into list(1,2,null).
function flattenLists(code) {
  const out = [];
  const calls = [];                     // the open brackets
  let end = 0;
  let afterComma = false;               // in the arguments of a list, without a space
  let previous;
  for (const next of tokens(code)) {
    // a call of _X is the name and its (, together
    const token = previous;
    previous = next;
    if (token?.text === '_X' && isRuntimeName(token) && next.text === '(') {
      previous = { text: '_X(', index: token.index, kind: 'call' };
      continue;
    }
    if (!token) continue;
    visit(token);
  }
  if (previous) visit(previous);
  out.push(code.slice(end));
  return out.join('');

  function visit({ text: token, index, kind }) {
    if (kind === 'space' || kind === 'name'
        || (kind === 'punct' && !'()[]{},'.includes(token))) return;
    out.push(code.slice(end, index));
    const isTail = afterComma && index === end;
    end = index + token.length;
    afterComma = false;
    const call = calls.at(-1);
    if (token === '_X(' && isTail) {
      out[call.start] = 'list(';
      call.depth++;
      return;
    }
    if (token === '_X(') calls.push({ start: out.length, depth: 1 });
    else if (kind === 'punct' && '([{'.includes(token)) calls.push({});
    else if (token === ',') afterComma = call?.start !== undefined;
    else if (kind === 'punct' && ')]}'.includes(token)) {
      if (call.depth > 1) {             // the brackets of the tails close together
        call.depth--;
        return;
      }
      calls.pop();
    }
    out.push(token);
  }
}

// Replace each runtime name in code with what replace gives for it.
function replaceNames(code, replace) {
  let out = '';
  for (const token of tokens(code))
    out += isRuntimeName(token) ? replace(token.text) : token.text;
  return out;
}

// The characters of a string constant, from base92-encode in gsc/_utils.scm.
function decodeString(encoded) {
  const codes = [...encoded].map((char) => (char === '#' ? 0 : char.charCodeAt(0) - 35))
    .map((code) => (code < 0 ? 57 : code));             // ! is for the backslash
  const result = [];
  for (let i = 0; i < codes.length;) {
    const next = () => codes[i++];
    let x = next();
    if (x >= 91) x = (((next() * 92 + next()) * 92 + next()) * 92 + next()) * 92 + next() + 65536;
    else if (x >= 83) {
      x = ((x - 83) * 92 + next()) * 92 + next() + 256;
      if (x >= 65536) {                 // the last two again, x - 65535 times
        for (const last = result.slice(-2); x > 65535; x--) result.push(...last);
        continue;
      }
    }
    else if (x >= 64) {
      x = (x - 64) * 92 + next() + 64;
      if (x >= 256) {                   // the last one again, x - 255 times
        for (const last = result.at(-1); x > 255; x--) result.push(last);
        continue;
      }
    }
    result.push(x);
  }
  return result.map((x) => String.fromCodePoint(x)).join('');
}

// Is it an expression, also in a module, where code is strict? Without eval nobody can tell.
function isExpression(source) {
  try {
    new Function(`"use strict"; return (${source}\n);`);
    return true;
  } catch (exn) {
    if (exn instanceof SyntaxError) {
      console.warn(`This JavaScript will need eval, as it isn't strict: ${exn.message}\n${source}`);
    }
    return false;
  }
}

// Only :std/js marks a descriptor use in the generated code. The contents of
// an ordinary box, even one holding valid JS, say nothing about its purpose.
function hostFunctions(code) {
  if (!code.includes('/*host-function*/')) return { code, sources: [] };
  const descriptors = new Set([...code.matchAll(/\/\*host-function\*\/(_cst\d+_[\w$]+)/g)]
                              .map(([, box]) => box));
  const strings = new Map([...code.matchAll(/^(_cst\d+_[\w$]+) = new _ScmString\(_z\("([^"]*)"\)\);$/gm)]
                            .map(([, name, encoded]) => [name, encoded]));
  const sources = [];
  const unused = new Set();
  const result = code.replace(/^(_cst\d+_[\w$]+) = new _Box\((_cst\d+_[\w$]+)\);$/gm, (all, box, name) => {
    if (!descriptors.has(box)) return all;
    if (!strings.has(name)) {
      console.warn(`This JavaScript will need eval, as the string for ${box} has an unknown encoding.`);
      return all;
    }
    const source = decodeString(strings.get(name));
    if (!isExpression(source)) return all;
    unused.add(name);
    return `${box} = new _Box(_host2scm(functions[${sources.push(source) - 1}]));`;
  });
  // a string that is used elsewhere too stays
  const names = new Map();
  for (const [name] of result.matchAll(/(?<![\w$.])_cst\d+_[\w$]+/g)) names.set(name, (names.get(name) ?? 0) + 1);
  return {
    sources,
    code: result.replace(/^(_cst\d+_[\w$]+) = new _ScmString\(.*\);\n/gm,
                         (all, name) => (unused.has(name) && names.get(name) === 1 ? '' : all))
  };
}

export function moduleFunction(output, registers, transformHost) {
  const { code, sources } = hostFunctions(output);
  // the labels and constants of the module
  const own = new Set([...code.matchAll(/^(?:_[\w$]+\()?(_(?:bb|cst)\d+_[\w$]+) = /gm)]
                        .map((match) => match[1]));
  const runtime = new Set();
  const body = replaceNames(flattenLists(code), (token) => {
    if (own.has(token)) return token;
    if (token.length === 2 && registers.includes(token[1])) return 'RTS.' + token;
    runtime.add(token);
    return token;
  });
  const result = `(RTS) => {
const { ${[...runtime].join(', ')} } = RTS.names;
var ${['_', ...own].join(', ')};
const list = (...items) => items.reduceRight((tail, item) => RTS.names._X(item, tail));
${body}
}`;
  return sources.length === 0 ? result
    : `((...functions) => ${result})(\n${sources.map((source) => `(${transformHost ? transformHost(source) : source}\n)`).join(',\n')})`;
}

/** The output of gsc as an ES module, for load. */
export const toModule = (code, transformHost) => `export default ${moduleFunction(code, registers, transformHost)};\n`;

/** The function in the source of a module from toModule. */
export const functionSource = (module) =>
  module.replace(/^export default /, '').replace(/;\n$/, '');
