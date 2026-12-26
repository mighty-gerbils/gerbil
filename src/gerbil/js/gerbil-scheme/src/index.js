// All of Gerbil Scheme as a JavaScript module: the runtime, the expander and, on first
// use, the compiler.

import { createGerbil as createRuntime } from './runtime.js';
import { addExpander } from './expander.js';
import { library } from './std/index.js';
import { recordingDisk } from './compile-cache.js';

/**
 * Start a new Gerbil.
 * @param {object} [options] the same as for createGerbil in runtime.js
 * @returns {Promise<object>} what the one in runtime.js has, but eval is for Gerbil, and
 *   compile: (code: string, name?: string, options?: object) => Promise<string>
 *   compileFile: (file: string, options?: object) => Promise<object>
 */
export async function createGerbil(options = {}) {
  // with a disk, the compiler can keep what it compiled there (the option cache), and needs
  // to know what it read
  const disk = options.disk && recordingDisk(options.disk);
  const gerbil = await createRuntime({ library, ...options, ...(disk && { disk: disk.disk }) });
  await addExpander(gerbil);

  let compiler;                         // a promise, as it is only loaded on first use
  const loadCompiler = () =>
    compiler ??= import('./compile.js').then(({ createCompiler }) => createCompiler({ ...gerbil, disk }));
  const { compiler: _, ...rest } = gerbil;
  return {
    ...rest,
    compile: async (...args) => (await loadCompiler()).compile(...args),
    compileFile: async (...args) => (await loadCompiler()).compileFile(...args)
  };
}

export default createGerbil;
