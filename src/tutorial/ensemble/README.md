# 4. Ensembles

Chapter 4 of [Building a web service in Gerbil](../README.md#building-a-web-service-in-gerbil) ·
Previous: [3. The HTTP Server](../httpd/README.md)

This tutorial introduces Gerbil Ensembles through a small network deployment.
Let’s build a site for our internal network, with a development server on our
workstation and a production server on a second machine with a different
architecture. From the workstation, we’ll test a change against the running
development server, then build and publish the release on the production
machine.

**Where this fits.** The earlier chapters went from a page in the browser
([Chapter 1](../webapp/README.md)) to an app with an API and a database
([Chapter 2](../fullstack.md)), and to HTTP workers on a second machine
([Chapter 3](../httpd/README.md)). Chapters 2 and 3 used ensemble commands
as they needed them: `identity new`, `agent`, `server create`, `deploy`,
`client logs`. This chapter explains what is underneath them. With it, the
servers become one system that we command from our workstation, as with a
cloud, but on machines that are ours. It uses a smaller site, the garden,
and can be read without the earlier chapters.

## An introduction to Gerbil Ensembles

A Gerbil ensemble is an actor space that spans a collection of servers on a
network. An actor owns its state and communicates by exchanging messages.
A service handle pairs the host’s cryptographic identity with the actor’s
registered name. Our two servers can each run a Logger named `/sys/logger/v0`.
Each Logger has a distinct handle that stays valid when its server changes
network address.

Our workstation console participates in that space. Suppose the development
site serves our new greeting while the production site still serves the old
one. From a single Gerbil session we can ask each server which services are
running, read the HTTP request logs on both, and open a REPL on the
development server to call the greeting procedure directly. We can give a
colleague access to those same logs while reserving the REPL for ourselves.
Each server checks the capabilities presented by the caller.

## Part 0. A small ensemble

Our ensemble has two long-lived members, `dev` and `site`. Each offers the
same HTTP service. We try changes on `dev` while `site` continues to serve
the published release. When we open a console, its client joins the ensemble
as a third participant. Each participant runs a **Host** with its own
cryptographic identity, identified by a **DID**. Both servers trust our
operator identity to grant the client permission to use their services.

The names `dev` and `site` are aliases. When we provision `site`, we save
its DID and network address in our profile. That gives our console a known
peer to contact. One of the actors on `site` runs the ensemble registry,
where `dev` publishes its alias and address. We can ask the registry for
`dev`, then connect directly to the address it returns and authenticate
the peer against its DID.

Those roles occupy two machines. On the **workstation**, the `dev` server
process supervises the development HTTP service and the services we use to
inspect it, open a shell, and evaluate code. The console runs in a separate
process. It can send requests to either server and can exit while both keep
running. A third local process, the **agent**, unlocks our operator keystore
and signs the grants we approve for the console.

On the **production machine**, the `site` server process hosts both the
registry and the published HTTP service. A browser connects to the HTTP
service to fetch a page. Our console connects to the same machine over
Ensemble to inspect the running services or read their logs. When we decide
to publish a change, the deployment tool uses SSH to build the release for
that machine’s architecture and start serving it.

### What gives a console permission?

Suppose our console requests inspection and shell access until noon. We
approve inspection alone. The console can ask `dev` which services are
running. Opening a shell on that same server requires a separate grant for
Exec.

**Under the hood.** Ensemble uses the UCAN (User Controlled Authorization
Network) model. A **delegation** is a signed statement of who grants which
authority to whom and for how long. Here the agent signs with our operator
key, names the console’s DID as the audience and the DID of `dev` as the
subject, and grants the Inspect protocol, `/sys/inspect/v0`, until noon.
To exercise that grant, the console signs an **invocation** addressed to
`dev` with its own key and includes the delegation as proof. The operator’s
private key stays on our workstation.
[UCAN overview](https://ucan.xyz/)

`dev` can verify that proof locally, even after we stop the agent. It knows
our operator DID as a trust root. It checks both signatures, that the
invocation came from the console named in the grant, and that the requested
protocol and expiry fit within the grant. The same rule applies if the console
delegates further. It can give another client inspection access until eleven,
but granting Exec, changing the subject to `site`, or extending access past
noon would break the chain.
[Ensemble capability and verification rules](../../std/ensemble/ucan.md)

### Using the ensemble console

The console is a local Gerbil prompt. Once we provision `dev`, evaluating
`(inspect "dev" 'services)` sends an actor request to that server and gives
us a list we can use in another expression. From the same prompt, we can
open a remote REPL with `(repl "dev")` or an operating-system terminal with
`(shell "dev")`.

We can also run those forms in a script or make a single request with the
`client` subcommand. All three can use the same named client. The server sees
the same caller whether we type a request at the prompt or run it from a
script, so the grants we approve interactively can serve both.

## Part 1. Start with our identity

Our operator profile holds the key we use as the root of trust for our
servers. It also keeps our address book and capability grants across
console sessions. We use the profile named `default` throughout this
tutorial. The first command creates it on our workstation, asks for a
passphrase twice, and prints its public DID. If we already have a default
profile, we can start at `identity show`.

```sh
gerbil ensemble identity new
gerbil ensemble identity show
gerbil ensemble agent
```

We can look up our DID with `identity show` even when the agent is
offline. We leave the agent running in its terminal for approvals.
Here the operator key is a software key. When hardware-backed signing
is available, we’ll be able to keep it on a YubiKey.

The agent uses the terminal palette to highlight requests, questions, and
approvals. To turn this off, run
`gerbil ensemble agent --color never`. The default, `auto`, honors a
nonempty `NO_COLOR` and leaves redirected output plain. Use `--color always`
to force color.

### Using a named profile

We can keep separate operator identities on the same workstation. For
example, `gerbil ensemble identity new work` creates a profile named
`work` with its own keys, grants and address book. Select it by putting
`-p work` (or `--profile work`) before the subcommand. We would start
its agent with `gerbil ensemble -p work agent` and open its console
in another terminal with `gerbil -:te ensemble -p work console`.

If we already provisioned our servers under `work`, we can follow the
examples below by adding `-p work` after `ensemble`. That keeps using
the contacts, server homes and credentials we saved in that profile.

### Try an ephemeral console

With the agent running, we open a second terminal for our first console.
Its session DID belongs to a fresh key held in memory. We can compare it
with the operator DID and then leave the prompt with `,q`.
We put `-:te` immediately after `gerbil` to enable Gambit’s terminal
editor. Left and Right move the cursor, and Up recalls the previous
input. The same keys work when we enter the remote REPL later.

```text
$ gerbil -:te ensemble console --ephemeral
Operator default did:key:…
Session did:key:…
ensemble> (equal? operator-did session-did)
#f
ensemble> ,q
```

Closing this console discards its key. A grant issued to its DID would be
of no use to our next console, which would have a different key.

### Open our default console

For the rest of the walkthrough we use a persistent console. We open it in
the second terminal.

```sh
gerbil -:te ensemble console
```

On first use the agent asks in its terminal:

```text
Create console default in profile default and save its passphrase? [yes/no] yes
```

The agent generates the console passphrase and stores it encrypted. The
calling terminal reports creation and the prompt shows the new session DID.
When the agent asks whether to remember the unlock approval until it exits,
we can answer `yes`. Type `,q` to close the console.

The next `console` or `client` command uses that same DID. As we visit the
servers, we approve each capability the console needs. It saves those grants
in its own database, so a later invocation only needs approval for missing
or expired authority. Both commands also see the contacts in our profile.

Each profile can also hold several persistent consoles. For example,
`console --new desk` creates another console, and `-c desk` (also spelled
`--console desk`) selects it for either command. Here we use the default.

## Part 2. Provision two servers

Call the workstation server `dev` and the second server `site`. Those are
names we give the servers. The console on the workstation has its own identity
even while `dev` is stopped.

We use a workstation for development and a second machine for the published
site and registry. Both have Gerbil installed. The deployment account can run
`gerbil` and `gxpkg` over noninteractive SSH. If we choose container
deployment, we use a Gerbil distribution that includes the Alpine image, or
build the image with `make alpine-image docker=podman` as described in the
[container guide](../../guide/docker.md). The native walkthrough below runs
directly on each machine.

### Prepare the garden

We copy the [garden example](https://git.cons.io/mighty-gerbils/gerbil/src/tag/v0.19/src/tutorial/ensemble) into its own project.
On our LAN, the workstation running `dev` is `thinker0.lan`. The production
machine running `site` is `spark.lan` (or simply `spark`). On another LAN,
set the hostname in `dev.ss` and `site.ss` to the DNS name of each machine.

Both machines use port 8443 for Ensemble and port 8080 for HTTP. The
development HTTP service listens on loopback so we can preview changes
locally. The production HTTP service listens on the LAN.

#### The production declaration

The [site.ss declaration](site.ss) describes what
we want running on the Spark. Its prelude supplies `defserver` and the
configuration clauses.

```scheme
prelude: :std/ensemble/server/lang

(defserver site
  (hostname "spark.lan")
  (registry)
  (service "/app/httpd/v0"
    (factory :tutorial/web 'new-web-params)
    (content "public/" "www/")))
```

`(defserver site ...)` exports the declaration as `site`. We can inspect
its settings and services in a script, or pass it to a console command.
The console looks up the primary alias, `"site"`, in our address book.
The `hostname` clause makes the server listen on
port 8443 on all IPv4 interfaces and announce `spark.lan:8443` to peers.
With `(registry)` enabled, `site` also answers discovery requests for peers
such as `dev` that publish their addresses there.

The `service` clause names our supervised HTTP actor, `/app/httpd/v0`.
At startup the server calls the application’s factory, `new-web-params` in
`:tutorial/web`. The garden serves HTTP on port 8080 by default.
The `content` clause packages the project’s `public/` directory with the
release and installs it as `www/` in the service’s working directory. A
browser request for `/` reads `www/index.html`. A request for `/greeting`
runs the Gerbil handler from the same release.

#### The development declaration

The [dev.ss declaration](dev.ss) uses the same
HTTP factory and content. We give it the workstation hostname and bind its
HTTP listener to loopback.

```scheme
prelude: :std/ensemble/server/lang

(defserver dev
  (hostname "thinker0.lan")
  (service "/app/httpd/v0"
    (factory :tutorial/web 'new-web-params)
    (config [(InetAddress localhost4 8080)])
    (content "public/" "www/")))
```

We can preview the development site at `http://127.0.0.1:8080` while Ensemble
peers can reach `thinker0.lan` on port 8443. Only `site` runs the registry.
Both servers start REPL and Exec by default. If we need to debug a live
request on `site`, our console can open a REPL or a shell there as well.
The server checks our capability for the service we request.

Both files use **declarative configuration**, and both are ordinary Gerbil
modules. We can import other modules, define procedures, or compute settings
with the full Gerbil language. For example, we could put the garden’s shared
service definition in one module and use it for a dozen servers. The bundler
accepts any module that exports a zero-argument `server-definition` procedure
returning a `ServerDefinition`. Here `defserver` defines and exports that
procedure for us. It runs on the machine building the release.

#### Prepare the project

```sh
cd garden
export SITE_SSH=spark.lan
export DEV_URL=http://127.0.0.1:8080
export SITE_URL=http://spark.lan:8080

git init
git add .
git commit -m 'Configure our garden'
gerbil build
```

### Provision dev on the workstation

With the agent running, we can start the development site from the garden
project. On Linux, `server create` uses the XDG data directory automatically.
With the default settings, our server home is
`~/.local/share/gerbil/ensemble/servers/dev`.

```sh
gerbil ensemble server create dev.ss
curl --fail "$DEV_URL/greeting"
gerbil ensemble addr lookup dev
gerbil ensemble client inspect dev services
```

We can run `gerbil ensemble server list` to find the saved home, including
an older deployment created under a project's `.gerbil`. Use
`gerbil ensemble server status --server dev` to see which release is running.

The garden project's compiled modules live in `.gerbil/lib`. The server
keeps its keys, releases and service data in its own home. If our
workstation already sets an absolute `XDG_DATA_HOME`, the server home is
under that directory. To choose a location just for `dev`, pass `--home DIR`.
[Where state lives](../../tools/gxensemble.md#where-state-lives)

We approve the requests in the agent terminal. The greeting reads
“Hello from the garden.” The address book shows the new DID and
`thinker0.lan:8443`. Inspect lists `/app/httpd/v0` among the running
services. We can pause here and leave `dev` running until the second machine
is ready.

### Bring up site and register dev

We start the registry and published site on the second machine. The SSH build
compiles the committed project there, so an ARM server gets ARM modules even
when our workstation is x86-64.

```sh
gerbil ensemble server create -a garden \
  --ssh "$SITE_SSH" --home ensemble/site site.ss
```

We run `create` again against the same development home, this time naming
the registry. It reuses the server’s identity and enrolls it for publication.

```sh
gerbil ensemble server create -a garden -a development --publish-to site dev.ss
```

In the agent terminal we approve the generated server credentials and the
transport grants. For `dev` we also approve registry publication. Each command
prints the server's identity and announced addresses and saves the contact in
our profile. We can immediately use the names. The following commands
check HTTP, the saved contact, and then discovery through the live registry.

```sh
curl --fail "$DEV_URL/greeting"
curl --fail "$SITE_URL/greeting"
gerbil ensemble addr lookup dev
gerbil -:te ensemble console
```

```scheme
(import (only-in "dev" dev) (only-in "site" site))
(lookup site dev)
(lookup "garden")
(lookup site "garden")
(inspect dev 'services)
```

From the garden directory, we import the two declarations once per console
session. When we use their names, the client resolves them through its
address book.

Both HTTP responses should read “Hello from the garden.” Discovery returns a
list containing the same DID and addresses as the saved contact. Publication
runs in the background. If discovery is initially empty, repeat it after the
publisher has contacted the registry.

We gave both servers the alias `garden`. Our local lookup reads the console’s
contacts. The registry lookup asks `site`, which knows its own announcement
and receives `dev`’s publication. Both lookups return a DID and its addresses
for each match. An alias can describe a whole deployment (`garden`), a role
(`web`), or an environment (`development`). Each server can carry several.

`--publish-to` selects the recipients of an announcement. If two registries
share the profile alias `registries`, `--publish-to registries` publishes to
both in parallel. We can also name separate destinations with
`--publish-to site --publish-to backup`. A registry matched twice receives
one publication. Provisioning saves the DIDs, so we rerun the command to
pick up changes to the registry group.

#### Under the hood

For a fresh pair of servers, the following commands perform the same
operations individually. We can skip this subsection when following the
one-command path. We give the remote build a reusable bundle name here.
`create` uses a temporary bundle and the deployed home retains the release.

```sh
gerbil ensemble server bundle --ssh "$SITE_SSH" site.ss garden-v1
SITE_DID=$(gerbil ensemble server deploy --ssh "$SITE_SSH" \
  --credential site -a garden --home ensemble/site garden-v1)
gerbil ensemble server enroll --ssh "$SITE_SSH" \
  --duration 8h ensemble/site "$SITE_DID"
gerbil ensemble server contact --save --ssh "$SITE_SSH" ensemble/site

dev_home=$(gxi -e '(import :std/ensemble/server/config)' \
               -e '(display (server-directory "dev"))')
DEV_DID=$(gerbil ensemble server deploy -a garden -a development \
  --home "$dev_home" --publish-to site dev.ss)
gerbil ensemble server enroll --duration 8h \
  "$dev_home" "$DEV_DID" /ensemble/resolver/register/v0
gerbil ensemble server contact --save "$dev_home"
```

`deploy` creates an identity on the target, records the operator trust root,
and waits for the services. `--publish-to site` looks up the registry in our
profile and stores its bootstrap address and DID in the development home.
Later deployments reuse that setting. `enroll` asks the agent to issue grants
to the **server's** DID. This lets it authenticate its side of a connection
and, with the publication grant, register its address. `contact --save` reads
the running server's actual announcements, including ports selected at
startup, and saves its aliases. We can renew expiring grants by repeating
enrollment.
[Deployment and releases](../../std/ensemble/server/deployment.md)

## Part 3. Develop here, publish there

We can edit `public/index.html` and run `server plan` to see a content change
independently of the handler code. For an SSH build, we commit the page
first so it is included in the project archive.

For a faster editing loop we can instead configure the HTTP document root as
`/srv/garden/www` and declare
`(external-content "public/" "/srv/garden/www")`.
Then `gerbil ensemble server sync site.ss` publishes our working
tree edits while the HTTP service keeps running. Our profile remembers the
SSH destination from `server create`. Syncing `dev.ss` uses the local
filesystem because we created `dev` on the workstation. For a containerized
site we bind the same directory into the container.
[Live document roots](../../std/ensemble/server/deployment.md#synchronize-a-live-document-root)

For this change we’ll work on the code. On both servers the `/greeting`
handler calls a procedure exported by `:tutorial/greeting`. We can call that
procedure directly in the development server’s REPL.

```scheme
(def (greeting)
  "Hello from the garden.\n")

(def (greet (req : Request) (res : ResponseHandler))
  (res.write! OK '(("Content-Type" . "text/plain; charset=utf-8"))
              (string->utf8 (greeting))))
```

### Try the change in the development REPL

Both sites start with the garden greeting. For this session, authorize the
client to use REPL and Loader on `dev`. From the workstation console, open the
remote REPL and import the compiled tutorial module. The frontend expands our
Gerbil forms locally, and `dev` evaluates them in its running process. The
prompts below label where each form runs.

If we opened a fresh console, import the target before connecting:

```scheme
(import (only-in "dev" dev))
```

```text
ensemble> (repl dev)
dev> ,(import :tutorial/greeting)
dev> (greeting)
"Hello from the garden.\n"
```

Leave the session open. In the workstation checkout, change `garden` to
`greenhouse` and run `gerbil build` in a second terminal.

### Watch the reload in the server log

Give the client access to Logger on `dev`. We enable INFO for the Loader
source. Start a live subscription named `tutorial-reload` at the REPL, then
reload the module at the same prompt.

```text
dev> ,(set-log-source-level "/ensemble/svc/sys/loader" INFO)
dev> ,(stream-logs "tutorial-reload" INFO)
dev> ,(reload :tutorial/greeting)
dev> (greeting)
"Hello from the greenhouse.\n"
dev> ,stop-logs
dev> ,(search-logs "uploaded module loaded")
dev> ,q
ensemble>
```

In the live output, look for `loading uploaded module` followed by
`uploaded module loaded` with the tutorial module in the `module` field.
Stopping the stream leaves the REPL open. The search reads the primary sink’s
files and returns the filename, line number, and text of each match. A fresh
record becomes searchable after the sink flushes.
[Logger streams and searches](../../std/ensemble/svc/sys/logger.md)

The greeting returned by the REPL tells us which code it can call on `dev`. An
HTTP route can still hold a handler it installed earlier. After leaving the
REPL, we deploy the rebuilt application from the garden project directory.

```sh
gerbil ensemble server deploy --server dev dev.ss
```

`--server dev` selects the home we saved at creation, including a custom
home. The service factory and the greeting now come from the same release.
[REPL frontend and reload semantics](../../std/ensemble/client/repl.md)

### Look around from a shell on dev

In the metashell, we initiate the request by typing `(shell dev)`. The
client uses the grants it already has and asks our profile agent for the
missing ones. A fresh console needs permission to connect, to exchange actor
messages, and to use Exec. If we already have the transport grants from the
REPL, the agent need only ask about Exec.

`(shell dev)` starts `/bin/sh`. For Bash line editing and shell history,
we can run `(shell dev "/bin/bash")` on a server with Bash installed.
The client forwards keystrokes to that shell’s terminal.

The default request lasts one hour. To request fifteen minutes for this
operation, we type:

```scheme
(with-grant-duration "15m" (shell dev))
```

By this point `default` already holds the transport grants it used to inspect
`dev`. If those are still valid, the new request is for Exec. The agent
shows the DID of `default` as the recipient and the DID of `dev` as the subject.
For example, at 10:00 UTC we might approve five minutes of shell access:

```text
Grant "/sys/exec/v0" (use Exec, including starting shells and other processes)? [yes/no, or enter a broader capability path] yes
Expiry [Enter to keep requested expiry, 5m or a UTC date to shorten, no to deny]: 5m
```

For a known recipient, the agent displays the names we saved for its DID in
our profile address book. The recipient is our console. The shell command
chooses `dev` as the destination. Each delegation binds its protocol to the DID of `dev`.
The same console needs fresh authority to use Exec on `site`. Exec manages
the lifetime of a process once it starts.

Once the client receives the grants, it can connect to `dev` and request the
shell. The example uses the workstation account and server home from Part 2.
We read the `home:` entry for `dev` from `gerbil ensemble server list`
and use that absolute path in the remote shell. Exec chooses the shell’s initial
working directory.

```text
ensemble> (shell dev)
$ cd /home/our-user/.local/share/gerbil/ensemble/servers/dev
$ pwd
/home/our-user/.local/share/gerbil/ensemble/servers/dev
$ ls -d config share svc
config  share  svc
$ ls -d svc/sys/exec/v0 svc/sys/loader/v0 svc/sys/repl/v0
svc/sys/exec/v0  svc/sys/loader/v0  svc/sys/repl/v0
$ exit
ensemble>
```

`config` is the server configuration file. Each versioned directory under
`svc/` is a service’s working directory. For example, `svc/sys/loader/v0`
belongs to the Loader we just used. The server’s `share/` directory is where
services can exchange files through the default FS root.
[server home layout](../../std/ensemble/server/config.md) ·
[Interactive shell client](../../std/ensemble/client/shell.md)

We can also run a shell script from the workstation. This prints the
remote hostname, then opens a prompt on that machine if the script succeeds.

```sh
printf 'hostname\n' > where.sh
gerbil ensemble client shell -i --script where.sh dev
```

Omit `-i` to return directly to the workstation. Repeat `--script` to run
several files in order. The first nonzero exit status ends the batch.

For a pipeline we use `-T` to connect the remote process to our local
standard streams. Here we save the remote hostname on the workstation.

```sh
gerbil ensemble client shell -T dev < where.sh > dev-hostname.txt
```

### Find a request in httpd’s access log

httpd writes requests to its own rotating sink. The HTTP service registers
that sink with the Ensemble Logger. This example uses httpd’s default sink
name, `/net/httpd`, and active filename, `request.log`. From a workstation
terminal, make one request.

```text
$ curl "$DEV_URL/greeting"
Hello from the greenhouse.
```

Back in the console, open the REPL on `dev` and ask Logger for the files in
the HTTP sink. Read the last ten lines of the active file, then search across
its retained files for the greeting route.

```text
ensemble> (repl dev)
dev> ,(list-logs "/net/httpd")
dev> ,(tail-log "request.log" 10 "/net/httpd")
dev> ,(search-logs "/greeting" "/net/httpd")
dev> ,q
ensemble>
```

Look for a record from the source `/net/httpd/request` with method `GET` and
target `/greeting`. The access record tells us httpd received the request, and
the response body tells us which greeting it served. The console only needs
the sink name to find its files.
We can run the same search directly from a workstation terminal with
`gerbil ensemble client logs --sink /net/httpd search dev '/greeting'`.
[Application log files](../../std/ensemble/svc/app/httpd.md#application-loggers)

### Check the endpoints and publish

From the workstation, compare the development and published responses before
deploying.

```sh
curl "$DEV_URL/greeting"    # Hello from the greenhouse.
curl "$SITE_URL/greeting"   # Hello from the garden.
```

We commit the tested change, then publish it to the production machine.
`server publish` builds the committed project on the target, prints the
deployment plan, and deploys that same bundle. It returns when the server
is ready. The declaration names `site`, so `publish` looks up its SSH
destination and home in our profile and reuses the saved credential.

```sh
git add greeting.ss
git commit -m 'Publish the greenhouse greeting'
gerbil ensemble server publish site.ss
curl --fail "$SITE_URL/greeting"
```

The deployment prints the same site DID. The HTTP response now reads “Hello
from the greenhouse.”

#### Under the hood: publishing a release

To review the plan before deciding whether to deploy, we can run the three
steps individually. These commands are an alternative to the publish command
above.

```sh
gerbil ensemble server bundle --server site site.ss garden-v2
gerbil ensemble server plan --server site garden-v2
gerbil ensemble server deploy --server site garden-v2
```

1. `bundle` builds the project from Git `HEAD` on the target and writes the
   native modules, service configuration, and bundled content to `garden-v2`.
2. `plan` compares that bundle with the deployed release in `ensemble/site`.
   We can stop here to inspect the changes while the current site serves
   requests.
3. `deploy` applies the bundle we reviewed. Here the greeting module changed,
   so the server restarts with the new code and keeps its identity. The server
   home retains the release even if we remove the bundle directory.

## Part 4. Run an inventory with saved grants

We can put our interactive queries in a script. The garden’s
[inventory.ss](inventory.ss) prints the session
DID, then collects the services from both servers. The console supplies
`session-did` and `inspect` to scripts just as it does at the prompt.
The string imports load the declarations beside `inventory.ss`,
even if we invoke it from another directory. Only the application modules
need a build.

```scheme
(import :std/ensemble/server/definition
        (only-in "dev" dev) (only-in "site" site))

(displayln "Session " session-did)
(for-each
  (lambda ((server : ServerDefinition))
    (print-console-result (list server.settings.name (inspect server 'services))))
  [dev site])
```

We leave the interactive prompt with `,q` before running the script as
`default`. Its identity can be open in one client process at a time.

```sh
gerbil ensemble console inventory.ss
gerbil ensemble console --cached-only inventory.ss
gerbil ensemble client --cached-only inspect site platform
```

The first run can ask for inspection authority on `site` if we have only
approved it on `dev`. Both runs print the same session DID. With
`--cached-only`, an operation that needs a new grant fails immediately.
This is useful for an unattended inventory after we have approved the
grants and unlocked the key for the agent session.

Each script runs its forms in order and shares one client across them.
For interactive development we can leave the named prompt open to reuse
its connections too. Reopening `default` starts a fresh Host with the saved
identity and capabilities.

Finally we stop the development server and check the published site again. We
can also revert the published release and confirm that the original greeting
returns.

```sh
gerbil ensemble server stop --server dev
curl --fail "$SITE_URL/greeting"
gerbil ensemble server revert --server site
curl --fail "$SITE_URL/greeting"
```

To bring `dev` back on another day, run
`gerbil ensemble server start --server dev`. It uses the saved home and
active release. When we finish, `gerbil ensemble server stop --server site`
stops the tutorial server and retains its home.

## Where to go from here

For day-to-day operations, including how to upgrade Gerbil while keeping
the site's identity, see the [Ensemble Cookbook](../../std/ensemble/cookbook.md).

The [Ensemble architecture reference](../../std/ensemble.md) connects
Hosts, services, and discovery. The [gxensemble command reference](../../tools/gxensemble.md)
covers profiles, clients and deployment. For the rules behind the grants
we used, see the
[Ensemble capability and verification rules](../../std/ensemble/ucan.md).

- **Go beyond the garden.** [Chapter 3](../httpd/README.md#part-3-deploy-the-journal-on-spark)
  deploys a journal to Spark with four HTTP workers and PostgreSQL in a
  Podman pod, both supervised by Exec. [Chapter 2](../fullstack.md#an-ensemble)
  runs a shopping list with sign-in as three workers on one machine.
- **Serve a Gerbil web app.** The garden serves one HTML file. To serve an
  app built with Vite, such as the one in [Chapter 1](../webapp/README.md),
  put its `dist/` in the `content` clause and add
  `dir: "/assets" "www/assets"` to the mux in `web.ss`, as the shopping list's
  [service](../fullstack.md#the-app-as-a-service) does.
- **Turn the inventory script into a standalone Gerbil program.** Use
  `call-with-client` to open the named profile for the duration of the job.
  The Inspect guide shows how to list services and their status through the
  client API. [Ensemble client](../../std/ensemble/client.md) ·
  [Inspect service](../../std/ensemble/svc/sys/inspect.md)
- **Add a third server.** Follow the provisioning workflow to create its home
  and configure its trust roots. Use the Resolver service to look up its alias
  and check which addresses other Hosts can discover.
  [server provisioning](../../std/ensemble/server/util.md) ·
  [Resolver service](../../std/ensemble/svc/sys/resolver.md)
- **Share a capability with another operator.** Save Fare’s DID once with
  `gerbil ensemble alias set fare "$FARE_DID"`. We can then use
  `cap grant --for site --duration 4h fare` followed by the protocol paths
  to give him a time-limited delegation for that server.
  The recipient uses `cap provide` to
  add it to their profile’s outgoing proofs. To administer a server’s
  incoming trust and outgoing grants, use its Cap service.
  [Exchange profile grants](../../std/ensemble/agent.md#exchange-profile-grants) ·
  [server capability administration](../../std/ensemble/svc/sys/cap.md#cap)
- **Investigate a problem on the published site.** Search archived logs or
  follow a filtered live stream. If you need a terminal on `site`, the shell
  guide shows how to start Bash and reattach to a retained session.
  [Logger service](../../std/ensemble/svc/sys/logger.md) ·
  [Interactive shell client](../../std/ensemble/client/shell.md)
- **Run the site as a supervised execution.** Start with one web server
  process, then try two workers serving the same content directory. The Exec
  examples show how to inspect each replica and configure its restart policy.
  [Running a native executable](../../std/ensemble/svc/sys/exec.md#running-a-native-executable) ·
  [Running a pool](../../std/ensemble/svc/sys/exec.md#running-a-pool)
- **Run a release in Podman.** On a Linux server, load the site image into the
  server user's Podman store, launch it through Exec, and publish its HTTP
  port. Inspect the execution to see which host port was assigned.
  [Running a Podman container](../../std/ensemble/svc/sys/exec.md#running-a-podman-container) ·
  [Publishing container ports](../../std/ensemble/svc/sys/exec.md#publishing-container-ports)
- **Give a staging site its own Ensemble server.** Have `dev` supervise a
  named subserver with its own DID and persistent home. Then explore how to
  run that same child inside a Podman container and announce an address the
  console can dial.
  [Native managed subservers](../../std/ensemble/svc/sys/exec.md#native-managed-subservers) ·
  [Podman-managed subservers](../../std/ensemble/svc/sys/exec.md#podman-managed-subservers)
