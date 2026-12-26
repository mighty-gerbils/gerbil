// This only has to pass the type checker
import { createGambit } from './gambit/gambit-scheme/dist/index.js';
import { toModule } from './gambit/gambit-scheme/dist/module.js';
import loader from './gambit/gambit-loader/dist/index.js';
import plugin from './gambit/gambit-loader/dist/vite.js';
import { createGerbil, type Gerbil } from './gerbil-scheme/dist/index.js';
import { createGerbil as createRuntime } from './gerbil-scheme/dist/runtime.js';
import { addExpander } from './gerbil-scheme/dist/expander.js';
import { phaseOf, toModules } from './gerbil-scheme/dist/module.js';
import { gerbil as shared } from './gerbil-scheme/dist/shared.js';
import gerbilLoader from './gerbil-loader/dist/index.js';
import gerbilPlugin from './gerbil-loader/dist/vite.js';

const gambit = await createGambit({ stdout: (text) => text.length });
await gambit.load((RTS) => {});
const code: string = toModule(await gambit.compileToJs('1')) + toModules({ files: {}, code: {} });
const gerbil: Gerbil = await createGerbil({ env: { A: 'b' } });
await gerbil.compile(code, 'a', { optimize: false });
await gerbil.load({ files: {}, modules: {} });
await addExpander(await createRuntime());
gerbilLoader.call({}, '');
gerbilPlugin().name.length;
const fib = (await shared.import({ files: {}, modules: {}, id: 'a', exports: {} })).fib;
(await gerbil.compileFile('a.ss')).sources;
const phase: number = phaseOf('a~0~types');
(await gerbil.compileFile('a.ss', { macros: false, cache: '.cache' })).code;
gerbilPlugin({ cache: false, loadPath: [] }).name.length;
plugin({ gsc: 'gsc' }).name.length;
loader.call({}, '');
// @ts-expect-error
createGerbil({ stdot: 1 });
