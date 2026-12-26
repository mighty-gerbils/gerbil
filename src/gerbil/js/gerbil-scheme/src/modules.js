// Compiled Gerbil modules, as compile returns them and gerbil.load accepts them: a
// JavaScript module that exports
//   files: the interfaces for the expander and the types for the optimizer, by path
//   modules: the functions with the code, by path without extension
// and from compile also
//   id: the name of the module
//   exports: the global variables that it exports at runtime, by name
// The paths are relative to the library, so the code of :gerbil/compiler/base is
// gerbil/compiler/base~0, and its interface is gerbil/compiler/base.ssi.

import { functionSource, toModule } from 'gambit-scheme/module';

/**
 * The phase of a module's code, by its path: 0 is the code that runs, the rest is for macros.
 * gerbil/foo and gerbil/foo~0 run, gerbil/foo~1 is for macros, and so are the types for the
 * expander, gerbil/foo~0~types, which run with the macros of phase 0, in phase 1. A module
 * inside another, gerbil/foo~bar~1, has its own. A file can have several sections of types,
 * gerbil/foo~0~types-2.
 * @param {string} path
 * @returns {number}
 */
export function phaseOf(path) {
  const parts = path.split('~').slice(1);
  const types = /^types(-\d+)?$/.test(parts.at(-1)) && /^\d+$/.test(parts.at(-2));
  const phase = parts.filter((part) => /^\d+$/.test(part)).pop();
  return phase === undefined ? 0 : Number(phase) + (types ? 1 : 0);
}

/**
 * @param {object} compiled
 * @param {Record<string, string>} compiled.files
 * @param {Record<string, string>} compiled.code the output of gsc, by path
 * @param {string} [compiled.id]
 * @param {Record<string, string>} [compiled.exports]
 * @param {(source: string) => string} [transformHost] transform each host function before embedding it
 * @returns {string} the source of the object that the JavaScript module exports
 */
export function modulesSource({ files, code, id, exports }, transformHost) {
  const functions = Object.entries(code).map(([path, js]) =>
    `${JSON.stringify(path)}: ${functionSource(toModule(js, transformHost))}`);
  return `{
id: ${JSON.stringify(id)},
exports: ${JSON.stringify(exports)},
files: ${JSON.stringify(files, null, 1)},
modules: {
${functions.join(',\n')}
}
}`;
}

/** The source of the JavaScript module. */
export const toModules = (compiled) => `export default ${modulesSource(compiled)};\n`;
