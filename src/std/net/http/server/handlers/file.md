# File handlers

A file handler serves one path. The caching variant can keep the contents of
small files in memory across requests.

Use a single-file route when the public URL and the file's location have
little in common. A frequently requested, rarely changed asset such as a logo
is a candidate for caching.

The caching variant checks the file on each request, and serves its cached
contents only while the file has the same inode, modification time and size
as when it read them. A file that another one replaces is read again, even
when the new one is older, as after `rsync -t` or after switching a symlink
from one release of a site to another.

```scheme
(import :std/net/http/server/handlers/file)
```

## Precompressed copies

Both handlers, and so a [`dir:`](../mux.md) rule and `gerbil httpd`, send a compressed copy
of the file when there is one beside it that the request accepts:

| Copy | Coding |
| --- | --- |
| `app.js.br` | `br` |
| `app.js.zst` | `zstd` |
| `app.js.gz` | `gzip` |

The copy is chosen by [content coding negotiation](../encoding.md), among the copies
there are: the coding with the highest quality in the request's `Accept-Encoding` fields,
taken together, wins; brotli, then zstd, then gzip, on a tie. `q=0` refuses a coding even
when `*` accepts the others, and `identity` with a higher quality than the copies' codings
gets the file itself. The response has the `Content-Type` of `app.js`, `Content-Encoding`
of the coding, and `Vary: Accept-Encoding`, as does the uncompressed file when it has a
copy. A copy older than its file is ignored, so an edit to `app.js` is served even before
the copies are made again. The server does not compress a copy again.

The plain handler looks for all three copies on each request. The caching
handler checks known copies on each request and looks for new ones once a
second or when the original file changes. Removing a known copy takes
effect on the next request.

| `Accept-Encoding` of a request for `app.js` | Sent |
| --- | --- |
| `gzip, deflate, br, zstd` | `app.js.br` |
| `br;q=0.1, gzip;q=1` | `app.js.gz` |
| `deflate`, then `gzip` in another field | `app.js.gz` |
| `br;q=0, *` | `app.js.zst` |
| `gzip;q=0` | `app.js` |

Make the copies once, when the files are built. Brotli at its best level makes the smallest
files, but is too slow to run for each request:

```sh
find www -type f \( -name '*.js' -o -name '*.css' -o -name '*.html' \) \
  -exec brotli -kf -q 11 {} \; -exec gzip -kf9 {} \;
```

If no copy is selected, the server can still compress files over 4 KiB
with gzip or deflate as it sends them. It includes `Vary: Accept-Encoding`
whenever the encoding can change, even if the request gets the original
bytes. A request with only `gzip;q=0` gets neither a copy nor compression.

## Exports

| Binding | Description |
| --- | --- |
| [`new-caching-file-handler`](#new-caching-file-handler) | Cache file contents. |
| [`new-file-handler`](#new-file-handler) | Serve one file. |

See also [HTTP request handlers](../handlers.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `caching-file-handler` | [`RequestHandler`](../interface.md#requesthandler) |
| `file-handler` | [`RequestHandler`](../interface.md#requesthandler) |

### Procedures

#### new-caching-file-handler

```scheme def
(def (new-caching-file-handler (path : :string))
  => RequestHandler)
```

The handler caches the original bytes of files up to 32 KiB. It compares
the device, inode, size and modification time on every request and again
after reading a file before caching it. An in-place rewrite that preserves
both size and modification time can go unnoticed. For reliable updates,
write a new file and rename it over the old one.

When deploying [precompressed copies](#precompressed-copies), replace or
remove them along with the original. A rollback can leave a copy from a
different release with a newer timestamp than the original.

#### new-file-handler

```scheme def
(def (new-file-handler (path : :string))
  => RequestHandler)
```

See [`new-file-handler`](../../server.md#new-file-handler) in the HTTP request handlers reference.
