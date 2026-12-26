import type { CompiledCode } from './modules.js';
import type { GerbilRuntime, Options } from './runtime.js';
export type * from './runtime.js';

export interface CompileOptions {
  /** On by default. */
  optimize?: boolean;
  /**
   * Also compile the code for macros to JavaScript, which `load` needs to expand modules that
   * import this one. On by default; without it, `code` only has the code that runs.
   */
  macros?: boolean;
  /**
   * A directory on the disk (the option `disk` of `createGerbil`) to keep what `compileFile`
   * compiles in: a later Gerbil takes a file and the files that it imports from there, while
   * they, what they include and the compiler are the same.
   */
  cache?: string;
}

export interface CompiledFile extends Required<CompiledCode> {
  /** The Scheme code that Gerbil's compiler made, by path without extension. */
  scheme: Record<string, string>;
  /** The names of the modules of this file and of all that it needs, by path. */
  sources: Record<string, string>;
}

export interface Gerbil extends GerbilRuntime {
  /** Compile a Gerbil module to the source of a JavaScript module, for `load`. */
  compile(code: string, name?: string, options?: CompileOptions): Promise<string>;
  /** Compile a file in `fs`. `toModules` turns the result into what compile returns. */
  compileFile(file: string, options?: CompileOptions): Promise<CompiledFile>;
}

/** Start a new Gerbil, with its macros and compiler. */
export function createGerbil(options?: Options): Promise<Gerbil>;
export default createGerbil;
