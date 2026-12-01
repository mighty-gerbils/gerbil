#!/usr/bin/env gxi
;;; -*- Gerbil -*-
;;; Build lib/libgerbil-std.o1 (or <libdir>/libgerbil-bundle.o1), a single
;;; multi-module dynamic Gambit bundle so Gerbil processes load installed
;;; runtime and expander phases with one dlopen() and initialize lazily on demand.
(import :gerbil/compiler)

(def build-home
  (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))

(def gerbil-libdir
  (path-expand "lib" build-home))

(def install-libdir
  (path-expand "lib" (or (getenv "GERBIL_PREFIX" #f) build-home)))

(def (gerbil-gsc)
  (getenv "GERBIL_GSC" (path-expand "bin/gsc" build-home)))

(def (gerbil-gcc)
  (or (getenv "GERBIL_GCC" #f)
      (getenv "CC" #f)
      (cond-expand
        (visualc "cl")
        (else "gcc"))))

(def (gerbil-shared?)
  (and (member "--enable-shared" (string-split (configure-command-string) #\')) #t))

(def (invoke program args (capture? #f))
  (let* ((proc (open-process [path: program arguments: args
                                    stdout-redirection: capture?
                                    stderr-redirection: #f]))
         (output (and capture? (read-line proc #f)))
         (status (process-status proc)))
    (close-port proc)
    (unless (zero? status)
      (error "process exited abnormally" program status))
    (if (eof-object? output) "" output)))

(def (words line)
  (filter (lambda (word) (not (string-empty? word)))
          (string-split (string-map (lambda (c) (if (char-whitespace? c) #\space c)) line)
                        #\space)))

(def (find-executable name)
  (let loop ((dirs (string-split (getenv "PATH" "") #\:)))
    (match dirs
      ([dir . rest]
       (let (candidate (and (not (string-empty? dir)) (path-expand name dir)))
         (if (and candidate
                  (file-exists? candidate)
                  (eq? (file-type candidate) 'regular))
           candidate
           (loop rest))))
      (else #f))))

(def +sha256-cmd+ #f)
(def (sha256-command)
  (unless +sha256-cmd+
    (set! +sha256-cmd+
      (cond
       ((find-executable "sha256sum") => (lambda (cmd) [cmd "--"]))
       ((find-executable "shasum") => (lambda (cmd) [cmd "-a" "256" "--"]))
       (else (error "neither sha256sum nor shasum found in PATH")))))
  +sha256-cmd+)

(def (file-digests-batch files)
  (let* ((cmd (sha256-command))
         (output (invoke (car cmd) (append (cdr cmd) files) #t))
         (lines (filter (lambda (line) (not (string-empty? line)))
                        (string-split output #\newline))))
    (unless (= (length files) (length lines))
      (error "Unexpected number of SHA-256 results" (length files) (length lines)))
    (map (lambda (line)
           (let* ((word (car (words line)))
                  (digest (if (string-prefix? "\\" word)
                            (substring word 1 (string-length word))
                            word)))
             (unless (and (= (string-length digest) 64) (string->number digest 16))
               (error "Invalid SHA-256 result" word))
             digest))
         lines)))

(def (file-digests files)
  (if (null? files)
    []
    (let-values (((group rest) (split-at files (min (length files) 32))))
      (append (file-digests-batch group) (file-digests rest)))))

(def bundle-exclude-prefixes
  '("std/foreign-test-support"
    "std/gambit-sharp"))

;; Phase-0 runtime, expander, and compiler modules statically linked into
;; bin/gerbil (gxi/gxc) and libgerbil (and installed as disk .o1 by stage1).
;; Keeping gerbil/core/* and all ~1+ phi phases in libgerbil-std.o1 preserves
;; single-dlopen macro expansion without duplicating 21 MB of builtin ~0 C code.
(def builtin-static-rels
  '("gerbil/runtime"
    "gerbil/runtime~0"
    "gerbil/runtime/gambit"
    "gerbil/runtime/gambit~0"
    "gerbil/runtime/util"
    "gerbil/runtime/util~0"
    "gerbil/runtime/table"
    "gerbil/runtime/table~0"
    "gerbil/runtime/control"
    "gerbil/runtime/control~0"
    "gerbil/runtime/system"
    "gerbil/runtime/system~0"
    "gerbil/runtime/c3"
    "gerbil/runtime/c3~0"
    "gerbil/runtime/mop"
    "gerbil/runtime/mop~0"
    "gerbil/runtime/mop-system-classes"
    "gerbil/runtime/mop-system-classes~0"
    "gerbil/runtime/error"
    "gerbil/runtime/error~0"
    "gerbil/runtime/interface"
    "gerbil/runtime/interface~0"
    "gerbil/runtime/hash"
    "gerbil/runtime/hash~0"
    "gerbil/runtime/thread"
    "gerbil/runtime/thread~0"
    "gerbil/runtime/syntax"
    "gerbil/runtime/syntax~0"
    "gerbil/runtime/eval"
    "gerbil/runtime/eval~0"
    "gerbil/runtime/repl"
    "gerbil/runtime/repl~0"
    "gerbil/runtime/loader"
    "gerbil/runtime/loader~0"
    "gerbil/runtime/init"
    "gerbil/runtime/init~0"
    "gerbil/expander"
    "gerbil/expander~0"
    "gerbil/expander/common"
    "gerbil/expander/common~0"
    "gerbil/expander/stx"
    "gerbil/expander/stx~0"
    "gerbil/expander/core"
    "gerbil/expander/core~0"
    "gerbil/expander/top"
    "gerbil/expander/top~0"
    "gerbil/expander/module"
    "gerbil/expander/module~0"
    "gerbil/expander/compile"
    "gerbil/expander/compile~0"
    "gerbil/expander/root"
    "gerbil/expander/root~0"
    "gerbil/expander/stxcase"
    "gerbil/expander/stxcase~0"
    "gerbil/expander/init"
    "gerbil/expander/init~0"
    "gerbil/compiler"
    "gerbil/compiler~0"
    "gerbil/compiler/base"
    "gerbil/compiler/base~0"
    "gerbil/compiler/method"
    "gerbil/compiler/method~0"
    "gerbil/compiler/compile"
    "gerbil/compiler/compile~0"
    "gerbil/compiler/optimize-base"
    "gerbil/compiler/optimize-base~0"
    "gerbil/compiler/optimize-xform"
    "gerbil/compiler/optimize-xform~0"
    "gerbil/compiler/optimize-top"
    "gerbil/compiler/optimize-top~0"
    "gerbil/compiler/optimize-spec"
    "gerbil/compiler/optimize-spec~0"
    "gerbil/compiler/optimize-ann"
    "gerbil/compiler/optimize-ann~0"
    "gerbil/compiler/optimize-call"
    "gerbil/compiler/optimize-call~0"
    "gerbil/compiler/optimize"
    "gerbil/compiler/optimize~0"
    "gerbil/compiler/driver"
    "gerbil/compiler/driver~0"
    "gerbil/compiler/ssxi"
    "gerbil/compiler/ssxi~0"))

(def (excluded-bundle-rel? rel)
  (or (ormap (lambda (prefix) (string-prefix? prefix rel))
             bundle-exclude-prefixes)
      (and (member rel builtin-static-rels) #t)))

(def (latest-compiled-object base)
  (let (prefix (string-append base ".o"))
    (let lp ((current #f) (n 1))
      (let (next (string-append prefix (number->string n)))
        (if (file-exists? next)
          (lp next (+ n 1))
          current)))))

;; Resolve canonical (src-scm obj-c obj-o mod-ref) for a bundle entry.
;; In std-mode?, non-excluded std/<mod>~0 modules share lib/static/std__<mod>.{c,o}
;; with libgerbil.{dylib,so} so each module is compiled once.
(def (bundle-entry-targets libdir stage-dir mod-prefix rel std-mode?)
  (let* ((static-name (and std-mode? (shared-static-std0-name rel)))
         (static-scm (and static-name
                          (path-expand (string-append "static/" static-name ".scm") libdir))))
    (if (and static-scm (file-exists? static-scm))
      (values static-scm
              (path-expand (string-append "static/" static-name ".c") libdir)
              (path-expand (string-append "static/" static-name ".o") libdir)
              static-name)
      (values (path-expand (string-append rel ".scm") libdir)
              (path-expand (string-append rel ".c") stage-dir)
              (path-expand (string-append rel ".o") stage-dir)
              (string-append mod-prefix rel)))))

;; Collect all bundleable modules under root/subdir.
;; Each entry is #(rel disk-o-or-#f pure-deps-or-#f):
;;   - compiled entry: #(rel disk-o-or-#f #f)
;;   - pure manifest loader (bundle-only std/* with no disk .oN): #(rel #f (dep ...))
(def (collect-bundle-entries root stage-dir mod-prefix subdir std-mode?)
  (let ((dir (path-expand subdir root))
        (prefix (path-expand "" (path-normalize root))))
    (def results [])
    (def (walk path)
      (when (file-exists? path)
        (let (base (path-strip-directory path))
          (unless (or (string-prefix? "." base)
                      (string-suffix? ".dSYM" base)
                      (equal? base "static"))
            (cond
             ((eq? (file-type path) 'directory)
              (for-each (lambda (name) (walk (path-expand name path)))
                        (list-sort string<? (directory-files path))))
             ((string-suffix? ".scm" base)
              (let* ((norm (path-normalize path))
                     (rel-scm (substring norm (string-length prefix) (string-length norm)))
                     (rel (path-strip-extension rel-scm))
                     (base-noext (path-strip-extension norm))
                     (disk-o (latest-compiled-object base-noext)))
                (when (not (excluded-bundle-rel? rel))
                  (let-values (((src-scm obj-c obj-o mod-ref)
                                (bundle-entry-targets prefix stage-dir mod-prefix rel std-mode?)))
                    (let (pure-deps (and std-mode?
                                         (not disk-o)
                                         (string-prefix? "std/" rel)
                                         (extract-pure-loader-deps norm)))
                      (cond
                       (pure-deps
                        (set! results (cons (vector rel #f pure-deps) results)))
                       ((or disk-o
                            (and (file-exists? obj-c) (file-exists? obj-o)))
                        (set! results (cons (vector rel disk-o #f) results))))))))))))))
    (walk dir)
    (reverse results)))

(def digest-c-code #<<END
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>
#ifdef __APPLE__
#include <CommonCrypto/CommonDigest.h>
#else
typedef struct {
  uint32_t state[8];
  uint64_t count;
  unsigned char buf[64];
} gerbil_sha256_ctx;

static const uint32_t gerbil_sha256_k[64] = {
  0x428a2f98U,0x71374491U,0xb5c0fbcfU,0xe9b5dba5U,0x3956c25bU,0x59f111f1U,0x923f82a4U,0xab1c5ed5U,
  0xd807aa98U,0x12835b01U,0x243185beU,0x550c7dc3U,0x72be5d74U,0x80deb1feU,0x9bdc06a7U,0xc19bf174U,
  0xe49b69c1U,0xefbe4786U,0x0fc19dc6U,0x240ca1ccU,0x2de92c6fU,0x4a7484aaU,0x5cb0a9dcU,0x76f988daU,
  0x983e5152U,0xa831c66dU,0xb00327c8U,0xbf597fc7U,0xc6e00bf3U,0xd5a79147U,0x06ca6351U,0x14292967U,
  0x27b70a85U,0x2e1b2138U,0x4d2c6dfcU,0x53380d13U,0x650a7354U,0x766a0abbU,0x81c2c92eU,0x92722c85U,
  0xa2bfe8a1U,0xa81a664bU,0xc24b8b70U,0xc76c51a3U,0xd192e819U,0xd6990624U,0xf40e3585U,0x106aa070U,
  0x19a4c116U,0x1e376c08U,0x2748774cU,0x34b0bcb5U,0x391c0cb3U,0x4ed8aa4aU,0x5b9cca4fU,0x682e6ff3U,
  0x748f82eeU,0x78a5636fU,0x84c87814U,0x8cc70208U,0x90befffaU,0xa4506cebU,0xbef9a3f7U,0xc67178f2U
};

static uint32_t gerbil_rotr(uint32_t x, unsigned int n) { return (x >> n) | (x << (32 - n)); }

static void gerbil_sha256_transform(gerbil_sha256_ctx *c, const unsigned char b[64])
{
  uint32_t w[64], a, b0, c0, d, e, f, g, h;
  int i;
  for (i = 0; i < 16; i++)
    w[i] = ((uint32_t)b[4*i] << 24) | ((uint32_t)b[4*i+1] << 16) |
           ((uint32_t)b[4*i+2] << 8) | (uint32_t)b[4*i+3];
  for (i = 16; i < 64; i++) {
    uint32_t s0 = gerbil_rotr(w[i-15], 7) ^ gerbil_rotr(w[i-15], 18) ^ (w[i-15] >> 3);
    uint32_t s1 = gerbil_rotr(w[i-2], 17) ^ gerbil_rotr(w[i-2], 19) ^ (w[i-2] >> 10);
    w[i] = w[i-16] + s0 + w[i-7] + s1;
  }
  a = c->state[0]; b0 = c->state[1]; c0 = c->state[2]; d = c->state[3];
  e = c->state[4]; f  = c->state[5]; g  = c->state[6]; h = c->state[7];
  for (i = 0; i < 64; i++) {
    uint32_t S1 = gerbil_rotr(e, 6) ^ gerbil_rotr(e, 11) ^ gerbil_rotr(e, 25);
    uint32_t ch = (e & f) ^ ((~e) & g);
    uint32_t t1 = h + S1 + ch + gerbil_sha256_k[i] + w[i];
    uint32_t S0 = gerbil_rotr(a, 2) ^ gerbil_rotr(a, 13) ^ gerbil_rotr(a, 22);
    uint32_t maj = (a & b0) ^ (a & c0) ^ (b0 & c0);
    uint32_t t2 = S0 + maj;
    h = g; g = f; f = e; e = d + t1;
    d = c0; c0 = b0; b0 = a; a = t1 + t2;
  }
  c->state[0] += a; c->state[1] += b0; c->state[2] += c0; c->state[3] += d;
  c->state[4] += e; c->state[5] += f;  c->state[6] += g;  c->state[7] += h;
}

static void gerbil_sha256_init(gerbil_sha256_ctx *c)
{
  c->state[0] = 0x6a09e667U; c->state[1] = 0xbb67ae85U;
  c->state[2] = 0x3c6ef372U; c->state[3] = 0xa54ff53aU;
  c->state[4] = 0x510e527fU; c->state[5] = 0x9b05688cU;
  c->state[6] = 0x1f83d9abU; c->state[7] = 0x5be0cd19U;
  c->count = 0;
}

static void gerbil_sha256_update(gerbil_sha256_ctx *c, const unsigned char *data, size_t len)
{
  size_t idx = (size_t)(c->count & 63);
  c->count += len;
  if (idx && idx + len >= 64) {
    memcpy(c->buf + idx, data, 64 - idx);
    gerbil_sha256_transform(c, c->buf);
    data += 64 - idx;
    len -= 64 - idx;
    idx = 0;
  }
  while (len >= 64) {
    gerbil_sha256_transform(c, data);
    data += 64;
    len -= 64;
  }
  if (len) memcpy(c->buf + idx, data, len);
}

static void gerbil_sha256_final(unsigned char out[32], gerbil_sha256_ctx *c)
{
  uint64_t bits = c->count * 8;
  unsigned char pad = 0x80;
  unsigned char lenbuf[8];
  int i;
  gerbil_sha256_update(c, &pad, 1);
  pad = 0;
  while ((c->count & 63) != 56) gerbil_sha256_update(c, &pad, 1);
  for (i = 0; i < 8; i++) lenbuf[i] = (unsigned char)(bits >> (56 - 8*i));
  gerbil_sha256_update(c, lenbuf, 8);
  for (i = 0; i < 8; i++) {
    out[4*i]   = (unsigned char)(c->state[i] >> 24);
    out[4*i+1] = (unsigned char)(c->state[i] >> 16);
    out[4*i+2] = (unsigned char)(c->state[i] >> 8);
    out[4*i+3] = (unsigned char)(c->state[i]);
  }
}
#endif

static int gerbil_bundle_file_matches(const char *path, const char *hex)
{
  static const char digits[] = "0123456789abcdef";
  unsigned char buffer[32768], digest[32];
  struct stat st;
  int fd = open(path, O_RDONLY | O_NONBLOCK | O_CLOEXEC);
  FILE *in;
  size_t n, i;
  int ok;
  if (fd < 0) return 0;
  if (fstat(fd, &st) != 0 || !S_ISREG(st.st_mode) || !(in = fdopen(fd, "rb"))) {
    close(fd);
    return 0;
  }
#ifdef __APPLE__
  CC_SHA256_CTX ctx;
  CC_SHA256_Init(&ctx);
  while ((n = fread(buffer, 1, sizeof(buffer), in)) != 0)
    CC_SHA256_Update(&ctx, buffer, (CC_LONG)n);
  ok = !ferror(in);
  fclose(in);
  if (!ok) return 0;
  CC_SHA256_Final(digest, &ctx);
#else
  gerbil_sha256_ctx ctx;
  gerbil_sha256_init(&ctx);
  while ((n = fread(buffer, 1, sizeof(buffer), in)) != 0)
    gerbil_sha256_update(&ctx, buffer, n);
  ok = !ferror(in);
  fclose(in);
  if (!ok) return 0;
  gerbil_sha256_final(digest, &ctx);
#endif
  for (i = 0; i < 32; i++)
    if (hex[2*i] != digits[digest[i] >> 4] ||
        hex[2*i+1] != digits[digest[i] & 15])
      return 0;
  return 1;
}
END
)

;; rows:
;;   compiled module: (rel module-sym digest-or-#f)
;;   pure loader:     (rel #f (dep-modpath ...))
(def (write-manifest-scm path rows)
  (call-with-output-file path
    (lambda (port)
      (write `(c-declare ,digest-c-code) port) (newline port)
      (write '(define gerbil-bundle-file-matches?
                (c-lambda (nonnull-UTF-8-string nonnull-UTF-8-string)
                          bool "gerbil_bundle_file_matches")) port)
      (newline port)
      (write
       `(begin
          (__set-bundle-file-matches?! gerbil-bundle-file-matches?)
          (let ((entries (make-table test: equal?)))
            (for-each (lambda (row)
                        (table-set! entries (car row) (cdr row)))
                      ',rows)
            (__register-shared-bundle!
             (lambda (modpath)
               (and (table-ref entries modpath #f) #t))
             (lambda (modpath)
               (let ((row (table-ref entries modpath #f)))
                 (and row
                      (if (car row)
                        (begin (##load-module (car row)) #t)
                        (begin (for-each load-module (cadr row)) #t)))))
             (lambda (modpath disk-path)
               (let ((row (table-ref entries modpath #f)))
                 (and row
                      (car row)
                      (cadr row)
                      (gerbil-bundle-file-matches? disk-path (cadr row))
                      (begin (##load-module (car row)) disk-path)))))))
       port)
      (newline port))))

(def (dedupe-flags flags)
  (let loop ((rest flags) (seen (make-hash-table)) (acc []))
    (match rest
      ([flag . tail]
       (if (and (> (string-length flag) 2)
                (or (string-prefix? "-L" flag) (string-prefix? "-l" flag))
                (hash-get seen flag))
         (loop tail seen acc)
         (begin
           (hash-put! seen flag #t)
           (loop tail seen (cons flag acc)))))
      (else (reverse acc)))))

(def (join-nonempty opts)
  (let (nonempty (filter (lambda (s) (and (string? s) (not (string-empty? s)))) opts))
    (if (null? nonempty) "" (string-join nonempty " "))))

(def (pkg-config-cflags pkg)
  (with-catch
   (lambda (_) "")
   (lambda ()
     (let (pc (find-executable "pkg-config"))
       (if pc
         (string-trim-eol (invoke pc ["--cflags" pkg] #t))
         "")))))

(def bundle-dynamic-cc-options
  (cond-expand
    (visualc "-D___DYNAMIC")
    (else "-D___DYNAMIC -fPIC")))

(def (phi-rel? rel)
  (let* ((len (string-length rel))
         (tilde (let lp ((i (fx1- len)))
                  (cond
                   ((fx< i 0) #f)
                   ((eqv? (string-ref rel i) #\~) i)
                   (else (lp (fx1- i)))))))
    (and tilde
         (fx< (fx1+ tilde) len)
         (let (n (string->number (substring rel (fx1+ tilde) len)))
           (and (fixnum? n) (fx> n 0))))))

(def (bundle-cc-options libdir (phi? #f))
  (join-nonempty
   [(if phi?
      (cond-expand (visualc "-D___DYNAMIC") (else "-D___DYNAMIC -fPIC -O0"))
      bundle-dynamic-cc-options)
    (string-append "-I" (path-expand "static" libdir))
    (pkg-config-cflags "libssl")
    (pkg-config-cflags "libcrypto")
    (pkg-config-cflags "sqlite3")
    (pkg-config-cflags "zlib")
    "-Wno-discarded-qualifiers"
    "-Wno-deprecated-declarations"
    "-Wno-implicit-function-declaration"]))

(def default-bundle-ld-options
  (cond-expand
    ((or freebsd netbsd) '("-lutil" "-lm" "-lpthread"))
    (else '("-ldl" "-lm"))))

(def (collect-staged-ld-opts stage-dir rels)
  (let loop ((rest rels) (acc []))
    (match rest
      ([rel . tail]
       (let (ldd (path-expand (string-append rel ".ldd") stage-dir))
         (if (file-exists? ldd)
           (let (flags (call-with-input-file ldd read))
             (loop tail (if (list? flags) (append (reverse flags) acc) acc)))
           (loop tail acc))))
      (else (reverse acc)))))

(def (build-bundle (target-libdir #f))
  (let* ((std-mode? (not target-libdir))
         (libdir (path-normalize (or target-libdir gerbil-libdir)))
         (stage-dir (if std-mode?
                      (path-expand ".bundle-obj" build-home)
                      (path-expand ".bundle-obj" libdir)))
         (bundle-name (if std-mode? "libgerbil-std.o1" "libgerbil-bundle.o1"))
         (pkg-tag (and (not std-mode?) (number->string (equal?-hash libdir) 16)))
         (mod-prefix (if std-mode? "gerbil-std:" (string-append "gerbil-pkg:" pkg-tag ":")))
         (manifest-ref (if std-mode? "gerbil-std:manifest" (string-append "gerbil-pkg:" pkg-tag ":manifest")))
         (gsc (gerbil-gsc))
         (gambit-sharp (path-expand "_gambit#.scm" gerbil-libdir))
         (include-sharp (string-append "(include " (object->string gambit-sharp) ")"))
         (gsc-gx-macros
          (if (gerbil-runtime-smp?)
            ["-e" "(define-cond-expand-feature|enable-smp|)"
             "-e" include-sharp]
            ["-e" include-sharp]))
         (entries (if std-mode?
                    (append (collect-bundle-entries libdir stage-dir mod-prefix "gerbil" #t)
                            (collect-bundle-entries libdir stage-dir mod-prefix "std" #t))
                    (collect-bundle-entries libdir stage-dir mod-prefix "." #f)))
         (compiled-entries (filter (lambda (e) (not (vector-ref e 2))) entries))
         (pure-entries (filter (lambda (e) (vector-ref e 2)) entries))
         (cc-opts #f)
         (phi-cc-opts #f)
         (reused 0)
         (compiled 0)
         (to-compile []))
    (create-directory* stage-dir)
    (displayln ">>> Building shared bundle " bundle-name " (" (length entries) " modules: "
               (length compiled-entries) " compiled, " (length pure-entries) " manifest loaders)")
    (for-each
      (lambda (entry)
        (let (rel (vector-ref entry 0))
          (let-values (((src-scm obj-c obj-o mod-ref)
                        (bundle-entry-targets libdir stage-dir mod-prefix rel std-mode?)))
            (if (and (file-exists? obj-c)
                     (file-exists? obj-o)
                     (not (file-newer? src-scm obj-o)))
              (set! reused (+ reused 1))
              (begin
                (unless cc-opts
                  (set! cc-opts (bundle-cc-options libdir #f))
                  (set! phi-cc-opts (bundle-cc-options libdir #t)))
                (set! compiled (+ compiled 1))
                (create-directory* (path-directory obj-c))
                (let (sz (with-catch (lambda (_) 0)
                           (lambda () (file-info-size (file-info src-scm)))))
                  (set! to-compile
                    (cons (vector sz rel src-scm obj-c mod-ref (phi-rel? rel)) to-compile))))))))
      compiled-entries)
    ;; Schedule largest .scm files first (LPT) so heavy core/expander modules
    ;; start immediately rather than forming a straggler tail.
    (for-each
      (lambda (item)
        (let ((rel (vector-ref item 1))
              (scm (vector-ref item 2))
              (obj-c (vector-ref item 3))
              (mod-ref (vector-ref item 4))
              (phi? (vector-ref item 5)))
          (add-compile-job!
           (lambda ()
             (gsc-compile-to-c gsc
                               ["-c" "-o" obj-c
                                "-module-ref" mod-ref
                                "-target" "C"
                                gsc-gx-macros ...
                                scm])
             (gsc-compile-object gsc obj-c ["-cc-options" (if phi? phi-cc-opts cc-opts)]))
           `(bundle-compile ,rel))))
      (list-sort (lambda (a b) (> (vector-ref a 0) (vector-ref b 0))) to-compile))
    (unwind-protect
      (execute-pending-compile-jobs!)
      (gsc-worker-pool-shutdown!))
    (displayln "... bundle objects ready (" reused " reused, " compiled " compiled, "
               (length pure-entries) " manifest loaders)")
    (let* ((rels (map (lambda (e) (vector-ref e 0)) compiled-entries))
           (disk-entries (filter (lambda (e) (vector-ref e 1)) compiled-entries))
           (disk-digests (file-digests (map (lambda (e) (vector-ref e 1)) disk-entries)))
           (digest-tbl (make-hash-table))
           (_ (for-each (lambda (entry digest)
                          (hash-put! digest-tbl (vector-ref entry 0) digest))
                        disk-entries disk-digests))
           (rows (map (lambda (entry)
                        (let ((rel (vector-ref entry 0))
                              (pure-deps (vector-ref entry 2)))
                          (if pure-deps
                            [rel #f pure-deps]
                            (let-values (((src-scm obj-c obj-o mod-ref)
                                          (bundle-entry-targets libdir stage-dir mod-prefix rel std-mode?)))
                              [rel (string->symbol mod-ref)
                                   (hash-get digest-tbl rel)]))))
                      entries))
           (manifest-scm (path-expand "__bundle_manifest.scm" stage-dir))
           (manifest-c (path-expand "__bundle_manifest.c" stage-dir))
           (link-c (path-expand (string-append bundle-name "_.c") stage-dir))
           (rsp-file (path-expand "objects.rsp" stage-dir))
           (rel-cs (append (map (lambda (rel)
                                  (let-values (((src-scm obj-c obj-o mod-ref)
                                                (bundle-entry-targets libdir stage-dir mod-prefix rel std-mode?)))
                                    obj-c))
                                rels)
                           ["__bundle_manifest.c"]))
           (rel-os (append (map (lambda (rel)
                                  (let-values (((src-scm obj-c obj-o mod-ref)
                                                (bundle-entry-targets libdir stage-dir mod-prefix rel std-mode?)))
                                    obj-o))
                                rels)
                           ["__bundle_manifest.o" (string-append bundle-name "_.o")]))
           (ldd-path (path-expand "libgerbil.ldd" gerbil-libdir))
           (libgerbil-ld-opts (if (and std-mode? (file-exists? ldd-path))
                                (call-with-input-file ldd-path read)
                                []))
           (staged-ld-opts (collect-staged-ld-opts stage-dir rels))
           (raw-ld-opts (append default-bundle-ld-options staged-ld-opts libgerbil-ld-opts))
           (ld-opts (dedupe-flags
                     (if (gerbil-shared?)
                       (append raw-ld-opts ["-lgambit"])
                       (filter (lambda (flag) (not (equal? flag "-lgambit")))
                               raw-ld-opts))))
           (tmp-out (path-expand (string-append bundle-name ".tmp") stage-dir))
           (final-out (path-expand bundle-name libdir)))
      (write-manifest-scm manifest-scm rows)
      (invoke gsc ["-c" "-o" manifest-c
                   "-module-ref" manifest-ref
                   "-target" "C"
                   gsc-gx-macros ...
                   manifest-scm])
      (gsc-compile-object gsc manifest-c ["-cc-options" bundle-dynamic-cc-options])
      (displayln "... link " final-out)
      (parameterize ((current-directory stage-dir))
        (invoke gsc ["-link" "-flat"
                     "-o" (string-append bundle-name "_.c")
                     "-linker-name" bundle-name
                     rel-cs ...])
        (gsc-compile-object gsc (string-append bundle-name "_.c")
                            ["-cc-options" bundle-dynamic-cc-options])
        (call-with-output-file rsp-file
          (lambda (port)
            (for-each (lambda (o) (display o port) (newline port)) rel-os)))
        (invoke (gerbil-gcc)
                [(cond-expand (darwin ["-bundle" "-Wl,-S"])
                              (linux ["-shared" "-Wl,--strip-debug"])
                              (else ["-shared"])) ...
                 (if (gerbil-shared?)
                   [(string-append (cond-expand (darwin "-Wl,-rpath,") (else "-Wl,-rpath="))
                                   install-libdir)
                    "-L" gerbil-libdir]
                   (cond-expand (darwin ["-undefined" "dynamic_lookup"]) (else []))) ...
                 "-o" tmp-out
                 (string-append "@" rsp-file)
                 ld-opts ...]))
      (rename-file tmp-out final-out #t)
      (displayln "... built " final-out " (" (length entries) " modules, "
                 (length disk-entries) " disk-verified, "
                 (- (length compiled-entries) (length disk-entries)) " bundle-only, "
                 (length pure-entries) " manifest loaders)"))))

(def (main . args)
  (match args
    ([] (build-bundle))
    ([libdir] (build-bundle libdir))
    (else (error "usage: build-bundle.ss [libdir]" args))))
