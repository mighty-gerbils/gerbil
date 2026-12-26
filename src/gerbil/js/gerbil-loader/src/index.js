// The loader for webpack and rspack
import { compile } from './compile.js';

export default function gerbilLoader() {
  const done = this.async();
  compile(this.resourcePath, this.getOptions?.() ?? {}).then(({ code, dependencies }) => {
    for (const file of dependencies) this.addDependency(file);
    done(null, code);
  }, done);
}
