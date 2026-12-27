// Gambit Scheme as a JavaScript module. Nothing here or in gambit.js touches the global
// scope, and every call of createGambit makes a separate Gambit.

import program from './gambit.js';
import { createFs } from './fs.js';
import { start } from './host.js';
import { toModule } from './module.js';

/**
 * Start a new Gambit.
 * @param {object} [options]
 * @param {(text: string) => void} [options.stdout] gets the output, instead of console.log
 * @param {(text: string) => void} [options.stderr] gets the error output
 * @param {Record<string, string>} [options.env] environment variables
 * @param {object} [options.disk] node's fs, to read files that aren't in memory from it
 * @returns {Promise<{eval: (code: string) => Promise<any>,
 *                    load: (module: function) => Promise<void>,
 *                    compile: (code: string, name?: string) => Promise<string>,
 *                    compileToJs: (code: string, name?: string) => Promise<string>,
 *                    fs: object}>} compileToJs gives the output of gsc, for toModule
 */
export async function createGambit(options) {
  const { compileFile, addModule, RTS, ...gambit } = await start('gambit', program, createFs, options);
  const { fs } = gambit;

  let compiler;                         // a promise, as it is only loaded on first use
  const loadCompiler = async () => {
    for (const module of (await import('./compiler.js')).default) await gambit.load(module);
  };

  // The compiler isn't reentrant, so compile one file after the other
  let last = Promise.resolve();
  const compileToJs = (code, name = 'module') => {
    const result = last.then(async () => {
      await (compiler ??= loadCompiler());
      fs.writeFileSync(`/compile/${name}.scm`, code);
      await compileFile(`/compile/${name}.scm`, '/compile/');
      return fs.readFileSync(`/compile/${name}.js`, 'utf8');
    });
    last = result.catch(() => {});
    return result;
  };
  const compile = async (code, name) => toModule(await compileToJs(code, name));
  return { ...gambit, compile, compileToJs };
}

export default createGambit;
