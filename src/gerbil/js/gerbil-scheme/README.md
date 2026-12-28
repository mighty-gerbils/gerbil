# gerbil-scheme

Run [Gerbil Scheme](https://cons.io) in a browser, a worker or Node.js.
Each call to `createGerbil` creates an instance with its own bindings and
leaves the JavaScript global scope untouched.

Keep the instance to share definitions across calls to `eval`. In the
example below, the final expression uses `square` from the preceding
call. A page with several independent REPLs can give each its own instance.

```js
import { createGerbil } from 'gerbil-scheme';

const gerbil = await createGerbil();

await gerbil.eval('(+ 1 2)');                          // 3
await gerbil.eval('(def (square x) (* x x))');
await gerbil.eval('(map square [1 2 3])');             // [1, 4, 9]
```

## Functions

Procedures become functions that return promises, and JavaScript functions are procedures
in Gerbil. Gerbil waits for the promises that they return.

```js
const square = await gerbil.eval('square');
await square(12);                                      // 144

const each = await gerbil.eval('(lambda (f) (map f [1 2 3]))');
await each((n) => n + 1);                              // [2, 3, 4]
```

An error in Gerbil rejects the promise.

## JavaScript in Gerbil

`\` starts a JavaScript expression, and `` ` `` in it goes back to Gerbil.

```js
await gerbil.eval(String.raw`(let (x 16) \Math.sqrt(${'`'}x))`); // 4
await gerbil.eval(`(##host-eval "[@1@, 'b']" "a")`);   // ['a', 'b']
```

## Options

```js
const gerbil = await createGerbil({
  stdout: (text) => { output.textContent += text; },   // the default is console.log
  stderr: (text) => {},                                // the default is console.error
  env: { NAME: 'value' }                               // for (getenv "NAME")
});
```

## Files

Gerbil sees a file system in memory, `gerbil.fs`, with functions such as `writeFileSync`,
`readFileSync`, `readdirSync` and `unlinkSync`.

```js
gerbil.fs.writeFileSync('/hello.ss', '(def greeting "hello")');
await gerbil.eval('(load "/hello.ss") greeting');      // "hello"
```

In node, it can also read the real files. It never changes them.

```js
import fs from 'fs';
const gerbil = await createGerbil({ disk: fs });
```

## Parts

`gerbil-scheme` is all of Gerbil. To run compiled modules, the runtime is enough. It is
about half the size and starts three times faster:

```js
import { createGerbil } from 'gerbil-scheme/runtime';
import fib from './fib.js';                            // see Compile below

const gerbil = await createGerbil();
const exports = await gerbil.import(fib);
await exports.fib(30);                                 // 832040
```

Here `eval` takes plain Scheme, without Gerbil's macros or `import`. If a module imports
others, `load` these first. To import `.ss` files directly, use
[gerbil-loader](https://www.npmjs.com/package/gerbil-loader).

The expander adds the macros, the core library and `import`, also to a Gerbil that is
already running:

```js
import { addExpander } from 'gerbil-scheme/expander';
await addExpander(gerbil);
await gerbil.eval('(import :fib) (map fib [1 2 3])');  // [1, 1, 2]
```

## A smaller runtime

`gerbil.js`, the runtime, has all of Gambit's library and Gerbil's runtime, most of which
a given program never calls. A build can leave out what its code can't call:

```js
// vite.config.js or rollup.config.js
import gerbil from 'gerbil-loader/vite';
export default { plugins: [gerbil({ trim: true })] };
```

Then `gerbil.js` has only what the bundle's code names, and the rest is in a file of its own,
`gerbil-rest.js`, which is only loaded if something may need it: the first `eval`, or a
module that names a procedure left out and comes from the `library` option or is passed to
`gerbil.load` or `gerbil.import`. The build checks the bundle's compiled code, and fails if
it names something left out, so the runtime doesn't search that code again. Without `gerbil-rest.js`, the bundle's own code still runs, and so
does `eval` of code that needs nothing left out. For a downstream browser app's bundle the runtime is 4.4 MB
instead of 7.1 MB, minified. Trimming needs `@swc/core`.

Without a bundler, `trim.mjs` does it for given code, and `trim-check.mjs` checks it:

```sh
node trim.mjs out/ dist/assets/ ...
node trim-check.mjs out/gerbil.js dist/assets/ ...
```

The roots, files or directories, are all the compiled code that will run on it: a bundle
with its modules of `:std`. `out/gerbil.js` replaces `dist/gerbil.js`, and
`out/gerbil-rest.js` replaces `dist/gerbil-rest.js`. Both start from `dist/trim/gerbil.js`,
the runtime before it is minified, and use `gerbil-scheme/trim`.

## Compile

Compiled code is much faster than `gerbil.eval`. `compile` compiles a Gerbil module and
returns the source of a JavaScript module. Save it, as part of your build:

```js
const code = await gerbil.compile(`
  (export fib)
  (def (fib n) (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2)))))`, 'fib');
fs.writeFileSync('fib.js', code);
```

Then load it, without the compiler. This doesn't need `eval`. It can be imported by the
name of the module, with its macros.

```js
import fib from './fib.js';
await gerbil.load(fib);
await gerbil.eval('(import :fib) (fib 30)');           // 832040
```

With `package: my/app` in the module, it is `:my/app/fib`. To compile a module that imports
others, load these first. The optimizer is on. `compile(code, name, { optimize: false })`
is quicker.

Gerbil's compiler makes Scheme, and the one in
[gambit-scheme](https://www.npmjs.com/package/gambit-scheme) turns that into JavaScript.
They are only loaded on the first call of `compile`.

`compileFile(file, options)` compiles a file of `gerbil.fs`, and first the files that it
imports, and returns the parts: the interfaces, the Scheme and the JavaScript. With
`{ macros: false }`, the JavaScript is only the code that runs, as for a bundle. With a disk,
`createGerbil({ disk: fs })`, and `{ cache: dir }`, it keeps what it compiles in `dir`: a
later process takes a file and its imports from there, without compiling them, as long as
they, the files that they include, the load path and gerbil-scheme are the same.
gerbil-loader uses both.

## Limits

- It is large: 1.4 MB for the runtime and 1 MB for the expander, compressed. Starting it
  takes about two seconds, or 0.6 for the runtime.
- The standard library is in separate modules, one for each module of `:std`, such as
  `gerbil-scheme/std/iter`. Import the ones you need and pass them to `gerbil.load` before
  code that imports them runs; gerbil-loader does that for you. The modules that need C,
  such as `:std/ffi` and processes, aren't there.
- With a content security policy that forbids `eval`, Gerbil code still runs, but the
  strings of JavaScript in the section above don't. Those in compiled code do, when they are
  from `js`, `js!` or infix syntax of `:std/js`: the functions are in the compiled module.
  They are strict code there: declare each variable, and `this` is undefined in a plain function.
- Vite and rollup warn about `eval`. It is never called: it keeps other minifiers from
  spending minutes on code that is already minified.
