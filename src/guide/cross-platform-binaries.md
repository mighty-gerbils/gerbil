# Cross-platform binaries

You can distribute a Gerbil program as one executable per target. The user
doesn’t need to install Gerbil. On Linux and the BSDs you can link statically.
On macOS you can limit dependencies to the libraries that ship with the system. This guide goes from the first static
build to eight processors, five systems and a file of a few megabytes.

What it takes depends on the target:

| target | how |
| --- | --- |
| Linux, x86-64 and ARM64 | [build in Gerbil's Alpine image](#linux-on-x86-64-and-arm64) |
| Linux, any other processor | [compile the same C with a cross compiler](#linux-on-other-processors) |
| macOS | [build on a Mac, for the oldest macOS you support](#macos) |
| FreeBSD, NetBSD | [compile Gerbil there first](#freebsd-and-netbsd) |
| Windows | [the program for Linux, in WSL2](#windows) |

It is how [fjerb](https://git.cons.io/mighty-gerbils/fjerbil) is built, a
command line for Forgejo with TLS, zlib, processes and threads, with Gerbil
v0.19. With everything under [Make it small](#make-it-small), it is:

| | download | unpacked | made on |
| --- | ---: | ---: | --- |
| Linux, x86-64 | 2.5 MB | 12.6 MB | Alpine |
| Linux, ARM64 | 2.4 MB | | Alpine |
| Linux, riscv64 | 2.4 MB | 11.1 MB | x86-64 |
| Linux, loongarch64 | 2.4 MB | 12.4 MB | x86-64 |
| Linux, armv7 | 2.5 MB | 9.0 MB | x86-64 |
| Linux, s390x | 2.5 MB | 14.0 MB | x86-64 |
| Linux, x86 | 2.7 MB | 11.2 MB | x86-64 |
| Linux, ppc64le | 2.9 MB | 14.7 MB | x86-64 |
| FreeBSD, x86-64 | 2.8 MB | 13.5 MB | FreeBSD 14.5 |
| FreeBSD, ARM64 | 2.7 MB | 12.8 MB | FreeBSD on x86-64 |
| NetBSD, x86-64 | 2.6 MB, `.tar.xz` | 13.8 MB | NetBSD 11.1 |
| macOS, ARM64 | 2.9 MB, `.tar.xz` | 15.7 MB | macOS 26, for 15 and later |
| macOS, x86-64 | 3.6 MB, `.tar.xz` | 16.4 MB | macOS 15 |

Its test suite ran on Linux, macOS and FreeBSD for x86-64, on Linux and macOS
for ARM64, and in an emulator on the other processors but x86, which ran
directly. On NetBSD, and on FreeBSD for ARM64, only a few commands were tried.

## Linux on x86-64 and ARM64

Build on Alpine, whose C library, musl, is made for static programs. The
[Alpine image](docker.md) has Gerbil and the static libraries, for both
processors:

```sh
docker run --rm -v "$PWD:/src" -w /src gerbil/gerbil:0.19-alpine \
  sh -c 'gxc -exe -static -o hello hello.ss && strip hello'
```

`file hello` says "statically linked". It uses nothing of the system's C
library, so it doesn't matter which distribution it runs on.

What isn't in the file are the system's own data. A program that speaks HTTPS
needs a list of certificates, which most systems have in `/etc/ssl`.

## Linux on other processors

There is no image of Gerbil for riscv64, 32-bit ARM or a mainframe, and none is
needed. For the examples below you can generate C once and use a cross
compiler for each target. Gerbil expands the program on the build host.
Check target-dependent macros and foreign code before reusing that C,
especially when [crossing from 64 to 32 bits](#32-bits).

The scripts here do that for any program that needs no other C libraries than
musl and zlib; [others](#other-c-libraries) can be added. They were tried with
this `hello.ss`, for the six processors of the table below:

```scheme
(export main)
(def (main . args)
  (displayln "hello from " (car (system-type)))
  (for-each displayln args)
  (displayln (/ (expt 2 100) 3) " " (exp 1.0) " " (string->number "0.1")))
```

### Make the C, once

`gxc` calls the compilers that `GERBIL_GSC` and `GERBIL_GCC` name. Two small
scripts in their place keep the C instead of compiling it. `keep-gsc`:

```sh
#!/bin/sh
# stands in for gsc: keeps the C of the whole program instead of compiling it
for last in "$@"; do :; done
case "$1 $last" in "-obj "*__exe_.c) ;; *) exec gsc "$@";; esac
cp "${last%_.c}.c" "$KEEP/program.c"; cp "$last" "$KEEP/link.c"
```

`keep-gcc`:

```sh
#!/bin/sh
# stands in for gcc: links nothing
```

And `make-c.sh`, which also makes the C of Gambit's runtime, configured as the
one in the image:

```sh
#!/bin/sh
# make-c.sh PROGRAM.ss: the C of the program and of Gambit's runtime, in c/. In Gerbil's Alpine image
set -e
here=$PWD; export KEEP=$here/c; mkdir -p c; chmod +x keep-gsc keep-gcc
GERBIL_GSC=$here/keep-gsc GERBIL_GCC=$here/keep-gcc \
  gxc -exe -static -full-program-optimization -gsc-flag -no-c-entries -o program "$1"
v=0.19   # the Gerbil in this image
archive=gerbil-v$v.tar.gz
curl -fsSL "https://git.cons.io/mighty-gerbils/gerbil/releases/download/v$v/$archive" -o "$archive"
echo "be3a05dca0c354d45171256ae23c87b23911a350b17f1ee8fe0cca1e74a592de  $archive" | sha256sum -c -
tar xzf "$archive"
cp -a "gerbil-v$v/src/gambit" c/gambit; cd c/gambit
gsc -e '(display (configure-command-string))' | sed "s/'--enable-targets=js'//" > configured-as
sh configured-as >/dev/null
cp include/stamp-release.h include/stamp.h; cp "$(readlink -f "$(command -v gsc)")" gsc-boot
cd lib; rm -f _*.c; sed "s, -f -c , -f -c -no-c-entries ," makefile > makefile.c
make -f makefile.c -j4 RC=: _gambit.c >/dev/null
```

```sh
docker run --rm -v "$PWD:$PWD" -w "$PWD" gerbil/gerbil:0.19-alpine \
  sh -c 'apk add -q make curl perl linux-headers && sh make-c.sh hello.ss'
```

Leave out the C entries in both, as here: with them the runtime didn't compile
for another processor. A message about `PKG_PROG_PKG_CONFIG` does no harm.

### Get a C library

Alpine has musl and zlib for all of these. `apk` unpacks them into a folder;
nothing in it is run:

```sh
# sysroot.sh ARCH: Alpine's C library for that processor, in sys-ARCH. In the Alpine image
a=$1; s=sys-$1; mkdir -p "$s/etc/apk/keys"
cp /usr/share/apk/keys/"$a"/* "$s/etc/apk/keys/"
cp /etc/apk/repositories "$s/etc/apk/"
apk add -q --root "$s" --arch "$a" --initdb --no-scripts \
  musl-dev zlib-dev zlib-static linux-headers
```

### Compile it for each processor

Debian has a GCC for each. `cross.sh` tells it to use Alpine's C library,
configures Gambit's runtime for the processor, and compiles and links the lot:

```sh
#!/bin/sh
# cross.sh ARCH TRIPLE HOST [OPTION-OF-CONFIGURE]: program-ARCH, from c/ and sys-ARCH. In Debian, with gcc-TRIPLE
set -e
arch=$1 triple=$2 host=$3 extra=$4; here=$PWD; s=$here/sys-$arch/usr
cat > "cc-$arch" <<C
#!/bin/sh
# Debian's compiler with Alpine's C library
link=1; for a in "\$@"; do case "\$a" in -c|-S|-E|-M|-MM|-v|--version|-dump*|-print*) link=;; esac; done
set -- $CROSS_FLAGS -nostdinc -isystem $s/include -isystem "\$($triple-gcc -print-file-name=include)" "\$@"
[ -z "\$link" ] || set -- $s/lib/crt1.o $s/lib/crti.o "\$@" $CROSS_LINK -static -no-pie -nostdlib -L$s/lib -Wl,--start-group -lc -lgcc -lgcc_eh -Wl,--end-group $s/lib/crtn.o
exec $triple-gcc "\$@"
C
chmod +x "cc-$arch"; cc=$here/cc-$arch
rm -rf "gambit-$arch"; cp -a c/gambit "gambit-$arch"; cd "gambit-$arch"
eval "set -- $(sed 's/^[^ ]* //' configured-as)"
./configure "$@" $extra CC="$cc" --build=x86_64-pc-linux-gnu --host="$host" >/dev/null 2>&1
cp include/stamp-release.h include/stamp.h
cd lib; touch _*.c; sleep 1; touch _gambit.c   # newest, or make wants to make it again
make -j4 RC=: AR="$triple-ar" RANLIB="$triple-ranlib" libgambit.a >/dev/null
cd ..; eval "$(sed -n 's/^ *\(CORCXXFLAGS_GAMBUILD\|DEFS_OBJ\|FLAGS_OBJ\)=/\1=/p' bin/gambuild-C.unix | awk -F= '!seen[$1]++')"; cd ..
ssl=; [ ! -d "ssl-$arch" ] || ssl="ssl-$arch/lib/libssl.a ssl-$arch/lib/libcrypto.a"
for f in program link; do
  "$cc" -Os $(echo "$FLAGS_OBJ" | sed 's/-fPIC//') $DEFS_OBJ -fno-pie -Igambit-$arch/include ${ssl:+-Issl-$arch/include} -w -c -o "$f-$arch.o" "c/$f.c"
done
"$cc" -o "program-$arch" "program-$arch.o" "link-$arch.o" $ssl "gambit-$arch/lib/libgambit.a" -Wl,--gc-sections -lz -lm
"$triple-strip" "program-$arch"
```

It runs in Debian 13 with `make` and the compiler's package, `gcc-` and the
second word of this table:

```sh
sh cross.sh riscv64 riscv64-linux-gnu riscv64-unknown-linux-musl
```

| ARCH | TRIPLE | HOST | and |
| --- | --- | --- | --- |
| `riscv64` | `riscv64-linux-gnu` | `riscv64-unknown-linux-musl` | |
| `loongarch64` | `loongarch64-linux-gnu` | `loongarch64-unknown-linux-musl` | |
| `s390x` | `s390x-linux-gnu` | `s390x-ibm-linux-musl` | |
| `armv7` | `arm-linux-gnueabihf` | `armv7-unknown-linux-musleabihf` | |
| `ppc64le` | `powerpc64le-linux-gnu` | `powerpc64le-unknown-linux-musl` | `--disable-trust-c-tco`, `CROSS_FLAGS=-mlong-double-64` |
| `x86` | `i686-linux-gnu` | `i686-pc-linux-musl` | `CROSS_FLAGS="-msse2 -mfpmath=sse"`, `CROSS_LINK=-fuse-ld=gold` |

- ppc64le: a call of a function that is only known by its address doesn't
  become a jump there, so Gambit can't count on it; and musl's `long double`
  has 64 bits.
- x86: the old floating point unit rounds twice. Debian's `ld` 2.44 breaks the
  start of a static musl program, and `gold`, in the package
  `binutils-gold-i686-linux-gnu`, doesn't.

It takes less than a minute for each, and the programs have 5 to 9 MB. One that
asks a server over HTTPS takes two, and has 13 MB.

### Other C libraries

Compile each library with the same cross compiler. For example, to build
OpenSSL for `:std/net/ssl` on riscv64, first run `cross.sh` to create
`cc-riscv64`. A program that needs OpenSSL will fail to build at this
point. From an OpenSSL source directory immediately under the directory
containing `cc-riscv64`, run the following commands.

```sh
CC="$PWD/../cc-riscv64" AR=riscv64-linux-gnu-ar RANLIB=riscv64-linux-gnu-ranlib \
  ./Configure linux64-riscv64 --prefix="$PWD/../ssl-riscv64" --libdir=lib \
  --openssldir=/etc/ssl no-shared no-module no-tests no-apps no-docs
make -j4
make install_sw
```

Its names for the others are `linux64-loongarch64`, `linux64-s390x`,
`linux-armv4`, `linux-ppc64le` and `linux-x86`. Return to the parent
directory and rerun `cross.sh`. It includes headers from `ssl-ARCH/include`
and links the static libraries in `ssl-ARCH/lib`.

### 32 bits

A fixnum has 30 bits there and 62 where the C was made. Gerbil takes
`#x7fffffff` for a fixnum, and compiles `(fx> x #x7fffffff)`, or `>` when it
knows that `x` is a fixnum, to a comparison of machine words. On 32 bits that
number is an object, and the program compares with its address: no error, a
wrong answer. The same goes for shifts by 29 bits or more. fjerb's
[`tools/cross/narrow.py`](https://github.com/mighty-gerbils/fjerbil/blob/7a2088eb90d809194379bc93966fa938d4b99aea/tools/cross/narrow.py)
checks the generated C for both patterns. Write such code with numbers
below 2^29, or with the generic operations and no `:fixnum`.

A byte vector is smaller than 16 MB on 32 bits. Read large files and downloads
in parts.

### Test in an emulator

`qemu-user` runs a program of another processor as if it were one of the
machine's, more slowly. If the servers it talks to aren't emulated, that is
fast enough for a whole test suite. It doesn't show everything: code that was
written as data has to be flushed from the caches on real ARM, POWER and RISC-V
machines.

## FreeBSD and NetBSD

There is no package of Gerbil v0.19, but it compiles from its source with GCC,
GNU make and SQLite. The fjerbil script
[`tools/gerbil-bsd.sh`](https://github.com/mighty-gerbils/fjerbil/blob/7a2088eb90d809194379bc93966fa938d4b99aea/tools/gerbil-bsd.sh)
applies the following corrections.

- `:std/net/ssl/libssl` includes `<arpa/inet.h>` only, and needs
  `<sys/socket.h>` and `<netinet/in.h>` too.
- `:std/os/sockaddr` and `:std/os/socket` give the length of an address
  according to its family on macOS only. NetBSD refuses to connect otherwise.
- `:std/os/sockopt` names `struct ip_mreq_source`, which NetBSD and OpenBSD
  don't have.

A static program made on FreeBSD 14.5 runs on 15.2. For ARM64, compile the C on
x86-64 with the packages `aarch64-gcc14` and `aarch64-freebsd-sysroot`.

FreeBSD doesn't start a program from a `memfd`. A packed one has to be unpacked
to its own addresses, and jumped into; its launcher does without the C library,
which would add 0.6 MB.

On OpenBSD 7.9 Gerbil compiles, with more corrections, but fjerb doesn't link
yet.

## macOS

The program is for the system it was made on and later ones, unless you say
otherwise:

```sh
export MACOSX_DEPLOYMENT_TARGET=15.0
```

The libraries you link with have to be compiled with the same. `vtool
-show-build hello` shows what the program says of itself. That isn't all: it
may still call a function that the older system doesn't have. `nm -um hello`
lists what it asks for; compare that with a program made on the older one.

Homebrew's OpenSSL is a shared library in Homebrew's folder. Link with a static
one of your own, or the program runs only where Homebrew is. `otool -L hello`
shows the libraries it wants.

## Windows

A static program for Linux runs in WSL2, also a [packed](#pack-it) one:

```
wsl ./hello
```

## Make it small

A static program is large: the runtime, every module that the program imports
and the C libraries are inside. These steps make it smaller, one at a time, and
each says what it costs. They work for every target, except where it says so.

### What each step saves

Two programs, on x86-64 with Gerbil v0.19: one that prints its arguments,
and one that reads JSON over HTTPS with `:std/net/http/client` and
`:std/encoding/json`. Each row adds to the one above it.

| | prints | HTTPS and JSON | time to build |
| --- | ---: | ---: | ---: |
| `gxc -exe -static` | 15.4 MB | 57.6 MB | 3 s, 31 s |
| `strip` | 12.4 MB | 35.3 MB | |
| `-full-program-optimization` | 10.0 MB | 21.6 MB | 24 s, 6 min |
| no C entries | 10.0 MB | 19.8 MB | 21 s, 4 min |
| `-Os`, no unwind tables | 10.0 MB | 19.4 MB | 21 s, 4 min |
| `-no-pie` | 7.7 MB | 15.5 MB | 24 s, 4 min |
| the libraries without unwind tables | 7.3 MB | 14.5 MB | |
| packed | 1.5 MB | 3.5 MB | |

From the third row on the programs are stripped too. The times to build are
those of one of GitHub's machines, where they vary by half. A larger
program gains as much: [fjerb](https://git.cons.io/mighty-gerbils/fjerbil), a
command line for Forgejo, went from 51 MB to 21 MB, and packed to 4.2 MB.
With what is under [Leave out more than Gambit does](#leave-out-more-than-gambit-does)
it is 12.6 MB, and 2.5 packed.

### Build statically, and strip

Build on Alpine, whose C library is musl. The
[Alpine image](docker.md) has the static libraries of OpenSSL, zlib and
SQLite:

```sh
gxc -exe -static -o hello hello.ss
strip hello
```

`strip` removes the names of C functions. Backtraces of Scheme still work.
Debugging with `gdb` or `perf` doesn't, so keep a copy with the names.

### Leave out what is never called

```sh
gxc -exe -static -full-program-optimization -o hello hello.ss
```

Gambit now compiles the runtime, your modules and all that they import as
one unit, and drops the definitions that nothing refers to. This is the
step with the greatest effect, and the slowest: the C compiler gets one
large file.

A program that calls `eval`, or loads modules while it runs, may need
definitions that nothing refers to in its source. Build it without this
option.

In v0.19, a program that uses certain modules together doesn't compile this
way: `:std/format` with `:std/encoding/json`, or `:std/os/file` on Alpine.
[#1771](https://git.cons.io/mighty-gerbils/gerbil/pulls/1771) fixes both.

### Leave out the C entries

```sh
gxc -exe -static -full-program-optimization \
    -gsc-flag -no-c-entries -o hello hello.ss
```

Gambit makes a separate C function for each place where a procedure can be
entered, up to a limit, and each carries its own copy of the code. That is
faster to run ([the measurements](https://git.cons.io/mighty-gerbils/gerbil/src/branch/master/src/notes/gvm-c-backend.md))
and larger. Without them there is also less for the C compiler to do. Leave
them in for a program that computes for a long time. A command that mostly
waits for the network or the disk doesn't notice.

The option is for the code compiled in this command. Without
`-full-program-optimization` that is only your entry module: the standard
library is taken as it was compiled.

To have the library without them too, compile a Gerbil of its own for it:

```sh
./configure --prefix=/opt/gerbil-small --disable-c-entries --disable-shared --enable-march=
make && make install
```

Start from a clean tree: what is compiled already stays as it is. Between
all and nothing, `--enable-c-entries=32` splits only procedures with at most
32 places to enter. fjerb with the library and the program compiled
alike, by v0.19 on Alpine, x86-64, with 4 processors:

| C entries | static program | its code | as one C file | compiling that file |
| --- | ---: | ---: | ---: | --- |
| none | 39.5 MB | 17.3 MB | 23.2 MB | 9 min, 4.0 GB |
| up to 32 | 44.4 MB | 22.0 MB | 24.7 MB | 24 min, 5.9 GB |
| up to 192 | 51.2 MB | 28.3 MB | | not done after 90 min |

Gerbil itself took 57, 82 and 121 minutes. Each row had a machine of its own,
so take the times as rough.

What they gain: a program that uses much of the standard library, compiled and
run by both Gerbils in turn on the same machine, 20 times, on three of GitHub's
(two AMD EPYC 7763, one 9V45). Processor time with up to 32 C entries, against
none:

| | 7763 | 7763 | 9V45 |
| --- | ---: | ---: | ---: |
| hash tables | −13% | −13% | −7% |
| Markdown to HTML | −11% | −13% | −7% |
| priority queue | −10% | −11% | −7% |
| `format` | −10% | −9% | −14% |
| JSON | −9% | −10% | −2% |
| base64 and hex | −6% | −5% | −4% |
| CSV | −5% | −6% | −4% |
| regular expressions | −4% | −5% | −7% |
| sorting, closures, a recursive function | −1% | −1% | 0 to −3% |
| zlib and SHA-256, SQLite: C libraries | 0 to −1% | 0 to +1% | 0 to +1% |
| all 16 parts, geometric mean | −5.5% | −5.8% | −4.0% |
| starting the program | −6% | −6% | −7% |

That program was 52.5 MB instead of 49.4, and took as long to compile. These
are ordinary static programs, not one C file, and what gains here is mostly
the library: code in the program itself hardly did. More than 32 wasn't
measured for speed.

### Options of the C compiler and the linker

```sh
gxc -exe -static -full-program-optimization -gsc-flag -no-c-entries \
    -cc-options "-Os -fno-pie -fno-asynchronous-unwind-tables -fno-unwind-tables" \
    -ld-options "-no-pie" -o hello hello.ss
```

- `-Os` asks for small code rather than fast code.
- If you [pack](#pack-it) the program, add `-fno-schedule-insns2
  -fno-reorder-blocks`. The code is as long as before, but more regular: fjerb
  is 4.21 MB instead of 4.31, and no slower that we could measure. `-Oz`
  saved 4 KB.
- The unwind tables are for C++ exceptions and for debuggers. Gerbil's
  exceptions don't use them. Keep them if you link with C++ code.
- `-no-pie` makes a program that is always loaded at the same address. A
  position independent one has a list of every pointer in its data, and
  Gambit's data is full of pointers. You give up the randomization of the
  program's own address, which makes some attacks on faults in C code
  harder.

### The libraries' unwind tables

`-fno-asynchronous-unwind-tables` is for the code that this command
compiles. Gambit's runtime, the C library, OpenSSL and zlib have tables of
their own, half a megabyte to one together. Take them out of the static libraries, in a
container that you throw away afterwards:

```sh
for f in "$(gxi -e '(display (gerbil-home))')/lib/libgambit.a" \
         /usr/lib/libc.a /usr/lib/libz.a /usr/lib/libssl.a /usr/lib/libcrypto.a; do
  objcopy --remove-section .eh_frame "$f"
done
```

### Your own libraries

What is left is mostly not your code. In fjerb, packed, Gerbil's library and
the program are 1.5 MB, OpenSSL and the other C libraries 1.2 MB, and
Gambit's runtime 1 MB. Two of them can be made for the purpose:

| | packed | as it is |
| --- | ---: | ---: |
| fjerb after the steps above, but the last | 5.14 MB | 23.9 MB |
| no unwind tables, and an OpenSSL of its own | 4.65 MB | 21.7 MB |
| Gambit's runtime made for size | 4.49 MB | 20.9 MB |

- **OpenSSL.** Linux distributions build it with everything. A TLS client
  doesn't need QUIC, DTLS, CMP or the old ciphers, and on x86-64 there is
  0.7 MB of AES-GCM for processors with AVX-512 only. Configure it with
  `no-quic no-dtls no-cmp no-legacy` and so on, and have the compiler find it
  first with `CPATH` and `LIBRARY_PATH`. Keep the ciphers that
  `:std/crypto` names, or it doesn't compile, and ML-KEM, which servers use
  now. The price: its security fixes are now yours to follow.
- **Gambit's runtime.** `libgambit.a` is compiled with C entries, for speed.
  Compiled without them and with `-Os`, it made no difference that we could
  measure to a program that reads megabytes of JSON. It has to be the same
  Gambit, configured in the same way, as the one of `gsc`.

fjerb has a script for each:
[openssl.sh and gambit.sh](https://git.cons.io/mighty-gerbils/fjerbil/src/branch/main/tools).

What OpenSSL has no option for can be taken out of its source: the server's
side of TLS, the tables of multiples for P-256 and Curve25519, the code for
AVX. That was 0.4 MB of fjerb, packed. It has a price in speed: making a P-256
key takes 0.1 ms instead of 0.03, and ChaCha20 does 0.8 GB/s instead of 1.8.
AES-GCM still does more than 2 GB/s. Such a patch has to stop the build when a
new version of OpenSSL looks different.

### In a build script

```scheme
#!/usr/bin/env gxi
(import :std/build-script)

(defbuild-script
  '("my/module"
    (optimized-static-exe: "my/main" bin: "my-program"
      "-no-c-entries"
      "-cc-options" "-Os -fno-pie -fno-asynchronous-unwind-tables -fno-unwind-tables"
      "-ld-options" "-no-pie")))
```

Then strip `.gerbil/bin/my-program`. An ordinary `exe:` is much quicker to
build: use that while you work.

### Import less

A definition is dropped only when nothing refers to it. A module that
registers itself in a table, or a dispatch over many types, keeps all that
it mentions. Import the module that has what you need instead of one that
collects many, and measure again.

### Leave out more than Gambit does

`-full-program-optimization` keeps more than a program can reach:

- `(bind-method! CLASS 'name PROCEDURE)` keeps the procedure, and all that it
  uses, though nothing makes a `CLASS` or no one calls a method of that name.
- The C of each `c-lambda` stays when its definition goes, and with it what
  that calls in a C library.
- Gambit's runtime comes as a whole: the interpreter, the REPL, the debugger
  and the reader are in a program that never evaluates anything.

`gxc` calls the compiler that the variable `GERBIL_GSC` names. fjerb puts a
script there, [less.py](https://git.cons.io/mighty-gerbils/fjerbil/src/branch/main/tools/less.py),
which gets the program as one Scheme file, removes what nothing reaches, and
compiles Gambit's runtime again with only the definitions that this program
needs. It is written for fjerb and Gerbil v0.19; none of this is an option of
`gxc` yet. What it takes off, packed:

| | |
| --- | ---: |
| methods, `c-lambda`s and Gambit's runtime | 815 KB |
| `(declare (inlining-limit 0))`; `gxc` asks for 350 | 209 KB |
| no reader, and a small random number generator | 62 KB |

Without inlining, fjerb starts and renders long Markdown as fast as before. A
program that computes may not: measure it. A program without the reader and
the interpreter can't call `read`, `eval` or `load`, and shows no REPL when
there is an error; it still writes the error and ends.

### Pack it

An executable compresses well. A packed one unpacks itself when it starts:

| | prints | HTTPS and JSON | time to start |
| --- | ---: | ---: | ---: |
| as it is | 7.3 MB | 14.5 MB | 3 ms, 4 ms |
| zstd, unpacked into memory | 1.5 MB | 3.5 MB | 14 ms, 23 ms |
| `upx --best --lzma` | 1.3 MB | 3.2 MB | 114 ms, 200 ms |

`upx` is ready to use. The one with zstd is a
[small C program](https://git.cons.io/mighty-gerbils/fjerbil/src/branch/main/tools/pack)
that carries the compressed executable, writes it into a `memfd` and becomes
it, on Linux only.
[#1686](https://git.cons.io/mighty-gerbils/gerbil/pulls/1686) proposes
`packed: #t` for `:std/make`. The measurements below that mention
`packed: #t` use that experimental branch. Gerbil v0.19 does not ship this option.

Unpacking is most of the time that a packed program takes to start. zstd's
frames can be unpacked at the same time: cut into four, fjerb starts in 30 ms
instead of 50 with four processors, and isn't bigger when the cuts are at
good places. xz makes files a tenth smaller than zstd, but takes a
quarter of a second to unpack that program.

Machine code compresses better after a small change. A call says how far away
its target is, so each call of a procedure is another number. When it says
where the target is instead, they are all the same, and the unpacker puts the
distances back:

| | before | after | |
| --- | ---: | ---: | --- |
| fjerb, zstd, x86-64 | 4.45 MB | 4.31 MB | 1 to 2 ms more to start |
| fjerb, zstd, aarch64 | 4.20 MB | 4.00 MB | |
| fjerb, `packed: #t`, x86-64 | 4.99 MB | 4.83 MB | about 6 ms more to start |

Addresses in the data are the next such thing. The tables that Gambit makes
are full of them, and most are close to the one before, so the distance
compresses better: 201 KB less for fjerb of 4.2 MB. `packed: #t` doesn't do
that yet.

`packed: #t` changes the calls by itself. For an archive, `xz` has such filters:
`xz --arm64 --lzma2=preset=9e,lc=2,lp=2` made the one of fjerb for Apple
Silicon 3.79 MB instead of 4.02, and `xz --x86 --lzma2=preset=9e,lc=4` the one
for Intel 4.61 MB instead of 4.69. The filter for ARM64 needs xz 5.4 or
later, also to unpack.

The launcher can also unpack the program to the addresses where it wants to
be, and jump into it, instead of having the kernel start a file in memory.
Gambit's data is nearly all addresses, which a program corrects when it
starts, and the kernel copied each of those pages first. The program has to be
linked with `-no-pie`, and the launcher for another address. Where a program
may not make memory executable, such as with SELinux without `execmem`, the
file in memory is still a way. Of the launcher itself, zstd's decoder is the
most: without `malloc`, `printf` and threads of the C library fjerb's is 46 KB.

A packed program unpacks itself again on each start, and the unpacked
code isn't shared between processes that run at the same time. That is fine
for a command, and a poor choice for a server of which you start many
workers. If people download an archive or a package anyway, compressing
that gives the same small download, and nothing is unpacked at each start.

### Start faster

fjerb takes 18 ms to start instead of 42 since it does these, on a busy PC:

- The launcher jumps into the program, as above.
- The heap begins with 16 MB instead of 2. A garbage collection reads all
  globals of the program, 1 to 2 ms, and there were two before the program had
  begun. `GAMBOPT=m16M` in the environment does that for any program; one that
  sets it for itself has to do so before Gambit starts, in a C constructor.
- Pages are asked for at once with `MADV_POPULATE_WRITE`. Large pages made it
  slower: with scattered memory the kernel tidies up first.

### Compressed on the disk: macOS

macOS has no static C library, so a program there always uses the system's
own libraries. Use `optimized-exe:`, or `-full-program-optimization` without
`-static`. The options for unwind tables and `-no-pie` are for Linux.

A program can't be run from memory there, so it can't unpack itself without
writing to the disk. But the file system can hold a file compressed, and
unpack what is read:

```sh
ditto --hfsCompression hello small/hello
```

| | on the disk | compressed | time to start |
| --- | ---: | ---: | ---: |
| a small program | 8.8 MB | 2.8 MB | 22 ms, as before |
| fjerb | 21.3 MB | 7.3 MB | |

The bytes are the same, so a signature stays valid. `packed: #t` does this on
macOS ([#1686](https://git.cons.io/mighty-gerbils/gerbil/pulls/1686)). Moving
or linking the file, `cp -c` and `ditto` keep it compressed; `cp` and `install`
write it in full. The download is an archive as always, and whoever unpacks it
decides:

```sh
tar --hfsCompression -xf fjerb-macos-arm64.tar.xz -C ~/.local/bin
```

### Compressed on the disk: Windows

Windows can keep a program compressed on the disk and unpack it while it
loads, with nothing added to the program:

```
compact /c /exe:lzx hello.exe
```

A program of 20.5 MB took 7.7 MB of an NTFS disk after that, and started as
fast as before (12 ms). The other methods are `xpress4k` (11.6 MB) and
`xpress16k` (10.1 MB). `compact` without `/exe` gives 13.5 MB. A copy of the
file is a plain one again, so an installer has to do this after it has put
the file in its place. The download doesn't become smaller: use an archive.

### Measure your own program

```sh
ls -l hello
size -A hello | sort -k2 -n | tail
```

Change one thing at a time, and check that the program still does its work
after each step: a program that starts isn't yet one that can open an HTTPS
connection. The [size measurement workflow](https://github.com/mighty-gerbils/fjerbil/blob/4869ec8d384d300e1b0ac7f6706dc78bcddffd23/.github/workflows/size.yml)
shows how to repeat the comparison with another version of Gerbil.

## Test each one

A program that starts isn't yet one that works, and most platforms found
something of their own in fjerb: a comparison that was wrong on 32 bits, a pipe
on FreeBSD that says in another way that its reader has left. Run the same tests everywhere:

- on a machine that never had Gerbil or your libraries, or you won't notice what
  is missing;
- on the oldest system you support, and on a newer one;
- with the file that you give away, packed and stripped, not the one before.

## On GitHub's machines

GitHub has Linux and macOS on both processors, and Windows. FreeBSD and NetBSD
run in a virtual machine there
([vmactions](https://github.com/vmactions)), at a good speed for x86-64; ARM64
is only emulated, 10 to 20 times slower. Compiling Gerbil takes 40 minutes in one: keep the
result in the cache. fjerb's
[cross-build workflows](https://github.com/mighty-gerbils/fjerbil/tree/7a2088eb90d809194379bc93966fa938d4b99aea/.github/workflows)
show how to run these jobs.
