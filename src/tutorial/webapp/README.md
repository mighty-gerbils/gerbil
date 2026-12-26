# 1. A Web App in Gerbil

Chapter 1 of [Building a web service in Gerbil](../README.md#building-a-web-service-in-gerbil) ·
Next: [2. An End-to-End Web App](../fullstack.md)

This site is a web app written in Gerbil, compiled to JavaScript. The pages, the navigation,
the search and the REPL at the bottom are all Gerbil modules. This tutorial goes through how
it was built. It starts from nothing, with a smaller app of the same kind, and then shows how
the documentation app grows from that.

The smaller app is in `src/tutorial/webapp`: a button that counts, and a list of things to do
that is kept in the browser and shows a tip it fetches. The documentation app is in `doc/app`.

**Where this fits.** This is the first of four chapters that build a web service in Gerbil,
from the page in the browser to servers that you run and command from your workstation. This
chapter is the browser: everything here runs in the page, and the only server it needs is one
that hands out files. [Chapter 2](../fullstack.md) gives an app like this one a server of its
own, with an API and a database. [Chapter 3](../httpd/README.md) goes into the HTTP server, and
[Chapter 4](../ensemble/README.md) into the ensembles that run it on other machines.

## The idea

Gerbil compiles to JavaScript as well as to C, with `-target js`. The npm package
`gerbil-scheme` is the runtime: Gambit's JavaScript backend with Gerbil on top. The package
`gerbil-loader` lets a bundler import `.ss` files: it compiles them when you build, so the
browser only gets JavaScript and the runtime.

The app is built from three things:

- [vite](https://vite.dev) builds the page, with `gerbil-loader/vite` for the `.ss` files.
- Custom elements, `<todo-list>` and so on. Each is a Gerbil module that defines its element,
  with a shadow root and a render procedure, as [Lit](https://lit.dev) does in JavaScript. The
  module that does this is `element.ss`, about 200 lines.
- `:std/js`, the way from Gerbil to JavaScript. It reads JavaScript written in Gerbil source
  after a backslash, `\document.title`.

There is a little JavaScript left. `main.js` imports the modules, and `shell.js` hands the
Gerbil code what only the bundler has: stylesheets, and the URLs of images.

## What you need

The JavaScript target is new in Gerbil v0.19, and it takes two steps to set up.

1. A Gerbil with the JavaScript target, built from source:

   ```sh
   ./configure --enable-targets=js
   make -j8
   ```

2. The runtime, the compiler and the standard library in JavaScript, and the npm packages.
   From the top of the source tree:

   ```sh
   ./run.sh src/gerbil/js/build.sh "$PWD/build-js"
   cd src/gerbil/js
   pnpm install
   BUILD_DIR="$OLDPWD/build-js" pnpm build
   ```

   `build.sh` also compiles `:std` into `build-js/lib/std`. That takes a while and a few GB of
   memory. See `src/gerbil/js/README.md` for more.

   The compiled library has to come from the same Gerbil and Gambit as the runtime that
   loads it. A library from another build loads, then fails at the first call into a
   procedure of the runtime that changed, with errors such as `Wv is not a function`. After
   you update the source tree, run both commands again.

The Gambit of the v0.19 source tree reads the newer JavaScript syntax used below: objects,
arrow functions, `?.`, `??` and template literals.

Then, in `src/tutorial/webapp`:

```sh
pnpm install
pnpm dev
```

## The project

`package.json` depends on `gerbil-scheme` for the runtime and on `gerbil-loader` and `vite`
to build. In the source tree they are links to `src/gerbil/js`:

```json
"devDependencies": {
  "gerbil-loader": "link:../../gerbil/js/gerbil-loader",
  "vite": "^8.2.2"
},
"dependencies": {
  "gerbil-scheme": "link:../../gerbil/js/gerbil-scheme"
}
```

`vite.config.js` adds the plugin:

```js
import { defineConfig } from 'vite'
import gerbil from 'gerbil-loader/vite'

export default defineConfig({
  base: './',
  plugins: [gerbil()],
})
```

`index.html` uses the elements, and loads `main.js`:

```html
<body>
  <h1>A web app in Gerbil</h1>
  <todo-counter></todo-counter>
  <todo-list></todo-list>
</body>
```

`main.js` imports `shell.js` first, as imports run in order, then the Gerbil modules. A
Gerbil module needs no exports to be imported: it defines its element as it loads.

```js
import './shell.js'
import './counter.ss'
import './todo.ss'
```

`shell.js` makes the stylesheet that each shadow root adopts. The documentation app's
`shell.js` also imports Tailwind, the highlighting of the code and the images. A Gerbil
module can't import a `.css` file, so this goes through `globalThis.gerbilDoc`, which
`element.ss` reads.

```js
const sheet = new CSSStyleSheet()
sheet.replaceSync(css)
globalThis.gerbilDoc = { sheets: [sheet] }
```

## JavaScript from Gerbil: :std/js

`:std/js` is a module of the standard library that was written for this app. It
has two levels.

The first is JavaScript in a string, with `@1@` for the first argument and so on. `js`
gives a value, and `js!` is for statements:

```scheme
(import :std/js)
(js "@1@ + @2@" 1 2)                       ; 3
(js! "console.log(@1@);" "hello")
(js-get (js-global 'document) 'title)      ; the title of the page
(js-put! (js-global 'document) 'title "Hi")
```

Values convert as they do at the REPL (see [Gerbil in JavaScript](../javascript.md)).
Strings, numbers and booleans stay the same. Lists and vectors become arrays, and arrays
come back as vectors. A procedure becomes a function. Any other object is a `#<foreign>`
that Gerbil holds and passes back.

A promise is waited for, so `(js "fetch(@1@).then(r => r.json())" url)` gives the JSON. A
Gerbil procedure that JavaScript calls returns a promise: it runs later, not at once. This
matters for events (see [Events](#events)).

The second level is JavaScript written as JavaScript. Gambit's reader reads `\expr` as
*infix syntax*, SIX, and `:std/js` has the macro that turns it into the string form. Inside
it, another backslash marks a Gerbil expression:

```scheme
(def (set-title! title)
  \(document.title = \title))

(def (load-items)
  (let (saved \localStorage.getItem("todo-items"))
    (if (string? saved) (vector->list \JSON.parse(\saved)) [])))
```

There are two rules about where SIX ends:

- Outside parentheses, it ends at a space. `\localStorage.getItem("todo-items")` has no
  space, so it needs no parentheses, but `\(fetch(url).then(r => r.json()))` does.
- The backslash inside reads one Gerbil *datum*, so `\a.b` is the symbol `a.b`. To use a
  property of a Gerbil value, put it in parentheses: `(\root).querySelector("main")`.

With the patched reader, SIX also has JavaScript's objects, arrow functions, `?.`, `??`,
spread, regular expressions and template literals, in backquotes as in JavaScript:

```scheme
(post-to-repl! \({gerbil: "run", input: \input}))

(def (fetch-tips)
  \(fetch("tips.json").then(r => r.json())))

(def (set-title! count)
  \(document.title = `${\count} to do`))

\(decodeURIComponent(location.hash.replace(/^#\/?/, "")))
\((\root).querySelector("iframe")?.contentWindow?.postMessage(\message, location.origin))
```

SIX has no statements such as `const` or `if` inside a function, so a function with a body
of statements stays a `js!` string.

## Elements

`element.ss` defines custom elements in Gerbil. `define-element` takes the name of the
element and procedures for its life:

```scheme
(define-element "todo-list"
  render: render          ; (render self) → the tree of its shadow root
  connected: connected    ; when it is put in the page, before the first render
  disconnected: void)     ; when it is taken out
```

The tree is a list, as in SXML, with keywords for the attributes. It is easiest to write
with quasiquote:

```scheme
`(form on-submit: ,(on add! submit-filter)
   (input name: "text" placeholder: "Something to do")
   (button "Add"))
```

- A string or a number is text, `#f` and `#!void` are nothing, and a list that doesn't start
  with a symbol is the list of its elements, so `(map ...)` can go in a tree.
- An attribute that is `#t` is there and empty, and one that is `#f` isn't there.
- `value:` sets the property of an input, not its attribute.
- `(raw html)` is HTML, as the only child of its element. The documentation app shows its
  pages this way.
- `on-click:` and other `on-` attributes are listeners.

`(element-update! self)` renders the element again. It doesn't replace the DOM: it patches
it, as Lit does. An attribute only changes when its value in the tree changes, so the page
keeps what the user did in it: an open `<details>`, the text typed in an input, an iframe
and the page in it. The patch is JavaScript, in a `js!` string in `element.ss`. The tree
crosses into JavaScript as arrays, once per render.

`(element-state self)` is a hash table for the state of each element. `element-emit` sends a
DOM event that crosses shadow roots. `element-listen!` listens to `window` or another target
while the element is in the page.

### The counter

`src/tutorial/webapp/src/counter.ss` is the smallest element:

```scheme
(import "element")
(export)

(def (render self)
  (let* ((state (element-state self))
         (count (hash-ref state 'count 0)))
    `(button on-click: ,(lambda (event)
                          (hash-put! state 'count (+ count 1))
                          (element-update! self))
             "clicked " ,count " times")))

(define-element "todo-counter" render: render)
```

### Events

A Gerbil procedure that JavaScript calls runs later, so it can't call `preventDefault` in
time: the form is already sent, or the link is already followed. `element.ss` handles this
with a *filter*. `(on procedure "filter")` calls the filter, a JavaScript function, at once
with the event. When the filter gives something other than `undefined`, the procedure is
called with that.

The form of the to-do list stops the page from loading, takes the text and clears the input,
all in the filter, a string of JavaScript:

```scheme
(def submit-filter
  "(event) => {
     event.preventDefault();
     const input = event.target.elements.text, text = input.value.trim();
     input.value = '';
     return text || undefined;
   }")
```

`render` gives the form the listener. The backquote here is Gerbil's quasiquote, as in every
tree, not that of SIX: the tree is a list, and `,` puts the value of a Gerbil expression in
it, here the listener that `on` makes. Gerbil gets the text. (The `render` of `todo.ss` also
has a button to take each item off the list.)

```scheme
(def (render self)
  `(section
    (form on-submit: ,(on (lambda (text) (items-set! self (append (items self) [text])))
                          submit-filter)
          (input name: "text" placeholder: "Something to do" autocomplete: "off")
          (button "Add"))
    (ul ,(map (lambda (item) `(li ,item)) (items self)))))
