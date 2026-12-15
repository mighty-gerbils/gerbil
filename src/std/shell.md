# Running commands from Gerbil

`:std/shell` lets us write command arguments as literal words and use
Gerbil expressions where we need values.

## Exports

| Form | Purpose |
| --- | --- |
| [`$`](#command-invocation) | Run a command or pipeline and raise on a failing stage. |
| [`$!`](#exit-status) | Run the same command or pipeline and return its integer status. |

## Command invocation

```scheme
(import :std/shell)

(def id "journal-db-55432-postgres")
(def options ["-X" "-d" "blog"])
($ podman exec ,id psql ,@options -c "SELECT count(*) FROM posts")
```

Bare words are literals. A quoted string supplies one argument, including
any spaces or shell punctuation. A comma evaluates one expression in the
surrounding scope. A comma followed by `@` evaluates a list expression
and inserts one argument per element, in order. An empty list inserts
zero arguments. The program name can also be a comma expression.

Each word goes through `to-string`, so a number or an object implementing
`Stringer` can supply an argument. Quote words whose **spelling** matters,
such as `"007"`, since Gerbil reads an unquoted number before expanding
the command. [Stringer](string/stringer.ss)

Use `::` between commands to stream stdout into the next command’s stdin.
All stages run concurrently. Each stage has its own stderr.

```scheme
($ printf "one\ntwo\nthree\n" :: grep two :: tr a-z A-Z :> read-line)
;; => "TWO"
```

| Operator | Where | What the handler receives |
| --- | --- | --- |
| `:<` | First stage | An output port for writing the program’s stdin |
| `:>` | Last stage | An input port for reading the program’s stdout |
| `:2>` | Any stage | An input port for reading that program’s stderr |

The expression following a redirection evaluates to a procedure. Its port
closes when the procedure returns. Handlers can run concurrently so a program
can write diagnostics while reading input. The stdout handler supplies the
result of `$`. Without it the result is void. Use a string such as `"::"` to
pass an operator as an ordinary argument.

An unredirected first stage inherits stdin. Unhandled stdout and stderr go to
the caller's `current-output-port` and `current-error-port`, including for a
single command. Forwarded chunks are flushed as they arrive, so a command
can display a prompt before reading input. Bare executable names use
the caller's `PATH`. An empty component, including a trailing one, denotes the
working directory.

Both forms are synchronous. When a handler raises, the pipeline requests
shutdown of its children and closes the pipe ends used for forwarding and
connecting stages. A descendant holding a pipe open cannot keep a forwarder
waiting for EOF during shutdown. The pipeline waits for its handlers to return
before raising the first exception. Each handler's port is closed when the
handler unwinds. A handler waiting on an unrelated terminal, semaphore, or
socket must arrange its own way to finish that wait.
If forwarding is already blocked writing to the caller's output or error port,
the pipeline waits for that write to finish before propagating a handler exception.

## Exit status

`$` raises a process error if any stage fails. `$!` returns zero on success
or the status of the first failing stage in pipeline order. A normal exit
returns the program's exit code. A signal returns 128 plus its signal number.
An upstream SIGPIPE counts as success only when the connecting worker observed
a broken pipe writing to that stage's downstream consumer.

```scheme
($! sh -c "exit 7" :: cat)        ; => 7
($! printf done :> read-line)     ; => 0
($  printf done :> read-line)     ; => "done"
```

`$!` forwards output and runs redirection handlers just like `$`. The integer result
is independent of their return values. A launch error or an exception from a
handler still propagates to the caller.
