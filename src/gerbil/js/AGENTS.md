# Gerbil in JavaScript: notes for agents

Read [README.md](README.md) first: it has the layout, the build, the versions and publishing.
This file has what isn't obvious from the code: the goal, the decisions, the traps, and what
is left to do. The top [AGENTS.md](../../../AGENTS.md) applies too, in particular its editing
protocol. Keep the status at the end up to date.

## Goal

A JavaScript backend for Gerbil through Gambit's JavaScript target, as a part of v0.19. A
built Gerbil should compile and load itself in a browser, node, bun and so on. All engines
matter; bun, node, deno and the browsers come first.

## Decisions

Don't reopen these without asking.

- The branch is `v0.19-js`, based on the typed branch, `v0.19-typed-gerbil`. Rebootstrap once,
  before the PR. Never edit `src/bootstrap` by hand.
- A fix for Gambit goes upstream in a small PR of its own, and also on Gerbil's fork of Gambit,
  git.cons.io/mighty-gerbils/gambit: a commit with its tests, on a branch from `gerbil-patches`,
  with a row in `gambit-patches/README.md` there, merged into `gerbil-patches` by a PR. Then
  `src/gambit` and `default_gambit_tag` in `configure` point at the merge. Don't edit
  `src/gambit` itself, as it is fetched. `.gitmodules` hides changes in it from `git status`.
- Small, separate PRs. Pushing, opening a PR and publishing to npm each need an explicit yes,
  and so do commits.
- `:std/ffi` is for C and stays that way. To make a module of `:std` work in JavaScript,
  change the module that uses it, not `src/std/ffi.ss`.
- gerbil-scheme has its own interpreter. It shares gsc and the helpers with gambit-scheme, but
  doesn't load itself into the runtime of gambit-scheme.
- Nothing in `gambit/` may depend on Gerbil.
- pnpm is the package manager. `src` and `dist` are strictly separate. No source maps.
- gerbil-loader gives exports camelCase names (`make-adder` is `makeAdder`).
- Tests should run in a container (podman), so that nothing has to be installed.
- gxjs, an umbrella for JavaScript that isn't a part of Gerbil, waits until it is needed.

## How it works

- A program is wrapped in one function, so it adds no globals. The registers of Gambit's
  virtual machine are on `RTS`, and the names of the runtime in `RTS.names`; see
  `gambit/gambit-scheme/names.sh`. A compiled module is `(RTS) => {...}`, and needs no eval.
- `gerbil.compile` gives `{ id, exports, files, modules }`. `files` are the `.ssi` and `.ssxi`
  files by path, and `modules` the functions. `gerbil.load` writes the files to `/gerbil/lib`
  and adds the functions as `<path>.o1`; then `(import :x)` runs them when needed.
- Code with a suffix `~1` to `~9` is for macros, and isn't needed at run time. Neither are the
  types for the expander, `~0~types`, which run in phase 1 (`phaseOf` in `gerbil-scheme/src/modules.js`).
- Scheme lists become arrays, and arrays become vectors.
- A module that isn't in `/gerbil/lib` can come from the option `library` of `createGerbil`, an
  asynchronous function. `__find-library-module` in `runtime/loader.ss` and
  `core-resolve-library-module-path` in `expander/module.ss` call it when they find no file.
  Only `js/embed.ss` sets it, so it does nothing in C.
- Files are in memory (`fs.js`, with the API of node's `fs`), unless the option `disk` is given.
- A trimmed runtime (opt in, `gerbil({ trim: true })` in gerbil-loader's plugin; `dist` stays
  whole): `gerbil-scheme/src/trim.js` works on the unminified runtime, `dist/trim/gerbil.js`:
  each procedure there is a top-level `_m(label = ...)` with its `_j`/`_k`/`_l` control points
  after it, and `_m` binds it in `_g` and `_e` by name. Kept: every other statement, and the
  procedures that kept code names by label or by a string, or that the roots name. The rest
  goes to `gerbil-rest.js`, a function of the main file's variables (`RTS.trimmed.scope`),
  which `runtime.js` loads before code that names one of `RTS.trimmed.cut`. The plugin loads
  `gerbil.js` and `gerbil-rest.js` as stubs and puts the trimmed code in their place in
  `renderChunk`, when every module's code is known (`getModuleIds`) but before the chunks
  are minified and named by their hash; it checks the code (`missingNames`) and sets
  `RTS.trimmed.checked`, so `runtime.js` doesn't search bundled code again (that cost
  ~0.1 s a page in a downstream browser app); what `library` fetches, and `eval`, it still searches. That app,
  23 Dec 2026: 7.05 → 4.42 MB minified (rest 2.33 MB); a first visit 0.16–0.18 s sooner.
