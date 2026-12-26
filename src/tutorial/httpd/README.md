# 3. The HTTP Server

Chapter 3 of [Building a web service in Gerbil](../README.md#building-a-web-service-in-gerbil) ·
Previous: [2. An End-to-End Web App](../fullstack.md) ·
Next: [4. Ensembles](../ensemble/README.md)

Let’s build a journal for our greenhouse. We’ll write an HTTP handler that
publishes an observation to PostgreSQL and reads back the latest entries.
We’ll use that handler in an embedded server, develop a servlet with
`gxhttpd`, then deploy the journal to a second machine. By the end we’ll
be able to replace a web worker while the other three continue serving the
same journal.

**Where this fits.** [Chapter 2](../fullstack.md) wrote a handler for a
shopping list, ran it in a program of its own and under `gerbil httpd`, and
put three workers on one machine. This chapter takes the server by itself:
what a handler gets, how a mux picks one, servlets, the request log and the
heap. Then it deploys to a second machine. You can read it without Chapter 2,
since the journal is a smaller app, with a page of plain HTML.
[Chapter 4](../ensemble/README.md) explains the ensemble that Part 3 uses.

## Part 1. Write an HTTP application

Our application has two URLs. A browser requests `/` for the page. The page
reads `/posts` to display recent observations and posts the contents of a
text box to the same URL. We can exercise the entire application with
`curl` before opening a browser.

We copy the [example project](https://git.cons.io/mighty-gerbils/gerbil/src/tag/v0.19/src/tutorial/httpd) into its own
directory and work there throughout the tutorial. We use a Gerbil
installation, rootless Podman with pasta networking, `setsid` (from util-linux), and curl. We keep the database and HTTP worker in separate
terminals so we can see their output and stop either one.

```sh
cp -R /path/to/gerbil/src/tutorial/httpd greenhouse
cd greenhouse
gerbil build
```

### Give the journal somewhere to write

We keep database state outside the project. On the workstation we create
a development cluster once, then start it in the foreground.

```sh
export JOURNAL_STATE="$HOME/greenhouse-dev"
podman pull docker.io/library/postgres:17-alpine
./deployment/init-db.ss "$JOURNAL_STATE"
./deployment/run-db.ss "$JOURNAL_STATE"
```

In another terminal, `podman exec journal-db-55432-postgres pg_isready`
reports when PostgreSQL is accepting connections. We now have a database
called `blog` on loopback port 55432. Initialization created a login with
permission to read and insert posts. It wrote the password to
`blog.password`, readable by our account, and recorded the cluster’s
identifier. On subsequent runs we start the Gerbil launcher. It checks the
identifier before starting PostgreSQL and forwards the database log to our
terminal. Ctrl-C requests a fast PostgreSQL shutdown and removes the pod.
We run the initializer only when we want a new journal. For everyday use
we run the launcher against the existing directory.
[Initializer](deployment/init-db.ss) ·
[Launcher](deployment/run-db.ss)

**Under the hood.** The initializer defines the table, login, and grants
in one multiline SQL string. We send that schema to `psql` over stdin.
The generated password stays out of the command line.

```scheme
($ podman exec -i ,id psql -X -h /tmp -d blog -v ON_ERROR_STOP=1
   :< (lambda (out) (write-template out blog-schema password: password)))
```

On each launch we read the cluster identifier through a read-only mount
of the database. The comma supplies the container ID as one argument.
`::` pipes the output of `pg_controldata` to `sed`, and `:> read-line`
returns the identifier for comparison with the one we saved.
[Command syntax](../../std/shell.md)

### Write the handler

A mux selects a `RequestHandler` for a URL. The handler receives a
`Request`, which gives us the method, headers, URL and body reader, and a
`ResponseHandler`, which we use to write the status, headers and body.
Here’s the read side of our handler. A single-column query returns a list
of values, so we can join the entries and encode them once when we write
the response. `text-headers` sets `Content-Type` to
`text/plain; charset=utf-8`.

```scheme
(def (show-posts pool (res : ResponseHandler))
  (let (posts (call-with-blog-db pool
               (lambda ((db : DB))
                 (db.query "SELECT body FROM posts ORDER BY id DESC LIMIT 20" []))))
    (res.write! OK text-headers (string->utf8 (string-join posts "\n\n")))))
```

On a POST we need to read bytes from the client. We require a
`Content-Length` between 1 and 4096 before allocating the buffer. We read
that many bytes, decode UTF-8, and bind the text to a SQL parameter. An
apostrophe in a gardener’s observation is part of the value. We send
`201 Created` after PostgreSQL has accepted the insert.

```scheme
(call-with-blog-db pool
 (lambda ((db : DB))
   (db.exec! "INSERT INTO posts (body) VALUES ($1)" [post])))
(res.write! Created text-headers (string->utf8 "Published\n"))
```

The factory turns our two-argument procedure into the object the mux
expects. It is the same `new-closure-handler` as in the
[shopping list](../fullstack.md#answering-a-request), which writes JSON
instead of text. The dynamic mux can route a whole URL subtree to one handler,
so we check the exact path here. A request for `/posts/drafts` gets a
404. A DELETE on `/posts` gets a 405 and the allowed methods.

```scheme
(def (request-handler (pool : ConnectionPool := (new-blog-pool)))
  => RequestHandler
  (new-closure-handler
   (lambda ((req : Request) (res : ResponseHandler))
     (cond
      ((not (equal? req.url.path "/posts")) (res.write! Not-Found [] #u8()))
      (else
       (case req.method
         (("GET") (show-posts pool res))
         (("POST") (add-post pool req res))
         (else (res.write! Method-Not-Allowed '(("Allow" . "GET, POST")) #u8()))))))))
```

The handler closes over a pool. The first request opens a PostgreSQL
connection. Once the query finishes, we return the connection to the pool
before writing the HTTP response. Overlapping requests can open up to four
connections per worker. At the limit, another request waits for a checkout.
A failed database operation discards its connection. We let the caller see
the error because a lost reply to an INSERT can mean the post was saved.

**Under the hood.** Our pool factory wraps each PostgreSQL driver in
`new-cached-db`. PostgreSQL prepares the SELECT and INSERT the first time
each physical connection uses them. Later calls on that connection reuse
the statement with fresh bindings. Four workers with four connections apiece can use up to sixteen PostgreSQL sessions. We can
budget those alongside the connections used by other applications.
[Connection pool](../../std/db/connpool.ss) ·
[Statement cache](../../std/db/cache.ss)

The browser displays returned posts as text so journal entries can
contain literal markup.
[Complete handler](blog.ss) ·
[Browser client](www/index.html)

### Embed the server

In our own program we can construct a mux directly. The first rule serves
one file. The second installs the handler we just wrote. Our embedded
server creates `pool` with `new-blog-pool` and closes it after stopping the
listener.

```scheme
(new-static-mux
 file: "/" "www/index.html"
 path: "/posts" (request-handler pool))
```

We pass the mux, listen address and log sink to `ServerConfig`, construct
the server with `new-http-server` and call `server.start!`. The rest of
the program is ours. In this example we sleep until interrupted and call
`server.stop!` on exit. An application with its own event loop could keep
doing its work after `start!` returns.
[Embedded server](simpled.ss)

The shopping list's `main.ss` in [Chapter 2](../fullstack.md#starting-it-1)
is the same kind of program, with a `dir:` rule for the files of a built
page.

In the second terminal, from the project directory, we run the compiled
module. We export the project library path for `gerbil run`.

```sh
export GERBIL_PATH="$PWD/.gerbil"
export BLOG_PASSWORD_FILE="$HOME/greenhouse-dev/blog.password"
gerbil run tutorial/httpd/simpled
```

From another terminal we publish our first entry and read it back.

```sh
curl -i --data-binary "The first tomato flower opened." http://127.0.0.1:8080/posts
curl --fail http://127.0.0.1:8080/posts
curl -i -X DELETE http://127.0.0.1:8080/posts
```

The responses are `201`, `200` with our observation, and `405` with
`Allow: GET, POST`. We can also open `http://127.0.0.1:8080/` in a
browser and post a second entry. The newest one appears first.

## Part 2. Develop with gxhttpd

Now we let the standalone HTTP daemon own the listener and ask it to load
our compiled handler. We stop the embedded server with Ctrl-C, leave
PostgreSQL running, and use the same terminal and environment.

```sh
cfg="$PWD/.gerbil/httpd-dev"
gerbil httpd config -c "$cfg" --root "$PWD/www" \
  --handlers '(("/posts" . :tutorial/httpd/blog))' \
  --enable-servlets --log-dir "$PWD/.gerbil/request-log"
gerbil httpd server -c "$cfg"
```

A GET on `/posts` shows the entries from Part 1. Under `gxhttpd` the
handler factory still produces precisely the same interface. The dynamic
mux loads the compiled module, calls `tutorial/httpd/blog#request-handler`
once at startup and uses that object for matching requests. Define the
factory in the module's default namespace so the runtime can find it. We can also
use this mux in an embedded application by importing
`:std/net/http/server/mux/dynamic` explicitly. The static mux in Part 1
has no dependency on the expander.
[Dynamic mux](../../std/net/http/server/mux/dynamic.md)

Without `--handlers`, `gerbil httpd` serves the files under its root, and
runs any `.ss` file there as a servlet (see below). A built web app, such as
the one in [Chapter 1](../webapp/README.md#serving-it) or this documentation
site, has no `.ss` files, so its files are all that is served.

### Try a change without rebuilding

An interpreted servlet is convenient while we are sketching a new page.
Our project includes a second handler factory in `www/about.ss`. The
dynamic mux interprets that source when we request its URL.

```scheme
(import :std/net/http/server)
(export request-handler)

(def (request-handler)
  (new-closure-handler
   (lambda (req (res : ResponseHandler))
     (res.write! OK '(("Content-Type" . "text/plain; charset=utf-8"))
                 (string->utf8 "Notes from the greenhouse.\n")))))
```

```sh
curl --fail http://127.0.0.1:8080/about.ss
# Notes from the greenhouse.
```

We edit the greeting in `www/about.ss`, save it, and request the same URL
again. The default mux caches a route for 120 seconds. After the entry
expires, the next request checks the source timestamp and loads the edited
servlet. Restarting the worker also gives us a fresh cache. Servlet files
execute with the worker’s own permissions, so we keep the development
document root under our control.
[Servlet source](www/about.ss)

### Read the request log

Each `gxhttpd server` process owns one rotating request log. After we
request the about page we can see its method, target and HTTP version in that
worker’s file.

```sh
tail -n 5 .gerbil/request-log/request.log
```

### Tuning the worker heap

If garbage collection takes a noticeable share of request time, give
the worker more room to allocate between collections. Try these
[gxhttpd](../../tools/gxhttpd.md) commands one at a time with the same
configuration and load.

```sh
gxhttpd -:m128M server -c "$cfg"
gxhttpd -:l25 server -c "$cfg"
```

`-:m128M` sets a 128 MiB minimum heap, useful when the worker retains
little data between requests. If that amount varies, try `-:l25`.
Gambit then targets a heap about four times the size of the data that
survives a collection, up from twice that size by default.

Warm up the static page and `/posts`, then compare throughput, tail
latency and peak memory with the defaults. Each worker has its own heap,
so budget for all of them.

## Part 3. Deploy the journal on Spark

Spark is our second machine, an ARM64 Linux host reachable from the
development workstation as `spark.lan`. We keep our source code, operator
profile, and agent on the workstation. From there we provision an ensemble
server named `journal` over SSH. Spark builds the release for its own
architecture and runs it. On another LAN, use the deployment machine’s
hostname in the commands below and in the `announce` address in
[`journal.ss`](journal.ss).

We need an operator identity on the workstation and its agent running. If
we ran the shopping list as an ensemble in
[Chapter 2](../fullstack.md#an-ensemble), we have both. Otherwise
`gerbil ensemble identity new` creates the identity, and
`gerbil ensemble agent` runs the agent in a terminal of its own.
[Chapter 4](../ensemble/README.md#part-1-start-with-our-identity) explains
what they are, and the grants we approve below. If we followed Chapter 4
first, `journal` can run alongside its garden server on Spark.

A browser connects to `spark.lan:18080`, where four HTTP workers serve
the journal. The workers share one PostgreSQL database over Spark’s
loopback interface. PostgreSQL runs in its own Podman pod and keeps its
data when we replace the workers. Our console connects to the ensemble
server at `spark.lan:18443` to inspect those workers and follow their logs.

The journal allows anyone who can reach its HTTP listener to post. We use
a trusted internal network for this deployment. The capability checks on
the Ensemble administration port protect operations such as inspecting
workers and reading logs. A public journal would also need an HTTP
authentication policy for authors.

### Package the application

The deployment declaration names two things we can operate independently.
Exec supervises one execution group, `journal-db`, that runs the database
pod through the Gerbil launcher. Our application service, `/app/httpd/v0`, asks Exec
for a second group, `journal-web`, with four replicas. Here is the factory
call from the application, with the environment entries omitted for clarity.

```scheme
(new-httpd-worker-params
 "/app/httpd/v0" "journal-web" "tutorial/httpd/application#journal-mux"
 "inet4:0.0.0.0:18080" 4
 dependencies: ["journal-db"])
```

The qualified name identifies a procedure in our release. Each worker calls
`journal-mux`, which tests that it can query the journal and constructs the
two routes from Part 1. The application supplies the PostgreSQL port and
the path to its password file through the worker environment. The release
contains code, the page, and the pod launcher. Database files and
credentials stay on Spark. The deployed mux serves just the page and
`/posts`. It never interprets the development servlet.
[HTTP service API](../../std/ensemble/svc/app/httpd.md) ·
[Application factory](application.ss) ·
[Server declaration](journal.ss)

**Under the hood.** Exec gives each replica a private directory and
restarts failed processes. Each worker loads the active release, opens its
own listener with `SO_REUSEPORT`, and records its readiness after binding.
The HTTP service checks the readiness of all four processes. A successful
request to the shared port, by itself, would tell us only that *one* of
them was listening. The kernel distributes new connections across the
listeners. All requests on an existing keep-alive connection stay with
the worker that accepted it.

### Provision Spark and publish

Spark needs a matching Gerbil installation and rootless Podman with pasta
networking. We create the database under the SSH user’s home, alongside
the ensemble server home. We run this initialization once on Spark, even
if we have already initialized a journal on the workstation.

```sh
ssh spark.lan 'podman pull docker.io/library/postgres:17-alpine'
rsync -a deployment/init-db.ss spark.lan:greenhouse-admin/
ssh spark.lan './greenhouse-admin/init-db.ss "$HOME/greenhouse-journal"'
```

The initializer refuses to reuse an existing state directory. For the
first deployment, in our copy of the example, we commit the sources that
Spark will build. The Git repository contains no password or database
files.

```sh
git init
printf '.gerbil/\n' >> .gitignore
git add .gitignore gerbil.pkg build.ss *.ss www deployment
git commit -m 'Deploy the greenhouse journal'
gerbil ensemble server create --ssh spark.lan --home ensemble/journal journal.ss
```

We approve the agent’s requests. The workstation sends the committed
project over SSH and Spark compiles it for its own architecture. The
server’s contact is saved as `journal`. Once provisioning returns, we
check the group and then verify the application through its public HTTP
listener.

```sh
gerbil ensemble client exec members journal journal-web
curl --fail --data-binary "First entry on Spark." http://spark.lan:18080/posts
curl --fail http://spark.lan:18080/posts
```

The group should show four running members with indices 0 through 3 and
distinct PIDs. The GET should include “First entry on Spark.” These checks
answer different questions. One verifies the number of workers, the other
exercises the route, the application login and the database together.

### Follow a worker across requests

Each worker writes its request log directly to its own rotating file.
The HTTP service registers those files with the ensemble Logger under
stable names. We can follow slot 2 while opening new HTTP connections
from another terminal.

```sh
gerbil ensemble client logs --sink /app/httpd/v0/worker/2 \
  tail -f -n 5 journal request.log
```

```sh
for n in $(seq 1 30); do
  curl -fsS "http://spark.lan:18080/posts?sample=$n" >/dev/null
done
```

We see the requests accepted by that slot. Ctrl-C closes the subscription.
The Logger follows the active filename across rotation or worker
replacement. A slow reader can slow its own transfer without holding up a
worker’s request handler. For a finite snapshot, we omit `-f`. For a
remote REPL session, the equivalent commands are
`,(tail-log -f "request.log" 5 "/app/httpd/v0/worker/2")` and `,stop-logs`.

### Publish a change and recover journal entries

We change the page title in `www/index.html`, commit it and publish again.
The saved contact supplies both the remote machine and its server home.

```sh
git add www/index.html
git commit -m 'Update the journal title'
gerbil ensemble server publish journal.ss
curl --fail http://spark.lan:18080/
curl --fail http://spark.lan:18080/posts
```

We should see the new title and the entry we posted before deployment.
To exercise a database restart, we can ask Exec to restart its group.
The web group declares the database as a dependency. When the workers
return, the same read checks that they reconnected to the original
cluster.

```sh
gerbil ensemble client exec restart-group journal journal-db
gerbil ensemble client exec members journal journal-web
curl --fail http://spark.lan:18080/posts
```

**Under the hood.** PostgreSQL is the sole writer of
`~/greenhouse-journal/data`. On startup the pod checks the mounted
cluster’s identifier against `~/greenhouse-journal/cluster-id`. An
incorrect or missing mount fails startup before the workers can report
ready. The deployment tool manages files in `~/ensemble/journal`. A
release change can replace the pod launcher without touching the
database.

A persistent directory protects us across releases. To recover from disk
loss we also take a backup. Here we copy the journal data to the
workstation. The schema and grants are already in the project.

```sh
ssh spark.lan 'podman exec --user postgres journal-db-55432-postgres \
  pg_dump -U postgres -d blog --data-only --no-owner' > journal-data.sql
```

We test the backup in a **new** local cluster. In one terminal we run the
following commands from the project. We leave the recovered database
running while we restore and query it from another terminal.

```sh
./deployment/init-db.ss "$HOME/greenhouse-recovery"
./deployment/run-db.ss "$HOME/greenhouse-recovery" 55433
```

```sh
podman exec -i --user postgres journal-db-55433-postgres \
  psql -X -v ON_ERROR_STOP=1 -U postgres -d blog < journal-data.sql
podman exec --user postgres journal-db-55433-postgres \
  psql -U postgres -d blog -c 'SELECT id, body FROM posts ORDER BY id DESC LIMIT 5'
```

Seeing the Spark entry in the recovered cluster verifies the backup
without changing the running site. Ctrl-C in the recovery pod’s terminal
stops it. Its database remains in the recovery directory.

## Where to go from here

For a different URL layout, the [static mux](../../std/net/http/server/mux/static.md)
also supports directory and prefix rules. For larger responses, the
[HTTP response interface](../../std/net/http/server/interface.md) lets us
write a body in chunks.

For an HTTPS deployment we would also provision the certificate chain and
private key, and arrange for workers to pick up renewed certificates. ACME
issuance and renewal with Let’s Encrypt are a follow-up to this internal
HTTP deployment.

For deployment planning, access grants, persistent volumes and shared
administration, see the [Ensemble cookbook](../../std/ensemble/cookbook.md).

## Next: ensembles

Part 3 provisioned Spark, followed a worker's log and restarted a group
from the workstation, and the agent asked us to approve each step.
[Chapter 4, Ensembles](../ensemble/README.md), explains what is underneath:
the identities of the servers and the console, the grants the agent signs,
the registry that lets servers find one another, and a REPL and a shell on a
running server. It uses a smaller site on two machines, the garden.
