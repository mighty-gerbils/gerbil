/** A compiled module: what its JavaScript module exports, for `load`. */
export type CompiledModule = (RTS: object) => void;

/** Turn the output of `gsc -target js` into the source of a JavaScript module. */
export function toModule(code: string, transformHost?: (source: string) => string): string;

/** The function in the source of a module from `toModule`. */
export function functionSource(module: string): string;
