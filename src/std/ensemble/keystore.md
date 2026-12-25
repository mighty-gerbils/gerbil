# Encrypted Keystores

## Overview

Import `:std/ensemble/keystore` for the public interface and constructors.
The same API is available from `:std/ensemble/keystore/api`. Implementation
modules export only their public constructors, not secret-bearing objects.

Internally, memory and persistent stores subclass a shared `keystore` struct
and implement `KeystoreBackend` methods for snapshot I/O, locking, and resource
cleanup. The base struct caches its backend interface instance in `this`.
Neither the backend interface nor the concrete implementation types are
re-exported by the public API.

The current implementation stores Ed25519 private keys, identified by their
public-key DIDs. The identity snapshot holds up to 4096 keys. Named passphrases use separate authenticated records with no aggregate count or size limit imposed by the keystore.

Hardware-backed identities are planned for clients and servers. The follow-up
covers reopening a non-exportable key by DID, signing UCANs and authenticating
the same identity over TLS. The first hardware provider is an open decision.
See [Ensemble hardware key support, issue #1521](https://git.cons.io/mighty-gerbils/gerbil/issues/1521).

```scheme
(import :std/ensemble/keystore)
```

### Constructors

| Procedure | Arguments | Result |
| --- | --- | --- |
| `make-memory-keystore` | passphrase bytevector | New empty `Keystore` |
| `create-persistent-keystore` | directory path, passphrase bytevector | New empty `Keystore` |
| `open-persistent-keystore` | directory path, passphrase bytevector | Existing authenticated `Keystore` |

Passphrases are `u8vector`s. Encoding text or prompting without terminal echo
is the application's responsibility. Constructors borrow the supplied bytes:
they neither modify nor retain the passphrase. The caller should clear its
own passphrase buffer when it is no longer needed. Empty passphrases are
accepted, but provide no meaningful protection against offline guessing.

Creation requires an existing parent directory and fails if the keystore
path already exists. Opening never creates a missing store. Paths may be
absolute or relative, but must end in a directory name, not a trailing slash,
`.` or `..`. A failed creation can leave a partial directory; it is never
silently overwritten or reused.

### Persistence And Locking

The persistent implementation is pure Gerbil using `:std/io/file`,
`:std/os/file`, and `:std/os/flock`; it has no private filesystem FFI.

The keystore directory must be owned by the current user with mode `0700`.
It contains `keys` (the encrypted identity snapshot), individual `pass-<hex>`
credential records and `lock` (a stable advisory lock file), each owned by that user with mode `0600`. Regular files must have one
link. Unsafe file types, symlinks, ownership, or modes are rejected rather
than repaired. Parent directories must be trusted: path-replacement and
symlink races are outside the threat model.

Readers acquire a shared lock; insertion and generation acquire an exclusive
lock. Each operation reads its selected snapshot or credential record while locked,
so independent cooperating handles and processes do not overwrite stale
state. A per-instance mutex serializes operations using the same handle.
The stable lock file must not be replaced or removed while a store is open.

Writes use a newly created, mode-`0600` temporary in the same directory,
followed by file fsync, atomic rename, and directory fsync. Creation also
syncs the parent directory. No plaintext is written to temporary files.
If a sync fails after publication, the operation reports that the snapshot
was committed but durability failed; it does not claim rollback. Failed
saves may leave ciphertext temporary files.

These guarantees require local POSIX filesystem semantics, advisory locking,
and directory fsync. Network filesystems and fork-inherited store handles
are not supported. Filesystem errors propagate separately from authentication
and key-lookup errors.

### Cryptographic Format

Both backends retain encrypted snapshots. The memory backend has no disk
storage; the persistent backend uses the same snapshot encoding.

Each store has a random 32-byte salt. Profile 1 derives 64 bytes with scrypt
(`N=131072`, `r=8`, `p=1`, explicit 256 MiB maximum memory), using approximately
128 MiB of working memory per derivation. The first 32 bytes form an AES-256-CTR
key and the remaining 32 bytes form an HMAC-SHA256 key. Every new snapshot has
a fresh random 16-byte IV. The MAC covers the entire header and ciphertext
and is checked with OpenSSL's constant-time comparison before decryption.

Gerbil v0.19 reads and writes version 2 snapshots. All integers are unsigned
and stored in big-endian order.

| Offset | Field |
| --- | --- |
| 0 | Four-byte magic `GKS1` |
| 4 | Version byte, 2 |
| 5 | Crypto profile byte: 1 |
| 6 | 32-byte salt |
| 38 | 16-byte IV |
| 54 | Four-byte ciphertext length |
| 58 | Ciphertext |
| After ciphertext | 32-byte HMAC-SHA256 tag |

Plaintext begins with a four-byte seed count followed by 32-byte Ed25519 seeds.
Each subsequent entry contains two four-byte lengths, a UTF-8 name of the first
length, and passphrase bytes of the second length. Names and passphrases both
reside inside the authenticated ciphertext. Readers validate lengths,
version, profile, and duplicates; the maximum file size is 131166 bytes.
Wrong passphrases and authentication failures have the same generic error.

### Security Limits

The derived keys remain in memory while a store is open. Temporary plaintext
and retained keys are explicitly cleansed, but moving garbage collection,
swap, native allocations, and crash dumps prevent a guaranteed-erasure claim.
This is protection for stored keys, not against a compromised running process,
root, or hostile code with the same user identity.

Snapshot length reveals the aggregate size of the entries. Authentication does not prevent
deletion or replay of an older valid snapshot. Identity operations scan their snapshot. A named credential read or update touches
one record. Enumerating names for an export reads the selected stores one record at a time. Passphrase
rotation, deletion, rollback protection, and additional key types are not
part of this API.

#### Named passphrases

`store.put-passphrase!` stores or replaces the bytes under a nonempty name.
`store.get-passphrase` returns a caller-owned copy, or `#f` when absent.
With `#t` as its second argument, the lookup generates and commits 32 random bytes on the
first use of a name under the exclusive storage lock. Independent openers
therefore obtain the same credential. `list-keys` returns only identity DIDs.

The persistent store names each record using a keyed digest of its logical
name. The digest also binds the authenticated envelope to its slot. The
existing size bound applies per envelope. Adding servers consumes storage
without increasing the amount of data decrypted for one lookup. Back up the
whole keystore directory. On opening an older combined snapshot, the store
publishes each passphrase record under the exclusive lock before replacing
the identity snapshot. An interrupted migration can be retried.

#### Scaling note

A lookup by passphrase name computes the keyed digest and reads one record.
The agent keeps its prefix-to-keystore routing table in memory. Opening a
current-format store authenticates the identity snapshot without scanning
the passphrase records. Listing names for a group export does visit records,
and private-key lookup still scans the identity snapshot.

Defer a separate in-memory name index or an authenticated archive footer
until measurements on large keystores show a problem. Measure startup,
lookup of a known name, and group export separately. If enumeration becomes
expensive, compare a lazily built index with the scan and account for writes
from another process sharing the store.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Keystore`](#keystore-interface) | Manage identities and named passphrases. |
| [`create-persistent-keystore`](#create-persistent-keystore) | Create a new on-disk store. |
| [`make-memory-keystore`](#make-memory-keystore) | Create an empty in-memory store. |
| [`open-persistent-keystore`](#open-persistent-keystore) | Open an existing store. |

## Reference

### Types and templates

#### Keystore Interface

```scheme def
(interface (Keystore Closer)
  (get-private-key (did : :string)) => PrivKey

  (put-private-key! (priv : PrivKey)) => :string

  (generate-key!) => :string

  (list-keys) => (List :string)

  (get-passphrase (name : :string) (create? : :boolean := #f))
  => (Maybe :u8vector)
  (create-passphrase! (name : :string)) => (Maybe :u8vector)
  (list-passphrases) => List
  (put-passphrase! (name : :string) (passphrase : :u8vector))
  => :void)
```

`Keystore` extends `Closer`. Each method also has its generated procedure
form, such as `Keystore-get-private-key`, with the store as the first argument.

| Method | Arguments | Result |
| --- | --- | --- |
| `get-private-key` | DID string | Fresh `PrivKey` |
| `put-private-key!` | `PrivKey` | Canonical DID of the stored key |
| `generate-key!` | none | Canonical DID of a newly generated and stored key |
| `list-keys` | none | Sorted list of canonical DID strings |
| `get-passphrase` | Name and optional `create?` boolean | Fresh byte vector or false |
| `list-passphrases` | none | Sorted list of logical credential names |
| `put-passphrase!` | Name and passphrase bytes | Void |
| `close` | none | Void |

The canonical DID encoding is the Base64url form produced by
`:std/ensemble/ucan/did`. Lookup normalizes all DID encodings accepted by that
module, so aliases for the same public key resolve to the same entry.
Missing or invalid DIDs, unsupported key types, corrupt authenticated content,
and operations on closed stores raise `ContractViolation`.

Insertion does not retain the caller's `PrivKey` and inserting an existing key
is idempotent. Retrieval returns a new native key owned by the caller; it
remains usable after the store is closed. `generate-key!` uses the same insertion
logic as `put-private-key!`. A new insertion into a persistent store returns
only after the snapshot has been written and synced. Duplicate insertion
authenticates the current snapshot but does not rewrite it.

Close is idempotent. It clears the retained derivation material on a
best-effort basis and closes persistent file handles. Callers must explicitly
close their stores, normally from an `unwind-protect` cleanup.

### Implemented interfaces

Both constructors for persistent stores and the in-memory constructor return a `Keystore`. The backend manages locking and persistence.

### Procedures

#### create-persistent-keystore

```scheme def
(def (create-persistent-keystore (path : :string)
                                 (passphrase : :u8vector))
  => Keystore)
```

`(create-persistent-keystore directory passphrase)` requires an existing parent directory and a fresh destination.

#### make-memory-keystore

```scheme def
(def (make-memory-keystore (passphrase : :u8vector))
  => Keystore)
```

`make-memory-keystore` creates a store whose contents are confined to the process.

#### open-persistent-keystore

```scheme def
(def (open-persistent-keystore (path : :string)
                               (passphrase : :u8vector))
  => Keystore)
```

`(open-persistent-keystore directory passphrase)` authenticates an existing store and fails if it is missing.
