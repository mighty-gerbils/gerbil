// The plugin for vite and rollup
import { compile } from './compile.js';

export default function gerbil(options = {}) {
  return {
    name: 'gerbil-loader',
    async transform(source, id) {
      const file = id.split('?')[0];
      if (!file.endsWith('.ss')) return null;
      const { code, dependencies } = await compile(file, options);
      for (const file of dependencies) this.addWatchFile(file);
      return { code, map: { mappings: '' } };
    }
  };
}
