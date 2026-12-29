# The documentation site: notes for agents

The top [AGENTS.md](../AGENTS.md) applies too, in particular its editing protocol and the
rules for builds. This file has the goal, the decisions, how the pieces fit, and the traps.
If `doc/AGENTS.local.md` exists, read it too: it has what is local to a checkout, such as
where the site is deployed, and is never committed.

## Goal

The site at cons.io is a Gerbil web app. The generator reads Markdown under
`src/` and produces standalone HTML pages. The app adds navigation, search
and a REPL for running examples.

## Decisions

- The parsers are `:std/text/markup/md` and, later, `:std/text/markup/org`, written with
  `:std/text/parsec`. See [src/std/text/markup/AGENTS.md](../src/std/text/markup/AGENTS.md).
- The dialect of the docs is `gerbil-docs` (`md/dialect.ss`): VuePress, plus `{#id .class}` on
  headings and sections.
- The app is Gerbil, compiled to JavaScript by `gerbil-loader/vite`, with Vite, Tailwind 4
  and `@spinal/shadow-css` (vendored in `app/packages/`). There is no Lit: `app/src/element.ss`
  defines custom elements whose `render` gives a quasiquoted tree
  (`` `(div class: "…" (button on-click: ,proc "Go")) ``) and patches the shadow root as Lit
  does. `:std/js` (`src/std/js.ss`) is the way to JavaScript. `shell.js` is the little that
  must be JavaScript: what Vite imports (the stylesheets, the assets) and `theme.js`, handed
  over in `globalThis.gerbilDoc`. Tailwind scans the `.ss` files (`@source` in `tailwind.css`).
- A procedure of Gerbil that JavaScript calls runs later, as a promise does: `preventDefault`
  in it is too late. `(on procedure "filter")` gives a listener a filter of JavaScript that
  sees the event at once (see `element.ss`). Errors in callbacks go to `console.error`.
- The REPL is an iframe of `repl/index.html?embed`, in a panel at the bottom. It is the REPL of
  `src/gerbil/js`, whose UI files are copies of Gambit's `contrib/try`. Changes there belong
  to the work on Gerbil in JavaScript (`src/gerbil/js/AGENTS.md`): keep them in commits of
  their own.
- Light, dark, or the system's: `app/src/theme.js` keeps the preference and
  puts the effective theme in `data-theme` on `<html>` and on each component, as Tailwind's
  `dark:` is `:host([data-theme=dark]) &` (`watch-theme!` in `base.ss`). The REPL gets it with `postMessage`.

## Layout

- `make-doc.ss`: `./run.sh gxi doc/make-doc.ss build/doc`. It crawls `src/**/*.md`,
  gives each page an id like a module path (`std/format`), rewrites links
  between Markdown files, highlights the
  examples, and writes a static page per id, `index.json` (the pages in order, with their
  headings) and `search.json` (their text, taken before highlighting). It reports shadowed
  sources and broken links; the broken links are mistakes in the docs.
  Under each `scheme def` block whose page has its module beside it (`std/format.md` and
  `std/format.ss`), it links each name to the line of the form that defines it, at
  `source-url`. The parser keeps only the language of a fence, so the blocks are matched
  by their text; a block inside a list, or a name made by a macro such as a struct
  accessor, gets no link.
- `nav.ss`: data that `make-doc.ss` reads. `exclude` skips paths such as `src/notes`.
  `ids` gives sources another id (the guide's README
  is `guide/installation`); `sections` gives the order of the sections and their pages. A
  section without a page of its own starts at its first page (`#/guide` opens the overview and installation instructions).
- `doc-index.ss`: the index for `(@doc id)`, which shows the docs of a binding in the REPL. A block
  whose fence says `scheme def` has the signatures that its section documents, so mark those of new
  sections. It reads those blocks with `:std/text/markup/md/defs`, as `make-doc.ss` does for the
  source links. The macros of the prelude come from the index in `src/gerbil/core/macros.md`.
  `make stdlib` and `make doc-index` write `lib/doc-index.scm`, for `src/std/interactive.ss` in
  `gxi`. `make doc` writes `doc-index.js`, for the REPL of the site: `src/gerbil/js/repl.ss` and
  `library.js`. Keep the order of the sections the same in both.
- `check-signatures.ss`: `make doc-check`, after `make stdlib`. It compares each head in a
  `scheme def` block of `src/std` with the type that the binding of the page's module declares,
  and fails on a mismatch, a head that doesn't parse, a missing page, or a module that is
  built and doesn't import. `-v` also lists typed procedures that a page has no head for.
  `make doc-check` first runs `check-signatures-test.ss` on the pages in `doc/testdata`.
- `gambit-doc.ss`: regenerate the pages under `src/gambit-doc/` with
  `./run.sh gxi doc/gambit-doc.ss`. Their handwritten additions and
  corrections live in `src/gerbil/runtime/gambit/`. The C Interface is a separate
  chapter in Gerbil Core. The same generator extracts it from the `C-interface` node
  of `src/gambit/doc/gambit.txi`. Keep `src/gambit.md` in sync with the chapters.
- `./run.sh gxi doc/check-prelude.ss` compares the macro index in
  `src/gerbil/core/macros.md` with the prelude exports at each phase.
- `highlight.css`: the colours of `:std/text/markup/highlight`, which highlights at build
  time, so the static pages have it without JavaScript. Scheme (with REPL transcripts: `> ` prompts, dimmed results), shell, and
  a lexer for JavaScript, C, JSON and Haskell. `text` and mermaid stay plain. The colours are
  CSS variables, light and dark.
- `favicon.svg`, `favicon.png`, `apple-touch-icon.png`: the gerbil drawn again for small sizes.
- `app/`: the app. `#/` is the front page (`home.ss`, after cons.io), `#/<id>` a page,
  `#/<id>#<heading>` a heading. It loads the `<main>` of the static page.
- `make doc` is `doc-app` then `doc-pages` (the generator). `doc-app` copies `build-js/repl`
  into `build/doc/repl` when there is one, empties `build/doc/app`, and builds the app into
  `build/doc`. The generator then puts a static front page inside the `<gerbil-doc>` of the
  app's `index.html`, and its style in the `<head>` (`write-front` and `front-head` in
  `make-doc.ss`; without the app it writes `index.html` itself). It is the page without
  JavaScript, and what shows while the app loads: `define-element` gives each shadow root a
  `<slot>` until the first render, so there is no blank page between the two. It looks like
  the app's front page (`app.ss`, `home.ss`) in the same places, so keep them in step, and
  lists the sections and their pages below. Regenerate the pages after building the app on
  its own.

