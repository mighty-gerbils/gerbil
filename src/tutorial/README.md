# Gerbil Tutorials

For a tour of the language, start with [An Introduction to Gerbil](../guide/intro.md).
These tutorials take you through building and running a program. Each includes
the source so you can try a change as you read.

## Building a web service in Gerbil

Four chapters follow one thread: from a page in the browser to servers that you run
on your own machines and command from your workstation. Each builds on the one
before, and links back where a tool comes up again. Each can also be read by itself.

1. [A Web App in Gerbil](webapp/README.md): the browser. Gerbil compiled to
   JavaScript, custom elements written in Gerbil, and `:std/js`. It ends with how this
   documentation site's own app is made.
2. [An End-to-End Web App](fullstack.md): a shared shopping list, from the page through
   an API to a Gerbil server and a database. Then several servers, run by an ensemble on
   one machine, and sign-in.
3. [The HTTP Server](httpd/README.md): handlers and muxes, an embedded server next to
   `gerbil httpd`, servlets, logs and tuning. Then a deployment to a second machine, with
   four workers and PostgreSQL.
4. [Ensembles](ensemble/README.md): what is underneath the deployments: identities,
   grants, the registry, and a REPL and a shell on a running server. Two servers become
   one system that you command, as with a cloud.

Chapter 1 needs a Gerbil built with the JavaScript target. Chapters 3 and 4 use a second
machine. Chapter 2 runs on one.

## More applications and languages

- [Gerbil in JavaScript](javascript.md): the REPL in the browser, and how values cross
  between Gerbil and JavaScript. Chapter 1 builds on it.
- [Custom Languages in Gerbil](lang/README.md)

## More network services

- [Network Programming in Gerbil](proxy/README.md) builds a TCP relay with
  two threads per connection and the standard I/O interfaces.
- [A Key-Value Store Server](kvstore/README.md) starts with a local actor
  and command-line client, then runs the same actor as an Ensemble service.
