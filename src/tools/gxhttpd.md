# gxhttpd — HTTP server

```text
gerbil httpd [options] config [config-options]
gerbil httpd [options] server [server-options]
```

`gxhttpd` and `gerbil httpd` invoke the same tool. Use `config` to
prepare a configuration file and `server` to start one worker. This
example serves a directory on the loopback interface.

```sh
mkdir -p www
printf 'ready\n' > www/index.html
gerbil httpd config -c site.conf --set \
  --listen '("inet4:127.0.0.1:8000")' \
  --root "$PWD/www" --log-dir "$PWD/request-log"
gerbil httpd config -c site.conf --print
gerbil httpd server -c site.conf
```

Open `http://127.0.0.1:8000/index.html` in a browser. Stop the worker
with Ctrl-C. See the [HTTP Server Tutorial](../tutorial/httpd/README.md)
for dynamic handlers, servlets and deployment.

### Compressed files

The worker sends a precompressed copy of a file when one is beside it in the
content root and the browser accepts its coding: the coding the browser gives
the highest quality, then `app.js.br` (brotli), `app.js.zst` (zstd) and
`app.js.gz` (gzip) in that order. A copy older than its file is ignored. Make the copies when the site is built:

```sh
find www -type f \( -name '*.js' -o -name '*.css' -o -name '*.html' \) \
  -exec brotli -kf -q 11 {} \; -exec gzip -kf9 {} \;
```

When no copy is selected, the server can compress files over 4 KiB
with gzip or deflate if the browser accepts that coding. Large JavaScript, such as a [web app in Gerbil](../tutorial/webapp/README.md#serving-it),
is the case for copies: brotli makes it a tenth of its size, but is too slow to
run on each request. See [precompressed copies](../std/net/http/server/handlers/file.md#precompressed-copies).

## Configuration

Place `-g` (global environment) or `-G dir` (explicit `GERBIL_PATH`)
before the subcommand. Both subcommands accept `-c file` or
`--config file`. The default path is `$GERBIL_PATH/httpd/config`.

`config --set` starts from the defaults. To inspect the configuration,
use `config --print`. The settings for the site are as follows.

| Option | Setting |
| --- | --- |
| `--root dir` | Content root for files served by the worker. |
| `--listen list` | Scheme list of HTTP or TLS listen addresses. |
| `--handlers list` | Scheme list of `(path . module)` entries. |
| `--enable-servlets` | Interpret `.ss` servlets in the content root. |
| `--disable-servlets` | Serve `.ss` files in the content root as files. |

Servlets run with the worker's permissions. A new configuration or
`config --set` enables them by default. When editing an existing
configuration, omit both flags to keep its setting. The two flags are
mutually exclusive.

Use `--disable-servlets` when serving an upload directory or a tree of
source files. **Anyone who can fetch a `.ss` file can then read its
source.** Keep private code and credentials outside the content root.
Explicit mounts configured with `--handlers` still run.

For a compiled handler such as `--handlers '(("/posts" . :site/blog))'`,
define `request-handler` and the optional `handler-init!` in the default
namespace of `site/blog`. The runtime looks them up by name, including
private definitions. See [Dynamic HTTP routing](../std/net/http/server/mux/dynamic.md)
for the calling convention and source file handling.

## Workers

Both `config` and `server` accept `--backlog n` for the listen queue
length and `--response-buffer n` for the response buffer size in bytes.
The initial values are 128 and 65536 respectively. Use `--reuse-port`
to allow independent workers to listen on the same port. Give each
worker a separate `--log-dir dir` for its rotating request log.

### Sharing a port

On Linux, each worker started with `--reuse-port` has its own listening
socket. By default the kernel hashes the source and destination addresses
and ports to select a listener for each new TCP connection. All HTTP
requests over a persistent connection stay with the same worker.

The kernel does not rotate through the workers or pick the shortest
queue. A few busy keep-alive connections can concentrate work on one
worker even when the connection counts look balanced. Compare request
counts and CPU use per worker before changing the dispatch policy.

Linux has no round-robin switch for `SO_REUSEPORT`. An operator can
attach a custom selector to the socket group using
[`SO_ATTACH_REUSEPORT_CBPF` or `SO_ATTACH_REUSEPORT_EBPF`](https://man7.org/linux/man-pages/man7/socket.7.html).
`gxhttpd` leaves selection to the kernel.

### Tuning the worker heap

Pass Gambit runtime options immediately after the executable name.
This starts one worker with a minimum heap of 128 MiB.

```sh
gxhttpd -:m128M server -c site.conf
```

Each worker has its own heap. An unsuffixed size is in KiB. The
[HTTP server tutorial](../tutorial/httpd/README.md#tuning-the-worker-heap)
shows how to compare a minimum heap with a target live percentage.