```

The documentation app does the same for links, keys and messages from the REPL. A filter
only lets the events it cares about through, so Gerbil doesn't run for each key.

An error in a Gerbil procedure that reaches JavaScript stops the runtime. `element.ss`
catches errors in listeners and lifecycle procedures, and sends them to `console.error`.

### Threads

`connected` runs before the first render, so it shouldn't wait. The tips are fetched in a
thread of their own, and the element renders again when they arrive:

```scheme
(def (connected self)
  (let (state (element-state self))
    (hash-put! state 'items (load-items))
    (spawn (lambda ()
             (hash-put! state 'tips (fetch-tips))
             (element-update! self)))))
```

Gerbil's threads are green threads in the one JavaScript thread. A thread that waits for a
promise lets the others run.

## The documentation app

The documentation app is the same pattern, larger. `make doc` builds it in two steps.

1. `doc/make-doc.ss` runs in native Gerbil. It reads Markdown under `src/`
   with `:std/text/markup/md`, a parser written with `:std/text/parsec`.
   It uses `doc/nav.ss` for chapter order, page ids and exclusions, highlights
   examples, and writes the HTML pages and the navigation and search indexes.
2. Vite builds `doc/app` into the same directory.

The modules of `doc/app/src`:

- `element.ss`, as above.
- `base.ss`: what the elements share. It re-exports `element.ss` and adds the URLs of the
  images and the light and dark theme.
- `site.ss`: the navigation tree, the search over the index, and the input of an example for
  the REPL. It is plain Gerbil, with no JavaScript in it.
- `home.ss`: `<gerbil-home>`, the front page.
- `app.ss`: `<gerbil-doc>`, everything else.

`app.ss` keeps its state in variables of the module, as there is one `<gerbil-doc>`. It
routes on `location.hash`: `#/tutorials/webapp#the-idea` is a page and a heading. For a
page it fetches the HTML, takes its `<main>` with `DOMParser`, and puts it in the tree with
`raw`:

```scheme
(def (fetch-main id)
  \(fetch(\(site-url (string-append id ".html")))
     .then(r => r.text())
     .then(text => new DOMParser().parseFromString(text, "text/html")
                     .querySelector("main")?.innerHTML ?? "")))
```

Each code example gets a bar with a *run* button. The REPL is the Gerbil REPL of
`src/gerbil/js`, in an iframe at the bottom. The app sends it the input with
`postMessage`, and the REPL says when it is ready with another message, which comes in
through a filter. The iframe stays in the DOM while the REPL is closed, as the patch doesn't
touch it, so the REPL keeps its state.

The style is Tailwind 4. Tailwind writes one stylesheet, but each element has a shadow
root, so `shell.js` imports the CSS as a string and makes a `CSSStyleSheet` that every
shadow root adopts. The classes are in the trees of the `.ss` files, and `tailwind.css`
tells Tailwind to look there:

```css
@source "./*.ss";
```

### Serving it

`make doc` writes plain files to `build/doc`: the pages, the indexes, the built app and the
REPL. There is no server code in it, and no `.ss` file that a server could run, so any HTTP
server can serve it. Gerbil's own does:

```sh
gerbil httpd config --root "$PWD/build/doc"
gerbil httpd server
```

The JavaScript is large: the REPL's compiler alone is about 14 MB. It is also repetitive,
so it compresses to a tenth of that. Compress the files once, after `make doc`, and the
server sends a copy that the browser accepts:

```sh
find build/doc -type f \( -name '*.js' -o -name '*.css' -o -name '*.html' -o -name '*.json' \) \
  -exec brotli -kf -q 11 {} \; -exec gzip -kf9 {} \;
```

For each `app.js` there is now an `app.js.br` and an `app.js.gz`. A browser that accepts brotli
gets the first, one that only accepts gzip the second, and any other the file itself. A copy
older than its file is ignored, so a stale copy is never sent. The server would gzip a file
for each request anyway, but brotli at its best level is too slow to do per request, and
compressing once costs nothing afterwards. See [precompressed files](../../std/net/http/server/handlers/file.md#precompressed-copies).

[Chapter 3](../httpd/README.md#part-2-develop-with-gxhttpd) explains that server, and
[Chapter 4](../ensemble/README.md) runs one on another machine.

## What was hard

- **The standard library.** The JavaScript `:std` has to match the runtime exactly (see
  [What you need](#what-you-need)).
- **Events.** Gerbil procedures run later, as promises do, hence the filters.
- **Errors.** An error that reaches JavaScript stops the runtime, so every procedure that
  JavaScript calls is wrapped.
- **SIX.** The reader of Gambit didn't know objects, arrow functions or template literals,
  and the macro that compiles SIX to JavaScript was only at the REPL. `:std/js` brings the
  macro to compiled modules, and a patch to Gambit adds the syntax.
- **Testing.** The app runs in [happy-dom](https://github.com/capricorn86/happy-dom) for
  tests, as a headless browser is heavy. happy-dom is close to a browser, but not the same,
  so check in a real browser at the end.

## Next: a server of its own

The to-do list keeps its items in the browser, and the documentation app only reads files. An
app that people share needs a server that decides what is true, and keeps it.
[Chapter 2, An End-to-End Web App](../fullstack.md), starts from a copy of this project and
builds a shared shopping list: the same elements and `:std/js` in the browser, an API in
between, and a Gerbil server with a database behind it.
