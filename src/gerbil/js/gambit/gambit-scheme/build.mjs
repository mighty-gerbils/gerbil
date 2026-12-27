// Make dist from src and from what build.sh left in $BUILD_DIR/gambit-scheme
import fs from 'fs';
import path from 'path';
import { pathToFileURL } from 'url';
import { minify } from './minify.mjs';

if (!process.env.BUILD_DIR) throw new Error('set BUILD_DIR to the output directory of build.sh');
const build = path.resolve(process.env.BUILD_DIR, 'gambit-scheme');
const here = import.meta.dirname;
const dist = path.join(here, 'dist');
const read = (...names) => fs.readFileSync(path.join(...names), 'utf8');
const write = (name, contents) => fs.writeFileSync(path.join(dist, name), contents);

fs.rmSync(dist, { recursive: true, force: true });
fs.mkdirSync(dist);
for (const name of fs.readdirSync(path.join(here, 'src'))) {
  if (/^(index|host|module|lex)\.(js|d\.ts)$/.test(name)) {
    fs.copyFileSync(path.join(here, 'src', name), path.join(dist, name));
  }
}
fs.copyFileSync(path.join(build, 'LICENSE-2.0.txt'), path.join(here, 'LICENSE-APACHE-2.0.txt'));
fs.copyFileSync(path.join(build, 'LGPL.txt'), path.join(here, 'LICENSE-LGPL.txt'));

write('fs.js', `export function createFs(_os_disk) {
${read(here, 'src/fs.js')}
return { fs: _os_fs, buffer: _os_buffer };
}
`);
write('module.js',
      `${read(here, 'src/module.js')}\nconst registers = '${read(build, 'registers').trim()}';\n`);
write('gambit.js', await minify(read(build, 'gambit.js')));

const { toModule, functionSource } = await import(pathToFileURL(path.join(dist, 'module.js')));
const compiler = fs.readdirSync(path.join(build, 'compiler')).sort()
  .map((name) => functionSource(toModule(read(build, 'compiler', name))));
write('compiler.js', await minify(`export default [\n${compiler.join(',\n')}\n];\n`));
