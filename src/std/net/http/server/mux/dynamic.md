# Dynamic HTTP routing

The dynamic mux resolves files and configured handlers under a root
directory. Compiled library handlers load through the runtime. Source
files and interpreted servlets use the expander. Servlets are disabled
by default.

Consider how a new file should become visible. With a directory-based layout
the mux can follow the site tree. For a fixed collection of application
routes, a [static mux](static.md) is simpler.

```scheme
(import :std/net/http/server/mux/dynamic)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`DynamicConfig`](#dynamicconfig) | Configures the document root, handler selection and cache lifetime of a dynamic multiplexer. |
| [`new-dynamic-mux`](#new-dynamic-mux) | Initializes configured modules once. |

See also [HTTP request routing](../mux.md).

## Reference

### Types and templates

#### DynamicConfig

```scheme def
(defclass DynamicConfig
  ((root            : :string := (current-directory))
   (handlers        : List    := [])
   (enable-servlets : :boolean := #f)
   (cache-ttl       : :real   := 120.)
   (cache-max-size  : :fixnum := 16384)
   (app             : :t      := #f)))
```

Configures the document root, handler selection and cache lifetime of a dynamic
multiplexer. Servlets are disabled by default.

A request for a directory serves its `index.html`, or `403 Forbidden` when it
has none. When the request path lacks the trailing slash, as in `/docs`, the
response is instead `301 Moved Permanently` with `Location: docs/`, so that
the page's relative links resolve under `/docs/` and not under its parent.
The location is relative, so it also holds when a proxy serves the root under
another prefix.

### Procedures

#### new-dynamic-mux

```scheme def
(def (new-dynamic-mux (cfg : DynamicConfig))
  => ServerMux)
```

Each entry in `handlers:` pairs a mount path with a library ID or source
path. For example, `handlers: [(cons "/posts" ':site/blog)]` loads the compiled
module `site/blog` using [dynamic-ref](../../../../dynamic.md). Define
`request-handler` in the module's default namespace. The mux calls this
zero-argument factory once per mount and reuses the returned `RequestHandler`.

If the module defines `handler-init!`, the mux calls it with the
`DynamicConfig` before calling the factory. Both names are runtime entry
points. A private definition under either name is visible to the loader.
Renaming or re-exporting another module's binding does not create an
entry point. Define a local wrapper when delegating to another module.

A source file path uses the module's exports instead. With
`enable-servlets: #t`, the mux also loads servlet files on demand and
reloads changed files. Servlet initializers receive the same configuration
even when called on a different HTTP server thread.