## The JavaScript build

- Configure Gerbil with `--enable-targets=js` (the default is C only).
- `GERBIL_JS_REPL=yes ./run.sh src/gerbil/js/build.sh "$PWD/build-js"`, then in
  `src/gerbil/js`: `pnpm install` and `BUILD_DIR=<checkout>/build-js pnpm build`. Without
  `GERBIL_JS_REPL=yes` there is no `build-js/repl`, and the site has no REPL. The build script
  compiles the standard library into `build-js/lib/std` unless `GERBIL_JS_STD=no`. Use the
  same Gerbil for the standard library, runtime and expander.
- `build.sh` copies `src/gerbil/js/index.html` into `build-js/repl`; after a change to it,
  copy it again or rerun `build.sh`.
- Check the app in a real browser: `python3 -m http.server -d build/doc --bind 0.0.0.0 <port>`
  serves the site to other machines on the network.

## Conventions

- `:std/format` uses `%` directives in v0.19: `(format "%a" 1)` is `"1"`, `%s` writes, `%%` is
  a `%`. `~a` is an error ("unused format string arguments", a syntax error for a literal
  format string). Write `%` in code and in the examples of the docs. See
  [src/std/format.md](../src/std/format.md).
- New files start with `;;; © Gerbil contributors`.
- Commit only when the user asks; build with at most 10 cores.

## Standard library reference

- Keep a package overview next to its directory. For example, `src/std/struct.md`
  introduces the modules in `src/std/struct/`. If the package also has an
  importable façade, use that page for both. Distinguish a path prefix from a
  module a reader can import. Keep substantial material such as the Ensemble
  overview, deployment guide and cookbook together with their package.
- Keep module pages beside the source. Open with the module's purpose, its
  literal import in a Scheme block and any platform or build prerequisites.
  Follow the conventions in `src/std/AGENTS.md`. Put **Migration notes**, when
  present, before **Exports**, the linked table of public bindings. Group generated names
  under their type and link re-exports to the owning entry.
- Use [Queues](../src/std/struct/queue.md) as the model for module reference
  pages. Package overviews and general guides can follow their own structure.
  After **Exports**, use one `## Reference` with level-three subsections in
  this order — **Types and templates**, **Implemented interfaces**,
  **Constants**, **Macros**, **Procedures**. Give individual entries
  level-four headings. Omit empty subsections. A module that only re-exports
  bindings can link to their definitions from **Exports** and end there.
- Introduce templates before their concrete types. Explain each parameter,
  give a named instance and show what the default constructor accepts.
  Keep the type's constructors, predicates and accessors together.
- Under **Implemented interfaces**, link to each contract and describe what
  callers observe, including traversal order, consumption and resource ownership.
- Group related constants together. Use their natural order for scales such
  as [log levels](../src/std/log/level.md). In **Macros**, show the forms
  a caller writes and explain any bindings or evaluation rules. Keep inline
  procedures in **Procedures**.
- Alphabetize **Macros** and **Procedures** separately by binding. Put the
  export rows in page order. Keep related variants together when they
  share an entry.
- Put shared concepts and examples in **Overview** before **Exports**.
  Keep examples specific to a binding with its entry. Document
  effects, ownership, failure modes, order and costs where they affect the
  caller. Explain which operations mutate or consume the input. Avoid
  repeating an entire chapter of the guide.
- Give each binding a stable heading. Show Gerbil declaration heads with
  their actual type parameters, contracts, defaults, keyword arguments and
  declared results, omitting procedure bodies. Show distinct arities together.
  Use syntax patterns for macros. Group methods under their interface, and
  constructors, predicates and accessors under the type. Give a concrete
  instance of each template. Show a forward alias such as `@Statement` as
  `Statement` in signatures and omit the alias from the exports table.
  For parameters, include the initial value and
  dynamic scope. For errors, describe what raises them and how to inspect them.
- Use Scheme fences for code. Use `>` prompts for REPL transcripts, or plain
  forms with expected results in comments for copyable examples. Run examples
  with the checkout's tools, check the exported names against the current
  module, and check links and anchors in the rendered site. Preserve published
  page IDs when moving pages. Use source-relative links.
