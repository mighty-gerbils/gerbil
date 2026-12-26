/** The plugin for vite and rollup. */
export default function gerbil(options?: {
  /** Directories of packages to import from; GERBIL_LOADPATH by default. */
  loadPath?: string[];
}): {
  name: string;
  transform(this: any, source: string, id: string):
    Promise<{ code: string; map: { mappings: '' } } | null>;
};
