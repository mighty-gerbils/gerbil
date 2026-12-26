/** The plugin for vite and rollup. */
export default function gerbil(options?: {
  /** Directories of packages to import from; GERBIL_LOADPATH by default. */
  loadPath?: string[];
  /**
   * The directory to keep compiled files in for the next build, false for none. By default
   * GERBIL_LOADER_CACHE, or else node_modules/.cache/gerbil-loader.
   */
  cache?: string | false;
}): {
  name: string;
  transform(this: any, source: string, id: string):
    Promise<{ code: string; map: { mappings: '' } } | null>;
};