- **Memory.** Limit builds and tests, for instance with
  `podman run --memory=8g --memory-swap=16g` and `GERBIL_BUILD_CORES=1`. A stdlib build with 10
  cores used 13.8 GB. `/tmp` can be a tmpfs, so output there uses memory too.
- Minifying uses swc with `sequences: false`: otherwise esbuild needs more than 4 GB for the
  result. `RTS.scope`, a function with an eval that is never called, keeps Terser from
  renaming everything, which takes forever. Vite's warnings about that eval are harmless.
- `build.sh` puts `loader.js` into its output. After a change to it, `pnpm build` is not enough.
- Strings are encoded in the output of gsc, so grep finds symbols there, but no strings.
- `chdir` in `host.js` has to fail for a file, as Gambit's `path-normalize` relies on it.
- Only node's timers have `hasRef` and may be unref'ed. In gjs, `unref` frees the timer, and
  it crashes later during garbage collection.
- The expander caches modules by path. `gerbil-loader/src/compile.js` reloads changed ones.
- The cache of `compileFile` (`gerbil-scheme/src/compile-cache.js`) has an entry for each file:
  what compiling it gave, the files that Gerbil read or looked for on the disk meanwhile
  (`recordingDisk` sees them, as `fs.js` asks the disk each time), and the keys of the entries of
  its imports. A file from the cache is its `.ssi` in `/compile/cache/`, in the registry of the
  expander under its path and `:<id>`; `load-module` finds the code of its phases there as
  `.scm`, which the interpreter runs, as it runs the macros of a file that it expands. Where the
  interface doesn't import (for now those of `#lang :std/encoding/protobuf/lang`, whose types
  call `list`, which that prelude doesn't have, also in C), the file is compiled as before.
- The namespace of the compiler is `gxc#`, not `gerbil/compiler/driver#`.
- `module.js` takes every name that starts with `_` as one of Gambit's, so JavaScript in
  `##inline-host-expression` can't use such names for its own variables.
- A JavaScript exception that gets through Gambit's trampolines, such as a stack overflow, leaves
  that Gerbil unusable: later calls never finish. Not fixed. If something never finishes, try
  `node --stack-size=3900`. Exceptions after the `resolve` of a promise disappear without a trace.
