# gerbil-loader

Import [Gerbil Scheme](https://cons.io) modules from JavaScript. The loader
compiles the Gerbil source when you build the application. You can import
the module's exports by name, with `make-adder` spelled `makeAdder` in
JavaScript.

An exported value such as `greeting` is available directly. Calling a
Gerbil procedure returns a promise, even when the result is another
procedure. In the example below, the inner `await` yields the adder
and the outer `await` yields its result.

```sh
pnpm add gerbil-scheme
pnpm add -D gerbil-loader
```

```scheme
;; fib.ss
(export fib make-adder greeting)
(def (fib n) (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2)))))
(def (make-adder n) (lambda (x) (+ x n)))
(def greeting "hello")
```

```js
import { fib, makeAdder, greeting } from './fib.ss';

await fib(30);                                         // 832040
await (await makeAdder(5))(1);                         // 6
greeting;                                              // "hello"
```

The build uses the compiler in `gerbil-scheme`, so you don't need a
separate Gerbil installation. The page only needs the runtime.

## vite and rollup

```js
// vite.config.js
import gerbil from 'gerbil-loader/vite';
export default { plugins: [gerbil()] };
```

## webpack and rspack

```js
// webpack.config.js
export default {
  module: { rules: [{ test: /\.ss$/, use: 'gerbil-loader' }] }
};
```

## Packages

To import packages that aren't built, such as a checkout of `:clan/xlsx`, give their
directories, the ones with `gerbil.pkg`:

```js
gerbil({ loadPath: ['../gerbil-xlsx', '../gerbil-zip'] })   // vite and rollup
{ loader: 'gerbil-loader', options: { loadPath: ['../gerbil-xlsx'] } }   // webpack
```

Without the option, the loader takes `GERBIL_LOADPATH`, separated by colons.

## The cache

The loader keeps what it compiles in `node_modules/.cache/gerbil-loader`, in the package of
the working directory. The next build, or the next start of the dev server, takes a file
from there instead of compiling it again, as long as it, the files that it imports or
includes, the load path and gerbil-scheme are the same. When you change one file, only it and
the files that import it are compiled again. Another directory, or none:

```js
gerbil({ cache: '.cache/gerbil' })                     // vite and rollup
gerbil({ cache: false })
{ loader: 'gerbil-loader', options: { cache: false } } // webpack
```

Without the option, the loader takes `GERBIL_LOADER_CACHE`, where `false` means none. Outside
of a package, the cache is `gerbil-loader` in `XDG_CACHE_HOME` or `~/.cache`. Delete the
directory to start over; a CI can keep it between runs.

## What you get

- **Functions** return promises. You can give them JavaScript functions as callbacks.
- **Values** are copied when the module is loaded. A later `set!` in Gerbil doesn't change
  them in JavaScript.
- **Lists** become arrays, but arrays become vectors. Use `vector->list` in Gerbil if you
  need a list.
- **Macros** aren't exported to JavaScript. Other Gerbil modules can use them.

## Names

Each export has its own name and one in camel case:

| Gerbil | JavaScript |
|---|---|
| `make-adder` | `makeAdder` |
| `string->list` | `stringToList` |
| `point?` | `isPoint` |
| `reset!` | `reset` |

If two exports would get the same name in camel case, or another export has that name
already, there is only the exact one, which always works:

```js
import { "make-adder" as makeAdder } from './fib.ss';
```

## Modules

Gerbil modules can import each other by path, `(import "util")`, and if there is a
`gerbil.pkg` with `(package: my/app)`, by name, `(import :my/app/util)`. The standard
library, `:std/...`, comes from gerbil-scheme: the loader imports each of its modules that
your code imports from `gerbil-scheme/std/...`, so the bundle only has those. The modules that
need C, such as `:std/ffi` and processes, aren't there.

They all run in one Gerbil, also when you import them from different JavaScript files. To
use it yourself:

```js
import { gerbil } from 'gerbil-scheme/shared';
```
