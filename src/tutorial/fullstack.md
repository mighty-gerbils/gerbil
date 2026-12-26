# 2. An End-to-End Web App in Gerbil

Chapter 2 of [Building a web service in Gerbil](README.md#building-a-web-service-in-gerbil) ·
Previous: [1. A Web App in Gerbil](webapp/README.md) ·
Next: [3. The HTTP Server](httpd/README.md)

This tutorial builds one small web app from the browser to the database, in Gerbil on both
sides: a shared shopping list. Everyone who opens the page sees the same list, and can add
to it, tick things off and remove them.

::: warning
The tutorial isn't finished. The browser, the server, the database, running several
servers and signing in are here, and work together. What follows is listed in [Still to come](#still-to-come).
:::

**Where this fits.** Read [Chapter 1, A Web App in Gerbil](webapp/README.md) first. It covers
what this one builds on: setting up the JavaScript target, `:std/js`, and the elements of
`element.ss`. This chapter adds what a shared app needs behind the page: an API, a server and a
database, then several servers, and sign-in. It touches each of the server's tools once, as
the app needs it. [Chapter 3](httpd/README.md) goes deeper into the HTTP server, and
[Chapter 4](ensemble/README.md) into the ensembles that run it.

## The shape

A click on *Add* goes through these, and the answer comes back the same way:

```text
browser      <shopping-list>, a custom element in Gerbil, compiled to JavaScript
   |         POST /api/items   {"text": "Bread"}
proxy        ends TLS, serves the built page, passes /api/ on
   |
server       a Gerbil program: checks the request, decides, answers in JSON
   |
database     keeps the list: SQLite first, PostgreSQL later
```

Each part knows only the one below it. The browser knows the API and nothing of the
database, so SQLite can become PostgreSQL without a change to the page. The proxy starts as
an ordinary one, such as nginx, and can be replaced by one in Gerbil later.

The page and the API have the same origin, the proxy's, so there is no CORS to set up, and a
sign-in cookie works for both.

**The server decides.** Anyone can send a request without the page, so the server checks
everything, always. What the browser checks is a kindness to the user: it saves a trip.

## The API

The API is the contract between the two sides. Write it down before either of them: then
each can be written, and tested, without the other.

An item is an object:

```json
{"id": 1, "text": "Milk", "done": false}
```

| Request                  | Body              | Answer                      |
|--------------------------|-------------------|-----------------------------|
| `GET /api/items`         |                   | `200`, `{"items": [...]}`   |
| `POST /api/items`        | `{"text": "..."}` | `201`, the new item         |
| `PUT /api/items/<id>`    | `{"done": true}`  | `200`, the changed item     |
| `DELETE /api/items/<id>` |                   | `204`, no body              |

An error is a status and a sentence that the page can show, `{"error": "..."}`:

| Status | When                                       |
|--------|--------------------------------------------|
| `400`  | the text is empty, or over 200 characters  |
| `401`  | nobody is signed in, or the session is over |
| `404`  | there is no item with that id              |

Two choices to notice:

- The list is in an object, not a bare array. A field can be added next to `items` later
  without breaking the pages that are already open.
- The browser sends `done: true`, not "toggle". If two people tick off the milk at the same
  time, it is ticked off. Two toggles would undo each other.

### What both sides share

With one language on both sides, a rule can be written once. `entry.ss` has no JavaScript and
no database in it, so it compiles for the browser and for the server:

```scheme
(export (struct-out entry) text-problem)

(defstruct entry (id text done))

;; What is wrong with the text of an item, or #f.
(def (text-problem text)
  (cond
   ((not (string? text)) "The text is missing.")
   ((string=? text "") "The text is empty.")
   ((> (string-length text) 200) "The text is over 200 characters.")
   (else #f)))
```

## The browser

Start from a copy of `src/tutorial/webapp`: keep `package.json`, `element.ss` and `shell.js`,
put `<shopping-list></shopping-list>` in `index.html`, and import `./list.ss` in `main.js`.

### A stand-in for the server

There is a contract, so the page doesn't have to wait for the server. This `vite.config.js`
answers `/api/items` from a list in memory, for `vite` and for `vite preview`:

```js
import { defineConfig } from 'vite'
import gerbil from 'gerbil-loader/vite'

let next = 2
let items = [{ id: 1, text: 'Milk', done: false }]

const problem = (text) =>
  typeof text !== 'string' ? 'The text is missing.'
  : text === '' ? 'The text is empty.'
  : text.length > 200 ? 'The text is over 200 characters.'
  : null

// The status and the value of the answer. path is what follows /api/items.
const handle = (method, path, body) => {
  if (method === 'GET') return [200, { items }]
  if (method === 'POST') {
    const { text } = JSON.parse(body)
    if (problem(text)) return [400, { error: problem(text) }]
    const added = { id: next++, text, done: false }
    items.push(added)
    return [201, added]
  }
  const item = items.find((item) => item.id === Number(path.slice(1)))
  if (!item) return [404, { error: 'That item is gone.' }]
  if (method === 'PUT') {
    item.done = JSON.parse(body).done === true
    return [200, item]
  }
  if (method === 'DELETE') {
    items = items.filter((other) => other !== item)
    return [204]
  }
  return [405, { error: 'Not a method of this address.' }]
}

const answer = async (req, res) => {
  let status, value
  try {
    let body = ''
    for await (const chunk of req) body += chunk
    ;[status, value] = handle(req.method, req.url, body)
  } catch {
    [status, value] = [400, { error: 'The request could not be read.' }]
  }
  res.statusCode = status
  res.setHeader('Content-Type', 'application/json')
  res.end(value ? JSON.stringify(value) : '')
}

const use = (server) => { server.middlewares.use('/api/items', answer) }
const standIn = { name: 'stand-in-api', configureServer: use, configurePreviewServer: use }

export default defineConfig({
  base: './',
  plugins: [gerbil(), standIn],
})
```

When there is a real server, `standIn` goes, and Vite passes the requests on to it, in
`vite preview` too:

```js
server: { proxy: { '/api': 'http://localhost:8080' } },
```

::: tip
In development, Vite compiles each `.ss` file when the browser first asks for it. The first
load after a start, or after a change to a module that many others import, can take up to a
minute. It isn't broken. A built page has none of this.
:::

### Talking to the server

All requests go through one procedure. Every rule that holds for all of them is then said
once: how JSON is read, what an error is, and what happens when the session is over.

```scheme
;;; api.ss: the API of the server, for the browser
(import :std/js "entry")
(export fetch-items add-item! set-done! remove-item! (struct-out refusal))

;; What request raises when the server says no, or nothing: a message for the user.
(defstruct refusal (message))

;; The status of the answer, its JSON, and whether the body could be read: an empty one can,
;; and one that isn't JSON can't. The status is 0 if there was no answer.
(def (send method path body)
  (js "fetch(@2@, {
         method: @1@,
         headers: @3@ ? { 'Content-Type': 'application/json' } : {},
         body: @3@ ? JSON.stringify(@3@) : undefined,
         signal: AbortSignal.timeout(15000),
       }).then((r) => r.text().then((text) => {
         let value = false, ok = true;
         try { if (text) value = JSON.parse(text, (key, v) => v === null ? false : v); }
         catch { ok = false; }
         return { status: r.status, ok, value };
       })).catch(() => ({ status: 0, ok: false, value: false }))"
      method path body))

(def (request method path (body #f))
  (let* ((answer (send method path body))
         (status (js-get answer 'status))
         (ok     (js-get answer 'ok))
         (value  (js-get answer 'value))
         (reason (and value (js-get value 'error))))
    (cond
     ((and ok (<= 200 status 299)) value)
     ((= status 0)     (raise (make-refusal "The server can't be reached.")))
     ((= status 401)   (raise (make-refusal "Please sign in again.")))
     ((string? reason) (raise (make-refusal reason)))
     (else (raise (make-refusal "Something went wrong on the server."))))))

(def (object->entry object)
  (let ((id   (js-get object 'id))
        (text (js-get object 'text))
        (done (js-get object 'done)))
    (unless (and (number? id) (string? text) (boolean? done))
      (error "Not an item" id text done))
    (make-entry id text done)))

(def (item-path id) (string-append "/api/items/" (number->string id)))

(def (fetch-items)
  (map object->entry (vector->list (js-get (request "GET" "/api/items") 'items))))

(def (add-item! text)
  (request "POST" "/api/items" (js-object text: text)))

(def (set-done! id done)
  (request "PUT" (item-path id) (js-object done: done)))

(def (remove-item! id)
  (request "DELETE" (item-path id)))
```

What crosses from JavaScript needs care, and this is where to take it:

- **`null` and `undefined` are true in Gerbil**, as everything but `#f` is, so
  `(if (js-get x 'note) ...)` takes the wrong branch. The function given to `JSON.parse`
  turns each `null` into `false`, which arrives as `#f`. If your API gives `null` and `false`
  different meanings, convert them in another way. It can't help with a field that isn't
  there, which is `undefined`: test for what you expect, as `(string? reason)` does.
- **Arrays arrive as vectors**, not lists, hence `vector->list`.
- **Objects stay JavaScript's.** `object->entry` makes a Gerbil structure of each at once, and
  checks its fields. A field that is missing or misspelled is then an error here, not an
  empty place on the page.
- **A `200` can be wrong.** A proxy may answer with an HTML page of its own. A body that isn't
  JSON is an error, whatever its status. An empty one is fine: that is the `204`.

A `401` has its place too. An expired session otherwise looks just like a broken page: every
part of it fails, each in its own way. With [a sign-in](#signing-in), this one line sends the
user there.

### The state

The element keeps its state in Gerbil, and `render` draws the page from it. Nothing else
changes the page. The state is small:

- `items`: the list, or `#f` before the first one arrives
- `failed`: why the last request for the list failed, or `#f`
- `loading`: `#t` while a request for the list is out
- `request`: the number of the last request for the list
- `problem`: what went wrong with the last change, or `#f`
- `adding`: `#t` while a new item is on its way

```scheme
;;; list.ss: <shopping-list>
(import :std/js "element" "entry" "api")
(export)

(def (state-ref self key) (hash-ref (element-state self) key #f))
(def (state-set! self key value) (hash-put! (element-state self) key value))

;; What to tell the user. An error that isn't a refusal is a mistake in the code: the user
;; can't do anything about it, so the details go to the console.
(def (message e)
  (if (refusal? e)
    (refusal-message e)
    (begin
      (js! "console.error(@1@);"
           (call-with-output-string (lambda (port) (display-exception e port))))
      "Something went wrong.")))

;; Fetches the list in a thread. If a newer request has started by the time this one is
;; answered, the answer is old, and is dropped.
(def (load! self)
  (let (number (+ 1 (or (state-ref self 'request) 0)))
    (state-set! self 'request number)
    (state-set! self 'loading #t)
    (element-update! self)
    (spawn
     (lambda ()
       (let* ((items #f)
              (failed (with-catch message (lambda () (set! items (fetch-items)) #f))))
         (when (= number (state-ref self 'request))
           (state-set! self 'loading #f)
           (state-set! self 'failed failed)
           (unless failed (state-set! self 'items items))
           (element-update! self)))))))

;; Makes a change on the server, then fetches the list again. It gives #t if the change
;; was made.
(def (change! self change)
  (let (problem (with-catch message (lambda () (change) #f)))
    (state-set! self 'problem problem)
    (load! self)
    (not problem)))
```

`load!` returns at once. A fetch must never hold up the first render, or the user looks at
an empty page while the network does its work.

The number is there because answers can arrive out of order. Say the window gets the focus,
which fetches the list, and the user ticks off the milk at once, which fetches it again. If
the first answer comes last, then without the check the milk would be back.

`change!` doesn't edit the list in the browser. It asks for it again, which also brings what
the others have changed in the meantime. It also helps with a request that timed out: the
server may have done it all the same, and the new list shows whether it did. That is one more
request per change, and it is always right. Make it cleverer when it is too slow, not before.

### Drawing it

Loading, failed, and empty are three different things, and a page that draws them the same
way leaves the user guessing. A list that is already there stays when a later request fails,
with the reason above it:

```scheme
(def (render self)
  (let ((items   (state-ref self 'items))
        (failed  (state-ref self 'failed))
        (loading (state-ref self 'loading)))
    `(section
      (form on-submit: ,(on (cut add! self <>) submit-filter)
            (input name: "text" placeholder: "What do we need?" autocomplete: "off")
            (button disabled: ,(state-ref self 'adding) "Add"))
      (p role: "alert" ,(or (state-ref self 'problem) ""))
      (p role: "alert" ,(or failed ""))
      (button hidden: ,(not failed) disabled: ,loading
              on-click: ,(lambda (event) (load! self))
              ,(if loading "Loading…" "Try again"))
      ,(cond
        ((not items) `(p ,(if loading "Loading…" "")))
        ((null? items) '(p "Nothing to buy."))
        (else `(ul ,(map (cut item self <>) items)))))))

(def (item self entry)
  (let ((id (entry-id entry)) (text (entry-text entry)) (done (entry-done entry)))
    `(li ,(if done `(s ,text) text) " "
         (button on-click: ,(lambda (event) (change! self (lambda () (set-done! id (not done)))))
                 ,(if done "Undo" "Done")) " "
         (button on-click: ,(lambda (event) (change! self (lambda () (remove-item! id))))
                 "Remove"))))
```

The two alerts and the *Try again* button are always in the tree, empty or hidden when there
is nothing to say. The patch goes by position: an element that comes and goes moves the ones
after it, which are then built again, and lose the keyboard focus. Screen readers also
announce a change in an alert more reliably than a new alert.

### Adding an item

A Gerbil procedure that handles an event runs after the event is over. What has to happen
during it, here stopping the form from loading a page and reading the input, goes in the
JavaScript *filter* (see [Events](webapp/README.md#events)):

```scheme
(def submit-filter
  "(event) => {
     event.preventDefault();
     return event.target.elements.text.value.trim();
   }")

(def (add! self text)
  (let (problem (text-problem text))
    (cond
     ((state-ref self 'adding) (void))
     (problem
      (state-set! self 'problem problem)
      (element-update! self))
     (else
      (state-set! self 'adding #t)
      (element-update! self)
      (let (added (change! self (lambda () (add-item! text))))
        (state-set! self 'adding #f)
        (element-update! self)
        (when added (clear-input! self text)))))))

;; Empties the input, unless something else has been typed in it since.
(def (clear-input! self text)
  (js! "const input = @1@.shadowRoot.querySelector('input');
        if (input.value.trim() === @2@) input.value = '';"
       self text))
```

The filter doesn't clear the input, unlike the one in the to-do list. There the item was
saved at once. Here it goes over a network, and if that fails, the text should still be in
the input for another try. It is also there while the request is out, so a second press of
*Add* would add it twice: `adding` stops that. `change!` never raises an error, so `adding`
is always cleared.

`text-problem` is the shared rule from `entry.ss`. The server uses the same one, and there it
counts.

### Starting it

```scheme
(def (connected self)
  (element-listen! self (js-global 'window) "focus" (lambda (event) (load! self)))
  (load! self))

(define-element "shopping-list" render: render connected: connected)
```

The list is shared, so it can change while the page is open. Fetching it again when the
window gets the focus is a cheap way to be up to date when someone looks. The old list stays
on the page until the new one is there. An update pushed by the server can come later.

### What belongs in JavaScript

Most of an app is state, requests and drawing, and that is Gerbil. Some things are easier in
a small piece of JavaScript next to it:

- anything that must happen during an event: `preventDefault`, `stopPropagation`, reading an
  input;
- work that follows the pointer: dragging, the delay before a tooltip, placing a popup;
- a JavaScript library: wrap it, and give Gerbil a few functions to call.

Keep the drawing in Gerbil even then, so that there is one place that decides what is on the
page.

Custom elements also make it possible to move an existing app to Gerbil a piece at a time. A
page can have elements in Gerbil next to elements in JavaScript, and the server doesn't
notice.

### Before you call it done

Build the page with `pnpm build`, look at it with `pnpm preview`, and use it in a real browser.
Code that compiles can still have a dialog that never opens. For this app:

- Add, tick off and remove an item, with the page open in two windows.
- Stop the server, and add something: the page should say so, and keep the list and the text.
- Press *Add* twice, quickly.
- Remove an item in one window, then tick it off in the other.
- Slow the network down in the browser's developer tools, and look at the first load.

Don't edit the sources while `vite build` runs: it reads them as it goes.

## The server

The server is Gerbil compiled to a native program. It goes in the same project as the page,
so that both can use `entry.ss`. Two files make the project a Gerbil package. `gerbil.pkg`
names it:

```scheme
(package: shopping)
```

and `build.ss` says what to compile. `api.ss` and `list.ss` aren't in it, as they are for the
browser:

```scheme
#!/usr/bin/env gxi
(import :std/build-script)
(defbuild-script
  '("src/entry" "src/store" "src/server"
    (exe: "src/main" bin: "shopping")))
```

### Answering a request

A handler gets the request and an object to answer with. [Chapter 3](httpd/README.md#write-the-handler)
has more on both, and on the muxes that choose a handler for each address. This one works
out the answer first, as a status and a value, and writes it in one place:

```scheme
;;; server.ss: the API, as a handler for gerbil httpd
(import :std/net/http/server :std/encoding/json :std/text/rx "entry" "store")
(export request-handler)

(def json-headers '(("Content-Type" . "application/json")))

;; gerbil httpd calls this once, when it starts.
(def (request-handler (store (open-store (getenv "SHOPPING_DB" ":memory:"))))
  => RequestHandler
  (new-closure-handler
   (lambda ((req : Request) (res : ResponseHandler))
     (let ((values status value)
           (with-catch
            (lambda (e)
              (if (bad-request? e)
                (values Bad-Request (failure (bad-request-message e)))
                (begin
                  (display-exception e (current-error-port))
                  (values Internal-Server-Error
                          (failure "Something went wrong on the server.")))))
            (lambda () (answer store req))))
       (res.write! status json-headers (if value (json->u8vector value) #u8()))))))
```

As in the browser, there are two kinds of errors. A `bad-request` is about what was sent,
and its message is for the user. Anything else is a mistake in the code, or a database that
doesn't answer: the details go to the log, and the user gets a sentence that gives nothing
away.

### Deciding

`answer` is the table of [the API](#the-api) as code:

```scheme
(defstruct bad-request (message))

(def (failure message) (hash (error message)))

(def (entry->json entry)
  (hash (id (entry-id entry)) (text (entry-text entry)) (done (entry-done entry))))

;; The status and the value of the answer. The value is #f for an empty one.
(def (answer store (req : Request))
  (let (id (path-id req.url.path))
    (def (found entry value)
      (if entry (value entry) (values Not-Found (failure "That item is gone."))))
    (cond
     ((not id) (values Not-Found (failure "There is nothing here.")))
     ((eq? id 'all)
      (case req.method
        (("GET")
         (values OK (hash (items (map entry->json (store-items store))))))
        (("POST")
         (let* ((text (body-ref req "text")) (problem (text-problem text)))
           (if problem
             (values Bad-Request (failure problem))
             (values Created (entry->json (store-add! store text))))))
        (else (not-allowed))))
     (else
      (case req.method
        (("PUT")
         (let (done (body-ref req "done"))
           (unless (boolean? done) (raise (make-bad-request "Is it done or not?")))
           (found (store-set-done! store id done)
                  (lambda (entry) (values OK (entry->json entry))))))
        (("DELETE")
         (found (store-remove! store id)
                (lambda (entry) (values No-Content #f))))
        (else (not-allowed)))))))

(def (not-allowed)
  (values Method-Not-Allowed (failure "Not a method of this address.")))
```

The `POST` is where `text-problem` counts. The browser has already asked it, but this request
may not come from the page.

### Reading what was sent

Nothing in a request can be trusted: not the address, not the length, not the body.

```scheme
(def item-path (compile-rx "^/api/items(/([0-9]{1,9}))?$"))

;; all for /api/items, the number for /api/items/<number>, #f for anything else.
(def (path-id path)
  (match (rx-search item-path path)
    ([_ _ #f] 'all)
    ([_ _ id] (string->number id))
    (else #f)))

;; A field of the JSON object in the body. It is #!void if it is null, or not there.
(def (body-ref (req : Request) key)
  (let* ((header (aget "Content-Length" req.headers))
         (size   (and header (string->number header))))
    (unless (and size (<= 1 size 4096))
      (raise (make-bad-request "The request is empty, or too long.")))
    (let (body (make-u8vector size))
      (req.body.read body 0 size size)
      (let (object (with-catch false (cut u8vector->json body (JSONReadOptions object-as-hash: #t))))
        (unless (hash-table? object)
          (raise (make-bad-request "The request could not be read.")))
        (hash-ref object key #!void)))))
```

- The number in an address has at most nine digits, so it always fits an integer of the
  database.
- The length is checked before the memory for the body is allocated. 200 characters fit well
  within 4096 bytes.
- JSON's `null` is `#!void` on this side, and that is true too. So a field that is missing is
  also `#!void`, not `#f`: with `#f`, a `PUT` without `done` would mark the item as not done.

### Starting it

`main.ss` puts the API and the built page behind one address:

```scheme
;;; main.ss: the server, as a program
(import :std/net/http/server :std/log "server")
(export main)

(def (main (address "inet4:127.0.0.1:8080") (page "dist"))
  (using (server (new-http-server
                  (ServerConfig
                   listen: [address]
                   log: (console-log-sink)
                   mux: (new-static-mux
                         rest: "/api/items" (request-handler)
                         file: "/" (path-expand "index.html" page)
                         dir: "/assets" (path-expand "assets" page))))
                 : Server)
    (server.start!)
    (thread-sleep! +inf.0)))
```

`dir:` serves the files of a directory, and only those. Point it at the built page, never at
the project.

```sh
pnpm build
gerbil build
.gerbil/bin/shopping
```

The app is now at <http://localhost:8080>. While you work on the page, keep the server
running and use Vite next to it. In `vite.config.js`, take out `standIn` and add the `proxy`
line from [A stand-in for the server](#a-stand-in-for-the-server).

`curl` shows what the browser sees, and what it never sends:

```sh
curl -i -d '{"text": "Bread"}' http://localhost:8080/api/items            # 201
curl -i -X PUT -d '{"done": true}' http://localhost:8080/api/items/1       # 200
curl -i -X PUT -d '{}' http://localhost:8080/api/items/1                   # 400
curl -i -d '{"text": ""}' http://localhost:8080/api/items                 # 400
curl -i -X DELETE http://localhost:8080/api/items/99                       # 404
```

## The database

`store.ss` is the only file that knows there is a database. It uses the `DB` interface of
`:std/db`, which is the same for every database that has a driver. Where the list is kept is
then a setting, not a change to the code:

| `SHOPPING_DB`                          | The list is in                                 |
|----------------------------------------|------------------------------------------------|
| `:memory:`, or not set                 | memory (SQLite), and gone when the server stops |
| `shopping.db`                          | that file (SQLite)                             |
| `postgres://user:password@host:5432/db` | PostgreSQL                                     |

```scheme
;;; store.ss: the list, in a database
(import :std/db/interface :std/db/db :std/db/connpool :std/db/sqlite :std/db/postgresql
        "entry")
(export open-store close-store store-items store-add! store-set-done! store-remove!)

;; keep? says whether a connection is used again after an error.
(defstruct store (pool keep?))

;; where is a postgres:// address, the name of an SQLite file, or ":memory:".
(def (open-store where)
  (let* ((postgres? (string-prefix? "postgres://" where))
         (connect   (if postgres?
                      (lambda () (postgresql-connect where))
                      (lambda () (sqlite-open where))))
         (store (make-store (make-connection-pool connect (if postgres? 4 1))
                            (not postgres?)))
         (id    (if postgres?
                  "INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY"
                  "INTEGER PRIMARY KEY AUTOINCREMENT")))
    (try-times (if postgres? 20 1)
      (lambda ()
        (with-db store
          (lambda ((db : DB))
            (db.exec! (string-append "CREATE TABLE IF NOT EXISTS item (id " id
                                     ", text TEXT NOT NULL, done INTEGER NOT NULL DEFAULT 0)")
                      [])))))
    store))

;; Calls thunk, and again half a second after an error, at most that many times in all.
(def (try-times times thunk)
  (with-catch
   (lambda (e)
     (when (<= times 1) (raise e))
     (thread-sleep! .5)
     (try-times (- times 1) thunk))
   thunk))

(def (close-store store)
  (connection-pool-close (store-pool store)))
```

Only this procedure tells the databases apart. They write an automatic id in different ways,
and an open connection is a different thing in each. `AUTOINCREMENT` matters: without it,
SQLite can give the id of a removed item to a new one, and someone who ticks off the old one
in a page that isn't up to date would tick off the new one.

`done` is an integer, 0 or 1, as SQLite has no booleans.

PostgreSQL gets ten seconds to answer, as it may still be starting. There is a second reason:
when two servers create the table at the same moment, `IF NOT EXISTS` doesn't help, and one of
them gets an error. The next time it tries, the table is there.

### One connection, one user

The server answers many requests at once, each in its own thread, and a connection can only
do one thing at a time. The pool lends each to one thread:

```scheme
;; Calls proc with a connection that nobody else is using.
(def (with-db store proc)
  (let ((pool (store-pool store)) (ok #f))
    (let (driver (connection-pool-get pool))
      (unwind-protect
        (begin0 (proc (new-db driver)) (set! ok #t))
        (if (or ok (store-keep? store))
          (connection-pool-put pool driver)
          (connection-pool-release pool driver))))))
```

- **SQLite gets one connection.** With `:memory:` it must: each new connection would be an
  empty database of its own. The others wait for it, so the pool is also the lock.
- **PostgreSQL gets up to four**, opened as they are needed.
- **After an error**, a connection to PostgreSQL may be broken, so it is closed, and the next
  request opens a new one. The one to SQLite is kept, or the list in memory would be gone.

When PostgreSQL restarts, each connection in the pool fails once, and those requests get a
`500`. They aren't sent again automatically: if the answer to an `INSERT` was lost, the item
may have been added all the same.

### The queries

```scheme
(def (query store sql . args)
  (with-db store (lambda ((db : DB)) (map row->entry (db.query sql args)))))

(def (row->entry row)
  (with (#(id text done) row)
    (make-entry id text (= done 1))))

;; The one entry of a result, or #f.
(def (one entries) (and (pair? entries) (car entries)))

(def (store-items store)
  (query store "SELECT id, text, done FROM item ORDER BY id"))

(def (store-add! store text)
  (one (query store "INSERT INTO item (text) VALUES ($1) RETURNING id, text, done" text)))

;; These two give #f if there is no item with that id.
(def (store-set-done! store id done)
  (one (query store "UPDATE item SET done = $1 WHERE id = $2 RETURNING id, text, done"
              (if done 1 0) id)))

(def (store-remove! store id)
  (one (query store "DELETE FROM item WHERE id = $1 RETURNING id, text, done" id)))
```

The values are never put in the SQL text. They go separately, as `$1` and `$2`, so a text such
as `'); DROP TABLE item; --` is just an odd thing to buy. Use the numbers in the order in
which they first appear: SQLite counts them that way.

`RETURNING` answers two questions with one query: what the item looks like now, and whether
it was there at all. Asking first and changing after leaves a gap in which someone else can
remove it.

### Trying the others

```sh
SHOPPING_DB=shopping.db .gerbil/bin/shopping
```

Add something, stop the server and start it again: the list is still there. For PostgreSQL,
a container that is removed when it stops will do:

```sh
podman run --rm -p 127.0.0.1:55432:5432 -e POSTGRES_PASSWORD=shopping \
  docker.io/library/postgres:17-alpine
```

and in another terminal:

```sh
SHOPPING_DB=postgres://postgres:shopping@127.0.0.1:55432/postgres .gerbil/bin/shopping
```

Neither the page nor the API has changed. For a server that others use, don't put the
password on the command line, where it ends up in the history of the shell.

## Gerbil's own HTTP server

`main.ss` is a server of our own. Gerbil also comes with one, `gerbil httpd`, and `server.ss`
already fits it: the module exports `request-handler`, a procedure that can be called without
arguments and returns the handler. Which addresses it answers is configuration. Stop
`shopping`, and in the directory of the project:

```sh
gerbil httpd config --root "$PWD/dist" \
  --handlers '(("/api/items" . :shopping/src/server))'
gerbil httpd server
```

The app is at <http://localhost:8080> again, and the `curl` commands from
[the server](#starting-it-1) give the same answers. The first command writes
`.gerbil/httpd/config`, and it is needed only once. Run it again with other options to change
those and keep the rest, or with `--print` to see all of them.

- **A handler gets its address and all that is below it**: `/api/items/7` comes here too, and so
  does `/api/items/x`, which `path-id` answers with a `404`.
- **Everything below the root can be read by anyone.** It can also be run: a file that ends in
  `.ss` is a *servlet*, which the server loads and calls. That is on from the start. Make the
  built page the root, and never the project.
- **Start it again after `gerbil build` or `pnpm build`.** It loads the handler once, and it
  keeps files for up to two minutes.
- **Requests are logged** in `.gerbil/httpd/log/request.log`.

Which of the two? `shopping` is a single program that you can copy to a machine without Gerbil
(it needs the libraries of SQLite and OpenSSL), and what it serves is code. `gerbil httpd` needs
Gerbil there, and has nothing to compile when an address is added. The handler is the same, so
you can change your mind. Chapter 3 does both with another app: an
[embedded server](httpd/README.md#embed-the-server) and
[`gerbil httpd`](httpd/README.md#part-2-develop-with-gxhttpd), with
[servlets](httpd/README.md#try-a-change-without-rebuilding).

### More than one

One process uses one core, and when it stops, the app is gone. With `--reuse-port`, several can
listen on the same port, and the system spreads the connections over them. Each needs its own
place for the log. In two terminals:

```sh
gerbil httpd server --reuse-port --log-dir .gerbil/httpd/log-1
gerbil httpd server --reuse-port --log-dir .gerbil/httpd/log-2
```

Now add some items with `curl`, and ask for the list a few times:

```sh
for item in Bread Eggs Tea Jam; do
  curl -s -o /dev/null -d "{\"text\": \"$item\"}" http://localhost:8080/api/items
done
for n in 1 2 3 4 5 6; do curl -s http://localhost:8080/api/items; echo; done
```

There are two lists, each with a part of the items, and it is chance which one you get. That is
`:memory:`: each process has a memory of its own. What several servers share has to be outside
of them, so start PostgreSQL as in [Trying the others](#trying-the-others), and both servers with
the same `SHOPPING_DB`. Then there is one list again, whichever server answers.

That is why nothing else is kept in the server. `server.ss` has no variable with a list or a
count in it, and because of that, a second server needs no change to the code.

## An ensemble

Two terminals are fine for a try. After that, something has to start the servers, start one
again when it dies, and tell you how they are. In Gerbil that is an *ensemble server*: a process
that runs services, which you ask and command from another terminal, or another machine.
[Chapter 4](ensemble/README.md) explains the ideas, and does this with two machines. Here is
the shopping list, with three workers, on one.

### The app as a service

The service says what a worker serves, and how many there are:

```scheme
;;; service.ss: the app as a service of an ensemble server
(import :std/net/http/server :std/ensemble/svc/app/httpd :std/misc/ports "server" "store")
(export new-shopping-params shopping-mux)

;; What each worker serves. It starts in the directory of the service.
(def (shopping-mux)
  => ServerMux
  (new-static-mux
   rest: "/api/items" (request-handler (open-store (database)))
   file: "/" "www/index.html"
   dir: "/assets" "www/assets"))

;; The address of the database is in a file, as it has a password.
(def (database)
  (car (read-file-lines (getenv "SHOPPING_DB_FILE"))))

;; config is the list in shopping.ss.
(def (new-shopping-params config)
  (with ([address workers database-file] config)
    (new-httpd-worker-params
     "/app/httpd/v0" "shopping-web" "shopping/src/service#shopping-mux" address workers
     environment: [(string-append "SHOPPING_DB_FILE=" database-file)])))
```

`shopping-mux` is the one in `main.ss`, but for the paths and the database. Each worker is a
process of its own and calls it by its full name, `shopping/src/service#shopping-mux`. Add
`"src/service"` to the list in `build.ss`, before the program.

The server is described in `shopping.ss`, next to `build.ss`:

```scheme
prelude: :std/ensemble/server/lang

(defserver shopping
  (listen (InetAddress localhost4 18443))
  (announce (InetAddress localhost4 18443))
  (service "/app/httpd/v0"
    (factory :shopping/src/service 'new-shopping-params)
    (config ["inet4:127.0.0.1:8080" 3 (path-expand "~/.config/shopping/database")])
    (content "dist/" "www/")))
```

- Port 18443 is for commands to the server, and 8080 is the app. Both are on this machine only.
- `config` is the argument of `new-shopping-params`.
- `content` copies the built page into the release, as `www`.
- The database isn't in it, as the file is part of the project, and others can read it.

The address of the database goes in a file that only you can read:

```sh
mkdir -p ~/.config/shopping
(umask 077; echo 'postgres://postgres:shopping@127.0.0.1:55432/postgres' \
  > ~/.config/shopping/database)
```

### Starting it

An ensemble server only takes commands from those who can show that they may give them. So you
need an identity first, which is a key with a passphrase, and an *agent* that holds it.
[Chapter 4](ensemble/README.md#part-1-start-with-our-identity) explains both. If you have
already made an identity, the first command isn't needed:

```sh
gerbil ensemble identity new
gerbil ensemble agent
```

Leave the agent open. It asks there before it lets anyone use the key. Stop the servers from
before, as they have the port. With PostgreSQL running, in another terminal:

```sh
pnpm build
gerbil build
gerbil ensemble server create shopping.ss
```

The agent asks a few times, and when the command is done, three workers serve the app at
<http://localhost:8080>. The terminal is free again: the server runs on its own. Everything it
has is in `~/.local/share/gerbil/ensemble/servers/shopping` (on Linux), and not in the project.

### Looking at it

```sh
gerbil ensemble client exec members shopping shopping-web
gerbil ensemble client logs --sink /app/httpd/v0/worker/1 tail -n 5 shopping request.log
```

The first shows the workers, 0 to 2, each with its `pid`, its state and how many times it was
started again. The second shows the last requests that worker 1 answered; add `-f` to follow
them. The first time, the agent asks what this client may do.

Take the `pid` of a worker from the list and kill it:

```sh
kill -9 <pid>
gerbil ensemble client exec members shopping shopping-web
```

There are three again, with one more in `restarts`. The page didn't notice: the other two
answered in the meantime. Only a request that this worker was busy with is lost.

### A new version

A *release* is the compiled modules, the page and the settings, together. Change something,
build it, and:

```sh
gerbil ensemble server deploy --server shopping shopping.ss
```

The server starts again with it. The app is away for about five seconds, and the list is still
there, as it was never in the server. If the new version is wrong, go back to the one before:

```sh
gerbil ensemble server revert --server shopping
```

`gerbil ensemble server start --server shopping` starts it again after the machine was off, and
`server status` says how it is. What the agent allowed at the start ends after eight hours. To
allow it again, use `server stop` and then `server create shopping.ss`.

Three workers on one machine help when a process dies, and use more of its cores. They don't help
when the machine is off, or the database. [Chapter 3](httpd/README.md#part-3-deploy-the-journal-on-spark)
deploys to a second machine, and has the ensemble run PostgreSQL too, with a backup.
[Chapter 4](ensemble/README.md) explains what the agent signed for you here, and how to
command servers on several machines from one console.

## Signing in

So far anyone who can reach the server can change the list. Now each person gets an account,
with a name and a password. The page asks for them, and the server answers with a *session*: a
token that the browser keeps in a cookie and sends with each request. A request without a
session that is still on gets a `401`, and the page asks for the name and the password again.

The API gets one more address:

| Request               | Body                                | Answer                        |
|-----------------------|-------------------------------------|-------------------------------|
| `GET /api/session`    |                                     | `200`, `{"name": "..."}`, or `401` |
| `POST /api/session`   | `{"name": "...", "password": "..."}` | `200` and the cookie, or `401` |
| `DELETE /api/session` |                                     | `204`, and the cookie is gone |

Everyone who is signed in sees the same list, as before. The accounts say who may use it.

### Accounts

A password is never kept, only a *hash* of it: what `scrypt` makes of the password and a
*salt*, random bytes of the account. The same password then has another hash in each account,
and a stolen database doesn't give the passwords. `scrypt` is slow on purpose. A guess costs
half a second and 128 MB, for the server, and for anyone who tries all the words of a
dictionary on a stolen hash.

The two new tables go next to `item`, in `open-store`:

```scheme
(db.exec! (string-append "CREATE TABLE IF NOT EXISTS account (name TEXT PRIMARY KEY"
                                     ", salt TEXT NOT NULL, hash TEXT NOT NULL)")
                      [])
            (db.exec! (string-append "CREATE TABLE IF NOT EXISTS session (key TEXT PRIMARY KEY"
                                     ", name TEXT NOT NULL, expires BIGINT NOT NULL)")
                      [])
```

and these at the end of `store.ss`:

```scheme
;; The rows of a query, each a vector.
(def (rows store sql . args)
  (with-db store (lambda ((db : DB)) (db.query sql args))))

;; Adds the account, or gives it a new password and ends its sessions.
(def (store-set-account! store name salt hash)
  (rows store "DELETE FROM session WHERE name = $1 RETURNING key, name" name)
  (rows store (string-append "INSERT INTO account (name, salt, hash) VALUES ($1, $2, $3)"
                             " ON CONFLICT (name) DO UPDATE SET salt = $2, hash = $3"
                             " RETURNING name, salt")
        name salt hash))

;; The salt and the hash of the password of the account, as a list, or #f.
(def (store-account store name)
  (match (rows store "SELECT salt, hash FROM account WHERE name = $1" name)
    ([(vector salt hash)] [salt hash])
    (else #f)))

;; key is the hash of the token of the session, which lasts that many seconds. It also
;; removes the sessions that are over.
(def (store-add-session! store key name seconds)
  (rows store "DELETE FROM session WHERE expires < $1 RETURNING key, name" (now))
  (rows store "INSERT INTO session (key, name, expires) VALUES ($1, $2, $3) RETURNING key, name"
        key name (+ (now) seconds)))

;; The name of the account of the session, or #f if there is none or it is over.
(def (store-session store key)
  (match (rows store "SELECT name, expires FROM session WHERE key = $1 AND expires > $2"
               key (now))
    ([(vector name _)] name)
    (else #f)))

(def (store-remove-session! store key)
  (rows store "DELETE FROM session WHERE key = $1 RETURNING key, name" key))

(def (now) (inexact->exact (floor (time->seconds (current-time)))))
```

`account.ss` is all the server knows about passwords and sessions. Add `"src/account"` to
`build.ss`, after `"src/store"`.

```scheme
;;; account.ss: passwords and sessions, on the server
(import :std/crypto/kdf :std/crypto/random :std/crypto/digest :std/encoding/hex "store")
(export add-account! sign-in sign-out! session-name session-seconds)

;; How long a session lasts.
(def session-seconds (* 30 24 60 60))

;; scrypt makes each guess at a password cost half a second and 128 MB.
(def (password-hash password salt)
  (hex-encode (scrypt (string->utf8 password) (hex-decode salt) 32)))

(def (add-account! store name password)
  (let (salt (hex-encode (random-bytes 16)))
    (store-set-account! store name salt (password-hash password salt))))

;; For a name without an account: a sign-in takes just as long, and fails.
(def nobody [(hex-encode (random-bytes 16)) ""])

;; The database keeps a hash of each token, so that what it holds can't sign anyone in.
(def (token-key token)
  (hex-encode (sha256 (string->utf8 token))))

;; A new token for a session, or #f if the name and the password don't match.
(def (sign-in store name password)
  (with ([salt hash] (or (store-account store name) nobody))
    (and (equal? (password-hash password salt) hash)
         (let (token (hex-encode (random-bytes 32)))
           (store-add-session! store (token-key token) name session-seconds)
           token))))

;; The name of who is signed in with the token, or #f.
(def (session-name store token)
  (and token (store-session store (token-key token))))

(def (sign-out! store token)
  (when token (store-remove-session! store (token-key token))))
```

- **The token is 32 random bytes**, from the generator of OpenSSL: nobody can guess one. The
  database has its hash, so a copy of the database doesn't let anyone in. A token that is
  sent is hashed again, and looked up.
- **A name without an account takes just as long.** Otherwise the time of the answer would
  say which names have one.
- **A new password ends the sessions of the account**, in `store-set-account!`. Someone who
  knew the old one is out.
- **A session lasts 30 days**, and ends earlier when the user signs out. Each sign-in removes
  the sessions that are over.

### The cookie

`server.ss` gets the session first, then answers as before. `answer`, `path-id` and the rest
don't change. Only `route` knows about sessions, so an address that is added later can't
forget to check:

```scheme
;; The status, the value and the headers of the answer.
(def (route store (req : Request))
  (cond
   ((equal? req.url.path "/api/session") (session-answer store req))
   ((session-name store (request-token req))
    (let ((values status value) (answer store req))
      (values status value [])))
   (else (values Unauthorized (failure "Please sign in.") []))))

;;; Sessions

(def (session-answer store (req : Request))
  (case req.method
    (("GET")
     (let (name (session-name store (request-token req)))
       (if name
         (values OK (hash (name name)) [])
         (values Unauthorized (failure "Nobody is signed in.") []))))
    (("POST")
     (let* ((body     (body-object req))
            (name     (hash-ref body "name" #f))
            (password (hash-ref body "password" #f)))
       (unless (and (string? name) (string? password))
         (raise (make-bad-request "A name and a password, please.")))
       (let (token (sign-in store name password))
         (if token
           (values OK (hash (name name)) [(session-cookie token session-seconds)])
           (values Unauthorized (failure "That name and password don't match.") [])))))
    (("DELETE")
     (sign-out! store (request-token req))
     (values No-Content #f [(session-cookie "" 0)]))
    (else
     (values Method-Not-Allowed (failure "Not a method of this address.") []))))

;; The browser sends the cookie back with each request to /api, and only there. Scripts
;; can't read it, and pages of other sites can't make the browser send it.
(def (session-cookie token seconds)
  (cons "Set-Cookie"
        (string-append "session=" token "; Path=/api; Max-Age=" (number->string seconds)
                       "; HttpOnly; Secure; SameSite=Strict")))

(def token-rx (compile-rx "(?:^|;\\s*)session=([0-9a-f]{64})(?:;|$)"))

;; The token in the cookie of the request, or #f.
(def (request-token (req : Request))
  (let (cookies (aget "Cookie" req.headers))
    (match (and cookies (rx-search token-rx cookies))
      ([_ token] token)
      (else #f))))
```

The handler calls `route` instead of `answer`, and writes the headers that it gives:

```scheme
(def (request-handler (store (open-store (getenv "SHOPPING_DB" ":memory:"))))
  => RequestHandler
  (new-closure-handler
   (lambda ((req : Request) (res : ResponseHandler))
     (let ((values status value headers)
           (with-catch
            (lambda (e)
              (if (bad-request? e)
                (values Bad-Request (failure (bad-request-message e)) [])
                (begin
                  (display-exception e (current-error-port))
                  (values Internal-Server-Error
                          (failure "Something went wrong on the server.") []))))
            (lambda () (route store req))))
       (res.write! status (append headers json-headers)
                   (if value (json->u8vector value) #u8()))))))
```

`body-ref` read the body itself. A sign-in needs two fields of it, and a body can be read only
once, so `body-object` reads it and `body-ref` uses that:

```scheme
;; The JSON object in the body, as a hash table.
(def (body-object (req : Request))
  (let* ((header (aget "Content-Length" req.headers))
         (size   (and header (string->number header))))
    (unless (and size (<= 1 size 4096))
      (raise (make-bad-request "The request is empty, or too long.")))
    (let (body (make-u8vector size))
      (req.body.read body 0 size size)
      (let (object (with-catch false (cut u8vector->json body (JSONReadOptions object-as-hash: #t))))
        (unless (hash-table? object)
          (raise (make-bad-request "The request could not be read.")))
        object))))

;; A field of the JSON object in the body. It is #!void if it is null, or not there.
(def (body-ref req key)
  (hash-ref (body-object req) key #!void))
```

What the cookie says matters more than what is in it:

| Attribute         | Why                                                                     |
|-------------------|-------------------------------------------------------------------------|
| `HttpOnly`        | Scripts can't read it, so a script that gets into the page can't steal it. |
| `Secure`          | It goes only over HTTPS. Chrome and Firefox make an exception for `localhost`. |
| `SameSite=Strict` | A page of another site can't make the browser send it, so it can't change the list. |
| `Path=/api`       | It goes with the requests of the API, and not with those of the page.  |
| `Max-Age`         | When the browser forgets it. The server decides when the session is over. |

The page and the API have the same address, so the cookie needs nothing else: no CORS, and no
token in the JavaScript of the page.

### Adding an account

There is no page to make an account: this list is for the people that you add. `main.ss` gets
a command for that:

```scheme
;;; main.ss: the server, as a program
(import :std/net/http/server :std/log :std/misc/ports "server" "store" "account")
(export main)

;; shopping [address [page]] serves the app, and shopping add-account <name> adds an account,
;; or gives it a new password.
(def (main . args)
  (match args
    (["add-account" name] (add-account-from-terminal name))
    (else (apply serve args))))

(def (serve (address "inet4:127.0.0.1:8080") (page "dist"))
  (using (server (new-http-server
                  (ServerConfig
                   listen: [address]
                   log: (console-log-sink)
                   mux: (new-static-mux
                         rest: "/api" (request-handler)
                         file: "/" (path-expand "index.html" page)
                         dir: "/assets" (path-expand "assets" page))))
                 : Server)
    (server.start!)
    (thread-sleep! +inf.0)))

;; The password comes from the terminal, unseen, or a line of the standard input.
(def (add-account-from-terminal name)
  (let (password (if (tty? (current-input-port)) (read-password) (read-line)))
    (cond
     ((or (eof-object? password) (< (string-length password) 10))
      (displayln "The password needs at least 10 characters.")
      (exit 1))
     (else
      (let (store (open-store (getenv "SHOPPING_DB" ":memory:")))
        (add-account! store name password)
        (close-store store)
        (displayln "The account " name " can sign in."))))))
```

`rest: "/api"` is new too: it gives `/api/session` and `/api/items` to the same handler. In
`service.ss`, change `rest: "/api/items"` to `rest: "/api"` in the same way.

```sh
gerbil build
.gerbil/bin/shopping add-account ann
```

It asks for the password, and doesn't show it. Run it again to give an account a new password.
The account goes into the database of `SHOPPING_DB`, as the list does, so set it as for the
server. For the ensemble, with its address in a file:

```sh
SHOPPING_DB=$(cat ~/.config/shopping/database) .gerbil/bin/shopping add-account ann
```

### The page

`api.ss` already sends each `401` the same way. Now it raises a `signed-out`, which is a
`refusal` too, so the code that shows a refusal doesn't change:

```scheme
(export fetch-items add-item! set-done! remove-item! fetch-session sign-in! sign-out!
        (struct-out refusal signed-out))

;; A refusal because nobody is signed in, or the session is over.
(defstruct (signed-out refusal) ())
```

In `request`, the `401` line becomes:

```scheme
     ((= status 401)   (raise (make-signed-out (if (string? reason) reason "Please sign in."))))
```

and three procedures go at the end:

```scheme
;; The name of who is signed in. They raise signed-out if nobody is.
(def (fetch-session)
  (js-get (request "GET" "/api/session") 'name))

(def (sign-in! name password)
  (js-get (request "POST" "/api/session" (js-object name: name password: password)) 'name))

(def (sign-out!)
  (request "DELETE" "/api/session"))
```

The browser sends the cookie with `fetch` by itself, as the page has the address of the API.
Nothing in Gerbil sees it.

In `list.ss` there is one more piece of state, `user`: the name of who is signed in, `nobody`,
or `#f` before the page knows. A `signed-out` from any request sets it, so it is in `message`,
which each request goes through. That needs the element now, so `load!` and `change!` call
it as `(cut message self <>)`:

```scheme
;; What to tell the user. An error that isn't a refusal is a mistake in the code: the user
;; can't do anything about it, so the details go to the console. When nobody is signed in,
;; the list goes, and the page asks for a name and a password.
(def (message self e)
  (cond
   ((signed-out? e)
    (state-set! self 'user 'nobody)
    (state-set! self 'items #f)
    (refusal-message e))
   ((refusal? e) (refusal-message e))
   (else
    (js! "console.error(@1@);"
         (call-with-output-string (lambda (port) (display-exception e port))))
    "Something went wrong.")))
```

`render` draws one of two things, and the list says who is signed in:

```scheme
(def (render self)
  (if (eq? (state-ref self 'user) 'nobody)
    (render-sign-in self)
    (render-list self)))

(def (render-list self)
  (let ((user    (state-ref self 'user))
        (items   (state-ref self 'items))
        (failed  (state-ref self 'failed))
        (loading (state-ref self 'loading)))
    `(section
      (p ,(if (string? user) "Signed in as " "") ,(or user "") " "
         (button hidden: ,(not user) on-click: ,(lambda (event) (sign-out self)) "Sign out"))
      ...
```

The form gets the same care as the one that adds an item: the filter reads it during the
event, and `signing-in` stops a second press. `autocomplete` tells the browser which input
has which, so that it can fill them in and offer to save the password.

```scheme
;;; Signing in

(def (render-sign-in self)
  `(form on-submit: ,(on (cut sign-in self <>) sign-in-filter)
         (p (label "Name " (input name: "name" autocomplete: "username" required: #t)))
         (p (label "Password "
                   (input name: "password" type: "password" autocomplete: "current-password"
                          required: #t)))
         (button disabled: ,(state-ref self 'signing-in) "Sign in")
         (p role: "alert" ,(or (state-ref self 'problem) ""))))

(def sign-in-filter
  "(event) => {
     event.preventDefault();
     const { name, password } = event.target.elements;
     return { name: name.value.trim(), password: password.value };
   }")

(def (sign-in self fields)
  (unless (state-ref self 'signing-in)
    (state-set! self 'signing-in #t)
    (element-update! self)
    (let (problem (with-catch (cut message self <>)
                    (lambda ()
                      (state-set! self 'user (sign-in! (js-get fields 'name) (js-get fields 'password)))
                      #f)))
      (state-set! self 'signing-in #f)
      (state-set! self 'problem problem)
      (if problem (element-update! self) (load! self)))))

(def (sign-out self)
  (let (problem (with-catch (cut message self <>) (lambda () (sign-out!) #f)))
    (state-set! self 'problem problem)
    (unless problem
      (state-set! self 'user 'nobody)
      (state-set! self 'items #f))
    (element-update! self)))
```

At the start, the page asks who is signed in before it asks for the list:

```scheme
(def (connected self)
  (element-listen! self (js-global 'window) "focus"
                   (lambda (event) (when (string? (state-ref self 'user)) (load! self))))
  (spawn (lambda () (start! self))))

;; Asks who is signed in, then fetches the list.
(def (start! self)
  (let (failed (with-catch (cut message self <>)
                 (lambda () (state-set! self 'user (fetch-session)) #f)))
    (cond
     ((eq? (state-ref self 'user) 'nobody) (element-update! self))
     (failed (state-set! self 'failed failed) (element-update! self))
     (else (load! self)))))
```

### Trying it

The stand-in in `vite.config.js` knows nothing of sessions, so use the server with Vite, with
the `proxy` line. Build both, add an account, and start the server:

```sh
pnpm build
gerbil build
.gerbil/bin/shopping add-account ann
.gerbil/bin/shopping
```

<http://localhost:8080> asks for the name and the password. The `curl` commands from
[the server](#starting-it-1) now get a `401`: they need a cookie. `-c` keeps it in a file,
and `-b` sends it:

```sh
curl -i -c cookies -d '{"name": "ann", "password": "..."}' http://localhost:8080/api/session
curl -i -b cookies http://localhost:8080/api/items                         # 200
curl -i http://localhost:8080/api/items                                    # 401
curl -i -b cookies -X DELETE http://localhost:8080/api/session             # 204
```

With `gerbil httpd`, give the handler all of `/api`:
`--handlers '(("/api" . :shopping/src/server))'`.

In the browser:

- Sign in with a wrong password, then the right one.
- Reload the page: you are still signed in. Open a second tab: there too.
- Sign out in one tab, then add an item in the other. It asks you to sign in, and the item
  isn't added.
- Look for the cookie in the developer tools, and try `document.cookie` in the console. It
  isn't there.

### What this doesn't do

- **It doesn't limit the guesses.** `scrypt` makes each one slow, but someone can try a
  password every half second for as long as they like. A real app counts the failed sign-ins
  of each name and each address, and makes them wait.
- **It doesn't bound the sign-in queue.** Each server process has one native
  [scrypt worker](../std/crypto/kdf.md#scrypt-workers) by default. Other requests can
  run while a sign-in waits, but a burst of sign-ins can build up a queue.
  Limit outstanding sign-ins as well as the rate of guesses.
- **`Secure` needs HTTPS** everywhere but `localhost`. On another machine, the browser
  doesn't send the cookie back, and no sign-in works. The proxy brings HTTPS.
- **There are no roles.** Everyone with an account can do everything. If some may only read,
  `route` is where to check it.

## Still to come

- **The proxy**: TLS, the built page and the API behind one address; first nginx, then a proxy
  in Gerbil.
- **Deployment**: running it all as a service, and tests from end to end.

## Next: the HTTP server

This chapter used the HTTP server as the shopping list needed it. [Chapter 3, The HTTP
Server](httpd/README.md), takes it on by itself, with a journal that is simpler than the
shopping list: the `Request` and `ResponseHandler` that every handler gets, an embedded server
and `gerbil httpd` side by side, servlets, the request log and the heap of a worker. It ends
with the journal on a second machine, four workers and its database run by an ensemble server
there.
