/** The names in compiled code that may refer to a global: strings, identifiers, symbols. */
export function namesIn(text: string, names?: Set<string>): Set<string>;

/** Trim the unminified gerbil.js to what the names reach; not minified. */
export function trim(source: string, names: Set<string>, options?: { checked?: boolean }):
  { code: string; rest: string; kept: string[]; removed: string[] };

/** Trim and minify gerbil.js (trim/gerbil.js in this package) for the code that will run on it.
    checked: the build checked all that code, so runtime.js doesn't search it again. */
export function trimRuntime(source: string, texts: Iterable<string>, options?: { checked?: boolean }):
  Promise<{ code: string; rest: string; kept: string[]; removed: string[] }>;

/** The globals that code names, by kind. */
export function referencedNames(text: string):
  { global: Set<string>; entry: Set<string>; export: Set<string>; symbol: Set<string> };

/** The names that trim left out, from the gerbil.js that it made. */
export function cutNames(gerbilJs: string): Set<string>;

/** What the files, [name, text], name of what was left out. */
export function missingNames(cut: Set<string>, files: Iterable<[string, string]>): {
  missing: Map<string, { kinds: Set<string>; files: Set<string> }>;
  symbols: Set<string>;
  totals: { global: Set<string>; entry: Set<string>; export: Set<string> };
  checked: number;
};
