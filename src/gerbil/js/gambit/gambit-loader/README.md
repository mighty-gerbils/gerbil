# gambit-loader

Import [Gambit Scheme](https://gambitscheme.org) files in JavaScript. They are compiled
when you build, by the compiler in [gambit-scheme](https://www.npmjs.com/package/gambit-scheme),
so you don't need to install Gambit.

```sh
pnpm add gambit-scheme
pnpm add -D gambit-loader
```

```scheme
;; fib.scm
(define (fib n)
  (if (< n 2) n (+ (fib (- n 1)) (fib (- n 2)))))
```

```js
import { createGambit } from 'gambit-scheme';
import fib from './fib.scm';

const gambit = await createGambit();
await gambit.load(fib);
await gambit.eval('(fib 30)');                         // 832040
```

## webpack and rspack

```js
// webpack.config.js
export default {
  module: { rules: [{ test: /\.scm$/, use: 'gambit-loader' }] }
};
```

## vite and rollup

```js
// vite.config.js
import gambit from 'gambit-loader/vite';
export default { plugins: [gambit()] };
```

## Options

`gsc`: the path of an installed `gsc` to use instead, for instance `{ gsc: 'gsc' }`. It is
faster for large files. It needs the JavaScript target (`configure --enable-targets=js`),
and has to be the same version of Gambit as `gambit-scheme`.

Without this option a file can't `include` others, as the compiler only sees the file
itself.
