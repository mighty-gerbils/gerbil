# JavaScript interoperation

## Overview

Use JavaScript expressions, properties and calls from a compiled
JavaScript module. A subset of the object operations also works on the
C target. See [Gerbil in JavaScript](../gerbil/js/README.md) for the
build and runtime environment.

A property can hold either data or a function that expects its object as the
receiver. Choose a property read or a method call accordingly when translating
a JavaScript expression into Gerbil.

```scheme
(import :std/js)
```

### Objects shared by both targets

```scheme
(def opts (js-object title: "before" view: (js-object size: 12)))
(js-put! opts 'title "after")
(js-get opts "title")       ; => "after"
(js-get opts 'view 'size)    ; => 12
```

On C these objects are hash tables. On the JavaScript target they are
ordinary JavaScript objects. Numbers, strings and booleans convert
directly. Lists and vectors become arrays. A JavaScript function obtained
as a property can be passed back to `js-apply`.

### Exceptions in calls from JavaScript

JavaScript calls a Scheme procedure as a function that returns a promise, or
synchronously through [`js-sync`](#js-sync). An exception that the procedure
raises rejects the promise, or is thrown by the synchronous call:

- A JavaScript value, which Gerbil has as a `#<foreign>`, reaches JavaScript as
  itself, such as an `Error` that `js-new` made, or an object that JavaScript
  passed in.
- Anything else becomes a JavaScript `Error`. For an error object the message
  is the message and the irritants, as in `"not found: 42"`. For another
  object it is the text that `display-exception` prints, without the
  backtrace. The property `scheme` has the raised object, converted as a value
  for JavaScript; pass it back to a Scheme procedure to inspect it.

```scheme
(def (fetch-item id)
  (raise (let (e (js-new 'Error "not found")) (js-put! e 'status 404) e)))
(def (check-item id)
  (error "not found:" id))
;; from JavaScript: fetchItem(42) rejects with the Error, so e.status is 404;
;; checkItem(42) rejects with an Error whose message is "not found: 42"
```

An exception that a JavaScript function throws, or a rejected promise that
`js` waits for, reaches Gerbil as an error whose message is the text of the
JavaScript exception, such as `"Error: not found"`. The JavaScript object is not
kept, so an error that Gerbil catches and raises again reaches JavaScript as a
new `Error` with that text.

This applies once `:std/js` is loaded. Without it, the runtime rejects with an
`Error` whose message is the whole text of `display-exception`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`js`](#js) | Evaluate a JavaScript expression. |
| [`js!`](#js-destructive) | Execute JavaScript statements. |
| [`js-object`](#js-object) | Construct an object. |
| [`six.infix`](#sixinfix) | Expand reader-level infix syntax. |
| [`js-apply`](#js-apply) | Invoke a function. |
| [`js-call`](#js-call) | Invoke a method. |
| [`js-get`](#js-get) | Follow a property path. |
| [`js-global`](#js-global) | Read a global binding. |
| [`js-key`](#js-key) | Normalize a property name. |
| [`js-new`](#js-new) | Construct an instance. |
| [`js-object*`](#js-object-1) | Construct from pairs. |
| [`js-put!`](#js-put) | Assign a property. |
| [`js-sync`](#js-sync) | Make a function that JavaScript calls synchronously. |
| [`import-js`](#import-js) | Import a JavaScript module statically. |
| [`js-import`](#js-import) | Import a module dynamically and wait for it. |

## Reference

### Macros

#### js

```scheme def
(js "expression" arg ...)
```

Refer to converted Gerbil arguments as `@1@`, `@2@` and so on in a literal string. The JavaScript target awaits promise results.

#### js! (destructive)

```scheme def
(js! "statements" arg ...)
```

Use statement syntax when an expression is insufficient. Supply arguments in placeholder order.

#### js-object

```scheme def
(js-object name: value ...)
```

Use keyword names followed by their values. Each keyword supplies one property name.

#### six.infix

```scheme def
(six.infix ast)
```

Inside an infix expression, a backslash introduces a Gerbil value. For example, `\(document.title = \title)` assigns the value of `title`. Parenthesize the whole expression so that the reader sees its boundaries.

#### import-js

```scheme def
(import-js "path")
(import-js id "path")
(import-js (default: id name ...) "path")
```

Import a JavaScript module statically, as an `import` declaration at the top
of the module. `path` is a literal string, and a relative path is relative to
the `.ss` file. The first form only runs the module, for its side effects.
The second binds `id` to its namespace object. The third binds `id` to the
default export, and each `name` to the export with the same name; `default:`
is optional.

```scheme
(import-js "./shell.js")                          ; import "./shell.js";
(import-js shell "./shell.js")                    ; import * as shell from "./shell.js";
(import-js (default: css) "./tailwind.css?inline") ; import css from "./tailwind.css?inline";
(import-js (h render) "./ui.js")                  ; import { h, render } from "./ui.js";

(js-call shell 'start)
(js "document.head.append(Object.assign(document.createElement('style'), { textContent: @1@ }))"
    css)
```

The values convert as with `js-get`: a function stays a JavaScript function,
for `js-apply`, `js-call` and `js-new`, and the namespace object is a
`#<foreign>`. A binding is the value when the module loads; a later change of
a live binding is not seen.

[gerbil-loader](../gerbil/js/gerbil-loader/README.md) adds the declarations
to the module that it makes, after those of the Gerbil modules that it
imports. As always in JavaScript, the imported modules run before the
body of the module. Elsewhere there is no module to add them to: a
compiled module without gerbil-loader, and the prompt, raise the error
"import-js needs gerbil-loader" when the form runs. On the C target it
raises "JavaScript is only in the js target".

Because the declarations come after those of the Gerbil runtime and the
other `.ss` modules, the JavaScript of an `import-js` runs after them. So
JavaScript that has to run before any Gerbil module, such as a polyfill or
a global that Gerbil code reads when it loads, can't be an `import-js`.
Import it first in a JavaScript entry, which then imports the `.ss`, or
load it with a `<script>` before the one of the `.ss`.

#### js-import

```scheme def
(js-import "path")
=> the namespace object
```

Import a module with `import()`, and wait for its namespace object. It is
`(js "import(\"path\")")` with a check that `path` is a literal string.
The string stays a literal in the compiled code, so a bundler sees the
`import()`: Vite and rolldown give the module a chunk of its own, which loads
when `js-import` runs first. The path is relative to the `.ss` file, and can
be another Gerbil module, as gerbil-loader compiles that too.

```scheme
(def (open-editor)
  (let (editor (js-import "./editor.ss"))
    (js-call editor 'open)))
```

Only the Gerbil thread that runs it waits.

### Procedures

#### js-apply

```scheme def
(def (js-apply function . args))
```

Call a function value with positional arguments. Use `js-call` if the receiver matters.

#### js-call

```scheme def
(def (js-call object method . args))
```

Call the named property with its object as the JavaScript receiver.

#### js-get

```scheme def
(def (js-get object . keys))
```

Look up successive keys in the preceding result. With no keys, return the original object.

#### js-global

```scheme def
(def (js-global name))
```

Resolve a JavaScript global by name. This operation requires the JavaScript target.

#### js-key

```scheme def
(def (js-key key))
```

Keep strings and fixnums and convert symbols and keywords to strings. Other keys raise an error.

#### js-new

```scheme def
(def (js-new constructor . args))
```

Supply a JavaScript constructor or the name of a global constructor, for example `(js-new 'Date 0)`.

#### js-object*

```scheme def
(def (js-object* pairs))
```

Supply a list of `(key . value)` pairs when the property names are determined at run time.

#### js-put!

```scheme def
(def (js-put! object key value))
```

Set one property on the supplied object.

#### js-sync

```scheme def
(def (js-sync proc))
=> a JavaScript function
```

Return a JavaScript function that calls `proc` at once and returns its value,
converted as for any other result. An exception in `proc` is thrown to the
caller, as described in
[Exceptions in calls from JavaScript](#exceptions-in-calls-from-javascript).

A Scheme procedure converted to a function in any other way returns a promise:
its call is queued and runs when JavaScript next waits. Use `js-sync` when the
caller needs the value before it continues. Examples are an event handler that
must call `preventDefault`, a getter, and a comparator for `Array.prototype.sort`.

```scheme
(def by-length
  (js-sync (lambda (a b) (- (string-length a) (string-length b)))))
(js "['ccc', 'a', 'bb'].sort(@1@)" by-length)   ; => #("a" "bb" "ccc")

(js-call (js-global 'document) 'addEventListener "submit"
         (js-sync (lambda (event) (js-call event 'preventDefault))))
```

`proc` must not wait. A call to `thread-sleep!`, `thread-join!`, a contended
`mutex-lock!`, a wait on a condition variable, I/O that would wait, or a
JavaScript promise raises the error "would block in a synchronous call" at that
point, in `proc`. Other threads do not run during the call, and a yield returns
at once. With an older runtime that does not support this check, a call that
waits leaves Gerbil in a broken state.

The same applies to a `js` form whose code uses `await`, as its value is a
promise. A `js` form also waits the first time it runs in interpreted code, at
the prompt, because its code is evaluated then. In a compiled module the code
is ready when the module loads.

A JavaScript function that `proc` receives as an argument is a Scheme
procedure. Call it directly or hand it back to `js`, `js-call` or `js-apply`,
where it is the original function again. If it is an `async` function, or
returns a promise, then its result cannot be awaited in a synchronous call and
raises "would block in a synchronous call".

JavaScript that calls a procedure that `proc` hands to it gets a promise, and
the call runs only after the synchronous call returns, as for any procedure
converted with a promise. If the JavaScript code needs the value, then pass
`(js-sync other-proc)` instead:

```scheme
(def with-scale
  (js-sync (lambda (f x) (f (js-sync (lambda (y) (* y 10))) x))))
;; from JavaScript: withScale((h, x) => h(x), 5) => 50
```

A JavaScript `null` arrives as `#<absent>` and `undefined` arrives as `#!void`.
Both values are true in Scheme, so `(or x default)` does not replace them. Test
for the expected type with `string?` or another predicate instead.

`proc` receives every argument that JavaScript passes, and JavaScript often
passes more than a listener uses: an `IntersectionObserver` calls its callback
with the entries and the observer. Accept the rest with a rest argument, or the
call raises a wrong number of arguments:

```scheme
(def on-intersect (js-sync (lambda (entries . _) (vector-for-each show! entries))))
```

A synchronous call takes about 0.1 µs, plus the conversion of its arguments and
value. An awaited call of a procedure converted with a promise takes about 7 to
12 µs, and a plain JavaScript call about 5 ns. An exception makes a call slower,
but only that call.

On the C target `js-sync` returns `proc`.