- An unbound global isn't an error until it is called. A compiled module reads `_g["name"]`,
  which is `undefined` (Gambit's `#!void`) when nothing defines it; it loads fine, a call
  through `_u` raises "Operator is not a PROCEDURE (#!void ...)", and a value stays `#!void`.
  A primitive that a module calls directly, `_e["fx<"]()`, throws a JavaScript TypeError
  instead, which breaks that Gerbil. So a trimmed runtime must never miss a name; see
  `trim-check.mjs`.
- `build.sh gambit` ends with 0 when Gambit failed to build, for instance without `configure`.
  Check that `src/gambit/gsc/gsc` is there.
- An error in a thread would start Gambit's debugger, which can't read here and loops until the
  memory is full. `embed.ss` and `embed.scm` set a handler against that.
- Gambit's `gambuild` fails for file names with spaces, so gambit-loader uses `gsc -c`.

## Porting a module of :std

Give it a branch for each target:

```scheme
(cond-expand
  (,(compilation-target? C)
   (import :std/ffi)
   ...)
  (,(compilation-target? js)
   ...))
```

- C comes first, then JavaScript, without `else`, also when a branch is empty. It keeps the diff
  small for the review. The default target is C, for code that isn't compiled.
- Keep the C code as it is, inside of its branch, and replace only the lowest layer. For
  instance, all of `os/device`, `os/file` and `:std/io/file` is the same code for both, except
  for functions such as `__read` and `__open-path`.
- `def-js-syscall` in `os/error` is like `def-C-syscall`: the code uses `fs`, and an exception
  becomes a negative errno. `def-js-const*` in `os/fcntl` takes constants from `fs.constants`.
- In `##inline-host-expression`, `@1@` is the first argument, and `@name@` a name of the runtime.
  `@scm2host@` and `@host2scm@` convert. The bytes of a u8vector are in `.@elems@`. Use
  `new @Flonum@(x)` for a flonum, because `@host2scm@` makes a fixnum of 2.0.
- Fixnums have 30 bits. Pass larger numbers, such as the time, as flonums. `fx` operations on
  larger ones give wrong results without an error, so look for 32-bit hashes and masks, also in
  the tests.
- `##subtype` and `##find-interned-symbol` don't exist. See `vector/hvector` and `serde/util`.
- Put more than a few lines of JavaScript in a file, as `crypto/evp.js`, and include it with
  `include-js`, which the core prelude has. The balance check can't read JavaScript in a heredoc.
- An argument can be a constant in the code, so write `(@2@).@elems@` when it may be `#f`.
- Open files only from Scheme. The files of gerbil-scheme aren't those of node.
- `defstruct` defines `make-<name>`, which silently replaces an imported one.
- The error numbers are those of Gambit's JavaScript runtime, which are like those of macOS
  (EAGAIN is 35).
- For what JavaScript doesn't have, such as file locks on a disk, raise an error that says so.
  `def-js-missing` in `os/error` defines procedures that only do that.

To check a change, compile it for both targets, with the modules that it imports first, in the
environment of `./run.sh`. That sets `GERBIL_LOADPATH` itself, so change it inside:

```sh
./run.sh sh -c 'export GERBIL_LOADPATH=/out/js; cd src; gxc -target js -S -O -d /out/js std/os/error.ss'
./run.sh sh -c 'export GERBIL_LOADPATH=/out/c;  cd src; gxc -S -O -d /out/c std/os/error.ss'
```

`-S` stops at Scheme; `gsc -target js` compiles that. gerbil-mcp's syntax check uses the
dependencies that are already built for C. So after adding an export to one module, it reports
it as unbound in the next one; the commands above don't. `std/ffi.ss` fails gerbil-mcp's balance
check without any change, because of the C code in a heredoc. `std/build-spec.ss` is included
by `build-std.ss`, and can't be expanded by itself.

Some modules run code of others while they expand, for instance all that use
`text/parser/ebnf`. These need the macros of `_gambit#.scm`, which `gxc -S` doesn't load; do it
as `src/std/build.ss` does.

Then run its test in JavaScript with `node test/std.mjs <test>`, or all of them without a name.
That uses gerbil-scheme's `dist`. It gives each test a process and a time limit, runs several at
once, and has the lists of tests that can't work (`SKIP`) and that fail for a known reason
(`KNOWN`). Some are only slow: `text/markup/tal-test` needs 50 seconds on a busy machine. It
counts the cases that ran, because many tests are empty with some configuration and would pass.

## Status (2026-12-17)

The branch `v0.19-js` is on git.cons.io, based on `v0.19-typed-gerbil`; the version from before
that, on staging, is `v0.19-js-staging`. No package is published. The REPL at
https://gerbil.drewc.ca is from 24022a26e.

Committed and working: the runtime, expander and compiler in JavaScript, the REPL in the
browser, the four npm packages, and bundling with webpack and Vite. `test/run.mjs` passes in node,
bun and deno. gjs fails one test, as its `TextDecoder` has no `stream`, which can wait. quickjs
hasn't been tried.

### The standard library

The part without processes, PostgreSQL and signals compiles and runs. `ensemble/network/stream`
needs `06-univ-min-max-args` to compile. In node, 140 of the 147 test files pass. The others:

- They need processes or `exit`: `cli/{getopt,multicall,print-exit}`, `misc/process`,
  `number/prime`.
- `string/path-test`: the files in memory resolve `..` without looking if the directory before it
  exists.
- `ensemble/network/listener-test`: they have no symbolic links.
- The tests for `net/ssl` and `net/smtp` run openssl, and `net/repl` needs a console port.

New modules for JavaScript: `format/float` (printf for floats), `time/calendar` (gmtime, strftime
and so on, the same as libc on 59000 values), `vector/hvector` and `crypto/evp`.

`crypto/evp` replaces libcrypto: digests, HMAC and scrypt (`evp.js`), Ed25519 (`ed25519.js`) and
AES in the modes ECB, CBC, CFB, OFB and CTR (`aes.js`). They give the same results as OpenSSL on
37000 values, among them invalid signatures, keys and paddings. This code is new, nobody has
reviewed it, and it isn't safe against timing attacks. It hasn't run in a browser. There are no
other ciphers, no GCM, and no other kinds of keys.

`encoding/zlib` has its own zlib (`zlib.js`), because the one in browsers is asynchronous and has
no levels. In 5260 comparisons with node's zlib, both read what the other wrote, and damaged data
gives the same errors.

With `crypto/evp`, most of `ensemble/ucan`, the keystore in memory and `ensemble/network/auth`
work.

`db/sqlite` uses the official build of SQLite for WebAssembly, the optional peer dependency
`@sqlite.org/sqlite-wasm`, which loads when a program opens the first database. `db/sqlite.js` gives
it the files of Gerbil. So a database stays where the files do: in gerbil-scheme that is in memory,
until the page or the program ends. Saving them, for instance with OPFS in browsers, isn't done.
Connections of one Gerbil lock each other out, but other processes can't see the locks. There is
no WAL.

File locks (`os/flock`) work for files in memory (`flockSync` in `fs.js`), where nobody else can
see the files. On a disk they raise an error, as node has no `flock`, and a lock that other
programs don't see is worse than none.

Sockets (`os/socket.js`) use `net`, `dgram` and `dns` of node, which bun and deno have too, and TLS
(`net/ssl/libssl.js`) uses `tls`. Only the lowest layer is different: `io/socket`, `net/http`,
`net/websocket`, `net/socks`, `net/json-rpc` and `ensemble/network` are the same code as in C.
Only the Gerbil thread that waits for a socket stops.

In a browser they go through `socket-proxy`, when GERBIL_SOCKET_PROXY is set; without it, opening
a socket raises an error. `os/socket-proxy.js` has an object like node's `net.Socket` for that, and
the proxy does the TLS. `test/proxy.mjs` runs the same tests in node, Chromium and Firefox. Never
run the proxy with a list that lets everybody connect to everything: it refuses `*:443`, so don't
get around that.

Signals (`os/signal-handler.js`) are events of node's `process`. There are no real-time signals and no
signal masks. Processes, terminals and shared memory raise an error when used, so that what imports
them can still be linked into a program.

Things to know:

- `os/device.js` has the devices that aren't files, with their own numbers from 2^20.
- `connect` to a Unix socket waits, since it can't fail later in C. There are no Unix datagrams.
- Unix sockets are always on the disk. Gerbil sees their files in `gerbil.js`, and in gerbil-scheme
  with the option `disk`. node deletes the file when the server closes, the system doesn't; we
  keep it if Gerbil sees it.
- TLS takes the socket away with `detach` and gives back another with `attach`. Destroying the
  first one inside an event of TLS crashes node 22, so that happens a moment later.
- TLS in deno 2.9 loses the end of a connection when it was ever paused. So it isn't paused there,
  and a large download fills the memory when nobody reads it.
- node doesn't tell whether a TLS connection ended properly or was cut off; in C that is an error.
- The authorities are those of the engine, not of the system.
- The DNS resolver only returns addresses of the kind that the system prefers, as
  `resolve->endpoint` takes one at random, and IPv6 addresses often can't be reached.

Some tests of `ensemble/network` have limits of a few seconds, and fail when many tests run at once.
`test/std.mjs` runs what failed again alone.

**In C**, all 92 test files of the directories that changed pass on musl (`crypto`, `encoding`,
`ensemble`, `os`, `io`, `net`, `db` and others), some only with more than 120 seconds.
`db/postgresql` and `shell` weren't in that run.

### :std in gerbil-scheme

It loads on first use. `std.mjs` makes `dist/std/<path>.js` with the code of a module,
`<path>.macros.js` with what the expander needs, and `index.js` to find them. They import what they
depend on. For 362 modules that is 73 MB, and 10 MB in the package. gerbil-loader imports
`gerbil-scheme/std/<path>`. With our fixes in Gerbil's Gambit, the
tests pass at the normal stack size of node.

### Building :std

`build.sh` compiles it into `lib/std` of the output every time (`GERBIL_JS_STD=no` leaves it
out). It needs the C stdlib built first (`./build.sh stdlib`): without it, `std-order.ss` stops
with exit 70 and "cannot find library module :std/build-config". `std-order.ss` takes the modules of `std/build-spec.ss` and puts them in the order of their
imports, read with the reader, so comments don't count (a `#lang` module imports its language).
`std.ss` compiles up to 96 modules per gxi with `compile-module`, target js. The batches run
in order and share a directory of interfaces and macro code at the front of the load path.
Each process releases its expansion state on exit. Then gsc compiles each `.scm` to js.

- Computing the order runs separately because the build spec needs `:std/make`. A process
  that has loaded the C version of a module can't compile the js one: the expander mixes them,
  with errors like `Unbound variable |std/struct/queue[:0:]#...|`. So `std.ss` imports only
  the compiler.
- `ffi` and `os/kqueue` fail, as they stay C only. Any other failure stops the build. The first one is the real
  one: those after it are modules that import it.

### The REPL

The page loads in parts: `repl.js` has the runtime and the expander, `core.js` the core library, and
`compiler.js` only loads when something imports the compiler. `build.sh` compiles them with
`GERBIL_JS_REPL=yes` (without it there is no REPL, and nothing is downloaded), and the build
of gerbil-scheme makes the files for the page, so the repl needs both.

`repl.ss` takes the modules of `:std` from the directory `std` next to the page (`library.js`), which
the build of gerbil-scheme puts there, and the environment variables from the page. Network… in
the + tab of the prompt (`network.js`) sets those for the socket proxy, after it has asked the proxy
about the token. The token is only stored when the user wants that. SQLite doesn't load there, as the
page has no `@sqlite.org/sqlite-wasm`.

### Next

1. See if the `_async_call` in `loader.js` is still needed, as `03-js-deep-return` does almost the
   same.
2. A podman image with node, pnpm, bun, deno, gjs, quickjs, Chromium and Firefox for all the
   tests, next to the others in `dist/container`, and the tests in browsers into the repository.
3. SQLite in bun, deno and browsers, and saving databases.
4. Make the first import of `:std` in the REPL faster. It takes 4 to 7 seconds, the ones after it
   less than one.
5. The rest of `:std`: processes and `db/postgresql`. Most need something different in
   JavaScript, or don't make sense there.
6. Before the PR: `make check` with both musl and glibc, a clean build of everything,
   the REPL in a browser, `configure` support, and the rebootstrap.

### Gambit upstream

`gambit-patches/README.md` in `src/gambit` has the list of our fixes and their upstream PRs. Besides:

- `js-deep-return`, `js-utf8-4-bytes` and `univ-flfinite-max` need a whole run of the tests
  before a PR. The first two pass the groups of tests that they touch.
- `js-portable-procedures` isn't ready and not in the patches: `table-merge`, `equal?-hash`,
  `foreign?` and `err-code->string` on all targets. Its `equal_hash` test is wrong, also in C.
- Without changes, 49 of the 522 tests fail in JavaScript; a fix may not add any. `make ut-js`
  takes more than an hour, as it runs one test at a time and some are very slow. Compile and run
  each test by itself instead, about 10 at once, with 30 seconds for each. The exit code can be
  0 when a check fails, so also look for `FAILED` in the output.
