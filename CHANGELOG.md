# Gerbil Changelog

## Gerbil v0.19, Benko

December 26, 2026

See the [release notes](src/release-notes/v0.19.md) for highlights, examples and migration advice.

### Gerbil pull requests

These changes landed on `v0.19-staging`. Credits follow the author of each pull request
and the co-authors named in its commit. Pull requests merged into an integration branch
are listed separately below.

| PR | Description | Author | Co-authors |
| --- | --- | --- | --- |
| [#1393](https://github.com/mighty-gerbils/gerbil/pull/1393) | Start the v0.19 development line with the logging and runtime rework. | @vyzo | @fare |
| [#1431](https://git.cons.io/mighty-gerbils/gerbil/pulls/1431) | Reorganize the source tree and bring up `gxtest`. | @vyzo | @fare |
| [#1432](https://git.cons.io/mighty-gerbils/gerbil/pulls/1432) | Introduce the new `:std/format` library. | @vyzo | — |
| [#1433](https://git.cons.io/mighty-gerbils/gerbil/pulls/1433) | Improve abstract evaluation of lifted contract checks. | @vyzo | — |
| [#1434](https://git.cons.io/mighty-gerbils/gerbil/pulls/1434) | Implement formatted output through the generic serialization protocol. | @vyzo | — |
| [#1435](https://git.cons.io/mighty-gerbils/gerbil/pulls/1435) | Add the format reader and generic deserializer. | @vyzo | — |
| [#1440](https://git.cons.io/mighty-gerbils/gerbil/pulls/1440) | Add a binary representation for serialized Gerbil values. | @vyzo | — |
| [#1442](https://git.cons.io/mighty-gerbils/gerbil/pulls/1442) | Remove quadratic work from serialization. | @vyzo | — |
| [#1443](https://git.cons.io/mighty-gerbils/gerbil/pulls/1443) | Connect the new I/O interfaces to system devices. | @vyzo | — |
| [#1447](https://git.cons.io/mighty-gerbils/gerbil/pulls/1447) | Include `<string.h>` for socket address and option code that calls `memcpy`. | @HMarcien | — |
| [#1448](https://git.cons.io/mighty-gerbils/gerbil/pulls/1448) | Export `FD_CLOEXEC` for FreeBSD builds. | @HMarcien | — |
| [#1446](https://git.cons.io/mighty-gerbils/gerbil/pulls/1446) | Port the TLS library to the new I/O interfaces. | @vyzo | @fare |
| [#1451](https://git.cons.io/mighty-gerbils/gerbil/pulls/1451) | Port the HTTP client. | @vyzo | — |
| [#1455](https://git.cons.io/mighty-gerbils/gerbil/pulls/1455) | Correct URL parsing and add regression tests. | @HMarcien | — |
| [#1456](https://git.cons.io/mighty-gerbils/gerbil/pulls/1456) | Recognize fresh identifiers for optional and keyword lambdas during bootstrap. | @vyzo | — |
| [#1457](https://git.cons.io/mighty-gerbils/gerbil/pulls/1457) | Regenerate the bootstrap after the identifier fix. | @vyzo | — |
| [#1454](https://git.cons.io/mighty-gerbils/gerbil/pulls/1454) | Port the HTTP server. | @vyzo | — |
| [#1458](https://git.cons.io/mighty-gerbils/gerbil/pulls/1458) | Expand the libcrypto bindings for ciphers, digests, HMAC and key derivation. | @vyzo | — |
| [#1461](https://git.cons.io/mighty-gerbils/gerbil/pulls/1461) | Correct URI handling and add tests. | @HMarcien | — |
| [#1463](https://git.cons.io/mighty-gerbils/gerbil/pulls/1463) | Make the server log available to each HTTP request. | @vyzo | — |
| [#1464](https://git.cons.io/mighty-gerbils/gerbil/pulls/1464) | Allocate the URI conversion buffer directly. | @HMarcien | — |
| [#1465](https://git.cons.io/mighty-gerbils/gerbil/pulls/1465) | Correct the buffer name in the URI implementation. | @HMarcien | — |
| [#1468](https://git.cons.io/mighty-gerbils/gerbil/pulls/1468) | Add the database interface and port the SQLite driver. | @vyzo | — |
| [#1467](https://git.cons.io/mighty-gerbils/gerbil/pulls/1467) | Implement C4 linearization and its supporting procedures. | @fare | — |
| [#1470](https://git.cons.io/mighty-gerbils/gerbil/pulls/1470) | Fix core contracts, the object system and tables, and add the checkout’s `run.sh`. | @fare | — |
| [#1473](https://git.cons.io/mighty-gerbils/gerbil/pulls/1473) | Reimplement quasiquotation. | @fare | — |
| [#1459](https://git.cons.io/mighty-gerbils/gerbil/pulls/1459) | Introduce Gerbil Ensembles. | @vyzo | @fare |
| [#1469](https://git.cons.io/mighty-gerbils/gerbil/pulls/1469) | Implement JSON encoding and decoding. | @fare | @vyzo |
| [#1475](https://git.cons.io/mighty-gerbils/gerbil/pulls/1475) | Port more of the standard library, including Base58, CSV and Protobuf. | @fare | @vyzo, @jay |
| [#1480](https://git.cons.io/mighty-gerbils/gerbil/pulls/1480) | Add repository instructions for coding agents. | @vyzo | — |
| [#1477](https://git.cons.io/mighty-gerbils/gerbil/pulls/1477) | Register logging sources created after logger initialization. | @jay | — |
| [#1478](https://git.cons.io/mighty-gerbils/gerbil/pulls/1478) | Correct HTTP server startup and shutdown. | @jay | — |
| [#1481](https://git.cons.io/mighty-gerbils/gerbil/pulls/1481) | Port WebSockets. | @vyzo | — |
| [#1482](https://git.cons.io/mighty-gerbils/gerbil/pulls/1482) | Port UTF-16 and UTF-32 codecs. | @jay | — |
| [#1483](https://git.cons.io/mighty-gerbils/gerbil/pulls/1483) | Port the actor primitives and PostgreSQL driver. | @vyzo | — |
| [#1487](https://git.cons.io/mighty-gerbils/gerbil/pulls/1487) | Document the contribution policy for LLM-assisted work. | @vyzo | — |
| [#1484](https://git.cons.io/mighty-gerbils/gerbil/pulls/1484) | Port operating system signal handling. | @jay | — |
| [#1485](https://git.cons.io/mighty-gerbils/gerbil/pulls/1485) | Port the remaining `:std/os` modules. | @vyzo | — |
| [#1486](https://git.cons.io/mighty-gerbils/gerbil/pulls/1486) | Port `:std/instance`, remote evaluation, S3 and SMTP. | @vyzo | — |
| [#1488](https://git.cons.io/mighty-gerbils/gerbil/pulls/1488) | Port the `gxtags` source indexer. | @jay | — |
| [#1494](https://git.cons.io/mighty-gerbils/gerbil/pulls/1494) | Recheck dependency freshness during incremental builds. | @vyzo | — |
| [#1492](https://git.cons.io/mighty-gerbils/gerbil/pulls/1492) | Fix signal initialization, argument bounds and kqueue declarations. | @jay | — |
| [#1495](https://git.cons.io/mighty-gerbils/gerbil/pulls/1495) | Update the vendored Gambit tree and adapt Gerbil to it. Later superseded by the submodule. | @fare | — |
| [#1497](https://git.cons.io/mighty-gerbils/gerbil/pulls/1497) | Correct the Gambit submodule revision. | @jay | — |
| [#1496](https://git.cons.io/mighty-gerbils/gerbil/pulls/1496) | Add native support for nullable types. | @vyzo | — |
| [#1499](https://git.cons.io/mighty-gerbils/gerbil/pulls/1499) | Add HTTP/1.1 conformance tests and a server benchmark. | @jay | — |
| [#1498](https://git.cons.io/mighty-gerbils/gerbil/pulls/1498) | Restore release manifests. | @fare | — |
| [#1501](https://git.cons.io/mighty-gerbils/gerbil/pulls/1501) | Document repository-wide editing and build procedures. | @vyzo | — |
| [#1500](https://git.cons.io/mighty-gerbils/gerbil/pulls/1500) | Correct optimizer reasoning about disjoint types. | @vyzo | — |
| [#1503](https://git.cons.io/mighty-gerbils/gerbil/pulls/1503) | Validate HTTP request lines, headers and framing, and distinguish malformed requests from handler errors. | @jay | — |
| [#1506](https://git.cons.io/mighty-gerbils/gerbil/pulls/1506) | Fix variadic interface signatures and `interface-out` exports. | @vyzo | — |
| [#1505](https://git.cons.io/mighty-gerbils/gerbil/pulls/1505) | Add Pi MCP configuration and setup instructions. | @vyzo | — |
| [#1493](https://git.cons.io/mighty-gerbils/gerbil/pulls/1493) | Implement networking for Ensembles. | @vyzo | — |
| [#1510](https://git.cons.io/mighty-gerbils/gerbil/pulls/1510) | Select the Gambit fork’s `gerbil-patches` branch. | @vyzo | — |
| [#1509](https://git.cons.io/mighty-gerbils/gerbil/pulls/1509) | Add a Djot parser and renderer. | @jay | — |
| [#1511](https://git.cons.io/mighty-gerbils/gerbil/pulls/1511) | Update Gambit to inline explicit internal primitives in safe code. | @vyzo | — |
| [#1513](https://git.cons.io/mighty-gerbils/gerbil/pulls/1513) | Preserve `append-map` order and fix channel deadlines, package handling and library builds. | @jay | — |
| [#1517](https://git.cons.io/mighty-gerbils/gerbil/pulls/1517) | Pick up the upstream stack overflow recovery fix. | @vyzo | — |
| [#1518](https://git.cons.io/mighty-gerbils/gerbil/pulls/1518) | Update Gambit for direct POSIX process devices. | @vyzo | — |
| [#1515](https://git.cons.io/mighty-gerbils/gerbil/pulls/1515) | Add typed XML and HTML nodes and deprecate SXML. | @jay | @vyzo |
| [#1526](https://git.cons.io/mighty-gerbils/gerbil/pulls/1526) | Add a bounded shell-style glob matcher. | @fare | — |
| [#1532](https://git.cons.io/mighty-gerbils/gerbil/pulls/1532) | Extract `gxexec` and native process supervision from Ensemble. | @vyzo | — |
| [#1523](https://git.cons.io/mighty-gerbils/gerbil/pulls/1523) | Add lenient Base32 decoding. | @fare | — |
| [#1525](https://git.cons.io/mighty-gerbils/gerbil/pulls/1525) | Bring the option type from gerbil-utils into the standard library. | @fare | — |
| [#1531](https://git.cons.io/mighty-gerbils/gerbil/pulls/1531) | Let `gxtest` isolate modules and run them in parallel. | @vyzo | — |
| [#1534](https://git.cons.io/mighty-gerbils/gerbil/pulls/1534) | Fix CSV parsing and update the tests and reference. | @fare | — |
| [#1522](https://git.cons.io/mighty-gerbils/gerbil/pulls/1522) | Extend command-line option parsing and update the CLI modules. | @fare | @vyzo |
| [#1533](https://git.cons.io/mighty-gerbils/gerbil/pulls/1533) | Add `:std/shell` for pipelines and Gerbil port handlers. | @vyzo | — |
| [#1528](https://git.cons.io/mighty-gerbils/gerbil/pulls/1528) | Make multicall fallback opt-in and report the recognized command path. | @fare | — |
| [#1551](https://git.cons.io/mighty-gerbils/gerbil/pulls/1551) | Use Gambit’s setter for a script language’s readtable. | @vyzo | — |
| [#1530](https://git.cons.io/mighty-gerbils/gerbil/pulls/1530) | Compile Gerbil source modules in parallel in `:std/make`. | @vyzo | — |
| [#1572](https://git.cons.io/mighty-gerbils/gerbil/pulls/1572) | Match the configured Gambit revision to the readtable update. | @fare | — |
| [#1571](https://git.cons.io/mighty-gerbils/gerbil/pulls/1571) | Retry interrupted wakeups and child error writes in `gxexec`. | @fare | — |
| [#1552](https://git.cons.io/mighty-gerbils/gerbil/pulls/1552) | Extend primality testing and correct edge cases. | @fare | — |
| [#1507](https://git.cons.io/mighty-gerbils/gerbil/pulls/1507) | Introduce Typed Gerbil, parametric types, dotted access, contract verification and type-directed optimization. | @vyzo | @drewc |
| [#1601](https://git.cons.io/mighty-gerbils/gerbil/pulls/1601) | Preserve evidence about fresh lists across multiple-value expressions. | @vyzo | — |
| [#1502](https://git.cons.io/mighty-gerbils/gerbil/pulls/1502) | Add Ensemble Hosts, services, deployment and administration. | @vyzo | — |
| [#1594](https://git.cons.io/mighty-gerbils/gerbil/pulls/1594) | Fix `take-while`, `unique` and multi-argument `atom-swap!`. | @drewc | — |
| [#1595](https://git.cons.io/mighty-gerbils/gerbil/pulls/1595) | Require byte ports for `read-u8vector` and `write-u8vector`. | @drewc | — |
| [#1593](https://git.cons.io/mighty-gerbils/gerbil/pulls/1593) | Update the reference for format directives, JSON and relocated utility modules. | @drewc | — |
| [#1592](https://git.cons.io/mighty-gerbils/gerbil/pulls/1592) | Add the JavaScript target to the runtime, expander and compiler. | @drewc | @vyzo |
| [#1596](https://git.cons.io/mighty-gerbils/gerbil/pulls/1596) | Add the JavaScript build, npm packages, browser REPL and standard library support. | @drewc | — |
| [#1597](https://git.cons.io/mighty-gerbils/gerbil/pulls/1597) | Add monads and parser combinators. | @drewc | — |
| [#1598](https://git.cons.io/mighty-gerbils/gerbil/pulls/1598) | Introduce a shared markup model and a Markdown parser. | @drewc | — |
| [#1599](https://git.cons.io/mighty-gerbils/gerbil/pulls/1599) | Add `#lang :javascript` and an ECMAScript 2026 parser. | @drewc | — |
| [#1604](https://git.cons.io/mighty-gerbils/gerbil/pulls/1604) | Document `unique`, `take-while` and `take-until`. | @drewc | — |
| [#1606](https://git.cons.io/mighty-gerbils/gerbil/pulls/1606) | Support typed definitions at nested prompts. | @drewc | — |
| [#1605](https://git.cons.io/mighty-gerbils/gerbil/pulls/1605) | Parse Texinfo and document the Gambit primitives exported by Gerbil. | @drewc | — |
| [#1607](https://git.cons.io/mighty-gerbils/gerbil/pulls/1607) | Keep linker diagnostics out of the Ensemble server readiness pipe. | @drewc | — |
| [#1609](https://git.cons.io/mighty-gerbils/gerbil/pulls/1609) | Declare the string result of both `create-temporary-directory` arities. | @vyzo | — |
| [#1616](https://git.cons.io/mighty-gerbils/gerbil/pulls/1616) | Restore `C-initialize` and preserve the order of C fragments. | @drewc | — |
| [#1614](https://git.cons.io/mighty-gerbils/gerbil/pulls/1614) | Compile embedded JavaScript in `:std/js` without `eval`. | @drewc | — |
| [#1615](https://git.cons.io/mighty-gerbils/gerbil/pulls/1615) | Run scrypt jobs on a native worker pool. | @drewc | — |
| [#1611](https://git.cons.io/mighty-gerbils/gerbil/pulls/1611) | Correct thread priority signatures and remove unbound exports. | @vyzo | — |
| [#1612](https://git.cons.io/mighty-gerbils/gerbil/pulls/1612) | Remove the obsolete R7RS interactive initializer. | @vyzo | — |
| [#1618](https://git.cons.io/mighty-gerbils/gerbil/pulls/1618) | Use structural list contracts and declare multiple-value results. | @vyzo | — |
| [#1617](https://git.cons.io/mighty-gerbils/gerbil/pulls/1617) | Test cleanup of descriptors and input buffers when an scrypt job fails. | @drewc | — |
| [#1619](https://git.cons.io/mighty-gerbils/gerbil/pulls/1619) | Guard Linux-specific cgroup setup in the process library. | @vyzo | — |
| [#1620](https://git.cons.io/mighty-gerbils/gerbil/pulls/1620) | Type native integer reads from byte vectors on the JavaScript target. | @drewc | — |
| [#1600](https://git.cons.io/mighty-gerbils/gerbil/pulls/1600) | Rebuild the documentation site in Gerbil with a browser REPL, new guides, tutorials and reference pages. | @drewc | @vyzo |
| [#1613](https://git.cons.io/mighty-gerbils/gerbil/pulls/1613) | Port the thread diagnostics and retire the v0.19 work-in-progress tree. | @vyzo | — |
| [#1624](https://git.cons.io/mighty-gerbils/gerbil/pulls/1624) | Preserve the launcher’s CPU affinity when starting Gambit. | @vyzo | — |
| [#1621](https://git.cons.io/mighty-gerbils/gerbil/pulls/1621) | Return HTTP 414 or 431 for oversized requests and preserve URLs inside query strings. | @drewc | — |
| [#1622](https://git.cons.io/mighty-gerbils/gerbil/pulls/1622) | Add HTTP idle timeouts, an access log and configurable parsing leniencies. | @drewc | — |
| [#1623](https://git.cons.io/mighty-gerbils/gerbil/pulls/1623) | Support per-context TLS server names and certificate chains. | @drewc | — |
| [#1625](https://git.cons.io/mighty-gerbils/gerbil/pulls/1625) | Check standard library reference signatures against the source and fill gaps. | @drewc | — |
| [#1626](https://git.cons.io/mighty-gerbils/gerbil/pulls/1626) | Add an HTTP reverse proxy and response relay. | @drewc | — |
| [#1627](https://git.cons.io/mighty-gerbils/gerbil/pulls/1627) | Correct foreign contracts, copy bounds and resource handling. | @drewc | — |
| [#1630](https://git.cons.io/mighty-gerbils/gerbil/pulls/1630) | Add the non-backtracking `rx` engine and use it in standard library parsers. | @drewc | — |
| [#1632](https://git.cons.io/mighty-gerbils/gerbil/pulls/1632) | Support explicit SHAKE output lengths. | @drewc | — |
| [#1634](https://git.cons.io/mighty-gerbils/gerbil/pulls/1634) | Check digest availability by initializing the digest. | @drewc | — |
| [#1636](https://git.cons.io/mighty-gerbils/gerbil/pulls/1636) | Open the Ensemble client profile book read-only. | @drewc | — |
| [#1637](https://git.cons.io/mighty-gerbils/gerbil/pulls/1637) | Fix Markdown footnotes, HTML block detection and task lists. | @drewc | — |
| [#1548](https://git.cons.io/mighty-gerbils/gerbil/pulls/1548) | Fix Darwin socket, process and byte-order handling and add macOS CI. Applied in [`5fc907d51`](https://git.cons.io/mighty-gerbils/gerbil/commit/5fc907d5173d88b9430f730e35e9f2746369a938). | @guangtao | — |
| [#1638](https://git.cons.io/mighty-gerbils/gerbil/pulls/1638) | Add string and line diffs and unified patches. | @drewc | — |
| [#1639](https://git.cons.io/mighty-gerbils/gerbil/pulls/1639) | Report the file and SQLite diagnostic when opening a database fails. | @drewc | — |
| [#1640](https://git.cons.io/mighty-gerbils/gerbil/pulls/1640) | Return status 1 for an unknown multicall command. | @drewc | — |
| [#1642](https://git.cons.io/mighty-gerbils/gerbil/pulls/1642) | Check extension method signatures and correct reference entries. | @drewc | — |
| [#1643](https://git.cons.io/mighty-gerbils/gerbil/pulls/1643) | Size floating-point formatting buffers and reject oversized fields. | @drewc | — |
| [#1628](https://git.cons.io/mighty-gerbils/gerbil/pulls/1628) | Add file-backed shared memory and atomic operations. | @drewc | — |
| [#1631](https://git.cons.io/mighty-gerbils/gerbil/pulls/1631) | Add libinjection detection and generated tables for the HTTP firewall. | @drewc | — |
| [#1633](https://git.cons.io/mighty-gerbils/gerbil/pulls/1633) | Implement a SecLang web application firewall. | @drewc | — |
| [#1635](https://git.cons.io/mighty-gerbils/gerbil/pulls/1635) | Add an opt-in firewall handler and preserve the original HTTP request target. | @drewc | — |
| [#1646](https://git.cons.io/mighty-gerbils/gerbil/pulls/1646) | Pick up the Gambit heap pointer fix for foreign calls that can trigger collection. | @vyzo | — |
| [#1651](https://git.cons.io/mighty-gerbils/gerbil/pulls/1651) | Document the default XOF output length and digest availability. | @drewc | — |
| [#1652](https://git.cons.io/mighty-gerbils/gerbil/pulls/1652) | Normalize single-member unions in documented signatures. | @drewc | — |
| [#1654](https://git.cons.io/mighty-gerbils/gerbil/pulls/1654) | Make the firewall examples self-contained. | @drewc | — |
| [#1655](https://git.cons.io/mighty-gerbils/gerbil/pulls/1655) | Return void from public hash table mutators and `hash-for-each`. | @drewc | — |
| [#1656](https://git.cons.io/mighty-gerbils/gerbil/pulls/1656) | Resolve TAL’s default output port when rendering. | @drewc | — |
| [#1647](https://git.cons.io/mighty-gerbils/gerbil/pulls/1647) | Avoid passing user compiler options and the inlining override to synthetic type sections. | @guangtao | — |
| [#1649](https://git.cons.io/mighty-gerbils/gerbil/pulls/1649) | Prioritize critical dependencies and share worker slots with native build jobs. | @guangtao | — |
| [#1658](https://git.cons.io/mighty-gerbils/gerbil/pulls/1658) | Update Gambit for decimal conversion on x86-64. | @vyzo | — |
| [#1708](https://git.cons.io/mighty-gerbils/gerbil/pulls/1708) | Enable split C entry points on supported x86-64 Linux builds. | @vyzo | — |
| [#1657](https://git.cons.io/mighty-gerbils/gerbil/pulls/1657) | Reduce HTTP worker memory use, speed up JSON, Markdown and regular expression captures, and move pregexp out of tree. | @vyzo | — |
| [#1709](https://git.cons.io/mighty-gerbils/gerbil/pulls/1709) | Fix bootstrapping from an older Gambit header with split C entries. | @vyzo | — |
| [#1716](https://git.cons.io/mighty-gerbils/gerbil/pulls/1716) | Make bootstrap generation reproducible. | @vyzo | — |
| [#1697](https://git.cons.io/mighty-gerbils/gerbil/pulls/1697) | Show how to run a project entry point directly from source. | @drewc | — |
| [#1707](https://git.cons.io/mighty-gerbils/gerbil/pulls/1707) | Document the Scheme forms of compiler commands. | @drewc | — |
| [#1705](https://git.cons.io/mighty-gerbils/gerbil/pulls/1705) | Improve configuration diagnostics for source trees missing Git metadata or Gambit. | @drewc | — |
| [#1704](https://git.cons.io/mighty-gerbils/gerbil/pulls/1704) | Print complete progress lines during parallel builds. | @drewc | — |
| [#1682](https://git.cons.io/mighty-gerbils/gerbil/pulls/1682) | Accept an empty `(import)` in the interpreter. | @drewc | — |
| [#1664](https://git.cons.io/mighty-gerbils/gerbil/pulls/1664) | Define the OpenSSL key release helper only once across crypto and TLS. | @drewc | — |
| [#1661](https://git.cons.io/mighty-gerbils/gerbil/pulls/1661) | Report a missing TLS context as an error. | @drewc | — |
| [#1694](https://git.cons.io/mighty-gerbils/gerbil/pulls/1694) | Accept empty input in `encrypt-update!` and `decrypt-update!`. | @drewc | — |
| [#1691](https://git.cons.io/mighty-gerbils/gerbil/pulls/1691) | Report option value parser failures as usage errors. | @drewc | — |
| [#1669](https://git.cons.io/mighty-gerbils/gerbil/pulls/1669) | Read across HTTP chunk boundaries when a caller requests more data. | @drewc | — |
| [#1671](https://git.cons.io/mighty-gerbils/gerbil/pulls/1671) | Represent HTTP firewall handler IDs in hexadecimal for JavaScript. | @drewc | — |
| [#1680](https://git.cons.io/mighty-gerbils/gerbil/pulls/1680) | Handle Windows paths with more than 8,192 segments in the firewall. | @drewc | — |
| [#1641](https://git.cons.io/mighty-gerbils/gerbil/pulls/1641) | Perform TLS handshakes in connection threads so the listener can keep accepting. | @drewc | — |
| [#1629](https://git.cons.io/mighty-gerbils/gerbil/pulls/1629) | Add HTTP rate limiting and bans with optional shared state across workers. | @drewc | — |
| [#1717](https://git.cons.io/mighty-gerbils/gerbil/pulls/1717) | Preserve per-module C compiler options in whole-program builds. | @vyzo | — |
| [#1718](https://git.cons.io/mighty-gerbils/gerbil/pulls/1718) | Preserve tail calls through split and grouped C entry wrappers. | @vyzo | — |
| [#1700](https://git.cons.io/mighty-gerbils/gerbil/pulls/1700) | Handle a TLS client disconnect during a proxied response quietly. | @drewc | — |
| [#1672](https://git.cons.io/mighty-gerbils/gerbil/pulls/1672) | Restrict package names to the package root. | @drewc | — |
| [#1677](https://git.cons.io/mighty-gerbils/gerbil/pulls/1677) | Identify the dependency whose manifest is missing. | @drewc | — |
| [#1695](https://git.cons.io/mighty-gerbils/gerbil/pulls/1695) | Run non-executable package build scripts through `gxi`. | @drewc | — |
| [#1713](https://git.cons.io/mighty-gerbils/gerbil/pulls/1713) | Build packages outside Git checkouts. | @drewc | — |
| [#1676](https://git.cons.io/mighty-gerbils/gerbil/pulls/1676) | Link with the C compiler selected when configuring Gambit. | @drewc | — |
| [#1674](https://git.cons.io/mighty-gerbils/gerbil/pulls/1674) | Honor configured linker flags when building executables. | @drewc | — |
| [#1715](https://git.cons.io/mighty-gerbils/gerbil/pulls/1715) | Keep intermediate files out of the executable output directory. | @drewc | — |
| [#1645](https://git.cons.io/mighty-gerbils/gerbil/pulls/1645) | Wait for nonblocking socket connections to finish after interrupted waits. | @guangtao | — |
| [#1648](https://git.cons.io/mighty-gerbils/gerbil/pulls/1648) | Reduce GCC memory use when compiling generated C by disabling macro expansion tracking where supported. | @guangtao | — |
| [#1670](https://git.cons.io/mighty-gerbils/gerbil/pulls/1670) | Show reference documentation in the REPL with `,h` and `(help id)`. | @drewc | — |
| [#1706](https://git.cons.io/mighty-gerbils/gerbil/pulls/1706) | Match quoted data inside quasiquoted patterns. | @drewc | — |
| [#1701](https://git.cons.io/mighty-gerbils/gerbil/pulls/1701) | Compile nested modules whose names are marked identifiers. | @drewc | — |
| [#1703](https://git.cons.io/mighty-gerbils/gerbil/pulls/1703) | Resolve extensionless string imports using the library path rules. | @drewc | — |
| [#1696](https://git.cons.io/mighty-gerbils/gerbil/pulls/1696) | Support rest arguments in interpreted `let-values` bindings. | @drewc | — |
| [#1663](https://git.cons.io/mighty-gerbils/gerbil/pulls/1663) | Bring Gambit’s Scheme infix syntax to Gerbil with an explicit import of `:std/six`. | @drewc | — |
| [#1667](https://git.cons.io/mighty-gerbils/gerbil/pulls/1667) | Infer constructor signatures from initializer methods and check calls against them. | @drewc | @vyzo |
| [#1725](https://git.cons.io/mighty-gerbils/gerbil/pulls/1725) | Allow packages to add modules under `:std` and protect distribution modules at link time. | @vyzo | @guangtao, @drewc |
| [#1726](https://git.cons.io/mighty-gerbils/gerbil/pulls/1726) | Parse long Markdown texts in linear time. | @drewc | @vyzo |
| [#1673](https://git.cons.io/mighty-gerbils/gerbil/pulls/1673) | Preserve regular files when updating version symlinks during installation. | @drewc | @vyzo |
| [#1687](https://git.cons.io/mighty-gerbils/gerbil/pulls/1687) | Accept the BSD forms of IPv4 addresses with `inet-aton`. | @drewc | @vyzo |
| [#1688](https://git.cons.io/mighty-gerbils/gerbil/pulls/1688) | Limit log retention by age and tolerate externally removed log files. | @drewc | @vyzo |
| [#1730](https://git.cons.io/mighty-gerbils/gerbil/pulls/1730) | Narrow the I/O dependencies of the I/O and markup libraries. | @drewc | — |
| [#1720](https://git.cons.io/mighty-gerbils/gerbil/pulls/1720) | Resolve interface extensions by binding and expose table operations as dotted calls on `Table` instances. | @vyzo | — |
| [#1738](https://git.cons.io/mighty-gerbils/gerbil/pulls/1738) | Update Gambit to preserve the effects of inline host expressions whose results are discarded. | @vyzo | — |
| [#1734](https://git.cons.io/mighty-gerbils/gerbil/pulls/1734) | Pass keyword literals as values to extensions without keyword parameters. | @drewc | @vyzo |
| [#1733](https://git.cons.io/mighty-gerbils/gerbil/pulls/1733) | Keep macro phases out of JavaScript runtime modules. | @drewc | — |
| [#1731](https://git.cons.io/mighty-gerbils/gerbil/pulls/1731) | Check required slots in custom constructors and add scoped warning pragmas. | @vyzo | @drewc |
| [#1728](https://git.cons.io/mighty-gerbils/gerbil/pulls/1728) | Document how `:init!` determines the constructor signature. | @drewc | — |
| [#1739](https://git.cons.io/mighty-gerbils/gerbil/pulls/1739) | Fix the macOS build and produce self-contained source tarballs that build without Git. | @drewc | — |
| [#1678](https://git.cons.io/mighty-gerbils/gerbil/pulls/1678) | Honor caller-supplied HTTP headers in place of client defaults. | @drewc | @vyzo |
| [#1679](https://git.cons.io/mighty-gerbils/gerbil/pulls/1679) | Strip credentials and cookies on cross-origin HTTP redirects. | @drewc | @vyzo |
| [#1662](https://git.cons.io/mighty-gerbils/gerbil/pulls/1662) | Read and write Gambit records through the serialization and format libraries. | @drewc | @vyzo |
| [#1666](https://git.cons.io/mighty-gerbils/gerbil/pulls/1666) | Verify the PostgreSQL server certificate by default when using TLS and accept a custom client context. | @drewc | — |
| [#1737](https://git.cons.io/mighty-gerbils/gerbil/pulls/1737) | Add a navigation drawer for the documentation site on narrow screens. | @drewc | @vyzo |
| [#1702](https://git.cons.io/mighty-gerbils/gerbil/pulls/1702) | Honor `gxpkg build -d` and `-r` and build packages in dependency order. | @drewc | @vyzo |
| [#1714](https://git.cons.io/mighty-gerbils/gerbil/pulls/1714) | Record module linker options for executables built by `:std/make`. | @drewc | — |
| [#1689](https://git.cons.io/mighty-gerbils/gerbil/pulls/1689) | Add CRC-32 and raw DEFLATE streams to the zlib library. | @drewc | — |
| [#1685](https://git.cons.io/mighty-gerbils/gerbil/pulls/1685) | Allow an HTTP server to select a TLS context for each handshake. | @drewc | @vyzo |
| [#1742](https://git.cons.io/mighty-gerbils/gerbil/pulls/1742) | Check Gerbil version ranges in package manifests and support opt-in community directory searches. | @vyzo | — |
| [#1743](https://git.cons.io/mighty-gerbils/gerbil/pulls/1743) | NUL-terminate the UTF-8 input to `strptime`. | @vyzo | @fare |
| [#1744](https://git.cons.io/mighty-gerbils/gerbil/pulls/1744) | Skip hygienic names when indexing wildcard exports with `gxtags`. | @vyzo | — |
| [#1653](https://git.cons.io/mighty-gerbils/gerbil/pulls/1653) | Check standard library reference examples in the REPL. | @drewc | — |
| [#1659](https://git.cons.io/mighty-gerbils/gerbil/pulls/1659) | Extend REPL example checks to the runtime and guide. | @drewc | — |
| [#1683](https://git.cons.io/mighty-gerbils/gerbil/pulls/1683) | Link documented definitions to their source lines. | @drewc | @vyzo |
| [#1745](https://git.cons.io/mighty-gerbils/gerbil/pulls/1745) | Add Homebrew formulae with bottle support and a MacPorts port. | @drewc | @vyzo |
| [#1675](https://git.cons.io/mighty-gerbils/gerbil/pulls/1675) | Add `-no-fast-call` and a build-wide opt-out for reloading compiled callers during development. | @drewc | @vyzo |
| [#1747](https://git.cons.io/mighty-gerbils/gerbil/pulls/1747) | Reuse indexed write checks and prove loop bounds for equality exits. | @vyzo | @guangtao |
| [#1746](https://git.cons.io/mighty-gerbils/gerbil/pulls/1746) | Lower numeric predicates and unary flonum operations when their argument types are known. | @vyzo | @guangtao |
| [#1684](https://git.cons.io/mighty-gerbils/gerbil/pulls/1684) | Use OpenSSL 3 APIs for HMAC, digest lookup and error reporting. | @drewc | — |
| [#1692](https://git.cons.io/mighty-gerbils/gerbil/pulls/1692) | Support AES-GCM authentication tags and additional authenticated data. | @drewc | @vyzo |
| [#1681](https://git.cons.io/mighty-gerbils/gerbil/pulls/1681) | Read S3 credentials and regions from AWS profiles. | @drewc | @vyzo |
| [#1735](https://git.cons.io/mighty-gerbils/gerbil/pulls/1735) | Add lookaround, finite backreferences and repetition counts up to 10,000 to `:std/text/rx`. | @drewc | @vyzo |
| [#1736](https://git.cons.io/mighty-gerbils/gerbil/pulls/1736) | Offer bounded backtracking for general backreferences in `:std/text/rx`. | @drewc | @vyzo |
| [#1665](https://git.cons.io/mighty-gerbils/gerbil/pulls/1665) | Support SMTP authentication and implicit TLS. | @drewc | @vyzo |
| [#1693](https://git.cons.io/mighty-gerbils/gerbil/pulls/1693) | Issue TLS certificates on demand for development and internal services. | @drewc | @vyzo |
| [#1740](https://git.cons.io/mighty-gerbils/gerbil/pulls/1740) | Build and test Linux images and native packages for seven distributions with Podman or Docker. | @drewc | @vyzo |
| [#1751](https://git.cons.io/mighty-gerbils/gerbil/pulls/1751) | Update CLI and logger error tests and give the proxy and rate-limit tests separate ports. | @vyzo | — |
| [#1748](https://git.cons.io/mighty-gerbils/gerbil/pulls/1748) | Regenerate the portable bootstrap and verify that the compiler reproduces it byte for byte. | @vyzo | — |
| [#1723](https://git.cons.io/mighty-gerbils/gerbil/pulls/1723) | Publish the Benko release notes, v0.18 porting guide and changelog. | @vyzo | @drewc |

### Gerbil integration branches

The first two changes landed on `v0.19-std`. The others landed on `v0.19-typed-gerbil` before it was squashed into staging.

| PR | Description | Author | Co-authors |
| --- | --- | --- | --- |
| [#1476](https://git.cons.io/mighty-gerbils/gerbil/pulls/1476) | Terminate chunked HTTP responses with the complete final delimiter. | @jay | — |
| [#1479](https://git.cons.io/mighty-gerbils/gerbil/pulls/1479) | Standardize destructive and copying queue iterators and add red-black tree key and value iterators. | @vyzo | — |
| [#1578](https://git.cons.io/mighty-gerbils/gerbil/pulls/1578) | Fix serialization of long lists. | @drewc | — |
| [#1580](https://git.cons.io/mighty-gerbils/gerbil/pulls/1580) | Allow calls through variables assigned a procedure after initialization. | @drewc | — |
| [#1581](https://git.cons.io/mighty-gerbils/gerbil/pulls/1581) | Let mutually dependent result types converge during inference. | @drewc | — |
| [#1582](https://git.cons.io/mighty-gerbils/gerbil/pulls/1582) | Add interpolated and tagged string templates. | @drewc | — |
| [#1586](https://git.cons.io/mighty-gerbils/gerbil/pulls/1586) | Use Gambit’s byte type in FFI declarations for musl compatibility. | @drewc | — |
| [#1588](https://git.cons.io/mighty-gerbils/gerbil/pulls/1588) | Lower keyword calls directly when the expander identifies a suitable entry. | @drewc | — |
| [#1590](https://git.cons.io/mighty-gerbils/gerbil/pulls/1590) | Return the total byte count from generated Protobuf message writers. | @drewc | — |

### Direct commits to Gerbil

| Commit | Description | Author |
| --- | --- | --- |
| [`a717fe273`](https://git.cons.io/mighty-gerbils/gerbil/commit/a717fe2739d89fd186b8297684e4a00f741bd6fd) | Start v0.19 development. | @vyzo |
| [`49505cb17`](https://git.cons.io/mighty-gerbils/gerbil/commit/49505cb17328a64dcf49ae683096e407b897804a) | Regenerate the bootstrap compiler. | @fare |
| [`ccc0caaf6`](https://git.cons.io/mighty-gerbils/gerbil/commit/ccc0caaf68bd9b9e1d0e94708e4ae119a173b632) | Remove duplicate entries in the build specification. | @fare |
| [`4a4d1a305`](https://git.cons.io/mighty-gerbils/gerbil/commit/4a4d1a3059824adf6319105bde496bef00d09834) | Restore a missing module to the standard library build. | @fare |
| [`d8afcf5df`](https://git.cons.io/mighty-gerbils/gerbil/commit/d8afcf5dff552e748385aeb8e84e4b8c73d9f933) | Update the build script and Git exclusions. | @fare |
| [`b2d2e8ab8`](https://git.cons.io/mighty-gerbils/gerbil/commit/b2d2e8ab8cebca28bce083096373aa223073bea5) | Use Gambit’s `(##greatest-fixnum)` in place of `##max-fixnum`. | @fare |
| [`0a7dea15e`](https://git.cons.io/mighty-gerbils/gerbil/commit/0a7dea15e7f65d57362f01ea9671b607bf1d9abd) | Preserve opacity through class inheritance. | @fare |
| [`819e665f5`](https://git.cons.io/mighty-gerbils/gerbil/commit/819e665f5f4be77e6de056b4d6d2f5101f50291c) | Refresh the bootstrap sources. | @fare |
| [`2b4d4c83a`](https://git.cons.io/mighty-gerbils/gerbil/commit/2b4d4c83a0d708c05c476bc374b3c81ea5105598) | Remove the vendored Gambit sources ahead of the switch to a submodule. | @fare |
| [`2817daa4f`](https://git.cons.io/mighty-gerbils/gerbil/commit/2817daa4fb531893efe13d9d78c8c5a67b4d21f6) | Pin the Gambit submodule to `dcd677c`. | @fare |
| [`2f48c6417`](https://git.cons.io/mighty-gerbils/gerbil/commit/2f48c64173857854a532f9b17c22b9a9667e347e) | Require peer verification in mutual TLS contexts. | @drewc |
| [`d43ac6c25`](https://git.cons.io/mighty-gerbils/gerbil/commit/d43ac6c25d39fa31d8693f32329cda922bddb3d7) | Index thread diagnostics and remove the obsolete archive exclusion from the documentation build. | @vyzo |
| [`a1ff569ac`](https://git.cons.io/mighty-gerbils/gerbil/commit/a1ff569acc928fbf55ffe46394b08ba6438cb800) | Record split entry measurements and isolate the effect of link layout. | @vyzo |

### Mighty Gerbils Gambit

Gerbil pins the [fork](https://git.cons.io/mighty-gerbils/gambit/src/commit/05c60954211d6cde021e82f5341b6b05a967a8d6/gambit-patches/README.md)
at [`05c609542`](https://git.cons.io/mighty-gerbils/gambit/commit/05c60954211d6cde021e82f5341b6b05a967a8d6). Each row records a change on `gerbil-patches`.
A merged PR appears once, at its integration commit. Upstream syncs identify the
Gambit revision they brought in.

| Commit | PR or origin | Description | Author | Co-authors |
| --- | --- | --- | --- | --- |
| [`0d67c5fbe`](https://git.cons.io/mighty-gerbils/gambit/commit/0d67c5fbee88d26c32addaed8aea8c154695941e) | Direct | Inline explicitly requested internal primitives regardless of safety declarations. | @vyzo | — |
| [`b3ff304f1`](https://git.cons.io/mighty-gerbils/gambit/commit/b3ff304f1bf49e58ead5f848dc81b3e0d4c75228) | Direct | Add POSIX process devices for native child launchers. | @vyzo | — |
| [`a7a9034cf`](https://git.cons.io/mighty-gerbils/gambit/commit/a7a9034cf0ad5e672058719ae551d8d893d26288) | Direct | Let languages install their own readtable setup procedure. | @vyzo | — |
| [`a5de6a72b`](https://git.cons.io/mighty-gerbils/gambit/commit/a5de6a72b98a37f53a53b6bcdbcb3ece59c7cf29) | Upstream sync | Merge Gambit through `f3cc78fb`. | @vyzo | — |
| [`c9249526e`](https://git.cons.io/mighty-gerbils/gambit/commit/c9249526ed9ee9b6db51e410b7ca791e1d85fd77) | Direct | Tail-call known local C hosts and simplify returns in multiple-host builds. | @vyzo | — |
| [`f8d6beaf4`](https://git.cons.io/mighty-gerbils/gambit/commit/f8d6beaf440b28ea5bc425cb3cdb89730ead72ac) | Direct | Reload the result register after calls to C procedures with no arguments. | @vyzo | — |
| [`c60bd4ed9`](https://git.cons.io/mighty-gerbils/gambit/commit/c60bd4ed9fdf767e3d3e9f1306b0ebd91cca378d) | Direct | Remove the configure warning recommending single-host compilation. | @vyzo | — |
| [`4eb2baacf`](https://git.cons.io/mighty-gerbils/gambit/commit/4eb2baacf0752be36825a2cbb2666d5fa463fcae) | Direct | Skip redundant host comparisons on indirect tail calls in multiple-host builds. | @vyzo | — |
| [`97e5e0bc3`](https://git.cons.io/mighty-gerbils/gambit/commit/97e5e0bc339ebde6371c6ccd3968ea92d0bfaac2) | Direct | Match primitive call patterns against optional and rest parameters. | @vyzo | — |
| [`c3e7bdb7b`](https://git.cons.io/mighty-gerbils/gambit/commit/c3e7bdb7b953e5212f82eb7b0a9ccf43ad415640) | Direct | Honor the default increment when calling `##vector-inc!` as a first-class procedure. | @vyzo | — |
| [`efd274afd`](https://git.cons.io/mighty-gerbils/gambit/commit/efd274afda668a41ebdcd82392e0be7ca4826551) | Direct | Use fixed entries for known primitives and explicit `##fast-call` globals. | @vyzo | — |
| [`39d71195c`](https://git.cons.io/mighty-gerbils/gambit/commit/39d71195c0c69622b5e6cf4fddd1b1687dd00286) | Upstream sync | Merge Gambit through `0963b4f0`. | @vyzo | — |
| [`2a77f2f4b`](https://git.cons.io/mighty-gerbils/gambit/commit/2a77f2f4ba57862dde1c85d7aa72ad69b42d8557) | Direct | Resolve fixed entries at module load time in both C host modes. | @vyzo | — |
| [`cabec280e`](https://git.cons.io/mighty-gerbils/gambit/commit/cabec280e12c6784349f599562b66f37d4af6274) | Upstream sync | Merge Gambit through `1f40206f`. | @vyzo | — |
| [`70f4f2a61`](https://git.cons.io/mighty-gerbils/gambit/commit/70f4f2a61cf0c2f2d3c10920fe96e2e459f0c635) | Direct | Adopt the upstream result register write for C procedures. | @vyzo | — |
| [`fcf51315a`](https://git.cons.io/mighty-gerbils/gambit/commit/fcf51315a2507c919f0a355fc82203af8cce024d) | Direct | Use Gambit’s jump switch for multiple-host tail calls. | @vyzo | — |
| [`5c31db7c7`](https://git.cons.io/mighty-gerbils/gambit/commit/5c31db7c784e5721eb6420d4ad207ed600e9d9b0) | Direct | Use the `INTRO` program counter for local and external fixed calls. | @vyzo | — |
| [`e79860974`](https://git.cons.io/mighty-gerbils/gambit/commit/e79860974bc48e29ae1df46511ef1b55d404fd0e) | Upstream sync | Merge Gambit through `5f62b8c8`. | @vyzo | — |
| [`bb6e40aed`](https://git.cons.io/mighty-gerbils/gambit/commit/bb6e40aedf76f545ffed6db31a21f322d5b786d6) | [#3](https://git.cons.io/mighty-gerbils/gambit/pulls/3) | Move Gerbil’s universal backend fixes and their regression tests into the fork. | @drewc | — |
| [`4f3b1963e`](https://git.cons.io/mighty-gerbils/gambit/commit/4f3b1963ef1b16639358e2f7a8b8280047bef480) | Direct | Use GCC’s `preserve_none` calling convention where supported on x86-64 and AArch64 Linux. | @vyzo | — |
| [`0bcf4f90f`](https://git.cons.io/mighty-gerbils/gambit/commit/0bcf4f90ff0b98da04bcc8057ed638bfa7df65ad) | Direct | Document the host calling convention and how to test it. | @vyzo | — |
| [`c36d71d23`](https://git.cons.io/mighty-gerbils/gambit/commit/c36d71d23f17e7a69607fa0bc18d51a83b507f78) | [#4](https://git.cons.io/mighty-gerbils/gambit/pulls/4) | Add the `#!missing-argument` immediate for optional and keyword arguments. | @drewc | — |
| [`672aeb764`](https://git.cons.io/mighty-gerbils/gambit/commit/672aeb764651fbb88e37e208020a4aeacc633f25) | [#5](https://git.cons.io/mighty-gerbils/gambit/pulls/5) | Use the target’s numeric bounds when converting flonums to exact integers. | @drewc | — |
| [`cc9c63590`](https://git.cons.io/mighty-gerbils/gambit/commit/cc9c635901a6c988ce9a3de19b6aead361a52ea6) | [#7](https://git.cons.io/mighty-gerbils/gambit/pulls/7) | Extend SIX with JavaScript object literals, spread syntax, arrow functions and optional chaining. | @drewc | — |
| [`d2090a6cc`](https://git.cons.io/mighty-gerbils/gambit/commit/d2090a6cc9344c5bae03b6871862b655676eab9f) | Direct | Allow 64-bit targets to dedicate the vector tag to structures. | @vyzo | — |
| [`5490de8ad`](https://git.cons.io/mighty-gerbils/gambit/commit/5490de8ad116de58d274d23453888be777773dd7) | Direct | Add optional x86-64 branch alignment when the assembler supports it. | @vyzo | — |
| [`c54de01e3`](https://git.cons.io/mighty-gerbils/gambit/commit/c54de01e361d890b92800c9aaa53fd4206f21008) | [#9](https://git.cons.io/mighty-gerbils/gambit/pulls/9) | Use a single backslash to escape to Scheme in SIX and a backquote to open a JavaScript template. | @drewc | — |
| [`d83fd690f`](https://git.cons.io/mighty-gerbils/gambit/commit/d83fd690fc43fe9818711a9000e925ef8e6ee59a) | Direct | Use GC hash table accessors in the checked-in bootstrap C sources. | @vyzo | — |
| [`a309fcc06`](https://git.cons.io/mighty-gerbils/gambit/commit/a309fcc06bb0dda84fce3663c4733e77ad884759) | [#11](https://git.cons.io/mighty-gerbils/gambit/pulls/11) | Update the fork documentation to link to the rewritten history. | @drewc | — |
| [`e566b3d70`](https://git.cons.io/mighty-gerbils/gambit/commit/e566b3d70b55d391903c7dee92f483ae11c7d961) | [#12](https://git.cons.io/mighty-gerbils/gambit/pulls/12) | Make `equal?` terminate on cyclic objects in JavaScript. | @drewc | — |
| [`a07997577`](https://git.cons.io/mighty-gerbils/gambit/commit/a07997577b66f59cce60fd6d2b57892c1dd748c6) | [#14](https://git.cons.io/mighty-gerbils/gambit/pulls/14) | Preserve CPU affinity in single-threaded VMs and their children. | @vyzo | — |
| [`0d3bc1d67`](https://git.cons.io/mighty-gerbils/gambit/commit/0d3bc1d6789daca413d35338274b4126c269f130) | [#15](https://git.cons.io/mighty-gerbils/gambit/pulls/15) | Synchronize the heap pointer across foreign calls that can trigger garbage collection. | @vyzo | — |
| [`eb48a8e61`](https://git.cons.io/mighty-gerbils/gambit/commit/eb48a8e6197bba1d0e641c99ef846b78785be06b) | [#16](https://git.cons.io/mighty-gerbils/gambit/pulls/16) | Restrict `-mpc64` to 32-bit x86. | @drewc | — |
| [`d9eda84cf`](https://git.cons.io/mighty-gerbils/gambit/commit/d9eda84cfd59992e01d000410ce0cec34274c28f) | [#17](https://git.cons.io/mighty-gerbils/gambit/pulls/17) | Add configurable split C entry points for multiple-host builds. | @vyzo | — |
| [`e46b88bbd`](https://git.cons.io/mighty-gerbils/gambit/commit/e46b88bbdf5a69d8e586447ac8d73b3d49fba0dd) | [#18](https://git.cons.io/mighty-gerbils/gambit/pulls/18) | Support clean builds with a previous release’s Gambit header. | @vyzo | — |
| [`7e8280b2c`](https://git.cons.io/mighty-gerbils/gambit/commit/7e8280b2cd5c7f4d07c024c5ed3a51c9b5114e12) | [#19](https://git.cons.io/mighty-gerbils/gambit/pulls/19) | Preserve tail calls through split and grouped C entry wrappers. | @vyzo | — |
| [`05c609542`](https://git.cons.io/mighty-gerbils/gambit/commit/05c60954211d6cde021e82f5341b6b05a967a8d6) | [#20](https://git.cons.io/mighty-gerbils/gambit/pulls/20) | Preserve the side effects of inline host expressions whose results are discarded on universal targets. | @drewc | @vyzo |

## Gerbil v0.18.1, NimzoLarsen

- Gerbil v0.18.1; December 5, 2023

**TL;DR** Gerbil v0.18.1 is a patch release,
that consolidates the foundations laid out by v0.18 and fixes minor bugs,
paving the way for Gerbil v1.0 in the near future.
Since this is a patch for the v0.18 **Nimzowitsch** release, we call it
NimzoLarsen after the most famous Chess opening popularized by
Nimzowitsch.

As notable new features:
- `:std/net/s3` is a S3 client (for remote data storage on e.g. AWS)
- `:std/net/smtp` is an SMTP client (for sending email), and
- `:std/db/postgresql` now supports SSL (notably enabling Gerbil on Heroku).

Also, the library `:std/getopt` was moved to `:std/cli/getopt`
(old name available as an alias), next to new CLI modules:
`:std/cli/multicall` (multicall programs),
`:std/cli/print-exit` (display Scheme results to CLI),
`:std/cli/shell` (escape strings for Unix shells).

A lot of standard library modules, many of them added just before v0.18,
were tested, documented, fixed, tweaked and/or extended with new functionality:
`:std/error`, `:std/debug/DBG` (great for "print-debugging"), `:std/io`,
`:std/misc/bytes`, `:std/misc/evector` (extensible vectors), `:std/misc/list`,
`:std/misc/number`, `:std/misc/ports`, `:std/misc/prime`, `:std/misc/process`,
`:std/misc/string`, `:std/misc/vector`, `:std/net/json-rpc`, `:std/os/error`,
`:std/parser/ll1` (LL(1) parser combinators, née `:std/text/basic-parsers`),
`:std/pregexp`, `:std/sugar`, `:std/text/char-set`.

The runtime exports a few more functions (`vector-ref-set!`, `fx>=0` and such),
and a few bugs were fixed (#1048, #1064).

Last but not least, upgrading the Gambit embedded in Gerbil (#1030) fixed
a long-standing issue with [`letrec*`](https://github.com/gambit/gambit/issues/659),
also affected Gerbil's `def` (that expands to it), causing evaluation to be
reordered in sometimes incorrect way wrt the order of expressions in the source.
Un-reordering of code evaluations may also surprisingly affect correct code:
e.g. unit-tests in Glow depended on a given evaluation order in the compiler,
and broke when the reordering of some evaluations didn't happen anymore.

## Gerbil v0.18, Nimzowitsch

- Gerbil v0.18; October 12, 2023
- Gerbil v0.18-rc1; October 6, 2023

**TL;DR** Gerbil v0.18 is a milestone release, which sets the
**foundation** for Gerbil v1.0 in the near future. We affectionately
call it the **Nimzowitsch** release, after the great Chess player who
formulated the basis of modern Chess theory.

There have been cataclysmic changes, as we have finally achieved full
self hosting bootstrap (the Bootstrap Singularity) and the entirety of
the language is written in itself. Gambit is now integrated as a git
submodule, with the only dependency being on `libgambit` and `gsc` as
the compiler backend.  `gsi` is only needed for the bootstrap
compilation, after that is out of the picture and we don't even
install it.

The build system has been reworked from the ground up. We start from
the precompiled bootstrap sources, which we compile with a build
script using `gsi`.  The bootstrap compiler then compiles the runtime,
the expander and the prelude, and after that we build the universal
`gerbil` binary to build the rest of the system.
All this is described in detail in
[The Gerbil Bootstrap](https://cons.io/reference/dev/bootstrap.html).

The executable compilation model has been also reworked from the
ground up.  Gone are the dynamic executable stubs, we don't need them
any more as you can just run any dynamically compiled executable
module with the `gerbil` binary. Instead all executables are proper
binaries which either link to `libgerbil` and `libgambit` (as shared
libraries by default, or baked into the binary if the system is
configured with `--disable-shared`) or compiled with full program
optimization, which is akin to the old static binary compilation
model. The nomenclature has also changed, as the dynamic -vs- static
distinction refers to the _linkage_ of the executable, in line with
the native system toolchain.

The runtime has been rewritten in pure Gerbil; gone are the `gx-gambc`
gambit "modules" that provided the core runtime functionality. This
has allowed us great freedom and some very important features. We have
completely reworked the exception hierarchy to be class based and we
define our own versions of `raise`, `with-exception-handler` and
`with-catch` and ensure that all exceptions have stack traces. We have
also lifted all restrictions with regards to embedding the expander in
binary executables.  The code is there in libgerbil, and you can just
load the expander environment on demand.

The tooling has been greatly improved, with emphasis on build
isolation so that each individual project has its own GERBIL_PATH
bundling dependencies and solving once and for all the dirty
`~/.gerbil` problem that plagued earlier version of Gerbil. The
tooling improvements don't stop there of course, see [Getting Started
with Gerbil Development](https://cons.io/guide/getting-started.html),
[The Gerbil Universal Binary and
Tools](https://cons.io/reference/dev/bach.html), and [The Gerbil Build
Tool](https://cons.io/reference/dev/build.html) for more details. The
package manager has also been greatly enhanced to support a
distributed directory model and semantic versioning for dependencies;
see [The Gerbil Package
Manager](https://cons.io/guide/package-manager.html) for more details.

Speaking of tooling, we now have a dedicated test running tool which
can run your tests in the command line and works similar to `go
test`. This has allowed us to greatly increase our development
velocity and bring an "always test" mentality to Gerbil
development. You no longer have to stand in your head to run your
tests, you just write them and run them with `gerbil test`.

Moving on to linguistic and standard library changes, there is a
monumental shift with the introduction of _interfaces_, which are akin
to type-classes and similar to Go's interfaces. In short, interfaces
allow us to create facades to complex functionality and complete our
object orientation story. See
[Interfaces](https://cons.io/guide/intro.html#interfaces) in the guide
and [Interfaces](https://cons.io/reference/std/interface.html) in the
reference documentation.

Introducing interfaces allowed us to bring on the [Standard IO
Interfaces](https://cons.io/reference/std/stdio.html) and completely
redefine the way we do IO in Gerbil. This allowed us to rewrite almost
everything that touches IO in the standard library, with cleaner and
more performant code.

Moving on from IO, the Actor package in the standard library has been
rewritten from scratch and brings a simpler and more powerful low
level protocol and very important new functionality for managing actor
ensembles. See [Actors](https://cons.io/guide/intro.html#actors) in
the guide, the all new [Working with Actor
Ensembles](https://cons.io/tutorials/ensemble.html) tutorial, and the
[:std/actor](https://cons.io/reference/std/actor.html)  package in the
reference documentation.

Another very important change, also enabled by interfaces, is the full
on embrace of openssl3 in the standard library; see [TLS/SSL
Sockets](https://cons.io/reference/std/net/ssl.html) in the reference
documentation. Everything that uses the [socket
interfaces](https://cons.io/reference/std/stdio.html#sockets) can also
transparently use SSL, with the added ability to upgrade existing
sockets after negotiation.

Following that, the
[httpd](https://cons.io/reference/std/net/httpd.html) can natively
serve requests over SSL without needing a front end proxy like
`nginx`.

Naturally, the [request
library](https://cons.io/reference/std/net/request.html) has been
rewriten internally to utilize interfaces, and so has the
[protobuf](https://cons.io/reference/std/protobuf.html) library.

We also have completely rewritten
[WebSockets](https://cons.io/reference/std/net/websocket.html#websocket-interface)
and [SOCKS](https://cons.io/reference/std/net/socks.html) libraries,
now with server side support.

JSON RPC has also become a first class citizen, with both client and
server-side support. See [JSON
RPC](https://cons.io/reference/std/net/json-rpc.html) in the reference
documentation for details.

Other than that, we also have a lot of new code integrated in the
standard library, graduating from its
[gerbil-utils](https://github.com/mighty-gerbils/gerbil-utils/)
incubation.

We have also refactored out libraries with foreign dependencies that
were not built by default into external packages, listed in the
[mighty gerbils
directory](https://github.com/mighty-gerbils/gerbil-directory). This
includes the `libxml`, `leveldb`, `lmdb`, and `leveldb` lbiraries.

And last but not least, we introduced [Contracts and Type
Annotations](https://cons.io/reference/std/contract.html). Contracts
can be attached to interfaces or enacted by the all powerful `using`
macro with the meta-linguistic ability to perform dotted access for
interface calls and struct and class accessors and mutators.  This
greatly reduces boilerplate and makes the code much more pleasant to
read.  See the [Proxies](https://cons.io/tutorials/proxy.html)
tutorial for the natural progression culminating in the `using` macro.

Of course this is just the bird's eye view of the changes; see the
[release
notes](https://github.com/mighty-gerbils/gerbil/releases/tag/v0.18-rc1)
for the full changelog pointing to every pr commited in this
development cycle.

In conclusion, it is safe to say that at this point Gerbil is
approaching production readiness; you should already be able to use it
in production for experimental and non-mission critical projects
without fear.  See [Developing Software with
Gerbil](https://cons.io/reference/dev/).

Happy Hacking!

## Pre-Singularity Release Notes

This is the release Changelog for releases prior to Gerbil v0.18;
these are releases before the bootstrap singularity that occured in
the v0.18 development cycle.

### 1-10-2022: Gerbil-v0.17

Highlights:
- Gambit v4.9.4 support.
- we now have configure and make scripts to better align with common practices.
- gxi is now a binary shim, written in C, so that we can reliably use it as script interpreter.
- the parallel build has been disabled by default to avoid problems with low memory systems.
- the expander now allows exports in top context, so that scripts can also be modules.
- the append-* primitives have been renamed to *-concatenate following Gambit. The old names
  are still available, aliased to the new primitives, for backwards comaptibility.
- def now supports curried definitions.
- inline list accumulators with list-builder.
- std/logger has been rewritten.
- std/crypto now supports SHA3, BLAKE2, and ED25519.
- std/json now sorts hash keys in output by default.
- srfi-124 now has a real ephemeron implementation, based on wills.
- the postgres driver now supports stacked queries.
- assert! has been moved from std/sugar to its own std/assert module with significantly improved
  failure messages.
- many small fixes and documentation improvements.

### 5-17-2020: Gerbil-v0.16

Highlights:
- R7RS Tangerine, Polydactyl Gerbil, Class Sealing and more.
- Overhauled std/make library and parallelized builds.
- Configure and install scripts.
- Overhauled documentation, with a beautiful new logo!
- A new Gitter chat room at https://gitter.im/gerbil-scheme/community

Incompatibilities:
- std/iter:`in-range` has been renamed to `in-iota`, with a new `in-range` compatible with Racket

Pull Requests:
- #505 - [fix] updated Gambit UTF8 options
- #504 - [fix] more twiddling with #! interpreter lines
- #503 - [doc] minor doc fix: Option name is --with-gambit
- #502 - [fix] more fixes to configure and install scripts
- #501 - [fix] don't use realpath, non-standard on BSD
- #500 - [doc] update Getting Started wrt configuration
- #499 - [fix] more build tweaks
- #498 - [fix] fix build issue when git is not present
- #497 - [fix] patch gxc's shebang at install, rather than configure, time
- #496 - [new] std/test: allow computed name in test-case
- #495 - [fix] handle architectures on which ##cpu-count is 0
- #494 - [fix] use ##cpu-count instead of reinventing it badly
- #492 - [new] std/misc/list: alias delete-duplicates to unique
- #491 - [new] Configure script
- #489 - [fix] tweaks
- #488 - [fix] refactor run-tests
- #487 - [fix] tweaks
- #486 - [fix] force UTF8 in source files
- #484 - [new] parallelize stage0
- #482 - [doc] emacs example config
- #481 - [new] parallelize the build of stdlib, to a point
- #480 - [fix] change pred-after-sequence to pred-sequence
- #479 - [new] std/misc/list: take-until take-until! drop-until
- #477 - [new] pred-after-sequence
- #476 - [fix] small fixes
- #475 - [fix] fix vector comparator
- #474 - [new] custom writers
- #472 - [fix] fix safety issues with structs
- #471 - [fix] make
- #469 - [docker] use the gerbil/gambit layer broken out
- #464 - [fix] improve docs for hash-merge
- #463 - [fix] make improvements
- #462 - [fix] conditionally import libyaml to fix tests
- #461 - [new] add yaml-key-format parameter
- #460 - [fix] string >uninterned symbol
- #458 - [fix] use ##file-exists? instead of ##os-file-info
- #456 - [fix] :std/misc/func expand pred-limit to accept #f as limit parameter too
- #455 - [fix] fix :std/misc/func pred-limit to return always #f when limit is < 1
- #454 - [new] misc/func: pred-limit
- #451 - [new] net/request: add auth: parameter supporting basic auth
- #450 - [new] misc/ports: write-file-string & write-file-lines
- #449 - [fix] fix :std/sugar chain macro
- #448 - [doc] minor doc copy edit
- #447 - [fix] improve repr for values, separate-prefix?
- #446 - [doc] document stx-source and stx-wrap-source
- #443 - [doc] add subsections for Interactive Development Macros
- #442 - [new] add ~r format specifier for repr
- #440 - [fix] dix srfi-115 regexp-replace
- #432 - [fix] check for out-of-date build-deps
- #431 - [fix] srfi-159: fix incorrect "col" calculation with ANSI escape codes
- #430 - [fix] add redirect support for put and delete
- #426 - [fix] improve split from :std/misc/list
- #424 - [new] std/sugar - chain macro
- #420 - [fix] add typecast for malloc to work with c++ compilers
- #418 - [new] add define-c-struct macro for ffi with c structs
- #416 - [fix] some more generic tuning
- #415 - [fix] generic dispatch: unroll apply for generic methods of up to 3 arguments
- #411 - [fix] make: print full binary path when compiling executables
- #410 - [fix] build system improvements
- #409 - [fix] json: go fast please!
- #408 - [fix] avoid internal expansion in @expand and @expand1
- #407 - [fix] some iterator optimizations
- #406 - [doc] gitter links
- #405 - [new] iterator comprehension filters
- #404 - [doc] unmess srfi table from 160 long line
- #403 - [gerbil.el] gerbil.el - Lexical-binding fixes and improvements
- #402 - [gerbil.el] add package header and replace global keybinding in Gerbil.el
- #401 - [fix] some more httpd bumming
- #400 - [fix] some more httpd bumming
- #399 - [new] static mux for httpd
- #398 - [fix] create target directories in make
- #397 - [fix] gxpkg: create GERBIL_PATH/lib/static if it doesn't exist
- #395 - [fix] improve the pget* family of functions
- #394 - [fix] improvements for functional composition
- #393 - [fix] compiler: refactor specializer generation out of optimize-top
- #392 - [fix] fix gxpkg: Use create-directory* to allow for existing dirs.
- #391 - [fix] some httpd optimizations
- #390 - [fix] some runtime optimizations
- #389 - [fix] fix iter-input-port bug
- #388 - [fix] optimize case-lambda dispatch and values check/list conversion
- #387 - [fix] tune iterators
- #386 - [new] function composition operators
- #385 - [fix] optimize expansion for in-naturals for loops
- #384 - [fix] optimize for loop expansion for in-iota and in-range loops
- #383 - [new] add read-all-as-u8vector and read-file-u8vector to std/misc/ports
- #382 - [fix] optimize call-method
- #381 - [doc] more documentation for sealed class performance
- #380 - [new] better sugar for local method binding
- #379 - [fix] improve specializers
- #377 - [new] add random-string to misc/string
- #376 - [fix] gxpkg: create the GERBIL_PATH hierarchy if the directories don't exist
- #375 - [new] Class sealing
- #374 - [fix] std/os/kqueue uses begin-ffi
- #371 - [fix] runtime: hook the display exception hook before trying to import any modules
- #370 - [new] add -h and -v options to gxi, understand --help in gxc
- #369 - [fix] clean up code duplication related to define-with-errno
- #368 - [new] misc/list: add 'limit' argument to split procedure
- #367 - [fix] don't use call-with-values in sort
- #366 - [fix] make gxprof work again
- #365 - [new] more file descriptor io support
- #364 - [fix] std/net/bio/file: fix bug in file-output-write
- #363 - [fix] fix issues with building languages and r7rs-large
- #362 - [new] allow read/write on raw file descriptors
- #361 - [fix] std/os/flock: close needs to be idempotent
- #359 - [fix] unlock ports created with lock on close-port
- #358 - [new] Advisory File Locking
- #357 - [new] polydactyl as a first class language in gxi
- #356 - [doc] fix assorted typos
- #355 - [doc] update documentation for utf8 encoding and decoding procedures
- #354 - [doc] fix various typos
- #353 - [fix] gxtags: correctly handle non-locat positions
- #351 - [doc] pr-338 review
- #349 - [fix] a couple of bug fixes
- #348 - [fix] skip multicast sourcing socket on NetBSD
- #347 - [fix] use C99 stdint types
- #346 - [new] polydactyl gerbil
- #344 - [fix] code cleanup: use a gerbil.pkg for stdlib and lang
- #340 - [new] misc/list: group
- #339 - [fix] std/net/bio/file: add missing package declaration
- #338 - [new] R7RS large Tangerine Edition
- #337 - [new] misc/string: string-whitespace?
- #336 - [fix] fix incompatibilities with gambit head
- #335 - [doc] normalize std/sugar documentation to new format
- #334 - [new] relative library module import paths
- #332 - [new] add awhen to std/sugar.
- #331 - [new] support .sld and .scm as valid module extensions in the expander
- #330 - [new] compiler: use .scmx extension for executable stubs
- #329 - [fix] fix predicate constructor expansion with continuation functions
- #328 - [doc] fix documentation for predicate constructor macro `?`
- #327 - [new] add non-destructive u8vector-reverse to std/misc/bytes
- #326 - [fix] build documentation from build.sh script
- #325 - [doc] add Gerbil Logo Vector Art
- #324 - [fix] prelude: fix bug in match
- #323 - [doc] update Docker section in guide
- #322 - [fix] refactor stdlib to use format-id instead of stx-identifier
- #321 - [docker] set GERBIL_HOME in Docker
- #320 - [fix] fix misspelled word in error message.
- #317 - [docker] put Gerbil binaries in PATH in the Docker container
- #310 - [fix] fix issue in r7rs prelude
- #304 - [fix] in-range not handling negative stepping
- #303 - [new] defsyntax-parameter* macro
- #302 - [new] standard syntax utilities
- #301 - [new] rename in-range to in-iota, make in-range and in-naturals Racket-compatible
- #299 - [doc] correct documentation to work with docker ci
- #297 - [fix] raise an error when in-range arguments are not integers.
- #294 - [new] new u8vector->uint function, delimiter param to u8vector->bytestring
- #293 - [new] add bytestring functions to std/misc/bytes
- #292 - [fix] hex (~x,~X) formatter now pads with #\0
- #290 - [doc] fixed typos in core builtins documentation
- #289 - [new] std/misc/bytes module
- #288 - [fix] add tty mode reset
- #287 - [fix] support $GERBIL_GSC in build0.scm
- #285 - [doc] mechanical changes to update builtin to use new doc template
- #284 - [doc] some guide / reference Cleanup
- #283 - [doc] typofix
- #282 - [doc] doc overhaul for xml.md
- #281 - [doc] update web.md to use new doc template
- #280 - [gerbil.el] use seq-subseq in gerbil-send-string function
- #277 - [doc] update std/text to use new doc template
- #276 - [fix] do not break when git cannot find any tags
- #275 - [doc] shorten function keyword syntax in misc.md
- #274 - [doc] update std/net/request to match new document template
- #271 - [doc] update MacOS homebrew $PATH instructions
- #270 - [new] split
- #269 - [new] butlast
- #268 - [new] add slice! macro
- #262 - [fix] error when trying to print u8vector representation
- #261 - [doc] more std/misc reference overhauling
- #260 - [new] add slice procedure
- #259 - [new] add redirect to http-post
- #258 - [doc] fix typos.
- #256 - [doc] typo fix
- #255 - [doc] a few smaller additions to std/misc documentation
- #254 - [fix] fix std/misc/uuid#string->uuid and confine regex to hex vals
- #253 - [doc] overhaul std/misc/list documentation, adding example code
- #252 - [doc] when-list-or-empty documentation and name doesn't match impl
- #251 - [new] add rassoc function to std/misc/list
- #249 - [fix] simplify shell scripts
- #248 - [fix] allow numbers in group-in components
- #247 - [doc] fix and clarify srfi declaration in group-in
- #246 - [new] group-in import expander
- #245 - [fix] some buffer trivia
- #243 - [new] file raw device buffers
- #241 - [gerbil.el] - quote paren-face in gerbil.el
- #239 - [fix] update for ##make-readenv signature changes in Gambit head
- #237 - [docker] remove invalid arguments to docker pull
- #235 - [fix] fix setenv arity in core prelude
- #234 - [fix] hanlde quote tails in `@list`


### 2-9-2019: Gerbil-v0.15.1

Patch release to support Gambit v4.9.3

Details:
- #231 - Updates for Gambit v4.9.3
- #226 - std/misc/string: new string-subst procedure

### 1-25-2019: Gerbil-v0.15

R7RS Red edition and many new libraries, improvements and bug fixes.

Details:
- r7rs
  - #165 - R7RS Red Edition libraries
  - #201 - Use r7rs-compliant builtins in Gambit v4.9.2
- stdlib
  - [new] std/ref
    - #164, #209 - new generic accessor and mutators, ref and ~
  - [new] std/misc/func
    - #157 - new utility procedures always and repeat
  - [new] std/misc/deque
    - #183 - double ended queues
  - [new] std/srfi/{41,121,127}-iter
    - #189 - iterators for common SRFI sequences
  - [new] std/amb
    - #192 - the AMB operator
  - [new] std/misc/rbtree
    - #197, #203, #218 - Red Black trees
  - std/coroutine
    - #204 [outdated]
    - #205 lightweight coroutines using continuations
    - #207 cothreads as heavy weight thread-based coroutines
  - [new] std/interactive
    - #208 - modularize interactive utilities used by interactive/init
  - [new] std/misc/barrier
    - #214 - thread barriers
  - std/iter
    - #218 - simplify iterator protocol
- gxpkg
  - #158 - add support for gitlab and bitbucket
  - #187, #199 - search command to search the gerbil package directory
- bug fixes and improvements
  - #156 - doc: fix example shebang
  - #157 - std/misc/list: new utility procedures flatten, flatten1
  - #162 - std/parser: fix typos in parser
  - #166 - std/srfi/1: fix typo in srfi/1 delete-duplicates!
  - #167 - std/srfi: tidy up usages of receive in std/srfi
  - #168 - runtime: better implementation for hash-clear!
  - #169 - doc: updates for gxpkg documentation
  - #170 - gxi: fix expansion of inline expressions in letrec*
  - #172 - std/misc/repr: keywords are recognized to have simple repr
  - #173 - gerbil.el: make gxc path a variable
  - #174 - std/srfi/135: break into submodules, dockercloud build was OOMing
  - #176, #181, #182 - Dockerfile improvements
  - #177, #178, #193 - make alet* expansion fully srfi compliant
  - #184 - std/misc: documentation and tests for queues and friends
  - #186 - the Gerbil package directory
  - #188 - gerbi.el: add mode hook
  - #190 - std/getopt: fix a small nit in command help display
  - #191 - doc: typo fix
  - #194, #222 - doc: links to srfi reference documentation
  - #195 - core: unify direct-struct-instance? and direct-class-instance to direct-instance?
  - #196 - doc: misc updates
  - #198 - the Gerbil Treadmill!
  - #200 - core: Support compile-time eval in cond-expand clauses
  - #206 - expander: add parameter to control rebinding
  - #210 - prelude: fix expansion of definline references
  - #212 - std/net/repl: explicitly set the interrupt handler
  - #213 - std/misc/uuid: equal? for uuids
  - #215 - std/misc/lru: normalized lru cache interface
  - #217 - doc: some fixes for iterator documentation
  - #218 - std/misc/{rbtree,lru}: iterators
  - #219 - std/make: fix gsc compilation prefix
  - #220 - std/foreign: begin-ffi macro
  - #221 - std/os/pipe: enhance interface, counter bitrot in mysql driver
  - #223 - runtime: normalize string-prefix? argument order to match srfi/13
  - #224 - std/net/sasl: better naming for client api procedures
  - #225 - std/misc/list: a new helper macro
  - #227 - HomeBrew!

Notice the new detailed Changelog format referencing all PRs in the release.

### 11-19-2018: Gerbil-v0.14

Protobufs and misc improvements and fixes; tag for Gambit v4.9.1.

- system
  - remove dependency of scripts from bash
  - GERBIL_GSC environment variable for gsc executable path
  - Dockerfile
  - some progress in the documentation project
- stdlib
  - [new] std/protobuf: Protobuf package, with custom language for direct imports.
  - [new] std/text/base58: base58 encoding and decoding
  - [feat] std/net/bio: more bio input methods, input subbuffers
  - [feat] std/misc/channel: iterators for channels
  - [feat] std/text/yaml: yaml-load-string for parsing YAML strings
  - [fix] std/text/json: fix encoding of unicode characters
  - [fix] std/crypto/libcrypto: fix OpenSSL-v1.1 support
  - [fix] std/db/postgresql: fix database name parameter in driver


### 9-6-2018: Gerbil-v0.13

The focus on performance, fixes, and documentation.

- New documentation website: https://cons.io
- prelude
  - core:
    - optimize case macro to do index-based binary search dispatch
    - defconst macro
  - gerbil/gambit/threads: thread-local variables
- runtime
  - the destroy method binding for ports was moved to :std/misc/ports
- compiler
  - full program optimization for static executables
  - deterministic names for lifted opt-lambdas
  - no longer needs GERBIL_CACHE to compile executables
  - inline cons*, specialize 2 argument foldings (foldl, foldr, andmap, ormap, filter-map)
  - inline values-count, values-ref, values->list
  - compile time check values count where possible
  - optimize keyword lambda dispatch
  - sanitize core file names [#33]
  - fix recursion bug in optimizer introduced symbol resolution
  - fix handling of optimizer introduced symbols; if it's a naked symbol, it was introduced
  - optimize match expansion; match tree fusion and common structural check elimination
  - optimize syntax-case expansion
  - optimize code for phi>0
  - don't compile debug symbols in phi in env/src debug levels; use env/phi and src/phi instead
  - arity checking for all direct calls to procedures of known arity
- expander
  - tuning and performance optimizations: 2x gxi startup time improvement
  - #lang reader has a default read-module-body for sexp syntax
- stdlib
  - std/actor: send never queues messages for dead or uninitialized threads
  - std/iter: speculatively inline list iteration in for macros
  - std/make:
    - static-include: build directive
    - pkg-config helpers
  - std/misc
    - [new] std/misc/lru: LRU caches
    - [new] std/misc/lazy: R7RS/SRFI-45 iterative lazy algorithm primives
    - [new] std/misc/text: include-text macro
  - std/net
    - std/net/httpd:
      - http-response-file for serving files
      - http-response-chunk accepts range arguments
    - std/net/websocket: hard close websockets
    - std/net/socket: support kqueue server in BSDs
  - std/text/utf8: string-utf8-length accepts substring range
  - std/os
    - std/os/fdio: add open system call
    - std/os/socket: system undefined constants have a value of #f
    - std/os/fcntl: more linux specific constants
    - [new] std/os/kqueue: kqueue support for BSDs
    - [new] signal handling:
      - std/os/signal: kill and signal definitions
      - std/os/signalfd [linux]
      - std/os/signal-handler: signal handler interface
  - std/srfi/1: tune for dispatch perfomance
- r7rs compliance
  - read-string, write-string
  - member, assoc, map, for-each
  - case else =>
  - guard
  - string/vector->list string/vector-fill!
  - fix eval in executables; implicitly load expander as needed
  - implement input-port-open? and output-port-open?
  - r7rs cond-expand, understands library features
  - fix make-promise
  - implement delay-force using :std/misc/lazy
- tools
  - gxprof samples at 1kHz


### 2-27-2018: Gerbil-v0.12

The 1500 commit monster has landed!

- language features:
  - gerbil.pkg: gerbil package directives, recognized by the expander and package manager
  - properly support read-only GERBIL_HOME
  - GERBIL_PATH and ~/.gerbil for user environment
  - support the SMP scheduler
  - new versioning scheme with git describe
- tools:
  - gxprof: the Gerbil proflier
  - gxtags: emacs TAGS for Gerbil sources
  - gxpkg: the Gerbil Package Manager
- build: new build script [david varela]
- prelude:
  - gerbil/core:
    - defstruct/defclass:
      - accept printer and equality specification
      - type macro is applicable
      - unchecked accessor/mutators for dragon power up
    - for-syntax, for-tempate import/export expanders
    - definline macro
    - defmethod defines @next-method macro
    - match understands apply patterns
  - gerbil/gambit/threads: spawn zoo
- expander:
  - support internal declares
  - parse gerbil.pkg for implicit package declarations and load path rebasing
  - fix evaluation time for negative phase imports; eval templates at phi=0 import time.
  - fix mark tracking in syntax (the macro)
  - datum->syntax accepts optional parameter to borrow marks from syntax quotes
- compiler:
  - compiled syntax marks; MacroMacro Liberation day.
  - support debug options
  - correctly track imports for side-effects
  - optimize struct-instance-init! and unchecked accessors/mutators
  - new options for gxc: -gsc-flag -gsc-option -genv -gsrc -include-gambit-sharp
- runtime:
  - reduce weight of gx-gambc1, cond-expand out the now unused bootstrap eval
  - absent-obj
  - custom structure equality and printing
  - load path consing
  - replx
  - implement class->list
  - methods for builtin record types
- interpreter:
  - system wide interactive init
  - reload
  - enter!
- stdlib:
  - the stdlib is now built with debug environments and sources to allow debug introspection
  - NEW packages and libraries:
    - std/build-script: easy package build scripts.
    - std/crypto
      - std/crypto/hmac: HMAC support
    - std/debug: debugging utilities.
      - std/debug/heap: heap walking and statistics
      - std/debug/memleak: memory leak monitoring
      - std/debug/threads: thread stack dumping
    - std/db
      - std/db/postgres: pure Gerbil PostgreSQL driver
    - std/misc
      - std/misc/completion: asynchronous completion tokens
      - std/misc/channel: buffered channels
      - std/misc/list: list utilities [fare]
      - std/misc/pqueue: heap-based priority queues
      - std/misc/process: process utilities [fare]
      - std/misc/rtd: safe runtime type descriptor accessors
      - std/misc/repr: sourcable object representation [fare]
      - std/misc/shared: equal-shared? for infinite-structure safe equality
      - std/misc/string: string utilities [fare]
      - std/misc/sync: synchronous data structures
      - std/misc/threads: thread utilities
    - std/net
      - std/net/bio: binary i/o buffers.
      - std/net/httpd: embedded HTTP/1.1 server.
      - std/net/repl: network REPL
      - std/net/sasl: SASL SCRAM authentication.
      - std/net/socket: easy raw device socket api.
      - std/net/websocket: websocket client.
      - std/net/wamp: wamp client.
    - std/os: programming with raw devices
      - ... let there be dragons
    - std/stxparam: syntax parameters.
    - std/text
      - std/text/utf8: fast utf8 encoding and decoding.
      - std/text/csv: csv parser [fare]
    - std/xml:
      - std/xml/ssax: Oleg's SSAX parser
      - std/xml/sxpath: Oleg's SXPath library
  - REWRITTEN packages and libraries:
    - std/actor: the RPC subsystem has been rewritten for performance and raw devices; streams support synchronization.
    - std/coroutine: new implementation without using sync.
    - std/event: the library internals have been rewritten; new wait and select primitives.
    - std/db/mysql: the driver has been rewritten to use dediceted threads per connection.
    - std/generic: package has been rewritten for fast cached type-based dispatch.
  - features and fixes
    - std/crypto: more consistent api, more digests and cipers
    - std/db/conpool: timeouts, release, api improvements
    - std/db/leveldb: iterators
    - std/error: timeout errors
    - std/getopt: bug fixes, help topic display
    - std/make: deterministic order for depgraphs, renamed binaries, debug options
    - std/misc/ports: more utilities
    - std/net/request: request-close for explicitly closing the request socket
    - std/text/json: json-symbolic-keys parameter
    - std/srfi/19: several fixes
    - std/sugar: let-hash, with-destroy, using macros
- languages:
  - r7rs
    - gxi --lang r7rs for repl
    - raise-continuable and r7rs-compliant exception handling
- doc:
   - stdlib.md: overview of standard library
   - core-prelude: document :gerbil/gambit symbols
   - tutorial:
     - proxy: network programming in Gerbil
     - httpd: web programming with the Gerbil httpd

### 6-5-2017: Gerbil-v0.11
- stdlib:
  - std/db
    - std/db/mysql: MySQL dbi interface with FFI driver [new]
    - std/db/leveldb: LevelDB interface with FFI driver [new]
    - std/db/conpool: connection pools for SQL databases [new]
    - std/db/dbi: reset statements after exec and query evaluation
    - std/db/sqlite: Fix SMP-safety on FFI (removes ffi_last_error)
  - std/getopt: command line argument parsing library [new]
  - std/misc/ports: port utilites (copy-port) [new]
  - std/sugar: while and until macros
  - std/iter: add iter-fini! to iteration protocol for stateful iterator cleanup
  - std/make:
    - track preludes in make-depgraph
    - use build-specs for depgraph generation with make-depgraph/spec
    - check library dependencies on build decisions
  - std/actor: final structs for messages
- r7rs:
  - scheme/base: [gambiteer] implement exact-integer-sqrt
- prelude:
  - gerbil/core
    - add u8vector primitives to <host-runtime>
    - eval is there
    - syntax/loc macro from Racket
  - gerbil/gambit:
    - gerbil/gambit/bytes: refactored synonyms for u8vector ops [new]
- expander:
  - bind core features at root context, including system-type features
  - strict refernces for positive phis
- compiler:
  - update exe stubs to hook display-exception
- runtime:
  - clean up confusing direct-* MOP functions
- doc:
  - guide.md#databases: document the :std/db package [new]
  - tutorial/kvstore.md: a key-value store server tutorial [new]

### 5-31-2017: Gerbil-v0.10
- lang/scheme: R7RS implementation
- doc/core-prelude: core prelude documentation
- prelude:
  - core:
    - more import and export expanders
    - fix @-set! expansion for multislot
  - gambit: add gc-report-set!
- compiler: fix compile-static-exe to honor gsc-options
- expander: fix core-expand-exports for nested expansions

### 5-26-2017: Gerbil-v0.9
- expander:
  - %%ref, %%app, and %%begin-module indirections for custom expansion
  - #lang reader support for custom language preludes
  - allow arbitrary extensions for modules (not just .ss)
  - fix resolution of displaced syntax-quotes
- std/parser:
  - parsing and lexing package in stdlib
  - std/parser/grammar prelude for declarative parser specification
- core prelude:
  - inline struct-instance? and direct-struct-instance?
  - remove catch, add read-line
- stdlib
  - std/make: recompile static exes when the static module is stale
  - [targit] std/crypto/libcrypto: fix compatibility issues with openssl-1.1.x
- tutorial: Custom Languages tutorial

### 5-17-2017: Gerbil-v0.8.2
Bug fix release:
- fix shell script shebangs to work on ubuntu with bash + set -eu

### 5-17-2017: Gerbil-v0.8.1
Bug fix release:
- compiler/optimize: fix bug where prelude ssxi loading short-circuited further deps
- compiler/driver: fix bug in static exe dependency collection where the prelude module deps where short-circuited
- std/make: honour verbosity in exe compilation

### 5-16-2017: Gerbil-v0.8
- compiler: optimizer improvements and static executables
  - optimizer:
    - track types for local bindings
    - lift locally defined opt/case-lambdas
    - attach inline rules to !lambdas for more complex call optimization transforms
    - track prelude imports to optimize custom preludes deeply
  - driver:
    - support static compilation
      - static: option for compiling library modules for static linkage
      - compile-static-exe for statically linked executables
    - default output directory for executables to current dir
  - gxc:
    - -static option for static compilation
    - -gsc-option and -gsc-option2 for adding arbitrary compilation options for gsc
    - print usage when invoked with no files and fix error when invoked with only options
- runtime:
  - find-method now caches struct method resolutions to the rtd vtab
- prelude:
  - extend core.ssxi to include more of the runtime and inline all simple procedures
- stdlib:
  - build static linkage modules for all stdlib
  - std/make supports static library compilation and executables
  - actor/rpc fix latent arity bug caught by the optimizer
- build:
  - [fare] use /bin/sh -eu for build scripts

### 5-11-2017: Gerbil-v0.7
- compiler: modularize and implement optimizer pass
  - optimizations:
    - lift opt lambdas and case-lambdas and optimize direct call dispatch
    - recognize struct MOP definitions and inline direct struct operations
    - cross module optimization with concurrent compilation and ssxi module generation
    - ssxi prelude for writing type declarations for the optimizer
  - gxc:
    - add -O and -no-ssxi options for optimization
    - add -cc-options and -ld-options for gsc compilation flags
    - add -h option for printing usage
- runtime:
  - new MOP functions: class-subtype? next-method call-next-method
- stdlib
  - std/text/zlib
    - support transparent gzip/deflate decompression
    - support gz compression
    - support compression and decompression of input ports
  - std/net/request
    - accept gzip/deflate encoding with transparent content decompression
  - std/iter
    - accept when and unless filters in for and it's variants
    - optimize iter transforms to use a direct iterator instead of a coroutine
    - make coroutine and input-port iter-value idempotent between iter-next calls
  - std/srfi/9
    - generate record constructor that is recognized by the optimizer
    - use interned symbols for module scoped records, as in defstruct
  - std/misc/queue and std/test
    - fix accessor bugs caught by the optimizer

### 5-3-2017: Gerbil-v0.6.1
Bug fix release:
- fix issues with disabled compiler optimizations from gce memory [gambit#249]

### 5-2-2017: Gerbil-v0.6
- gerbil/runtime:
  - MOP allows mixin structs in make-class-type; classes can now mixin structs
  - gerbil-version and gerbil-system-version
- prelude:
  - defclass allows mixing arbitrary types and defers to runtime for composition
    validation
  - fix extend-class-type-info type id
- stdlib
  - actor/rpc:
    - stream support
    - up [arbitrary] max message size to 1MB
    - offload message writes from dispatch thread to dedicated writer thread
  - db/lmdb: LMDB bindings and high level interface
  - db/dbi: add explicit methods for transactions with cached statements
  - update ffi code to use ___return instead of ___result[_voidstar]
  - fix regression with thread-interrupt! raising exceptions in recent gambit

### 4-5-2016: Gerbil-v0.5.1
- support compilation of dynamically linked executables

### 3-24-2016: Gerbil-v0.5
- Revamped build system
  - by default, build.sh builds a stage1 gerbil for faster build times
  - std/make now supports dependency graphs
  - std/build-config for optionally build libraries with foreign dependencies
  - std/build builds with depgraph and optional libraries
  - std/xml is now optionally built to avoid hard dependency on libxml2
- Optionally built libraries with foreign dependencies
  - std/text/yaml: YAML support with libyaml bindings
  - std/text/zlib: zlib support for compression/decompression
  - std/db/sqlite: sqlite3 database interface
- std/db/dbi: generic database interface
- bug fixes and small improvements

### 3-9-2016: Gerbil-v0.4
- std/web/rack: web application support with rack-style interface
- std/net/fastcgi: fastcgi support
- std/logger: basic logging support
- std/actor: more casual syntax for defproto
- prelude: struct-out export expander
- bug fixes and small improvements

### 2-28-2016: Gerbil-v0.3
- std/test unit testing and basic tests for stdlib
- std/iter iteration macros (for,for/collect,for/fold)
- bug fixes and small  improvements

### 2-20-2016: Gerbil-v0.2
- Unification of object type hierarchy
- More specific errors from stdlib
- Generics

### 2-15-2016: Gerbil-v0.1
- first gerbil release tag; core gerbil with batteries and introductory documentation
