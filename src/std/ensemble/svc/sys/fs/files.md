# FS storage helpers

`:std/ensemble/svc/sys/fs/files` is internal to FS. It uses stdlib filesystem and
IO operations; it does not implement an independent filesystem backend.

Look here for the mapping from a service root and a relative name to a local
filesystem operation. The service actor coordinates access to those
operations.

```scheme
(import :std/ensemble/svc/sys/fs/files)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`fs-root`](#fs-root) | Associate a root name with a directory and access policy. |
| [`fs-upload`](#fs-upload) | Receive an upload into a staging file. |
| [`fs-staging-prefix`](#fs-staging-prefix) | Identify reserved names for staged uploads. |
| [`fs-delete-path`](#fs-delete-path) | Delete a file, link or directory without following links. |
| [`fs-entry`](#fs-entry) | Read entry metadata without following the final symlink. |
| [`fs-find-root`](#fs-find-root) | Look up a configured root by name. |
| [`fs-join`](#fs-join) | Append a literal name to a directory. |
| [`fs-list-files`](#fs-list-files) | List entries in a directory up to the configured limit. |
| [`fs-open-roots`](#fs-open-roots) | Resolve and validate configured root directories. |
| [`fs-path`](#fs-path) | Resolve a relative path under a configured root. |
| [`fs-regular!`](#fs-regular) | Require a regular file without following a final symlink. |
| [`fs-upload-close`](#fs-upload-close) | Close the writer and discard any unpublished file. |
| [`fs-upload-commit!`](#fs-upload-commit) | Publish the staged file with an atomic rename. |
| [`new-fs-upload`](#new-fs-upload) | Validate the destination and create a private staging file. |

## Reference

### Types and templates

#### fs-root

```scheme def
(defclass fs-root
  ((name      : :string)
   (directory : :string)
   (read-only : :boolean))
  final: #t)
```

Resolved root name, absolute directory, and read-only mode. Local backing paths
remain internal. Services sharing these paths must coordinate directory mutation.

#### fs-upload

```scheme def
(defclass fs-upload
  ((root        : fs-root)
   (relative    : :string)
   (destination : :string)
   (temporary   : :string)
   (output      : Writer)
   (closed      : :boolean := #f))
  final: #t)
```

DataReceiver implementation owning a staging Writer and its destination. Closer
is implemented separately for downcasting. The receiver is not shared concurrently;
the transfer wrapper establishes a single cleanup owner.

### Constants

#### fs-staging-prefix

```scheme def
(def fs-staging-prefix ".fs-upload-")
```

`.fs-upload-`, reserved in remote path components and hidden from listings.

### Procedures

#### fs-delete-path

```scheme def
(def (fs-delete-path (path      : :string)
                     (recursive : :boolean))
  => :void)
```

Deletes a file, a link itself, or a directory. A nonempty directory requires
`recursive`. The names of the entries are literal.

#### fs-entry

```scheme def
(def (fs-entry (name : :string)
               (path : :string))
  => FSEntry)
```

Reads non-following metadata and returns FSEntry for a regular file, directory,
or symlink. Other file kinds raise an error. Name is supplied by the caller.

#### fs-find-root

```scheme def
(def (fs-find-root (roots : (List fs-root))
                   (name  : :string))
  => (:- fs-root))
```

Returns the configured root for a name or raises a contract error.

#### fs-join

```scheme def
(def (fs-join (directory : :string) (name : :string))
  => :string)
```

Appends a name to a directory without expanding `~`.

#### fs-list-files

```scheme def
(def (fs-list-files (root  : fs-root)
                    (path  : :string)
                    (limit : :fixnum))
  => List)
```

Enumerates an immediate directory with a directory port, bounding allocation by
the entry limit. Zero is unlimited. Hides staging entries, preserves dotfiles,
and closes the port on normal return or error. Exceeding the limit raises.

#### fs-open-roots

```scheme def
(def (fs-open-roots (config : FSConfig))
  => (List fs-root))
```

Resolves FSConfig roots in service context. Rejects duplicate/empty names and
nondirectories; creates writable roots and requires existing read-only roots.
A false directory resolves through `server-share-path`.

#### fs-path

```scheme def
(def (fs-path (root : fs-root)
              (path : :string)
              write: (write? : :boolean := #f))
  => :string)
```

Resolves a relative path under a root. Rejects absolute paths, traversal, empty
components, reserved staging names, and existing parents that are not directories.
Other components are literal, also those that begin with `~`.
The `write:` flag rejects read-only roots and mutation of the root itself.
Absent parents leave a computed path, so stat/delete can report absence while
creation/open operations raise their normal missing-parent errors. These checks
are not a race-proof sandbox against concurrent local namespace changes.

#### fs-regular!

```scheme def
(def (fs-regular! (path : :string))
  => :void)
```

Requires a regular file without following a final symlink.

#### fs-upload-close

```scheme def
(def (fs-upload-close (self : fs-upload))
  => :void)
```

Idempotently closes the Writer and removes any remaining staging file. A committed
file has already moved to its destination and is preserved.

#### fs-upload-commit!

```scheme def
(def (fs-upload-commit! (self : fs-upload))
  => :void)
```

Rechecks parent/destination type, then atomically replaces or creates the target
with `rename-file`. Called only after successful reception and Writer close.
No explicit fsync or crash-durability promise is added.

#### new-fs-upload

```scheme def
(def (new-fs-upload (root : fs-root)
                    (path : :string))
  => DataReceiver)
```

Validates the destination and creates an exclusive, owner-only staging file on the
same filesystem. Returns DataReceiver. Its Writer is borrowed by the transfer.
